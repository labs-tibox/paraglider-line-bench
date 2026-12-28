# CAD files (OpenSCAD)

One file per printed part, plus `params.scad` for the dimensions the parts share. Each
file starts with what the part is, where its origin is and how to print it.

## Install

[OpenSCAD](https://openscad.org/), a recent development snapshot: the scripts use the
Manifold backend (`--backend=manifold`), which the 2021.01 release does not have. In the
application: Preferences > Advanced > 3D Rendering backend: **Manifold**.

## Files

| File | Part | Print |
|---|---|---|
| `params.scad` | shared dimensions and the two hole helpers | |
| `P2_sled.scad` | the sled, one bushing in each bar | 1 |
| `P3_pulley.scad` | the pulley, a ring on a 608 bearing | 1 |
| `P4_pulley_bracket.scad` | the rear bracket: pulley cheeks, lip under the table edge | 1 |
| `P5_laser_tray.scad` | the tray of the DISTO D1, with its two V beaks | 1 |
| `P5_tray_grip.scad` | the grip bar glued under the tray | 1 |
| `P6_dowel.scad` | the dowel that glues P4 on P7 | 2 |
| `P7_rear_feet.scad` | the rod feet, pulley side | 1 |
| `P8_front_feet.scad` | the rod feet, laser side | 1 |
| `P9_target.scad` | the target | 1, white PLA |
| `assembly.scad` | the bench in place, with the collision test | |
| `assembly_laser_tray.scad` | the tray, its bar and the D1 in place | |
| `make_stl.sh` | exports every part to `stl/`, laid flat for the printer | |
| `check_collisions.sh` | scans the travel of the sled and reports any overlap with a fixed part | |

`-D right_handed=true` gives the mirror image of `P5_laser_tray` and `P5_tray_grip` (tray in the
right hand); `make_stl.sh` exports both variants.

## How to use

1. Open a part file in OpenSCAD. F5 for a quick preview, F6 for the final render.
2. A dimension shared by several parts is in `params.scad`; a dimension of one part is at
   the top of its file. Every number is named, none is inside a module.
3. Export: after F6, File > Export > STL. Or from the terminal:

```
./make_stl.sh                              # every part, print orientation, into stl/
OPENSCAD=/path/to/openscad ./make_stl.sh   # with another binary
```

4. `assembly.scad`: in the Customizer panel (Window > Customizer), move `sled_pos` from 0
   to 1 to slide the sled along its travel (257 mm).
   - `animate = true` then View > Animate (FPS 10, Steps 50): the sled sweeps the travel.
   - `show_collisions = true`: every overlap between the sled group (sled, axle, target)
     and a fixed part is drawn in red. Trust it after F6 only.
   - `./check_collisions.sh` does it from the terminal at five positions and measures the
     overlap volume: faces that only touch are not collisions. Extra `-D` options are
     passed through. It needs `python3`.

After a render the console must print `Status: NoError`, with no WARNING.
