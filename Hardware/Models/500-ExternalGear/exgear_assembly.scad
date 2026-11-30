// 500-ExternalGear assembly — placement model.
// Places the External Gear group, the J3 motor and strain-wave drive inside it,
// the three 6810 bearings and the angle and rotate motors, so the stack can be
// reviewed by looking at it and so the question "what turns inside the Mount
// Top's bearing" is answered from the built geometry rather than argued. It is
// also where J3's stack is closed: the two printed parts that close it take
// their revised values from here.
//
// FRAME. The Ex Gear Mount's own frame, unchanged: floor on z = 0, the drive
// axis on +Z through the origin. The Mount Top (#520-002) is authored in the
// same frame — its all-thread holes at (-46.278, +/-10) run on from the
// Mount's, and its bearing seat is centred on the same axis — so it takes no
// transform either. Where this group sits on the arm is still open; see
// UNPLACED in ../robot_assembly.scad.
//
// WHAT PLACES WHAT. Every position below is solved from a feature a part
// carries. There are two chains, both starting from the Mount's floor, and
// they close on each other:
//
//   1. The motor stack (fixed). The Ex Gear Motor End Cap stands on the
//      floor's four bosses (top z 6.000, on the 31.000 mm NEMA 17 pattern its
//      own four holes share), lugs up: the lugs' inner faces sit 21.146 mm off
//      the axis, which is the motor body's half-width, so they are what grips
//      the motor. Motor on the End Cap's seat, MOTOR_LEN long. The Flex Spline
//      Attach on the motor face, its lugs down over the body the same way. The
//      drive's flex spline hub on the Attach's hub face, on its six nubs, with
//      the Flex Spline Cap (#630-006, revised) bearing on the hub from inside
//      the cup and six M2 x 16 screws clamping the three, and the
//      manufacturer drawing (XB1-AS-C-32) puts the circular spline's outer
//      face 23.500 mm beyond that. The Wave Gen Coupler (#630-004, revised)
//      on the motor's shaft, its stub in the wave generator's bore.
//
//      The motor's three strakes (#511-003, C-501) lie on its flats in the
//      End Cap's notches at 90, 180 and 270 deg, from the floor's underside
//      up through the Mount's S1 slots, the cap and the lower 6810's bore to
//      the Attach's notches; the End Cap's three lock screws press them onto
//      the flats (#511-001's strake pinch), which holds the motor in the cap
//      and keys it to the Mount.
//
//   2. The output (turns). The End Cap and the Attach each carry a Ø50.000
//      land, the journals for the External Gear's two 6810s: the lower one
//      stands on the floor bosses around the End Cap's land, and the gear's
//      lower seat shoulder sits on it; the gear's upper seat shoulder carries
//      the upper one, on the Attach's land. The Stator Holder's eight keys go
//      into the gear's notched end until their end chamfers bottom in the
//      slots'; its floor, facing up, takes the circular spline, whose flange
//      stands on it with its Ø38h7 step in the holder's pilot, screwed down
//      through its six holes on Ø44.
//
// THE CLOSURE. Three revisions close the chains on each other, and the asserts
// below hold them:
//
//   - The End Cap's seat is raised seat_raise into the cap (#511-001,
//     revised), which lowers the motor, the Attach and the drive with it.
//     1.0 of it keeps the upper 6810's inner race above the motor face,
//     where the motor's corners reach past the Attach's R25 land. The other
//     1.0 is J3's motor-side share of the coupler's spacing (DC-19), and
//     it is all J3 has: those corners are turned to Ø50.8, so the motor's
//     rear cannot pass into the lower 6810's Ø50 bore, and
//     motor_above_lower_6810 leaves it 0.2 above.
//   - The Attach's hub face (#630-005, revised) stands the spacing's 5.0
//     higher, lowered by ATTACH_HUB_DROP, the amount the drive stands higher
//     on its motor than on its holder, so the drive fits both at once.
//     ATTACH_HUB_DROP follows MOTOR_LEN: set MOTOR_LEN to the measured body
//     length (008.3) and print J3's Attach with hub_drop set to the
//     j3_hub_drop echoed below. The spacing's split leaves it unchanged.
//   - The Stator Holder (#511-002, revised) keeps its rim FLOOR_DROP toward
//     the gear, clear of the Mount Top, and seats the spline's flange
//     DRIVE_RISE beyond that, the spacing's other 4.0, on a boss that rises
//     into the Mount Top 6810's bore. Its spigot's end is counterbored over
//     the Attach's land, which now stands above it.
//
// Above the drive the Mount Top's 6810 sits in a seat exactly 7.000 mm deep
// (z 93.000..100.000), and its Ø50 bore takes the circular spline's Ø50h6
// outside diameter, all but 0.013 of its 6.0 flange. That is the answer: the
// circular spline — the "strain-wave top" of 008.8 step 7 — turns in the
// Mount Top's bearing, and the bearing is the output's third support, between
// the rotating spline and the fixed Mount. Every clearance the placement
// produces is echoed, not chosen.
//
// THE DRIVE'S SCREWS. The Attach's four M3 x 12 motor screws (#642-003,
// C-610) stand on #6 washers (#670-003) on its counterbore floors (008.3 step
// 11): attach_washer_over_6810 is how far a washer's underside, overhanging
// the land, stands off the upper 6810's inner race, and attach_screw_in_motor
// how far each screw reaches into the motor's tapped hole. The circular
// spline's six M3 x 12 (#642-003, 007.8) come down through its flange into M3
// nuts on the ends of the Stator Holder's pockets (008.3 step 12), and turn
// with the output. An M2 nut sits on each of the Flex Spline Cap's trap
// floors, on a hub screw (008.3 step 6).
//
// THE TIE-DOWN. Nut Holders A and B (#520-003/-004) lie in the Mount's two
// slots, each on its slot's floor with its curved face on the Mount's bore
// (008.8 step 9), an M3 nut in each trap. An M3 x 46 all-thread runs from each
// holder's underside up through the Mount and the Mount Top, two M3 nuts
// locked on it on the Mount Top's face (steps 12, 13). Four M3 x 10 screws
// come up through the Mount's floor (M1) and its bosses into the End Cap's
// nuts, each nut drawn on its trap's floor, where tightening pulls it (steps
// 4, 11). An M3 x 12 would reach the lowered motor's rear face.
// endcap_screw_head_proud is how far each head stands below the floor's
// underside: a DIN 912 head is 3.0 tall, the M1 counterbore 2.0 deep.
//
// THE DIFFERENTIAL MOTORS. The angle and rotate motors (#610-001, C-101),
// plain steppers, hang under the Mount's lower plates, each with its face on
// P2's underside and its body square to the Mount's axes in P1's pocket;
// 520-001_ExGearMount.scad (THE MOTORS, THE MOTORS MOVED OUT) owns why they
// sit there, and belts_off_motors is how far their inner faces stand off J3's
// belts, which run on between them. Four M3 x 8
// (#642-004) on M3 washers (#670-002) come down through P3 onto G2's
// counterbore floors and into each motor's tapped holes (008.8 steps 14-15);
// diff_bolt_in_motor is how far each reaches. A 16T pulley (#6A0-001, C-304)
// sits on each shaft between P2 and P3, its hub toward the motor. Its height
// is the belt line it drives: 008.9 step 2 lines the belts up with the Arm
// Body's belt directors, whose lug columns leave two lanes, the lower between
// C's plates and the upper between B's (200-001_ArmBody.scad). The spacer,
// square in both parts, puts the Arm Body's socket centre on the Mount's tube
// axis, so a lane's height here is its height there plus the difference
// (robot_assembly.scad's UNPLACED states the same +13.505). Both lanes then
// fall between P2 and P3, and the External Gear's bands in the Arm Body's W1
// windows; the Mount turned over would put the lanes below its floor. No file
// fixes which motor drives which lane: the +y motor is drawn on the upper.
//
// THE SPACER. The spacer tube (#520-006) bottoms on the Arm Body's -Y socket
// floor and is clamped there by a Spacer Tube Collar (#200-008), which is
// drawn in ../200-ArmBody/armbody_assembly.scad, not here; its length still
// sets where the Arm Body's box face stands, SPAN behind the column's back
// face. A second #200-008, turned to face the first with its clamp ears on
// top, is bolted flush on the column's back face by its three M2 flange
// screws into the column's traps (520-001_ExGearMount.scad) and clamped on
// the spacer. Its two jack screws, their captured nuts and their jam nuts
// (200-008_SpacerTubeCollar.scad, THE JACKS) are drawn whole: each head stands
// on the plane of the Arm Body's collar's lug face, which is not drawn here.
// `span_offset` moves the Mount along the spacer off its nominal span
// (tube_collar_spacer_span()), over the jacks' travel; the clash check runs
// at its ends as well as at 0. The tool probes (`tools`) and the J3 belts'
// lanes beside the spacer (`belt_lanes`) are drawn by `part` only.
//
// THE COUPLER. The Wave Gen Coupler (#630-004, revised) is pressed on the
// motor's shaft with its bottom wgc_above_motor() over the motor face, where
// the 008.3 step 10 tool sets it, and its grub screw on the shaft's flat. It
// runs up through the Attach, the flexspline's hub and the Cap into the wave
// generator, whose bore takes its stub. The echoes below hold DC-19's
// clearances for J3: the coupler's shoulder under the wave generator and its
// grip under the hub face by at least the running clearance, its stub past
// the wave generator's set screws by 1.5, and its bore's blind end past the
// shaft's tip.
//
// NOT DRAWN. The four belts the group drives, J3's two C-303 on the gear's
// bands and J4/J5's two C-302 on the motors' pulleys, whose routes no file
// places (007.1 § 3), but for the lanes J3's take past the spacer; the Arm
// Body and its #200-008 beyond the spacer; the pulleys' set screws; and the
// motors' wires.
//
// CLASH. assembly-clash.rs checks the whole assembly against
// exgear_assembly.clash.json. A bearing there is three parts, <bearing>_inner,
// _outer and _shield, which `part` draws one at a time and PARTS does not
// list. Set clash to two names from PARTS and the file renders their
// intersection instead; an empty top-level object means the pair is clear.
// The manifest's engaged pairs are the threads drawn line to line (a screw in
// its nut or its motor's tapped hole, an all-thread in its nuts, a grub screw
// in its nut), the pulleys' bores on their motors' shafts, which the motor
// envelope draws as one solid with the body, and the drive's own meshes.
//
// Vendor parts are envelopes: the drive from the manufacturer drawing, the
// motors from C-101 (c101_motor.scad, with their tapped holes), the pulleys
// from C-304, the bearings from their catalogue size.

