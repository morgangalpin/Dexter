// #300-005 Motor Band — parametric source.
// A printed ring round the middle of J1's and of J2's motor (C-101) that holds the joint's four
// strakes (#300-003, #300-004) on the motor's flats: at each strake an M3 set screw, through a nut
// captured in the band, presses the strake onto its flat (specs/008.4). With the strakes in the Main
// Pivot's slots and the cap screws through the motor end cap (#311-001, FASTENING), it holds the motor
// to the pivot without adhesive, and comes off for service. One part serves both joints.
//
//   config = "revised"  — the only configuration: the part is new, and has no reference mesh.
//
// FRAME. The motor's axis on +Z, the band's mid-plane at z = 0, a strake and its screw on +X and the
// others at 90° k. The assemblies put the mid-plane STATION from the motor's rear face
// (motor_band_station()), where the Base Long's and the Arm Body's windows reach the screws.
//
// FEATURES
//
//     O1  outside       r run_r(): the Base Long's B3 (Ø60), which the J1 band turns in with the
//                       motor, less the running clearance; the Arm Body's Ø65 bore is wider
//     B1  bore          r bore_r(), clear of the motor's turned corners, cut back to
//     P1  pads          four flats at pad_r(), the strake's outer face on the motor's flat, so a
//                       strake slides in under each pad
//     L1  lock screws   at each pad, thread_lock_screw(): an M3 x 4 set screw (C-618) through an M3
//                       nut (C-612) trapped mid-wall, its side slot open to the top face (+Z)
//
// FITS (../joints.scad):
//
//     B1, over the motor's turned corners       slip
//     P1, over the strake                       slip
//     O1, in the Base Long's B3                 run
//     L1, on the set screw and on the nut       slip
//
// The set screw, from the strake's face, reaches through its nut and stops inside O1, so it never
// stands out into the bore the band turns in (screw_end_r()). Each wall is asserted to
// JOINT_MIN_WALL: the lock screws' by thread_lock_screw(), the nut's vertex over the bottom face by
// band_floor().

include <../joints.scad>
use <../c101_motor.scad>

/* [Hidden] */
$fn = 144;

STRAKE  = [3.175, 12.700];   // C-501 (007.1), radial x tangential: #300-001's STRAKE
B3_D    = 60.000;            // #120-001 B3, the bore the J1 band turns in
HEIGHT  = 10.000;
STATION = 22.000;            // the mid-plane from the motor's rear face
SCREW_L = 4.000;             // C-618, M3 x 4 set screw

function motor_band_station() = STATION;
function run_r() = B3_D / 2 - FIT_RUN;
function bore_r() = c101_corner_r() + FIT_SLIP;
function strake_face_r() = c101_half() + STRAKE[0];
function pad_r() = strake_face_r() + FIT_SLIP;
// The lock nut's bearing face, the trap's outer face; the set screw's outer end; the nut's vertex
// over the bottom face.
function lock_nut_r() = (pad_r() + run_r()) / 2 + nut_trap_depth("M3") / 2;
function screw_end_r() = strake_face_r() + SCREW_L;
function band_floor() = HEIGHT / 2 - joint_hex_r(nut_trap_af("M3"));

module each_strake() for (a = [0 : 90 : 270]) rotate(a) children();

module band_section_2d() difference() {
    circle(r = run_r());
    intersection() {
        circle(r = bore_r());
        square(2 * pad_r(), center = true);
    }
}

module motor_band() {
    assert(band_floor() >= JOINT_MIN_WALL, str("the lock nut leaves ", band_floor(), " over the bottom face"));
    assert(screw_end_r() >= lock_nut_r(), "the set screw does not reach through its nut");
    assert(screw_end_r() <= run_r(), "the set screw stands out of the band");
    difference() {
        joint_prism(-HEIGHT / 2, HEIGHT / 2) band_section_2d();
        each_strake() thread_lock_screw("M3", pad_r(), run_r(), HEIGHT / 2);
    }
}

// The hardware, for an assembly's clash check: each set screw from its strake's face out, and its nut
// on the trap's outer face.
module motor_band_screws() each_strake() translate([screw_end_r(), 0, 0]) rotate([0, 90, 0]) screw("M3", SCREW_L, head = "none");
module motor_band_nuts() each_strake() translate([lock_nut_r(), 0, 0]) rotate([0, -90, 0]) nut("M3");

motor_band();
