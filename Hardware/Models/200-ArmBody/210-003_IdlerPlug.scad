// #210-003 Idler Plug — parametric source.
// The fixed axle the Belt Director Pulley's two MR85s turn on, in the Arm Body's D column. In `revised` it goes
// in from under the column: its head bears on the lower plate's underside, a printed thread screws it into that
// plate, and its tube runs up through the lower Idler Spacer (#210-006), the pulley's two MR85s and the upper
// spacer into the upper plate's hole, which holds its end radially below the plate's top face, so nothing stands
// on the column's top (specs/004.1 row 13a, specs/008.5 steps 8-10). The Belt Director Caps (#210-001) are a
// separate part, belt_director.scad's.
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/200-ArmBody/210-001_IdlerPlug.stl), in that mesh's frame.
//   config = "revised"  — the plug the D column's revised plates take (200-001_ArmBody.scad, D_REVISED): a
//                         head, a male thread as long as the lower plate is thick, and a tube.
//
// FRAME. `previous`: the reference's own, the axis on +Z through the origin, the shank's end at z = 0 and the
// head on top. `revised`: the axis on +Z, z = 0 the head's top face, which bears on the lower plate's underside,
// the head below it and the thread and the tube above, as the plug stands in the column: turned over from the
// reference.
//
// Measured from the reference with scadmesh profile/radial/planes. The feature IDs are those of
// 210-003_IdlerPlug.view.json:
//
//     ID  feature   value     z span
//     S1  shank     Ø6.000    0 .. 5, solid
//     H1  head      Ø11.000   5 .. 6
//
// REVISED. The reference's Ø6 shank is neither the MR85's Ø5 bore nor the upper plate's Ø5 hole, and its
// 5 mm stops short of the upper plate. `revised` is the part that fits both:
//
//     ID  feature   value                                        z span
//     H1  head      Ø13.800, its lower edge rounded R1, with a    -HEAD_T .. 0
//                   screwdriver slot across its underside, the
//                   Belt Director Caps' (belt_director.scad)
//     L1  land      the head's core, out to LAND                  0 (its top face)
//     A1  arms      two detent arms, ARM, cut free of L1 and      -HEAD_T .. 0
//                   the rim by ARM_GAP, ARMS apart in angle
//     B1  bumps     a ridge across each arm's top, BUMP           0 .. BUMP[1]
//     T2  thread    THREAD, male, right hand                      0 .. THREAD_L
//     S1  tube      Ø4.900, the MR85's Ø5 bore at the press        THREAD_L .. TOP
//                   clearance, its end chamfered TIP
//
// THREAD_L is the D column's lower plate's revised thickness, z 54.350 .. 58.650 of the Arm Body, so the
// thread's end face is flush with the plate's inner face when the head is home on its underside, and the lower
// Idler Spacer seats on that face, inside the male's root. TOP puts the tube's end TOP_BELOW under the upper
// plate's top face, z 69.250 (200-001_ArmBody.scad, D_FLOOR and D_REVISED, which asserts both against its
// plates). The tube is Ø4.9 in the upper plate's Ø5.2 hole (200-001_ArmBody.scad, plug_hole_r), the slip
// clearance to it.
//
// THE THREAD (specs/004.1 row 13a), revised only. The male is here, and the female is cut in D's lower plate:
// 200-001_ArmBody.scad draws it with idler_plug_thread(), in this frame, so the two mate.
//   Size: the plate is 4.3 thick. The pitch is the finest that engages 0.2 past FIT_THREAD with a depth that
//   leaves the flanks a crest and a root flat (joints.scad, thread_fit), 1.0 with a 0.4 depth, so the plate
//   holds THREAD_L / pitch = 4.3 turns, 3.3 of them at full depth inside the ends' chamfers (asserted at 3), and
//   a pitch spans 8 layers of 0.125 (specs/007.2 § Print profile). The diameter puts the male's root, which the
//   lower spacer seats on, outside the spacer's Ø6.1, and leaves the head a land outside the female's mouth
//   (asserted).
//   Hand: right. The plug stands still, with the MR85s' inner races on it, and the pulley turns in their outer
//   races, so only the bearings' drag reaches the thread, in either sense as the belt runs.
//   Lock: preload and a detent. L1 seats on the plate's underside, a hard stop, and is tightened against it
//   with a small flat screwdriver from below, which preloads the thread.
//
// THE DETENT (specs/004.1 row 13a), revised only. Each arm A1 is a cantilever along the rim, its root at
// ARMS[0] and its tip free, cut from the head by a slot ARM_GAP wide along its inside (ending round at the root)
// and a gap ARM_GAP wide at its tip, so it bends out of the head's plane, the full HEAD_T deep. Its bump B1,
// a 45°-flanked ridge BUMP[1] high across it at BUMP[0], drops into one of NOTCHES radial V grooves in the
// plate's underside about the axis (idler_plug_notches(), which 200-001_ArmBody.scad cuts in this frame), and
// between two grooves the arm is pushed BUMP[1] down. So the plug turns past each groove only against the arms,
// a click every 360 / NOTCHES degrees, which is 1 / NOTCHES of a pitch along the axis: in service it cannot
// back off past the groove it sits in without a screwdriver, and the screwdriver turns it past the arms either
// way. The arms are 180° apart and NOTCHES is even, so both drop in together. The grooves stand clear of L1,
// which carries the preload on a plain face, and end inside the head's rim, so the plate keeps its wall round
// them. The arms print as vertical cuts through the head, which prints face down, and bend along their
// layers. Strain at the bump's full depth, as a tip-loaded cantilever: 1.5 · HEAD_T · BUMP[1] / L², L the arc
// from the root to the bump at the arm's mid radius (asserted under ARM_STRAIN, below Onyx's yield).

