// #800-006 PCB Bracket — parametric source.
// Two per robot. Each clamps the L2 tube (#200-005, C-504: 28.75 square, not the
// 1 inch the reference was drawn round); the Motor Control Board bolts to its
// end blocks with M3 x 20 bolts through the PCB spacers (008.10 steps 4, 7 and 8).
//
//   config = "previous" — faithful recreation of the reference mesh
//                         (../Reference/meshes/800-Harness/).
//   config = "revised"  — the opening redrawn round the 28.75 tube and the tube
//                         pinched by a set screw (REVISED, below), with the
//                         print fits below.
//
// FRAME. The reference's own: the opening's centre on the origin, the arms
// reaching out along +x, z 0 .. 8.
//
// Measured from the reference (scadmesh arcs at z = 1, the owner of the
// outline; slice along x for the holes). The feature IDs are those of
// 800-006_PCBBracket.view.json, which labels each one on the mesh:
//
//     ID  feature                    value                          z span
//     O1  outline, one plan profile  ring x -18 .. 18, y -18 .. 18, R2
//                                    corners; arms out to x 18 .. 19  0 .. 8
//     W1  opening for the tube       x -14 .. 14, y -14 .. 14, R2 corners
//                                    (open on +x between the arms)    0 .. 8
//     E1  end block, -y              x 11 .. 19, y -28.5 .. -20.5, R1 outer
//                                    corners, R5 blend into the ring
//     E2  end block, +y              x 14 .. 19, y 20.5 .. 28.5, R1 outer
//                                    corners, R4 blend into the ring
//     H1  bolt holes, along x        Ø3.0 at y = +-24.75, z = 4.0,
//                                    through each block
//
// The inner flanks of the arms are R1 at the blocks, an R3.2 and R1 blend
// on the -y side, and an R4 corner on the +y side; the arcs below are the
// arcs scadmesh read, in order round the outline.
//
// CONSTRUCTION. The plan profile, drawn whole as one polygon of lines and arcs,
// extruded 8.0; the H1 cutters, which lie off the layer plane, cut across the
// blocks. `layer = "plate"` draws the profile in 2D, for verification against
// the mesh's section (scadmesh outline).
//
// FITS (../print_fit.scad), revised only, per side:
//
//     W1, round the 28.75 tube            slip (the bracket slides to its stop)
//     K1, K2, the M3 set screw and nut    slip (joints.scad)
//     H1 holes, the M3 bolts' pilots      tap (Ø2.6): the bracket carries only
//                                         the board, so the bolts may cut their
//                                         own thread (specs/004.1 § Joint policy)
//
// REVISED (specs/004.1 row 29). The reference's 28 x 28 opening cannot take
// the 28.75 tube. Revised draws W1 as the tube's outline (../200-ArmBody/
// tube_collar.scad's C504, its side and corner) grown by the slip clearance,
// open on +x as before, and grows the ring round it so each arm's wall is
// RING_WALL, which a nut trap between two 1.0 walls needs. The bracket is
// slid on from the side, through its open end, against the L2 span gauge's
// stop (specs/008.10), and held by one M3 x 5 flat-point set screw:
//
//     K1  screw hole   bolt_hole() along +y through the -y arm, at PINCH_X
//     K2  nut trap     nut_trap() mid-wall, its flats facing +-z (1.1 of wall
//                      above and below in the 8.0 height), its side slot out
//                      through the arm's +x end
//
// The walls are asserted. The screw's point bears on the tube's flat face and
// pushes it onto the +y arm.
//
// SEAT, revised only. The board's back bears on the arms' end faces at
// RING_END, the plan's flat there. The rounds that meet those faces (the
// ring's R2 corners, the blocks' R1 corners) would leave the board a gap
// opening from nothing beside each flat, under the press clearance a printed
// part keeps off a bought one; so the plan is cut back SEAT_RELIEF (FIT_PRESS)
// everywhere but the flats, which stand as square-edged pads SEAT_RELIEF proud
// (seat_2d()).

include <../joints.scad>
use <../200-ArmBody/tube_collar.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// What to draw: the part, or its plan profile
layer = "part"; // [part, plate]

/* [Hidden] */
$fn = 48;

HEIGHT   = 8.0;
HOLE_D   = fit_pin(3.0, fit_clearances(config)[3]);  // H1, the M3 bolt's pilot
HOLE_Y   = 24.75;
HOLE_Z   = 4.0;
HOLE_X   = [9, 20];              // the cutter's span, past both faces of the blocks
C504     = tube_collar_tube();   // the L2 tube: side, corner radius
RING_WALL = 4.60;                // revised: each arm's wall round W1
RING_END = 19.0;                 // revised: the arms' +x end, the blocks' end
PINCH_X  = 8.0;                  // revised: K1's axis, along x
PINCH_SCREW = "M3";
SEAT_RELIEF = FIT_PRESS;         // revised: the end face cut back off the board, but for its flats (SEAT)
SEAT_SLICE  = 0.001;             // the slice of the plan at RING_END that finds the flats

// Points of the arc about c, radius r, from angle a0 to a1 (degrees), ends included.
function arc(c, r, a0, a1) =
    let (n = max(3, ceil(abs(a1 - a0) / 4)))
    [for (i = [0 : n]) let (a = a0 + (a1 - a0) * i / n) c + r * [cos(a), sin(a)]];

