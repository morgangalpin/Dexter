// #410-001 Axis Intersection Half, B — the nut half of the revised pair.
// 410-001_AxisIntersectionHalf.scad owns the part, its frame and every joint
// (its header's JOINTS): half B differs from half A only in what that file draws
// for half() == "B" — the face bolts' nuts in crush-rib traps where A has the
// heads' counterbores, the Front Panel's two nut traps, and R2's floor at the
// reference's depth where A's is deepened for the shim.
//
// Render it with -D config="revised", its only configuration ("previous" is the
// reference half, which 410-001_AxisIntersectionHalf.scad draws); the included
// file's `config` default is what -D overrides.

$half = "B";

include <410-001_AxisIntersectionHalf.scad>

assert(config == "revised", "half B exists in config=\"revised\" only");
