// #911-001 Roll Body — parametric source.
// The roll axis's housing: two 6703 bearings pressed into its ring carry the Roll Driver, and its
// block bolts to the roll XL-320 (specs/008.11 steps 4, 8 and 22-23).
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/900-ToolInterface/911-001_RollBody.stl), in that mesh's
//                         frame. There is no STEP or f3d of this part; the glTF's `TI1-200-001_RollBody
//                         v4` is another revision (36 x 46.5 where the STL is 33 x 45.5).
//   config = "revised"  — the same part with print fits on the bearing seats, the bolts' holes and the
//                         servo's rim.
//
// FRAME. The reference's own: the roll axis on +Z through the origin, the ring from z 3.5 to 16.5, the
// block toward -Y.
//
// A region split (mesh-to-scad rung 8), with the windows' and the slot's rounds lofted by
// 100-Base/window_round.scad. Measured with scadmesh slice/arcs/planes/solid/pattern; the feature IDs are
// those of 911-001_RollBody.view.json:
//
//     ID  feature              value
//     R1  ring                 OD 33.0, z 3.5 .. 16.5
//     S1  bearing seats ×2     Ø23.0, z 3.5 .. 7.5 and 12.5 .. 16.5 (the 6703s, 4 wide)
//     S2  shoulder             Ø20.0, z 7.5 .. 12.5
//     W1  windows ×7           Ø4.0 on radial axes at z 10, on 10 + 40k deg for k = 0 .. 5 and on
//                              330 deg; edges rounded R1 on R1's outside and on S2
//     B1  block                x ±12.5, down to y -23.743, then chamfers onto R4 corners at
//                              (±6.917, -25.004) and the end y -29; z 0 .. 16.5, where below the
//                              ring (z < 3.5) it stops at y -16
//     E1  slot                 an ellipse 13.93 x 5.76 (semi-axes 6.965, 2.88) at (0, -17.25),
//                              through; its edges rounded R1.5 on B1's top (z 16.5) and underside
//                              (z 0), and on R1's underside (z 3.5) where it leaves it; below the
//                              ring, B1's edge y -16 meets it in vertical R1.5 rounds, which run up
//                              under R1's round and end below in R1.5 balls; that edge is rounded
//                              R1.5 onto B1's underside
//     F1  foot rim             z -2 .. 0: B1's outline less its 2 mm inward offset, up to y -16
//     P1  bosses ×3            Ø5.0, z -0.5 .. 0, under H1
//     H1  bolt holes ×3        Ø2.0 at (0, -24) and (±6, -24), through; counterbored Ø4.0 from
//                              z 13.5
//
// THE M1 BOLTS, revised only (specs/004.1 row 32b). Four M2 bolts hold the ring to #900-001's flange plate
// F1, through holes along the roll axis in R1's wall into the nuts in F1's M1 traps (008.11 step 23). The
// reference has no holes there, and #900-001's STEP stands them at r 15.25 and 14.5, where they cut W1's
// windows and leave 0.1 of R1 outside them. Revised, all four stand on one circle, M1, between the
// windows: the lower pair (toward +Y) midway between W1's, at 70 and 110 deg; the side pair 2 deg short of
// midway, at 352 and 188 deg, so that #900-001's side traps keep their 1 mm to the servo's front relief.
// Every wall round them is 1 or more (m1_walls()). #900-001 takes the holes' places from m1_holes().
// R1's foot stands 0.3 off F1, so each hole has a seat under it, 0.3 deep (M1_SEAT), that bears on F1;
// each is the hole's diameter and JOINT_MIN_WALL round it, Ø4.3. The heads sit on R1's top face with no
// washer (row 32b).
//
// FITS (revised). S1 takes the 6703s (C-404, 17 x 23 x 4), pressed: fit_bore(23, FIT_PRESS) = Ø23.1.
// H1 takes the M2 x 20 bolts of specs/008.11 step 22, through the servo's tab into their nuts (an M2 x 12
// ends short of the tab), and its counterbores their heads (Ø3.8): fit_bore(2, FIT_SLIP) = Ø2.3 and
// fit_bore(3.8, FIT_SLIP) = Ø4.1. F1 takes the roll XL-320's tab end, a bought part: its inside is
// ../c102_servo.scad's outline grown by FIT_PRESS, and H1 and P1 stand under its tab holes. B1's edge
// below R1, and F1's with it, stands FIT_SLIP off #900-001's top face, which the reference's lay on line
// to line. W1, E1 and P1's diameter keep the reference's sizes.

