// P2_sled.scad - the sled: two bars on the rods, one plain bushing pressed in each
// (front of the +y bar, rear of the -y bar), the riser axle dropped in slanted slots, and a
// cross member that holds the target and the cord.
// The rods must float in the feet: never glue them.
// Origin: x = 0 on the axle, y = 0 on the center line, z = 0 under the bars.
// Print: as drawn, bars on the bed, no support.

include <params.scad>

// ---------- fits ----------
bushing_housing_fit = 0.2; // added to the bore: a press fit in PLA; open it if a rod does not slide through the pressed bushing
sled_bore_flat_above = 1; // the roof of the bore ends in a flat: a short bridge instead of a sagging ceiling
sled_bore_chamfer = 1; // lead-in at the mouth of the bushing bore
sled_axle_slot_play = 0.4; // the axle drops in by hand
sled_axle_slot_chamfer = 1; // lead-in at the exit of the slot
sled_target_slot_side_play = 0.5; // on each side of the foot of the target
sled_target_slot_chamfer = 0.5; // lead-in on top of the slot

// ---------- the bars ----------
sled_bushing_bore_diameter = bushing_diameter + bushing_housing_fit; // 15.2
sled_bar_width = sled_wall_width + sled_bar_height; // 32
sled_bar_stop_diameter = bushing_diameter - 2; // the shoulder the bushing stops on

sled_rear_x = sled_length - sled_axle_x; // 37.2, the rear face of the sled

// ---------- the axle ----------
sled_axle_slot_diameter = axle_diameter + sled_axle_slot_play; // 8.4
sled_axle_slot_angle = 60; // from the horizontal: to get out, the axle must go up and backward, against the pull

// ---------- the bushings ----------
function sled_bushing_from_x(at_rear) = at_rear ? sled_rear_x - bushing_length : -sled_axle_x; // the open end of the housing; assembly.scad uses it too

// ---------- the cross member ----------
sled_target_slot_length = target_foot_width + 2 * sled_target_slot_side_play; // 79
sled_target_slot_depth = target_foot_height;
sled_target_block_x = sled_target_x - sled_target_block_front_wall; // 22, the front face: the knot bears on it
sled_target_block_length = sled_target_block_front_wall + sled_target_slot_width + sled_target_block_rear_wall; // 15.2
sled_cord_hole_diameter = cord_diameter + 2; // 3.2: the sewn loop goes through folded, the knot does not
sled_target_slot_floor_z = sled_bar_height - sled_target_slot_depth; // 4

// ---------- parts ----------

// the section of a horizontal bore: a circle, a 45 degree roof and a short flat
module bore_profile(d) {
    r = d / 2;
    h = r + sled_bore_flat_above; // the flat, above the center
    half_flat = r * sqrt(2) - h; // where the 45 degree roof meets the flat
    hull() {
        circle(d=d);
        translate([-h, -half_flat]) square([eps, 2 * half_flat]);
    }
}

// a bushing bore along x, with a lead-in where it opens on a face
module bore_x(d, y, z, x_from, x_to, chamfer_from, chamfer_to) {
    c = sled_bore_chamfer;
    translate([x_from, y, z]) rotate([0, 90, 0]) linear_extrude(x_to - x_from) bore_profile(d);
    if (chamfer_from)
        translate([x_from - eps, y, z]) rotate([0, 90, 0]) cylinder(h=c + eps, d1=d + 2 * (c + eps), d2=d);
    if (chamfer_to)
        translate([x_to + eps, y, z]) rotate([0, -90, 0]) cylinder(h=c + eps, d1=d + 2 * (c + eps), d2=d);
}

// the slot seen from the side: the seat of the axle, the slanted way out, the lead-in
module axle_slot_profile() {
    d = sled_axle_slot_diameter;
    a = sled_axle_slot_angle;
    top = sled_bar_height;
    c = sled_axle_slot_chamfer;
    rise = top - sled_axle_z + d; // up to above the top of the bar
    hull() {
        translate([0, sled_axle_z]) circle(d=d);
        translate([rise / tan(a), sled_axle_z + rise]) circle(d=d);
    }
    x_exit = (top - sled_axle_z) / tan(a);
    half = d / 2 / sin(a);
    x_below = x_exit - c / tan(a);
    polygon([[x_below - half, top - c], [x_below + half, top - c],
             [x_exit + half + c, top + eps], [x_exit - half - c, top + eps]]);
}

module axle_slot() {
    y_in = sled_useful_width / 2 - eps;
    y_out = sled_useful_width / 2 + sled_wall_width;
    translate([0, y_out, 0])
        rotate([90, 0, 0])
            linear_extrude(y_out - y_in)
                axle_slot_profile();
}

module bar_block() {
    difference() {
        translate([-sled_axle_x, sled_useful_width / 2, 0])
            cube([sled_length, sled_bar_width, sled_bar_height]);
        axle_slot();
    }
}

// a bar on the +y side, its bushing at the front or at the rear
module bar(at_rear) {
    from_x = sled_bushing_from_x(at_rear);
    to_x = from_x + bushing_length;
    difference() {
        bar_block();
        hole_x(sled_bar_stop_diameter, rod_y, sled_axle_z, -sled_axle_x - eps, sled_rear_x + eps);
        bore_x(sled_bushing_bore_diameter, rod_y, sled_axle_z,
               at_rear ? from_x : from_x - eps, at_rear ? to_x + eps : to_x, !at_rear, at_rear);
    }
}

// the cross member, with the slot of the target and the cord guide
module target_block() {
    difference() {
        translate([sled_target_block_x, -sled_useful_width / 2, 0])
            cube([sled_target_block_length, sled_useful_width, sled_bar_height]);
        target_slot();
    }
    cord_guide();
}

module cord_guide() {
    translate([sled_target_x - eps, -sled_cord_guide_width / 2, sled_target_slot_floor_z - eps])
        cube([sled_target_slot_width + 2 * eps, sled_cord_guide_width, sled_cord_guide_top_z - sled_target_slot_floor_z + eps]);
}

// ---------- cuts ----------

module cord_hole() {
    hole_x(sled_cord_hole_diameter, 0, sled_axle_z, sled_target_block_x - eps, sled_target_block_x + sled_target_block_length + eps);
}

module target_slot() {
    w = sled_target_slot_width;
    l = sled_target_slot_length;
    top = sled_bar_height;
    c = sled_target_slot_chamfer;
    translate([sled_target_x, -l / 2, top - sled_target_slot_depth])
        cube([w, l, sled_target_slot_depth + eps]);
    hull() {
        translate([sled_target_x, -l / 2, top - c]) cube([w, l, eps]);
        translate([sled_target_x - c, -l / 2, top]) cube([w + 2 * c, l, eps]);
    }
}

module sled() {
    difference() {
        union() {
            bar(false); // +y, bushing at the front
            mirror([0, 1, 0]) bar(true); // -y, bushing at the rear
            target_block();
        }
        cord_hole();
    }
}

sled();
