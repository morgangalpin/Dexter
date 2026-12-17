// robot_assembly.scad — whole-robot composition.
//
// Places every group's assembly in its assembled position — the base, the
// Main Pivot, the Arm Body, the External Gear stack, the End Arm, the
// differential, the Tool Interface and a gripper, each with its motors,
// drives, bearings and fasteners — with the structural stock, the six belts
// and the cover envelopes, so the whole build can be reviewed by looking at it
// and so a part that is missing shows up as a hole rather than as an absence
// nobody notices. Each group's own assembly file places its parts; this one
// places the groups on each other and owns nothing finer.
//
// FRAME. The CAD model frame: +y runs along the arm from the base mount, +z
// across the arm, +x out to the tool. This is the frame specs/003 § Link
// lengths states the joint stations in and the frame specs/004 § Differential
// interface measures Diff Body A in, so it is the frame the spec set already
// speaks. It is not specs/003 § Coordinate frame's operator frame, which is
// Z-up; relating the two is a question about the pose this model is drawn in,
// and nothing here depends on the answer.
//
// J2 and J3 run along z. J1 runs along y. J4 runs along z, which the wrist
// section below reads off two mating features rather than assuming. J5 is
// posed along x, out through the tool (THE POSE).
//
// WHAT PLACES WHAT. Each group's assembly is drawn whole, in its own frame,
// through the entry points it offers a parent (<group>_parts(),
// <group>_draw()), and that frame is carried into this one by a feature the
// group shares with the one it stands on:
//
//   - The base (100-Base/base_assembly.scad) on the origin, J1 on y: the
//     mount's foot on y = 0. Its Main Pivot is the pivot assembly's, so the
//     base is turned about J1 to put its pivot on that one (J1 is a joint, and
//     the base's own turn about it is free).
//   - The Main Pivot (300-Pivot/pivot_assembly.scad) on the base Long's top
//     face, base_long_top(), its own x on this frame's z: the model spans x
//     -32.500..55.000 and the CAD body spans z -32.500..55.000, the same two
//     numbers, which is what identifies the mapping.
//   - The Arm Body (200-ArmBody/armbody_assembly.scad) on the pivot's J2 axis,
//     its own frame parallel to this one, its J2 cap's face on the pivot's J2
//     end face (ARM_Z).
//   - The External Gear stack (500-ExternalGear/exgear_assembly.scad) on the
//     spacer tube in the Arm Body's -Y socket, through the Arm Body's collar
//     frame and exgear_on_arm_collar(), at the jacks' nominal span.
//   - The End Arm (400-EndArm/endarm_assembly.scad) on J3, by its hub.
//   - The differential (700-Differential/diff_assembly.scad) on the wrist
//     landing below.
//   - The Tool Interface Body (900-ToolInterface/tool_assembly.scad) on the
//     Split Gear Top's base face, its lobes on the Top's three strakes
//     (diff_tool_seat()), and the tool interface and its gripper on the body,
//     by the roll XL-320's case in its S1 (tool_in_ti()).
//   - The harness's board stack (800-Harness/harness_assembly.scad) on the L2
//     tube, through the L2 Tube Collar's frame: its PCB Brackets on the tube,
//     the bottom one where SpanGauge_L2's tab stops it (specs/008.10 step 7),
//     and the board on the side the collar's clamp ears face, its driver end
//     toward J2, centred on the tube's exposed span.
//
// A part two groups both draw, one of them for context, is drawn once, by the
// group it is seated in; the SKIP lists below name the others and say why.
//
// Every placement is solved from a feature the part itself carries, matched
// against the CAD assembly in dde/HDIMeterModel.gltf — the same file specs/003
// and specs/004 read the joint stations from — and a part whose placement is
// not determined by anything in the model set is NOT drawn at a plausible
// position. It goes in UNPLACED below. The value of this file is that the holes
// in it are real.
//
// THE ARM'S RISE. The printed base stack puts the J2 axis at L1 = 235.500, the
// figure specs/003 holds, where the CAD chain's J2 station stands 4.300 lower:
// the CAD has no Stator Holder flange under its long member, and its long
// member is 0.300 mm shorter. The Arm Body is placed on the pivot's J2 axis,
// so everything from J2 up is the CAD chain lifted ARM_RISE onto the printed
// stack: its stations, its stock and its cover envelopes. The along-arm
// differences, L2..L5, are unchanged.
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
//   differential centre, and the belt that drives it comes from the elbow,
//   whose Internal pulleys stand above it along J3. The pulley faces the side
//   they are on, so the differential frame's -z runs onto this frame's +z and
//   the J4 axis onto -z.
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
// on (x = 0, z = 35.5335) along y. The CAD's hub plug stands 0.4665 mm higher,
// the residual these measured parts carry, and the revised hub is lowered onto
// Body A's axis (specs/004 § Differential interface), so C-505 runs on both.
// The spigot is 21.000 mm long, against the L3_LAP that C-505 laps the hub's
// plug by.
//
// FOUR READINGS ARE WITHDRAWN, and all four were one mistake: they sent the
// differential frame's -x onto this frame's +x, on the reading that Body A's
// arm is the tool mount. It is the L3 spigot, and the section above is what
// says so. ENV_GRIPPER's +/-30.250 in x and z about z = -2.000 is the gripper
// cover's own section about the tool axis, which begins at the J5 station and
// runs out to the tool, and it bounds no plate of Body A's.
//
// THE L3 JOINT. Body A's spigot tip stands 67.600 mm back from the J4 axis
// (the reference's, 51.000), so the spigot crosses the whole 36.000 mm between
// the hub's tube spigot and the J4 station and reaches 31.600 mm inside a tube
// cut stop to stop. C-505 is cut short of that by the L3 Body A Collar's back
// wall and gap (diff_l3_allow()), so it laps the spigot 26.000 mm (the
// reference's 14.000). Both ends of C-505 are female over the same 20 x 20 R4
// male plug, solid in revised, and held by the same collar (l3_clamp.scad):
// L2's flanged split clamp collar, on the hub's front face at the datum end and
// closed over the tube's end at Body A, where four adjusters set the span and
// C-301's tension. Nothing is drawn for the span because nothing is missing
// from it.
//
// THE POSE. `pose` picks one of POSES. "straight" is the CAD's: J1..J3 at
// zero, the arm straight, and the wrist at J4 = 90, which diff_assembly.scad
// takes as $j4_ang: it puts J5 along +x and the Tool Interface's roll axis up
// the arm, which is where the CAD's Link6 frame (TOOL_STN) and its gripper
// cover (ENV_GRIPPER) have them. "curled" stands J2..J4 at half their travel
// (specs/003 § Joint travel limits), each bending the arm toward +x, the side
// the tool faces, so the arm curls up on itself. J1 stays at zero: it turns the
// whole arm about the base's axis and moves nothing past anything but J1's own
// parts past the mount, and turned, it would stand every seat in the arm
// oblique to the frame the clash check samples in. J5 and the tool's own joints
// stay as their assemblies draw them. J1 is still posed through pose_m(), so a
// pose can turn it.
//
// Every placement below is solved in the straight arm. The pose then carries
// each part by the rigid body it moves with (part_body()): the mount, J1's
// (the Main Pivot and what turns with it), J2's (the upper arm) or J3's (the
// forearm and the wrist, whose own joints the differential poses). The groups
// that span a joint name the parts on its far side (base_j1_parts(),
// armbody_cap_parts(), endarm_l3_parts()); robot-clash.rs holds those lists
// to the sides their clash manifests give the same parts. J2's drive from its
// cap to the flexspline's hub bolts to the pivot, so it is carried by the
// pivot's cap (cap_m()), which also sets its turn about J2.
//
// The Tool Interface Body's lobes take the
// Top's strakes in three ways; TI_CLOCK takes the one that puts its channel,
// and the roll axis with it, on the seat's -y, which J4_POSE turns up the arm.
// The gripper is `gripper`'s, in its own assembly's pose.
//
// THE BELTS. Each is drawn on its pitch line from the land its teeth stand on
// to its back, its teeth left out, round the pulleys and rollers its route
// names, in the plane square to their parallel axes. A stage-1 belt runs on
// its Arm Body lane, which its motor pulley and directors share, and the upper
// C-301 on the Internal Inner Pulley's band, which the CF rod's cut sets the
// End Pulley's to (700-Differential/diff_params.scad), so a band off the lane
// shows where it is. Each C-303 runs on the New Belt Pulley's band, whose
// flanges hold it, inside the External Gear's wider band (asserted below); the
// lower C-301 runs at the mean of the bands' heights it runs between. The echoes give each belt's length against the
// catalogue's (specs/007.1 § 3) and how far each band stands off its plane.
//
//   - C-303 ×2, J3's: the External Gear's two bands to the New Belt Pulley's.
//   - C-301 ×2, stage 2: the Internal Outer and Inner Pulleys to the
//     differential's Shaft Pulley ring and End Pulley, each to the band nearer
//     its height (specs/004 lists the pairs but does not pair them).
//   - C-302 ×2, stage 1: the 16T motor pulleys to the External Inner and Outer
//     Pulleys, past the Arm Body's belt directors. No record states this
//     route, so it is this file's reading of the directors (UNPLACED says so):
//     the +y motor's belt, on the upper lane, has its back bent round B's
//     shank, which holds it off the J2 housing; the -y motor's, on the lower,
//     has its back round A's shank and then C's, runs across the columns'
//     webs in their belt slot (200-001_ArmBody.scad's slot_floor, whose
//     revised floor stands off the strand), and has its teeth round D's idler. The lower belt's
//     other strand runs straight, clear of the columns; the upper belt's strand
//     from the External Outer Pulley to B crosses the arm over column D's top,
//     1 mm from its axis, which is flat for it (armbody_assembly.scad echoes
//     the clearance).
//
// RENDERING IT. Every group's assembly imports its printed parts from the mesh
// cache its `render.rs <group> --meshes` builds, so build those first. Expect
// minutes rather than seconds for a full render.

