// 700-Differential shared parameters — the single source of truth for the
// parametric differential model set (DC-2, specs/009-Design-Completion.md).
//
// Every part file includes this file. Two parameter sets are selectable:
//   config = "revised"  — the DC-2 authored configuration meeting the
//                         interface in specs/004 § Differential interface: it
//                         fits the HDI-940 cover envelope and drills the Split
//                         Gear's brad holes on one axis.
//   config = "previous" — faithful recreation of the previous version's
//                         differential; renders match the reference STLs.
// No configuration here reaches the firmware file's L4 = 59.50 mm, and none is
// meant to: L4 is specified at 39.50 mm in specs/003 § Link lengths, and no
// part here is driven to either figure.
//
// "revised" is the default, and is the setting to keep: it is the model set
// that is worked on and printed (specs/004 § Wrist and differential), so a
// file opened or rendered without a -D sees the new models. "previous" is
// selected with -D config="previous" when the reference meshes are wanted;
// render.rs --verify names the configuration on every render, so its gates do not
// depend on this default.
//
// Dimensions are stated once here; part files and specs reference them.

include <BOSL2/std.scad>
include <../gt2_pulley.scad>
include <../joints.scad>     // the fastener library; it includes print_fit.scad
include <../l3_clamp.scad>   // the L3 clamp, Body A's end of the tube

/* [Configuration] */
// Parameter set: revised (004 interface, the default) or previous (matches reference STLs)
config = "revised"; // [revised, previous]

/* [Hidden] */
$fn = 128;
epsilon = 0.01;

// The gap drawn between two surfaces that are designed to meet exactly, in mm.
//
// Where a part touches another over a whole surface — a bearing in a seat bored
// to its own diameter, two halves bolted face to face — drawing both at nominal
// makes those surfaces coincident: the solids touch everywhere and
// interpenetrate nowhere. CGAL cannot union a tangency. What it returns is a
// solid that is not a 2-manifold, and such a solid still exports, so the
// failure need not be immediate or loud: a composition holding one either warns
// that the object may not be a valid 2-manifold, or stops outright at "CGAL
// ERROR: assertion violation!" in applyUnion3D, which names no file. Drawing
// one of the two surfaces this far clear of the other leaves the solids
// separate and the union simple.
//
// This is a drawing allowance, not a design clearance. It says nothing about
// how the parts fit, and no seat, bore or part dimension derives from it. The
// size is chosen from both ends: it is a thousand times OpenSCAD's own 1e-6 mm
// vertex grid, so an importer cannot merge the two surfaces back together, and
// it is two orders below the 0.15 mm the parts are measured to, so nothing the
// harness gates on can see it.
DRAW_JOINT = 0.001;

// The print-fit clearances every part draws, per side (../print_fit.scad):
// zero in "previous", which is the reference meshes, and the classes'
// values in "revised". PRESS is for a bought mate (bearings, the CF rod,
// tube and strakes), SLIP for a printed mate and fastener clearances, and
// RUN for a gap between parts that turn past each other without touching.
// Each part's header says which of its features take which.
SLIP  = fit_clearances(config)[0];
PRESS = fit_clearances(config)[1];
RUN   = fit_clearances(config)[2];

// ---------------------------------------------------------------------------
// Off-the-shelf interfaces (007.1 parts catalog: [ID, OD, width] in mm).
// Parts reference these rather than restating a diameter, so re-specifying a
// bearing propagates to every seat that takes it. A few entries are recorded
// for reference and consumed by no geometry; each says so.
// ---------------------------------------------------------------------------
BRG_6705  = [25, 32, 4];    // #620-004, Diff Body A
BRG_6703  = [17, 23, 4];    // #620-003, 5 seats in the differential's own parts
                            //   and a 6th that 008.6 step 2 puts in #420-001
BRG_MR128 = [8, 12, 3.5];   // #620-002, 4 seats: shaft ends, and one per Split
                            //   Gear half. Both counts corrected under DC-11(e)
THRUST_AXK0819 = [8, 19, 2];   // #710-006 needle thrust; 2x AS0819 races 8x19x1

// The bore of a shoulder that bears on a bearing's OUTER race: halfway across
// the bearing's section. A shoulder bored any smaller also bears on the inner
// race and brakes the bearing it locates. In "revised" every such shoulder is
// bored to this; "previous" keeps the reference's own bores. Body A's Ø20
// waist under its 6703 was already bored to it.
// A shoulder at that bore must also stand the running clearance off the inner
// ring, which turns past it: an MR128's section is too narrow for both at
// halfway, so its shoulders are bored to the clearance instead.
function shoulder_bore(spec) =
    max((spec[0] + spec[1]) / 2, inner_ring_od(spec) + 2 * RUN);

// The diameter of a shoulder that bears on a bearing's INNER race alone:
// halfway across the inner ring, so its edge stands clear of the shield, which
// turns with the outer race. In "revised" every such shoulder is turned to
// this; "previous" keeps the reference's own diameters.
function inner_shoulder_d(spec) = (spec[0] + inner_ring_od(spec)) / 2;