include <../joints.scad>        // print_fit.scad's fits, and JOINT_MIN_WALL
use <../c102_servo.scad>
use <../100-Base/window_round.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// What to draw: the part, or the block's 2D section above the ring's foot
layer = "part"; // [part, B1]

/* [Hidden] */
$fn = 144;
LAP = 0.005;               // regions overlap so Manifold joins them (no shared faces)
BIG = 60;

RING      = [16.500, 3.500, 16.500];   // R1: outer radius, bottom, top
SEAT      = [23.000, 7.500, 12.500];   // S1: diameter, inner ends of the two seats
SHOULDER  = 20.000;                    // S2

WINDOW    = [2.000, 10.000, 1.000];    // W1: radius, axis height, edge round
WINDOW_AT = [10, 50, 90, 130, 170, 210, 330];

// B1: half-width, where its chamfers start, its edge below R1. Revised stands that edge, and F1's with
// it, the slip fit off #900-001's top face (z 20, 16 above the roll axis), which it lay on line to line.
BLOCK     = [12.500, -23.743, config == "revised" ? -16.000 - FIT_SLIP : -16.000];
BLOCK_CNR = [[6.917, -25.004], 4.000];       // B1's end corners, mirrored in x
SLOT      = [6.965, 2.880, -17.250];         // E1: semi-axes across (x) and along (y), centre y
SLOT_R    = 1.500;                           // E1's edge rounds
EDGE_R    = 1.500;                           // B1's edge rounds onto E1 below the ring

RIM       = [2.000, -2.000];                 // F1: wall, bottom z
BOSS      = [5.000, -0.500];                 // P1: diameter, bottom z
HOLES     = [[0, -24], [-6, -24], [6, -24]]; // H1
M1        = [14.300, [352, 188, 70, 110]];   // revised: M1's circle radius and its holes' angles (THE M1 BOLTS)
M1_SEAT   = 0.300;                           // revised: the seats' depth under R1, its foot's gap to #900-001's F1
BOLT_D    = 2.000;                           // M2
HEAD_D    = 3.800;                           // M2 socket head
CBORE     = [4.000, 13.500];                 // H1's counterbore: the reference's diameter, floor z

// --- 2D ---------------------------------------------------------------------------------------------

module block_plan_2d(top = BIG) hull() {
    translate([-BLOCK.x, BLOCK.y]) square([2 * BLOCK.x, top - BLOCK.y]);
    for (s = [-1, 1]) translate([s * BLOCK_CNR[0].x, BLOCK_CNR[0].y]) circle(r = BLOCK_CNR[1]);
}

module slot_2d() translate([0, SLOT.z]) scale([SLOT.x, SLOT.y]) circle(r = 1, $fn = 240);

// B1 below the ring: up to y -16, less E1, the corners where E1 breaks the edge rounded.
module block_low_raw_2d() difference() { block_plan_2d(BLOCK.z); slot_2d(); }

module block_low_2d() let(near = [[-SLOT.x - 3, BLOCK.z - 3], [2 * SLOT.x + 6, 4]]) union() {
    difference() { block_low_raw_2d(); translate(near[0]) square(near[1]); }
    intersection() { offset(r = EDGE_R) offset(r = -EDGE_R) block_low_raw_2d(); translate(near[0]) square(near[1]); }
}

// F1: the reference's is B1's outline less its inward offset; revised's inside is the servo's outline
// at the press fit.
module rim_2d(cfg) difference() {
    block_plan_2d(BLOCK.z);
    if (cfg == "revised") c102_outline_2d(fit_clearances(cfg)[1]);
    else offset(delta = -RIM.x) block_plan_2d(BLOCK.z + RIM.x + 1);
}

// H1 and P1 stand under the servo's tab holes.
function holes(cfg) = cfg == "revised" ? c102_tab_holes() : HOLES;

