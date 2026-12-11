// #900-001 Tool Interface Body — parametric source.
// The gripper's body: it carries the two XL-320 servos (one in its channel), clamps to the arm's tool
// end with three M3 bolts and captive nuts in its lobes (specs/008.11 step 3), and holds the flange the
// roll stack bolts to.
//
//   config = "previous" — a faithful recreation of 900-001_ToolInterfaceBody.step, gated against
//                         ../Reference/meshes/900-ToolInterface/900-001_ToolInterfaceBody.stl, in that frame.
//   config = "revised"  — the same part with print fits on its fastener holes, nut traps and servo channel.
//
// SOURCE. 900-001_ToolInterfaceBody.step (Reference/, `TI1-100-001_ToolInterfaceBody`); the dimensions
// below are its surfaces'. No mesh of the part was ever published, so the reference mesh is the STEP
// tessellated by `scadmesh tessellate` at its default 0.01 mm chord tolerance: openscad-tools branch
// `step-tessellate`, commit 0f5bfc7 (not yet merged; the main build has no `tessellate`). The STEP's
// frame is the mesh's. The solid holds two sealed voids (V1, the STEP's BREP_WITH_VOIDS), which the
// mesh keeps; "previous" draws them so the gate compares like with like, and "revised" leaves them out,
// since they hold nothing and a slicer would only wall them.
//
// FRAME. The STEP's own: the hub's axis is Z through the origin, its underside at z -11.5 and its top at
// z 20; the channel runs along -X; the flange's axis is parallel to X through (y 0, z 4).
//
// A region split (mesh-to-scad rung 8). The feature IDs are those of 900-001_ToolInterfaceBody.view.json:
//
//     ID  feature              value
//     H1  hub                  revolved: R20 z -11.5 .. -2.5, 45 deg to R18.5 at z -1, R18.5 to z 12.5,
//                              the top cone r + z = 31 to R11 at z 20
//     L1  lobes ×3             at 0 and ±120 deg: end face 23.65 out, 5.8 wide, sides through (23.621,
//                              ±2.9) and (16.677, ±8.007), under the top cone, a 3.5 x 45 deg chamfer under
//                              the end; cut off at x -14.04 where they reach the channel
//     P1  lobe pockets ×3      12.75 .. 15.65 out, 5.8 wide, through; their rims rounded R0.6 onto the cone
//     N1  nut slots ×3         17.05 .. 19.55 out, 5.6 wide, from the underside to z 7 (M3 nuts);
//                              revised, an M3 side-slot trap seated on B1, from the underside up
//     B1  bolt holes ×3        Ø3 along each lobe's axis at z -1.25, 0.171 off it, P1 to the end face
//     C1  channel              x -38.04 .. -11.04, 28 wide, z -6.5 .. 20
//     S1  servo pocket         in C1 to x -14.04: 24 wide above z 1.159, a 0.5 ledge, 57 deg sides and R2
//                              corners down to a floor at z -5
//     W1  wall holes ×6        Ø4 across C1's walls at x -19.74, -25.74, -31.74, z 4
//     T1  bore slot            5.5 either side of y 0, from x -14.04 into the bore, the underside to z 7,
//                              a 45 deg gable to z 12.5 (11.898 where it passes under the rim, x < -11.04)
//     G1  tongue               over T1, |y| <= 5.5 at the top, 45 deg sides to the cone, x -11.04 to it
//     D1  bore                 Ø20 to z 14, rounded R5 into Ø10 through the top
//     F1  flange plate         x -41.74 .. -38.04: R19.5 about the flange axis, flats at |y| 15.5, top
//                              z 20, less the U-window (R9.5, open upward)
//     F2  flange ring          x -45.74 .. -41.74: F1's outline less a bayonet bore (R16.5, notches to R18
//                              at ±y and to R17.5 below, sides at 40 deg and R1 corners, open between
//                              |y| 12.5 above it); the ears at its top rounded and chamfered toward -X
//     M1  M2 holes ×4          Ø2.1 from F2's bore through to hex nut traps 4 AF in F1, 0.5 x 45 deg
//                              lead-ins on F1's +X face: at (y ±15.25, z 4) and (y ±6, z -9.201)
//     V1  voids ×2             sealed, about 0.38 x 0.65 x 6.25, beside the ±120 deg lobes' P1 side
//                              planes, x -5.75 .. -5.37 ("previous" only)
//     A1  tie anchor           revised only: a tie bridge in T1's +Y wall, x -12.5 .. -9.5: a tunnel 1.5
//                              deep behind a 1.5 skin, z -5 .. 3, open into T1 through windows at z -5 .. -3
//                              and 1 .. 3
//
// FITS (revised). B1 and M1 are fastener clearances, N1 and M1's traps nut pockets: all at FIT_SLIP
// (B1 fit_bore(3) for the M3 bolts, M1 fit_bore(2) and the M2 nut's 4 AF).
//
// JOINTS (revised, CR-3A21; specs/004.1 row 31). N1 is ../joints.scad's nut_trap for the M3 nut, its
// axis on B1's and its side slot running down to the underside: the nut is pushed up past the slot's
// crush ribs until it seats at B1's height, so the M3 x 10 finds it without glue, and the arm's tool
// socket closes the slot's mouth. M1's traps take joints.scad's crush ribs on every other flat, stopping
// at their lead-ins, so the M2 nuts stay in while the roll stack goes on.
// S1 takes an XL-320 (C-102), a bought part: its section is ../c102_servo.scad's outline and pads,
// grown by FIT_PRESS, its ledge's lead-in below the pads, and its length the case's 24 with FIT_SLIP at
// F1, the case's back on S1's +X end. The pads stop 3 short of the case's front face, so S1's front, to
// FIT_SLIP short of them, is the case's outline alone, and so is the slip's relief in F1's face: the side
// M1 traps, which run past F1 into S1's front, each turned a flat toward it (the STEP turns a vertex),
// keep their 1 mm wall to it (m1_side_wall()). F2's bore and its opening take the Roll Body's (#911-001) Ø33 ring
// and 25-wide block at FIT_SLIP. The roll stack turns through F1's window and past S1's floor end: the
// window opens to the lower 6703's inner ring and 2 x FIT_RUN, and the reference's R9.5 runs on 2 x
// FIT_RUN into S1 (the horn relief), so S1's floor ends that far from the horn's rim. D1 and P1 take
// nothing the catalog sizes, so they stay as drawn.
//
// M1 in the STEP has no mate in the Roll Body: its four holes stand at r 15.25 and 14.5 about the roll
// axis, in the Ø33 ring's wall, where an M2 clearance hole leaves 0.1 and 0.85 to the ring's outside and
// the side pair cut into W1's windows. Revised, the holes and their traps stand where #911-001's own M1
// holes are, between its windows (911-001_RollBody.scad § THE M1 BOLTS; m2_holes()), and the traps'
// floors are sunk to 1 mm short of F1's far face (x -40.74), so that the M2 x 16 bolts take the whole
// nut (m2_trap_floor()).
//
// WIRE EXIT (revised, CR-3A21, specs/004.1 row 33). The sleeved bundle leaves S1 through T1 and the
// bore's mouth, and a small zip tie (C-806) round it and behind A1's skin holds it to T1's +Y wall so
// that the roll cannot pull it; the tie is cut to service. A bolted shoe does not fit: an M2 along y from
// the side face, clamping a shoe in T1, needs x in -11.89 .. -12.49 to keep 1 mm both to S1's face (x
// -14.04, z above -5) and to the 120 deg lobe's P1 (corner at x -10.34, y 12.1, through), and below S1's
// floor its way out crosses N1's side slot. A1's tunnel is a 2.5 x 1.0 tie with 0.25 round it, and it
// keeps 1.5 to S1's face, 1.8 to D1 and 1.25 to P1 (asserted).

