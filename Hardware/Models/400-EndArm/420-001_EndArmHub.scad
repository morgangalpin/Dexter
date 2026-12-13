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
// along +X on z -25, the L3 tube's axis (revised: L3_DROP lower, THE L3 AXIS
// below). The reference mesh is already in this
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
// In revised the bottom plate is the Cap's, and the hub's bottom layer is the foot F1 alone, z -36 ..
// -30 (THE CAP'S BAND); C2's outer wall follows the splayed stage-2 strands (THE STRANDS).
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
//                                     tangent to C1 (revised, further out:
//                                     THE RODS)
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
//                                     tapers; from the tip to x 28.5 (revised:
//                                     filled, the spigot solid; CLAMP)
//
// FITS (../print_fit.scad), revised only:
//
//     S1, on the 6703's Ø23 OD                   press; its floor is a face contact
//     T2, in the C-505 tube's 20.07 bore         press
//     T1, round the C-505 tube's 22.0 OD         press
//     F1, in the End Arm Hub Cap's slot          slip (two printed parts; B1 is the Cap's
//                                                in revised, THE CAP'S BAND below)
//     J1, the M3 bolt and nut                    slip (joints.scad)
//     K1, K2, on the C-505 tube's 22.0 outside   slip
//     K3, K4, the M3 bolt and nut                slip (joints.scad)
//     H1, on the M3 all-thread                   slip
//
// P1 takes the New Belt Pulley's pegs: their slip fit is drawn on the pegs
// (410-002), so the holes keep their size. The M3 all-thread runs through H1
// to its nut in the Cap (#420-002; 008.7).
//
// THE RODS, revised only. The four rods stand at ROD_R, further out than the
// reference's r 15.25, where H1 in the wall was tangent to C1 and stood 0.09
// off C2's outer wall. This file owns the radius (rod_r()); the Cap, the New
// Belt Pulley, the code disk and endarm_assembly.scad take it from here. The
// rods pass through the New Belt Pulley's journals, inside the J3 bearings'
// bores (410-002 § THE BEARINGS), which are 6808s so that a ring wide enough
// for H1 and a wall either side of it stands between C1 and the journal's
// outside. ROD_R is where every wall round H1 is JOINT_MIN_WALL or more, each
// asserted where it is drawn: here, H1 to C1, to C2's outer wall and to the
// stage-2 strands' backs (rod_walls()), and to S1, P1, O1 and J1's nut slot
// in the top plate; in the pulley, the journal's skin outside H1; and in the
// Cap, H1 to THE DROP's recess inside it, which sets the least radius, and
// N1 to F1's slot, which sets F1's back face (FOOT).
//
// THE L3 AXIS, revised only. The tube's far end laps Diff Body A's spigot, whose axis stands 0.4665 below
// the reference's T2 (specs/004 § Differential interface). A straight tube cannot fit both, and Body A
// carries the differential and its belts, so the hub gives way: T1, T2, F1's underside and the clamp
// all stand L3_DROP lower, everything keyed to TUBE. The upper belt runs beside K1, and the lower beside
// the tube, so neither moves. K2 under the tube keeps 1.38 to the bottom face. ../robot_assembly.scad
// asserts that Body A's spigot lands on l3_body_a_axis_z() in either config, the axis the revised T1
// stands on.
//
// CLAMP (revised only; specs/004.1 row 18). The counterbore's floor at x 28.5
// is L3's length datum and does not move. The clamp is ../l3_clamp.scad's, the
// one design Diff Body A's end of the tube shares (the brackets K1 and K2, the
// bolt holes K3 and the nut traps K4, their sizes and their walls), drawn in
// the tube's frame (in_tube()): its end on the datum, its nut side up. Here
// the brackets stand out of the front face along +X, K1 above the tube and K2
// below it, and the spigot is solid (T3 is drawn in previous only):
//
//     K1  upper bracket  the hub's, from the front face to x 53.5; its face
//                        FIT_SLIP over the tube's top (z -14.3165), and its
//                        root fillets concave 0.7 into the front face, its
//                        foot at K4's mouth
//     K2  lower bracket  revised, the Cap's (THE CAP'S BAND), drawn from here;
//                        its face FIT_SLIP under the tube's bottom (z -36.6165)
//                        down to the hub's bottom face (z -38.0), which is
//                        l3_clamp.scad's K2 thickness, asserted
//     K3  bolt holes     at x 36.5 and 48.5 on y = 0, from K2's underside up
//                        through the spigot to K4
//
// The stage-2 belts leave C2 at |y| 11.70 and more (BELT_Y: the 40T's teeth,
// strands parallel; they diverge toward the 80T), the upper belt over
// z -12.65 .. -3.65 and the lower over z -29.07 .. -21.57 (BELT_Z), so above
// the tube they run beside K1's sides, 0.70 clear, and nothing runs between
// them; endarm_assembly checks the lanes at the running gap. Below, the
// bolt's head is the lowest point (z -41.5), 1.5 inside the forearm skin's
// envelope (robot_assembly.scad ENV_L3_SKIN, which asserts it).
//
// PRINT. The hub prints with its top face (z 4) on the bed. K1's top face and
// its root fillet stand on support from the bed. The two 1.17 slots the
// tube's walls slide in have no edge to bridge from: K1 lies under the whole
// of the spigot's top face, and K2's face overhangs the spigot from the front
// face alone, so each slot's ceiling is a cantilever 21 .. 26 long. Fill both
// slots with support in a support material (soluble, or a breakaway interface)
// and draw it out through the slots' open sides and tips; the slots' faces
// are the tube's fits, so a same-material support scarring them will not do.

