// #720-004 Diff Shaft Pulley — parametric source (DC-12).
// The 80T GT2 input pulley of the Diff Gear Shaft's channel, in "revised"
// only. In "previous" the shaft's own 40T band is that pulley and this part
// does not exist.
//
// A ring rather than teeth on the shaft, because the shaft enters Diff Body A
// through the 6705's Ø25 bore and an 80T tooth ring cannot follow it. The ring
// is set into Body A's pulley chamber through the +X window first, and the
// shaft is then driven through it (specs/008 § 008.6). Its bore is the female
// of the shaft's band, so the band keys it like a spline and carries the
// torque. The band's master tooth (diff_params.scad, SHAFT LOCK) lets the
// ring go on at one angle only, either end up.
//
// One radial M2 x 10 cone-point set screw (ISO 4027) holds it along the band
// (004.1 row 25). The screw runs in from outside, through an opening in the
// 80T teeth on one of their grooves, and through an M2 nut trapped at
// mid-wall (joints.scad's thread_lock_screw(), its slot open to the ring's +Z
// end face). Its point seats in the band's dimple, below the root of a band
// tooth. It is driven and undone with a 0.9 hex key through Body A's +X
// window, with the stage-2 belt on or off.
//
// Authored in 720-001's frame, on SHAFT_RING_Z: the band's span, SLIP along,
// where the dimple's cone sets the ring. The assembly places it with the
// shaft's own transform. The exported mesh is based at z = 0 for printing.

include <diff_params.scad>

assert(config == "revised",
       "#720-004 exists only in the revised configuration (DC-12)");

/* [Hidden] */
FLANGE_H    = 0.75;     // each flange; leaves a 6.5 mm belt band
FLANGE_OVER = 0.5;      // flange radius over the tooth tip
SPLINE_GAP  = SLIP;     // radial gap over the band: the slip clearance, so
                        //   the ring slides along the band by hand

RING_H      = SHAFT_RING_Z[1] - SHAFT_RING_Z[0];
FLANGE_R    = PULLEY_TIP_D / 2 + FLANGE_OVER;

// The lock screw's hole runs from the ring's bore out through the tip of its
// own 80T teeth. Outside the root, that is the opening the screw goes in by:
// the teeth's groove alone is 1.6 wide against the screw's 2.0. The nut
// stands at mid-wall, LOCK_NUT_R being its trap's inner and outer faces.
LOCK_R     = [BAND_TIP_D / 2 + SPLINE_GAP, PULLEY_TIP_D / 2];
LOCK_NUT_R = [for (s = [-1, 1]) (LOCK_R[0] + LOCK_R[1]) / 2 + s * nut_trap_depth(SHAFT_LOCK_SIZE) / 2];
assert(PULLEY_ROOT_D / 2 - LOCK_NUT_R[1] >= JOINT_MIN_WALL,
       str("the lock nut's trap leaves ", PULLEY_ROOT_D / 2 - LOCK_NUT_R[1], " to the 80T root"));
assert(LOCK_NUT_R[0] - LOCK_R[0] >= JOINT_MIN_WALL,
       str("the lock nut's trap leaves ", LOCK_NUT_R[0] - LOCK_R[0], " to the bore"));
assert(RING_H / 2 - joint_hex_r(nut_trap_af(SHAFT_LOCK_SIZE)) >= JOINT_MIN_WALL,
       str("the lock nut leaves ", RING_H / 2 - joint_hex_r(nut_trap_af(SHAFT_LOCK_SIZE)), " to the ring's -Z face"));
// The opening breaks only the belt band, clear of both flanges.
assert(RING_H / 2 - FLANGE_H - fastener_clear_d(SHAFT_LOCK_SIZE) / 2 >= JOINT_MIN_WALL,
       "the lock screw's opening reaches a flange");
// Seated, the screw engages the whole nut and its drive end lies under the
// 80T root, clear of the belt's teeth.
LOCK_SCREW_END = shaft_lock_tip_r() + SHAFT_LOCK_SCREW;
assert(LOCK_SCREW_END >= LOCK_NUT_R[1],
       str("the seated lock screw ends ", LOCK_NUT_R[1] - LOCK_SCREW_END, " short of the nut's outer face"));
assert(PULLEY_ROOT_D / 2 - LOCK_SCREW_END >= RUN,
       "the seated lock screw stands into the belt's teeth");

// The part's extent in 720-001's frame, for the assembly.
function shaft_pulley_box() =
    [[-FLANGE_R, -FLANGE_R, SHAFT_RING_Z[0]], [FLANGE_R, FLANGE_R, SHAFT_RING_Z[1]]];

module at_lock() zrot(SHAFT_LOCK_ANG) up(SHAFT_LOCK_Z) children();

module diff_shaft_pulley() {
    difference() {
        up(SHAFT_RING_Z[0]) difference() {
            union() {
                cyl(r = FLANGE_R, h = FLANGE_H, anchor = BOTTOM);
                up(FLANGE_H - epsilon)
                    linear_extrude(RING_H - 2 * FLANGE_H + 2 * epsilon)
                        pulley_teeth_2d();
                up(RING_H - FLANGE_H) cyl(r = FLANGE_R, h = FLANGE_H, anchor = BOTTOM);
            }
            down(epsilon) linear_extrude(RING_H + 2 * epsilon)
                offset(delta = SPLINE_GAP) band_spline_2d();
        }
        at_lock() thread_lock_screw(SHAFT_LOCK_SIZE, LOCK_R[0], LOCK_R[1], RING_H / 2);
    }
}

// The lock screw and its nut, in 720-001's frame, for an assembly's clash
// check. The nut sits on its trap's outer face, where the screw's thrust
// pushes it. The screw is drawn seated in the band's dimple, lifted until
// its 90 deg cone stands the slip clearance off the dimple's, which it
// closes as it is tightened.
module shaft_pulley_hardware() at_lock() {
    translate([LOCK_NUT_R[0] + FIT_SLIP, 0, 0]) rotate([0, 90, 0]) nut(SHAFT_LOCK_SIZE);
    translate([LOCK_SCREW_END + FIT_SLIP * sqrt(2), 0, 0]) rotate([0, 90, 0])
        set_screw(SHAFT_LOCK_SIZE, SHAFT_LOCK_SCREW, point = "cone");
}

down(SHAFT_RING_Z[0]) diff_shaft_pulley();
