// #430-003 Front Panel — parametric source.
// The stainless tube's outboard bearing plate at the elbow (specs/004.1 row 19; 008.7): it carries
// two MR128 on the tube's far end, over the External Outer Pulley, and stands on the Axis
// Intersection's half B over the L2 channel's end. The HD build's part of this name (its build
// notes' "Front Panel") had no model in the reference set; this one is authored from them, on a
// C-507 tube cut to 124 mm, with its bearings retained by a printed lip where the HD part had a Diff
// Keeper bonded on.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// FRAME. The End Arm group's (endarm_assembly.scad): J3 on +Z through the origin, the L2 channel
// along -X, but z = 0 is the foot's seat, the underside of half B's block (half B's face at its
// z = under_face(), 410-001_AxisIntersectionHalf.scad), so the assembly lifts the part by that
// face's z. Half B's own (x, y) are this frame's (y, x).
//
// CONSTRUCTION. Four blocks, joined: the foot on half B, the leg up from it between the stage-1
// belts' lanes, the beam over the External Outer Pulley to the axis, and the boss round the
// bearings; then the bearings' pocket from below, the lip's bore, and the foot's two screw holes.
//
//     ID  feature        value
//     F1  foot           FOOT: x and y spans, z 0 .. FOOT_T, on half B's underside, clear of the
//                        teardrop's cone (r 40) and of the collar's ears beyond the end face
//     F2  screw holes    2 x M3 at half B's panel_nut_at(), through F1; the screws (M3 x 8,
//                        panel_screw_l()) run into half B's captured nuts (its B3)
//     L1  leg            LEG: x span and half-width, from F1 up to the beam's top
//     L2  beam           BEAM: half-width and depth, from L1 to the axis
//     B1  boss           Ø BOSS_D about J3, from POCKET_Z up to the beam's top
//     B2  MR128 pocket   two MR128 stacked, Ø12 at FIT_PRESS, open at the boss's underside, up
//                        to POCKET_Z + 2 x 3.5 (the tube's end is flush with the upper bearing)
//     B3  lip            over B2, its bore FIT_SLIP outside the outer race's land, so it bears on
//                        the outer race alone and the inner race and the tube turn clear of it
//
// FITS (../print_fit.scad):
//
//     B2, on the MR128s' Ø12 OD          press
//     F2, the M3 screws                  slip (joints.scad)
//     F1's face on half B                a face contact
//
// The panel stands still with the L2 side; everything below it turns. B2's mouth, POCKET_Z, stands
// clear of the External Outer Pulley under it, and the beam further; the assembly's clash check
// (endarm_assembly.scad) holds both clearances.
//
// PRINT. Upside down, the beam's top on the bed: the lip's bore is then the first layers, and the
// leg, foot and boss stand up from the beam; the pocket's mouth faces up.

include <../joints.scad>
use <410-001_AxisIntersectionHalf.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 120;
MR128      = [8.000, 12.000, 3.500];  // C-405: d, D, B
FOOT       = [-57.300, -40.500, 16.000];   // F1: x from, x to, half-width in y
FOOT_T     = 4.000;
LEG        = [-52.000, -42.000, 7.000];    // L1: x from, x to, half-width in y
BEAM       = [7.000, 3.900];               // L2: half-width in y, depth below the top
BOSS_D     = 16.100;                       // B1
POCKET_Z   = 34.400;                       // B2's mouth, the lower MR128's face
LIP_T      = 1.500;                        // B3
SCREW      = "M3";

function pocket_d() = fit_bore(MR128[1], FIT_PRESS);
function bearing_top() = POCKET_Z + 2 * MR128[2];          // the upper MR128's face, and the tube's end
function top() = bearing_top() + LIP_T;
function lip_d() = 2 * ((MR128[0] + 2 * (MR128[1] - MR128[0]) / 3) / 2 + FIT_SLIP);
// For the assembly: the two bearings' lower faces, and the screws' axes in this frame.
function panel_bearing_z() = [POCKET_Z, POCKET_Z + MR128[2]];
function panel_screw_at() = [for (p = panel_nut_at()) [p.y, p.x]];
function panel_tube_end() = bearing_top();
function panel_foot_t() = FOOT_T;

assert((BOSS_D - pocket_d()) / 2 >= JOINT_MIN_WALL, "B1's wall round the bearings is under 1");
assert((pocket_d() - lip_d()) / 2 >= 0.4, "B3's lip is under 0.4 wide");
assert(LIP_T >= JOINT_MIN_WALL, "B3 is under 1 thick");
for (p = panel_screw_at()) let(r = fastener_clear_d(SCREW) / 2) {
    assert(FOOT[2] - abs(p.y) - r >= JOINT_MIN_WALL, "F2 is under 1 from the foot's side");
    assert(p.x - r - FOOT[0] >= JOINT_MIN_WALL && FOOT[1] - p.x - r >= JOINT_MIN_WALL, "F2 is under 1 from the foot's ends");
    assert(abs(p.y) - fastener_head_d(SCREW) / 2 - LEG[2] >= 1.0, "an F2 head stands under 1 off the leg");
    assert(LEG[0] >= FOOT[0] && LEG[1] <= FOOT[1], "the leg overhangs the foot");
}
assert(norm([FOOT[1], 0]) >= 40.0, "the foot reaches the teardrop's cone (r 40)");
assert(panel_screw_l() >= FOOT_T + (panel_nut_seat() - under_face()) + fastener_nut_h(SCREW),
       "the M3 screw does not reach through half B's nut");
assert(panel_screw_l() - FOOT_T <= panel_hole_top() - under_face() + 1e-9, "the M3 screw runs past its hole's end");

module front_panel() difference() {
    union() {
        translate([FOOT[0], -FOOT[2], 0]) cube([FOOT[1] - FOOT[0], 2 * FOOT[2], FOOT_T]);
        translate([LEG[0], -LEG[2], FOOT_T - JOINT_LAP]) cube([LEG[1] - LEG[0], 2 * LEG[2], top() - FOOT_T + JOINT_LAP]);
        translate([LEG[0], -BEAM[0], top() - BEAM[1]]) cube([-LEG[0], 2 * BEAM[0], BEAM[1]]);
        translate([0, 0, POCKET_Z]) cylinder(d = BOSS_D, h = top() - POCKET_Z);
    }
    translate([0, 0, POCKET_Z - 1]) cylinder(d = pocket_d(), h = bearing_top() - POCKET_Z + 1);
    translate([0, 0, bearing_top() - JOINT_LAP]) cylinder(d = lip_d(), h = LIP_T + 1);
    for (p = panel_screw_at()) translate([p.x, p.y, FOOT_T]) bolt_hole(SCREW, FOOT_T, $fn = 48);
}

front_panel();
