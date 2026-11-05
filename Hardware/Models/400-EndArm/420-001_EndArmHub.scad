// #420-001 End Arm Hub — parametric source.
// The printed structure at the elbow: it carries the 6703 that the strake tube
// turns in (008.6 step 2), the four M3 all-thread rods threaded into it (008.7
// step 14), the New Belt Pulley's pegs in its back holes (step 8), the two belt
// channels of the internal stage, the End Arm Hub Cap in its open end (step
// 19), and the L3 tube (C-505) on its spigot and in the counterbore round it
// (007.1 § C-505).
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/400-EndArm/), in that mesh's
//                         frame.
//   config = "revised"  — the same part with its print fits drawn (FITS).
//
// FRAME. The J3 axis is +Z through the origin, the plate holding the 6703 on
// top (z 4) and the cap's open end at the bottom (z -38). The spigot points
// along +X on z -25, the L3 tube's axis. The reference mesh is already in this
// frame (robot_assembly.scad § End Arm group places the group by it).
//
// CONSTRUCTION. Every feature but the spigot and the counterbore lies square
// to Z, so the body is a stack of 2D layers, each drawn whole and extruded
// once (the mesh-to-scad ladder's rung 1):
//
//     bottom plate  z -38 .. -30   outline - the cap's opening
//     wall          z -30 .. -2    outline - the cavity - the rod holes
//     top plate     z -2 .. 4      outline - the rod holes - the peg holes
//
// The cavity is the bore and the two belt channels, less the front block
// between them; the block's two back corners are rounded by an opening
// (rung 5). The 6703 seat, its chamfer and the lip under it are one revolved
// cutter (rung 4). The tube's counterbore is one 2D section in YZ, cut along
// X (rung 1 on the other axis). The spigot is its 20 x 20 R4 section extruded
// along X and joined to the body; its I-shaped bore is cut after the join, down
// to the counterbore's floor. `layer = "top"`,
// `"wall"` or `"bottom"` draws that layer's profile in 2D, and `"spigot"` the
// spigot's section in YZ, for verification against the mesh's sections
// (scadmesh outline; render.rs --verify does this).
//
// The reference is an export of two closed bodies (Models/README.md § Known
// defects). The first is the hub, solid to its face at x 28.5 behind the
// spigot. The second is the spigot: its tube from x 28.5 to the tip, and an
// I-shaped stub of its bore's section from x 26.5 to 28.5, wholly inside the
// hub. As a solid, the bore is therefore blind at x 28.5, and it is cut so
// here. The hub's face behind the spigot's wall and the stub's faces lie
// inside that solid, where no solid can have a surface, so `dist` from this
// reference to any render charges them up to 3.5. The dist gate is therefore
// held against a derived reference beside it,
// 420-001_EndArmHub.bodies-unioned.stl: each body extracted with
// `scadmesh segment --keep 0` and `--keep 1`, the two imported separately and
// unioned on Manifold (Models/README.md § Known defects records the recipe).
// The four section outlines still read the original.
//
// Measured from the reference with scadmesh planes/slice/arcs/solid along each
// axis. The feature IDs are those of 420-001_EndArmHub.view.json, which labels
// each one on the mesh:
//
//     ID  feature                     value
//     O1  outline                     R25.0 about the axis, tangent lines to the
//                                     front face x 32.5, y +-17.661; z -38 .. 4
//     S1  6703 seat                   Ø23.000, z -0.15 .. 4; a 45 deg chamfer to
//                                     Ø20.0 at z -1.65; lip Ø20.0 to z -2.0
//     P1  peg holes, 4 on the         Ø5.000 at r 14.500, z 0 .. 4
//         diagonals
//     H1  rod holes, 4 on the axes    Ø3.000 at r 15.250, z -30 .. 4; each
//                                     tangent to C1
//     C1  bore                        Ø27.500, z -30 .. -2
//     C2  belt channels, 2            |y| 11.0 .. 13.5, from C1 out through
//                                     the front face, z -30 .. -2
//     C3  front block                 |y| <= 11.0, from C1 to the front face;
//                                     its back corners R2.0, made against a
//                                     circle of r 13.5 before C1 was cut (the
//                                     tangent round against C1 left 0.30)
//     B1  cap opening                 Ø45.000, cut by a flat at x 19.500,
//                                     z -38 .. -30
//     T1  tube counterbore            22.0 x 22.0 square about the tube axis,
//                                     z -36 .. -14, from x 28.5 out through the
//                                     front face; from each channel's foot a
//                                     slope down to its bottom corner
//     T2  spigot                      20.0 x 20.0, R4.0 corners, about the tube
//                                     axis (z -25), from the counterbore's
//                                     floor at x 28.5 to the tip at 44.5
//     T3  spigot's bore               an I: slots 12.7 wide and 1.302 tall at
//                                     its top and bottom, joined by a waist
//                                     6.0 wide over z -22 .. -28 with 45 deg
//                                     tapers; from the tip to x 28.5
//
// FITS (../print_fit.scad), revised only:
//
//     S1, on the 6703's Ø23 OD                   press; its floor is a face contact
//     T2, in the C-505 tube's 20.07 bore         press
//     T1, round the C-505 tube's 22.0 OD         press
//     B1, round the End Arm Hub Cap's outline    slip (two printed parts)
//     K1, round the L3 Pinch Pad                 slip (two printed parts)
//     K2, K3, the M3 nut and set screw           slip (joints.scad)
//
// P1 takes the New Belt Pulley's pegs: their slip fit is drawn on the pegs
// (410-002), so the holes keep their size. The M3 all-thread runs through H1
// to its nut in the Cap (#420-002; 008.7): in the top plate (z -2 .. 4) H1
// is at slip; in the wall below, tangent to C1, it keeps the reference's Ø3.0,
// which cannot grow without opening into the bore, and the rod passes it line
// to line.
//
// PINCH (revised only; specs/004.1 row 18). The counterbore's floor at x 28.5
// is L3's length datum and does not move. The tube is held on the spigot by
// one M3 x 4 flat-point set screw driven up from below, through an M3 nut,
// onto the L3 Pinch Pad (#420-004), which presses the tube's bottom wall onto
// the spigot. The tube's sides and top are the stage-2 belts' lanes (C2), so
// below is the only side a screw reaches. Each piece is a joints.scad cutter:
//
//     K1  pad pocket   PAD at the slip clearance, under the counterbore, from
//                      x 28.65 out through the front face, so the pad slides
//                      in from the front; 1.0 of lip below it. It runs through
//                      because an M3 screw at the slip clearance does not fit
//                      between the datum floor and a 1.0 front wall
//     K2  nut trap     nut_trap(), from the hub's bottom face down, its side
//                      slot out of the boss's +Y face
//     K3  screw hole   bolt_hole(), from the boss's face up into K1
//     K4  boss         BOSS, below the bottom plate, 1.0 round K2; it stands
//                      out 1.9 past the front face, under the tube
//
// The walls are asserted. The boss's face (z -41.56) stays 1.44 inside the
// forearm skin's envelope (robot_assembly.scad ENV_L3_SKIN). The hub prints
// with its top face (z 4) on the bed, so the boss is printed last; the
// spigot needs support in either orientation.

