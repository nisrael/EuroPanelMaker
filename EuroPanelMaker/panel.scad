use <components/jack_35mm.scad>
use <components/jack_thonkiconn.scad>
use <components/jack_14in.scad>
use <components/led.scad>
use <components/pot_rv16.scad>
use <components/pot_rd901f.scad>
use <components/mounting_tab.scad>
use <components/switch.scad>
use <components/switch_sr16.scad>
use <components/switch_dpdt.scad>
use <components/switch_tactile.scad>
use <components/switch_slide.scad>
use <components/threaded_insert_block_m3.scad>
use <components/key.scad>
use <components/spacer.scad>
use <components/speaker.scad>

use <fonts/Overpass-Black.ttf>
use <fonts/Overpass-BlackItalic.ttf>
use <fonts/Overpass-Bold.ttf>
use <fonts/Overpass-BoldItalic.ttf>
use <fonts/Overpass-ExtraBold.ttf>
use <fonts/Overpass-ExtraBoldItalic.ttf>
use <fonts/Overpass-ExtraLight.ttf>
use <fonts/Overpass-ExtraLightItalic.ttf>
use <fonts/Overpass-Italic.ttf>
use <fonts/Overpass-Light.ttf>
use <fonts/Overpass-LightItalic.ttf>
use <fonts/Overpass-Medium.ttf>
use <fonts/Overpass-MediumItalic.ttf>
use <fonts/Overpass-Regular.ttf>
use <fonts/Overpass-SemiBold.ttf>
use <fonts/Overpass-SemiBoldItalic.ttf>
use <fonts/Overpass-Thin.ttf>
use <fonts/Overpass-ThinItalic.ttf>

eurorack_h = 128.5;
eurorack_w = 5.08;
kosmo_h = 200;
kosmo_w = 25;

format = "eurorack"; // or "kosmo"

panel_h = format == "kosmo" ? kosmo_h : eurorack_h;
panel_w_unit = format == "kosmo" ? kosmo_w : eurorack_w;

panel_thickness = 2; // thickness
component_depth = 1;
text_depth = 1.4;

rib_margin = format == "kosmo" ? 22 : 8.5;
rib_thickness = 3;

hp = format == "kosmo" ? 2 : 6;
w = hp * panel_w_unit;
c = w / 2;

title = "Test";
title_font_size = 4.5;
title_font = "Overpass:style=Bold";
title_x = w / 2;
title_y = format == "kosmo" ? 188 : 118;
title_rotate = 0;

pots = [];
pots_rd901f = [];
leds = [];
jacks = []; // [x (in HP column), y (mm), label, size (35mm or 14in), rotation (degrees)]
switches = [];
switches_sr16 = [];
labels = [];
keys = [];
rectangular_holes = []; // [3, 100, x1, y1, x2, y2]
circular_holes = []; // [3, 100, dia]
spacers = [];
speakers = []; // x (in HP column), y (mm), speaker hole diameter, mount diameter, distance between two opposite screws

pots_rd901f_mm = [];
pots_mm = [];
leds_mm = [];
jacks_mm = []; 
switches_mm = [];
switches_sr16_mm = [];
switches_dpdt = [];
switches_dpdt_mm = [];
switches_tactile = [];
switches_tactile_mm = [];
switches_slide = [];
switches_slide_mm = [];
threaded_inserts = [];
threaded_inserts_mm = [];
labels_mm = [];
keys_mm = [];
rectangular_holes_mm = []; // [3, 100, x1, y1, x2, y2]
circular_holes_mm = []; // [10, 100, dia]
spacers_mm = [];

label_font = "Overpass:style=Bold";
label_font_size = 3;
pot_label_distance = 12;
pot_label_font_size = 3;
jack_label_distance = 8;
jack_label_font_size = 3;
jack_14in_label_distance = 12;
jack_14in_label_font_size = 3;
switch_label_distance = 12;
switch_label_font_size = 3;
key_label_distance = 14;
key_label_font_size = 3;

// Flip panel for 3D printing
panel_flipped = false;
panel_translate_x = panel_flipped ? w : 0;
panel_translate_z = panel_flipped ? panel_thickness : 0;
panel_rotate = panel_flipped ? 180 : 0;

