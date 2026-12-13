// #410-001 Axis Intersection Half — parametric source.
// One of the two halves that make the elbow's axis intersection: each holds a
// J3 bearing the New Belt Pulley turns in (a 6807 in previous, a 6808 in
// revised: 410-002 § THE BEARINGS), and the two, seated face to face at z 24,
// close a 29 x 29 channel round the L2 tube's end (C-504; 007.1 § C-504).
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/400-EndArm/), in that mesh's
//                         frame. The reference's two halves were one part,
//                         bonded over four 48 mm C-502 strakes.
//   config = "revised"  — the same part with its print fits drawn (FITS) and
//                         the halves' fastened joints (JOINTS), as a pair:
//                         half A here, half B in
//                         410-001_AxisIntersectionHalf_B.scad, which sets
//                         $half = "B" and includes this file.
//
// FRAME. The J3 axis is +Z through the origin; z 0 is the outer face and z 24
// the face the other half seats on. The L2 channel runs out along -Y, its
// blind end 37.5 from the axis. The reference mesh is already in this frame.
// Half B is the same frame turned over about Y onto half A, so a feature at
// (x, y) on one half meets the other's at (-x, y); every joint below is
// symmetric about x = 0, so the two meet.
//
// CONSTRUCTION. Everything is a plan section extruded along Z (the
// mesh-to-scad ladder's rung 1), but for two 45 deg faces cut by primitive
// half-spaces (rung 2) and one chamfered section extruded along Y. The plan's
// envelope is H: the ring's circle and its two tangents running down to the
// channel's end (a hull of the circle and two far points on the tangents).
//
//     ring         z 0 .. 9      the circle, with the two posts
//     teardrop     z 0 .. 3      H within R1 about the axis, then a 45 deg cone
//                                out to R1 + 1 at the block's underside, z 4
//     block        z 4 .. 24     H, its underside cut by a 45 deg plane at the
//                                channel's end; above the ring (z 9) H less the
//                                circle, its cusp where each tangent leaves the
//                                circle rounded R0.5 by an opening (rung 5)
//     channel end  z 4 .. 24     the section [|x| <= 20, z 4 .. 24] with its two
//                                bottom edges chamfered 45 deg, along Y from the
//                                end to past where the tangents reach x +-20
//     posts        z 0 .. 24     on the +Y diagonals; above the ring, less the
//                                circle
//
// The bearing's bore and lip, the L2 half-channel, the strake slots and, in
// revised, the joints are cut through everything afterwards.
//
// Measured from the reference with scadmesh planes/slice/arcs/solid along each
// axis. The feature IDs are those of 410-001_AxisIntersectionHalf.view.json,
// which labels each one on the mesh:
//
//     ID  feature                     value
//     R1  ring                        R32.500 about the axis, z 0 .. 9
//     R2  bearing pocket              Ø47.000, the 6807's OD, z 2 .. 9; open
//                                     above
//     R3  lip                         Ø42.000, z 0 .. 2; 0.5 inside the 6807's
//                                     outer race land (LIP_IN)
//     E1  tangents (H)                tangent to R1 at 16.89 deg below +-X, down
//                                     to the channel's end, y -57.5
//     E2  teardrop                    H within R39.0, z 0 .. 3; a 45 deg cone to
//                                     R40.0 at z 4
//     E3  block's underside           z 4; under H, cut by the 45 deg plane
//                                     y + z = -42
//     E4  fins                        the cusp of H less R1 above z 9, R0.5
//     C1  L2 half-channel             29.0 wide (|x| <= 14.5), floor z 9.5, open
//                                     at z 24 and at the end y -57.5; blind end
//                                     at y -37.5
//     C2  channel end                 |x| <= 20.0 from y -57.5; its bottom edges
//                                     chamfered 45 deg from (16, 4) to (20, 8)
//     P1  posts, 2 on 54 and 126 deg  +-5.794 either side of the diagonal, out
//                                     to r 37.47, outer corners R3.0
//     S1  strake slots, 4 on +-54     5.637 tangential x 2.580 radial, centred
//         and +-126 deg               at r 34.016, through
//
// FITS (../print_fit.scad), revised only:
//
//     R2, on the J3 bearing's OD                    press; its floor is the
//                                                   bearing's seat (half A's
//                                                   on the shim, JOINTS)
//     S1, on the C-502 strake (2.337 x 5.588)       press. Radially the slot
//                                                   already stands 0.12 a side
//                                                   off the strip and keeps its
//                                                   size; tangentially it stands
//                                                   0.025 a side and opens
//     C1, round the C-504 tube (1.032" ID, .050"   the channel keeps the
//         wall: 28.75 outside)                      reference's 29.0; it already
//                                                   stands 0.125 off the tube
//     K1, K2, round the L2 collar (#410-008)        slip (two printed parts)
//     B1, the M3 screws and nuts                    slip (joints.scad)
//     P2, the posts' inner faces round the J3       BELT_GAP off the back of a
//         belts (C-303 on #410-002's 100T)          belt on the pitch circle,
//                                                   above the ring only (the
//                                                   reference's R1 continued
//                                                   up the posts stood 0.29
//                                                   off it); the ring and the
//                                                   block keep R1
//
// THE BEARINGS, revised only. R2 takes the 6808's Ø52 OD (410-002 § THE
// BEARINGS), and R3 stands LIP_IN inside its outer race's land, as the
// reference's does inside the 6807's, so the race seats on it and the inner
// race turns clear of it. Nothing else moves: the ring keeps R1, and R2's
// walls to it, to the strake slots and to the face bolts are asserted with
// the joints' walls.
//
// JOINTS, revised only (specs/004.1 rows 10 and 14; CR-3A21). The halves seat
// face to face at z 24, which is the bearings' spacing: that face is the datum
// and nothing is bonded.
//
//     B1  face bolts                4 x M3 x 40 socket head along Z: two in the
//                                   block beside the channel's blind end
//                                   (BOLT_BLOCK), two in the posts where the
//                                   reference's post strakes were (BOLT_POST_R),
//                                   the posts grown to POST_R_REV. Half A has the
//                                   heads in counterbores BOLT_SEAT deep from z 0,
//                                   half B the nuts in crush-rib traps NUT_SEAT
//                                   deep (joints.scad nut_trap), so every head,
//                                   nut and screw's tip stands inside z 0: the
//                                   hub turns 1.0 under half A and the code disk
//                                   over half B (410-003 § THE BEARINGS)
//     S1  block strakes             the two on -54 and -126 deg stay, dry, as
//                                   dowels: their slots are blind, SLOT_FLOOR
//                                   above z 0, so the seated halves trap a 45 mm
//                                   strake (#410-004) between the floors. The
//                                   post strakes are gone
//     K1  collar mouth              the channel's mouth opened to the L2
//                                   collar's sleeve, MOUTH_T deep from the end
//                                   face
//     K2  collar groove             behind the mouth, the collar's flange outline
//                                   (GROOVE) and FIT_SLIP, GROOVE[2] wide; the
//                                   seated halves trap the flange, and L2's
//                                   thrust (the J3 belts pull the elbow toward
//                                   the Arm Body) bears on its inner face. The
//                                   collar's sleeve (tube_collar.scad's, clamped
//                                   by two M3) stands outside the end face
//     B2  shim room                 half A only: R2's floor SHIM_ROOM deeper,
//                                   taken up at assembly by a #410-007 shim
//                                   under the bearing's outer race (Q2 of the
//                                   review; 008.7)
//
// Every wall these leave is asserted at JOINT_MIN_WALL or more.
//
// L2 AXIS, revised only. The L2 tube runs straight from the Arm Body's socket
// to C1, so C1 must be coaxial with that socket, whose centre stands L2_DROP
// below this face's height where J3's belts and the L3 tube put the hub
// (../robot_assembly.scad asserts that height in either config, and so that the
// revised channel is coaxial with the socket). The reference split the
// channel on the seated face; revised, C1, K1 and K2 are cut about the tube's
// axis instead, L2_DROP toward half A's outer face, so half A's channel floor
// is that much deeper and half B's that much shallower. The seated face, the
// bolts and the strakes stay where they are.

