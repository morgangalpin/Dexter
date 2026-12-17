// #730-001 Diff Body A — parametric source (DC-2), faithful recreation.
// The static wrist frame: it carries the J4 pivot bearings — the 6705 in
// the Ø32 top seat and a 6703 in the Ø23 bottom seat (008.6 step 1) — on
// which the Diff Gear Shaft's Ø25 section and Ø17 rear journal turn. Its
// arm is the L3 tube's far spigot. The reference's arm has a central belt
// slot; "revised" fills it, and fills the arm between the plates out to
// their taper (THE WEB).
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
//     concave end follows it. RELIEF_R also clears the T-1 seats below.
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
//     it is a counterbore in the upper plate's underside, over the chamber,
//     the package pushed up into it from there before the pulley goes in
//     (specs/008.6). The web's end stands clear of the seat's footprint (the
//     pulley chamber, below), so the flange rises into it vertically, and its
//     legs lie along the ceiling's underside, with no groove.
//   - #824's two M2 hold-down screws (824's S1) run through the whole part
//     into nuts trapped in K1's pad on the lower plate, and draw the plate on
//     (THE TIE, below).
//   - The L3 tube's end is held by the L3 Body A Collar (#730-007): the
//     spigot runs on and is solid, the belt slot filled, and a boss each side
//     of the step traps the collar's adjusters' nuts (L3 CLAMP, below).
//
// PRINT ("revised"). Body A prints top face down, standing on K2's pad's face
// (z 23.53), the bearing seats' axes vertical; the lower plate (#730-006) is
// printed on its own. Support:
//   - under the top face outside K2's pad, 1.53 tall;
//   - under the split face's overhangs, the open middle's floor and the T-1
//     seats' counterbores, as the reference already needs.
// The adjusters' two nut traps in the bosses open on their outer faces as
// side slots along the layers, and the web's foot (THE LOWER PLATE's key)
// stands up from the split face last.

include <diff_params.scad>
include <../800-Harness/photo_shroud.scad>   // T1_BODY_D, T1_LEAD: the packages' body and legs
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
// C-505 is cut this short of stop to stop: in "revised" the L3 Body A Collar's back wall, over the
// tube's end, and its gap off the step face at the nominal span (../l3_clamp.scad § BODY A'S FLANGE).
L3_ALLOW     = config == "previous" ? 1.000 : l3c_allow();
function l3_allow() = L3_ALLOW;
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

// "revised": THE WEB. Between the plates the arm is solid out to the plates' own taper (arm_web_2d()): the
// reference's web stood at |y| 11 inside it, the 40T belt's lane past each flank, and the 80T strands run
// well outside the taper. Its two corners at the chamber, where each flank meets the relief, are rounded
// on WEB_R. The round's centre stands WEB_R inside the flank and WEB_R outside the relief.
WEB_R = 2.0;
function web_u() = (ARM_TAPER[1] - ARM_TAPER[0]) / norm(ARM_TAPER[1] - ARM_TAPER[0]);
function web_n() = [web_u().y, -web_u().x];   // into the web from its +Y flank
function web_round_c() = let (u = web_u(), p = ARM_TAPER[0] + WEB_R * web_n(), b = p * u, rr = RELIEF_R + WEB_R)
    p + (-b - sqrt(b * b - p * p + rr * rr)) * u;
assert(config == "previous" || (web_round_c() - ARM_TAPER[0]) * web_u() > 0,
       "the web's round at the chamber runs past the arm's chamfer");

