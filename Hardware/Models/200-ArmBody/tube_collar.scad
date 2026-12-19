// tube_collar.scad — the flanged split clamp collar that holds a square C-504 tube end (CR-3A21,
// specs/004.1 rows 9, 11 and 12). #200-007 (L2) and #200-008 (the Ex Gear spacer, at both its ends) are
// this collar at two lengths, #200-008 with the jack lugs; this file owns the construction and every
// dimension they share, the flange's screw pattern that the Arm Body's box face (#200-001) and the Ex
// Gear Mount's column (#520-001) both take, and the Ex Gear spacer's nominal span.
//
// THE JOINT. The tube bottoms on its datum (the Arm Body's socket floor; specs/004.1 § Joint policy). The
// collar slides on the tube, its flange flush on the mating face, and is held to it by three M2 socket
// head screws through FLANGE_HOLES into M2 nuts the mating part captures: the box's N2 traps (from its
// bore) or the column's side-slot traps (from K1). Its sleeve is slit on top; M3 screws across the slit,
// through clamp ears, close it on the tube: BOLTS of them, unless the collar asks for another count (the
// `bolts` argument). #200-007 takes two; #200-008, too short for two traps with 1 mm walls between them
// and to its ends, takes one, centred (200-008_SpacerTubeCollar.scad). Undoing them frees the tube; the
// flange stays on.
//
// THE FLANGE'S SCREWS. One above the tube and two below, all at |x| FLANGE_HOLE_X. Above the tube only the
// -X side is free: the clamp screws' heads are on the +X ear, and their key comes in along -X across the
// top +X quadrant, where a flange screw's head would stand in its path (asserted). The holes are where
// both mating faces have room for an M2 nut with 1 mm walls: the box face's height is set by its cones,
// and the column's K1 lies between the traps above and below it. M3 does not fit above the tube: the
// flange's edge there leaves no room for an M3 head clear of the sleeve. Every nut sits FLANGE_NUT from
// the face, so one M2 x 20 serves both mating parts.
//
// THE JACK LUGS (lugs = true, #200-008 only). A rib on each side of the sleeve, from the flange's back face
// to the sleeve's end, carries an M3 clearance hole parallel to the tube on JACK_X and a side-slot M3 nut
// trap across it, its slot opening outward, LUG_FRONT behind the rib's front face. Two #200-008 face each
// other on the Ex Gear spacer (specs/004.1 rows 11, 12); a jack screw through the nut in one collar's
// lug bears with its head on the other's lug face, and pushes them apart. The holes stand at JACK_Y[0] on
// +X and JACK_Y[1] on -X, so that, the part being turned to face the other way, each head lands on the
// facing lug's solid face, clear of that lug's own hole and trap (asserted), not on the hole it does not
// use. 200-008_SpacerTubeCollar.scad owns the jacks and their load.
//
// The jacks stand as close to the tube as a 5.5 open-end spanner (SPANNER) can turn their heads and jam
// nuts beside it, between the two collars, its jaw FIT_RUN off the tube (user, 2026-11-07: the lugs
// pulled in, clear of J3's belts, which pass the spacer either side at the jacks' height). The nut, its
// trap and the jam nut alone would let the axes in to |x| 18.8; the spanner comes in from above, since
// the belts bar its handle from the side, and its jaw is a disc round the hex whichever flats it takes,
// so it sets them. Each lug runs out only as far as its trap's crush ribs need (LUG_RIB_COVER), and is
// filleted to the sleeve, under it and over it, as large as the lug's faces allow: the fillet under it
// runs out to where the lug's outer corner round begins, and the one over it, the same radius, meets the
// sleeve's corner round below the clamp's key path (asserted).
//
// FRAME, joints.scad's: the tube on +Z, z = 0 the flange's back face (on the mating face), the sleeve out
// to z = len, the slit and the clamp ears on +Y. On the Arm Body the collar's +Y is the part's +Z (up) at
// either socket, its z the socket's outward ±Y; on the Ex Gear Mount its +Y is the Mount's +z, its +X the
// Mount's -y, and its z the Mount's -x.
//
// CONSTRUCTION. joints.scad's flanged_tube_clamp(), whose header owns it, on the tube's square section at
// FIT_PRESS, with this flange: the box's front face outline (the box's half-width, between its two
// cones, inset FLANGE_INSET), FLANGE_T thick, with the three M2 clearance holes. The Mount's column face
// is larger than the box's on every side (asserted in 520-001_ExGearMount.scad), so the one flange sits
// inside both. The lugs are unioned on and cut after.
//
// SIZES. The sleeve's wall (WALL) is the B1 review's. The flange is FLANGE_T thick, so that the shortest
// collar's (#200-008's) first clamp head stands a slip clearance off it (asserted). Each M2 head stands
// at least HEAD_CLEAR off the sleeve, and the flange's walls round the M2 holes, the lugs' round their
// holes and traps, and the heads' landings on the facing lug are asserted. The tube's corner radius is not catalogued (007.1 §
// C-504); 1.0 is assumed, and a tube with larger corners clamps on its flats all the same.
//
// TOOLS. tube_collar_keys() draws, for an assembly's clash check, the hex keys that reach the collar's
// screws as it stands: an ISO 2936 L-key's short leg in each flange screw's socket along +Z with its long
// arm swept KEY_STROKE outward from the tube, and one in each clamp screw's socket along -X with its
// long arm swept from +Y toward +Z (away from the face).
//
// PRINT. Flange face down; the sleeve, ears and lugs stand up from it, the M3 holes across the ears print
// as horizontal bridges, and so do the lugs' trap roofs. The lugs' fillets are prisms along the tube, so
// they stand up from the bed with the lugs and add no overhang.

