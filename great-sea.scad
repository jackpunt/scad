use <mylib.scad>;
// Organizer for GreatSeas box and components
// nine and half ship upgrade market holders
// four player component boxes: 
// --  action(6) & combat(16+8) cards, ships/dudes (29+2), point-markers, trade posts, ship-class & fleet tiles
// temple risers?, coin tray, wood tray, worker/damage/stat tray, "special action" (temple) cards


p = .001;
pp = 2 * p;
t0 = 1;
f = .18;      // fudge for physical clearance
f1 = .1;      // fudge for display
t2 = 2*t0;    // 2 walls
t3 = 2*t0;
ty = 1.5 * t0;   // neutral box y-wall thickness
tr0 = [0, 0, 0];
rb = 2;          // roundedBox corner radius

sample = false;  // true to print mini-box

cbw = 140;       // combat board
cbh = 100;
cbz = 8;         // 4 * tilez

mapz = 11.5 + 2; // map thickness reduces availablbe box depth + rule book

// box size and placement constraint (3x4 grid in square box)
boxy = 219.4;    // internal XY-dim of cardboard box (components must fit within)
boxz = 64 - mapz;    // internal height of cardboard box (components must fit within)

// Garphill 54x86 cards
w00 = sample ? 27 : 54;  // official card size [short dimension]
h00 = sample ? 42 : 86;  // official card size [long dimension]

ds = 12;       // dice size

t00 = 8/24;    // = .333mm card thickness: sleeves 60 mics = .06 mm ==> .393 == .4 with sleeves?
t01 = .440;    // = .33 + .6 mm; thickness when stacking sleeved cards (compressed) TBD when sleeve arrive.

// width of card with sleeves (56) 88x56
w0 = w00+2;
// height of card with sleeves (88)
h0 = h00+2;
// stack of Player Cards:
npc = 30;    // number of player cards
z0 = (npc+2) * t01;

pdw = 216;   // playerBoard-x-width: 4 residual
pdh = 133;   // playerBoard-y-height: 87 residual (< 88 sleeve)
pdz = 21;    // playerBoard-z
pdo = (boxy-pdw)/2;     // player board offset (in view)

dw = 2.0;        // fort/ship external wedge size
bz0 = 1.5;       // taperBox base thickness

tilez = 2;       // thickness of cardboard stock (1.78)
tilez9 = tilez * 9.1;  // stack of 9 tiles
tilezb = tilez9 + bz0; // height of fort/ship holders
lidz = 1;        // thickness of neutralLid
lidf = 1.4;      // extend lidz for cutting slot
lidc = 1.4;      // overhang 'clip' above lid

// size of neutral box:
ntx = sample ? 30 : boxy ;  // x-size of box
nty = sample ? 20 : pdh;  // y-size of box 
ntz0 = (sample ? 1 : tilezb) + t0 + .1;    // to interior/bottom of lid
ntzl = ntz0 + lidf;         // top of 'lid'
ntz  = ntzl + lidc;  // z-size of box (incl: lid & overhang) 
echo("ntx, nty, ntz0, ntzl, ntz =", [ntx, nty, ntz0, ntzl, ntz], "tilezb =", tilezb, "boxz =", boxz );
echo("pdz+ntzl+cbz : boxz", pdz+ntzl+cbz-.1, boxz); // -.1 lid squish --> ~.6
psz0 = ntz0 - 1.0 - f1;   // z-size of nested box

// PlayerBox: cardSection
csh = w0 + t2 + 4 * t0;  // t0 fudge around card (62)
csw = h0 + t2 + 4 * t0;  // cardSection (94)

// Note: left & bottom end-cap are embedded in tray wall
ctpw = 4;
ctph = 4;
cardTrayw = w0 + ctpw;  // 2 endcaps + 3 gaps; balance with h0 sleeve size
cardTrayh = h0 + ctph;  // 

combatt = 5;    // thickness of combat status disks
combatd = 18;   // diameter of combat status disks (10 of them)
damaged = 8;    // x, y, z dimension of orange cube. (12 of them)
templed = 19;   // diameter of Temple disks
workerd = 22;   // height of worker meeple

nTemple = 6;
nTempleCards = 24;        // number of 'special' action cards (4 x nTemples)
cardz = t01 * (nTempleCards + 4);