use <510-001_ExternalGear.scad>
use <520-001_ExGearMount.scad>
use <511-001_ExGearMotorEndCap.scad>
use <511-002_ExGearStatorHolder.scad>
use <520-002_ExGearMountTop.scad>
use <520-003_ExGearNutHold.scad>
use <../200-ArmBody/tube_collar.scad>
use <../200-ArmBody/arm_body_plates.scad>   // arm_body_lanes()
use <../200-ArmBody/200-008_SpacerTubeCollar.scad>
use <../joints.scad>
use <../print_fit.scad>
use <../gt2_pulley.scad>
use <../600-StrainWave/630-004_WaveGenCoupler.scad>
use <../600-StrainWave/630-005_FlexSplineAttach.scad>
use <../600-StrainWave/630-006_FlexSplineCap.scad>
use <../600-StrainWave/c201_spline_seat.scad>
use <../c101_motor.scad>

part     = "all";    // "all", or one name from PARTS for per-part export
section  = false;    // true cuts the model on the XZ plane to show the stack
clash    = [];       // two names from PARTS: render their intersection
span_offset = 0;     // the Mount off its nominal span, as the jacks set it: -spacer_collar_travel() .. +

// The parts' own resolution: a coarser one here reaches every `use`d part
// and turns their 0.05 fits into facet-deep false contacts.
$fn = 360;

