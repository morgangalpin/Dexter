// #912-004 Strake Pad — parametric source.
// The pad of the Span Mount's strake pinch (#912-001 P1): it goes down the strake slot beside the strake
// and into its pocket, and the M2 set screw behind it drives it onto the strake (specs/008.11 steps 1-2).
//
//   config = "revised" — the only config: the part is new in CR-3A21 and has no reference.
//
// FRAME. The Span Mount's (912-001_SpanMount.scad), where the assembly places it: the roll axis on +Z,
// the pad standing FIT_PRESS off the strake's +X face.
//
// GEOMETRY. joints.scad's strake_pinch, part "pad", with the Span Mount's P1 parameters (PINCH_*): a
// block 1.8 (x) by 4.0 (y) by 8.0 (z). Its pocket in the Span Mount is FIT_SLIP larger all round.

use <912-001_SpanMount.scad>

/* [Configuration] */
// Parameter set: the part is new, so revised is its only one
config = "revised"; // [revised]

strake_pad();
