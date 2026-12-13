// Joint coupon: qualifies a machine against ../joints.scad's joints before the parts that use them are
// printed (specs/007.2 § Print fits). fit_coupon.scad qualifies the slip, press and tap classes; this
// coupon qualifies the thread class and the fastened joints built on them. Each piece is printed as
// drawn, each carries a tag embossed with its value, and each plate prints on its own:
//
//   plate = "threads"        six male and female thread pairs, Ø16 x 8 long, at FIT_THREAD 0.15, 0.20
//                            and 0.25 on pitches 1.5 and 2.0: each male on a 22 AF hex flange, each
//                            female in a Ø24 ring
//   plate = "collet_round"   a collet union on a Ø22 round tube, grip 12: the seat stub, the collet
//                            and the union nut
//   plate = "collet_square"  the same on a 28.75 square tube, R1.5 corners (C-504's outside, the corner
//                            radius assumed until a tube is measured), keyed
//   plate = "clamps"         an M3 heat-set insert's pilot; a 10 long slice of a square-tube clamp on the
//                            28.75 tube; a slice of a lap collar on C-505's 22.0 square, R1.5 assumed,
//                            and a 20 x 20 R4 spigot drawn at C-505's 20.07 inside less FIT_PRESS; and a
//                            strake pinch on C-502 with its pad
//
// The machine passes when:
//   - one female of each pitch runs onto its male by hand, the full length, without rocking; the
//     smallest such FIT_THREAD goes into ../print_fit.scad;
//   - each collet slides along its tube with the nut loose, and, with the nut hand-tight, the tube
//     cannot be pulled or (square) turned by hand;
//   - the insert goes in square with an iron at its temperature and holds an M3 x 8 at hand torque;
//   - the 28.75 tube slides into the clamp slice and the 22.0 tube over the spigot, each by hand, and
//     each is held once its bolt is tight;
//   - the strake enters its slot by hand and is held once the set screw is snugged.
// A value that fails is corrected where it is owned (../print_fit.scad for a class, ../joints.scad for
// a joint's own size) and the coupon printed again, never by sanding.
//
// FRAME. Each plate on z = 0, its pieces in a row along +X and their tags on -Y.

include <../joints.scad>

plate = "threads";   // "threads", "collet_round", "collet_square", "clamps"

/* [Hidden] */
$fn = 96;
layer_height = 0.2;

TAG    = [24.000, 7.000, 1.600];        // a tag plate: across, out, thick
TEXT   = [3.000, 2 * layer_height];     // its text: size, embossed height
THREAD = [16.000, 8.000];               // the thread pairs: d, length
FLANGE = [22.000, 3.000];               // a male's hex flange: across flats, thick
RING_R = 12.000;                        // a female's ring
PAIRS  = [[0.15, 1.5], [0.20, 1.5], [0.25, 1.5], [0.15, 2.0], [0.20, 2.0], [0.25, 2.0]];   // FIT_THREAD, pitch
PAIR_X = 32.000;                        // the pairs' spacing along +X
FEMALE_Y = 40.000;                      // the females' row
ROUND  = 22.000;                        // the round tube, OD
SQUARE = [28.750, 1.500];               // C-504's outside, corner radius
L3     = [22.000, 1.500];               // C-505's outside, corner radius
L3_ID  = 20.070;                        // C-505's inside (007.1)
SPIGOT_R = 4.000;                       // the spigot's corner radius (the End Arm Hub's plug)
C502   = [5.588, 2.337];                // 007.1 C-502: w, t
GRIP   = 12.000;                        // the collets' grip

// A tag on -Y, its inner edge `edge` from the piece's centre, lapping the piece by 0.5.
module tag(label, edge) translate([0, -edge - TAG.y + 0.5, 0]) {
    translate([-TAG.x / 2, 0, 0]) cube(TAG);
    translate([0, TAG.y / 2, TAG.z - JOINT_LAP]) linear_extrude(TEXT[1] + JOINT_LAP)
        text(label, size = TEXT[0], halign = "center", valign = "center");
}
function pair_label(p) = str(p[0], " P", p[1]);

