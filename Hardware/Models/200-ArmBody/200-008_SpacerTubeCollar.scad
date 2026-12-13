// #200-008 Spacer Tube Collar — parametric source.
// Holds the Ex Gear spacer tube (#520-006, C-504) at both its ends, two of this part (specs/004.1 rows 11
// and 12, specs/008.1, 008.8): one on the Arm Body's -Y socket, its flange on the box's face, and one
// turned to face it, its flange on the Ex Gear Mount's (#520-001) column. tube_collar.scad owns the
// construction, the flange's screws and the lugs; this part is that collar SPACER_COLLAR_LEN long with
// the jack lugs on, and owns the jacks.
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// THE JACKS. Two one-way jack screws, M3 x JACK_L hex head and fully threaded (ISO 4017), set the Ex Gear
// Mount's place on the spacer, which is the centre distance of the four belts it drives. Each threads
// through an M3 nut in the Mount's collar's lug trap, its head between the two collars bearing on the Arm
// Body's collar's lug face, and a jam nut on it against the Mount's collar's lug locks it. The Arm Body's
// collar's holes go unused. The belts always pull the Mount toward the Arm Body, so the jacks carry their
// whole pull in compression, from lug to lug and through the two flanges into the box face and the
// column in bearing; neither clamp carries it. To tension the belts, the jam nuts and the Mount's collar's
// clamp are let go, the flange staying bolted to the column, and both jacks turned equally to push the
// Mount away (specs/008.9). The nut is in the Mount's collar so that the jacks, their nuts and their jam
// nuts go in on the bench with that collar and are drawn with the lug they thread in
// (../500-ExternalGear/exgear_assembly.scad).
//
// THE SLIT runs on through the flange, as tube_collar.scad builds it, at both ends. At the Arm Body the
// clamp is closed before the flange screws are tightened, so the flange closes with the sleeve. At the
// Mount the flange stays bolted while the clamp is let go and closed again, so the slit cannot close at
// the flange and the sleeve grips toward its free end. That costs nothing there: the clamp holds the
// collar's place on the tube, not the belts' pull.
//
// THE CLAMP takes one M3 x 10 (CLAMP_BOLTS), centred on the ears' length past the flange, its nut turned
// flats up (tube_collar.scad's default is two). Two M3 nuts in this collar's length stood 0.05 apart and
// 0.03 off its end; one leaves 1.45 over its nut and 2.50 to either end (user, 2026-12-10). The collar
// cannot be longer: its length is what the jacks' spanners leave (SIZES). One screw halves the clamp's
// force, which only holds the collar's place on the tube; the jacks carry the belts' pull.
//
// SIZES. Both collars are this part, so their ends stand GAP between them, SPACER_SPAN less two collars,
// and the jacks move the Mount TRAVEL either way about the nominal span (specs/008.9). At the narrowest
// gap a jaw SPANNER[2] thick fits on the head and another on the jam nut together, so the jam nut can be
// locked with the head held; the collar's length is what that leaves. tube_collar.scad owns the
// spanner's size, since its jaw also sets the jacks' axes; its jaw and its handle, swung SWING toward the
// tube, are asserted to turn the running clearance clear of it. JACK_L reaches through its nut at
// the widest gap and stays inside the lug at the narrowest. The jacks' load is the belts' pull at the top
// of the joint catalogue's B6 estimate (0.3 to 0.8 kN with pretension; specs/009 DC-22 has it open), shared
// equally; its bearing under the heads, on the facing lug's face, and under the nuts, on the lug's faces,
// is asserted against BEARING_ALLOW.
//
// THE LOAD SHARE. The jacks share the belts' pull along the tube equally (jack_load, asserted). J3's
// drive also loads the Mount with a moment about its own axis, its output torque, which the J3 belts'
// tension difference applies; the jacks see it as a difference between them only as far as the tube,
// clamped in both collars and pressed in K1, does not carry it. jack_load_worst is one jack's load if
// the jacks took all of it at J3's stall, and its bearing stresses are echoed, not asserted.
//
// FRAME, tube_collar.scad's: the tube on +Z, z = 0 the flange's back face, the slit on +Y.

