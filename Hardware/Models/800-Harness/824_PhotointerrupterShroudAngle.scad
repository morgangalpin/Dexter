// #824 Photointerrupter Shroud (Angle) — parametric source.
// Straddles the rim of J4's code disk and holds J4's emitter and detector
// facing each other across it. The 115 slots of J4 are cut into #730-002
// (Diff Body B)'s rim (specs/004 § Differential interface), so there is no
// disk part: the rim runs in the channel under this shroud's body. Two
// pegs stand below the shroud and locate it in #730-001 (Diff Body A)'s two
// pin holes, PIN_POS; in "previous" their holes take #19 nails.
//
// This shroud holds J4's upper two T-1 packages; Body A holds the lower two,
// in seats under B1 that it places by angle_shroud_beams() below.
//
//   config = "previous" — faithful recreation of the reference mesh
//                         (../Reference/meshes/800-Harness/).
//   config = "revised"  — the T-1 package seats opened by FIT_PRESS and the
//                         pegs narrowed by FIT_SLIP; see FITS. The nails go:
//                         two M2 x 30 socket-head screws (S1) hold the
//                         shroud down, each through a boss on the foot and
//                         through Body A into an M2 nut trapped in its L3
//                         bracket K1's pad, so that they also tie both
//                         brackets' pads to Body A (CR-3A21; specs/004.1;
//                         730-001 § THE TIE). L1 and L3's inner radius
//                         opens to the running clearance off Body B's rim.
//                         The foot rises onto the pad that roots Body A's L3
//                         bracket K2 (see REVISED FOOT).
//
// FRAME. The reference's own. The rim's axis is parallel to z, through
// (x 12.05, y 0); r below is the radius about it. The shroud is a band that
// wraps part-way round the rim on the -x side, symmetric about y = 0.
//
// Measured from the reference (scadmesh planes/slice/arcs/solid); feature IDs
// as in 824_PhotointerrupterShroudAngle.view.json:
//
//     ID  feature              value                                z span
//     L1  foot layer           inner r 29.95; outer a tangent-line
//                              polygon: R1 end rounds at (-16.18, +-12.59),
//                              tangent lines to (-22.955, +-12.229), 45 deg
//                              chamfers to (-23.96, +-11.0), flat x -23.96   0 .. 0.75
//     L2  outer cone           L1 cut by a 45 deg cone, r 32.64 to 31.65     0.75 .. 1.75
//     L3  rim wall             inner r 29.95, outer r 31.65, R1 ends         1.75 .. 2.5
//     L4  body, rim side       inner r 24.44, outer r 31.65; the tangent
//                              line goes on to (-14.388, +-13.983), flat
//                              y +-13.983, R2 inner corners at
//                              (-11.483, +-11.983)                           2.5 .. 4.25
//     L5  outer chamfer        as L4, outer r 31.65 to 29.9 at 45 deg        4.25 .. 6.0
//     L6  body, top            as L4, outer r 29.9                           6.0 .. 7.5
//     P1  pegs                 at (-20.581, +-4.0): 45 deg chamfer Ø3.0
//                              to Ø4.0, then Ø4.0                            -2.5 .. 0
//     N1  nail holes           Ø1.0 through each peg and the foot            -2.5 .. 1.1
//                              ("previous" only)
//     S1  screw bosses         "revised" only: r 3.5 at (-20.76, +-8.5),
//                              the M2 clearance hole through each          0 .. 3.0
//     B1  beam bores           at (-12.986, +-8.711) on r 26.5, along z; the
//                              frame's x points in at the rim's axis (the
//                              flat's normal is radial, at +-19.2 deg to x):
//                              radial slit 0.5 wide, 2.7 long             2.5 .. 3.053
//                              cone Ø2.7 to Ø2.82                         3.053 .. 3.248
//                              cone Ø2.82 to Ø2.94                        3.248 .. 3.371
//                              cone Ø2.94 to Ø3.0                         3.371 .. 3.5
//                              Ø3.0                                       3.5 .. 6.0
//                              Ø4.0 cut flat at 1.5 in                    6.0 .. 7.5
//
// CONSTRUCTION. Profile per layer along z, the rim's axis: each layer's whole
// x-y section (outline arcs about the axis) extruded over its z span; L2 and
// L5 are their section cut by a cone about the axis. The beam bores are cut
// once through every layer (../photo_shroud.scad, beam_bore), N1 along z.
//
// REVISED FOOT. Body A's K2 pad (730-001's body_a_k2_pad()) stands FOOT_Z
// proud of its top face over the whole of the foot's plan: the pad runs from
// the arm's step, where L1's flat lies, in to an arc just outside the rim
// channel, and its outline is the arm's, which L1's tangent lines follow. So
// in "revised" L1 .. L3 give way to one slab of L1's section, FOOT_Z ..
// FOOT_Z + FOOT_T, its underside on the pad and its top lapped into L4's
// underside. The pegs run on up through the pad's U-slots to the slab, and
// the bosses stand from it to the same BOSS_TOP, so the screws, Body A's nut
// traps and everything from L4 up (the beams, the T-1 seats) stay where they
// are.
//
// FITS (../print_fit.scad):
//   - B1 Ø3.0 holds a T-1 package body (../photo_shroud.scad, T1_BODY_D) line
//     to line, and its flat at 1.5 keys the flange's flat line to line. Both
//     are opened by FIT_PRESS in "revised": Ø3.1 and the flat at 1.55. The
//     Ø4.0 round of the counterbore is clearance round the flange
//     (photo_shroud.scad) and keeps its size. The aperture (slit, cone start
//     Ø2.7) is optics, not a fit.
//   - N1 Ø1.0 takes a #19 nail (Ø1.07): an intended drive fit ("previous").
//   - P1 locates in #730-001's Ø3.99 pin holes (PIN in
//     ../700-Differential/730-001_DiffBodyA.scad), printed against printed:
//     FIT_SLIP in "revised", Ø3.69, its 45 deg lead-in kept 0.5 deep.
//   - S1's hole is joints.scad's M2 clearance (FIT_SLIP). Body A's nut trap,
//     in its K1 pad, closes the joint; its grip is the boss (BOSS_TOP) and
//     Body A from its K2 pad down to the nut (730-001's body_a_shroud_grip()).
//   - L1 and L3's inner radius R_IN1 stands FIT_RUN off Body B's rim (r
//     29.4925), which turns under it. Body A seats this frame 0.010 off the
//     rim's axis (AXIS against angle_shroud_at() in 730-001), so R_IN1 is
//     the rim, the running clearance and that offset, rounded up.
//   - L4 .. L6's inner radius R_IN2 stands FIT_RUN off Body B's r 24.000
//     collar (730-002's COLLAR), which turns inside it, with the same offset.
//   - L1's flat lies on Body A's step, where the pad ends and the L3
//     bracket K2 roots with its long edges rounded; in "revised" it stands
//     FIT_SLIP in from it (FLAT_IN), so the foot's edge does not overhang
//     the rounds.
//
// WALLS. S1's hole leaves 1.5 to P1's peg and 2.7 to the rim channel; the
// boss is 2.35 round it and 1.47 over the pad. The revised foot is FOOT_T
// thick. Asserted below. The skin between B1's body run and
// R_IN2 is 0.43 in "revised" (0.56 in the reference): B1 must stay on the
// slot track's radius and R_IN2 on the collar's running clearance, so it is
// recorded rather than asserted (specs/009, DC-22).

