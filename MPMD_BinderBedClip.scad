/*---------------------------------------------------------\
|     By:       Dennis Brown                               |
|----------------------------------------------------------|
|    Program MP Mini Delta Binder Bed Clip - 2018/03/30    |
|                                 Modified - 2018/04/16    |
|---------------------------------------------------------*/
MPMD_BinderBedClip();
module MPMD_BinderBedClip()
{
    height = 4.5;       // Main part critical height.
    holeDia = 3.0;      // Main hole diameter to fit clearance #3-48
    holeDia2 = 2.8;     // Adj hole diameter to fit self tap #4-40
    holeDia3 = 3.5;     // Hole diameter to fit self tap #6-32 set screw (opt)
    width = 12;         // Overall part width
    length = 19;        // Center to back length
    bossSpace = 7;      // Space between bosses/ribs
    bossDia = (width-bossSpace)/2;      // Boss diameter to fit hold down clamp
    // basic cove shape with rib
    difference()
    {
        union()
        {
            translate([0,-width/2,0])
            cube([length,width,height]);    // Main rectangle

            translate([length-bossDia,-width/2,height])
            cube([bossDia,width,height+1]); // Rib rectangle
            
            translate([0,width/2-bossDia,height])
            cube([length,bossDia,height+1]);    // Rib rectangle

            translate([0,-width/2,height])
            cube([length,bossDia,height+1]);    // Rib rectangle

            translate([0,0,0])
            cylinder(h=height,r=width/2,$fn=96); // add full R

            translate([-0.7,0,0])
            cylinder(h=height,r=width/2,$fn=96); // add full R

            //color("yellow")
            translate([0,bossSpace/2+bossDia/2,height])
            cylinder(h=4.5,r=bossDia/2,$fn=96); // add boss

            //color("yellow")
            translate([0,-bossSpace/2-bossDia/2,height])
            cylinder(h=4.5,r=bossDia/2,$fn=96); // add boss
        }
        translate([-2.5,-width/2-1,height])
        rotate([0,-16,0])
        cube([length*2,width+2,10]);    // Rib top angle trim

        translate([-width,width/2-2,0])
        rotate([-30,0,0])
        cube([length*2,2,10]);  // Side angle trim
        
        mirror([0,1,0])
        translate([-width,width/2-2,0])
        rotate([-30,0,0])
        cube([length*2,2,10]);  // Side angle trim
        
        translate([0,0,-3])
        cylinder(h=height+5,r=holeDia/2,$fn=96); // cut center screw hole #2-56
        
        translate([0,0,height-1])
        cylinder(h=height,r=5.2/2,$fn=96); // cut screw head relief hole
        
        translate([length-4.5,0,-1])
        cylinder(h=height+2,r=holeDia3/2,$fn=96); // cut self thread hole #6-32
        
        translate([-4,0,-1])
        cylinder(h=height+2,r=holeDia2/2,$fn=96); // cut self thread hole #4-40
        
        translate([length-bossDia-0.6,-width/2-1,height+3])
        rotate([-90,0,0])
        cylinder(h=width*2,r=0.7,$fn=96); // cut hole for binder clip wire
        
        translate([length,width/6,-1])
        rotate([0,0,10])
        cube([2,width,height*3]);   // Back relief cut
        
        mirror([0,1,0])
        translate([length,width/6,-1])
        rotate([0,0,10])
        cube([2,width,height*3]);   // Back relief cut
    }
}