margin = 0;

module generatePanel() {
    $fn = $preview ? 20 : 100;

    echo("Panel Maker:", format = format, hp = hp, w = w, title = title);

    translate([panel_translate_x, 0, panel_translate_z])
    rotate([0, panel_rotate, 0])
    union(){
    difference(){
        union(){
            translate([-margin, 0, 0])
            union() {
                cube([w + margin * 2, panel_h, panel_thickness]);

                translate([0, rib_margin, -rib_thickness])
                cube([w + margin * 2, panel_h - rib_margin * 2, rib_thickness]);
            }

            for (idx = [0 : len(threaded_inserts)]) {
                if (threaded_inserts[idx]) {
                    echo("THREADED INSERT:", idx = threaded_inserts[idx]);
                    generate_threaded_insert_m3(threaded_inserts[idx], panel_w_unit * threaded_inserts[idx][0]);
                }
            }

            for (idx = [0 : len(threaded_inserts_mm)]) {
                if (threaded_inserts_mm[idx]) {
                    echo("THREADED INSERT (mm):", idx = threaded_inserts_mm[idx]);
                    generate_threaded_insert_m3(threaded_inserts_mm[idx], threaded_inserts_mm[idx][0]);
                }
            }
        }
        
        union(){
            generate_title();
            generate_mounting_holes();
            
            for (idx = [0 : len(pots)]) {
                if (pots[idx]) {
                    echo("POT:", idx = pots[idx]);
                    generate_pots(pots[idx], panel_w_unit * pots[idx][0]);
                }
            }

            for (idx = [0 : len(pots_mm)]) {
                if (pots_mm[idx]) {
                    echo("POT:", idx = pots_mm[idx]);
                    generate_pots(pots_mm[idx], pots_mm[idx][0]);
                }
            }
            
            for (idx = [0 : len(pots_rd901f)]) {
                if (pots_rd901f[idx]) {
                    echo("POTS RD901F:", idx = pots_rd901f[idx]);
                    generate_pots_rd901f(pots_rd901f[idx], panel_w_unit * pots_rd901f[idx][0]);
                }
            }
            
            for (idx = [0 : len(pots_rd901f_mm)]) {
                if (pots_rd901f_mm[idx]) {
                    echo("POTS RD901F:", idx = pots_rd901f_mm[idx]);
                    generate_pots_rd901f(pots_rd901f_mm[idx], pots_rd901f_mm[idx][0]);
                }
            }
                     
            for (idx = [0 : len(leds)]) {
                if (leds[idx]) {
                    echo("LED:", idx = leds[idx]);
                    generate_leds(leds[idx], panel_w_unit * leds[idx][0]);
                }
            }

            for (idx = [0 : len(leds_mm)]) {
                if (leds_mm[idx]) {
                    echo("LED:", idx = leds_mm[idx]);
                    generate_leds(leds_mm[idx], leds_mm[idx][0]);
                }
            }
            
            for (idx = [0 : len(jacks)]) {
                if (jacks[idx]) {
                    echo("JACK:", idx = jacks[idx]);
                    generate_jacks(jacks[idx], panel_w_unit * jacks[idx][0]);
                }
            }

            for (idx = [0 : len(jacks_mm)]) {
                if (jacks_mm[idx]) {
                    echo("JACK:", idx = jacks_mm[idx]);
                    generate_jacks(jacks_mm[idx], jacks_mm[idx][0]);
                }
            }
            
            for (idx = [0 : len(switches)]) {
                if (switches[idx]) {
                    echo("SWITCH:", idx = switches[idx]);
                    generate_switches(switches[idx], panel_w_unit * switches[idx][0]);
                }
            }
            
            for (idx = [0 : len(switches_sr16)]) {
                if (switches_sr16[idx]) {
                    echo("SWITCH SR16:", idx = switches_sr16[idx]);
                    generate_switches_sr16(switches_sr16[idx], panel_w_unit * switches_sr16[idx][0]);
                }
            }            
            
            for (idx = [0 : len(switches_sr16_mm)]) {
                if (switches_sr16_mm[idx]) {
                    echo("SWITCH SR16 (mm):", idx = switches_sr16_mm[idx]);
                    generate_switches_sr16(switches_sr16_mm[idx], switches_sr16_mm[idx][0]);
                }
            }
            
            for (idx = [0 : len(switches_mm)]) {
                if (switches_mm[idx]) {
                    echo("SWITCH:", idx = switches_mm[idx]);
                    generate_switches(switches_mm[idx], switches_mm[idx][0]);
                }
            }

            for (idx = [0 : len(switches_dpdt)]) {
                if (switches_dpdt[idx]) {
                    echo("SWITCH DPDT:", idx = switches_dpdt[idx]);
                    generate_switches_dpdt(switches_dpdt[idx], panel_w_unit * switches_dpdt[idx][0]);
                }
            }

            for (idx = [0 : len(switches_dpdt_mm)]) {
                if (switches_dpdt_mm[idx]) {
                    echo("SWITCH DPDT (mm):", idx = switches_dpdt_mm[idx]);
                    generate_switches_dpdt(switches_dpdt_mm[idx], switches_dpdt_mm[idx][0]);
                }
            }

            for (idx = [0 : len(switches_tactile)]) {
                if (switches_tactile[idx]) {
                    echo("SWITCH TACTILE:", idx = switches_tactile[idx]);
                    generate_switches_tactile(switches_tactile[idx], panel_w_unit * switches_tactile[idx][0]);
                }
            }

            for (idx = [0 : len(switches_tactile_mm)]) {
                if (switches_tactile_mm[idx]) {
                    echo("SWITCH TACTILE (mm):", idx = switches_tactile_mm[idx]);
                    generate_switches_tactile(switches_tactile_mm[idx], switches_tactile_mm[idx][0]);
                }
            }

            for (idx = [0 : len(switches_slide)]) {
                if (switches_slide[idx]) {
                    echo("SWITCH SLIDE:", idx = switches_slide[idx]);
                    generate_switches_slide(switches_slide[idx], panel_w_unit * switches_slide[idx][0]);
                }
            }

            for (idx = [0 : len(switches_slide_mm)]) {
                if (switches_slide_mm[idx]) {
                    echo("SWITCH SLIDE (mm):", idx = switches_slide_mm[idx]);
                    generate_switches_slide(switches_slide_mm[idx], switches_slide_mm[idx][0]);
                }
            }

             for (idx = [0 : len(keys)]) {
                if (keys[idx]) {
                    echo("KEY:", idx = keys[idx]);
                    generate_keys(keys[idx], panel_w_unit * keys[idx][0]);
                }
            }

            for (idx = [0 : len(keys_mm)]) {
                if (keys_mm[idx]) {
                    echo("KEY:", idx = keys_mm[idx]);
                    generate_keys(keys_mm[idx], keys_mm[idx][0]);
                }
            }
            
            for (idx = [0 : len(labels)]) {
                if (labels[idx]) {
                    echo("LABEL:", idx = labels[idx]);
                    generate_extra_labels(labels[idx], panel_w_unit * labels[idx][0]);
                }
            }

            for (idx = [0 : len(labels_mm)]) {
                if (labels_mm[idx]) {
                    echo("LABEL:", idx = labels_mm[idx]);
                    generate_extra_labels(labels_mm[idx], labels_mm[idx][0]);
                }
            }
            
            for (idx = [0 : len(rectangular_holes)]) {
                if (rectangular_holes[idx]) {
                    echo("HOLE:", idx = rectangular_holes[idx]);
                    generate_rectangular_holes(rectangular_holes[idx], panel_w_unit * rectangular_holes[idx][0]);
                }
            }
            
            for (idx = [0 : len(rectangular_holes_mm)]) {
                if (rectangular_holes_mm[idx]) {
                    echo("HOLE:", idx = rectangular_holes_mm[idx]);
                    generate_rectangular_holes(rectangular_holes_mm[idx], rectangular_holes_mm[idx][0]);
                }
            }

            for (idx = [0 : len(circular_holes)]) {
                if (circular_holes[idx]) {
                    echo("HOLE:", idx = circular_holes[idx]);
                    generate_circular_holes(circular_holes[idx], panel_w_unit * circular_holes[idx][0]);
                }
            }
            
            for (idx = [0 : len(circular_holes_mm)]) {
                if (circular_holes_mm[idx]) {
                    echo("HOLE:", idx = circular_holes_mm[idx]);
                    generate_circular_holes_mm(circular_holes_mm[idx], circular_holes_mm[idx][0]);
                }
            }
            
            for (idx = [0 : len(spacers)]) {
                if (spacers[idx]) {
                    echo("SPACER:", idx = spacers[idx]);
                    generate_spacers(spacers[idx], panel_w_unit * spacers[idx][0]);
                }
            }
            
            for (idx = [0 : len(spacers_mm)]) {
                if (spacers_mm[idx]) {
                    echo("SPACER_MM:", idx = spacers_mm[idx]);
                    generate_spacers(spacers_mm[idx], spacers_mm[idx][0]);
                }
            }
            
            for (idx = [0 : len(speakers)]) {
                if (speakers[idx]) {
                    echo("SPEAKERS:", idx = speakers[idx]);
                    generate_speakers(speakers[idx], panel_w_unit * speakers[idx][0]);
                }
            }
            
        }
        }
                    for (idx = [0 : len(switches_tactile)]) {
                        if (switches_tactile[idx]) {
                            echo("SWITCH TACTILE:", idx = switches_tactile[idx]);
                            generate_switches_tactile_sticks(switches_tactile[idx], panel_w_unit * switches_tactile[idx][0]);
                        }
                    }

