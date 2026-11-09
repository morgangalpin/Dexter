// robot_assembly.scad — whole-robot composition.
//
// Places the printed parts, the structural stock and the cover envelopes in
// their assembled positions, so the build can be reviewed by looking at it and
// so a part that is missing shows up as a hole rather than as an absence
// nobody notices. It is the counterpart of 700-Differential/diff_assembly.scad
// one level up: that file composes one subassembly, this one composes the arm.
//
// FRAME. The CAD model frame: +y runs along the arm from the base mount, +z
// across the arm, +x out to the tool. This is the frame specs/003 § Link
// lengths states the joint stations in and the frame specs/004 § Differential
// interface measures Diff Body A in, so it is the frame the spec set already
// speaks. It is not specs/003 § Coordinate frame's operator frame, which is
// Z-up; relating the two is a question about the pose this model is drawn in,
// and nothing here depends on the answer.
//
// J2 and J3 run along z. J1 runs along y. J5 runs along x, out through the
// tool. J4 runs along z, which the wrist section below reads off two mating
// features rather than assuming.
//
// WHAT PLACES WHAT. Every placement below is solved from a feature the part
// itself carries, matched against the CAD assembly in dde/HDIMeterModel.gltf —
// the same file specs/003 and specs/004 read the joint stations from. The
// derivation is written at each call site and names the feature, because a
// placement that cannot be traced to a feature is a guess that renders.
//
// Two rules keep that honest:
//
//   1. A mating feature outranks a bounding box. Where a printed part and its
//      CAD body disagree in size — and two of them do — the part is placed by
//      the face that locates it in the build, and the disagreement is recorded
//      at the call site rather than split between the two ends.
//
//   2. A part whose placement is not determined by anything in the model set
//      is NOT drawn at a plausible position. It goes in UNPLACED below. The
//      value of this file is that the holes in it are real.
//
// THE WRIST LANDING, AND THE TWO FEATURES THAT FIX IT. The differential
// arrives on one transform. Both halves of it are read off a mating feature,
// and neither is chosen:
//
//   Along the arm. Diff Body A's -x end is a 20 x 20 R4 spigot, 386.245 mm2 in
//   section over a 12.700 x 15.304 bore of 131.7156 mm2, and the End Arm Hub's
//   L3 plug is the same spigot -- 386.068 mm2 over the same bore, 131.7158 mm2,
//   the two bores agreeing to two parts in a million. They are the two ends of
//   the one C-505 tube, so Body A's spigot points back down the forearm and the
//   differential frame's -x runs onto this frame's -y.
//
//   Across the arm. The Diff End Pulley hangs off the CF rod below the
//   differential centre, at that assembly's own z -18.838..-8.588, and the belt
//   that drives it comes from the elbow, whose four pulleys stand at
//   z 78.500..96.500 here. The pulley faces the side they are on, so the
//   differential frame's -z runs onto this frame's +z and the J4 axis onto -z.
//
// Those two fix the third: the remaining row is their cross product, which is
// what makes WRIST_BASIS below a proper rotation and the whole of the
// transform. Both features also put the J4 and J5 axes through one point, as a
// bevel differential requires and as 700-Differential/diff_assembly.scad
// asserts of its own frame, so the assembly is placed by its diff_centre() --
// which lands on the J4 axis, at the J4 station. The wrist frame below states
// what fixes it there and what putting it anywhere else costs.
//
// WHAT THE LANDING THEN MEASURES, none of it fitted. Body A's spigot axis lands
// on (x = 0, z = 35.5335) along y, against the C-505 tube's own
// (x = 0, z = 36.000): coaxial to 0.4665 mm, which is the size of the residuals
// these measured parts already carry. Its 6 x 6 belt slot runs down the spigot
// on x +/-3, z 32.5335..38.5335 -- inside the tube's 20.07 mm bore -- and opens
// at the tip, facing the elbow the belts come from. The spigot is 21.000 mm
// long, against the L3_LAP that C-505 laps the hub's plug by.
//
// FOUR READINGS ARE WITHDRAWN, and all four were one mistake. This file drew
// the differential four ways, on the grounds that specs/003 § DH model reads
// the J4 axis parallel to J3 while specs/004 § Differential interface fits Body
// A to the gripper covers by a radius bounding two perpendicular directions at
// once. All four sent the differential frame's -x onto this frame's +x, on the
// reading that Body A's arm is the tool mount. It is not: it is the L3 spigot,
// and the section above is what says so. 003's reading survives -- J4 does run
// along z -- but neither record addressed the quarter turn about that axis, and
// that turn is what the spigot settles. 004's argument is withdrawn with the
// readings it produced: ENV_GRIPPER's +/-30.250 in x and z about z = -2.000 is
// the gripper cover's own section about the tool axis, which begins at the J5
// station and runs out to the tool, and it bounds no plate of Body A's.
//
// WHERE THAT LEAVES THE COVERS. Body A lands inside ENV_L3_SKIN, the forearm
// skin, and inside none of the three wrist boxes, every one of which ends at or
// below z = 18.000 while this axis runs at z = 36.000. The skin begins on that
// same z = 18.000 plane and runs to 65.001, so over the wrist the skin and
// ENV_DIFF_COVER read as the two halves of one shell split there, and the
// differential sits in the upper half. What the wrist boxes measure on their
// own is then either a revision the printed differential does not match -- as
// the Main Pivot's and the Arm Body's already are -- or a cover the measured
// set is missing, and the echoes report it rather than absorbing it.
//
// THE L3 JOINT, WHICH THE LANDING CLOSES. The forearm's far end was read as
// open. The End Arm Hub's tube spigot and the then 243 mm C-505 tube put the
// tube's far face 36.000 mm short of the J4 station, and specs/009 DC-11(h) was
// opened on the part that closes that span. There is no such part, and no
// longer cut either: Body A's spigot tip stands 51.000 mm back from the J4
// axis, so the spigot crosses the whole 36.000 mm and reaches 15.000 mm inside
// a tube cut stop to stop. C-505 is now cut 1.0 short of that (CR-3A21), so it
// laps the spigot 14.000 mm, bolted through it. Both ends of C-505 are
// therefore female over the same 20 x 20 R4 male plug, L3_LAP at the hub
// (longer, since the plug carries the hub's two clamp bolts) and 14.000 mm
// here, and nothing is drawn for the span because nothing is
// missing from it.
//
// RENDERING IT. A preview needs nothing but this file. A full render asks OpenSCAD
// for a closed solid of everything drawn, the nine meshes 700-Differential/
// imports included, so it needs the cache that render.rs --meshes
// builds, which makes each mesh renderable as it goes: the render program's header
// says why a mesh that previews correctly can still stop a render, and running
// it is the one step this file cannot take for itself. Expect minutes rather
// than seconds either way, since a render converts every imported mesh.

