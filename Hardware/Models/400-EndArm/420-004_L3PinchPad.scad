// #420-004 L3 Pinch Pad — parametric source.
// The pad the End Arm Hub's set screw drives up onto the L3 tube's bottom wall, so the screw's point
// bears on printed plastic and not on the 0.97 mm carbon wall (specs/004.1 row 18). It sits in the
// hub's K1 pocket; 420-001_EndArmHub.scad § PINCH owns where, why, and the pad's size (PAD).
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// FRAME. The pad's underside (the screw's face) at z = 0, centred on the origin, its length along X
// (the tube's axis) and its width along Y, as it lies in the hub.

use <420-001_EndArmHub.scad>

/* [Configuration] */
config = "revised"; // [revised]

l3_pinch_pad();