include <../joints.scad>     // the fastener library; it includes print_fit.scad
include <photo_shroud.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// 2D layer to draw alone, for outline checks; "part" draws the part
layer = "part"; // [part, l1, l2, l3, l4, l5, l6]

/* [Hidden] */
$fn = 96;
LAP     = 0.005;
AXIS    = [12.050, 0];                // the rim's axis, parallel to z
R_IN1   = config == "previous" ? 29.950 : 30.010;   // L1, L3; see FITS
R_IN2   = config == "previous" ? 24.440 : 24.520;   // L4 .. L6; see FITS
R_OUT   = 31.650;                     // L3, L4, L5 base
R_CONE  = 32.640;                     // L2 base
R_TOP   = 29.900;                     // L6
END_R1  = [-16.180, 12.590];          // L1 .. L3 end round centre (R1)
CORNER  = [-22.955, 12.229];          // L1 tangent line meets the chamfer
FLAT_X  = -23.960;                    // L1 flat; chamfer ends at y +-11.0
FLAT_IN = config == "previous" ? 0 : fit_clearances(config)[0];   // see FITS
LINE_END = [-14.388, 13.983];         // L4 .. L6 tangent line meets the flat
R2_AT   = [-11.483, 11.983];          // L4 .. L6 inner corner round (R2)
Z       = [0, 0.75, 1.75, 2.5, 4.25, 6.0, 7.5];   // layer breaks
// The revised foot's underside, on #730-001's K2 pad (l3_k2_face_z() - H there,
// which asserts it), and its thickness, up past L4's underside.
FOOT_Z  = config == "previous" ? 0 : 1.5335;
FOOT_T  = 1.000;
PEG_AT  = [-20.581, 4.0];
PEG_Z   = [-2.5, -2.0, FOOT_Z];
PIN_HOLE_D = 3.990;                   // #730-001's PIN[0], the pegs' mate
PEG_D   = config == "previous" ? 4.0 : fit_pin(PIN_HOLE_D, fit_clearances(config)[0]);
NAIL_D  = 1.0;
BORE_AT = [-12.986, 8.711];
BEAM_SEATS = fit_clearances(config)[1];
BEAM    = [[2.4, 3.053, "slit", 2.7, 0.5],
           [3.053, 3.248, "cone", 2.7, 2.82],
           [3.248, 3.371, "cone", 2.82, 2.94],
           [3.371, 3.5, "cone", 2.94, fit_bore(T1_BODY_D, BEAM_SEATS)],
           [3.5, 6.0, "round", fit_bore(T1_BODY_D, BEAM_SEATS)],
           [6.0, 7.6, "flat", 4.0, 1.5 + BEAM_SEATS]];

