$fn = $preview ? 20 : 100;

// Perfboard: 20mm x 80mm, 1.9mm thick
// 6 columns x 26 rows of holes at 2.54mm pitch
// Hole columns span (6-1)*2.54 = 12.7mm, centered on board width
// Hole rows span (26-1)*2.54 = 63.5mm, centered on board length

board_w = 20;
board_h = 80;
board_thickness = 1.9;
hole_dia = 1.0;
pitch = 2.54;
cols = 6;
rows = 26;

module perfboard_20x80() {
    difference() {
        cube([board_w, board_h, board_thickness]);

        // Hole grid, centered on the board
        x_offset = (board_w - (cols - 1) * pitch) / 2;
        y_offset = (board_h - (rows - 1) * pitch) / 2;

        for (col = [0 : cols - 1]) {
            for (row = [0 : rows - 1]) {
                translate([x_offset + col * pitch, y_offset + row * pitch, -1])
                cylinder(r = hole_dia / 2, h = board_thickness + 2);
            }
        }
    }
}

perfboard_20x80();