// "revised": THE LOWER PLATE. A closed C-301 loop cannot be fitted to a one-piece Body A: each lower strand
// enters the chamber between the arm (inside the loop) and a post (outside it), and the lower plate, the
// arm, the top plate and the post close a ring round it (specs/009 DC-12). The lower plate is therefore
// its own part, #730-006 Diff Body A Lower Plate (730-006_DiffBodyALowerPlate.scad), as the End Arm Hub
// Cap is the hub's bottom face (../400-EndArm/420-001_EndArmHub.scad § THE CAP'S BAND). This file owns
// the split; the plate's file draws it, in this frame.
//   - The plate is everything under lp_split_z(), the open middle's floor, z PLATE_LO[1], from the step at
//     ARM_STEP_X on. It carries the 6703 seat and the four windows, K1's pad, and the L3 bosses' wings
//     with the upper adjusters' nuts (L3 CLAMP). The spigot, the posts, the web, the plates above, the
//     bosses above the split, K2's pad stay here.
//   - THE KEY. The web stands down LP_KEY into a pocket in the plate's top face, as the hub's foot F1
//     stands in the Cap's slot. The foot is the web's plan from the step on, inset JOINT_MIN_WALL + SLIP,
//     so the pocket, at the slip fit, keeps JOINT_MIN_WALL to the plate's taper, its step face and the
//     chamber; the pocket is SLIP deeper than the foot, so the joint seats on the floor's face. The
//     plate's 6703 on the Diff Gear Shaft's rear journal locates it on J4; the key only clocks it.
//   - No fastener is added. #824's two M2 tie screws (THE TIE) run from #824's boss through the whole
//     part into their nuts in K1's pad and draw the plate on, as the rods and J1 draw the Cap on. The
//     upper adjusters' pull on the plate's wings reaches Body A through the key and the laps, in shear.
//   - THE POSTS' LAPS. A post is POST_W (3) between the window and the rim: a tongue in a groove there,
//     with JOINT_MIN_WALL each side of the slip fit, would be under 1 thick. Each post is lapped instead:
//     its outer part, from POST_LAP_R out, stands down LP_KEY into a rebate in the plate's rim, the lap's
//     plan SLIP larger and open to the outside; its inner part butts on the plate's top face, beside the
//     rim's inner part, JOINT_MIN_WALL thick, which stands up past the lap. The rim's step stops the post
//     toward the chamber and its belt, and the rebate's ends stop it along its arc. Mid-arc, a triangular
//     knob stands across the rebate, the plate's top face its top: POST_KNOB_W wide on the rim's outer
//     face, narrowing inward into the rim's inner part, which it joins. The lap is notched round it, the
//     knob SLIP larger, so it stands down as two lugs, one each side; pushed outward, the lugs bear on
//     the knob's slanted faces, so the knob stops the post away from the chamber as well.
//   - To fit the loop, the End Pulley comes off the rod, then the plate off the shaft's rear journal;
//     the loop drops into the chamber round #720-004 (specs/008 § 008.9).
LP_KEY = 2.0;   // the foot's and the posts' laps' depth into the plate
POST_LAP_R = POST_IN_R + JOINT_MIN_WALL + SLIP;   // a post's lap, from here out to BODY_R
assert(config == "previous" || BODY_R - POST_LAP_R >= JOINT_MIN_WALL, "a post's lap is under 1 thick");
POST_KNOB_W = 3.0;   // the knob's width on the rim's outer face; its apex lies on POST_IN_R
// The knob's half-width at radius r, and where it meets the rebate's inner face.
function post_knob_hw(r) = POST_KNOB_W / 2 * (r - POST_IN_R) / (BODY_R - POST_IN_R);
assert(config == "previous" || 2 * post_knob_hw(POST_LAP_R - SLIP) >= JOINT_MIN_WALL,
       "the posts' knob is under 1 wide where it leaves the rim's inner part");
// The split's z, over the plates from the step on.
function lp_split_z() = PLATE_LO[1];
assert(config == "previous" || PLATE_LO[1] - LP_KEY - SLIP - PLATE_LO[0] >= JOINT_MIN_WALL,
       "the lower plate's floor under the key's pocket is under 1");
