// #720-002 Diff Gear Axle — parametric source (DC-2).
// One of the two side bevels of the wrist differential: a 20T straight bevel
// crown on a hub bored Ø8 for the CF rod, with a boss at the top that seats on
// the Diff Gear Shaft's front MR128.
//
// Authored in the reference mesh's own coordinates, which already base the
// part at z = 0, so it compares to 720-002_DiffGearAxle.stl without alignment.
// The reference is a single merged solid (scadmesh segment), so both
// directions of `dist` are meaningful against it.
//
// Built the way the reference was built:
//   1. revolve the measured meridional profile      -> hub, root cone, skirt
//   2. drop the shared crown on at the gear's apex  -> the bevel
//
// The crown is not defined here. It is the differential's one bevel gear,
// defined once in diff_bevel.scad and carried identically by this part, by both
// halves of the Split Gear, and by the Diff Gear Shaft. All this file supplies
// is where the gear's apex sits on this part's axis. The four cones that govern
// the crown were fitted on THIS part's reference mesh -- it is the only one of
// the three that carries a whole, unsplit tooth -- so the shared file's numbers
// and this part's geometry are the same measurement.
//
// The hub's own profile ends on those same cones rather than repeating them:
// the root cone carries the tooth roots down to where the teeth begin, and the
// heel cone carries the skirt from there to the bottom face.
//
// Two reference defects share the bottom face, and neither may be reproduced.
//
// The face is triangulated with a coarse inner boundary while the bore wall
// beside it carries 104 facets, so 18 of its triangles (38.9 mm² in total) cut
// chords straight across the Ø8 bore, reaching in to r = 2.65. Sections taken
// 0.01 mm above that face show the bore clean and round at Ø8.000, so the
// flaps are a tessellation artifact of the export and not a counterbore. They
// are the whole of this part's reference→candidate distance.
//
// The same face also carries a seam at Ø17.000, drawn as a regular 27-gon
// inscribed on that circle: its vertices sit at r = 8.500000 exactly, 360/27 =
// 13.3333 degrees apart, and the subdivision points along each chord fall away
// to the polygon's inradius, 8.5 cos(180/27) = 8.44253. All 1366 vertices
// involved lie at z = 0.000000, so the seam bounds no step; and over a
// 97-degree sector inside it, 66 facets are duplicated with their normals
// reversed. That makes the region an internal coplanar face of the assembly
// export rather than part geometry, so a revolved bottom face neither can
// carry it nor should. It has to be read for what it is, because the
// measurement it produces is loud: `scadmesh compare` clusters the seam's
// vertices into a band of weighted mean Ø16.9248, finds no candidate radius
// near it, and matches it instead to the Ø18.000 hub shoulder, reporting
// 1.075 mm against a surface that is in fact flat and exact. The band belongs
// in the harness's ignore list, not in this profile.

include <diff_bevel.scad>

/* [Hidden] */
Z_TOP = 14.000;         // top face of the boss
BOSS_R = 4.500;         // the Ø9 boss
BOSS_Z0 = 12.000;       // the boss's foot, on the hub shoulder

// Where the gear's apex sits on this part's axis. Everything conical about the
// crown follows from this one number and diff_bevel.scad, which is where the
// number itself is stated so the assembly can read it too.
BEVEL_APEX_Z = BEVEL_APEX_AXLE;

function cone_pt(cone, z) = [bevel_r(cone, z - BEVEL_APEX_Z), z];
function bevel_pt(p)      = [p.x, p.y + BEVEL_APEX_Z];

// Meridional outline, measured (scadmesh profile) for the hub and the fillet,
// and continued down the fitted root and heel cones, which the profile itself
// cannot see: its cutting plane is fixed on the x-z plane and this part has a
// tooth centred there, so below the fillet it reports the tooth, not the hub.
// The fillet points were each confirmed against a horizontal section (11.233
// at z = 11.0, 11.596 at 10.5, 11.826 at 10.0 -- all within 0.001 mm).
PROFILE_MEASURED = [
    [ 4.000,  0.000],   // Ø8 rod bore, bottom
    [ 4.000, 14.000],   // Ø8 rod bore, top
    [ 4.087, 13.992],   // roundover onto the boss top face
    [ 4.152, 13.976],
    [ 4.219, 13.949],
    [ 4.284, 13.911],
    [ 4.343, 13.864],
    [ 4.396, 13.805],
    [ 4.441, 13.735],
    [ 4.478, 13.640],
    [BOSS_R, 13.500],
    [BOSS_R, BOSS_Z0],  // Ø9 boss
    [ 9.000, BOSS_Z0],  // shoulder out to the hub
    [ 9.203, 11.993],   // hub fillet, sweeping down to the tooth roots
    [ 9.492, 11.958],
    [ 9.710, 11.915],
    [ 9.886, 11.866],
    [10.064, 11.805],
    [10.245, 11.729],
    [10.428, 11.638],
    [10.610, 11.530],
    [10.834, 11.373],
    [10.999, 11.236],
    [11.152, 11.089],
    [11.294, 10.933],
    [11.424, 10.767],
    [11.541, 10.594],
    [11.646, 10.414],
    [11.738, 10.226],
    [11.817, 10.030],
    [11.892,  9.793],   // undercut at the base of the tooth's inner face
    cone_pt(BEVEL_ROOT, 9.700),     // back on the root cone (measured 12.1495)
    bevel_pt(BEVEL_HEEL_ROOT),      // root cone down to where the teeth begin
    cone_pt(BEVEL_HEEL, 0.000),     // heel cone down to the bottom face
];

