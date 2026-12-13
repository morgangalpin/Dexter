// #420-002 End Arm Hub Cap — parametric source.
// The cap over the End Arm Hub's open end. In "revised" it is held there by the four M3
// all-thread rods, each run into an M3 nut trapped in the Cap's plain face (N1; 008.7), and it
// carries the MR128 that holds the stainless tube's outer end, pressed in before the Cap goes on.
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/400-EndArm/), in that mesh's
//                         frame.
//   config = "revised"  — the same part with its print fits drawn (FITS), its
//                         joints (JOINT, THE BAND) and its bore dropped
//                         (THE DROP).
//
// FRAME. The axis is +Z through the origin, the plain face at z = 0 and the
// MR128 pocket opening in the face at z = 8. The flat on the outline is on -X.
// The reference mesh is already in this frame.
//
// CONSTRUCTION. Every section between the faces is the same outline with the
// same windows and holes, so the part is one 2D section extruded once (the
// mesh-to-scad ladder's rung 1). Only the bore steps, so it is one revolved
// cutter (rung 4) holding every step and the chamfer.
//
// The section's material is the outline's ring, plus a wheel inside it: a hub
// circle, a cross of two spokes, and a boss round each rod hole. Its concave
// corners are rounds of two sizes, so it is built as two closings (rung 5): the
// wheel is closed by R3, which rounds the hub-to-spoke and spoke-to-boss
// corners, then the ring is added and the whole closed by R1.15, which rounds the
// boss-to-ring corners and leaves the R3 ones as they are. The ring's inner
// edge runs parallel to the flat on -X, and its two corners there are rounded
// by an opening of the ring's inner region.
//
// Measured from the reference with scadmesh planes/radial/slice/arcs/profile
// (the window radii from the vertices of the section at z 6). The feature IDs
// are those of 420-002_EndArmHubCap.view.json, which labels each one on the
// mesh:
//
//     ID  feature                     value
//     O1  outline                     Ø45.000, cut by a flat at x -19.500
//     T1  faces                       z 0, z 8.000
//     W1  ring's inner edge           Ø37.750; parallel to the flat at x -16.754,
//                                     its corners there R3.63
//     W2  hub                         Ø19.750
//     W3  spokes                      8.000 wide, on the axes
//     W4  bosses                      R5.000 about each rod hole
//     W5  rounds                      R3.000 hub-spoke and spoke-boss,
//                                     R1.150 boss-ring (fitted by outline:
//                                     R1.0 and R1.25 leave 0.18 and 0.13)
//     H1  rod holes, 4 on the axes    Ø3.000 at r 15.250, through (revised,
//                                     at the hub's rod_r(): 420-001 § THE
//                                     RODS; W3, W4 and N1 go with them)
//     B1  bore                        Ø7.980 to z 2.500, a 45 deg chamfer to
//                                     Ø7.000 at z 3.000, Ø7.000 to z 4.000
//     B2  MR128 pocket                Ø12.000, z 4.000 .. 8.000; its floor is the
//                                     bearing's seat
//
// FITS (../print_fit.scad), revised only:
//
//     B2, on the MR128's Ø12 OD          press
//     H1, on the M3 all-thread           slip
//     B2's floor, under the MR128        run: relieved FIT_RUN deep out to
//                                        FIT_SLIP outside the outer race's
//                                        land, so only the outer race seats
//                                        and the inner race, which turns with
//                                        the stainless tube, and the tube's
//                                        end stand clear
//
// B2's floor is otherwise a face contact, which takes no clearance.
//
// JOINT, revised only (specs/004.1). N1: an M3 nut in a crush-rib trap
// (joints.scad nut_trap) round each H1, pressed in from the plain face, its
// flats radial so that W4 keeps its wall at the nut's corners and, on -X, F1's
// slot (THE BAND) its wall at the nut's flat; both are asserted. The rod
// runs in from the hub side; its thin nut on the code disk draws the Cap onto
// the hub's face at z 8, which replaces the reference's snap.
//
// THE BAND, revised only. The Cap is the End Arm Hub's whole bottom face: O1 is the hub's outline, so the
// windows, the wheel, B2 and N1 stand in a plate that runs out to the hub's front face. The hub's foot F1
// stands in a slot from the front face, which keys the Cap in x and y; K2, the L3 clamp's lower bracket,
// stands out of the front face under the tube; and two corner bolts J1 run up from the plain face into the
// hub. 420-001 § THE CAP'S BAND owns all four; this file draws them in its own frame (in_hub_frame). To
// fit or replace the stage-2 loops, the Cap comes off downward once the rods, J1 and K3 are undone (008).
//
// THE DROP, revised only. The Internal Outer Pulley's hub end, flange and band stand lower than the
// reference's by its BAND_DROP (421-001 § THE DROP), so everything the Cap holds under that pulley drops as
// far: B1, B2 and its floor's relief as one, and the top face out to RECESS_CLEAR past the pulley's flange,
// a recess of Ø28 that keeps the flange 1.0 and the hub's shoulder 0.5 over the Cap, as before. The
// recess stops JOINT_MIN_WALL or more inside each H1 (asserted), which sets the rods' least radius
// (420-001 § THE RODS).