include <BOSL2/std.scad>

// The differential subassembly, for place_differential(). `use` imports its
// modules and diff_centre() without firing its own top-level call, echoes or
// asserts, and leaves its mesh paths resolving against its own directory.
use <700-Differential/diff_assembly.scad>
// The External pulleys are sources, not meshes: their tooth count follows the
// same `-D config=` switch as the differential (DC-12).
use <400-EndArm/430-001_ExternalOuterPulley.scad>
use <400-EndArm/430-002_ExternalInnerPulley.scad>
use <400-EndArm/420-001_EndArmHub.scad>
use <400-EndArm/421-001_InternalOuterPulley.scad>
use <400-EndArm/421-002_InternalInnerPulley.scad>
use <400-EndArm/410-001_AxisIntersectionHalf.scad>
use <400-EndArm/410-002_NewBeltPulley.scad>
use <400-EndArm/410-003_EndArmCodeDisk.scad>
use <400-EndArm/420-002_EndArmHubCap.scad>
use <400-EndArm/421-006_PulleySpacer.scad>
use <400-EndArm/410-007_BearingShim.scad>
use <400-EndArm/410-008_L2ElbowCollar.scad>
// The End Arm's part frames about J3, and its hardware, stock and bearings, from its own assembly
// (endarm_assembly.scad § STACK).
use <400-EndArm/endarm_assembly.scad>
// Converted base parts are sources too, drawn in the same configuration.
use <100-Base/100-001_BaseClamp.scad>
use <100-Base/110-001_BaseMountBottom.scad>
use <100-Base/120-001_BaseLong.scad>
use <100-Base/110-002_BaseStatorHolder.scad>
use <300-Pivot/300-001_MainPivot.scad>
use <200-ArmBody/200-001_ArmBody.scad>
// The tube collars at the Arm Body, their frame and their hardware (tube_collar.scad).
use <200-ArmBody/tube_collar.scad>
use <200-ArmBody/200-007_L2TubeCollar.scad>
use <200-ArmBody/200-008_SpacerTubeCollar.scad>

/* [View] */
// The differential subassembly, on the landing WRIST_BASIS states.
show_differential = true;
// Printed parts, from the group directories.
show_parts = true;
// Carbon fibre tube stock, drawn from its catalogued section and cut length.
show_stock = true;
// Joint stations and axes.
show_frame = true;
// Cover envelopes, as boxes from the CAD bodies' measured extents.
show_envelopes = true;
// "all", or one id from PARTS: that part alone, in its assembled place, for
// the section viewer (robot_assembly.view.json). "all" draws what the show_
// switches above select; one id draws that part whatever they say.
part = "all";

/* [Hidden] */
$fn = 64;

// ---------------------------------------------------------------------------
// The joint stations, from specs/003 § Link lengths. Each is the origin of a
// DexterHDI_Link<n>_KinematicAssembly node in dde/HDIMeterModel.gltf, and the
// along-arm differences between them are L1..L5. A station is a frame origin
// on its axis, not the axis itself, and at the wrist it is not even that —
// specs/004 § Differential interface records that the J4 and J5 axes intersect
// while these two stations do not lie on one line. Nothing below is placed by
// a station; they are drawn so that what IS placed can be read against them.
// ---------------------------------------------------------------------------
BASE_STN = [0,        0.0000,   0.000];
J1_STN   = [0,      193.7000,   0.000];   // MainPivot_KinematicAssembly
J2_STN   = [0,      231.2000,  55.000];
J3_STN   = [0,      570.2945,  65.000];
J4_STN   = [0,      877.7945,  18.000];
J5_STN   = [0,      917.2945,  -2.000];
TOOL_STN = [54.815, 939.8440,  -2.000];   // Link6, the tool roll frame

