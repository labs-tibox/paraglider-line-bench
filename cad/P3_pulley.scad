// P3_pulley.scad - the pulley: a ring with a V groove, pressed on a 608 bearing, faces flush.
// Press the bearing by hand or in a vise, then a drop of cyanoacrylate.
// Origin: center of one face, axis Z. Print: as drawn, 100 % infill.

include <params.scad>

pulley_bearing_seat_diameter = 22.2; // press fit of the 608
pulley_seat_chamfer = 0.5; // lead-in on both faces

// the groove in a plane through the axis: x = radius, y = along the axis
module groove_profile() {
    a = pulley_groove_half_angle;
    r = pulley_groove_radius;
    bottom_x = pulley_diameter / 2 - pulley_groove_depth + r; // center of the round bottom
    reach = pulley_groove_depth + 2; // the flanks go on past the rim
    hull() {
        translate([bottom_x, 0]) circle(r=r);
        polygon([for (s = [-1, 1], k = [0, 1])
            [bottom_x - r * sin(a) + k * reach * cos(a), s * (r * cos(a) + k * reach * sin(a))]]);
    }
}

module pulley() {
    difference() {
        cylinder(d=pulley_diameter, h=pulley_width);
        translate([0, 0, pulley_width / 2])
            rotate_extrude()
                groove_profile();
        translate([0, 0, -eps])
            cylinder(d=pulley_bearing_seat_diameter, h=pulley_width + 2 * eps);
        translate([0, 0, -eps])
            cylinder(d1=pulley_bearing_seat_diameter + 2 * (pulley_seat_chamfer + eps), d2=pulley_bearing_seat_diameter, h=pulley_seat_chamfer + eps);
        translate([0, 0, pulley_width - pulley_seat_chamfer])
            cylinder(d1=pulley_bearing_seat_diameter, d2=pulley_bearing_seat_diameter + 2 * (pulley_seat_chamfer + eps), h=pulley_seat_chamfer + eps);
    }
}

pulley();
