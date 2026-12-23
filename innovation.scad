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
boxz  = w0;

ang = 25;      // degrees to tilt cards around y-axis
sina = sin(ang);
cosa = cos(ang);
angw = t01/cosa;    // angular width of sleeved card
echo ("ang", ang, "sina=", sina);

module adiv(dz0 = 0, dx = 2.8) {
  trr([dx, -boxy/2, dz, [0, -ang, 0, [-boxx/2, 0, boxz]]]) div([boxz+dz0, boxy, -boxx/2],  0);
}
dz = (cosa-1) * boxz;

box([boxx, boxy, boxz], t1, undef, true);
trr([-boxx/2, 0, 0]) divXZ([boxz+dz, boxx, 0, .1]);

adiv(-dz-.3);

astack(2, [75 * angw, 0, 0 ])
trr([15 * angw, 0, 0]) astack(5, 12 * angw) adiv();
