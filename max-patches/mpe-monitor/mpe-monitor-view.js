// mpe-monitor-view.js
// MIT License, Copyright (c) 2026 AUDIO.OOO (https://audio.ooo). License text in README.md.
// The picture of mpe-monitor.maxpat: a [v8ui] (Max 9, modern JavaScript engine, ES6+).
// Keep the box the same size in patching and presentation view: v8ui reports
// mouse and redraw correctly only then.
//
// Top: the surface. One glowing dot per held note. x = pitch including bend
//      (a stem goes back to the struck key), y = CC74 slide, size = pressure.
// Bottom: 16 channel lanes. Lamp = note held, then the note, then meters
//      X (bend, from the middle), Y (slide) and Z (pressure).
//
// Input from mpe-monitor.js, about 30 times a second:
//   range lo hi
//   voices ch note pitch slide press alpha ...   (6 numbers per voice)
//   chans  role note held bend slide press ...   (6 numbers x 16 channels)

autowatch = 1;
inlets = 1;
outlets = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

// Colors from the audio.ooo Max palette (max-palette/palette.json): indigo screens and insets,
// lilac text, audio.ooo accents for the data. X bend = pink, Y slide = mint, Z pressure = yellow.
const SCREEN = [0.063, 0.051, 0.153];   // indigo-950 #100d27
const LANE = [0.106, 0.094, 0.216];     // indigo-900 #1b1837: rounded insets on the screen
const LANE_ALT = [0.063, 0.051, 0.153]; // indigo-950: black keys
const RULE = [0.290, 0.282, 0.439];     // indigo-700 #4a4870: lines, empty meters
const LILAC = [0.784, 0.710, 0.839];     // lilac-300 #c8b5d6: white keys, labels
const DIM = [0.431, 0.431, 0.580];      // indigo-600 #6e6e94: idle labels
const INK = [0.063, 0.051, 0.153];      // print on lit things
const YELLOW = [1.000, 0.827, 0.000];       // #ffd300 voices, held keys, Z
const HEADY = [1.000, 1.000, 0.600];         // #ffff99 note names
const PINK = [1.000, 0.600, 1.000];           // #ff99ff X, trails
const MINT = [0.400, 1.000, 0.600];           // #66ff99 Y, lamps
const WHITE = [1, 1, 1], BLACK = [0, 0, 0];

const LANES_H = 92;   // channel lanes at the bottom
const KEYS_H = 14;    // keyboard strip under the surface
const GAP = 10;
const TRAIL = 24;

let lo = 24, hi = 108;
let cur = [];       // voices of the latest frame
let lanes = [];     // 16 channel states
let trails = {};    // ch*128+note -> [[pitch, slide], ...]
const NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
const BLACK_KEY = [false, true, false, true, false, false, true, false, true, false, true, false];

function noteName(n) { return NAMES[n % 12] + (Math.floor(n / 12) - 2); } // 60 = C3

function rgb(g, c, a) { g.set_source_rgba(c[0], c[1], c[2], a === undefined ? 1 : a); }

// a rounded inset on the screen, like the synth's button blocks
function inset(g, x, y, w, h, r) {
    rgb(g, LANE); g.rectangle_rounded(x, y, w, h, 2 * r, 2 * r); g.fill(); // oval size = 2 x corner radius
}

// soft halo around a lit note
function glow(g, c, x, y, r) {
    rgb(g, c, 0.12); g.ellipse(x - r - 6, y - r - 6, 2 * r + 12, 2 * r + 12); g.fill();
    rgb(g, c, 0.22); g.ellipse(x - r - 3, y - r - 3, 2 * r + 6, 2 * r + 6); g.fill();
}

// ---------------------------------------------------------------- messages
function range(a, b) {
    lo = Math.max(0, Math.min(126, a | 0));
    hi = Math.max(lo + 1, Math.min(127, b | 0));
    mgraphics.redraw();
}

function voices(...a) {
    let next = [], live = {};
    for (let i = 0; i + 5 < a.length; i += 6) {
        let v = { ch: a[i] | 0, note: a[i + 1] | 0, pitch: a[i + 2], slide: a[i + 3], press: a[i + 4], alpha: a[i + 5] };
        next.push(v);
        if (v.alpha < 1) continue;
        let key = v.ch * 128 + v.note;
        live[key] = true;
        let t = trails[key] || (trails[key] = []);
        t.push([v.pitch, v.slide]);
        if (t.length > TRAIL) t.shift();
    }
    for (let k in trails) if (!live[k]) delete trails[k];
    cur = next;
    mgraphics.redraw();
}