// Where a bearing's rings end, for the faces that have to clear them. Each ring
// takes BRG_RING of the bearing's section and the shield the middle between
// them, as 300-Pivot's 6810 stand-ins have it; the catalogue's own ring
// diameters are not recorded in this project. diff_hardware.scad draws the
// clash check's stand-in races to these, and a running face that turns past a
// ring stands RUN off it.
BRG_RING = 0.3;
function inner_ring_od(spec) = spec[0] + BRG_RING * (spec[1] - spec[0]);
function outer_ring_id(spec) = spec[1] - BRG_RING * (spec[1] - spec[0]);

L3_TUBE_OD  = L3C_TUBE[1];  // C-505 L3 tube's outside dimension (../l3_clamp.scad)
L3_TUBE_ID  = L3C_TUBE[0];  // C-505 L3 tube's inside dimension, over Body A's
                            //   20 x 20 arm spigot
CF_ROD_D    = 8;            // #720-006 CF rod OD
CF_ROD_ID   = 6;            // #720-006 CF rod bore; the tool conductors' path
// The rod's cut length. Its end is flush with the Diff Gear Axle's back face, in
// "revised" as in "previous": the Diff Cover's wire gallery is over it (730-004),
// and the axle's pin holes stand ROD_PIN_AXLE_Z from its end (user, 2026-11-09).
// The pulley end is where the length tells: the End Pulley stands
// PULLEY_FROM_TIP off the rod's tip, so the cut sets its band's height on J4.
// "previous" is cut to the reference 96, which 008.6 set rather than geometry;
// "revised" to ROD_CUT_REVISED, which puts the band on the Internal Inner
// Pulley's (#421-002), at the other end of its C-301 (specs/009 DC-12;
// ../robot_assembly.scad echoes what is left between the two).
ROD_END_L   = 0;
ROD_CUT_REVISED = 91;
CF_ROD_LEN  = (config == "previous" ? 96 : ROD_CUT_REVISED) + ROD_END_L;
// PULLEY_FROM_TIP is stated with the pulleys' rim (THE END PULLEY'S STATION, below).
// ROD PINS ("revised", 004.1 rows 26, 27). The End Pulley and the Diff Gear
// Axle each hold the rod with M3 dog-point set screws (ISO 4028) whose dogs
// sit in holes drilled through the rod's wall: 3 in the pulley, 4 in the axle.
// A screw cannot be fed in through its part, so it is threaded into its nut
// on the bench and the pair slides into joints.scad's screw_nut_slot(), open
// to the part's face. The dog is no longer than the rod's 1 mm wall, so the
// Ø6 conductor path stays open. Both parts' holes are round, so the pins fix
// each part on the rod along it as well as in torque: the axle at ROD_END_L
// from its end, where 008.6 glued it, and the pulley PULLEY_FROM_TIP from the
// other, its belt where 008.6 glued it. The axle's boss on the front MR128
// stops the rod moving toward C. Nothing holds it from moving away, as nothing did in
// "previous": the axle's back face meets the floor of the Diff Cover's wire
// gallery first, which stands RUN over it (730-004). The pins' strength against the stall torque is a
// DC-22 bench check (009 § Fastened joints).
ROD_PIN_SIZE   = "M3";
ROD_PIN_L      = 4;            // M3 x 4, dog 1.0 long
ROD_PIN_HOLE_D = fit_bore(fastener_set_point_d(ROD_PIN_SIZE, "dog"), PRESS);   // drilled through the wall
assert(config == "previous" || fastener_set_dog_z(ROD_PIN_SIZE) <= (CF_ROD_D - CF_ROD_ID) / 2,
       "the rod pin's dog reaches into the rod's bore");
// The pins' stations, each in its part's own frame: the height above the
// face the traps open on, and the angles. The pulley's stands midway between
// its two bounds on the rim's height: its nut's corner (screw_nut_slot_top())
// inside the bottom face, and the trap's closed end JOINT_MIN_WALL under the
// top face (720-003's pin_top_wall()). The axle's sit in the gaps between
// its teeth, which lie half a pitch off the tooth on its +x (720-002).
ROD_PIN_PULLEY_Z   = 3.5;
ROD_PIN_PULLEY_ANG = [60, 180, 300];
ROD_PIN_AXLE_Z     = 4.5;
ROD_PIN_AXLE_ANG   = [for (k = [0 : 3]) 9 + 90 * k];
// The holes' centres along the rod, from the end each part sits on: what the
// rod drill jig (950-Tooling) drills to.
function rod_pin_from_pulley_end() = PULLEY_FROM_TIP + ROD_PIN_PULLEY_Z;
function rod_pin_from_axle_end()   = ROD_END_L + ROD_PIN_AXLE_Z;
// The pin's trap cut into a part, its screw on +X at z = 0, from the bore's
// face at r_bore to the face slot_len along dir (screw_nut_slot()'s frame).
module rod_pin_trap(r_bore, slot_len, dir)
    translate([r_bore, 0, 0]) screw_nut_slot(ROD_PIN_SIZE, ROD_PIN_L, slot_len, dir);