include <tube_collar.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
TRAVEL      = 2.000;                  // the Mount's travel either way about the nominal span
JACK_L      = 16;                     // M3 x 16 hex head, fully threaded (ISO 4017, C-636)
JACK_HEAD   = [5.5, 2.0, 4.57];       // ISO 4017 M3: s, k, dw min
// The 5.5 open-end spanner's swing either way about its handle pointing +Y (tube_collar.scad's SPANNER).
SWING       = 15;
BELT_PULL   = 800;                    // N: the four belts' pull on the Mount, at most (B6)
J3_REACTION = 16.7;                   // N·m: J3's drive output at motor stall (specs/003, C-101)
// Bearing on a printed face: about three quarters of Onyx's 40 MPa tensile strength (Markforged), a face
// in compression across the layers being stronger than the part in tension along them.
BEARING_ALLOW = 30;                   // MPa
CLAMP_BOLTS = 1;                      // M3 x 10 across the slit (THE CLAMP)

function gap_min() = 2 * SPANNER[2];
function gap_nom() = gap_min() + TRAVEL;
SPACER_COLLAR_LEN = (tube_collar_spacer_span() - gap_nom()) / 2;

function spacer_collar_len() = SPACER_COLLAR_LEN;
function spacer_collar_bolts() = CLAMP_BOLTS;
function spacer_collar_travel() = TRAVEL;
function spacer_collar_spanner() = SPANNER;
// The gap between the two collars' ends with the Mount `offset` off its nominal span.
function spacer_collar_gap(offset = 0) = tube_collar_spacer_span() + offset - 2 * SPACER_COLLAR_LEN;
// Each jack's load, and its bearing stresses: under the head on the facing lug's solid face, and under a
// nut (the captured nut on its trap's wall, the jam nut on the lug's face), less the clearance hole.
function jack_load() = BELT_PULL / 2;
function hole_area(d) = PI * pow(d, 2) / 4;
function jack_load_worst() = jack_load() + J3_REACTION * 1000 / (2 * JACK_X);
function head_stress(f = jack_load()) = f / hole_area(JACK_HEAD[2]);
function nut_stress(f = jack_load()) = let(s = tube_collar_jack_size(), af = fastener_nut_af(s))
    f / (sqrt(3) / 2 * af * af - hole_area(fastener_clear_d(s)));
// The spanner's least clearance to the tube, over both jacks and its swing: its jaw, and its handle's
// inner edge swung SWING toward the tube, along its reach.
function spanner_jaw_clear(a) = tube_collar_tube_dist(a) - SPANNER[0];
function spanner_handle_clear(a) = let(w = SPANNER[1] / 2)
    min([for (r = [0 : 0.25 : SPANNER[3]]) tube_collar_tube_dist([abs(a.x) - r * sin(SWING) - w * cos(SWING), a.y + r * cos(SWING) - w * sin(SWING)])]);
function spanner_tube_clear() = min([for (a = tube_collar_jack_axes()) min(spanner_jaw_clear(a), spanner_handle_clear(a))]);

let(s = tube_collar_jack_size(), n = fastener_nut_h(s), g0 = gap_min(), g1 = gap_nom() + TRAVEL, L = SPACER_COLLAR_LEN) {
    assert(SPANNER[2] >= max(n, JACK_HEAD[1]), "the spanner's jaw is thinner than the hex it turns");
    assert(g0 >= n + JACK_HEAD[1], "the jam nut and the head do not fit the narrowest gap");
    // at the widest gap the jack reaches a pitch past its captured nut; at the narrowest its tip stays in the lug
    assert(JACK_L - (g1 - JACK_HEAD[1]) >= tube_collar_lug_front() + FIT_SLIP + n + fastener_pitch(s),
           str("an M3 x ", JACK_L, " jack does not reach through its nut at the widest gap"));
    assert(JACK_L - (g0 - JACK_HEAD[1]) <= L, str("an M3 x ", JACK_L, " jack's tip leaves the lug at the narrowest gap"));
    // a flange screw's key reaches its socket past the facing collar's end at the narrowest gap
    assert(tube_collar_flange_t() + fastener_head_h(tube_collar_flange_screw()) + KEY_M2[1] <= L + g0,
           "a flange screw's key meets the facing collar");
    // the spanner turns clear of the tube by the running clearance, its jaw (which sets JACK_X) and its handle
    assert(spanner_tube_clear() >= FIT_RUN - 1e-9, str("the spanner comes ", spanner_tube_clear(), " off the tube"));
    assert(head_stress() <= BEARING_ALLOW, str("a jack's head bears ", head_stress(), " MPa on the facing lug"));
    assert(nut_stress() <= BEARING_ALLOW, str("a jack's nut bears ", nut_stress(), " MPa on its lug"));
}

