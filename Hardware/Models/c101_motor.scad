// C-101 NEMA 17 stepper: an envelope for assembly placement only, shared by
// the assemblies that place a motor. Its sizes are 007.1 C-101's: the 42.3
// square body with its corners turned to Ø50.8, the Ø22 pilot boss and the
// Ø5 × 24 shaft. The body length is the caller's, because each joint sets it
// to its own motor's measured length; c101_len() is the one they start from.
//
// FRAME. The axis on +Z, the rear face at z = 0, the mounting face at
// z = len, the boss and shaft beyond it.

// The body length every assembly draws, until the measured one replaces it.
function c101_len() = 48.000;

// The body's half-width, at its flats, and its turned corners' radius: what a
// part that clamps the body (#300-005) clears or bears on.
function c101_half() = 21.150;
function c101_corner_r() = 25.400;

module c101_motor_envelope(len) {
  intersection() {
    translate([-c101_half(), -c101_half(), 0]) cube([2 * c101_half(), 2 * c101_half(), len]);
    cylinder(r = c101_corner_r(), h = len);
  }
  translate([0, 0, len]) cylinder(d = 22, h = 2);
  translate([0, 0, len]) cylinder(d = 5, h = 24);
}