// --- Features, each in its own part's frame --------------------------------
BOSS_TOP         = mount_boss_top();   // #520-001 floor bosses, top face
MOUNT_FLOOR      = mount_floor_top();  // #520-001 floor plate, top face
// #520-001 bore: R 38.000 about (-0.655, 0), behind the drive axis, so it is
// nearest the axis at its two edges, (-24.55, +/-29.54) over z 57..62.
MOUNT_NEAR_R     = 38.410;
TOP_SEAT         = mount_top_seat();    // #520-002 Ø65 seat, open face and shoulder
ENDCAP_TOP       = end_cap_top();                // #511-001 face on the bosses
ENDCAP_SEAT      = end_cap_seat("revised");      // #511-001 face the motor stands on
ATTACH_SEAT      = attach_motor_face();          // #630-005 face on the motor
ATTACH_HUB       = attach_hub_face("revised", 0);  // #630-005 hub face before the drop
GEAR_LOWER_SHLDR = gear_lower_shoulder();  // #510-001 lower seat shoulder, along its axis
GEAR_UPPER_SHLDR = gear_upper_shoulder();  // #510-001 upper seat shoulder
GEAR_KEYED_END   = gear_keyed_end();       // #510-001 notched end face
GEAR_BOTTOM      = gear_bottom();          // #510-001 end face over the floor
ROTOR_R          = gear_rotor_r();         // #510-001 and #511-002, largest radius
STATOR_SEAT      = stator_seat();             // #511-002 face on the gear's end
STATOR_FLOOR     = stator_floor("revised");   // #511-002 floor the spline's flange stands on
STATOR_RIM       = stator_rim("revised");     // #511-002 rim, toward the Mount Top
STATOR_END       = stator_clear("revised");   // #511-002 face over the Attach: the end's counterbore
MOTOR_LEN        = c101_len();   // C-101 body length; replace with the measured one
DRIVE_SPAN       = drive_span();              // C-201 mounting face to mounting face
B6810            = [50, 65, 7];
NUT_Z            = mount_nut_slot_z();         // #520-001 Nut Holder slots' floor
NUT_HOLDER_H     = nut_holder_height();        // #520-003/-004 thickness
TRAP_FLOOR       = 1.200;                      // #520-003/-004 nut trap's floor, its frame
ROD              = [3.000, 46.000];            // #520-005 M3 all-thread: Ø, length
M3_NUT           = [5.500, 2.400];             // C-612 M3 nut: across flats, thickness
SCREW            = [3.000, 10.000, 5.500, 3.000];  // M3 x 10 DIN 912: Ø, length under the head, head Ø, head height
SCREW_AXES       = mount_screw_axes();         // #520-001 M1, on the End Cap's 31.0 square
CBORE_FLOOR      = mount_cbore_floor();        // #520-001 M1 counterbores' floor, the heads' seat
SHAFT_LEN        = 24.000;                     // C-101 shaft beyond the mounting face (007.1)
M2_SCREW         = [2.000, 3.800, 2.000, 16.000];  // the hub screws: shank Ø, head Ø, head height, length under the head
RUN              = fit_clearances("revised")[2];   // the running clearance
STRAKE_L         = 73.000;                     // #511-003: C-501 cut to length (007.8)
STRAKE_CHAMFER   = 0.800;                      // its long edges, 45 deg: the outer clear of the 6810s' Ø50 bores, the inner of the Attach's notch fillets
SPACER_LEN       = 68.000;                     // #520-006: C-504 cut to length (007.8)
C504_ID          = 26.213;                     // C-504 (007.1): 1.032 in inside
ATTACH_SCREW     = 12;                         // #642-003 M3 x 12 (C-610), the Attach's motor screws
NO6_WASHER       = [3.500, 9.500, 1.000];      // #670-003 #6 washer (C-614): ID and OD, and its thickness, assumed until measured
DIFF_BOLT        = 8;                          // #642-004 M3 x 8 (C-607), the differential motors' bolts
// The 16T pulley (C-304): its teeth and the belt's width, and an envelope of a vendor's usual body for
// it: the toothed band, a flange each side and the set screws' hub, on the Ø5 bore.
PULLEY_TEETH     = 16;
PULLEY           = [7.000, 13.000, 1.000, 7.000, 5.000];   // band length (the 6 mm belt and 0.5 each side), flange and hub Ø, flange thickness, hub length, bore
// The Arm Body's stage-1 belt lanes in its frame, from its plates (../200-ArmBody/arm_body_plates.scad):
// the lower between C's plates, where D's idler is centred too, and the upper between B's; and its
// socket's centre (Q1), where the spacer's axis runs.
ARM_LANES        = arm_body_lanes();
ARM_SOCKET_Z     = 27.750;

