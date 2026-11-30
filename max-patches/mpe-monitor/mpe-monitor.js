// mpe-monitor.js
// MIT License, Copyright (c) 2026 AUDIO.OOO (https://audio.ooo). License text in README.md.
// Engine for mpe-monitor.maxpat (Max 9.x, [v8] object). Keep all files in one folder.
//
// What it does: decodes raw MIDI 1.0 bytes from [xmidiin], tracks MPE zones
// (MPE Configuration Message = RPN 6, pitch bend sensitivity = RPN 0), keeps
// one state per channel (bend, pressure = Z, CC74 slide = Y) and one voice per
// held note, and flags the MPE mistakes that make a synth sound wrong.
//
// Threading: [v8] runs in Max's low-priority (main) thread. The patch stamps
// every MIDI byte with [cpuclock] *before* it is queued to this object
// ("ts <ms>" then "midi <byte>"), so the "sent before note-on" check and the
// per-channel rates use arrival time, not the time JS happens to run.
//
// UI: three kinds of [comment] boxes with scripting names (wl_status, wl_warn,
// wl_log0..) get their text with "set" about ten times a second, only when it
// changed. Outlet 0 feeds the [v8ui] (mpe-monitor-view.js) with "range lo hi",
// "voices ..." and "chans ..." about 30 times a second.

autowatch = 1;
inlets = 1;
outlets = 1; // 0: to the surface view

// ---------------------------------------------------------------- settings
const FRAME_MS = 33;           // surface frame rate (~30 fps)
const TEXT_EVERY = 3;          // text refresh every 3 frames (~100 ms)
const RATE_FRAMES = 30;        // 30 x 33 ms ~ 1 s window for rates
const LOG_LINES = 6;           // wl_log0..wl_log5
const PRE_MS = 30;             // "sent before note-on" window
const GHOST_MS = 400;          // released voices fade out on the surface
const ROTATION_KEEP = 16;      // last note-on channels (kept for CSV / console users)
const CAPTURE_MAX = 20000;     // records kept for CSV export
const DIN_BYTES_PER_SEC = 3125; // 31250 baud / 10 bits per byte
const DEFAULT_MEMBER_RANGE = 48; // MPE default pitch bend sensitivity, member channels
const DEFAULT_MASTER_RANGE = 2;  // MPE default pitch bend sensitivity, master channel
const DEFAULT_PLAIN_RANGE = 2;   // ordinary MIDI channel
const VIEW_RANGES = [[24, 108], [0, 127], [48, 84], [36, 96]]; // C0-C7, all, C2-C5, C1-C6

// ---------------------------------------------------------------- options
let frozen = false;     // log display frozen (state keeps running)
let logExpr = false;    // also log every bend / pressure / CC74 message
let toConsole = false;  // post each logged line to the Max Console
let memberRangeOverride = 0; // > 0: force member bend range (device set without RPN)
let layoutChoice = 0;   // umenu: 0 auto, 1 lower 15, 2 upper 15, 3 lower 7 + upper 7, 4 no zones
let viewRange = VIEW_RANGES[0];
let selectedMidi = "all";

// ---------------------------------------------------------------- state
let pendingTs = -1, lastTs = 0, t0 = -1;
let curDevice = "?";
let parsers = {};
let zones;              // { lower: zone, upper: zone }, see newZone
let zoneSource = "menu"; // "menu", "guess" (auto, from the note channels) or "MCM"
let autoMode = true;    // auto: no zone until an MCM arrives or notes use two or more channels
let noteChans = {};     // auto: channels that played a note since the last reset
let zoneSourceT = -1;
let chs = [];           // index 1..16, see newChannel
let voices = {};        // key ch*128+note -> voice
let ghosts = [];        // released voices still fading on the surface
let diag;
let rotation = [];
let logRing = [], capture = [], captureDropped = 0, logDirty = true;
let frame = 0;
let bytesTotal = 0, msgsTotal = 0;
let rateHist = [];      // per frame {bytes, msgs, at}
let byteRate = 0, msgRate = 0, peakByteRate = 0;
let ui = null;
let lastTextCache = {}, lastColorCache = {};
let rangeSent = "";

