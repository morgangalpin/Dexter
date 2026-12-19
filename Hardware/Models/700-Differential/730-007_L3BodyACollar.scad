// #730-007 L3 Body A Collar — parametric source ("revised" only).
// Holds the L3 tube's (C-505) far end to Diff Body A (specs/004.1 row 21): L2's flanged split clamp
// collar on C-505, its flange closed over the tube's end and set off Body A's step face by four M2
// adjusters, one beside each corner of the tube, which set and hold the L3 span and C-301's tension.
// ../l3_clamp.scad § BODY A'S FLANGE owns its sizes, its hardware and where it stands.
//
// FRAME, joints.scad's flanged_tube_clamp(): the tube on +Z, z = 0 the flange's back face (the tube's
// end bears on the back wall's inside), the sleeve out to z = l3c_a_len(), the slit and the ears on +Y
// (up in the robot).
//
// PRINT. Flange face down; the sleeve and ears stand up from it. The adjusters' pockets, open to the
// flange's sides, and the M3 holes across the ears print as horizontal bridges.

include <../joints.scad>
include <../l3_clamp.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;

l3c_walls();
l3_body_a_collar();
