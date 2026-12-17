// 700-Differential assembly — placement model (DC-2).
// Places the nine printed parts and their bought hardware in their assembled
// positions, so the stack can be reviewed by looking at it and so the
// kinematic quantities below can be computed from the built geometry rather
// than asserted about it.
//
// FRAME. Diff Body A at the origin, its End Arm Hub mating face on z = 0 and
// the J4 pivot axis along +Z. Everything else is placed against that, and
// everything but Body A pivots with J4_ANG.
//
// WHAT PLACES WHAT. Every position below is solved from a feature one of the
// parts already carries; none is a free offset chosen to make the picture look
// right. There are three independent chains and they close on each other,
// which is the check that the frame is correct:
//
//   1. The shaft in Body A. Diff Body A's three seats over-determine where the
//      Diff Gear Shaft sits and agree exactly. The shaft's rear 6703 face
//      (shaft z 44.040) lands on the Ø20 waist shoulder at A z 5.000; its
//      Ø27 collar (shaft 28.040) lands 4 mm above the spacer step, at A z 21.000,
//      so the 6705 is trapped between two measured shoulders; and its pulley
//      band falls on A z 7.000..15.000, centred on z = 11, which is the belt
//      slot's own centre. All three want SHAFT_Z0 = 49.040 and nothing else.
//
//   2. The gears. All three bevels are one crown (diff_bevel.scad) and each
//      part states where that crown's apex sits on its own axis. A bevel set
//      meshes when, and only when, the apexes coincide, so C is the shaft's
//      apex carried into this frame, and the Split Gear and the Diff Gear
//      Axle are placed by putting their apexes on the same point. Nothing
//      about the gears is positioned by a diameter or a face.
//
//   3. Body B on the shaft. Diff Body B's two 6703s sit 22.4 mm apart between
//      their shoulders and the shaft's front Ø17 journal is 22.5 mm long, so
//      the tunnel's position on the shaft is pinned to a tenth. Placing Body B
//      by its own axis crossing instead — which is what this file does, since
//      that crossing IS the differential centre — puts the two within 0.22 mm
//      of each other. Body B's mating rim then stands 0.53 mm off Diff Body A's
//      Ø60 plate, which is the running clearance between a rotating encoder rim
//      and the static end-stop track it turns over.
//
// The Split Gear's two halves take NO relative transform. 710-001 and 710-002
// are one gear sawn on a 45-degree cone and both are authored in the assembled
// frame: they state the same apex, their crowns meet on the parting cone at
// z 18.500, 710-002's Ø27 wall runs inside 710-001's Ø28 cavity, and 710-002's
// bottom face lands on 710-001's Ø23 seat floor at z 4.000. They are placed by
// the same transform, called twice. A previous revision of this file flipped
// one of them, which cannot be right: mirrored about the shared apex the two
// crowns do not overlap at all.
//
// Measured rather than argued: intersected as they sit here the two halves
// return open shells enclosing exactly 0.000 mm3 apiece (scadmesh segment),
// bounded by that seating face and by BEVEL_SPLIT_ROOT at (14.903, 21.903) —
// both construction points, not accidents. They touch on their shared faces and
// interfere nowhere. The one thing that did NOT line up between them is the
// brad holes 008.6 steps 7-9 drive to lock the halves: 710-001's ran
// z 11.534..12.943 and 710-002's z 12.089..13.456, a 0.5 mm disagreement in
// two references that the faces above leave no freedom to absorb. Since the
// parts are right and only the hole is wrong, the hole is what moves: the
// revised config drills both halves on 710-002's axis, and the previous config
// keeps each reference's own value so the DC-2 comparison still measures the
// reference. Which axis, and why that one, is set out at BRAD_Z in
// diff_params.scad.
//
// CLOCKING. diff_bevel.scad centres a tooth on its own +x, so the three gears
// would arrive with their teeth in phase and their tips buried in each other.
// A 1:1 bevel pair meshes tooth-in-slot, so the Split Gear keeps a tooth on
// each mesh ray and both side bevels are turned half a pitch off it. The two
// rays are 180 degrees apart on the Split Gear, which is ten of its twenty
// pitches, so one clocking serves both. Only the shaft needs a measurement
// here: its crown was exported at a phase of its own, which 720-001 records
// and diff_bevel.scad states.
//
// WHAT IS NOT MODELLED, AND WHY NOT. The belts. They leave through Body A's
// arm slot and their path is set by the upper arm, which is outside this model
// set; the slot is geometry and is in 730-001. Everything else in 007.6 now
// has a placement. The needle thrust stack was open under DC-11 because this
// file went looking for a BORE: it is Ø19 over the Ø8 tube, and no bore in the
// Split Gear takes it -- but a needle thrust bearing is not radially located.
// It is a washer stack between two FACES, and the faces are 710-001's base
// annulus and the keeper, on the 10.423 mm of Ø8 tube that stands proud of that
// base. What hid it was this file butting the keeper straight onto the base,
// which left the 4.000 mm it occupies reading as no gap at all.
// The #680-001 brads are not drawn. Under the previous config the two halves'
// holes are 0.5 mm apart, no position for a brad is supported by both parts,
// and drawing one at a position neither part states would hide the finding.
// Under the revised config there are no brads: the split lock's four set
// screws take their place (diff_params.scad, SPLIT LOCK).
//
// FASTENERS ("revised", the fastened-joints job). Each joint's screws, nuts
// and inserts are drawn in their sub-component's group, so the clash check
// covers them: the split lock's and the strake pinches' in the Output group,
// #720-004's lock screw in Input B, the rod pins' in Input A, the Diff Keeper
// collar's in the Output group with the keeper, and
// the angle shroud's (#824) hold-down screws, the L3 tube's two through-bolts
// and the Diff Cover's (#730-004) four in the Body group, with Body A and
// Body B, which hold them.
//
// FOUR STACK-UPS THE PLACEMENT EXPOSES. "previous" states each one rather than
// absorbing it, because those parts are measured recreations and moving one to
// hide a gap would put it somewhere no measurement supports. "revised" designs
// all four out:
//
//   - In "previous", the Diff Gear Axle's Ø9 boss reaches 1.34 mm into the
//     shaft's front MR128 seat, where the bearing already is. Something is
//     1.3 mm out between the gear mesh and that seat, and the gear mesh is the
//     datum that cannot move. "revised" designs it out: the boss is the
//     spacer that stops the axle on that MR128's inner race, so the shaft's
//     front journal and Body B's front seat come in by 720-001's front_drop()
//     until the bearing's face is the boss's tip, asserted below.
//   - Diff Body B overlaps the toes of all three bevel crowns that turn
//     against it: its -X end flank with the axle's, its +X end wall with the
//     shaft's, and its chimney cone with the Split Gear Bottom's. None of the
//     three can be removed by moving Body B, since C must lie on both of its
//     axes. "revised" reshapes Body B instead, keeping the RUN clearance off
//     each crown's swept teeth. 730-002's TOE CLEARANCE owns the figures and
//     the construction, and render.rs --verify's keepout-730-002 checks it over
//     a whole turn of the gears.
//
// CLASH. The whole assembly is checked by assembly-clash.rs against
// diff_assembly.clash.json, in the configuration the out/asm/ cache was built
// in (revised). A bearing there is three parts, <name>_inner, _outer and
// _shield (BEARINGS, below), which `part` draws one at a time and PARTS does
// not list; their rings end where diff_params.scad's race model says. The
// manifest's exceptions each state why a feature is accepted as drawn. The
// manifest holds no pose (its format has no field for one), so J4's are run as
// overrides, each pose its own mesh directory: J4_ANG at 0, +-45, +-90 and
// +-108.3, the joint's travel, e.g.
//   ./assembly-clash.rs 700-Differential/diff_assembly.clash.json --set J4_ANG=-108.3
// J4 turns everything but Body A and what is fixed to it (the L3 tube's end and
// its bolts, the angle shroud #824 and its screws), so these poses are the
// ones that move the carrier past the static parts.
//
// Kinematic conformance (specs/003 § Link lengths, 004). In a bevel
// differential the J4 and J5 axes *intersect* — at the differential centre C —
// which is why the measured DH set carries a ~ 0 on both wrist rows. The wrist
// has no axis-to-axis distance, so L4 is the along-arm separation of the J4 and
// J5 stations in the CAD kinematic chain: 39.50 mm, specified in specs/003,
// which closed DC-6 on 2026-09-13. Nothing here is driven to it.
//
// Two readings taken here are withdrawn and are not to be revived as L4. Diff
// Body A's arm centreline at ITS z = 11.000, whose distance below C this file
// once called L4 (2026-09-05): that arm is the L3 spigot — the far end of the
// forearm tube, which ../robot_assembly.scad places it as — so C_OVER_ARM is
// the offset ACROSS the arm from that tube's axis to the wrist centre, while L4
// is a separation ALONG the arm. The two are perpendicular and no edit turns one
// into the other. And HDI-007010's measured DH J4 row d = 39.30 mm,
// which stood as independent corroboration until 2026-09-13: J2, J3 and J4 are
// parallel pitch axes, so d on the rows that follow them is a fit parameter
// rather than a measured offset, and its closeness to 39.50 mm is coincidence.
// C_OVER_ARM below still measures a real and stable relation inside Body A and
// is kept as a tripwire on C's height, but it is NOT L4 and must not be echoed
// or asserted as one.
//
// Everything else about the arm still holds as a measurement of Body A: the
// 20 x 20 R4 section spans z 1..21, the 6 x 6 belt slot z 8..14, and the shell
// is mirror-symmetric about that plane over z in [2,20].
//
// This file previously split L4 as a differential contribution plus an End Arm
// Hub standoff, measured from Body A's z = 0 as a mating face. That was wrong,
// and the correction is worth recording because the arithmetic looked sound.
// The End Arm Hub (400-EndArm/420-001_EndArmHub.stl, CAD HDI-500-001) is at
// the ELBOW, not the wrist: the L3 tube puts it a whole L3 away from the
// differential (950-Tooling/SpanGauge_L3 sets that span in x, SpanGauge_L2
// L2's in y), and 004's own End Arm Hub paragraph says the same in words. There is no face where the two parts meet,
// so there was never a split to make there. The 29.000 mm the hub does carry
// on its own axis — tube socket axis at z = -25.000 up to its top face at
// z = +4.000 — is what the superseded table credited to it as "28.5 mm", and
// that is an L3-end number, not an L4 one.
//
// COST OF A LOOK, and why it is not the obvious answer. Rebuilding all nine
// parts from source costs about 36 s per compile, most of it the two housings
// and the four bevel crowns, so `geometry` can import meshes instead. Which
// meshes matters more than whether:
//
//   from source                              36 s, 1204 tree elements
//   importing out/, as render.rs --verify writes  84 s,  111 tree elements
//   importing out/asm/, the same as binary    2 s,  111 tree elements
//
// The middle row is the trap, and it is the format rather than the meshes:
// render.rs --verify writes ASCII STL and OpenSCAD's ASCII parser costs 21.4 s on
// 730-002's 8.3 MB alone, against 0.4 s for the same 43374 facets as a 2.2 MB
// binary. Importing is what makes the model cheap to ORBIT — the tree falls by
// a factor of eleven either way — and binary is what makes it cheap to OPEN.
//
// So this file reads out/asm/, which render.rs --meshes writes as binary and
// which is nobody's measurement; render.rs --verify's own out/ is left exactly as
// it is, because those meshes are the DC-2 gate. Both are build output and
// neither is tracked (see .gitignore). If the view comes up empty, run
//   ./render.rs 700-Differential --meshes         # or: ./render.rs 700-Differential --meshes --config previous
// Set geometry = "scad" to build from source instead, which is what the .scad
// files being the record means, and what a `-D config=` switch needs: an
// imported mesh was fixed at whatever configuration rendered it, so a cache
// built as "previous" keeps showing "previous" parts however this file's own
// config reads. That is why the cache takes the configuration as an argument.

