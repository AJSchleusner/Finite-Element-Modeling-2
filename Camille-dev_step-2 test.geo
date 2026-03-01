// This is a mode of the microchannel area of Camille's device.  In particular, I care about the right channel since the 5.4 GHz
// resonator is the one I am using in my experiments on this device.  Though these values should be the same for the left channel
// since the device is symmetric about the middle reservoir (sans the resonators).  This model of the device is not designed to 
// accurately calculate the capacitive cross-talk between reservoir electrodes since the full reservoirs are not included.

// Set the geometry kernel to OpenCASCADE for better handling of complex geometries and boolean operations:

SetFactory("OpenCASCADE");
Geometry.OCCAutoFix = 1; // (optional) small healing

// Densities ---------------------------------------------------------------------------------------------------------------------

den1 = 20.0; 
den2 =  4.0; 
den3 =  0.4; 
den4 = 0.04;


// Parameters --------------------------------------------------------------------------------------------------------------------

dch = 1.17;            // depth of channel, wall height (um, z-axis)
dHe = 1.11;            // depth of helium in the channel (um, z-axis)  // Check this value based on helium curveature in the channel //
bw  = 200;             // wafer depth (um, z-axis)
zel = 0.04;            // z-height of electrode surfaces above base layer (um)
tv  = 200 - dch - zel; // wafer surface to top of vacuum (um, z-axis)
dEl = dHe - zel;       // depth of helium above electrodes (um, z-axis)
dVH = dch + zel - dHe; // depth of vacuum above helium (um, z-axis)




Point(1) = { 200, 200, 0, den1}; 
Point(2) = { 200,-200, 0, den1}; 
Point(3) = {-200,-200, 0, den1};
Point(4) = {-200, 200, 0, den1};
// lines
Line(1) = {1,2};
Line(2) = {2,3};
Line(3) = {3,4};
Line(4) = {4,1};
// curve loop
Curve Loop(1) = {1,2,3,4};
// plane surface
Plane Surface(1) = {1};


// Off Base Layer (9000) ---------------------------------------------------------------------------------------------------------

// Top of Vacuum 
Point(9000) = { 200, 200, tv, den1};
Point(9001) = {-200, 200, tv, den1};
Point(9002) = {-200,-200, tv, den1};
Point(9003) = { 200,-200, tv, den1};
// Lines
Line(9000) = {9000,9001};
Line(9001) = {9001,9002};
Line(9002) = {9002,9003};
Line(9003) = {9003,9000};
// Curve Loop
Curve Loop(9000) = {9000,9001,9002,9003};
// Plane Surface
Plane Surface(9000) = {9000};

// Bottom of Wafer 
Point(9010) = { 200, 200, -bw, den1};
Point(9011) = {-200, 200, -bw, den1};
Point(9012) = {-200,-200, -bw, den1};
Point(9013) = { 200,-200, -bw, den1};
// Lines
Line(9010) = {9010,9011};
Line(9011) = {9011,9012};
Line(9012) = {9012,9013};
Line(9013) = {9013,9010};
// Curve Loop
Curve Loop(9010) = {9010,9011,9012,9013};
// Plane Surface
Plane Surface(9010) = {9010};


// Device Volumes ----------------------------------------------------------------------------------------------------------------

// device volume
D1[]     = Extrude {0,0,dch + zel} { Surface{1}; };
Delete { Surface{1}; }
vD1      = D1[1];

// Top Vacuum Volume
TVac[]    = Extrude {0,0, -tv + dch + zel} { Surface{9000}; };
Delete { Surface{9000}; }
vTVac     = TVac[1];

// Bottom Wafer Volume
BWaf[]    = Extrude {0,0, bw} { Surface{9010}; };
Delete { Surface{9010}; }
vBWaf     = BWaf[1];

Vac1[] = BooleanUnion{ Volume{ vD1  }; Delete; }{ Volume{ vTVac  }; Delete; };
vacuum = Vac1[0];

allVols[] = { vBWaf, vacuum };
volume[] = BooleanFragments{ Volume{ allVols[] }; Delete; }{};

vWaf    = volume[0];
vVacuum = volume[1];


// Recreate physical volumes with new IDs from BooleanFragments
Physical Volume(1000) = { vVacuum };   
Physical Volume(1003) = { vWaf    };


// Define physical surfaces after BooleanFragments
wafer[] = Boundary{ Volume{ vWaf }; };  
Physical Surface(2010) = { wafer };
