// Rigid flange shaft coupling - educational parametric model
// Units: mm. Preliminary geometry only; not strength-checked.
$fn = 96;

shaft_bore_d = 20;
hub_od = 40;
hub_length = 30;
flange_od = 80;
flange_thickness = 10;
bolt_count = 4;
bolt_circle_d = 60;
bolt_hole_d = 8; // assumed clearance hole

module coupling_half() {
    difference() {
        union() {
            // Hub projects outward from the mating flange face
            translate([0,0,-hub_length])
                cylinder(d=hub_od, h=hub_length);
            cylinder(d=flange_od, h=flange_thickness);
        }
        // Continuous shaft bore
        translate([0,0,-hub_length-1])
            cylinder(d=shaft_bore_d, h=hub_length+flange_thickness+2);
        // Bolt clearance holes through flange
        for (i=[0:bolt_count-1]) {
            rotate([0,0,360*i/bolt_count])
                translate([bolt_circle_d/2,0,-1])
                    cylinder(d=bolt_hole_d, h=flange_thickness+2);
        }
    }
}

// Two identical halves meet at z=0; second half is mirrored
color("silver") coupling_half();
color("lightsteelblue")
    translate([0,0,flange_thickness])
        rotate([180,0,0]) coupling_half();

// Separate simple fastener placeholders, shown in assembly position
for (i=[0:bolt_count-1]) {
    rotate([0,0,360*i/bolt_count])
        translate([bolt_circle_d/2,0,flange_thickness/2])
            color("gold") cylinder(d=7.5,h=flange_thickness);
}