include <diff_bevel.scad>
include <diff_hardware.scad>

// The parts are pulled in with `use`, so only their modules are imported and
// their own top-level render calls do not fire. An OpenSCAD `-D config=...`
// override still reaches those modules' scopes, so selecting a configuration
// on the command line switches the parts here too, not just this file.
use <710-001_SplitGearTop.scad>
use <710-002_SplitGearBottom.scad>
use <710-003_DiffKeeper.scad>
use <710-004_RotateCodeDisk.scad>
use <720-001_DiffGearShaft.scad>
use <720-002_DiffGearAxle.scad>
use <720-003_DiffEndPulley.scad>
use <720-004_DiffShaftPulley.scad>
use <730-001_DiffBodyA.scad>
use <730-002_DiffBodyB.scad>
use <720-008_DiffShaftCap.scad>
use <730-004_DiffCover.scad>
use <../800-Harness/824_PhotointerrupterShroudAngle.scad>

/* [Assembly] */
// Where the printed parts' geometry comes from — see COST OF A LOOK above.
geometry = "stl";   // [stl, scad]
// J4 pivot: turns Diff Body B and everything it carries about the J4 axis.
// The side bevels turn with it, so the teeth stay meshed at any angle.
J4_ANG = 0;         // [-90:1:90]
// Draw the bearings and the CF rod.
show_hardware = true;
// Draw only where two parts overlap as they sit, e.g. ["730-001", "720-004"].
// Any two ids from PARTS, for a look at one pair; the clash check measures every
// pair (see CLASH in the header). [] draws the assembly.
interference = [];
// "all", or one id from PARTS: that part alone, in its assembled place. The
// section viewer exports the assembly one id at a time through it.
part = "all";

