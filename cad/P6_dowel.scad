// P6_dowel.scad - the dowel that glues the bracket P4 on a pillar of the rear feet P7.
// Origin: on the axis, at one end. Print: 2, standing up, no support.

include <params.scad>

dowel_chamfer = 0.5; // at both ends

module dowel() {
    d = dowel_diameter;
    c = dowel_chamfer;
    hull() {
        translate([0, 0, c]) cylinder(d=d, h=dowel_length - 2 * c);
        cylinder(d=d - 2 * c, h=dowel_length);
    }
}

dowel();