// The Ø8 bore holds the CF rod alone. In "previous" the rod is epoxied in with
// its end flush with the bottom face. In "revised" the rod is bought, so the
// bore takes the PRESS clearance (diff_params.scad), the rod's end stands
// ROD_END_L past the bottom face, and pins hold it (THE ROD JOINT, 008.6 step 19).
ROD_R = fit_bore(CF_ROD_D, PRESS) / 2;

// The boss is the spacer that stops the axle on the front MR128's inner race
// (008.6 step 19: the axle goes on "until its boss stops"), holding the hub off the
// Diff Gear Shaft's end, which turns with the other input. In "revised" its
// body grows to BOSS_BODY_R for strength, and its tip is a flat face of
// diff_params.scad's inner_shoulder_d(), with a 45-degree chamfer out to the
// body, so the boss bears on the inner race alone and its edge stands clear of
// the shield, which turns with the outer race. The measured Ø9 tip reached
// past the inner ring onto the shield (diff_assembly.clash.json).
BOSS_BODY_R = config == "previous" ? BOSS_R : 5.200;   // Ø10.4
BOSS_TIP_R  = config == "previous" ? BOSS_R : inner_shoulder_d(BRG_MR128) / 2;
BOSS_CHAMFER = BOSS_BODY_R - BOSS_TIP_R;

// The boss's walls around the rod bore, its diameter, and its z range in this
// part's frame. Functions, because diff_assembly.scad and 720-001 reach this
// file with `use`, which imports no variables.
function boss_wall()          = BOSS_BODY_R - ROD_R;
function boss_face_wall()     = BOSS_TIP_R - ROD_R;
function boss_wall_measured() = BOSS_R - PROFILE_MEASURED[0].x;
function boss_d()             = 2 * BOSS_BODY_R;
function boss_z()             = [BOSS_Z0, Z_TOP];
function rod_bore_d()         = 2 * ROD_R;

// Revised: the rod bore, the boss, then the measured hub from its shoulder on.
BODY_PROFILE = config == "previous" ? PROFILE_MEASURED : concat(
    [[ROD_R, 0],
     [ROD_R, Z_TOP],
     [BOSS_TIP_R, Z_TOP],
     [BOSS_BODY_R, Z_TOP - BOSS_CHAMFER],
     [BOSS_BODY_R, BOSS_Z0]],
    [for (p = PROFILE_MEASURED) if (p.x > BOSS_BODY_R) p]);

// Twenty teeth, trimmed to the whole-gear envelope. The envelope's inner bound
// is the tooth's 45-degree inner face, not the root cone, so each tooth runs on
// past the root and buries itself in the hub: the union is then an overlap
// rather than a shared face, and the visible root surface belongs to the hub,
// where it was measured.
module crown() {
    up(BEVEL_APEX_Z) bevel_crown(BEVEL_ENVELOPE);
}