include <../joints.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// What to draw: the part, one layer's 2D profile, or the spigot's section
layer = "part"; // [part, top, wall, bottom, spigot]

/* [Hidden] */
$fn = 180;
epsilon = 0.01;

OUTLINE    = [25.000, 32.500, 17.661];   // O1: back radius, front face x, front face's half-width
Z          = [-38.000, -30.000, -2.000, 4.000];   // bottom, cavity's floor, plate's underside, top
SEAT       = [23.000, -0.150, 20.000, -1.650];    // S1: Ø, its floor z, lip Ø, the chamfer's foot z
PEG_HOLE   = [14.500, 5.000, 0.000];     // P1: centre radius, Ø, floor z
ROD_HOLE   = [15.250, 3.000];            // H1: centre radius, Ø
M3_ROD     = 3.000;                      // the M3 all-thread through H1
BORE_R     = 13.750;                     // C1
CHANNEL    = [11.000, 13.500];           // C2: inner and outer |y|
BLOCK_R    = 2.000;                      // C3's back corners
BLOCK_BACK = 13.500;                     // C3: the circle its rounds were made against
CAP        = [45.000, 19.500];           // B1: Ø, flat x
TUBE       = [-25.000, 28.500, 22.000, -36.000, -14.000];
                                         // T1: axis z, counterbore floor x, width, bottom z, top z
