// #730-001 Diff Body A — parametric source (DC-2), faithful recreation.
// The static wrist frame: it carries the J4 pivot bearings — the 6705 in
// the Ø32 top seat and a 6703 in the Ø23 bottom seat (008.6 step 1) — on
// which the Diff Gear Shaft's Ø25 section and Ø17 rear journal turn. Its
// arm is the L3 tube's far spigot. The reference's arm has a central belt
// slot; "revised" fills it, and the stage-2 belts run beside the arm.
// The two stepped holes at (-25, +/-8.7) are the seats of J4's lower two T-1
// photointerrupter packages (C-704 / C-705), each under one of #824's beam
// bores across Body B's slotted rim; the Ø4.598 D-hole takes the package's
// flange, its flat keying the flange's, and the Ø3.194 its body. An earlier
// reading took them for M3 screw holes (specs/009 DC-22, closed in CR-3A21).
//
// This file is a recreation of 730-001_DiffBodyA.stl, not an authored
// redesign: it is gated on `scadmesh dist` +/-0.15 mm in both directions,
// the same contract as the other six 700-series parts. It replaces an
// authored shell that held every bore and axis in the right place but
// rendered 62,023 mm3 against the reference's 25,509 mm3 — 2.43x the
// material in the same envelope, because the reference is a frame and the
// authored version was a block. See specs/009 § Differential detail design.
//
// The part as measured:
//   - Two bearing bosses, top and bottom, joined by ONE half-annular rib on
//     +X and TWO arm webs. The middle is open: there is no hub material at
//     all between z=6 and z=16.
//   - The outer shell is mirror-symmetric about z=11 over z in [2,20]; the
//     caps below 2 and above 20 differ, since the bottom takes the 6703 and
//     the top carries the Ø60 plate, the 6705, the pins and the pocket track.
//   - The arm's outer section is a 20 x 20 rounded rectangle, R4, spanning
//     z in [1,21] — which is why the arm is absent at z=0.5.
//   - The belt slot is 6 x 6 mm (y +/-3, z 8..14) centred on z=11: a 6 mm
//     GT2 belt, matching the 40T GT2 pulleys in diff_params.scad. Over the
//     boxy part of the arm the slot opens into an hourglass lead-in; see
//     belt_slot_2d().
//   - Three features are not the simple round holes they look like from the
//     top, and each is modelled as measured rather than as drawn: the end-stop
//     pockets are annular sectors with flat ends (pocket_2d), the T-1
//     seats' flange holes are D-shaped (d_hole_2d), and the belt slot flares
//     (belt_slot_2d).
//
// House style is followed except for edge breaks: no chamfer or roundover is
// added for printability, because every edge here has to match a measurement.
//
// "revised" (DC-12) opens the pulley chamber for the 80T #720-004 ring and
// keeps what the differential's other parts see: the bearing ladder, the
// pins, the T-1 seats' axes and the pocket track are the measured ones. Two
// features move to make room:
//   - The chamber wall, the Ø28 relief, becomes RELIEF_R, and the arm's
//     concave end follows it.
//   - The +X rib, which stands inside an 80T pulley's radius, is replaced by
//     two posts either side of the chamber. That leaves +X open between the
//     plates: the window the pulley is set in through (specs/008 § 008.6).
//     The lower plate, the posts and the top plate end on one circle about J4,
//     the measured Ø60 (ONE OUTLINE, below), and the arm's taper is blended
//     into both plates. The upper plate stays the Ø40 hub, so the end-stop
//     pockets, cut through the top plate, stay through; the lower plate
//     carries the same four openings as windows under them.
// and these are added (CR-3A21, and the L3 clamp):
//   - The T-1 seats stay on #824's beam axes, where J4's slots are (DC-12 once
//     moved them out to x -30, off the track, taking them for screws). The
//     reference's D-hole ran up from the base through the belts' band; here
//     it is a counterbore in the upper plate's underside, the package pushed
//     up into it from the chamber before the pulley goes in (specs/008.6).
//     T1_PASS opens its footprint through the arm's side wall below the
//     ceiling, so the flange rises into it vertically, and a groove in the
//     ceiling (T1_LEAD) leads the package's legs out past the plate's edge.
//   - #824's two M2 hold-down screws (824's S1) run through the whole part
//     into nuts trapped in K1's pad, and tie both L3 brackets' pads to it
//     (THE TIE, below).
//   - The L3 tube is held by the End Arm Hub's clamp: the spigot runs on 12.0
//     and is solid, the belt slot filled, and two brackets stand off the
//     spigot's faces, one each side of the tube (L3 CLAMP, below).
//
// PRINT ("revised"). Body A prints with its base down, standing on K1's outer
// face and its pad (z -3.9), the bearing seats' axes vertical. Support:
//   - under the lower plate's underside, 3.9 tall, everywhere outside K1's
//     pad (the plate faces only the End Pulley, across a running gap);
//   - under the upper plate's underside over the open middle and the T-1
//     seats' counterbores, as the reference already needs;
//   - both tube slots, between K1 and the spigot's underside and between the
//     spigot's top and K2, each 1.27 tall and 26 long: fill them with support
//     in a support material (soluble, or a breakaway interface) and draw it
//     out through the slots' open sides and tips. The slots' faces are the
//     tube's fits, as at the End Arm Hub (420-001 § PRINT).
// K2's outer face (z 23.53) is the part's top; K4's traps and the tie's two
// traps open downward onto the bed through K1's outer face, so their lead-ins
// print as the first layers. In this orientation each bracket's pad meets the
// rest of the part across a layer line (z 0 and z 22), which a bracket's
// cantilever load would peel; the tie's screws hold both in compression
// (THE TIE).

