include <BOSL2/std.scad>
$fn= $preview ? 32 : 512;

include <ls50tha.scad>
include <b600filter.scad>
include <case_parts.scad>

//  TOOLCRAFT TO-7859271 Universal Outdoor-Koffer (L x B x H) 420 x 330 x 174mm 
// Maße: 406 x 330 x 174 mm
// Innenmaße: 371 x 258 x 152 mm   
width=258;
height=152;
length=371;
split=206;

tolerance=0.1;

explode=false;
stencil=true;
mount_dovetail=false;

if (explode) {
    moveRight= $preview ? 0 : 20;

    back(width+20)
        rotate([180,0,0])
            topLeft();
    bottomLeft();
    right(moveRight)
        back(width+20)
            rotate([180,0,0])
                topRight();
    right(moveRight)
        bottomRight();
} else {
    if (stencil) {
        intersection() {
            down(10) right(length/2)
                cube([length,width,20], center=true);
            union() {
                bottomLeft();
                bottomRight();
            }
        }
    } else {
        topLeft();
        bottomLeft();
        topRight();
        bottomRight();
    }
}

if ($preview) {
    if (!stencil) {
        if (explode) {
            back(width+20)
                rotate([180,0,0])
                    ls50tha();
            back(width+20)
                rotate([180,0,0])
                    b600a();
        }
        ls50tha();
        b600a();
    }
}