// --- Placement --------------------------------------------------------------
ENDCAP_Z = BOSS_TOP + ENDCAP_TOP;              // End Cap flipped: world = ENDCAP_Z - z
MOTOR_Z0 = ENDCAP_Z - ENDCAP_SEAT;
MOTOR_F  = MOTOR_Z0 + MOTOR_LEN;               // motor face
ATTACH_Z = MOTOR_F - ATTACH_SEAT;              // Attach frame origin
BRG_LOW  = BOSS_TOP;                           // lower 6810, on the bosses
GEAR_C   = BRG_LOW + B6810[2] - GEAR_LOWER_SHLDR;  // world z = gear z + GEAR_C
BRG_UP   = GEAR_UPPER_SHLDR + GEAR_C;
STATOR_Z = GEAR_KEYED_END + GEAR_C + STATOR_SEAT;  // Stator flipped: world = STATOR_Z - z
CS_FACE  = STATOR_Z - STATOR_FLOOR + spline_flange()[1];  // circular spline outer face, on its holder
HOLDER_END = STATOR_Z - STATOR_END;            // the holder's end, over the Attach
HOLDER_RIM = STATOR_Z - STATOR_RIM;            // the holder's rim, under the Mount Top
ATTACH_HUB_DROP = ATTACH_Z + ATTACH_HUB + DRIVE_SPAN - CS_FACE;
HUB_F    = ATTACH_Z + attach_hub_face("revised", ATTACH_HUB_DROP);  // flex spline hub face
CS_NOM   = HUB_F + DRIVE_SPAN;                 // the circular spline face, on its motor
BRG_TOP  = TOP_SEAT[0];
CAP_Z    = HUB_F + fs_hub()[1] + cap_face();   // Flex Spline Cap flipped: world = CAP_Z - z; its top face
COUPLER_Z = MOTOR_F + wgc_above_motor();       // coupler frame origin: its bottom face
SHAFT_TIP = MOTOR_F + SHAFT_LEN;
WG_INNER  = CS_FACE - wg_hub_inner();          // the wave generator hub's inner end
WG_SCREWS = CS_FACE - wg_set_screws();         // its set screws' axis
// Each all-thread stands on its slot's floor: under it the Mount's hole runs
// only 0.5 deeper, so its 46 mm puts its top above the locknuts.
ROD_FOOT = NUT_Z;
ROD_TOP  = ROD_FOOT + ROD[1];
LOCKNUT_Z = mount_top_z()[1];                  // the locknuts' underside, on the Mount Top's face
ENDCAP_NUT_Z = ENDCAP_Z - end_cap_trap_floor("revised");  // the End Cap's nuts' underside, on their traps' floor
BRIDGE_TOP = ENDCAP_Z - end_cap_lug_end();     // the End Cap's strake bridges' end, the lugs', under the gear's cone
PINCH_W  = ENDCAP_Z - end_cap_pinch_z();       // the lock screws' axis
// The drive's screws: the Attach's on their washers, on the counterbore floors; the circular spline's
// heads on its outer face, their nuts on the pockets' ends seat_nut_top() under the holder's floor; the
// Cap's nuts on its traps' floors.
ATTACH_WASHER = ATTACH_Z + cbore_floor("revised");
ATTACH_HEAD   = ATTACH_WASHER + NO6_WASHER[2];
SPLINE_SCREW  = seat_screw_tip() + spline_flange()[1];   // M3 x 12, under the head
SPLINE_NUT    = CS_FACE - spline_flange()[1] - seat_nut_top();   // each nut's face toward its head
CAP_NUT       = CAP_Z - cap_trap("revised");
// The differential motors: each face on P2's underside, the bolts' washers on G2's floors, and each
// pulley's band on its lane, carried from the Arm Body's frame along the spacer's axis.
DIFF_AXES  = mount_motor_axes();               // [+y, -y]
DIFF_FACE  = mount_motor_face();
DIFF_Z0    = DIFF_FACE - MOTOR_LEN;            // the motors' rear
DIFF_HEAD  = mount_motor_cbore_floor() + fastener_washer_h("M3");
DIFF_TIP   = DIFF_FACE + SHAFT_LEN;
LANE_RISE  = mount_tube_z() - ARM_SOCKET_Z;    // the Arm Body's z to this frame's
DIFF_LANES = [ARM_LANES[1] + LANE_RISE, ARM_LANES[0] + LANE_RISE];   // band centres: +y motor's, -y motor's
BOX        = mount_motor_box();                // P2's top, P3's underside
function pulley_hub(lane) = lane - PULLEY[0] / 2 - PULLEY[2] - PULLEY[3];   // its hub's end, toward the motor
function pulley_top(lane) = lane + PULLEY[0] / 2 + PULLEY[2];
// The spacer: the Arm Body's box face from the column's back face at an
// offset s off the nominal span, and the box face's x here; the spacer's end
// inside K1 at s; and the offsets the jacks reach.
BACK_X   = mount_back_x();
function span(s) = tube_collar_spacer_span() + s;
SPAN     = span(span_offset);
BOX_X    = BACK_X - SPAN;
function in_k1(s) = tube_collar_floor_z() + SPACER_LEN - span(s);
OFFSETS  = [-spacer_collar_travel(), 0, spacer_collar_travel()];
// J3's belts past the spacer: each strand parallel to x (the worst case), on
// a band's height, from its teeth's tips inside the gear's pitch radius to
// its back; GT2's pitch line stands 0.254 outside the teeth's tips, the
// belt's teeth are 0.75 high, and its back stands gt2_back_over_pitch()
// outside the pitch line.
BELT_PITCH_R = gt2_pitch_r(gear_teeth());
BELT_Y       = [BELT_PITCH_R - 0.254 - 0.75, BELT_PITCH_R + gt2_back_over_pitch()];
BELT_BANDS   = [for (b = gear_bands()) b + [GEAR_C, GEAR_C]];
// What the collar's lugs and a jack's spanner stand off J3's belts' teeth, at least. The belts' long span
// past the spacer flaps, and their strands may converge on it, since nothing places the elbow pulley
// (DC-3); so the lugs are pulled in as close to the tube as the spanner allows (tube_collar.scad), and
// these hold what that leaves, more than the running clearance, so a change that gives it back fails.
BELT_LUG_CLEAR     = 5.000;
BELT_SPANNER_CLEAR = 2.900;
function belts_off_lugs()    = BELT_Y[0] - tube_collar_lug_x()[1];
function belts_off_spanner() = BELT_Y[0] - abs(tube_collar_jack_axes()[0].x) - spacer_collar_spanner()[0];
// What the differential motors' inner faces stand off J3's belts' backs, at least. The belts run on along
// x past the motors, between their bodies, on the bands' heights, which the bodies span; 520-001 moves the
// motors out for this (THE MOTORS MOVED OUT), and a change that gives it back fails.
BELT_MOTOR_CLEAR   = 1.000;
function belts_off_motors() = min([for (a = DIFF_AXES) abs(a.y)]) - c101_half() - BELT_Y[1];

assert(abs(CS_NOM - CS_FACE) < 1e-9, "the drive does not close between its motor and its holder");
assert(BRG_UP > MOTOR_F, "upper 6810 inner race passes below the motor face");
assert(BRG_UP + B6810[2] < HUB_F, "upper 6810 inner race runs off the Attach's land");
assert(ATTACH_WASHER > BRG_UP + B6810[2], "the Attach's motor-screw washers bear on the upper 6810's inner race");
assert(ATTACH_HUB_DROP >= 0, "the drive stands lower on its motor than on its holder; the Attach cannot rise");
assert(ATTACH_HUB_DROP <= max_hub_drop(), "the Attach's hub face drops onto the coupler's grip");
assert(MOTOR_Z0 > BRG_LOW + B6810[2], "the motor's corners reach the lower 6810's inner race");
assert(COUPLER_Z + wgc_cone_top("revised") + RUN <= WG_INNER + 1e-9, "the coupler's shoulder comes within the running clearance of the wave generator");
assert(COUPLER_Z + wgc_top("revised") - WG_SCREWS >= 1.5, "the coupler's stub does not pass the wave generator's set screws");
assert(COUPLER_Z + wgc_bore_top("revised") > SHAFT_TIP, "the shaft reaches the coupler bore's blind end");
assert(GEAR_BOTTOM + GEAR_C > MOUNT_FLOOR, "the External Gear reaches the floor plate");
assert(MOUNT_NEAR_R > ROTOR_R, "the External Gear or the Stator Holder reaches the Mount's bore");
assert(HOLDER_END - HUB_F >= RUN - 1e-9, "the Stator Holder comes within the running clearance of the Attach's hub face");
assert(HOLDER_RIM < BRG_TOP, "the Stator Holder's rim reaches the Mount Top's 6810");
assert(CS_FACE > BRG_TOP, "the circular spline does not reach the Mount Top's 6810");
assert(mount_boss_reach() > B6810[0] / 2 + 1, "the floor bosses do not reach under the lower 6810's inner race");
assert(mount_boss_reach() < 54.5 / 2, "the floor bosses reach past the lower 6810's inner race");   // its outside, as bearing_race() draws it
assert(gear_cone_r(BRIDGE_TOP - GEAR_C) - end_cap_bridge_r() >= RUN, "the End Cap's strake bridges come within the running clearance of the gear's cone");
assert(STRAKE_L <= HOLDER_END - RUN, "the strakes reach the turning Stator Holder");
assert(let(s = end_cap_strake(), r = end_cap_strake_r()) norm([r, s[1] / 2 - STRAKE_CHAMFER]) < B6810[0] / 2,
       "the strakes' chamfered corners reach the 6810s' bores");
