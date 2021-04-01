/*---------------------------------------------------------\
|     By:       Dennis Brown                               |
|----------------------------------------------------------|
|  Program MP Mini Delta Switch Inverter Box - 2018/11/05  |
|                                 Modified - 2018/11/10    |
|---------------------------------------------------------*/
MPMD_SwitchBox();
module MPMD_SwitchBox()
{	
	height = 18; 		// Main part interior height.
	width = 3;			// Internal part width
	length = 8;		// Internal part length
	bottomWall = 0.8;		// Wall thickness
	sideWall = 0.8;		// Wall thickness
	lip = .8;		// Lip over edge
	// basic box shape
	difference()
	{
		union()
		{
		// Overal outside shape
			translate([0,0,0]) 
			cube([height+bottomWall,length+2*sideWall,width+2*sideWall]);
			
			translate([0,0,0]) 
			cube([height+bottomWall,length+2*sideWall,width+2*sideWall]);
			
			translate([0,0,width+2*sideWall]) 
			cube([sideWall+2,length+2*sideWall,2*width+2*sideWall]);
			
		}		
		union()
		{
		// Overall inside shape
			translate([bottomWall,sideWall,sideWall]) 
			cube([height+2,length,width]);
			
			translate([sideWall,sideWall+lip,sideWall]) 
			cube([height+2,length-2*lip,sideWall+width+1]);
			
			translate([bottomWall,length-sideWall*1.828,sideWall+width]) 
			rotate([-45,0,0])
			cube([height+2,sideWall*2,sideWall*2]);
			
			translate([sideWall,bottomWall,sideWall+width])
			rotate([-45,0,0])
			cube([height+2,sideWall*2,sideWall*2]);
			
		}
		
		translate([-1,0.75*length,2.0*width+2*sideWall]) 
		cube([sideWall+2,1,1.5*width+2*sideWall]);
		
		translate([sideWall,sideWall,width+2*sideWall]) 
		cube([sideWall+2,length,2*width+2*sideWall+1]);
	}
}