module vol(dxyz, label = "vol: ") {
  echo(str(label, "psx, psy, psz = ", dxyz, " vol=", prod(dxyz) / 1000));
}

// (w0 x h0) sleeved card size
module card(n = 1, w = w0, h = h0, cz = t01, c = "lightblue") {
  // put cards in sideways orientation:
  astack(n, [0, 0, cz]) color(c) cube([w, h, cz * .9]);
}

// Player Colors
pcolors = ["purple", "grey","red", "orange"];

// return external dimension of partsBox;
// caller will adjust for box vs lid
// dx, dy, dz: size of box
// dxy: offset gap for astack (for display & assembly)
// tz: lid top thickness
// lz: lidz z-extent; overlap or skirt = lz-tz
function psxyz() = (
  // dxy: reduction on each x & y side (so 2*dxy total reduction) for clearance
  // tz: thickness of lid (the top plate)
  // lz: z-extent of lid (full height of lid)
  let( 
    dxy = .5,          // offset gap in astack
    tz = 1,            // reduce box for this lid thickness
    dx = sample ? 20 : (boxy / 2) - 2 * dxy,
    dy = sample ? 20 : (boxy - pdh) - 2 * dxy, 
    dz = (boxz / 2),   // external height of pbox with lid
    lz = dz/2,         // lidz z-extent; lz-tz overlap, skirt
    fin = 0            // line without a trailing comma...
    )
  [dx, dy, dz, dxy, tz, lz,]
);
echo("psxyz=", psxyz());

// box for Parts & Player Cards
// df: increase gap for printing
module partsBox(nx = 2, ny = 1, nz = 2, df = 0) {
  ps = psxyz();
  dxy = ps[3];
  tz = ps[4];
  lz = ps[5];

  psx = ps.x;
  psy = ps.y;
  psz = ps.z - tz;

  vol([psx-4, psy-4, psz-1], "partsBox: ");
  vol([ w0+1, h0+1, z0+1], "cards: ");
  echo("psx, psy, psz = ", [psx, psy, psz], "vol=", prod([psx-3, psy-3, psz-1, .001]), "net =", prod([psx-4, psy-4, psz-1, .001]) - prod([w0+1, h0+1, z0+1, .001]));
  // offsets for astack:
  dxyz = [psx + 2 * dxy + df, psy + 2 * dxy + df, ps.z + df];
  // inset centering clearance gap
  trr([dxy/2, dxy/2, 0])
  astack([nx, ny, nz], dxyz, undef, pcolors) 
  intersectIf(false)           // comment to make: union() {...; partsLid(0, true)}
  {
    difference() {
      roundedBox([psx, psy, psz], [rb, 1], t2);
      partsLid(f);
    }
    partsLid(0, true);
  }
  // fill with some cards:
  trr([t0, t0 + pdh - nty, 0])
  astack([nx, ny, nz], dxyz) {
    if (loc == 0)
      trr([(csw-h0)/2, (csh-w0)/2, t0]) card(npc, h0, w0);
  }
}

// dt: increase thickness for cut
module partsLid(dt = 0, c = false) {
  ps = psxyz();
  dxy = ps[3];
  tz = ps[4];
  lz = ps[5];
  r0 = rb;
  r2 = (dt == 0) ? undef : r0;
  psx = ps.x + 2 * p;
  psy = ps.y + 2 * p;
  psz = ps.z;
  tw = t0 + dt/2 + p;  // half of dt from each side
  trr([-p, -p, psz - lz +p, [180, 0, 0, [0, psy/2, lz/2]]])
  intersectIf(c) {     // true to see cutaway section
    roundedBox([psx, psy, lz], [r0, r2 ], [tw, tw, tz]);
    trr([0, 0, lz*.2]) cube([psx, psy/2, lz/2]);
  }
}

// astack of partsLid in print orientation
// df: extra space in astack
module partsLids(nx = 1, ny = 1, nz = 1, df = 0, transp) {
  ps = psxyz();
  dxy = ps[3];
  tz = ps[4];
  lz = ps[5];

  psx = ps.x + pp;
  psy = ps.y + pp;
  psz = ps.z;
  dxyz = [psx + 2 * dxy + df, psy + 2 * dxy + df, ps.z + f1 + df];
  // inset centering clearance gap
  trr([dxy/2, dxy/2, 0])
  astack([nx, ny, nz], dxyz, undef, transp ? undef : pcolors) 
  color(transp ? "#0048b386" : undef)
  partsLid();

}

