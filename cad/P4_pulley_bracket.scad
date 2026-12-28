// P4_pulley_bracket.scad - the rear bracket: a plate glued on the rear feet P7 with two dowels (P6),
// two cheeks that carry the pulley, and a lip that hooks under the table edge, so that the
// table holds the pull. The four screws into the edge of the base are optional (3 mm pilot holes).
// Origin: x = 0 on the rear face of the base, toward +x; y = 0 on the center line; z = 0 on
// the top face of the base.
// Print: for_print = true, plate on the bed, no support.

include <params.scad>

bracket_plate_width = feet_width; // 138: flush with the pillars of P7
bracket_lip_height = 35; // below the base: hooks the table edge
bracket_plate_bottom_z = -base_thickness - bracket_lip_height; // -50
bracket_screw_y = [-60, -25, 25, 60]; // 4 x 40 wood screws into the edge of the base, optional
bracket_dowel_hole_diameter = dowel_diameter + 0.2; // 6.2
bracket_screw_z = -base_thickness / 2; // the middle of the edge
bracket_screw_hole_diameter = 4.5;
bracket_countersink_diameter = 9;
bracket_countersink_depth = 2.5;
bracket_cheek_thickness = 6;
bracket_boss_thickness = 1; // a boss on each cheek, around the axle: it touches the inner ring of the bearing only
bracket_boss_diameter = 11.5; // under the inner ring diameter (12.1)
bracket_axle_play = 0.5; // between the pulley and the bosses
bracket_inner_width = pulley_width + 2 * bracket_boss_thickness + bracket_axle_play; // 9.5
bracket_cheek_margin = 3; // the cheeks go this far past the pulley
bracket_axle_hole_diameter = 8.2; // an offcut of the 8 mm rod, held by friction

bracket_cheek_inner_y = bracket_inner_width / 2; // 4.75
bracket_cheek_outer_y = bracket_cheek_inner_y + bracket_cheek_thickness; // 10.75
bracket_cheek_radius = pulley_diameter / 2 + bracket_cheek_margin; // 21

module back_plate_profile() {
    translate([-bracket_plate_width / 2, bracket_plate_bottom_z])
        square([bracket_plate_width, bracket_plate_top_z - bracket_plate_bottom_z]);
}

module back_plate() {
    rotate([90, 0, 90]) // the 2D (u, v) plane becomes (y, z), the extrusion goes along +x
        linear_extrude(bracket_plate_thickness)
            back_plate_profile();
}

module screw_holes() {
    for (y = bracket_screw_y) {
        hole_x(bracket_screw_hole_diameter, y, bracket_screw_z, -eps, bracket_plate_thickness + eps);
        translate([bracket_plate_thickness - bracket_countersink_depth - eps, y, bracket_screw_z])
            rotate([0, 90, 0])
                cylinder(d1=bracket_screw_hole_diameter, d2=bracket_countersink_diameter, h=bracket_countersink_depth + eps);
    }
}

module cheek_profile() {
    hull() {
        translate([bracket_plate_thickness + bracket_axle_x, bracket_axle_z]) circle(r=bracket_cheek_radius);
        translate([bracket_plate_thickness, bracket_axle_z - bracket_cheek_radius])
            square([eps, 2 * bracket_cheek_radius]);
    }
}

module cheek() {
    translate([0, bracket_cheek_outer_y, 0])
        rotate([90, 0, 0])
            linear_extrude(bracket_cheek_thickness)
                cheek_profile();
}

// a 45 degree cone, wide at the cheek: it prints without overhang
module boss() {
    translate([bracket_plate_thickness + bracket_axle_x, bracket_cheek_inner_y, bracket_axle_z])
        rotate([90, 0, 0])
            cylinder(d1=bracket_boss_diameter + 2 * bracket_boss_thickness, d2=bracket_boss_diameter, h=bracket_boss_thickness);
}

module axle_hole() {
    hole_y(bracket_axle_hole_diameter, bracket_plate_thickness + bracket_axle_x, bracket_axle_z, -bracket_cheek_outer_y - eps, bracket_cheek_outer_y + eps);
}

module cord_hole() {
    hole_x(cord_hole_diameter, 0, pull_line_z, -eps, bracket_plate_thickness + eps);
}

module dowel_holes() {
    for (s = [-1, 1])
        hole_x(bracket_dowel_hole_diameter, s * rod_y, dowel_z, -eps, bracket_plate_thickness + eps);
}

module bracket() {
    difference() {
        union() {
            back_plate();
            cheek();
            boss();
            mirror([0, 1, 0]) { cheek(); boss(); }
        }
        screw_holes();
        dowel_holes();
        axle_hole();
        cord_hole();
    }
}

for_print = false; // true: laid flat for the printer, plate on the bed

if (for_print) rotate([0, -90, 0]) bracket();
else bracket();