/* [Hidden] */

// ---------------------------------------------------------------------------
// The frame. Two numbers, and everything else is read from a part.
// ---------------------------------------------------------------------------

// A-frame z of the Diff Gear Shaft's own z = 0, solved from Diff Body A's
// three seats — see WHAT PLACES WHAT (1) in the header.
SHAFT_Z0 = 49.040;

// The differential centre: the shaft's bevel apex, carried into this frame.
// The J5 axis crosses the J4 axis here and all three crowns share it.
C = [0, 0, SHAFT_Z0 - BEVEL_APEX_SHAFT];

// C, for a parent composition. `use` imports modules and functions but not
// variables, and C is the only point of this frame a parent needs: it is the
// one point both wrist axes pass through, so placing it places the assembly.
function diff_centre() = C;

// Diff Body B's axis crossing, in Body B's own frame. This point goes on C.
BODY_B_C = [BODY_B_COL_XY[0], BODY_B_J4_YZ[0], BODY_B_J4_YZ[1]];

// Tooth-in-slot clocking — see CLOCKING in the header. The Split Gear needs
// none: diff_bevel centres a tooth on its own +x and yrot(-90) sends that onto
// the mesh ray, so the half pitch is turned into the two side bevels instead.
SHAFT_CLOCK = BEVEL_PHASE_SHAFT - BEVEL_PITCH_ANG / 2;
AXLE_CLOCK  = BEVEL_PITCH_ANG / 2;

// ---------------------------------------------------------------------------
// Seats, as the parts state them. These position bought hardware only, so they
// are stated here with the part and the feature named rather than hoisted into
// a shared file: if one ever drifts, a stand-in bearing sits visibly proud of
// its seat, which is a failure that shows up by looking. The kinematic numbers
// — the apexes, the phase, Body B's axes — are the ones that must not drift,
// and those are read from diff_bevel.scad and diff_params.scad above.
// ---------------------------------------------------------------------------
SEAT_A_6703  =  1.000;   // 730-001 Ø23 seat, against the Ø20 waist at z 5
SEAT_A_6705  = 17.000;   // 730-001 Ø32 seat, against the spacer shoulder at z 17
SEAT_B_FRONT = BODY_B_FRONT_SEAT + front_drop();   // 730-002 Ø23 seat, against its step at x 13.8 + front_drop()
SEAT_B_REAR  = BODY_B_REAR_SEAT;   // 730-002 Ø23 seat, against its step
SEAT_B_COL   = BODY_B_COL_SEAT;    // 730-002 Ø17 column journal, off the R2
SEAT_SHAFT_F = SHAFT_Z0 - front_seat_floor();   // 720-001 front Ø12 seat floor, 3.0 deep from Z0
SEAT_SHAFT_R = -1.400;   // 720-001 rear Ø12 seat, 2.7 deep from Z1
SEAT_SG_TOP  = -0.500;   // 710-001 Ø12 MR128 seat, against its step at z 3
SEAT_SG_BOT  = 13.500;   // 710-002 Ø12 MR128 seat, z 13.5..17.0 — a 3.5 fit
// 710-001 Ø23 pocket, centred between its floor at z 4, where 710-002 bottoms,
// and 710-002's stub top — see SPLIT 6703 below.
SEAT_SG_6703 = (4.000 + stub_top() - BRG_6703[2]) / 2;

// The brads' two ends, both radii on the Split Gear's own axis: a brad is
// driven until it bottoms in 710-002's blind hole and trimmed flush with
// 710-001's cage. The 5.500 mm between them is what 008.6 step 9 calls
// "~6 mm deep". Its height is BRAD_Z, which is shared and lives in
// diff_params.scad because both halves have to drill to it.
BRAD_TIP_R   = 12.000;   // 710-002's drilled floor (its BRAD_FLOOR)
BRAD_HEAD_R  = 17.500;   // 710-001's Ø35 cage tube, where the brad is cut off

// 710-004 on 710-001's collar, whose face is CODE_DISK_FACE (diff_params.scad).
// In "previous" the hub's end bears there, the plate 3.0 below; in "revised"
// the plate does, the disk turned over about y so the hub and its tabs run
// toward the base over the strake pinch screws (710-004's MOUNTING).
module code_disk_frame()
    if (config == "previous") up(CODE_DISK_FACE - 3.000) children();
    else up(CODE_DISK_FACE) yrot(180) children();
// SPLIT_BASE_Z, 710-001's base face, is in diff_params.scad (CODE DISK).
// 720-003's base in its reference frame, end_pulley_z0(), is undone when its
// mesh is imported.

// The rod runs from the Diff Gear Axle's outer face down through the shaft,
// its end flush with the axle's flat back: in "previous" 008.6 epoxies it there;
// in "revised" pins hold it there (diff_params.scad, ROD PINS).
// The End Pulley, PULLEY_FROM_TIP up from the rod's other end, then lands
// below Body A's mating face, clear of the arm's belt slot, which is a result
// to check against 008.6 rather than one to trust.
ROD_TOP = C.z + BEVEL_APEX_AXLE + ROD_END_L;
ROD_BOT = ROD_TOP - CF_ROD_LEN;

