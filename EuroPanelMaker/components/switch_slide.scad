tolerance = 0.3;
$fn = $preview ? 20 : 100;

// 3-position slide switch mounted on PCB behind panel.
// Origin: center of slot on panel face.
//
// Shaft: 2mm x 2mm square, ends 5mm below panel surface
// Movement range: 7mm (X direction)
// Switch body: 13mm x 7mm x 5mm, PCB 16mm below panel
//
// Slot is oriented along X (horizontal). Use rotation=90 for vertical.

travel = 7;    // total shaft travel
stem_x = 3;   // hat stem width in movement direction
stem_y = 2.5; // hat stem width perpendicular

slot_x = travel + stem_x;         // 10mm
slot_y = stem_y + tolerance * 2;  // 3.1mm

module switch_slide() {
    // Slot through panel for hat stem
    cube([slot_x, slot_y, 12], center = true);

    // Clearance for switch body behind panel
    // Switch top is ~11mm below panel, body is 5mm tall; clear 14mm behind panel center
    translate([0, 0, -6.75])
    cube([16 + tolerance * 2, 7 + tolerance * 2, 14], center = true);
}

switch_slide();