// The pin screw and its nut, tightened, in the same frame: the dog through the
// rod's wall, its shoulder on the rod's outside, and the nut on its trap's
// outer face.
function rod_pin_drive_r() = CF_ROD_D / 2 + ROD_PIN_L - fastener_set_dog_z(ROD_PIN_SIZE);
module rod_pin_hardware(r_bore) {
    translate([rod_pin_drive_r(), 0, 0]) yrot(90) set_screw(ROD_PIN_SIZE, ROD_PIN_L, "dog");
    translate([r_bore + screw_nut_slot_nut_x(ROD_PIN_SIZE), 0, 0]) yrot(-90) nut(ROD_PIN_SIZE, ribbed = true);
}
// A pin's round hole in the rod, along +X at z = 0.
module rod_pin_hole() yrot(90) cyl(d = ROD_PIN_HOLE_D, h = CF_ROD_D, anchor = BOTTOM);
STRAKE_25   = [25, 5.588, 2.337];   // #710-005, 3x: length, and C-502's
                                //   .220 x .092 in strip section. The slots
                                //   are in the Split Gear TOP (710-001 sizes
                                //   them from this). 008.6 step 11 named the
                                //   Bottom, which carries no slot - DC-11(e)
// #720-005 (5x 60 x 4.4 x 1.5) was listed in 007.6. No assembly step places
// it, no part here carries a slot that would take it, and the build record
// does not call for it, so the row is withdrawn - DC-11(e). The constant is
// gone with it; nothing in this model set referred to it.
BRAD_D      = 1.8;          // #680-001 1" #19 finishing nail (locking dowel)

// Where the Split Gear's brad holes are drilled, on the halves' shared z. The
// two halves are locked to each other by driving brads through four radial
// holes (008.6 steps 7-9), which only works if both are drilled on ONE line —
// so the axis belongs to neither part and is stated here.
//
// The references disagree about that line by 0.500 mm, on a Ø1.5 hole. On
// 710-002 a meridional section cuts the hole at 0 degrees and reads a notch
// spanning z 12.002..13.498, an axis at 12.750; on 710-001 the chords through
// the cage band fit a Ø1.497 hole on an axis at 12.250. Nothing in the
// assembly can absorb it: the halves meet face to face on 710-001's Ø23 seat
// floor and again on the gear's parting cone, so their relative position is
// fixed twice over. As referenced there is no straight line through both.
//
// "revised" drills both at 12.750. "previous" keeps each part's own reference
// value, because the DC-2 comparison measures the reference and would report a
// deliberate move as a miss. 12.750 is the height kept because it is the one
// both parts have material for: it leaves a full millimetre of 710-002's Ø27
// wall below the hole (that wall starts at z 11.000, so 12.250 would leave
// 0.500 mm), while 710-001's cage tube spans z 9.990..16.010 and takes either.
// It is also the blind, glued half — the half whose hole actually holds the
// brad — so it is the half whose position should not be the one that moves.
BRAD_Z      = 12.750;
BRAD_Z_TOP  = config == "previous" ? 12.250 : BRAD_Z;

// SPLIT LOCK AND BACKLASH WEDGE ("revised", 004.1 row 22). No brads: the
// halves are clocked, locked and turned apart by four radial M3 x 5 cone-point
// set screws on the brads' four quadrants. Each runs in from the Top's Ø35 cage
// band, through a thin M3 nut trapped on the Top's Ø28 bore face, and its 90
// deg point bears in a 90 deg conical seat in the Bottom's Ø27 wall. Each seat's
// axis stands SPLIT_LOCK_E off its screw's, all four the same way (+theta
// about the split's +z), so the cone meets the seat's near flank along one
// generatrix. Driving a screw in moves its seat toward the screw's axis, a
// millimetre for a millimetre: the Bottom turns -theta and the Top +theta
// (seen from the tool side, the Bottom counter-clockwise), 0.50 per turn at
// the seat, until the halves' teeth close on both side gears' flanks. Both
// side gears mesh the split gear across both halves, so one spread takes up
// both meshes' backlash. The cones stop the halves closing again; the teeth
// stop them spreading further. At SPLIT_LOCK_E the cones are concentric, a
// hard stop at 1.55 deg, 0.48 of backlash at the mesh's pitch radius.
//
// The drawn halves are in phase, as printed: the screws are drawn at first
// contact, the point's apex SPLIT_LOCK_E outside the seat's.
//
// Load: driving one way, only the Bottom's flanks carry, and the whole torque
// crosses the four cones in their closing direction (up to about 12 N m at
// input stall, 240 N a cone). The cones' bedded bearing, about 1.4 mm2 each,
// keeps under 40 MPa only up to about 3 N m: above that the seats bed in and
// the screws are re-snugged (DC-22, the wedge bench check). The thrust preload
// holds the halves together along the axis (Diff Keeper -> thrust stack -> Top
// -> parting cone -> Bottom -> column 6703).
//
// The seats sit where the brads' holes were raised to: the seat's Ø3.3 mouth
// keeps a wall's width to the Ø27 wall's foot at z 11.000, below which the
// flank falls away.
SPLIT_LOCK_SIZE  = "M3";
SPLIT_LOCK_ANG   = [0, 90, 180, 270];
SPLIT_LOCK_SEAT_D = fastener_clear_d(SPLIT_LOCK_SIZE);   // the seat's mouth on the Ø27 wall, Ø3.3
SPLIT_LOCK_Z     = 11.000 + JOINT_MIN_WALL + SPLIT_LOCK_SEAT_D / 2;   // 13.65
SPLIT_LOCK_SCREW = 5;          // M3 x 5 set screw, ISO 4027 cone point (nylon patch, else Loctite 222)
SPLIT_LOCK_E     = 0.35;       // each seat's axis off its screw's, +theta
SPLIT_LOCK_BORE  = 14.000;     // the Top's Ø28 bore face, where the nut's trap opens
SPLIT_LOCK_CAGE  = 17.500;     // the Top's Ø35 cage band, where the screw enters
SPLIT_LOCK_FACE_R = 13.500;    // the Bottom's Ø27 wall, where the seat opens
SPLIT_LOCK_APEX_R = SPLIT_LOCK_FACE_R - cone_wedge_seat_depth(SPLIT_LOCK_SEAT_D);   // the seat's apex, r 11.85
// The point's face at first contact: the 90 deg cone's apex SPLIT_LOCK_E outside the seat's, less
// the point's own flat.
SPLIT_LOCK_TIP_R = SPLIT_LOCK_APEX_R + SPLIT_LOCK_E + fastener_set_point_d(SPLIT_LOCK_SIZE, "cone") / 2;
SPLIT_LOCK_NUT_R = SPLIT_LOCK_BORE + nut_trap_depth(SPLIT_LOCK_SIZE, true);   // the trap's outer face
assert(config == "previous" || SPLIT_LOCK_CAGE - SPLIT_LOCK_NUT_R >= JOINT_MIN_WALL,
       str("the split lock's nut leaves ", SPLIT_LOCK_CAGE - SPLIT_LOCK_NUT_R, " to the cage band"));