// ---------------------------------------------------------------------------
// What a parent composition reads out of this frame. `use` imports modules and
// functions but not variables, so anything a parent needs is a function here
// rather than a number it would have to keep in step by hand.
//
// Three features carry the wrist's placement, and ../robot_assembly.scad places
// the whole arm by them. Diff Body A is the part that does NOT pivot with J4,
// so it is the part the forearm reaches; its -x end is the 20 x 20 R4 spigot
// the L3 tube slides over, and its axis is the tube's. The Diff End Pulley is
// where a belt from the elbow lands, so which way it faces says which side the
// belts run on.
//
// Each part states its own extent for the configuration in force. Body A takes
// no transform here, so its extent is its placed one; the End Pulley's is
// stated in its reference frame, end_pulley_z0() above its module's base, and is
// then placed off the rod's far end, so only this file can say where it ends up.
// ---------------------------------------------------------------------------
// In "revised" Body A's extent takes in its lower plate (#730-006), which stands below it.
function diff_body_a_box() = let(a = body_a_box(), p = body_a_lower_plate_box())
    config == "previous" ? a : [[for (i = [0 : 2]) min(a[0][i], p[0][i])], [for (i = [0 : 2]) max(a[1][i], p[1][i])]];

function diff_end_pulley_box() =
    let (dz = ROD_BOT + PULLEY_FROM_TIP - end_pulley_z0(),
         b  = end_pulley_box_ref())
    [b[0] + [0, 0, dz], b[1] + [0, 0, dz]];

// The spigot's axis, on Body A's shell symmetry plane at ARM_Z.
function diff_arm_axis() = [0, 0, ARM_Z];

// The angle shroud's (#824) frame: its z = 0 on Body A's top face, its pegs in
// Body A's pins (730-001's angle_shroud_at()).
module in_angle_shroud() translate(angle_shroud_at()) children();

// The Diff Cover's (#730-004) frame: C, its axes this frame's at J4 = 0. It turns
// with Body B, which it is screwed to.
module in_cover() translate(C) children();

// The L3 tube's end on the spigot, at 730-001's l3_tube_end_x(): a stand-in stub, drawn as the other
// assemblies draw their tube ends, for the view and the clash check (part = "l3_tube_end").
// ../robot_assembly.scad draws the whole tube, so PARTS does not list the stub and diff_assembly() draws
// it under "all" only when this file is opened on its own.
L3_END = [L3_TUBE_OD, L3_TUBE_ID, 30.000];   // C-505: OD, ID, the stub drawn
module l3_tube_end() color("#202020")
    translate([l3_tube_end_x() - L3_END[2], 0, ARM_Z]) yrot(90) linear_extrude(L3_END[2], convexity = 4) difference() {
        offset(r = 1) offset(delta = -1) square(L3_END[0], center = true);
        offset(r = 0.5) offset(delta = -0.5) square(L3_END[1], center = true);
    }
// L3's lap on the spigot, for a parent that places the tube by its own length.
function diff_l3_lap() = l3_lap();
// What C-505 is cut short of stop to stop (730-001's L3_ALLOW), for a parent that states its length.
function diff_l3_allow() = l3_allow();
// How far the L3 Body A Collar's adjusters move Body A either way about the nominal span ("revised"; none
// in "previous", whose span is fixed).
function diff_l3_travel() = config == "previous" ? 0 : L3C_TRAVEL;
// The L3 Body A Collar's extent in z ("revised"), its flange's foot and its ears' top, for a parent's skin
// check, as [x, 0, z] points on its flange.
function diff_l3_collar_ends() = [for (z = body_a_l3_collar_z()) [l3_tube_end_x(), 0, z]];

// The ids `part` selects, for a parent's own section viewer: a -D override of
// `part` reaches this file too, so diff_assembly() then draws that one id.
function diff_parts() = PARTS;
// One id, for a parent that draws the parts one at a time.
module diff_draw(p) draw(p);

// The two inputs' belt bands on the J4 axis, for ../robot_assembly.scad's
// belts, each [teeth, band's centre z]: the End Pulley's (#720-003) on the
// rod, then the Shaft Pulley's (#720-004) ring on the shaft.
function diff_belts() = let(e = end_pulley_belt_z()) [
    [PULLEY_TEETH, ROD_BOT + PULLEY_FROM_TIP - end_pulley_z0() + (e[0] + e[1]) / 2],
    [PULLEY_TEETH, SHAFT_Z0 - (SHAFT_RING_Z[0] + SHAFT_RING_Z[1]) / 2]];

// The tool seat, for a parent that mounts the Tool Interface Body (#900-001) on
// the Split Gear: the Top's base face, SPLIT_BASE_Z, which the body stands on
// (diff_params.scad), its +z out along J5 away from C, and its angles the
// Top's own turned over, so the Top's strakes, which key the body (004.1 row
// 24), stand on diff_tool_keys().
module diff_tool_seat() j4() in_split() up(SPLIT_BASE_Z) yrot(180) children();
function diff_tool_keys() = [for (a = STRAKE_ANG) (540 - a) % 360];
// The strakes' outer faces, from the seat's axis, which the body's pinch bolts bear on.
function diff_strake_face_r() = strake_face_r();

// ---------------------------------------------------------------------------
// Frames. Each turns a part's own coordinates into this one, so every
// placement below reads as the number the part states and nothing else.
// ---------------------------------------------------------------------------

// The carrier: everything that pivots about J4. Body A alone stays put. A
// parent composition poses it through $j4_ang, since `use` keeps this file's
// own J4_ANG.
function j4_ang() = is_undef($j4_ang) ? J4_ANG : $j4_ang;
module j4() { zrot(j4_ang()) children(); }

// Diff Body B's frame. Its +X — the tunnel, toward the mating rim — runs down
// this frame's -Z, and its column runs out along +X.
module in_body_b() {
    translate(C) yrot(90) translate(-BODY_B_C) children();
}

// The Split Gear's frame: local +z points at C, so the part hangs off the
// column at +X and its apex lands on the differential centre.
module in_split() {
    translate(C) yrot(-90) down(BEVEL_APEX_SPLIT) children();
}

