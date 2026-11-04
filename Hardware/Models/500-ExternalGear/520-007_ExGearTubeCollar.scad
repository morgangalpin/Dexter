// #520-007 Ex Gear Tube Collar — parametric source.
// Holds the External Gear Mount (#520-001) on the spacer tube (#520-006, C-504) and sets its distance
// from J2, which is the centre distance of all four belts the group drives (specs/004.1 row 12,
// specs/008.8).
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// THE JOINT. The spacer bottoms on the Arm Body's -Y socket floor and is clamped there by the Spacer Tube
// Collar (#200-008); its far end slides in the Mount's K1 channel. This collar slides on the tube from
// the Mount's side until its sleeve's end butts #200-008's, and is clamped there by two M3 screws across
// its slit. Its flange faces the Mount's column: two jack screws through nuts in the flange push the
// Mount off it, setting the gap and so the belts' tension, and four M3 draw bolts through the flange
// into nuts in the column draw the Mount back onto the jacks and lock it. The belts pull the Mount
// toward the Arm Body, and that pull goes through the jacks, the flange, the two sleeves' ends and
// #200-008's flange into the box face, every step in bearing; the collars' clamps carry only bending.
// The drive's reaction about its axis, which reaches the joint as a moment about the jacks' line, is
// carried by the draw bolts' preload alone (asserted below). #520-001 owns where the bolts, nuts and
// jacks' washer seats lie in the column; this file owns the screws and the gap they span, and asserts
// that they fit there.
//
// FRAME, joints.scad's as tube_collar.scad uses it: the tube on +Z, z = 0 the flange's face toward the
// Mount, the sleeve out to z = len toward the Arm Body, the slit and the clamp ears on +Y. On the Mount
// the collar's +Y is the Mount's +y, its +X the Mount's +z, and its +Z the Mount's -x.
//
// CONSTRUCTION. The sleeve is tube_collar.scad's (its section, wall, slit, ears and clamp screws), so
// both collars on the spacer are one section. The flange: the column's back face (#520-001), inset
// FLANGE_INSET, up to the upper jack's boss, FLANGE_T thick (tube_collar.scad's), with the draw bolts'
// clearance holes; the jacks' nuts are in axial traps opening on its face toward the Mount, in bosses
// on its back. The slit runs on through the flange, as #200-008's does, so the flange is a C hinged
// below the bore and closes with the sleeve on the draw bolts' slip holes.
//
// SIZES. The collar's length is the nominal span between the box face and the column's back face, less
// #200-008 and the nominal gap JACK_GAP[1]; the jacks then set the gap anywhere in JACK_GAP, so the belts'
// centre distance moves by JACK_GAP[0] - JACK_GAP[1] to JACK_GAP[2] - JACK_GAP[1] about its nominal.
// The jacks' washers sit flush in #520-001's seats, so at no gap the flange bears on the column.
//
// PRINT. Flange face down; the sleeve, ears and jack bosses stand up from it, the M3 holes across the
// ears print as horizontal bridges.

include <../200-ArmBody/tube_collar.scad>
use <../200-ArmBody/200-008_SpacerTubeCollar.scad>
use <../950-Tooling/SpanGauge_ExGear.scad>
use <520-001_ExGearMount.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
JACK_GAP      = [0.000, 2.000, 4.000];   // the flange's gap off the column: least, nominal, most
DRAW_L        = 20;                      // the draw bolts, M3 x 20 (C-611)
JACK_L        = 12;                      // the jack screws, M3 x 12 hex head, fully threaded (ISO 4017)
JACK_HEAD     = [5.500, 2.000];          // their heads: across flats, height
JACK_BOSS     = [4.350, 1.500];          // the jacks' bosses: radius, height behind the flange
JACK_SPANNER  = 3.500;                   // room along a jack for a 5.5 open spanner on its head
// The moment the draw bolts' preload carries about the jacks' line, against the drive's reaction.
DRAW_PRELOAD  = 500;                     // N per draw bolt: an M3 in a printed nut trap, about 1 kN at 0.6 N·m, halved by creep
J3_REACTION   = 16.7;                    // N·m: the drive's output at motor stall (specs/003, C-101)

