$fn = $preview ? 20 : 100;

// Standalone block for M3 x 5.7mm heat-set threaded insert.
// Z=0 is the glue/mount face (bottom). Insert hole opens from the top.
// Print with the open hole facing up, no supports needed.

insert_od  = 4.5;  // insert outer diameter (common M3 knurled brass insert)
insert_len = 6.7;  // insert length
hole_dia   = 4.2;  // hole diameter — slightly under OD for heat-press fit
                   // adjust ±0.1mm for your printer and insert brand
wall       = 2.0;  // minimum wall around insert

block_w = insert_od + wall * 2;  // 8.5mm
block_h = insert_len + 9.0;      // 7.7mm — 2mm solid base under insert

chamfer = 0.6;  // entry chamfer at top of hole to guide the insert

module threaded_insert_block_m3() {
    difference() {
        // Block body
        cube([block_w, block_w, block_h]);

        // Insert hole: leaves a solid base at the bottom
        translate([block_w / 2, block_w / 2, block_h - insert_len])
        cylinder(r = hole_dia / 2, h = insert_len + 0.1);

        // Entry chamfer at top of hole
        translate([block_w / 2, block_w / 2, block_h - chamfer])
        cylinder(
            r1 = hole_dia / 2,
            r2 = hole_dia / 2 + chamfer,
            h  = chamfer + 0.1
        );
    }
}

// Panel-placement variant: centered in XY, z=0 touches panel back face,
// block extends to z=-block_h behind the panel, insert hole opens from behind.
module threaded_insert_block_m3_panel() {
    translate([-block_w / 2, -block_w / 2, 0])
    mirror([0, 0, 1])
    threaded_insert_block_m3();
}

threaded_insert_block_m3();