function newZone(master) {
    return { master: master, n: 0, memberRange: DEFAULT_MEMBER_RANGE, masterRange: DEFAULT_MASTER_RANGE,
             memberRangeFrom: "default", masterRangeFrom: "default" };
}

function newChannel(ch) {
    return {
        ch: ch,
        bend: 0, press: -1, slide: -1,       // -1 = nothing received yet
        lastBendT: -1, lastPressT: -1, lastSlideT: -1, lastOffT: -1,
        nBend: 0, nPress: 0, nSlide: 0,      // counters for rates
        snaps: new Array(RATE_FRAMES).fill(null),
        rBend: 0, rPress: 0, rSlide: 0,
        rpnM: 127, rpnL: 127, isNrpn: false,  // selected (N)RPN, 127/127 = null
        pbSemis: DEFAULT_PLAIN_RANGE, pbCents: 0,
        plainRange: DEFAULT_PLAIN_RANGE,     // bend range when not in a zone
        loggedRange: -1,                     // last RPN 0 value written to the log
        lastVoice: null,                     // last released voice, shown on idle rows
        used: false,
    };
}

function newDiag() {
    return {
        notes: 0, maxPoly: 0, shared: 0, onMaster: 0, outside: 0, stale: 0, retrig: 0,
        orphanOff: 0, polyAT: 0, errors: 0, mcm: 0, mcmLast: "", mcmIgnored: 0, rpn0: 0, rpn0Last: "",
        preBend: 0, preSlide: 0, prePress: 0, memberNotes: 0, missingInit: 0,
        otherCC: {}, channelsUsed: {},
    };
}

// Many senders send the MCM only at moments the monitor may miss: on start, when an output is chosen, or into a
// network session before the Mac joined (KB PAL does all three). So "auto" assumes nothing: one channel is plain
// MIDI, and notes on two or more channels mean MPE, guessed as below until a real MCM says otherwise.
function applyLayout(n) {
    zones = { lower: newZone(1), upper: newZone(16) };
    autoMode = n === 0;
    if (n === 1) zones.lower.n = 15;
    else if (n === 2) zones.upper.n = 15;
    else if (n === 3) { zones.lower.n = 7; zones.upper.n = 7; }
    zoneSource = "menu"; zoneSourceT = -1;
    noteChans = {};
}

// auto: notes on channel 16 but never on 1 look like an upper zone, anything else like the common lower zone.
// A guess cannot tell lower 15 from lower 7 + upper 7; only the MCM can.
function guessZones(t) {
    if (!autoMode || zoneSource !== "menu") return;
    const used = Object.keys(noteChans).map(Number);
    if (used.length < 2) return;
    if (noteChans[16] && !noteChans[1]) zones.upper.n = 15; else zones.lower.n = 15;
    zoneSource = "guess"; zoneSourceT = t;
    logEvent(t, used[0], "Guess", -1, used.length, "notes on " + used.length + " channels: MPE " + (zones.upper.n ? "upper" : "lower") +
        " zone guessed (no MCM seen; the sender may have sent it before the monitor listened)");
}

function resetAll() {
    parsers = {};
    applyLayout(layoutChoice);
    chs = [null];
    for (let c = 1; c <= 16; c++) chs.push(newChannel(c));
    voices = {}; ghosts = [];
    diag = newDiag();
    rotation = [];
    logRing = []; capture = []; captureDropped = 0; logDirty = true;
    frame = 0; bytesTotal = 0; msgsTotal = 0;
    rateHist = new Array(RATE_FRAMES + 1).fill(null);
    byteRate = 0; msgRate = 0; peakByteRate = 0;
    t0 = -1;
    lastTextCache = {}; lastColorCache = {}; rangeSent = "";
}
resetAll();