module combatBoard() {
  cbws = 68.0;     // central "tab" height (wide part < cbh = 100)
  cbhi = 87.8;     // width of narrow part (less than cbw = 140)
  c = "#a1630640";// '#7fccf610'
  trr([0, cbh/2, cbz/2]) 
  {
    color(c) 
    roundedCube([cbw, cbhi, cbz], 3, true, true);
    color(c) 
    roundedCube([cbws, cbh, cbz-p], 3, true, true);
  }
}

// w: interior width (long side; finger cut on this edge)
// h: interior height
// z: interior z-size
// rz: rotation around z-axis (while still centered around [0,0] )
// ambient: 
// - dw: wedge size
// - bz0: base thickness
module taperBox(w = 30, h = 24, z = tilezb, rz = 0) {
  z = def(z, tilezb);
  // linearExtrude(taper) roundedRect(), cut finger slots on side and base
  dww = w + 2 * dw;  // full width
  dwh = h + 2 * dw;  // full height
  // shz = z + bz0;
  cr = max(w/4, 7);   // cylinder radius
  dy = dwh/2-dw/2;
  wh = (w + h)/2;
  module cut(r = cr, dir = 1) {
    trr([0, dir * dy, -p]) {
    scale([1,.5]) 
    trr([0, 0, (bz0+tilez9+2*pp)/2]) cylinder(h = bz0+tilez9+2*pp, r = r, center = true);
    trr([0, 0, bz0+(bz0+tilez9+pp)/2]) cube([2*r, dw + .1 +8*p, tilez9+bz0+pp], true);
    trr([0, dir*dw/2, (bz0+tilez9+pp)/2]) cube([2*r, dw + .1 +8*p, tilez9+bz0+pp], true);
    }
  }
  // extrude & rotate while centered; then offset from [0, 0]
  trr([dww/2, dwh/2, 0, [0, 0, rz]])
  difference() {
    linear_extrude(height = z, scale = (wh + 2 * t0) / (wh + 2 * dw))
    trr([-dww/2, -dwh/2, 0]) roundedRect([dww, dwh], 1);
    trr([-w/2,   -h/2, bz0]) cube([w, h, z] ); // tile
    cut(cr, -1);      // base slot & finger cut
    cut(cr, +1);      // base slot & finger cut
  }
}

shipw = 30.5;     // double fudge
shiph = 24.5;     // double fudge
shipdx = shiph + 2 * dw + f1;
shipdy = shipw + 2 * dw + f1;
shipdx3 = 3 * shipdx;
shipdy3 = 3 * shipdy;
shipx0 = ntx - dw - shipdx3;
shipy0 = ty + f1;

module shipBox(nx = 3, ny = 3, df = 0) {
  module aBox() {
    dwh = shiph + 2 * dw;
    color("blue") 
    trr([0, 0, 0, [0, 0, 90, [dwh/2, dwh/2, 0]]])
    taperBox(shipw, shiph, tilez9);
  }
  astack(ny, [0, shipdy + df, 0])
  astack(nx, [shipdx + df, 0, 0]) 
  trr([shipx0, shipy0, pp]) 
  aBox();
}

fortw = 36.5;     // fort internal size (double fudge)
forth = 18.5;     // fort internal size (double fudge)
fortdx = fortw + 2 * dw + f1;
fortdy = forth + 2 * dw + f1;

fortx0 = shipx0 - fortdx;
forty0 = ty + f1;
fortdy3 = fortdy * 3;
sfxy = 18.8; 
sfxyw = sfxy + 2 * dw + f1;

echo("fortdx=", fortdx, "fortdy3 =", fortdy3);
echo("shipdx=", shipdx, "shipdy=", shipdy, "shipdx3=", shipdx3, "shipdy3 =", shipdy3);
module fortBox(lf = 3, sf = 1, df = 0) {
  module aBox(fortw = fortw, forth = forth) {
    dwh = forth + 2 * dw;
    // trr([0, 0, 0, [0, 0, 90, [dwh/2, dwh/2, 0]]]) // rotate around lower-right corner
    color("red") taperBox(fortw, forth);
  }
  // col of 3 large forts:
  astack(lf, [0, fortdy + df, 0])
  trr([fortx0, forty0, pp])
  aBox();