include <../joints.scad>
include <../gt2_pulley.scad>
include <../l3_clamp.scad>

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
ROD_HOLE   = [15.250, 3.000];            // H1: centre radius (previous), Ø
ROD_R      = 17.000;                     // H1's centre radius, revised (THE RODS)
M3_ROD    = 3.000;                      // the M3 all-thread through H1
BORE_R     = 13.750;                     // C1
CHANNEL    = [11.000, 13.500];           // C2: inner and outer |y|
BLOCK_R    = 2.000;                      // C3's back corners
BLOCK_BACK = 13.500;                     // C3: the circle its rounds were made against
CAP        = [45.000, 19.500];           // B1: Ø, flat x
TUBE_REF   = [-25.000, 28.500, 22.000, -36.000, -14.000];
                                         // T1 as measured: axis z, counterbore floor x, width, bottom z, top z
L3_DROP    = 0.4665;                     // revised: how far T1, T2 and the clamp stand below the
                                         //     reference, onto Diff Body A's spigot axis (THE L3 AXIS)
TUBE       = config == "revised" ? TUBE_REF - [L3_DROP, 0, 0, L3_DROP, L3_DROP] : TUBE_REF;
SPIGOT     = [26.500, 44.500, 20.000, 4.000];     // T2: start x (inside the hub, where the
                                                  //     reference's second body starts), tip x,
                                                  //     width, corner R
SPIGOT_BORE = [12.700, 6.350, 1.302, 6.000, 3.000];
                                         // T3: slot width, slot's inner |z|, slot height,
                                         //     waist width, waist half-height
ROD_FN     = 48;                         // H1's facets
C505       = L3C_TUBE;                   // the tube's ID and OD (../l3_clamp.scad)
BEARING_OD = 23.000;                     // 6703
LAP        = 0.005;                      // layers lap this far into each other
BELT_Y     = [11.698, 13.114];           // the stage-2 belts' strands, |y|: their teeth on #421-001's
                                         //     and #421-002's 40T root radius, their backs
                                         //     GT2_BELT_BACK over its tip; the strands parallel to X
BELT_Z     = [[-29.070, -21.570], [-12.650, -3.650]];   // #421-001's belt band and #421-002's, where
                                         //     endarm_assembly.scad's STACK places them (it asserts so)
STAGE2     = [40, 80, 307.500];          // the stage-2 belts' pulleys, J3's and J4's teeth, and J3..J4
                                         //     (specs/003 § Link lengths), which splay the strands
FOOT       = [21.100, TUBE[3]];          // F1, revised: the foot under C3, its back face x (so the Cap
                                         //     keeps 1.05 from F1's slot to the nut on the rod at ROD_R:
                                         //     420-002's assert) and its underside z (T1's bottom);
                                         //     |y| <= CHANNEL[0], on to the datum at TUBE[1]
CHANNEL_WALL = [0.500, 1.000];           // C2's outer wall, revised: it leaves C1 at x [0] and stands
                                         //     [1] off the strands' backs at the front face
CORNER     = ["M3", 40];                 // J1, revised: the corner bolts (007.1 C-631)

FITS = fit_clearances(config);