// ---------------------------------------------------------------- refresh task
const task = new Task(refresh, this);
task.interval = FRAME_MS;
task.repeat();

function loadbang() { resetAll(); }
function notifydeleted() { task.cancel(); }

// ---------------------------------------------------------------- zones
// Lower zone: master ch 1, members 2..1+n. Upper zone: master ch 16, members 16-n..15.
function zoneOf(ch) {
    const L = zones.lower, U = zones.upper;
    if (L.n > 0) {
        if (ch === 1) return { zone: L, role: "master", name: "L" };
        if (ch >= 2 && ch <= 1 + L.n) return { zone: L, role: "member", name: "L" };
    }
    if (U.n > 0) {
        if (ch === 16) return { zone: U, role: "master", name: "U" };
        if (ch <= 15 && ch >= 16 - U.n) return { zone: U, role: "member", name: "U" };
    }
    return { zone: null, role: "none", name: "-" };
}

function roleShort(z) { return z.role === "none" ? "--" : z.name + (z.role === "master" ? " mst" : " mem"); }

function memberRange(zone) { return memberRangeOverride > 0 ? memberRangeOverride : zone.memberRange; }

function rangeOf(ch) {
    const z = zoneOf(ch);
    if (z.role === "member") return memberRange(z.zone);
    if (z.role === "master") return z.zone.masterRange;
    return chs[ch].plainRange;
}

// MPE Configuration Message: RPN 6 on ch 1 (lower) or ch 16 (upper), data = member count.
// A zone configured later shrinks the other one so they do not overlap (at most 14
// members in total when both zones are on). It also resets both bend ranges of
// the configured zone to the MPE defaults.
function setZone(which, n, t) {
    n = Math.max(0, Math.min(15, n));
    const z = zones[which], other = zones[which === "lower" ? "upper" : "lower"];
    z.n = n;
    z.memberRange = DEFAULT_MEMBER_RANGE; z.masterRange = DEFAULT_MASTER_RANGE;
    z.memberRangeFrom = "MCM default"; z.masterRangeFrom = "MCM default";
    let shrunk = "";
    if (n > 0 && other.n > 0 && n + other.n > 14) {
        const before = other.n;
        other.n = Math.max(0, 14 - n);
        shrunk = "  (" + (which === "lower" ? "upper" : "lower") + " zone shrinks " + before + " -> " + other.n + ")";
    }
    zoneSource = "MCM"; zoneSourceT = t;
    diag.mcm++;
    diag.mcmLast = which + " " + (n ? n + " members" : "off");
    return "MCM " + which + " zone " + (n ? n + " member channels" : "OFF") + shrunk;
}

// ---------------------------------------------------------------- inputs
function ts(ms) { pendingTs = ms; if (t0 < 0) t0 = ms; }

function takeTs() {
    const t = pendingTs >= 0 ? pendingTs : lastTs;
    pendingTs = -1;
    lastTs = t;
    if (t0 < 0) t0 = t;
    return t;
}

function port(...a) { curDevice = a.join(" ") || "?"; }
function selected(...a) { selectedMidi = a.join(" ") || "?"; }