SPIGOT     = [26.500, 44.500, 20.000, 4.000];     // T2: start x (inside the hub, where the
                                                  //     reference's second body starts), tip x,
                                                  //     width, corner R
SPIGOT_BORE = [12.700, 6.350, 1.302, 6.000, 3.000];
                                         // T3: slot width, slot's inner |z|, slot height,
                                         //     waist width, waist half-height
ROD_FN     = 48;                         // H1's facets
C505       = [20.070, 22.000];           // the tube's ID and OD
BEARING_OD = 23.000;                     // 6703
LAP        = 0.005;                      // layers lap this far into each other
PINCH_X    = 30.500;                     // the set screw's axis, along the tube
PAD        = [3.400, 7.000, 0.800];      // #420-004: along X, across Y, thick
BOSS       = [26.600, 34.400, 4.350, -41.560];
                                         // K4: x from, x to, half-width, face z
PINCH_SCREW = "M3";
PINCH_SET_L = 4;                         // the set screw's length, flat point

FITS = fit_clearances(config);

// The pinch's cutters' extents: K1's x and z spans, and K2's top.
function pocket_x()   = [PINCH_X - PAD[0] / 2 - FIT_SLIP, OUTLINE[1] + 1];
function pocket_z()   = [TUBE[3] - (counterbore() - TUBE[2]) / 2 - PAD[2] - FIT_SLIP, TUBE[3] + 0.1];
function trap_top()   = Z[0] - LAP;
function pad_pocket_half_w() = PAD[1] / 2 + FIT_SLIP;

module pinch_walls() let(af = nut_trap_af(PINCH_SCREW), n = nut_trap_depth(PINCH_SCREW)) {
    assert(pocket_z()[0] - Z[0] >= JOINT_MIN_WALL, "the lip under the pad's pocket is under 1");
    assert(pocket_x()[0] > TUBE[1], "the pad's pocket reaches the datum floor");
    assert(PINCH_X - fastener_d(PINCH_SCREW) / 2 - FIT_SLIP >= pocket_x()[0] - 1e-9, "the set screw's tip is not clear inside the pad's pocket");
    assert(PINCH_X - fastener_d(PINCH_SCREW) / 2 >= PINCH_X - PAD[0] / 2 && PINCH_X + PAD[0] / 2 <= OUTLINE[1],
           "the pad does not cover the set screw's tip inside the front face");
    assert(trap_top() - n - BOSS[3] >= JOINT_MIN_WALL, "the boss's floor under the nut is under 1");
    assert(PINCH_X - af / 2 - BOSS[0] >= JOINT_MIN_WALL - 1e-9 && BOSS[1] - PINCH_X - af / 2 >= JOINT_MIN_WALL - 1e-9,
           "the boss's wall beside the nut's flats is under 1");
    assert(BOSS[2] - joint_hex_r(af) >= JOINT_MIN_WALL - 1e-9, "the boss's wall at the nut's corner is under 1");
    assert(BOSS[2] >= pad_pocket_half_w(), "the boss does not floor the pad's pocket");
}

module boss_2d() translate([BOSS[0], -BOSS[2]])
    offset(r = 1) offset(delta = -1) square([BOSS[1] - BOSS[0], 2 * BOSS[2]]);

module pinch_cut() {
    translate([pocket_x()[0], -pad_pocket_half_w(), pocket_z()[0]])
        cube([pocket_x()[1] - pocket_x()[0], 2 * pad_pocket_half_w(), pocket_z()[1] - pocket_z()[0]]);
    translate([PINCH_X, 0, trap_top()]) rotate(90) nut_trap(PINCH_SCREW, nut_trap_depth(PINCH_SCREW), BOSS[2] + 1);
    translate([PINCH_X, 0, BOSS[3]]) mirror([0, 0, 1]) bolt_hole(PINCH_SCREW, pocket_z()[0] - BOSS[3], head = "none");
}