include <BOSL2/std.scad>

// The groups' assemblies, each through the entry points it offers a parent.
// `use` imports their modules and functions without firing their own top-level
// calls, echoes or asserts, and leaves their mesh paths resolving against their
// own directories.
use <100-Base/base_assembly.scad>
use <300-Pivot/pivot_assembly.scad>
use <200-ArmBody/armbody_assembly.scad>
use <200-ArmBody/tube_collar.scad>
use <400-EndArm/endarm_assembly.scad>
// The L3 clamp and spigot, for C-505's length and holes (420-001 § CLAMP).
use <400-EndArm/420-001_EndArmHub.scad>
use <500-ExternalGear/exgear_assembly.scad>
use <700-Differential/diff_assembly.scad>
use <900-ToolInterface/tool_assembly.scad>
use <920-ParallelGripper/gripper_assembly.scad>
use <930-ClawGripper/claw2_assembly.scad>
use <800-Harness/harness_assembly.scad>
use <gt2_pulley.scad>
// What the J3 belts' links run past (THE LACED LINKS): the differential motors' bodies, the Arm Body's
// pillars and the New Belt Pulley's flanges.
use <c101_motor.scad>
use <200-ArmBody/arm_body_outline.scad>
use <400-EndArm/410-002_NewBeltPulley.scad>
// The jacks' travel, which tensions C-302's welded loops (THE WELDED LOOPS).
use <200-ArmBody/200-008_SpacerTubeCollar.scad>

/* [View] */
// The groups' assemblies.
show_parts = true;
// Carbon fibre tube stock, drawn from its catalogued section and cut length.
show_stock = true;
// The six belts.
show_belts = true;
// Joint stations and axes.
show_frame = true;
// Cover envelopes, as boxes from the CAD bodies' measured extents.
show_envelopes = true;
// The gripper on the tool interface.
gripper = "parallel";   // [parallel, claw2, claw4]
// "all", or one id from PARTS: that part alone, in its assembled place, for
// the section viewer (robot_assembly.view.json). "all" draws what the show_
// switches above select; one id draws that part whatever they say.
part = "all";

/* [Pose] */
// The arm's pose: see THE POSE.
pose = "straight";   // [straight, curled]

/* [Hidden] */
$fn = 64;

// Each joint's travel from centre, J1..J4, deg (specs/003 § Joint travel limits).
J_LIMIT = [190.0, 97.2, 158.3, 108.3];
// J1..J4 in each pose, deg (THE POSE). "curled" takes half of J2..J4's travel to the nearest POSE_STEP, the
// facet angle of the coarsest round part turning about a joint (C-201's flange, at 144), so that two
// round parts on either side of a joint keep their facets in step as the group's own check sees them.
POSE_STEP = 360 / 144;
function half(travel) = POSE_STEP * round(travel / 2 / POSE_STEP);
POSES = [["straight", [0, 0, 0, 90]],
         ["curled",   [0, -half(J_LIMIT[1]), -half(J_LIMIT[2]), half(J_LIMIT[3])]]];
assert(len(search([pose], POSES)) == 1 && search([pose], POSES) != [[]], str("no such pose: ", pose));
JOINTS  = POSES[search([pose], POSES)[0]][1];
J4_POSE = JOINTS[3];
$j4_ang = J4_POSE;
$claw_fingers = gripper == "claw4" ? 4 : 2;

// ---------------------------------------------------------------------------
// The base stack, from specs/004 § Base mounting plate: the base assembly's
// Long top face, and the Main Pivot's J2 axis above its base on it. L1 is the
// sum.
// ---------------------------------------------------------------------------
BASE_LONG_TOP = base_long_top();
L1_BUILT      = BASE_LONG_TOP + pivot_j2_z();
assert(abs(L1_BUILT - 235.500) < 1e-6, "the base stack no longer sums to specs/003's L1");

// ---------------------------------------------------------------------------
// The joint stations, from specs/003 § Link lengths. Each is the origin of a
// DexterHDI_Link<n>_KinematicAssembly node in dde/HDIMeterModel.gltf, and the
// along-arm differences between them are L1..L5. A station is a frame origin
// on its axis, not the axis itself, and at the wrist it is not even that —
// specs/004 § Differential interface records that the J4 and J5 axes intersect
// while these two stations do not lie on one line. Those from J2 up are lifted
// ARM_RISE onto the printed stack (THE ARM'S RISE).
// ---------------------------------------------------------------------------
BASE_STN = [0,        0.0000,   0.000];
J1_STN   = [0,      193.7000,   0.000];   // MainPivot_KinematicAssembly
J2_CAD   = [0,      231.2000,  55.000];
J3_CAD   = [0,      570.2945,  65.000];
J4_CAD   = [0,      877.7945,  18.000];
J5_CAD   = [0,      917.2945,  -2.000];
TOOL_CAD = [54.815, 939.8440,  -2.000];   // Link6, the tool roll frame

ARM_RISE = L1_BUILT - J2_CAD.y;
function lift(p) = p + [0, ARM_RISE, 0];
function lift_box(b) = [lift(b[0]), lift(b[1])];