function midi(b) {
    const t = takeTs();
    b = b | 0;
    bytesTotal++;
    let p = parsers[curDevice];
    if (!p) p = parsers[curDevice] = { status: 0, sysStatus: 0, need: 0, data: [], sysex: false };

    if (b >= 0xF8) return; // realtime (clock, active sensing ...): not MPE, ignored
    if (b & 0x80) {
        if (p.sysex) {
            p.sysex = false;
            if (b === 0xF7) return;
            diag.errors++; // SysEx ended by another status byte
        }
        if (p.need > 0 && p.data.length > 0) diag.errors++; // message cut short
        if (b === 0xF0) { p.sysex = true; p.status = 0; p.need = 0; return; }
        if (b >= 0xF0) { // system common cancels running status
            p.status = 0;
            const n = (b === 0xF1 || b === 0xF3) ? 1 : (b === 0xF2 ? 2 : 0);
            p.sysStatus = n ? b : 0; p.need = n; p.data = [];
            if (b === 0xF7 || b === 0xF4 || b === 0xF5) diag.errors++;
            return;
        }
        p.status = b; p.sysStatus = 0;
        p.need = ((b & 0xF0) === 0xC0 || (b & 0xF0) === 0xD0) ? 1 : 2;
        p.data = [];
        return;
    }
    if (p.sysex) return;
    if (p.need === 0) {
        if (p.status) p.need = ((p.status & 0xF0) === 0xC0 || (p.status & 0xF0) === 0xD0) ? 1 : 2; // running status
        else { diag.errors++; return; }
    }
    p.data.push(b);
    if (p.data.length >= p.need) {
        const st = p.sysStatus || p.status;
        const d = p.data;
        p.data = []; p.need = 0;
        if (p.sysStatus) { p.sysStatus = 0; return; } // MTC, song position ...: not MPE
        handle(t, st, d[0], d[1]);
    }
}

// ---------------------------------------------------------------- MPE decode
const NOTE_NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
function noteName(n) { return NOTE_NAMES[((n % 12) + 12) % 12] + (Math.floor(n / 12) - 2); } // 60 = C3 (Max/Apple)

function pitchName(p) {
    const n = Math.round(p);
    const cents = Math.round((p - n) * 100);
    return noteName(n) + (cents === 0 ? "" : (cents > 0 ? " +" : " ") + cents + "c");
}

function bendSemis(raw, range) { return (raw < 0 ? raw / 8192 : raw / 8191) * range; }

function voicePitch(v) {
    const z = zoneOf(v.ch);
    let p = v.note + bendSemis(chs[v.ch].bend, rangeOf(v.ch));
    if (z.role === "member") p += bendSemis(chs[z.zone.master].bend, z.zone.masterRange);
    return p;
}

function handle(t, st, d1, d2) {
    msgsTotal++;
    const hi = st & 0xF0, ch = (st & 0x0F) + 1;
    const c = chs[ch];
    c.used = true;
    switch (hi) {
        case 0x90: if (d2 > 0) noteOn(t, ch, d1, d2); else noteOff(t, ch, d1, -1); break;
        case 0x80: noteOff(t, ch, d1, d2); break;
        case 0xA0: {
            const z = zoneOf(ch);
            if (z.role === "member") { diag.polyAT++; logEvent(t, ch, "Warn", d1, d2, "!! Poly AT " + noteName(d1) + " = " + d2 + " on a member channel (MPE uses channel pressure)"); }
            else if (logExpr) logEvent(t, ch, "PolyAT", d1, d2, "PolyAT  " + noteName(d1) + " = " + d2);
            break;
        }
        case 0xB0: cc(t, ch, d1, d2); break;
        case 0xC0: logEvent(t, ch, "PC", -1, d1, "Program " + d1); break;
        case 0xD0:
            c.press = d1; c.lastPressT = t; c.nPress++;
            if (logExpr) logEvent(t, ch, "Z", -1, d1, "Z  pressure " + d1);
            break;
        case 0xE0: {
            c.bend = (d2 << 7 | d1) - 8192; c.lastBendT = t; c.nBend++;
            if (logExpr) logEvent(t, ch, "Bend", -1, c.bend, "X  bend " + fmtSigned(bendSemis(c.bend, rangeOf(ch)), 2) + " st  (" + (c.bend > 0 ? "+" : "") + c.bend + ")");
            break;
        }
    }
}

