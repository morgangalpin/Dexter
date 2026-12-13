// #710-002 Split Gear Bottom -- parametric source (DC-2).
// The inner half of the split output bevel gear: it presses into the Split
// Gear Top (008.6 step 8) and carries the apex-side half of the 20 bevel
// teeth. Tooth clocking against the Top half is set during assembly by
// driving brads through the four radial holes (008.6 steps 8-9); in "revised"
// four cone-point set screws bear in four offset 90 deg seats in its Ø27 wall
// and turn it against the Top to take up the backlash (diff_params.scad,
// SPLIT LOCK). The reference's holes and teeth are in phase with the Top's to
// 0.025 deg: the brads clocked the halves and did not spread them.
//
// STRUCTURE -- this mirrors how the part was actually authored. The reference
// STL is an assembly export holding two *unmerged* solids, which
//   scadmesh segment ../Reference/meshes/700-Differential/710-002_SplitGearBottom.stl
// separates: a turned body (Ø27, z 4..22, 5732.609 mm3, tessellated at
// 3.85 tris/mm2) and a tooth crown (Ø34.81, z 18.5..27.368, 1619.975 mm3, at
// 6.91 tris/mm2). They sum to the 7352.584 mm3 the whole file encloses. The
// two densities are the giveaway: a single body is never meshed two ways, so
// these were separate solids unioned only at export. This file rebuilds them
// the same way -- revolve a body, revolve a crown blank, stand the teeth on
// it, drill the brads -- rather than carving one blank.
//
// It rebuilds them merged, which is what a finished part is, and that is the
// one way the reference cannot be matched. An unmerged export keeps both
// solids' whole boundaries, the crown's included where it runs inside the
// body, and a merged model has no such surface to offer; see the crown's
// bottom face below for what that costs a vertex-matching comparison.
// Measured on the surfaces instead of on the vertices the two agree:
// `scadmesh surface`, which sweeps radius fields and so is blind to
// tessellation, puts this render's envelope 0.010 mm from the reference at
// worst, at z 24.46, where the tooth tips meet the parting cone.
//
// That was the reference as exported. It is now the two solids united, with
// its zero-thickness Ø13 sheet filled (Hardware/Models/README.md § Known
// defects), so `dist` reads it both ways, 0.052 mm, and gates the part. What
// follows describes the export as measured.
//
// The body profile is measured, not inferred from diameters and face heights:
//   scadmesh segment ... --out body.stl --keep 0
//   scadmesh profile body.stl --axis z --simplify 0.005
// That is what carries the convex flank between the Ø17 stub and the Ø27
// wall, which no list of diameters can express.
//
// THE CROWN IS NOT DEFINED HERE. This part carries half of the differential's
// one bevel gear; 710-001 carries the other half and the two side gears carry
// whole ones, so the gear lives in diff_bevel.scad. All this file supplies is
// where its apex sits on this axis -- the same apex 710-001 states -- and that
// this half keeps what lies INSIDE the 45-degree parting cone. Sections of this
// mesh supply exactly the material inside that cone which 710-001 lacks: at
// matching heights the two together enclose the same area as 720-002's whole
// tooth ring, to 0.007 mm2 in 858.
//
// An earlier revision generated the teeth with a BOSL2 bevel_gear() and got
// nothing: with the pitch apex on the axis at z 7 and a 45-degree pitch angle,
// that gear's teeth stand at r ~19, while this crown's material lies between
// r 12.2 and r 16.2, so the intersection met only the gear's solid hub.

include <diff_bevel.scad>

/* [Hidden] */

// Where the gear's apex sits on this part's axis. 710-001 reads the same
// constant; that the two halves share it is what puts them on one cone, which
// is why it lives beside the gear in diff_bevel.scad rather than in either half.
BEVEL_APEX_Z = BEVEL_APEX_SPLIT;

function cone_pt(cone, z) = [bevel_r(cone, z - BEVEL_APEX_Z), z];
function bevel_pt(p)      = [p.x, p.y + BEVEL_APEX_Z];