assert(config == "previous" || LP_KEY >= JOINT_MIN_WALL, "the lower plate's key is under 1 deep");
if (config != "previous")
    echo(str("Lower plate: split at z ", lp_split_z(), ", key ", LP_KEY, " deep, its pocket's floor ",
             PLATE_LO[1] - LP_KEY - SLIP - PLATE_LO[0], " thick"));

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
// "revised": the package rises into its seat from the chamber, and its legs, bent out where they leave
// the seat, lie along the ceiling's underside, over the 80T belt's band (diff_assembly asserts it).
function body_a_t1_legs_z() = [PLATE_HI[0] - T1_LEAD[1], PLATE_HI[0]];

// The pulley chamber: the relief the arm's concave end (the web's end, THE WEB) wraps. "previous" is the
// measured Ø28, which clears the 40T belt's back by 0.885. "revised" stands clear of two things: the 80T
// belt's back, by at least CHAMBER_CLEAR, and J4's lower T-1 seats, by RUN. The seats set it: each seat's
// footprint then lies wholly over the chamber below the ceiling, so the package rises straight into it
// past the web's end and nothing is cut through the web for it (specs/008 § 008.6 step 1).
CHAMBER_CLEAR = 1.5;
function t1_seat_far_r() = max([for (p = T1_POS) norm(p)]) + T1_FLANGE[0] / 2;
RELIEF_R     = config == "previous" ? 14.0 : t1_seat_far_r() + RUN;
assert(config == "previous"
       || RELIEF_R - (PULLEY_TIP_D / 2 + GT2_BELT_BACK) >= CHAMBER_CLEAR,
       "the pulley chamber does not clear the input pulley's belt");

// #824's hold-down screws (THE TIE, below): each from its head on #824's boss
// down through Body A into a nut trapped in K1's pad.
SHROUD_BOLTS   = [for (b = angle_shroud_bolts()) [b[0] + angle_shroud_at().x, b[1]]];
SHROUD_BOLT    = angle_shroud_bolt();          // [size, length, boss top]

// L3 CLAMP ("revised"; specs/004.1 row 21). The L3 Body A Collar (#730-007, ../l3_clamp.scad § BODY A'S
// FLANGE) is clamped on the tube's end, which laps the solid spigot l3_lap() (26.0) and stands L3_ALLOW
// short of the step at the nominal span; the collar's flange, closed over the tube's end, stands the gap
// off the step face. Four adjusters run from the flange into nuts trapped behind the step face, two
// beside the tube on either side, one below its axis and one above. l3_in_tube() is the tube's frame,
// l3_clamp.scad's: its nominal end, +X toward the hub, +Z down in this frame (up in the robot).
//
//     L3 BOSS   Each side of the arm, from the step face back to l3_boss_x() and out to l3_boss_y(), clear
//               of the pulley chamber, z l3_boss_z() .. H: over the web and the upper plate, and on down
//               past the split into the lower plate (#730-006), which takes the upper adjuster. It traps
//               both adjusters' nuts, each trap's side slot opening on its outer face (l3c_a_cut()); in the
//               plate the upper one's hole and trap are open up to the split face, so the plate drops off
//               J4 past the screw and leaves the nut on it, and Body A's underside closes them. The
//               adjusters carry the belts' pull into it; the stage-2 strands pass outside it
//
// The pads of the brackets the clamp had before stay, as the faces they carry still need them:
//
//     K1 pad    z -3.9 .. 0 under the lower plate (#730-006), x -36 .. L3_PAD_X, which stands radially
//               clear of the End Pulley's flange (diff_assembly asserts it); the tie's nuts (THE TIE)
//     K2 pad    z 22 .. 23.53 on the top face, from the step in to an arc of k2_pad_r() about J4, across
//               the front of #824's foot. The arc stands the running gap outside Body B's rim, which
//               turns over the top face. #824's hold-down screws' holes (SHROUD_BOLTS) pass through the
//               pad; its pegs' holes (PIN_POS), which stand under 1 outside the arc, open to it as U-slots
//               the hole's width, the peg located by the slot's sides and the full hole below in the
//               plate. #824 seats over the pad (824's own file).
L3_PAD_X = -29.000;              // K1's pad's inner end
L3_PAD_Z = [-3.900, 23.5335];    // K1's pad's face and K2's: the faces the tie's nuts and #824 sit on
function k2_pad_r() = track_rim_r("J4") + RUN;   // K2's pad's arc about J4
function l3_tube_end_x() = ARM_STEP_X - L3_ALLOW;
function l3_lap()        = l3_tube_end_x() - ARM_TIP;
module l3_in_tube() translate([l3_tube_end_x(), 0, ARM_FAR_Z]) rotate([0, 180, 0]) children();
// The pads' outer faces in this frame, -Z (K1's) and +Z (K2's).
function l3_k1_face_z() = L3_PAD_Z[0];
function l3_k2_face_z() = L3_PAD_Z[1];
// L3 BOSS: its back face's x, a wall past the adjusters' holes; its outer face's |y|, the collar's
// flange's; and its foot's z, a wall past the upper adjuster's nut. An adjuster's nut's z span, its flats
// across z.
function l3_boss_x() = ARM_STEP_X + l3c_a_hole_depth() + JOINT_MIN_WALL;
function l3_boss_y() = l3c_a_hw();
function l3_adj_nut_z(y) = [for (s = [-1, 1]) ARM_FAR_Z - y + s * nut_trap_af(L3C_ADJ_SCREW[0]) / 2];
function l3_boss_z() = l3_adj_nut_z(L3C_ADJ[1][1])[0] - JOINT_MIN_WALL;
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
// The boss: the lower adjuster's nut a wall inside the top face; the upper one's a wall below the split, so
// the lower plate traps it whole; and the holes' ends a wall off the pulley chamber.
assert(config == "previous" || l3_adj_nut_z(L3C_ADJ[1][0])[1] + JOINT_MIN_WALL <= H,
       "the lower adjuster's nut is under 1 inside Body A's top face");
