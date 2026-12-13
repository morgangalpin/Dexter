// #511-001 Ex Gear Motor End Cap — parametric source.
// Caps the rear of J3's motor inside the External Gear group. Its top face
// stands on the Ex Gear Mount's four floor bosses, bolted through the NEMA 17
// pattern; eight lugs grip the motor body; the motor's rear face bears on the
// seat. The Ø50 land is the journal the External Gear's lower 6810 inner race
// rides in, and the ring below the land is that race's axial stop.
//
//   config = "previous" — faithful recreation of the reference mesh
//                         (../Reference/meshes/500-ExternalGear/).
//   config = "revised"  — the seat raised by seat_raise, pocketing the motor
//                         square that much deeper, and every feature measured
//                         from the seat raised with it, and the nut traps
//                         deepened to TRAP_REV, so the M3 x 10 screws from
//                         the Mount pass their nuts and stop short of the
//                         motor. What sets seat_raise is recorded in
//                         exgear_assembly.scad. The screws move in from
//                         the motor's square (THE SCREWS MOVED IN, below).
//
// FRAME. The reference's own: the axis on +Z, the seat at z = -2.200 (the face
// the motor's rear bears on), the land from z = 0 to the top face at 7.000,
// which stands on the bosses. The lugs hang below the seat to z = -7.200.
//
// Measured from the reference (scadmesh slice/arcs/profile/solid, meridians
// by transform --rz). Every feature is fourfold about the axis and mirror-
// symmetric about the axes and diagonals, except the wire channel and slot,
// which are at +x only:
//
//     feature                      value                  z span
//     land                         R25.000; top edge 0.225 x 45 deg    0 .. 7
//     notches, 4 at 0/90/180/270   13.0 wide, floor r 20.996; R0.51
//                                  mouth rounds tangent to the sides,
//                                  centred on r 24.605; top edges
//                                  0.4 x 45 deg, on round
//                                  the mouths too         -2.2 .. 7
//     ring below the land          R25.750, top outer edge R0.5 to a 0.25
//                                  step at z 0; R0.765 corners at the
//                                  notches, tangent to R25.75   -2.2 .. 0
//     lugs, 8                      inside faces on the 42.292 motor square,
//                                  from the notch side to a full R0.5 end
//                                  centred 13.0 along the face; outside on
//                                  R25.75; R0.5 corner at the notch side;
//                                  R0.5 bottom edges      -7.2 .. -2.2
//     their root fillets           R0.5, round the end and the corner
//     centre bore                  Ø22.5, R1 round into the seat   through
//     wire channel, +x             ../end_cap_channel.scad, 11.96 wide at
//                                  mid-height, ceiling at z -0.2 with R1
//                                  fillets, R1 rounds into the seat, from
//                                  the bore until it meets a lug or opens
//                                  into the notch; the bore round follows
//                                  the fillets at a constant 1.0 setback,
//                                  and the lugs' root fillets run up onto
//                                  its seat rounds
//     wire slot, +x notch          3.0 wide, floor r 18.146   -0.2 .. 7
//     motor holes, 31.0 square     Ø3.2                   0.8 .. 6
//     their nut traps              hex 5.5 AF, flats facing the axis
//                                                         -2.2 .. 0.8
//     their lead-ins               flat at z 6, then Ø6 to Ø8 at the top
//
// The mouth, lug and ring corner rounds are each tangent to one side only:
// the lug and ring corners were rounded on a notch 0.15 narrower, the land's
// mouths on a disc 0.115 larger.
//
// FITS (../print_fit.scad), revised only, per side:
//
//     land, in the 6810's Ø50 bore         press
//     lugs, on the motor's 42.3 body       press: they centre the motor
//     motor holes, on M3                   slip, over Ø3.0
//     their nut traps, on the M3 nut       slip
//     key cheeks, on a strake's edges      press (see THE STRAKE PINCH)
//
// The Ø22.5 bore over the motor's Ø22 boss already clears by more and keeps
// its size. The deeper pocket is the motor's pocket (../end_cap_channel.scad),
// so the lugs' corner rounds run on up to the raised seat. The revised
// channel's sides are rounded into the bore, as its ceiling is, from the
// ceiling down to the seat (end_cap_channel.scad, round_sides). The reference
// meets them sharp.
//
// THE SCREWS MOVED IN, revised only. The reference puts the four screws on the
// NEMA 17 motor's 31.0 square, where each nut trap's outer flat, which faces
// the land's outside, leaves 0.07 at its corners under the 6810's inner race.
// The screws reach only the Mount (they stop short of the motor), so they move
// in along the diagonals to the SCREW_PITCH_REV square. There the trap's
// corners stand JOINT_MIN_WALL or more inside the land, and so does the
// lead-in's floor; and the lead-in's top edge stays on the face, inside the
// land's chamfer, so the boss it stands on meets no edge below the face
// (all asserted). The Mount's M1 holes and bosses move with them: it reads
// the axes from here.
//
// THE STRAKE PINCH, revised only (specs/004.1 rows 20 and 12a). The motor's
// three strakes (#511-003, C-510) lie on its flats in the notches at 90, 180
// and 270 deg; the +x notch is the wires'. Across each of those notches,
// outside its strake, a bridge joins the two lugs from the ring's face to the
// lugs' end, and carries a lock screw (../joints.scad thread_lock_screw()):
// an M2 x 4 flat-point set screw (C-623) through an M2 nut in a side-slot
// trap that opens on the lugs' end face. Driven from outside, it presses the
// strake onto the motor's flat, which holds the motor in the cap and the
// strake in both, and takes the play out of the strake's key in the Mount's
// S1 slot. The screws are reached before the External Gear goes on: the gear
// turns round the bridges, and its lower cone, less the running clearance,
// is what sets their outer radius (exgear_assembly.scad asserts it). The
// bridge's face on the ring's level carries the lower 6810's inner race on
// round the notch; its outer edge there is chamfered 45 deg from BRIDGE_LIP,
// past the race, so it prints top face down with a short overhang. The
// notch is cut for the reference's wider C-501 strip, so under each bridge
// two cheeks narrow it to the strake's edges at press, as the Mount's S1
// slot takes them: they key the strake on the notch's centre line before
// it is pinched, so it goes into S1 when the Mount goes on.
//
//     bridge                flat inner face FIT_SLIP off the strake's face,
//                           outer face R BRIDGE_R, BRIDGE_HALF either side
//                           of the notch's centre line     -7.2 .. 0
//     key cheeks            strake_key_half() to the notch's sides, from
//                           FIT_SLIP off the motor's flat to the bridge
//                                                          -7.2 .. 0
//     lock screw            on the notch's centre line     z PINCH_Z

