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
			100.0,
			80.0,
			930.0,
			800.0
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
		"description": "MPE Monitor: every MPE voice (pitch with bend, CC74 slide, channel pressure) on a surface and in 16 channel lanes, zones from MPE Configuration Messages, bend range from RPN 0, and one line of MPE warnings. Max 9.",
		"digest": "See what an MPE controller really sends",
		"tags": "mpe midi monitor debug expression",
		"style": "",
		"subpatcher_template": "",
		"assistshowspatchername": 0,
		"boxes": [
			{
				"box": {
					"patching_rect": [
						10,
						272,
						820,
						56
					],
					"presentation": 1,
					"presentation_rect": [
						10,
						70,
						820,
						58
					],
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
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"mode": 0,
					"background": 1,
					"id": "obj-1"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						12,
						300,
						38
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						12,
						300,
						38
					],
					"maxclass": "comment",
					"text": "MPE MONITOR",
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
					"id": "obj-2"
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
					"id": "obj-3"
				}
			},
			{
				"box": {
					"patching_rect": [
						330,
						20,
						490,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						330,
						28,
						490,
						18
					],
					"maxclass": "comment",
					"text": "what your MPE controller really sends",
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
					"id": "obj-4"
				}
			},
			{
				"box": {
					"patching_rect": [
						330,
						40,
						490,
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
					"id": "obj-5"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						84,
						780,
						20
					],
					"maxclass": "comment",
					"text": "1   MIDI IN",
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
					"id": "obj-6"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						104,
						780,
						19
					],
					"maxclass": "comment",
					"text": "Pick an input. [p midi-in] lists the devices for the menu and stamps every incoming byte with cpuclock before the engine sees it.",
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
					"id": "obj-7"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						126,
						80,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						76,
						200,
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
					"id": "obj-8"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						144,
						220,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						94,
						220,
						26
					],
					"hint": "MIDI input to watch. 'all' merges every input.",
					"items": [
						"all"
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
					"id": "obj-9"
				}
			},
			{
				"box": {
					"patching_rect": [
						248,
						146,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						248,
						96,
						22,
						22
					],
					"hint": "rescan MIDI inputs",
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
					"id": "obj-10"
				}
			},
			{
				"box": {
					"patching_rect": [
						270,
						148,
						50,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						270,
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
					"id": "obj-11"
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
						186,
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
					"id": "obj-12"
				}
			},
			{
				"box": {
					"patching_rect": [
						290,
						186,
						520,
						19
					],
					"maxclass": "comment",
					"text": "left: stamped bytes to the engine (3)    right: device list back to the menu",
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
					"id": "obj-13"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						232,
						780,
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
					"id": "obj-14"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						252,
						780,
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
					"linecount": 1,
					"id": "obj-15"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						278,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						330,
						76,
						200,
						18
					],
					"maxclass": "comment",
					"text": "ZONES",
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
					"id": "obj-16"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						296,
						98,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						330,
						94,
						210,
						26
					],
					"items": [
						"auto",
						",",
						"lower",
						"15",
						",",
						"upper",
						"15",
						",",
						"lower",
						"7",
						"+",
						"upper",
						"7",
						",",
						"no",
						"zones"
					],
					"hint": "auto: plain MIDI until notes use two or more channels, then a guessed MPE zone. An MPE Configuration Message from the controller always wins.",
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
					"id": "obj-17"
				}
			},
			{
				"box": {
					"patching_rect": [
						123,
						278,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						560,
						76,
						200,
						18
					],
					"maxclass": "comment",
					"text": "MEMBER BEND",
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
					"id": "obj-18"
				}
			},
			{
				"box": {
					"patching_rect": [
						123,
						296,
						46,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						560,
						94,
						50,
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
					"minimum": 0,
					"maximum": 96,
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
					"hint": "Member pitch bend range in semitones. 0 = from RPN 0, else 48.",
					"id": "obj-19"
				}
			},
			{
				"box": {
					"patching_rect": [
						171,
						301,
						56,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						612,
						99,
						70,
						18
					],
					"maxclass": "comment",
					"text": "st  0 = auto",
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
					"id": "obj-20"
				}
			},
			{
				"box": {
					"patching_rect": [
						227,
						300,
						18,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						70,
						546,
						18,
						18
					],
					"hint": "stop the log scrolling. Counters keep running.",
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
					"id": "obj-21"
				}
			},
			{
				"box": {
					"patching_rect": [
						227,
						278,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						90,
						546,
						110,
						18
					],
					"maxclass": "comment",
					"text": "freeze",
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
					"id": "obj-22"
				}
			},
			{
				"box": {
					"patching_rect": [
						330,
						300,
						18,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						150,
						546,
						18,
						18
					],
					"hint": "also log each bend, slide and pressure message (busy)",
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
					"id": "obj-23"
				}
			},
			{
				"box": {
					"patching_rect": [
						330,
						278,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						170,
						546,
						110,
						18
					],
					"maxclass": "comment",
					"text": "every X / Y / Z",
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
					"id": "obj-24"
				}
			},
			{
				"box": {
					"patching_rect": [
						433,
						278,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						700,
						76,
						200,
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
					"id": "obj-25"
				}
			},
			{
				"box": {
					"patching_rect": [
						433,
						296,
						26,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						700,
						94,
						26,
						26
					],
					"hint": "forget everything: zones back to the menu, counters to zero",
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
					"id": "obj-26"
				}
			},
			{
				"box": {
					"patching_rect": [
						537,
						278,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						750,
						76,
						200,
						18
					],
					"maxclass": "comment",
					"text": "PANIC",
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
					"id": "obj-27"
				}
			},
			{
				"box": {
					"patching_rect": [
						537,
						296,
						26,
						26
					],
					"presentation": 1,
					"presentation_rect": [
						750,
						94,
						26,
						26
					],
					"hint": "release all held notes in the monitor (stuck notes). Sends nothing to your synth.",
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
					"id": "obj-28"
				}
			},
			{
				"box": {
					"patching_rect": [
						640,
						300,
						18,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						280,
						546,
						18,
						18
					],
					"hint": "save every logged event as CSV",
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
					"id": "obj-29"
				}
			},
			{
				"box": {
					"patching_rect": [
						640,
						278,
						100,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						300,
						546,
						90,
						18
					],
					"maxclass": "comment",
					"text": "save CSV",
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
						743,
						300,
						18,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						380,
						546,
						18,
						18
					],
					"hint": "clear the log",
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
					"id": "obj-31"
				}
			},
			{
				"box": {
					"patching_rect": [
						743,
						278,
						80,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						400,
						546,
						90,
						18
					],
					"maxclass": "comment",
					"text": "clear",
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
					"id": "obj-32"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p to-engine",
					"numinlets": 8,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						340,
						730,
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
							920.0,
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
									"comment": "to [v8 mpe-monitor.js]",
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
									"comment": "zones menu index",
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
									"text": "prepend layout",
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
									"comment": "member bend range, 0 = auto",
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
									"text": "prepend mrange",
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
									"comment": "freeze the log",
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
									"text": "prepend freeze",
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
									"comment": "log every X / Y / Z message",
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
									"text": "prepend logexpr",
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
									"comment": "bang: reset",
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
									"maxclass": "message",
									"text": "reset",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										460,
										80,
										70,
										22.0
									],
									"id": "obj-11"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 6,
									"comment": "bang: release held notes",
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
									"maxclass": "message",
									"text": "releaseall",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										570,
										80,
										70,
										22.0
									],
									"id": "obj-13"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 7,
									"comment": "bang: save CSV",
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
										680,
										80,
										75,
										22.0
									],
									"id": "obj-15"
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
										680,
										120,
										105,
										22.0
									],
									"id": "obj-16"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"index": 8,
									"comment": "bang: clear the log",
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
									"id": "obj-17"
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
										790,
										80,
										70,
										22.0
									],
									"id": "obj-18"
								}
							},
							{
								"box": {
									"patching_rect": [
										60,
										190,
										840,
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
									"id": "obj-19"
								}
							},
							{
								"box": {
									"patching_rect": [
										60,
										212,
										840,
										33
									],
									"maxclass": "comment",
									"text": "Numbers get a message name with [prepend], bangs send a fixed message, save CSV asks for a file first. Everything merges into the one outlet to [v8 mpe-monitor.js].",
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
									"id": "obj-20"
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
										"obj-16",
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
										"obj-18",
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
					"id": "obj-33"
				}
			},
			{
				"box": {
					"patching_rect": [
						760,
						340,
						70,
						19
					],
					"maxclass": "comment",
					"text": "-> (3)",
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
					"id": "obj-34"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						384,
						780,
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
					"id": "obj-35"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						404,
						780,
						49
					],
					"maxclass": "comment",
					"text": "[v8 mpe-monitor.js] decodes MIDI, tracks zones (MCM), bend ranges (RPN 0) and voices, and counts MPE problems. It writes the text lines in (4) by their scripting names wl_status, wl_warn, wl_log0-5, and sends the picture data (range, voices, chans) out of its outlet about 30 times a second.",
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
					"linecount": 3,
					"id": "obj-36"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 mpe-monitor.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						470,
						200,
						22.0
					],
					"varname": "mpe_engine",
					"filename": "mpe-monitor.js",
					"textfile": {
						"filename": "mpe-monitor.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"saved_object_attributes": {
						"parameter_enable": 0
					},
					"id": "obj-37"
				}
			},
			{
				"box": {
					"patching_rect": [
						230,
						471,
						400,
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
					"id": "obj-38"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						510,
						780,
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
					"id": "obj-39"
				}
			},
			{
				"box": {
					"patching_rect": [
						40,
						530,
						780,
						19
					],
					"maxclass": "comment",
					"text": "What the presentation shows. The [v8ui] (mpe-monitor-view.js) draws the surface and the 16 channel lanes; the text lines are set by the engine.",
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
					"id": "obj-40"
				}
			},
			{
				"box": {
					"patching_rect": [
						10,
						548,
						820,
						546
					],
					"presentation": 1,
					"presentation_rect": [
						10,
						134,
						820,
						546
					],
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
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"mode": 0,
					"background": 1,
					"id": "obj-41"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						554,
						800,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						140,
						800,
						20
					],
					"maxclass": "comment",
					"text": "AUTO: waiting for an MCM or notes",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 12.0,
					"fontname": "Courier New",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_status",
					"id": "obj-42"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						580,
						800,
						340
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						166,
						800,
						340
					],
					"maxclass": "v8ui",
					"filename": "mpe-monitor-view.js",
					"numinlets": 1,
					"numoutlets": 0,
					"parameter_enable": 0,
					"border": 0,
					"varname": "mpe_view",
					"id": "obj-43"
				}
			},
			{
				"box": {
					"patching_rect": [
						20,
						926,
						800,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						20,
						512,
						800,
						20
					],
					"maxclass": "comment",
					"text": "waiting for notes ...",
					"textcolor": [
						1.0,
						0.6,
						1.0,
						1.0
					],
					"fontsize": 12.0,
					"fontname": "Courier New",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"varname": "wl_warn",
					"id": "obj-44"
				}
			},
			{
				"box": {
					"patching_rect": [
						28,
						960,
						40,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						28,
						546,
						40,
						20
					],
					"maxclass": "comment",
					"text": "LOG",
					"textcolor": [
						1.0,
						1.0,
						0.6,
						1.0
					],
					"fontsize": 12.0,
					"fontname": "Arial",
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"id": "obj-45"
				}
			},
			{
				"box": {
					"patching_rect": [
						470,
						962,
						350,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						470,
						548,
						350,
						18
					],
					"maxclass": "comment",
					"text": "!! = MPE problem    sent first = X Y Z before the note-on",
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
					"id": "obj-46"
				}
			},
			{
				"box": {
					"patching_rect": [
						28,
						986,
						784,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						28,
						572,
						784,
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
					"id": "obj-47"
				}
			},
			{
				"box": {
					"patching_rect": [
						28,
						1001,
						784,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						28,
						587,
						784,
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
					"id": "obj-48"
				}
			},
			{
				"box": {
					"patching_rect": [
						28,
						1016,
						784,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						28,
						602,
						784,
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
					"id": "obj-49"
				}
			},
			{
				"box": {
					"patching_rect": [
						28,
						1031,
						784,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						28,
						617,
						784,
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
					"id": "obj-50"
				}
			},
			{
				"box": {
					"patching_rect": [
						28,
						1046,
						784,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						28,
						632,
						784,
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
					"id": "obj-51"
				}
			},
			{
				"box": {
					"patching_rect": [
						28,
						1061,
						784,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						28,
						647,
						784,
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
					"id": "obj-52"
				}
			},
			{
				"box": {
					"patching_rect": [
						70,
						962,
						390,
						18
					],
					"maxclass": "comment",
					"text": "(log controls sit here in the presentation, see 2)",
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
					"id": "obj-53"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-9",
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
						"obj-10",
						0
					],
					"destination": [
						"obj-12",
						1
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
						"obj-37",
						0
					],
					"midpoints": [
						24.0,
						216.0,
						8.0,
						216.0,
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
						"obj-12",
						1
					],
					"destination": [
						"obj-9",
						0
					],
					"midpoints": [
						266.0,
						216.0,
						840.0,
						216.0,
						840.0,
						140.0,
						24.0,
						140.0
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
						"obj-33",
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
						"obj-33",
						1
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
						"obj-33",
						2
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
						"obj-33",
						3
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
						"obj-33",
						4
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
						"obj-33",
						5
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						0
					],
					"destination": [
						"obj-33",
						6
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
						"obj-33",
						7
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						0
					],
					"destination": [
						"obj-43",
						0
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