// 200-ArmBody assembly — placement model.
// Places the Arm Body's parts, its two 6810s, J2's drive, the four Stator Balancers, the three
// Belt Directors with their MR128s and the idler column, so the arm body can be reviewed for
// fit by looking at it. The Calibration Arrows (#200-006) are not placed: no spec or part
// says where on the arm they stand.
//
// FRAME. The Arm Body's own (200-001_ArmBody.scad): J2 on +Z through the origin, the bottom
// face at z = -7, the top at 91, the L2 tube's socket on ±Y and the lug columns on the +Y half.
// The Stator Balancer's frame is this one already (200-003_StatorBalancer.scad).
//
// PLACEMENT, each part by a feature it carries:
//
//   - Two 6810s (008.5 steps 1-2): one in the bore under the L1 ledge, z -7 .. 0
//     (200-001's L1), the other pressed down the bore onto the L2 ledge, z 54 .. 61.
//   - J2's drive, closing from the pivot up. The Pivot Motor End Cap (#312-001)
//     turned over, its land in the L1 6810, its top face flush with the bearing's
//     lower face, as pivot_assembly.scad puts it on the Main Pivot's J2 end face.
//     The motor's rear on the cap's seat, its face MOTOR_LEN above; the Wave Gen
//     Coupler wgc_above_motor() over the face, with its grub screw and nut where
//     its source draws them; the Flex Spline Attach (no hub drop)
//     on the face, its land in the L2 6810; the flexspline's hub on its hub face,
//     the Flex Spline Cap inside the cup and the six M2 hub screws up through both;
//     C-201's circular spline drive_span() above the hub face, the wave generator
//     inside it on the coupler's stub. The spline's flange must then bear on the
//     Pivot Stator Holder's floor, echoed as j2_drive_gap and asserted: the
//     holder's revised floor is set for it (200-002_PivotStatorHolder.scad).
//   - The Pivot Stator Holder turned over, its body down the bore, its back face
//     on the Balancers' lips: their shanks are z 86 .. 96 and their
//     lips z 96 .. 98, so the holder's back face is the lips' underside, z 96. The flange then
//     stands above the Arm Body's top face, which is the span the all-thread nuts take up
//     (specs/008.5 step 5), echoed as holder_flange_gap.
//   - The four Balancers in the K1 slots on 0/90/180/270°, centred in the slot, the
//     shank's inner face on the slot's inner radius.
//   - Each Belt Director's head on the face of its lower MR128, its shank up through the plates: A the
//     Large, B and C the Small. The MR128s sit in the Ø12 pockets on each plate's outer face, seated
//     against the pocket's end. Its cap sits on the upper MR128's face, plug down the core: the shank is the
//     span between the two bearings' outer faces, so it ends flush with them (asserted).
//     the disc bears on the inner race and on the shank end
//   - The idler column D (008.5 steps 8-10): the Idler Plug screwed up into the lower plate, its head's
//     top face on the plate's underside, its arms' bumps in the detent's grooves there, its thread's end
//     face flush with the plate's inner face and its tube's end in the upper plate's hole, under its top
//     face (asserted); the pulley centred in D's
//     revised gap, on the lower lane (asserted against arm_body_lanes()), an MR85 in each of its seats
//     RECESS inside its end, against the rib; the lower Idler Spacer on the plug's end face, the upper on
//     the upper plate's inner face, each half the stack's END_PLAY short of its bearing's inner race
//     (asserted that the stack closes, and that at either end of its play the pulley stays FIT_RUN off
//     the plates). The upper lane's belt runs over D's top, d_top_under_upper_belt below it, and between
//     B's plates, b_plates_off_upper_belt off each (asserted at 1).
//   - The tube ends (specs/004.1 rows 9 and 11, CR-3A21): the L2 tube (a 40 mm stub) in the +Y
//     socket and the Ex Gear spacer (its whole 68 mm) in the -Y socket, each with its near face on
//     the socket's floor, the length datum. Each tube's collar (#200-007, #200-008) stands with its
//     flange's back face on the box's front face, turned so its slit and clamp ears are on +Z; its
//     three M2 screws reach through M1 into nuts on the N2 pockets' outer ends, and its M3
//     screws (two on #200-007, one on #200-008) cross the slit (tube_collar.scad owns both).
//     #200-008's jack lugs take the heads of the Ex Gear Mount's collar's jacks, which ../500-ExternalGear/exgear_assembly.scad draws.
//   - J2's photointerrupter reader: #822 B, its cap, hung under the encoder flap F1 by its two M2 screws
//     and their nuts, where its source puts them (shroud_pivot_b_on_flap(), 822_PhotointerrupterShroudPivot_B.scad
//     THE FLAP). The flap is the reader's body, so the cap turns with the Arm Body, about the code disk.
//     The opto board C-703 and its mount are open (DC-23) and not drawn.
//   - The keys (`keys`, a probe drawn by `part` only): tube_collar_keys() on both collars, the hex
//     keys that turn their flange and clamp screws as they stand.
//
// GEOMETRY. The printed parts are the binary mesh cache `render.rs 200-ArmBody --meshes`
// builds in out/asm/, so run it first. Vendor parts are envelopes at catalogue size.

