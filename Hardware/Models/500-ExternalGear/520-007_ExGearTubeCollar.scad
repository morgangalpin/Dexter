// #520-007 Ex Gear Tube Collar — parametric source.
// Holds the External Gear Mount (#520-001) on the spacer tube (#520-006, C-504) and sets its distance
// from J2, which is the centre distance of all four belts the group drives (specs/004.1 row 12,
// specs/008.8).
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// THE JOINT. A grip (the user's choice, 2026-11-07). The spacer bottoms on the Arm Body's -Y socket floor
// and is clamped there by the Spacer Tube Collar (#200-008); its far end slides in the Mount's K1 channel.
// This collar's flange is bolted flush on the Mount's column by four M3 draw bolts into nuts in the
// column, and its sleeve is clamped on the tube by two M3 screws across its slit, so the Mount and the
// collar slide along the spacer as one. The Mount's station on the spacer is the centre distance of all
// four belts the group drives: to tension them, the clamp is let go, the Mount slid away from the Arm
// Body until the belts are taut, and the clamp closed again (specs/008.9). The belts pull the Mount toward
// the Arm Body; that pull goes from the column's back face, in bearing, into the flange, and from the
// sleeve into the tube by the clamp's friction alone (ex_gear_collar_grip, echoed, not asserted: the belts'
// pretension is not specified, so their pull is open in specs/009 DC-22). The drive's reaction about its
// axis reaches the joint as a moment about the tube's axis line, and is carried by the draw bolts' preload
// alone (asserted below). #520-001 owns where the bolts and nuts lie in the column; this file owns the
// screws and asserts that they fit there.
//
// THE SLIT runs on through the flange, as #200-008's does, so the flange is a C hinged below the bore. A
// C bolted flush on the column before the clamp closes would hold the slit open at the flange and leave the
// sleeve gripping only toward its far end; so the clamp screws are tightened first, with the draw bolts
// finger-tight, and the draw bolts last, on the draw bolts' slip holes. Undoing the clamp to slide the
// Mount means backing the draw bolts off half a turn too (specs/008.8, 008.9).
//
// FRAME, joints.scad's as tube_collar.scad uses it: the tube on +Z, z = 0 the flange's face toward the
// Mount, the sleeve out to z = len toward the Arm Body, the slit and the clamp ears on +Y. On the Mount
// the collar's +Y is the Mount's +y, its +X the Mount's +z, and its +Z the Mount's -x.
//
// CONSTRUCTION. The sleeve is tube_collar.scad's (its section, wall, slit, ears and clamp screws), so
// both collars on the spacer are one section. The flange: the column's back face (#520-001), inset
// FLANGE_INSET all round, FLANGE_T thick (tube_collar.scad's), with the draw bolts' clearance holes.
//
// SIZES. The collar's length is the nominal span between the box face and the column's back face, less
// #200-008 and the nominal standoff STANDOFF[1] between the two sleeves' ends. Sliding the Mount moves
// the standoff anywhere in STANDOFF, so the belts'
// centre distance moves by STANDOFF[0] - STANDOFF[1] to STANDOFF[2] - STANDOFF[1] about its nominal.
// SpanGauge_ExGear sets the nominal (specs/008.8).
//
// PRINT. Flange face down; the sleeve and ears stand up from it, the M3 holes across the ears print as
// horizontal bridges.

include <../200-ArmBody/tube_collar.scad>
use <../200-ArmBody/200-008_SpacerTubeCollar.scad>
use <../950-Tooling/SpanGauge_ExGear.scad>
use <520-001_ExGearMount.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
STANDOFF      = [0.000, 2.000, 4.000];   // the sleeve's end off #200-008's: least, nominal, most
DRAW_L        = 20;                      // the draw bolts, M3 x 20 (C-611)
// The M3 screws' preload: an M3 in a printed nut trap, about 1 kN at 0.6 N·m, halved by creep. The
// draw bolts' carries the drive's reaction as a moment about the tube's axis line; the clamp screws'
// carries the belts' pull by friction.
M3_PRELOAD    = 500;                     // N per screw
J3_REACTION   = 16.7;                    // N·m: the drive's output at motor stall (specs/003, C-101)
GRIP_MU       = 0.2;                     // printed PETG or PLA on the tube's cured-epoxy skin, dry: conservative (B1 sized at 0.3)

// The span between the box face and the column's back face: the span gauge's, which reads it from J2's
// distance to the Mount's axis, and the two flanges it is laid between.
function nominal_span() = span() + 2 * tube_collar_flange_t();
function collar_len() = nominal_span() - spacer_collar_len() - STANDOFF[1];
// The flange's foot and top in this frame: the column's back face's, inset.
function flange_foot() = mount_back_face()[1] + FLANGE_INSET - mount_tube_z();
function flange_top() = mount_back_face()[2] - FLANGE_INSET - mount_tube_z();
// The Mount's features in this frame: [y, z] there is [z - TUBE_Z, y] here.
function to_collar(a) = [a[1] - mount_tube_z(), a[0]];
function draw_axes() = [for (a = mount_draw_axes()) to_collar(a)];
function draw_moment() = len(mount_draw_axes()) * M3_PRELOAD * abs(mount_draw_axes()[0][0]) / 1000;   // N·m
// The clamp's hold along the tube: the slit's two sides each pressed on the tube by the clamp screws'
// preload, at GRIP_MU.
function grip() = GRIP_MU * 2 * BOLTS * M3_PRELOAD;   // N
// For the assembly: the collar's length, the standoff's range and the clamp's hold.
function ex_gear_collar_len() = collar_len();
function ex_gear_collar_standoff() = STANDOFF;
function ex_gear_collar_grip() = grip();

