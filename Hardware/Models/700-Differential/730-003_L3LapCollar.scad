// #730-003 L3 Lap Collar — parametric source.
// Clamps the L3 tube (#420-003, C-505) on Diff Body A's spigot (specs/004.1 row 21). That end of L3 is
// its adjusting end: the tube is cut 1.0 short of stop to stop, slides on the spigot (drawn at the slip
// clearance in 730-001's revised) to the span the L3 span gauge sets, and this collar then squeezes it
// onto the spigot. The tube's end never reaches Body A's step.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// FRAME, joints.scad's: the tube on +Z, z = 0 the collar's end at the spigot's tip, the slit and the
// clamp ears on +Y. diff_assembly.scad places it on Body A's spigot with +Y on Body A's -Z, which is up
// in the robot (Body A is carried in turned over), away from the differential's cover below.
//
// CONSTRUCTION. joints.scad's clamp_sleeve() on the tube's square section at FIT_PRESS: one piece, slit
// on top, two M3 x 10 socket head screws across the slit into nuts trapped in the far ear. It is
// COLLAR_LEN long, the spigot's lap less the tube's 1.0 allowance, so it covers the tube from its end
// to the spigot's tip. The tube's corner radius is not catalogued (007.1 § C-505); 1.0 is assumed, and a
// tube with larger corners clamps on its flats all the same.
//
// PRINT. On its end, z = 0 down; the M3 holes across the ears print as horizontal bridges.

include <../joints.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
C505          = [22.000, 1.000];   // the tube: side, assumed corner radius
COLLAR_LEN    = 14.000;            // Body A's 15.0 spigot, less the tube's 1.0 allowance at its step
COLLAR_WALL   = 3.000;
COLLAR_GAP    = 1.000;
COLLAR_BOLTS  = 2;
COLLAR_SCREW_L = 10;               // M3 x 10 across the ears

function l3_collar_len() = COLLAR_LEN;
function l3_collar_half() = clamp_section_y(C505) + FIT_PRESS + COLLAR_WALL;   // the sleeve's outside, from the axis

module l3_lap_collar() clamp_sleeve(C505, COLLAR_LEN, COLLAR_WALL, COLLAR_GAP, "M3", COLLAR_BOLTS, "all", FIT_PRESS);

// The collar's two M3 screws and nuts, in the collar's frame, for an assembly's clash check.
module l3_collar_hardware()
    let(y0 = clamp_section_y(C505) + FIT_PRESS + COLLAR_WALL - JOINT_MIN_WALL, x = COLLAR_GAP / 2 + clamp_ear_t("M3"),
        y = y0 + clamp_ear_bolt_y("M3"))
        for (z = clamp_ear_zs(COLLAR_LEN, COLLAR_BOLTS)) translate([x, y, z]) rotate([0, 90, 0]) rotate(90)
            bolted_joint_hardware("M3", 2 * x - nut_trap_depth("M3"), COLLAR_SCREW_L);

l3_lap_collar();