// --- Threads ------------------------------------------------------------------------------------------

module male(p) {
    linear_extrude(FLANGE.y) joint_hex_2d(FLANGE.x);
    thread_fit(THREAD[0], p[1], THREAD[1], at = FLANGE.y - JOINT_LAP, c = p[0]);
    tag(pair_label(p), FLANGE.x / 2);
}
module female(p) {
    difference() {
        cylinder(r = RING_R, h = THREAD[1]);
        thread_fit(THREAD[0], p[1], THREAD[1], internal = true, c = p[0]);
    }
    tag(pair_label(p), RING_R);
}
module threads_plate() for (i = [0 : len(PAIRS) - 1]) translate([i * PAIR_X, 0, 0]) {
    male(PAIRS[i]);
    translate([0, FEMALE_Y, 0]) female(PAIRS[i]);
}

// --- Collet unions ------------------------------------------------------------------------------------
// Each piece turned to print: the seat stub on its disc, the collet on its band, the nut on its end wall.

function collet_of(tube) = collet_spec(tube, GRIP);
module collet_pieces(tube, label, pitch_x) let(s = collet_of(tube), l = collet_thread_l(s), z = collet_nut_z(s), r = collet_nut_r(s)) {
    translate([0, 0, l + 3]) collet_union(tube, GRIP, "seat_stub");
    tag(str(label, " SEAT"), r);
    translate([pitch_x, 0, collet_band(s)]) mirror([0, 0, 1]) collet_union(tube, GRIP, "collet");
    translate([pitch_x, 0, 0]) tag(str(label, " COLLET"), collet_band_r(s));
    translate([2 * pitch_x, 0, z[1]]) mirror([0, 0, 1]) collet_union(tube, GRIP, "nut");
    translate([2 * pitch_x, 0, 0]) tag(str(label, " NUT"), r - JOINT_FLUTE);
}

// --- Clamps -------------------------------------------------------------------------------------------

module insert_block() {
    difference() {
        translate([-6, -6, 0]) cube([12, 12, 8]);
        translate([0, 0, 8]) insert_hole("M3");
    }
    tag("INSERT M3", 6);
}
module spigot() {
    linear_extrude(3) offset(r = 2) square(L3_ID, center = true);
    translate([0, 0, 3 - JOINT_LAP]) linear_extrude(10 + JOINT_LAP)
        offset(r = SPIGOT_R - FIT_PRESS) square(L3_ID - 2 * SPIGOT_R, center = true);
    tag("SPIGOT 20.07", L3_ID / 2 + 2);
}
module pinch_block() {
    difference() {
        translate([-4, -6, 0]) cube([14, 12, 12]);
        translate([0, 0, 6]) strake_pinch(C502, face = 10, slot_l = 12 + 2 * JOINT_EPS);
    }
    translate([3, 0, 0]) tag("C-502 PINCH", 6);
    // The pad, laid on its back: its thickness on z.
    translate([20, 0, -(C502[1] / 2 + FIT_PRESS)]) rotate([0, -90, 0]) strake_pinch(C502, part = "pad");
}
module clamps_plate() {
    insert_block();
    translate([40, 0, 0]) { square_tube_clamp(SQUARE[0], 10, 2.5, 2, bolts = 1, r = SQUARE[1]); tag("SQ 28.75", SQUARE[0] / 2 + 2.55); }
    translate([90, 0, 0]) { tube_lap_collar(L3, 10, 2.5, 2); tag("LAP 22.0 SQ", L3[0] / 2 + 2.55); }
    translate([130, 0, 0]) spigot();
    translate([165, 0, 0]) pinch_block();
}

if (plate == "threads") threads_plate();
if (plate == "collet_round") collet_pieces(ROUND, "22", 45);
if (plate == "collet_square") collet_pieces(SQUARE, "28.75", 65);
if (plate == "clamps") clamps_plate();
