{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 1,
			"revision": 4,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			60.0,
			40.0,
			1110.0,
			1085.0
		],
		"bglocked": 0,
		"openinpresentation": 1,
		"default_fontsize": 11.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 1,
		"gridsize": [
			10.0,
			10.0
		],
		"gridsnaponopen": 1,
		"objectsnaponopen": 1,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"lefttoolbarpinned": 0,
		"toptoolbarpinned": 0,
		"righttoolbarpinned": 0,
		"bottomtoolbarpinned": 0,
		"toolbars_unpinned_last_save": 0,
		"tallnewobj": 0,
		"boxanimatetime": 200,
		"enablehscroll": 1,
		"enablevscroll": 1,
		"devicewidth": 0.0,
		"description": "MIDI / OSC Monitor: every MIDI and OSC message arriving at the computer, with rates, intervals, jitter, bursts, duplicates, MIDI clock BPM, the busiest keys and a filterable log with CSV export. Max 9.",
		"digest": "See every MIDI and OSC message, its rate and its timing",
		"tags": "midi osc monitor debug timing jitter",
		"style": "",
		"subpatcher_template": "",
		"assistshowspatchername": 0,
		"boxes": [
			{
				"box": {
					"patching_rect": [
						10,
						252,
						1020,
						84
					],
					"presentation": 1,
					"presentation_rect": [
						10,
						70,
						1020,
						100
					],
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"mode": 0,
					"background": 1,
					"bgcolor": [
						0.431373,
						0.266667,
						0.392157,
						1.0
					],
					"border": 2,
					"bordercolor": [
						0.254902,
						0.121569,
						0.227451,
						1.0
					],
					"rounded": 16,
					"id": "obj-1"
				}
			},
			{
				"box": {
					"patching_rect": [
						10,
						548,
						1020,
						800
					],
					"presentation": 1,
					"presentation_rect": [
						10,
						178,
						1020,
						800
					],
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"mode": 0,
					"background": 1,
					"bgcolor": [
						0.062745,
						0.05098,
						0.152941,
						1.0
					],
					"border": 6,
					"bordercolor": [
						0.431373,
						0.266667,
						0.392157,
						1.0
					],
					"rounded": 20,
					"id": "obj-2"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						12,
						420,
						38
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						12,
						420,
						38
					],
					"maxclass": "comment",
					"text": "MIDI / OSC MONITOR",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 28.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-3"
				}
			},
			{
				"box": {
					"patching_rect": [
						22,
						50,
						300,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						22,
						50,
						300,
						18
					],
					"maxclass": "comment",
					"text": "by audio.ooo",
					"textcolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-4"
				}
			},
			{
				"box": {
					"patching_rect": [
						440,
						20,
						580,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						440,
						28,
						580,
						18
					],
					"maxclass": "comment",
					"text": "every MIDI and OSC message, its rate and its timing",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-5"
				}
			},
			{
				"box": {
					"patching_rect": [
						440,
						40,
						580,
						33
					],
					"maxclass": "comment",
					"text": "Patching view: data flows top to bottom, 1 to 4.  Cmd+Option+E switches to the presentation.",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"linecount": 2,
					"id": "obj-6"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						84,
						960,
						20
					],
					"maxclass": "comment",
					"text": "1   INPUTS",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 13.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-7"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						104,
						960,
						19
					],
					"maxclass": "comment",
					"text": "Pick a MIDI input and an OSC port. [p midi-in] and [p osc-in] stamp every byte and message with cpuclock before the engine sees it.",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"linecount": 1,
					"id": "obj-8"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						122,
						80,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						166,
						76,
						120,
						18
					],
					"maxclass": "comment",
					"text": "MIDI IN",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-9"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						146,
						220,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						166,
						94,
						260,
						26
					],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"fontsize": 13.0,
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontface": 1,
					"bgfillcolor_type": "color",
					"bgfillcolor_color": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"bgcolor": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"rounded": 8.0,
					"items": [
						"all"
					],
					"hint": "MIDI input to watch. 'all' merges every input.",
					"id": "obj-10"
				}
			},
			{
				"box": {
					"patching_rect": [
						248,
						148,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						432,
						96,
						22,
						22
					],
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"bgcolor": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"blinkcolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"outlinecolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"hint": "rescan MIDI inputs",
					"id": "obj-11"
				}
			},
			{
				"box": {
					"patching_rect": [
						272,
						150,
						50,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						456,
						98,
						50,
						18
					],
					"maxclass": "comment",
					"text": "rescan",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-12"
				}
			},
			{
				"box": {
					"patching_rect": [
						520,
						122,
						80,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						520,
						76,
						120,
						18
					],
					"maxclass": "comment",
					"text": "OSC PORT",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-13"
				}
			},
			{
				"box": {
					"patching_rect": [
						520,
						146,
						70,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						520,
						94,
						70,
						26
					],
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"fontsize": 14.0,
					"fontface": 1,
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"tricolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"bgcolor": [
						1.0,
						1.0,
						1.0,
						0.0
					],
					"minimum": 1,
					"maximum": 65535,
					"hint": "UDP port for OSC (all interfaces). Default 9000.",
					"id": "obj-14"
				}
			},
			{
				"box": {
					"patching_rect": [
						594,
						151,
						150,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						594,
						99,
						150,
						18
					],
					"maxclass": "comment",
					"text": "UDP, all interfaces",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-15"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadmess 9000",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						118,
						90,
						22.0
					],
					"id": "obj-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p midi-in",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20,
						190,
						250,
						22.0
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 1,
							"revision": 4,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							100.0,
							820.0,
							380.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							10.0,
							10.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"patching_rect": [
										20,
										6,
										700,
										20
									],
									"maxclass": "comment",
									"text": "MIDI IN  -  read the bytes, stamp them, list the devices",
									"textcolor": [
										1.0,
										1.0,
										0.6,
										1.0
									],
									"fontsize": 13.0,
									"fontname": "Arial",
									"fontface": 1,
									"numinlets": 1,
									"numoutlets": 0,
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 1,
									"comment": "device name from the MIDI IN menu",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										36.0,
										30.0,
										30.0
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"patching_rect": [
										70,
										42,
										300,
										19
									],
									"maxclass": "comment",
									"text": "a) the menu choice selects the input",
									"textcolor": [
										0.784314,
										0.709804,
										0.839216,
										1.0
									],
									"fontsize": 10.0,
									"fontname": "Arial",
									"fontface": 0,
									"numinlets": 1,
									"numoutlets": 0,
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tosymbol",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										80,
										70,
										22.0
									],
									"id": "obj-4"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t s s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										110,
										50,
										22.0
									],
									"id": "obj-5"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend port",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										140,
										85,
										22.0
									],
									"id": "obj-6"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend selected",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										350,
										140,
										105,
										22.0
									],
									"id": "obj-7"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "xmidiin all",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"int",
										""
									],
									"patching_rect": [
										20,
										180,
										100,
										22.0
									],
									"id": "obj-8"
								}
							},
							{
								"box": {
									"patching_rect": [
										140,
										176,
										200,
										33
									],
									"maxclass": "comment",
									"text": "b) raw bytes one at a time; the right outlet names the sending device",
									"textcolor": [
										0.784314,
										0.709804,
										0.839216,
										1.0
									],
									"fontsize": 10.0,
									"fontname": "Arial",
									"fontface": 0,
									"numinlets": 1,
									"numoutlets": 0,
									"linecount": 2,
									"id": "obj-9"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t i b",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"int",
										"bang"
									],
									"patching_rect": [
										20,
										220,
										50,
										22.0
									],
									"id": "obj-10"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "cpuclock",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"patching_rect": [
										130,
										250,
										65,
										22.0
									],
									"id": "obj-11"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend ts",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										130,
										280,
										75,
										22.0
									],
									"id": "obj-12"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend midi",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										280,
										85,
										22.0
									],
									"id": "obj-13"
								}
							},
							{
								"box": {
									"patching_rect": [
										220,
										240,
										120,
										60
									],
									"maxclass": "comment",
									"text": "c) [t i b] fires right to left, so 'ts <ms>' always comes before 'midi <byte>'",
									"textcolor": [
										0.784314,
										0.709804,
										0.839216,
										1.0
									],
									"fontsize": 10.0,
									"fontname": "Arial",
									"fontface": 0,
									"numinlets": 1,
									"numoutlets": 0,
									"linecount": 4,
									"id": "obj-14"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"index": 1,
									"comment": "to the engine: ts, midi, port, selected",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20,
										330,
										30.0,
										30.0
									],
									"id": "obj-15"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 2,
									"comment": "bang: rescan MIDI inputs",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										470,
										36.0,
										30.0,
										30.0
									],
									"id": "obj-16"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadbang",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"bang"
									],
									"patching_rect": [
										520,
										76,
										60,
										22.0
									],
									"id": "obj-17"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b b b",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"bang",
										"bang",
										"bang"
									],
									"patching_rect": [
										470,
										110,
										80,
										22.0
									],
									"id": "obj-18"
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										470,
										150,
										30,
										22.0
									],
									"id": "obj-19"
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "insert 0 all",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										510,
										150,
										80,
										22.0
									],
									"id": "obj-20"
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "-1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										600,
										150,
										30,
										22.0
									],
									"id": "obj-21"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "midiinfo",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										600,
										190,
										60,
										22.0
									],
									"id": "obj-22"
								}
							},
							{
								"box": {
									"patching_rect": [
										620,
										36,
										180,
										89
									],
									"maxclass": "comment",
									"text": "d) on load and on rescan: midiinfo lists the inputs, 'insert 0 all' puts 'all' on top, '0' selects it, which also feeds a)",
									"textcolor": [
										0.784314,
										0.709804,
										0.839216,
										1.0
									],
									"fontsize": 10.0,
									"fontname": "Arial",
									"fontface": 0,
									"numinlets": 1,
									"numoutlets": 0,
									"linecount": 6,
									"id": "obj-23"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"index": 2,
									"comment": "to the MIDI IN menu",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										470,
										330,
										30.0,
										30.0
									],
									"id": "obj-24"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										1
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										2
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-24",
										0
									],
									"midpoints": [
										514.0,
										318.0,
										479.0,
										318.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-24",
										0
									],
									"midpoints": [
										604.0,
										318.0,
										479.0,
										318.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										1
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										1
									],
									"destination": [
										"obj-15",
										0
									],
									"midpoints": [
										116.0,
										318.0,
										29.0,
										318.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-15",
										0
									],
									"midpoints": [
										134.0,
										318.0,
										29.0,
										318.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-15",
										0
									],
									"midpoints": [
										354.0,
										318.0,
										29.0,
										318.0
									]
								}
							}
						],
						"dependency_cache": [],
						"autosave": 0,
						"bgcolor": [
							0.207843,
							0.2,
							0.34902,
							1.0
						],
						"editing_bgcolor": [
							0.207843,
							0.2,
							0.34902,
							1.0
						]
					},
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"tags": ""
					},
					"id": "obj-17"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p osc-in",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						520,
						190,
						160,
						22.0
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 1,
							"revision": 4,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							120.0,
							120.0,
							560.0,
							380.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							10.0,
							10.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"patching_rect": [
										20,
										6,
										600,
										20
									],
									"maxclass": "comment",
									"text": "OSC IN  -  receive UDP, stamp each message",
									"textcolor": [
										1.0,
										1.0,
										0.6,
										1.0
									],
									"fontsize": 13.0,
									"fontname": "Arial",
									"fontface": 1,
									"numinlets": 1,
									"numoutlets": 0,
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 1,
									"comment": "UDP port (int)",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										36.0,
										30.0,
										30.0
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"patching_rect": [
										70,
										42,
										300,
										19
									],
									"maxclass": "comment",
									"text": "a) a new port re-opens udpreceive and tells the engine",
									"textcolor": [
										0.784314,
										0.709804,
										0.839216,
										1.0
									],
									"fontsize": 10.0,
									"fontname": "Arial",
									"fontface": 0,
									"numinlets": 1,
									"numoutlets": 0,
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t i i",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"int",
										"int"
									],
									"patching_rect": [
										20,
										80,
										50,
										22.0
									],
									"id": "obj-4"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend port",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										120,
										85,
										22.0
									],
									"id": "obj-5"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend oscport",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										300,
										120,
										105,
										22.0
									],
									"id": "obj-6"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadbang",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"bang"
									],
									"patching_rect": [
										120,
										120,
										60,
										22.0
									],
									"id": "obj-7"
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "maxqueuesize 4096",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										120,
										150,
										120,
										22.0
									],
									"id": "obj-8"
								}
							},
							{
								"box": {
									"patching_rect": [
										250,
										152,
										270,
										33
									],
									"maxclass": "comment",
									"text": "b) a bigger queue, so bursts are not lost before Max sees them",
									"textcolor": [
										0.784314,
										0.709804,
										0.839216,
										1.0
									],
									"fontsize": 10.0,
									"fontname": "Arial",
									"fontface": 0,
									"numinlets": 1,
									"numoutlets": 0,
									"linecount": 2,
									"id": "obj-9"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "udpreceive 9000",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										190,
										100,
										22.0
									],
									"id": "obj-10"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t l b",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"bang"
									],
									"patching_rect": [
										20,
										220,
										50,
										22.0
									],
									"id": "obj-11"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "cpuclock",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"patching_rect": [
										130,
										250,
										65,
										22.0
									],
									"id": "obj-12"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend ts",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										130,
										280,
										75,
										22.0
									],
									"id": "obj-13"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend osc",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										280,
										80,
										22.0
									],
									"id": "obj-14"
								}
							},
							{
								"box": {
									"patching_rect": [
										320,
										236,
										230,
										47
									],
									"maxclass": "comment",
									"text": "c) [t l b] fires right to left: 'ts <ms>' before 'osc <address> <args>'",
									"textcolor": [
										0.784314,
										0.709804,
										0.839216,
										1.0
									],
									"fontsize": 10.0,
									"fontname": "Arial",
									"fontface": 0,
									"numinlets": 1,
									"numoutlets": 0,
									"linecount": 2,
									"id": "obj-15"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"index": 1,
									"comment": "to the engine: ts, osc, oscport",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20,
										330,
										30.0,
										30.0
									],
									"id": "obj-16"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-10",
										0
									],
									"midpoints": [
										124.0,
										180.0,
										24.0,
										180.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-14",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										1
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-16",
										0
									],
									"midpoints": [
										134.0,
										318.0,
										29.0,
										318.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-16",
										0
									],
									"midpoints": [
										304.0,
										318.0,
										29.0,
										318.0
									]
								}
							}
						],
						"dependency_cache": [],
						"autosave": 0,
						"bgcolor": [
							0.207843,
							0.2,
							0.34902,
							1.0
						],
						"editing_bgcolor": [
							0.207843,
							0.2,
							0.34902,
							1.0
						]
					},
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"tags": ""
					},
					"id": "obj-18"
				}
			},
			{
				"box": {
					"patching_rect": [
						700,
						190,
						320,
						33
					],
					"maxclass": "comment",
					"text": "both outlets of stamped data go to the engine (3); the right outlet of [p midi-in] fills the menu",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"linecount": 2,
					"id": "obj-19"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						228,
						150,
						20
					],
					"maxclass": "comment",
					"text": "2   CONTROLS",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 13.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-20"
				}
			},
			{
				"box": {
					"patching_rect": [
						190,
						231,
						830,
						19
					],
					"maxclass": "comment",
					"text": "Each control sits right above its own inlet of [p to-engine], which turns it into an engine message. Hover a control for its hint.",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-21"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						308,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						76,
						120,
						18
					],
					"maxclass": "comment",
					"text": "SOURCE",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-22"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						280,
						100,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						94,
						130,
						26
					],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"fontsize": 13.0,
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontface": 1,
					"bgfillcolor_type": "color",
					"bgfillcolor_color": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"bgcolor": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"rounded": 8.0,
					"items": [
						"MIDI",
						"only",
						",",
						"OSC",
						"only",
						",",
						"MIDI",
						"+",
						"OSC"
					],
					"hint": "what to watch: MIDI, OSC or both",
					"id": "obj-23"
				}
			},
			{
				"box": {
					"patching_rect": [
						128,
						283,
						20,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						140,
						20,
						20
					],
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"bgcolor": [
						1.0,
						1.0,
						1.0,
						0.0
					],
					"checkedcolor": [
						0.4,
						1.0,
						0.6,
						1.0
					],
					"uncheckedcolor": [
						0.784314,
						0.709804,
						0.839216,
						0.5
					],
					"hint": "stop the log scrolling. Statistics keep running.",
					"id": "obj-24"
				}
			},
			{
				"box": {
					"patching_rect": [
						138,
						308,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						44,
						141,
						80,
						18
					],
					"maxclass": "comment",
					"text": "freeze log",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-25"
				}
			},
			{
				"box": {
					"patching_rect": [
						236,
						283,
						20,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						130,
						140,
						20,
						20
					],
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"bgcolor": [
						1.0,
						1.0,
						1.0,
						0.0
					],
					"checkedcolor": [
						0.4,
						1.0,
						0.6,
						1.0
					],
					"uncheckedcolor": [
						0.784314,
						0.709804,
						0.839216,
						0.5
					],
					"hint": "keep MIDI clock and active sensing out of the log",
					"id": "obj-26"
				}
			},
			{
				"box": {
					"patching_rect": [
						246,
						308,
						106,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						154,
						141,
						180,
						18
					],
					"maxclass": "comment",
					"text": "hide clock / active sensing",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-27"
				}
			},
			{
				"box": {
					"patching_rect": [
						344,
						283,
						20,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						340,
						140,
						20,
						20
					],
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"bgcolor": [
						1.0,
						1.0,
						1.0,
						0.0
					],
					"checkedcolor": [
						0.4,
						1.0,
						0.6,
						1.0
					],
					"uncheckedcolor": [
						0.784314,
						0.709804,
						0.839216,
						0.5
					],
					"hint": "print each log line to the Max Console",
					"id": "obj-28"
				}
			},
			{
				"box": {
					"patching_rect": [
						354,
						308,
						106,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						364,
						141,
						140,
						18
					],
					"maxclass": "comment",
					"text": "print to Max Console",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-29"
				}
			},
			{
				"box": {
					"patching_rect": [
						462,
						308,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						520,
						141,
						100,
						18
					],
					"maxclass": "comment",
					"text": "MIDI channel",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-30"
				}
			},
			{
				"box": {
					"patching_rect": [
						452,
						280,
						46,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						608,
						136,
						46,
						26
					],
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"fontsize": 14.0,
					"fontface": 1,
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"tricolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"bgcolor": [
						1.0,
						1.0,
						1.0,
						0.0
					],
					"minimum": 0,
					"maximum": 16,
					"hint": "show only this MIDI channel (0 = all)",
					"id": "obj-31"
				}
			},
			{
				"box": {
					"patching_rect": [
						500,
						285,
						50,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						660,
						141,
						50,
						18
					],
					"maxclass": "comment",
					"text": "0 = all",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-32"
				}
			},
			{
				"box": {
					"patching_rect": [
						570,
						308,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						740,
						141,
						60,
						18
					],
					"maxclass": "comment",
					"text": "FILTER",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-33"
				}
			},
			{
				"box": {
					"patching_rect": [
						560,
						280,
						100,
						24
					],
					"presentation": 1,
					"presentation_rect": [
						790,
						137,
						180,
						24
					],
					"maxclass": "textedit",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"keymode": 1,
					"lines": 1,
					"outputmode": 1,
					"fontsize": 12.0,
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"bgcolor": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"border": 0,
					"rounded": 8.0,
					"hint": "type text, press Return: only log lines containing it (case-insensitive)",
					"id": "obj-34"
				}
			},
			{
				"box": {
					"patching_rect": [
						668,
						281,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						976,
						138,
						22,
						22
					],
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"bgcolor": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"blinkcolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"outlinecolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"hint": "clear the text filter",
					"id": "obj-35"
				}
			},
			{
				"box": {
					"patching_rect": [
						678,
						308,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						1000,
						140,
						34,
						18
					],
					"maxclass": "comment",
					"text": "clear",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-36"
				}
			},
			{
				"box": {
					"patching_rect": [
						776,
						308,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						776,
						76,
						80,
						18
					],
					"maxclass": "comment",
					"text": "RESET",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-37"
				}
			},
			{
				"box": {
					"patching_rect": [
						776,
						280,
						26,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						776,
						94,
						26,
						26
					],
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"bgcolor": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"blinkcolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"outlinecolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"hint": "reset statistics, log and capture",
					"id": "obj-38"
				}
			},
			{
				"box": {
					"patching_rect": [
						884,
						308,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						846,
						76,
						90,
						18
					],
					"maxclass": "comment",
					"text": "CLEAR LOG",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-39"
				}
			},
			{
				"box": {
					"patching_rect": [
						884,
						280,
						26,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						846,
						94,
						26,
						26
					],
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"bgcolor": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"blinkcolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"outlinecolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"hint": "clear the log and the CSV capture",
					"id": "obj-40"
				}
			},
			{
				"box": {
					"patching_rect": [
						992,
						308,
						60,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						936,
						76,
						90,
						18
					],
					"maxclass": "comment",
					"text": "SAVE CSV",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-41"
				}
			},
			{
				"box": {
					"patching_rect": [
						992,
						280,
						26,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						936,
						94,
						26,
						26
					],
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"bgcolor": [
						0.513725,
						0.341176,
						0.470588,
						1.0
					],
					"blinkcolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"outlinecolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"hint": "save every logged message as CSV",
					"id": "obj-42"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadmess 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						256,
						75,
						22.0
					],
					"id": "obj-43"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadmess 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						236,
						256,
						75,
						22.0
					],
					"id": "obj-44"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b b",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						"bang"
					],
					"patching_rect": [
						668,
						332,
						40,
						22.0
					],
					"id": "obj-45"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "clear",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						610,
						332,
						40,
						22.0
					],
					"id": "obj-46"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p to-engine",
					"numinlets": 10,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						364,
						1000,
						22.0
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 1,
							"revision": 4,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							120.0,
							120.0,
							1140.0,
							270.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							10.0,
							10.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "outlet",
									"index": 1,
									"comment": "to [v8 midi-osc-monitor.js]",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20,
										184,
										30.0,
										30.0
									],
									"id": "obj-1"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 1,
									"comment": "source menu: 0 MIDI, 1 OSC, 2 both",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend setmode",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										80,
										100,
										22.0
									],
									"id": "obj-3"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 2,
									"comment": "freeze the log",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										130,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-4"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend freeze",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										130,
										80,
										100,
										22.0
									],
									"id": "obj-5"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 3,
									"comment": "hide clock and active sensing",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										240,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-6"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend hidert",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										240,
										80,
										100,
										22.0
									],
									"id": "obj-7"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 4,
									"comment": "print each log line to the Max Console",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										350,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-8"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend toconsole",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										350,
										80,
										100,
										22.0
									],
									"id": "obj-9"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 5,
									"comment": "MIDI channel filter, 0 = all",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										460,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-10"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend chan",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										460,
										80,
										100,
										22.0
									],
									"id": "obj-11"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 6,
									"comment": "text filter (from the text field)",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										570,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-12"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend filter",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										570,
										80,
										100,
										22.0
									],
									"id": "obj-13"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 7,
									"comment": "bang: clear the text filter",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										680,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-14"
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "filter",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										680,
										80,
										70,
										22.0
									],
									"id": "obj-15"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 8,
									"comment": "bang: reset everything",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										790,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-16"
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "reset",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										790,
										80,
										70,
										22.0
									],
									"id": "obj-17"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 9,
									"comment": "bang: clear the log",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										900,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-18"
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "clear",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										900,
										80,
										70,
										22.0
									],
									"id": "obj-19"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 10,
									"comment": "bang: save CSV",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1010,
										20.0,
										30.0,
										30.0
									],
									"id": "obj-20"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "savedialog",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"bang"
									],
									"patching_rect": [
										1010,
										80,
										75,
										22.0
									],
									"id": "obj-21"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend writecsv",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1010,
										120,
										105,
										22.0
									],
									"id": "obj-22"
								}
							},
							{
								"box": {
									"patching_rect": [
										60,
										190,
										1000,
										20
									],
									"maxclass": "comment",
									"text": "CONTROLS TO ENGINE  -  one inlet per control, in the same order as in the main patch",
									"textcolor": [
										1.0,
										1.0,
										0.6,
										1.0
									],
									"fontsize": 13.0,
									"fontname": "Arial",
									"fontface": 1,
									"numinlets": 1,
									"numoutlets": 0,
									"id": "obj-23"
								}
							},
							{
								"box": {
									"patching_rect": [
										60,
										212,
										1000,
										33
									],
									"maxclass": "comment",
									"text": "Numbers and text get a message name with [prepend], bangs send a fixed message, save CSV asks for a file first. Everything merges into the one outlet to [v8 midi-osc-monitor.js].",
									"textcolor": [
										0.784314,
										0.709804,
										0.839216,
										1.0
									],
									"fontsize": 10.0,
									"fontname": "Arial",
									"fontface": 0,
									"numinlets": 1,
									"numoutlets": 0,
									"linecount": 2,
									"id": "obj-24"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										134.0,
										170.0,
										29.0,
										170.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										244.0,
										170.0,
										29.0,
										170.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										354.0,
										170.0,
										29.0,
										170.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										464.0,
										170.0,
										29.0,
										170.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										574.0,
										170.0,
										29.0,
										170.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										684.0,
										170.0,
										29.0,
										170.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										794.0,
										170.0,
										29.0,
										170.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										904.0,
										170.0,
										29.0,
										170.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										1014.0,
										170.0,
										29.0,
										170.0
									]
								}
							}
						],
						"dependency_cache": [],
						"autosave": 0,
						"bgcolor": [
							0.207843,
							0.2,
							0.34902,
							1.0
						],
						"editing_bgcolor": [
							0.207843,
							0.2,
							0.34902,
							1.0
						]
					},
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"tags": ""
					},
					"id": "obj-47"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						400,
						960,
						20
					],
					"maxclass": "comment",
					"text": "3   ENGINE",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 13.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-48"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						420,
						960,
						34
					],
					"maxclass": "comment",
					"text": "[v8 midi-osc-monitor.js] decodes MIDI (running status, SysEx) and OSC, keeps rates, intervals, jitter, bursts, duplicates and the busiest keys, and writes the text lines in (4) by their scripting names (wl_hdr, wl_big, wl_stat0-9, wl_top0-7, wl_log0-23). Its outlet draws the rate graph.",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"linecount": 2,
					"id": "obj-49"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 midi-osc-monitor.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						470,
						220,
						22.0
					],
					"varname": "monitor_engine",
					"filename": "midi-osc-monitor.js",
					"textfile": {
						"filename": "midi-osc-monitor.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"saved_object_attributes": {
						"parameter_enable": 0
					},
					"id": "obj-50"
				}
			},
			{
				"box": {
					"patching_rect": [
						250,
						471,
						500,
						19
					],
					"maxclass": "comment",
					"text": "Max 9 [v8]. Double-click to read the code: every part is commented.",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-51"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						506,
						960,
						20
					],
					"maxclass": "comment",
					"text": "4   DISPLAY",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 13.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-52"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						526,
						960,
						19
					],
					"maxclass": "comment",
					"text": "What the presentation shows: one dark screen. The engine sets the text lines; its outlet feeds the rate graph (multislider).",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"linecount": 1,
					"id": "obj-53"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						558,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						188,
						992,
						19
					],
					"maxclass": "comment",
					"text": "watching: MIDI + OSC",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_hdr",
					"id": "obj-54"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						582,
						230,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						212,
						230,
						18
					],
					"maxclass": "comment",
					"text": "RATE  (ALL WATCHED SOURCES)",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-55"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						598,
						230,
						34
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						228,
						230,
						34
					],
					"maxclass": "comment",
					"text": "0.0 msg/s",
					"textcolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"fontsize": 24.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_big",
					"id": "obj-56"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						632,
						230,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						262,
						230,
						18
					],
					"maxclass": "comment",
					"text": "last 24 s",
					"textcolor": [
						0.619608,
						0.533333,
						0.682353,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-57"
				}
			},
			{
				"box": {
					"patching_rect": [
						262,
						584,
						754,
						64
					],
					"presentation": 1,
					"presentation_rect": [
						262,
						214,
						754,
						64
					],
					"maxclass": "multislider",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 0,
					"ignoreclick": 1,
					"setminmax": [
						0.0,
						10.0
					],
					"setstyle": 1,
					"size": 120,
					"bgcolor": [
						0.105882,
						0.094118,
						0.215686,
						1.0
					],
					"slidercolor": [
						1.0,
						0.827451,
						0.0,
						1.0
					],
					"id": "obj-58"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						654,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						284,
						992,
						19
					],
					"maxclass": "comment",
					"text": "rates over the last 1 s  |  interval from cpuclock at arrival  |  jitter = std dev of the last 256 intervals  |  burst = within 10 ms",
					"textcolor": [
						0.619608,
						0.533333,
						0.682353,
						1.0
					],
					"fontsize": 10.0,
					"fontname": "Arial",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-59"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						676,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						306,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.4,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat0",
					"id": "obj-60"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						691,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						321,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat1",
					"id": "obj-61"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						706,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						336,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat2",
					"id": "obj-62"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						721,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						351,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat3",
					"id": "obj-63"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						744,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						374,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.4,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat4",
					"id": "obj-64"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						759,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						389,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat5",
					"id": "obj-65"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						774,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						404,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat6",
					"id": "obj-66"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						789,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						419,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat7",
					"id": "obj-67"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						812,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						442,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_top0",
					"id": "obj-68"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						827,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						457,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_top1",
					"id": "obj-69"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						842,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						472,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_top2",
					"id": "obj-70"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						857,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						487,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_top3",
					"id": "obj-71"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						872,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						502,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_top4",
					"id": "obj-72"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						887,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						517,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_top5",
					"id": "obj-73"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						902,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						532,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_top6",
					"id": "obj-74"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						917,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						547,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.933333,
						0.890196,
						0.968627,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_top7",
					"id": "obj-75"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						934,
						490,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						564,
						490,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat8",
					"id": "obj-76"
				}
			},
			{
				"box": {
					"patching_rect": [
						520,
						934,
						496,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						520,
						564,
						496,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_stat9",
					"id": "obj-77"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						958,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						588,
						992,
						19
					],
					"maxclass": "comment",
					"text": "LOG   newest on top  |  d = since previous message from the same source  |  dk = since previous message on the same key",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-78"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						974,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						604,
						992,
						19
					],
					"maxclass": "comment",
					"text": "   time s  src   MIDI: ch, message, raw bytes  |  OSC: address, tags, args          d ms    dk ms   device / port",
					"textcolor": [
						0.619608,
						0.533333,
						0.682353,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-79"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						992,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						622,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log0",
					"id": "obj-80"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1006,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						636,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log1",
					"id": "obj-81"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1020,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						650,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log2",
					"id": "obj-82"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1034,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						664,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log3",
					"id": "obj-83"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1048,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						678,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log4",
					"id": "obj-84"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1062,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						692,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log5",
					"id": "obj-85"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1076,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						706,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log6",
					"id": "obj-86"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1090,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						720,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log7",
					"id": "obj-87"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1104,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						734,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log8",
					"id": "obj-88"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1118,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						748,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log9",
					"id": "obj-89"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1132,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						762,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log10",
					"id": "obj-90"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1146,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						776,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log11",
					"id": "obj-91"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1160,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						790,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log12",
					"id": "obj-92"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1174,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						804,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log13",
					"id": "obj-93"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1188,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						818,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log14",
					"id": "obj-94"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1202,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						832,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log15",
					"id": "obj-95"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1216,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						846,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log16",
					"id": "obj-96"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1230,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						860,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log17",
					"id": "obj-97"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1244,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						874,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log18",
					"id": "obj-98"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1258,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						888,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log19",
					"id": "obj-99"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1272,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						902,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log20",
					"id": "obj-100"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1286,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						916,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log21",
					"id": "obj-101"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1300,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						930,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log22",
					"id": "obj-102"
				}
			},
			{
				"box": {
					"patching_rect": [
						24,
						1314,
						992,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						24,
						944,
						992,
						19
					],
					"maxclass": "comment",
					"text": " ",
					"textcolor": [
						0.784314,
						0.709804,
						0.839216,
						1.0
					],
					"fontsize": 11.0,
					"fontname": "Courier New",
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_log23",
					"id": "obj-103"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-10",
						1
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-11",
						0
					],
					"destination": [
						"obj-17",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						0
					],
					"destination": [
						"obj-50",
						0
					],
					"midpoints": [
						24.0,
						220.0,
						8.0,
						220.0,
						8.0,
						461.0,
						24.0,
						461.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						1
					],
					"destination": [
						"obj-10",
						0
					],
					"midpoints": [
						266.0,
						220.0,
						480.0,
						220.0,
						480.0,
						141.0,
						24.0,
						141.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-14",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-50",
						0
					],
					"midpoints": [
						524.0,
						224.0,
						1036.0,
						224.0,
						1036.0,
						463.0,
						24.0,
						463.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-23",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-44",
						0
					],
					"destination": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-23",
						0
					],
					"destination": [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-47",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						0
					],
					"destination": [
						"obj-47",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						0
					],
					"destination": [
						"obj-47",
						3
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-31",
						0
					],
					"destination": [
						"obj-47",
						4
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-47",
						5
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						1
					],
					"destination": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						0
					],
					"destination": [
						"obj-34",
						0
					],
					"midpoints": [
						614.0,
						358.0,
						552.0,
						358.0,
						552.0,
						275.0,
						564.0,
						275.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						0
					],
					"destination": [
						"obj-47",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-38",
						0
					],
					"destination": [
						"obj-47",
						7
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-40",
						0
					],
					"destination": [
						"obj-47",
						8
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-47",
						9
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-47",
						0
					],
					"destination": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-58",
						0
					],
					"midpoints": [
						24.0,
						498.0,
						13.0,
						498.0,
						13.0,
						581.0,
						266.0,
						581.0
					]
				}
			}
		],
		"dependency_cache": [],
		"autosave": 0,
		"bgcolor": [
			0.207843,
			0.2,
			0.34902,
			1.0
		],
		"editing_bgcolor": [
			0.207843,
			0.2,
			0.34902,
			1.0
		]
	}
}