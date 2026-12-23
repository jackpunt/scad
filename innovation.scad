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
echo ("ang", ang, "sina=", sina, "boxz=", boxz);

module slots(dz0 = 0, dx = 2) {
  sd = 30; sr = 10;
  hwtr = [boxz+dz0, 45, t2, 10];
  str1 = [-boxx/2, 1*boxy/4, boxz-sd/2];
  str3 = [-boxx/2, 3*boxy/4, boxz-sd/2];
  slotifyX2(hwtr, str1, 1, sr, false)
  slotifyX2(hwtr, str3, 1, sr, false)
  children();
}
module adiv(dz0 = 0, dx = 2) {
  trr([dx, -boxy/2, dz, [0, -ang, 0, [-boxx/2, 0, boxz]]]) 
  slots(dz0, dx)
  div([boxz+dz0, boxy, -boxx/2], 0);
}
dz = (cosa-1) * boxz;

%box([boxx, boxy, boxz], t1, undef, true);
trr([-boxx/2, 0, 0]) divXZ([boxz+dz, boxx, 0], .1);

adiv();  // (-dz-.3)

astack(3, [65 * angw + t0, 0, 0 ])
astack(5, 10 * angw + t0) adiv();
