// SpanGauge_L3 — the L3 span gauge — parametric source.
// A printed bar laid beside the L3 tube (#420-003) that sets J3..J4 when the tube's sliding end is
// drilled and bolted. The tube bottoms on the End Arm Hub's counterbore floor, its datum, and is bolted there
// (#420-001 § CLAMP), the bar passing beside the hub's lower bracket; Diff Body A (#730-001) slides its spigot into the far end until its Ø60 top plate
// meets the bar's concave far end, the near end on the hub's front face; the tube is then
// drilled through Body A's spigot and bolted (#730-001 § L3 BOLTS). span_gauge.scad owns the frame and the print.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// FRAME. span_gauge.scad's, which is the hub's own turned so: x = 0 on the hub's front face, J4's axis
// on x = J3..J4 less the front face's x, parallel to z. The bar's z band is the hub's bottom plate,
// below the belt channels; Body A's top plate (its z 20 .. 22) lands inside that band (robot_assembly's
// landing, z -36.5 .. -34.5 in the hub's frame).
//
// THE SPAN. J3..J4 (specs/003 § Link lengths): the far end is an arc of Body A's top plate's radius
// about J4's axis, so the bar meets the plate line to line at the span.
//
// CONSTRUCTION. One plan, in (x, y): y from BAR_IN, clear of the tube and its bolts at Body A, to the front
// face's edge, x from 0 to the arc. The walls are asserted.

include <span_gauge.scad>
use <../400-EndArm/420-001_EndArmHub.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
L3_SPAN = 307.500;   // specs/003 § Link lengths: J3..J4
RIM_D   = 60.000;    // #730-001 TOP_D (not read through `use`: that file's BOSL2 globals warn outside it)
// The bar's inner face, where it stood beside the withdrawn L3 Lap Collar (#730-003); it stays, so the gauge
// is unchanged. At Body A it passes the washers of the tube's two bolts, which reach |y| BOLT_REACH.
BAR_IN     = 14.450;
BOLT_REACH = 11.050;   // #730-001's L3 bolts at |y| 8.55, the M2 washer's 5.0 outside (read as RIM_D is)

function rim_r()  = RIM_D / 2;
function axis_x() = L3_SPAN - hub_front_face()[0];          // J4's axis, from the front face
function bar_y()  = [BAR_IN, hub_front_face()[1]];
function end_x(y) = axis_x() - sqrt(rim_r() * rim_r() - y * y);

assert(bar_y()[1] - bar_y()[0] >= 2.5, "the bar is under 2.5 wide");
assert(hub_bottom_plate()[1] - hub_bottom_plate()[0] >= GAUGE_H, "the hub's bottom plate is lower than the bar");
assert(l3_bracket_half_w() + GAUGE_CLEAR <= bar_y()[0], "the hub's lower bracket stands in the bar's way");
assert(BOLT_REACH + GAUGE_CLEAR <= bar_y()[0], "the L3 bolts' washers at Body A stand in the bar's way");
echo(span_gauge_l3 = [end_x(bar_y()[0]), end_x(bar_y()[1])]);

module plan_2d() let(y = bar_y(), n = 24)
    polygon(concat([[0, y[0]], [0, y[1]]],
                   [for (i = [0 : n]) let(yy = y[1] - (y[1] - y[0]) * i / n) [end_x(yy), yy]]));

module span_gauge_l3() gauge_extrude() plan_2d();

span_gauge_l3();