// Where #420-004 and the set screw sit, for the assembly: the pad on the tube's
// bottom face, the screw's tip on the pad, the nut on the trap's floor.
function pinch_pad()      = PAD;
function pinch_pad_at()   = [PINCH_X, 0, TUBE[3] - PAD[2]];
function pinch_screw_at() = pinch_pad_at();
function pinch_nut_at()   = [PINCH_X, 0, trap_top() - nut_trap_depth(PINCH_SCREW)];
function pinch_drawn()    = config == "revised";   // only the revised hub has the pinch
// The front face, for SpanGauge_L3: its x and half-width, and the bottom plate's z span below the cavity.
function hub_front_face() = [OUTLINE[1], OUTLINE[2]];
function hub_bottom_plate() = [Z[0], Z[1]];
module l3_pinch_pad() translate([-PAD[0] / 2, -PAD[1] / 2, 0]) cube(PAD);   // #420-004, in its own frame
module pinch_hardware() {
    translate(pinch_screw_at()) screw(PINCH_SCREW, PINCH_SET_L, head = "none");
    translate(pinch_nut_at()) rotate(90) nut(PINCH_SCREW);
}
function seat_d()      = max(SEAT[0], fit_bore(BEARING_OD, FITS[1]));
function spigot_w()    = min(SPIGOT[2], fit_pin(C505[0], FITS[1]));
function counterbore() = max(TUBE[2], fit_bore(C505[1], FITS[1]));
function cap_grow()    = (fit_bore(CAP[0], FITS[0]) - CAP[0]) / 2;
// H1 in the top plate: revised, the all-thread's slip clearance (it passes to its nut in the Cap).
function top_rod_d()   = config == "revised" ? fit_bore(M3_ROD, FITS[0]) : ROD_HOLE[1];
assert(ROD_HOLE[0] - top_rod_d() / 2 - seat_d() / 2 >= JOINT_MIN_WALL, "H1 in the top plate is under 1 from S1");

module outline_2d() {
    hull() {
        circle(r = OUTLINE[0]);
        translate([OUTLINE[1] - epsilon, -OUTLINE[2]]) square([epsilon, 2 * OUTLINE[2]]);
    }
}

module on_axes()      for (a = [0 : 90 : 270]) rotate(a) children();
module on_diagonals() for (a = [45 : 90 : 315]) rotate(a) children();

// H1. Each hole is tangent to C1, as the reference's are; drawn so, the two
// polygons would share a vertex and the wall would pinch to a line there,
// which is how the reference mesh came to be repaired. Each hole's polygon is
// turned half a facet, so that a flat, not a vertex, faces the bore, and a
// film of 0.003 stays between them.
module rod_holes_2d(d = ROD_HOLE[1])
    on_axes() translate([ROD_HOLE[0], 0]) rotate(180 / ROD_FN) circle(d = d, $fn = ROD_FN);

// C3: the block between the channels, from inside the bore to past the front
// face. Its back corners were rounded against a circle of BLOCK_BACK, inside
// the bore, and the bore cut afterwards, so each round meets the bore at a
// corner rather than running into it.
module block_2d() {
    difference() {
        offset(r = BLOCK_R) offset(r = -BLOCK_R) difference() {
            translate([0, -CHANNEL[0]]) square([OUTLINE[1] + 5, 2 * CHANNEL[0]]);
            circle(r = BLOCK_BACK);
        }
        circle(r = BORE_R);
    }
}

// C1 and C2, less C3.
module cavity_2d() {
    difference() {
        union() {
            circle(r = BORE_R);
            translate([0, -CHANNEL[1]]) square([OUTLINE[1] + 5, 2 * CHANNEL[1]]);
        }
        block_2d();
    }
}

// The top plate's section. `full` adds the seat and the peg holes, which do
// not run through the whole plate and are cut in 3D; the gate's section at
// z 2 has them.
module top_2d(full = false) {
    difference() {
        outline_2d();
        rod_holes_2d(top_rod_d());
        if (full) {
            on_diagonals() translate([PEG_HOLE[0], 0]) circle(d = PEG_HOLE[1], $fn = 60);
            circle(d = seat_d());
        }
    }
}

