/*---------------------------------------------------------\
|     By:       Dennis Brown                               |
|----------------------------------------------------------|
|        MPMD Bed Clip Spring Fixture - 2018/11/12         |
|                            Modified - 2018/11/17         |
|---------------------------------------------------------*/

SpringBendingFixture();
module SpringBendingFixture()
{	
	// base shape
	postH = 2.5; 	// post height
	postR = 3.3; 	// post radius
	postR2 = 2;		// small post radius
	holeR = 2;		// hole radius
	
	difference()
	{
		union()
		{
			translate([-11,-43+34-postR,-1]) 
			rotate([0,0,-9])
			cube([20,37,1]);
			
			translate([-4.5,11.5,0])
			cylinder(h=postH,r=postR2,$fn=90); 
			
			translate([5,0,0])
			cylinder(h=postH,r=postR,$fn=90); 
			
			translate([0,28.28-postR*3,0])
			cylinder(h=postH,r=postR,$fn=90); 
			
			translate([-2.9,20.28,0])
			cylinder(h=postH,r=postR/2,$fn=90); 
			
			translate([2.9,20.28,0])
			cylinder(h=postH,r=postR/2,$fn=90); 
		}
		translate([-5,-7.5,-2])
		cylinder(h=8,r=holeR,$fn=90); 
		
		translate([5,-9,-2])
		cylinder(h=8,r=holeR,$fn=90); 			
	}
}

