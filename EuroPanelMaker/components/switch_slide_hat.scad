$fn = $preview ? 20 : 100;

// 3D printable hat/cap for slide switch.
// Z=0 = panel front surface (front face of panel).
// Print standing upright (grip on bed, socket pointing up after flipping).
//
// Shaft: 2mm x 2mm square, ends 5mm below panel surface
// Hat slides through a 10mm x 3.1mm slot in the panel.

shaft_size     = 2;    // square shaft side length
socket_fit     = 0.2; // clearance per side for shaft socket (adjust for printer)
socket_outer   = 4.5; // outer shell size of socket
socket_depth   = 4;   // how deep the socket grips the shaft
shaft_to_panel = 5;   // distance from shaft end to panel surface

stem_x = 3;   // stem width in movement direction (must be ≤ slot_x - travel)
stem_y = 2.5; // stem width perpendicular (must fit through slot_y)

grip_x = 10;  // grip length, movement direction
grip_y = 6;   // grip depth, perpendicular
grip_z = 6;   // grip height above panel

module switch_slide_hat() {
    difference() {
        union() {
            // Socket shell: grips the shaft end from below
            translate([0, 0, -(shaft_to_panel + socket_depth / 2)])
            cube([socket_outer, socket_outer, socket_depth], center = true);

            // Stem: passes through the panel slot
            translate([0, 0, -shaft_to_panel / 2])
            cube([stem_x, stem_y, shaft_to_panel], center = true);

            // Grip: above panel surface, what the user pushes
            translate([0, 0, grip_z / 2])
            cube([grip_x, grip_y, grip_z], center = true);
        }

        // Shaft socket hole: open at bottom, closed by stem above
        // Hole is slightly larger than shaft for a friction fit
        translate([0, 0, -(shaft_to_panel + socket_depth / 2)])
        cube([
            shaft_size + socket_fit * 2,
            shaft_size + socket_fit * 2,
            socket_depth + 1            // +1 to open bottom face cleanly
        ], center = true);
    }
}

switch_slide_hat();