// THE CLAMP in the tube's frame (../l3_clamp.scad § FRAME): its end on the counterbore's floor, its
// nut side up. The spigot's tip is the clamp's in revised.
module in_tube() translate([TUBE[1], 0, TUBE[0]]) children();
function spigot_tip() = config == "revised" ? TUBE[1] + L3C_SPIGOT_TIP : SPIGOT[1];
function bracket_root() = OUTLINE[1] - LAP - TUBE[1];   // the brackets' root, in the tube's frame
function k2_z()         = [for (z = l3c_k2_z()) TUBE[0] + z];   // K2's underside and face

// K1's root fillet, concave along the front face over K1's top, its foot at K4's mouth.
function k1_root_r() = TUBE[1] + L3C_X[0] - l3c_k4_reach()[0] - OUTLINE[1];

// The hub's own walls round the clamp: K1's root fillet; K2's underside on the hub's bottom face, which
// the Cap's band and K2 share; K1's sides beside the stage-2 belts.
module clamp_walls() {
    in_tube() l3c_walls(bracket_root());
    assert(k1_root_r() > 0, "K1's root fillet reaches K4's mouth");
    assert(abs(k2_z()[0] - Z[0]) < 1e-9, "K2's underside is not the hub's bottom face");
    assert(l3c_hw() + FIT_RUN <= BELT_Y[0], "K1 does not clear the stage-2 belts' teeth by the running gap");
}

module k1_root_fillet() let(r = k1_root_r(), z = TUBE[0] + l3c_k1_z()[1], w = l3c_hw() - L3C_R[1])
    rotate([90, 0, 0]) linear_extrude(2 * w, center = true) difference() {
        translate([OUTLINE[1] - LAP, z - LAP]) square([r + LAP, r + LAP]);
        translate([OUTLINE[1] + r, z + r]) circle(r = r);
    }

// K1 and its fillet; K2 is the Cap's (THE CAP'S BAND, below). K3 and K4.
module brackets() {
    in_tube() l3c_k1(bracket_root());
    k1_root_fillet();
}
module k2() in_tube() l3c_k2(bracket_root());
module clamp_cut() in_tube() l3c_cut();

// For the assemblies: whether the hub has the clamp, the bolts' x, the tube's drilled holes as a
// cutter, the bolts, washers and nuts as K2 and K4 seat them, and the lowest point they reach.
function l3_clamp_drawn() = config == "revised";
function l3_clamp_x()     = [for (x = L3C_X) TUBE[1] + x];
function l3_clamp_low_z() = TUBE[0] + l3c_low_z();
function l3_bracket_half_w() = l3c_hw();   // both brackets', K2's in the hub's bottom plate's band
function l3_belt_lanes()  = [BELT_Y, BELT_Z];
function l3_axis_z()      = TUBE[0];   // the L3 tube's axis (THE L3 AXIS)
// Diff Body A's spigot axis, in either config: the revised T1 is on it, the reference's L3_DROP above it.
function l3_body_a_axis_z() = TUBE_REF[0] - L3_DROP;
function l3_spigot_lap()  = spigot_tip() - TUBE[1];
module l3_tube_holes() in_tube() l3c_tube_holes();
module l3_clamp_hardware() in_tube() l3c_hardware();
module l3_clamp_keys() in_tube() l3c_keys();
// The front face, for SpanGauge_L3: its x and half-width, and the bottom face's band below the cavity (in
// revised, the Cap's).
function hub_front_face() = [OUTLINE[1], OUTLINE[2]];
function hub_bottom_plate() = [Z[0], Z[1]];
function seat_d()      = max(SEAT[0], fit_bore(BEARING_OD, FITS[1]));
function spigot_w()    = min(SPIGOT[2], fit_pin(C505[0], FITS[1]));
function counterbore() = max(TUBE[2], fit_bore(C505[1], FITS[1]));
function cap_grow()    = (fit_bore(CAP[0], FITS[0]) - CAP[0]) / 2;
// The rods' centre radius in configuration cfg (THE RODS). It takes cfg because a file that `use`s this one
// does not set this file's `config`: each passes its own.
function rod_r(cfg)    = cfg == "revised" ? ROD_R : ROD_HOLE[0];
// H1: revised, the all-thread's slip clearance (it passes to its nut in the Cap).
function rod_d()       = config == "revised" ? fit_bore(M3_ROD, FITS[0]) : ROD_HOLE[1];
assert(rod_r(config) - rod_d() / 2 - seat_d() / 2 >= JOINT_MIN_WALL, "H1 in the top plate is under 1 from S1");
assert(norm([rod_r(config), 0] - PEG_HOLE[0] * [cos(45), sin(45)]) - rod_d() / 2 - PEG_HOLE[1] / 2 >= JOINT_MIN_WALL,
       "H1 in the top plate is under 1 from P1");