include <../joints.scad>

/* [Hidden] */
C504          = [28.750, 1.000];      // the tube: side, assumed corner radius
WALL          = 1.600;                // the sleeve's wall round the bore
GAP           = 1.000;                // the slit
BOLTS         = 2;                    // M3 screws across the slit, by default
FLANGE_T      = 2.800;                // thin enough that #200-008's first clamp head clears it (tube_collar())
FLANGE_INSET  = 0.300;                // the flange's edge inside the box face's
FLANGE_ROUND  = 1.500;                // its corners
HEAD_CLEAR    = 0.300;                // a flange screw's head off the sleeve, the least
// The box face the flange stands on, in the Arm Body's frame (200-001_ArmBody.scad BOX, BOX_CONE,
// SOCKET, NUT): its half-width, its y, the two cones about J2, the socket's centre height and floor, and
// the N2 traps' outer end.
BOX_HALF      = 20.000;
BOX_FACE      = 48.533;
BOX_CONE      = [43.533, 99.033];
SOCKET_Z      = 27.750;
SOCKET_FLOOR  = 37.516;               // the tube's length datum
NUT_END       = 35.533;
// The flange's screws: M2 x 20 (C-603), one above the tube on -X, two below.
FLANGE_SCREW  = "M2";
FLANGE_SCREW_L = 20;
FLANGE_HOLE_X = 10.000;
FLANGE_HOLE_Y = 18.750;
FLANGE_HOLES  = [[-FLANGE_HOLE_X, FLANGE_HOLE_Y], [FLANGE_HOLE_X, -FLANGE_HOLE_Y], [-FLANGE_HOLE_X, -FLANGE_HOLE_Y]];
FLANGE_NUT    = BOX_FACE - NUT_END;   // each nut's bearing face from the mating face, 13.0
CLAMP_SCREW_L = 10;                   // M3 x 10 across the ears
// The Ex Gear spacer's nominal span: the Arm Body's box face to the Ex Gear Mount column's back face, clear.
// J2 to the Mount's drive axis (155.917, the retired glue rig's span, B1) less the box face and the
// column's back face from the drive axis (#520-001 BACK_X); the four belts' nominal centre distance, a
// frozen datum.
SPACER_SPAN   = 37.000;
// The 5.5 open-end spanner that turns the jacks (DIN 3110 proportions, to be confirmed on the tool): its
// jaw's radius about the screw, its handle's width, its thickness and its reach from the screw.
SPANNER       = [6.5, 7.0, 3.0, 85.0];
// The jack lugs: the jacks' axis |x|, the spanner's jaw FIT_RUN off the tube; the holes' y on +X and on
// -X; the wall in front of each trap, and the lugs' walls beyond the traps' flats, in y; how far the
// trap's slot runs on past its crush ribs to the lug's outer face, and the lug's outer corners' round.
JACK_SIZE     = "M3";
JACK_X        = C504[0] / 2 + SPANNER[0] + FIT_RUN;
JACK_Y        = [3.000, 9.500];
LUG_FRONT     = 1.500;
LUG_WALL      = 1.200;
LUG_RIB_COVER = 0.250;
LUG_ROUND     = 1.000;
LUG_OUT       = JACK_X + joint_hex_r(nut_trap_af(JACK_SIZE)) + 2 * JOINT_RIB_R + LUG_RIB_COVER;
// The hex keys (ISO 2936): across flats, short leg, long arm; and the long arm's stroke.
KEY_M2        = [1.5, 14.0, 45.0];
KEY_M3        = [2.5, 18.0, 56.0];
KEY_STROKE    = 60;

