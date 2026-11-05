// #410-007 6807 Shim — parametric source.
// The shims that take up the 6807 stack's end play between the two Axis Intersection Halves
// (specs/004.1 row 14; 008.7). The halves seat face to face, which fixes the span between their
// pockets' floors; half A's floor is drawn SHIM_ROOM deeper than the reference's
// (410-001_AxisIntersectionHalf.scad § JOINTS, B2). One ring, or two stacked, goes under half A's
// 6807 outer race, chosen at assembly as the thickest that still lets the New Belt Pulley turn
// freely with the halves bolted.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// FRAME. The ring on +Z about its axis, z = 0 its face on the pocket's floor. `layer = "set"`
// draws the print set, the rings side by side along X.
//
// SIZES. Each ring covers only the outer race: its OD the half's pocket at FIT_SLIP inside (a
// printed part in a printed bore), its ID FIT_SLIP outside the outer race's land, d + 2 (D - d) / 3,
// so it stands clear of the shield and the inner race. The set is SHIMS thick, each a whole number
// of LAYER: 2, 3 and 4 layers at 0.100, the finer of 007.2 § Print profile's two layer heights. At
// 0.125 the set is 0.250 / 0.375 / 0.500 (2, 3 and 4 layers); no shim is a single layer, whose
// height would be set by the first layer's squish rather than by the machine's Z step. Measure each
// ring before choosing.
//
// PRINT. Flat, at LAYER, with no top or bottom skin distinction (every layer is solid).

include <../print_fit.scad>
use <410-001_AxisIntersectionHalf.scad>

/* [Configuration] */
config = "revised"; // [revised]
// What to draw: one ring, or the print set
layer = "ring"; // [ring, set]
// The ring's thickness, for layer = "ring"
shim = 0.300;

/* [Hidden] */
$fn = 180;
BEARING  = [35.000, 47.000];             // 6807: d, D (C-402)
SHIMS    = [0.200, 0.300, 0.400];
LAYER    = 0.100;

function shim_od() = pocket_d_revised() - 2 * FIT_SLIP;
function shim_id() = BEARING[0] + 2 * (BEARING[1] - BEARING[0]) / 3 + 2 * FIT_SLIP;
function shim_set() = SHIMS;

for (t = SHIMS) assert(abs(t / LAYER - round(t / LAYER)) < 1e-6 && round(t / LAYER) >= 2,
                       str("a ", t, " shim is not two or more whole layers of ", LAYER));
assert(shim_room() >= SHIMS[1] - 1e-9, "half A's shim room is less than the nominal shim");

module bearing_shim(t) difference() {
    cylinder(d = shim_od(), h = t);
    translate([0, 0, -1]) cylinder(d = shim_id(), h = t + 2);
}

if (layer == "ring") bearing_shim(shim);
else for (i = [0 : len(SHIMS) - 1]) translate([i * (shim_od() + 5), 0, 0]) bearing_shim(SHIMS[i]);