// The span between the box face and the column's back face: the span gauge's, which reads it from J2's
// distance to the Mount's axis, and the two flanges it is laid between.
function nominal_span() = span() + 2 * tube_collar_flange_t();
function collar_len() = nominal_span() - spacer_collar_len() - JACK_GAP[1];
function collar_t() = FLANGE_T + JACK_BOSS[1];                       // the flange and a jack's boss
// The flange's foot and top in this frame: the column's foot, inset, and the upper jack's boss.
function flange_foot() = mount_back_face()[1] + FLANGE_INSET - mount_tube_z();
function flange_top() = max([for (a = jack_axes()) a[0]]) + JACK_BOSS[0];
// The Mount's features in this frame: [y, z] there is [z - TUBE_Z, y] here.
function to_collar(a) = [a[1] - mount_tube_z(), a[0]];
function draw_axes() = [for (a = mount_draw_axes()) to_collar(a)];
function jack_axes() = [for (a = mount_jack_axes()) to_collar(a)];
function draw_moment() = len(mount_draw_axes()) * DRAW_PRELOAD * abs(mount_draw_axes()[0][0]) / 1000;   // N·m
// For the assembly: the collar's length, the gap range, the screws' lengths.
function ex_gear_collar_len() = collar_len();
function ex_gear_collar_gap() = JACK_GAP;

let(f = mount_back_face(), s = mount_draw_size(), xs = [for (a = draw_axes()) a[0]], top = flange_top()) {
    assert(collar_len() - FLANGE_T >= 2 * fastener_head_d("M3"), "the sleeve is too short for its two clamp screws");
    assert(JACK_GAP[0] >= 0 && JACK_GAP[0] <= JACK_GAP[1] && JACK_GAP[1] <= JACK_GAP[2], "the gap range is out of order");
    // a draw bolt passes through its nut at the most gap, and stops short of its hole's end at none
    assert(DRAW_L - FLANGE_T - JACK_GAP[2] >= mount_draw_nut() + nut_trap_depth(s), str("an M3 x ", DRAW_L, " does not reach through its nut at the most gap"));
    assert(DRAW_L - FLANGE_T - JACK_GAP[0] <= mount_draw_depth(), str("an M3 x ", DRAW_L, " bottoms in its hole at the least gap"));
    // a jack's head stands clear of the draw bolts' heads at the most gap, and leaves a spanner's
    // room under #200-008's ears, which run up to the sleeves' butt, at none
    assert(JACK_L - JACK_GAP[2] >= FLANGE_T + fastener_head_h(s), "a jack's head comes down among the draw bolts' heads");
    assert(collar_len() - (JACK_L + JACK_HEAD[1] - JACK_GAP[0]) >= JACK_SPANNER, "a jack's head leaves no spanner's room under #200-008");
    // the jacks' nuts: the boss backs each one with a wall, and the bore leaves one round it
    assert(collar_t() - nut_trap_depth(s) >= JOINT_MIN_WALL, "a jack's nut leaves under 1 behind it");
    assert(JACK_BOSS[0] - joint_hex_r(nut_trap_af(s)) >= JOINT_MIN_WALL - 1e-9, "a jack's boss leaves under 1 round its nut");
    for (a = jack_axes()) assert(abs(a[0]) - joint_hex_r(nut_trap_af(s)) - JOINT_LEAD_IN - collar_bore_half() >= JOINT_MIN_WALL, "a jack's nut leaves under 1 to the bore");
    // a jack's head, turning, and a draw bolt's head stand clear of the sleeve
    for (a = jack_axes()) assert(abs(a[0]) - joint_hex_r(JACK_HEAD[0]) - tube_collar_sleeve_half() >= 0.3, "a jack's head turns into the sleeve");
    for (a = draw_axes()) assert(abs(a[0]) - fastener_head_d(s) / 2 - tube_collar_sleeve_half() >= 0.3, "a draw bolt's head stands on the sleeve");
    // the flange's walls round the draw bolts' holes: its sides, its foot and its top
    for (a = draw_axes()) assert(f[0] - FLANGE_INSET - abs(a[1]) - fastener_clear_d(s) / 2 >= JOINT_MIN_WALL, "the flange's side wall at a draw bolt is under 1");
    assert(min(xs) - fastener_clear_d(s) / 2 - flange_foot() >= JOINT_MIN_WALL, "the flange's foot under a draw bolt is under 1");
    assert(top - max(xs) - fastener_clear_d(s) / 2 >= JOINT_MIN_WALL, "the flange's top over a draw bolt is under 1");
    // the preload carries the drive's reaction
    assert(draw_moment() >= J3_REACTION, str("the draw bolts carry ", draw_moment(), " N·m against the drive's ", J3_REACTION));
}