include <../joints.scad>
use <../c102_servo.scad>
use <911-001_RollBody.scad>     // M1's holes (revised)

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]

/* [Hidden] */
$fn = 240;
LAP = 0.005;
BIG = 100;

// --- placement helpers --------------------------------------------------------------------------

// A 2D shape in (y, z) swept along X from x0 to x1.
module along_x(x0, x1) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();
// A 2D shape in (x, z) swept along Y, centred on y 0.
module along_y(h = 2 * BIG) rotate([90, 0, 0]) linear_extrude(h, center = true) children();

// --- H1 hub and L1 lobes --------------------------------------------------------------------------

HUB   = [[0, -11.500], [20.000, -11.500], [20.000, -2.500], [18.500, -1.000], [18.500, 12.500],
         [11.000, 20.000], [0, 20.000]];
CONE  = 31.000;                         // the top cone: r + z = 31
BACK  = -14.040;                        // where the hub meets the channel
UNDER = -6.500;                         // the channel's underside

LOBES      = [0, 120, 240];
LOBE_END   = [23.650, 2.900];           // end face: distance out, half-width
LOBE_SIDE  = [[23.621, 2.900], [16.677, 8.007]];
LOBE_CHAMF = 31.650;                    // the chamfer under the end: u - z <= 31.65