include <../joints.scad>
use <../200-ArmBody/tube_collar.scad>
use <../gt2_pulley.scad>
use <410-002_NewBeltPulley.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// What to draw: the part, or the plan section at a layer's middle
layer = "part"; // [part, ring, teardrop, block]

/* [Hidden] */
$fn = 240;
epsilon = 0.01;
// revised: "A" (heads) or "B" (nuts), read when the part is drawn, so a file that `use`s this one can
// draw half B by setting $half = "B" round axis_intersection_half().
function half() = is_undef($half) ? "A" : $half;

RING      = [32.500, 9.000];          // R1: radius, top z
POCKET    = [47.000, 2.000];          // R2: Ø, floor z
LIP_D     = 42.000;                   // R3 (previous; lip_d())
TANGENT_A = 16.890;                   // E1: the tangent point's angle below +-X
END_Y     = -57.500;                  // E1, C1, C2
TEAR      = [39.000, 3.000, 4.000];   // E2: radius, top z, the cone's top z
UNDER     = [4.000, -42.000];         // E3: underside z; the 45 deg plane y + z = this
FIN_R     = 0.500;                    // E4
TOP       = 24.000;                   // the seated face
CHANNEL   = [29.000, 9.500, -37.500]; // C1: width, floor z, blind end y
END       = [20.000, 4.000, -40.000]; // C2: half-width, chamfer, the section's reach in y
POST      = [54.000, 5.794, 37.470, 3.000];   // P1: angle, half-width, outer r, corner R
SLOT      = [34.016, 5.637, 2.580];   // S1: centre r, tangential, radial
SLOT_A    = [54, 126, -54, -126];     // S1
STRAKE    = [2.337, 5.588];           // C-502
LIP_IN    = 0.500;                    // R3's edge inside the bearing's outer race land (THE BEARINGS)
LAP       = 0.005;