// The flange's outline: the column's back face, inset, from its foot up to the upper jack's boss.
module collar_flange_2d() let(w = mount_back_face()[0] - FLANGE_INSET, x0 = flange_foot(), x1 = flange_top())
    offset(r = FLANGE_ROUND) offset(delta = -FLANGE_ROUND) translate([x0, -w]) square([x1 - x0, 2 * w]);

// The collar.
module ex_gear_tube_collar(len = collar_len()) {
    difference() {
        union() {
            joint_prism(0, FLANGE_T) collar_flange_2d();
            for (a = jack_axes()) translate([a[0], a[1], 0]) joint_prism(FLANGE_T - JOINT_LAP, collar_t()) circle(r = JACK_BOSS[0]);
            sleeve(len, "body");
        }
        sleeve(len, "cut");
        joint_prism(-JOINT_EPS, FLANGE_T + JOINT_EPS) clamp_section_2d(C504, FIT_PRESS);
        translate([-GAP / 2, 0, -JOINT_EPS]) cube([GAP, 40, FLANGE_T + 2 * JOINT_EPS]);
        for (a = draw_axes()) translate([a[0], a[1], FLANGE_T]) bolt_hole(mount_draw_size(), FLANGE_T, $fn = 48);
        for (a = jack_axes()) translate([a[0], a[1], 0]) {
            translate([0, 0, collar_t()]) bolt_hole(mount_draw_size(), collar_t(), $fn = 48);
            mirror([0, 0, 1]) nut_trap(mount_draw_size(), $fn = 48);
        }
    }
}

// The hardware, for the assembly's clash check, at gap g. Each list is [screws, nuts, washers]; see
// ex_gear_collar_hardware(). The draw bolts' heads on the flange's back, their nuts on their traps' faces
// in the column; the jacks' washers in the column's seats, the jacks on them, their nuts on their traps'
// floors; the two clamp screws and nuts across the ears, as tube_collar_hardware() draws them.
module jack_screw(l) {
    joint_prism(0, l) circle(d = fastener_d("M3"));
    joint_prism(l - JOINT_LAP, l + JACK_HEAD[1]) joint_hex_2d(JACK_HEAD[0]);
}
module ex_gear_collar_hardware(g = JACK_GAP[1], len = collar_len(), part = "all") let(s = mount_draw_size()) {
    if (part == "all" || part == "draw") for (a = draw_axes()) translate([a[0], a[1], 0]) {
        translate([0, 0, FLANGE_T]) screw(s, DRAW_L);
        translate([0, 0, -g - mount_draw_nut()]) mirror([0, 0, 1]) nut(s);
    }
    if (part == "all" || part == "jack") for (a = jack_axes()) translate([a[0], a[1], 0]) {
        translate([0, 0, -g - mount_jack_seat()]) washer(s);
        translate([0, 0, -g - mount_jack_seat() + fastener_washer_h(s)]) jack_screw(JACK_L);
        translate([0, 0, nut_trap_depth(s) - fastener_nut_h(s)]) nut(s, ribbed = true);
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
