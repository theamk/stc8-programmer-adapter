// enclosure for "stc8-programmer-adapter" PCB

// origin is on the top-left corner, top side of bottom wall
INNER_X = 73 + 0.5;    // PCB is 72.77mm
INNER_Y = 24.1 + 0.5;  // PCB is 24.13mm
INNER_Z = 5;    // bottom of PCB to bottom of box - shallow, we only have pins there
EXTERNAL_Z = 5; // extra height above PCB level, includes PCB thickness

// If you got the wrong USB board, it will stick out at the back
// Set this to non-zero value to add more space here (4mm is a good value)
EXTRA_XNEG = 0;

// Width of slot on Y axis (that's USB port on one side, output pins on other)
Y_SLOT_W = 12;

MNTSLOT_Z = 2; //  PCB thickness, measured 1.5
MNTSLOT_XY = 2;

// mounting hole offsets from sides
MNT_OFFS_X = 2.1;
MNT_OFFS_Y = 2.1;

WALL = 2;

// main body
difference() {
    // main body. 
    translate([-WALL - EXTRA_XNEG, -WALL, -WALL])
    cube([INNER_X + EXTRA_XNEG + 2 * WALL, INNER_Y + 2 * WALL, INNER_Z + EXTERNAL_Z + WALL]);
    
    // inner space
    translate([-EXTRA_XNEG, 0, 0])
        cube([INNER_X + EXTRA_XNEG, INNER_Y, INNER_Z + EXTERNAL_Z + 10]);

    // y slot, PCB side
    translate([-10, (INNER_Y - Y_SLOT_W)/2, INNER_Z - 5])
        cube([20, Y_SLOT_W, 20]);
        
    // y slot, contacts side
    translate([INNER_X - 10, (INNER_Y - Y_SLOT_W)/2, INNER_Z])
        cube([20, Y_SLOT_W, 20]);
        
}

// at the output side, mounting blocks for screws
for (oy=[0, 1])
    translate([INNER_X, oy * INNER_Y, 0])
    scale([-1, oy ? -1 : 1, 1])
    difference() {
        translate([-0.01, -0.01, 0])
        cube([MNT_OFFS_X+WALL, MNT_OFFS_Y+WALL, INNER_Z]);
        
        // screw holes for 2mm screws
        translate([MNT_OFFS_X, MNT_OFFS_Y, 1])
        cylinder(d=1.7, h=30, $fn=10);
    }


// one the USB side, make a slot, so there is no need for screw
for (oy=[0, 1])
    translate([-EXTRA_XNEG, oy * INNER_Y, 0])
    scale([1, oy ? -1 : 1, 1]) {
    cube([WALL + MNTSLOT_XY + EXTRA_XNEG, WALL + MNTSLOT_XY, INNER_Z]);
    translate([0, 0, INNER_Z + MNTSLOT_Z])
        cube([WALL+ MNTSLOT_XY + EXTRA_XNEG, WALL + MNTSLOT_XY, EXTERNAL_Z - MNTSLOT_Z]);
}

    
    