use <tube_collar.scad>
use <200-007_L2TubeCollar.scad>
use <200-008_SpacerTubeCollar.scad>
use <200-002_PivotStatorHolder.scad>
use <../print_fit.scad>
use <../joints.scad>
use <../c101_motor.scad>
use <../gt2_pulley.scad>
use <belt_director.scad>
use <210-002_BeltDirectorPulley.scad>
use <arm_body_plates.scad>   // arm_body_lanes()
use <arm_body_outline.scad>  // arm_body_slot(): K1, where the balancers stand
use <../300-Pivot/311-001_MotorEndCapBase.scad>
use <../600-StrainWave/630-004_WaveGenCoupler.scad>
use <../600-StrainWave/630-005_FlexSplineAttach.scad>
use <../600-StrainWave/630-006_FlexSplineCap.scad>
use <../600-StrainWave/c201_spline_seat.scad>
use <../800-Harness/822_PhotointerrupterShroudPivot_B.scad>   // J2's reader cap, on the flap

part = "all";   // "all", or one name from PARTS for per-part export

$fn = 96;

// --- Features, each in its own part's frame ---------------------------------
ARM_TOP        = 91.000;           // #200-001 top face
ARM_BOTTOM     = -7.000;           // #200-001 bottom face
BRG_SEAT       = [-7.000, 0.000];  // #200-001 L1: the 6810's seat below the ledge
HOLDER_FLANGE  = [0.000, 2.000];   // #200-002 flange, z in its own frame
HOLDER_END     = pivot_back("revised");  // #200-002 revised back face, z in its own frame
HOLDER_BACK    = 96.000;           // #200-003 SHANK top, LIP underside
BAL_RADIAL     = arm_body_slot("revised")[0] + fit_clearances("revised")[1];   // #200-001 K1's inner radius, the press clearance to the shank
BAL_WIDTH      = 9.900;            // #200-003 WIDTH
B6810          = [50, 65, 7];
MR128          = [8, 12, 3.5];
MR85           = [5, 8, 2.5];
COL_A          = [-40.638, 14.634];
COL_B          = [ 40.638, 14.634];
COL_C          = [-33.029, 38.547];
COL_D          = [ 34.968, 51.546];
A_BRG_LOWER = 54.450;  A_UPPER_FLOOR = 78.250;   // #200-001 PLATES: A's lower plate's face, revised 1.3 lower, its pocket 3.5 deep from the ceiling at 57.95 (revised opens it at C's 54.35)
B_LOWER = 65.050;  B_UPPER_FLOOR = 78.750;   // #200-001 B_OPEN_Z: revised extends B's lower plate 0.7 below PLATES' 65.75; its upper pocket B_WIDEN up
C_LOWER = 54.350;  C_UPPER_FLOOR = 68.050;     // #200-001 PLATES: revised 1.3 lower, the upper pocket B_WIDEN up again
D_LOWER = 54.350;                              // #200-001 D_FLOOR: the lower plate's outer face
D_GAP   = [58.650, 67.250];                   // #200-001 D_REVISED: the plates' inner faces
D_UPPER = 69.250;                             // D's upper plate, outer face
PULLEY  = [-8.136, -0.744];                   // #210-002 z span in its frame
RECESS  = 0.500;                              // #210-002 each bearing's face inside its end of the pulley
RIB     = 1.392;                              // #210-002 B3, the rib between the seats
PLUG    = [4.300, 14.650, 3.600];             // #210-003 revised: the thread's length, the tube's end, the male's root radius
SPACER_T = 1.054;                             // #210-006 T
SPACER_D = 6.100;                             // #210-006 R1
END_PLAY = 0.100;                             // #210-006 the idler stack's axial play
MR85_RING = [5.900, 7.100];                   // the MR85's inner ring OD and outer ring ID (diff_params.scad's BRG_RING)
SHIELD    = 0.350;                            // how deep a shield sits below the races' faces
BELT_W  = 6.000;                              // C-302's width
LARGE   = 27.300;  SMALL = 17.200;             // #210-005, #210-004 revised shank length: the span between the outer bearings (A; B and C)

