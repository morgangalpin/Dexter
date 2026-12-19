// #420-005 L3 Hub Collar — parametric source.
// Holds the L3 tube (C-505) to the End Arm Hub (#420-001), its flange flush on the hub's front face
// (specs/004.1 row 18; 420-001 § CLAMP). ../l3_clamp.scad owns the construction and the dimensions: this
// part is its l3_hub_collar().
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// FRAME, ../l3_clamp.scad's collar frame: the tube on +Z, z = 0 the flange's back face, the slit and the
// ears on +Y (up in the robot).
//
// PRINT. Flange face down, as ../200-ArmBody/tube_collar.scad § PRINT has it.

include <../joints.scad>
include <../l3_clamp.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;

l3_hub_collar();
