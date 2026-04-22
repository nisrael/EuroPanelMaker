tolerance = 0.3;
$fn = $preview ? 20 : 100;

module switch_tactile() {
    translate([0,0,-4]){
    cylinder(8, 4, 4);
    translate([-4,0,0])
    cube([8, 16, 8]);
    }
}

switch_tactile();
