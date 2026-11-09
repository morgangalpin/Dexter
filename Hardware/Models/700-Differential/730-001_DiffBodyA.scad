// #730-001 Diff Body A — parametric source (DC-2), faithful recreation.
// The static wrist frame: it carries the J4 pivot bearings — the 6705 in
// the Ø32 top seat and a 6703 in the Ø23 bottom seat (008.6 step 1) — on
// which the Diff Gear Shaft's Ø25 section and Ø17 rear journal turn. The
// GT2 belts pass through the arm's central slot from the arm (-X) side.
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
// changes nothing else a mating part sees: the bearing ladder, the arm, the
// slot, the pins, the T-1 seats' axes and the pocket track are the measured
// ones. Two features move to make room:
//   - The chamber wall, the Ø28 relief, becomes RELIEF_R, and the arm's
//     concave end follows it.
//   - The +X rib, which stands inside an 80T ring's radius, is replaced by two
//     posts either side of the chamber. That leaves +X open between the plates:
//     the window the ring is set in through (specs/008 § 008.6). The lower plate
//     is hulled out to the posts; the upper one carries a pad over each post
//     instead, because a hull there would floor the end-stop pockets, which
//     are cut through the top plate and must stay through.
// and two are added (CR-3A21):
//   - The T-1 seats stay on #824's beam axes, where J4's slots are (DC-12 once
//     moved them out to x -30, off the track, taking them for screws). The
//     reference's D-hole ran up from the base through the belts' band; here
//     it is a counterbore in the upper plate's underside, the package pushed
//     up into it from the chamber before the pulley goes in (specs/008.6).
//     T1_PASS opens its footprint through the arm's side wall below the
//     ceiling, so the flange rises into it vertically, and a groove in the
//     ceiling (T1_LEAD) leads the package's legs out past the plate's edge.
//   - #824's two M2 hold-down screws (824's S1) end in nuts in side-slot
//     traps in the arm, entered from its side faces.
//   - The L3 tube's two through-bolts pass vertically through the spigot,
//     one each side of the belt slot (L3 BOLTS, below).

include <diff_params.scad>
include <../800-Harness/photo_shroud.scad>   // T1_BODY_D, the packages' body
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

// "revised": the two posts that replace the rib, [half-length x, y_in, y_out],
// one each side of the chamber and spanning the open middle.
POST         = [8.0, RELIEF_R, RELIEF_R + 4.0];

// Arm. The tip is x = ARM_TIP; "previous" reproduces the reference's 80.984 mm
// overall width, "revised" trims the arm to fit the HDI-940 cover envelope.
ARM_TIP      = -(BODY_A_LEN - TOP_D / 2);
ARM_STEP_X   = -36.0;           // where the outer section meets the plates
// [width y, height z, corner radius]. The section is the spigot the L3 tube
// slides over: measured 20 x 20 against the tube's 20.07. This is L3's
// adjusting end (specs/004.1 row 21): in "revised" the spigot is the tube's
// bore less the SLIP clearance per side, so the tube slides to the length the
// span gauge sets, and two through-bolts then pin the tube to it (L3 BOLTS, below).
ARM_FAR      = config == "previous" ? [20.0, 20.0, 4.0]
             : [fit_pin(L3_TUBE_ID, SLIP), fit_pin(L3_TUBE_ID, SLIP), 4.0 - SLIP];
ARM_FAR_Z    = 11.0;            // centre of the rounded section

// Belt slot. The waist is the slot proper; over the boxy arm (x from the tip
// to ARM_STEP_X) it opens through 45-degree flares into a much larger mouth,
// so the two GT2 belts can fan out to their pulleys without rubbing. The
// mouth's z limits are symmetric about z=11, like the rest of the shell.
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

// #824's hold-down screws: each one's nut in a side-slot trap, its top face
// SHROUD_NUT_TOP, the slot running out through the arm's side face.
SHROUD_BOLTS   = [for (b = angle_shroud_bolts()) [b[0] + angle_shroud_at().x, b[1]]];
SHROUD_BOLT    = angle_shroud_bolt();          // [size, length, boss top, grip]
// The screw's tip lands on the trap's floor, so the nut is fully engaged.
SHROUD_GRIP    = SHROUD_BOLT[3];                // boss + Body A to the nut
SHROUD_NUT_TOP = H + SHROUD_BOLT[2] - SHROUD_GRIP;
SHROUD_SLOT    = 5.0;                          // nut centre to past the side face

