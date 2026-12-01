// Wall case for a Waveshare 7.5" V2 e-paper + XIAO ePaper Display Board EE04
// + 606090 LiPo (6 x 60 x 90 mm, 4000 mAh). Same construction as the bus display
// case (snap-fit lid, board on posts, flexure button), scaled to the 7.5" panel.
//
// Everything is stacked:
//   front plate | panel | EE04 (components towards the panel) | foam | battery | lid
// The panel sits in a frame of `frame` mm on all sides; the board's I/O edge is
// against the bottom wall, its lower posts stand in the frame below the panel.
//
// Printed parts:
//   front  : tray with window, panel pocket, board posts, button flexure (print face down)
//   back   : lid with six snap tabs (print outer face down, already flipped)
//   back_keyhole : same lid with two keyholes, hangs on nails/screws without the cradle
//   cradle : optional wall bracket, the case slides in from the top (print base down)
//
// Coordinates: X/Y as seen from the BACK with the lid removed, origin at the
// bottom-left outer corner. y = 0 is the bottom edge (USB-C, switch, button).
// z = 0 is the front face, the lid sits on top at z = tray_h.
//
// Panel values: Waveshare "7.5inch e-Paper V2 Specification", mechanical drawing.
// Board values: Seeed's STEP model "XIAO ePaper Display Board EE04 v2".
//
// The panel's FPC tail is only 24 mm long and the EE04's 24-pin connector sits
// on the board edge opposite USB-C/switch/buttons, so the panel connects through
// a 24-pin 0.5 mm FFC extension (adapter + ~10 cm cable).

/* [Part] */
part = "assembly"; // [assembly, open, front, back, back_keyhole, cradle]

/* [Panel: Waveshare 7.5" V2 raw panel] */
panel_w = 170.2;
panel_h = 111.2;
panel_t = 1.18;
aa_w = 163.2;        // active area
aa_h = 97.92;
aa_left = 3.5;       // active area offset from left/right panel edge
aa_bottom = 9.78;    // active area offset from bottom (FPC) panel edge (top: 3.5)
fpc_from_left = 73.03; // FPC tail (22.04 wide) offset from panel edge, view side unclear in the drawing
fpc_tail_w = 22.04;
window_margin = 0.5; // window is this much larger than the active area per side
window_chamfer = 0.8;

/* [Case] */
frame = 8.0;         // outer edge to panel pocket, all sides (holds the lower board posts)
clr = 0.3;           // panel pocket clearance per side
wall = 1.6;          // left, right and top wall
wall_bot = 2.0;      // bottom wall (cut-outs, button flexure)
front_t = 1.2;
lid_t = 2.0;
corner_r = 4;
edge_chamfer = 0.6;  // front edge

/* [Battery: 606090 LiPo, 6 x 60 x 90 mm] */
batt_l = 90;
batt_w = 60;
batt_t = 6;
batt_clr = 0.3;
foam_t = 1.5;            // foam between PCB back and battery, clears the jumper pins (1 mm)
wire_room = 3.1;         // right end (seen from the back): PCM, wires
guide_h = 4;             // ribs on the lid around the cell, so it can't shift
guide_t = 1.2;
guide_stub = 6;          // right end: only corner stubs, the wires leave in between

/* [Board: XIAO ePaper Board EE04] */
board_len = 80.0;
board_wid = 41.23;
pcb_t = 1.51;
comp_h = 5.59;           // tallest part above the PCB front (battery JST, side entry)
board_cx = 42.5;         // board centre, case X
edge_in = 0.9;           // PCB I/O edge to the bottom wall's inner face
board_holes = [[-37.46, -18.14], [37.45, -18.14], [-37.46, 18.06]]; // [along, across]; the 4th sits over the panel
post_d = 4.6;            // holes are clear of parts up to r = 2.6
pin_d = 2.0;             // locating pin into the 2.5 mm hole
pin_h = 1.2;
usb_along = 25.64;       // XIAO USB-C
usb_up = 4.3;            // centre height above the PCB back
usb_w = 10;
usb_h = 4.4;
switch_along = -29.68;   // battery ON/OFF slide switch
switch_up = 3.4;
switch_w = 7;
switch_h = 4;
key_along = 8.40;        // silkscreen KEY1 = GPIO2, wakes the display
reset_along = -19.57;    // RESET -> pin hole
key_up = 3.3;            // button actuator height above the PCB back (checked on the board)
key_tongue_w = 5;
key_tongue_t = 1.0;
key_tongue_l = 12;       // hinge towards the lid, free end towards the front
key_slot = 0.6;
key_stick = 0.46;        // the plunger sticks out this much past the PCB edge (checked)
key_gap = 1.0;           // plunger to tongue, so the board slides in past it
reset_d = 2;
show_board_model = true; // assembly view: import ref/ee04.stl

