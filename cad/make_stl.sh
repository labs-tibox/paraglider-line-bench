#!/bin/bash
# Export the printed parts of the sliding bench to stl/, laid flat for the printer.
# Usage: ./make_stl.sh
#        OPENSCAD=openscad-snapshot ./make_stl.sh   another binary
set -e
cd "$(dirname "$0")"
mkdir -p stl
OPENSCAD="${OPENSCAD:-openscad}"
OPENSCAD_OPTS="${OPENSCAD_OPTS---backend=manifold}"

export_part() {   # export_part <output name> <scad file> [extra -D options]
    echo "== $1"
    "$OPENSCAD" -q $OPENSCAD_OPTS -o "stl/$1.stl" "${@:3}" "$2"
}

export_part P2_sled P2_sled.scad    # the sled
export_part P3_pulley   P3_pulley.scad
export_part P4_pulley_bracket  P4_pulley_bracket.scad  -D for_print=true
export_part P6_dowel    P6_dowel.scad                         # print 2
export_part P7_rear_feet P7_rear_feet.scad
export_part P8_front_feet P8_front_feet.scad
export_part P9_target   P9_target.scad   -D for_print=true     # white PLA
export_part P5_laser_tray P5_laser_tray.scad                              # flat, open side up, no support
export_part P5_tray_grip P5_tray_grip.scad -D for_print=true   # flat on its bottom face, tenon up, glued under P5_laser_tray
export_part P5_laser_tray_right P5_laser_tray.scad -D right_handed=true           # the mirror variant: the tray in the right hand
export_part P5_tray_grip_right P5_tray_grip.scad -D for_print=true -D right_handed=true   # its bar, the round at the -y end

echo "done: $(ls stl | wc -l) files in stl/"
