// #210-004 Small Belt Director — parametric source.
// The Small Belt Director: belt_director.scad's shouldered sleeve, with S1 17.000 long (16.700 in `revised`). That file owns
// the measurements, the feature IDs and the fits.
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/200-ArmBody/), in that mesh's frame.
//   config = "revised"  — the same part with its head drawn as belt_director.scad's disc, its shank at the press clearance and T1, the cap's thread.

use <belt_director.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]

/* [Hidden] */
$fn = 144;

LENGTH         = 17.000;   // S1, previous
REVISED_LENGTH = 16.700;   // S1, revised: the span between the outer bearings at B and at C

belt_director(config == "previous" ? LENGTH : REVISED_LENGTH, config);