// --- Placement --------------------------------------------------------------
HOLDER_Z      = HOLDER_BACK + HOLDER_FLANGE[0];  // holder turned over: world = HOLDER_Z - z
PULLEY_Z      = (D_GAP[0] + D_GAP[1]) / 2 - (PULLEY[0] + PULLEY[1]) / 2;
PULLEY_LOW    = PULLEY[0] + PULLEY_Z;
PULLEY_HIGH   = PULLEY[1] + PULLEY_Z;
PLUG_Z        = D_LOWER;                         // the plug's frame: its head's top face on the lower plate's underside
PLUG_TOP      = PLUG_Z + PLUG[1];                // the tube's end
IDLER_BRG     = [PULLEY_LOW + RECESS, PULLEY_HIGH - RECESS - MR85[2]];   // each MR85's lower face
IDLER_SPACER  = [D_GAP[0], D_GAP[1] - SPACER_T];  // each Idler Spacer's lower face: on the plug's end face, on the upper plate
LANES         = arm_body_lanes();                 // #200-001: the lower and upper lanes' centres
// The upper lane's belt off B's plates: its lower plate's top below, its upper plate's underside above.
function b_plates_off_upper_belt() = let(g = arm_body_upper_gap())
    min(LANES[1] - BELT_W / 2 - g[0], g[1] - (LANES[1] + BELT_W / 2));
IDLER_BEARINGS = [["idler_bearing_lower", IDLER_BRG[0]], ["idler_bearing_upper", IDLER_BRG[1]]];

// J2's drive, from the Pivot Motor End Cap up. The cap's land is in the L1
// 6810, its top face flush with the bearing's lower face; the motor's rear on
// its seat; the Attach on the motor face, its land in the L2 6810.
CAP_LAND   = cap_land();                       // #312-001 (#311-001's source): the 6810's journal
CAP_SEAT   = cap_seat("revised");              // the motor's rear
MOTOR_LEN  = c101_len();                       // C-101 body length; replace with the measured one
M2_SCREW   = [2.000, 3.800, 2.000, 16.000];    // the hub screws: shank Ø, head Ø, head height, length under the head
BRG_UPPER  = 54.000;                           // #200-001 L2: the Attach's 6810 on the upper ledge
CAP_Z      = BRG_SEAT[1] + CAP_LAND[0];        // cap turned over: world = CAP_Z - z
MOTOR_REAR = CAP_Z - CAP_SEAT;
MOTOR_F    = MOTOR_REAR + MOTOR_LEN;           // motor face, looking up
ATTACH_Z   = MOTOR_F - attach_motor_face();    // world = ATTACH_Z + z
HUB_F      = ATTACH_Z + attach_hub_face("revised", 0);
CS_FACE    = HUB_F + drive_span();             // circular spline outer face, looking up
FLOOR_Z    = HOLDER_Z - pivot_floor("revised");  // #200-002's floor, facing up
J2_GAP     = CS_FACE - spline_flange()[1] - FLOOR_Z;  // the spline's flange over the floor; 0 closes
COUPLER_Z  = MOTOR_F + wgc_above_motor();      // world = COUPLER_Z + z
WG_INNER   = CS_FACE - wg_hub_inner();
WG_OUTER   = CS_FACE - wg_hub_outer();
WG_SCREWS  = CS_FACE - wg_set_screws();

