use <mylib.scad>;
// Box to hold 3 decks of Innovation
// sized to reuse the "Figures in the Sand" lid.

p = .001;
pp = 2 * p;
t0 = 1;
tx = 1.1;    // x-wall
ty = 1.0;    // y-wall
tx2 = 2*tx;
ty2 = 2*ty;
f = .18;      // fudge for physical clearance
f1 = .1;      // fudge for display

tr0 = [0, 0, 0];
rb = 2;          // roundedBox corner radius
inch = 25.4;

sample = false;  // true to print mini-box

// 2.5 x 3.5 poker size
l00 = 3.5 * inch; // official card size (+1mm for sleeves)
w00 = 2.5 * inch; // official card size (+1mm for sleeves)
t01a = .65256; // thickness when stacking sleeved cards
// dimension of sleeved cards:
l0 = 90.3;    // exact size w/sleeve
w0 = 65;    // exact size w/sleeve
divz = w0 + 1 + t0;   // length of div to support sleeved cards

boxy2 = 185.0; // interior y-dim of box
boxy  = 188.6; //187.325; // exterior y-dim of box
boxx2 = 132.8; // interior x-dim of box
boxx  = 138.2; // exterior x-dim; thick = 1.2mm (2.4/2)

ang = 15;      // degrees to tilt cards around y-axis
sina = sin(ang);
cosa = cos(ang);
t01 = ((boxx - (sina*divz + tx2))/3 - 5*t0/cosa)/55 * cosa;
angw = t01/cosa;    // angular width of sleeved card

boxz  = (divz*cosa + 6.5);  // at ang, room for docs

xmin = 3*(55*angw + 5*t0/cosa) + sina*divz + tx2;
ymin = 2*(l0+1.5) + 2*ty*2 + t0; 
echo ("ang", ang, "sina=", sina, "angw=", angw, "divz=", divz, "divz*cosa=", divz*cosa , "boxz=", boxz, boxz/inch);
echo("boxz-divz", boxz - (divz*cosa), "boxy=", boxy, "ymin=", ymin, boxy-ymin, "xmin=", xmin, boxx-xmin, t01);

// (w0 x l0) sleeved card size
module card(n = 1, w = w0, h = l0, cz = t01, c = "lightblue") {
  astack(n, [cz, 0, -1]) color(c) cube([cz * .9, h, w]);
}

module slots(dy = 0, dz = divz) {
  sd = 32 + 2*(cosa+.5)*(dz-divz); sr = 4; ss = false;
  // echo("dz=", dz, "sd=", sd, "dz-sd/2 = ", divz-sd/2, "dz-sd=", dz-sd);
  hwtr = [dz, boxy/2*.5, t0*4, 8];
  str1 = [-boxx/2, boxy*.17 + dy, dz-sd/2];
  str3 = [-boxx/2, boxy*.67 + dy, dz-sd/2];
  slotifyX2(hwtr, str1, 1, sr, ss)
  slotifyX2(hwtr, str3, 1, sr, ss)
  children();
}

module adiv(cards = 10, dx = .35) {
  dz = (cosa-1) * divz;
  trra = [dx, -boxy/2, dz, [0, -ang, 0, [-boxx/2, 0, divz]]];
  trr(trra) {
    slots()
    color("red")
    div([divz, boxy, -boxx/2], t0);
    // radius so the first div does not poke out of the roundedBox corner
  }
  if (cards > 30) 
    astack(2, [0, +boxy/2, 0])
    astack(cards, [angw, 0, 0])
    trr(trra) 
    trr([t0-boxx/2, 2, 0]) card(1);
}

differenceN(3) 
{
  slots(-boxy/2, boxz)
  roundedBox([boxx, boxy, boxz], tx, [tx, ty, t0], [2*tx, 2*ty, t0-pp], true);
  // div down the center:
  trr([-boxx/2, 0, 0]) color("blue") divXZ([divz*cosa, boxx, -.5], .1, 0, t0);

  // three decks:
  astack(3, [55 * angw + 5*t0/cosa, 0, 0 ])
  astack(5, (10 * angw + 1*t0/cosa)) adiv(10); // 5 divs per deck

  // cut flat on top:
 * trr([0, 0, divz*cosa+t0]) cube([boxx-tx2, boxy-ty2, t0*2], true);
}

// a final one to verify front space:
// color("green") trr([68*angw*3, 0, 0]) adiv(0);