// JOINTS (revised)
BOLT          = "M3";
BOLT_L        = 40;                   // M3 x 40 socket head
BOLT_BLOCK    = [18.000, -35.000];    // B1 in the block, and its mirror
BOLT_POST_R   = 36.500;               // B1 in each post, on P1's diagonal
BOLT_TURN     = [-15, 15, -36, 36];   // each trap's hex: block flats toward the slot beside it, posts' radial
BOLT_SEAT     = 4.500;                // half A: the heads' seat, z
NUT_SEAT      = 7.000;                // half B: the nuts' seat (their face toward the head), z
POST_R_REV    = 40.900;               // P1 grown
SLOT_A_REV    = [-54, -126];          // S1 kept
SLOT_FLOOR    = 1.300;                // S1 blind
STRAKE_L      = 45.000;               // #410-004
SHIM_ROOM     = 0.300;                // B2: half A's R2 floor this much deeper
MOUTH_T       = 3.000;                // K1: deep from the end face
GROOVE        = [17.500, 2.150, 3.000];   // K2: the collar flange's half-width, corner R, thickness
BELT_GAP      = 1.000;                // P2: the J3 belts' backs to the posts' inner faces
L2_DROP       = 0.250;                // C1, K1, K2: the L2 tube's axis below the seated face (L2 AXIS)

FITS = fit_clearances(config);
function revised()  = config == "revised";
function pocket_d() = max(POCKET[0], fit_bore(j3_bearing(config)[1], FITS[1]));
function lip_d()    = revised() ? j3_outer_land(config) - 2 * LIP_IN : LIP_D;
function slot()     = [max(SLOT[1], fit_bore(STRAKE[1], FITS[1])), max(SLOT[2], fit_bore(STRAKE[0], FITS[1]))];
function post_r()   = revised() ? POST_R_REV : POST[2];
// P2: the posts' inner face above the ring, r. Revised, it stands BELT_GAP off the back of a C-303
// belt wrapped on the New Belt Pulley's 100T pitch circle; the reference's is the ring's circle.
function belt_back_r() = gt2_pitch_r(new_belt_pulley_teeth()) + gt2_back_over_pitch();
function post_in()  = revised() ? belt_back_r() + BELT_GAP : RING[0];
function slot_a()   = revised() ? SLOT_A_REV : SLOT_A;
function pocket_floor() = POCKET[1] - (revised() && half() == "A" ? SHIM_ROOM : 0);

// The joints' places, for the assembly and the parts that mate here.
function bolt_at() = [BOLT_BLOCK, [-BOLT_BLOCK.x, BOLT_BLOCK.y],
                      BOLT_POST_R * [cos(POST[0]), sin(POST[0])], BOLT_POST_R * [cos(180 - POST[0]), sin(180 - POST[0])]];