assert(abs(CAP_LAND[1] - CAP_LAND[0] - B6810[2]) < 1e-9, "the End Cap's land is not the 6810's width");
assert(abs(J2_GAP) < 1e-6, "J2's drive does not close on the Pivot Stator Holder's floor; see j2_drive_gap");
assert(BRG_UPPER > MOTOR_F && BRG_UPPER + B6810[2] < HUB_F, "the L2 6810 is not on the Attach's land");
assert(WG_INNER - (COUPLER_Z + wgc_cone_top("revised")) >= fit_clearances("revised")[2] - 1e-9,
       "the coupler's shoulder comes within the running clearance of the wave generator");
assert(COUPLER_Z + wgc_top("revised") - WG_SCREWS >= 1.5, "the coupler's stub does not pass the wave generator's set screws");

echo(j2_motor_face_z = MOTOR_F);
echo(j2_upper_6810_above_motor = BRG_UPPER - MOTOR_F);
echo(j2_spline_face_z = CS_FACE);
echo(j2_drive_gap = round(J2_GAP * 1000) / 1000 + 0);
echo(j2_wg_outer_z = WG_OUTER);
echo(j2_wg_above_holder = WG_OUTER - HOLDER_Z);
echo(j2_coupler_under_wg = WG_INNER - (COUPLER_Z + wgc_cone_top("revised")));   // coupler shoulder's top to the wave generator
echo(j2_stub_past_set_screws = COUPLER_Z + wgc_top("revised") - WG_SCREWS);
echo(holder_flange_gap = HOLDER_Z - HOLDER_FLANGE[1] - ARM_TOP);   // flange's face over the arm's top
echo(holder_body_below_top = ARM_TOP - (HOLDER_Z - HOLDER_END));   // body's depth in the bore
echo(pulley_span = str(PULLEY_LOW, " .. ", PULLEY[1] + PULLEY_Z));
assert(abs(PLUG_Z + PLUG[0] - D_GAP[0]) < 1e-6, "the plug's thread does not end flush with D's lower plate's inner face");
assert(PLUG_TOP <= D_UPPER && PLUG_TOP - D_GAP[1] >= 1, "the plug's tube does not end in D's upper plate, under its top face");
assert(SPACER_D / 2 <= PLUG[2], "the lower Idler Spacer does not seat on the plug's end face inside its thread's root");
assert(abs((PULLEY_LOW + PULLEY_HIGH) / 2 - LANES[0]) < 1e-6, "D's idler is not centred on the lower lane");
assert(LANES[1] - BELT_W / 2 - D_UPPER >= 1, "the upper lane's belt runs within 1 of D's top");
assert(b_plates_off_upper_belt() >= 1, str("the upper lane's belt runs ", b_plates_off_upper_belt(), " off B's plates"));
assert(abs(D_GAP[1] - D_GAP[0] - (2 * SPACER_T + 2 * MR85[2] + RIB + END_PLAY)) < 1e-6,
       "the idler's stack (spacers, bearings, rib and end play) does not close across D's gap");
assert(abs(IDLER_BRG[1] - IDLER_BRG[0] - MR85[2] - RIB) < 1e-6, "the MR85s do not seat on the pulley's rib");
assert(abs(IDLER_BRG[0] - (IDLER_SPACER[0] + SPACER_T) - END_PLAY / 2) < 1e-6
       && abs(IDLER_SPACER[1] - (IDLER_BRG[1] + MR85[2]) - END_PLAY / 2) < 1e-6, "the end play is not shared by the spacers");
assert(min(PULLEY_LOW - D_GAP[0], D_GAP[1] - PULLEY_HIGH) - END_PLAY / 2 >= fit_clearances("revised")[2] - 1e-9,
       "at the end of its play the pulley comes within the running clearance of D's plates");
echo(idler_pulley_run = min(PULLEY_LOW - D_GAP[0], D_GAP[1] - PULLEY_HIGH));   // the pulley's ends off the plates, centred
echo(idler_plug_below_top = D_UPPER - PLUG_TOP);                               // the plug's tube's end under D's top
echo(d_top_under_upper_belt = LANES[1] - BELT_W / 2 - D_UPPER);                // D's top under the upper lane's belt
echo(b_plates_off_upper_belt = b_plates_off_upper_belt());                    // B's plates off the upper lane's belt
echo(lanes = LANES);

