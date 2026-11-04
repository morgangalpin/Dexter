// #200-008 Spacer Tube Collar — parametric source.
// Holds the Ex Gear spacer tube (#520-006, C-504) in the Arm Body's -Y socket (specs/004.1 row 11,
// specs/008.1). tube_collar.scad owns the construction and the dimensions; this part is that collar
// SPACER_COLLAR_LEN long. The spacer stands 37.0 clear between the box's face and the Ex Gear Mount's
// column (155.917 - 48.533 - 70.384), and the Ex Gear Mount's own collar (#520-001's end, B6) takes the
// same length from the other face, so each is 17.0 and 3.0 is left between their ends.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// FRAME, tube_collar.scad's: the tube on +Z, z = 0 the flange's back face, the slit on +Y.

include <tube_collar.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
SPACER_COLLAR_LEN = 17.000;

function spacer_collar_len() = SPACER_COLLAR_LEN;

tube_collar(SPACER_COLLAR_LEN);
