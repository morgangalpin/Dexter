// #200-007 L2 Tube Collar — parametric source.
// Holds the L2 tube (#200-005, C-504) in the Arm Body's +Y socket (specs/004.1 row 9, specs/008.1).
// tube_collar.scad owns the construction and the dimensions; this part is that collar L2_COLLAR_LEN
// long, the 31 mm grip the review chose.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// FRAME, tube_collar.scad's: the tube on +Z, z = 0 the flange's back face, the slit on +Y.

include <tube_collar.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
L2_COLLAR_LEN = 31.000;

function l2_collar_len() = L2_COLLAR_LEN;

tube_collar(L2_COLLAR_LEN);