function chans(...a) {
    let next = [];
    for (let i = 0; i + 5 < a.length; i += 6) {
        next.push({ role: a[i] | 0, note: a[i + 1] | 0, held: a[i + 2] | 0, bend: a[i + 3], slide: a[i + 4], press: a[i + 5] });
    }
    lanes = next;
    // redraw comes with the next "voices" frame
}

// ---------------------------------------------------------------- drawing
function boxSize() {
    if (mgraphics.size) return mgraphics.size;
    let r = box.rect;
    return [r[2] - r[0], r[3] - r[1]];
}

function paint() {
    let g = mgraphics;
    let sz = boxSize();
    let w = sz[0], h = sz[1];
    let surfH = h - LANES_H - GAP;

    rgb(g, SCREEN);
    g.rectangle(0, 0, w, h);
    g.fill();

    drawSurface(g, 0, 0, w, surfH);
    drawLanes(g, 0, surfH + GAP, w, LANES_H);
}

function drawSurface(g, bx, by, bw, bh) {
    inset(g, bx, by, bw, bh, 14);
    let x0 = bx + 10, y0 = by + 8, w = bw - 20, h = bh - 14; // inside the rounded corners
    let plotH = h - KEYS_H;
    let n = hi - lo + 1;
    let kw = w / n;
    let k, i;
    function xOf(p) { return x0 + (p - lo + 0.5) * kw; }
    function yOf(s) { return y0 + 4 + (1 - (s < 0 ? 64 : s) / 127) * (plotH - 8); }

    // black-key lanes and octave lines
    for (k = lo; k <= hi; k++) {
        let x = x0 + (k - lo) * kw;
        if (BLACK_KEY[k % 12]) {
            rgb(g, LANE_ALT);
            g.rectangle(x, y0, kw, plotH);
            g.fill();
        }
        if (k % 12 == 0) {
            rgb(g, RULE);
            g.set_line_width(1);
            g.move_to(x + 0.5, y0);
            g.line_to(x + 0.5, y0 + plotH);
            g.stroke();
        }
    }
    // slide = 64 guide
    rgb(g, RULE);
    g.set_line_width(1);
    for (let dx = x0; dx < x0 + w; dx += 8) {
        g.move_to(dx, yOf(64) + 0.5);
        g.line_to(dx + 4, yOf(64) + 0.5);
    }
    g.stroke();

    // keyboard strip
    let ky = y0 + plotH;
    let held = {};
    for (i = 0; i < cur.length; i++) if (cur[i].alpha >= 1) held[cur[i].note] = true;
    for (k = lo; k <= hi; k++) {
        let kx = x0 + (k - lo) * kw;
        if (held[k]) rgb(g, YELLOW);
        else if (BLACK_KEY[k % 12]) rgb(g, SCREEN);
        else rgb(g, LILAC);
        g.rectangle(kx, ky, kw, KEYS_H);
        g.fill();
    }
    rgb(g, BLACK);
    g.set_line_width(1);
    g.move_to(x0, ky + 0.5);
    g.line_to(x0 + w, ky + 0.5);
    g.stroke();
    g.select_font_face("Arial Bold");
    g.set_font_size(8);
    for (k = lo; k <= hi; k++) {
        if (k % 12 == 0 && kw * 12 > 36) {
            rgb(g, BLACK, 0.75);
            g.move_to(x0 + (k - lo) * kw + 2, ky + KEYS_H - 3);
            g.show_text(noteName(k));
        }
    }

    // trails
    for (let key in trails) {
        let tr = trails[key];
        g.set_line_width(2);
        for (i = 1; i < tr.length; i++) {
            rgb(g, PINK, 0.06 + 0.5 * i / tr.length);
            g.move_to(xOf(tr[i - 1][0]), yOf(tr[i - 1][1]));
            g.line_to(xOf(tr[i][0]), yOf(tr[i][1]));
            g.stroke();
        }
    }

    // voices
    g.set_font_size(10);
    for (i = 0; i < cur.length; i++) {
        let v = cur[i];
        let vx = xOf(v.pitch), vy = yOf(v.slide);
        let r = 5 + (v.press < 0 ? 0 : v.press) / 127 * 17;
        rgb(g, LILAC, 0.35 * v.alpha);
        g.set_line_width(1);
        g.move_to(xOf(v.note), ky);
        g.line_to(vx, vy);
        g.stroke();
        if (v.alpha >= 1) {
            glow(g, YELLOW, vx, vy, r);
            rgb(g, YELLOW);
            g.ellipse(vx - r, vy - r, 2 * r, 2 * r);
            g.fill();
            rgb(g, INK);
        } else {
            rgb(g, LILAC, v.alpha);
            g.set_line_width(1.5);
            g.ellipse(vx - r, vy - r, 2 * r, 2 * r);
            g.stroke();
        }
        let label = String(v.ch);
        let m = g.text_measure(label);
        g.move_to(vx - m[0] / 2, vy + 4);
        g.show_text(label);
    }

    if (cur.length == 0) {
        rgb(g, DIM);
        g.set_font_size(13);
        let msg = "play an MPE controller";
        let mm = g.text_measure(msg);
        g.move_to(x0 + (w - mm[0]) / 2, y0 + plotH / 2 - 4);
        g.show_text(msg);
        g.set_font_size(10);
        msg = "x = pitch with bend    y = slide (CC74)    size = pressure";
        mm = g.text_measure(msg);
        g.move_to(x0 + (w - mm[0]) / 2, y0 + plotH / 2 + 14);
        g.show_text(msg);
    }

}