// ---------------------------------------------------------------------------
// The wrist frame — see THE WRIST LANDING above.
//
// WRIST_C is where the J4 and J5 axes cross. It lies on the J4 axis, and the
// J4 axis is at the J4 station: specs/003 § Link lengths puts J3 → J4 at
// 307.500 mm and the firmware carries the same figure to the micron. The arm
// is symmetric about x = 0 and that axis is on the plane, which gives x. Its
// height along the axis comes from the J5 station, 20.000 mm below the J4 one,
// which is the z component of the firmware's J4 → J5 offset. No new number: it
// is the J4 station's x and y at the J5 station's z.
//
// THE J5 STATION IS NOT ON THE J5 AXIS. The two stations are chain frames
// separated by specs/003's L4 = 39.500 mm along the arm, and one crossing
// cannot be at both, so which of the two it is at is measured rather than
// assumed. Four readings agree, and none of them is a bounding box:
//
//   - the J4 axis lands 307.500 mm from J3, the figure both specs/003 and the
//     firmware hold, against 347.000 mm from the other station;
//   - a C-505 cut stop to stop, 243.0 mm, laps Body A's spigot by 15.000 mm,
//     where the other station leaves it 24.500 mm short of the spigot's tip;
//   - Body A falls inside ENV_L3_SKIN, where the other station overruns that
//     box by 30.500 mm and carries the differential into ENV_GRIPPER;
//   - 950-Tooling's End Arm Hub -> differential glue rig, retired since
//     (CR-3A21) and kept in Reference/superseded/, which registered
//     four Ø5.000 tubes in the hub's four Ø5.000 peg holes round its J3
//     seat, and a Ø17.000 boss -- a 6703's bore, its Ø23 race seating in
//     Body A -- at the far end. That measures J3 to J4 directly, and as
//     exported it read 309.500 mm: it misses 347.000 by 37.500 mm and stood
//     2.000 mm beyond 307.500. CR-3A17
//     shortened the rig's B half by that residue, so it held 307.500.
//
// WRIST_BASIS says where the differential frame's own x, y and z go in this
// one. Its first row is the spigot's — that frame's -x runs back down the
// forearm — and its third is the End Pulley's, which sends the J4 axis onto -z.
// The second is the cross product of those two, so the basis is a proper
// rotation and no measured row was fitted to make it one.
// ---------------------------------------------------------------------------
WRIST_C = [J4_STN.x, J4_STN.y, J5_STN.z];

WRIST_BASIS = [[0, 1, 0], [1, 0, 0], [0, 0, -1]];

// A differential-frame vector, and a differential-frame point, in this frame.
function wrist_vec(v) = v.x * WRIST_BASIS[0] + v.y * WRIST_BASIS[1] +
                        v.z * WRIST_BASIS[2];
function wrist_pt(p) = WRIST_C + wrist_vec(p - diff_centre());

// The same rotation as a matrix, so the geometry and the echoes below are
// placed by one definition rather than by two that have to agree.
function wrist_matrix() = [
    [WRIST_BASIS[0].x, WRIST_BASIS[1].x, WRIST_BASIS[2].x, 0],
    [WRIST_BASIS[0].y, WRIST_BASIS[1].y, WRIST_BASIS[2].y, 0],
    [WRIST_BASIS[0].z, WRIST_BASIS[1].z, WRIST_BASIS[2].z, 0],
    [               0,                0,                0, 1]];

// A box's extents in this frame, from its eight corners.
function wrist_box(b) =
    let (c = [for (x = [b[0].x, b[1].x], y = [b[0].y, b[1].y],
                   z = [b[0].z, b[1].z]) wrist_pt([x, y, z])])
    [[min([for (p = c) p.x]), min([for (p = c) p.y]), min([for (p = c) p.z])],
     [max([for (p = c) p.x]), max([for (p = c) p.y]), max([for (p = c) p.z])]];

// Two parts of the differential, as it places them, carried into this frame.
// They position nothing — they are what the echoes measure the landing by.
// Diff Body A is the part that does not pivot with J4, so it is the part the
// forearm has to reach; the Diff End Pulley is where a belt from the elbow
// lands, so which way it faces says which side the belts run on. Both boxes
// come from diff_assembly.scad, which owns where in its frame each one sits.
BODY_A_W = wrist_box(diff_body_a_box());
PULLEY_W = wrist_box(diff_end_pulley_box());

// Body A's spigot axis, the feature the landing is fixed by, carried here from
// the point diff_assembly.scad states it on. ARM_TIP_Y is the spigot's tip,
// which is Body A's -x end and so the box's near face along the arm.
ARM_AXIS  = wrist_pt(diff_arm_axis());
ARM_TIP_Y = BODY_A_W[0].y;

// Whether the first box lies inside the second, and by how little.
function box_inside(a, b) =
    a[0].x >= b[0].x && a[0].y >= b[0].y && a[0].z >= b[0].z &&
    a[1].x <= b[1].x && a[1].y <= b[1].y && a[1].z <= b[1].z;