include <../joints.scad>
use <../end_cap_channel.scad>
use <../c101_motor.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// Revised only: how far the seat rises into the cap, mm
seat_raise = 2.000;

/* [Hidden] */
$fn = 144;
epsilon = 0.01;

SEAT          = -2.200;    // the face the motor's rear bears on
TOP           = 7.000;     // the face on the Mount's bosses
LAND_R        = 25.000;
LAND_CHAMFER  = 0.225;     // land's top outer edge
NOTCH         = [6.500, 20.996];   // half-width, floor radius
NOTCH_CHAMFER = 0.400;     // notch and slot top edges
NARROWER      = 0.150;     // the notch the corner rounds were cut on is this much narrower
MOUTH         = [0.510, 0.115];    // land mouth round: radius, disc it was cut on beyond R25
RING_R        = 25.750;
RING_ROUND    = 0.500;     // ring's top outer edge
RING_CORNER   = 0.765;     // ring and lug corner at the notch, outer side
LUG_FLAT      = 21.146;    // lug inner faces: the motor's half-width
LUG_END       = 13.000;    // centre of the lug's end round, along its face
LUG_Z         = -7.200;
LUG_EDGE      = 0.500;     // lug corner, end and bottom-edge rounds, root fillet
BORE_R        = 11.250;
BORE_ROUND    = 1.000;
CHANNEL       = [5.980, 2.000, 1.000];   // half-width at mid-height, height above the seat, round radius
SLOT          = [1.500, 18.146];   // wire slot half-width, floor radius
MOTOR_PITCH   = 31.000;
SCREW_PITCH_REV = 29.000;  // revised: the screws' square, moved in (see the header)
MOTOR_HOLE_D  = 3.200;
NUT           = [5.500, 3.000];    // across flats, depth above the seat
TRAP_REV      = 4.000;             // revised traps' depth above the seat
LEAD_IN       = [6.000, 8.000, 6.000];   // Ø at its floor, Ø at the top, floor z

M3_D          = 3.000;     // the motor screws' nominal diameter

