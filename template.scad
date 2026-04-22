include <EuroPanelMaker/panel.scad>

format = "kosmo";
hp = 5;
title = "SCOPE";
margin = 0; // Add extra width on each side for support

/*
Other parameters you may want to change:

text_depth = 1.4;
title_font_size = 4.5;
title_font = "Liberation Sans:style=bold";
label_font = "Liberation Sans:style=bold";
label_font_size = 3.5;
pot_label_distance = 12;
pot_label_font_size = 3;
jack_label_distance = 8;
jack_label_font_size = 3;
toggle_label_distance = 12;
toggle_label_font_size = 3;

*/

title_font_size = 5.5;
label_font_size = 3.5;
switch_label_distance = 6;
switch_label_font_size = 3.5;
jack_label_font_size = 3.5;

pots = [ // x (in HP column), y (mm), label, rotation (degrees)
    /*[2, 95, "CV AMT"]*/
];

leds_mm = [ // x (in HP column), y (mm), diameter (mm)
    [14.25, 97, 3],
    [98, 108, 3],
    [108, 160.5-38, 3],
    [108, 160.5-(2*38/3), 3],
    [108, 160.5-(38/3), 3],
    [108, 160.5, 3]
];

jacks = [ // x (in HP column), y (mm), label, size, rotation (degrees)
    [1.5, 30, "IN", "14in"],
    [3.5, 30, "OUT", "14in"]
    
];

switches = [ // x (in HP column), y (mm), label above, label below, rotation (degrees)
];

switches_dpdt = [ // x (in HP column), y (mm), label above, label below, rotation (degrees)
    /*[2, 60, "ON", "OFF"]*/
];

switches_dpdt_mm = [ // x (mm), y (mm), label above, label below, rotation (degrees)
    /*[30, 60, "ON", "OFF"]*/
];

switches_tactile = [ // x (in HP column), y (mm), label, position ("top" default, "left", "right")
    /*[2, 40, "TRIG", "left"]*/

];

switches_tactile_mm = [ // x (mm), y (mm), label, position ("top" default, "left", "right")
    /*[30, 40, "TRIG", "right"]*/
    [98, 108, "RST", "right"],
    [108, 160.5-38, "S", "left"], // 130.16
    [108, 160.5-(2*38/3), "-", "left"],
    [108, 160.5-(38/3), "+", "left"],
    [108, 160.5, "OK", "left"]

];

switches_slide = [ // x (in HP column), y (mm), label, rotation — slot along X; use rotation=90 for vertical
    /*[2, 80, "MODE"]*/
];

switches_slide_mm = [ // x (mm), y (mm), label, rotation
    /*[30, 80, "MODE", 90]*/
    [14.25, 160, "CPL"],
    [14.25, 140.5, "SEN1"],
    [14.25, 120.5, "SEN2"]
    
];

threaded_inserts = [ // x (in HP column), y (mm)
    /*[1, 20]*/
];

threaded_inserts_mm = [ // x (mm), y (mm)
    [7.5, 107],
    [114.5, 107],
    [7.5, 174],
    [114.5, 174],
    [35, 55],
    [90, 55],
    [35, 90],
    [90,90]
];

displays = [ // x (in HP column), y (mm), label  — x/y = center of display window
    /*[3, 80, ""]*/
    [2.5, 140, ""]
];

displays_mm = [ // x (mm), y (mm), label  — x/y = center of display window
    /*[60, 80, ""]*/
];

labels_mm = [ // x (in HP column), y (mm), label, rotation (degrees)
  [14.45, 102, "SYNC"]
];

labels = [ // x (in HP column), y (mm), label, rotation (degrees)
  [2.5, 5, "<sxda.io>"]
];


panel_flipped = !$preview; // flips on render for exporting
generatePanel();