// ---------------------------------------------------------------- body ----
// Measured meridional profile of the turned body, [r, z]. Walk it from the
// bottom bore lip: up the funnel, out through the bore ladder, across the top
// face, down the Ø27 wall, through the convex flank, and back along the stub.
//
// Axial positions come from a single meridional section, which measures them
// exactly -- facets run parallel to the axis, so they cannot bias a height.
// Radii on the turned surfaces are circle fits over full horizontal sections
// (`scadmesh slice`), which average the facets out; a single cut reads a
// bore's *inscribed* radius, low by r*(1 - cos(pi/n)).
//
// Three things measured on this section are not turned features and are not
// carried here. A 0.003 mm wall at Ø13 spanning z 4..13 is one of the
// assembly export's zero-thickness internal shells. The dip to Ø24 across
// z 12.0..13.5 is the brad hole the cutting plane happens to pass through;
// it is drilled below as four discrete holes. A ring of vertices at z 17.250
// on the Ø27 wall is a tessellation seam rather than a step: the reference
// changes triangulation density across it, from 430 outline points below to
// 308 above, at one diameter and one area -- Ø27.000 and 572.397 mm2 are read
// on both sides -- so there is nothing there to model, and the ring stands as
// a 0.250 mm plane mismatch.
//
// A fourth is a slip in the original. The reference's funnel and Ø8.5 wire
// bore are not on the axis: circle fits at z 6.3, 6.5, 6.6, 6.7 and 6.9 all
// centre them on (-0.039, 0.138), 0.143 mm off it, while every turned surface
// around them fits the axis to 0.001 mm. It is a clearance hole for wire, so
// "revised" bores it concentric; "previous" keeps the measured offset
// (WIRE_OFFSET), which is what holds it inside its 0.15 mm dist gate. The funnel
// and bore are therefore one revolved cutter, not part of the body's profile.
//
// In "revised" the bearing fits take the PRESS clearance (diff_params.scad):
// the Ø12 MR128 seat grows and the Ø17 stub, which the 6703 in 710-001's
// pocket rides on, shrinks. The crown's Ø23 bore grows in crown_bore_fit().
//
// "revised" also moves the two shoulders that bear on a bearing's outer race:
//   - the wire bore, the MR128 seat's floor, and the sleeve bore, the shoulder
//     on Diff Body B's column 6703, are bored to shoulder_bore(); the
//     reference's Ø8.5 and Ø18 each reach the inner race;
//   - the sleeve's shoulder comes down to that 6703's far face. As measured it
//     stands at z 21.000, 0.423 mm inside the bearing. This part's apex is on
//     the axis crossing, so the face is Body B's seat carried across from it.
WIRE_R  = config == "previous" ? 4.250 : shoulder_bore(BRG_MR128) / 2;
SLEEVE_R = config == "previous" ? 9.000 : shoulder_bore(BRG_6703) / 2;
COL_FACE = config == "previous" ? 21.000
         : BEVEL_APEX_Z - (BODY_B_COL_SEAT + BRG_6703[2] - BODY_B_J4_YZ[1]);
STUB_TOP = 8.253;   // where the stub meets its flank: the 6703's room ends here

// For diff_assembly.scad, which `use`s this file and centres the 6703 between
// this part's bottom face and STUB_TOP.
function stub_top() = STUB_TOP;

WIRE_OFFSET = config == "previous" ? [-0.039, 0.138] : [0, 0];

// The funnel and the wire bore, revolved about their own axis: the funnel mouth
// 0.25 mm inboard of the Ø13 wall at z 4.5, the 45-degree funnel, and the bore
// up into the MR128 seat. Both ends reach past the faces they open into, into
// the Ø13 mouth below and the seat above.
WIRE_CUT = [
    [ 0.000,  4.400],
    [ 6.250,  4.400],
    [ 6.250,  4.500],   // step in to the funnel mouth, 0.25 mm wide
    [WIRE_R, 4.500 + 6.250 - WIRE_R],   // 45-degree funnel down to the wire bore
    [WIRE_R, 13.600],   // wire bore, Ø8.5 / Ø10
    [ 0.000, 13.600],
];

BODY_PROFILE = [
    [ 6.500,  4.000],   // bottom face, Ø13 bore mouth
    [ 6.500,  4.500],   // Ø13 wall -- the lip inside the bottom opening
    [ 0.000,  4.500],   // solid to the axis: WIRE_CUT takes the funnel and bore
    [ 0.000, 13.500],
    [ 6.000 + PRESS, 13.500],   // Ø12 MR128 seat
    [ 6.000 + PRESS, 17.000],
    [SLEEVE_R, 17.000],   // sleeve bore, Ø18 / Ø20
    [SLEEVE_R, COL_FACE],
    [12.000, COL_FACE],   // Ø24 mouth (buried: the crown's Ø23 bore is smaller)
    [12.000, 22.000],
    [13.500, 22.000],   // top face, outer
    [13.500, 11.000],   // Ø27 wall
    [12.900, 10.692],   // convex flank, stub-ward
    [12.292, 10.399],
    [11.677, 10.124],
    [11.054,  9.865],
    [10.424,  9.623],
    [ 9.789,  9.398],
    [ 9.135,  9.184],
    [ 9.000,  9.119],
    [ 8.877,  9.035],
    [ 8.767,  8.933],
    [ 8.674,  8.816],
    [ 8.599,  8.687],
    [ 8.544,  8.548],
    [ 8.511,  8.402],
    [ 8.500 - PRESS, STUB_TOP],
    [ 8.500 - PRESS,  4.000],   // Ø17 wire-guide stub
];

// The bottom lip, stated once because it is easy to lose in simplification:
// the Ø13 mouth is a straight wall from the bottom face to z 4.5, and the
// funnel starts 0.25 mm inboard of it. Sections read Ø13.000 (rms 0.0000) up
// to z 4.45 and the funnel at r 6.1998 by z 4.55; the funnel's 45 degrees
// extrapolate back to r 6.25 at z 4.5 exactly.

