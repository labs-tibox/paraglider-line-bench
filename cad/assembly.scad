// assembly.scad - the bench with every part in place, to check clearances. Nothing to print.
// sled_pos moves the sled along its travel (0 = against the front feet, 1 = against the rear feet).

include <params.scad>
use <P2_sled.scad>
use <P3_pulley.scad>
use <P4_pulley_bracket.scad>
use <P6_dowel.scad>
use <P7_rear_feet.scad>
use <P8_front_feet.scad>
use <P9_target.scad>

sled_pos = 0.5; // [0 : 0.05 : 1]  position along the travel (Customizer slider)
animate = false; // true: View > Animate, the sled sweeps the travel
show_collisions = false; // true: every overlap between the sled group and a fixed part is drawn in red
collision_check_only = false; // true: draw only the overlaps (check_collisions.sh)

pos = animate ? $t : sled_pos;

// ---------- positions ----------
rod_rear_x = base_length; // the rods stop on the plate of P4
rod_front_x = rod_rear_x - rod_length; // 20
front_feet_x = rod_front_x + rod_engagement; // 33
rear_feet_front_x = rod_rear_x - rod_engagement; // 337
sled_axle_x_min = front_feet_x + sled_axle_x; // the sled against the front feet
sled_axle_x_max = rear_feet_front_x - (sled_length - sled_axle_x); // the sled against the rear feet
axle_x = sled_axle_x_min + pos * (sled_axle_x_max - sled_axle_x_min);
pulley_x = base_length + bracket_plate_thickness + bracket_axle_x;
weight_size = [36, 36, 40]; // the 5 kg weight, drawn as a box
weight_drop = 60; // cord hanging below the pulley axle when the sled is against the front feet

module wood() color("burlywood") children();
module steel() color("silver") children();
module plastic() color("#3a3a3a") children();

// ---------- fixed parts, without color: the same geometry serves the display and the collision test ----------
module base() {
    translate([0, -base_width / 2, -base_thickness])
        cube([base_length, base_width, base_thickness]);
}

module rods() {
    for (s = [-1, 1])
        translate([rod_front_x, s * rod_y, rod_z])
            rotate([0, 90, 0])
                cylinder(d=rod_diameter, h=rod_length);
}

module blocks() {
    translate([front_feet_x, 0, 0]) front_feet();
    translate([base_length, 0, 0]) rear_feet();
    translate([base_length, 0, 0]) bracket();
}

module dowels() {
    for (s = [-1, 1])
        translate([base_length + bracket_plate_thickness, s * rod_y, dowel_z])
            rotate([0, -90, 0])
                dowel();
}

module fixed_parts() {
    base();
    rods();
    blocks();
}

// ---------- the sled group, in the frame of the sled ----------
module axle() {
    translate([0, 0, sled_axle_z])
        rotate([90, 0, 0])
            cylinder(d=axle_diameter, h=axle_length, center=true);
}

module bushings() {
    for (b = [[rod_y, false], [-rod_y, true]])
        translate([sled_bushing_from_x(b[1]), b[0], sled_axle_z])
            rotate([0, 90, 0])
                difference() {
                    cylinder(d=bushing_diameter, h=bushing_length);
                    translate([0, 0, -eps]) cylinder(d=rod_diameter + 0.1, h=bushing_length + 2 * eps);
                }
}

module sled_group() {
    plastic() sled();
    steel() axle();
    color("gold") bushings();
    color("white") translate([sled_target_x, 0, sled_target_block_top_z]) target();
}

// ---------- cord and weight ----------
module cord() {
    wall_x = axle_x + sled_target_x - sled_target_block_front_wall; // the front face of the cross member: the knot bears on it
    drop = weight_drop + axle_x - sled_axle_x_min; // the cord has a fixed length: the weight goes down as the sled goes to the pulley
    weight_top_z = bracket_axle_z - drop;
    color("green") {
        translate([wall_x - 3, 0, pull_line_z]) sphere(d=6);
        hole_x(cord_diameter, 0, pull_line_z, wall_x, pulley_x);
        translate([pulley_x + pulley_line_radius, 0, weight_top_z]) cylinder(d=cord_diameter, h=drop);
    }
    color("lightblue")
        translate([pulley_x + pulley_line_radius - weight_size[0] / 2, -weight_size[1] / 2, weight_top_z - weight_size[2]])
            cube(weight_size);
}

// ---------- collision check ----------
// the moving group intersected with the fixed parts: anything drawn is a real overlap
module collisions() {
    color("red")
        intersection() {
            translate([axle_x, 0, sled_bottom_z]) sled_group();
            fixed_parts();
        }
}

// ---------- put everything together ----------
if (!collision_check_only) {
    wood() base();
    steel() rods();
    plastic() blocks();
    color("orange") dowels();
    translate([axle_x, 0, sled_bottom_z]) sled_group();
    color("white") translate([pulley_x, 0, bracket_axle_z]) rotate([90, 0, 0]) translate([0, 0, -pulley_width / 2]) pulley();
    cord();
}
if (show_collisions || collision_check_only) collisions();

echo(str("sled travel = ", sled_axle_x_max - sled_axle_x_min, " mm, axle at x = ", axle_x));