// S1, "revised": the hold-down screws, M2 x 30 socket heads, each through a
// boss on the foot and the whole of Body A, its K2 pad to its K1 pad, into a
// nut Body A traps in K1's pad: they tie both L3 clamp brackets' pads to Body
// A (730-001 § THE TIE). Body A sets the grip (body_a_shroud_grip()).
BOLT_SIZE = "M2";
BOLT_L    = 30;
BOLT_AT   = [-20.760, 8.500];         // in this frame, mirrored to -y
BOSS_R    = 3.500;
BOSS_TOP  = 3.000;                    // the screw head's seat, over the foot's underside
RIM_R     = 29.4925;                  // #730-002's RIM_OD, which turns in L1 .. L3
COLLAR_R  = 24.000;                  // #730-002's COLLAR, which turns inside L4 .. L6

// What Body A (#730-001) and the assembly read: the pegs' axis, the beam
// bores' axes, and the screws, each in this frame, whose z = 0 sits on Body
// A's top face.
function angle_shroud_peg_at()   = PEG_AT;
function angle_shroud_beams()    = [for (s = [-1, 1]) [BORE_AT[0], s * BORE_AT.y]];
function angle_shroud_bolts()    = [for (s = [-1, 1]) [BOLT_AT[0], s * BOLT_AT.y]];
function angle_shroud_bolt()     = [BOLT_SIZE, BOLT_L, BOSS_TOP];
function angle_shroud_foot_z()   = FOOT_Z;   // the foot's underside, over Body A's top face

// Walls S1 leaves, and the rim's running clearance (with Body A's 0.010 seat
// offset off AXIS).
S1_CLEAR_R = fastener_clear_d(BOLT_SIZE) / 2;
assert(config == "previous" || norm(BOLT_AT - [PEG_AT[0], PEG_AT.y]) - S1_CLEAR_R - PEG_D / 2 >= JOINT_MIN_WALL,
       "S1's hole is too close to P1's peg");
assert(config == "previous" || norm(BOLT_AT - AXIS) - S1_CLEAR_R - R_IN1 >= JOINT_MIN_WALL,
       "S1's hole is too close to the rim channel");
assert(config == "previous" || BOSS_R - S1_CLEAR_R >= JOINT_MIN_WALL, "S1's boss is too thin");
assert(config == "previous" || R_IN1 - 0.010 - RIM_R >= FIT_RUN, "L1 rubs Body B's rim");
assert(config == "previous" || R_IN2 - 0.010 - COLLAR_R >= FIT_RUN, "L4 rubs Body B's collar");
assert(config == "previous" || norm(BOLT_AT - AXIS) - fastener_head_d(BOLT_SIZE) / 2 >= R_OUT,
       "S1's head lands on L4");
assert(config == "previous" || FOOT_T >= JOINT_MIN_WALL, "the foot is too thin");
assert(config == "previous" || FOOT_Z + FOOT_T >= Z[3], "the foot falls short of L4's underside");
assert(config == "previous" || BOSS_TOP - FOOT_Z >= JOINT_MIN_WALL, "S1's boss is too thin over the pad");

module rim_circle(r) translate(AXIS) circle(r = r, $fn = 720);

// The tangent-line outline shared by L1 .. L3, before the rim is cut away.
// In "revised" the flat stands FLAT_IN in from the reference's, its chamfers
// cut back along their own lines.
module foot_2d() let(x = FLAT_X + FLAT_IN, y = CORNER.y + (11.0 - CORNER.y) * (x - CORNER[0]) / (FLAT_X - CORNER[0]))
hull() {
    for (s = [-1, 1]) translate([END_R1[0], s * END_R1[1]]) circle(r = 1);
    polygon([[CORNER[0], CORNER.y], [CORNER[0], -CORNER.y], [x, -y], [x, y]]);
}

module foot_section_2d(r_out) difference() {
    intersection() { foot_2d(); rim_circle(r_out); }
    rim_circle(R_IN1);
}