// The screw's drive end, inside the band from first contact to the full spread.
function split_lock_screw_end() = SPLIT_LOCK_TIP_R + SPLIT_LOCK_SCREW;
assert(config == "previous" || split_lock_screw_end() < SPLIT_LOCK_CAGE,
       str("the split lock's screw stands ", split_lock_screw_end() - SPLIT_LOCK_CAGE, " out of the cage band"));
module at_split_locks() for (a = SPLIT_LOCK_ANG) zrot(a) up(SPLIT_LOCK_Z) children();
// The Bottom's seats (710-002), in its frame: joints.scad's seat frame is the screw's line on +X, so
// each opens on the Ø27 wall; cone_wedge_seat asserts that the point lands in its seat.
module split_lock_seats() at_split_locks() translate([SPLIT_LOCK_FACE_R, 0, 0])
    cone_wedge_seat(SPLIT_LOCK_SIZE, SPLIT_LOCK_SEAT_D, SPLIT_LOCK_E);
module split_lock_hardware() at_split_locks() {
    // the nut in its trap's own frame (710-001), so its rib notches meet the ribs, seated on the outer face
    translate([SPLIT_LOCK_BORE, 0, 0]) rotate([0, -90, 0]) rotate(30) down(SPLIT_LOCK_NUT_R - SPLIT_LOCK_BORE)
        nut(SPLIT_LOCK_SIZE, ribbed = true, thin = true);
    translate([split_lock_screw_end(), 0, 0]) rotate([0, 90, 0]) set_screw(SPLIT_LOCK_SIZE, SPLIT_LOCK_SCREW, point = "cone");
}

// CODE DISK ("revised", 004.1 row 24). #710-004 is placed plate-first against
// the Split Gear Top's collar, its hub toward the tool, and the three strake
// pinch screws (710-001) run on through tap pilots in its three tabs, which
// clock it and hold it along the axis. The plate stands at split z 5.5..6.5
// (A x 33.077..34.077), 1.5 toward the gear from the plane it had (z 4..5),
// to make room toward the tool for the clamshell cover's J5 reader (user, R1).
// The collar's face, the hub's end at z 7 as measured, comes down to 6.5. The strakes' angles and
// the pinch's height are therefore the disk's too, so both live here.
CODE_DISK_FACE = config == "previous" ? 7.000 : 6.500;   // the Top's collar face, split z
TOP_BODY_D     = 37.000;   // the Top's body below the collar, which the disk's bore rides on
STRAKE_ANG     = [90, 210, 330];   // the Top's strake slots, and the disk's tabs
PINCH_Z        = 3.000;    // the strake pinch's screw axis, split z (710-001's STRAKE PINCH)
SPLIT_BASE_Z   = -1.000;   // the Top's base face, split z: the Diff Keeper's stack and the Tool Interface stand on it

// ---------------------------------------------------------------------------
// Gear teeth (measured from the reference STLs — see 004 amendment)
// All three bevels are 20T and mesh 1:1:1 at 90 deg. The GT2 inputs are 40T
// in "previous" and 80T in "revised" (DC-12).
// ---------------------------------------------------------------------------
BEVEL_TEETH   = 20;
BEVEL_OD      = 44.055;     // outside diameter of the side bevels (the
                            // DC-11(f) check datum on Split Gear Top)
