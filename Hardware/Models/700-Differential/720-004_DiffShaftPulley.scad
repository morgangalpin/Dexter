// #720-004 Diff Shaft Pulley — parametric source (DC-12).
// The 80T GT2 input pulley of the Diff Gear Shaft's channel, in "revised"
// only. In "previous" the shaft's own 40T band is that pulley and this part
// does not exist.
//
// A ring rather than teeth on the shaft, because the shaft enters Diff Body A
// through the 6705's Ø25 bore and an 80T tooth ring cannot follow it. The ring
// is set into Body A's pulley chamber through the +X window first, and the
// shaft is then driven through it (specs/008 § 008.6): its bore is the female
// of the shaft's 40T band, so the band keys it like a spline and carries the
// torque. One radial M2 x 10 set screw holds it along the band (004.1 row 25):
// it runs in from a groove of the 80T teeth at mid-ring, through an M2 nut
// trapped at mid-wall (joints.scad's thread_lock_screw(), its slot open to the
// ring's +Z end face), onto the top of a band tooth. It is set and undone with
// a 0.9 hex key through Body A's +X window, before the stage-2 belt goes on.
//
// Authored in 720-001's frame, on BAND_Z — the span it shares with the band —
// so the assembly places it with the shaft's own transform. The exported mesh
// is based at z = 0 for printing.

include <diff_params.scad>

assert(config == "revised",
       "#720-004 exists only in the revised configuration (DC-12)");

/* [Hidden] */
FLANGE_H    = 0.75;     // each flange; leaves a 6.5 mm belt band
FLANGE_OVER = 0.5;      // flange radius over the tooth tip
SPLINE_GAP  = SLIP;     // radial gap over the band: the slip clearance, so
                        //   the ring slides along the band by hand

RING_H      = BAND_Z[1] - BAND_Z[0];
FLANGE_R    = PULLEY_TIP_D / 2 + FLANGE_OVER;

// The lock screw: on a band tooth's top (gt2_teeth_2d() puts a groove on +X and
// every 360/n after it, so a tooth's middle lies half a pitch round), from the
// ring's bore out to the root of its own 80T teeth, at mid-ring.
LOCK_SIZE  = "M2";
LOCK_SCREW = 10;        // M2 x 10 set screw, ISO 4026 flat point
LOCK_ANG   = 180 / BAND_TEETH;
LOCK_Z     = (BAND_Z[0] + BAND_Z[1]) / 2;
LOCK_R     = [BAND_TIP_D / 2 + SPLINE_GAP, gt2_root_d(PULLEY_TIP_D) / 2];
assert(LOCK_R[1] - LOCK_R[0] >= LOCK_SCREW,
       "the lock screw stands proud of the 80T teeth's root");
assert(RING_H / 2 - joint_hex_r(nut_trap_af(LOCK_SIZE)) >= JOINT_MIN_WALL,
       str("the lock nut leaves ", RING_H / 2 - joint_hex_r(nut_trap_af(LOCK_SIZE)), " to the ring's -Z face"));

// The part's extent in 720-001's frame, for the assembly.
function shaft_pulley_box() =
    [[-FLANGE_R, -FLANGE_R, BAND_Z[0]], [FLANGE_R, FLANGE_R, BAND_Z[1]]];

module at_lock() zrot(LOCK_ANG) up(LOCK_Z) children();

module diff_shaft_pulley() {
    difference() {
        up(BAND_Z[0]) difference() {
            union() {
                cyl(r = FLANGE_R, h = FLANGE_H, anchor = BOTTOM);
                up(FLANGE_H - epsilon)
                    linear_extrude(RING_H - 2 * FLANGE_H + 2 * epsilon)
                        pulley_teeth_2d();
                up(RING_H - FLANGE_H) cyl(r = FLANGE_R, h = FLANGE_H, anchor = BOTTOM);
            }
            down(epsilon) linear_extrude(RING_H + 2 * epsilon)
                offset(delta = SPLINE_GAP) band_teeth_2d();
        }
        at_lock() thread_lock_screw(LOCK_SIZE, LOCK_R[0], LOCK_R[1], RING_H / 2);
    }
}

// The lock screw and its nut, in 720-001's frame, for an assembly's clash
// check. The screw is drawn from the bore out, short of the band by the slip
// clearance it closes as it is tightened.
module shaft_pulley_hardware() at_lock() {
    n = nut_trap_depth(LOCK_SIZE);
    translate([(LOCK_R[0] + LOCK_R[1]) / 2 - n / 2 + FIT_SLIP, 0, 0]) rotate([0, 90, 0]) nut(LOCK_SIZE);
    translate([LOCK_R[0] + LOCK_SCREW, 0, 0]) rotate([0, 90, 0]) set_screw(LOCK_SIZE, LOCK_SCREW);
}

down(BAND_Z[0]) diff_shaft_pulley();