  // trr([fortx0-fortdx, forty0, -p])
  // aBox();
  // one half-size fort: (forty0 -forth-2*dw - 2*t0 - 2 * f1)
  trr([fortx0 + fortdx - sfxyw, forty0 + lf * fortdy + t0 + df, -p])
  astack(sf, [0, -sfxyw, 0])
  aBox(sfxy, sfxy);  // 18.4 + double fudge
}

module cardTray(fill = loc == 0 || loc == 3) {
  // div is ty @ cardtrayw
  if (fill)
    trr([t0 + ctpw/2, ty + ctph/2, t0]) card(nTempleCards, w0, h0);
}

function ntxy() = let(
  mx0 = ty + w0 + ctpw,                      // right of cards (purple)
  mx1 = ntx - (shipdx3 + fortdx + 4.0 * t0), // left of large fort: wall, div & 1.5 clearance
  mx2 = ntx - (shipdx3 + sfxyw  + 4.0 * t0), // left of small fort: near center of board
  mx3 = mx2 - 0,  //mx2 + sfxy + 2 * dw,     // left of blue
  my0 = nty - 32, //ty + h0 + ctph, //         // top of cards
  my1 = ty + f1 + shipdy3 + t0,              // top of blue
  fin = 0
  )
[ mx0, mx1, mx2, mx3, my0, my1, ];


coind = 23.2;
coinz = 2;  // stack of 40 <= 80mm
ncoin = 40;

module coin () { color("silver") cylinder(h = coinz-f1, r = coind/2); }

module coinTray(fill = loc == 0 || loc == 3) {
  nt = ntxy();
  mx0 = nt[0]; // purple 
  mx1 = nt[1]; // left of large fort (wall, div & 1.5 clearance)
  mx2 = nt[2]; // left of small fort (near center of box)
  mx3 = nt[3]; // left of blue (zag)
  my0 = nt[4]; // top of cards
  my1 = nt[5]; // top of blue

  psx = min(mx2, mx3) - .5 - t2 - f1; 
  psy = (nty - ty) - (my0 + .5) -8 * f1;
  psz = psz0;

  vol([psx, psy, psz], "Coins: ");
  ctx = (loc == 4) ? 0 : ty + f1;
  trr([ctx, (my0+.5) + f1 , t0]) {
    roundedBox([psx, psy, psz], rb);
    // show the coins:
    if (fill) {
      dx = (psx-t2)/4;
      astack(ncoin/4-1, [0, 0, coinz])
      astack(4, [dx, 0, 0])
      trr([t0 + dx/2, psy/2, t0]) coin();
    }
  }
}
module woodTray(n = 40) {
  // wood: 6.6 x 14.6 x 7.4
  wood = [13.6, 6.6, 7.4, n, .001];
  coinx = (boxy - t0 -f1) / 2 - f1;
  nt = ntxy();
  mx0 = nt[0]; // purple 
  mx1 = nt[1]; // left of large fort (wall, div & 1.5 clearance)
  mx2 = nt[2]; // left of small fort (near center of box)
  mx3 = nt[3]; // left of blue (zag)
  my0 = nt[4]; // top of cards
  my1 = nt[5]; // top of blue
  
  psx = boxy - min(mx2, mx3) -t2 -f1;
  psy = (nty - ty) - (my1 + .5) -8*f1;
  psz = psz0;
  y0 = my1 + .5 + f1;
  y1 = ((nty - ty)+(my1+.5))/2 - psy/2-2*f1;
  trr([((ntx-t0) +(mx2+.5))/2 -psx/2, y0, t0])
    // color("#d6bd00f5")
    roundedBox([psx, psy, psz], rb);
  if (n > 0) {
    fw = .1;
    astack([7, 3, 2], [wood.x + .9, wood.y + fw, wood.z + fw])
    trr([mx3 + t2 + f1, my1 + t2 + f1, t2])
    color("#7a4402f5")
    cube([wood.x, wood.y, wood.z]);

  }
  vol([psx, psy, psz], "wood: ");
  woodv = round(prod(wood));
  echo("wood: vol =", woodv);
}