                    for (idx = [0 : len(switches_tactile_mm)]) {
                        if (switches_tactile_mm[idx]) {
                            echo("SWITCH TACTILE (mm):", idx = switches_tactile_mm[idx]);
                            generate_switches_tactile_sticks(switches_tactile_mm[idx], switches_tactile_mm[idx][0]);
                        }
                    }
    }

}

module generate_speakers(params = [3, 100, 3], xpos){
    translate([xpos, params[1], 0 ])
        #speaker(d=params[2], mount=params[3], screw=params[4]);
}

module generate_spacers(params = [3, 100, 3], xpos){
    translate([xpos, params[1], 0 ])
        spacer(m=params[2]);
}

module generate_rectangular_holes(params = [3, 100, 25, 20, 30, 30], xpos) {
    translate([xpos, params[1], 0 ])
    union() {
        #cube([params[2], params[3], panel_thickness*2], center=true);
        
        translate([0, 0, -panel_thickness])
        #cube([params[4], params[5], panel_thickness], center=true);   
    }
}

module generate_circular_holes(params = [3, 100, 25, 20, 30, 30], xpos) {
    translate([xpos, params[1], 0 ])
    union() {
        translate([0, 0, -rib_thickness/2])
        #cylinder(r=params[2]/2, (panel_thickness + rib_thickness)*2, center=true);
    }
}
    