// The Diff Gear Shaft's frame: local +z runs down this frame's -Z, which is
// what puts the rear journal in Body A and the crown up at C.
module in_shaft() {
    zrot(SHAFT_CLOCK) up(SHAFT_Z0) xrot(180) children();
}

// The Diff Gear Axle's frame: the opposite side bevel, apex on the same point.
module in_axle() {
    zrot(AXLE_CLOCK) translate(C) xrot(180) down(BEVEL_APEX_AXLE) children();
}

// ---------------------------------------------------------------------------
// The printed parts, from whichever source `geometry` selects.
//
// Three meshes are not in their module's frame. render.rs --verify exports each
// file's own top-level call and three of those carry a placement: 720-001 is
// exported in the reference's Y-up orientation, 720-003 in the reference's
// z, end_pulley_z0() above its module's base, and 720-004 based at z = 0 for
// printing, SHAFT_RING_Z[0] below its module's frame. Undoing each here is what lets
// every placement above be written once and mean the same thing either way.
// ---------------------------------------------------------------------------
module part(id) {
    if (geometry == "stl") {
        if (id == "720-001")
            xrot(90) import("out/asm/720-001.stl", convexity = 10);
        else if (id == "720-003")
            down(end_pulley_z0()) import("out/asm/720-003.stl", convexity = 10);
        else if (id == "720-004")
            up(SHAFT_RING_Z[0]) import("out/asm/720-004.stl", convexity = 10);
        else if (id == "824")    // 800-Harness's cache: render.rs 800-Harness --meshes
            import("../800-Harness/out/asm/824.stl", convexity = 10);
        else
            import(str("out/asm/", id, ".stl"), convexity = 10);
    }
    else if (id == "710-001") split_gear_top();
    else if (id == "710-002") split_gear_bottom();
    else if (id == "710-003") diff_keeper();
    else if (id == "710-004") rotate_code_disk();
    else if (id == "720-001") diff_gear_shaft();
    else if (id == "720-002") diff_gear_axle();
    else if (id == "720-003") diff_end_pulley();
    else if (id == "720-004") diff_shaft_pulley();
    else if (id == "730-001") diff_body_a();
    else if (id == "730-006") diff_body_a_lower_plate();
    else if (id == "730-007") l3_body_a_collar();
    else if (id == "730-002") diff_body_b();
    else if (id == "720-008") diff_shaft_cap();
    else if (id == "824") shroud_angle();
    else if (id == "730-004-A") diff_cover_part();
    else if (id == "730-004-B") let($half = "B") diff_cover_part();
    else if (id == "730-005") reader_cap();
    else assert(false, str("no such part: ", id));
}

// ---------------------------------------------------------------------------
// Placement. Colour is by role — housings, gears, encoder, hardware — so that
// what meshes with what is legible in a preview.
// ---------------------------------------------------------------------------

BODY_C   = [0.72, 0.74, 0.78];
GEAR_C   = [0.83, 0.68, 0.42];
ENC_C    = [0.30, 0.32, 0.36];
STEEL_C  = [0.55, 0.60, 0.66];
CARBON_C = [0.16, 0.16, 0.18];

// Every id draw() takes, printed parts first. One id is one export for the
// section viewer (diff_assembly.view.json), so a bought set that goes in as a
// unit — a seat's bearings, the thrust stack, a set of screws — is one id.
PARTS = concat(
    ["730-001"], config == "previous" ? [] : ["730-006", "730-007"],
    ["730-002", "720-001", "720-004", "720-002", "720-003",
     "710-001", "710-002", "710-004", "710-003"],
    config == "previous" ? [] : ["720-008"],
    ["cf_rod", "brg_body_a", "brg_tunnel", "brg_column", "brg_shaft", "brg_split",
     "brg_split_tube", "thrust_stack", "strakes"],
    config == "previous" ? [] : ["split_lock_screws", "strake_pinch_screws", "keeper_screw",
                                 "shaft_pulley_screw", "pulley_pin_screws", "axle_pin_screws"],
    // J4's angle shroud on Body A, and in "revised" its hold-down screws.
    ["824"], config == "previous" ? [] : ["angle_shroud_screws"],
    // The L3 Body A Collar's hardware: its clamp screws and nuts, and its four adjusters and their nuts ("revised").
    config == "previous" ? [] : ["l3_collar_fasteners"],
    // The Diff Cover's two halves on Body B, the Reader Cap on half B, and their screws ("revised").
    config == "previous" ? [] : ["730-004-A", "730-004-B", "730-005", "diff_cover_screws"]);

// The assembly is a module rather than a run of top-level calls so that a
// parent composition can place it: ../robot_assembly.scad reaches it with
// `use` and positions it by diff_centre(). Called at the end of this file, so
// opening this file on its own is unchanged. `part` narrows it to one id, or to
// one bearing's race for the clash check (RACE_PARTS, below). `l3_tube` adds
// the L3 tube's stub under "all"; a parent that draws the tube leaves it off.
module diff_assembly(l3_tube = false) {
    for (p = PARTS) if (part == "all" || part == p) draw(p);
    for (p = RACE_PARTS) if (part == p) draw(p);
    if (part == "l3_tube_end" || (part == "all" && l3_tube)) l3_tube_end();
}

// One id, in its assembled place. Body A alone is static: it is the wrist
// frame the whole differential hangs on. Everything else is the carrier and
// turns with J4.
module draw(p) {
    if (p == "730-001" || p == "730-006") color(BODY_C) placed(p);
    // The L3 Body A Collar (#730-007), on the L3 tube's end at the nominal span.
    else if (p == "730-007") color(BODY_C) body_a_l3_place() part(p);
    // The L3 Body A Collar's hardware, at the nominal span.
    else if (p == "l3_collar_fasteners") { if (show_hardware) color(STEEL_C) body_a_l3_hardware(); }
    // J4's angle shroud, on Body A's top face with its pegs in the pins.
    else if (p == "824") color(ENC_C) in_angle_shroud() part(p);
    else if (p == "angle_shroud_screws") { if (show_hardware) color(STEEL_C) in_angle_shroud() angle_shroud_hardware(body_a_shroud_grip()); }
    else j4() {
        carried(p);
        if (show_hardware) { rod_and_stacks(p); bearings(p); }
    }
}

