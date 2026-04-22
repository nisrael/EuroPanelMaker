tolerance = 0.3;
$fn = $preview ? 20 : 100;

module switch_dpdt() {
    // Shaft hole: 6mm diameter through panel
    cylinder(r = 3 + tolerance, h = 8);

    // Body: 12mm x 13mm (parallel to panel), 10mm deep behind panel
    translate([0, 0, -5])
    cube([12 + tolerance * 2, 13 + tolerance * 2, 10], center = true);
}

switch_dpdt();