function box_slack(a, b) =
    min([a[0].x - b[0].x, a[0].y - b[0].y, a[0].z - b[0].z,
         b[1].x - a[1].x, b[1].y - a[1].y, b[1].z - a[1].z]);

// ---------------------------------------------------------------------------
// Carbon fibre tube stock (specs/007.1 §5).
//
// C-504, the L2 tube: 1.032 inch inside, .050 inch wall, so 28.75 mm outside.
// Its near face bottoms in the Arm Body's 29.000 x 29.000 socket, whose floor
// stands 37.513 mm from the J2 axis, the length datum, and it is cut 263.0 mm:
// 1.0 short of the Axis Intersection Half's blind channel at 37.500 mm from the
// J3 axis, the end that slides, so the span is set by SpanGauge_L2 and the
// collars clamp it there (specs/004.1 rows 9 and 10, CR-3A21). The same stock,
// cut 68.0 mm, is the External Gear spacer #520-006, on the -Y socket's floor.
//
// C-505, the L3 tube: 22.0 mm outside, 20.07 mm inside, cut 242.0 mm. It
// slides OVER the End Arm Hub's 20 x 20 R4 spigot and butts a counterbore
// floor 28.500 mm from the J3 axis, the datum; its far end slides on Body A's
// spigot to the span SpanGauge_L3 sets, 1.0 short of the spigot's step, and the
// tube is drilled through the spigot's two holes and bolted there (rows 18 and 21).
// ---------------------------------------------------------------------------
L2_TUBE_OD  = 28.75;
L2_TUBE_ID  = 26.21;
L2_TUBE_LEN = 263.0;
SPACER_TUBE_LEN = 68.0;                 // #520-006
L2_TUBE_Y0  = J2_STN.y + 37.513;        // the Arm Body socket floor
L2_TUBE_Z   = 89.750;                   // the socket's own centre, measured

L3_TUBE_OD  = 22.00;
L3_TUBE_ID  = 20.07;
L3_TUBE_LEN = 242.0;
L3_TUBE_Y0  = J3_STN.y + 28.500;        // the End Arm Hub counterbore floor
L3_TUBE_Z   = 36.000;                   // the hub's spigot axis, measured

L3_TUBE_Y1  = L3_TUBE_Y0 + L3_TUBE_LEN; // 841.795
L3_GAP      = J4_STN.y - L3_TUBE_Y1;    // 37.000: the 36.000 stop to stop, and C-505's 1.0 allowance
L3_FAR_LAP  = L3_TUBE_Y1 - ARM_TIP_Y;   // 14.000 of tube over Body A's spigot, bolted through it
L3_LAP      = l3_spigot_lap();          // what C-505 laps the hub's plug by (420-001)

// ---------------------------------------------------------------------------
// Cover envelopes, as world extents measured on the CAD bodies. These are not
// printed parts and no model of them is in this repository; they are drawn as
// boxes because where the covers are is what says where the mechanism they
// enclose has to be. ENV_DIFF_COVER and ENV_DIFF_CAP are the HD set's cover
// and cap; the repository's cover is #730-004 Diff Cover (CR-3A21), which
// diff_assembly.scad draws; the boxes stay as the HD envelope the skin is
// measured against. Each entry is [min, max].
// ---------------------------------------------------------------------------
ENV_DIFF_COVER = [[-38.998, 838.795, -32.500], [38.992, 912.295, 18.000]];
ENV_DIFF_CAP   = [[-35.000, 912.295, -32.250], [33.477, 921.795, 28.643]];
ENV_GRIPPER    = [[-30.250, 917.295, -32.250], [54.815, 970.795, 28.250]];
ENV_L3_SKIN    = [[-38.963, 534.795,  18.000], [38.963, 916.795, 65.001]];
ENV_J3_COVER   = [[-45.346, 551.200,  65.996], [45.346, 616.842, 153.000]];

// Colours by role, as in diff_assembly.scad.
PRINT_C  = [0.72, 0.74, 0.78];
CARBON_C = [0.16, 0.16, 0.18];
FRAME_C  = [0.90, 0.75, 0.20];
STEEL_C  = [0.55, 0.60, 0.66];
ENV_C    = [0.45, 0.55, 0.70, 0.22];

// ---------------------------------------------------------------------------
// The printed parts.
//
// Each module states the transform that carries the model's own frame into
// this one, and the feature that fixes it. A transform derived only from a
// bounding box says so.
// ---------------------------------------------------------------------------

// The base stack, from specs/004 § Base mounting plate. Each part seats on a
// face of the one below it: the Stator Holder's flange on the base mount's top
// face, the long member on the flange, and the Main Pivot's base on the 6810
// that sits flush in the long member's top. The clamp is not in the stack — it
// seats on the mount's 82.000 shoulder, below the top face, and sets no
// height. L1 is the sum.
BASE_SEAT_Y   = 98.000;   // #110-001 top face
HOLDER_FLANGE = holder_flange("revised");    // #110-002 flange: back, face, in its own z
BASE_LONG_SEAT = BASE_SEAT_Y + HOLDER_FLANGE[1] - HOLDER_FLANGE[0];
BASE_LONG_H   = 96.000;   // #120-001, the printed part
PIVOT_J2_H    = 37.500;   // #300-001, J2 axis above its base
BASE_LONG_TOP = BASE_LONG_SEAT + BASE_LONG_H;
L1_BUILT      = BASE_LONG_TOP + PIVOT_J2_H;
assert(abs(L1_BUILT - 235.500) < 1e-6, "the base stack no longer sums to specs/003's L1");