include <../joints.scad>
use <belt_director.scad>   // solid_revolve(), belt_director_cap_slot()

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]

/* [Hidden] */
$fn = 144;

SHANK = [3.000, 5.000];    // radius, top
HEAD  = [5.500, 6.000];    // radius, top

MR85_BORE = 5.000;
HEAD_T    = 2.000;                 // revised: as the Belt Director discs
HEAD_R    = 1.000;                 // revised: the round on the head's lower edge
HEAD_RD   = 6.900;                 // revised: H1's radius, the arms' outside
LAND      = 5.400;                 // revised: L1's radius, inside the arms' slots
ARM       = [5.900, 6.900];        // revised: A1's inner and outer radius
ARM_GAP   = 0.500;                 // revised: the slot inside each arm and the gap at its tip
ARMS      = [45.000, 130.000];     // revised: arm 0's root and tip, in degrees; arm 1 is turned 180°
BUMP      = [120.000, 0.250];      // revised: B1's angle on arm 0, and its height, two layers
NOTCHES   = 24;                    // revised: the plate's grooves, one every 15°
ARM_STRAIN = 0.015;                // revised: the arms' bending strain at a bump's full depth, at most
THREAD    = [8.000, 1.000, 0.400]; // revised: T2's diameter, pitch and depth, right hand
THREAD_L  = 4.300;                 // revised: D's lower plate, z 54.350 .. 58.650 of the Arm Body
TOP_BELOW = 0.250;                 // revised: the tube's end under the upper plate's top face, two layers
TOP       = 69.250 - 54.350 - TOP_BELOW;   // revised: the tube's end, from the lower plate's underside
TIP       = 0.300;                 // revised: the chamfer on the tube's end, a lead into the bearings and the hole

// For the Arm Body (200-001_ArmBody.scad), which cuts T2's female and the detent's grooves and checks the plug
// against its plates.
function idler_plug_thread_l() = THREAD_L;
function idler_plug_top()      = TOP;
function idler_plug_head()     = [HEAD_RD, HEAD_T];   // radius, thickness
function idler_plug_thread_d() = THREAD[0];
function idler_plug_root_r()   = THREAD[0] / 2 - THREAD[2];   // the male's root, the end face's radius
// T2 in this frame: the plug's male, or the cutter of the female, c its clearance.
module idler_plug_thread(internal = false, c = FIT_THREAD)
    thread_fit(THREAD[0], THREAD[1], THREAD_L + (internal ? 0 : JOINT_LAP), internal = internal, hand = "right",
               depth = THREAD[2], c = c, at = internal ? 0 : -JOINT_LAP);
// The full-depth turns: the thread less its ends' chamfers (joints.scad, thread_fit).
function idler_plug_full_turns() = (THREAD_L - 2 * (THREAD[2] + 0.1)) / THREAD[1];
// The arm's strain at a bump's full depth, as a tip-loaded cantilever from its root to the bump.
function idler_plug_arm_l() = (BUMP[0] - ARMS[0]) * PI / 180 * (ARM[0] + ARM[1]) / 2;
function idler_plug_arm_strain() = 1.5 * HEAD_T * BUMP[1] / pow(idler_plug_arm_l(), 2);
// The grooves' radial span: from the middle of the arms' slots to the head's rim.
function idler_plug_notch_r() = [LAND + ARM_GAP / 2, HEAD_RD];