J2_STN   = lift(J2_CAD);
J3_STN   = lift(J3_CAD);
J4_STN   = lift(J4_CAD);
J5_STN   = lift(J5_CAD);
TOOL_STN = lift(TOOL_CAD);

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
// The groups' frames, each as the matrix that carries the group's own frame
// into this one, so the parts and the belts' pulleys are placed by one
// definition.
// ---------------------------------------------------------------------------
// The base, turned about J1 so that its Main Pivot (turned base_pivot_turn()
// in its frame) is the pivot assembly's.
function base_m()  = xrot(-90) * zrot(-90 - base_pivot_turn());
function pivot_m() = back(BASE_LONG_TOP) * xrot(-90) * zrot(-90);
// The Arm Body: its J2 on the pivot's (the J2 station, lifted), its J2 cap's
// top face, flush with its L1 6810's lower face, on the pivot's J2 end face.
ARM_Z = pivot_j2_end_x() - armbody_cap_face_z();
function arm_m()    = move([0, J2_STN.y, ARM_Z]);
function exgear_m() = arm_m() * tube_collar_matrix(-1) * exgear_on_arm_collar_matrix();
// The End Arm Hub's own frame carries the End Arm group. Its x is this frame's
// y and its z is this frame's z, so the mapping is a quarter turn about z;
// placed so, its own x = 0 lands on the J3 station and its reference spigot
// axis, at its own z = -25.000, on z = 36.000, the CAD's L3 tube. The revised
// spigot stands lower, on Diff Body A's axis (420-001 § THE L3 AXIS).
END_ARM_Z = 61.000;   // the hub's z = 0, in this frame
function end_arm_m() = move([0, J3_STN.y, END_ARM_Z]) * zrot(90);
// The differential: its centre carried to the origin, turned, and set down on
// WRIST_C. Its parts, their bearings and their clocking are that file's.
function diff_m() = move(WRIST_C) * wrist_matrix() * move(-diff_centre());
// The board stack: the L2 Tube Collar's frame (its z up the tube from the
// Arm Body's box face, its y toward the clamp ears), turned so that the
// harness frame's +x, the board's side, is the collar's +y.
function harness_m() = arm_m() * tube_collar_matrix(1) * zrot(90);

// J2's drive from its cap to the flexspline's hub, carried from the Arm Body's frame onto the Main Pivot's
// cap (THE POSE). It must still stand on J2, its cap's face where arm_m() puts it.
function cap_m() = pivot_m() * pivot_j2_cap_m() * matrix_inverse(armbody_cap_m());
assert(norm(apply(cap_m(), [0, 0, 0]) - apply(arm_m(), [0, 0, 0])) < 1e-6
       && norm(apply(cap_m(), [0, 0, 1]) - apply(cap_m(), [0, 0, 0]) - [0, 0, 1]) < 1e-9,
       "the Main Pivot's J2 cap no longer carries J2's drive onto the J2 axis");

// The pose (THE POSE): each rigid body's matrix, from the straight arm to the posed one. J1 turns about
// this frame's y through the origin, J2 and J3 about z through their stations, each carrying the next.
BODIES = ["ground", "j1", "j2", "j3"];
function joint_m(p, axis, a) = move(p) * rot(a, v = axis) * move(-p);
function pose_m(body) =
    body == "ground" ? ident(4) :
    body == "j1"     ? joint_m(J1_STN, BACK, JOINTS[0]) :
    body == "j2"     ? pose_m("j1") * joint_m(J2_STN, UP, JOINTS[1]) :
                       pose_m("j2") * joint_m(J3_STN, UP, JOINTS[2]);
// A bearing's race, by its bearing: "b_inner" is b's.
function bare(id) = let(n = len(id))
    ends_with(id, "_inner") ? substr(id, 0, n - 6) : ends_with(id, "_outer") ? substr(id, 0, n - 6) :
    ends_with(id, "_shield") ? substr(id, 0, n - 7) : id;
function on_list(id, list) = in_list(id, list) || in_list(bare(id), list);
// The body a group's part moves with.
function part_body(slug, id) =
    slug == "base"    ? (on_list(id, base_j1_parts()) ? "j1" : "ground") :
    slug == "pivot"   ? "j1" :
    slug == "armbody" ? (on_list(id, armbody_cap_parts()) ? "j1" : "j2") :
    slug == "endarm"  ? (on_list(id, endarm_l3_parts()) ? "j3" : "j2") :
    in_list(slug, ["exgear", "harness"]) ? "j2" : "j3";

module in_base()     multmatrix(base_m()) children();
module in_pivot()    multmatrix(pivot_m()) children();
module in_arm_body() multmatrix(arm_m()) children();
module in_exgear()   multmatrix(exgear_m()) children();
module in_end_arm()  multmatrix(end_arm_m()) children();
module in_diff()     multmatrix(diff_m()) children();
module in_harness()  multmatrix(harness_m()) children();

// The Tool Interface Body on the Split Gear Top's base face, its lobes on the
// Top's strakes and its channel on the seat's -y (THE POSE); the tool
// interface's own frame in it, by the roll XL-320's case.
TI_CLOCK = 90;
module in_ti()   in_diff() diff_tool_seat() zrot(TI_CLOCK) up(-ti_under()) children();
module in_tool() in_ti() tool_in_ti() children();
assert([for (a = ti_lobes()) if (!in_list(posmod(a + TI_CLOCK, 360), diff_tool_keys())) a] == [],
       "the Tool Interface Body's lobes are not on the Split Gear Top's strakes");

// ---------------------------------------------------------------------------
// The groups, each [slug, its parts, the parts another group draws]. The slug
// is the group's view's (tour.rs), and a part's id here is "<slug>-<id>".
// ---------------------------------------------------------------------------
// The Main Pivot is the pivot assembly's.
BASE_SKIP   = ["pivot"];
// J1's drive is the base's, which closes it; J2's lower 6810 the Arm Body's,
// which seats it, and J2's motor the Arm Body's, whose coupler is pressed on
// its shaft (the Arm Body's clash manifest holds that fit).
PIVOT_SKIP  = ["j1_cap", "j1_motor", "bearing_j1", "j1_strakes", "j1_cap_screws", "j1_cap_nuts",
               "j1_band", "j1_band_screws", "j1_band_nuts", "j1_pinch_screws", "j1_pinch_nuts",
               "bearing_j2", "j2_motor"];
// J2's cap is the pivot's, whose J2 end it bolts to; the L2 tube is drawn
// whole below.
ARMBODY_SKIP = ["j2_cap", "l2_tube"];
// The L2 and L3 tubes are drawn whole below.
ENDARM_SKIP = ["l2_tube", "l3_tube"];
// The spacer tube is the Arm Body's, the same 68 mm in the same socket.
EXGEAR_SKIP = ["spacer"];

// A gripper's assembly draws the tool interface it is built on, in its own
// pose; those parts are the tool interface's (900-ToolInterface), so they are
// listed under it and drawn by the gripper.
GRIPPER_SUB = gripper == "parallel" ? ["gripper", gripper_parts(), tool_parts()]
                                    : [gripper, claw_parts(), tool_parts()];
SUBS = [["base",    base_parts(),      BASE_SKIP],
        ["pivot",   pivot_parts(),     PIVOT_SKIP],
        ["armbody", armbody_parts(),   ARMBODY_SKIP],
        ["endarm",  endarm_parts(),    ENDARM_SKIP],
        ["exgear",  exgear_parts(),    EXGEAR_SKIP],
        ["diff",    diff_parts(),      []],
        ["tool",    concat(tool_body_parts(), tool_parts()), []],
        GRIPPER_SUB,
        ["harness", harness_parts(),   []]];

function sub_ids(s) = [for (id = s[1]) if (!in_list(id, s[2])) str(s[0], "-", id)];
SUB_PARTS = [for (s = SUBS) each sub_ids(s)];

// One group's part, in its place in the pose.
module place(slug, id) multmatrix(pose_m(part_body(slug, id))) {
    if (slug == "base")    in_base() base_draw(id);
    if (slug == "pivot")   in_pivot() pivot_draw(id);
    if (slug == "armbody") multmatrix(on_list(id, armbody_cap_parts()) ? cap_m() : arm_m()) armbody_draw(id);
    if (slug == "endarm")  in_end_arm() endarm_draw(id);
    if (slug == "exgear")  in_exgear() exgear_draw(id);
    if (slug == "diff")    in_diff() diff_draw(id);
    if (slug == "harness") in_harness() harness_draw(id);
    if (slug == "tool" && in_list(id, tool_body_parts())) in_ti() tool_body_draw(id, diff_strake_face_r());
    else if (slug == "tool" || slug == GRIPPER_SUB[0]) gripped(id);
}

module gripped(id) in_tool() {
    if (gripper == "parallel") gripper_draw(id);
    else claw_draw(id, 0);
}

module place_groups() for (s = SUBS) for (id = s[1])
    if (!in_list(id, s[2]) && drawn(str(s[0], "-", id))) place(s[0], id);