include <../joints.scad>       // which includes print_fit.scad
use <420-001_EndArmHub.scad>    // the rods' radius; the band, F1's slot, K2, K3 and J1 (revised)
use <421-001_InternalOuterPulley.scad>   // THE DROP and its flange's radius (revised)

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// What to draw: the part, or its 2D section
layer = "part"; // [part, section]

/* [Hidden] */
$fn = 180;
epsilon = 0.01;

OUTLINE_R  = 22.500;                    // O1
FLAT_X     = -19.500;                   // O1's flat
HEIGHT     = 8.000;                     // T1
RING_R     = 18.875;                    // W1
RING_FLAT  = -16.754;                   // W1, parallel to the flat
RING_ROUND = 3.630;                     // W1's corners at the flat
HUB_R      = 9.875;                     // W2
SPOKE_W    = 8.000;                     // W3
BOSS_R     = 5.000;                     // W4
ROUND_HUB  = 3.000;                     // W5
ROUND_RING = 1.150;                     // W5
HOLE_D     = 3.000;                     // H1's diameter; its centre radius is the hub's rod_r()
BORE       = [7.980, 2.500, 7.000, 3.000, 4.000];   // B1: Ø, z, Ø after the chamfer, z, z
POCKET_D   = 12.000;                    // B2
M3_D       = 3.000;                     // the all-thread
ROD_NUT    = "M3";                      // N1: the all-thread's nut
MR128_OD   = 12.000;
OUTER_LAND_D = 10.667;                  // the MR128's outer race land, D - (D - d) / 3
                                        // (endarm_assembly.scad draws its races so)
RECESS_CLEAR = 1.000;                   // THE DROP: the recess's wall off #421-001's flange

FITS = fit_clearances(config);
// THE DROP: how far B1, B2 and the recess stand below the reference's; the recess's radius; and B2's
// floor, the MR128's seat, for endarm_assembly.scad's STACK.
function seat_drop()      = config == "revised" ? int_outer_drop() : 0;
function recess_r()       = int_outer_flange_r() + RECESS_CLEAR;
function cap_seat_floor() = BORE[4] - seat_drop();
function hole_r()   = rod_r(config);    // H1's, W3's, W4's and N1's centre radius (420-001 § THE RODS)
function hole_d()   = max(HOLE_D, fit_bore(M3_D, FITS[0]));
function pocket_d() = max(POCKET_D, fit_bore(MR128_OD, FITS[1]));

// N1, revised: each rod's nut, in a crush-rib trap from the plain face (z 0) round H1, its flats
// radial, so the boss's edge and, on -X, F1's slot keep their walls. There is no check against O1's flat
// (FLAT_X): in revised O1 is the hub's outline, which has no flat on -X, and the wall on that side is to
// F1's slot, asserted with the band below.
function rod_nut_depth() = nut_trap_depth(ROD_NUT);
let(af = nut_trap_af(ROD_NUT)) if (config == "revised") {
    assert(BOSS_R - joint_hex_r(af) >= JOINT_MIN_WALL, "N1's corner is under 1 from W4");
    assert(HEIGHT - seat_drop() - rod_nut_depth() >= JOINT_MIN_WALL, "N1's roof under THE DROP's recess is under 1");
    let(e = hole_r() - hole_d() / 2 - recess_r())
        assert(e >= JOINT_MIN_WALL, str("THE DROP's recess leaves a wall of ", e, " inside H1"));
}
module rod_nut_traps() on_axes() translate([hole_r(), 0, 0]) rotate(30) mirror([0, 0, 1])
    nut_trap(ROD_NUT, rod_nut_depth(), $fn = 48);