// The strake pinch, revised only (see the header).
STRAKE        = c101_strake();     // radial x tangential: the strip on the motor's flats
STRAKE_ANGLES = [90, 180, 270];    // the notches the strakes lie in
PINCH_SIZE    = "M2";
BRIDGE_R      = 28.250;    // the bridge's outer face
BRIDGE_LIP    = 27.500;    // its face on the ring's level, out to here, then 45 deg
BRIDGE_HALF   = 9.000;     // either side of the notch's centre line: 2.5 onto each lug
PINCH_Z       = -4.200;    // the lock screw's axis

// For the assembly: the strakes' notches, the strake's section, the radius
// the strake's outer face lies on (on the motor's flat), and the lock screws' axis height and outer
// end (the bridge's face they are driven from).
function end_cap_strake_angles() = STRAKE_ANGLES;
function end_cap_strake() = STRAKE;
function end_cap_strake_r() = c101_half() + STRAKE[0];
function end_cap_pinch_z() = PINCH_Z;
function end_cap_pinch_size() = PINCH_SIZE;
function end_cap_bridge_r() = BRIDGE_R;
function end_cap_bridge_in() = end_cap_strake_r() + FIT_SLIP;
function end_cap_lug_end() = LUG_Z;
// The lock screw's nut: its trap's radial span, as thread_lock_screw() puts
// it at mid-wall.
function pinch_nut_r() = let(x = (end_cap_bridge_in() + BRIDGE_R) / 2, n = nut_trap_depth(PINCH_SIZE)) [x - n / 2, x + n / 2];

function end_cap_top() = TOP;
function end_cap_seat(cfg = config, raise = seat_raise) = cfg == "previous" ? SEAT : SEAT + raise;
// The nut traps' floor, where a nut drawn toward its screw's head stops.
function trap_depth(cfg) = cfg == "previous" ? NUT[1] : TRAP_REV;
function end_cap_trap_floor(cfg = config, raise = seat_raise) = end_cap_seat(cfg, raise) + trap_depth(cfg);

// The press clearance moves the land in and the lugs out; `c` below is it.
function slip(cfg) = fit_clearances(cfg)[0];
function press(cfg) = fit_clearances(cfg)[1];

// The screws: their square, and their axes in the cap's plan, for the Mount's
// M1 holes and bosses (see THE SCREWS MOVED IN).
function screw_pitch(cfg) = cfg == "previous" ? MOTOR_PITCH : SCREW_PITCH_REV;
function end_cap_screw_axes(cfg = config) = [for (x = [-1, 1], y = [-1, 1]) [x, y] * screw_pitch(cfg) / 2];
// A nut trap's across-flats, and the land left outside its outer flat's
// corners, under the 6810's inner race; and outside a lead-in's floor edge.
function trap_af(cfg) = fit_bore(NUT[0], slip(cfg));
function trap_land_wall(cfg = config) = let(r = screw_pitch(cfg) / sqrt(2), af = trap_af(cfg))
    LAND_R - press(cfg) - norm([r + af / 2, af / (2 * sqrt(3))]);
function lead_in_land_wall(cfg = config) = LAND_R - press(cfg) - screw_pitch(cfg) / sqrt(2) - LEAD_IN[0] / 2;
// The face left between a lead-in's top edge and the land's chamfer.
function lead_in_face_left(cfg = config) = LAND_R - press(cfg) - LAND_CHAMFER - screw_pitch(cfg) / sqrt(2) - LEAD_IN[1] / 2;

// --- 2D outlines -----------------------------------------------------------
module convex_round(r) offset(r = r) offset(delta = -r) children();

module notch_cutters(half = NOTCH[0], reach = 40)
    for (a = [0 : 90 : 270]) rotate(a)
        translate([NOTCH[1], -half]) square([reach, 2 * half]);

// The land: R25 less the notches, the mouths rounded tangent to the sides.
module land_2d(c)
    intersection() {
        circle(r = LAND_R - c);
        convex_round(MOUTH[0]) difference() { circle(r = LAND_R - c + MOUTH[1]); notch_cutters(); }
    }

// One quarter of the ring, between the notches at 0 and 90 deg, with corner
// rounds of radius `corner` about fixed centres; the outer radius follows.
module ring_quarter_2d(corner) {
    inset = NOTCH[0] - NARROWER + RING_CORNER;
    intersection() {
        offset(r = corner) intersection() {
            circle(r = RING_R - RING_CORNER);
            translate([inset, inset]) square(RING_R);
        }
        translate([NOTCH[0], NOTCH[0]]) square(RING_R);
    }
}

