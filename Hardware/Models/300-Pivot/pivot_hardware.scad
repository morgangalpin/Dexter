// 300-Pivot hardware — what the Main Pivot's joints hold, placed for the assemblies.
// The J1 and J2 strakes (#300-003 and the short #300-006, #300-004) in the Main Pivot's slots, the
// cap screws' nuts in its traps (T1, T2), J1's strake pinches (P1) and the code disk's screws and nuts
// (T3), each in the Main Pivot's frame, for the clash checks of pivot_assembly.scad and
// base_assembly.scad. The joints themselves are 300-001_MainPivot.scad's
// (FASTENING). Its source includes BOSL2, which an assembly does not `use`, so the stations the
// hardware needs are stated here, and 300-001 asserts that its own agree (pivot_hardware_agrees()).
//
// FRAME. The Main Pivot's: J1 on +Z through the origin, its base face at z = 0; J2 parallel to +X at
// z PH_J2[0], the J2 end face at x PH_J2[1]. The strakes stand on the motors' flats, as the motor end
// caps' notches and the motor bands (#300-005) put them.

use <../joints.scad>
use <../c101_motor.scad>

PH_J2        = [37.500, 55.000];          // #300-001 J2_Z, J2_END_X
PH_PIN_R     = 21.920;                    // #300-001 J1_PIN[0]: H4's and H5's circle
PH_NUT_SEAT  = [4.800, 3.300];            // #300-001 T1's and T2's bearing faces from their ends' faces
PH_PINCH_Z   = 6.000;                     // #300-001 PINCH_Z
PH_PINCH_NUT = [29.749, 28.354, 29.674, 29.749];  // #300-001 P1's nuts' bearing faces, r, at 0, 90, 180, 270 deg
PH_PINCH_L   = 6.000;                     // P1's set screw, C-606
PH_STRAKE    = [3.175, 12.700];           // C-501, radial x tangential: #300-001's STRAKE
PH_STRAKE_CHAMFER = 1.000;                // the outer long edges' 45 deg chamfer (DC-16): off a 6810's Ø50 bore
PH_J1_STRAKE = [[60.000, 126.000], [15.000, 81.000]];  // #300-001 s1_top() at 0/180 and at 90/270 deg (S3);
                                          // #300-003's and #300-006's lengths
PH_J2_STRAKE = [79.448, 146.000];         // #300-001 S2's end, J2_END_X - J2_SLOT_X; #300-004's length

PH_X_FACE    = 35.500;                    // #300-001 X_FACE, the +X body face the code disk's hub seats on
PH_DISK      = [30.000, 29.750, 19.000, 2.000, 25.000];  // the Pivot Code Disk's turn about J2 from its own
                                          // frame; #300-002 code_disk_peg_r(), code_disk_hub_h(); #300-001
                                          // T3's nut seats below the +X face; the M2 countersunk screw's
                                          // length overall, its head flush in the disk's flat face
PH_DISK_PEGS = [30.000, 90.000, 210.000, 270.000];  // #300-002 code_disk_peg_angles(), in the disk's own frame
PH_DISK_SLOTS = [90.000, 90.000, 270.000, 270.000]; // #300-001 DISK_NUT_SLOTS: each T3 trap's side slot, in the
                                          // +X face's frame: +Y, +Y, -Y, -Y

function ph_disk() = PH_DISK;
function disk_screw_angles() = [for (a = PH_DISK_PEGS) a + PH_DISK[0]];   // in the +X face's frame, up at 0

function pivot_hardware_stations() = [PH_J2, PH_PIN_R, PH_NUT_SEAT, PH_PINCH_Z, PH_PINCH_NUT, [PH_J1_STRAKE[0][0], PH_J1_STRAKE[1][0]], PH_J2_STRAKE[0],
    PH_X_FACE, PH_DISK, PH_DISK_PEGS, PH_DISK_SLOTS];

// The J2 end's frame: +Z along -X into the pivot, the origin on the end face.
module ph_j2_frame() translate([PH_J2[1], 0, PH_J2[0]]) rotate([0, -90, 0]) children();
// An end's frame and the turn of its strakes about it: J1 at 0, J2 at 45 deg.
module ph_end(end) if (end == "j1") children(); else ph_j2_frame() rotate(45) children();

// One end's four strakes on the motor's flats, from the slots' ends out: J1's at 90 and 270 deg are
// the short ones. Square, a strake's outer corners stand 0.14 into the 6810's Ø50 bore it passes
// through, so both outer long edges are chamfered PH_STRAKE_CHAMFER x 45 deg along the whole length.
function ph_strake(end, a) = end == "j1" ? PH_J1_STRAKE[a % 180 == 0 ? 0 : 1] : PH_J2_STRAKE;
function ph_strake_section() = let (t = PH_STRAKE[0], w = PH_STRAKE[1] / 2, c = PH_STRAKE_CHAMFER)
    [[0, -w], [t - c, -w], [t, -w + c], [t, w - c], [t - c, w], [0, w]];
module pivot_strakes(end) ph_end(end) for (a = [0 : 90 : 270]) let (s = ph_strake(end, a)) rotate(a)
    translate([c101_half(), 0, s[0] - s[1]]) linear_extrude(s[1]) polygon(ph_strake_section());

// One end's four cap-screw nuts, each on its trap's bearing face under its hole, cap_nut_seat() in
// from the end's face.
function cap_nut_seat(end) = PH_NUT_SEAT[end == "j1" ? 0 : 1];
module cap_nuts(end) ph_end(end) for (a = [45 : 90 : 315]) rotate(a)
    translate([PH_PIN_R, 0, cap_nut_seat(end)]) nut("M3");

// J1's strake pinches: each set screw from its strake's face out, and its nut on the trap's outer face.
module pinch_screws() for (k = [0 : 3]) rotate(90 * k)
    translate([c101_half() + PH_STRAKE[0] + PH_PINCH_L, 0, PH_PINCH_Z]) rotate([0, 90, 0]) screw("M3", PH_PINCH_L, head = "none");
module pinch_nuts() for (k = [0 : 3]) rotate(90 * k)
    translate([PH_PINCH_NUT[k], 0, PH_PINCH_Z]) rotate([0, -90, 0]) nut("M3");

// The Pivot Code Disk's screws and their nuts (#300-001 T3), each on a peg's axis: the +X face's frame
// has +Z along -X into the body, its origin on J2 in the face, and 0 deg up.
module ph_x_face_frame() translate([PH_X_FACE, 0, PH_J2[0]]) rotate([0, -90, 0]) children();
module disk_screw_places() ph_x_face_frame() for (a = disk_screw_angles()) rotate(a) translate([PH_DISK[1], 0, 0]) children();
module disk_screws() disk_screw_places() translate([0, 0, -PH_DISK[2]]) mirror([0, 0, 1]) screw("M2", PH_DISK[4], "csk");
// Each nut turned as its trap is, whose side slot runs along PH_DISK_SLOTS.
module disk_nuts() ph_x_face_frame() for (i = [0 : len(PH_DISK_PEGS) - 1]) let (a = disk_screw_angles()[i])
    rotate(a) translate([PH_DISK[1], 0, PH_DISK[3]]) rotate(PH_DISK_SLOTS[i] - a) nut("M2");
