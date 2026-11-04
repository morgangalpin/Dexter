// SpanGauge_L2 — the L2 span gauge — parametric source.
// A printed bar laid beside the L2 tube (#200-005) that sets J2..J3 when the tube's sliding end is
// clamped. The tube bottoms on the Arm Body's socket floor, its datum; the Axis Intersection halves
// (#410-001) slide on its far end until their collar's flange meets the bar's far end, the near end on
// the L2 Tube Collar's (#200-007) flange. A tab on the bar is the bottom PCB Bracket's (#800-006) stop,
// 37.5 from the Arm Body joint (specs/008.10). span_gauge.scad owns the frame, the section and the
// print; the bar lies on the tube's side away from the PCB.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// THE SPAN. J2..J3 (specs/003 § Link lengths), less the Arm Body's box face from J2 (#200-001, through
// tube_collar.scad), the halves' end face from J3 (#410-001 END_Y), and a collar flange at each end.
// The far collar is taken to be tube_collar.scad's, as specs/004.1 row 10 has it; a different flange
// there changes span().
//
// CONSTRUCTION. One plan, in (x, y):
//
//     B1  bar       collar_bar_y() out, GAUGE_W wide, x 0 .. span()
//     T1  tab       x stop() - TAB_L .. stop(), in to TAB_IN; its +X face is the bracket's stop
//     J1  joggle    x stop() .. stop() + the bracket's height + GAUGE_CLEAR, out past the bracket's
//                   ring by GAUGE_CLEAR, so the bar passes the bracket it set
//
// The walls and bearing faces are asserted.

include <span_gauge.scad>
use <../800-Harness/800-006_PCBBracket.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
L2_SPAN    = 339.0945;   // specs/003 § Link lengths: J2..J3
AI_FACE    = 57.500;     // #410-001 END_Y: the halves' end face from J3
BRACKET_AT = 37.500;     // specs/008.10: the bottom PCB bracket's near face from the Arm Body joint
TAB_L      = 5.500;      // the tab's length along the bar
TAB_IN     = 15.000;     // the tab's inner edge from the tube's axis

function span()  = L2_SPAN - tube_collar_box_face() - AI_FACE - 2 * tube_collar_flange_t();
function stop()  = BRACKET_AT - tube_collar_flange_t();
function jog_y() = ring_half() + GAUGE_CLEAR;
function jog_x() = stop() + bracket_height() + GAUGE_CLEAR;

assert(collar_flange_bearing() >= 2, "the bar's end bears on under 2 of the collar's flange");
assert(TAB_IN - tube_collar_tube()[0] / 2 >= GAUGE_CLEAR, "the tab reaches the tube");
assert(ring_half() - TAB_IN >= 2, "the tab bears on under 2 of the bracket's ring");
assert(collar_bar_y() + GAUGE_W - jog_y() >= 2, "the joggle laps the bar by under 2");
echo(span_gauge_l2 = span(), bracket_stop = stop());

module plan_2d() {
    translate([0, collar_bar_y()]) square([stop(), GAUGE_W]);
    translate([stop() - TAB_L, TAB_IN]) square([TAB_L, collar_bar_y() + GAUGE_W - TAB_IN]);
    translate([stop() - TAB_L, jog_y()]) square([jog_x() - stop() + 2 * TAB_L, GAUGE_W]);
    translate([jog_x(), collar_bar_y()]) square([span() - jog_x(), GAUGE_W]);
}

module span_gauge_l2() gauge_extrude() plan_2d();

span_gauge_l2();