module wall_2d() difference() { outline_2d(); cavity_2d(); rod_holes_2d(); }

// B1, grown all round by the slip clearance in revised.
module cap_opening_2d() {
    g = cap_grow();
    intersection() {
        circle(d = CAP[0] + 2 * g);
        translate([-50, -50]) square([50 + CAP[1] + g, 100]);
    }
}

module bottom_2d() difference() { outline_2d(); cap_opening_2d(); }

// S1 as one revolved cutter, from the cavity up through the top face.
module seat_cutter() {
    rs = seat_d() / 2;
    rl = SEAT[2] / 2;
    rotate_extrude() polygon([[0, Z[2] - 1], [rl, Z[2] - 1], [rl, SEAT[3]],
                              [rs, SEAT[3] + rs - rl], [rs, Z[3] + 1], [0, Z[3] + 1]]);
}

// The spigot's section in YZ, about the tube axis, as [y, z - axis].
module spigot_2d() {
    w = spigot_w();
    offset(r = SPIGOT[3]) offset(delta = -SPIGOT[3]) square(w, center = true);
}

// T3, symmetric about both axes: the quarter from the slot's outer edge in to
// the waist, mirrored.
module spigot_bore_2d() {
    s = SPIGOT_BORE;
    q = [[s[0] / 2, s[1] + s[2]], [s[0] / 2, s[1]], [s[3] / 2, s[4]]];
    polygon(concat(q, [for (i = [2 : -1 : 0]) [q[i].x, -q[i].y]],
                   [for (p = q) [-p.x, -p.y]], [for (i = [2 : -1 : 0]) [-q[i].x, q[i].y]]));
}

// T1's section in YZ, as [y, z]: the square about the tube axis, grown by
// its fit, and the slope from each channel's foot down to the square's bottom
// corner. Above the channels' foot the cavity is already open, so the
// section runs up the channels' outer walls to the square's top.
module counterbore_2d() {
    c = counterbore() / 2;
    g = (counterbore() - TUBE[2]) / 2;
    polygon([[-c, TUBE[3] - g], [c, TUBE[3] - g], [CHANNEL[1], Z[1]], [CHANNEL[1], TUBE[4] + g],
             [-CHANNEL[1], TUBE[4] + g], [-CHANNEL[1], Z[1]]]);
}

// Extrude a YZ section along +X from x0 to x1.
module along_x(x0, x1) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();

module end_arm_hub() {
    difference() {
        union() {
            difference() {
                union() {
                    translate([0, 0, Z[0]]) linear_extrude(Z[1] - Z[0] + LAP) bottom_2d();
                    translate([0, 0, Z[1]]) linear_extrude(Z[2] - Z[1] + LAP) wall_2d();
                    translate([0, 0, Z[2]]) linear_extrude(Z[3] - Z[2]) top_2d();
                    if (config == "revised") translate([0, 0, BOSS[3]]) linear_extrude(Z[0] - BOSS[3] + LAP) boss_2d();
                }
                if (config == "revised") { pinch_walls(); pinch_cut(); }
                seat_cutter();
                on_diagonals() translate([PEG_HOLE[0], 0, PEG_HOLE[2]])
                    cylinder(d = PEG_HOLE[1], h = Z[3] - PEG_HOLE[2] + 1, $fn = 60);
                along_x(TUBE[1], OUTLINE[1] + 1) counterbore_2d();
            }
            along_x(SPIGOT[0], SPIGOT[1]) translate([0, TUBE[0]]) spigot_2d();
        }
        along_x(TUBE[1], SPIGOT[1] + 1) translate([0, TUBE[0]]) spigot_bore_2d();
    }
}

if (layer == "top") top_2d(true);
else if (layer == "wall") wall_2d();
else if (layer == "bottom") bottom_2d();
else if (layer == "spigot") translate([0, TUBE[0]]) difference() { spigot_2d(); spigot_bore_2d(); }
else end_arm_hub();