function cc(t, ch, num, val) {
    const c = chs[ch];
    switch (num) {
        case 74:
            c.slide = val; c.lastSlideT = t; c.nSlide++;
            if (logExpr) logEvent(t, ch, "Y", -1, val, "Y  CC74 " + val);
            return;
        case 101: c.rpnM = val; c.isNrpn = false; return;
        case 100: c.rpnL = val; c.isNrpn = false; return;
        case 99: case 98: c.isNrpn = true; return;
        case 6: dataEntry(t, ch, val, true); return;
        case 38: dataEntry(t, ch, val, false); return;
        case 120: case 123: {
            const z = zoneOf(ch);
            const n = (z.role === "master") ? releaseZone(t, z.zone) : releaseChannel(t, ch);
            logEvent(t, ch, "AllOff", -1, num, (num === 120 ? "All Sound Off" : "All Notes Off") + (z.role === "master" ? " (whole zone)" : "") + ", released " + n);
            return;
        }
        case 121: c.bend = 0; c.press = -1; c.slide = -1; logEvent(t, ch, "ResetCC", -1, 121, "Reset All Controllers"); return;
    }
    if (zoneOf(ch).role === "member") {
        diag.otherCC[num] = (diag.otherCC[num] || 0) + 1;
    }
    if (logExpr) logEvent(t, ch, "CC", -1, val, "CC #" + num + " = " + val);
}

function dataEntry(t, ch, val, isMsb) {
    const c = chs[ch];
    if (c.isNrpn || c.rpnM !== 0) return;
    if (c.rpnL === 6 && isMsb) { // MPE Configuration Message
        if (ch === 1) logEvent(t, ch, "MCM", -1, val, setZone("lower", val, t));
        else if (ch === 16) logEvent(t, ch, "MCM", -1, val, setZone("upper", val, t));
        else { diag.mcmIgnored++; logEvent(t, ch, "Warn", -1, val, "!! MCM (RPN 6) on ch" + ch + " ignored: only valid on ch1 or ch16"); }
        return;
    }
    if (c.rpnL !== 0) return;
    // RPN 0, pitch bend sensitivity: MSB = semitones, LSB = cents
    if (isMsb) { c.pbSemis = val; c.pbCents = 0; c.loggedRange = -1; } else c.pbCents = val;
    const range = c.pbSemis + c.pbCents / 100;
    const z = zoneOf(ch);
    let where;
    if (z.role === "member") { z.zone.memberRange = range; z.zone.memberRangeFrom = "RPN 0 ch" + ch; where = "all " + z.name + " member channels"; }
    else if (z.role === "master") { z.zone.masterRange = range; z.zone.masterRangeFrom = "RPN 0 ch" + ch; where = z.name + " master channel"; }
    else { c.plainRange = range; where = "ch" + ch + " (no zone)"; }
    if (!isMsb && range === c.loggedRange) return; // LSB 0 after MSB: same value, log once
    c.loggedRange = range;
    diag.rpn0++;
    diag.rpn0Last = "ch" + ch + " = " + range + " st";
    logEvent(t, ch, "RPN0", -1, range, "Bend range +/-" + range + " st -> " + where);
}