// THE ROD JOINT ("revised", 004.1 row 27; diff_params.scad, ROD PINS). No
// epoxy: four rod pins at ROD_PIN_AXLE_Z, their traps open to the flat back
// (z = 0). The axle's holes in the rod are round, so it holds the rod both
// ways, its boss on the front MR128's inner ring against the bevel's thrust.
//
// THE KEY HOLES. The pins lie in the gaps between the teeth, where a straight
// 1.5 hex key reaches each one radially. A gap is narrower than the screw's
// thread, which is why the screw rides in with its nut, but wider than the
// key's 1.73 across corners: KEY_HOLE_D runs from the screw's slot out through
// the root, and keeps the screw captive. The gap's angle was measured on the
// reference (scadmesh solid --probe, along arcs over the root): 6.75 deg at
// every z from 3 to 10.
ROOT_GAP_ANG = 6.75;
KEY_HOLE_D   = 1.85;
PIN_R_BORE   = ROD_R;
function root_r(z) = cone_pt(BEVEL_ROOT, z).x;
function key_hole_r0() = PIN_R_BORE + screw_nut_slot_end(ROD_PIN_SIZE, ROD_PIN_L) - JOINT_LAP;
function key_hole_r1() = root_r(ROD_PIN_AXLE_Z - KEY_HOLE_D / 2) + 0.1;
// The key hole's width against the gap at its top edge, where the root and so
// the gap are narrowest.
function key_hole_gap() = root_r(ROD_PIN_AXLE_Z + KEY_HOLE_D / 2) * ROOT_GAP_ANG * PI / 180 - KEY_HOLE_D;
// The wall left under the key hole's mouth, normal to the heel cone (the
// bottom skirt, from the bottom face to where the teeth begin).
function seg_dist(p, a, b) = let(u = b - a, t = max(0, min(1, (p - a) * u / (u * u)))) norm(p - (a + t * u));
function key_hole_heel_wall() = seg_dist([key_hole_r1(), ROD_PIN_AXLE_Z - KEY_HOLE_D / 2],
                                         cone_pt(BEVEL_HEEL, 0), bevel_pt(BEVEL_HEEL_ROOT));
// The traps' inner corners, one pin's against the next one's.
function trap_trap_wall() = let(c = PIN_R_BORE + JOINT_MIN_WALL, w = nut_trap_af(ROD_PIN_SIZE) / 2,
                                d = ROD_PIN_AXLE_ANG[1] - ROD_PIN_AXLE_ANG[0])
    norm([c, w] - [c * cos(d) + w * sin(d), c * sin(d) - w * cos(d)]);
// The trap's closed end under the root cone, outboard of the nut.
function trap_root_wall() = root_r(ROD_PIN_AXLE_Z + screw_nut_slot_top(ROD_PIN_SIZE))
    - PIN_R_BORE - screw_nut_slot_nut_x(ROD_PIN_SIZE);
if (config != "previous") {
    for (a = ROD_PIN_AXLE_ANG) assert(abs((a - BEVEL_PITCH_ANG / 2) / BEVEL_PITCH_ANG
                                          - round((a - BEVEL_PITCH_ANG / 2) / BEVEL_PITCH_ANG)) < 1e-9,
                                      str("the rod pin at ", a, " deg is not mid-gap between the teeth"));
    assert(key_hole_gap() >= 0, str("the key hole is ", -key_hole_gap(), " wider than the tooth gap"));
    assert(key_hole_heel_wall() >= JOINT_MIN_WALL, str("the key hole leaves ", key_hole_heel_wall(), " over the heel"));
    assert(trap_trap_wall() >= JOINT_MIN_WALL, str("the rod pins' traps leave ", trap_trap_wall(), " between them"));
    assert(trap_root_wall() >= JOINT_MIN_WALL, str("the rod pin's trap leaves ", trap_root_wall(), " under the root"));
    assert(ROD_PIN_AXLE_Z + screw_nut_slot_top(ROD_PIN_SIZE) + JOINT_MIN_WALL <= BOSS_Z0,
           "the rod pin's trap reaches the boss");
}
echo(axle_pin_walls = [JOINT_MIN_WALL, trap_trap_wall(), key_hole_heel_wall(), trap_root_wall()],
     axle_key_hole_gap = key_hole_gap());

module axle_pin_cuts() for (a = ROD_PIN_AXLE_ANG) zrot(a) up(ROD_PIN_AXLE_Z) {
    rod_pin_trap(PIN_R_BORE, ROD_PIN_AXLE_Z, [0, 0, -1]);
    translate([key_hole_r0(), 0, 0]) yrot(90) cyl(d = KEY_HOLE_D, h = key_hole_r1() - key_hole_r0(), anchor = BOTTOM);
}
// The pins, tightened, in this part's frame; and their holes in the rod.
module axle_pin_hardware() for (a = ROD_PIN_AXLE_ANG) zrot(a) up(ROD_PIN_AXLE_Z) rod_pin_hardware(PIN_R_BORE);
module axle_rod_holes() for (a = ROD_PIN_AXLE_ANG) zrot(a) up(ROD_PIN_AXLE_Z) rod_pin_hole();

module diff_gear_axle() {
    difference() {
        union() {
            rotate_extrude() polygon(BODY_PROFILE);
            crown();
        }
        if (config != "previous") axle_pin_cuts();
    }
}

diff_gear_axle();
