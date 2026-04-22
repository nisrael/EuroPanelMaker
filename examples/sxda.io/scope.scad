include <../../EuroPanelMaker/panel.scad>
use <examples/sxda.io/scope.scad>

// this is a panel for the simple oscilloscope DSO138

format = "kosmo";
hp = 5;
title = "SCOPE";
margin = 0; // Add extra width on each side for support

text_depth = 0.9;
title_font_size = 5.5;
label_font_size = 3.5;
switch_label_distance = 6;
switch_label_font_size = 3.5;
jack_label_font_size = 3.5;

leds_mm = [ // x (in HP column), y (mm), diameter (mm)
    [14.25, 97, 3],
    [97.5, 108.5, 3],
    [109, 160.5-38-0.75, 3],
    [109, 160.5-(2*38/3)-0.75, 3],
    [109, 160.5-(38/3)-0.75, 3],
    [109, 160.5-0.75, 3]
];

jacks = [ // x (in HP column), y (mm), label, size, rotation (degrees)
    [1.5, 35, "IN", "14in"],
    [3.5, 35, "OUT", "14in"]
];

switches_tactile_mm = [ // x (mm), y (mm), label, position ("top" default, "left", "right")
    [97.5, 108.5, "RST", "left", -90],
    [109, 160.5-38-0.75, "SEL", "left", -45], // 130.16
    [109, 160.5-(2*38/3)-0.75, "-", "left", -45],
    [109, 160.5-(38/3)-0.75, "+", "left", -45],
    [109, 160.5-0.75, "OK", "left", -45]
];

switches_slide_mm = [ // x (mm), y (mm), label, rotation
    [14.25, 157, "CPL"],
    [14.25, 139, "SEN1"],
    [14.25, 121.5, "SEN2"]
];

threaded_inserts_mm = [ // x (mm), y (mm)
    [7.5, 107.5],
    [114.5, 107.5],
    [7.5, 174.5],
    [114.5, 174.5],
    [35, 55],
    [90, 55],
    [35, 90],
    [90,90]
];

labels_mm = [ // x (in HP column), y (mm), label, rotation (degrees)
  [14.45, 102, "SYNC"]
];

labels = [ // x (in HP column), y (mm), label, rotation (degrees), font size
  [2.5, 5, "<sxda.io>", 0, 6]
];

module display_pcb_61x43() {
    tolerance = 0.3;
    pcb_thickness = 1.6;
    // Display window: rectangular cutout through the panel
    cube([61 + tolerance * 2, 43 + tolerance * 2, 8], center = true);

    // Clearance for display body between display surface and PCB (2.5mm)
    translate([5, -1.5, -2.25])
    cube([72 + tolerance * 2, 54 + tolerance * 2, 3.5], center = true);

    // Clearance for PCB behind the display body
    translate([5, -1.5, -(1 + 2.5 + pcb_thickness / 2)])
    cube([72 + tolerance * 2, 54 + tolerance * 2, pcb_thickness], center = true);
}

panel_flipped = !$preview; // flips on render for exporting

difference(){
    union(){
        generatePanel();
    }
    union(){
        translate([panel_translate_x, 0, panel_translate_z])
        rotate([0, panel_rotate, 0])
        {
            translate([panel_w_unit * 2.5, 140, component_depth])
            #display_pcb_61x43();
        }
    }
}
