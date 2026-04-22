tolerance = 0.3;
$fn = $preview ? 20 : 100;

// PCB with display on top.
// Component origin: center of display window.
//
// Display: 61mm x 43mm, 2.5mm above PCB surface
// PCB: 72mm x 54mm, 1.6mm thick (standard)
//   Display is 0.5mm from left PCB edge and 7mm from bottom PCB edge
//   → PCB center is +5mm right and -1.5mm below display center

pcb_thickness = 1.6;

module display_pcb_61x43() {
    // Display window: rectangular cutout through the panel
    cube([61 + tolerance * 2, 43 + tolerance * 2, 8], center = true);

    // Clearance for display body between display surface and PCB (2.5mm)
    translate([5, -1.5, -2.25])
    cube([72 + tolerance * 2, 54 + tolerance * 2, 3.5], center = true);

    // Clearance for PCB behind the display body
    translate([5, -1.5, -(1 + 2.5 + pcb_thickness / 2)])
    cube([72 + tolerance * 2, 54 + tolerance * 2, pcb_thickness], center = true);
}

display_pcb_61x43();