// --- Parts ------------------------------------------------------------------
module printed(id) import(str("out/asm/", id, ".stl"), convexity = 10);

module arm_body() color("#9aa7b4") printed("200-001");
module holder()   color("#c65f4f") translate([0, 0, HOLDER_Z]) rotate([180, 0, 0]) printed("200-002");
module balancers() color("#d99a45") for (a = [0 : 90 : 270]) rotate(a)
  translate([BAL_RADIAL, -BAL_WIDTH / 2, 0]) printed("200-003");

module tube(od, id, h) difference() { cylinder(d = od, h = h); translate([0, 0, -1]) cylinder(d = id, h = h + 2); }
module bearing(b, z0) translate([0, 0, z0]) tube(b[1], b[0], b[2]);

// J2's drive, each part in its own frame carried onto the arm body.
module j2_cap()     color("#c98a3a") multmatrix(armbody_cap_m())
                      import("../300-Pivot/out/asm/312-001.stl", convexity = 8);
module motor()      color("#50565c") translate([0, 0, MOTOR_REAR]) c101_motor_envelope(MOTOR_LEN);
module attach()     color("#e3b060") translate([0, 0, ATTACH_Z]) flex_spline_attach("revised", 0);
module coupler()    color("#e8c547") translate([0, 0, COUPLER_Z]) wave_gen_coupler("revised");
module grub_screw() color("#6f7782") translate([0, 0, COUPLER_Z]) wgc_grub_screw();   // the coupler's M2 x 4 grub screw
module coupler_nut() color("#8a929b") translate([0, 0, COUPLER_Z]) wgc_nut();        // and its nut
module fs_cap()     color("#c98a3a") translate([0, 0, HUB_F + fs_hub()[1] + cap_face()]) rotate([180, 0, 0])
                      flex_spline_cap("revised");
// The six M2 hub screws, in the Attach's frame: each head under its seat,
// the shank up through the hub into the Cap's nut.
module hub_screws() color("#6f7782") translate([0, 0, ATTACH_Z]) fs_hub_holes()
  translate([0, 0, attach_head_seat("revised")]) {
    translate([0, 0, -M2_SCREW[2]]) cylinder(d = M2_SCREW[1], h = M2_SCREW[2], $fn = 48);
    cylinder(d = M2_SCREW[0], h = M2_SCREW[3], $fn = 24);
  }
module flexspline() color("#8f969c") translate([0, 0, HUB_F]) flexspline_envelope();
// C-201's spline and wave generator in the spline's frame, outer face up.
module drive_frame() translate([0, 0, CS_FACE]) children();
module circular_spline() color("#2a9d8f") drive_frame() circular_spline_envelope();
module wave_gen()        color("#b58ac9") drive_frame() wave_generator_envelope();

// The two 6810s split into their races, for the clash check's bearing rule:
// "lower" under L1 on the End Cap's land, "upper" on L2 on the Attach's.
BEARINGS   = [["bearing_lower", BRG_SEAT[0]], ["bearing_upper", BRG_UPPER]];
RACES      = ["outer", "inner", "shield"];
RACE_PARTS = [for (b = concat(BEARINGS, IDLER_BEARINGS), r = RACES) str(b[0], "_", r)];   // `part` only, not in PARTS
module bearing_race(z0, race, $fn = 360) translate([0, 0, z0]) {
  if (race == "outer")  tube(B6810[1], 60.5, B6810[2]);
  if (race == "inner")  tube(54.5, B6810[0], B6810[2]);
  if (race == "shield") translate([0, 0, 0.6]) tube(60.5, 54.5, B6810[2] - 1.2);
}

// Each Belt Director: its name, its column, the z of its head's top (its lower MR128's face), its shank's length,
// part and the z of the upper MR128's face.
DIRECTORS = [["A", COL_A, A_BRG_LOWER, LARGE, "210-005", A_UPPER_FLOOR + MR128[2]],
             ["B", COL_B, B_LOWER,     SMALL, "210-004", B_UPPER_FLOOR + MR128[2]],
             ["C", COL_C, C_LOWER,     SMALL, "210-004", C_UPPER_FLOOR + MR128[2]]];
function short_of_cap(d) = d[5] - (d[2] + d[3]);   // the shank's end under the bearing's face