// L3 BOLTS ("revised"; specs/004.1 row 21). The L3 tube laps the spigot
// l3_lap(), its end L3_ALLOW short of the step, and two through-bolts along
// Z pin it there, one each side of the belt slot at the lap's middle: the
// head on a washer on the tube's -Z face (up in the robot), a washer and nut
// on its +Z face. The tube is drilled L3_DRILL in place, through these
// holes, once the span gauge has set its length (specs/008 § 008.1).
// The belt slot's mouth (MOUTH_Y) runs the spigot's whole length and a
// vertical bolt passes every z, so each bolt stands a wall and its hole's
// radius past the mouth. That rules out an M3: its shank would stand past
// the tube's bore before its hole left a wall to the mouth. The M2's hole
// then comes within 0.19 of the spigot's side face, too thin to print, so
// it opens through the face as a slot the hole's width, which the tube's
// side wall closes.
L3_ALLOW  = 1.000;        // C-505 is cut this short of stop to stop
L3_BOLT   = "M2";
L3_BOLT_L = 25;           // the bolts' length (007.1)
L3_BOLT_Y = 8.550;        // each bolt's |y|
L3_DRILL  = 2.200;        // the drill the tube's holes are cut with
L3_TUBE_FACES = [ARM_FAR_Z - L3_TUBE_OD / 2, ARM_FAR_Z + L3_TUBE_OD / 2];   // the tube's -Z and +Z faces
function l3_lap()        = ARM_STEP_X - ARM_TIP - L3_ALLOW;
function l3_tube_end_x() = ARM_TIP + l3_lap();
L3_BOLT_X = ARM_TIP + l3_lap() / 2;
function l3_bolts()      = [for (s = [1, -1]) [L3_BOLT_X, s * L3_BOLT_Y]];
// The walls the bolts leave, and their fit in the tube.
L3_CLEAR = fastener_clear_d(L3_BOLT);
L3_WASHER = fastener_washer_h(L3_BOLT);
assert(config == "previous" || L3_BOLT_Y - L3_CLEAR / 2 - MOUTH_Y >= JOINT_MIN_WALL,
       "an L3 bolt's hole leaves under a wall to the belt slot's mouth");
assert(config == "previous" || L3_TUBE_ID / 2 - (L3_BOLT_Y + L3_DRILL / 2) >= FIT_SLIP,
       "an L3 bolt's drill reaches the tube's side wall");
assert(config == "previous" || L3_BOLT_X - L3_CLEAR / 2 - ARM_TIP >= JOINT_MIN_WALL,
       "an L3 bolt's hole leaves under a wall to the spigot's tip");
assert(config == "previous" || l3_tube_end_x() - L3_BOLT_X - L3_DRILL / 2 >= 2 * L3_DRILL,
       "an L3 bolt's hole is under 2 diameters from the tube's end");
assert(config == "previous" || l3_tube_end_x() - L3_BOLT_X >= fastener_washer_od(L3_BOLT) / 2,
       "an L3 bolt's washer overhangs the tube's end");
assert(config == "previous" || L3_BOLT_L >= L3_TUBE_OD + 2 * L3_WASHER + fastener_nut_h(L3_BOLT)
                                           + fastener_pitch(L3_BOLT) - 1e-9,
       str("an ", L3_BOLT, " x ", L3_BOLT_L, " does not reach a thread through its nut"));
if (config != "previous")
    echo(str("L3 bolts at x ", L3_BOLT_X, ", y +/-", L3_BOLT_Y, ": wall to the belt slot's mouth ",
             L3_BOLT_Y - L3_CLEAR / 2 - MOUTH_Y, ", drill to the tube's side wall ",
             L3_TUBE_ID / 2 - L3_BOLT_Y - L3_DRILL / 2));