module spacer_tube_collar() tube_collar(SPACER_COLLAR_LEN, lugs = true, bolts = CLAMP_BOLTS);

// The jacks, in the frame of the collar whose nuts they thread (the Mount's), its facing collar `gap`
// beyond its end: part "jacks", each head on that collar's face; "nuts", each captured nut drawn against
// its trap's front wall, where the jam nut draws it; "jam_nuts", each jam nut on its lug's front face; or
// "all".
module jack_screw() let(s = tube_collar_jack_size()) {
    intersection() { joint_prism(0, JACK_HEAD[1]) joint_hex_2d(JACK_HEAD[0]); cylinder(d = JACK_HEAD_E, h = JACK_HEAD[1]); }
    joint_prism(-JACK_L, JOINT_LAP) circle(d = fastener_d(s), $fn = 24);
}
module spacer_collar_jacks(gap, part = "all") let(s = tube_collar_jack_size(), L = SPACER_COLLAR_LEN)
    for (a = tube_collar_jack_axes()) translate([a.x, a.y, 0]) {
        if (part == "all" || part == "jacks") translate([0, 0, L + gap - JACK_HEAD[1]]) jack_screw();
        if (part == "all" || part == "nuts") translate([0, 0, L - tube_collar_lug_front() - fastener_nut_h(s)]) nut(s, $fn = 24);
        if (part == "all" || part == "jam_nuts") translate([0, 0, L]) nut(s, $fn = 24);
    }
// The spanners on them (not parts of the robot): one on each head and one on each jam nut, the gap's
// width between them, each swung SWING either way about the handle pointing +Y, clear of the hexes.
module spanner_2d() difference() {
    union() for (a = [-SWING : 5 : SWING]) rotate(a) {
        circle(r = SPANNER[0], $fn = 48);
        translate([-SPANNER[1] / 2, 0]) square([SPANNER[1], SPANNER[3]]);
    }
    circle(r = JACK_HEAD_E / 2 + 0.4, $fn = 48);
}
module spacer_collar_spanners(gap) let(L = SPACER_COLLAR_LEN, t = SPANNER[2])
    for (a = tube_collar_jack_axes()) translate([a.x, a.y, 0]) {
        joint_prism(L + 0.2, L + 0.2 + t) spanner_2d();
        joint_prism(L + gap - t, L + gap - 0.05) spanner_2d();
    }

spacer_tube_collar();
echo(spacer_collar_len = SPACER_COLLAR_LEN, spacer_collar_gap = [spacer_collar_gap(-TRAVEL), spacer_collar_gap(), spacer_collar_gap(TRAVEL)]);
echo(jack_load = jack_load(), jack_head_stress = head_stress(), jack_nut_stress = nut_stress());
echo(jack_axes = tube_collar_jack_axes(), lug_x = tube_collar_lug_x(), lug_fillet_r = lug_fillet_r(), spanner_tube_clear = spanner_tube_clear(),
     spanner_handle_clear = min([for (a = tube_collar_jack_axes()) spanner_handle_clear(a)]));
echo(jack_load_worst = jack_load_worst(), jack_head_stress_worst = head_stress(jack_load_worst()), jack_nut_stress_worst = nut_stress(jack_load_worst()));