// Base group. All three sit on the J1 axis, which is this frame's y, and each
// model is drawn with that axis on its own z — so one quarter turn about x
// serves all three and only the height along the arm differs. The heights are
// the stack's: the base mount's foot on y = 0, the clamp's underside on its
// shoulder at y = 82.000, the Stator Holder turned over with its flange's face
// on the mount's top face, and the long member's underside on the flange.
module place_base() {
    color(PRINT_C) {
        if (drawn("base_mount"))    xrot(-90) base_mount_bottom();
        if (drawn("base_clamp"))    back( 82) xrot(-90) base_clamp();
        if (drawn("stator_holder")) back(BASE_SEAT_Y + HOLDER_FLANGE[1]) xrot(-90) xrot(180) base_stator_holder("revised");
        // The model's own z runs -28.000..68.000.
        if (drawn("base_long"))     back(BASE_LONG_SEAT + 28) xrot(-90) base_long();
    }
}

// Main Pivot. Its own z is the J1 axis and its own x is this frame's z: the
// model spans x -32.500..55.000 and the CAD body spans z -32.500..55.000, the
// same two numbers, which is what identifies the mapping. Placed with its base
// plane on the long member's top face, BASE_LONG_TOP.
//
// The model is 6.5 mm taller along the J1 axis than the CAD body (71.500
// against 65.000) and 4.0 mm narrower across the arm (67.965 against 72.000),
// and the CAD body is not symmetric about the arm plane while the model is.
// Two revisions of one part. It is placed on the mating plane, where it meets
// the long member, so the difference shows at the far end instead of being
// split between the two ends. That plane is the printed long member's top,
// 4.300 mm above the J1 station: the CAD chain has no Stator Holder flange
// under its long member, and its long member is 0.300 mm shorter. This part's
// J2 bore stands the same 4.300 mm above the J2 station, while every part
// above it stays on the CAD chain, so the Arm Body sits that far low against
// it (the base stack echo below reports it).
module place_main_pivot() {
    if (drawn("main_pivot")) color(PRINT_C) back(BASE_LONG_TOP) xrot(-90) zrot(-90) main_pivot("revised");
}

// Arm Body. Already drawn in a frame parallel to this one: its own z is this
// frame's z and its own y = 0 is the J2 axis. The translation is the J2
// station's y with the CAD body's z = 62.000, and the part confirms it rather
// than being assumed into it — placed so, the model's low y face lands within
// 0.08 mm of the CAD body's, and its 29 x 29 socket lands on the L2 tube.
//
// The CAD body runs 23.4 mm further along the arm than the model. That end is
// the cone-drive boss, which the printed part does not carry.
module in_arm_body() { translate([0, J2_STN.y, 62.000]) children(); }

// The collars on the box's two front faces, each in tube_collar.scad's frame.
module place_arm_body() {
    if (drawn("arm_body")) color(PRINT_C) in_arm_body() arm_body("revised");
    color(PRINT_C) in_arm_body() {
        if (drawn("l2_collar"))     tube_collar_frame(1) tube_collar(l2_collar_len());
        if (drawn("spacer_collar")) tube_collar_frame(-1) spacer_tube_collar();
    }
    if (drawn("collar_fasteners")) color(STEEL_C) in_arm_body() {
        tube_collar_frame(1) tube_collar_hardware(l2_collar_len());
        tube_collar_frame(-1) tube_collar_hardware(spacer_collar_len());
    }
}

// End Arm group. The End Arm Hub's own frame carries the group: its origin is
// on the J3 axis, and 400-EndArm/endarm_assembly.scad places every other part
// of the group in it by a feature each part carries (the halves on their
// 6807s, the New Belt Pulley's pegs in the hub, the two belt channels by the
// axial stack). Its frame modules are used here as they are, so the group is
// drawn as it assembles, and not where the CAD export left each mesh.
//
// The transform is fixed by the hub and checked by two of its features. The
// model's x is this frame's y and its z is this frame's z, so the mapping is a
// quarter turn about z; the offsets follow from the CAD body's extents. Placed
// that way the hub's own x = 0 lands on the J3 station and its spigot axis, at
// its own z = -25.000, lands on z = 36.000 — which is where specs/004
// § Differential interface independently puts the L3 tube. The halves' L2
// channel lands on z 90.000, 0.250 above the Arm Body socket's L2_TUBE_Z.
END_ARM_Z = 61.000;   // the hub's z = 0, in this frame
module in_end_arm() { translate([0, J3_STN.y, END_ARM_Z]) zrot(90) children(); }