// The drive's screws reach their threads: the Attach's into the motor, the spline's through their nuts,
// the hub screws through the Cap's.
assert(let(r = MOTOR_F - (ATTACH_HEAD - ATTACH_SCREW)) r > 0 && r <= c101_tap()[1], "an Attach motor screw misses the motor's tapped hole or bottoms in it");
assert(CS_FACE - SPLINE_SCREW <= SPLINE_NUT - fastener_nut_h("M3"), "a circular spline screw stops inside its nut");
assert(ATTACH_Z + attach_head_seat("revised") + M2_SCREW[3] >= CAP_NUT + fastener_nut_h("M2"), "a hub screw stops inside its nut");
// The differential motors: each bolt reaches into its motor's tapped hole without bottoming; each
// pulley's hub stays on the shaft, so its set screws grip it, and the pulley turns the running clearance
// clear of P3 and of the motor's boss.
assert(let(r = DIFF_FACE - (DIFF_HEAD - DIFF_BOLT)) r > 0 && r <= c101_tap()[1], "a differential motor's bolt misses its tapped hole or bottoms in it");
for (l = DIFF_LANES) {
  assert(pulley_hub(l) + PULLEY[3] <= DIFF_TIP, "a pulley's hub runs off the motor's shaft");
  assert(pulley_top(l) + RUN <= BOX[1], "a pulley comes within the running clearance of P3");
  assert(pulley_hub(l) - RUN >= DIFF_FACE + 2, "a pulley comes within the running clearance of the motor's boss");
  assert(pulley_hub(l) + PULLEY[3] - RUN >= BOX[0], "a pulley's flange comes within the running clearance of P2");
}
// The spacer over the jacks' travel: its end stays in K1 past the flange nuts' slots, which it closes,
// and short of the turning gear. The jacks, their spanners and the collar's lugs stand clear of J3's
// belts' lanes, beside them.
for (s = OFFSETS) {
  assert(in_k1(s) >= tube_collar_flange_nut() + nut_trap_depth(tube_collar_flange_screw()), str("at an offset of ", s, " the spacer no longer closes the flange nuts' slots"));
  assert(BACK_X + in_k1(s) + RUN <= -sqrt(ROTOR_R * ROTOR_R - pow(tube_collar_tube()[0] / 2, 2)), str("at an offset of ", s, " the spacer reaches the External Gear"));
}
assert(belts_off_lugs() >= BELT_LUG_CLEAR, str("the collar's lugs stand ", belts_off_lugs(), " off J3's belts, under ", BELT_LUG_CLEAR));
assert(belts_off_spanner() >= BELT_SPANNER_CLEAR, str("a jack's spanner stands ", belts_off_spanner(), " off J3's belts, under ", BELT_SPANNER_CLEAR));
assert(belts_off_motors() >= BELT_MOTOR_CLEAR, str("the differential motors stand ", belts_off_motors(), " off J3's belts, under ", BELT_MOTOR_CLEAR));
assert(let(z = [for (b = BELT_BANDS) each b]) min(z) >= DIFF_Z0 && max(z) <= DIFF_FACE,
       "J3's belts no longer pass between the motors' bodies: belts_off_motors() measures the wrong thing");

// Named, so scripts and the section viewer (exgear_assembly.view.json) read
// them; every length is mm.
echo(motor_len = MOTOR_LEN);
echo(seat_raise = ENDCAP_SEAT - end_cap_seat("previous"));
echo(j3_hub_drop = ATTACH_HUB_DROP);                     // print J3's Attach: -D config="revised" -D hub_drop=
echo(motor_above_lower_6810 = MOTOR_Z0 - BRG_LOW - B6810[2]);  // the motor's rear over the lower 6810
echo(upper_6810_above_motor = BRG_UP - MOTOR_F);         // inner race bottom over the motor face
echo(upper_6810_below_hub = HUB_F - BRG_UP - B6810[2]);  // inner race top under the hub face
echo(attach_washer_over_6810 = ATTACH_WASHER - BRG_UP - B6810[2]);  // motor screws' washers over the upper 6810's inner race
echo(attach_screw_in_motor = MOTOR_F - (ATTACH_HEAD - ATTACH_SCREW));  // an Attach motor screw's reach past the motor face
echo(spline_screw_past_nut = SPLINE_NUT - fastener_nut_h("M3") - (CS_FACE - SPLINE_SCREW));  // a circular spline screw's tip beyond its nut
echo(top_6810_on_spline = CS_FACE - BRG_TOP);            // the circular spline's Ø50h6 within the Mount Top's bore
echo(stator_below_top = BRG_TOP - HOLDER_RIM);           // Stator Holder rim under the Mount Top's 6810
echo(stator_above_hub = HOLDER_END - HUB_F);             // Stator Holder's counterbore over the Attach's hub face
echo(stator_on_gear = GEAR_KEYED_END + STATOR_SEAT);     // gear z (its mesh's x) = this - holder z, where the two share a plane
echo(gear_above_floor = GEAR_BOTTOM + GEAR_C - MOUNT_FLOOR);  // External Gear's bottom face over the floor plate
echo(rotor_inside_bore = MOUNT_NEAR_R - ROTOR_R);        // gear and Stator Holder inside the Mount's bore, radial, at least
echo(wg_inner_above_motor = WG_INNER - MOTOR_F);         // the wave generator hub's inner end, from the motor face
echo(coupler_under_wg = WG_INNER - COUPLER_Z - wgc_cone_top("revised"));  // coupler shoulder's top to the wave generator
echo(shaft_under_bore_end = COUPLER_Z + wgc_bore_top("revised") - SHAFT_TIP);  // shaft tip to the coupler bore's end
echo(stub_past_set_screws = COUPLER_Z + wgc_top("revised") - WG_SCREWS);       // stub end beyond the set screws' axis
echo(grip_under_hub = HUB_F - COUPLER_Z - wgc_grip("revised")[1]);             // coupler grip's top to the hub face
echo(hub_screw_past_cap = ATTACH_Z + attach_head_seat("revised") + M2_SCREW[3] - CAP_Z);  // M2 tip beyond the Cap's top face
echo(rod_above_locknuts = ROD_TOP - LOCKNUT_Z - 2 * M3_NUT[1]);  // all-thread proud of its outer locknut; < 0 leaves it short
echo(endcap_screw_past_nut = CBORE_FLOOR + SCREW[1] - ENDCAP_NUT_Z - M3_NUT[1]);  // < 0: the screw stops inside its nut
echo(endcap_screw_below_motor = MOTOR_Z0 - CBORE_FLOOR - SCREW[1]);  // the screw's tip under the motor's rear face
echo(endcap_screw_head_proud = SCREW[3] - CBORE_FLOOR);  // the head below the Mount floor's underside
echo(boss_under_6810 = mount_boss_reach() - B6810[0] / 2);  // the floor bosses' reach under the lower 6810's inner race
echo(bridge_inside_gear = gear_cone_r(BRIDGE_TOP - GEAR_C) - end_cap_bridge_r());  // the strake bridges' end inside the gear's cone, radial
echo(strakes_under_stator = HOLDER_END - STRAKE_L);       // the strakes' top under the Stator Holder's counterbore
echo(diff_bolt_in_motor = DIFF_FACE - (DIFF_HEAD - DIFF_BOLT));  // a differential motor's bolt's reach past its face
echo(diff_lane_upper = DIFF_LANES[0] - DIFF_FACE);        // the +y pulley's band centre over its motor's face
echo(diff_lane_lower = DIFF_LANES[1] - DIFF_FACE);        // the -y pulley's band centre over its motor's face
echo(diff_pulley_under_p3 = BOX[1] - pulley_top(DIFF_LANES[0]));  // the upper pulley's flange under P3
echo(diff_hub_on_shaft = DIFF_TIP - pulley_hub(DIFF_LANES[0]));    // the upper pulley's bore on the shaft
echo(diff_hub_over_boss = pulley_hub(DIFF_LANES[1]) - DIFF_FACE - 2);           // the lower pulley's hub over the motor's boss
echo(diff_flange_over_p2 = pulley_hub(DIFF_LANES[1]) + PULLEY[3] - BOX[0]);    // the lower pulley's flange over P2
echo(spacer_span = SPAN);                                 // the Arm Body's box face to the column's back face
echo(spacer_in_k1 = in_k1(span_offset));                  // the spacer's end inside K1
echo(jack_gap = spacer_collar_gap(span_offset));          // the two collars' ends apart, where the jacks stand
echo(jack_load = jack_load());                            // each jack's share of the belts' pull, N
echo(jack_load_worst = jack_load_worst());                // one jack's, if the jacks alone took J3's stall moment, N
echo(belts_off_lugs = belts_off_lugs());                  // J3's belts off the collar's lugs' outer faces
echo(belts_off_spanner = belts_off_spanner());            // J3's belts off a jack's spanner's jaw
echo(belts_off_motors = belts_off_motors());              // J3's belts' backs off the differential motors' inner faces