include <diff_params.scad>
include <../800-Harness/photo_shroud.scad>   // T1_BODY_D, the packages' body
include <../encoder_tracks.scad>             // track_rim_r(): Body B's rim, over the top face
use <../800-Harness/824_PhotointerrupterShroudAngle.scad>

/* [Layer] */
// What to draw: the part, or one layer's 2D section for the outline gates in render.json
layer = "part"; // [part, base, middle, upper, top]

/* [Hidden] */
H            = 22.0;    // overall height (J4 axis along Z)

// Bearing ladder, bottom up: [diameter, z_low, z_high]. Measured on the
// reference's own sections, not taken from the bearing catalogue, so a seat
// that was cut oversize stays oversize. In "revised" the two seats take the
// PRESS clearance (diff_params.scad), and the spacer shoulder under the 6705
// is bored to shoulder_bore(): the reference's Ø26 reaches the inner race.
LADDER = [
    [fit_bore(BRG_6703[1], PRESS), 0.0,  5.0],    // Ø23 6703 seat
    [20.0,        5.0,  6.0],    // Ø20 waist, into the open middle
    [config == "previous" ? 26.0 : shoulder_bore(BRG_6705),
                 16.0, 17.0],    // spacer shoulder, Ø26 / Ø28.5
    [fit_bore(BRG_6705[1], PRESS), 17.0, H],      // Ø32 6705 seat
];

HUB_D        = 40.0;            // plate hub diameter, z 0..6 and 16..20
TOP_D        = 60.0;            // top plate, z 20..22 — sets the ±30 envelope
PLATE_LO     = [0.0, 6.0];
PLATE_HI     = [16.0, 20.0];
TOP_PLATE    = [20.0, H];

RIB          = [16.0, 20.0, 6.0, 16.0];  // [r_in, r_out, z_low, z_high]; "previous"

// The pulley chamber: the relief the arm's concave end wraps. "previous" is the
// measured Ø28, which clears the 40T belt's back by 0.885; "revised" clears
// the 80T belt's back by at least CHAMBER_CLEAR.
CHAMBER_CLEAR = 1.5;
RELIEF_R     = config == "previous" ? 14.0 : 27.5;
assert(config == "previous"
       || RELIEF_R - (PULLEY_TIP_D / 2 + GT2_BELT_BACK) >= CHAMBER_CLEAR,
       "the pulley chamber does not clear the input pulley's belt");

// Code-disk end-stop pockets. Not round holes: each is an annular sector
// closed by two flat end faces, described in pocket_2d().
POCKET       = [20.0, 27.0, 2.5, 2.0, 20.0];  // [r_in, r_out, chord, fillet, floor z]
POCKET_ANG   = [30, -30, 90, -90];
// The half-angle, about a pocket's centre line, at which radius r meets its end face; and where its
// outer arc ends in the corner fillet.
function pocket_arc_a(r) = acos(POCKET[2] / r) - 60;
function pocket_outer_arc_end() = acos((POCKET[2] + POCKET[3]) / (POCKET[1] - POCKET[3])) - 60;
// "revised": the lower plate carries the same four openings through it, under the pockets, so the two
// plates match.
LOWER_WINDOWS = true;

// "revised": ONE OUTLINE. The lower plate, the posts and the top plate all end
// on BODY_R about J4, so the part reads as one round body with the chamber cut
// through it. The posts that replace the rib are arcs of that body, one each
// side of the chamber, their ends rounded, standing the open middle from the
// lower plate to the top plate (post_2d()). Each post's inner face is the
// outer face of the ±90 deg pockets and windows beside it, R POCKET[1], so one
// face runs from the lower plate's window up the post into the top plate's
// pocket; its outer face is the plates'. The faces' vertices lie on those
// surfaces' own (post_2d()), so the faces meet without a seam.
BODY_R       = TOP_D / 2;   // the measured Ø60 top plate's
POST_IN_R    = POCKET[1];
POST_W       = BODY_R - POST_IN_R;              // radially; its ends are rounded on half of it
POST_MID_R   = (POST_IN_R + BODY_R) / 2;
// The angles of each post's end-round centres, from +X, on +Y (mirrored for -Y). Two limits bound them:
//   +X  the window between the posts passes #720-004's flange with RUN to spare, as the pulley goes in
//       through it (specs/008 § 008.6 step 13);
//   -X  the post stands at least RUN off the 80T belt's strand where it leaves the pulley. Taken as
//       leaving at 90 deg, parallel to the arm: the strands splay toward the J3 pulley, which only
//       moves them further from the post.
// Both ends stay on the pocket's outer arc, short of its corner fillets, so the inner face is that arc's.
POST_ANG     = [77, 95];
function post_window_clear() = POST_MID_R * sin(POST_ANG[0]) - POST_W / 2 - PULLEY_FLANGE_R;
function post_strand_clear() = POST_MID_R * cos(POST_ANG[1] - 90) - POST_W / 2 - (PULLEY_TIP_D / 2 + GT2_BELT_BACK);
function post_belt_clear()   = min(post_strand_clear(), POST_IN_R - (PULLEY_TIP_D / 2 + GT2_BELT_BACK));
assert(config == "previous" || post_window_clear() >= RUN,
       str("the posts leave the pulley's window ", post_window_clear(), " per side"));
