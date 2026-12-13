// joints.scad's gate: one instance of each of its modules, each in a block at a known station, which
// 950-Tooling/render.json renders on Manifold and probes (fits at FIT_SLIP and FIT_PRESS, probes at
// FIT_THREAD's and the vendors' sizes, and a clash check of the hardware solids against the cutters
// they were drawn for). Not a part: nothing here is printed.
//
//   show = "cutters"   the cutters and positives, one station each along +X:
//            x   0  bolted_joint M3, grip 6, 3 counterbore: block 12 x 12 x 11.55
//               20  insert_hole M3 (2 below) in an insert_boss 8 tall
//               40  tap_pilot M3 x 6: block 8 x 8 x 8
//               60  arc_slot r 10, w 3.3, -20..20 deg: plate 30 x 30 x 3
//               95  shaft_clamp_hub Ø8 x 10
//              125  square_tube_clamp 12 x 12 R1 x 10, wall 2, gap 1.5
//              155  tube_lap_collar Ø10 x 8, wall 2, gap 1.5
//              185  strake_pinch C-502 (face 10), its slot through, and its pad in place
//              215  strake_retainer C-502, M2: block below z = 0, the plate 0.5 above it
//              245  clip_groove Ø8 x 2 x 0.5 at z 5 on a rod
//              265  bolt_hole M3 x 10 teardrop along +Y at z 5, its roof on +Z: block 10 x 10 x 10
//              290  csk_hole M3 x 8 at FIT_SLIP: block 10 x 10 x 8
//              310  nut_trap M3 at the thin nut's depth, over an M3 hole: block 10 x 10 x 6
//              330  thread_lock_screw M3 at z 5, slot down (dir -Z): ring r 4 .. 9 x 10
//              360  drift_notch ×3 to Ø24 in a shoulder Ø20 under a Ø26 seat: disc r 16 x 8, shoulder face z 4
//              400  flanged_tube_clamp 12 x 12 R1 x 20, wall 2, gap 1, 2 M3; flange 30 x 30 x 3 with 4 M2
//              440  strake_pinch C-502 (face 10) with a pad 4 wide, its slot through, and its pad in place
//              480  strake_band on a 20 square body turned to r 14, 2.337 strakes, r 19 x 10, M3 x 5
//              520  screw_nut_slot M3 x 4 at z 5, slot up (+Z) 5: ring r 4.05 .. 12 x 10, the screw on +X
//              550  set_screw_dimple M2, counterbore 0.5, cone 1.15, in the +X face (x 555) at z 5:
//                   block 10 x 10 x 10
//              580  cone_wedge_seat M3, Ø3.3, e 0.35, in the +X face (x 585) at z 5: block 10 x 10 x 10
//   show = "threads"   the threads, each pair in one frame:
//            x   0  thread_fit Ø16 x 2 x 8, male in its female ring (Ø24)
//               40  thread_union Ø20 x 2 x 8, M3 lock: male and female
//               80  collet_union on a Ø8 tube, grip 8: seat stub, collet, and the nut a pitch above home
//              120  thread_fit Ø12 x 1.5 x 6 left-hand, male alone
//   show = "hardware"  the hardware solids: screw, nut (ribbed), washer, insert, and
//                      bolted_joint_hardware in station 0's frame; a countersunk screw, set screws
//                      (cup and flat, and at x 315 an M3 x 5 cone and at x 320 an M2 x 4 dog), a
//                      thin nut, and the hardware of stations 400, 480 and 520 (an M3 x 4 dog point,
//                      driven home to the bore, in its nut) in their frames
//   clash = [a, b]     two names from demo_part(): their intersection, for a clash check
//
// FRAME. Each station's block stands on z = 0, centred on (x, 0).

include <joints.scad>

show  = "cutters";
clash = [];

$fn = 96;

function demo_h() = bolted_joint_length("M3", 6, 3);