// --- Parts ------------------------------------------------------------------
module mount()     color("#9aa7b4") ex_gear_mount("revised");
module mount_top() color("#b8c4cf") ex_gear_mount_top("revised");
module end_cap()   color("#e0a458") translate([0, 0, ENDCAP_Z]) rotate([180, 0, 0])
                     ex_gear_motor_end_cap("revised");
module attach()    color("#e0a458") translate([0, 0, ATTACH_Z])
                     flex_spline_attach("revised", ATTACH_HUB_DROP);
module fs_cap()    color("#e0a458") translate([0, 0, CAP_Z]) rotate([180, 0, 0])
                     flex_spline_cap("revised");
module gear()      color("#4f86c6") translate([0, 0, GEAR_C]) external_gear("revised");
module stator()    color("#c65f4f") translate([0, 0, STATOR_Z]) rotate([180, 0, 0])
                     ex_gear_stator_holder("revised");

module nut_holder_in(which) color("#d99a45") mount_place(NUT_Z) nut_holder(which, "revised");
// corners on +-x, as the holders' traps have theirs; the bore is the
// all-thread's, which the clash manifest lists as engaged
module hex_nut(h) difference() {
  cylinder(d = M3_NUT[0] / cos(30), h = h, $fn = 6);
  translate([0, 0, -1]) cylinder(d = ROD[0], h = h + 2, $fn = 48);
}
// the M3 nuts in the holders' traps, on the traps' floors
module trap_nuts() color("#7d7d7d") for (a = mount_rod_axes())
  translate([a.x, a.y, NUT_Z + TRAP_FLOOR]) hex_nut(M3_NUT[1]);
module rods() color("#7d7d7d") for (a = mount_rod_axes())
  translate([a.x, a.y, ROD_FOOT]) cylinder(d = ROD[0], h = ROD[1], $fn = 48);
module locknuts() color("#7d7d7d") for (a = mount_rod_axes())
  translate([a.x, a.y, LOCKNUT_Z]) hex_nut(2 * M3_NUT[1]);
// heads down in M1's counterbores; the shank laps the head by 0.005
module endcap_screws() color("#7d7d7d") for (a = SCREW_AXES) translate([a.x, a.y, CBORE_FLOOR]) {
  translate([0, 0, -SCREW[3]]) cylinder(d = SCREW[2], h = SCREW[3], $fn = 48);
  translate([0, 0, -0.005]) cylinder(d = SCREW[0], h = SCREW[1] + 0.005, $fn = 48);
}
// a flat facing the axis, as the End Cap's traps have theirs
module endcap_nuts() color("#7d7d7d") for (a = SCREW_AXES)
  translate([a.x, a.y, ENDCAP_NUT_Z]) rotate(atan2(a.y, a.x) + 30) hex_nut(M3_NUT[1]);

// The strakes on the motor's flats in the End Cap's notches, all four long edges
// chamfered, from the floor's underside; and the End Cap's lock screws, each
// with its nut on its trap's outer face, its point on its strake.
module each_strake() for (a = end_cap_strake_angles()) rotate(a) children();
module strakes() color("#303030") let(s = end_cap_strake(), r = end_cap_strake_r(), c = STRAKE_CHAMFER)
  each_strake() linear_extrude(STRAKE_L) polygon([[r - s[0], c - s[1] / 2], [r - s[0] + c, -s[1] / 2], [r - c, -s[1] / 2], [r, c - s[1] / 2],
                                                  [r, s[1] / 2 - c], [r - c, s[1] / 2], [r - s[0] + c, s[1] / 2], [r - s[0], s[1] / 2 - c]]);
module pinch_screws() color("#7d7d7d") let(z = end_cap_pinch_size(), r = end_cap_strake_r())
  each_strake() translate([0, 0, PINCH_W]) {
    translate([r, 0, 0]) rotate([0, 90, 0]) joint_prism(0, 4) circle(d = fastener_d(z), $fn = 24);   // M2 x 4 (C-623)
    translate([(end_cap_bridge_in() + end_cap_bridge_r()) / 2 + nut_trap_depth(z) / 2, 0, 0]) rotate([0, -90, 0])
      nut(z, $fn = 24);
  }

