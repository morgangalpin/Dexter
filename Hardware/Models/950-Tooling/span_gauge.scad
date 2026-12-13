// span_gauge.scad — what the three span gauges share (SpanGauge_L2, SpanGauge_ExGear, SpanGauge_L3;
// specs/008.1, CR-3A21). Each gauge is a bar laid beside a tube, level with its axis, whose two end
// faces set the distance between the datum part the tube bottoms in and the part that slides on its
// far end, before that end is clamped.
//
// FRAME, each gauge's: the bar along +X from x = 0, the datum end's face; +Y away from the tube's axis
// (y = 0); its mid-height on z = 0. Each gauge draws its plan in (x, y) and extrudes it here.
//
// The measuring faces are drawn line to line with the faces they meet; GAUGE_CLEAR is only where a bar
// passes a part. PRINT: on its side, z = -GAUGE_H/2 down, its length along the bed's X.

use <../200-ArmBody/tube_collar.scad>

GAUGE_H     = 8.000;     // the bar's height, about the tube's axis
GAUGE_W     = 6.100;     // its width beside a C-504 tube
GAUGE_CLEAR = 0.400;

// The bar beside a C-504 tube in tube_collar.scad's collars: its inner face, clear of the sleeves, and
// its ends on the flanges.
function collar_bar_y() = tube_collar_sleeve_half() + GAUGE_CLEAR;
function collar_flange_bearing() = tube_collar_flange_half_w() - collar_bar_y();

module gauge_extrude() translate([0, 0, -GAUGE_H / 2]) linear_extrude(GAUGE_H) children();