function bolt_turn()  = BOLT_TURN;
function bolt_size()  = BOLT;
function bolt_l()     = BOLT_L;
function bolt_seat()  = BOLT_SEAT;
function nut_seat()   = NUT_SEAT;
function shim_room()  = SHIM_ROOM;
function pocket_floor_z() = POCKET[1];   // the shim's seat in half A is this less shim_room()
function pocket_d_revised() = fit_bore(j3_bearing("revised")[1], FIT_PRESS);   // R2 as revised draws it, whatever `config` a user of this file sees
function block_strakes() = [SLOT[0], SLOT_A_REV, STRAKE, STRAKE_L, SLOT_FLOOR];
function end_y()      = END_Y;
function seat_z()     = TOP;            // the seated face
// The L2 tube's axis (L2 AXIS): in half A's frame, and in this half's own frame, half B's being turned
// end for end so that it stands as far above its seated face.
// The socket's axis stands L2_DROP below the seated face in either config: the reference's channel,
// cut on the seated face, stands that much above it, and the revised one is cut about it.
function socket_axis_z() = TOP - L2_DROP;
function tube_axis_z() = revised() ? socket_axis_z() : TOP;
function l2_drop()     = TOP - tube_axis_z();
function own_axis_z()  = half() == "B" ? TOP + l2_drop() : tube_axis_z();
// C2's end face, for SpanGauge_L2's far end: its half-width, and its depth from the tube's axis at that
// full width (its chamfers start beyond), on half A's side, the nearer.
function end_face()   = [END[0], tube_axis_z() - 2 * END[1]];
// K1, K2: the mouth's section (the collar sleeve's outside at FIT_SLIP) and the groove's span in y.
function sleeve_half() = tube_collar_sleeve_half();
function mouth_half() = sleeve_half() + FIT_SLIP;
function sleeve_corner() = let(t = tube_collar_tube()) t[1] + FIT_PRESS + sleeve_half() - (t[0] / 2 + FIT_PRESS);
function groove() = GROOVE;
function groove_y() = [END_Y + MOUTH_T, END_Y + MOUTH_T + GROOVE[2] + 2 * FIT_SLIP];   // outer face, inner face

// --- Wall checks (revised) --------------------------------------------------------------------
// The distance from p to a rectangle of half-sizes h, centred c, turned a.
function rect_dist(p, c, h, a) = let(d = p - c, u = [cos(a), sin(a)], v = [-sin(a), cos(a)],
                                     q = [abs(d * u) - h.x, abs(d * v) - h.y])
    norm([max(q.x, 0), max(q.y, 0)]) + min(max(q.x, q.y), 0);
// The distance from p inside H to its flank on +X (E1's tangent).
function flank_dist(p) = let(t = RING[0] * [cos(TANGENT_A), -sin(TANGENT_A)], n = [cos(TANGENT_A), -sin(TANGENT_A)])
    -((p - t) * n);
// The section's distance inside C2's rounded square at a corner: the groove's or mouth's corner
// centre against the 45 deg chamfer x - z = END[0] - 2 * END[1].
function chamfer_wall(h, r) = let(c = [h - r, own_axis_z() - h + r]) (END[0] - END[1] - (c.x - c.y)) / sqrt(2) - r;