for (d = DIRECTORS) assert(abs(short_of_cap(d)) < 1e-6, str("the shank of director ", d[0], " does not end at its bearing"));

module directors() color("#2f6db5") for (d = DIRECTORS) translate([d[1][0], d[1][1], d[2]]) printed(d[4]);
module caps() color("#5b9be0") for (d = DIRECTORS) translate([d[1][0], d[1][1], d[5]]) printed("210-001");
module bearing_6810(z0) color("#dcdcdc") for (r = RACES) bearing_race(z0, r);
module bearings_mr128() color("#dcdcdc") {
  for (p = [[COL_A, A_BRG_LOWER], [COL_A, A_UPPER_FLOOR], [COL_B, B_LOWER], [COL_B, B_UPPER_FLOOR],
            [COL_C, C_LOWER], [COL_C, C_UPPER_FLOOR]])
    translate([p[0][0], p[0][1], 0]) bearing(MR128, p[1]);
}
module idler_plug() color("#5b9be0") translate([COL_D[0], COL_D[1], PLUG_Z]) printed("210-003");
module pulley() color("#4f86c6") translate([COL_D[0], COL_D[1], PULLEY_Z]) printed("210-002");
// The idler's two MR85s, split into races for the clash check as the 6810s are: the inner races stand
// still on the plug, the outer races and shields turn with the pulley (IDLER_BEARINGS).
module mr85_race(z0, race, $fn = 360) translate([COL_D[0], COL_D[1], z0]) {
  if (race == "outer")  tube(MR85[1], MR85_RING[1], MR85[2]);
  if (race == "inner")  tube(MR85_RING[0], MR85[0], MR85[2]);
  if (race == "shield") translate([0, 0, SHIELD]) tube(MR85_RING[1], MR85_RING[0], MR85[2] - 2 * SHIELD);
}
module idler_bearing(z0) color("#dcdcdc") for (r = RACES) mr85_race(z0, r);
module idler_spacer(i) color("#e3b060") translate([COL_D[0], COL_D[1], IDLER_SPACER[i]]) printed("210-006");

// The tube ends, each in its collar's frame (tube_collar.scad's tube_collar_frame): s = 1 is the +Y
// socket, -1 the -Y.
C504_ID      = 26.213;             // specs/007.1 C-504: 1.032 in inside
L2_STUB      = 40.000;             // the L2 tube, drawn past its collar
SPACER_LEN   = 68.000;             // #520-006, the External Gear Mount spacer
module tube_stub(len) let(t = tube_collar_tube()) translate([0, 0, tube_collar_floor_z()]) linear_extrude(len) difference() {
  offset(r = t[1]) square(t[0] - 2 * t[1], center = true);
  square(C504_ID, center = true);
}
module l2_tube(len = L2_STUB) color("#202020") tube_collar_frame(1) tube_stub(len);
module spacer_tube()   color("#202020") tube_collar_frame(-1) tube_stub(SPACER_LEN);
module l2_collar()     color("#e3b060") tube_collar_frame(1) printed("200-007");
module spacer_collar() color("#e3b060") tube_collar_frame(-1) printed("200-008");
module collar_fasteners() color("#6f7782") {
  tube_collar_frame(1) tube_collar_hardware(l2_collar_len());
  tube_collar_frame(-1) tube_collar_hardware(spacer_collar_len(), bolts = spacer_collar_bolts());
}
// J2's reader: #822 B under the flap, its screws and their nuts.
module reader()        color("#3a3f44") shroud_pivot_b_on_flap() shroud_pivot_b();
module reader_screws() color("#6f7782") shroud_pivot_b_on_flap() shroud_pivot_b_screws();
module reader_nuts()   color("#8a929b") shroud_pivot_b_on_flap() shroud_pivot_b_nuts();
// Not parts of the robot: the keys on both collars' screws (a probe, `part` only).
module keys() color("#c0392b") {
  tube_collar_frame(1) tube_collar_keys(l2_collar_len());
  tube_collar_frame(-1) tube_collar_keys(spacer_collar_len(), spacer_collar_bolts());
}
PROBES = ["keys"];