// M1, in this frame's (x, y): the Tool Interface Body takes its traps' places from here.
function m1_holes() = [for (a = M1[1]) M1[0] * [cos(a), sin(a)]];
function m1_angles() = M1[1];
function m1_ring_z() = [RING.y, RING.z];   // the ring's faces the bolts pass between: the F1 side, the head side
function m1_hole_d() = fit_bore(BOLT_D, FIT_SLIP);
function m1_seat() = [m1_hole_d() + 2 * JOINT_MIN_WALL, M1_SEAT];   // each seat's diameter and depth under R1
assert(M1[0] + m1_seat()[0] / 2 < RING.x, "an M1 seat stands out of R1's outside");

// The seats under R1's foot, which bear on #900-001's F1 (tool_assembly.scad places them on it).
module m1_seats() for (h = m1_holes()) translate([h.x, h.y, RING.y - M1_SEAT])
    cylinder(d = m1_seat()[0], h = M1_SEAT + LAP, $fn = 72);

// Each M1 hole's walls: to R1's outside, to S1's bore, and to the nearest W1 window's bore (the lines'
// distance, r sin of the angle between them; W1's R1 edge rounds lie within 1 of R1's faces, outside it).
module m1_walls() let(h = m1_hole_d() / 2, r = M1[0], seat = fit_bore(SEAT.x, FIT_PRESS) / 2) {
    assert(RING.x - r - h >= JOINT_MIN_WALL - 1e-9, "M1 leaves R1's outside under 1");
    assert(r - h - seat >= JOINT_MIN_WALL, "M1 leaves S1's bore under 1");
    assert(r + h <= RING.x - WINDOW.z, "M1 reaches into W1's outer edge round");
    for (a = M1[1]) let(d = min([for (w = WINDOW_AT) let(t = abs((a - w + 540) % 360 - 180)) t < 90 ? r * sin(t) : r]))
        assert(d - WINDOW.x - h >= JOINT_MIN_WALL, str("M1 at ", a, " deg is under 1 from a W1 window"));
}

// --- solids -----------------------------------------------------------------------------------------

module ring_body() rotate_extrude() polygon([
    [SHOULDER / 2 - 1, RING.y], [RING.x, RING.y], [RING.x, RING.z], [SHOULDER / 2 - 1, RING.z]]);

module block_body(cfg) {
    translate([0, 0, -LAP]) linear_extrude(RING.y + 2 * LAP) block_low_2d();
    translate([0, 0, RING.y]) linear_extrude(RING.z - RING.y)
        difference() { block_plan_2d(0); circle(r = SHOULDER / 2); }
    translate([0, 0, RIM.y]) linear_extrude(-RIM.y + LAP) rim_2d(cfg);
}

// P1, added after E1's underside round, which stops on them.
module bosses(cfg) let(c = fit_clearances(cfg)) for (h = holes(cfg)) translate([h.x, h.y, BOSS.y])
    difference() {
        cylinder(d = BOSS.x, h = -BOSS.y + LAP);
        translate([0, 0, -1]) cylinder(d = fit_bore(BOLT_D, c[0]), h = 3, $fn = 48);
    }

// --- cutters ----------------------------------------------------------------------------------------

module bore(cfg) let(c = fit_clearances(cfg), d = fit_bore(SEAT.x, c[1])) rotate_extrude() polygon([
    [0, RING.y - 1], [d / 2, RING.y - 1], [d / 2, SEAT.y], [SHOULDER / 2, SEAT.y],
    [SHOULDER / 2, SEAT.z], [d / 2, SEAT.z], [d / 2, RING.z + 1], [0, RING.z + 1]]);

W1 = [WINDOW.x, WINDOW.x, WINDOW.y, 0];

module windows() for (a = WINDOW_AT) rotate(a) {
    window_prism(W1, 0, RING.x + 5);
    window_round(W1, ["cyl", RING.x, 1], WINDOW.z);
    window_round(W1, ["cyl", SHOULDER / 2, -1], WINDOW.z);
}

// E1 in window_round's frame: its axis (the frame's x) along world z, across (y) along world x, and
// up (z) along world y.
E1 = [SLOT.x, SLOT.y, SLOT.z, 0];
SLOT_FRAME = [[0, 1, 0, 0], [0, 0, 1, 0], [1, 0, 0, 0], [0, 0, 0, 1]];