assert(OUTLINE[0] - rod_r(config) - rod_d() / 2 >= JOINT_MIN_WALL, "H1 is under 1 from O1");

module outline_2d() {
    hull() {
        circle(r = OUTLINE[0]);
        translate([OUTLINE[1] - epsilon, -OUTLINE[2]]) square([epsilon, 2 * OUTLINE[2]]);
    }
}

module on_axes()      for (a = [0 : 90 : 270]) rotate(a) children();
module on_diagonals() for (a = [45 : 90 : 315]) rotate(a) children();

// H1. In previous each hole is tangent to C1, as the reference's are; drawn
// so, the two polygons would share a vertex and the wall would pinch to a line
// there, which is how the reference mesh came to be repaired. Each hole's
// polygon is turned half a facet, so that a flat, not a vertex, faces the
// bore, and a film of 0.003 stays between them. In revised the holes stand
// off C1 (THE RODS).
module rod_holes_2d(d = rod_d())
    on_axes() translate([rod_r(config), 0]) rotate(180 / ROD_FN) circle(d = d, $fn = ROD_FN);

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
            channels_2d();
        }
        block_2d();
    }
}

// THE STRANDS. Each stage-2 belt runs from its 40T in C1 to its 80T on J4, so its strands splay out from J3
// by stage2_splay(): each is the line tangent to a circle about J3 (BELT_Y's radius: the teeth's, or the
// back's), turned out by that angle. strand_y() is a strand's |y| at x.
function stage2_splay() = asin((gt2_pitch_r(STAGE2[1]) - gt2_pitch_r(STAGE2[0])) / STAGE2[2]);
function strand_y(r, x) = let(a = stage2_splay()) (r + x * sin(a)) / cos(a);

// C2's outer wall, revised: the line from C1 at x CHANNEL_WALL[0] to the front face, CHANNEL_WALL[1] off the
// strands' backs there, square to the wall. wall_a() and wall_f() are its ends, wall_y() its |y| at x, and
// wall_gap() a strand's back to it at x, square to the wall. Between C1 and the front face the gap runs
// linearly between its ends' values, and round the 40T C1 holds it at BORE_R less the back's radius.
function wall_a() = [CHANNEL_WALL[0], sqrt(BORE_R * BORE_R - CHANNEL_WALL[0] * CHANNEL_WALL[0])];
function wall_slope(y) = (y - wall_a().y) / (OUTLINE[1] - wall_a().x);
function wall_f() = let(y = strand_y(BELT_Y[1], OUTLINE[1]) + CHANNEL_WALL[1], s = wall_slope(y))
    [OUTLINE[1], strand_y(BELT_Y[1], OUTLINE[1]) + CHANNEL_WALL[1] * sqrt(1 + s * s)];
function wall_y(x) = wall_a().y + wall_slope(wall_f().y) * (x - wall_a().x);
function wall_gap(x) = let(s = wall_slope(wall_f().y)) (wall_y(x) - strand_y(BELT_Y[1], x)) / sqrt(1 + s * s);

// C2: in previous the reference's |y| <= CHANNEL[1]; in revised out to the wall above.
module channels_2d() let(e = OUTLINE[1] + 5, a = wall_a())
    if (config == "revised") polygon([[0, -a.y], [a.x, -a.y], [e, -wall_y(e)], [e, wall_y(e)], [a.x, a.y], [0, a.y]]);
    else translate([0, -CHANNEL[1]]) square([e, 2 * CHANNEL[1]]);

// The strands' clearances, revised: each back to C2's outer wall at both its ends and to C1 round the 40T; each
// row of teeth to C3's side where C3's back meets it. The running gap is the least; CHANNEL_WALL[1] the aim.
function block_back_x() = sqrt(BLOCK_BACK * BLOCK_BACK - CHANNEL[0] * CHANNEL[0]);
function strand_gaps() = [wall_gap(wall_a().x), wall_gap(OUTLINE[1]), BORE_R - BELT_Y[1],
                          (strand_y(BELT_Y[0], block_back_x()) - CHANNEL[0]) * cos(stage2_splay())];
module channel_walls() let(g = strand_gaps()) {
    for (k = [0 : 3]) assert(g[k] > FIT_RUN, str("a stage-2 strand runs ", g[k], " off C2's wall, C1 or C3, not over ", FIT_RUN));
    assert(OUTLINE[2] - wall_f().y >= JOINT_MIN_WALL, "C2's outer wall at the front face is under 1");
    echo(hub_strand_gaps = g, hub_wall_at_front_face = OUTLINE[2] - wall_f().y);
}

