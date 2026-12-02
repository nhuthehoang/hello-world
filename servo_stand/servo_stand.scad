// Dual SG90 (9g micro servo) stand - servos sit upright, shaft up, tabs rest on top.
// Units: mm. Print as-is (flat bottom), no supports needed.
clr   = 0.3;           // fit clearance per side; tune for your printer
bw    = 22.6 + 2*clr;  // servo body length
bd    = 12.2 + 2*clr;  // servo body width
tabL  = 32.5;          // overall length incl. mounting tabs
holeS = 27.8;          // screw hole spacing
wall  = 4;
floor_t = 2;
pocket  = 16;          // depth from top to pocket floor (tabs rest on the top face)
H     = floor_t + pocket;
gap   = 4;             // wall between the two servos
L     = tabL + 4;      // block length (tabs fully supported)
W     = 2*bd + gap + 2*wall;
slot_w = 8; slot_h = 10;

difference() {
  cube([L, W, H]);
  for (i=[0,1]) {
    y0 = wall + i*(bd+gap);
    // servo body pocket
    translate([(L-bw)/2, y0, floor_t]) cube([bw, bd, pocket+1]);
    // wire exit slot through the +X end wall
    translate([(L+bw)/2-1, y0+(bd-slot_w)/2, floor_t]) cube([wall+2, slot_w, slot_h]);
    // 2 mm pilot holes for tab screws
    for (s=[-1,1])
      translate([L/2+s*holeS/2, y0+bd/2, H-6]) cylinder(d=1.8, h=7, $fn=24);
  }
}