module joint_walls() let(hr = joint_hex_r(nut_trap_af(BOLT)), af = nut_trap_af(BOLT), cl = fastener_clear_d(BOLT) / 2,
                         m = sleeve_half() + FIT_SLIP, g = GROOVE[0] + FIT_SLIP, gr = GROOVE[1] + FIT_SLIP) {
    // B1 in the block: its hex's corner to the flank, the kept slot beside it, and its shank to C1
    assert(flank_dist(BOLT_BLOCK) - hr >= JOINT_MIN_WALL, "B1's trap in the block is under 1 from the flank");
    assert(rect_dist(BOLT_BLOCK, SLOT[0] * [cos(-54), sin(-54)], [slot()[1], slot()[0]] / 2, -54) - hr >= JOINT_MIN_WALL,
           "B1's trap in the block is under 1 from the -54 deg slot");
    assert(BOLT_BLOCK.x - cl - CHANNEL[0] / 2 >= JOINT_MIN_WALL, "B1's shank in the block is under 1 from C1");
    // B1 in the posts: its shank to R1 above the ring, its hex's flat to the post's end, its corner to the sides
    assert(BOLT_POST_R - cl - post_in() >= JOINT_MIN_WALL, "B1's shank in a post is under 1 from P2");
    assert(POST_R_REV - BOLT_POST_R - af / 2 >= JOINT_MIN_WALL, "B1's trap in a post is under 1 from its end");
    assert(POST[1] - hr >= JOINT_MIN_WALL, "B1's trap in a post is under 1 from its sides");
    // the screw: through its nut, its tip and head inside half B's and half A's z 0
    assert(BOLT_L >= 2 * TOP - BOLT_SEAT - NUT_SEAT + fastener_nut_h(BOLT), "an M3 x 40 does not reach through B1's nut");
    assert(2 * TOP - BOLT_SEAT - BOLT_L >= 0, "B1's tip stands out of half B's outer face");
    assert(BOLT_SEAT - fastener_head_h(BOLT) >= 0, "B1's head stands out of half A's outer face");
    assert(NUT_SEAT - nut_trap_depth(BOLT) >= 0, "B1's nut stands out of half B's outer face");
    // S1 blind; B2's lip
    assert(SLOT_FLOOR >= JOINT_MIN_WALL, "S1's floor is under 1");
    assert(STRAKE_L <= 2 * (TOP - SLOT_FLOOR), "the 45 mm strake is longer than the seated slots");
    assert(POCKET[1] - SHIM_ROOM >= JOINT_MIN_WALL, "R3's lip under the shim is under 1");
    // R2 and R3 (THE BEARINGS): R2's walls to R1's outside, to the kept slots, and to each B1's widest cut (the
    // trap's lead-in, or the counterbore); R3's edge outside the inner race's land by the running gap
    let(rp = pocket_d() / 2, b = max(joint_hex_r(af + 2 * JOINT_LEAD_IN), fastener_cbore_d(BOLT) / 2),
        w = [RING[0] - rp, SLOT[0] - slot()[1] / 2 - rp, min([for (p = bolt_at()) norm(p)]) - b - rp],
        lip = (lip_d() - j3_inner_land(config)) / 2) {
        assert(min(w) >= JOINT_MIN_WALL, str("R2's walls to R1, S1 and B1 are ", w, ", one under 1"));
        assert(lip >= FIT_RUN && lip_d() < j3_outer_land(config), "R3 is not between the bearing's two lands");
        echo(ai_pocket_walls_r1_s1_b1 = w, ai_lip_off_inner_land = lip);
    }
    // K1, K2 inside C2: the sides, the underside and the chamfers
    assert(END[0] - g >= JOINT_MIN_WALL && own_axis_z() - g - END[1] >= JOINT_MIN_WALL, "K2 is under 1 from C2's sides or underside");
    assert(chamfer_wall(g, gr) >= JOINT_MIN_WALL, "K2's corner is under 1 from C2's chamfer");
    assert(chamfer_wall(m, sleeve_corner() + FIT_SLIP) >= JOINT_MIN_WALL, "K1's corner is under 1 from C2's chamfer");
    assert(g - m >= JOINT_MIN_WALL, "K2 leaves under 1 of ledge round K1");
    assert(groove_y()[1] <= END[2] - JOINT_MIN_WALL, "K2 runs past C2's section");
}

// E1: the ring's circle and its two tangents down past the channel's end.
module h_2d() {
    t = RING[0] * [cos(TANGENT_A), -sin(TANGENT_A)];
    d = [-sin(TANGENT_A), -cos(TANGENT_A)];
    s = (t.y - END_Y + 10) / -d.y;
    intersection() {
        hull() {
            circle(r = RING[0]);
            for (m = [1, -1]) translate([m * (t.x + s * d.x), t.y + s * d.y]) square(epsilon, center = true);
        }
        translate([-50, END_Y]) square([100, 100]);
    }
}

// P1, on +X before it is turned to its diagonal: from inside the ring out to
// its outer r, its outer corners rounded.
module post_2d() {
    p = [POST[0], POST[1], post_r(), POST[3]];
    translate([p[2] - p[3], 0]) hull() for (s = [1, -1]) translate([0, s * (p[1] - p[3])]) circle(r = p[3], $fn = 60);
    translate([RING[0] - 8, -p[1]]) square([p[2] - p[3] - RING[0] + 8, 2 * p[1]]);
}

module posts_2d() for (a = [POST[0], 180 - POST[0]]) rotate(a) post_2d();

module ring_2d() union() { circle(r = RING[0]); posts_2d(); }

module teardrop_2d() intersection() { h_2d(); circle(r = TEAR[0]); }

// The block's plan above the ring: H less the circle, the cusps rounded.
module upper_2d() offset(r = FIN_R) offset(r = -FIN_R) difference() { h_2d(); circle(r = RING[0]); }

// C2's section in XZ, along +Y.
module end_section() {
    e = END;
    polygon([[-e[0] + e[1], e[1]], [e[0] - e[1], e[1]], [e[0], 2 * e[1]], [e[0], TOP],
             [-e[0], TOP], [-e[0], 2 * e[1]]]);
}