// ---------------------------------------------------------------------------
// Carbon fibre tube stock (specs/007.1 §5).
//
// C-504, the L2 tube: 1.032 inch inside, .050 inch wall, so 28.75 mm outside.
// Its near face bottoms in the Arm Body's 29.000 x 29.000 socket, whose floor
// stands 37.516 mm from the J2 axis (tube_collar.scad's SOCKET_FLOOR), the
// length datum, and it is cut 263.0 mm:
// 1.0 short of the Axis Intersection Half's blind channel at 37.500 mm from the
// J3 axis, the end that slides, so the span is set by SpanGauge_L2 and the
// collars clamp it there (specs/004.1 rows 9 and 10, CR-3A21). The same stock,
// cut 68.0 mm, is the External Gear spacer #520-006, which the Arm Body's
// assembly draws on the -Y socket's floor.
//
// C-505, the L3 tube: 22.0 mm outside, 20.07 mm inside, cut 242.0 mm. It
// slides OVER the End Arm Hub's 20 x 20 R4 spigot and butts a counterbore
// floor 28.500 mm from the J3 axis, the datum; its far end slides on Body A's
// spigot to the span SpanGauge_L3 sets, 1.0 short of the spigot's step, and the
// tube is drilled through Body A's brackets and spigot and clamped there, as at
// the hub (rows 18 and 21).
// ---------------------------------------------------------------------------
L2_TUBE_LEN = 263.0;
// The Arm Body's socket floor, on its axis: the tube's near face, and the section's centre. The Arm
// Body's assembly draws the tube (armbody_l2_tube()), so its section is that file's.
L2_TUBE_AT  = apply(arm_m() * tube_collar_matrix(1), [0, 0, tube_collar_floor_z()]);
L2_TUBE_Y0  = L2_TUBE_AT.y;
L2_TUBE_Z   = L2_TUBE_AT.z;

L3_TUBE_OD  = 22.00;
L3_TUBE_ID  = 20.07;
L3_STOPS    = 243.0;                    // the hub's counterbore floor to Body A's step, stop to stop
L3_TUBE_LEN = L3_STOPS - diff_l3_allow();   // C-505's cut (specs/007.1), 237.4
L3_TUBE_Y0  = J3_STN.y + 28.500;        // the End Arm Hub counterbore floor
L3_TUBE_Z   = apply(end_arm_m(), [0, 0, l3_axis_z()]).z;   // the hub's spigot axis (420-001 § THE L3 AXIS)

L3_TUBE_Y1  = L3_TUBE_Y0 + L3_TUBE_LEN;
L3_GAP      = J4_STN.y - L3_TUBE_Y1;    // 41.600: the 36.000 to Body A's step, and C-505's 5.6 allowance
L3_FAR_LAP  = L3_TUBE_Y1 - ARM_TIP_Y;   // 26.000 of tube over Body A's spigot (previous 14.000), clamped there
L3_LAP      = l3_spigot_lap();          // what C-505 laps the hub's plug by (420-001)

// ---------------------------------------------------------------------------
// Cover envelopes, as world extents measured on the CAD bodies, lifted with
// the arm. These are not printed parts and no model of them is in this
// repository; they are drawn as boxes because where the covers are is what
// says where the mechanism they enclose has to be. ENV_DIFF_COVER and
// ENV_DIFF_CAP are the HD set's cover and cap; the repository's cover is
// #730-004 Diff Cover (CR-3A21), which diff_assembly.scad draws; the boxes
// stay as the HD envelope the skin is measured against. Each entry is [min, max].
// ---------------------------------------------------------------------------
ENV_DIFF_COVER = lift_box([[-38.998, 838.795, -32.500], [38.992, 912.295, 18.000]]);
ENV_DIFF_CAP   = lift_box([[-35.000, 912.295, -32.250], [33.477, 921.795, 28.643]]);
ENV_GRIPPER    = lift_box([[-30.250, 917.295, -32.250], [54.815, 970.795, 28.250]]);
ENV_L3_SKIN    = lift_box([[-38.963, 534.795,  18.000], [38.963, 916.795, 65.001]]);
ENV_J3_COVER   = lift_box([[-45.346, 551.200,  65.996], [45.346, 616.842, 153.000]]);

// Colours by role.
CARBON_C = [0.16, 0.16, 0.18];
FRAME_C  = [0.90, 0.75, 0.20];
BELT_C   = [0.17, 0.17, 0.17];
ENV_C    = [0.45, 0.55, 0.70, 0.22];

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
        // C-504, the L2 span, with the Arm Body's stub's section, which its socket is checked against.
        if (drawn("l2_tube")) multmatrix(pose_m(own_body("l2_tube"))) in_arm_body() armbody_l2_tube(L2_TUBE_LEN);
        // C-505, the L3 span, held by a collar at each end; nothing passes through it.
        if (drawn("l3_tube")) multmatrix(pose_m(own_body("l3_tube")))
            translate([0, L3_TUBE_Y0, L3_TUBE_Z]) xrot(-90) square_tube(L3_TUBE_OD, L3_TUBE_ID, L3_TUBE_LEN);
    }
}

// ---------------------------------------------------------------------------
// The belts (THE BELTS). A route is a loop of [centre (x, y), radius, side]:
// the radius is where the belt's pitch line runs, and side is +1 where the
// belt runs counterclockwise round it, its teeth on it, and -1 where it runs
// clockwise, its back on it. Every centre is in this frame's (x, y): all the
// axes the belts run round are parallel to z.
// ---------------------------------------------------------------------------
BELT_W = [9, 6, 6];   // C-303, C-302, C-301 widths (specs/007.1 § 3)
// Each belt's length (specs/007.1 § 3 Cut lengths): C-303's the length it is
// cut to and laced into a loop, and C-302's and C-301's the welded loops bought
// whole. The two stage-1 loops differ, so C-302's entry is [upper, lower]; the
// two stage-2 loops are alike.
BELT_L    = [1194, [1034, 1100], 736];
BELT_MADE = ["laced", "loop", "loop"];
// BELTS[i]'s length.
function belt_cut(i) = let(b = BELTS[i], l = BELT_L[b[1]]) is_list(l) ? l[b[0] == "belt_stage1_upper" ? 0 : 1] : l;
// What the echo calls it.
function belt_made(i) = let(l = belt_cut(i), m = BELT_MADE[BELTS[i][1]])
    m == "loop"  ? str("a welded loop of ", l, " mm (", l / 2, "T)") :
    m == "laced" ? str("cut to ", l, " mm and laced") :
                   str("cut to ", l, " mm; how it is closed is open (DC-12)");
// The belt's land, inside its pitch line: on a pulley's tips (gt2_pulley.scad's pitch line distance),
// drawn BELT_SLIP off them, as a part stretched line to line over another is, so that neither's facets
// read as overlap where the belt is engaged with the pulley.
BELT_SLIP = 0.02;
BELT_LAND = gt2_pitch_r(1) - gt2_tip_d(1) / 2 - BELT_SLIP;

function xy(p) = [p.x, p.y];
function in_frame(m, p) = apply(m, p);

// The strand from one circle to the next: its ends on each.
function strand(a, b) = let(d = b[0] - a[0], ra = a[2] * a[1], rb = b[2] * b[1],
                            t = atan2(d.y, d.x) - asin((rb - ra) / norm(d)), n = [-sin(t), cos(t)])
    [a[0] - ra * n, b[0] - rb * n];
// Each circle's arc, from the strand coming in to the strand going out.
function arc_sweep(c, a, b) = c[2] > 0 ? posmod(b - a, 360) : -posmod(a - b, 360);
function belt_arcs(cs) = let(k = len(cs), s = [for (i = [0 : k - 1]) strand(cs[i], cs[(i + 1) % k])])
    [for (i = [0 : k - 1]) let(c = cs[i], p = s[(i + k - 1) % k][1] - c[0], q = s[i][0] - c[0],
                                a = atan2(p.y, p.x))
        [c, a, arc_sweep(c, a, atan2(q.y, q.x)), s[i]]];