// Module for straight bevel, 90 deg shafts, 20:20 -> 45 deg pitch cones:
// OD = m * (teeth + 2*cos(45)) => m = OD / 21.414
BEVEL_MOD     = BEVEL_OD / (BEVEL_TEETH + 2*cos(45));
// The tooth form itself is gt2_pulley.scad's, shared with the elbow pulleys.
//
// The Diff Gear Shaft's band. In "previous" it is 40T, the shaft's own pulley.
// In "revised" it is a hex key that drives #720-004, the 80T pulley keyed over
// it and held there by a set screw (SHAFT LOCK, below), because an 80T pulley
// cannot be turned on the shaft itself: the shaft enters Body A through the
// 6705's Ø25 bore, and the pulley has to be in the chamber before it does
// (specs/008 § 008.6).
//
// PULLEY_TEETH is the count the belt meets: 40 in "previous", which is what
// both references measure and what the dist gates in render.rs --verify compare
// against, and 80 in "revised", the 40T -> 80T stage-2 of the 13.5:1 train
// (specs/004 § Wrist and differential). A measured 40T keeps its measured
// tip; any other count takes the GT2 standard's.
BAND_TEETH    = 40;         // Diff Gear Shaft band, "previous"
BAND_TIP_D    = 24.97;      // its tooth tip diameter (measured)
BAND_Z        = [34.04, 42.04];   // the band's span on the shaft, in 720-001's
                                  //   frame, both configs; #720-004 sits on
                                  //   it, SLIP along (SHAFT LOCK, below)
PULLEY_TEETH  = config == "previous" ? 40 : 80;   // Diff End Pulley, #720-004
PULLEY_TIP_D  = PULLEY_TEETH == BAND_TEETH ? BAND_TIP_D
                                           : gt2_tip_d(PULLEY_TEETH);
PULLEY_ROOT_D = gt2_root_d(PULLEY_TIP_D);

// Cross-check the measured tip diameter against the GT2 standard. Agreement
// is what confirms these are 40T GT2 pulleys rather than some other belt.
assert(abs(BAND_TIP_D - gt2_tip_d(BAND_TEETH)) < 0.05,
       "measured pulley tip diameter disagrees with the 40T GT2 standard");

// The Diff Gear Shaft's band section, as measured.
module band_teeth_2d() { gt2_teeth_2d(BAND_TEETH, BAND_TIP_D); }

// SHAFT LOCK ("revised", 004.1 row 25). The band is a hex key, BAND_KEY_AF
// across its flats, its corners rounded BAND_KEY_R. #720-004's bore is the
// hex grown by the slip clearance, so the pulley goes on at any of six angles,
// and the hex carries the torque, up to 6.2 N m at stall. Across its corners
// it stays inside the shaft's 6705 section, which it follows through the
// 6705's bore.
//
// The pulley is held along the key by three M2 x 10 cone-point set screws
// (ISO 4027), 120 deg apart from SHAFT_LOCK_ANG, each square to a flat. Each
// passes through an opening in the 80T teeth and an M2 nut trapped in the
// pulley, and its point seats in a 90 deg cone dimple in the flat. Every flat
// carries one, so the screws meet dimples at whichever of the six angles the
// pulley went on. The first screw's opening is on one of the 80T grooves (they
// lie on 360/80 k); 120 deg is not a whole number of teeth, so the other two
// fall a third of a pitch either side of one. The cones carry the pulley's
// axial load as a shape, not by friction; the screws carry no torque.
//
// The dimples stand SLIP off mid-band, toward Body A's lower plate. The cone
// alone then sets where the pulley sits: its span, SHAFT_RING_Z, stands SLIP
// off the journal face its bore would otherwise butt.
BAND_KEY_AF      = 21.5;
BAND_KEY_R       = 1.0;
SHAFT_LOCK_SIZE  = "M2";
SHAFT_LOCK_SCREW = 10;                       // M2 x 10 cone point, ISO 4027
SHAFT_LOCK_ANG   = 0;                        // a flat's middle, and an 80T groove
SHAFT_LOCK_FLATS = [for (k = [0 : 5]) SHAFT_LOCK_ANG + 60 * k];
SHAFT_LOCK_ANGS  = [for (k = [0 : 2]) SHAFT_LOCK_ANG + 120 * k];   // the three screws
SHAFT_LOCK_Z     = (BAND_Z[0] + BAND_Z[1]) / 2 + SLIP;
SHAFT_RING_Z     = BAND_Z + [SLIP, SLIP];    // #720-004's span, in 720-001's frame
assert(abs(SHAFT_LOCK_ANG / (360 / PULLEY_TEETH) - round(SHAFT_LOCK_ANG / (360 / PULLEY_TEETH))) < 1e-9,
       "the first lock screw does not stand on one of #720-004's grooves");
// The hex's corners, rounded, against the 6705's bore it passes.
function band_key_corner_r() = (BAND_KEY_AF / sqrt(3) - BAND_KEY_R / cos(30)) + BAND_KEY_R;
assert(config == "previous" || 2 * band_key_corner_r() <= fit_pin(BRG_6705[0], PRESS),
       str("the hex key, Ø", 2 * band_key_corner_r(), " across its corners, does not pass the 6705"));
// The dimple (joints.scad's set_screw_dimple()): no counterbore, a 90 deg
// cone from the flat to a point in the solid below it.
SHAFT_LOCK_CLEAR_DEPTH = 0;
SHAFT_LOCK_CONE        = fastener_clear_d(SHAFT_LOCK_SIZE) / 2;
function shaft_lock_dimple_floor_r() =
    BAND_KEY_AF / 2 - set_screw_dimple_depth(SHAFT_LOCK_CLEAR_DEPTH, SHAFT_LOCK_CONE);