function drawLanes(g, bx, by, bw, bh) {
    let x0 = bx + 2, y0 = by + 2, w = bw - 4, h = bh - 4;
    let cw = w / 16;
    let mw = 7, mh = 34, mg = 4;
    for (let c = 0; c < 16; c++) {
        let L = lanes[c] || { role: 0, note: -1, held: 0, bend: 0, slide: -1, press: -1 };
        let x = x0 + c * cw;
        let on = L.held > 0;
        let dim = L.role == 0 ? 0.3 : (on ? 1 : 0.55);

        inset(g, x + 2, y0, cw - 4, h, 8);

        // channel number, M for master, lamp for "note held"
        g.select_font_face("Arial Bold");
        g.set_font_size(12);
        rgb(g, on ? LILAC : DIM);
        g.move_to(x + 5, y0 + 13);
        let num = String(c + 1);
        g.show_text(num);
        if (L.role == 2) { rgb(g, PINK, 0.4 + 0.6 * dim); g.move_to(x + 8 + g.text_measure(num)[0], y0 + 13); g.show_text("M"); }
        let lx = x + cw - 10, ly = y0 + 8;
        if (on) { glow(g, MINT, lx, ly, 3); rgb(g, MINT); g.ellipse(lx - 4, ly - 4, 8, 8); g.fill(); }
        else { rgb(g, RULE); g.set_line_width(1); g.ellipse(lx - 4, ly - 4, 8, 8); g.stroke(); }

        // note (last note stays, dimmed)
        g.set_font_size(10);
        if (on) rgb(g, HEADY); else rgb(g, L.note < 0 ? RULE : DIM);
        g.move_to(x + 5, y0 + 27);
        g.show_text(L.note < 0 ? "-" : noteName(L.note) + (L.held > 1 ? " +" + (L.held - 1) : ""));

        // meters X Y Z
        let mx = x + (cw - (3 * mw + 2 * mg)) / 2, my = y0 + 34;
        meter(g, mx, my, mw, mh, L.bend, true, on, dim, PINK);
        meter(g, mx + mw + mg, my, mw, mh, L.slide < 0 ? -2 : L.slide / 127, false, on, dim, MINT);
        meter(g, mx + 2 * (mw + mg), my, mw, mh, L.press < 0 ? -2 : L.press / 127, false, on, dim, YELLOW);
        g.select_font_face("Arial");
        g.set_font_size(8);
        let labels = ["x", "y", "z"], lc = [PINK, MINT, YELLOW];
        for (let j = 0; j < 3; j++) {
            rgb(g, lc[j], 0.4 * dim + 0.3);
            g.move_to(mx + j * (mw + mg) + 1, my + mh + 10);
            g.show_text(labels[j]);
        }
    }
}

// v: 0..1 (or -1..1 when bipolar); -2 = nothing received yet
function meter(g, x, y, w, h, v, bipolar, on, dim, c) {
    rgb(g, RULE);
    g.set_line_width(1);
    g.rectangle(x + 0.5, y + 0.5, w - 1, h - 1);
    g.stroke();
    if (v < -1.5) return;
    rgb(g, c, on ? 1 : 0.35 * dim);
    if (bipolar) {
        let mid = y + h / 2;
        let len = Math.max(1, Math.abs(v) * h / 2);
        g.rectangle(x + 1, v >= 0 ? mid - len : mid, w - 2, len);
    } else {
        let len2 = Math.max(1, v * (h - 2));
        g.rectangle(x + 1, y + h - 1 - len2, w - 2, len2);
    }
    g.fill();
    if (bipolar) { rgb(g, LILAC, 0.5 * dim); g.move_to(x, y + h / 2); g.line_to(x + w, y + h / 2); g.stroke(); }
}

function onresize() { mgraphics.redraw(); }