assert(config == "previous" || l3_adj_nut_z(L3C_ADJ[1][1])[1] + JOINT_MIN_WALL <= PLATE_LO[1],
       "the upper adjuster's nut is under 1 inside the lower plate's split face");
assert(config == "previous" || norm([l3_boss_x() - JOINT_MIN_WALL, L3C_ADJ[0] - fastener_clear_d(L3C_ADJ_SCREW[0]) / 2]) >= RELIEF_R + JOINT_MIN_WALL,
       "an adjuster's hole is under 1 from the pulley chamber");
if (config != "previous")
    echo(str("L3 clamp: tube end x ", l3_tube_end_x(), ", lap ", l3_lap(), ", boss x ", [ARM_STEP_X, l3_boss_x()],
             ", |y| ", l3_boss_y(), ", K2 pad arc r ", k2_pad_r(), ", screw holes' walls to it ",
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
// L3 BOSS's plan, both sides: from inside the arm out to l3_boss_y(), its outer corners rounded, less the
// pulley chamber.
module l3_boss_2d() let(x = [ARM_STEP_X, l3_boss_x()], y0 = l3c_hw() - 1, r = L3C_ROUND) difference() {
    for (s = [1, -1]) scale([1, s]) offset(r = r) offset(delta = -r)
        translate([x[0], y0 - r]) square([x[1] - x[0], l3_boss_y() - y0 + r]);
    circle(r = RELIEF_R, $fn = 180);
    translate([x[0] - 1, -y0]) square([x[1] - x[0] + 2, 2 * y0]);
}
// The pads, the bosses, and their cuts: the adjusters' holes and traps (l3c_a_cut()), and the clamp's
// walls.
module l3_pads() {
    translate([0, 0, l3_k1_face_z()]) linear_extrude(PLATE_LO[0] - l3_k1_face_z() + epsilon) l3_pad_2d(false);
    translate([0, 0, H - epsilon]) linear_extrude(l3_k2_face_z() - H + epsilon) l3_pad_2d(true);
    translate([0, 0, l3_boss_z()]) linear_extrude(H - l3_boss_z()) l3_boss_2d();
}
module l3_clamp_cut() { l3c_walls(); l3_in_tube() l3c_a_frame(0) l3c_a_cut(l3_boss_y() + 1, ARM_FAR_Z - lp_split_z()); }
// For the assemblies, with the span `offset` past its nominal: the L3 Body A Collar (#730-007), and its
// hardware as it sits.
module body_a_l3_place(offset = 0)   l3_in_tube() l3c_a_frame(offset) children();   // the collar's frame
module body_a_l3_collar(offset = 0)   body_a_l3_place(offset) l3_body_a_collar();
module body_a_l3_hardware(offset = 0) l3_in_tube() l3c_a_frame(offset) l3c_a_hardware(offset);
// The collar's extent in z, this frame's: its flange's foot (down in the robot) and its ears' top (up).
function body_a_l3_collar_z() = [ARM_FAR_Z - l3c_a_low(), ARM_FAR_Z - l3c_ear_top()];

// THE TIE ("revised"). #824's two hold-down screws (SHROUD_BOLTS) run the whole height of Body A beside
// the step: each from its head on #824's boss, which stands on K2's pad, down through the pad, the arm and
// the lower plate into an M2 nut trapped in K1's pad, the trap's mouth on K1's outer face. Tightened, they
// hold #824 down and draw the lower plate (#730-006) on (THE LOWER PLATE).
//   - The trap is turned with a flat toward the pad's +X end (L3_PAD_X), its nearest wall. The nut's
//     seat is SHROUD_TRAP inside K1's face, so pad material stands between the nut and the plate above.
//   - An M2 x 30 is the stock length that reaches a thread through the nut (no M2 x 28 is stocked); its
//     tip stands below K1's face.
SHROUD_TRAP = nut_trap_depth(SHROUD_BOLT[0]);
function body_a_shroud_head_z() = H + SHROUD_BOLT[2];
function body_a_shroud_nut_z()  = l3_k1_face_z() + SHROUD_TRAP;   // the nut's seat
function body_a_shroud_grip()   = body_a_shroud_head_z() - body_a_shroud_nut_z();
function body_a_shroud_tip_z()  = body_a_shroud_head_z() - SHROUD_BOLT[1];

echo(str("Diff Body A width=", BODY_R - ARM_TIP, " mm  arm tip x=", ARM_TIP));
// The T-1 seats on #824's beams, and the walls the tie (THE TIE) leaves. Its trap's mouth, with the
// lead-in, reaches TIE_AF2 along x (a flat toward L3_PAD_X) and TIE_R along y.
TIE_AF  = nut_trap_af(SHROUD_BOLT[0]) + 2 * JOINT_LEAD_IN;
TIE_AF2 = TIE_AF / 2;
TIE_R   = joint_hex_r(TIE_AF);
TIE_CLEAR_R = fastener_clear_d(SHROUD_BOLT[0]) / 2;
function line_dist(p, a, b) = abs(cross(b - a, p - a)) / norm(b - a);
// The walls, for the +Y screw (the -Y one is its mirror): the trap to the pad's +X end, to K1's side
// face past the step, and to the pad's tapered side; the pad over the nut; the hole to the web's flank,
// the plates' taper (THE WEB), the pulley chamber, a peg's hole and the T-1 seat.
TIE_WALLS = let (b = [SHROUD_BOLTS[0].x, abs(SHROUD_BOLTS[0].y)]) [
    L3_PAD_X - (b.x + TIE_AF2),
    l3c_hw() - (b.y + TIE_R / 2),
    line_dist([b.x, b.y + TIE_R], ARM_TAPER[0], ARM_TAPER[1]),
    PLATE_LO[0] - body_a_shroud_nut_z(),
    line_dist(b, ARM_TAPER[0], ARM_TAPER[1]) - TIE_CLEAR_R,
    norm(b) - TIE_CLEAR_R - RELIEF_R,
    norm(b - PIN_POS[0]) - TIE_CLEAR_R - PIN[0] / 2,
    (T1_POS[0].x - T1_FLANGE[0] / 2) - (b.x + TIE_CLEAR_R),
];
for (w = TIE_WALLS) assert(config == "previous" || w >= JOINT_MIN_WALL, str("the tie leaves a wall of ", w, ": ", TIE_WALLS));
assert(config == "previous"
       || body_a_shroud_tip_z() <= body_a_shroud_nut_z() - fastener_nut_h(SHROUD_BOLT[0]) - fastener_pitch(SHROUD_BOLT[0]),
       str("an ", SHROUD_BOLT[0], " x ", SHROUD_BOLT[1], " does not reach a thread through the tie's nut"));
if (config != "previous")
    echo(str("Tie: M2 x ", SHROUD_BOLT[1], ", head z ", body_a_shroud_head_z(), ", nut seat z ", body_a_shroud_nut_z(),
             ", grip ", body_a_shroud_grip(), ", tip z ", body_a_shroud_tip_z(), ", walls [pad end, K1 side, pad side, over nut, flank, chamber, peg, T-1 seat] ", TIE_WALLS));

// The part's extent, for the assembly: revised, the spigot's underside below and K2's outer face above.
// The lower plate's (#730-006, THE LOWER PLATE): K1's pad's face below, the open middle's floor above,
// from the step on.
function body_a_box() =
    let (w = BODY_R,
         z = config == "previous" ? [0, H] : [ARM_FAR_Z - ARM_FAR[1] / 2, l3_k2_face_z()])
    [[ARM_TIP, -w, z[0]], [w, w, z[1]]];
function body_a_lower_plate_box() =
    [[ARM_STEP_X, -BODY_R, l3_k1_face_z()], [BODY_R, BODY_R, PLATE_LO[1]]];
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
//
// "revised" (THE WEB): the flanks are the plates' taper from the chamfer at
// ARM_TAPER[0], each meeting the relief on a round of WEB_R, walked as one
// polygon: the -Y round, the relief between the rounds' ends (which the rounds
// already carry, so they are left out of it), the +Y round.
module arm_mid_2d() {
    // Over the spigot, from the tip to ARM_STEP_X, the sides are the spigot's.
    w = ARM_FAR[0] / 2;
    if (config == "previous") {
        a0 = atan2(-11.0, -sqrt(RELIEF_R^2 - 11.0^2)) + 360;   // flank meets relief
        polygon(concat(
            [[ARM_TIP, -w], [ARM_STEP_X, -w], [ARM_STEP_X, -11.0]],
            arc_pts(RELIEF_R, a0, 360 - a0),
            [[ARM_STEP_X, 11.0], [ARM_STEP_X, w], [ARM_TIP, w]]
        ));
    } else {
        c = web_round_c();
        n = web_n();
        t0 = atan2(-c.y, -c.x);    // the round's end on the relief
        t1 = atan2(-n.y, -n.x);    // its end on the flank
        a = atan2(c.y, c.x);       // the relief's end at the +Y round
        rnd = [for (i = [0 : 12]) c + WEB_R * [cos(t0 + (t1 - t0) * i / 12), sin(t0 + (t1 - t0) * i / 12)]];
        rel = arc_pts(RELIEF_R, 360 - a, a, 32);
        polygon(concat(
            [[ARM_TIP, -w], [ARM_STEP_X, -w], [ARM_STEP_X, -10.999], [ARM_TAPER[0].x, -ARM_TAPER[0].y]],
            [for (i = [len(rnd) - 1 : -1 : 0]) [rnd[i].x, -rnd[i].y]],
            [for (i = [1 : len(rel) - 2]) rel[i]],
            rnd,
            [ARM_TAPER[0], [ARM_STEP_X, 10.999], [ARM_STEP_X, w], [ARM_TIP, w]]
        ));
    }
}

// THE LOWER PLATE's key: the web's plan from the step on, inset so that the
// pocket, SLIP larger, keeps JOINT_MIN_WALL to the plate's edges and the chamber.
module lp_web_plan_2d() intersection() {
    arm_mid_2d();
    translate([ARM_STEP_X, -BODY_R]) square([BODY_R, 2 * BODY_R]);
}
module lp_foot_2d()   offset(delta = -(JOINT_MIN_WALL + SLIP)) lp_web_plan_2d();
module lp_pocket_2d() offset(delta = -JOINT_MIN_WALL) lp_web_plan_2d();
// THE POSTS' LAPS, both posts: the lugs, each post's plan from POST_LAP_R out less the knob SLIP larger;
// and the plate's rebate, that plan SLIP larger less the knob.
module lp_post_lap_2d() for (s = [1, -1]) scale([1, s]) difference() {
    lp_post_lap_plan_2d();
    offset(delta = SLIP) lp_post_knob_2d();
}
module lp_post_rebate_2d() for (s = [1, -1]) scale([1, s]) difference() {
    offset(delta = SLIP) lp_post_lap_plan_2d();
    lp_post_knob_2d();
}
module lp_post_lap_plan_2d() intersection() {
    post_2d();
    difference() { circle(r = BODY_R + 1); circle(r = POST_LAP_R); }
}
// The +Y post's knob, mid-arc: its apex on POST_IN_R, its sides run on past the rim.
module lp_post_knob_2d() let (r1 = BODY_R + 1)
    rotate((POST_ANG[0] + POST_ANG[1]) / 2)
        polygon([[POST_IN_R, 0], [r1, -post_knob_hw(r1)], [r1, post_knob_hw(r1)]]);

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

// The part: in "previous" the whole of it; in "revised" all but the lower
// plate, which is #730-006 (THE LOWER PLATE).
module diff_body_a() {
    if (config == "previous") body_a_whole();
    else difference() { body_a_whole(); lp_region(true); }
}

// The arm's outer section, the spigot's, in the Y-Z plane about its centre, `grow` larger all round.
module arm_far_2d(grow = 0) rect([ARM_FAR[1], ARM_FAR[0]] + 2 * [grow, grow], rounding = ARM_FAR[2] + grow);

// #730-006, "revised": the lower plate, the key's pocket and the posts' rebates cut in its top face, and
// its face beside the spigot's root stood SLIP back from the step, since the plate slides past the root
// as it comes off J4.
module diff_body_a_lower_plate() {
    assert(config != "previous", "the lower plate is a part of \"revised\" alone");
    difference() {
        intersection() { body_a_whole(); lp_region(false); }
        translate([0, 0, PLATE_LO[1] - LP_KEY - SLIP]) linear_extrude(LP_KEY + SLIP + 1) {
            lp_pocket_2d();
            lp_post_rebate_2d();
        }
        translate([ARM_STEP_X - 1, 0, ARM_FAR_Z]) yrot(90) linear_extrude(1 + SLIP) arm_far_2d(SLIP);
    }
}

// Everything under the split (lp_split_z()), less the foot and the posts' laps
// when `less_keys`, so that they stay with the body. The one region cuts both
// parts, so they meet exactly.
module lp_region(less_keys) difference() {
    translate([ARM_STEP_X, -2 * BODY_R, -20]) cube([3 * BODY_R, 4 * BODY_R, 20 + lp_split_z()]);
    if (less_keys) translate([0, 0, PLATE_LO[1] - LP_KEY]) linear_extrude(LP_KEY + 1) {
        lp_foot_2d();
        lp_post_lap_2d();
    }
}

// The whole part, before "revised" splits off its lower plate.
module body_a_whole() {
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
                linear_extrude(ARM_STEP_X - ARM_TIP) arm_far_2d();
            if (config != "previous") l3_pads();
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
                z0 = config == "previous" ? -epsilon : PLATE_HI[0] - epsilon;
                translate([0, 0, z0]) linear_extrude(T1_FLANGE[1] - z0)
                    d_hole_2d(T1_FLANGE[0], T1_FLAT);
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
        if (config != "previous") l3_clamp_cut();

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