assert(config == "previous" || post_belt_clear() >= RUN,
       str("the posts stand ", post_belt_clear(), " off the 80T belt"));
assert(config == "previous" || max([for (a = POST_ANG) abs(a - 90)]) <= pocket_outer_arc_end(),
       "a post runs past the window's outer arc");
assert(config == "previous" || POST_W >= 2 * JOINT_MIN_WALL, "the posts are too thin");
if (config != "previous")
    echo(str("Posts: R", POST_IN_R, "..", BODY_R, " at ", POST_ANG, " deg; the pulley's window ",
             post_window_clear(), " per side; the 80T belt ", post_belt_clear(), " off"));
// Where the arm's taper meets the plates' circles, the corner is filleted on this radius.
ARM_BLEND_R  = 3.0;

// Arm. The tip is x = ARM_TIP; "previous" reproduces the reference's 80.984 mm
// overall width, "revised" runs the spigot on to the L3 clamp's spigot tip,
// L3C_SPIGOT_TIP past the tube's end (L3 CLAMP).
ARM_STEP_X   = -36.0;           // where the outer section meets the plates
L3_ALLOW     = 1.000;           // C-505 is cut this short of stop to stop
ARM_TIP      = config == "previous" ? -(BODY_A_LEN - TOP_D / 2) : ARM_STEP_X - L3_ALLOW - L3C_SPIGOT_TIP;
// [width y, height z, corner radius]. The section is the spigot the L3 tube
// slides over: measured 20 x 20 against the tube's 20.07. This is L3's
// adjusting end (specs/004.1 row 21): in "revised" the spigot is the tube's
// bore less the SLIP clearance per side, so the tube slides to the length the
// span gauge sets, and the L3 clamp then holds the tube on it (L3 CLAMP, below).
ARM_FAR      = config == "previous" ? [20.0, 20.0, 4.0]
             : [fit_pin(L3_TUBE_ID, SLIP), fit_pin(L3_TUBE_ID, SLIP), 4.0 - SLIP];
ARM_FAR_Z    = 11.0;            // centre of the rounded section
// The arm's +Y side where it meets the lower and upper plates: from the chamfer's end the straight
// taper onto the hub circle (arm_plate_2d()).
ARM_TAPER    = [[-34.996, 12.229], [-9.929, 17.361]];

// Belt slot, "previous" only ("revised" fills it: the spigot is solid, and the
// stage-2 belts run beside the arm). The waist is the slot proper; over the
// boxy arm (x from the tip to ARM_STEP_X) it opens through 45-degree flares
// into a much larger mouth. The mouth's z limits are symmetric about z=11,
// like the rest of the shell.
SLOT         = [3.0, 8.0, 14.0, -12.0];    // [half-width y, z_lo, z_hi, x_inner]
MOUTH_Y      = 6.350;             // mouth half-width; the flare runs at 45 deg
MOUTH_Z      = [3.348, 18.652];   // mouth z limits (11 -/+ 7.652)

PIN_POS      = [[-32.621, 4.0], [-32.621, -4.0]];
PIN          = [3.99, 18.652];    // Ø, floor z — 3.348 deep, not the 2.6 once
                                  // authored, and not the round 3.0 it looks like.
                                  // They take #824's locating pegs, which draw the
                                  // slip clearance, so the holes keep their size

// Where #824 sits: its frame's z = 0 on the top face, its pegs in PIN_POS.
function angle_shroud_at() = [PIN_POS[0][0] - angle_shroud_peg_at()[0], 0, H];

// J4's lower T-1 seats. "previous" is the reference's measured pair;
// "revised" puts them on #824's beam axes (the same to 0.02).
T1_POS       = config == "previous" ? [[-25.026, 8.692], [-25.027, -8.713]]
             : [for (b = angle_shroud_beams()) [b[0] + angle_shroud_at().x, b[1]]];
T1_FLANGE    = [4.598, 18.008];   // the flange's D-hole: Ø, up to this z
T1_FLAT      = 1.800;             // its flat, this far from the axis, outboard
T1_BODY      = config == "previous" ? 3.194 : fit_bore(T1_BODY_D, PRESS);
                                  // Ø above T1_FLANGE[1], round and coaxial
T1_PASS      = [10.0, PLATE_HI[0]];   // "revised": z span opened to the side
T1_LEAD      = [3.6, 1.0];            // "revised": the legs' groove, wide x deep

// #824's hold-down screws (THE TIE, below): each from its head on #824's boss
// down through Body A into a nut trapped in K1's pad.
SHROUD_BOLTS   = [for (b = angle_shroud_bolts()) [b[0] + angle_shroud_at().x, b[1]]];
SHROUD_BOLT    = angle_shroud_bolt();          // [size, length, boss top]