assert(HEAD_T - belt_director_cap_slot()[1] >= JOINT_MIN_WALL, str("the slot leaves ", HEAD_T - belt_director_cap_slot()[1], " of head"));
assert(LAND - (THREAD[0] / 2 + FIT_THREAD) >= JOINT_MIN_WALL, str("the head's land outside T2's mouth is ", LAND - (THREAD[0] / 2 + FIT_THREAD)));
assert(idler_plug_full_turns() >= 3, str("T2 holds ", idler_plug_full_turns(), " full-depth turns"));
assert(ARM[1] - ARM[0] >= JOINT_MIN_WALL && abs(ARM[0] - ARM_GAP - LAND) < 1e-6 && abs(ARM[1] - HEAD_RD) < 1e-6,
       "the arms are not a wall wide, between their slots and the rim");
assert(ARM_GAP >= 0.5, "the arms' slots are narrower than a 0.4 nozzle can leave open");
assert(idler_plug_arm_strain() <= ARM_STRAIN, str("the arms bend to ", idler_plug_arm_strain(), " strain"));
assert(NOTCHES % 2 == 0 && abs((BUMP[0] / (360 / NOTCHES)) - round(BUMP[0] / (360 / NOTCHES))) < 1e-9,
       "the bumps do not both sit in grooves at once");
assert(ARMS[0] > asin((belt_director_cap_slot()[0] / 2) / LAND), "the screwdriver slot runs under an arm");

module idler_plug_previous()
    solid_revolve([[0, 0], [SHANK[0], 0], [SHANK[0], SHANK[1]],
                   [HEAD[0], SHANK[1]], [HEAD[0], HEAD[1]], [0, HEAD[1]]]);

// The annular sector between r0 and r1 from angle a0 to a1.
function ring_sector(r0, r1, a0, a1, n = 24) =
    concat([for (i = [0 : n]) r0 * [cos(a0 + (a1 - a0) * i / n), sin(a0 + (a1 - a0) * i / n)]],
           [for (i = [n : -1 : 0]) r1 * [cos(a0 + (a1 - a0) * i / n), sin(a0 + (a1 - a0) * i / n)]]);
// A ridge across the radial span r, its section a 45°-flanked triangle h high on z = 0 (dropping `lap` below
// it), on +X: a bump, or with h grown, a groove's cutter.
module radial_ridge(r, h, lap) translate([r[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(r[1] - r[0])
    polygon([[-h - lap, -lap], [h + lap, -lap], [0, h]]);

// Each arm's cutters through the head: its inside slot, ending round at the root, and the gap at its tip.
module arm_cuts() let(g = ARM_GAP / ARM[0] * 180 / PI, rm = LAND + ARM_GAP / 2)
    for (k = [0, 1]) rotate(180 * k) translate([0, 0, -HEAD_T - 1]) linear_extrude(HEAD_T + 1 + JOINT_EPS) {
        polygon(ring_sector(LAND, ARM[0], ARMS[0], ARMS[1] + g));
        translate(rm * [cos(ARMS[0]), sin(ARMS[0])]) circle(d = ARM_GAP, $fn = 24);
        polygon(ring_sector(LAND, HEAD_RD + 1, ARMS[1], ARMS[1] + g));
    }

// The bumps, on the arms' top faces, kept 0.1 inside the arms' radii.
module bumps() for (k = [0, 1]) rotate(BUMP[0] + 180 * k) radial_ridge([ARM[0] + 0.1, ARM[1] - 0.1], BUMP[1], JOINT_LAP);

// The plate's grooves, in this frame (the plate's underside at z = 0, the grooves cut up into it), each the
// bump's section grown c along its flanks' normals: NOTCHES of them, one at each bump's angle.
module idler_plug_notches(c = FIT_SLIP)
    for (k = [0 : NOTCHES - 1]) rotate(BUMP[0] + 360 / NOTCHES * k)
        radial_ridge(idler_plug_notch_r(), BUMP[1] + c * sqrt(2), JOINT_EPS);

module idler_plug_revised()
    let(r = fit_pin(MR85_BORE, FIT_PRESS) / 2, s = belt_director_cap_slot())
    difference() {
        union() {
            solid_revolve(concat([[0, -HEAD_T]], quarter([HEAD_RD - HEAD_R, -HEAD_T + HEAD_R], HEAD_R, -90, 0), [[HEAD_RD, 0], [0, 0]]));
            idler_plug_thread();
            solid_revolve([[0, THREAD_L - JOINT_LAP], [r, THREAD_L - JOINT_LAP], [r, TOP - TIP], [r - TIP, TOP], [0, TOP]]);
            bumps();
        }
        translate([-HEAD_RD - 1, -s[0] / 2, -HEAD_T - 1]) cube([2 * HEAD_RD + 2, s[0], s[1] + 1]);
        arm_cuts();
    }

module idler_plug(cfg = config)
    if (cfg == "previous") idler_plug_previous(); else idler_plug_revised();

idler_plug();