function noteOn(t, ch, n, vel) {
    const c = chs[ch];
    noteChans[ch] = 1;
    guessZones(t);
    const z = zoneOf(ch);
    const key = ch * 128 + n;
    const warn = [];
    diag.notes++;
    diag.channelsUsed[ch] = 1;

    if (z.role === "master") { diag.onMaster++; warn.push("note on master channel"); }
    if (z.role === "none" && (zones.lower.n || zones.upper.n)) { diag.outside++; warn.push("channel outside both zones"); }

    let onCh = 0;
    for (const k in voices) if (voices[k].ch === ch) onCh++;
    if (voices[key]) { diag.retrig++; warn.push("retrigger without note-off"); }
    else if (onCh > 0 && z.role === "member") { diag.shared++; warn.push("channel already holds " + onCh + " note" + (onCh > 1 ? "s" : "") + ": expression is shared"); }

    // MPE asks senders to set bend, CC74 and pressure right before the note-on.
    const pre = {
        bend: c.lastBendT >= 0 && t - c.lastBendT <= PRE_MS,
        slide: c.lastSlideT >= 0 && t - c.lastSlideT <= PRE_MS,
        press: c.lastPressT >= 0 && t - c.lastPressT <= PRE_MS,
    };
    if (z.role === "member") {
        diag.memberNotes++;
        if (pre.bend) diag.preBend++;
        if (pre.slide) diag.preSlide++;
        if (pre.press) diag.prePress++;
        if (!(pre.bend && pre.slide && pre.press)) diag.missingInit++;
        if (!pre.bend && c.bend !== 0) { diag.stale++; warn.push("starts with old bend " + fmtSigned(bendSemis(c.bend, rangeOf(ch)), 2) + " st from the previous note"); }
    }

    voices[key] = { ch: ch, note: n, vel: vel, onT: t, wall: Date.now(), pre: pre };
    rotation.push(ch);
    if (rotation.length > ROTATION_KEEP) rotation.shift();
    const poly = Object.keys(voices).length;
    if (poly > diag.maxPoly) diag.maxPoly = poly;

    const init = "  init X " + fmtSigned(bendSemis(c.bend, rangeOf(ch)), 2) + " Y " + (c.slide < 0 ? "-" : c.slide) + " Z " + (c.press < 0 ? "-" : c.press);
    const preTxt = z.role === "member" ? "  sent first: " + (pre.bend ? "X" : "-") + (pre.slide ? "Y" : "-") + (pre.press ? "Z" : "-") : "";
    logEvent(t, ch, "NoteOn", n, vel, "NoteOn  " + pad(noteName(n) + " (" + n + ")", 10) + " vel " + lpad(vel, 3) + init + preTxt);
    if (warn.length) logEvent(t, ch, "Warn", n, vel, "!! " + warn.join("  |  "));
}

function noteOff(t, ch, n, rel) {
    const key = ch * 128 + n;
    const v = voices[key];
    const c = chs[ch];
    c.lastOffT = t;
    if (!v) {
        diag.orphanOff++;
        logEvent(t, ch, "Warn", n, rel, "!! NoteOff " + noteName(n) + " (" + n + ") without a held note");
        return;
    }
    const endPitch = voicePitch(v);
    delete voices[key];
    v.rel = rel; v.offT = t; v.offWall = Date.now(); v.endPitch = endPitch;
    c.lastVoice = v;
    ghosts.push({ v: v, pitch: endPitch, slide: c.slide, press: c.press });
    logEvent(t, ch, "NoteOff", n, rel, "NoteOff " + pad(noteName(n) + " (" + n + ")", 10) + " rel " + (rel < 0 ? "  -" : lpad(rel, 3)) +
        "  held " + ((t - v.onT) / 1000).toFixed(2) + " s  ends at " + pitchName(endPitch));
}

function releaseChannel(t, ch) {
    let n = 0;
    for (const k in voices) if (voices[k].ch === ch) { voices[k].offT = t; chs[ch].lastVoice = voices[k]; delete voices[k]; n++; }
    return n;
}

function releaseZone(t, zone) {
    let n = 0;
    for (const k in voices) {
        const z = zoneOf(voices[k].ch);
        if (z.zone === zone) { n += releaseChannel(t, voices[k].ch); }
    }
    return n;
}

// ---------------------------------------------------------------- log
function logEvent(t, ch, type, note, value, text) {
    const z = zoneOf(ch);
    const r = { t: t, ch: ch, role: roleShort(z), type: type, note: note, value: value, text: text };
    if (capture.length < CAPTURE_MAX) capture.push(r); else captureDropped++;
    r.line = rel(t) + "  " + pad("ch" + ch, 5) + text;
    if (toConsole) post("mpe-monitor: " + r.line + "\n");
    if (!frozen) {
        logRing.unshift(r);
        if (logRing.length > LOG_LINES) logRing.length = LOG_LINES;
        logDirty = true;
    }
}