// L3 CLAMP ("revised"; specs/004.1 row 21). The End Arm Hub's clamp, one
// design (../l3_clamp.scad), drawn in the tube's frame (l3_in_tube()): the
// tube's end L3_ALLOW short of the step, at x -37, and its nut side on -Z (up
// in the robot). The tube laps the solid spigot l3_lap() (26.0), and two
// M3 x 30 bolts on y = 0, 8 and 20 from the tube's end (x -45 and -57), pass
// from their heads on washers under K2 through K2, the tube, the spigot, the
// tube and K1 into nuts trapped in K1, exactly the hub's pattern. Each
// bracket stands from a pad on the face of the plate it roots on: the plate's
// outline from the step inward, raised to the bracket's outer face:
//
//     K1  -Z, robot up       z -3.9 .. -0.15, x -36 .. -62; its pad z -3.9 .. 0
//                            under the lower plate, x -36 .. L3_PAD_X, which
//                            stands radially clear of the End Pulley's flange
//                            (diff_assembly asserts it)
//     K2  +Z, robot down     z 22.15 .. 23.53, x -36 .. -62; its pad z 22 ..
//                            23.53 on the top face, from the step in to an arc
//                            of k2_pad_r() about J4, across the front of #824's
//                            foot. The arc stands the running gap outside Body
//                            B's rim, which turns over the top face. #824's
//                            hold-down screws' holes (SHROUD_BOLTS) pass through
//                            the pad; its pegs' holes (PIN_POS), which stand
//                            under 1 outside the arc, open to it as U-slots the
//                            hole's width, the peg located by the slot's sides
//                            and the full hole below in the plate. #824 seats
//                            over the pad (824's own file).
//
// The tube is drilled L3C_DRILL in place, through K3, once the span gauge has
// set its length (specs/008 § 008.1).
L3_PAD_X = -29.000;   // K1's pad's inner end
function k2_pad_r() = track_rim_r("J4") + RUN;   // K2's pad's arc about J4
function l3_tube_end_x() = ARM_STEP_X - L3_ALLOW;
function l3_lap()        = l3_tube_end_x() - ARM_TIP;
function l3_bracket_root() = -L3_ALLOW - L3C_LAP;           // the step, in the tube's frame
module l3_in_tube() translate([l3_tube_end_x(), 0, ARM_FAR_Z]) rotate([0, 180, 0]) children();
// The brackets' outer faces in this frame, -Z (K1's) and +Z (K2's).
function l3_k1_face_z() = ARM_FAR_Z - l3c_k1_z()[1];
function l3_k2_face_z() = ARM_FAR_Z - l3c_k2_z()[0];
// The pads, for #824 and the assembly: K1's [x span, z span], its plan the lower plate's outline over the
// span; K2's [x of the step, the arc's radius about J4, z span], its plan the top face's outline from the
// step to the arc (l3_pad_2d()).
function body_a_k1_pad() = [[ARM_STEP_X, L3_PAD_X], [l3_k1_face_z(), PLATE_LO[0]]];
function body_a_k2_pad() = [ARM_STEP_X, k2_pad_r(), [H, l3_k2_face_z()]];
function body_a_base_z() = PLATE_LO[0];   // the lower plate's underside, outside K1's pad
function top_z() = config == "previous" ? H : l3_k2_face_z();   // the top face, or K2's pad's
// The walls K2's pad leaves: #824's screws' holes to the arc; each peg hole, if not that far inside the arc,
// opens to it as a U-slot (l3_pad_2d()).
K2_PAD_WALLS = [for (b = SHROUD_BOLTS) norm(b) - fastener_clear_d(SHROUD_BOLT[0]) / 2 - k2_pad_r()];
function peg_slotted(p) = norm(p) - PIN[0] / 2 - k2_pad_r() < JOINT_MIN_WALL;
for (w = K2_PAD_WALLS) assert(config == "previous" || w >= JOINT_MIN_WALL,
       str("#824's screw hole stands ", w, " outside K2's pad's arc, under 1"));
assert(config == "previous" || abs(l3_lap() - (L3C_SPIGOT_TIP)) < 1e-9, "the spigot's tip is not the clamp's");
assert(config == "previous" || abs(angle_shroud_foot_z() - (l3_k2_face_z() - H)) < 1e-9,
       "#824's foot does not sit on K2's pad");
if (config != "previous")
    echo(str("L3 clamp: tube end x ", l3_tube_end_x(), ", lap ", l3_lap(), ", bolts at x ",
             [for (x = L3C_X) l3_tube_end_x() - x], ", K1 face z ", l3_k1_face_z(), ", K2 face z ", l3_k2_face_z(),
             ", K1 pad x ", body_a_k1_pad()[0], ", K2 pad arc r ", k2_pad_r(), ", screw holes' walls to it ",
             K2_PAD_WALLS, ", peg holes slotted ", [for (p = PIN_POS) peg_slotted(p)]));

// A pad's plan: K1's, the lower plate's outline from the step to L3_PAD_X; K2's, the top face's outline from
// the step in to the arc. Outside the arc the pad is the arm's outline alone. The Ø60 plate's edge stands
// only 0.01 outside the arc, so the plate drawn into the pad left a ring of fins round its rim, one at each
// place where the two circles' polygons cross.
module l3_pad_2d(top) let(x0 = ARM_STEP_X - epsilon) {
    if (top) difference() {
        intersection() {
            translate([x0, -TOP_D / 2]) square([-x0, TOP_D]);
            arm_top_2d();
        }
        circle(r = k2_pad_r(), $fn = 360);
        for (p = PIN_POS) if (peg_slotted(p)) hull() {
            translate(p) circle(d = PIN[0], $fn = 48);
            translate(p * (k2_pad_r() - PIN[0]) / norm(p)) circle(d = PIN[0], $fn = 48);
        }
    }
    else intersection() {
        translate([x0, -TOP_D / 2]) square([L3_PAD_X - x0, TOP_D]);
        lower_plate_2d();
    }
}
// K1 and K2, their pads, and the cuts (K3, K4).
module l3_brackets() {
    l3_in_tube() { l3c_k1(l3_bracket_root()); l3c_k2(l3_bracket_root()); }
    l3_k1_root_blend();
    translate([0, 0, l3_k1_face_z()]) linear_extrude(PLATE_LO[0] - l3_k1_face_z() + epsilon) l3_pad_2d(false);
    translate([0, 0, H - epsilon]) linear_extrude(l3_k2_face_z() - H + epsilon) l3_pad_2d(true);
}
module l3_clamp_walls() l3_in_tube() l3c_walls(l3_bracket_root());
module l3_clamp_cut() l3_in_tube() l3c_cut();
// For the assemblies: the tube's holes, and the bolts, washers and nuts as they sit.
function body_a_l3_bolt_z() = [ARM_FAR_Z - l3c_tip_z(), ARM_FAR_Z - l3c_low_z()];   // the tips, the heads
module body_a_l3_tube_holes() l3_in_tube() l3c_tube_holes();
module body_a_l3_hardware() l3_in_tube() l3c_hardware();
module body_a_l3_keys(sweep) l3_in_tube() l3c_keys(sweep);