// The spacer and the Mount's collar, each in tube_collar.scad's frame (the
// tube on +Z from the flange's back face, its slit on +Y): the Arm Body's
// collar's, its +Y up and its +X on +y; the Mount's, its flange flush on the
// column's back face, its +Y up and its +X on -y.
module arm_side() multmatrix([[0, 0, 1, BOX_X], [1, 0, 0, 0], [0, 1, 0, mount_tube_z()], [0, 0, 0, 1]]) children();
module collar_side() multmatrix([[0, 0, -1, BACK_X], [-1, 0, 0, 0], [0, 1, 0, mount_tube_z()], [0, 0, 0, 1]]) children();
module spacer() color("#202020") arm_side() let(t = tube_collar_tube())
  translate([0, 0, tube_collar_floor_z()]) linear_extrude(SPACER_LEN) difference() {
    offset(r = t[1]) square(t[0] - 2 * t[1], center = true);
    square(C504_ID, center = true);
  }
module spacer_collar() color("#e3b060") collar_side() spacer_tube_collar($fn = 96);
module collar_hw(p)    color("#7d7d7d") collar_side() tube_collar_hardware(spacer_collar_len(), p, $fn = 24);
module jack_hw(p)      color("#7d7d7d") collar_side() spacer_collar_jacks(spacer_collar_gap(span_offset), p);

// --- Probes: not parts of the robot. `part` draws them for the clash check; "all" does not ------------
// The tools, as one part, since no two are in use at once: the Mount's collar's keys
// (tube_collar_keys(): the flange screws' from their heads along the tube, the clamp screws' from the +y
// ear) and the jacks' spanners (spacer_collar_spanners(): one on each head, one on each jam nut, the
// handles up, swung either way). Every gap a tool leaves is checked at the fastener's clearance.
module tools() color("#c0392b") collar_side() {
  tube_collar_keys(spacer_collar_len());
  spacer_collar_spanners(spacer_collar_gap(span_offset));
}
// J3's two belts' four strands past the spacer, each on its band's height (BELT_Y, BELT_BANDS), from the
// box face to the running clearance short of the column's back face.
module belt_lanes() color("#3a3a3a") for (s = [-1, 1], b = BELT_BANDS)
  translate([BOX_X, s > 0 ? BELT_Y[0] : -BELT_Y[1], b[0]]) cube([SPAN - RUN, BELT_Y[1] - BELT_Y[0], b[1] - b[0]]);
PROBES = ["tools", "belt_lanes"];   // `part` only, not in PARTS

module coupler() color("#e3b060") translate([0, 0, COUPLER_Z]) wave_gen_coupler("revised");
// The coupler's M3 x 4 grub screw and its nut, in the coupler's frame.
module grub_screw()  color("#6f7782") translate([0, 0, COUPLER_Z]) wgc_grub_screw();
module coupler_nut() color("#8a929b") translate([0, 0, COUPLER_Z]) wgc_nut();
// The six M2 hub screws, in the Attach's frame: each head under its seat,
// the shank up through the Attach, the hub and the Cap into the Cap's nut.
module hub_screws() color("#7d7d7d") translate([0, 0, ATTACH_Z]) fs_hub_holes()
  translate([0, 0, attach_head_seat("revised")]) {
    translate([0, 0, -M2_SCREW[2]]) cylinder(d = M2_SCREW[1], h = M2_SCREW[2], $fn = 48);
    translate([0, 0, -0.005]) cylinder(d = M2_SCREW[0], h = M2_SCREW[3] + 0.005, $fn = 24);
  }
// The Cap's M2 nuts on its traps' floors, a flat facing the axis as the traps
// have theirs, their bores at the hub screws' facets.
module cap_nuts() color("#8a929b") fs_hub_holes() translate([0, 0, CAP_NUT]) rotate(30) nut("M2", $fn = 24);
// The Attach's four motor screws on their #6 washers, on the counterbore floors.
module attach_screws() color("#7d7d7d") for (p = c101_hole_axes())
  translate([p.x, p.y, ATTACH_HEAD]) screw("M3", ATTACH_SCREW, $fn = 48);
module attach_washers() color("#a7adb3") for (p = c101_hole_axes())
  translate([p.x, p.y, ATTACH_WASHER]) joint_prism(0, NO6_WASHER[2]) difference() {
    circle(d = NO6_WASHER[1], $fn = 96);
    circle(d = NO6_WASHER[0], $fn = 48);
  }
// The circular spline's six screws, heads on its outer face, and their nuts,
// each on its pocket's end with a flat facing the axis, as the pockets have
// theirs.
module spline_screws() color("#7d7d7d") seat_holes() translate([0, 0, CS_FACE]) screw("M3", SPLINE_SCREW, $fn = 48);
module spline_nuts() color("#8a929b") seat_holes() translate([0, 0, SPLINE_NUT]) mirror([0, 0, 1]) rotate(30) nut("M3", $fn = 48);

module tube(od, id, h) difference() { cylinder(d = od, h = h); translate([0, 0, -1]) cylinder(d = id, h = h + 2); }

RACES = ["outer", "inner", "shield"];
BEARINGS = ["bearing_lower", "bearing_upper", "bearing_top"];
function bearing_z(b) = b == "bearing_lower" ? BRG_LOW : b == "bearing_upper" ? BRG_UP : BRG_TOP;

module bearing_race(b, race) color("#d9d9d9") translate([0, 0, bearing_z(b)]) {
  if (race == "outer")  tube(B6810[1], 60.5, B6810[2]);
  if (race == "inner")  tube(54.5, B6810[0], B6810[2]);
  if (race == "shield") translate([0, 0, 0.6]) tube(60.5, 54.5, B6810[2] - 1.2);
}
module bearing(b) for (r = RACES) bearing_race(b, r);

// The J3 motor, its tapped holes taking the Attach's screws.
module motor() color("#5a5a5a") translate([0, 0, MOTOR_Z0]) c101_motor_tapped(MOTOR_LEN, $fn = 48);

// The angle and rotate motors, square to the Mount's axes; their bolts on M3
// washers on G2's floors; and their pulleys, each band on its lane, its hub
// toward the motor.
module each_diff_motor() for (a = DIFF_AXES) translate([a.x, a.y, 0]) children();
module diff_motors() color("#50565c") each_diff_motor() translate([0, 0, DIFF_Z0]) c101_motor_tapped(MOTOR_LEN, $fn = 48);
module diff_bolts() color("#7d7d7d") each_diff_motor() for (p = c101_hole_axes())
  translate([p.x, p.y, DIFF_HEAD]) screw("M3", DIFF_BOLT, $fn = 48);
