// Bouřný ostrov – 3D tisknutelná kartička s QR kódem na hru
// Rozměr jako platební karta 85,6 × 54 mm. Otevři v OpenSCADu (zdarma), F6 a Export STL.
// Tisk: podklad světlou barvou (bílá), vystouplé části tmavou (černá) – výměna filamentu ve výšce ZAKLAD mm.

PART = "vse";        // "vse" = celá kartička, "zaklad" = jen deska, "reliéf" = jen vystouplé části
W = 85.6; H = 54; R = 3.5;       // velikost a zaoblení rohů
ZAKLAD = 1.4;                     // tloušťka desky (mm)
RELIEF = 0.8;                     // výška vystouplých částí (mm)
LEM = 1.2;                        // šířka okraje
QR_MM = 25;                       // velikost QR kódu bez okraje
QR_N = 29;
TITLE_FONT = "Bungee";
TEXT_FONT = "DejaVu Sans:style=Bold";
use <Bungee-Regular.ttf>

$fn = 48;

module card2d() { offset(r=R) offset(delta=-R) square([W,H]); }

module qr2d() {
  // malé přesahy spojí moduly dotýkající se rohem, aby byl model uzavřený
  offset(delta=0.04) scale(QR_MM/QR_N) union() {
    translate([0,28]) square([7,1]);
    translate([8,28]) square([1,1]);
    translate([10,28]) square([1,1]);
    translate([12,28]) square([1,1]);
    translate([14,28]) square([1,1]);
    translate([16,28]) square([1,1]);
    translate([18,28]) square([3,1]);
    translate([22,28]) square([7,1]);
    translate([0,27]) square([1,1]);
    translate([6,27]) square([1,1]);
    translate([8,27]) square([1,1]);
    translate([10,27]) square([1,1]);
    translate([16,27]) square([1,1]);
    translate([22,27]) square([1,1]);
    translate([28,27]) square([1,1]);
    translate([0,26]) square([1,1]);
    translate([2,26]) square([3,1]);
    translate([6,26]) square([1,1]);
    translate([9,26]) square([2,1]);
    translate([12,26]) square([2,1]);
    translate([15,26]) square([2,1]);
    translate([19,26]) square([2,1]);
    translate([22,26]) square([1,1]);
    translate([24,26]) square([3,1]);
    translate([28,26]) square([1,1]);
    translate([0,25]) square([1,1]);
    translate([2,25]) square([3,1]);
    translate([6,25]) square([1,1]);
    translate([8,25]) square([1,1]);
    translate([10,25]) square([2,1]);
    translate([13,25]) square([6,1]);
    translate([20,25]) square([1,1]);
    translate([22,25]) square([1,1]);
    translate([24,25]) square([3,1]);
    translate([28,25]) square([1,1]);
    translate([0,24]) square([1,1]);
    translate([2,24]) square([3,1]);
    translate([6,24]) square([1,1]);
    translate([9,24]) square([1,1]);
    translate([12,24]) square([1,1]);
    translate([15,24]) square([2,1]);
    translate([19,24]) square([1,1]);
    translate([22,24]) square([1,1]);
    translate([24,24]) square([3,1]);
    translate([28,24]) square([1,1]);
    translate([0,23]) square([1,1]);
    translate([6,23]) square([1,1]);
    translate([9,23]) square([1,1]);
    translate([11,23]) square([1,1]);
    translate([17,23]) square([3,1]);
    translate([22,23]) square([1,1]);
    translate([28,23]) square([1,1]);
    translate([0,22]) square([7,1]);
    translate([8,22]) square([1,1]);
    translate([10,22]) square([1,1]);
    translate([12,22]) square([1,1]);
    translate([14,22]) square([1,1]);
    translate([16,22]) square([1,1]);
    translate([18,22]) square([1,1]);
    translate([20,22]) square([1,1]);
    translate([22,22]) square([7,1]);
    translate([8,21]) square([2,1]);
    translate([11,21]) square([2,1]);
    translate([14,21]) square([4,1]);
    translate([20,21]) square([1,1]);
    translate([0,20]) square([1,1]);
    translate([2,20]) square([2,1]);
    translate([5,20]) square([3,1]);
    translate([10,20]) square([1,1]);
    translate([12,20]) square([1,1]);
    translate([14,20]) square([5,1]);
    translate([22,20]) square([1,1]);
    translate([25,20]) square([1,1]);
    translate([27,20]) square([2,1]);
    translate([0,19]) square([2,1]);
    translate([7,19]) square([2,1]);
    translate([11,19]) square([3,1]);
    translate([16,19]) square([9,1]);
    translate([28,19]) square([1,1]);
    translate([1,18]) square([1,1]);
    translate([3,18]) square([2,1]);
    translate([6,18]) square([4,1]);
    translate([11,18]) square([1,1]);
    translate([13,18]) square([1,1]);
    translate([16,18]) square([2,1]);
    translate([20,18]) square([3,1]);
    translate([26,18]) square([2,1]);
    translate([2,17]) square([1,1]);
    translate([5,17]) square([1,1]);
    translate([7,17]) square([1,1]);
    translate([10,17]) square([5,1]);
    translate([18,17]) square([3,1]);
    translate([23,17]) square([1,1]);
    translate([28,17]) square([1,1]);
    translate([2,16]) square([1,1]);
    translate([4,16]) square([1,1]);
    translate([6,16]) square([4,1]);
    translate([11,16]) square([1,1]);
    translate([13,16]) square([2,1]);
    translate([17,16]) square([1,1]);
    translate([20,16]) square([2,1]);
    translate([25,16]) square([2,1]);
    translate([0,15]) square([2,1]);
    translate([4,15]) square([1,1]);
    translate([7,15]) square([1,1]);
    translate([10,15]) square([1,1]);
    translate([12,15]) square([1,1]);
    translate([15,15]) square([1,1]);
    translate([19,15]) square([1,1]);
    translate([21,15]) square([2,1]);
    translate([26,15]) square([3,1]);
    translate([0,14]) square([2,1]);
    translate([6,14]) square([5,1]);
    translate([12,14]) square([1,1]);
    translate([14,14]) square([1,1]);
    translate([17,14]) square([4,1]);
    translate([22,14]) square([2,1]);
    translate([26,14]) square([3,1]);
    translate([0,13]) square([1,1]);
    translate([2,13]) square([1,1]);
    translate([5,13]) square([1,1]);
    translate([7,13]) square([2,1]);
    translate([11,13]) square([2,1]);
    translate([15,13]) square([1,1]);
    translate([21,13]) square([1,1]);
    translate([23,13]) square([1,1]);
    translate([27,13]) square([1,1]);
    translate([2,12]) square([1,1]);
    translate([5,12]) square([2,1]);
    translate([10,12]) square([7,1]);
    translate([19,12]) square([2,1]);
    translate([23,12]) square([3,1]);
    translate([27,12]) square([1,1]);
    translate([3,11]) square([1,1]);
    translate([8,11]) square([1,1]);
    translate([11,11]) square([1,1]);
    translate([15,11]) square([1,1]);
    translate([17,11]) square([1,1]);
    translate([20,11]) square([2,1]);
    translate([23,11]) square([1,1]);
    translate([25,11]) square([3,1]);
    translate([0,10]) square([1,1]);
    translate([3,10]) square([1,1]);
    translate([6,10]) square([5,1]);
    translate([13,10]) square([3,1]);
    translate([17,10]) square([1,1]);
    translate([20,10]) square([2,1]);
    translate([23,10]) square([2,1]);
    translate([26,10]) square([1,1]);
    translate([2,9]) square([1,1]);
    translate([4,9]) square([2,1]);
    translate([8,9]) square([4,1]);
    translate([15,9]) square([5,1]);
    translate([23,9]) square([1,1]);
    translate([26,9]) square([1,1]);
    translate([1,8]) square([1,1]);
    translate([5,8]) square([6,1]);
    translate([13,8]) square([1,1]);
    translate([15,8]) square([12,1]);
    translate([8,7]) square([2,1]);
    translate([11,7]) square([1,1]);
    translate([16,7]) square([1,1]);
    translate([18,7]) square([1,1]);
    translate([20,7]) square([1,1]);
    translate([24,7]) square([5,1]);
    translate([0,6]) square([7,1]);
    translate([8,6]) square([2,1]);
    translate([12,6]) square([1,1]);
    translate([14,6]) square([1,1]);
    translate([19,6]) square([2,1]);
    translate([22,6]) square([1,1]);
    translate([24,6]) square([2,1]);
    translate([27,6]) square([1,1]);
    translate([0,5]) square([1,1]);
    translate([6,5]) square([1,1]);
    translate([8,5]) square([1,1]);
    translate([12,5]) square([2,1]);
    translate([15,5]) square([2,1]);
    translate([20,5]) square([1,1]);
    translate([24,5]) square([2,1]);
    translate([27,5]) square([2,1]);
    translate([0,4]) square([1,1]);
    translate([2,4]) square([3,1]);
    translate([6,4]) square([1,1]);
    translate([15,4]) square([3,1]);
    translate([20,4]) square([5,1]);
    translate([26,4]) square([3,1]);
    translate([0,3]) square([1,1]);
    translate([2,3]) square([3,1]);
    translate([6,3]) square([1,1]);
    translate([8,3]) square([1,1]);
    translate([10,3]) square([2,1]);
    translate([13,3]) square([4,1]);
    translate([23,3]) square([3,1]);
    translate([28,3]) square([1,1]);
    translate([0,2]) square([1,1]);
    translate([2,2]) square([3,1]);
    translate([6,2]) square([1,1]);
    translate([8,2]) square([4,1]);
    translate([17,2]) square([2,1]);
    translate([20,2]) square([2,1]);
    translate([23,2]) square([1,1]);
    translate([26,2]) square([1,1]);
    translate([28,2]) square([1,1]);
    translate([0,1]) square([1,1]);
    translate([6,1]) square([1,1]);
    translate([10,1]) square([3,1]);
    translate([15,1]) square([2,1]);
    translate([20,1]) square([1,1]);
    translate([23,1]) square([1,1]);
    translate([25,1]) square([1,1]);
    translate([27,1]) square([1,1]);
    translate([0,0]) square([7,1]);
    translate([8,0]) square([2,1]);
    translate([16,0]) square([1,1]);
    translate([18,0]) square([1,1]);
    translate([20,0]) square([1,1]);
    translate([22,0]) square([3,1]);
    translate([27,0]) square([1,1]);
  }
}