// THE TIE ("revised"). Body A prints base down (PRINT), so each bracket's pad joins Body A across a layer
// line: K1's at the lower plate's underside (z 0), K2's on the top face (z 22). The clamp's bolts load
// each bracket as a cantilever from its root, which would peel its pad away along that line. #824's two
// hold-down screws (SHROUD_BOLTS) therefore run the whole height of Body A at the brackets' root: each
// from its head on #824's boss, which stands on K2's pad, down through the pad, the arm and K1's pad
// into an M2 nut trapped in K1's pad, the trap's mouth on K1's outer face. Tightened, they hold both
// pads' layer lines in compression.
//   - The trap is turned with a flat toward the pad's +X end (L3_PAD_X), its nearest wall. The nut's
//     seat is SHROUD_TRAP inside K1's face, so pad material stands between the nut and the lower plate.
//   - An M2 x 30 is the stock length that reaches a thread through the nut (no M2 x 28 is stocked); its
//     tip stands below K1's face, short of the clamp bolts' tips.
//   - K1's long outer edges are rounded (../l3_clamp.scad, L3C_R) right up to the pad, which leaves the
//     trap's lead-in under 1 from the pad's step face in the outer layer. Over TIE_ROOT from the pad,
//     the rounds blend into the square corner (l3_k1_root_blend()).
SHROUD_TRAP = nut_trap_depth(SHROUD_BOLT[0]);
TIE_ROOT    = 1.5;
function body_a_shroud_head_z() = H + SHROUD_BOLT[2];
function body_a_shroud_nut_z()  = l3_k1_face_z() + SHROUD_TRAP;   // the nut's seat
function body_a_shroud_grip()   = body_a_shroud_head_z() - body_a_shroud_nut_z();
function body_a_shroud_tip_z()  = body_a_shroud_head_z() - SHROUD_BOLT[1];
module l3_k1_root_blend() let(r = L3C_R[1], w = l3c_hw(), z0 = l3_k1_face_z())
    for (s = [-1, 1]) scale([1, s, 1]) hull() {
        translate([ARM_STEP_X - epsilon, w - r, z0]) cube([2 * epsilon, r, r]);
        translate([ARM_STEP_X - TIE_ROOT, 0, 0]) rotate([90, 0, 90]) linear_extrude(epsilon)
            intersection() {
                translate([w - r, z0]) square([r, r]);
                translate([w - r, z0 + r]) circle(r = r, $fn = 48);
            }
    }

echo(str("Diff Body A width=", BODY_R - ARM_TIP, " mm  arm tip x=", ARM_TIP));
// The T-1 seats on #824's beams, and the walls the tie (THE TIE) leaves. Its trap's mouth, with the
// lead-in, reaches TIE_AF2 along x (a flat toward L3_PAD_X) and TIE_R along y.
TIE_AF  = nut_trap_af(SHROUD_BOLT[0]) + 2 * JOINT_LEAD_IN;
TIE_AF2 = TIE_AF / 2;
TIE_R   = joint_hex_r(TIE_AF);
TIE_CLEAR_R = fastener_clear_d(SHROUD_BOLT[0]) / 2;
function line_dist(p, a, b) = abs(cross(b - a, p - a)) / norm(b - a);
// The walls, for the +Y screw (the -Y one is its mirror): the trap to the pad's +X end, to K1's side
// face past the step, and to the pad's tapered side; the pad over the nut; the hole to the arm's flank
// through the open middle, the pulley chamber, a peg's hole and the T-1 pass.
TIE_WALLS = let (b = [SHROUD_BOLTS[0].x, abs(SHROUD_BOLTS[0].y)]) [
    L3_PAD_X - (b.x + TIE_AF2),
    l3c_hw() - (b.y + TIE_R / 2),
    line_dist([b.x, b.y + TIE_R], ARM_TAPER[0], ARM_TAPER[1]),
    PLATE_LO[0] - body_a_shroud_nut_z(),
    11.0 - b.y - TIE_CLEAR_R,
    norm(b) - TIE_CLEAR_R - RELIEF_R,
    norm(b - PIN_POS[0]) - TIE_CLEAR_R - PIN[0] / 2,
    (T1_POS[0].x - T1_FLANGE[0] / 2) - (b.x + TIE_CLEAR_R),
];
assert(config == "previous" || T1_FLANGE[1] - (T1_PASS[1] + T1_LEAD[1]) >= JOINT_MIN_WALL,
       "the T-1 legs' groove reaches the flange's seat");