function side_v(u) = let(p = LOBE_SIDE[0], q = LOBE_SIDE[1]) p[1] + (p[0] - u) * (q[1] - p[1]) / (p[0] - q[0]);

module lobe() let(e = LOBE_END, s = LOBE_SIDE[0][0]) intersection() {
    translate([0, 0, HUB[0][1]]) linear_extrude(HUB[6][1] - HUB[0][1])
        polygon([[e[0], -e[1]], [e[0], e[1]], [s, e[1]], [5, side_v(5)], [5, -side_v(5)], [s, -e[1]]]);
    along_y() polygon([[-BIG, -BIG], [LOBE_CHAMF - BIG, -BIG], [LOBE_CHAMF + BIG, BIG], [-BIG, BIG]]);
}

module top_cone() rotate_extrude() polygon([[0, -BIG], [CONE + BIG, -BIG], [0, CONE]]);

module hub() union() {
    intersection() {
        rotate_extrude() polygon(HUB);
        union() {
            translate([BACK, -BIG, -BIG]) cube(2 * BIG);
            translate([-BIG, -BIG, -BIG]) cube([2 * BIG, 2 * BIG, BIG + UNDER]);
        }
    }
    intersection() {
        for (a = LOBES) rotate(a) lobe();
        translate([BACK, -BIG, -BIG]) cube(2 * BIG);
        top_cone();
    }
}

// --- C1 channel and G1 tongue -----------------------------------------------------------------------

CHANNEL = [[-38.040, -11.040], 14.000, 20.000];      // x range, half-width, top
TONGUE  = [5.500, 25.500, 17.100];                    // top half-width, |y| + z bound, where it dives in

module channel() let(x = CHANNEL[0]) translate([x[0], -CHANNEL[1], UNDER])
    cube([x[1] - x[0], 2 * CHANNEL[1], CHANNEL[2] - UNDER]);

// G1 fills between the rim's x -11.04 face and the cone; its foot lies inside the hub.
module tongue() let(w = TONGUE[0], k = TONGUE[1], z0 = TONGUE[2]) along_x(CHANNEL[0][1] - LAP, -9.400)
    polygon([[z0 - k, z0], [-w, CHANNEL[2]], [w, CHANNEL[2]], [k - z0, z0]]);

// --- F1 flange plate and F2 ring ------------------------------------------------------------------

FLANGE  = [[0, 4.000], 19.500, 15.500, 20.000];      // axis (y, z), radius, flats at |y|, top
PLATE_X = [-41.740, -38.040];
RING_X  = [-45.740, -41.740];
WINDOW  = 9.500;                                      // F1's U-window radius
BAYONET = [16.500, 12.500, [18.000, 14.850, 0.766, 0.643], [17.500, 14.660, 0.903, 0.429], 1.000];
EAR     = [[-42.119, 18.500], [-44.240, 16.379], 1.500];   // F2's ear rounds (x, z), radius

// R19.5 about the axis, squared off above it to |y| 15.5, cut at the top.
module flange_2d() intersection() {
    union() {
        translate(FLANGE[0]) circle(r = FLANGE[1]);
        translate([-FLANGE[2], FLANGE[0].y]) square([2 * FLANGE[2], BIG]);
    }
    translate([-BIG, -BIG]) square([2 * BIG, BIG + FLANGE[3]]);
}

// F1's window. The roll stack turns through it: the roll servo's horn (Ø17.8, ../c102_servo.scad) and the
// lower 6703's inner race, whose face stands 0.3 off F1's -X face. Revised opens it to ROLL_RACE_R, the
// race's inner ring (tool_assembly.scad's ring model, B6703_RACES), and twice the running clearance.
ROLL_RACE_R = 9.400;
function window_r(cfg) = cfg == "revised" ? ROLL_RACE_R + 2 * fit_clearances(cfg)[2] : WINDOW;
module window_2d(cfg) let(r = window_r(cfg)) translate(FLANGE[0]) { circle(r = r); translate([-r, 0]) square([2 * r, BIG]); }