module statDisks() {
  h = combatt; r = combatd/2;
  module statd() {
    cylinder(h = h, r = r);
  }
  astack(10, [0, h, 0], undef, ["red", "blue","green","orange","violet"])
  trr([0, 0, r, [-90, 0, 0]]) statd();
  // trr([-15.6, 3, 10, [0, 90, 0]]) color("violet") statd();
}

// aligned: x0 is center of stack, y0 is bottom of stack
module temples() {
  h = tilez * 1; d = templed;  // templez could go up to 3.11!
  astack(nTemple, [0, h, 0], undef, "#fefcbc9a")
    trr([0, 0, d/2, [-90, 0, 0]]) cylinder(h = h*.9, d = d);
}

// from cubitos
// bw: allocated width (cols)
// bh: allocated height (rows)
// snr: [cs, nc, nr]
// - cs: child size; begin grid @ (cs, cs+1)
// - nc: columns
// - nr: rows
module lidGrid(bw, bh, snr=[5, 10, 20]) {
  snr = def(snr, [5, 10, 20]);
  cs = snr[0]; nc = snr[1]; nr = snr[2];
  xi = (bw - cs) / nc;
  x0 = (bw - cs - xi * (nc - 1) + cs)/2;
  xm = bw - cs;
  yi = (bh - cs) / nr;
  y0 = (bh - cs - yi * (nr - 1) + cs)/2;
  yl = bh - cs;
  translate([0, 0, t0])
  gridify([x0, xi, xm], [y0, yi, yl], 2) cube([cs, cs, cs], true);
}

// lz: enlarge for clearance when using as cut template
module neutralLid(lz = lidz) {
  fm = lz - lidz;
  lx = ntx - 2*f;
  ly = nty - ty;
  if (fm <= .01) color("#3e9eff78")  {
    trr([0-p, ty/2+f , ntz0 ])  // +f to center in sliding rail
    difference() {
      roundedCube([lx, ly-2*f, lz], rb + 1, true);
      // lidGrid(lx, ly, [6, 11, 7]);
    }
    if (!sample) {
    // stiffener that holds combatBoard
    tf = t0; tt = 3 + tf; tz = cbz - .2;
    trr([0-p, ty/2+f , ntz0])
    trr([lx/2, ly/2, lz + tz/2])
    difference() {
      roundedCube([cbw+2*tt, cbh+2*tt, tz], 2, true, true);
      cube([cbw + tf, cbh + tf, tz+pp], true);
    }
    // box([cbw, cbh, lidz], [1, 1, 1], [2, 2, -2], true);
  }
  }
  // neutralLid when cutting neutralTray:
  if (fm > .01) {
    ecx = t3 + t0;           // end-cap width
    trr([0-p, ty/2, ntz0])
    cube([lx, ly, lz]);
    bz = (lidz+lidc+fm+pp);  // end-cap when cutting
    trr([0-p,       -p, ntz0+p]) cube([ecx+pp, nty+pp, bz]);
    trr([ntx-ecx-p, -p, ntz0+p]) cube([ecx+pp, nty+pp, bz]);
  }
}

// z: height of div wall, 
module roundedPath(dxy, z, r = t0/2) {
  n = len(dxy) - 2;
  linear_extrude(height = z) 
  for (i = [0: n]) let (e0 = dxy[i], e1 = dxy[i+1]) {
    hull() {
      translate(e1) circle(r);
      translate(e0) circle(r);
    }
  }
}

// purple wall, zig-zag walls, slotify; fill with forts/ships, misc discs
module miscBox(fill = false) {
  // templeCards & forts
  nt = ntxy();
  mx0 = nt[0]; // right of cards: purple 
  mx1 = nt[1]; // wall, div & 1.5 clearance
  mx2 = nt[2]; // near center of board
  mx3 = nt[3]; // left of blue (zag)
  my0 = nt[4]; // top of cards
  my1 = nt[5]; // top of blue
  fdx = (mx0 + mx1) / 2; // stack discs centered between mx0 & mx1
  fdy = ty + f;
  // zig to left, above 3 forts:
  zigy = ty + f1 + fortdy3 +t0;
  zigx = mx2 - mx1;
  pathh = [[t0, my0], [mx2, my0], [mx2, my1], [ntx - .5, my1]];
  pathv = [[mx1, t0], [mx1, zigy], [mx2, zigy], [mx2, nty - t0]];;

