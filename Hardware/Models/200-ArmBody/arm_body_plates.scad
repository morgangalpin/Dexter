// The Arm Body's lug plates: the z span of each of the belt directors' plates (#200-001, columns A to D),
// and the two stage-1 belt lanes between them. 200-001_ArmBody.scad includes it and owns why each value is
// what it is (its header, "The lug columns" and "The lanes"); the assemblies `use` it for arm_body_lanes(),
// which sets the External Gear's motor pulleys on the lanes (../500-ExternalGear/exgear_assembly.scad) and
// D's idler on the lower one (armbody_assembly.scad).
//
// It uses no BOSL2, so an assembly can `use` it without BOSL2's overrides of the built-ins, which
// 200-001_ArmBody.scad would bring in.

C_BOSS   = [55.650, 57.650, 9.920];         // below z [1], C's lower plate is a 45° cone about C,
                                            //   R[2] at z [0]

// Plate z spans, and each column's hole as [z, radius] steps from the bottom up.
PLATES = [
    // column, z bottom, z top
    ["A", 55.750, 60.250], ["A", 77.250, 82.750],
    ["B", 65.750, 70.250], ["B", 77.250, 82.750],
    ["C", 55.650, 60.250], ["C", 68.250, 72.350],
    ["D", 55.650, 60.250], ["D", 68.250, 70.250]];
LANE_DROP = 1.300;                          // revised: the lower lane's drop, and the plates' that bound it
C_FLOOR  = C_BOSS[0] - LANE_DROP;           // revised: C's lower plate's underside, on its fill
D_FLOOR  = PLATES[6][1] - LANE_DROP;        // revised: D's lower plate's underside, on its fill
A_OPEN_Z = C_FLOOR;                         // revised: A's pocket opens at C's lower plate face
B_OPEN_Z = 65.050;                          // revised: B's lower plate and pocket open here
B_WIDEN  = 0.500;                           // revised: each of B's plates stands back this from the upper lane, and
                                            //   B's and C's upper pockets rise it, C's upper plate's top with them
WEB_Z  = [60.250, 68.250];                  // C's and D's webs
D_REVISED = [58.650, 67.250, 69.250];       // revised: D's lower plate's top, upper plate's bottom and top
// The z span each plate is drawn over: in previous C's lower plate stands on its cone from C_BOSS[1]; in
// revised B's lower plate opens at B_OPEN_Z and both of B's plates stand back B_WIDEN from the upper lane,
// A's lower plate and both of C's drop LANE_DROP with the lower lane, C's upper plate's top rising B_WIDEN
// again, and D's plates take D_REVISED, the lower one on D_FLOOR.
function drops(p) = p[0] == "C" || (p[0] == "A" && p[1] < WEB_Z[0]);
function plate_span(p, cfg) =
    cfg == "previous" ? (p[0] == "C" && p[1] == C_BOSS[0] ? [C_BOSS[1], p[2]] : [p[1], p[2]])
  : p[0] == "B" ? (p[1] < WEB_Z[1] ? [B_OPEN_Z, p[2] - B_WIDEN] : [p[1] + B_WIDEN, p[2]])
  : p[0] == "D" ? (p[1] < WEB_Z[0] ? [D_FLOOR, D_REVISED[0]] : [D_REVISED[1], D_REVISED[2]])
  : p[0] == "C" && p[1] > WEB_Z[0] ? [p[1] - LANE_DROP, p[2] - LANE_DROP + B_WIDEN]
  : drops(p) ? [p[1], p[2]] - [LANE_DROP, LANE_DROP]
  : [p[1], p[2]];
// The stage-1 belt lanes, lower and upper: the middle of the shank each belt runs on, between C's plates and
// between B's. D's idler is centred on the lower one (200-001_ArmBody.scad asserts it).
function arm_body_lanes(cfg = "revised") = [for (i = [4, 2]) (plate_span(PLATES[i], cfg)[1] + plate_span(PLATES[i + 1], cfg)[0]) / 2];
// The upper lane's gap: B's lower plate's top and upper plate's underside.
function arm_body_upper_gap(cfg = "revised") = [plate_span(PLATES[2], cfg)[1], plate_span(PLATES[3], cfg)[0]];