module generate_title() {
    translate([title_x, title_y, panel_thickness - text_depth])
    rotate([0, 0, title_rotate])
    linear_extrude(height = text_depth + 1)
    text(title, font = title_font, size = title_font_size, halign = "center"); 
}

module generate_mounting_holes(params=[2, 95, "Label"]) {
    if (format == "kosmo") {
        hull(){
            translate([4.5, 3, 0])
            cylinder(r = 1.6, h = 10, center = true);

            translate([4.5 + 3, 3, 0])
            cylinder(r = 1.6, h = 10, center = true);
        }

        hull(){
            translate([w - 7.5, panel_h - 3, 0])
            cylinder(r = 1.6, h = 10, center = true);

            translate([w - 7.5 + 3, panel_h - 3, 0])
            cylinder(r = 1.6, h = 10, center = true);
        }

        if (hp > 2){
            hull(){
                translate([4.5, panel_h - 3, 0])
                cylinder(r = 1.6, h = 10, center = true);

                translate([4.5 + 3, panel_h - 3, 0])
                cylinder(r = 1.6, h = 10, center = true);
            }

            hull(){
                translate([w - 7.5, 3, 0])
                cylinder(r = 1.6, h = 10, center = true);

                translate([w - 7.5 + 3, 3, 0])
                cylinder(r = 1.6, h = 10, center = true);
            }
        }
    } else {
        if (hp == 1){
            translate([c, 3, 0])
            cylinder(r = 1.6, h = 10, center = true);

            translate([c, panel_h - 3, 0])
            cylinder(r = 1.6, h = 10, center = true);
        } else if (hp == 2){
            hull(){
                translate([eurorack_w/2, 3, 0])
                cylinder(r = 1.6, h = 10, center = true);

                translate([eurorack_w/2 + 3, 3, 0])
                cylinder(r = 1.6, h = 10, center = true);
            }

            hull(){
                translate([eurorack_w/2, panel_h - 3, 0])
                cylinder(r = 1.6, h = 10, center = true);

                translate([eurorack_w/2 + 3, panel_h - 3, 0])
                cylinder(r = 1.6, h = 10, center = true);
            }
        } else {
            hull(){
                translate([6, 3, 0])
                cylinder(r = 1.6, h = 10, center = true);

                translate([9, 3, 0])
                cylinder(r = 1.6, h = 10, center = true);
            }

            hull(){
                translate([6, panel_h - 3, 0])
                cylinder(r = 1.6, h = 10, center = true);

                translate([9, panel_h - 3, 0])
                cylinder(r = 1.6, h = 10, center = true);
            }
        }

        if (hp >= 5){
            hull(){
                translate([w - 6, 3, 0])
                cylinder(r = 1.6, h = 10, center = true);

                translate([w - 9, 3, 0])
                cylinder(r = 1.6, h = 10, center = true);
            }
            hull(){
                translate([w - 6, panel_h - 3, 0])
                cylinder(r = 1.6, h = 10, center = true);

                translate([w - 9, panel_h - 3, 0])
                cylinder(r = 1.6, h = 10, center = true);
            }
        }
    }
}