for (w = TIE_WALLS) assert(config == "previous" || w >= JOINT_MIN_WALL, str("the tie leaves a wall of ", w, ": ", TIE_WALLS));
assert(config == "previous"
       || body_a_shroud_tip_z() <= body_a_shroud_nut_z() - fastener_nut_h(SHROUD_BOLT[0]) - fastener_pitch(SHROUD_BOLT[0]),
       str("an ", SHROUD_BOLT[0], " x ", SHROUD_BOLT[1], " does not reach a thread through the tie's nut"));
assert(config == "previous" || body_a_shroud_tip_z() >= body_a_l3_bolt_z()[0],
       "the tie's screw tips stand past the L3 clamp bolts' tips, outside what the robot's skin check covers");
if (config != "previous")
    echo(str("Tie: M2 x ", SHROUD_BOLT[1], ", head z ", body_a_shroud_head_z(), ", nut seat z ", body_a_shroud_nut_z(),
             ", grip ", body_a_shroud_grip(), ", tip z ", body_a_shroud_tip_z(), " (clamp tips ", body_a_l3_bolt_z()[0],
             "), walls [pad end, K1 side, pad side, over nut, flank, chamber, peg, T-1 pass] ", TIE_WALLS));

// The part's extent, for the assembly: revised, K1's and K2's outer faces below and above.
function body_a_box() =
    let (w = BODY_R,
         z = config == "previous" ? [0, H] : [l3_k1_face_z(), l3_k2_face_z()])
    [[ARM_TIP, -w, z[0]], [w, w, z[1]]];
assert(ARM_TIP < min(PIN_POS[0][0], T1_POS[0][0]) - 2,
       "Body A arm is too short to carry its screw and pin features");

// ---------------------------------------------------------------------------
// 2D outlines. Each is a single polygon or a union of leaves — never an
// internally boolean module, so the preview tree stays flat (009 § geometry
// verification: a boolean cutter doubles the normalized tree).
// ---------------------------------------------------------------------------

function arc_pts(r, a0, a1, n = 64) =
    [for (i = [0:n]) r * [cos(a0 + (a1 - a0) * i / n), sin(a0 + (a1 - a0) * i / n)]];

// The arm as it meets the plates: a step at x=-36, a short chamfer, then a
// straight taper onto the hub circle at (-9.929, +/-17.361).
module arm_plate_2d(join_y) {
    polygon([
        [ARM_STEP_X,  10.999], ARM_TAPER[0], ARM_TAPER[1],
        [0,  join_y], [0, -join_y],
        [ARM_TAPER[1].x, -ARM_TAPER[1].y], [ARM_TAPER[0].x, -ARM_TAPER[0].y], [ARM_STEP_X, -10.999],
    ]);
}

// The arm as it meets the Ø60 top plate: the taper lands further out, at
// (-26.555, +/-13.957), because the plate it joins is larger.
module arm_top_2d() {
    polygon([
        [ARM_STEP_X,  10.999], [-34.996,  12.229], [-26.555,  13.957],
        [0,  13.957], [0, -13.957],
        [-26.555, -13.957], [-34.996, -12.229], [ARM_STEP_X, -10.999],
    ]);
}

// The arm through the open middle: narrower than the plates, and closed by
// the Ø28 relief rather than by a hub.
//
// The relief arc already lands on (-8.660, -/+11), so those points are NOT
// repeated around it. A duplicated vertex is a zero-length edge, and CGAL
// drops the whole polygon rather than the edge — silently, leaving the mid
// band with nothing but the rib (009 § geometry verification records the
// same trap for exactly collinear vertices).
module arm_mid_2d() {
    a0 = atan2(-11.0, -sqrt(RELIEF_R^2 - 11.0^2)) + 360;   // flank meets relief
    // Over the spigot, from the tip to ARM_STEP_X, the sides are the spigot's.
    w = ARM_FAR[0] / 2;
    polygon(concat(
        [[ARM_TIP, -w], [ARM_STEP_X, -w], [ARM_STEP_X, -11.0]],
        arc_pts(RELIEF_R, a0, 360 - a0),
        [[ARM_STEP_X, 11.0], [ARM_STEP_X, w], [ARM_TIP, w]]
    ));
}

// The rib that carries the whole +X side: an annulus over exactly the half
// plane x >= 0, measured at R16.00 and R20.00 and constant over z 6..16.
module rib_2d() {
    polygon(concat(arc_pts(RIB[1], -90, 90), arc_pts(RIB[0], 90, -90)));
}

// The belt lead-in, in the arm's own Y-Z section. Measured identically at
// every x from the tip to ARM_STEP_X, so it extrudes rather than lofts: the
// 6 x 6 waist flares out at 45 degrees to a 12.700 x 15.304 mouth. Written in
// [z - ARM_FAR_Z, y] because yrot(90) sends the extrusion axis to +X; both the
// profile and the arm are symmetric about z = ARM_FAR_Z, so the sign the
// rotation puts on z does not matter.
module belt_slot_2d() {
    f   = MOUTH_Y - SLOT[0];        // 3.350 of flare, at 45 deg
    zlo = SLOT[1] - f;              // 4.650: mouth wall breaks into the flare
    zhi = SLOT[2] + f;              // 17.350
    polygon([
        for (p = [
            [-SLOT[0], SLOT[1]], [-MOUTH_Y, zlo], [-MOUTH_Y, MOUTH_Z[0]],
            [ MOUTH_Y, MOUTH_Z[0]], [ MOUTH_Y, zlo], [ SLOT[0], SLOT[1]],
            [ SLOT[0], SLOT[2]], [ MOUTH_Y, zhi], [ MOUTH_Y, MOUTH_Z[1]],
            [-MOUTH_Y, MOUTH_Z[1]], [-MOUTH_Y, zhi], [-SLOT[0], SLOT[2]],
        ]) [p[1] - ARM_FAR_Z, p[0]]
    ]);
}

