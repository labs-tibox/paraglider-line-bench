// P7_rear_feet.scad - the rear feet: two pillars on a floor, they hold the pulley-side end of
// the rods. The rods go through and stop on the plate of P4, which is glued on the pillars with
// two dowels (P6). Three wood screws into the base. Built from the modules of P8_front_feet.
// Origin: x = 0 on the rear face of the feet, flush with the rear edge of the base, toward -x;
// y = 0 on the center line; z = 0 on the top face of the base.
// Print: as drawn, floor on the bed, no support.

include <params.scad>
use <P8_front_feet.scad> // feet(), rod_holes(), screw_hole()

rear_feet_pillar_length = rod_engagement; // 13: the rod goes through
rear_feet_pillar_height = bracket_plate_top_z; // 31
rear_feet_floor_thickness = 6; // what screw_hole() of P8 expects
rear_feet_screw_x = -rear_feet_pillar_length / 2; // one row, in the middle of the floor
rear_feet_screw_y = [-42, 0, 42];
rear_feet_dowel_hole_diameter = dowel_diameter + 0.4; // 6.4: a horizontal printed hole comes out small

// cut after the union, or the floor fills the bottom of the holes
module dowel_holes() {
    for (y = [-rod_y, rod_y])
        hole_x(rear_feet_dowel_hole_diameter, y, dowel_z, -rear_feet_pillar_length - eps, eps);
}

module rear_feet() {
    difference() {
        feet(rear_feet_pillar_height, rear_feet_floor_thickness, rear_feet_pillar_length);
        rod_holes(-rear_feet_pillar_length - eps); // through
        dowel_holes();
        for (y = rear_feet_screw_y) screw_hole(rear_feet_screw_x, y);
    }
}

rear_feet();