module carried(p) {
    // The pivoting carrier, and the J4 encoder rim it turns over Body A's
    // end-stop track.
    if (p == "730-002") color(BODY_C) in_body_b() part(p);

    // Input B: the hollow shaft, its 40T band and its bevel. In "revised"
    // the band is a spline and the 80T ring over it is the pulley.
    if (p == "720-001") color(GEAR_C) placed(p);
    if (p == "720-004" && config == "revised") color(GEAR_C) placed(p);
    // In "revised" the shaft cap, on the thread at the shaft's front end.
    if (p == "720-008") color(GEAR_C) in_shaft() up(shaft_cap_z()[0]) part(p);
    // In "revised" the Diff Cover, screwed to Body B's barrel, and the Reader Cap on its half B.
    if (p == "730-004-A" || p == "730-004-B" || p == "730-005") color(BODY_C) in_cover() part(p);

    // Input A: the CF rod, its bevel at the top and its pulley at the bottom.
    if (p == "720-002") color(GEAR_C) in_axle() part(p);
    if (p == "720-003") color(GEAR_C) placed(p);

    // Output: the split bevel on the column, both halves in one frame, the
    // Top drawn DRAW_JOINT off the Bottom — see SPLIT JOINT below.
    if (p == "710-001") color(GEAR_C) in_split() down(DRAW_JOINT) part(p);
    if (p == "710-002") color(GEAR_C) in_split() part(p);

    // J5 encoder disk, over the Split Gear body and against its stop collar.
    if (p == "710-004") color(ENC_C) in_split() code_disk_frame() part(p);

    // The keeper on the Ø8 tube: epoxied in "previous", a clamped slit collar
    // in "revised". It does NOT butt the Split Gear's base: the needle thrust
    // stack stands between the two (008.6 step 21), so its face sits a stack
    // height below SPLIT_BASE_Z.
    if (p == "710-003") color(BODY_C) in_split()
        up(SPLIT_BASE_Z - thrust_stack_h()) xrot(180) part(p);
}

// SPLIT JOINT. The halves mate, and both meshes honour it: at nominal they
// touch over the whole facing surface and interpenetrate nowhere, which is the
// coincidence DRAW_JOINT exists for — 991 contacts, every one of them in this
// one pair. The joint opens rather than shuts, and the meshes decide that:
// opening it leaves the two halves as separate closed shells, each carrying
// its own mesh's volume to the digit — 13020.518 and 6999.825 mm3, summing to
// what the pair measured before — while closing it by the same amount merges
// them into one shell that is not closed and loses 0.299 mm3 to the overlap.
// Neither part moves either way: they are bolted together, and 008.6 seats
// them face to face.

// The End Pulley's frame: its based z = 0, the bottom face, PULLEY_FROM_TIP up
// the rod from its tip.
module in_end_pulley() up(ROD_BOT + PULLEY_FROM_TIP) children();

module rod_and_stacks(p) {
    // The rod, drilled for the pins at both ends (diff_params.scad, ROD PINS).
    if (p == "cf_rod") color(CARBON_C) difference() {
        up(ROD_BOT) cf_rod();
        if (config != "previous") {
            in_axle() axle_rod_holes();
            in_end_pulley() end_pulley_rod_holes();
        }
    }

    // The fasteners, each set in its own part's frame (see FASTENERS above).
    if (p == "split_lock_screws") color(STEEL_C) in_split() split_lock_hardware();
    if (p == "strake_pinch_screws") color(STEEL_C) in_split() down(DRAW_JOINT) strake_pinch_hardware();
    if (p == "keeper_screw") color(STEEL_C) in_split()
        up(SPLIT_BASE_Z - thrust_stack_h()) xrot(180) keeper_collar_hardware();
    if (p == "shaft_pulley_screw") color(STEEL_C) in_shaft() shaft_pulley_hardware();
    if (p == "pulley_pin_screws") color(STEEL_C) in_end_pulley() end_pulley_pin_hardware();
    if (p == "axle_pin_screws") color(STEEL_C) in_axle() axle_pin_hardware();
    if (p == "diff_cover_screws") color(STEEL_C) in_cover() diff_cover_hardware();

    // The three #710-005 strakes in the Split Gear Top's slots, each against
    // its slot's end (008.6 step 11) and moving with that half: bonded in
    // "previous", pinched by an M2 set screw each in "revised".
    if (p == "strakes") color(CARBON_C) in_split() down(DRAW_JOINT)
        for (a = strake_ang())
            zrot(a - 90) translate([0, strake_rc(), strake_top()]) strake();
}

// Every stand-in bearing: its name, the set draw() takes it in, and its
// catalogue triple. A set is one id for the section viewer; a bearing's name
// is the stem of its three race parts for the clash check
// (diff_assembly.clash.json), which `part` draws and PARTS does not list.
// A set holds the bearings of one view group (diff_assembly.view.json): the
// group of the shaft or axle its inner race sits on, except where the user
// placed a bearing by name: brg_column, brg_split_tube and thrust_stack, in Output.
BEARINGS = [
    ["brg_a_6703",     "brg_body_a",     BRG_6703],    // on the shaft
    ["brg_a_6705",     "brg_body_a",     BRG_6705],    // on the shaft
    ["brg_b_front",    "brg_tunnel",     BRG_6703],    // on the shaft
    ["brg_b_rear",     "brg_tunnel",     BRG_6703],    // on the shaft
    ["brg_b_col",      "brg_column",     BRG_6703],    // on Body B's column
    ["brg_shaft_f",    "brg_shaft",      BRG_MR128],   // on the CF rod
    ["brg_shaft_r",    "brg_shaft",      BRG_MR128],   // on the CF rod
    ["brg_split_top",  "brg_split_tube", BRG_MR128],   // on Body B's Ø8 tube
    ["brg_split_bot",  "brg_split_tube", BRG_MR128],   // on Body B's Ø8 tube
    ["brg_split_6703", "brg_split",      BRG_6703],    // on 710-002's stub
    ["thrust",         "thrust_stack",   THRUST_AXK0819],   // on Body B's Ø8 tube
];
RACES = ["inner", "outer", "shield"];
RACE_PARTS = [for (b = BEARINGS, r = RACES) str(b[0], "_", r)];