// Brad holes: four radial Ø1.5 holes on Ø27, floored at Ø24. The meridional
// section reads the hole at 0 degrees as a 1.496 mm tall notch spanning
// z 12.002..13.498 at r 12.000 -- a Ø1.5 bore centred at z 12.75, drilled to
// a radius of 12. The #680-001 brad (BRAD_D = 1.8) is larger, so it presses in.
//
// That 12.75 is the axis, and it is stated as BRAD_Z in diff_params.scad
// rather than here: 710-001 has to drill to the same line for a brad to reach
// this hole, and its own reference disagrees by 0.500 mm, so the two halves
// cannot each keep their own number. This measurement is the one BRAD_Z
// carries -- see there for why it is this half's and not the other's.
BRAD_HOLE_D = 1.5;
BRAD_FLOOR  = 12.0;     // drilled depth, as a radius
BRAD_A      = [0, 90, 180, 270];
assert(BRAD_D > BRAD_HOLE_D, "brad must be an interference fit in its hole");

// --------------------------------------------------------------- crown ----
// The blank the teeth stand on. Only the Ø23 bore is this part's own; the
// other three sides are the gear's parting, root and inner cones, taken from
// diff_bevel.scad rather than restated.
//
// The bore's bottom and the parting cone's foot are the same point: the cone
// r = z - 7 passes through (11.500, 18.500) exactly, which is what lets the
// crown's outer face be the surface 710-001 presses onto.
//
// That point is a knife edge and not a face: sections read the bore at
// Ø23.000 and the parting cone at Ø23.020 by z 18.51. In the reference it is
// nonetheless the heaviest plane in the file, 11088 vertices on that one
// edge, because the crown is a solid in its own right there. It is buried --
// probes at z 18.5 return material from r 9 to r 13.5, so the edge lies 2 mm
// inside the body -- and a merged model therefore cannot put a vertex on it.
// That absence is the largest mismatch a vertex-matching comparison of this
// part reports, 1.500 mm, and no change to the geometry can close it.
//
// Where the root cone dives inside the inner cone, at (11.985, 25.338), the
// teeth part company with the blank -- and the slots between them therefore
// have no floor. Sections return one lobed ring up to z 25.30 and 20 separate
// prongs from z 25.32, which is that crossing. Reading the transition as a flat
// slot floor -- which loop counting alone invites, since a lobed ring is still
// a single loop -- left an earlier revision with a full-radius ring wherever
// the teeth should have been separated, wrong by 1.9 mm at the worst point.
CROWN_BORE_D = BRG_6703[1];     // Ø23, the 6703 outer race
CROWN_Z0     = 18.500;          // crown's bottom face, on the parting cone
CROWN_BLANK  = [
    [CROWN_BORE_D / 2, CROWN_Z0],
    bevel_pt(BEVEL_SPLIT_ROOT),     // up the parting cone to the tooth roots
    bevel_pt(BEVEL_INNER_ROOT),     // in along the root cone
    cone_pt(BEVEL_INNER, bevel_z(BEVEL_INNER, CROWN_BORE_D / 2)
                         + BEVEL_APEX_Z),   // in along the inner cone, to bore
];
assert(abs(bevel_r(BEVEL_SPLIT, CROWN_Z0 - BEVEL_APEX_Z) - CROWN_BORE_D / 2)
       < 0.01, "the crown's bottom face is not on the parting cone");

// The bevel: the blank, plus this half's twenty teeth. BEVEL_ENVELOPE_INNER is
// bounded outside by the parting cone, so what it keeps is exactly what
// 710-001's envelope does not.
module crown() {
    rotate_extrude() polygon(CROWN_BLANK);
    up(BEVEL_APEX_Z) bevel_crown(BEVEL_ENVELOPE_INNER);
}

// The crown bore's PRESS clearance, cut rather than drawn into CROWN_BLANK so
// the blank's foot stays on the parting cone. The body fills the bore below
// COL_FACE, where the 6703's outer race bears, so the cut starts there and
// runs to where the inner cone closes the bore.
CROWN_BORE_SPAN = [COL_FACE, CROWN_BLANK[3][1]];

module crown_bore_fit()
    if (PRESS > 0)
        up(CROWN_BORE_SPAN[0]) cylinder(d = fit_bore(CROWN_BORE_D, PRESS),
                                        h = CROWN_BORE_SPAN[1] - CROWN_BORE_SPAN[0] + epsilon);

module split_gear_bottom() {
    difference() {
        union() {
            rotate_extrude() polygon(BODY_PROFILE);
            crown();
        }
        crown_bore_fit();
        translate(WIRE_OFFSET) rotate_extrude() polygon(WIRE_CUT);
        if (config == "previous") for (a = BRAD_A)
            zrot(a) up(BRAD_Z) right(BRAD_FLOOR) yrot(90)
                cyl(d = BRAD_HOLE_D, h = BEVEL_OD / 2 - BRAD_FLOOR, anchor = BOTTOM);
        // "revised": the split lock's four 90 deg seats (diff_params.scad,
        // SPLIT LOCK), each offset from its screw so that the cone point
        // turns this half against the Top as it is driven in.
        else split_lock_seats();
    }
}

split_gear_bottom();
