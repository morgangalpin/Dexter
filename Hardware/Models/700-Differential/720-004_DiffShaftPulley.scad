// #720-004 Diff Shaft Pulley — parametric source (DC-12).
// The 80T GT2 input pulley of the Diff Gear Shaft's channel, in "revised"
// only. In "previous" the shaft's own 40T band is that pulley and this part
// does not exist.
//
// A part of its own rather than teeth on the shaft, because the shaft enters
// Diff Body A through the 6705's Ø25 bore and an 80T pulley cannot follow it.
// The pulley is set into Body A's pulley chamber through the +X window first,
// and the shaft is then driven through it (specs/008 § 008.6). Its bore is a
// hex, the female of the shaft's hex key (diff_params.scad, SHAFT LOCK), which
// carries the torque; it goes on at any of six angles, either end up. Its rim,
// the flanges and the 80T tooth band, is diff_params.scad's pulley_rim(), which
// #720-003 draws too: the two carry the same belt.
//
// Three radial M2 x 10 cone-point set screws (ISO 4027), 120 deg apart, hold
// it along the key (004.1 row 25; diff_params.scad, SHAFT LOCK). Each runs in
// from outside, through an opening in the 80T teeth, and through an M2 nut
// trapped at mid-wall (joints.scad's thread_lock_screw(), its slot open to the
// pulley's +Z end face). Its point seats in the dimple in the key's flat below
// it. Each is driven and undone with a 0.9 hex key through Body A's +X window,
// the input turned to bring it there, with the stage-2 belt on or off.
//
// Authored in 720-001's frame, on SHAFT_RING_Z: the key's span, SLIP along,
// where the dimple's cone sets the pulley. The assembly places it with the
// shaft's own transform. The exported mesh is based at z = 0 for printing.

include <diff_params.scad>

assert(config == "revised",
       "#720-004 exists only in the revised configuration (DC-12)");

/* [Hidden] */
KEY_GAP     = SLIP;     // gap over the key's flats: the slip clearance, so
                        //   the pulley slides along the key by hand

RING_H      = PULLEY_RIM_H;   // its span on the key, SHAFT_RING_Z

// The lock screw's hole runs from the bore's flat out through the tip of the
// 80T teeth. Outside the root, that is the opening the screw goes in by:
// the teeth's groove alone is 1.6 wide against the screw's 2.0. The nut
// stands at mid-wall, LOCK_NUT_R being its trap's inner and outer faces.
LOCK_R     = [BAND_KEY_AF / 2 + KEY_GAP, PULLEY_TIP_D / 2];
LOCK_NUT_R = [for (s = [-1, 1]) (LOCK_R[0] + LOCK_R[1]) / 2 + s * nut_trap_depth(SHAFT_LOCK_SIZE) / 2];
assert(PULLEY_ROOT_D / 2 - LOCK_NUT_R[1] >= JOINT_MIN_WALL,
       str("the lock nut's trap leaves ", PULLEY_ROOT_D / 2 - LOCK_NUT_R[1], " to the 80T root"));
assert(LOCK_NUT_R[0] - LOCK_R[0] >= JOINT_MIN_WALL,
       str("the lock nut's trap leaves ", LOCK_NUT_R[0] - LOCK_R[0], " to the bore"));
assert(RING_H / 2 - joint_hex_r(nut_trap_af(SHAFT_LOCK_SIZE)) >= JOINT_MIN_WALL,
       str("the lock nut leaves ", RING_H / 2 - joint_hex_r(nut_trap_af(SHAFT_LOCK_SIZE)), " to the pulley's -Z face"));
// The opening breaks only the belt band, clear of both flanges.
assert(RING_H / 2 - PULLEY_FLANGE_H - fastener_clear_d(SHAFT_LOCK_SIZE) / 2 >= JOINT_MIN_WALL,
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
    [[-PULLEY_FLANGE_R, -PULLEY_FLANGE_R, SHAFT_RING_Z[0]], [PULLEY_FLANGE_R, PULLEY_FLANGE_R, SHAFT_RING_Z[1]]];

module at_lock() for (a = SHAFT_LOCK_ANGS) zrot(a) up(SHAFT_LOCK_Z) children();

module diff_shaft_pulley() {
    difference() {
        up(SHAFT_RING_Z[0]) difference() {
            pulley_rim();
            down(epsilon) linear_extrude(RING_H + 2 * epsilon)
                offset(delta = KEY_GAP) band_key_2d();
        }
        at_lock() thread_lock_screw(SHAFT_LOCK_SIZE, LOCK_R[0], LOCK_R[1], RING_H / 2);
    }
}

// The lock screws and their nuts, in 720-001's frame, for an assembly's clash
// check. Each nut sits on its trap's outer face, where the screw's thrust
// pushes it. Each screw is drawn seated in the key's dimple, lifted until
// its 90 deg cone stands the slip clearance off the dimple's, which it
// closes as it is tightened.
module shaft_pulley_hardware() at_lock() {
    translate([LOCK_NUT_R[0] + FIT_SLIP, 0, 0]) rotate([0, 90, 0]) nut(SHAFT_LOCK_SIZE);
    translate([LOCK_SCREW_END + FIT_SLIP * sqrt(2), 0, 0]) rotate([0, 90, 0])
        set_screw(SHAFT_LOCK_SIZE, SHAFT_LOCK_SCREW, point = "cone");
}

down(SHAFT_RING_Z[0]) diff_shaft_pulley();
