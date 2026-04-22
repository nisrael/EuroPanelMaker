include <EuroPanelMaker/panel.scad>

format = "kosmo";
hp = 2; // for eurorack hp is hp, for kosmo 1 hp is 25 mm
title = "VCA";
margin = 0; // Add extra width on each side for support

/*
Other parameters you may want to change:

text_depth = 1.4;
title_font_size = 4.5;
title_font = "Liberation Sans:style=bold";
label_font = "Liberation Sans:style=bold";
label_font_size = 3;
pot_label_distance = 12;
pot_label_font_size = 3;
jack_label_distance = 8;
jack_label_font_size = 3;
toggle_label_distance = 12;
toggle_label_font_size = 3;
*/

pots = [ // x (in HP column), y (mm), label, rotation (degrees)
    [1, 123.6, "CV AMT"]
];

leds = [ // x (in HP column), y (mm), diameter (mm)
    [1.5, 60, 3]
];

jacks = [ // x (in HP column), y (mm), label, size, rotation (degrees)
    [0.5, 35, "In", "14in"] ,
    [1.5, 35, "Out", "14in"],
    [0.5, 60, "CV", "14in"]
];

switches = [ // x (in HP column), y (mm), label above, label below, rotation (degrees)

];

labels = [ // x (in HP column), y (mm), label, rotation (degrees)

];

panel_flipped = !$preview; // flips on render for exporting
generatePanel();