// Each bearing's own frame: its bottom face on its seat.
module bearing_frame(name) {
    // J4 pivot, in Body A.
    if (name == "brg_a_6703") up(SEAT_A_6703) children();
    if (name == "brg_a_6705") up(SEAT_A_6705) children();
    // J4 pivot, in Body B's tunnel: the pair that spans the shaft's 22.5 mm
    // front journal. And J5: the column journal, in 710-002's Ø23 crown bore.
    if (name == "brg_b_front") in_body_b()
        translate([SEAT_B_FRONT, BODY_B_J4_YZ[0], BODY_B_J4_YZ[1]]) yrot(90) children();
    if (name == "brg_b_rear") in_body_b()
        translate([SEAT_B_REAR, BODY_B_J4_YZ[0], BODY_B_J4_YZ[1]]) yrot(90) children();
    if (name == "brg_b_col") in_body_b()
        translate([BODY_B_COL_XY[0], BODY_B_COL_XY[1], SEAT_B_COL]) children();
    // The rod's two bearings, in the shaft's own end seats.
    if (name == "brg_shaft_f") up(SEAT_SHAFT_F) children();
    if (name == "brg_shaft_r") up(SEAT_SHAFT_R) children();
    // The Split Gear on Body B's Ø8 thrust tube, and the 6703 between its
    // halves — see SPLIT 6703 below.
    if (name == "brg_split_top")  in_split() up(SEAT_SG_TOP) children();
    if (name == "brg_split_bot")  in_split() up(SEAT_SG_BOT) children();
    if (name == "brg_split_6703") in_split() up(SEAT_SG_6703) children();
    // The needle thrust stack, on the 10.423 mm of Ø8 tube that stands proud
    // of the Split Gear's base. It is located by the tube and carried by two
    // FACES — 710-001's base annulus, r 5.994..18.500, against the keeper — so
    // it never wanted a bore. Anchored on its own bottom face like the
    // bearings, and drawn downward from that base.
    if (name == "thrust") in_split() up(SPLIT_BASE_Z - thrust_stack_h()) children();
}

// One bearing whole, or one of its pieces.
module stand_in(b, race = "all") bearing_frame(b[0]) {
    if (b[0] == "thrust") {
        if (race == "all") thrust_stack(b[2]); else thrust_piece(race, b[2]);
    }
    else if (race == "all") bearing(b[2]);
    else bearing_race(b[2], race);
}

module bearings(p) color(STEEL_C) {
    for (b = BEARINGS) {
        if (p == b[1]) stand_in(b);
        for (r = RACES) if (p == str(b[0], "_", r)) stand_in(b, r);
    }
}

// SPLIT 6703. The 6703 between the Split Gear's halves is an ASSEMBLY bearing,
// not a running one: 710-001's Ø23 bore and 710-002's Ø17 stub are the 6703's
// two race diameters exactly, the void between them is its width plus 0.253,
// and 008.6 installs it into the Top at step 5 — BEFORE step 8 presses the
// halves together and turns one against the other to clock the teeth. It
// carries that rotation, and thereafter stands as a ground Ø17/Ø23
// concentricity bush. Its races turning together once the brads are in is the
// finished state, not a defect. Its seats locate it radially and nothing
// locates it axially, so it is drawn centred in the void, clear of both faces:
// sat on the pocket floor it would bear on that floor with both races.

// Where Body A and the input-pulley parts sit. The carrier's J4 turn is the
// caller's.
module placed(id) {
    if (id == "730-001" || id == "730-006") part(id);
    else if (id == "720-001" || id == "720-004") in_shaft() part(id);
    else if (id == "720-003") in_end_pulley() part(id);
    else assert(false, str("placed() does not place ", id));
}

if (len(interference) == 2)
    intersection() { draw(interference[0]); draw(interference[1]); }
else
    diff_assembly(l3_tube = true);

// ---------------------------------------------------------------------------
// What the placement computes.
// ---------------------------------------------------------------------------

// C's height above Diff Body A's arm centreline (see header). This was read as
// L4 until 2026-09-05; that arm is the L3 spigot, so this is an across-arm
// offset and no L4 reading. ../robot_assembly.scad measures the same span in
// the robot frame, as the L3 tube's axis over Body A's spigot axis, and reports
// the residual. Kept because it is a stable relation to hang a tripwire on.
ARM_Z       = 11.000;
C_OVER_ARM  = C.z - ARM_Z;

echo(str("C over Body A's arm centreline: ", C_OVER_ARM, " mm (C at ", C.z,
         " over ", ARM_Z, "). NOT L4 — that arm is the L3 spigot and this is ",
         "an across-arm offset. See specs/003 § Link lengths"));
echo(str("  L4 is specified at ", L4, " mm and is not read from this file; ",
         "Firmware/Defaults.make_ins still carries ", L4_SUPERSEDED, " mm"));
echo(str("differential centre C=", C, "  geometry=", geometry,
         "  J4=", j4_ang(), " deg"));
echo(config == "previous"
     ? str("Split Gear brads: NOT drawn - 710-001 drills z=", BRAD_Z_TOP,
           " and 710-002 z=", BRAD_Z, ", ", BRAD_Z - BRAD_Z_TOP,
           " mm apart on a ", BRAD_D, " mm brad")
     : str("Split Gear split lock: four M3 cone-point set screws at z=", SPLIT_LOCK_Z,
           ", seats offset ", SPLIT_LOCK_E, ", point r ", SPLIT_LOCK_TIP_R, " at first contact, drive end r ",
           split_lock_screw_end()));
// In "revised" each strake pinch screw's end stands inside its code disk tab (710-004's MOUNTING):
// a wall's width into the tab's pilot, and under the tab's outside by its running clearance.
CODE_DISK_HUB_R = code_disk_hub_r();
assert(config == "previous"
       || (pinch_screw_end_r() - CODE_DISK_HUB_R[0] >= 0.5 && CODE_DISK_HUB_R[1] - pinch_screw_end_r() >= 0.5),
       str("the strake pinch screw's end at r ", pinch_screw_end_r(), " is not inside the code disk's tab, r ",
           CODE_DISK_HUB_R));