module place_end_arm() {
    color(PRINT_C) in_end_arm() {
        if (drawn("hub"))         end_arm_hub();
        if (drawn("ai_a"))        ai_frame(0) axis_intersection_half();
        if (drawn("ai_b"))        ai_frame(1) { $half = "B"; axis_intersection_half(); }
        if (drawn("belt_pulley")) pulley_frame() new_belt_pulley();
        if (drawn("code_disk"))   disk_frame() end_arm_code_disk();
        if (drawn("cap"))         cap_frame() end_arm_hub_cap();
        if (drawn("int_outer"))   int_outer_frame() internal_outer_pulley();
        if (drawn("int_inner"))   int_inner_frame() internal_inner_pulley();
        if (drawn("spacer_a"))    spacer_frame(0) pulley_spacer();
        if (drawn("spacer_b"))    spacer_frame(1) pulley_spacer();
        if (drawn("ext_inner"))   ext_inner_frame() external_inner_pulley();
        if (drawn("ext_outer"))   ext_outer_frame() external_outer_pulley();
        // Half A's 6807 shim on its pocket's floor: the set's middle ring, as endarm_assembly draws it.
        if (drawn("shim"))         ai_frame(0) translate([0, 0, pocket_floor_z() - shim_room()])
                                       bearing_shim(shim_set()[1]);
        if (drawn("elbow_collar")) collar_frame() elbow_collar();
    }
    // The L3 clamp's bolts, washers and nuts, which the hub's file places (420-001 § CLAMP).
    if (drawn("l3_clamp_fasteners") && l3_clamp_drawn()) color(STEEL_C) in_end_arm() l3_clamp_hardware();
    // The End Arm's hardware and stock, each where endarm_assembly.scad places it: the face bolts,
    // the L2 Elbow Collar's screws, the outer pulleys' set screws, the tie rods (C-508, 95.0) with
    // their nuts in the Cap and at the code disk, and the stainless tube (C-507, 113), its far end
    // in the External Outer Pulley.
    color(STEEL_C) in_end_arm() {
        if (drawn("ai_bolts"))               ai_bolts();
        if (drawn("elbow_collar_fasteners")) collar_fasteners();
        if (drawn("outer_set_screws"))       { int_outer_fasteners(); ext_outer_fasteners(); }
        if (drawn("tie_rods"))               rods();
        if (drawn("rod_nuts"))               rod_nuts();
    }
    if (drawn("stainless_tube")) color(STEEL_C) in_end_arm() shaft();
}

// The differential. The transform is the one wrist_matrix states and nothing
// more: carry the assembly's own diff_centre() to the origin, turn it, and set
// that point down on WRIST_C. Its nine parts, their bearings and their clocking
// are that file's business, not this one's.
module in_diff() {
    translate(WRIST_C) multmatrix(wrist_matrix())
        translate(-diff_centre()) children();
}

module place_differential() { in_diff() diff_assembly(); }

// ---------------------------------------------------------------------------
// Structural stock.
// ---------------------------------------------------------------------------
module square_tube(od, id, len) {
    difference() {
        cuboid([od, od, len], anchor = BOTTOM, rounding = 2, edges = "Z");
        cuboid([id, id, len + 2], anchor = BOTTOM);
    }
}

module place_stock() {
    color(CARBON_C) {
        // C-504, the L2 span.
        if (drawn("l2_tube")) translate([0, L2_TUBE_Y0, L2_TUBE_Z]) xrot(-90)
            square_tube(L2_TUBE_OD, L2_TUBE_ID, L2_TUBE_LEN);
        // C-505, the L3 span, drilled through the End Arm Hub's bolt holes and Body A's.
        if (drawn("l3_tube")) difference() {
            translate([0, L3_TUBE_Y0, L3_TUBE_Z]) xrot(-90) square_tube(L3_TUBE_OD, L3_TUBE_ID, L3_TUBE_LEN);
            if (l3_clamp_drawn()) in_end_arm() l3_tube_holes();
            in_diff() diff_l3_tube_holes();
        }
        // #520-006, on the Arm Body's -Y socket floor, in its collar's frame.
        if (drawn("spacer_tube")) in_arm_body() tube_collar_frame(-1) up(tube_collar_floor_z())
            square_tube(L2_TUBE_OD, L2_TUBE_ID, SPACER_TUBE_LEN);
    }
}

// ---------------------------------------------------------------------------
// The frame, and the gap.
// ---------------------------------------------------------------------------
module station(p, axis) {
    translate(p) {
        color(FRAME_C) sphere(d = 6);
        color([FRAME_C.x, FRAME_C.y, FRAME_C.z, 0.5])
            rot(from = UP, to = axis) cyl(d = 2, l = 180);
    }
}

// The J4 station's axis is drawn from the landing rather than from a record, so
// that the line and the differential cannot disagree: it is where WRIST_BASIS
// sends the differential frame's own J4 axis.
module place_frame() {
    if (drawn("frame")) {
        station(BASE_STN, BACK);
        station(J1_STN, BACK);
        station(J2_STN, UP);
        station(J3_STN, UP);
        station(J4_STN, wrist_vec([0, 0, 1]));
        station(J5_STN, RIGHT);
        station(TOOL_STN, RIGHT);
    }
}

module envelope(e) {
    color(ENV_C) translate(e[0])
        cube([e[1].x - e[0].x, e[1].y - e[0].y, e[1].z - e[0].z]);
}

