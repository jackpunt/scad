use <mylib.scad>;
// Box to hold 3 decks of Innovation
// sized to reuse the "Figures in the Sand" lid.

p = .001;
pp = 2 * p;
t0 = 1;
t1 = 1.2;     // external wall thicknss
t2 = 2*t1;    // 2 walls
f = .18;      // fudge for physical clearance
f1 = .1;      // fudge for display

tr0 = [0, 0, 0];
rb = 2;          // roundedBox corner radius
inch = 2.54;

sample = false;  // true to print mini-box

// 2.5 x 3.5 poker size
l00 = 3.5 * inch; // official card size (+1mm for sleeves)
w00 = 2.5 * inch; // official card size (+1mm for sleeves)
t00 = .3; // card thickness: sleeves bring thickness to ~.625 per card. (from min .4mm)
t01 = .5; // thickness when stacking sleeved cards
// dimension of sleeved cards:
l0 = 90;    // exact size w/sleeve
w0 = 65;    // exact size w/sleeve

boxy2 = 185.0; // interior y-dim of box
boxy  = 187.4; // exterior y-dim of box (but maybe add 1mm, lid is very loose)
boxx2 = 132.8; // interior x-dim of box
boxx  = 135.2; // exterior x-dim; thick = 1.2mm (2.4/2)
boxz  = w0 + 2;  // at ang, room for docs

ang = 21.8;      // degrees to tilt cards around y-axis
sina = sin(ang);
cosa = cos(ang);
angw = t01/cosa;    // angular width of sleeved card
echo ("ang", ang, "sina=", sina, "boxz=", boxz);

// (w0 x l0) sleeved card size
module card(n = 1, w = w0, h = l0, cz = t01, c = "lightblue") {
  astack(n, [cz, 0, -1]) color(c) cube([cz * .9, h, w]);
}

module slots(dy = 0) {
  sd = 30; sr = 5; ss = false;
  // echo("boxz-sd/2 = ", boxz-sd/2);
  hwtr = [boxz, 45, t2*2, 10];
  str1 = [-boxx/2, 1*boxy/4 + dy, boxz-sd/2];
  str3 = [-boxx/2, 3*boxy/4 + dy, boxz-sd/2];
  slotifyX2(hwtr, str1, 1, sr, ss)
  slotifyX2(hwtr, str3, 1, sr, ss)
  children();
}

divz = w0 + 1;   // length of div to support sleeved cards
module adiv(cards = 10, dx = .35) {
  trra = [dx, -boxy/2, dz, [0, -ang, 0, [-boxx/2, 0, divz]]];
  trr(trra) {
    slots()
    color("red")
    div([divz, boxy, -boxx/2], t1);
    // radius so the first div does not poke out of the roundedBox corner
  }
  if (cards > 30) 
    astack(2, [0, +boxy/2, 0])
    astack(cards, [angw, 0, 0])
    trr(trra) 
    trr([t0-boxx/2, 2, 0]) card(1);
}
dz = (cosa-1) * divz;
echo("dz = ", dz);

differenceN(3) {
slots(-boxy/2)
roundedBox([boxx, boxy, boxz], t1, t1, undef, true);
trr([-boxx/2, 0, 0]) color("blue") divXZ([divz+dz, boxx, 0], .1);

// three decks:
astack(3, [68 * angw, 0, 0 ])
astack(5, 12 * angw) adiv(10); // 5 divs per deck

trr([0, 0, boxz+dz]) cube([boxx-t2, boxy-t2, t0*2], true);
}

// a final one to verify front space:
//trr([68*angw*3, 0, 0]) adiv(0);