// L4 .. L6's section with outer radius r_out.
module body_section_2d(r_out) difference() {
    intersection() {
        hull() {
            for (s = [-1, 1]) translate([R2_AT[0], s * R2_AT.y]) circle(r = 2);
            polygon([[CORNER[0], CORNER.y], [CORNER[0], -CORNER.y],
                     [LINE_END[0], -LINE_END.y], [LINE_END[0], LINE_END.y]]);
        }
        rim_circle(r_out);
    }
    rim_circle(R_IN2);
}

// A layer's section, extruded over [z0, z1] and lapped into the layer above.
module slab(z0, z1, lap = LAP) translate([0, 0, z0]) linear_extrude(z1 - z0 + lap) children();

// A 45 degree cone about the rim's axis, r0 at z0 and r1 at z1.
module rim_cone(z0, z1, r0, r1) translate([AXIS[0], AXIS[1], z0]) cylinder(h = z1 - z0, r1 = r0, r2 = r1, $fn = 720);

module layers() {
    if (config == "previous") foot_layers(); else slab(FOOT_Z, FOOT_Z + FOOT_T) foot_section_2d(100);
    slab(Z[3], Z[4]) body_section_2d(R_OUT);
    intersection() {
        slab(Z[4], Z[5]) body_section_2d(100);
        rim_cone(Z[4] - 1, Z[5] + 1, R_OUT + 1, R_TOP - 1);
    }
    slab(Z[5], Z[6], 0) body_section_2d(R_TOP);
}

// L1 .. L3, the reference's foot.
module foot_layers() {
    slab(Z[0], Z[1]) foot_section_2d(100);
    intersection() {
        slab(Z[1], Z[2]) foot_section_2d(100);
        rim_cone(Z[1] - 1, Z[2] + 1, R_CONE + 1, R_OUT - 1);
    }
    slab(Z[2], Z[3]) foot_section_2d(R_OUT);
}

module pegs() for (s = [-1, 1]) translate([PEG_AT[0], s * PEG_AT.y, 0]) {
    translate([0, 0, PEG_Z[0]])
        cylinder(h = PEG_Z[1] - PEG_Z[0] + LAP, d1 = PEG_D - 2 * (PEG_Z[1] - PEG_Z[0]), d2 = PEG_D);
    translate([0, 0, PEG_Z[1]]) cylinder(h = PEG_Z[2] - PEG_Z[1] + LAP, d = PEG_D);
}

// B1: each bore on its beam axis, turned so the frame's x points in at the
// rim's axis (the flat's normal), and its slit, long in x, lies radial.
module beams() for (s = [-1, 1]) {
    in = atan2(-s * BORE_AT.y, AXIS[0] - BORE_AT[0]);
    translate([BORE_AT[0], s * BORE_AT.y, 0]) rotate(in) beam_bore(BEAM, 90, $fn = 96);
}

module nails() for (s = [-1, 1])
    stepped_hole([PEG_AT[0], s * PEG_AT.y], [[PEG_Z[0] - 0.1, 1.1, NAIL_D]], $fn = 48);

// S1: a boss on the foot over each screw, and the screw's clearance hole
// through it and on below the foot, into Body A's hole.
module bosses() for (b = angle_shroud_bolts()) translate([b[0], b[1], FOOT_Z])
    cylinder(h = BOSS_TOP - FOOT_Z, r = BOSS_R);
module bolt_holes() for (b = angle_shroud_bolts()) translate([b[0], b[1], BOSS_TOP])
    bolt_hole(BOLT_SIZE, BOSS_TOP + 1, $fn = 48);

module shroud_angle() difference() {
    union() { layers(); pegs(); if (config != "previous") bosses(); }
    beams();
    if (config == "previous") nails(); else bolt_holes();
}

// The hold-down screws and their nuts as they sit, for the assembly's clash
// check: each head on its boss, each nut `grip` below it on its trap's seat
// in Body A's K1 pad, turned as 730-001 turns the trap (a flat toward the
// pad's end).
module angle_shroud_hardware(grip) for (b = angle_shroud_bolts())
    translate([b[0], b[1], BOSS_TOP]) rotate([0, 0, 90])
        bolted_joint_hardware(BOLT_SIZE, grip, BOLT_L, ribbed = true, $fn = 24);

if (layer == "l1") foot_section_2d(100);
else if (layer == "l2") foot_section_2d(R_CONE);
else if (layer == "l3") foot_section_2d(R_OUT);
else if (layer == "l4") body_section_2d(R_OUT);
else if (layer == "l5") body_section_2d(R_OUT);
else if (layer == "l6") body_section_2d(R_TOP);
else shroud_angle();