// ---------------------------------------------------------------- formatting
function pad(s, n) { s = String(s); return s.length >= n ? s.slice(0, n) : s + " ".repeat(n - s.length); }
function lpad(s, n) { s = String(s); return s.length >= n ? s.slice(0, n) : " ".repeat(n - s.length) + s; }
function rel(t) { return lpad(((t - t0) / 1000).toFixed(3), 9); }
function clean(s) { return String(s).replace(/[,;\\{}]/g, " "); }
function fmtSigned(v, d) { return (v >= 0 ? "+" : "") + v.toFixed(d); }
function pct(a, b) { return b ? Math.round(100 * a / b) + "%" : "-"; }

// ---------------------------------------------------------------- surface + text refresh
function getUI() {
    const p = this.patcher;
    const g = name => p.getnamed(name);
    const u = { status: g("wl_status"), warn: g("wl_warn"), log: [] };
    for (let i = 0; i < LOG_LINES; i++) u.log.push(g("wl_log" + i));
    return u.status ? u : null; // patch not fully loaded yet -> retry next frame
}

function setText(obj, id, text) {
    if (!obj) return;
    text = clean(text) || " ";
    if (lastTextCache[id] === text) return;
    lastTextCache[id] = text;
    obj.message("set", text);
}

// To the [v8ui]:
//   voices  ch note pitch slide press alpha  (6 numbers per voice, alpha < 1 = just released)
//   chans   role note held bend slide press  (6 numbers for each of the 16 channels)
//           role 0 none / 1 member / 2 master, note -1 = never played,
//           held 0 = idle (note is the last one), bend normalised -1..1
function sendSurface() {
    const r = viewRange[0] + " " + viewRange[1];
    if (r !== rangeSent) { rangeSent = r; outlet(0, "range", viewRange[0], viewRange[1]); }
    const now = Date.now();
    const out = ["voices"];
    ghosts = ghosts.filter(g => now - g.v.offWall < GHOST_MS);
    for (const g of ghosts) out.push(g.v.ch, g.v.note, +g.pitch.toFixed(3), g.slide, g.press, +(0.6 * (1 - (now - g.v.offWall) / GHOST_MS)).toFixed(2));
    const newest = [];
    const held = [];
    for (const k in voices) {
        const v = voices[k], c = chs[v.ch];
        out.push(v.ch, v.note, +voicePitch(v).toFixed(3), c.slide, c.press, 1);
        held[v.ch] = (held[v.ch] || 0) + 1;
        if (!newest[v.ch] || v.onT > newest[v.ch].onT) newest[v.ch] = v;
    }
    outlet(0, out);

    const lanes = ["chans"];
    for (let ch = 1; ch <= 16; ch++) {
        const c = chs[ch], z = zoneOf(ch);
        const v = newest[ch] || c.lastVoice;
        const bend = c.bend < 0 ? c.bend / 8192 : c.bend / 8191;
        lanes.push(z.role === "member" ? 1 : (z.role === "master" ? 2 : 0), v ? v.note : -1, held[ch] || 0, +bend.toFixed(4), c.slide, c.press);
    }
    outlet(0, lanes);
}

function zoneText(name, z) {
    if (!z.n) return "";
    const first = name === "LOWER" ? 2 : 16 - z.n, last = name === "LOWER" ? 1 + z.n : 15;
    return name + " ch" + first + "-" + last + "  bend +/-" + memberRange(z) + " st";
}