PARTS = ["arm_body", "holder", "balancers", "bearing_lower", "bearing_upper", "directors", "caps",
         "bearings_mr128", "idler_plug", "idler_spacer_lower", "idler_bearing_lower", "pulley", "idler_bearing_upper",
         "idler_spacer_upper", "j2_cap", "motor", "coupler", "grub_screw", "coupler_nut", "attach",
         "hub_screws", "fs_cap", "flexspline", "wave_gen", "circular_spline",
         "l2_tube", "spacer_tube", "l2_collar", "spacer_collar", "collar_fasteners", "reader", "reader_screws", "reader_nuts"];

module draw(p) {
  if (p == "arm_body")       arm_body();
  if (p == "holder")         holder();
  if (p == "balancers")      balancers();
  if (p == "bearing_lower")  bearing_6810(BRG_SEAT[0]);
  if (p == "bearing_upper")  bearing_6810(BRG_UPPER);
  if (p == "j2_cap")         j2_cap();
  if (p == "motor")          motor();
  if (p == "coupler")        coupler();
  if (p == "grub_screw")     grub_screw();
  if (p == "coupler_nut")    coupler_nut();
  if (p == "attach")         attach();
  if (p == "hub_screws")     hub_screws();
  if (p == "fs_cap")         fs_cap();
  if (p == "flexspline")     flexspline();
  if (p == "wave_gen")       wave_gen();
  if (p == "circular_spline") circular_spline();
  for (b = BEARINGS, r = RACES) if (p == str(b[0], "_", r)) color("#dcdcdc") bearing_race(b[1], r);
  if (p == "directors")      directors();
  if (p == "caps")           caps();
  if (p == "bearings_mr128") bearings_mr128();
  if (p == "idler_plug")     idler_plug();
  for (b = IDLER_BEARINGS) if (p == b[0]) idler_bearing(b[1]);
  for (b = IDLER_BEARINGS, r = RACES) if (p == str(b[0], "_", r)) color("#dcdcdc") mr85_race(b[1], r);
  if (p == "idler_spacer_lower") idler_spacer(0);
  if (p == "idler_spacer_upper") idler_spacer(1);
  if (p == "pulley")         pulley();
  if (p == "l2_tube")        l2_tube();
  if (p == "spacer_tube")    spacer_tube();
  if (p == "l2_collar")      l2_collar();
  if (p == "spacer_collar")  spacer_collar();
  if (p == "collar_fasteners") collar_fasteners();
  if (p == "reader")         reader();
  if (p == "reader_screws")  reader_screws();
  if (p == "reader_nuts")    reader_nuts();
  if (p == "keys")           keys();
}

// For ../robot_assembly.scad, which sees this file's modules and functions but not its variables.
function armbody_parts() = PARTS;
function armbody_cap_face_z() = BRG_SEAT[0];   // the L1 6810's lower face, flush with the J2 cap's top face
// The J2 cap's own frame in this one: turned over, its top face up at CAP_Z.
function armbody_cap_m() = [[1, 0, 0, 0], [0, -1, 0, 0], [0, 0, -1, CAP_Z], [0, 0, 0, 1]];
// J2's drive from the cap to the flexspline's hub, which bolts to the Main Pivot's J2 end and so turns with
// J1, not with this body. ../robot_assembly.scad carries these by the pivot's cap rather than by this frame,
// which leaves their turn about J2 free.
function armbody_cap_parts() = ["j2_cap", "motor", "coupler", "grub_screw", "coupler_nut", "attach", "hub_screws",
                                "fs_cap", "flexspline", "wave_gen"];
// The belt directors' columns, for ../robot_assembly.scad's belts: each column's axis (x, y) and the radius
// the belt bears on, A, B and C their shanks (belt_director.scad's S1) and D its 26T idler's pitch circle.
function armbody_directors() = [[COL_A, belt_director_r()], [COL_B, belt_director_r()], [COL_C, belt_director_r()],
                                [COL_D, gt2_pitch_r(idler_teeth())]];
module armbody_draw(p) draw(p);
// The L2 tube, len long, in its socket: ../robot_assembly.scad draws the whole span with the section
// this file's stub has.
module armbody_l2_tube(len) l2_tube(len);

for (p = PARTS) if (part == "all" || part == p) draw(p);
for (p = concat(RACE_PARTS, PROBES)) if (part == p) draw(p);