// One lug in its own frame: inner face on y = LUG_FLAT, from the notch side at
// x = NOTCH[0] to the end round. It is convex: the hull of its corner rounds
// and its outer arc.
function lug_corner_outer() =
    let (y = NOTCH[0] - NARROWER + RING_CORNER) [y, sqrt(pow(RING_R - RING_CORNER, 2) - y * y)];

module lug_2d(c) {
    c_notch = [NOTCH[0] - NARROWER + LUG_EDGE, LUG_FLAT + c + LUG_EDGE];
    c_end   = [LUG_END, LUG_FLAT + c + LUG_EDGE];
    c_outer = lug_corner_outer();
    a1 = atan2(c_end[1], c_end[0]);
    a2 = atan2(c_outer[1], c_outer[0]);
    intersection() {
        translate([NOTCH[0], 0]) square(RING_R);
        hull() {
            translate(c_notch) circle(r = LUG_EDGE);
            translate(c_end) circle(r = LUG_EDGE);
            translate(c_outer) circle(r = RING_CORNER);
            intersection() {
                circle(r = RING_R);
                polygon([[0, 0], 2 * RING_R * [cos(a1), sin(a1)], 2 * RING_R * [cos(a2), sin(a2)]]);
                translate([0, c_end[1]]) square(RING_R);
            }
        }
    }
}

// --- Solids ----------------------------------------------------------------
// Each quarter of the ring is convex: the hull of its outline at the heights
// of its top round.
module ring()
    for (a = [0 : 90 : 270]) rotate(a) hull() {
        translate([0, 0, SEAT]) linear_extrude(epsilon) ring_quarter_2d(RING_CORNER);
        for (t = [0 : 15 : 90])
            translate([0, 0, -RING_ROUND * (1 - sin(t)) - (t == 90 ? epsilon : 0)])
                linear_extrude(epsilon) ring_quarter_2d(RING_CORNER - RING_ROUND * (1 - cos(t)));
    }

// A lug with its bottom edges rounded: the hull of its outline shrunk along
// the round.
module one_lug(c)
    hull() {
        for (t = [0 : 15 : 90])
            translate([0, 0, LUG_Z + LUG_EDGE * (1 - cos(t))]) linear_extrude(epsilon)
                offset(r = -LUG_EDGE * (1 - sin(t)) - (t == 90 ? 0 : 0.001)) lug_2d(c);
        translate([0, 0, SEAT - epsilon]) linear_extrude(2 * epsilon) lug_2d(c);
    }

module each_lug() for (a = [0 : 90 : 270], m = [0, 1]) rotate(a) mirror([m, 0, 0]) children();

// The root fillet's section: u away from the lug's face, v up to the seat; its
// facets on the shared fillet's 5 deg steps.
module root_fillet_section()
    difference() {
        translate([-LUG_EDGE, -LUG_EDGE]) square(LUG_EDGE + epsilon);
        translate([-LUG_EDGE, -LUG_EDGE]) circle(r = LUG_EDGE, $fn = 72);
    }

module fillet_ring(centre, z)
    translate([centre[0], centre[1], z]) rotate_extrude($fn = 48)
        translate([LUG_EDGE, 0]) mirror([1, 0]) root_fillet_section();

// One lug's root fillet, at seat height z: round its notch-side corner and
// along its face (../end_cap_channel.scad, whose frame has the face along y),
// and round its end, up to the notch side and the ring's radius. Given `ch`,
// it runs up onto the channel's seat round.
module one_root_fillet(z, c, ch) {
    c_end = [LUG_END, LUG_FLAT + c + LUG_EDGE];
    intersection() {
        union() {
            mirror([1, -1, 0])
                root_fillet(z, ch, LUG_FLAT + c, NOTCH[0] - NARROWER + LUG_EDGE, LUG_EDGE, LUG_EDGE, LUG_END,
                            [NOTCH[0], NOTCH[1], 0]);
            fillet_ring(c_end, z);
        }
        translate([NOTCH[0], 0, z - 1]) cube([RING_R, RING_R, 2]);
        cylinder(r = RING_R, h = 20, center = true);
    }
}

