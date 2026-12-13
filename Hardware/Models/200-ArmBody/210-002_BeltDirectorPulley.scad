// #210-002 Belt Director Pulley — parametric source.
// A 26-tooth GT2 idler between two flanges, which turns on two MR85s on the Idler Plug in the Arm Body's
// D column and routes a wrist belt (specs/007 § Arm Body, specs/008.5 steps 8-10).
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/200-ArmBody/), in that mesh's frame.
//   config = "revised"  — the same teeth and flanges, bored for two MR85s: a seat at each end, at the
//                         press clearance to the outer race, with a rib between them that each outer race
//                         seats against.
//
// FRAME. The reference's own: the axis on +Z through the origin, the part from z -8.136 to -0.744,
// a tooth's tip centred on +X.
//
// Measured from the reference with scadmesh profile/slice/arcs/teeth. The feature IDs are those of
// 210-002_BeltDirectorPulley.view.json:
//
//     ID  feature                 value                                  z span
//     F2  lower flange            Ø17.313                                -8.136 .. -7.623
//     T1  teeth                   26T, gt2_teeth_rounded_2d: tip Ø16.053, -7.623 .. -1.257
//                                 groove bottom Ø14.478, grooves R0.61
//                                 on 6.923 deg + k * 360/26
//     F1  upper flange            Ø17.313                                -1.257 .. -0.744
//     B1  bore                    Ø8.000                                 through
//
// The flanges' inner faces read Ø17.305, 0.004 inside their outer faces: tessellation, not a draft.
// The z rows at -6.524, -5.425, -4.326, -3.227 and -2.128 are the teeth's facet rows, not faces.
//
// `layer = "teeth"` or `"flange"` draws that layer's 2D profile, for the outline gate in render.json.
//
// REVISED. B1 becomes two seats and a rib, so that two bearings, one at each end, hold the pulley square
// to the plug under the belt's pull, which one bearing at one end did not:
//
//     ID  feature   value                                       z span
//     B2  seats     Ø8.100, the MR85's Ø8 outer race at the      Z[0] .. Z[0] + SEAT, Z[3] - SEAT .. Z[3]
//                   press clearance, SEAT deep from each end
//     B3  rib       Ø7.000 (RIB_D), RIB long                    between the seats
//
// Each bearing stands RECESS inside its end of the pulley, so the Idler Spacer (#210-006) beyond it meets
// its inner race inside the seat's mouth. RIB_D is inside the MR85's outer ring (Ø7.1) so the rib bears on
// the whole ring, and runs 0.55 off its inner ring (Ø5.9), past the running clearance: the ring model is
// 700-Differential/diff_params.scad's (BRG_RING), which armbody_assembly.scad draws the races to. The
// walls are asserted: the seats leave 3.19 to the tooth roots, and the rib is 1.392 long.
//
// FITS (../print_fit.scad), revised only: B2 on the MR85's Ø8 outer race at the press clearance. T1 against the
// belt and the pulleys it routes between is settled with the arm body's assembly (armbody_assembly).

include <../gt2_pulley.scad>
include <../joints.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// What to draw: the part, or one layer's 2D profile
layer = "part"; // [part, teeth, flange]

/* [Hidden] */
$fn = 180;
epsilon = 0.01;

TEETH    = 26;
function idler_teeth() = TEETH;   // for the robot's belts
TIP_D    = 16.053;
FLANGE_D = 17.313;
BORE_D   = 8.000;
Z        = [-8.136, -7.623, -1.257, -0.744];   // F2 bottom, F2 top, F1 bottom, F1 top
ROOT_D   = 14.478;                             // T1's groove bottom
MR85     = [5.000, 8.000, 2.500];              // revised: bore, OD, width
RECESS   = 0.500;                              // revised: each bearing's face inside its end of the pulley
SEAT     = MR85[2] + RECESS;                   // revised: B2's depth
RIB_D    = 7.000;                              // revised: B3
RIB      = Z[3] - Z[0] - 2 * SEAT;             // revised: B3's length

// B1, or in `revised` B2: the MR85's outer race's seat, at the press clearance.
function bore_d(cfg = config) = fit_bore(BORE_D, fit_clearances(cfg)[1]);
// The bore the 2D profiles are cut to: B1, or in `revised` B3, which the seats then open out.
function hole_d(cfg = config) = cfg == "previous" ? bore_d(cfg) : RIB_D;

assert((ROOT_D - bore_d("revised")) / 2 >= JOINT_MIN_WALL, str("B2 leaves ", (ROOT_D - bore_d("revised")) / 2, " to the tooth roots"));
assert(RIB >= JOINT_MIN_WALL, str("B3 is ", RIB, " long"));
// The MR85's rings, as diff_params.scad's BRG_RING model has them: the inner ring's OD and the outer's ID.
BRG_RING = 0.3;
function inner_ring_od() = MR85[0] + BRG_RING * (MR85[1] - MR85[0]);
function outer_ring_id() = MR85[1] - BRG_RING * (MR85[1] - MR85[0]);
assert(RIB_D < outer_ring_id(), "B3 does not cover the outer ring");
assert((RIB_D - inner_ring_od()) / 2 >= FIT_RUN, str("B3 runs ", (RIB_D - inner_ring_od()) / 2, " off the inner ring"));

// --- 2D profiles -------------------------------------------------------------
module teeth_2d(cfg = config)
    difference() {
        rotate(180 / TEETH) gt2_teeth_rounded_2d(TEETH, TIP_D);
        circle(d = hole_d(cfg));
    }

module flange_2d(cfg = config) difference() { circle(d = FLANGE_D); circle(d = hole_d(cfg)); }

// --- Part ----------------------------------------------------------------------
module belt_director_pulley(cfg = config)
    difference() {
        union() {
            translate([0, 0, Z[0]]) linear_extrude(Z[1] - Z[0] + epsilon) flange_2d(cfg);
            translate([0, 0, Z[1]]) linear_extrude(Z[2] - Z[1]) teeth_2d(cfg);
            translate([0, 0, Z[2] - epsilon]) linear_extrude(Z[3] - Z[2] + epsilon) flange_2d(cfg);
        }
        if (cfg != "previous") for (z = [Z[0] - epsilon, Z[3] - SEAT]) translate([0, 0, z]) cylinder(d = bore_d(cfg), h = SEAT + epsilon);
    }

if (layer == "teeth") teeth_2d();
else if (layer == "flange") flange_2d();
else belt_director_pulley();