module demo_bolted() difference() {
    translate([-6, -6, 0]) cube([12, 12, demo_h()]);
    translate([0, 0, demo_h()]) bolted_joint("M3", 6, 3);
}
module demo_insert() translate([20, 0, 0]) difference() {
    translate([0, 0, 8]) insert_boss("M3", 8);
    translate([0, 0, 8]) insert_hole("M3", below = 2);
}
module demo_tap() translate([40, 0, 0]) difference() {
    translate([-4, -4, 0]) cube(8);
    translate([0, 0, 8]) tap_pilot("M3", 6);
}
module demo_arc() translate([60, 0, 0]) difference() {
    translate([-15, -15, 0]) cube([30, 30, 3]);
    translate([0, 0, 3]) arc_slot(10, 3.3, -20, 20, 3);
}
module demo_clamps() {
    translate([95, 0, 0]) shaft_clamp_hub(8, 10);
    translate([125, 0, 0]) square_tube_clamp(12, 10, 2, 1.5, bolts = 1, r = 1);
    translate([155, 0, 0]) tube_lap_collar(10, 8, 2, 1.5);
}
C502 = [5.588, 2.337];   // 007.1 C-502: w, t
module demo_strakes() {
    translate([185, 0, 6]) {
        difference() {
            translate([-4, -6, -6]) cube([14, 12, 12]);
            strake_pinch(C502, face = 10, slot_l = 12 + 2 * JOINT_EPS);
        }
        strake_pinch(C502, part = "pad");
    }
    translate([215, 0, 8]) {
        difference() {
            translate([-4, -6, -8]) cube([12, 12, 8]);
            strake_retainer(C502, part = "cut");
            joint_prism(-8 - JOINT_EPS, JOINT_EPS) square([fit_bore(C502[1], FIT_PRESS), fit_bore(C502[0], FIT_PRESS)], center = true);
        }
        translate([0, 0, 0.5]) strake_retainer(C502);
    }
}
module demo_groove() translate([245, 0, 0]) difference() {
    cylinder(d = 8, h = 10);
    translate([0, 0, 5]) clip_groove(8, 2, 0.5);
}
module demo_teardrop() translate([265, 0, 0]) difference() {
    translate([-5, -5, 0]) cube(10);
    translate([0, -5, 5]) rotate([90, 0, 0]) bolt_hole("M3", 10, teardrop = true);
}
module demo_csk() translate([290, 0, 0]) difference() {
    translate([-5, -5, 0]) cube([10, 10, 8]);
    translate([0, 0, 8]) csk_hole("M3", 8);
}
function demo_thin_depth() = nut_trap_depth("M3", thin = true);
module demo_thin() translate([310, 0, 0]) difference() {
    translate([-5, -5, 0]) cube([10, 10, 6]);
    translate([0, 0, 6]) { nut_trap("M3", demo_thin_depth()); bolt_hole("M3", 6); }
}
module demo_lock() translate([330, 0, 0]) difference() {
    cylinder(r = 9, h = 10);
    translate([0, 0, -JOINT_EPS]) cylinder(r = 4, h = 10 + 2 * JOINT_EPS);
    translate([0, 0, 5]) thread_lock_screw("M3", 4, 9, 5, dir = [0, 0, -1]);
}
module demo_drift() translate([360, 0, 0]) difference() {
    cylinder(r = 16, h = 8);
    translate([0, 0, -JOINT_EPS]) cylinder(d = 20, h = 4 + 2 * JOINT_EPS);
    translate([0, 0, 4]) cylinder(d = 26, h = 4 + JOINT_EPS);
    translate([0, 0, 4]) drift_notch(20, 24, 3, 4);
}
DEMO_FLANGED = [[12, 1], 20, 2, 1];              // section, len, wall, gap: 2 M3 need 20 for 1 mm along z
DEMO_FLANGE_HOLES = [for (x = [-11, 11], y = [-11, 11]) [x, y]];
module demo_flanged() translate([400, 0, 0])
    flanged_tube_clamp(DEMO_FLANGED[0], DEMO_FLANGED[1], DEMO_FLANGED[2], DEMO_FLANGED[3], holes = DEMO_FLANGE_HOLES)
        offset(r = 2) square(26, center = true);
module demo_flanged_hw() translate([400, 0, 0])
    flanged_tube_clamp_hardware(DEMO_FLANGED[0], DEMO_FLANGED[1], DEMO_FLANGED[2], DEMO_FLANGED[3], holes = DEMO_FLANGE_HOLES, hole_l = 6);