// Each arc at the facets $fn gives a whole circle, so its chords stand no deeper inside the pitch line
// than a pulley's own.
function belt_path(cs) = [for (r = belt_arcs(cs)) let(n = max(1, ceil(abs(r[2]) * $fn / 360))) for (j = [0 : n])
    r[0][0] + r[0][1] * [cos(r[1] + r[2] * j / n), sin(r[1] + r[2] * j / n)]];
function belt_length(cs) = sum([for (r = belt_arcs(cs)) r[0][1] * abs(r[2]) * PI / 180 + norm(r[3][1] - r[3][0])]);

// The belt on its route, centred on z, w wide.
module belt(cs, z, w) translate([0, 0, z - w / 2]) linear_extrude(w) difference() {
    offset(delta = gt2_back_over_pitch()) polygon(belt_path(cs));
    offset(delta = -BELT_LAND) polygon(belt_path(cs));
}

// The pulleys, each [centre (x, y), pitch radius, band's centre z] in this frame.
function drive(m, axis, r, z) = let(p = in_frame(m, [axis.x, axis.y, z])) [xy(p), r, p.z];
// A pulley on a z axis through a group's origin, its band at z there.
function on_axis(m, teeth, z) = drive(m, [0, 0], gt2_pitch_r(teeth), z);

GEAR_BELTS  = [for (g = exgear_gear_belts())  drive(exgear_m(), g[0], g[1], g[2])];
MOTOR_BELTS = [for (g = exgear_motor_belts()) drive(exgear_m(), g[0], g[1], g[2])];
EA_BELTS    = endarm_belts();
NBP_BELTS   = [for (b = EA_BELTS[0]) on_axis(end_arm_m(), b[0], b[1])];
EXT_BELTS   = [for (b = EA_BELTS[1]) on_axis(end_arm_m(), b[0], b[1])];
INT_BELTS   = [for (b = EA_BELTS[2]) on_axis(end_arm_m(), b[0], b[1])];
DIFF_BELTS  = [for (b = diff_belts()) on_axis(diff_m(), b[0], b[1])];
// The directors, [centre, the radius the belt's pitch line runs at]: A, B and C
// bear on its back, D's idler on its teeth.
DIRECTORS = [for (i = [0 : 3]) let(d = armbody_directors()[i], p = in_frame(arm_m(), [d[0].x, d[0].y, 0]))
    [xy(p), d[1] + (i < 3 ? gt2_back_over_pitch() : 0)]];
function lowest(list) = [for (b = list) if (b[2] == min([for (c = list) c[2]])) b][0];
function highest(list) = [for (b = list) if (b[2] == max([for (c = list) c[2]])) b][0];
function wrap(b, side) = [b[0], b[1], side];

// Each belt: [id, catalogue number, route, the bands it runs between, and, for
// a belt drawn on a lane (THE BELTS), the lane's height].
BELTS = let(ga = lowest(GEAR_BELTS), gb = highest(GEAR_BELTS), na = lowest(NBP_BELTS), nb = highest(NBP_BELTS),
            mu = highest(MOTOR_BELTS), ml = lowest(MOTOR_BELTS), eu = highest(EXT_BELTS), el = lowest(EXT_BELTS),
            ia = lowest(INT_BELTS), ib = highest(INT_BELTS), da = lowest(DIFF_BELTS), db = highest(DIFF_BELTS),
            a = DIRECTORS[0], b = DIRECTORS[1], c = DIRECTORS[2], d = DIRECTORS[3]) [
    ["belt_j3_lower", 0, [wrap(ga, 1), wrap(na, 1)], [ga, na], na[2]],
    ["belt_j3_upper", 0, [wrap(gb, 1), wrap(nb, 1)], [gb, nb], nb[2]],
    ["belt_stage1_upper", 1, [wrap(mu, 1), wrap(eu, 1), [b[0], b[1], -1]], [mu, eu], mu[2]],
    ["belt_stage1_lower", 1, [wrap(ml, 1), [a[0], a[1], -1], [c[0], c[1], -1], [d[0], d[1], 1], wrap(el, 1)], [ml, el], ml[2]],
    ["belt_stage2_lower", 2, [wrap(ia, 1), wrap(da, 1)], [ia, da]],
    ["belt_stage2_upper", 2, [wrap(ib, 1), wrap(db, 1)], [ib, db], ib[2]]];
BELT_PARTS = [for (b = BELTS) b[0]];
// Each C-303 runs on the New Belt Pulley's band, and must stand inside the External Gear's wider one
// (510-001 THE J3 BELTS), the lower belt in the lower band.
GEAR_BANDS = let(g = [for (b = exgear_gear_bands()) let(z = [in_frame(exgear_m(), [0, 0, b[0]]).z,
                                                             in_frame(exgear_m(), [0, 0, b[1]]).z])
                      [min(z), max(z)]])
    g[0][0] < g[1][0] ? g : [g[1], g[0]];
for (i = [0, 1]) let(z = belt_z(BELTS[i]), g = GEAR_BANDS[i])
    assert(min(z - BELT_W[0] / 2 - g[0], g[1] - z - BELT_W[0] / 2) >= 0.25 - 1e-3,
           str(BELTS[i][0], " is not inside the External Gear's band (510-001 THE J3 BELTS)"));
// The End Arm stands where its halves' L2 AXIS lands on the Arm Body's socket's axis, in either config:
// the revised channel is cut about that axis, the reference's L2_DROP above it (410-001 § L2 AXIS).
assert(abs(apply(end_arm_m(), [0, 0, endarm_l2_socket_z()]).z - L2_TUBE_Z) < 1e-6,
       "the End Arm's L2 AXIS is off the Arm Body's socket's axis (410-001 § L2 AXIS)");
// The parts each belt runs on, its teeth or its back, as the routes above take them: what robot-clash.rs
// lets it touch. Each list of two pulleys is in the order its group's belt list gives their bands.
function upper_of(bands, ids) = ids[bands[0][2] > bands[1][2] ? 0 : 1];
function lower_of(bands, ids) = ids[bands[0][2] > bands[1][2] ? 1 : 0];
EXT_IDS  = ["endarm-ext_inner", "endarm-ext_outer"];
INT_IDS  = ["endarm-int_outer", "endarm-int_inner"];
DIFF_IDS = ["diff-720-003", "diff-720-004"];
BELT_ON = [["belt_j3_lower", ["exgear-gear", "endarm-belt_pulley"]],
           ["belt_j3_upper", ["exgear-gear", "endarm-belt_pulley"]],
           ["belt_stage1_upper", ["exgear-diff_pulleys", upper_of(EXT_BELTS, EXT_IDS), "armbody-directors"]],
           ["belt_stage1_lower", ["exgear-diff_pulleys", lower_of(EXT_BELTS, EXT_IDS), "armbody-directors",
                                  "armbody-pulley"]],
           ["belt_stage2_lower", [lower_of(INT_BELTS, INT_IDS), lower_of(DIFF_BELTS, DIFF_IDS)]],
           ["belt_stage2_upper", [upper_of(INT_BELTS, INT_IDS), upper_of(DIFF_BELTS, DIFF_IDS)]]];
assert([for (b = BELT_ON) b[0]] == BELT_PARTS, "BELT_ON names a belt BELTS does not, or misses one");
function belt_z(b) = len(b) > 4 ? b[4] : (b[3][0][2] + b[3][1][2]) / 2;

module place_belts() for (b = BELTS) if (drawn(b[0]))
    multmatrix(pose_m(own_body(b[0]))) color(BELT_C) belt(b[2], belt_z(b), BELT_W[b[1]]);