echo(str("bevel set: apexes on C from shaft ", BEVEL_APEX_SHAFT,
         ", split ", BEVEL_APEX_SPLIT, ", axle ", BEVEL_APEX_AXLE,
         "; teeth ", -BEVEL_INNER_TIP.y, " .. ", -BEVEL_HEEL_ROOT.y,
         " mm out from C"));

// A tripwire on the J4-axis stack, and not a claim that C_OVER_ARM is L4 — it
// is not. It happens to sit 2.0 mm from the specified L4 and 22 mm from the
// superseded firmware figure, so a 3 mm window passes the geometry as it stands
// and fires if a frame edit moves C toward the value the firmware file wants.
// That is the mistake worth catching: nothing here is a number to reach by
// adjusting the model until it fits.
assert(abs(C_OVER_ARM - L4) < 3.0,
       "the J4-axis stack has moved away from the measured wrist geometry");
// The axes must intersect: C lies on the J4 axis (x = y = 0) by construction,
// and the Split Gear is placed on the J5 axis through the same point.
assert(C.x == 0 && C.y == 0, "J4 and J5 axes must intersect at C");
// A bevel set meshes only if every apex is the same point. Each part is placed
// by its own apex, so this holds by construction — assert it anyway, because
// the placement is what would silently stop being true if a frame were edited.
assert(BEVEL_APEX_SPLIT > -BEVEL_INNER_TIP.y,
       "the Split Gear's apex is inside its own teeth - check its frame");
// Body A's envelope is the forearm skin, which is in the robot frame, so
// ../robot_assembly.scad asserts it (004 § Differential interface).
//
// The End Pulley hangs off the rod's far end, below Body A: their extents must
// not overlap along J4, whatever the pulley's size, below the lower plate's
// underside. Revised, the L3 clamp's K1 and its pad stand below that underside,
// out on the arm: the pulley turns inside the pad's nearest point (its +X end,
// on y = 0) by the running clearance. #720-004 sits inside Body A's chamber,
// which no extent can check; the clash check holds that pair to the running
// clearance instead.
assert(diff_end_pulley_box()[1].z < body_a_base_z(),
       "the Diff End Pulley reaches Diff Body A");
END_PULLEY_PAD_GAP = -body_a_k1_pad()[0][1] - diff_end_pulley_box()[1].x;
assert(config == "previous" || diff_end_pulley_box()[1].z < body_a_k1_pad()[1][0]
       || END_PULLEY_PAD_GAP >= RUN,
       str("the Diff End Pulley turns ", END_PULLEY_PAD_GAP, " inside the L3 clamp's K1 pad"));
echo(str("Diff End Pulley top z=", diff_end_pulley_box()[1].z,
         ", Diff Body A base z=", body_a_base_z(), ", radially inside K1's pad by ", END_PULLEY_PAD_GAP));
// J4's lower T-1 packages' legs lie along Body A's ceiling, over the chamber (730-001 § the T-1 seats):
// they stand the running clearance over #720-004's ring, whose span takes the belt's band.
T1_LEGS_GAP = body_a_t1_legs_z()[0] - (SHAFT_Z0 - SHAFT_RING_Z[0]);
assert(config == "previous" || T1_LEGS_GAP >= RUN,
       str("J4's lower T-1 legs stand ", T1_LEGS_GAP, " over the shaft ring's belt band"));
echo(str("J4's lower T-1 legs stand ", T1_LEGS_GAP, " over the shaft ring's belt band"));
// Nearer than Body A is the shaft's rear MR128, which stands out of the
// shaft's end: the pulley's top face runs past its outer race, which turns with
// Input B, so it stands the running clearance off it.
END_PULLEY_MR128_GAP = SEAT_SHAFT_R - diff_end_pulley_box()[1].z;
assert(config == "previous" || END_PULLEY_MR128_GAP >= RUN,
       str("the Diff End Pulley stands ", END_PULLEY_MR128_GAP, " off the rear MR128"));
echo(end_pulley_gaps = [END_PULLEY_MR128_GAP, body_a_base_z() - diff_end_pulley_box()[1].z, END_PULLEY_PAD_GAP]);

// In "revised" the axle's boss is the spacer on the front MR128's inner race:
// the bearing's outer face is the boss's tip.
MR128_FRONT_FACE = SEAT_SHAFT_F + BRG_MR128[2];
AXLE_BOSS_TIP = C.z + BEVEL_APEX_AXLE - boss_z()[1];
assert(config == "previous" || abs(MR128_FRONT_FACE - AXLE_BOSS_TIP) < 1e-6,
       "the axle's boss does not land on the front MR128");
echo(str("front MR128 face z=", MR128_FRONT_FACE, ", axle boss tip z=", AXLE_BOSS_TIP));

// The rod's far end stands the running clearance inside the differential's
// cover: ../robot_assembly.scad's ENV_DIFF_COVER ends at z -32.500 in the
// robot frame, which is A z 79.033 here.
ROD_COVER_Z = 79.033;
assert(config == "previous" || ROD_COVER_Z - ROD_TOP >= RUN,
       str("the rod's end stands ", ROD_COVER_Z - ROD_TOP, " off the cover's envelope"));
echo(str("rod ", CF_ROD_LEN, " long, z ", ROD_BOT, " .. ", ROD_TOP, "; pin holes ",
         rod_pin_from_pulley_end(), " and ", rod_pin_from_axle_end(), " from its ends"));

// Named, so the section viewer (diff_assembly.view.json) reads them; every
// length is mm. The axle's boss is quoted in this frame: in_axle() turns the
// part over, so its local z runs down from C.z + BEVEL_APEX_AXLE.
AXLE_BOSS_Z = [for (z = boss_z()) C.z + BEVEL_APEX_AXLE - z];
echo(config = config);
echo(geometry = geometry);
echo(j4_ang = j4_ang());
echo(axle_boss_d = boss_d());
echo(axle_boss_wall = boss_wall());                   // the boss's body around the rod bore
echo(axle_boss_face_wall = boss_face_wall());         // its tip face, on the MR128's inner race
echo(axle_boss_wall_measured = boss_wall_measured()); // the Ø9 boss's wall on the reference mesh
echo(axle_rod_bore = rod_bore_d());
echo(axle_boss_z_low = round(min(AXLE_BOSS_Z) * 1000) / 1000);
echo(axle_boss_z_high = round(max(AXLE_BOSS_Z) * 1000) / 1000);
