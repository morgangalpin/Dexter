// SpanGauge_L2 — the L2 span gauge — parametric source.
// A printed bar laid beside the L2 tube (#200-005) that sets J2..J3 when the tube's sliding end is
// clamped. The tube bottoms on the Arm Body's socket floor, its datum. The bar's near end bears on the
// L2 Tube Collar's (#200-007) flange; the Axis Intersection halves (#410-001) slide on the tube's far
// end until their end face meets the bar's far end. The L2 Elbow Collar (#410-008) has its flange
// trapped in the halves' groove, behind that face, and its neck, sleeve and clamp ears stand out past
// it, so the bar passes beside the sleeve, under the ears, to the face. A tab on the bar is the bottom
// PCB Bracket's (#800-006) stop, where specs/008.10 step 7 puts it. span_gauge.scad owns the
// frame, the section and the print; the bar lies on the tube's side away from the PCB.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// THE SPAN. J2..J3 (specs/003 § Link lengths), less the Arm Body's box face from J2 (#200-001, through
// tube_collar.scad) and the near collar's flange on it, and less the halves' end face from J3
// (#410-001 end_y()). No flange stands between the far end and that face.
//
// CONSTRUCTION. One plan, in (x, y):
//
//     B1  bar       collar_bar_y() out, GAUGE_W wide, x 0 .. span()
//     T1  tab       x stop() - TAB_L .. stop(), in to TAB_IN; its +X face is the bracket's stop
//     J1  joggle    x stop() .. stop() + the bracket's height + GAUGE_CLEAR, out past the bracket's
//                   ring by GAUGE_CLEAR, so the bar passes the bracket it set
//
// The bar's far end lies on the halves' end face between their collar mouth and the face's edge, at
// the elbow collar's sleeve's side and below its ears, so it needs no joggle there. The walls, bearing
// faces and running gaps are asserted, and the bar's extent is echoed from the two faces' places on L2
// for render.json's extents check.

include <span_gauge.scad>
use <../800-Harness/800-006_PCBBracket.scad>
use <../400-EndArm/410-001_AxisIntersectionHalf.scad>
use <../400-EndArm/410-008_L2ElbowCollar.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
L2_SPAN    = 339.0945;   // specs/003 § Link lengths: J2..J3
BRACKET_AT = 72.000;     // specs/008.10 step 7: the bottom PCB bracket's near face from the Arm Body joint
TAB_L      = 5.500;      // the tab's length along the bar
TAB_IN     = 15.000;     // the tab's inner edge from the tube's axis

function near_face() = tube_collar_box_face() + tube_collar_flange_t();   // from J2
function far_face()  = L2_SPAN + end_y();                                 // from J2
// For ../800-Harness/harness_assembly.scad: the bracket's place, and the L2 tube's exposed span it
// centres the board on, the Arm Body's box face to the halves' end face, both from the box face.
function bracket_at() = BRACKET_AT;
function l2_exposed() = [0, far_face() - tube_collar_box_face()];
function span()  = L2_SPAN - tube_collar_box_face() - tube_collar_flange_t() + end_y();
function stop()  = BRACKET_AT - tube_collar_flange_t();
function jog_y() = ring_half() + GAUGE_CLEAR;
function jog_x() = stop() + bracket_height() + GAUGE_CLEAR;

assert(collar_flange_bearing() >= 2, "the bar's near end bears on under 2 of the collar's flange");
assert(TAB_IN - tube_collar_tube()[0] / 2 >= GAUGE_CLEAR, "the tab reaches the tube");
assert(ring_half() - TAB_IN >= 2, "the tab bears on under 2 of the bracket's ring");
assert(collar_bar_y() + GAUGE_W - jog_y() >= 2, "the joggle laps the bar by under 2");
assert(groove_y()[0] > end_y(), "the elbow collar's flange stands outside the halves' end face");
assert(mouth_half() <= collar_bar_y(), "the bar's far end overhangs the halves' collar mouth");
assert(end_face()[0] - collar_bar_y() >= 2, "the bar's far end bears on under 2 of the halves' end face");
assert(end_face()[1] >= GAUGE_H / 2, "the bar's far end reaches the halves' end face's chamfers");
assert(collar_bar_y() - elbow_collar_sleeve_half() >= GAUGE_CLEAR - 1e-9, "the bar runs under GAUGE_CLEAR off the elbow collar's sleeve");
assert(elbow_collar_ear_root() - GAUGE_H / 2 >= GAUGE_CLEAR, "the bar runs under GAUGE_CLEAR below the elbow collar's ears");
echo(span_gauge_l2 = span(), bracket_stop = stop());
echo(span_gauge_l2_box = [[0, TAB_IN, -GAUGE_H / 2], [far_face() - near_face(), jog_y() + GAUGE_W, GAUGE_H / 2]]);

module plan_2d() {
    translate([0, collar_bar_y()]) square([stop(), GAUGE_W]);
    translate([stop() - TAB_L, TAB_IN]) square([TAB_L, collar_bar_y() + GAUGE_W - TAB_IN]);
    translate([stop() - TAB_L, jog_y()]) square([jog_x() - stop() + 2 * TAB_L, GAUGE_W]);
    translate([jog_x(), collar_bar_y()]) square([span() - jog_x(), GAUGE_W]);
}

module span_gauge_l2() gauge_extrude() plan_2d();

span_gauge_l2();
