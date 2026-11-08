// RodDrillJig — the CF rod's pin-hole drill jig — parametric source (CR-3A21).
// A printed block that guides a Ø ROD_PIN_HOLE_D drill through the wall of the differential's CF rod
// (#720-006, C-506) at the rod pins' two stations (specs/008.6 step 16; 700-Differential/diff_params.scad,
// ROD PINS). Each station is a blind bore that the rod's end bottoms in, so each set of holes is placed
// from its own end and the rod's cut length takes no part in it; the two sets need no angle between them.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
//   - The axle station, from the top face: 4 guides on 90 deg, rod_pin_from_axle_end() from its floor.
//   - The pulley station, from the bottom face: 3 guides on 120 deg, ROD_PIN_SLACK beyond
//     rod_pin_from_pulley_end() from its floor. Each pulley hole is drilled twice: once with the rod's end
//     on the floor, and once on the SHIM, 2 x ROD_PIN_SLACK thick, which takes the second drilling that
//     much nearer the end. The two make the hole's slot along the rod.
//
// FIT. The bores take the rod at the press clearance, as the parts' bores do; the guides take the drill
// at the press clearance. A vent through the floor lets the rod be pushed out and the chips fall clear.
//
// FRAME: the bores on +Z, the pulley station's mouth on z = 0 and the axle station's on z = JIG_L; the
// shim beside the block on +X. PRINT: as drawn, on z = 0; the guides print as short horizontal holes.

include <../700-Differential/diff_params.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
JIG_OD      = 24.0;
JIG_BORE    = fit_bore(CF_ROD_D, PRESS);
GUIDE_D     = fit_bore(ROD_PIN_HOLE_D, PRESS);
JIG_FLOOR   = 3.0;
JIG_VENT_D  = 5.0;
JIG_BEYOND  = 4.0;      // each bore's depth past its farthest guide
SHIM_T      = 2 * ROD_PIN_SLACK;
SHIM_D      = fit_pin(JIG_BORE, SLIP);

// The guides' heights above each station's floor, and the stations' depths.
AXLE_GUIDE    = rod_pin_from_axle_end();
PULLEY_GUIDE  = rod_pin_from_pulley_end() + ROD_PIN_SLACK;
AXLE_DEPTH    = AXLE_GUIDE + JIG_BEYOND;
PULLEY_DEPTH  = PULLEY_GUIDE + JIG_BEYOND;
JIG_L         = PULLEY_DEPTH + JIG_FLOOR + AXLE_DEPTH;
AXLE_ANG      = [for (k = [0 : 3]) 90 * k];
PULLEY_ANG    = [for (k = [0 : 2]) 120 * k];

// The walls: each guide to its station's mouth, the floor, and the shim's ring round the vent.
function jig_mouth_walls() = [AXLE_DEPTH - AXLE_GUIDE - GUIDE_D / 2, PULLEY_DEPTH - PULLEY_GUIDE - GUIDE_D / 2];
function jig_shim_wall() = (SHIM_D - JIG_VENT_D) / 2;
assert(min(jig_mouth_walls()) >= JOINT_MIN_WALL, str("a guide leaves ", jig_mouth_walls(), " to its mouth"));
assert(JIG_FLOOR >= JOINT_MIN_WALL && jig_shim_wall() >= JOINT_MIN_WALL, "the jig's floor or shim is too thin");
assert(SHIM_T >= JOINT_MIN_WALL, str("the jig's shim is ", SHIM_T, " thick"));
echo(rod_drill_jig = [AXLE_GUIDE, PULLEY_GUIDE - SHIM_T, PULLEY_GUIDE], rod_drill_jig_walls = jig_mouth_walls());

// The guides of one station, at height z, along +X from the bore's axis.
module jig_guides(z, angles) for (a = angles) zrot(a) up(z) yrot(90) cyl(d = GUIDE_D, h = JIG_OD, anchor = BOTTOM);

module rod_drill_jig() difference() {
    cyl(d = JIG_OD, h = JIG_L, anchor = BOTTOM);
    down(epsilon) cyl(d = JIG_BORE, h = PULLEY_DEPTH + epsilon, anchor = BOTTOM);
    up(JIG_L - AXLE_DEPTH) cyl(d = JIG_BORE, h = AXLE_DEPTH + epsilon, anchor = BOTTOM);
    down(epsilon) cyl(d = JIG_VENT_D, h = JIG_L + 2 * epsilon, anchor = BOTTOM);
    jig_guides(PULLEY_DEPTH - PULLEY_GUIDE, PULLEY_ANG);
    jig_guides(JIG_L - AXLE_DEPTH + AXLE_GUIDE, AXLE_ANG);
}

module rod_drill_jig_shim() difference() {
    cyl(d = SHIM_D, h = SHIM_T, anchor = BOTTOM);
    down(epsilon) cyl(d = JIG_VENT_D, h = SHIM_T + 2 * epsilon, anchor = BOTTOM);
}

// The shim's place beside the block, and the print's extent, for render.rs --verify.
SHIM_X = JIG_OD / 2 + 4 + SHIM_D / 2;
function rod_drill_jig_box() = [[-JIG_OD / 2, -JIG_OD / 2, 0], [SHIM_X + SHIM_D / 2, JIG_OD / 2, JIG_L]];
echo(rod_drill_jig_box = rod_drill_jig_box());

rod_drill_jig();
right(SHIM_X) rod_drill_jig_shim();