module relief2d() {
  // okraj
  difference() { card2d(); offset(delta=-LEM) card2d(); }
  // název hry
  translate([5, H-15]) resize([47,0],auto=true) text("BOUŘNÝ", size=7.5, font=TITLE_FONT);
  translate([5, H-26]) resize([47,0],auto=true) text("OSTROV", size=7.5, font=TITLE_FONT);
  // vlnka pod názvem
  translate([5, H-31.2]) for (i=[0:5]) translate([i*7.8, 0]) difference() { circle(r=2.4); circle(r=1.5); translate([-3,-3]) square([6,3]); }
  // adresa webu
  translate([5, 13.2]) text("HRAJ ZDARMA V PROHLÍŽEČI", size=2.25, font=TEXT_FONT);
  translate([5, 8.2]) text("kamen006.github.io", size=3.1, font=TEXT_FONT);
  translate([5, 3.9]) text("/bourny-ostrov", size=3.1, font=TEXT_FONT);
  // QR kód
  translate([W-QR_MM-4.5, (H-QR_MM)/2-2]) qr2d();
}

module zaklad() { linear_extrude(ZAKLAD) card2d(); }
module relief(prekryv=0) { translate([0,0,ZAKLAD-prekryv]) linear_extrude(RELIEF+prekryv) intersection() { offset(delta=0.01) offset(delta=-0.01) relief2d(); card2d(); } }

if (PART=="zaklad") zaklad();
else if (PART=="reliéf") relief();
else union() { zaklad(); relief(0.01); }  // reliéf se o 0,01 mm zanoří do desky, vršek je přesně na 2,2 mm
