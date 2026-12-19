// SpanGauge_L3 — the L3 span gauge — parametric source.
// A printed bar laid beside the L3 tube (#420-003) that sets J3..J4 at the nominal span. The tube bottoms on
// the End Arm Hub's counterbore floor, its datum, and is held there by the L3 Hub Collar (#420-005,
// #420-001 § CLAMP); the L3 Body A Collar (#730-007) is on its far end. The bar's near end stands on the
// hub's front face; Body A's four adjusters are turned alike until its Ø60 top plate meets the bar's concave
// far end (../l3_clamp.scad § THE SPAN). span_gauge.scad owns the frame and the print.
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
// CONSTRUCTION. One plan, in (x, y), the bar's width throughout. Near the hub it runs from BAR_IN, clear of
// the tube and the hub's collar, out toward the front face's edge, its end on the face. Mid-span, clear of
// both collars, it jogs out over JOG so that at Body A it passes outside the Body A Collar's flange and
// Body A's L3 bosses (the flange's half-width, l3c_a_hw()), and ends on the arc. The walls are asserted.

include <span_gauge.scad>
use <../400-EndArm/420-001_EndArmHub.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
L3_SPAN = 307.500;   // specs/003 § Link lengths: J3..J4
RIM_D   = 60.000;    // #730-001 TOP_D (not read through `use`: that file's BOSL2 globals warn outside it)
// The bar's inner face beside the hub, where it stood beside the withdrawn L3 Lap Collar (#730-003); the
// assert on l3_bracket_half_w() below keeps it clear of the hub's collar.
BAR_IN     = 14.450;
JOG        = [100.000, 10.000];   // the jog's start along the bar, and its run: mid-span, clear of both collars

function rim_r()  = RIM_D / 2;
function axis_x() = L3_SPAN - hub_front_face()[0];          // J4's axis, from the front face
function bar_y()  = [BAR_IN, hub_front_face()[1]];
function far_y()  = let(y0 = l3c_a_hw() + GAUGE_CLEAR) [y0, y0 + bar_y()[1] - bar_y()[0]];
function end_x(y) = axis_x() - sqrt(rim_r() * rim_r() - y * y);

assert(bar_y()[1] - bar_y()[0] >= 2.5, "the bar is under 2.5 wide");
assert(hub_bottom_plate()[1] - hub_bottom_plate()[0] >= GAUGE_H, "the hub's bottom plate is lower than the bar");
assert(l3_bracket_half_w() + GAUGE_CLEAR <= bar_y()[0], "the hub's L3 collar stands in the bar's way");
assert(JOG[0] >= l3c_hub_len() + GAUGE_CLEAR, "the bar jogs out beside the hub's L3 collar");
assert(far_y()[1] < rim_r(), "the bar's far end runs off Body A's top plate");
echo(span_gauge_l3 = [end_x(far_y()[0]), end_x(far_y()[1])], far_y = far_y());

module plan_2d() let(y = bar_y(), f = far_y(), n = 24)
    polygon(concat([[0, y[0]], [0, y[1]], [JOG[0], y[1]], [JOG[0] + JOG[1], f[1]]],
                   [for (i = [0 : n]) let(yy = f[1] - (f[1] - f[0]) * i / n) [end_x(yy), yy]],
                   [[JOG[0] + JOG[1], f[0]], [JOG[0], y[0]]]));

module span_gauge_l3() gauge_extrude() plan_2d();

span_gauge_l3();