// [centre, radius, from, to] for each arc, in order clockwise round the outline.
ARCS = [
    [[12, -27.5], 1, -90, -180],             // E1 outer corner
    [[6, -23], 5, 0, 90],                    // E1 blend into the ring
    [[-16, -16], 2, -90, -180],              // ring corner
    [[-16, 16], 2, 180, 90],                 // ring corner
    [[9.988, 22.016], 4.016, -90, 4.6],      // E2 blend into the ring
    [[15, 27.5], 1, 180, 90],                // E2 outer corner
    [[18, 27.5], 1, 90, 0],                  // E2 outer corner
    [[19, 19.5], 1, 90, 180],                // E2 inner corner
    [[4.055, 18.763], 13.964, 3.025, -5.76], // arm's end face
    [[14, 18], 4, -9.2, -90],                // opening's +y corner
    [[-12, 12], 2, 90, 180],                 // opening corner
    [[-12, -12], 2, 180, 270],               // opening corner
    [[10, -19], 5, 90, 0],                   // opening's -y blend
    [[18.196, -19.238], 3.204, 175.74, 189.4],
    [[16, -19.5], 1, 195.3, 270],
    [[18, -21.5], 1, 90, 0],                 // E1 inner corner
    [[18, -27.5], 1, 0, -90]                 // E1 outer corner
];

function profile_points() = [for (a = ARCS) each arc(a[0], a[1], a[2], a[3])];

module profile_2d() polygon(profile_points());

// Revised: W1's half-width at the slip clearance, and the ring's outer half-width.
function opening_half() = fit_bore(C504[0], FIT_SLIP) / 2;
function opening_r()    = C504[1] + opening_half() - C504[0] / 2;   // the tube's corner, grown alike
function ring_half()    = opening_half() + RING_WALL;
function bracket_height() = HEIGHT;   // along the tube
function bracket_end()    = RING_END; // the blocks' +x face, which the board's back bears on
function bracket_hole()   = [HOLE_Y, HOLE_Z];   // H1's centres: +-y, and z along the tube
function bracket_half_w() = max([for (p = profile_points()) abs(p.y)]);   // E1's and E2's outer faces

// Revised: the reference's profile, the ring grown to RING_WALL round W1, and
// W1 redrawn, open on +x.
module ring_2d() difference() {
    union() {
        profile_2d();
        translate([-ring_half(), -ring_half()])
            offset(r = 2) offset(delta = -2) square([RING_END + ring_half(), 2 * ring_half()]);
    }
    translate([-opening_half(), -opening_half()])
        offset(r = opening_r()) offset(delta = -opening_r()) square([RING_END + opening_half() + 10, 2 * opening_half()]);
}

// SEAT: the flats of ring_2d() at RING_END, found by a SEAT_SLICE-thin slice there and stretched back
// along -x to SEAT_RELIEF (and a lap into the cut-back plan), so each stands square-edged.
module seat_2d() let(depth = SEAT_RELIEF + JOINT_LAP)
    translate([RING_END, 0]) scale([depth / SEAT_SLICE, 1]) translate([-RING_END, 0])
        intersection() {
            ring_2d();
            translate([RING_END - SEAT_SLICE, -2 * ring_half()]) square([SEAT_SLICE, 4 * ring_half()]);
        }

// Revised: ring_2d() cut back SEAT_RELIEF from RING_END, and the seat's flats on it.
module revised_2d() union() {
    intersection() {
        ring_2d();
        translate([-2 * ring_half(), -2 * ring_half()]) square([2 * ring_half() + RING_END - SEAT_RELIEF, 4 * ring_half()]);
    }
    seat_2d();
}

module plan_2d() if (config == "revised") revised_2d(); else profile_2d();

// One bolt hole, across a block along x. (Not joints.scad's bolt_hole(): an M3
// tap pilot, sized by HOLE_D.)
module pcb_bolt_hole(y)
    translate([HOLE_X[0], y, HOLE_Z]) rotate([0, 90, 0])
        cylinder(d = HOLE_D, h = HOLE_X[1] - HOLE_X[0]);

// K1 and K2 in the -y arm: rotate([90, 0, 0]) sends joints.scad's -z (into the
// face) to +y and its side slot's +X to +x, with the nut's flats on +-z.
module pinch_cut() let(n = nut_trap_depth(PINCH_SCREW), af = nut_trap_af(PINCH_SCREW),
                       y_in = -opening_half(), y_out = -ring_half(), y_nut = (y_in + y_out) / 2 - n / 2) {
    assert(y_nut - y_out >= JOINT_MIN_WALL && y_in - (y_nut + n) >= JOINT_MIN_WALL - 1e-9,
           "the pinch's nut leaves under 1 of the arm's wall");
    assert(HOLE_Z - af / 2 >= JOINT_MIN_WALL && HEIGHT - HOLE_Z - af / 2 >= JOINT_MIN_WALL,
           "the pinch's nut leaves under 1 above or below it");
    translate([PINCH_X, y_out, HOLE_Z]) rotate([90, 0, 0]) bolt_hole(PINCH_SCREW, RING_WALL + 1, head = "none");
    translate([PINCH_X, y_nut, HOLE_Z]) rotate([90, 0, 0]) nut_trap(PINCH_SCREW, n, RING_END - PINCH_X + 1);
}

module pcb_bracket()
    difference() {
        linear_extrude(HEIGHT) plan_2d();
        for (s = [-1, 1]) pcb_bolt_hole(s * HOLE_Y);
        if (config == "revised") pinch_cut();
    }

if (layer == "plate") plan_2d();
else pcb_bracket();