// Where the seated screw's point lies: its 90 deg cone meets the dimple's
// cone where the two diameters agree.
function shaft_lock_tip_r() = BAND_KEY_AF / 2
    - (fastener_clear_d(SHAFT_LOCK_SIZE) - fastener_set_point_d(SHAFT_LOCK_SIZE, "cone")) / 2;

// The hex key, its flats' middles on SHAFT_LOCK_FLATS.
module band_key_2d()
    offset(r = BAND_KEY_R) offset(delta = -BAND_KEY_R) rotate(30) circle(r = BAND_KEY_AF / sqrt(3), $fn = 6);

// The band's section: the measured 40T pulley, or the hex key.
module band_section_2d() {
    if (config == "previous") band_teeth_2d();
    else band_key_2d();
}

// The input pulleys' tooth section, 720-003 and 720-004.
module pulley_teeth_2d() { gt2_teeth_2d(PULLEY_TEETH, PULLEY_TIP_D); }

// THE INPUT PULLEYS' RIM ("revised", DC-12). #720-003 and #720-004 carry the
// same 6 mm GT2 belt (C-301), so both draw this one rim and are the same along
// Z: a flange, the tooth band, a flange. Its height is #720-004's span on the
// shaft's band, and each part cuts its own bore through it.
PULLEY_FLANGE_H    = 0.75;     // each flange; leaves a 6.5 mm belt band
PULLEY_FLANGE_OVER = 0.5;      // the flanges' radius over the tooth tip
PULLEY_FLANGE_R    = PULLEY_TIP_D / 2 + PULLEY_FLANGE_OVER;
PULLEY_RIM_H       = SHAFT_RING_Z[1] - SHAFT_RING_Z[0];   // 8.0, each part's whole height
// The belt band, from the rim's bottom face.
function pulley_band_z() = [PULLEY_FLANGE_H, PULLEY_RIM_H - PULLEY_FLANGE_H];
// The rim, solid to the axis, its bottom face on z = 0.
module pulley_rim() {
    cyl(r = PULLEY_FLANGE_R, h = PULLEY_FLANGE_H, anchor = BOTTOM);
    up(PULLEY_FLANGE_H - epsilon)
        linear_extrude(PULLEY_RIM_H - 2 * PULLEY_FLANGE_H + 2 * epsilon)
            pulley_teeth_2d();
    up(PULLEY_RIM_H - PULLEY_FLANGE_H) cyl(r = PULLEY_FLANGE_R, h = PULLEY_FLANGE_H, anchor = BOTTOM);
}

// THE END PULLEY'S STATION: its bottom face from the rod's tip. "previous"
// stands it 6.0 up the rod, where 008.6 step 16 glues it, and the middle of its
// belt band (720-003's BELT_Z) then lies PULLEY_BELT_FROM_TIP up. "revised"
// keeps the belt on that line, which ROD_CUT_REVISED sets on the Internal Inner
// Pulley's, and centres the rim on it, so the bottom face stands half the rim's
// height below it. 720-003 asserts the line in both configurations.
PULLEY_BELT_FROM_TIP = 12.000;
PULLEY_FROM_TIP = config == "previous" ? 6.000 : PULLEY_BELT_FROM_TIP - PULLEY_RIM_H / 2;   // 8.0 in "revised"

// ---------------------------------------------------------------------------
// Diff Body B's two axes, in Body B's own frame. The J4 tunnel runs along X at
// (y, z) = (-21, 21) and the column along Z at (x, y) = (21, -21); they cross
// at the differential centre. 730-002 builds every revolve about them and
// diff_assembly.scad places the part by putting that crossing on the J4/J5
// intersection, so the pair is stated once here rather than in either file --
// `use` imports no variables, so the assembly cannot read them from 730-002.
// ---------------------------------------------------------------------------
BODY_B_J4_YZ  = [-21.0, 21.0];
BODY_B_COL_XY = [ 21.0, -21.0];

// Two of Diff Body B's bearing seats, in Body B's frame, stated here because
// the parts on the other side of each bearing have to reach its far face:
//   BODY_B_REAR_SEAT  the +X tunnel 6703's step, x. Its far face is where
//                     720-001's Ø19 shoulder bears on the inner race.
//   BODY_B_COL_SEAT   the column 6703, from the top of the journal's R2, z. Its
//                     far face is where 710-002's crown-bore shoulder bears on
//                     the outer race.
BODY_B_REAR_SEAT = 28.200;
BODY_B_COL_SEAT  = 36.000;
// And the -X tunnel 6703's outer face, x, as measured: "revised" moves that
// seat, and with it this face, by 720-001's front_drop(). Its face is where
// #720-008 bears on the inner race.
BODY_B_FRONT_SEAT = 9.800;