module demo_pinch_w() translate([440, 0, 6]) {
    difference() {
        translate([-4, -6, -6]) cube([14, 12, 12]);
        strake_pinch(C502, pad = [8, 2, 4], face = 10, slot_l = 12 + 2 * JOINT_EPS);
    }
    strake_pinch(C502, pad = [8, 2, 4], part = "pad");
}
DEMO_BAND = [10, 2.337, 14, 19];                 // half, strake_t, corner_r, outer_r
module demo_band() translate([480, 0, 5]) strake_band(DEMO_BAND[0], DEMO_BAND[1], DEMO_BAND[2], DEMO_BAND[3], 10, l = 5);
module demo_band_hw() translate([480, 0, 5]) strake_band_hardware(DEMO_BAND[0], DEMO_BAND[1], DEMO_BAND[3], l = 5);
DEMO_SLOT = [4.05, 12, 4, 5];                    // bore r, outer r, screw l, slot_len
module demo_slot() translate([520, 0, 0]) difference() {
    cylinder(r = DEMO_SLOT[1], h = 10);
    translate([0, 0, -JOINT_EPS]) cylinder(r = DEMO_SLOT[0], h = 10 + 2 * JOINT_EPS);
    translate([DEMO_SLOT[0], 0, 5]) screw_nut_slot("M3", DEMO_SLOT[2], DEMO_SLOT[3]);
}
module demo_slot_hw() translate([520 + DEMO_SLOT[0], 0, 5]) {
    translate([DEMO_SLOT[2], 0, 0]) rotate([0, 90, 0]) set_screw("M3", DEMO_SLOT[2], "dog");
    translate([screw_nut_slot_nut_x("M3"), 0, 0]) rotate([0, -90, 0]) nut("M3");
}
module demo_dimple() translate([550, 0, 0]) difference() {
    translate([-5, -5, 0]) cube(10);
    translate([5, 0, 5]) set_screw_dimple("M2", 0.5, 1.15);
}
module demo_wedge() translate([580, 0, 0]) difference() {
    translate([-5, -5, 0]) cube(10);
    translate([5, 0, 5]) cone_wedge_seat("M3", 3.3, 0.35);
}
module demo_cutters() {
    demo_bolted(); demo_insert(); demo_tap(); demo_arc(); demo_clamps(); demo_strakes(); demo_groove(); demo_teardrop();
    demo_csk(); demo_thin(); demo_lock(); demo_drift(); demo_flanged(); demo_pinch_w(); demo_band();
    demo_slot(); demo_dimple(); demo_wedge();
}

module demo_threads() {
    thread_fit(16, 2, 8);
    difference() { cylinder(r = 12, h = 8); thread_fit(16, 2, 8, internal = true); }
    translate([40, 0, 0]) { thread_union(20, 2, 8, "male"); thread_union(20, 2, 8, "female"); }
    translate([80, 0, 0]) {
        collet_union(8, 8, "seat_stub");
        collet_union(8, 8, "collet");
        translate([0, 0, 2]) collet_union(8, 8, "nut");   // a pitch above home: the same thread phase, off the band
    }
    translate([120, 0, 0]) thread_fit(12, 1.5, 6, hand = "left");
}

module demo_hardware() {
    bolted_joint_hardware("M3", 6, 10, head_cbore = 3);
    translate([20, 0, 0]) screw("M3", 8, "button", tapped = true);
    translate([30, 0, 0]) nut("M2", ribbed = true);
    translate([40, 0, 0]) washer("M2.5");
    translate([50, 0, 0]) insert("M2");
    translate([60, 0, 0]) screw("M2.6", 6, "none");
    demo_csk_screw();
    translate([300, 0, 0]) set_screw("M3", 4, "cup");
    translate([305, 0, 0]) set_screw("M2", 4);
    translate([315, 0, 0]) set_screw("M3", 5, "cone");
    translate([320, 0, 0]) set_screw("M2", 4, "dog");
    demo_thin_nut();
    demo_flanged_hw();
    demo_band_hw();
    demo_slot_hw();
}
module demo_csk_screw() translate([290, 0, 8]) screw("M3", 8, "csk");
module demo_thin_nut() translate([310, 0, 6 - demo_thin_depth()]) nut("M3", ribbed = true, thin = true);

// The pairs a clash check takes: station 0's block and the screw and nut it was cut for; the insert's
// boss and an insert seated in it; and each later station with the hardware drawn for it.
module demo_part(name) {
    if (name == "bolted_block") demo_bolted();
    if (name == "bolted_hw") translate([0, 0, demo_h()]) bolted_joint_hardware("M3", 6, 10, head_cbore = 3);
    if (name == "insert_boss") demo_insert();
    if (name == "insert") translate([20, 0, 8]) insert("M3");
    if (name == "csk_block") demo_csk();
    if (name == "csk_screw") demo_csk_screw();
    if (name == "thin_block") demo_thin();
    if (name == "thin_nut") demo_thin_nut();
    if (name == "flanged") demo_flanged();
    if (name == "flanged_hw") demo_flanged_hw();
    if (name == "band") demo_band();
    if (name == "band_hw") demo_band_hw();
    if (name == "slot") demo_slot();
    if (name == "slot_hw") demo_slot_hw();
}

if (clash != []) intersection() { demo_part(clash[0]); demo_part(clash[1]); }
else if (show == "cutters") demo_cutters();
else if (show == "threads") demo_threads();
else if (show == "hardware") demo_hardware();
