// P8_front_feet.scad - the front feet: two pillars on a floor, they hold the laser-side end of
// the rods. The rod holes are blind and loose: the rods float in them, no glue. Two wood screws
// into the base. P7_rear_feet uses the modules of this file.
// Origin: x = 0 on the rear face of the pillars, where the sled stops, toward -x; y = 0 on the
// center line; z = 0 on the top face of the base.
// Print: as drawn, floor on the bed, no support.

include <params.scad>

front_feet_rod_hole_diameter = 8.4; // a horizontal printed hole comes out small: the 8 mm rod floats in it
front_feet_rod_stop = 2; // material left in front of the rod end
front_feet_pillar_length = rod_engagement + front_feet_rod_stop; // 15
front_feet_pillar_height = sled_top_z; // 31: flush with the top of the sled
front_feet_floor_thickness = 6; // the pads under the screws: enough for a countersunk head
front_feet_center_thickness = 2; // the floor between the pads only keeps the spacing of the pillars
front_feet_pad_width = 12; // from the inner face of a pillar inward, around the screw
front_feet_screw_hole_diameter = 4.5; // 3 x 20 or 4 x 20 wood screws, never 25: they would come out under the base
front_feet_countersink_diameter = 9;
front_feet_countersink_depth = 2.5;
front_feet_pillar_inner_y = rod_y - feet_pillar_width / 2; // 53
front_feet_screw_x = -front_feet_pillar_length / 2; // -7.5
front_feet_screw_y = [-1, 1] * (front_feet_pillar_inner_y - front_feet_pad_width / 2); // +-47: outside the useful width of the axle

module pillar(h, l) {
    translate([-l, rod_y - feet_pillar_width / 2, 0])
        cube([l, feet_pillar_width, h]);
}

module floor_plate(t, l) {
    translate([-l, -feet_width / 2, 0])
        cube([l, feet_width, t]);
}

module pad() {
    translate([-front_feet_pillar_length, front_feet_pillar_inner_y - front_feet_pad_width, 0])
        cube([front_feet_pillar_length, front_feet_pad_width, front_feet_floor_thickness]);
}

// the body shared with P7: two pillars h high on a floor t thick, all l long
module feet(h, t, l) {
    pillar(h, l);
    mirror([0, 1, 0]) pillar(h, l);
    floor_plate(t, l);
}

// from the rear face of the pillars to x_from: blind here, through on P7
module rod_holes(x_from) {
    for (y = [-rod_y, rod_y])
        hole_x(front_feet_rod_hole_diameter, y, rod_z, x_from, eps);
}

module screw_hole(x, y) {
    t = front_feet_floor_thickness;
    translate([x, y, -eps]) cylinder(d=front_feet_screw_hole_diameter, h=t + 2 * eps);
    translate([x, y, t - front_feet_countersink_depth])
        cylinder(d1=front_feet_screw_hole_diameter, d2=front_feet_countersink_diameter, h=front_feet_countersink_depth + eps);
}

module front_feet() {
    difference() {
        union() {
            feet(front_feet_pillar_height, front_feet_center_thickness, front_feet_pillar_length);
            pad();
            mirror([0, 1, 0]) pad();
        }
        rod_holes(-rod_engagement); // blind: the rod bottoms 13 in
        for (y = front_feet_screw_y) screw_hole(front_feet_screw_x, y);
    }
}

front_feet();