// SHAFT CAP ("revised", 004.1 row 28a). Body B hangs from Body A along J4, and
// the front 6703's inner race is the only thing on the Diff Gear Shaft that
// faces that way: as measured, Body B's weight and the tool's pull came off a
// press. #720-008 screws onto a thread on the shaft's front end and bears on
// that inner race, which closes the loop through Body B's two seat steps, the
// rear 6703 and the shaft's Ø19 shoulder. The male's major diameter stands
// SLIP under the journal's, so the shaft still goes through both 6703s; the
// pitch is the finest standard one whose depth (0.3 x pitch) engages 0.2 past
// FIT_THREAD (joints.scad's thread_fit: 1.33 at least). Right hand: the cap
// turns with the inner race it bears on, so no drag reaches it, and it is
// locked by being snugged against that race.
SHAFT_CAP_THREAD = [fit_pin(BRG_6703[0], PRESS) - 2 * SLIP, 1.5];   // [major d, pitch]
// Its outside, the running clearance inside Body B's Ø23 front seat.
SHAFT_CAP_OD = fit_bore(BRG_6703[1], PRESS) - 2 * RUN;

// Body B's Ø8 conductor bore below its tube, on J5: the tool wires' way from
// the Diff Cover's W1 (#730-004) down through Body B.
BODY_B_WIRE_R = 4.000;

// DIFF COVER SCREWS ("revised", 004.1 row 28c). Each half of the Diff Cover
// (#730-004) is held to Diff Body B by two radial M2 socket-head screws, driven
// in from outside the cover through the skin of its stem, into M2 nuts in Body
// B's barrel wall. FRAME: the cover's (730-004, diff_assembly's in_cover()): +Z
// up J4, +X along J5, angles about J4 from +X toward +Y. Half B takes the two
// below 180 deg, half A the two above.
//
// The nuts stand at the height of Body B's bevel relief, the Ø22 groove inside
// the barrel that the tool wires run round (008.6 step 14), level with the
// column and the Ø8 wire hole (user, 2026-11-09). Each half's two nuts go in
// through one window in the relief's wall, at COVER_NUT_ENTRY, before the Diff
// Gear Shaft does: a nut is set in the window, its axis radial and its flats
// up and down, pushed out into the wall, and slid round to its seat, one each
// way, past a pair of crush ribs. At the seat the wall's skin stands behind the
// whole nut, so the screw cannot push it back into the bore, and the screw's
// hole is blind: it runs from the barrel's outside to the nut and no further.
// The window's half-widths and a gap stand between it and each seat.
//
// Each head seats COVER_SCREW_SINK down in the stem's skin, which is flush, with
// no boss, so the head stands proud of it (user, 2026-11-10). The socket head
// takes the 1.5 mm hex key the build's other M2 screws take (user, 2026-11-09).
// The screw's point stops inside the nut, so it never bears on the skin behind
// it; to take the sunk head, the screw is 4 long and the nut's pocket stands
// COVER_NUT_OUT off the relief's skin.
COVER_WALL       = 1.6;    // the Diff Cover's skin (#730-004), its stem's here
COVER_SCREW_SIZE = "M2";
COVER_SCREW_HEAD = "socket";
COVER_SCREW_L    = 4;
COVER_SCREW_SINK = 0.5;
COVER_SCREW_Z    = 0;
assert(COVER_WALL - COVER_SCREW_SINK >= JOINT_MIN_WALL, "a cover screw's seat leaves too thin a skin under its head");
// The barrel wall the nuts stand in: the bevel relief's bore to the barrel's outside.
COVER_NUT_WALL   = [11.000, 15.500];
// The nut's pocket, radially: the skin's inside, then the nut and its slip.
COVER_NUT_OUT    = 0.5;
COVER_NUT_R      = [COVER_NUT_WALL[0] + JOINT_MIN_WALL + COVER_NUT_OUT,
                    COVER_NUT_WALL[0] + JOINT_MIN_WALL + COVER_NUT_OUT + nut_trap_depth(COVER_SCREW_SIZE)];
COVER_NUT_ENTRY  = [113, 247];
// The pocket's width round the barrel (the nut's corners, at slip) and height along J4 (its
// flats), and the angle each nut slides from the window to its seat.
function cover_nut_wide() = 2 * joint_hex_r(nut_trap_af(COVER_SCREW_SIZE));
function cover_nut_high() = nut_trap_af(COVER_SCREW_SIZE);
function cover_nut_slide() = (cover_nut_wide() + 0.5) / COVER_NUT_R[0] * 180 / PI;
COVER_SCREW_ANG  = [for (e = COVER_NUT_ENTRY, s = [-1, 1]) e + s * cover_nut_slide()];
// Where the head seats (in the stem's skin, SLIP off the barrel) and where the screw's point is.
function cover_screw_face_r() = COVER_NUT_WALL[1] + SLIP + COVER_WALL - COVER_SCREW_SINK;
function cover_screw_tip_r() = cover_screw_face_r() - COVER_SCREW_L;
assert(cover_screw_tip_r() >= COVER_NUT_R[0] + SLIP, "a cover screw's point reaches the skin behind its nut");
assert(COVER_NUT_R[1] - cover_screw_tip_r() >= 0.8 * fastener_nut_h(COVER_SCREW_SIZE),
       "a cover screw engages too little of its nut");
assert(COVER_NUT_WALL[1] - COVER_NUT_R[1] - (sqrt(COVER_NUT_R[1] ^ 2 + cover_nut_wide() ^ 2 / 4) - COVER_NUT_R[1]) >= JOINT_MIN_WALL,
       "a cover nut's pocket leaves too thin a wall to the barrel's outside");
