# Paraglider line measuring bench

A small bench you build yourself to measure the lines of your paraglider at home, on a
table, and compare them with the manufacturer's line plan.

Lines stretch and shrink with use, and a wing whose lines have drifted no longer flies as
designed. A workshop checks this by measuring every line under a fixed tension. This
bench does the same measurement: it pulls the line with a constant force of 5 daN (the
weight of 5.1 kg) while you read its length with a laser distance meter.

![the bench on a table: the pulley bracket hooked under the edge, the weight hanging, a riser on the sled](doc/img/bench_on_table.jpg)

> **Warning.** This bench gives lengths. It does not tell you what to do with them, and
> changing the trim of a wing changes how it flies. If you are not sure how to read the
> numbers, take them to a service workshop. The bench has been used on one wing (FLARE
> Moustache 18) with one laser meter (Leica DISTO D1). You use it at your own risk.

## Is it for me?

You need:

- a **3D printer** with a bed of at least 180 × 180 mm, or someone who prints for you;
- a **Leica DISTO D1** laser distance meter: the tray is made to its size (another meter
  means changing one part, see [Modifying](#modifying));
- basic tools: a hacksaw and a file for the steel rod, a screwdriver, a saw for the
  board unless the shop cuts it;
- room to lay a line out straight: a table and 8 m of free space in front of it.

Count about 30 € of material, without the laser meter.

## Shopping list

| ✓ | Item | Qty | Details |
|---|---|---|---|
| ☐ | Ground steel rod, Ø 8 mm, 330 mm long | 3 | sold as "8 mm linear shaft" for 3D printers. Two are used whole; the third is cut into a 98 mm piece and a 22 mm piece |
| ☐ | Plain bushing igus RJ4JP-01-08 | 2 | 8 mm inside, 15 mm outside, 24 mm long. Take a third one as a spare |
| ☐ | Ball bearing 608 | 1 | the skateboard bearing: 8 × 22 × 7 mm |
| ☐ | Plywood board, 350 × 175 mm, 15 mm thick | 1 | the length can be more, not less than 345 mm |
| ☐ | Countersunk wood screws, 3 × 20 mm | 5 | 4 × 20 also fit. Never longer than 20 mm: they would come out under the board |
| ☐ | Cyanoacrylate glue (super glue) | 1 | |
| ☐ | PLA filament | less than 300 g | any color for the parts, plus a little **white** for the target |
| ☐ | Thin cord, 1 to 1.5 mm, about 1 m | 1 | an old paraglider line with a sewn loop is ideal: it does not stretch |
| ☐ | A weight of 5.1 kg | 1 | a water container on a kitchen scale works: weigh it with its hook |
| ☐ | A black permanent marker | 1 | to fill the cross of the target |

## Printing list

The files are in [cad/stl/](cad/stl/), already turned the right way up: load them and
print. **No part needs support.**

Two settings cover everything:

- **Standard**: 0.2 mm layers, 20 % infill, 4 walls, 8 mm brim.
- **Fine**: 0.15 mm layers, 100 % infill, 8 mm brim.

| ✓ | File | Qty | Setting | What it is |
|---|---|---|---|---|
| ☐ | `P2_sled.stl` | 1 | Standard | the sled that slides on the rods and carries the riser |
| ☐ | `P4_pulley_bracket.stl` | 1 | Standard | holds the pulley and hooks under the table edge |
| ☐ | `P7_rear_feet.stl` | 1 | Standard | holds the rods, pulley side |
| ☐ | `P8_front_feet.stl` | 1 | Standard | holds the rods, your side |
| ☐ | `P5_laser_tray.stl` | 1 | Standard | the tray the laser meter lies in |
| ☐ | `P5_tray_grip.stl` | 1 | Standard | the handle glued under the tray |
| ☐ | `P3_pulley.stl` | 1 | Fine | the pulley ring, pressed on the bearing |
| ☐ | `P6_dowel.stl` | 2 | Fine | two pins that locate the bracket on the rear feet |
| ☐ | `P9_target.stl` | 1 | Fine, **white** | the plate the laser aims at |

Do not lower the wall count on the Standard parts: at 20 % infill, the walls are what
makes them strong around the bushings and the rods.

As drawn, you hold the tray in your left hand and the line in your right hand. If you
prefer the other way round, print `P5_laser_tray_right.stl` and `P5_tray_grip_right.stl`
instead.

## Assembly

![the assembled bench as drawn, sled at mid travel](doc/img/assembled_bench.png)

1. **Bushings.** Press one bushing into each bar of the sled, by hand, until it stops. A
   rod must then slide through it under its own weight.
2. **Axles.** From the third rod, cut one piece of 98 mm (the axle of the riser) and one
   of 22 mm (the axle of the pulley). File the cut ends smooth.
3. **Pulley.** Press the bearing into the pulley ring, by hand or in a vise, never with a
   hammer. Slide the pulley between the two cheeks of the bracket and push the 22 mm
   piece through.
4. **Bracket.** Glue the bracket on the rear feet with the two dowels.
5. **Rear feet.** Screw the rear feet on the board, flush with one end, without
   tightening. The lip of the bracket hangs below the board.
6. **Rods and sled.** Push the two long rods through the rear feet until they touch the
   bracket, then thread the sled on the rods. Bring the sled against the rear feet and
   tighten their screws.
7. **Front feet.** Cap the free ends of the rods with the front feet, bring the sled
   against them, and screw them down. **Never glue the rods**: they must stay loose in
   their holes, this is what lets the sled slide freely.
8. **Cord.** Pass the cord through the small hole in the middle of the sled and tie a
   knot in front. Run it through the hole of the bracket and over the pulley, and hang
   the weight on it.
9. **Target.** Fill the engraved cross with the marker and drop the target into the slot
   of the sled.
10. **Tray.** Glue the grip under the tray, its tenon in the slot of the floor.

Check: pushed with a finger, the sled slides from one end to the other with no hard
spot. If a rod does not slide through a pressed bushing, see [Modifying](#modifying).

![the sled sliding from one end of the rods to the other](doc/img/sled_travel.gif)

## Measuring a line

1. Put the bench at the edge of the table, the lip of the bracket hooked under the edge:
   the pull holds it there, no clamp needed. Hang the weight.
2. Lift the 98 mm axle out of the sled, thread the riser of the wing on it, and drop it
   back into its two slots. Keep the riser in the middle of the axle.
3. Lay the laser meter in the tray, on its back, its rear end against the thick wall.
4. Take the line to measure at the canopy end and walk away until the sled leaves its
   stop and the weight lifts: the line is now pulled at 5 daN.
5. Lay the line in the two V notches along the side of the tray. Slide your hand until
   the end of the line's loop is level with the rear face of the tray.
6. Aim at the cross of the target and take the measure.

![step 2: the riser and the brake handle threaded on the axle of the sled](doc/img/riser_on_axle.jpg)

![the laser meter in its tray, the grip underneath](doc/img/P5_laser_tray_assembly.png)

### The 25 mm to subtract

The target is 30 mm behind the axle of the riser, and the line ends 5 mm behind the
laser meter: every reading is the length of the line **plus 25 mm**. Subtract 25 mm from
each reading before you compare it with the line plan, or enter it once as the offset
in we-measure.io (below).

## Using it with we-measure.io

[we-measure.io](https://we-measure.io) is a free web application (it lives on donations)
made for exactly this job, and this bench was designed to be used with it. It is an
independent project: this bench is not affiliated with it.

What it does for you:

- it holds the line plan and the nominal lengths of many wings;
- it reads the DISTO D1 over Bluetooth: each press on the button of the meter fills the
  next line of the table, so you never type a length;
- it checks that the readings are plausible, compares left and right, and compares with
  the nominal lengths and with your earlier measurements;
- it simulates the effect of loops on the trim, and exports a PDF report or an XLSX file.

What you need: a computer or an Android phone with Bluetooth, and Chrome or Edge (the
application talks to the meter through the browser).

What it asks of the measuring setup, and how this bench answers:

- **a constant load on the line**: the weight on the pulley;
- **low friction**: the sled on its two bushings, the pulley on a ball bearing;
- **a constant offset**: the distance between the reading and the true length must stay
  the same for a whole session. Here it is always 25 mm: enter it once in the offset
  setting of we-measure.

Start with its [manual](https://we-measure.io/manual) and its
[FAQ](https://we-measure.io/faq): the application changes over time, they are the
reference.

## Modifying

The parts are drawn with [OpenSCAD](https://openscad.org/), one file per part, the
shared dimensions in `params.scad`. [cad/README.md](cad/README.md) explains how to open
them, change a dimension and export the STL files.

Two changes you may need:

- **A rod does not slide through its bushing**: your printer makes the bore a little
  tight. Raise `bushing_housing_fit` in `P2_sled.scad` and print the sled again.
- **Another laser meter**: set its length, width and thickness in the `d1_*` dimensions
  of `params.scad` and export the tray again.

## License

Copyright © 2026 labs-tibox.

The design files, the STL files and this documentation are published under
[CC BY-NC-SA 4.0](LICENSE): you may build the bench, modify it and share your version, as
long as you credit the author, keep the same license, and do not use it commercially.
For a commercial use, ask the author: open an issue on this repository.