// E2's cone, from R1 of the teardrop at its top up to R1 + 1 at the block's underside.
module tear_cone() {
    rotate_extrude() polygon([[0, TEAR[1] - LAP], [TEAR[0], TEAR[1] - LAP], [TEAR[0], TEAR[1]],
                              [TEAR[0] + TEAR[2] - TEAR[1], TEAR[2]],
                              [TEAR[0] + TEAR[2] - TEAR[1], TEAR[2] + LAP], [0, TEAR[2] + LAP]]);
}

// E3's 45 deg plane: everything below y + z = UNDER[1].
module under_cutter() {
    translate([0, UNDER[1], 0]) rotate([-45, 0, 0]) translate([-50, -100, -200]) cube([100, 200, 200]);
}

module bodies() {
    // ring and posts
    linear_extrude(RING[1] + LAP) ring_2d();
    translate([0, 0, RING[1]]) linear_extrude(TOP - RING[1])
        difference() { posts_2d(); circle(r = post_in()); }
    // teardrop
    linear_extrude(TEAR[1]) teardrop_2d();
    intersection() { tear_cone(); translate([0, 0, -1]) linear_extrude(TOP + 2) h_2d(); }
    // block
    difference() {
        union() {
            translate([0, 0, UNDER[0]]) linear_extrude(RING[1] - UNDER[0] + LAP) h_2d();
            translate([0, 0, RING[1]]) linear_extrude(TOP - RING[1]) upper_2d();
        }
        under_cutter();
    }
    translate([0, END[2], 0]) rotate([90, 0, 0]) linear_extrude(END[2] - END_Y) end_section();
}

// S1: each slot, through in previous and blind from SLOT_FLOOR in revised.
module slot_cutters() let(s = slot(), z0 = revised() ? SLOT_FLOOR : -1)
    for (a = slot_a()) rotate(a) translate([SLOT[0] - s[1] / 2, -s[0] / 2, z0]) cube([s[1], s[0], TOP + 1 - z0]);

module cutters() {
    translate([0, 0, -1]) cylinder(d = lip_d(), h = pocket_floor() + 1 + LAP);
    translate([0, 0, pocket_floor()]) cylinder(d = pocket_d(), h = TOP);
    translate([-CHANNEL[0] / 2, END_Y - 1, CHANNEL[1] + own_axis_z() - TOP]) cube([CHANNEL[0], CHANNEL[2] - END_Y + 1, TOP]);
    slot_cutters();
}

// The section of K1 or K2 in XZ about the tube's axis, half h, corners r, along y from y0 to y1.
module collar_cut(h, r, y0, y1) translate([0, y1, own_axis_z()]) rotate([90, 0, 0]) linear_extrude(y1 - y0)
    offset(r = r) offset(delta = -r) square(2 * h, center = true);

// B1, K1 and K2.
module joint_cutters() {
    for (i = [0 : 3]) translate(bolt_at()[i]) mirror([0, 0, 1]) {
        bolt_hole(BOLT, TOP + 1, "socket", half() == "A" ? BOLT_SEAT : 0, $fn = 48);
        if (half() == "B") rotate(BOLT_TURN[i]) nut_trap(BOLT, NUT_SEAT, $fn = 48);
    }
    collar_cut(mouth_half(), sleeve_corner() + FIT_SLIP, END_Y - 1, groove_y()[0] + LAP);
    collar_cut(GROOVE[0] + FIT_SLIP, GROOVE[1] + FIT_SLIP, groove_y()[0], groove_y()[1]);
}

module axis_intersection_half() difference() {
    bodies();
    cutters();
    if (revised()) { joint_walls(); joint_cutters(); }
}

// The plan sections the gates compare, each with its bore and slots.
module slots_2d() for (a = slot_a()) rotate(a) translate([SLOT[0], 0]) square([slot()[1], slot()[0]], center = true);

if (layer == "ring") difference() { union() { ring_2d(); teardrop_2d(); } circle(d = lip_d()); slots_2d(); }
else if (layer == "teardrop") difference() { union() { ring_2d(); teardrop_2d(); } circle(d = pocket_d()); slots_2d(); }
else if (layer == "block") difference() {
    union() { upper_2d(); posts_2d(); translate([-END[0], END_Y]) square([2 * END[0], END[2] - END_Y]); }
    circle(r = RING[0]);
    slots_2d();
    translate([-CHANNEL[0] / 2, END_Y - 1]) square([CHANNEL[0], CHANNEL[2] - END_Y + 1]);
}
else axis_intersection_half();
