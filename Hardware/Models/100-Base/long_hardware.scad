// 100-Base hardware — what the Base Long's strake pinches hold, placed for the assembly.
// The M2 set screws and nuts of #120-001's pinches (FASTENING, P1), in the Long's frame, for the clash
// check of base_assembly.scad. The joint itself is 120-001_BaseLong.scad's. Its source includes BOSL2,
// whose cube() and cylinder() a `use` would bring into the assembly, so the stations the hardware needs
// are stated here, and 120-001 asserts that its own agree (long_hardware_agrees()).
//
// FRAME. The Base Long's: J1 on +Z through the origin, its bottom face at z -28.

use <../joints.scad>

LH_PINCH   = [60.000, -20.000, 4.000];   // #120-001 PINCH: angle of the first of three, z, set screw length
LH_PINCH_R = [37.452, 40.673];           // #120-001 pinch_r_in(), the slot's outer face; pinch_nut_face()

function long_hardware_stations() = [LH_PINCH, LH_PINCH_R];

module lh_places() for (k = [0 : 2]) rotate(LH_PINCH[0] + 120 * k) children();

// Each set screw from its strake's face out, and its nut on the trap's outer face.
module long_set_screws() lh_places() translate([LH_PINCH_R[0] + LH_PINCH[2], 0, LH_PINCH[1]]) rotate([0, 90, 0])
    screw("M2", LH_PINCH[2], head = "none");
module long_set_nuts() lh_places() translate([LH_PINCH_R[1], 0, LH_PINCH[1]]) rotate([0, -90, 0]) nut("M2");