// F2's bore about the flange axis: R16.5, open above between |y| 12.5, a notch at each side out to R18
// between faces n.(|y|, |z|) = 14.85, and one below out to R17.5 between n.(|y|, -z) = 14.66; the
// notches' outer corners R1. Revised, the bore and its opening take the Roll Body's ring and block
// (ROLL_RING) at the slip fit.
ROLL_RING = [33.000, 12.500];   // #911-001 R1's diameter and B1's half-width, which F2's bore and opening take
module bayonet_2d(cfg) let(b = BAYONET, s = b[2], d = b[3], c = fit_clearances(cfg)[0],
        r = cfg == "revised" ? fit_bore(ROLL_RING[0], c) / 2 : b[0], w = cfg == "revised" ? ROLL_RING[1] + c : b[1])
    translate(FLANGE[0]) offset(r = b[4], $fn = 96) offset(delta = -b[4]) union() {
        circle(r = r);
        translate([-w, 0]) square([2 * w, BIG]);
        intersection() {
            circle(r = s[0]);
            polygon([[0, -4.1], [(s[1] - 4.1 * s[3]) / s[2], -4.1], [s[1] / s[2], 0],
                [(s[1] - 4.1 * s[3]) / s[2], 4.1], [0, 4.1]]);
        }
        mirror([1, 0]) intersection() {
            circle(r = s[0]);
            polygon([[0, -4.1], [(s[1] - 4.1 * s[3]) / s[2], -4.1], [s[1] / s[2], 0],
                [(s[1] - 4.1 * s[3]) / s[2], 4.1], [0, 4.1]]);
        }
        intersection() {
            circle(r = d[0]);
            polygon([[-(d[1] - 12 * d[3]) / d[2], -12], [(d[1] - 12 * d[3]) / d[2], -12],
                [(d[1] - 20 * d[3]) / d[2], -20], [-(d[1] - 20 * d[3]) / d[2], -20]]);
        }
    }

// F2's ears, seen along Y: flat to x -42.119, R1.5, 45 deg, R1.5 into the -X face at z 16.379.
module ear_2d() hull() {
    for (c = [EAR[0], EAR[1]]) translate(c) circle(r = EAR[2], $fn = 96);
    translate([RING_X[0], -BIG]) square([RING_X[1] - RING_X[0] + LAP, BIG]);
    translate([RING_X[1], FLANGE[3] - LAP]) square(LAP);
}

// F2 laps into F1, not F1 into F2, so that F1's -X face inside F2's bore, where the Roll Body's M1
// seats bear, stands at PLATE_X[0].
module flange(cfg) {
    along_x(PLATE_X[0], PLATE_X[1]) difference() { flange_2d(); window_2d(cfg); }
    intersection() {
        along_x(RING_X[0], RING_X[1] + LAP) difference() { flange_2d(); bayonet_2d(cfg); }
        along_y() ear_2d();
    }
}

// --- cuts ---------------------------------------------------------------------------------------

// S1: the servo pocket's section across X, grown by c.
POCKET = [[12.000, 1.159], [11.572, 0.500], [10.500, 0.500], [10.500, -1.150], [8.591, -4.089]];
FLOOR  = [[6.914, -3.000], 2.000];      // the R2 corners' centre (|y|, z), radius

function arc(c, r, a0, a1, n = 24, i0 = 0) = [for (i = [i0 : n]) let(a = a0 + (a1 - a0) * i / n) c + r * [cos(a), sin(a)]];
// The R2 corner on the side s, from just past the 57 deg side's foot to the floor.
function corner(s) = let(c = FLOOR[0], p = POCKET[4], a0 = atan2(p.y - c.y, p.x - c.x))
    [for (q = arc(c, FLOOR[1], a0, -90, 24, 1)) [s * q.x, q.y]];

module servo_pocket_2d(c) offset(delta = c) polygon(concat(
    [[POCKET[0].x, BIG]], POCKET, corner(1),
    [for (q = reverse(corner(-1))) q], [for (i = [len(POCKET) - 1 : -1 : 0]) [-POCKET[i].x, POCKET[i].y]],
    [[-POCKET[0].x, BIG]]));
function reverse(v) = [for (i = [len(v) - 1 : -1 : 0]) v[i]];