// The lugs' root fillets; those at the +x notch (a = 270) meet the channel.
// Under a raised seat the deeper pocket leaves none along the faces.
module root_fillets(s, cfg)
    difference() {
        for (a = [0 : 90 : 270], m = [0, 1]) rotate(a) mirror([m, 0, 0])
            one_root_fillet(s, press(cfg), a == 270 ? CHANNEL : undef);
        if (s > SEAT)
            translate([0, 0, s - 1]) linear_extrude(2) square(2 * (LUG_FLAT + press(cfg)), center = true);
    }

module body(s, c) {
    translate([0, 0, SEAT]) linear_extrude(TOP - SEAT) land_2d(c);
    ring();
    each_lug() one_lug(c);
}

// --- Cuts ------------------------------------------------------------------
// A cutter that chamfers the top edges of a convex notch outline.
module top_chamfer(c) hull() {
    translate([0, 0, TOP - c]) linear_extrude(epsilon) children();
    translate([0, 0, TOP]) linear_extrude(1) offset(r = c) children();
}

// The chamfer run on round a land mouth: a cone about the round's centre, over
// the round's arc from the notch side out to the land's edge.
module mouth_chamfer(c, land_r) {
    y = NOTCH[0] + MOUTH[0];
    centre = [sqrt(pow(land_r + MOUTH[1] - MOUTH[0], 2) - y * y), y];
    m = 0.1;
    translate(centre) rotate(-90) rotate_extrude(angle = 90 + atan2(centre[1], centre[0]), $fn = 96)
        polygon([[MOUTH[0] - c - m, TOP + m], [MOUTH[0] + m, TOP + m], [MOUTH[0] + m, TOP - c - m]]);
}

module slot_2d()translate([SLOT[1], -SLOT[0]]) square([RING_R, 2 * SLOT[0]]);

module motor_holes(cfg = config)
    for (a = [45 : 90 : 315]) rotate(a) translate([screw_pitch(cfg) / sqrt(2), 0]) children();

module cuts(s, cfg) {
    c = press(cfg);
    land_r = LAND_R - c;
    hole_d = cfg == "previous" ? MOTOR_HOLE_D : fit_bore(M3_D, slip(cfg));
    translate([0, 0, SEAT - 1]) cylinder(r = BORE_R, h = TOP - SEAT + 2);
    edge_round(BORE_R, s, BORE_ROUND);
    wire_channel(s, [BORE_R, BORE_ROUND], CHANNEL, RING_R, round_sides = cfg != "previous") {
        motor_pocket_2d(LUG_FLAT + c, NOTCH[0] - NARROWER, LUG_EDGE, RING_R);
        notch_cutters();
    }
    translate([0, 0, s]) linear_extrude(TOP - s + 1) slot_2d();
    for (a = [0 : 90 : 270]) rotate(a) top_chamfer(NOTCH_CHAMFER) translate([NOTCH[1], -NOTCH[0]]) square([RING_R, 2 * NOTCH[0]]);
    for (a = [0 : 90 : 270], k = [0, 1]) rotate(a) mirror([0, k, 0]) mouth_chamfer(NOTCH_CHAMFER, land_r);
    top_chamfer(NOTCH_CHAMFER) slot_2d();
    rotate_extrude() polygon([[land_r - LAND_CHAMFER - epsilon, TOP + epsilon], [land_r + 1, TOP + epsilon],
                              [land_r + 1, TOP - LAND_CHAMFER - 1 - 2 * epsilon]]);
    motor_holes(cfg) {
        translate([0, 0, SEAT - 1]) cylinder(d = hole_d, h = TOP - SEAT + 2, $fn = 48);
        translate([0, 0, s - epsilon]) rotate(-30) cylinder(r = trap_af(cfg) / sqrt(3), h = trap_depth(cfg) + epsilon, $fn = 6);
        translate([0, 0, LEAD_IN[2]]) cylinder(d1 = LEAD_IN[0], d2 = LEAD_IN[1] + 2 * epsilon, h = TOP - LEAD_IN[2] + epsilon, $fn = 96);
    }
    if (s > SEAT)   // the deeper pocket: the motor's, up to the raised seat
        translate([0, 0, SEAT - epsilon]) linear_extrude(s - SEAT + epsilon)
            motor_pocket_2d(LUG_FLAT + c, NOTCH[0] - NARROWER, LUG_EDGE, RING_R);
}