module slot() {
    multmatrix(SLOT_FRAME) {
        window_prism(E1, RIM.y - 1, RING.z + 1, 240);
        window_round(E1, ["plane", RING.z, 1], SLOT_R, 240);
    }
    // on B1's underside, kept off the bosses P1 below it
    intersection() {
        multmatrix(SLOT_FRAME) window_round(E1, ["plane", 0, -1], SLOT_R, 240);
        translate([-BIG, -BIG, -LAP]) cube([2 * BIG, 2 * BIG, BIG]);
    }
    // where E1 leaves R1's underside, above B1's edge; at B1's edge it runs on up the edge's rounds
    // (the slivers they take off B1's corners), which it bounds there
    intersection() {
        multmatrix(SLOT_FRAME) window_round(E1, ["plane", RING.y, -1], SLOT_R, 240);
        union() {
            translate([-BIG, BLOCK.z, 0]) cube([2 * BIG, BIG, BIG]);
            linear_extrude(RING.y + SLOT_R + 1) offset(delta = 0.05) union() {
                difference() { block_low_raw_2d(); block_low_2d(); }
                slot_2d();
            }
        }
    }
}

// B1's edge y -16 rounded R1.5 where it meets its underside, inside F1.
module edge_round() let(r = EDGE_R, w = BLOCK.x - RIM.x)
    translate([-w, 0, 0]) rotate([90, 0, 90]) linear_extrude(2 * w)
        difference() {
            translate([BLOCK.z - r, -1]) square([r + 1, r + 1]);
            translate([BLOCK.z - r, r]) circle(r = r, $fn = 72);
        }

// Where E1 breaks B1's edge below the ring, the edge's vertical round R1.5 (on axis c) meets the
// underside's rounds, and its foot is a ball of R1.5 on c. The ball is the material left in the
// wedge from c between the round's two tangent points, below the ball's centre.
function slot_pt(psi) = [SLOT.x * sin(psi), SLOT.z + SLOT.y * cos(psi)];
function slot_nrm(psi) = let(n = [sin(psi) / SLOT.x, cos(psi) / SLOT.y]) n / norm(n);
function slot_ball(psi) = slot_pt(psi) + EDGE_R * slot_nrm(psi);
// The psi in [lo, hi] on +X whose ball centre stands EDGE_R below B1's edge, by bisection.
function corner_psi(lo = 0, hi = 180, n = 50) = let(m = (lo + hi) / 2)
    n == 0 ? m : slot_ball(m).y > BLOCK.z - EDGE_R ? corner_psi(m, hi, n - 1) : corner_psi(lo, m, n - 1);

module corner_domes() let(psi = corner_psi(), c = slot_ball(psi), p = slot_pt(psi), r = EDGE_R)
    for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0]) difference() {
        translate([0, 0, -1]) linear_extrude(r + 1)
            polygon([c, c + 3 * [0, 1], c + 3 * (p - c) / r + 3 * [0, 1], c + 3 * (p - c) / r]);
        translate([c.x, c.y, r]) sphere(r = r, $fn = 72);
    }

module bolt_holes(cfg) let(c = fit_clearances(cfg)) {
    for (h = holes(cfg)) translate([h.x, h.y, 0]) {
        translate([0, 0, RIM.y - 1]) cylinder(d = fit_bore(BOLT_D, c[0]), h = RING.z - RIM.y + 2, $fn = 48);
        translate([0, 0, CBORE.y]) cylinder(d = cfg == "previous" ? CBORE.x : fit_bore(HEAD_D, c[0]), h = RING.z - CBORE.y + 1, $fn = 72);
    }
    if (cfg == "revised") { m1_walls(); for (h = m1_holes()) translate([h.x, h.y, RING.y - 1])
        cylinder(d = m1_hole_d(), h = RING.z - RING.y + 2, $fn = 48); }
}

module roll_body(cfg = config) union() {
    difference() {
        union() { ring_body(); block_body(cfg); if (cfg == "revised") m1_seats(); }
        bore(cfg);
        windows();
        slot();
        edge_round();
        corner_domes();
        bolt_holes(cfg);
    }
    bosses(cfg);
}

if (layer == "B1") difference() { block_low_2d(); for (h = HOLES) translate(h) circle(d = BOLT_D, $fn = 48); }
else roll_body();
