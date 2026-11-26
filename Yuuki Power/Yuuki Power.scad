include <BOSL2/std.scad>
include <BOSL2/screws.scad>
$fn= $preview ? 32 : 512;

tolerance=0.2;
width=95.6+tolerance;
depth=32.7+tolerance;
height=50;

cutout_a_start=42;
cutout_a_depth=16;
cutout_a_width=42;

cutout_b_start=12;
cutout_b_width=24;

walls=4;
rim=6;

difference() {
    cuboid([width+(2*walls), depth+(2*walls), height], anchor=BOTTOM+LEFT+FRONT, rounding=8, edges=[BOTTOM+LEFT, BOTTOM+RIGHT]);
    back(walls) right(walls) up(walls)
        cuboid([width, depth, height], anchor=BOTTOM+LEFT+FRONT, rounding=8, edges=[BOTTOM+LEFT, BOTTOM+RIGHT]);
    right(walls+rim) up(walls+rim) fwd(1)
        cuboid([width-(2*rim), walls+2, height], anchor=BOTTOM+LEFT+FRONT, rounding=8, edges=[BOTTOM+LEFT, BOTTOM+RIGHT]);
    right(walls+cutout_a_start) down(1) back(walls+((depth-cutout_a_depth)/2))
        cuboid([cutout_a_width, cutout_a_depth, walls+2], anchor=BOTTOM+LEFT+FRONT);
    right(walls+width-1) up(walls+cutout_b_start) back(walls+((depth-cutout_b_width)/2))
        cuboid([walls+2, cutout_b_width, height-cutout_b_start-walls+1], anchor=BOTTOM+LEFT+FRONT, rounding=4, edges=[BOTTOM+FRONT, BOTTOM+BACK]);
    up(30) back(walls+depth-tolerance) right(30) xrot(90)
        screw_hole("M4x1,20", head="flat", counterbore=0, anchor=TOP);
    up(30) back(walls+depth-tolerance) right(width+(2*walls)-30) xrot(90)
        screw_hole("M4x1,20", head="flat", counterbore=0, anchor=TOP);
}