module at_cover_screws() for (a = COVER_SCREW_ANG) rotate(a) translate([0, 0, COVER_SCREW_Z]) children();
// Which way round the barrel each screw's window is: +1 toward higher angles.
function cover_window_side(a) = [for (e = COVER_NUT_ENTRY) if (abs(a - e) < 90) e > a ? 1 : -1][0];
// The pocket at a seat along +X, as a box: the nut's corners round the barrel, its flats along J4.
module cover_nut_box(r0, r1) translate([r0, -cover_nut_wide() / 2, -cover_nut_high() / 2])
    cube([r1 - r0, cover_nut_wide(), cover_nut_high()]);
// Body B's cuts, in the cover's frame, per screw: its blind hole from the barrel's outside to
// the pocket; the pocket, swept from the window to the seat, less the crush ribs on its flats
// just past the seated nut's corner toward the window (joints.scad's side-slot ribs); and the
// window, through the skin from the relief's bore.
module cover_nut_cuts_at(a) let(w = cover_window_side(a), af = nut_trap_af(COVER_SCREW_SIZE),
                                r = JOINT_RIB_R, o = af / 2 + r - joint_rib_reach())
    rotate(a) translate([0, 0, COVER_SCREW_Z]) {
        translate([COVER_NUT_WALL[1] + 1, 0, 0]) rotate([0, -90, 0])
            cylinder(d = fastener_clear_d(COVER_SCREW_SIZE), h = COVER_NUT_WALL[1] + 1 - COVER_NUT_R[1] + JOINT_LAP, $fn = 24);
        difference() {
            hull() {
                cover_nut_box(COVER_NUT_R[0], COVER_NUT_R[1]);
                rotate(w * cover_nut_slide()) cover_nut_box(COVER_NUT_R[0], COVER_NUT_R[1]);
            }
            for (s = [-1, 1]) translate([COVER_NUT_R[0] - 1, w * (cover_nut_wide() / 2 + r), s * o])
                rotate([0, 90, 0]) cylinder(r = r, h = COVER_NUT_R[1] - COVER_NUT_R[0] + 2, $fn = 24);
        }
        rotate(w * cover_nut_slide()) cover_nut_box(COVER_NUT_WALL[0] - 0.5, COVER_NUT_R[0] + JOINT_LAP);
    }
module cover_nut_slots() for (a = COVER_SCREW_ANG) cover_nut_cuts_at(a);
// The screws and nuts, tightened, in the cover's frame: each head seated in the skin, each
// nut drawn up onto its pocket's outer face, its flats along J4.
module cover_screw_hardware() at_cover_screws() {
    translate([cover_screw_face_r(), 0, 0]) rotate([0, 90, 0]) screw(COVER_SCREW_SIZE, COVER_SCREW_L, COVER_SCREW_HEAD, $fn = 24);
    translate([COVER_NUT_R[1], 0, 0]) rotate([0, -90, 0]) rotate(90) nut(COVER_SCREW_SIZE);
}

// ---------------------------------------------------------------------------
// L4, the J4 -> J5 offset (004 § Differential interface, specs/003)
// ---------------------------------------------------------------------------
// L4 is specified at 39.50 mm — the along-arm separation of the J4 and J5
// stations in the CAD kinematic chain — in specs/003 § Link lengths, which
// closed DC-6 on 2026-09-13. It is not a dimension anything here is driven to:
// diff_assembly.scad hangs a tripwire on it and arbitrates nothing.
//
// Two readings once carried here are withdrawn, and neither is to be revived
// as an L4 figure. Diff Body A's arm, on 2026-09-06: that arm is the L3 spigot,
// so its offset from C is across the arm rather than along it.
// HDI-007010's measured DH J4 row d = 39.30 mm, on 2026-09-13: J2, J3 and J4
// are parallel pitch axes, so d on the rows that follow them is a fit
// parameter, and its closeness to 39.50 mm is coincidence (specs/003 § DH
// model). The firmware file's 59.50 mm is that span's along-arm and across-arm
// components added together and is superseded; specs/006 carries the line.
//
// There is no HDI-940 cover envelope here. One was carried as COVER_ENVELOPE
// until 2026-09-06 and bounded nothing this model set builds; the figure
// belongs to 004 § Differential interface, which owns it.
L4             = 39.50;   // specified: specs/003 § Link lengths
L4_SUPERSEDED  = 59.50;   // the field Firmware/Defaults.make_ins still carries

// ---------------------------------------------------------------------------
// Diff Body A axis length, previous. In revised the arm's spigot runs on to the
// L3 clamp's spigot tip, 12.0 further (730-001 § L3 CLAMP), so Body A is 93.0.
//
// 81.0 is the design dimension: the Ø60 top plate's R30 plus the arm's flat
// tip face at x = -51.000, both measured directly. The reference STL's
// bounding box reads 80.984 because a tessellated circle's extreme vertex
// falls short of its true radius — that 0.016 mm is faceting, not geometry,
// and driving the model from it would place the arm's flat face wrongly.
//
// Body A lies inside the forearm skin and no wrist cover bounds its length
// (004 § Differential interface); robot_assembly.scad asserts the skin.
// ---------------------------------------------------------------------------
BODY_A_LEN = 81.0;

// Revised-config conformance is asserted where the assembly computes
// L4 (diff_assembly.scad), not here, so single parts stay renderable.

echo(str("diff_params config=", config, "  bevel module=", BEVEL_MOD));