// Revised, from the servo itself (../c102_servo.scad): its axis on the flange's and its near end down,
// so its (x, y) is this section's (y, FLANGE's z - z). Its outline, and from its pads' near edges up, the
// pads' width, with the reference's lead-in chamfer onto it below them: the reference's ledge stood at
// the pads' near edges, so its chamfer ran into their corners.
// With w the case's half-width (S1's front), the chamfer lies inside the outline and the section is the
// outline and the opening above it.
LEAD_IN = [0.428, 0.659];   // the chamfer from the ledge's outer corner up to the pads' width: in, up
module servo_section_2d(w = c102_case_dims()[0] + c102_pads()[0]) let(ledge = FLANGE[0].y - c102_pads()[1][0][1] - LEAD_IN[1]) union() {
    translate([0, FLANGE[0].y]) mirror([0, 1]) c102_outline_2d();
    polygon([[w - LEAD_IN[0], ledge], [w, ledge + LEAD_IN[1]], [w, BIG], [-w, BIG], [-w, ledge + LEAD_IN[1]],
             [LEAD_IN[0] - w, ledge]]);
}

// S1. Revised, the case's 24 depth with the slip fit at its front face, so that the Roll Body's bosses
// (tool_assembly.scad) hold its back on S1's +X end and F1 stands clear of its front; and the window's
// reference R9.5 run 2 x FIT_RUN on into S1, so that S1's floor ends that far from the horn's rim, which
// turns in the plane of the case's front face. At R9.5 it leaves the channel's underside its 1 mm.
// The slip is the front relief: the case's outline at FIT_SLIP, FIT_SLIP into F1. S1's front, from the
// case's front face to FIT_SLIP short of the pads, is the case's outline (servo_section_2d at its width).
function s1_front(c) = min([for (z = c102_pads()[2]) -z[1]]) - c[0];
module servo_pocket(cfg) let(c = fit_clearances(cfg), rev = cfg == "revised", x = CHANNEL[0][0]) {
    if (rev) {
        along_x(x, x + s1_front(c) + LAP) offset(delta = c[1]) servo_section_2d(c102_case_dims()[0]);
        along_x(x + s1_front(c), BACK) offset(delta = c[1]) servo_section_2d();
        along_x(x - c[0], x + LAP) translate([0, FLANGE[0].y]) mirror([0, 1]) c102_outline_2d(c[0]);
    } else along_x(x, BACK) servo_pocket_2d(c[1]);
}
// The side M1 traps' flats toward S1 stand JOINT_MIN_WALL off the front relief and S1's front, and
// their ends JOINT_MIN_WALL short of the pads' width.
function m1_side_wall() = min([for (h = m2_holes("revised")) if (m2_side(h)) abs(h[0].x)]) - (M2[2] + 2 * FIT_SLIP) / 2
    - c102_case_dims()[0] - FIT_SLIP;
assert(m1_side_wall() >= JOINT_MIN_WALL, str("S1's front leaves the side M1 traps ", m1_side_wall(), " of wall"));
assert(CHANNEL[0][0] + s1_front(fit_clearances("revised")) - M2[5] >= JOINT_MIN_WALL,
       "the side M1 traps run on too near S1's pads");
module horn_relief(cfg) let(d = 2 * fit_clearances(cfg)[2]) along_x(CHANNEL[0][0] - 1, CHANNEL[0][0] + d)
    translate(FLANGE[0]) circle(r = WINDOW);
assert(FLANGE[0].y - WINDOW - UNDER >= JOINT_MIN_WALL, "S1's horn relief leaves the channel's underside too thin");

// T1: the bore slot, and its gable truncated under the rim.
SLOT = [5.500, 7.000, 12.500, 11.898];

module slot_2d() polygon([[-SLOT[0], -BIG], [SLOT[0], -BIG], [SLOT[0], SLOT[1]], [0, SLOT[2]], [-SLOT[0], SLOT[1]]]);

module bore_slot() {
    along_x(CHANNEL[0][1], 0) slot_2d();
    along_x(BACK, CHANNEL[0][1] + LAP) intersection() { slot_2d(); translate([-BIG, -BIG]) square([2 * BIG, BIG + SLOT[3]]); }
}

// D1: Ø20 to z 14, a quarter round R5 into Ø10 to the top.
BORE = [10.000, 14.000, 5.000];

module bore() rotate_extrude() polygon(concat([[0, -BIG], [BORE[0], -BIG]],
    arc([BORE[0] - BORE[2], BORE[1]], BORE[2], 0, 90, 48), [[BORE[0] - BORE[2], BIG], [0, BIG]]));

// W1: the walls' holes.
WALL_HOLES = [[-19.740, -25.740, -31.740], 4.000, 4.000];

module wall_holes() for (x = WALL_HOLES[0]) translate([x, 0, WALL_HOLES[2]]) rotate([90, 0, 0])
    cylinder(d = WALL_HOLES[1], h = 2 * BIG, center = true);