// The spigot's holes, each opened through the side face; the tube's holes, as
// a cutter for the assemblies; and the bolts, washers and nuts as they sit.
module l3_bolt_cut() for (b = l3_bolts())
    translate([b.x, b.y, -epsilon]) zrot(b.y > 0 ? 90 : -90) linear_extrude(H + 2 * epsilon)
        joint_slot_2d(L3_CLEAR, ARM_FAR[0] / 2 - L3_BOLT_Y + 1, $fn = 32);
module l3_bolt_tube_holes() for (b = l3_bolts())
    translate([b.x, b.y, ARM_FAR_Z]) cylinder(d = L3_DRILL, h = L3_TUBE_OD + 2, center = true, $fn = 32);
module l3_bolt_hardware() for (b = l3_bolts()) translate([b.x, b.y, 0]) {
    translate([0, 0, L3_TUBE_FACES[0]]) mirror([0, 0, 1]) {
        washer(L3_BOLT);
        up(L3_WASHER) screw(L3_BOLT, L3_BOLT_L);
    }
    translate([0, 0, L3_TUBE_FACES[1]]) {
        washer(L3_BOLT);
        up(L3_WASHER) nut(L3_BOLT);
    }
}

// Code-disk end-stop pockets. Not round holes: each is an annular sector
// closed by two flat end faces, described in pocket_2d().
POCKET       = [20.0, 27.0, 2.5, 2.0, 20.0];  // [r_in, r_out, chord, fillet, floor z]
POCKET_ANG   = [30, -30, 90, -90];

echo(str("Diff Body A width=", BODY_A_LEN, " mm  arm tip x=", ARM_TIP));
// The T-1 seats on #824's beams, and the walls the hold-down joint leaves.
NUT_AF2 = nut_trap_af(SHROUD_BOLT[0]) / 2;               // the trap's half-width along x
NUT_HR  = joint_hex_r(nut_trap_af(SHROUD_BOLT[0]));      // and its reach along y
assert(config == "previous" || T1_FLANGE[1] - (T1_PASS[1] + T1_LEAD[1]) >= JOINT_MIN_WALL,
       "the T-1 legs' groove reaches the flange's seat");
for (b = SHROUD_BOLTS) {
    assert(config == "previous" || PIN[1] - SHROUD_NUT_TOP >= JOINT_MIN_WALL,
           "the shroud's nut trap breaks into a pin hole's floor");
    assert(config == "previous"
           || norm([b.x + NUT_AF2, abs(b.y) - NUT_HR]) - RELIEF_R >= JOINT_MIN_WALL,
           "the shroud's nut trap breaks into the pulley chamber");
    assert(config == "previous" || b.x - NUT_AF2 - ARM_STEP_X >= JOINT_MIN_WALL,
           "the shroud's nut slot leaves a fin at the spigot's step");
    assert(config == "previous" || SHROUD_NUT_TOP - nut_trap_depth(SHROUD_BOLT[0]) - SLOT[2] >= 0,
           "the shroud's nut trap reaches the belt band");
    assert(config == "previous"
           || norm(b - PIN_POS[b.y > 0 ? 0 : 1]) - fastener_clear_d(SHROUD_BOLT[0]) / 2 - PIN[0] / 2 >= JOINT_MIN_WALL,
           "the shroud's screw hole is too close to a pin hole");
}

// The part's extent, for the assembly.
function body_a_box() =
    let (w = config == "previous" ? TOP_D / 2 : max(TOP_D / 2, POST[2]))
    [[ARM_TIP, -w, 0], [TOP_D / 2, w, H]];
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
        [ARM_STEP_X,  10.999], [-34.996,  12.229], [-9.929,  17.361],
        [0,  join_y], [0, -join_y],
        [-9.929, -17.361], [-34.996, -12.229], [ARM_STEP_X, -10.999],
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
module pocket_2d() {
    ri = POCKET[0];  ro = POCKET[1];  c = POCKET[2];
    a_in  = acos(c / ri) - 60;
    a_out = acos(c / ro) - 60;
    offset(r = POCKET[3]) offset(r = -POCKET[3])
        polygon(concat(arc_pts(ri, -a_in, a_in, 32),
                       arc_pts(ro, a_out, -a_out, 32)));
}

// One post's footprint, on +Y; mirrored for -Y.
module post_2d() {
    polygon([[-POST[0], POST[1]], [POST[0], POST[1]],
             [POST[0], POST[2]], [-POST[0], POST[2]]]);
}