/* [FPC extension adapter (24-pin 0.5 mm)] */
adapter_w = 20;
adapter_l = 12;
adapter_h = 3.2;
adapter_from_edge = 8;   // the folded FPC tail plugs in about here

/* [Snap tabs on the lid] */
tab_w = 8;
tab_t = 0.9;             // thinner than the bus case: the bigger hook needs more flex
tab_len = 6;
tab_hook = 0.8;          // 0.5 was too little to hold the 7.5" case
tab_side_from_end = 30;  // left/right wall: tab centres from the bottom/top outer edge
tab_top_spacing = 100;   // top wall: distance between the two tabs

/* [Pressure pads: lid -> PCB back where the battery doesn't reach] */
pad_size = 6;
pad_foam = 1.0;

/* [Wall cradle] */
cradle_t = 2;
cradle_rail = 1.6;
cradle_lip = 1.6;        // overlap over the front face edges
cradle_clr = 0.3;
cradle_screw_spacing = 100;

/* [Keyhole lid: nails or screws, shank up to 3.5 mm, head 5-8 mm] */
keyhole_spacing = 100;
keyhole_y_from_top = 28;  // entry hole centre; the slot runs up from there
keyhole_head_d = 8.5;
keyhole_shank_d = 3.6;
keyhole_slot = 10;
keyhole_collar = 2.0;     // ring around the head pocket, stiffens the lid
keyhole_collar_h = 3.0;   // open towards the inside: no bridge when printing

$fn = 48;

// ---------- derived ----------
outer_w = 2 * frame + panel_w + 2 * clr;
outer_h = 2 * frame + panel_h + 2 * clr;
ix = outer_w - 2 * wall;
iy = outer_h - wall - wall_bot;
panel_x0 = frame + clr;
panel_y0 = frame + clr;
panel_z1 = front_t + panel_t;
pcb_front_z = panel_z1 + comp_h + 0.3;
pcb_back_z = pcb_front_z + pcb_t;
batt_z = pcb_back_z + foam_t;
tray_h = batt_z + batt_t + 0.3;
depth = tray_h + lid_t;

board_cy = wall_bot + edge_in + board_wid / 2;
key_z = pcb_back_z - key_up;
// battery behind the board, right of the switch legs; wires at its right end
batt_x = board_cx + switch_along + switch_w / 2 + 2 + guide_t + batt_clr;
batt_y = wall_bot + edge_in + 1;
pads = [[board_cx - 33, board_cy + 4], [board_cx - 33, board_cy + 15]];
// extension adapter where the folded FPC tail ends
adapter_pos = [panel_x0 + fpc_from_left + fpc_tail_w / 2 - adapter_w / 2 + 2, panel_y0 + adapter_from_edge];
// window over the active area
win = [panel_x0 + aa_left - window_margin, panel_y0 + aa_bottom - window_margin,
       aa_w + 2 * window_margin, aa_h + 2 * window_margin];
// snap tabs: [x, y, angle]; the hook points outwards along the local +x
tabs = [
  [wall + 0.05, tab_side_from_end, 180], [wall + 0.05, outer_h - tab_side_from_end, 180],
  [outer_w - wall - 0.05, tab_side_from_end, 0], [outer_w - wall - 0.05, outer_h - tab_side_from_end, 0],
  [outer_w / 2 - tab_top_spacing / 2, outer_h - wall - 0.05, 90], [outer_w / 2 + tab_top_spacing / 2, outer_h - wall - 0.05, 90],
];
keyholes = [for (s = [-1, 1]) [outer_w / 2 + s * keyhole_spacing / 2, outer_h - keyhole_y_from_top]];

