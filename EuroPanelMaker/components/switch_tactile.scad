tolerance = 0.3;
$fn = $preview ? 20 : 100;

module switch_tactile() {
    translate([0,0,-4]){
    cylinder(5, 4.5, 4.5);
    translate([-2.5,0,0])
    cube([5, 16, 5]);
    }
}

switch_tactile();