// ---------------------------------------------------------------------------
// THE LACED LINKS (specs/007.1 § 3 The loop joint, Where the joint runs). A
// laced belt's ends are each folded back on the belt's own back into an eye,
// and the eyes are laced LINK_GAP apart. The link stands link_proud() off the
// belt's back, more than the 1.000 the Arm Body's pillars and the 1.143 the
// differential motors leave the J3 belts (200-001_ArmBody.scad's
// pillar_belt_gap(), exgear_assembly.scad's belts_off_motors()), so it must
// never pass them: over J3's whole travel each J3 belt's link stays in the
// straight run between the pillars and the New Belt Pulley's flanges. Both
// strands run past the same parts at the same places along the arm, so the
// check holds on either. Along that run the link passes the harness's board
// stack on the L2 tube (800-Harness/harness_assembly.scad): the PCB Brackets
// and the Fan Bracket's screw heads under the board reach across the tube
// inside the link's teeth side, and the board stands above both J3 belts'
// bands, and all three must leave it LINK_CLEAR.
// ---------------------------------------------------------------------------
LINK_TEETH = 6;              // the teeth folded into each eye (the video's 5..7)
LINK_HOLE  = 2.2;            // the eye's hole: three passes of the thick lacing
LINK_WRAP  = 0.6;            // the thin binding's two layers over the eye's throat
LINK_GAP   = [20, 30, 40];   // the eyes' tips apart: least before a trim, nominal, most
LINK_CLEAR = 1.000;          // a belt to a part it runs past, preferred
J3_LIMIT   = J_LIMIT[2];     // deg either way
function gt2_p()       = 2 * PI * gt2_pitch_r(1);
function gt2_pld()     = gt2_pitch_r(1) - gt2_tip_d(1) / 2;                  // pitch line over the land
function gt2_tooth_h() = (gt2_tip_d(1) - gt2_root_d(gt2_tip_d(1))) / 2;
function belt_t()      = gt2_back_over_pitch() + gt2_pld() + gt2_tooth_h();   // the belt's whole thickness
// The belt one eye takes up beyond its tip: the folded teeth and the turn round the hole, on the pitch line.
function link_fold()  = LINK_TEETH * gt2_p() + PI * (LINK_HOLE / 2 + gt2_back_over_pitch());
// One eye's length along the belt, tip to tail, and the link's, both eyes and the gap.
function link_eye()   = LINK_TEETH * gt2_p() + LINK_HOLE / 2 + belt_t();
function link_len(g)  = 2 * link_eye() + g;
function link_proud() = belt_t() + LINK_HOLE;
// The cut length: the route, plus both eyes' folds, less the nominal gap, up to whole teeth.
function laced_cut(route) = gt2_p() * ceil((route + 2 * link_fold() - LINK_GAP[1]) / gt2_p());
// C-303's clear run along the arm: from past the motors' bodies and the pillars to where the link's
// teeth side, its binding over the tooth tips, comes within LINK_CLEAR of the pulley's flanges.
J3_TRAVEL = 2 * J3_LIMIT / 360 * new_belt_pulley_teeth() * gt2_p();   // belt travel, mm
J3_STRAND = belt_arcs(BELTS[0][2])[0][3];                             // gear to New Belt Pulley
J3_RUN = let(tips = abs(J3_STRAND[0].x) - gt2_pld() - gt2_tooth_h() - LINK_WRAP,
             f = new_belt_pulley_flange_r() + LINK_CLEAR)
    [max(max([for (m = MOTOR_BELTS) m[0].y + c101_half()]), J2_STN.y + arm_body_ear()[1] + arm_body_ear()[2]),
     J3_STRAND[1].y - sqrt(f * f - tips * tips)];
J3_LINK_C = (J3_RUN[0] + J3_RUN[1]) / 2;                              // the link's centre at mid-travel
J3_LINK_ENV = let(h = J3_TRAVEL / 2 + link_len(LINK_GAP[2]) / 2) [J3_LINK_C - h, J3_LINK_C + h];
assert(abs(J3_STRAND[0].x - J3_STRAND[1].x) < 1e-6 && J3_STRAND[1].y > J3_STRAND[0].y,
       "J3's strand no longer runs along the arm: the link's run is measured along y");
assert(BELT_L[0] == laced_cut(belt_length(BELTS[0][2])),
       str("C-303 is cut to ", BELT_L[0], ", not the ", laced_cut(belt_length(BELTS[0][2])), " its route and link give"));
assert(J3_LINK_ENV[0] - J3_RUN[0] >= LINK_CLEAR && J3_RUN[1] - J3_LINK_ENV[1] >= LINK_CLEAR,
       str("C-303's link, ", J3_LINK_ENV, " over J3's travel, leaves its clear run ", J3_RUN));
// The link past the board stack: its binding's inner face, across the arm, against the PCB Brackets'
// outer faces and the Fan Bracket's screw heads' outer edges, and the J3 belts' top edge against the
// board's back.
J3_LINK_TIPS = abs(J3_STRAND[0].x) - gt2_pld() - gt2_tooth_h() - LINK_WRAP;
J3_BELTS_TOP = max([for (b = [BELTS[0], BELTS[1]]) belt_z(b) + BELT_W[0] / 2]);
J3_TO_PCB_BRACKETS = J3_LINK_TIPS - harness_bracket_half_w();
J3_TO_FAN_SCREWS = J3_LINK_TIPS - harness_fan_screw_reach();
J3_TO_BOARD = L2_TUBE_Z + harness_board_back() - J3_BELTS_TOP;
assert(J3_TO_PCB_BRACKETS >= LINK_CLEAR, str("C-303's link passes ", J3_TO_PCB_BRACKETS, " off the PCB Brackets"));
assert(J3_TO_FAN_SCREWS >= LINK_CLEAR, str("C-303's link passes ", J3_TO_FAN_SCREWS, " off the Fan Bracket's screw heads"));
assert(J3_TO_BOARD >= LINK_CLEAR, str("C-303 runs ", J3_TO_BOARD, " under the Motor Control Board"));

// ---------------------------------------------------------------------------
// THE WELDED LOOPS (specs/007.1 § 3 Tension). C-302's two loops are bought
// whole, so the jacks under the Ex Gear Mount take up each one's difference from
// its route: they move the Mount, and the motor pulley at the head of each
// stage-1 route with it, along the arm, away from the Arm Body (-y) as the span
// grows. c302_route(i, d) is BELTS[i]'s route with the Mount d off its nominal
// span; each loop must fit its route somewhere inside the jacks' travel, and
// go on slack with the jacks fully in.
// ---------------------------------------------------------------------------
function c302_route(i, d) = let(r = BELTS[i][2])
    belt_length([[r[0][0] + [0, -d], r[0][1], r[0][2]], each [for (k = [1 : len(r) - 1]) r[k]]]);
// The span offset at which loop i is exactly its route's length.
function c302_fit(i) = (belt_cut(i) - c302_route(i, 0)) / (c302_route(i, 1) - c302_route(i, 0));
C302 = [2, 3];   // BELTS' stage-1 loops: upper, lower
for (i = C302) {
  assert(BELT_MADE[BELTS[i][1]] == "loop", str(BELTS[i][0], " is not the welded loop this check is for"));
  assert(abs(c302_fit(i)) < spacer_collar_travel(),
         str(BELTS[i][0], "'s loop fits its route ", c302_fit(i), " off the nominal span, past the jacks' ±", spacer_collar_travel()));
  assert(belt_cut(i) - c302_route(i, -spacer_collar_travel()) > 0,
         str(BELTS[i][0], "'s loop has no slack to go on with the jacks fully in"));
}
// C-301's two loops are bought whole too, and the L3 Body A Collar's adjusters take up each one's difference
// from its route (../l3_clamp.scad § THE SPAN): they move Body A, and the differential's pulley at the end of
// each stage-2 route with it, along the arm, away from the End Arm (+y) as the span grows. c301_route(i, d)
// is BELTS[i]'s route with Body A d off its nominal span; the same two conditions hold over the adjusters'
// travel.
function c301_route(i, d) = let(r = BELTS[i][2]) belt_length([r[0], [r[1][0] + [0, d], r[1][1], r[1][2]]]);
function c301_fit(i) = (belt_cut(i) - c301_route(i, 0)) / (c301_route(i, 1) - c301_route(i, 0));
C301 = [4, 5];   // BELTS' stage-2 loops: lower, upper
if (diff_l3_travel() > 0) for (i = C301) {
  assert(BELT_MADE[BELTS[i][1]] == "loop", str(BELTS[i][0], " is not the welded loop this check is for"));
  assert(abs(c301_fit(i)) < diff_l3_travel(),
         str(BELTS[i][0], "'s loop fits its route ", c301_fit(i), " off the nominal span, past the adjusters' ±", diff_l3_travel()));
  assert(belt_cut(i) - c301_route(i, -diff_l3_travel()) > 0,
         str(BELTS[i][0], "'s loop has no slack to go on with Body A fully in"));
  echo(str(BELTS[i][0], ": a ", belt_cut(i), " mm loop fits ", c301_fit(i), " past the nominal span, ",
           belt_cut(i) - c301_route(i, -diff_l3_travel()), " mm slack with Body A fully in"));
}