echo(str("Outer size: ", outer_w, " x ", outer_h, " x ", depth, " mm"));
echo(str("Front view: window x ", outer_w - win[0] - win[2], " y ", win[1], " w ", win[2], " h ", win[3],
         ", top margin ", outer_h - win[1] - win[3],
         ", depth of USB-C/key/switch centre: ", pcb_back_z - usb_up, " / ", key_z, " / ", pcb_back_z - switch_up));
for (h = board_holes) if (board_cy + h[1] + post_d / 2 > panel_y0 - clr && board_cx + h[0] + post_d / 2 > panel_x0 - clr)
  echo("WARNING: a board post reaches into the panel pocket");
assert(key_z - 1.8 + key_tongue_l < tray_h - 0.5, "button tongue doesn't fit below the lid");
assert(batt_x + batt_l + batt_clr + wire_room < outer_w - wall && batt_y + batt_w < outer_h - wall, "battery doesn't fit");

// ---------- helpers ----------
module rbox(w, h, d, r) {
  linear_extrude(d) offset(r) offset(-r) square([w, h]);
}

// rounded slot through the bottom wall (y = 0), centred at x / z
module wall_slot(x, z, w, h) {
  translate([x, -1, z]) rotate([-90, 0, 0])
    linear_extrude(wall_bot + 2) offset(min(h, w) / 2 - 0.01) offset(-(min(h, w) / 2 - 0.01))
      square([w, h], center = true);
}

// ---------- front tray ----------
module shell() {
  c = edge_chamfer;
  hull() {
    translate([c, c, 0]) rbox(outer_w - 2 * c, outer_h - 2 * c, 0.01, corner_r - c);
    translate([0, 0, c]) rbox(outer_w, outer_h, tray_h - c, corner_r);
  }
}

module window() {
  c = window_chamfer;
  hull() {
    translate([win[0] - c, win[1] - c, -0.01]) cube([win[2] + 2 * c, win[3] + 2 * c, 0.01]);
    translate([win[0], win[1], c]) cube([win[2], win[3], 0.01]);
  }
  translate([win[0], win[1], -0.01]) cube([win[2], win[3], front_t + 0.02]);
}

// Ribs around the panel pocket: top, left and right; two short stubs at the
// bottom, the FPC tail leaves in between.
module panel_ribs() {
  rib = 0.8;
  x0 = frame; x1 = outer_w - frame;
  y0 = frame; y1 = outer_h - frame;
  translate([0, 0, front_t]) {
    translate([x0 - rib, y1, 0]) cube([x1 - x0 + 2 * rib, rib, panel_t]);
    translate([x0 - rib, y0, 0]) cube([rib, y1 - y0, panel_t]);
    translate([x1, y0, 0]) cube([rib, y1 - y0, panel_t]);
    for (x = [x0 + 2, x1 - 22]) translate([x, y0 - rib, 0]) cube([20, rib, panel_t]);
  }
}

module board_posts() {
  for (h = board_holes) translate([board_cx + h[0], board_cy + h[1], front_t - 0.01]) {
    cylinder(d = post_d, h = pcb_front_z - front_t + 0.01);
    cylinder(d = pin_d, h = pcb_front_z - front_t + pin_h);
  }
}

// flexure button in the bottom wall: U-slot open towards the front, the tongue
// hinges near the lid and its free end presses the side button
module key_cut(x) {
  z0 = key_z - 1.8;                // free end
  z1 = z0 + key_tongue_l;          // hinge
  hw = key_tongue_w / 2;
  y1 = wall_bot + edge_in - key_stick - key_gap;   // tongue's inner face
  translate([0, -1, 0]) {
    translate([x - hw - key_slot, 0, z0 - key_slot]) cube([key_slot, wall_bot + 2, z1 - z0 + key_slot]);
    translate([x + hw, 0, z0 - key_slot]) cube([key_slot, wall_bot + 2, z1 - z0 + key_slot]);
    translate([x - hw - key_slot, 0, z0 - key_slot]) cube([key_tongue_w + 2 * key_slot, wall_bot + 2, key_slot]);
  }
  // thin the tongue from outside and set it back from the inner face
  translate([x - hw, -1, z0]) cube([key_tongue_w, 1 + y1 - key_tongue_t, z1 - z0]);
  translate([x - hw, y1, z0]) cube([key_tongue_w, wall_bot - y1 + 0.01, z1 - z0]);
}