  color("#5505f585")
  div([ntz0, my0, t0 + cardTrayw], 0, 0, ty); // purple 
  slotifyY2([ntz0, 25, t3+pp, 6], [(mx0 + t0)/2, my0, 10] , undef, 2)
  // divXZ([ntz0, max(mx3, mx2)+t0, my0], 0);    // top of cards

                    // div([ntz0,     zigy, mx1], 0); // vertical long
  // trr([0, zigy, 0]) div([ntz0, my0-zigy, mx2], 0); // vertical short
  // trr([0, my0, 0]) div([ntz0, my1-my0, mx3], 0); // vertical short
  // trr([mx1, 0, 0]) divXZ([ntz0, zigx, zigy], 0);   // horizontal zig
  slotifyY2([ntz0, 25, t3+pp, 6], [mx3 + (ntx-mx3 + t0)/2, my1+pp, 10] , undef, 2)
  // trr([mx3, 0, 0]) divXZ([ntz0, ntx-mx3, my1], 0); // top of blue
  // echo("miscBox: ntx - mx2 - 2*t0", ntx - mx1 - 2*t0, "[mx0 mx1, mx2] =", [mx0, mx1, mx2]);

  roundedPath(pathh, ntz0);
  roundedPath(pathv, ntz0);  

  if (fill) {
    f0 = t0;
    fy0 = fdy + f1;
    trr([fdx, fy0, t0]) temples();       // temples
    fy1 = fy0 + nTemple * tilez;
    trr([fdx, fy1, f0]) statDisks();     // stat discs
    wdy = 10.2; 
    wdz = 9.6;
    fy2 = fy1 + 12 * combatt + f1;
    astack(3, [0, wdy + 3*f1, 0])
      trr([mx0 + t3, zigy - t2, f0])
      color("orange") cube([workerd, wdy, wdz]); // workers
    ccc = 8; cc1 = ccc * 1.2;
    fy3 = fy1 + 10 * combatt + t0;
    astack([2, 3, 2], [cc1, cc1, cc1]) 
      trr([mx2 - 2*cc1, my0 - 3 * cc1, f0]) 
      color("orange") cube([ccc, ccc, ccc]);     // damage
  }
}

module sampleLid(lz = lidz) {
  ntx = 30;
  nty = 30;
  ntz0 = 10;
  ntzl = ntz0 + lidf;         // top of 'lid'
  ntz  = ntzl + lidc;  // z-size of box (incl: lid & overhang) 

  fm = lz - lidz;
  lx = ntx - 2*f;
  ly = nty - ty;
  if (fm <= .01) color("#3e9eff78")  {
    trr([0-p, ty/2+f , 0])
    difference() {
      cube([lx, ly-2*f, lz]);
      // lidGrid(lx, ly, [6, 11, 7]);
    }
  }
  if (fm > .01) {
    trr([0-p, ty/2, ntz0])
    cube([lx, ly, lz]);
    bz = (lidz+lidc+fm+pp);  // end-cap when cutting
    trr([0-p,       -p, ntz0+p]) cube([t3+pp, nty+pp, bz]);
    trr([ntx-t3-p, -p, ntz0+p]) cube([t3+pp, nty+pp, bz]);
  }
}

module sampleTray(lz = lidz) {
  ntx = 30;
  nty = 30;
  ntz0 = 10;
  ntzl = ntz0 + lidf;         // top of 'lid'
  ntz  = ntzl + lidc;  // z-size of box (incl: lid & overhang) 

  difference() {
    roundedBox([ntx, nty, ntz], rb, [t0, ty, t0]);
    sampleLid(lidf);
  }
}
if (loc == 14) {
  trr([-50, 0, 0]) sampleTray();
  trr([-50, 40, 0]) sampleLid();
}