module on_axes() for (a = [0 : 90 : 270]) rotate(a) children();

// O1; in revised the hub's outline, the band's.
module outline_2d() {
    if (config == "revised") rotate(180) hub_outline_2d();
    else intersection() {
        circle(r = OUTLINE_R);
        translate([FLAT_X, -OUTLINE_R - 1]) square([2 * OUTLINE_R + 2, 2 * OUTLINE_R + 2]);
    }
}

// The hub's frame (420-001's), from this one: endarm_assembly.scad's cap_frame() inverted.
module in_hub_frame() rotate(180) translate([0, 0, -hub_bottom_plate()[0]]) children();
if (config == "revised") let(b = hub_bottom_plate(), af = nut_trap_af(ROD_NUT)) {
    assert(abs(b[1] - b[0] - HEIGHT) < 1e-9, "the Cap is not the hub's band's height");
    assert(cap_foot_slot_x() - hole_r() - af / 2 >= JOINT_MIN_WALL, "N1 on -X is under 1 from F1's slot");
    assert(cap_foot_slot_x() + RING_FLAT >= JOINT_MIN_WALL, "W1 is under 1 from F1's slot");
    echo(cap_n1_to_slot = cap_foot_slot_x() - hole_r() - af / 2, cap_w1_to_slot = cap_foot_slot_x() + RING_FLAT,
         cap_h1_to_recess = hole_r() - hole_d() / 2 - recess_r());
}

// The ring between O1 and W1.
module ring_2d() {
    difference() {
        outline_2d();
        offset(r = RING_ROUND) offset(r = -RING_ROUND) intersection() {
            circle(r = RING_R);
            translate([RING_FLAT, -RING_R - 1]) square([2 * RING_R + 2, 2 * RING_R + 2]);
        }
    }
}

// The wheel inside the ring: hub, spokes out to the boss centres, and bosses,
// closed by R3.
module wheel_2d() {
    offset(r = -ROUND_HUB) offset(r = ROUND_HUB) union() {
        circle(r = HUB_R);
        on_axes() {
            translate([0, -SPOKE_W / 2]) square([hole_r(), SPOKE_W]);
            translate([hole_r(), 0]) circle(r = BOSS_R);
        }
    }
}

// The section: ring and wheel closed by ROUND_RING and kept inside O1 (the -X boss
// would otherwise stand past the flat), less the rod holes and B1's narrowest
// step, which runs through every height. The bore cutter takes the rest.
module section_2d() {
    difference() {
        intersection() {
            offset(r = -ROUND_RING) offset(r = ROUND_RING) union() {
                ring_2d();
                wheel_2d();
            }
            outline_2d();
        }
        on_axes() translate([hole_r(), 0]) circle(d = hole_d(), $fn = 60);
        circle(d = BORE[2]);
    }
}

// The cutter's outline from B1's narrowest step to B2's floor: straight up to
// the floor, or, in revised, through B2's floor relief.
function relief() =
    let (r2 = BORE[2] / 2, rr = OUTER_LAND_D / 2 + FITS[0], zr = BORE[4] - FITS[2])
    FITS[2] > 0 ? [[r2, zr], [rr, zr], [rr, BORE[4]]] : [[r2, BORE[4]]];

// B1, B2 and the relief as one revolved cutter, run out past both faces.
module bore_cutter() {
    r1 = BORE[0] / 2;
    r2 = BORE[2] / 2;
    rp = pocket_d() / 2;
    rotate_extrude() polygon(concat([[0, -1], [r1, -1], [r1, BORE[1]], [r2, BORE[3]]],
                                    relief(),
                                    [[rp, BORE[4]], [rp, HEIGHT + 1], [0, HEIGHT + 1]]));
}

// THE DROP's recess, from the dropped top face up out past it.
module recess_cutter() if (seat_drop() > 0)
    translate([0, 0, HEIGHT - seat_drop()]) cylinder(r = recess_r(), h = seat_drop() + 1);

module end_arm_hub_cap() {
    difference() {
        union() {
            linear_extrude(HEIGHT) section_2d();
            if (config == "revised") in_hub_frame() cap_k2();
        }
        translate([0, 0, -seat_drop()]) bore_cutter();
        recess_cutter();
        if (config == "revised") { rod_nut_traps(); in_hub_frame() cap_cuts(); }
    }
}

if (layer == "section") section_2d();
else end_arm_hub_cap();
