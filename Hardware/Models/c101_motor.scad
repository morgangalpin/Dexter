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

// The section of every strake that lies on the body's flats (J1, J2 and J3):
// C-510, .125" x .325" (007.1), radial x tangential. It is square-edged: on a
// flat, its outer corners stand at c101_strake_corner_r(), inside the Ø50
// bore of a 6810 it passes through.
function c101_strake() = [3.175, 8.255];
function c101_strake_corner_r() = norm([c101_half() + c101_strake()[0], c101_strake()[1] / 2]);

// The mounting face's four tapped M3 holes, on the 31.000 square, and their size: drawn at the screws'
// own Ø3.0, so a screw meets its hole line to line, and 4.5 deep, the common NEMA 17 drawing's depth,
// until the delivered motor is measured (specs/009 DC-22).
function c101_hole_axes() = [for (x = [-15.5, 15.5], y = [-15.5, 15.5]) [x, y]];
function c101_tap() = [3.000, 4.500];

// The envelope with those holes, for an assembly that draws the screws in them.
module c101_motor_tapped(len) difference() {
  c101_motor_envelope(len);
  for (p = c101_hole_axes()) translate([p.x, p.y, len - c101_tap()[1]]) cylinder(d = c101_tap()[0], h = c101_tap()[1] + 1);
}

module c101_motor_envelope(len) {
  intersection() {
    translate([-c101_half(), -c101_half(), 0]) cube([2 * c101_half(), 2 * c101_half(), len]);
    cylinder(r = c101_corner_r(), h = len);
  }
  translate([0, 0, len]) cylinder(d = 22, h = 2);
  translate([0, 0, len]) cylinder(d = 5, h = 24);
}
