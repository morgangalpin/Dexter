// #720-008 Diff Shaft Cap — parametric source. One per wrist.
// A printed nut on the thread at the Diff Gear Shaft's front end (#720-001,
// THE CAP'S THREAD). Its land bears on the inner race of Diff Body B's -X
// 6703, the one race on the shaft that faces the way Body B and the tool hang
// from Body A, so Body B is held on the shaft by the cap, the bearings and the
// shaft's Ø19 shoulder rather than by a press (004.1 row 28a;
// diff_params.scad, SHAFT CAP). It turns with that race, so nothing drags on
// it: snugged against the race, it stays put.
//
//   config = "revised"  — the only configuration: in "previous" the 6703's
//                         press is the only hold.
//
// FRAME: the shaft's axis on +Z, z = 0 the outer face (towards #720-002's
// hub), z = cap_h() the land's face on the 6703's inner race. The thread is
// drawn in the shaft's own frame shifted by CAP_END, so that the assembly
// draws the cap's female in phase with the shaft's male by placing the cap
// at CAP_END in the shaft's frame.
//
//   F1  flange    Ø SHAFT_CAP_OD (RUN inside Body B's Ø23 seat), z 0 .. cap_h() - RUN
//   L1  land      Ø inner_shoulder_d(6703), z cap_h() - RUN .. cap_h(): touches the
//                 inner race alone, so the flange stands RUN off the shield and outer race
//   T1  thread    female, the shaft's SHAFT_CAP_THREAD grown FIT_THREAD, right hand
//   N1  notches   two, across the flange at 0 and 180 deg, NOTCH_W wide, through the
//                 flange's height outside the ring round T1: a pair of needle-nose
//                 pliers' tips, or a flat bar across both, turns the cap
//
// SIZE. The cap fills the 2.27 from the 6703's face to RUN off the axle's hub
// shoulder; the flange is as wide as Body B's seat allows less RUN. The ring
// round T1 is JOINT_MIN_WALL where the notches cut the flange away.
//
// PRINT. On its z = 0 face, the land last; no overhang (the notches are open
// to the bed).

include <diff_params.scad>
use <720-001_DiffGearShaft.scad>

assert(config == "revised", "#720-008 exists only in the revised configuration");

/* [Hidden] */
CAP_Z    = shaft_cap_z();                       // [CAP_END, CAP_FACE] in the shaft's frame
CAP_H    = CAP_Z[1] - CAP_Z[0];
LAND_D   = inner_shoulder_d(BRG_6703);
THREAD_R = SHAFT_CAP_THREAD[0] / 2 + FIT_THREAD;   // T1's major radius
RING_R   = THREAD_R + JOINT_MIN_WALL;           // the ring the notches leave round T1
NOTCH_W  = 2.0;

function cap_h() = CAP_H;
function cap_land_w() = LAND_D / 2 - THREAD_R;

assert(SHAFT_CAP_OD / 2 - RING_R >= 1, "the cap's flange leaves no room for its notches");
assert(cap_land_w() > 0, "the cap's land does not reach past its thread");

module diff_shaft_cap() difference() {
    union() {
        cyl(d = SHAFT_CAP_OD, h = CAP_H - RUN, anchor = BOTTOM);
        cyl(d = LAND_D, h = CAP_H, anchor = BOTTOM);
    }
    // T1, in the shaft's frame moved down by CAP_END
    down(CAP_Z[0]) thread_fit(SHAFT_CAP_THREAD[0], SHAFT_CAP_THREAD[1], CAP_H,
                              internal = true, at = CAP_Z[0]);
    // N1
    for (s = [-1, 1])
        translate([s * (SHAFT_CAP_OD / 4 + RING_R / 2), 0, CAP_H / 2 - epsilon])
            cube([SHAFT_CAP_OD / 2 - RING_R + 2 * epsilon, NOTCH_W, CAP_H], center = true);
}

diff_shaft_cap();