// The plate's hub: the measured circle, or in "revised" that circle joined to
// both posts — hulled to them, or with a pad over each where the plate lies
// under the pocket track (POCKET[1] < POST[1] keeps the pads out of it).
module plate_hub_2d(hub_d, hulled) {
    if (config == "previous") circle(d = hub_d);
    else if (hulled) hull() {
        circle(d = hub_d);
        post_2d();
        mirror([0, 1]) post_2d();
    }
    else {
        circle(d = hub_d);
        post_2d();
        mirror([0, 1]) post_2d();
    }
}

module plate(zspan, hub_d, join_y, hulled) {
    translate([0, 0, zspan[0]]) linear_extrude(zspan[1] - zspan[0])
        union() {
            plate_hub_2d(hub_d, hulled);
            arm_plate_2d(join_y);
        }
}

// ---------------------------------------------------------------------------
// The part.
// ---------------------------------------------------------------------------

module diff_body_a() {
    difference() {
        union() {
            plate(PLATE_LO, HUB_D, 17.361, true);
            plate(PLATE_HI, HUB_D, 17.361, false);
            translate([0, 0, TOP_PLATE[0]]) linear_extrude(TOP_PLATE[1] - TOP_PLATE[0])
                union() {
                    circle(d = TOP_D);
                    arm_top_2d();
                }
            if (config == "previous")
                translate([0, 0, RIB[2]]) linear_extrude(RIB[3] - RIB[2]) rib_2d();
            else
                translate([0, 0, PLATE_LO[1] - epsilon])
                    linear_extrude(PLATE_HI[0] - PLATE_LO[1] + 2 * epsilon) {
                        post_2d();
                        mirror([0, 1]) post_2d();
                    }
            translate([0, 0, RIB[2]]) linear_extrude(RIB[3] - RIB[2]) arm_mid_2d();
            // The arm's outer section, rounded in the Y-Z plane.
            translate([ARM_TIP, 0, ARM_FAR_Z]) yrot(90)
                linear_extrude(ARM_STEP_X - ARM_TIP)
                    rect([ARM_FAR[1], ARM_FAR[0]], rounding = ARM_FAR[2]);
        }

        // Bearing ladder.
        for (s = LADDER)
            translate([0, 0, s[1] - epsilon])
                cyl(d = s[0], h = s[2] - s[1] + 2 * epsilon, anchor = BOTTOM);

        // Belt slot: the 6 x 6 waist runs the length of the arm and out into
        // the open middle through the Ø28 relief, which is what closes it —
        // SLOT[3] only has to reach past the relief, not land on it. The
        // hourglass mouth is cut over the boxy section alone, ending exactly
        // at ARM_STEP_X where the arm meets the plates.
        translate([ARM_TIP - epsilon, -SLOT[0], SLOT[1]])
            cuboid([SLOT[3] - ARM_TIP + epsilon, 2 * SLOT[0], SLOT[2] - SLOT[1]],
                   anchor = BOTTOM + LEFT + FRONT);
        translate([ARM_TIP - epsilon, 0, ARM_FAR_Z]) yrot(90)
            linear_extrude(ARM_STEP_X - ARM_TIP + epsilon) belt_slot_2d();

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

        // #824's hold-down screws, from the boss's top: the clearance hole,
        // and the nut's trap, its side slot out through the arm's side face.
        if (config != "previous") for (b = SHROUD_BOLTS)
            translate([b.x, b.y, H + SHROUD_BOLT[2]]) zrot(b.y > 0 ? 90 : -90)
                bolted_joint(SHROUD_BOLT[0], SHROUD_GRIP, side_slot = SHROUD_SLOT, $fn = 32);

        // The L3 tube's through-bolts, either side of the belt slot.
        if (config != "previous") l3_bolt_cut();

        for (p = PIN_POS)
            translate([p[0], p[1], PIN[1]])
                cyl(d = PIN[0], h = H - PIN[1] + epsilon, anchor = BOTTOM);

        for (a = POCKET_ANG)
            zrot(a) up(POCKET[4])
                linear_extrude(H - POCKET[4] + epsilon) pocket_2d();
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
