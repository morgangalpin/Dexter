// SpanGauge_ExGear — the External Gear spacer's span gauge — parametric source.
// A printed block laid beside the External Gear spacer (#520-006) that sets the External Gear Mount's
// (#520-001) distance from J2 when the spacer's sliding end is clamped. The spacer bottoms on the Arm
// Body's -Y socket floor, its datum; the mount slides on its far end until its collar's flange meets
// the block's far end, the near end on the Spacer Tube Collar's (#200-008) flange. span_gauge.scad
// owns the frame, the section and the print.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// THE SPAN. J2 to the External Gear Mount's bore axis as the retired glue rig held it, less the Arm
// Body's box face from J2 (tube_collar.scad), the mount's column back face from its axis (#520-001
// BACK_X), and a collar flange at each end. The mount's collar is taken to be tube_collar.scad's, as
// specs/004.1 row 12 has it; a different flange there changes span().

include <span_gauge.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
EXGEAR_SPAN = 155.917;   // J2 to #520-001's bore axis: the retired GlueRig_ArmBodyToExGear's span
MOUNT_BACK  = 70.384;    // #520-001 BACK_X: the column's back face from the bore axis

function span() = EXGEAR_SPAN - tube_collar_box_face() - MOUNT_BACK - 2 * tube_collar_flange_t();

assert(collar_flange_bearing() >= 2, "the block's end bears on under 2 of the collar's flange");
echo(span_gauge_exgear = span());

module span_gauge_exgear() gauge_extrude() translate([0, collar_bar_y()]) square([span(), GAUGE_W]);

span_gauge_exgear();