// temple risers?, coin tray, wood tray, 
// worker/damage/stat tray, "special action" (temple) cards
// 9 & 1/2 ship-upgrade tile holders
module neutralTray(fill = loc == 0 || loc == 3) {
  ohy = ty+.5;
  differenceN(3) {
    roundedBox([ntx, nty, ntz], rb, [t0, ty, t0]);
    trr([0, 0, ntzl]) cube([ntx, ohy, lidf]);
    trr([0, nty-ohy, ntzl]) cube([ntx, ohy, lidf]);
    neutralLid(lidf);
    if (!sample) {
    // cut holes below cardTray:
    astack(2, [0, (h0+6)*.4, 0])
    trr([t0 + (w0 + ctpw)/2, (h0+6)/3, 0]) cylinder(h = 3, d = 20, center = true);
    }
  }
  if (!sample) {
  if (fill) {
    shipcc = [shipx0 + shipdx3/2, shipy0 + shipdy3/2, 0]; // horiz
    // trr(shipcc) cylinder(20, 1);
    trr([t0, 0, t0, [0, 0, 0, shipcc]]) shipBox();
    trr([t0, 0, t0]) fortBox(3, 1);
  }

  miscBox(fill); 

  trr(loc == 4 ? [0, -nty, -t0] : [0,0,0]) {
    woodTray(fill ? 40 : 0);
    coinTray(fill);
  }
  cardTray(fill); // some cards
  }
  atrans(loc, [1, [0,0,0], -1, -1, sample ? [0, nty + ty, -ntz0 - f1] : -1, 1]) neutralLid();

}
module playerBoards() {
  trr([(pdw)/2, t2, pdz/2, [90, 0, 0]]) text("Player Boards", size= 15, halign="center", valign="center");
  color("#af490031") cube([pdw, pdh, pdz]); // '#af4900'
}

// 0: everything
// 1: show with lid
// 3: just neutral tray:
// 4: neutralBox for print, with coins & wood (print)
atrans(loc, [[0, 0, 0], 0, -1, 0, [0,0,0]]) neutralTray(loc != 4);
atrans(loc, [tr0, -1, -1, -1, -1, -1, -1, -1, [0,0,-ntz0]]) neutralLid();

// combat boards:
atrans(loc, [[boxy/2, (nty-cbh)/2, ntzl], 0, -1, -1, -1, ]) combatBoard();

// playerBoards:
atrans(loc, [[0, 0, ntzl+cbz]])  playerBoards();

// 0: partsBox in place
atrans(loc, [[0, pdh, 0]]) partsBox();
// 2: partsBox for print (or sample)
atrans(loc, [-1, -1, tr0]) if (sample) partsBox(1, 1, 1, .8); else partsBox(2, 2, 1, .5);
// 6: partsLids for print (or sample)
atrans(loc, [6, -1,  -1, -1, -1, -1, [0, (sample ? .2 : 2.8) * boxy, psxyz().z, [180, 0, 0]]]) 
  if (!sample) trr([0, boxy, 0]) partsLids(2, 2, 1, .5); else  partsLids(1, 1, 1, .5);
// 7: PartsBox with PartsLid
atrans(loc, [-1, -1, -1,  -1, -1, -1, -1, [0, 0, psxyz().z, [0, 180, 0]]])
  if (!sample) trr([0, 0, 0]) partsLids(1, 2, 1, .5); else  partsLids(1, 1, 1, .5);
atrans(loc, [-1, -1, -1,  -1, -1, -1, -1, [t0, 0, 0]])
  if (!sample) trr([0, 0, 0]) partsBox(1, 2, 1, .5); else  partsBox(1, 1, 1, .5);

// outer box:
module outerBox(tb = .2) {
   trr([-tb-p, -tb-p, -tb-p]) color("#755586b7")
   box([boxy + 2*tb, boxy + 2*tb, boxz + tb], tb);
}
*atrans(loc, [tr0]) outerBox(.02);

// 5: print 3.5 forts & 9 ships
atrans(loc, [-1, -1, -1, -1, -1, [0,0,0]]) {
  trr([0, 0, 0]) fortBox(3, 0, .9);
  trr([0, fortdy3, 0]) fortBox(0, 1, 3);
  trr([t0, 0, 0]) shipBox(3, 3, .5);
}

// a meeple
// trr([5, 5, 1.1* t0 +  nTempleCards * t01]) cube([8, 22, 10, ]);

// 0: all - assembled
// 1: neutralTray w/lid & fill
// 2: partsBox to print
// 3: neutralTray (fill)
// 4: neutralTray for print, with coins & wood (print)
// 5: print 9 ship & 4 fort boxes
// 6: print 4 partsLids
// 7: partsBox & partsLid to print (x2)
// 8: neutralLid to print
loc = 7; 