// P1, N1, B1 in a lobe's frame (u out along it, v across, z up).
POCKET_U = [12.750, 15.650, 2.900];
NUT      = [18.300, 2.400, 5.500, [2.500, 5.600]];   // centre u, M3 nut thickness, AF, reference slot
NUT_TOP  = 7.000;
BOLT     = [3.000, 0.171, -1.250, 3.000];             // reference Ø, v, z, M3 nominal

// N1, revised: joints.scad's side-slot trap for the M3 nut, centred on B1 and seated there, its slot
// running down to the underside, which the arm's tool socket closes. Its axis is B1's (u), its slot -z.
function nut_trap_slot() = BOLT[2] - HUB[0][1] + 1;
module nut_trap_n1() translate([NUT[0] + nut_trap_depth("M3") / 2, BOLT[1], BOLT[2]]) rotate([0, 90, 0])
    nut_trap("M3", side_slot = nut_trap_slot());

module lobe_cuts(cfg) let(p = POCKET_U, n = NUT[3],
        d = cfg == "revised" ? fit_bore(BOLT[3], fit_clearances(cfg)[0]) : BOLT[0]) {
    translate([p[0], -p[2], -BIG]) cube([p[1] - p[0], 2 * p[2], 2 * BIG]);
    if (cfg == "revised") nut_trap_n1();
    else translate([NUT[0] - n[0] / 2, -n[1] / 2, -BIG]) cube([n[0], n[1], BIG + NUT_TOP]);
    translate([p[1] - LAP, BOLT[1], BOLT[2]]) rotate([0, 90, 0]) cylinder(d = d, h = BIG, $fn = 96);
}

// P1's rims; where the ears' rims reach the channel's rim (x -11.04) its face stands instead.
module rims() intersection() {
    for (a = LOBES) rotate(a) rim_round();
    translate([CHANNEL[0][1], -BIG, -BIG]) cube(2 * BIG);
}

// P1's rim: each wall's top edge rounded R0.6 onto the cone by a rolling ball, the stations' corner
// wedges less the balls' sweep. Along a wall its own round cuts; beyond a corner, where the material
// wraps round the pocket, only what both walls' rounds (run on past it) would cut is cut, which leaves
// the short steps the STEP shows on the walls' planes there.
RIM = [0.600, 0.400, 1.200];            // radius, station spacing, run past the corners

function ball(w, m) = let(h = w + RIM[0] * m) [h.x, h.y, CONE - RIM[0] * sqrt(2) - norm(h)];
function on_cone(w, m) = let(c = ball(w, m), h = [c.x, c.y] / norm([c.x, c.y]))
    c + RIM[0] / sqrt(2) * [h.x, h.y, 1];
function wedge(w, m) = let(c = ball(w, m), e = [w.x, w.y, CONE - norm(w)])
    [e + 0.05 * [-m.x, -m.y, 1], [w.x - 0.01 * m.x, w.y - 0.01 * m.y, c.z - 0.01], on_cone(w, m) + [0, 0, 0.01]];

// The convex hull of points, each a 0.01 mm cube (a polyhedron hull leaves debris on Manifold).
module dots(pts) hull() for (p = pts) translate(p) cube(0.01, center = true);

module rolled(w0, w1, m) let(n = ceil(norm(w1 - w0) / RIM[1])) for (i = [0 : n - 1])
    let(a = w0 + (w1 - w0) * i / n, b = w0 + (w1 - w0) * (i + 1) / n) difference() {
        dots(concat(wedge(a, m), wedge(b, m)));
        hull() for (q = [a, b]) translate(ball(q, m)) sphere(r = RIM[0], $fn = 32);
    }

function dir(w) = (w[1] - w[0]) / norm(w[1] - w[0]);

// A wall [from, to, material normal]'s round, run on past both its corners.
module wall_round(w) let(d = dir(w)) rolled(w[0] - RIM[2] * d, w[1] + RIM[2] * d, w[2]);

module prism(pts) translate([0, 0, -BIG]) linear_extrude(2 * BIG) polygon(pts);

// Walls in order round the pocket, each with its material normal.
function rim_walls() = let(p = POCKET_U, a = [p[0], -p[2]], b = [p[0], p[2]], c = [p[1], p[2]], d = [p[1], -p[2]])
    [[a, b, [-1, 0]], [b, c, [0, 1]], [c, d, [1, 0]], [d, a, [0, -1]]];