// A screw clearance hole: a circle with one flat, the flat on +Y. The chord
// meets the circle at asin(flat/r), and the arc is drawn the long way round
// from there; the chord itself is the polygon's closing edge.
module d_hole_2d(d, flat) {
    r = d / 2;
    s = asin(flat / r);
    polygon(arc_pts(r, 180 - s, 360 + s, 48));
}

// One end-stop pocket, centred on +X. It is an annular sector R20..R27 whose
// ends are not radial faces but flat planes 2.5 mm from the J4 axis, with all
// four corners rounded R2. Every corner is convex, so a morphological opening
// reproduces them exactly: eroding then dilating by the fillet radius returns
// the arcs to R20/R27 and the end planes to 2.5 mm while leaving the corners
// rounded. The reference's inner arc ends at 18.19 deg off centre and its
// outer arc at 19.63 deg; this construction gives both to within 0.01 mm.
POCKET_ARC_N = 32;   // facets on each of a pocket's arcs
module pocket_2d() {
    a_in  = pocket_arc_a(POCKET[0]);
    a_out = pocket_arc_a(POCKET[1]);
    offset(r = POCKET[3]) offset(r = -POCKET[3])
        polygon(concat(arc_pts(POCKET[0], -a_in, a_in, POCKET_ARC_N),
                       arc_pts(POCKET[1], a_out, -a_out, POCKET_ARC_N)));
}

// An arc of radius r from a0 to a1 whose inner vertices are those of another
// surface's arc on the same radius, the angles phase + k * step, so the two
// faces share their facets wherever they meet. Grid angles within 0.01 deg of
// an end are left out, so no edge is too short to keep.
function grid_arc(r, a0, a1, phase, step) =
    let (lo = min(a0, a1), hi = max(a0, a1),
         k0 = ceil((lo - phase) / step), k1 = floor((hi - phase) / step),
         g  = k1 < k0 ? [] : [for (k = [k0 : k1]) let (a = phase + k * step) if (a > lo + 0.01 && a < hi - 0.01) a],
         gs = a0 < a1 ? g : [for (i = [len(g) - 1 : -1 : 0]) if (i >= 0) g[i]])
    [for (a = concat([a0], gs, [a1])) r * [cos(a), sin(a)]];

// One post's footprint, on +Y; mirrored for -Y: an arc of the body, POST_IN_R
// to BODY_R, its ends rounded. A single polygon, the two end rounds and the two
// arcs walked in order. The outer arc's vertices are the plates' circle's
// ($fn about J4 from 0 deg), the inner arc's the +Y pocket's outer arc's, so
// both faces continue the surfaces above and below without a seam. Each end
// round leaves out its two end points, which are the arcs' own: a repeated
// vertex makes CGAL drop the polygon (see arm_mid_2d()).
module post_2d() {
    a0 = POST_ANG[0];  a1 = POST_ANG[1];  w = POST_W / 2;  n = 16;
    a_out = pocket_arc_a(POCKET[1]);
    // The round at angle a, from the outer arc to the inner one, turning outward from the post.
    function end(a, from) = [for (i = [1 : n - 1])
        POST_MID_R * [cos(a), sin(a)] + w * [cos(from + 180 * i / n), sin(from + 180 * i / n)]];
    polygon(concat(grid_arc(BODY_R, a0, a1, 0, 360 / $fn), end(a1, a1),
                   grid_arc(POST_IN_R, a1, a0, 90 + a_out, 2 * a_out / POCKET_ARC_N), end(a0, a0 + 180)));
}

// A plate's plan: a circle about J4 and the arm's taper. "revised" fillets the
// concave corners where the taper meets the circle on ARM_BLEND_R, by closing
// the outline (a dilation, then an erosion that rounds only the concave
// corners); "previous" keeps the measured sharp corners.
module plate_2d(r, join_y) {
    if (config == "previous") { circle(r = r); arm_plate_2d(join_y); }
    else offset(r = -ARM_BLEND_R) offset(delta = ARM_BLEND_R) {
        circle(r = r);
        arm_plate_2d(join_y);
    }
}
// The lower plate: the measured Ø40 hub, or in "revised" the body's circle, which takes in the posts.
module lower_plate_2d() plate_2d(config == "previous" ? HUB_D / 2 : BODY_R, 17.361);

// The upper plate keeps the Ø40 hub in both configurations: wider, it would floor the end-stop pockets,
// which are cut through the top plate and must stay through.
module upper_plate_2d() plate_2d(HUB_D / 2, 17.361);

module plate(zspan, lower) {
    translate([0, 0, zspan[0]]) linear_extrude(zspan[1] - zspan[0])
        if (lower) lower_plate_2d(); else upper_plate_2d();
}

// ---------------------------------------------------------------------------
// The part.
// ---------------------------------------------------------------------------