// The collar's frame in the Arm Body's: s = 1 at the +Y socket, -1 at the -Y; the collar's +Y on the
// part's +Z. The socket's floor is at z = tube_collar_floor_z() in it.
function tube_collar_matrix(s) = [[-s, 0, 0, 0], [0, 0, s, s * BOX_FACE], [0, 1, 0, SOCKET_Z], [0, 0, 0, 1]];
module tube_collar_frame(s) multmatrix(tube_collar_matrix(s)) children();
function tube_collar_floor_z() = SOCKET_FLOOR - BOX_FACE;
function tube_collar_tube()    = C504;
// For the span gauges (950-Tooling/SpanGauge_*.scad): the box face's distance from J2, the flange's
// thickness, half-width and half-height at x, and the sleeve's outside half-width.
function tube_collar_box_face()     = BOX_FACE;
function tube_collar_flange_t()     = FLANGE_T;
function tube_collar_flange_half_w() = flange_half_w();
function tube_collar_flange_half_h(x) = flange_half_h(x);
function tube_collar_sleeve_half()  = collar_bore_half() + WALL;
// For the mating parts (#200-001, #520-001): the flange's screw holes in this frame, the screw, its length
// and its nut's bearing face from the mating face.
function tube_collar_flange_holes() = FLANGE_HOLES;
function tube_collar_flange_screw() = FLANGE_SCREW;
function tube_collar_flange_screw_l() = FLANGE_SCREW_L;
function tube_collar_flange_nut()   = FLANGE_NUT;
function tube_collar_spacer_span()  = SPACER_SPAN;
// For the L3 collars (../l3_clamp.scad), which are this collar on C-505: the sleeve's wall, the slit, the
// clamp screws' length, and a flange screw's head off the sleeve, the least.
function tube_collar_wall()       = WALL;
function tube_collar_gap()        = GAP;
function tube_collar_clamp_l()    = CLAMP_SCREW_L;
function tube_collar_head_clear() = HEAD_CLEAR;
// For #200-008 and the assemblies: the jacks' axes in this frame ([x, y], +X first), their size, the
// lugs' front-wall depth, extent and the clamp's ear screws' axis y and z's (for `bolts` screws).
function tube_collar_jack_axes() = [[JACK_X, JACK_Y[0]], [-JACK_X, JACK_Y[1]]];
function tube_collar_jack_size() = JACK_SIZE;
function tube_collar_lug_front() = LUG_FRONT;
function tube_collar_lug_x()     = [lug_in(), LUG_OUT];
function tube_collar_lug_y()     = lug_y();
function tube_collar_ear_y()     = flanged_tube_clamp_ear_y(C504, WALL, "M3", FIT_PRESS);
function tube_collar_ear_zs(len, bolts = BOLTS) = flanged_tube_clamp_ear_zs(len, bolts, FLANGE_T);

// The flange's half-height at x (the box face's cones, less the inset), and its half-width.
function flange_half_h(x) = (BOX_CONE[1] - SOCKET_Z) - norm([BOX_FACE, x]) - FLANGE_INSET;
function flange_half_w() = BOX_HALF - FLANGE_INSET;
function collar_bore_half() = C504[0] / 2 + FIT_PRESS;
// The distance from p to a rounded square about the axis, `half` its half-side and rc its corners' radius;
// to the sleeve's outside, and to the tube's.
function rounded_square_dist(p, half, rc) = let(h = half - rc, q = [abs(p.x) - h, abs(p.y) - h])
    norm([max(q.x, 0), max(q.y, 0)]) + min(max(q.x, q.y), 0) - rc;
