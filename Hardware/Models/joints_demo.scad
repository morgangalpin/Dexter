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
//   show = "threads"   the threads, each pair in one frame:
//            x   0  thread_fit Ø16 x 2 x 8, male in its female ring (Ø24)
//               40  thread_union Ø20 x 2 x 8, M3 lock: male and female
//               80  collet_union on a Ø8 tube, grip 8: seat stub, collet, and the nut a pitch above home
//              120  thread_fit Ø12 x 1.5 x 6 left-hand, male alone
//   show = "hardware"  the hardware solids: screw, nut (ribbed), washer, insert, and
//                      bolted_joint_hardware in station 0's frame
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
module demo_cutters() {
    demo_bolted(); demo_insert(); demo_tap(); demo_arc(); demo_clamps(); demo_strakes(); demo_groove(); demo_teardrop();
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
}

// The pairs a clash check takes: station 0's block and the screw and nut it was cut for; the insert's
// boss and an insert seated in it.
module demo_part(name) {
    if (name == "bolted_block") demo_bolted();
    if (name == "bolted_hw") translate([0, 0, demo_h()]) bolted_joint_hardware("M3", 6, 10, head_cbore = 3);
    if (name == "insert_boss") demo_insert();
    if (name == "insert") translate([20, 0, 8]) insert("M3");
}

if (clash != []) intersection() { demo_part(clash[0]); demo_part(clash[1]); }
else if (show == "cutters") demo_cutters();
else if (show == "threads") demo_threads();
else if (show == "hardware") demo_hardware();