module place_envelopes() {
    if (drawn("env_diff_cover")) envelope(ENV_DIFF_COVER);
    if (drawn("env_diff_cap"))   envelope(ENV_DIFF_CAP);
    if (drawn("env_gripper"))    envelope(ENV_GRIPPER);
    if (drawn("env_l3_skin"))    envelope(ENV_L3_SKIN);
    if (drawn("env_j3_cover"))   envelope(ENV_J3_COVER);
}

// ---------------------------------------------------------------------------
// The arm. Each id in PARTS names one part as the section viewer lists it.
// Each place_ module draws the ids that drawn() selects: under "all", those
// the show_ switches select; otherwise only the one `part` names.
//
// The ids are passed as literals rather than looped over: on OpenSCAD
// 2026.10.05 a `for` variable handed to a module that instantiates BOSL2 parts
// arrived as unrelated numbers or undef, and the parts silently went undrawn.
//
// The differential's ids are its own assembly's. A -D override of `part`
// reaches every file, diff_assembly.scad's `part` included, so one call to
// place_differential() draws all of it under "all" and that one id otherwise.
// ---------------------------------------------------------------------------
BASE_PARTS    = ["base_mount", "base_clamp", "stator_holder", "base_long"];
END_ARM_PARTS = ["hub", "ai_a", "ai_b", "belt_pulley", "code_disk", "cap",
                 "int_outer", "int_inner", "spacer_a", "spacer_b",
                 "ext_inner", "ext_outer", "l3_clamp_fasteners",
                 "shim", "elbow_collar", "ai_bolts", "elbow_collar_fasteners",
                 "outer_set_screws", "tie_rods", "rod_nuts"];
ARM_BODY_PARTS = ["arm_body", "l2_collar", "spacer_collar", "collar_fasteners"];
PRINTED_PARTS = concat(BASE_PARTS, ["main_pivot"], ARM_BODY_PARTS, END_ARM_PARTS);
STOCK_PARTS   = ["l2_tube", "l3_tube", "spacer_tube", "stainless_tube"];
ENV_PARTS     = ["env_diff_cover", "env_diff_cap", "env_gripper", "env_l3_skin",
                 "env_j3_cover"];
DIFF_PARTS    = diff_parts();
PARTS = concat(PRINTED_PARTS, STOCK_PARTS, ["frame"], ENV_PARTS, DIFF_PARTS);

function shown(id) =
    in_list(id, PRINTED_PARTS) ? show_parts :
    in_list(id, STOCK_PARTS)   ? show_stock :
    id == "frame"              ? show_frame :
                                 show_envelopes;

function drawn(id) = part == "all" ? shown(id) : part == id;

module arm() {
    assert(in_list(part, concat(["all"], PARTS)), str("no such part: ", part));
    place_base();
    place_main_pivot();
    place_arm_body();
    place_end_arm();
    if (part == "all" ? show_parts && show_differential : in_list(part, DIFF_PARTS))
        place_differential();
    place_stock();
    place_frame();
    place_envelopes();
}

arm();

// ---------------------------------------------------------------------------
// UNPLACED. What the arm needs and this file does not draw, with the reason.
// A part leaves this list when a feature is found that fixes it, not when a
// position is chosen that looks right.
// ---------------------------------------------------------------------------
UNPLACED = [
  ["#100-002, #300-002 code disks",
   "each on its joint's axis, but the seat that sets its height is unmeasured"],
  ["600-StrainWave, the J2 and J3 stator holders, motor end caps",
   "the drives at J1, J2 and J3, but for the Base Stator Holder, which is in the base stack; no mating feature measured yet"],
  ["500-ExternalGear, 6 parts",
   "the spacer #520-006 places it: drive axis parallel to J2, 155.917 behind it (B1's span), z +13.505 from the Arm Body's socket centre, turned by the square tube; a second Spacer Tube Collar (#200-008), its ears up, is bolted flush on the Mount and clamped on the tube, and its two jack screws bear on the Arm Body's #200-008's lugs, the collars' ends 8.0 apart at the nominal span. The S1 slots hold the J3 motor's own strakes; they are not a mate with the Main Pivot"],
  ["800-Harness, 13 part numbers (15 files)",
   "harness parts placed by 008.10 against parts not yet in this file: plugs in the Main Pivot's H1; PCB brackets on the L2 1\" tube 37.5 mm above the Arm Body joint; fan bracket on the Motor Control PCB; shrouds on each joint's code disk (J5's in the Diff Cover #730-004); wire entry's mate open (DC-14)"],
  ["900-ToolInterface, 920-ParallelGripper, 930-ClawGripper, 950-Tooling",
   "tool interface, grippers and build fixtures"],
];

echo(str("base stack: L1 = ", L1_BUILT, " mm; the J2 station is at ", J2_STN.y,
         ", ", L1_BUILT - J2_STN.y, " mm below the printed stack's J2 axis"));
echo(str("robot_assembly: J2..J3 = ", J3_STN.y - J2_STN.y,
         "  J3..J4 = ", J4_STN.y - J3_STN.y,
         "  J4..J5 = ", J5_STN.y - J4_STN.y, " mm along the arm"));
echo(str("L2 tube ", L2_TUBE_Y0, "..", L2_TUBE_Y0 + L2_TUBE_LEN,
         " on z=", L2_TUBE_Z, ";  L3 tube ", L3_TUBE_Y0, "..", L3_TUBE_Y1,
         " on z=", L3_TUBE_Z));