module rim_round() let(ws = rim_walls()) for (i = [0 : 3]) let(w = ws[i], v = ws[(i + 1) % 4], c = w[1],
        d = dir(w), e = dir(v)) {
    intersection() {                                                 // along the wall
        wall_round(w);
        prism([w[0] - 3 * w[2], w[0] + 3 * w[2], w[1] + 3 * w[2], w[1] - 3 * w[2]]);
    }
    intersection() {                                                 // round the corner after it
        wall_round(w);
        wall_round(v);
        prism([c, c + 3 * d, c + 3 * d - 3 * e, c - 3 * e]);
    }
}

// M1: the M2 holes and their hex nut traps, a 0.5 x 45 deg lead-in on F1's +X face.
M2_HOLES = [[[15.250, 4.000], 0], [[-15.250, 4.000], 0], [[6.000, -9.201], 24.150], [[-6.000, -9.201], -24.150]];
M2       = [2.100, 2.000, 4.000, 0.500, -40.040, -37.091];   // reference Ø, M2 nominal, nut AF, lead-in, trap x

// Each M1 hole's (y, z) and its trap's turn. Revised, #911-001's M1 (its THE M1 BOLTS), whose (x, y)
// is this frame's (y, F1's axis z - z): each trap turns a flat toward the nearest wall it could break
// into, the side traps' toward S1 (the STEP turns a vertex there; the side traps turn 30 deg from it,
// the -Y one mirroring the +Y one, so each keeps its crush rib on its outer flat), the lower traps' out
// from the axis, as the STEP turns them.
function m2_holes(cfg) = cfg == "revised"
    ? [for (i = [0 : 3]) let(p = m1_holes()[i], a = m1_angles()[i])
        [[p.x, FLANGE[0].y - p.y], abs(cos(a)) > 0.9 ? 30 * sign(p.x) : 90 - a]]
    : M2_HOLES;
function m2_side(h) = abs(h[0].x) > 10;
function f1_x() = PLATE_X;   // F1's x span: the Roll Body's M1 seats bear on its -X face

// Each trap's floor, the face its nut bears on: the STEP's; revised, sunk to JOINT_MIN_WALL short of F1's
// far face, so that an M2 x 16 from the Roll Body's ring takes the whole nut (specs/004.1 row 32b).
function m2_trap_floor(cfg) = cfg == "revised" ? PLATE_X[0] + JOINT_MIN_WALL : M2[4];

// The four M2 nuts, each on its trap's floor, notched where the trap's crush ribs bed in: for
// tool_assembly.scad, which draws them with the Roll Body's M1 bolts.
module m2_nuts(cfg = "revised") for (h = m2_holes(cfg))
    translate([m2_trap_floor(cfg), 0, 0]) rotate([90, 0, 90]) translate(h[0]) rotate(h[1]) nut("M2", ribbed = true);

function hex_r(af) = af / sqrt(3);

module hex_2d(af, a) rotate(a) circle(r = hex_r(af), $fn = 6);

module m2_traps(cfg) let(c = fit_clearances(cfg)[0], rev = cfg == "revised",
        d = rev ? fit_bore(M2[1], c) : M2[0], af = rev ? M2[2] + 2 * c : M2[2]) for (h = m2_holes(cfg))
        let(side = m2_side(h)) {
    along_x(RING_X[1] - 1, m2_trap_floor(cfg) + LAP) translate(h[0]) circle(d = d, $fn = 96);
    // The side traps run on into the channel's walls, and their lead-ins skip the edges that face S1
    // and run into them: the two beside a vertex toward S1, or a flat toward it and its two neighbours.
    // The lower traps' lead-ins stop at the channel's underside.
    // revised: joints.scad's crush ribs on every other flat, which the lead-in below runs past
    along_x(m2_trap_floor(cfg), side ? M2[5] : PLATE_X[1]) translate(h[0]) rotate(h[1]) difference() {
        hex_2d(af, 0);
        if (rev) joint_ribs_2d("M2");
    }
    if (side) intersection() {
        lead_in(h, af);
        along_x(-BIG, BIG) translate(h[0]) scale([sign(h[0].x), 1]) s1_edges_keep(af, h[1] * sign(h[0].x));
    } else difference() {
        lead_in(h, af);
        translate([-BIG, -CHANNEL[1], UNDER]) cube([2 * BIG, 2 * CHANNEL[1], BIG]);
    }
}

