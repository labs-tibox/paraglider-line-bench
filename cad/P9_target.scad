// P9_target.scad - the white plate the laser aims at, removable. Its foot drops into the slot
// of the sled, notched around the cord guide. Fill the engraved cross with a black marker.
// Origin: front face of the plate, on the center line, at the top of the slot; thickness toward +x.
// Print: for_print = true, flat on its back, white PLA, 100 % infill, brim.

include <params.scad>

target_head_height = target_wall_clearance; // 1
target_top_width = sled_useful_width + 2 * sled_wall_width; // 100
target_top_height = 70;
target_cross_z = beam_above_pull_line - (sled_target_block_top_z - sled_axle_z); // 29 above the slot
target_cross_length = 30;
target_cross_width = 1.5;
target_cross_depth = 0.8; // enough to hold the ink of a marker

target_foot_bottom_z = -target_foot_height; // -18
target_notch_play = 1; // around the cord guide
target_notch_width = sled_cord_guide_width + 2 * target_notch_play; // 10
target_notch_height = sled_cord_guide_top_z - (sled_target_block_top_z - target_foot_height) + target_notch_play; // 12
target_foot_chamfer = 0.6; // lead-in on the bottom edges of the foot

module aim_cross() {
    for (along_y = [true, false])
        translate([-eps, along_y ? -target_cross_length / 2 : -target_cross_width / 2, target_cross_z - (along_y ? target_cross_width / 2 : target_cross_length / 2)])
            cube([target_cross_depth + eps, along_y ? target_cross_length : target_cross_width, along_y ? target_cross_width : target_cross_length]);
}

module plate() {
    union() {
        hull() {
            translate([0, -target_foot_width / 2, target_foot_bottom_z + target_foot_chamfer])
                cube([target_thickness, target_foot_width, target_foot_height - target_foot_chamfer + target_head_height]);
            translate([target_foot_chamfer / 2, -target_foot_width / 2 + target_foot_chamfer, target_foot_bottom_z])
                cube([target_thickness - target_foot_chamfer, target_foot_width - 2 * target_foot_chamfer, eps]);
        }
        translate([0, -target_top_width / 2, target_head_height])
            cube([target_thickness, target_top_width, target_top_height]);
    }
}

module guide_notch() {
    translate([-eps, -target_notch_width / 2, target_foot_bottom_z - eps])
        cube([target_thickness + 2 * eps, target_notch_width, target_notch_height + eps]);
}

module target() {
    difference() {
        plate();
        aim_cross();
        guide_notch();
    }
}

for_print = false; // true: laid flat for the printer, front face up

if (for_print) translate([0, 0, target_thickness]) rotate([0, 90, 0]) target();
else target();
