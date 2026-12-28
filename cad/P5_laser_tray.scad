// P5_laser_tray.scad - the tray the DISTO D1 lies in, on its back. The rear wall is the heel plane.
// Two beaks along the flank carry a V open upward and the line lies in both: the loop passes
// the V, the larks head does not. The reading is taken when the end of the loop is flush with
// the rear face of the heel beak: offset 25 (params).
// Origin: the heel plane, on the axis of the D1, on the top of the floor.
// Print: as drawn, open side up, no support. Then glue P5_tray_grip under the floor.
// right_handed = true (params) gives the mirror image.

include <params.scad>

tray_wall_height = 15; // the walls stop 8.5 under the top of the D1; the beaks are as tall
tray_outside_length = tray_wall_thickness_rear + tray_inside_length + tray_wall_thickness; // 123
tray_window_width = 25; // in the front wall, for the two optics of the D1
tray_notch_length = 25; // the window continued in the floor: a finger lifts the D1 out

module box() {
    translate([-tray_wall_thickness_rear, -tray_outside_width / 2, -tray_floor_thickness])
        cube([tray_outside_length, tray_outside_width, tray_floor_thickness + tray_wall_height]);
}

module pocket() {
    translate([0, -tray_inside_width / 2, 0])
        cube([tray_inside_length, tray_inside_width, tray_wall_height + eps]);
}

module laser_window() {
    translate([tray_inside_length - eps, -tray_window_width / 2, 0])
        cube([tray_wall_thickness + 2 * eps, tray_window_width, tray_wall_height + eps]);
    translate([tray_inside_length - tray_notch_length, -tray_window_width / 2, -tray_floor_thickness - eps])
        cube([tray_notch_length + tray_wall_thickness + eps, tray_window_width, tray_floor_thickness + 2 * eps]);
}

// through the floor: the tenon of the bar comes up in it
module support_slot() {
    translate([tray_grip_rear_x, -tray_inside_width / 2, -tray_floor_thickness - eps])
        cube([tray_grip_length, tray_grip_slot_y_max + tray_inside_width / 2, tray_floor_thickness + 2 * eps]);
}

module box_with_pocket() {
    difference() {
        box();
        pocket();
        laser_window();
        support_slot();
    }
}

// the V in the y-z plane: a round bottom of w, flanks at tray_beak_v_angle
module beak_slot_profile(w, y) {
    top = tray_wall_height;
    z0 = top - tray_beak_slot_depth; // the lowest point, 7 above the floor
    r = w / 2;
    spread = tan(tray_beak_v_angle / 2); // the flanks widen by this per unit of height
    h = top - z0 - r + eps; // from the center of the round to above the top
    translate([y, z0 + r]) circle(r=r);
    polygon([[y - r, z0 + r], [y + r, z0 + r], [y + r + h * spread, top + eps], [y - r - h * spread, top + eps]]);
}

// a beak from the bed to the top of the walls, with its V; x_min is its rear face
module beak(x_min) {
    difference() {
        translate([x_min, tray_beak_y_min, -tray_floor_thickness])
            cube([tray_beak_thickness, tray_beak_y_max - tray_beak_y_min, tray_floor_thickness + tray_wall_height]);
        translate([x_min - eps, 0, 0]) rotate([90, 0, 90])
            linear_extrude(tray_beak_thickness + 2 * eps)
                beak_slot_profile(tray_beak_slot_width, tray_beak_slot_y);
    }
}

module tray() {
    box_with_pocket();
    beak(tray_beak_x_min); // the reading one, at the heel
    beak(tray_beak_front_x_min); // the guide, at the laser end
}

handed() tray();