function sleeve_corner_r() = C504[1] + FIT_PRESS + WALL;
function sleeve_dist(p) = rounded_square_dist(p, tube_collar_sleeve_half(), sleeve_corner_r());
function tube_collar_tube_dist(p) = rounded_square_dist(p, C504[0] / 2, C504[1]);
function head_clear(p) = sleeve_dist(p) - fastener_head_d(FLANGE_SCREW) / 2;
// The clamp screws: their heads' top face (on the +X ear), and their tips' x (past the -X ear).
function ear_face_x()   = GAP / 2 + clamp_ear_t("M3");
function clamp_head_x() = ear_face_x() + fastener_head_h("M3");
function clamp_tip_x()  = ear_face_x() - CLAMP_SCREW_L;
// The lugs: their inner face, inside the sleeve's wall, and their y extent round both holes' traps.
function lug_in() = collar_bore_half() + WALL / 2;
function lug_y() = [min(JACK_Y) - nut_trap_af(JACK_SIZE) / 2 - LUG_WALL, max(JACK_Y) + nut_trap_af(JACK_SIZE) / 2 + LUG_WALL];
// The lugs' fillets to the sleeve, on +X: their radius, which runs the one under the lug out to where the
// lug's outer corner round begins; the sleeve's corner round's centre (x = y) by its flat sides' end; and
// the one over the lug, tangent to the lug's top face and to that round: its centre, and where it meets
// the round.
function lug_fillet_r() = LUG_OUT - LUG_ROUND - tube_collar_sleeve_half();
function sleeve_corner_c() = tube_collar_sleeve_half() - sleeve_corner_r();
function over_fillet_c() = let(R = lug_fillet_r(), c = sleeve_corner_c(), yf = lug_y()[1] + R)
    [c + sqrt(pow(sleeve_corner_r() + R, 2) - pow(yf - c, 2)), yf];
function over_fillet_t() = let(c = [sleeve_corner_c(), sleeve_corner_c()], f = over_fillet_c())
    c + sleeve_corner_r() * (f - c) / norm(f - c);
// An ISO 4017 hex head's corner circle (e min) and bearing face (dw min), for the landing on the facing lug.
JACK_HEAD_E = 6.010;
function key_r(k) = k[0] / sqrt(3);

assert(abs((BOX_CONE[0] + SOCKET_Z) - (BOX_CONE[1] - SOCKET_Z)) < 1e-9,
       "the socket is not centred between the box face's cones, so the flange is not symmetric");
