// Grip tubes — the parallel gripper's and the claw's grip pads (CR-3A21, specs/004.1 rows 35 and 36).
// Each finger takes a length of stretchy silicone tubing, pulled over its grip section like a tight glove,
// and pulled off to replace it. Two shallow grooves round the finger, one near each end of the tube, take
// the stretched tube in, so that it neither rolls nor slides off. This file owns the tubing, the grooves
// and the modules that cut and draw them on a tapered finger (920-001, 920-002); the claw's curved fingers
// carry the same tube and groove sections along their shank and arc (930-ClawGripper/claw_params.scad, GRIP
// TUBES).
//
//     fingers        tubing, relaxed            length   stretch round the grip section
//     920-001/-002   silicone 15 ID x 18 OD     30       15 % at the tip, 23 % at the tube's lower end
//     930 fingers    silicone 7 ID x 10 OD      64       19 %, round the 7 x 7 blade
//
// Both are Shore 50A. A tube is drawn at its stretched wall, the relaxed wall over the stretch (1.2), line
// to line with the finger and bridging its grooves.

include <../joints.scad>

/* [Hidden] */
GRIP_TUBE_PARALLEL = [15.000, 18.000, 30.000];   // ID, OD, length
GRIP_TUBE_CLAW     = [7.000, 10.000, 64.000];
GRIP_STRETCH       = 1.200;
GRIP_GROOVE        = [0.500, 2.000];             // depth, width
GRIP_GROOVE_IN     = [8.500, 3.500];             // a parallel finger's grooves' centres: in from the tip, and
                                                 // from the tube's lower end; the tip's 2 mm is too thin for one
GRIP_SEGMENTS      = 10;                         // a tube's hull steps: the taper's rounded corners within 0.01

function grip_tube_parallel() = GRIP_TUBE_PARALLEL;
function grip_tube_claw() = GRIP_TUBE_CLAW;
function grip_groove() = GRIP_GROOVE;
function grip_tube_wall(t) = (t[1] - t[0]) / 2 / GRIP_STRETCH;

// A tapered finger whose tip stands at `top`: the tube's z span, and its grooves' centres.
function grip_tube_z(top) = [top - GRIP_TUBE_PARALLEL[2], top];
function grip_groove_z(top) = [top - GRIP_GROOVE_IN[0], top - GRIP_TUBE_PARALLEL[2] + GRIP_GROOVE_IN[1]];

// The finger's section at z, grown by r: the children's plan within band(z) = [x0, x1].
module grip_section_2d(z, band, r = 0) let(b = band(z)) offset(r = r) intersection() {
    children();
    translate([b[0], -50]) square([b[1] - b[0], 100]);
}

// The finger between z[0] and z[1], grown by r, as n hulls of its sections. The finger is convex and its
// taper linear, so each hull lies within it and departs from it only at the plan's rounded corners.
module grip_hull(z, band, r = 0, n = 1) for (i = [0 : n - 1])
    let(a = z[0] + (z[1] - z[0]) * i / n, b = z[0] + (z[1] - z[0]) * (i + 1) / n)
        hull() for (t = [a, b]) translate([0, 0, t]) linear_extrude(0.01) grip_section_2d(t, band, r) children();

// The grooves, to subtract from the finger: each a ring GRIP_GROOVE deep round the section.
module grip_grooves(top, band) let(w = GRIP_GROOVE[1] / 2) for (c = grip_groove_z(top)) difference() {
    grip_hull([c - w, c + w], band, 1) children();
    grip_hull([c - w, c + w], band, -GRIP_GROOVE[0]) children();
}

// The tube on the finger, its inside 0.02 off the finger's hull so that it never reads as an overlap.
module grip_tube(top, band) let(z = grip_tube_z(top), t = grip_tube_wall(GRIP_TUBE_PARALLEL)) difference() {
    grip_hull(z, band, t, GRIP_SEGMENTS) children();
    grip_hull(z + [-1, 1], band, 0.02, GRIP_SEGMENTS + 1) children();
}

// The thinnest wall a groove leaves through a section `thick` across.
function grip_groove_wall(thick) = thick - 2 * GRIP_GROOVE[0];
