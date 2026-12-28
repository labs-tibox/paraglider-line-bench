// P5_tray_grip.scad - the bar glued under the floor of P5_laser_tray: the grip of the left hand,
// thumb on the DIST button. A tenon on top goes up through the slot of the floor.
// Origin: the frame of P5_laser_tray (params); the bar is drawn in place under the floor.
// Print: for_print = true, bottom face on the bed, tenon up, no support.
// right_handed = true (params) gives the mirror image.

include <params.scad>

for_print = false; // true: on the print bed, bottom face down, the tenon up

// the bar seen from above: straight sides, the +y end a half round
module bar_outline() {
    r = tray_grip_end_radius;
    hull() {
        translate([tray_grip_rear_x, -tray_outside_width / 2]) square([tray_grip_length, eps]);
        for (x = [tray_grip_rear_x + r, tray_grip_front_x - r])
            translate([x, tray_grip_y_max - r]) circle(r=r);
    }
}

module tray_grip() {
    translate([0, 0, -tray_floor_thickness - tray_grip_height])
        linear_extrude(tray_grip_height) bar_outline();
    translate([tray_grip_tenon_x_min, tray_grip_tenon_y_min, -tray_floor_thickness])
        cube([tray_grip_tenon_length, tray_grip_tenon_y_max - tray_grip_tenon_y_min, tray_grip_tenon_height]);
}

handed() {
    if (for_print)
        translate([0, 0, tray_floor_thickness + tray_grip_height]) tray_grip();
    else
        tray_grip();
}