module diff_washers() color("#a7adb3") each_diff_motor() for (p = c101_hole_axes())
  translate([p.x, p.y, DIFF_HEAD - fastener_washer_h("M3")]) washer("M3", $fn = 96);
module diff_pulley(lane) translate([0, 0, pulley_hub(lane)]) difference() {
  union() {
    cylinder(d = PULLEY[1], h = PULLEY[3] + 0.005, $fn = 96);
    translate([0, 0, PULLEY[3]]) cylinder(d = PULLEY[1], h = PULLEY[2] + 0.005, $fn = 96);
    translate([0, 0, PULLEY[3] + PULLEY[2]]) linear_extrude(PULLEY[0] + 0.005) gt2_teeth_2d(PULLEY_TEETH, $fn = 48);
    translate([0, 0, PULLEY[3] + PULLEY[2] + PULLEY[0]]) cylinder(d = PULLEY[1], h = PULLEY[2], $fn = 96);
  }
  translate([0, 0, -1]) cylinder(d = PULLEY[4], h = PULLEY[3] + 2 * PULLEY[2] + PULLEY[0] + 2, $fn = 48);
}
module diff_pulleys() color("#c0c4c8") for (i = [0, 1]) translate([DIFF_AXES[i].x, DIFF_AXES[i].y, 0]) diff_pulley(DIFF_LANES[i]);

module flexspline() color("#8c8c8c") translate([0, 0, HUB_F]) flexspline_envelope();

module circular_spline() color("#6f6f6f") translate([0, 0, CS_FACE]) circular_spline_envelope();

module wave_gen() color("#a0a0a0") translate([0, 0, CS_FACE]) wave_generator_envelope();

PARTS = ["mount", "mount_top", "end_cap", "motor", "attach", "fs_cap", "flexspline",
         "circular_spline", "wave_gen", "coupler", "grub_screw", "coupler_nut", "bearing_lower", "bearing_upper", "bearing_top",
         "gear", "stator", "nut_holder_a", "nut_holder_b", "trap_nuts", "rods", "locknuts",
         "endcap_screws", "endcap_nuts", "hub_screws", "cap_nuts", "attach_screws", "attach_washers",
         "spline_screws", "spline_nuts", "strakes", "pinch_screws",
         "spacer", "spacer_collar", "flange_screws", "collar_clamp", "jacks", "jack_nuts", "jam_nuts",
         "diff_motors", "diff_bolts", "diff_washers", "diff_pulleys"];
RACE_PARTS = [for (b = BEARINGS, r = RACES) str(b, "_", r)];   // `part` only, not in PARTS

module draw(p) {
  if (p == "mount")           mount();
  if (p == "mount_top")       mount_top();
  if (p == "end_cap")         end_cap();
  if (p == "motor")           motor();
  if (p == "attach")          attach();
  if (p == "fs_cap")          fs_cap();
  if (p == "flexspline")      flexspline();
  if (p == "circular_spline") circular_spline();
  if (p == "wave_gen")        wave_gen();
  if (p == "coupler")         coupler();
  if (p == "grub_screw")      grub_screw();
  if (p == "coupler_nut")     coupler_nut();
  if (p == "hub_screws")      hub_screws();
  if (p == "cap_nuts")        cap_nuts();
  if (p == "attach_screws")   attach_screws();
  if (p == "attach_washers")  attach_washers();
  if (p == "spline_screws")   spline_screws();
  if (p == "spline_nuts")     spline_nuts();
  for (b = BEARINGS) if (p == b) bearing(b);
  for (b = BEARINGS, r = RACES) if (p == str(b, "_", r)) bearing_race(b, r);
  if (p == "gear")            gear();
  if (p == "stator")          stator();
  if (p == "nut_holder_a")    nut_holder_in("A");
  if (p == "nut_holder_b")    nut_holder_in("B");
  if (p == "trap_nuts")       trap_nuts();
  if (p == "rods")            rods();
  if (p == "locknuts")        locknuts();
  if (p == "endcap_screws")   endcap_screws();
  if (p == "endcap_nuts")     endcap_nuts();
  if (p == "strakes")         strakes();
  if (p == "pinch_screws")    pinch_screws();
  if (p == "spacer")          spacer();
  if (p == "spacer_collar")   spacer_collar();
  if (p == "flange_screws")   collar_hw("flange");
  if (p == "collar_clamp")    collar_hw("clamp");
  if (p == "jacks")           jack_hw("jacks");
  if (p == "jack_nuts")       jack_hw("nuts");
  if (p == "jam_nuts")        jack_hw("jam_nuts");
  if (p == "tools")           tools();
  if (p == "belt_lanes")      belt_lanes();
  if (p == "diff_motors")     diff_motors();
  if (p == "diff_bolts")      diff_bolts();
  if (p == "diff_washers")    diff_washers();
  if (p == "diff_pulleys")    diff_pulleys();
}

// For ../robot_assembly.scad, which sees this file's modules and functions but not its variables:
// the parts, one of them drawn, and this frame carried into the Arm Body's -Y collar's
// (tube_collar_frame(-1) of ../200-ArmBody/tube_collar.scad), the inverse of arm_side().
function exgear_parts() = PARTS;
module exgear_draw(p) draw(p);
function exgear_on_arm_collar_matrix() = let(z = mount_tube_z())
  [[0, 1, 0, 0], [0, 0, 1, -z], [1, 0, 0, -BOX_X], [0, 0, 0, 1]];
module exgear_on_arm_collar() multmatrix(exgear_on_arm_collar_matrix()) children();
// The belts' drives, for ../robot_assembly.scad's belts, each [axis (x, y), pitch radius, band's centre z]:
// the gear's two bands, lower first, and the motors' pulleys, the +y motor's first.
function exgear_gear_belts()  = [for (b = BELT_BANDS) [[0, 0], BELT_PITCH_R, (b[0] + b[1]) / 2]];
function exgear_gear_bands()  = BELT_BANDS;   // the same two bands' [bottom, top] z, for the belts' check
function exgear_motor_belts() = [for (i = [0, 1]) [[DIFF_AXES[i].x, DIFF_AXES[i].y], gt2_pitch_r(PULLEY_TEETH), DIFF_LANES[i]]];

module assembly() {
  for (p = PARTS) if (part == "all" || part == p) draw(p);
  for (p = concat(RACE_PARTS, PROBES)) if (part == p) draw(p);
}

if (len(clash) == 2)
  intersection() { draw(clash[0]); draw(clash[1]); }
else if (section)
  difference() { assembly(); translate([-200, 0, -50]) cube([400, 200, 300]); }
else
  assembly();