module generate_extra_labels(params, width) {
    translate([width, params[1], panel_thickness - text_depth ])
    rotate([0, 0, params[3] ? params[3] : 0])
    linear_extrude(height = text_depth + 1)
    text(params[2], font = label_font, size = params[4] ? params[4] : label_font_size, halign = "center");
}

module generate_pots(params, width) {
    translate([width, params[1], component_depth])
    rotate([0, 0, params[3] ? params[3] : 0])
    #pot_rv16();

    translate([width, params[1] + pot_label_distance, panel_thickness - text_depth])
    linear_extrude(height = text_depth + 1)
    text(params[2], font = label_font, size = pot_label_font_size, halign = "center", valign = "center");
}

module generate_pots_rd901f(params, width) {
    translate([width, params[1], component_depth])
    rotate([0, 0, params[3] ? params[3] : 0])
    #pot_rd901f();

    translate([width, params[1] + pot_label_distance, panel_thickness - text_depth])
    linear_extrude(height = text_depth + 1)
    text(params[2], font = label_font, size = pot_label_font_size, halign = "center", valign = "center");
}

module generate_jacks(params, width){
    if (!params[3] || params[3] == "35mm") {
        translate([width, params[1], component_depth])
        rotate([0, 0, params[4] ? params[4] : 0])
        #jack_35mm();

        translate([width, params[1] + jack_label_distance, panel_thickness - text_depth])
        linear_extrude(height = text_depth + 1)
        text(params[2], font = label_font, size = jack_label_font_size, halign = "center", valign = "center");
    } else if (params[3] == "thonkiconn") {

        translate([width, params[1], component_depth])
        rotate([0, 0, params[4] ? params[4] : 0])
        #jack_thonkiconn();

        translate([width, params[1] + jack_label_distance, panel_thickness - text_depth])
        linear_extrude(height = text_depth + 1)
        text(params[2], font = label_font, size = jack_label_font_size, halign = "center", valign = "center");

    } else if (params[3] == "14in") {
        translate([width, params[1], component_depth])
        rotate([0, 0, params[4] ? params[4] : 0])
        #jack_14in();

        translate([width, params[1] + jack_14in_label_distance, panel_thickness - text_depth])
        linear_extrude(height = text_depth + 1)
        text(params[2], font = label_font, size = jack_14in_label_font_size, halign = "center", valign = "center");
    }
}

module generate_switches(params, width){
    translate([width, params[1], component_depth])
    rotate([0, 0, params[4] ? params[4] : 0])
    #switch();

    translate([width, params[1] + switch_label_distance, panel_thickness - text_depth])
    linear_extrude(height = text_depth + 1)
    text(params[2], font = label_font, size = switch_label_font_size, halign = "center", valign = "center");

