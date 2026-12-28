// assembly_laser_tray.scad - the laser side: P5_laser_tray with P5_tray_grip glued under its floor, and
// the DISTO D1 as a ghost. Nothing to print.
// show_d1 draws the D1; exploded drops the bar to show the slot; right_handed is in params.

include <params.scad>
use <P5_laser_tray.scad>
use <P5_tray_grip.scad>

show_d1 = true;
exploded = false;
explode_drop = 20; // z

handed() {
    color("Gainsboro") tray();
    color("SteelBlue") translate([0, 0, exploded ? -explode_drop : 0]) tray_grip();
}
if (show_d1) color("DimGray", 0.35) d1_body();