// ---------------------------------------------------------------------------
// The frame.
// ---------------------------------------------------------------------------
module station(p, axis) {
    translate(p) {
        color(FRAME_C) sphere(d = 6);
        color([FRAME_C.x, FRAME_C.y, FRAME_C.z, 0.5])
            rot(from = UP, to = axis) cyl(d = 2, l = 180);
    }
}

// The J4 and J5 stations' axes are drawn from the landing and the pose rather
// than from a record, so that the lines and the differential cannot disagree.
module place_frame() {
    if (drawn("frame")) {
        station(BASE_STN, BACK);
        station(J1_STN, BACK);
        multmatrix(pose_m("j1")) station(J2_STN, UP);
        multmatrix(pose_m("j2")) station(J3_STN, UP);
        multmatrix(pose_m("j3")) {
            station(J4_STN, wrist_vec([0, 0, 1]));
            station(J5_STN, wrist_vec(zrot(J4_POSE, p = [1, 0, 0])));
            station(TOOL_STN, RIGHT);
        }
    }
}

module envelope(e) {
    color(ENV_C) translate(e[0])
        cube([e[1].x - e[0].x, e[1].y - e[0].y, e[1].z - e[0].z]);
}

module place_envelopes() for (e = [["env_diff_cover", ENV_DIFF_COVER], ["env_diff_cap", ENV_DIFF_CAP],
                                   ["env_gripper", ENV_GRIPPER], ["env_l3_skin", ENV_L3_SKIN],
                                   ["env_j3_cover", ENV_J3_COVER]])
    if (drawn(e[0])) multmatrix(pose_m(own_body(e[0]))) envelope(e[1]);

// ---------------------------------------------------------------------------
// The arm. Each id in PARTS names one part as the section viewer lists it:
// the groups' parts as "<slug>-<id>", then this file's own.
// ---------------------------------------------------------------------------
STOCK_PARTS = ["l2_tube", "l3_tube"];
ENV_PARTS   = ["env_diff_cover", "env_diff_cap", "env_gripper", "env_l3_skin", "env_j3_cover"];
PARTS = concat(SUB_PARTS, STOCK_PARTS, BELT_PARTS, ["frame"], ENV_PARTS);

function shown(id) =
    in_list(id, SUB_PARTS)   ? show_parts :
    in_list(id, STOCK_PARTS) ? show_stock :
    in_list(id, BELT_PARTS)  ? show_belts :
    id == "frame"            ? show_frame :
                               show_envelopes;

function drawn(id) = part == "all" ? shown(id) : part == id;

// The body each of this file's own parts moves with (THE POSE): C-505 and the J3 cover's envelope span J3
// on opposite sides, C-301 runs from J3's Internal pulleys to the differential on the forearm, and C-303
// and C-302 run on the upper arm to pulleys round J3.
function own_body(id) =
    in_list(id, ["l2_tube", "env_j3_cover"]) ? "j2" :
    in_list(id, BELT_PARTS) ? (BELTS[search([id], BELTS)[0]][1] == 2 ? "j3" : "j2") :
    "j3";

// A group's part that PARTS does not list, "<slug>-<id>": a bearing's race, which the groups draw by `part`
// alone and robot-clash.rs exports.
SLUGS = [for (s = SUBS) s[0]];
function split_id(id) = let(i = search("-", id)) i == [] ? undef : [substr(id, 0, i[0]), substr(id, i[0] + 1)];
function group_race(id) = let(s = split_id(id)) !is_undef(s) && in_list(s[0], SLUGS) && !in_list(id, PARTS) ? s : undef;

module arm() {
    race = group_race(part);
    assert(!is_undef(race) || in_list(part, concat(["all"], PARTS)), str("no such part: ", part));
    if (!is_undef(race)) place(race[0], race[1]);
    else {
        place_groups();
        place_stock();
        place_belts();
        place_frame();
        place_envelopes();
    }
}

arm();

// ---------------------------------------------------------------------------
// UNPLACED. What the arm needs and this file does not draw, with the reason.
// A part leaves this list when a feature is found that fixes it, not when a
// position is chosen that looks right.
// ---------------------------------------------------------------------------
UNPLACED = [
  ["800-Harness, 13 part numbers (15 files)",
   "harness parts placed by 008.10 against parts now drawn, but not yet placed: plugs in the Main Pivot's H1; shrouds on each joint's code disk (J1's #821 on the Main Pivot's face, J2's #822 B under the Arm Body's flap, J4's on Body A and J5's in the Diff Cover #730-004 are drawn); wire entry's mate open (DC-14)"],
  ["#200-006 Calibration Arrows", "no spec or part says where on the arm they stand"],
  ["The Roll Body's 4 x M2 x 16 bolts (008.11 step 23)",
   "M1's four have no room in #911-001's Ø33 ring (900-001_ToolInterfaceBody.scad's JOINTS)"],
  ["C-302's route past the belt directors",
   "drawn as this file reads the directors (THE BELTS); no record states which side of each director the strands pass"],
  ["950-Tooling", "build fixtures, not parts of the robot"],
];

echo(str("base stack: L1 = ", L1_BUILT, " mm; the CAD chain's J2 station is ", ARM_RISE,
         " mm below it, and the arm is lifted that far onto it"));
echo(str("robot_assembly: J2..J3 = ", J3_STN.y - J2_STN.y,
         "  J3..J4 = ", J4_STN.y - J3_STN.y,
         "  J4..J5 = ", J5_STN.y - J4_STN.y, " mm along the arm"));
echo(str("L2 tube ", L2_TUBE_Y0, "..", L2_TUBE_Y0 + L2_TUBE_LEN,
         " on z=", L2_TUBE_Z, ";  L3 tube ", L3_TUBE_Y0, "..", L3_TUBE_Y1,
         " on z=", L3_TUBE_Z));
echo(str("L3 joint: ", L3_GAP, " mm along the arm from the tube's far face to the J4 station, ",
         "all of it Body A's spigot, which the tube laps by ", L3_FAR_LAP, " mm. DC-11(h)."));
for (u = UNPLACED) echo(str("UNPLACED: ", u[0], " - ", u[1]));
for (i = [0 : len(BELTS) - 1]) let(b = BELTS[i]) echo(str("belt ", b[0], " (", ["C-303", "C-302", "C-301"][b[1]], "): ",
                         round(belt_length(b[2]) * 10) / 10, " mm on its route, ", belt_made(i),
                         "; its bands ", round((b[3][0][2] - belt_z(b)) * 100) / 100, " and ",
                         round((b[3][1][2] - belt_z(b)) * 100) / 100, " mm off its plane"));

// Every id this file draws, which ../tour.rs composes the section viewer's
// legend from: the groups' parts by their own views' names, this file's own by
// robot_assembly.view.json's.
echo(parts = PARTS);

// What robot-clash.rs reads (THE POSE): the pose; each group's parts that another group draws; the body
// each part moves with; and each group's frame on each body it has parts on, which carries the group's own
// clash exceptions into this frame. The tool interface and the gripper have parts on one body alone.
echo(pose = pose, joints = JOINTS);
echo(skips = [for (s = SUBS) [s[0], s[2]]]);
echo(belts_on = BELT_ON);
echo(bodies = concat([for (s = SUBS) for (id = s[1]) if (!in_list(id, s[2])) [str(s[0], "-", id), part_body(s[0], id)]],
                     [for (id = concat(STOCK_PARTS, BELT_PARTS)) [id, own_body(id)]]));