function refresh() {
    if (!ui) { ui = getUI.call(this); if (!ui) return; }
    frame++;
    const now = Date.now();
    sendSurface();

    // ~1 s sliding window for message and byte rate
    const slot = frame % (RATE_FRAMES + 1);
    const old = rateHist[(frame + 1) % (RATE_FRAMES + 1)];
    rateHist[slot] = { bytes: bytesTotal, msgs: msgsTotal, at: now };
    if (old && now > old.at) {
        const secs = (now - old.at) / 1000;
        byteRate = (bytesTotal - old.bytes) / secs;
        msgRate = (msgsTotal - old.msgs) / secs;
        if (byteRate > peakByteRate) peakByteRate = byteRate;
    }

    if (frame % TEXT_EVERY !== 0) return;

    // one status line: zones, voices, load
    const zs = [zoneText("LOWER", zones.lower), zoneText("UPPER", zones.upper)].filter(s => s).join("   ");
    const din = Math.round(100 * byteRate / DIN_BYTES_PER_SEC);
    let mode;
    if (zs) mode = zs + "  (" + ({ MCM: "from MCM", guess: "guessed: no MCM seen", menu: "set in the menu" })[zoneSource] + ")";
    else if (!autoMode) mode = "NO ZONES (set in the menu)";
    else {
        const used = Object.keys(noteChans);
        mode = used.length ? "PLAIN MIDI on ch" + used[0] + "  (no MPE seen)" : "AUTO: waiting for an MCM or notes";
    }
    setText(ui.status, "status", mode + "   |   " + Object.keys(voices).length + " voices   |   " +
        Math.round(msgRate) + " msg/s   DIN " + din + "%" + (frozen ? "   |   LOG FROZEN" : ""));

    // one warning line: only what went wrong, most audible first
    const d = diag;
    const w = [];
    const add = (n, label) => { if (n) w.push(label + " " + n); };
    add(d.stale, "old bend");
    add(d.missingInit, "no initial X/Y/Z");
    add(d.shared, "shared ch");
    add(d.onMaster, "note on master");
    add(d.outside, "outside zones");
    add(d.polyAT, "poly AT");
    add(d.orphanOff, "orphan off");
    add(d.retrig, "retrigger");
    add(d.mcmIgnored, "bad MCM");
    add(d.errors, "bad bytes");
    if (din > 90) w.push("DIN cable full");
    setText(ui.warn, "warn", w.length ? "!! " + w.join("   ") : (d.notes ? "no MPE problems in " + d.notes + " notes" : "waiting for notes ..."));

    if (logDirty) {
        logDirty = false;
        for (let i = 0; i < LOG_LINES; i++) {
            const r = logRing[i];
            setText(ui.log[i], "l" + i, r ? r.line : " ");
        }
    }
}

// ---------------------------------------------------------------- controls
function reset() { resetAll(); }
function clear() { logRing = []; capture = []; captureDropped = 0; logDirty = true; }
function freeze(v) { frozen = !!v; logDirty = true; }
function logexpr(v) { logExpr = !!v; }
function toconsole(v) { toConsole = !!v; }
function mrange(v) { memberRangeOverride = Math.max(0, Math.min(96, +v || 0)); }
function layout(v) { layoutChoice = Math.max(0, Math.min(4, v | 0)); applyLayout(layoutChoice); }
function viewrange(v) { viewRange = VIEW_RANGES[Math.max(0, Math.min(VIEW_RANGES.length - 1, v | 0))]; }
function releaseall() {
    const n = Object.keys(voices).length;
    voices = {};
    logEvent(lastTs, 1, "Panic", -1, n, "released " + n + " held voices from the patch (stuck notes)");
}

function writecsv(path) {
    const f = new File(String(path), "write", "TEXT");
    if (!f.isopen) { error("mpe-monitor: cannot open " + path + "\n"); return; }
    f.eof = 0;
    f.writeline("time_s,channel,role,type,note,value,text");
    const q = v => "\"" + String(v).replace(/"/g, "\"\"") + "\"";
    for (let i = 0; i < capture.length; i++) {
        const r = capture[i];
        f.writeline([((r.t - t0) / 1000).toFixed(6), r.ch, q(r.role), r.type, r.note < 0 ? "" : r.note, r.value, q(r.text)].join(","));
    }
    f.close();
    post("mpe-monitor: wrote " + capture.length + " events to " + path + "\n");
}

function anything() {
    post("mpe-monitor: unknown message " + messagename + "\n");
}
