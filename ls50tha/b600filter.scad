include <BOSL2/std.scad>
include <BOSL2/joiners.scad>

module focuserBarrel() {
    diameterA=45+tolerance;
    lengthA=14+1;

    diameterB=31.7+tolerance;
    lengthB=37.9;

    diameterCap=34.2+tolerance;
    lengthCap=10;

    color_this("DimGray")
        cylinder(h=lengthA, d=diameterA)
            attach(TOP, BOTTOM)
                color_this("DimGray")
                    cylinder(h=lengthB, d=diameterB)
            attach(TOP, BOTTOM)
                down(lengthCap-((diameterCap-diameterB)/2))
                    color_this("DimGray")
                        cylinder(h=lengthCap, d=diameterCap);
}

module eyepieceBarrel() {
    diameterA=45+tolerance;
    lengthA=4+1;

    diameterB=44+tolerance;
    lengthB=20;

    diameterC=46+tolerance;
    lengthC=3;

    diameterD=47+tolerance;
    lengthD=3;

    color_this("DimGray")
        cylinder(h=lengthA, d=diameterA)
            attach(TOP, BOTTOM)
                color_this("DimGray")
                    cylinder(h=lengthB, d=diameterB)
            attach(TOP, BOTTOM)
                color_this("DimGray")
                    cylinder(h=lengthC, d=diameterC)
            attach(TOP, BOTTOM)
                color_this("DimGray")
                    cylinder(h=lengthD, d=diameterD);
}

module filter() {
    length=73.7+tolerance;
    width=48.2+tolerance;
    heightA=39.1;
    heightB=7.5;
    heightC=4.5;
    roof=5;

    color_this("white")
        cuboid([roof,width,heightA]) {
            attach(LEFT, FRONT)
                color_this("white")
                    wedge([width,(length/2)-(roof/2),heightA])
                        attach("hypot", BOT)
                            down(1)
                                focuserBarrel();
            attach(RIGHT, FRONT)
                color_this("white")
                    wedge([width,(length/2)-(roof/2),heightA])
                        attach("hypot", BOT)
                            down(1)
                                eyepieceBarrel();
            attach(BOTTOM, TOP)
                color_this("white")
                    cuboid([length,width,heightB])
                        attach(BOTTOM, TOP)
                            color_this("orange")
                                cuboid([length,width,heightC]);
        }
}

module b600a() {
    fwd(70)
        right(split/2)
            rotate([270,0,0])
                filter();
}