echo(frames = [["base", "ground", base_m()], ["base", "j1", pose_m("j1") * base_m()],
               ["pivot", "j1", pose_m("j1") * pivot_m()],
               ["armbody", "j1", pose_m("j1") * cap_m()], ["armbody", "j2", pose_m("j2") * arm_m()],
               ["endarm", "j2", pose_m("j2") * end_arm_m()], ["endarm", "j3", pose_m("j3") * end_arm_m()],
               ["exgear", "j2", pose_m("j2") * exgear_m()], ["harness", "j2", pose_m("j2") * harness_m()],
               ["diff", "j3", pose_m("j3") * diff_m()]]);

// The values the section viewer quotes (robot_assembly.view.json).
echo(l1_built = L1_BUILT);
echo(arm_rise = ARM_RISE);
echo(j4_pose = J4_POSE);
echo(l2_tube_len = L2_TUBE_LEN);
echo(l2_tube_y0 = L2_TUBE_Y0);
echo(l2_tube_y1 = L2_TUBE_Y0 + L2_TUBE_LEN);
echo(l3_tube_len = L3_TUBE_LEN);
echo(l3_tube_y0 = L3_TUBE_Y0);
echo(l3_tube_y1 = L3_TUBE_Y1);
echo(l3_lap = L3_LAP);
echo(l3_far_lap = L3_FAR_LAP);
echo(l3_gap = L3_GAP);
echo(ti_head_proud = ti_head_proud(diff_strake_face_r()));   // the pinch bolts' heads off their lobes
function belt_len(i) = round(belt_length(BELTS[i][2]) * 10) / 10;
echo(belt_j3_lower_len = belt_len(0));
echo(belt_j3_upper_len = belt_len(1));
echo(belt_stage1_upper_len = belt_len(2));
echo(belt_stage1_lower_len = belt_len(3));
echo(belt_stage2_lower_len = belt_len(4));
echo(belt_stage2_upper_len = belt_len(5));
echo(belt_j3_lower_cut = belt_cut(0));
echo(belt_j3_upper_cut = belt_cut(1));
echo(belt_stage1_upper_cut = belt_cut(2));
echo(belt_stage1_lower_cut = belt_cut(3));
echo(belt_stage2_lower_cut = belt_cut(4));
echo(belt_stage2_upper_cut = belt_cut(5));
// The J3 belts' links (THE LACED LINKS), mm.
function r1(x) = round(x * 10) / 10;
echo(link_fold = r1(link_fold()));                         // the belt one eye takes up
echo(link_proud = r1(link_proud()));                       // the eye off the belt's back
echo(c303_link_len = [r1(link_len(LINK_GAP[0])), r1(link_len(LINK_GAP[2]))]);   // both eyes and the gap, least and most
echo(c303_run = [r1(J3_RUN[0]), r1(J3_RUN[1])]);           // the clear run along the arm, y
echo(c303_link_c = r1(J3_LINK_C));                         // the link's centre at J3's mid-travel, y
echo(c303_link_from_j3 = r1(J3_STN.y - J3_LINK_C));        // the same, short of the J3 axis
echo(c303_link_env = [r1(J3_LINK_ENV[0]), r1(J3_LINK_ENV[1])]);   // its reach over J3's travel at the most gap
echo(c303_link_margin = r1(min(J3_LINK_ENV[0] - J3_RUN[0], J3_RUN[1] - J3_LINK_ENV[1])));
echo(c303_link_to_pcb_brackets = r1(J3_TO_PCB_BRACKETS));  // across the arm, the link's binding to the brackets
echo(c303_link_to_fan_screws = r1(J3_TO_FAN_SCREWS));      // across the arm, the link's binding to the screw heads
echo(c303_to_board = r1(J3_TO_BOARD));                     // the J3 belts' top edge to the board's back
// C-302's loops (THE WELDED LOOPS), mm: where each fits off the nominal span, upper and lower, and the
// slack each has with the jacks fully in.
function r2(x) = round(x * 100) / 100;
echo(c302_fit = [for (i = C302) r2(c302_fit(i))]);
echo(c302_route_per_span = [for (i = C302) r2(c302_route(i, 1) - c302_route(i, 0))]);
echo(c302_slack_jacks_in = [for (i = C302) r1(belt_cut(i) - c302_route(i, -spacer_collar_travel()))]);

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

assert(abs(L3_GAP - diff_l3_allow() - 36.000) < 0.001,
       "the L3 gap is C-505's stop-to-stop figure and its allowance; if it moved, a cut length moved with it");
// WRIST_C must lie on the J4 axis, at the J4 station. A frame edit that put it
// on the J5 station instead would turn the differential about a line 39.500 mm
// further out, stand its J4 axis 347.000 mm from J3 against specs/003's
// 307.500, and reopen the span DC-11(h) closed.
// The board stack's frame is the L2 tube's: its axis on the tube's, up the
// arm, its z = 0 on the Arm Body's box face.
assert(norm(apply(harness_m(), [0, 0, 0]) - [0, J2_STN.y + tube_collar_box_face(), L2_TUBE_Z]) < 1e-6
       && norm(apply(harness_m(), [0, 0, 1]) - apply(harness_m(), [0, 0, 0]) - [0, 1, 0]) < 1e-9,
       "the board stack's frame has left the L2 tube's axis");
assert(WRIST_C.x == J4_STN.x && WRIST_C.y == J4_STN.y && WRIST_C.z == J5_STN.z,
       "the J4/J5 crossing sits on the J4 axis at the J4 station, dropped to the J5 station's z");
// The landing is fixed by Body A's spigot being the L3 tube's far end, so the
// two have to stay coaxial: the revised hub's spigot is lowered onto Body A's,
// the reference's stands L3_DROP above it (420-001 § THE L3 AXIS), and the tube
// runs on both.
assert(abs(ARM_AXIS.z - apply(end_arm_m(), [0, 0, l3_body_a_axis_z()]).z) < 1e-6 && abs(ARM_AXIS.x) < 0.001,
       "Body A's spigot is off the axis the End Arm Hub's is lowered onto (420-001 § THE L3 AXIS)");
// And the spigot must point back down the arm and stand inside the tube: its
// tip is the near face along y, and the tube's far face has to reach over it
// rather than stop short. A lap that went to zero would mean the joint had come
// apart again, which is the state DC-11(h) was opened in.
assert(ARM_TIP_Y < WRIST_C.y && L3_FAR_LAP > 0,
       "C-505 must lap Body A's spigot, which must face the elbow");
// The tube's far end laps the spigot by the length Body A states, so the
// collar clamped on its end stands where Body A draws it.
assert(abs(L3_FAR_LAP - diff_l3_lap()) < 1e-6,
       str("C-505 laps Body A's spigot ", L3_FAR_LAP, ", not the ", diff_l3_lap(), " its collar is placed for"));
// Body A's envelope is the forearm skin (specs/004 § Differential interface).
// Its extent is the part's own statement, which render.rs --verify holds to the
// render, so this bounds the part as built in either configuration.
assert(box_inside(BODY_A_W, ENV_L3_SKIN),
       "Diff Body A is outside the forearm skin");
// The End Arm Hub's L3 clamp hangs its bolts' heads under the hub, its lowest
// point.
assert(!l3_clamp_drawn() || l3_clamp_low_z() + END_ARM_Z >= ENV_L3_SKIN[0].z,
       "the L3 clamp's bolt heads hang below the forearm skin");
// The L3 Body A Collar stands its lugs below the tube and its ears above it; both must stay inside the
// skin's height.
L3_FAR_COLLAR_Z = [for (p = l3_clamp_drawn() ? diff_l3_collar_ends() : []) wrist_pt(p).z];
assert(len(L3_FAR_COLLAR_Z) == 0 || (min(L3_FAR_COLLAR_Z) >= ENV_L3_SKIN[0].z && max(L3_FAR_COLLAR_Z) <= ENV_L3_SKIN[1].z),
       str("the L3 Body A Collar reaches z ", L3_FAR_COLLAR_Z, ", outside the forearm skin"));
echo(l3_far_collar_z = L3_FAR_COLLAR_Z, skin_z = [ENV_L3_SKIN[0].z, ENV_L3_SKIN[1].z]);