// windows in the walls for the lid's snap hooks (push a pin in to release)
module tab_windows() {
  zt = tray_h - tab_len;
  for (t = tabs) translate([t[0], t[1], 0]) rotate([0, 0, t[2]])
    translate([-1, -tab_w / 2 - 0.5, zt - 0.3]) cube([wall + 2, tab_w + 1, 1.6 + 0.4]);
}

module front() {
  difference() {
    union() {
      difference() {
        shell();
        translate([wall, wall_bot, front_t]) rbox(ix, iy, tray_h, 0.5);
      }
      panel_ribs();
      board_posts();
    }
    window();
    wall_slot(board_cx + usb_along, pcb_back_z - usb_up, usb_w, usb_h);
    wall_slot(board_cx + switch_along, pcb_back_z - switch_up, switch_w, switch_h);
    key_cut(board_cx + key_along);
    translate([board_cx + reset_along, -1, key_z]) rotate([-90, 0, 0]) cylinder(d = reset_d, h = wall_bot + 2);
    tab_windows();
  }
}

// ---------- back lid (modelled in assembly position) ----------
// tab hanging from the lid along a wall's inner face; hook pointing to local +x:
// flat face towards the lid, 45 deg lead-in towards the front
module snap_tab() {
  zt = tray_h - tab_len;
  translate([-tab_t, -tab_w / 2, zt]) cube([tab_t, tab_w, tab_len + 0.01]);
  translate([0, tab_w / 2, 0]) rotate([90, 0, 0]) linear_extrude(tab_w)
    polygon([[0, zt], [tab_hook, zt + tab_hook], [tab_hook, zt + 1.6], [0, zt + 1.6]]);
}

// slot shape: entry hole at p, slot running up (+y) by keyhole_slot
module keyhole_slot_2d(p, d) {
  hull() { translate(p) circle(d = d); translate(p + [0, keyhole_slot]) circle(d = d); }
}

module back_assembled(with_keyholes = false) {
  difference() {
    union() {
      lid_body();
      if (with_keyholes) for (p = keyholes) translate([0, 0, tray_h - keyhole_collar_h])
        linear_extrude(keyhole_collar_h + 0.01) keyhole_slot_2d(p, keyhole_head_d + 0.5 + 2 * keyhole_collar);
    }
    if (with_keyholes) for (p = keyholes) {
      // through the lid plate: entry hole + slot
      translate([0, 0, tray_h - 0.01]) linear_extrude(lid_t + 0.02) {
        translate(p) circle(d = keyhole_head_d);
        keyhole_slot_2d(p, keyhole_shank_d);
      }
      // room for the head to slide up behind the plate
      translate([0, 0, tray_h - keyhole_collar_h - 0.01]) linear_extrude(keyhole_collar_h + 0.02)
        keyhole_slot_2d(p, keyhole_head_d + 0.5);
    }
  }
}

module lid_body() {
  translate([0, 0, tray_h]) rbox(outer_w, outer_h, lid_t, corner_r);
  for (t = tabs) translate([t[0], t[1], 0]) rotate([0, 0, t[2]]) snap_tab();
  // ribs around the cell: long sides and left end, corner stubs at the wire end
  gx0 = batt_x - batt_clr - guide_t;
  gx1 = batt_x + batt_l + batt_clr;
  gy0 = batt_y - batt_clr - guide_t;
  gy1 = batt_y + batt_w + batt_clr;
  translate([0, 0, tray_h - guide_h]) {
    for (y = [gy0, gy1]) translate([gx0, y, 0]) cube([gx1 - gx0 + guide_t, guide_t, guide_h + 0.01]);
    translate([gx0, gy0, 0]) cube([guide_t, gy1 - gy0 + guide_t, guide_h + 0.01]);
    for (y = [gy0, gy1 + guide_t - guide_stub]) translate([gx1, y, 0]) cube([guide_t, guide_stub, guide_h + 0.01]);
  }
  // hold the board's left end down (foam between pad and PCB)
  for (p = pads) translate([p[0] - pad_size / 2, p[1] - pad_size / 2, pcb_back_z + pad_foam])
    cube([pad_size, pad_size, tray_h - pcb_back_z - pad_foam + 0.01]);
}

