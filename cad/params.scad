// params.scad - the dimensions shared by several parts of the line measuring bench.
// A dimension that only one part uses is at the top of the file of that part.
// Millimeters. X along the bench, from the laser side toward the pulley; Y across, 0 on the
// center line; Z up, 0 on the top face of the plywood base.

// ---------- print quality ----------
$fn = 96; // segments per circle
eps = 0.5; // every cut goes this far past the surface it crosses

// ---------- measurement conditions ----------
axle_diameter = 8; // the risers hang on an 8 mm pin
cord_diameter = 1.2; // an old paraglider line between the sled and the weight
cord_hole_diameter = 10; // in the plate of the bracket, on the pull line

// ---------- rods and bushings ----------
rod_diameter = axle_diameter;
rod_length = 330; // bought length, used whole
rod_engagement = 13; // length of rod inside each foot
bushing_diameter = 15; // igus RJ4JP 01-08: 8 inside, 15 outside, 24 long
bushing_length = 24;
sled_bar_wall = 3.5; // material around a bushing
sled_bar_height = bushing_diameter + 2 * sled_bar_wall; // 22

// ---------- base ----------
base_length = 350;
base_width = 175;
base_thickness = 15;

// ---------- sled: how it sits on the rods ----------
sled_useful_width = 80; // free length of the axle: riser and brake handle side by side
sled_wall_width = 10; // the inner part of each bar, it holds the axle
rod_y = sled_useful_width / 2 + sled_wall_width + sled_bar_height / 2; // 61
sled_axle_z = sled_bar_height / 2; // 11 above the bottom of the sled

// ---------- pull line ----------
// The rods, the axle, the cord hole and the bottom of the pulley groove are all at this
// height: the pull does not tip the sled.
pull_line_z = 20;
rod_z = pull_line_z;
sled_bottom_z = pull_line_z - sled_axle_z; // 9

// ---------- sled: what the target, the feet and the assembly must know ----------
sled_axle_x = 10; // from the front face of the sled to the axle
sled_target_x = 30; // from the axle to the face of the target: part of the constant offset of the reading
sled_target_block_front_wall = 8; // the knot of the cord bears on it
sled_target_block_rear_wall = 4;
sled_target_block_top_z = sled_bar_height; // 22
sled_top_z = sled_bottom_z + sled_bar_height; // 31 above the base: the feet and the bracket stop there
axle_length = sled_useful_width + 2 * sled_wall_width - 2; // 98: 1 mm short of each closed end of the slots

// ---------- laser beam ----------
beam_above_pull_line = 40; // the cross of the target, above the pull line

// ---------- target (P9_target): what the slot of the sled must match ----------
target_thickness = 2.8; // printed flat, the plate comes out a little thicker
sled_target_slot_play = 0.4; // on the thickness of the target
sled_target_slot_width = target_thickness + sled_target_slot_play; // 3.2
target_wall_clearance = 1; // between the target and the walls of the sled
target_foot_width = sled_useful_width - 2 * target_wall_clearance; // 78
target_foot_height = 18; // the depth of the slot: deep, so the play barely tilts the plate
sled_cord_guide_width = 8; // the block around the cord in the slot; the foot of the target is notched around it
sled_cord_guide_top_z = sled_axle_z + sled_cord_guide_width / 2; // 15

sled_length = sled_axle_x + sled_target_x + sled_target_slot_width + sled_target_block_rear_wall; // 47.2

// ---------- pulley (P3_pulley): what the bracket and the assembly must know ----------
pulley_diameter = 36;
pulley_width = 7; // as wide as the 608 bearing
pulley_groove_radius = cord_diameter / 2 + 0.2; // 0.8
pulley_groove_half_angle = 45; // a 45 degree overhang prints without support
pulley_rim = 0.4; // flat left beside the groove: one line width
pulley_groove_depth = (pulley_width / 2 - pulley_rim - pulley_groove_radius / cos(pulley_groove_half_angle)) / tan(pulley_groove_half_angle) + pulley_groove_radius; // 2.8
pulley_line_radius = pulley_diameter / 2 - pulley_groove_depth + cord_diameter / 2; // 15.8: from the axle to the center of the cord

// ---------- pulley bracket (P4_pulley_bracket): where the pulley is ----------
bracket_plate_thickness = 5;
bracket_axle_x = 25; // from the plate face
bracket_axle_z = pull_line_z - pulley_line_radius; // 4.2: the cord leaves the pulley on the pull line
bracket_plate_top_z = sled_top_z; // 31: flush with the top of the sled

// ---------- feet (P8_front_feet in front, P7_rear_feet at the rear) ----------
feet_pillar_width = 16; // 4 mm of material on each side of the rod
feet_width = 2 * (rod_y + feet_pillar_width / 2); // 138

