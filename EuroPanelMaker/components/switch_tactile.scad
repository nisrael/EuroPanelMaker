tolerance = 0.3;
$fn = $preview ? 20 : 100;

module switch_tactile() {
    // Shaft hole: 3.1mm diameter through panel
    cylinder(r = 1.55 + tolerance, h = 8);

    // Body: 6x6mm, 3.5mm deep behind panel
    translate([0, 0, -3.75])
    cube([6 + tolerance * 2, 6 + tolerance * 2, 6.5], center = true);
}

switch_tactile();