// ---------- wall cradle (modelled in assembly position, behind the lid) ----------
module cradle_assembled() {
  c = cradle_clr;
  r = cradle_rail;
  x0 = -c - r; x1 = outer_w + c + r;
  zb = depth + c;                                  // case back + play
  difference() {
    union() {
      // base plate: frame + middle bar with the screws
      translate([x0, 0, zb]) difference() {
        cube([x1 - x0, outer_h, cradle_t]);
        translate([12, 10, -1]) cube([x1 - x0 - 24, outer_h / 2 - 16, cradle_t + 2]);
        translate([12, outer_h / 2 + 6, -1]) cube([x1 - x0 - 24, outer_h / 2 - 16, cradle_t + 2]);
      }
      // side rails with a front lip, open at the top
      for (x = [x0, outer_w + c]) translate([x, 0, -c]) cube([r, outer_h, zb + c + 0.01]);
      for (s = [0, 1]) {
        lx = s == 0 ? x0 : outer_w + c - cradle_lip;
        translate([lx, 0, -c - 1.2]) cube([r + cradle_lip, outer_h, 1.2]);
      }
      // corner stops at the bottom, clear of the switch and the USB-C
      for (x = [x0, outer_w - 8]) translate([x, -c - 1.6, -c - 1.2]) cube([8 + c + r, 1.6, zb + c + 1.2 + 0.01]);
    }
    for (s = [-1, 1]) translate([outer_w / 2 + s * cradle_screw_spacing / 2, outer_h / 2, zb - 0.01]) {
      cylinder(d = 4.2, h = cradle_t + 0.1);
      cylinder(d1 = 8.4, d2 = 4.2, h = 2.1);   // countersunk, head flush on the case side
    }
  }
}

// ---------- dummies for the assembly view ----------
module dummies(with_battery = true) {
  color("white", 0.7) translate([panel_x0, panel_y0, front_t]) cube([panel_w, panel_h, panel_t]);
  // folded FPC tail + extension adapter
  color("orange", 0.6) translate([panel_x0 + fpc_from_left, panel_y0 - 1.6, panel_z1])
    cube([fpc_tail_w, adapter_from_edge + 1.6 + 2, 0.3]);
  color("darkgreen", 0.7) translate([adapter_pos[0], adapter_pos[1], panel_z1]) cube([adapter_w, adapter_l, adapter_h]);
  // board: STEP model coordinates have the PCB centred at the origin, I/O edge at -x, components +z
  if (show_board_model)
    color("green") multmatrix([[0, 1, 0, board_cx], [1, 0, 0, board_cy], [0, 0, -1, pcb_back_z], [0, 0, 0, 1]])
      import("ref/ee04.stl");
  else
    color("green", 0.6) translate([board_cx - board_len / 2, board_cy - board_wid / 2, pcb_front_z]) cube([board_len, board_wid, pcb_t]);
  if (with_battery) {
    color("yellow", 0.5) translate([batt_x, batt_y, pcb_back_z]) cube([board_cx + board_len / 2 - batt_x - 2, board_wid - 4, foam_t]);
    color("silver", 0.6) translate([batt_x, batt_y, batt_z]) cube([batt_l, batt_w, batt_t]);
    // where the XIAO's FPC antenna goes: on the lid, top right, away from the battery
    // (below the right keyhole)
    color("cyan", 0.4) translate([outer_w - 60, outer_h - 60, tray_h - 0.3]) cube([40, 20, 0.3]);
  }
}

// ---------- output ----------
if (part == "front") {
  front();
} else if (part == "back") {
  translate([0, outer_h, depth]) rotate([180, 0, 0]) back_assembled();
} else if (part == "back_keyhole") {
  translate([0, outer_h, depth]) rotate([180, 0, 0]) back_assembled(with_keyholes = true);
} else if (part == "cradle") {
  translate([0, 0, depth + cradle_clr + cradle_t]) rotate([180, 0, 0]) cradle_assembled();
} else if (part == "open") {  // board layer, battery left out
  color("dimgray") front();
  dummies(with_battery = false);
} else if (part == "assembly") {
  color("dimgray") front();
  color("lightgray", 0.8) translate([0, 0, 20]) back_assembled();
  dummies();
}