// ---------- dowels (P6_dowel): the bracket P4 is glued on the rear feet P7 ----------
dowel_diameter = 6;
dowel_length = bracket_plate_thickness + rod_engagement; // 18
dowel_z = 7; // under the rod hole

// ---------- the DISTO D1, manufacturer dimensions ----------
// x from the heel face (the reference of the measure) toward the laser end, z from the
// back toward the display.
d1_length = 115;
d1_width = 43.5;
d1_thickness = 23.5;

// the D1 for previews: a plain box
module d1_body() {
    translate([0, -d1_width / 2, 0]) cube([d1_length, d1_width, d1_thickness]);
}

// ---------- P5_laser_tray and P5_tray_grip ----------
// Frame shared by the two files: x = 0 at the heel plane (inner face of the rear wall),
// toward the laser end; y = 0 on the axis of the D1; z = 0 on the top of the floor.
tray_play = 0.1; // on each side of the D1 (y): the walls just touch
tray_play_x = 0.3; // in front of and behind the D1 (x)
tray_wall_thickness = 2.4; // front and side walls
tray_wall_thickness_rear = 5; // the heel wall; its outer face is the reading face
tray_floor_thickness = 2.4;
tray_inside_length = d1_length + 2 * tray_play_x; // 115.6
tray_inside_width = d1_width + 2 * tray_play; // 43.7
tray_outside_width = tray_inside_width + 2 * tray_wall_thickness; // 48.5
tray_grip_front_x = 55; // the front edge of the bar
tray_grip_length = 15; // x
tray_grip_rear_x = tray_grip_front_x - tray_grip_length; // 40
tray_grip_height = 10; // z, under the floor: the grip of the left hand
tray_grip_y_max = tray_outside_width / 2 - 10; // 14.25: the bar stops 10 short of the +y face of the tray
tray_grip_end_radius = 3; // the +y end of the bar, a half round seen from above
// The bar carries a tenon that goes up through a slot of the floor; the tenon is
// smaller than the slot by tray_grip_tenon_play on each side.
tray_grip_tenon_height = tray_floor_thickness - 0.3; // 2.1: the tenon stays 0.3 under the back of the D1
tray_grip_tenon_play = 0.3; // a printed tenon comes out a little big, a printed slot a little small
tray_grip_tenon_x_min = tray_grip_rear_x + tray_grip_tenon_play; // 40.3
tray_grip_tenon_length = tray_grip_length - 2 * tray_grip_tenon_play; // 14.4
tray_grip_tenon_y_min = -tray_inside_width / 2 + tray_grip_tenon_play; // -21.55
tray_grip_tenon_y_max = tray_grip_y_max - tray_grip_end_radius - tray_grip_tenon_play;
tray_grip_slot_y_max = tray_grip_y_max - tray_grip_end_radius; // the slot stops where the round starts

// ---------- the beaks of P5_laser_tray ----------
// The line lies in the V of both beaks. The reading is taken on the rear face of the
// heel beak: offset = sled_target_x + tray_beak_x_min = 25. The beak at the laser end
// only guides the line.
tray_beak_x_min = -tray_wall_thickness_rear; // -5: the reading face, one face with the rear wall
tray_beak_thickness = 20; // x
tray_beak_front_x_max = tray_inside_length + tray_wall_thickness; // 118
tray_beak_front_x_min = tray_beak_front_x_max - tray_beak_thickness; // 98
tray_beak_slot_width = 4; // the round bottom of the V: the loop passes, the larks head does not
tray_beak_v_angle = 60; // the opening of the V
tray_beak_slot_depth = 8; // from the top of the beak to the bottom of the V
tray_beak_slot_y = -tray_outside_width / 2 - 8; // -32.25, the axis of the V
tray_beak_y_max = -tray_inside_width / 2; // -21.85: the beak merges with the wall
tray_beak_y_min = tray_beak_slot_y - 8; // -40.25
right_handed = false; // false: tray in the left hand, beaks along -y; true: the mirror image

// ---------- helpers ----------
// the tray parts as drawn (left hand) or mirrored (right_handed)
module handed() {
    if (right_handed) mirror([0, 1, 0]) children();
    else children();
}

// round holes along an axis, given by their two ends
module hole_x(d, y, z, x_from, x_to) {
    translate([min(x_from, x_to), y, z])
        rotate([0, 90, 0])
            cylinder(d=d, h=abs(x_to - x_from));
}

module hole_y(d, x, z, y_from, y_to) {
    translate([x, min(y_from, y_to), z])
        rotate([-90, 0, 0])
            cylinder(d=d, h=abs(y_to - y_from));
}