// Where a side trap's lead-in may cut, in the trap's frame with S1 on -u: inside each edge of the hex
// (turned a) that faces S1, so that the lead-in skips those edges. An edge's outward normal stands at
// a + 30 + 60 k deg; it faces S1 when the normal points into -u.
module s1_edges_keep(af, a, t = 10)
    intersection_for(n = [for (k = [0 : 5]) let(n = a + 30 + 60 * k) if (cos(n) < -1e-6) n])
        rotate(n) translate([af / 2 - 2 * t, -t]) square(2 * t);

module lead_in(h, af) hull() {
    along_x(PLATE_X[1] - M2[3], PLATE_X[1] - M2[3] + LAP) translate(h[0]) hex_2d(af, h[1]);
    along_x(PLATE_X[1] - LAP, PLATE_X[1]) translate(h[0]) hex_2d(af + 2 * M2[3], h[1]);
}

// V1: the STEP's two voids, sealed in the ears beside P1's side planes extended past the outer wall:
// each two steps in x, from y -15.6 / -15.75 to the plane, a 45 deg floor, to z 9.05 / 9.2 (shown on
// -Y; the +Y one is its mirror).
VOIDS = [[[-5.568, -5.368], -15.600, -12.150, 9.050], [[-5.745, -5.568], -15.750, -12.362, 9.200]];
VOID_PLANE = [[0.866, -0.500], 2.900];  // n.(x, y) >= 2.9

module voids() { void_pair(); mirror([0, 1, 0]) void_pair(); }

module void_pair() for (v = VOIDS) intersection() {
    along_x(v[0][0], v[0][1]) polygon([[v[1], v[3]], [v[1], v[2] - v[1]], [v[1] + 2, v[2] - v[1] - 2], [v[1] + 2, v[3]]]);
    translate([0, 0, -BIG]) linear_extrude(2 * BIG) let(n = VOID_PLANE[0], k = VOID_PLANE[1])
        polygon([[k * n.x - BIG * n.y, k * n.y + BIG * n.x], [k * n.x + BIG * n.y, k * n.y - BIG * n.x],
            [(k + 5) * n.x + BIG * n.y, (k + 5) * n.y - BIG * n.x], [(k + 5) * n.x - BIG * n.y, (k + 5) * n.y + BIG * n.x]]);
}

// A1 (revised): the tie anchor in T1's +Y wall: the tunnel behind the skin, and the two windows through
// the skin into T1. The tunnel's walls: to S1's face (x BACK), to D1 at its corner nearest the axis, and
// to the 120 deg lobe's P1 at its corner nearest the tunnel.
TIE_X    = [-12.500, -9.500];          // the tunnel's x span
TIE_SKIN = 1.500;                      // the bridge, from T1's wall
TIE_T    = 1.500;                      // the tunnel's depth
TIE_Z    = [-5.000, -3.000, 1.000, 3.000];   // tunnel foot, lower window's top, upper window's foot, tunnel top

module tie_anchor() let(w = TIE_X[1] - TIE_X[0], y = SLOT[0] + TIE_SKIN) {
    translate([TIE_X[0], y, TIE_Z[0]]) cube([w, TIE_T, TIE_Z[3] - TIE_Z[0]]);
    for (z = [[TIE_Z[0], TIE_Z[1]], [TIE_Z[2], TIE_Z[3]]])
        translate([TIE_X[0], SLOT[0] - 1, z[0]]) cube([w, 1 + TIE_SKIN + LAP, z[1] - z[0]]);
}
function p1_corner() = let(a = LOBES[1], p = [POCKET_U[0], POCKET_U[2]]) [p.x * cos(a) - p.y * sin(a), p.x * sin(a) + p.y * cos(a)];
assert(TIE_X[0] - BACK >= JOINT_MIN_WALL, "A1 stands too near S1's face");
assert(norm([TIE_X[1], SLOT[0] + TIE_SKIN]) - BORE[0] >= JOINT_MIN_WALL, "A1 stands too near D1");
assert(norm(p1_corner() - [TIE_X[1], SLOT[0] + TIE_SKIN + TIE_T]) >= JOINT_MIN_WALL, "A1 stands too near P1");

// --- the part -----------------------------------------------------------------------------------

module tool_interface_body(cfg = config) difference() {
    union() {
        hub();
        channel();
        tongue();
        flange(cfg);
    }
    servo_pocket(cfg);
    if (cfg == "revised") horn_relief(cfg);
    bore_slot();
    bore();
    wall_holes();
    for (a = LOBES) rotate(a) lobe_cuts(cfg);
    rims();
    m2_traps(cfg);
    if (cfg == "previous") voids();
    if (cfg == "revised") tie_anchor();
}

tool_interface_body();