// --- The strake pinch (revised) ----------------------------------------------
// A bridge in plan, in its notch's frame (the notch on +x): inside R BRIDGE_R,
// BRIDGE_HALF either side, from a flat inner face FIT_SLIP off the strake's
// flat outer face; and the key's two cheeks under it, which narrow the notch
// to the strake's edges at press, from FIT_SLIP off the motor's flat out to
// the bridge, and run into the lugs and the ring past their corner rounds.
function strake_key_half() = STRAKE[1] / 2 + press("revised");
module strake_bridge_2d() {
    intersection() {
        circle(r = BRIDGE_R);
        translate([end_cap_bridge_in(), -BRIDGE_HALF]) square([BRIDGE_R, 2 * BRIDGE_HALF]);
    }
    for (m = [0, 1]) mirror([0, m]) translate([c101_half() + FIT_SLIP, strake_key_half()])
        square([end_cap_bridge_in() - c101_half() - FIT_SLIP + epsilon, NOTCH[0] + LUG_EDGE - strake_key_half()]);
}

// The bridges from the lugs' end to the ring's face, the outer edge there
// chamfered, each less its lock screw: the nut's slot runs down to the lugs'
// end face.
module strake_bridges() for (a = STRAKE_ANGLES) rotate(a) difference() {
    translate([0, 0, LUG_Z]) linear_extrude(-LUG_Z) strake_bridge_2d();
    rotate_extrude() polygon([[BRIDGE_LIP, epsilon], [BRIDGE_R + 1, epsilon], [BRIDGE_R + 1, BRIDGE_LIP - BRIDGE_R - 1]]);
    translate([0, 0, PINCH_Z]) mirror([0, 0, 1])
        thread_lock_screw(PINCH_SIZE, end_cap_bridge_in(), BRIDGE_R, PINCH_Z - LUG_Z, $fn = 48);
}

// The pinch's walls besides thread_lock_screw()'s radial ones: the nut's
// vertex under the ring's face, its outer face's top corner inside the
// chamfer, and the bridge on the lugs.
function pinch_hex_r() = joint_hex_r(nut_trap_af(PINCH_SIZE));
assert(-PINCH_Z - pinch_hex_r() >= JOINT_MIN_WALL, "the pinch nut leaves under 1 under the ring's face");
assert((BRIDGE_LIP - pinch_nut_r()[1] - (PINCH_Z + pinch_hex_r())) / sqrt(2) >= JOINT_MIN_WALL,
       "the pinch nut leaves under 1 inside the bridge's chamfer");
assert(PINCH_Z - pinch_hex_r() > LUG_Z, "the pinch nut runs past the lugs' end");
assert(BRIDGE_HALF - NOTCH[0] >= 2, "the bridge stands under 2 on each lug");
assert(NOTCH[0] - strake_key_half() >= JOINT_MIN_WALL, "the key's cheeks stand under 1 wide");
assert(sqrt(BRIDGE_R * BRIDGE_R - BRIDGE_HALF * BRIDGE_HALF) - end_cap_bridge_in() >= JOINT_MIN_WALL,
       "the bridge leaves under 1 at its ends");

// The root fillets go on last: the cuts would take them with the deeper
// pocket, and the channel where they run up onto its seat rounds. The
// bridges go on after them, over the deeper pocket's notches.
module ex_gear_motor_end_cap(cfg = config, raise = seat_raise) {
    s = end_cap_seat(cfg, raise);
    assert(s + trap_depth(cfg) < LEAD_IN[2], "nut traps would reach the lead-ins");
    assert(cfg == "previous" || trap_land_wall(cfg) >= JOINT_MIN_WALL, "a nut trap's corners leave under 1 inside the land");
    assert(cfg == "previous" || lead_in_land_wall(cfg) >= JOINT_MIN_WALL, "a lead-in's floor leaves under 1 inside the land");
    assert(cfg == "previous" || lead_in_face_left(cfg) > 0, "a lead-in breaks into the land's chamfer under the boss");
    union() {
        difference() { body(s, press(cfg)); cuts(s, cfg); }
        root_fillets(s, cfg);
        if (cfg != "previous") strake_bridges();
    }
}

ex_gear_motor_end_cap();
echo(end_cap_seat = end_cap_seat());
echo(trap_land_wall = trap_land_wall(), lead_in_land_wall = lead_in_land_wall(), lead_in_face_left = lead_in_face_left());