    translate([width, params[1] - switch_label_distance, panel_thickness - text_depth])
    linear_extrude(height = text_depth + 1)
    text(params[3], font = label_font, size = switch_label_font_size, halign = "center", valign = "center");
}

module generate_threaded_insert_m3(params, xpos) {
    // params: [x, y]
    // Block is centered at (xpos, y), glue face on panel back (z=0),
    // extending behind panel with insert hole accessible from behind.
    translate([xpos, params[1], 0])
    threaded_insert_block_m3_panel();
}

module generate_switches_slide(params, width){
    // params: [x, y, label, rotation]
    // Slot is along X by default; use rotation=90 for vertical movement
    translate([width, params[1], component_depth])
    rotate([0, 0, params[3] ? params[3] : 0])
    #switch_slide();

    if (params[2]) {
        translate([width, params[1] + switch_label_distance, panel_thickness - text_depth])
        linear_extrude(height = text_depth + 1)
        text(params[2], font = label_font, size = switch_label_font_size, halign = "center", valign = "center");
    }
}


module generate_switches_tactile_sticks(params, width){
    // params: [x, y, label, position, rotation]
    // position: "top" (default), "left", "right"
    // roation: default to 90°

    rotation = params[4] ? params[4] : 90;

    translate([width, params[1], component_depth])

    rotate([0, 0, rotation]){
        scale([0.9, 0.9, 1])
        translate([0,0,3])
            translate([0,0,-4]){
                cylinder(2, 4.5, 4.5);
                translate([-2.5,0,0])
                cube([5, 18, 2]);
            }
        translate([0, 0, -11.5]){
            cylinder(h=12.5, r=3);
        }
    }
}

module generate_switches_tactile(params, width){
    // params: [x, y, label, position, rotation]
    // position: "top" (default), "left", "right"
    // roation: default to 90°

    rotation = params[4] ? params[4] : 90;

    translate([width, params[1], component_depth])

    rotate([0, 0, rotation]){
        #switch_tactile();
    }


    label_pos = params[3] ? params[3] : "top";

    if (params[2]) {
        label_x = label_pos == "left"  ? width - 5
                : label_pos == "right" ? width + 5
                : width;
        label_y = label_pos == "top" ? params[1] + switch_label_distance
                : params[1];
        label_halign = label_pos == "left"  ? "right"
                     : label_pos == "right" ? "left"
                     : "center";

        translate([label_x, label_y, panel_thickness - text_depth])
        linear_extrude(height = text_depth + 1)
        text(params[2], font = label_font, size = switch_label_font_size, halign = label_halign, valign = "center");
    }
}

module generate_switches_dpdt(params, width){
    translate([width, params[1], component_depth])
    rotate([0, 0, params[4] ? params[4] : 0])
    #switch_dpdt();

    translate([width, params[1] + switch_label_distance, panel_thickness - text_depth])
    linear_extrude(height = text_depth + 1)
    text(params[2], font = label_font, size = switch_label_font_size, halign = "center", valign = "center");
    
    translate([width, params[1] - switch_label_distance, panel_thickness - text_depth])
    linear_extrude(height = text_depth + 1)
    text(params[3], font = label_font, size = switch_label_font_size, halign = "center", valign = "center");
}

module generate_switches_sr16(params, xpos) {
    translate([xpos, params[1], component_depth - 1])
    rotate([0, 0, params[3] ? params[3] : 0])
    #switch_sr16();

    translate([xpos, params[1] + pot_label_distance, panel_thickness - text_depth])
    linear_extrude(height = text_depth + 1)
    text(params[2], font = label_font, size = pot_label_font_size, halign = "center", valign = "center");
}

module generate_keys(params, width){
    translate([width, params[1], component_depth])
    #key();

    translate([width, params[1] + key_label_distance, panel_thickness - text_depth])
    linear_extrude(height = text_depth + 1)
    text(params[2], font = label_font, size = key_label_font_size, halign = "center", valign = "center");
}


module generate_leds(params, width){
    translate([width, params[1], component_depth])
    #led(d = params[2]);
}

// uncomment the following line for testing, otherwise it causes panels to generate twice
//generatePanel();