// The flange's screws: their walls to the flange's edges, their heads off the sleeve, and out of the
// clamp's way: no head in the clamp screws' key path across the top +X quadrant, and every head on -X
// clear of the clamp screws' tips.
for (h = FLANGE_HOLES) let(r = fastener_clear_d(FLANGE_SCREW) / 2, hr = fastener_head_d(FLANGE_SCREW) / 2) {
    assert(flange_half_w() - abs(h.x) - r >= JOINT_MIN_WALL, str("the flange's side wall at the M2 hole at ", h, " is under 1"));
    assert(flange_half_h(abs(h.x) + r) - abs(h.y) - r >= JOINT_MIN_WALL, str("the flange's edge at the M2 hole at ", h, " is under 1"));
    assert(head_clear(h) >= HEAD_CLEAR, str("the M2 head at ", h, " stands ", head_clear(h), " off the sleeve"));
    assert(h.x <= 0 || abs(h.y - tube_collar_ear_y()) >= hr + key_r(KEY_M3) + HEAD_CLEAR,
           str("the M2 head at ", h, " stands in the clamp screws' key path"));
    assert(h.x >= 0 || abs(h.x) - hr - abs(clamp_tip_x()) >= HEAD_CLEAR || abs(h.y - tube_collar_ear_y()) >= hr + fastener_d("M3") / 2 + HEAD_CLEAR,
           str("the M2 head at ", h, " meets a clamp screw's tip"));
}
// The lugs: the trap's flats and the hole inside the rib in y; the trap's inner corner off the bore (its
// outer corner's crush ribs stand LUG_RIB_COVER inside the rib's outer face, by LUG_OUT); the wall in
// front of the trap; and the head a facing lug's jack lands on it with: inside its face, and clear of its
// own hole and trap.
let(af = nut_trap_af(JACK_SIZE), hr = joint_hex_r(af), y = lug_y()) {
    for (j = JACK_Y) assert(j - af / 2 - y[0] >= JOINT_MIN_WALL && y[1] - j - af / 2 >= JOINT_MIN_WALL, "a lug's wall beside its trap is under 1");
    assert(JACK_X - hr - collar_bore_half() >= JOINT_MIN_WALL, "a lug's trap leaves under 1 to the bore");
    assert(LUG_FRONT >= JOINT_MIN_WALL, "the wall in front of a lug's trap is under 1");
    assert(abs(JACK_Y[1] - JACK_Y[0]) - JACK_HEAD_E / 2 - af / 2 >= 0.5, "a jack's head lands within 0.5 of the facing lug's trap");
    assert(min(JACK_Y) - JACK_HEAD_E / 2 >= y[0] && max(JACK_Y) + JACK_HEAD_E / 2 <= y[1], "a jack's head runs off the facing lug's face");
    assert(JACK_X - JACK_HEAD_E / 2 >= lug_in() && JACK_X + JACK_HEAD_E / 2 <= LUG_OUT, "a jack's head runs off the facing lug's face");
}
// The lugs' fillets, which lie outside the lug's y extent, so clear of its hole, trap, jam nut and head
// landing, and inside the collar's length, so clear of the spanners between the collars: the one under
// the lug ends on the sleeve's flat side, clear of the lower flange screws' heads, which stand inside the
// sleeve's sides; the one over it starts above the flat (so it meets the corner round), and stays below
// the clamp screws' key path across the top +X quadrant and the upper flange screw's head on -X.
let(R = lug_fillet_r(), y = lug_y(), s = tube_collar_sleeve_half(), hr = fastener_head_d(FLANGE_SCREW) / 2, t = over_fillet_t()) {
    assert(R >= LUG_ROUND, str("the lugs' fillet is ", R, ", under the lug's corner round"));
    assert(y[0] - R >= -sleeve_corner_c(), "the fillet under a lug runs off the sleeve's flat side");
    assert(FLANGE_HOLE_X + hr + HEAD_CLEAR <= s, "the fillet under a lug meets a lower flange screw's head");
    assert(y[1] >= sleeve_corner_c(), "a lug's top face stands below the sleeve's corner round; the fillet over it is not drawn for that");
    assert(over_fillet_c().x <= LUG_OUT - LUG_ROUND, "the fillet over a lug runs off its top face");
    assert(t.y <= tube_collar_ear_y() - key_r(KEY_M3) - HEAD_CLEAR, "the fillet over a lug meets the clamp screws' key");
    assert(t.y <= FLANGE_HOLE_Y - hr - HEAD_CLEAR, "the fillet over a lug meets the upper flange screw's head");
}

module flange_2d() let(w = flange_half_w(), n = 40)
    offset(r = FLANGE_ROUND) offset(delta = -FLANGE_ROUND)
        polygon(concat([for (i = [0 : n]) let(x = -w + 2 * w * i / n) [x, -flange_half_h(x)]],
                       [for (i = [n : -1 : 0]) let(x = -w + 2 * w * i / n) [x, flange_half_h(x)]]));

// A lug's rib, on +X, and its two fillets to the sleeve: each the corner between the lug's face and the
// sleeve's, less the fillet's circle; and its hole and trap at y, the slot opening on +X.
module lug_2d() let(y = lug_y()) hull() {
    translate([lug_in(), y[0]]) square([1, y[1] - y[0]]);
    for (v = [y[0] + LUG_ROUND, y[1] - LUG_ROUND]) translate([LUG_OUT - LUG_ROUND, v]) circle(r = LUG_ROUND, $fn = 24);
}
module lug_fillets_2d() let(R = lug_fillet_r(), y = lug_y(), s = tube_collar_sleeve_half(), f = over_fillet_c(), t = over_fillet_t(), e = JOINT_LAP) {
    difference() {
        translate([s - e, y[0] - R]) square([R + e, R + e]);
        translate([s + R, y[0] - R]) circle(r = R);
    }
    difference() {
        translate([t.x, y[1] - e]) square([f.x - t.x, t.y - y[1] + e]);
        translate(f) circle(r = R);
    }
}
module lug_cut(len, y) translate([JACK_X, y, 0]) {
    translate([0, 0, len]) bolt_hole(JACK_SIZE, len, $fn = 48);
    translate([0, 0, len - LUG_FRONT]) nut_trap(JACK_SIZE, side_slot = LUG_OUT - JACK_X + JOINT_EPS);
}