let(f = mount_back_face(), s = mount_draw_size(), xs = [for (a = draw_axes()) a[0]], top = flange_top()) {
    assert(collar_len() - FLANGE_T >= 2 * fastener_head_d("M3"), "the sleeve is too short for its two clamp screws");
    assert(STANDOFF[0] >= 0 && STANDOFF[0] <= STANDOFF[1] && STANDOFF[1] <= STANDOFF[2], "the standoff's range is out of order");
    // a draw bolt, its flange flush on the column, passes through its nut and stops short of its hole's end
    assert(DRAW_L - FLANGE_T >= mount_draw_nut() + nut_trap_depth(s), str("an M3 x ", DRAW_L, " does not reach through its nut"));
    assert(DRAW_L - FLANGE_T <= mount_draw_depth(), str("an M3 x ", DRAW_L, " bottoms in its hole"));
    // a draw bolt's head stands clear of the sleeve
    for (a = draw_axes()) assert(abs(a[0]) - fastener_head_d(s) / 2 - tube_collar_sleeve_half() >= 0.3, "a draw bolt's head stands on the sleeve");
    // the flange's walls round the draw bolts' holes: its sides, its foot and its top
    for (a = draw_axes()) assert(f[0] - FLANGE_INSET - abs(a[1]) - fastener_clear_d(s) / 2 >= JOINT_MIN_WALL, "the flange's side wall at a draw bolt is under 1");
    assert(min(xs) - fastener_clear_d(s) / 2 - flange_foot() >= JOINT_MIN_WALL, "the flange's foot under a draw bolt is under 1");
    assert(top - max(xs) - fastener_clear_d(s) / 2 >= JOINT_MIN_WALL, "the flange's top over a draw bolt is under 1");
    // the preload carries the drive's reaction
    assert(draw_moment() >= J3_REACTION, str("the draw bolts carry ", draw_moment(), " N·m against the drive's ", J3_REACTION));
}

// The flange's outline: the column's back face, inset.
module collar_flange_2d() let(w = mount_back_face()[0] - FLANGE_INSET, x0 = flange_foot(), x1 = flange_top())
    offset(r = FLANGE_ROUND) offset(delta = -FLANGE_ROUND) translate([x0, -w]) square([x1 - x0, 2 * w]);

// The collar.
module ex_gear_tube_collar(len = collar_len()) {
    difference() {
        union() {
            joint_prism(0, FLANGE_T) collar_flange_2d();
            sleeve(len, "body");
        }
        sleeve(len, "cut");
        joint_prism(-JOINT_EPS, FLANGE_T + JOINT_EPS) clamp_section_2d(C504, FIT_PRESS);
        translate([-GAP / 2, 0, -JOINT_EPS]) cube([GAP, 40, FLANGE_T + 2 * JOINT_EPS]);
        for (a = draw_axes()) translate([a[0], a[1], FLANGE_T]) bolt_hole(mount_draw_size(), FLANGE_T, $fn = 48);
    }
}

// The hardware, for the assembly's clash check, the flange flush on the column; part "draw" or "clamp"
// (or "all"). The draw bolts' heads on the flange's back, their nuts on their traps' faces in the column;
// the two clamp screws and nuts across the ears, as tube_collar_hardware() draws them.
module ex_gear_collar_hardware(len = collar_len(), part = "all") let(s = mount_draw_size()) {
    if (part == "all" || part == "draw") for (a = draw_axes()) translate([a[0], a[1], 0]) {
        translate([0, 0, FLANGE_T]) screw(s, DRAW_L);
        translate([0, 0, -mount_draw_nut()]) mirror([0, 0, 1]) nut(s);
    }
    if (part == "all" || part == "clamp")
        let(y0 = clamp_section_y(C504) + FIT_PRESS + WALL - JOINT_MIN_WALL, x = GAP / 2 + clamp_ear_t("M3"),
            y = y0 + clamp_ear_bolt_y("M3"), l = len - FLANGE_T + JOINT_LAP)
            for (z = clamp_ear_zs(l, BOLTS)) translate([x, y, FLANGE_T - JOINT_LAP + z]) rotate([0, 90, 0]) rotate(90)
                bolted_joint_hardware("M3", 2 * x - nut_trap_depth("M3"), CLAMP_SCREW_L);
}

ex_gear_tube_collar();
echo(ex_gear_collar_len = collar_len());
echo(ex_gear_collar_moment = draw_moment());
echo(ex_gear_collar_grip = grip());