module diff_body_a() {
    difference() {
        union() {
            plate(PLATE_LO, true);
            plate(PLATE_HI, false);
            translate([0, 0, TOP_PLATE[0]]) linear_extrude(TOP_PLATE[1] - TOP_PLATE[0])
                union() {
                    circle(r = BODY_R);
                    arm_top_2d();
                }
            if (config == "previous")
                translate([0, 0, RIB[2]]) linear_extrude(RIB[3] - RIB[2]) rib_2d();
            else    // the posts, in one piece from the lower plate to the top plate
                translate([0, 0, PLATE_LO[1] - epsilon])
                    linear_extrude(TOP_PLATE[0] - PLATE_LO[1] + 2 * epsilon) {
                        post_2d();
                        mirror([0, 1]) post_2d();
                    }
            translate([0, 0, RIB[2]]) linear_extrude(RIB[3] - RIB[2]) arm_mid_2d();
            // The arm's outer section, rounded in the Y-Z plane.
            translate([ARM_TIP, 0, ARM_FAR_Z]) yrot(90)
                linear_extrude(ARM_STEP_X - ARM_TIP)
                    rect([ARM_FAR[1], ARM_FAR[0]], rounding = ARM_FAR[2]);
            if (config != "previous") l3_brackets();
        }

        // Bearing ladder.
        for (s = LADDER)
            translate([0, 0, s[1] - epsilon])
                cyl(d = s[0], h = s[2] - s[1] + 2 * epsilon, anchor = BOTTOM);

        // Belt slot: the 6 x 6 waist runs the length of the arm and out into
        // the open middle through the Ø28 relief, which is what closes it —
        // SLOT[3] only has to reach past the relief, not land on it. The
        // hourglass mouth is cut over the boxy section alone, ending exactly
        // at ARM_STEP_X where the arm meets the plates. "previous" only.
        if (config == "previous") {
            translate([ARM_TIP - epsilon, -SLOT[0], SLOT[1]])
                cuboid([SLOT[3] - ARM_TIP + epsilon, 2 * SLOT[0], SLOT[2] - SLOT[1]],
                       anchor = BOTTOM + LEFT + FRONT);
            translate([ARM_TIP - epsilon, 0, ARM_FAR_Z]) yrot(90)
                linear_extrude(ARM_STEP_X - ARM_TIP + epsilon) belt_slot_2d();
        }

        // The T-1 seats: the flange's D-hole, its flat facing outboard, and
        // the body's round hole above it on the same axis. "previous" runs the
        // D-hole up from the base, as measured; see "revised" in the header.
        for (p = T1_POS) {
            translate([p[0], p[1], 0]) zrot(p[1] > 0 ? 0 : 180) {
                z0 = config == "previous" ? -epsilon : T1_PASS[0];
                translate([0, 0, z0]) linear_extrude(T1_FLANGE[1] - z0)
                    d_hole_2d(T1_FLANGE[0], T1_FLAT);
                if (config != "previous") {
                    translate([0, 0, T1_PASS[0]]) linear_extrude(T1_PASS[1] - T1_PASS[0])
                        hull() {
                            d_hole_2d(T1_FLANGE[0], T1_FLAT);
                            translate([0, 6]) d_hole_2d(T1_FLANGE[0], T1_FLAT);
                        }
                    translate([-T1_LEAD[0] / 2, 0, T1_PASS[1] - epsilon])
                        cube([T1_LEAD[0], 10, T1_LEAD[1] + epsilon]);
                }
            }
            translate([p[0], p[1], T1_FLANGE[1]])
                cyl(d = T1_BODY, h = H - T1_FLANGE[1] + epsilon, anchor = BOTTOM);
        }

        // The tie: #824's hold-down screws, from the boss's top, through the
        // whole part, and each nut's trap opening on K1's outer face.
        if (config != "previous") for (b = SHROUD_BOLTS)
            translate([b.x, b.y, body_a_shroud_head_z()]) zrot(90)
                bolted_joint(SHROUD_BOLT[0], body_a_shroud_grip(), $fn = 32);

        // The L3 clamp's bolt holes and nut traps.
        if (config != "previous") { l3_clamp_walls(); l3_clamp_cut(); }

        // #824's pegs' holes, revised up through K2's pad.
        for (p = PIN_POS)
            translate([p[0], p[1], PIN[1]])
                cyl(d = PIN[0], h = top_z() - PIN[1] + epsilon, anchor = BOTTOM);

        for (a = POCKET_ANG)
            zrot(a) up(POCKET[4])
                linear_extrude(H - POCKET[4] + epsilon) pocket_2d();
        if (config != "previous" && LOWER_WINDOWS) for (a = POCKET_ANG)
            zrot(a) translate([0, 0, PLATE_LO[0] - epsilon])
                linear_extrude(PLATE_LO[1] - PLATE_LO[0] + 2 * epsilon) pocket_2d();
    }
}

// The four spans over which the whole section is constant, each named by the
// height its outline gate cuts it at, mid-span:
//   base    z 0..1    the lower plate and hub, under the arm's rounded section
//   middle  z 8..14   the open middle: arm, rib or posts, the belt slot's waist
//   upper   z 16..17  the upper plate, under the arm section's top rounding
//   top     z 21..22  the Ø60 plate above the arm, with the pins and pockets
// Each section is cut from the built part rather than composed again from the
// 2D outlines above, so there is one construction and the gates check it.
LAYER_Z = [["base", 0.5], ["middle", 11.0], ["upper", 16.5], ["top", 21.5]];
function layer_z(name) = [for (l = LAYER_Z) if (l[0] == name) l[1]][0];
module layer_2d(name) projection(cut = true) down(layer_z(name)) diff_body_a();

echo(body_a_box = body_a_box());   // render.rs --verify checks it against the render
if (layer == "part") diff_body_a();
else layer_2d(layer);