echo(str("L3 joint: ", L3_GAP, " mm along the arm from the tube's far face to the J4 station, ",
         "all of it Body A's spigot, which the tube laps by ", L3_FAR_LAP, " mm. DC-11(h)."));
for (u = UNPLACED) echo(str("UNPLACED: ", u[0], " - ", u[1]));

// The values the section viewer quotes (robot_assembly.view.json).
echo(l1_built = L1_BUILT);
echo(l2_tube_len = L2_TUBE_LEN);
echo(l2_tube_y0 = L2_TUBE_Y0);
echo(l2_tube_y1 = L2_TUBE_Y0 + L2_TUBE_LEN);
echo(l3_tube_len = L3_TUBE_LEN);
echo(l3_tube_y0 = L3_TUBE_Y0);
echo(l3_tube_y1 = L3_TUBE_Y1);
echo(l3_lap = L3_LAP);
echo(l3_far_lap = L3_FAR_LAP);
echo(l3_gap = L3_GAP);

// The landing, reported against the features that fix it and the records that
// bear on it. Every figure comes through wrist_box, so this measures the
// geometry that is drawn rather than calculating it a second time, and it moves
// if the placement does.
echo(str("wrist landing: J4 axis along ", wrist_vec([0, 0, 1]), " through ", WRIST_C,
         "; Diff Body A ", BODY_A_W[0], "..", BODY_A_W[1],
         "; End Pulley ", PULLEY_W[0], "..", PULLEY_W[1]));
echo(str("  spigot axis on (x=", ARM_AXIS.x, ", z=", ARM_AXIS.z, ") against the L3 tube's z=",
         L3_TUBE_Z, " — coaxial to ", L3_TUBE_Z - ARM_AXIS.z, " mm"));
echo(str("  spigot tip at y ", ARM_TIP_Y, ", tube far face at ", L3_TUBE_Y1,
         " — C-505's ", L3_TUBE_LEN, " mm cut laps the spigot ", L3_FAR_LAP,
         " mm, against ", L3_LAP, " mm at the hub"));
for (e = [["ENV_DIFF_COVER", ENV_DIFF_COVER], ["ENV_DIFF_CAP", ENV_DIFF_CAP],
          ["ENV_GRIPPER", ENV_GRIPPER], ["ENV_L3_SKIN", ENV_L3_SKIN]])
    echo(str("  Diff Body A vs ", e[0], ": ",
             box_inside(BODY_A_W, e[1])
             ? str("inside by ", box_slack(BODY_A_W, e[1]), " mm")
             : str("NOT inside, worst face ", box_slack(BODY_A_W, e[1]), " mm")));

assert(abs(L3_GAP - 37.000) < 0.001,
       "the L3 gap is C-505's stop-to-stop figure and its 1.0 allowance; if it moved, a cut length moved with it");
// WRIST_C must lie on the J4 axis, at the J4 station. A frame edit that put it
// on the J5 station instead would turn the differential about a line 39.500 mm
// further out, stand its J4 axis 347.000 mm from J3 against specs/003's
// 307.500, and reopen the span DC-11(h) closed.
assert(WRIST_C.x == J4_STN.x && WRIST_C.y == J4_STN.y && WRIST_C.z == J5_STN.z,
       "the J4/J5 crossing sits on the J4 axis at the J4 station, dropped to the J5 station's z");
// The landing is fixed by Body A's spigot being the L3 tube's far end, so the
// two have to stay coaxial. They measure 0.4665 mm apart, which is a residual;
// a window ten times that passes it and fires on anything that is not one.
assert(abs(ARM_AXIS.z - L3_TUBE_Z) < 5.0 && abs(ARM_AXIS.x) < 0.001,
       "Body A's spigot has left the L3 tube's axis — WRIST_BASIS is what places it");
// And the spigot must point back down the arm and stand inside the tube: its
// tip is the near face along y, and the tube's far face has to reach over it
// rather than stop short. A lap that went to zero would mean the joint had come
// apart again, which is the state DC-11(h) was opened in.
assert(ARM_TIP_Y < WRIST_C.y && L3_FAR_LAP > 0,
       "C-505 must lap Body A's spigot, which must face the elbow");
// The tube's far end laps the spigot by the length Body A states, so the
// holes diff_l3_tube_holes() cuts land on the tube where its bolts are drawn.
assert(abs(L3_FAR_LAP - diff_l3_lap()) < 1e-6,
       str("C-505 laps Body A's spigot ", L3_FAR_LAP, ", not the ", diff_l3_lap(), " its bolts are placed for"));
// Body A's envelope is the forearm skin (specs/004 § Differential interface).
// Its extent is the part's own statement, which render.rs --verify holds to the
// render, so this bounds the part as built in either configuration.
assert(box_inside(BODY_A_W, ENV_L3_SKIN),
       "Diff Body A is outside the forearm skin");
// The End Arm Hub's L3 clamp hangs its bolts' heads under the hub, its lowest
// point.
assert(!l3_clamp_drawn() || l3_clamp_low_z() + END_ARM_Z >= ENV_L3_SKIN[0].z,
       "the L3 clamp's bolt heads hang below the forearm skin");