// THE RODS' walls round H1 in the wall layer, on +Y (-Y mirrors it), revised: to C2's outer wall (the segment
// wall_a() .. wall_f()), to C1, and to the stage-2 strand's back, the line tangent to BELT_Y[1]'s circle and
// turned out by stage2_splay(), which passes H1 on its straight run (its tangent point is behind x 0).
function seg_dist(p, a, b) = let(t = max(0, min(1, (p - a) * (b - a) / ((b - a) * (b - a))))) norm(p - (a + t * (b - a)));
function rod_wall_widths() = let(r = rod_r(config), h = rod_d() / 2)
    [seg_dist([0, r], wall_a(), wall_f()) - h, r - h - BORE_R, r * cos(stage2_splay()) - BELT_Y[1] - h];
module rod_walls() let(w = rod_wall_widths())
    for (k = [0 : 2]) assert(w[k] >= JOINT_MIN_WALL,
        str("THE RODS' wall ", ["H1 to C2's outer wall", "H1 to C1", "H1 to the strands' backs"][k], " is ", w[k], ", under 1"));

// The top plate's section. `full` adds the seat and the peg holes, which do
// not run through the whole plate and are cut in 3D; the gate's section at
// z 2 has them.
module top_2d(full = false) {
    difference() {
        outline_2d();
        rod_holes_2d();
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

// The bottom layer: in previous the plate round B1; in revised F1 alone, the foot's plan.
module bottom_2d() if (config == "revised") translate([FOOT[0], -CHANNEL[0]]) square([TUBE[1] - FOOT[0], 2 * CHANNEL[0]]);
    else difference() { outline_2d(); cap_opening_2d(); }

// THE CAP'S BAND, revised. The Cap (#420-002) is the hub's whole bottom face, z Z[0] .. Z[1]: the outline,
// with K2 standing out of its front face. The hub keeps F1 under C3, which stands in the Cap's slot (cap_cuts)
// and keys the Cap in x and y. Two corner bolts J1 hold the Cap to the hub beside the L3 tube, besides the
// four rods and K3. The hub owns the band's geometry; the Cap draws it in its own frame (its cap_frame() in
// endarm_assembly.scad is this frame's inverse).
//
// J1. Each bolt stands as far toward the front face as its walls allow: its head inside the outline's side,
// on the Cap's plain face, and its hole JOINT_MIN_WALL off C2's outer wall. It passes up the side wall into
// a nut in a side slot in the top plate, open on the outline's side; the slot's floor stands JOINT_MIN_WALL
// over C2's ceiling, which the nut's inner corners reach over. side_n() is the outline's side on +Y: its
// outward normal's angle, and its distance from J3.
function side_n() = let(p = [OUTLINE[1], OUTLINE[2]]) atan2(p.y, p.x) + acos(OUTLINE[0] / norm(p));
function corner_r() = [fastener_head_d(CORNER[0]) / 2, fastener_clear_d(CORNER[0]) / 2 + JOINT_MIN_WALL];
// The bolt on +Y: n.c = OUTLINE[0] - its head's radius, m.(c - a) = its hole's radius and the wall, for the
// side's normal n and the channel wall's m.
function corner_at() = let(b = side_n(), n = [cos(b), sin(b)], a = wall_a(), f = wall_f(), t = (f - a) / norm(f - a),
        m = [-t.y, t.x], r = corner_r(), k = [OUTLINE[0] - r[0], r[1] + m * a], det = n.x * m.y - n.y * m.x)
    [(k[0] * m.y - n.y * k[1]) / det, (n.x * k[1] - k[0] * m.x) / det];
function corner_nut_z() = Z[2] + JOINT_MIN_WALL;                        // the nut's seat, the slot's floor
function corner_tip_z() = Z[0] + CORNER[1];
function corner_slot_len() = OUTLINE[0] - [cos(side_n()), sin(side_n())] * corner_at();
module on_corners() {
    translate(corner_at()) rotate(side_n()) children();
    mirror([0, 1, 0]) translate(corner_at()) rotate(side_n()) children();
}
module corner_walls() let(c = corner_at(), s = CORNER[0], top = corner_nut_z() + nut_trap_depth(s), hr = joint_hex_r(nut_trap_af(s))) {
    assert(corner_tip_z() >= corner_nut_z() + fastener_nut_h(s) + fastener_pitch(s) - 1e-9,
           str("an ", s, " x ", CORNER[1], " does not reach a thread through J1's nut"));
    assert(Z[3] - corner_tip_z() - FIT_SLIP >= JOINT_MIN_WALL && Z[3] - top >= JOINT_MIN_WALL, "J1's roof is under 1");
    assert(norm(c) - hr - seat_d() / 2 >= JOINT_MIN_WALL, "J1's nut slot is under 1 from S1");
    assert(norm(c - PEG_HOLE[0] * [cos(45), sin(45)]) - hr - PEG_HOLE[1] / 2 >= JOINT_MIN_WALL, "J1's nut slot is under 1 from P1");
    assert(norm(c - [0, rod_r(config)]) - hr - rod_d() / 2 >= JOINT_MIN_WALL, "J1's nut slot is under 1 from H1");
    assert(corner_slot_len() - corner_r()[1] >= -1e-9 && corner_r()[0] - fastener_clear_d(s) / 2 >= JOINT_MIN_WALL,
           "J1's hole is under 1 from the outline");
    echo(hub_corner_bolts = c, hub_corner_head_to_outline = corner_slot_len() - corner_r()[0]);
}
// J1 in the hub: the hole from the bottom face up past the bolt's tip, and the nut's slot.
module corner_cuts() let(s = CORNER[0]) on_corners() {
    translate([0, 0, corner_tip_z() + FIT_SLIP]) bolt_hole(s, corner_tip_z() + FIT_SLIP - Z[1] + 1, head = "none");
    translate([0, 0, corner_nut_z() + nut_trap_depth(s)]) nut_trap(s, nut_trap_depth(s), corner_slot_len() + 1);
}

// The Cap's cuts in the band, in this frame: F1's slot at the slip fit, open through the front face, its
// floor K2's face; K3; and J1's holes.
module cap_cuts() let(g = FIT_SLIP, z = k2_z()[1]) {
    translate([FOOT[0] - g, -CHANNEL[0] - g, z]) cube([OUTLINE[1] + 1 - FOOT[0] + g, 2 * (CHANNEL[0] + g), Z[1] + 1 - z]);
    clamp_cut();
    on_corners() translate([0, 0, Z[1] + 1]) bolt_hole(CORNER[0], Z[1] - Z[0] + 2, head = "none");
}
module cap_k2() k2();
module hub_outline_2d() outline_2d();
// J1's bolts and nuts, as the hub and the Cap seat them: each head on the Cap's plain face.
module corner_hardware() let(s = CORNER[0]) on_corners() {
    translate([0, 0, Z[0]]) mirror([0, 0, 1]) screw(s, CORNER[1]);
    translate([0, 0, corner_nut_z()]) nut(s);
}
function cap_foot_slot_x() = FOOT[0] - FIT_SLIP;   // the slot's back face, for the Cap's wall checks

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
                    let(z0 = config == "revised" ? FOOT[1] : Z[0])
                        translate([0, 0, z0]) linear_extrude(Z[1] - z0 + LAP) bottom_2d();
                    translate([0, 0, Z[1]]) linear_extrude(Z[2] - Z[1] + LAP) wall_2d();
                    translate([0, 0, Z[2]]) linear_extrude(Z[3] - Z[2]) top_2d();
                    if (config == "revised") brackets();
                }
                seat_cutter();
                on_diagonals() translate([PEG_HOLE[0], 0, PEG_HOLE[2]])
                    cylinder(d = PEG_HOLE[1], h = Z[3] - PEG_HOLE[2] + 1, $fn = 60);
                along_x(TUBE[1], OUTLINE[1] + 1) counterbore_2d();
            }
            along_x(SPIGOT[0], spigot_tip()) translate([0, TUBE[0]]) spigot_2d();
        }
        // T3, previous only: revised, the spigot is solid (CLAMP).
        if (config != "revised") along_x(TUBE[1], spigot_tip() + 1) translate([0, TUBE[0]]) spigot_bore_2d();
        if (config == "revised") { clamp_walls(); channel_walls(); rod_walls(); corner_walls(); clamp_cut(); corner_cuts(); }
    }
}

if (layer == "top") top_2d(true);
else if (layer == "wall") wall_2d();
else if (layer == "bottom") bottom_2d();
else if (layer == "spigot") translate([0, TUBE[0]]) difference() { spigot_2d(); if (config != "revised") spigot_bore_2d(); }
else end_arm_hub();
