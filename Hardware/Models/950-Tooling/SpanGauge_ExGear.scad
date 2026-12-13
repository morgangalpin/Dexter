// SpanGauge_ExGear — the External Gear spacer's span gauge — parametric source.
// A printed block laid under the External Gear spacer (#520-006) that sets the External Gear Mount's
// (#520-001) nominal distance from J2 before the jacks are first turned (specs/008.8). The spacer bottoms
// on the Arm Body's -Y socket floor, its datum. Both its collars are Spacer Tube Collars (#200-008), the
// Arm Body's on the box face and the Mount's on the column's back face; the block's near end bears on the
// Arm Body's collar's flange and its far end on the Mount's. span_gauge.scad owns the frame, the section
// and the print.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// THE SPAN. tube_collar.scad's nominal span, the box face to the column's back face, less a collar's
// flange at each end.
//
// PLACE. Under the tube, its +Y down: beside it, at the axis's height, the collars' jack lugs stand in
// the way, and above it their clamp ears. Under the tube each end bears on its flange's foot below the
// sleeve, between the two lower M2 flange screws' heads (both asserted).

include <span_gauge.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
function span() = tube_collar_spacer_span() - 2 * tube_collar_flange_t();
// The block's end on a flange's foot, below the sleeve, at the block's sides (x = +-GAUGE_H / 2); and its
// sides off the lower flange screws' heads.
function foot_bearing() = tube_collar_flange_half_h(GAUGE_H / 2) - collar_bar_y();
function head_clear() = min([for (h = tube_collar_flange_holes()) if (h.y < 0)
    abs(h.x) - fastener_head_d(tube_collar_flange_screw()) / 2 - GAUGE_H / 2]);

assert(foot_bearing() >= 2, "the block's end bears on under 2 of the collar's flange");
assert(head_clear() >= GAUGE_CLEAR, "the block meets a lower flange screw's head");
echo(span_gauge_exgear = span(), span_gauge_exgear_bearing = foot_bearing(), span_gauge_exgear_head_clear = head_clear());

module span_gauge_exgear() gauge_extrude() translate([0, collar_bar_y()]) square([span(), GAUGE_W]);

span_gauge_exgear();