// The collar, len long overall, with the jack lugs if lugs and `bolts` clamp screws; the slit is cut to
// y 40, past the flange's edge.
module tube_collar(len, lugs = false, bolts = BOLTS) {
    // the clamp screws' heads, on the +X ear, stand a slip clearance off the flange's front face
    assert(tube_collar_ear_zs(len, bolts)[0] - fastener_head_d("M3") / 2 - FLANGE_T >= FIT_SLIP,
           str("a ", len, " collar's first clamp head stands under ", FIT_SLIP, " off its flange"));
    // the clamp nuts' turn (joints.scad's clamp_ears_cut()) and their walls, over them and along z
    echo(clamp_nut_turn = flanged_tube_clamp_nut_turn(len, "M3", bolts, FLANGE_T),
         clamp_nut_walls = flanged_tube_clamp_nut_walls(len, "M3", bolts, FLANGE_T));
    difference() {
        union() {
            flanged_tube_clamp(C504, len, WALL, GAP, "M3", bolts, FLANGE_T, FLANGE_HOLES, FLANGE_SCREW, FIT_PRESS, slit_y = 40) flange_2d();
            if (lugs) for (m = [0, 1]) mirror([m, 0, 0]) joint_prism(0, len) { lug_2d(); lug_fillets_2d(); }
        }
        if (lugs) {
            lug_cut(len, JACK_Y[0]);
            mirror([1, 0, 0]) lug_cut(len, JACK_Y[1]);
        }
    }
}

// The collar's screws and nuts, for an assembly's clash check: part "flange", the three M2 screws on the
// flange, their nuts FLANGE_NUT into the mating part, turned so the hex's corners lie on ±Y as both
// parts' traps have them; part "clamp", the `bolts` M3 screws and nuts across the ears; or "all".
module tube_collar_hardware(len, part = "all", bolts = BOLTS) {
    assert(FLANGE_SCREW_L >= FLANGE_T + FLANGE_NUT + fastener_nut_h(FLANGE_SCREW),
           str("an ", FLANGE_SCREW, " x ", FLANGE_SCREW_L, " does not reach through its nut"));
    if (part == "all" || part == "flange") for (h = FLANGE_HOLES) translate([h.x, h.y, 0]) {
        translate([0, 0, FLANGE_T]) screw(FLANGE_SCREW, FLANGE_SCREW_L);
        translate([0, 0, -FLANGE_NUT]) mirror([0, 0, 1]) rotate(90) nut(FLANGE_SCREW);
    }
    if (part == "all" || part == "clamp")
        flanged_tube_clamp_hardware(C504, len, WALL, GAP, "M3", bolts, FLANGE_T, [], FLANGE_SCREW, FIT_PRESS, clamp_l = CLAMP_SCREW_L);
}

// The keys that turn the collar's screws, for an assembly's clash check (not parts of the robot): k's
// short leg as the round its corners sweep, seated on the head's top face, and its long arm's envelope
// swept `stroke` from angle a0 about the leg, at the leg's end.
module key_sweep(k, a0, stroke) let(w = key_r(k)) {
    cylinder(r = w, h = k[1], $fn = 24);
    translate([0, 0, k[1] - 2 * w]) rotate(a0) rotate_extrude(angle = stroke, $fn = 96) square([k[2], 2 * w]);
}
// On each flange screw, the arm swept KEY_STROKE about the direction away from the tube's axis; on each
// clamp screw, the leg along -X into the head on the +X ear, the arm from +Y toward +Z.
module tube_collar_keys(len, bolts = BOLTS) {
    for (h = FLANGE_HOLES) translate([h.x, h.y, FLANGE_T + fastener_head_h(FLANGE_SCREW)])
        key_sweep(KEY_M2, atan2(h.y, h.x) - KEY_STROKE / 2, KEY_STROKE);
    for (z = tube_collar_ear_zs(len, bolts)) translate([clamp_head_x(), tube_collar_ear_y(), z])
        multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) key_sweep(KEY_M3, 0, KEY_STROKE);
}

echo(tube_collar_head_clear = [for (h = FLANGE_HOLES) head_clear(h)]);
