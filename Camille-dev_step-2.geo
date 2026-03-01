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

// For purposes of layers in the z-axis, the thousands place will denote the different layer (0 being bottom), and all points, 
// lines, and surfaces that exist above prior points, lines, and surfaces will have the same last three digits.

// Base Layer (0000 Series) ------------------------------------------------------------------------------------------------------
// The channel bottom level of the device

// Channel Electrode (index: 1-20)
// Points
Point(1)  = {   -40,   2.5, 0, den3};
Point(2)  = {    40,   2.5, 0, den3};
Point(3)  = {    40,   -26, 0, den3}; // center of arc
Point(4)  = {  68.5,   -26, 0, den3};
Point(5)  = {  68.5, -56.5, 0, den3};
Point(6)  = {   200, -56.5, 0, den2}; // on model edge
Point(7)  = {   200, -58.5, 0, den2}; // on model edge
Point(8)  = {  68.5, -58.5, 0, den3};
Point(9)  = {  68.5, -83.5, 0, den3};
Point(10) = {  63.5, -83.5, 0, den3};
Point(11) = {  63.5,   -26, 0, den3};
Point(12) = {    40,   -26, 0, den3}; // center of arc
Point(13) = {    40,  -2.5, 0, den3};
Point(14) = {   -40,  -2.5, 0, den3};
Point(15) = {   -40,   -26, 0, den3}; // center of arc
Point(16) = { -63.5,   -26, 0, den3};
Point(17) = { -63.5, -83.5, 0, den3};
Point(18) = { -68.5, -83.5, 0, den3};
Point(19) = { -68.5,   -26, 0, den3};
Point(20) = {   -40,   -26, 0, den3}; // center of arc
// Lines + Arcs
Line(1)    = { 1, 2};
Circle(2)  = { 2, 3, 4};
Line(3)    = { 4, 5};
Line(4)    = { 5, 6};
Line(5)    = { 6, 7};
Line(6)    = { 7, 8};
Line(7)    = { 8, 9};
Line(8)    = { 9,10};
Line(9)    = {10,11};
Circle(10) = {11,12,13};
Line(11)   = {13,14};
Circle(12) = {14,15,16};
Line(13)   = {16,17};
Line(14)   = {17,18};
Line(15)   = {18,19};
Circle(16) = {19,20, 1};
// Curve Loop
Curve Loop(1) = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16};
// Plane Surface
Plane Surface(1) = {1};


// Ground Plane Part 1 (index: 30-46)
// Points
Point(30) = {   -44,3.98437093, 0, den3};
Point(31) = {   -40,   -26, 0, den3}; // center of arc
Point(32) = {-70.25,   -26, 0, den3};
Point(33) = {-70.25, -89.9, 0, den3};
Point(34) = { -74.1,-94.75, 0, den3};
Point(35) = {  -200,-94.75, 0, den2}; // on model edge
Point(36) = {  -200,   200, 0, den1}; // on model edge
Point(37) = {   200,   200, 0, den1}; // on model edge
Point(38) = {   200, 59.25, 0, den2}; // on model edge
Point(39) = {    24, 59.25, 0, den1};
Point(40) = {    24, 27.25, 0, den2}; // center of arc
Point(41) = {    -8, 27.25, 0, den2}; 
Point(42) = {   -12, 27.25, 0, den2}; // center of arc
Point(43) = {   -12, 23.25, 0, den2};
Point(44) = {   -36, 23.25, 0, den2};
Point(45) = {   -36, 15.25, 0, den2}; // center of arc
Point(46) = {   -44, 15.25, 0, den2};
// Lines + Arcs
Circle(30) = {30,31,32};
Line(31)   = {32,33};
Line(32)   = {33,34};
Line(33)   = {34,35};
Line(34)   = {35,36};
Line(35)   = {36,37};
Line(36)   = {37,38};
Line(37)   = {38,39};
Circle(38) = {39,40,41};
Circle(39) = {41,42,43};
Line(40)   = {43,44};
Circle(41) = {44,45,46};
Line(42)   = {46,30};
// Curve Loop
Curve Loop(30) = {30,31,32,33,34,35,36,37,38,39,40,41,42};
// Plane Surface
Plane Surface(30) = {30};


// Resonator (index: 50-69)
// Points
Point(50) = {   -40,  4.25, 0, den3};
Point(51) = {   -40, 15.25, 0, den2};
Point(52) = {   -36, 15.25, 0, den2}; // center of arc
Point(53) = {   -36, 19.25, 0, den2};
Point(54) = {   -12, 19.25, 0, den2};
Point(55) = {   -12, 27.25, 0, den2}; // center of arc
Point(56) = {    -4, 27.25, 0, den2};
Point(57) = {    24, 27.25, 0, den2}; // center of arc
Point(58) = {    24, 55.25, 0, den2};
Point(59) = {   200, 55.25, 0, den2}; // on model edge
Point(60) = {   200, 47.25, 0, den2}; // on model edge
Point(61) = {    24, 47.25, 0, den2}; 
Point(62) = {    24, 27.25, 0, den2}; // center of arc
Point(63) = {     4, 27.25, 0, den2};
Point(64) = {    12, 27.25, 0, den2}; // center of arc
Point(65) = {    12, 19.25, 0, den2};
Point(66) = {    36, 19.25, 0, den2};
Point(67) = {    36, 15.25, 0, den2}; // center of arc
Point(68) = {    40, 15.25, 0, den2};
Point(69) = {    40,  4.25, 0, den3};
// Lines + Arcs
Line(50)   = {50,51};
Circle(51) = {51,52,53};
Line(52)   = {53,54};
Circle(53) = {54,55,56};
Circle(54) = {56,57,58};
Line(55)   = {58,59};
Line(56)   = {59,60};
Line(57)   = {60,61};
Circle(58) = {61,62,63};
Circle(59) = {63,64,65};
Line(60)   = {65,66};
Circle(61) = {66,67,68};
Line(62)   = {68,69};
Line(63)   = {69,50};
// Curve Loop
Curve Loop(50) = {50,51,52,53,54,55,56,57,58,59,60,61,62,63};
// Plane Surface
Plane Surface(50) = {50};


// Ground Plane Part 2 (index: 70-87)
// Points
Point(70) = {    44,3.98437093, 0, den3};
Point(71) = {    44, 15.25, 0, den2};
Point(72) = {    36, 15.25, 0, den2}; // center of arc
Point(73) = {    36, 23.25, 0, den2};
Point(74) = {    12, 23.25, 0, den2};
Point(75) = {    12, 27.25, 0, den2}; // center of arc
Point(76) = {     8, 27.25, 0, den2};
Point(77) = {    24, 27.25, 0, den2}; // center of arc
Point(78) = {    24, 43.25, 0, den2};
Point(79) = {   200, 43.25, 0, den2}; // on model edge
Point(80) = {   200, -50.5, 0, den2}; // on model edge
Point(81) = {135.75, -50.5, 0, den2};
Point(82) = {135.75, -48.5, 0, den2};
Point(83) = { 95.75, -48.5, 0, den2};
Point(84) = { 95.75, -54.5, 0, den3};
Point(85) = { 70.25, -54.5, 0, den3};
Point(86) = { 70.25,   -26, 0, den3};
Point(87) = {    40,   -26, 0, den3}; // center of arc
// Lines + Arcs
Line(70)   = {70,71};
Circle(71) = {71,72,73};
Line(72)   = {73,74};
Circle(73) = {74,75,76};
Circle(74) = {76,77,78};
Line(75)   = {78,79};
Line(76)   = {79,80};
Line(77)   = {80,81};
Line(78)   = {81,82};
Line(79)   = {82,83};
Line(80)   = {83,84};
Line(81)   = {84,85};
Line(82)   = {85,86};
Circle(83) = {86,87,70};
// Curve Loop
Curve Loop(70) = {70,71,72,73,74,75,76,77,78,79,80,81,82,83};
// Plane Surface
Plane Surface(70) = {70};


// Pinch Gate Part 1 (index: 90-95)
// Points
Point(90) = { 97.75,-54.25, 0, den2};
Point(91) = { 97.75, -50.5, 0, den2};
Point(92) = {133.75, -50.5, 0, den2};
Point(93) = {133.75, -52.5, 0, den2};
Point(94) = {   200, -52.5, 0, den2}; // on model edge
Point(95) = {   200,-54.25, 0, den2}; // on model edge
// Lines
Line(90) = {90,91};
Line(91) = {91,92};
Line(92) = {92,93};
Line(93) = {93,94};
Line(94) = {94,95};
Line(95) = {95,90};
// Curve Loop
Curve Loop(90) = {90,91,92,93,94,95};
// Plane Surface
Plane Surface(90) = {90};


// Pinch Gate Part 2 (index: 100-105)
// Points
Point(100) = { 97.75, -64.5, 0, den2};
Point(101) = { 97.75, -60.5, 0, den2};
Point(102) = {   200, -60.5, 0, den2}; // on model edge
Point(103) = {   200, -62.5, 0, den2}; // on model edge
Point(104) = {133.75, -62.5, 0, den2};
Point(105) = {133.75, -64.5, 0, den2};
// Lines
Line(100) = {100,101};
Line(101) = {101,102};
Line(102) = {102,103};
Line(103) = {103,104};
Line(104) = {104,105};
Line(105) = {105,100};
// Curve Loop
Curve Loop(100) = {100,101,102,103,104,105};
// Plane Surface
Plane Surface(100) = {100};


// Ground Plane Part 3 (index: 110-118)
// Points
Point(110) = { 70.25, -89.9, 0, den3};
Point(111) = { 70.25, -60.5, 0, den3};
Point(112) = { 95.75, -60.5, 0, den3};
Point(113) = { 95.75, -66.5, 0, den2};
Point(114) = {135.75, -66.5, 0, den2};
Point(115) = {135.75, -64.5, 0, den2};
Point(116) = {   200, -64.5, 0, den2}; // on model edge
Point(117) = {   200,-94.75, 0, den2}; // on model edge
Point(118) = {  74.1,-94.75, 0, den3};
// Lines
Line(110) = {110,111};
Line(111) = {111,112};
Line(112) = {112,113};
Line(113) = {113,114};
Line(114) = {114,115};
Line(115) = {115,116};
Line(116) = {116,117};
Line(117) = {117,118};
Line(118) = {118,110};
// Curve Loop
Curve Loop(110) = {110,111,112,113,114,115,116,117,118};
// Plane Surface
Plane Surface(110) = {110};


// Ground Plane Part 4 (index: 120-129)
// Points
Point(120) = {  35.7,-148.65, 0, den2};
Point(121) = {  37.7,-148.65, 0, den2};
Point(122) = {  37.7,-108.65, 0, den2};
Point(123) = {  31.7,-108.65, 0, den2};
Point(124) = {  31.7,    -88, 0, den2};
Point(125) = { 61.75,    -88, 0, den3};
Point(126) = { 61.75, -95.75, 0, den3};
Point(127) = { 62.75, -95.75, 0, den3};
Point(128) = { 62.75,   -200, 0, den2}; // on model edge
Point(129) = {  35.7,   -200, 0, den2}; // on model edge
// Lines
Line(120) = {120,121};
Line(121) = {121,122};
Line(122) = {122,123};
Line(123) = {123,124};
Line(124) = {124,125};
Line(125) = {125,126};
Line(126) = {126,127};
Line(127) = {127,128};
Line(128) = {128,129};
Line(129) = {129,120};
// Curve Loop
Curve Loop(120) = {120,121,122,123,124,125,126,127,128,129};
// Plane Surface
Plane Surface(120) = {120};


// Pinch Gate Part 3 (index: 130-135)
// Points
Point(130) = {  31.7,-110.65, 0, den2};
Point(131) = {  35.7,-110.65, 0, den2};
Point(132) = {  35.7,-146.65, 0, den2};
Point(133) = {  33.7,-146.65, 0, den2};
Point(134) = {  33.7,   -200, 0, den2}; // on model edge
Point(135) = {  31.7,   -200, 0, den2}; // on model edge
// Lines
Line(130) = {130,131};
Line(131) = {131,132};
Line(132) = {132,133};
Line(133) = {133,134};
Line(134) = {134,135};
Line(135) = {135,130};
// Curve Loop
Curve Loop(130) = {130,131,132,133,134,135};
// Plane Surface
Plane Surface(130) = {130};


// Pinch Gate Part 4 (index: 140-145)
// Points
Point(140) = {  21.7,-146.65, 0, den2};
Point(141) = {  21.7,-110.65, 0, den2};
Point(142) = {  25.7,-110.65, 0, den2};
Point(143) = {  25.7,   -200, 0, den2}; // on model edge
Point(144) = {  23.7,   -200, 0, den2}; // on model edge
Point(145) = {  23.7,-146.65, 0, den2};
// Lines
Line(140) = {140,141};
Line(141) = {141,142};
Line(142) = {142,143};
Line(143) = {143,144};
Line(144) = {144,145};
Line(145) = {145,140};
// Curve Loop
Curve Loop(140) = {140,141,142,143,144,145};
// Plane Surface
Plane Surface(140) = {140};


// Ground Plane Part 5 (index: 150-169)
// Points
Point(150) = { -21.7,-148.65, 0, den2};
Point(151) = { -19.7,-148.65, 0, den2};
Point(152) = { -19.7,-108.65, 0, den2};
Point(153) = { -25.7,-108.65, 0, den2};
Point(154) = { -25.7,    -82, 0, den2};
Point(155) = {-61.75,    -82, 0, den3};
Point(156) = {-61.75,    -26, 0, den3};
Point(157) = {   -40,    -26, 0, den3}; // center of arc
Point(158) = {   -40,  -4.25, 0, den3};
Point(159) = {    40,  -4.25, 0, den3};
Point(160) = {    40,    -26, 0, den3}; // center of arc
Point(161) = { 61.75,    -26, 0, den3};
Point(162) = { 61.75,    -82, 0, den3};
Point(163) = {  25.7,    -82, 0, den2};
Point(164) = {  25.7,-108.65, 0, den2};
Point(165) = {  19.7,-108.65, 0, den2};
Point(166) = {  19.7,-148.65, 0, den2};
Point(167) = {  21.7,-148.65, 0, den2};
Point(168) = {  21.7,   -200, 0, den2}; // on model edge
Point(169) = { -21.7,   -200, 0, den2}; // on model edge
// Lines + Arcs
Line(150)   = {150,151};
Line(151)   = {151,152};
Line(152)   = {152,153};
Line(153)   = {153,154};
Line(154)   = {154,155};
Line(155)   = {155,156};
Circle(156) = {156,157,158};
Line(157)   = {158,159};
Circle(158) = {159,160,161};
Line(159)   = {161,162};
Line(160)   = {162,163};
Line(161)   = {163,164};
Line(162)   = {164,165};
Line(163)   = {165,166};
Line(164)   = {166,167};
Line(165)   = {167,168};
Line(166)   = {168,169};
Line(167)   = {169,150};
// Curve Loop
Curve Loop(150) = {150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167};
// Plane Surface
Plane Surface(150) = {150};


// Pinch Gate Part 5 (index: 170-175)
// Points
Point(170) = { -25.7,-110.65, 0, den2};
Point(171) = { -21.7,-110.65, 0, den2};
Point(172) = { -21.7,-146.65, 0, den2};
Point(173) = { -23.7,-146.65, 0, den2};
Point(174) = { -23.7,   -200, 0, den2}; // on model edge
Point(175) = { -25.7,   -200, 0, den2}; // on model edge
// Lines
Line(170) = {170,171};
Line(171) = {171,172};
Line(172) = {172,173};
Line(173) = {173,174};
Line(174) = {174,175};
Line(175) = {175,170};
// Curve Loop
Curve Loop(170) = {170,171,172,173,174,175};
// Plane Surface
Plane Surface(170) = {170};


// Pinch Gate Part 6 (index: 180-185)
// Points
Point(180) = { -35.7,-146.65, 0, den2};
Point(181) = { -35.7,-110.65, 0, den2};
Point(182) = { -31.7,-110.65, 0, den2};
Point(183) = { -31.7,   -200, 0, den2}; // on model edge
Point(184) = { -33.7,   -200, 0, den2}; // on model edge
Point(185) = { -33.7,-146.65, 0, den2};
// Lines
Line(180) = {180,181};
Line(181) = {181,182};
Line(182) = {182,183};
Line(183) = {183,184};
Line(184) = {184,185};
Line(185) = {185,180};
// Curve Loop
Curve Loop(180) = {180,181,182,183,184,185};
// Plane Surface
Plane Surface(180) = {180};


// Ground Plane Part 6 (index: 190-199)
// Points
Point(190) = { -62.75, -95.75, 0, den3};
Point(191) = { -61.75, -95.75, 0, den3};
Point(192) = { -61.75,    -88, 0, den3};
Point(193) = {  -31.7,    -88, 0, den2};
Point(194) = {  -31.7,-108.65, 0, den2};
Point(195) = {  -37.7,-108.65, 0, den2};
Point(196) = {  -37.7,-148.65, 0, den2};
Point(197) = {  -35.7,-148.65, 0, den2};
Point(198) = {  -35.7,   -200, 0, den2}; // on model edge
Point(199) = { -62.75,   -200, 0, den2}; // on model edge
// Lines
Line(190) = {190,191};
Line(191) = {191,192};
Line(192) = {192,193};
Line(193) = {193,194};
Line(194) = {194,195};
Line(195) = {195,196};
Line(196) = {196,197};
Line(197) = {197,198};
Line(198) = {198,199};
Line(199) = {199,190};
// Curve Loop
Curve Loop(190) = {190,191,192,193,194,195,196,197,198,199};
// Plane Surface
Plane Surface(190) = {190};


// Gate Electrode Part 1 (index: 200-206)
// Points
Point(200) = {   27.7,  -84, 0, den2};
Point(201) = {   63.5,  -84, 0, den3};
Point(202) = {   68.5,  -84, 0, den3};
Point(203) = {   68.5,  -86, 0, den3};
Point(204) = {   63.5,  -86, 0, den3};
Point(205) = {   29.7,  -86, 0, den2};
Point(206) = {   29.7, -200, 0, den2}; // on model edge
Point(207) = {   27.7, -200, 0, den2}; // on model edge
// Lines
Line(200) = {200,201};
Line(201) = {201,202};
Line(202) = {202,203};
Line(203) = {203,204};
Line(204) = {204,205};
Line(205) = {205,206};
Line(206) = {206,207};
Line(207) = {207,200};
// Curve Loop
Curve Loop(200) = {200,201,202,203,204,205,206,207};
// Plane Surface
Plane Surface(200) = {200};


// Gate Electrode Part 2 (index: 210-216)
// Points
Point(210) = {  -68.5,  -86, 0, den3};
Point(211) = {  -68.5,  -84, 0, den3};
Point(212) = {  -63.5,  -84, 0, den3};
Point(213) = {  -27.7,  -84, 0, den2};
Point(214) = {  -27.7, -200, 0, den2}; // on model edge
Point(215) = {  -29.7, -200, 0, den2}; // on model edge
Point(216) = {  -29.7,  -86, 0, den2};
Point(217) = {  -63.5,  -86, 0, den3};
// Lines
Line(210) = {210,211};
Line(211) = {211,212};
Line(212) = {212,213};
Line(213) = {213,214};
Line(214) = {214,215};
Line(215) = {215,216};
Line(216) = {216,217};
Line(217) = {217,210};
// Curve Loop
Curve Loop(210) = {210,211,212,213,214,215,216,217};
// Plane Surface
Plane Surface(210) = {210};


// Reservoir Electrode Part 1 (index: 300-345)
// Points
Point(300) = {   64.5,    -94, 0, den3};
Point(301) = {   63.5,    -94, 0, den3};
Point(302) = {   63.5,  -86.5, 0, den3};
Point(303) = {   68.5,  -86.5, 0, den3};
Point(304) = {   68.5,  -96.5, 0, den3};
Point(305) = {    200,  -96.5, 0, den2}; // on model edge
Point(306) = {    200, -100.5, 0, den2}; // on model edge
Point(307) = {  195.5, -100.5, 0, den2};
Point(308) = {  195.5,   -200, 0, den2}; // on model edge
Point(309) = {  191.5,   -200, 0, den2}; // on model edge
Point(310) = {  191.5, -100.5, 0, den2};
Point(311) = {  181.5, -100.5, 0, den2};
Point(312) = {  181.5,   -200, 0, den2}; // on model edge
Point(313) = {  177.5,   -200, 0, den2}; // on model edge
Point(314) = {  177.5, -100.5, 0, den2};
Point(315) = {  167.5, -100.5, 0, den2};
Point(316) = {  167.5,   -200, 0, den2}; // on model edge
Point(317) = {  163.5,   -200, 0, den2}; // on model edge
Point(318) = {  163.5, -100.5, 0, den2};
Point(319) = {  153.5, -100.5, 0, den2};
Point(320) = {  153.5,   -200, 0, den2}; // on model edge
Point(321) = {  149.5,   -200, 0, den2}; // on model edge
Point(322) = {  149.5, -100.5, 0, den2};
Point(323) = {  139.5, -100.5, 0, den2};
Point(324) = {  139.5,   -200, 0, den2}; // on model edge
Point(325) = {  135.5,   -200, 0, den2}; // on model edge
Point(326) = {  135.5, -100.5, 0, den2};
Point(327) = {  125.5, -100.5, 0, den2};
Point(328) = {  125.5,   -200, 0, den2}; // on model edge
Point(329) = {  121.5,   -200, 0, den2}; // on model edge
Point(330) = {  121.5, -100.5, 0, den2};
Point(331) = {  111.5, -100.5, 0, den2};
Point(332) = {  111.5,   -200, 0, den2}; // on model edge
Point(333) = {  107.5,   -200, 0, den2}; // on model edge
Point(334) = {  107.5, -100.5, 0, den2};
Point(335) = {   97.5, -100.5, 0, den2};
Point(336) = {   97.5,   -200, 0, den2}; // on model edge
Point(337) = {   93.5,   -200, 0, den2}; // on model edge
Point(338) = {   93.5, -100.5, 0, den2};
Point(339) = {   83.5, -100.5, 0, den2};
Point(340) = {   83.5,   -200, 0, den2}; // on model edge
Point(341) = {   79.5,   -200, 0, den2}; // on model edge
Point(342) = {   79.5, -100.5, 0, den2};
Point(343) = {   69.5, -100.5, 0, den2};
Point(344) = {   69.5,   -200, 0, den2}; // on model edge
Point(345) = {   64.5,   -200, 0, den2}; // on model edge
// Lines
Line(300) = {300,301};
Line(301) = {301,302};
Line(302) = {302,303};
Line(303) = {303,304};
Line(304) = {304,305};
Line(305) = {305,306};
Line(306) = {306,307};
Line(307) = {307,308};
Line(308) = {308,309};
Line(309) = {309,310};
Line(310) = {310,311};
Line(311) = {311,312};
Line(312) = {312,313};
Line(313) = {313,314};
Line(314) = {314,315};
Line(315) = {315,316};
Line(316) = {316,317};
Line(317) = {317,318};
Line(318) = {318,319};
Line(319) = {319,320};
Line(320) = {320,321};
Line(321) = {321,322};
Line(322) = {322,323};
Line(323) = {323,324};
Line(324) = {324,325};
Line(325) = {325,326};
Line(326) = {326,327};
Line(327) = {327,328};
Line(328) = {328,329};
Line(329) = {329,330};
Line(330) = {330,331};
Line(331) = {331,332};
Line(332) = {332,333};
Line(333) = {333,334};
Line(334) = {334,335};
Line(335) = {335,336};
Line(336) = {336,337};
Line(337) = {337,338};
Line(338) = {338,339};
Line(339) = {339,340};
Line(340) = {340,341};
Line(341) = {341,342};
Line(342) = {342,343};
Line(343) = {343,344};
Line(344) = {344,345};
Line(345) = {345,300};
// Curve Loop
Curve Loop(300) = {300,301,302,303,304,305,306,307,308,309,310,311,312,313,314,315,316,317,318,319,320,321,
                   322,323,324,325,326,327,328,329,330,331,332,333,334,335,336,337,338,339,340,341,342,343,
                   344,345};
// Plane Surface
Plane Surface(300) = {300};


// Reservoir Electrode Part 2 (index: 350-395)
// Points
Point(350) = {  -68.5,  -96.5, 0, den3};
Point(351) = {  -68.5,  -86.5, 0, den3};
Point(352) = {  -63.5,  -86.5, 0, den3};
Point(353) = {  -63.5,    -94, 0, den3};
Point(354) = {  -64.5,    -94, 0, den3};
Point(355) = {  -64.5,   -200, 0, den2}; // on model edge
Point(356) = {  -69.5,   -200, 0, den2}; // on model edge
Point(357) = {  -69.5, -100.5, 0, den2};
Point(358) = {  -79.5, -100.5, 0, den2};
Point(359) = {  -79.5,   -200, 0, den2}; // on model edge
Point(360) = {  -83.5,   -200, 0, den2}; // on model edge
Point(361) = {  -83.5, -100.5, 0, den2};
Point(362) = {  -93.5, -100.5, 0, den2};
Point(363) = {  -93.5,   -200, 0, den2}; // on model edge
Point(364) = {  -97.5,   -200, 0, den2}; // on model edge
Point(365) = {  -97.5, -100.5, 0, den2};
Point(366) = { -107.5, -100.5, 0, den2};
Point(367) = { -107.5,   -200, 0, den2}; // on model edge
Point(368) = { -111.5,   -200, 0, den2}; // on model edge
Point(369) = { -111.5, -100.5, 0, den2};
Point(370) = { -121.5, -100.5, 0, den2};
Point(371) = { -121.5,   -200, 0, den2}; // on model edge
Point(372) = { -125.5,   -200, 0, den2}; // on model edge
Point(373) = { -125.5, -100.5, 0, den2};
Point(374) = { -135.5, -100.5, 0, den2};
Point(375) = { -135.5,   -200, 0, den2}; // on model edge
Point(376) = { -139.5,   -200, 0, den2}; // on model edge
Point(377) = { -139.5, -100.5, 0, den2};
Point(378) = { -149.5, -100.5, 0, den2};
Point(379) = { -149.5,   -200, 0, den2}; // on model edge
Point(380) = { -153.5,   -200, 0, den2}; // on model edge
Point(381) = { -153.5, -100.5, 0, den2};
Point(382) = { -163.5, -100.5, 0, den2};
Point(383) = { -163.5,   -200, 0, den2}; // on model edge
Point(384) = { -167.5,   -200, 0, den2}; // on model edge
Point(385) = { -167.5, -100.5, 0, den2};
Point(386) = { -177.5, -100.5, 0, den2};
Point(387) = { -177.5,   -200, 0, den2}; // on model edge
Point(388) = { -181.5,   -200, 0, den2}; // on model edge
Point(389) = { -181.5, -100.5, 0, den2};
Point(390) = { -191.5, -100.5, 0, den2};
Point(391) = { -191.5,   -200, 0, den2}; // on model edge
Point(392) = { -195.5,   -200, 0, den2}; // on model edge
Point(393) = { -195.5, -100.5, 0, den2};
Point(394) = {  -200,  -100.5, 0, den2}; // on model edge
Point(395) = {  -200,   -96.5, 0, den2}; // on model edge
// Lines
Line(350) = {350,351};
Line(351) = {351,352};
Line(352) = {352,353};
Line(353) = {353,354};
Line(354) = {354,355};
Line(355) = {355,356};
Line(356) = {356,357};
Line(357) = {357,358};
Line(358) = {358,359};
Line(359) = {359,360};
Line(360) = {360,361};
Line(361) = {361,362};
Line(362) = {362,363};
Line(363) = {363,364};
Line(364) = {364,365};
Line(365) = {365,366};
Line(366) = {366,367};
Line(367) = {367,368};
Line(368) = {368,369};
Line(369) = {369,370};
Line(370) = {370,371};
Line(371) = {371,372};
Line(372) = {372,373};
Line(373) = {373,374};
Line(374) = {374,375};
Line(375) = {375,376};
Line(376) = {376,377};
Line(377) = {377,378};
Line(378) = {378,379};
Line(379) = {379,380};
Line(380) = {380,381};
Line(381) = {381,382};
Line(382) = {382,383};
Line(383) = {383,384};
Line(384) = {384,385};
Line(385) = {385,386};
Line(386) = {386,387};
Line(387) = {387,388};
Line(388) = {388,389};
Line(389) = {389,390};
Line(390) = {390,391};
Line(391) = {391,392};
Line(392) = {392,393};
Line(393) = {393,394};
Line(394) = {394,395};
Line(395) = {395,350};
// Curve Loop
Curve Loop(350) = {350,351,352,353,354,355,356,357,358,359,360,361,362,363,364,365,366,367,368,369,370,371,
                   372,373,374,375,376,377,378,379,380,381,382,383,384,385,386,387,388,389,390,391,392,393,
                   394,395};
// Plane Surface
Plane Surface(350) = {350};


// Reservoir Ground Plane Part 1 (index: 400-403)
// Points
Point(400) = { 197.25,-102.25, 0, den2};
Point(401) = {    200,-102.25, 0, den2}; // on model edge
Point(402) = {    200,   -200, 0, den2}; // on model edge
Point(403) = { 197.25,   -200, 0, den2};
// Lines
Line(400) = {400,401};
Line(401) = {401,402};
Line(402) = {402,403};
Line(403) = {403,400};
// Curve Loop
Curve Loop(400) = {400,401,402,403};
// Plane Surface
Plane Surface(400) = {400};


// Reservoir Ground Plane Part 2 (index: 410-413)
// Points
Point(410) = { 183.25,-102.25, 0, den2};
Point(411) = { 189.75,-102.25, 0, den2};
Point(412) = { 189.75,   -200, 0, den2}; // on model edge
Point(413) = { 183.25,   -200, 0, den2}; // on model edge
// Lines
Line(410) = {410,411};
Line(411) = {411,412};
Line(412) = {412,413};
Line(413) = {413,410};
// Curve Loop
Curve Loop(410) = {410,411,412,413};
// Plane Surface
Plane Surface(410) = {410};


// Reservoir Ground Plane Part 3 (index: 420-423)
// Points
Point(420) = { 169.25,-102.25, 0, den2};
Point(421) = { 175.75,-102.25, 0, den2};
Point(422) = { 175.75,   -200, 0, den2}; // on model edge
Point(423) = { 169.25,   -200, 0, den2}; // on model edge
// Lines
Line(420) = {420,421};
Line(421) = {421,422};
Line(422) = {422,423};
Line(423) = {423,420};
// Curve Loop
Curve Loop(420) = {420,421,422,423};
// Plane Surface
Plane Surface(420) = {420};


// Reservoir Ground Plane Part 4 (index: 430-433)
// Points
Point(430) = { 155.25,-102.25, 0, den2};
Point(431) = { 161.75,-102.25, 0, den2};
Point(432) = { 161.75,   -200, 0, den2}; // on model edge
Point(433) = { 155.25,   -200, 0, den2}; // on model edge
// Lines
Line(430) = {430,431};
Line(431) = {431,432};
Line(432) = {432,433};
Line(433) = {433,430};
// Curve Loop
Curve Loop(430) = {430,431,432,433};
// Plane Surface
Plane Surface(430) = {430};


// Reservoir Ground Plane Part 5 (index: 440-443)
// Points
Point(440) = { 141.25,-102.25, 0, den2};
Point(441) = { 147.75,-102.25, 0, den2};
Point(442) = { 147.75,   -200, 0, den2}; // on model edge
Point(443) = { 141.25,   -200, 0, den2}; // on model edge
// Lines
Line(440) = {440,441};
Line(441) = {441,442};
Line(442) = {442,443};
Line(443) = {443,440};
// Curve Loop
Curve Loop(440) = {440,441,442,443};
// Plane Surface
Plane Surface(440) = {440};


// Reservoir Ground Plane Part 6 (index: 450-453)
// Points
Point(450) = { 127.25,-102.25, 0, den2};
Point(451) = { 133.75,-102.25, 0, den2};
Point(452) = { 133.75,   -200, 0, den2}; // on model edge
Point(453) = { 127.25,   -200, 0, den2}; // on model edge
// Lines
Line(450) = {450,451};
Line(451) = {451,452};
Line(452) = {452,453};
Line(453) = {453,450};
// Curve Loop
Curve Loop(450) = {450,451,452,453};
// Plane Surface
Plane Surface(450) = {450};


// Reservoir Ground Plane Part 7 (index: 460-463)
// Points
Point(460) = { 113.25,-102.25, 0, den2};
Point(461) = { 119.75,-102.25, 0, den2};
Point(462) = { 119.75,   -200, 0, den2}; // on model edge
Point(463) = { 113.25,   -200, 0, den2}; // on model edge
// Lines
Line(460) = {460,461};
Line(461) = {461,462};
Line(462) = {462,463};
Line(463) = {463,460};
// Curve Loop
Curve Loop(460) = {460,461,462,463};
// Plane Surface
Plane Surface(460) = {460};


// Reservoir Ground Plane Part 8 (index: 470-473)
// Points
Point(470) = {  99.25,-102.25, 0, den2};
Point(471) = { 105.75,-102.25, 0, den2};
Point(472) = { 105.75,   -200, 0, den2}; // on model edge
Point(473) = {  99.25,   -200, 0, den2}; // on model edge
// Lines
Line(470) = {470,471};
Line(471) = {471,472};
Line(472) = {472,473};
Line(473) = {473,470};
// Curve Loop
Curve Loop(470) = {470,471,472,473};
// Plane Surface
Plane Surface(470) = {470};


// Reservoir Ground Plane Part 9 (index: 480-483)
// Points
Point(480) = {  85.25,-102.25, 0, den2};
Point(481) = {  91.75,-102.25, 0, den2};
Point(482) = {  91.75,   -200, 0, den2}; // on model edge
Point(483) = {  85.25,   -200, 0, den2}; // on model edge
// Lines
Line(480) = {480,481};
Line(481) = {481,482};
Line(482) = {482,483};
Line(483) = {483,480};
// Curve Loop
Curve Loop(480) = {480,481,482,483};
// Plane Surface
Plane Surface(480) = {480};


// Reservoir Ground Plane Part 10 (index: 490-493)
// Points
Point(490) = {  71.25,-102.25, 0, den2};
Point(491) = {  77.75,-102.25, 0, den2};
Point(492) = {  77.75,   -200, 0, den2}; // on model edge
Point(493) = {  71.25,   -200, 0, den2}; // on model edge
// Lines
Line(490) = {490,491};
Line(491) = {491,492};
Line(492) = {492,493};
Line(493) = {493,490};
// Curve Loop
Curve Loop(490) = {490,491,492,493};
// Plane Surface
Plane Surface(490) = {490};


// Reservoir Ground Plane Part 11 (index: 500-503)
// Points
Point(500) = { -77.75,-102.25, 0, den2};
Point(501) = { -71.25,-102.25, 0, den2};
Point(502) = { -71.25,   -200, 0, den2}; // on model edge
Point(503) = { -77.75,   -200, 0, den2}; // on model edge
// Lines
Line(500) = {500,501};
Line(501) = {501,502};
Line(502) = {502,503};
Line(503) = {503,500};
// Curve Loop
Curve Loop(500) = {500,501,502,503};
// Plane Surface
Plane Surface(500) = {500};


// Reservoir Ground Plane Part 12 (index: 510-513)
// Points
Point(510) = { -91.75,-102.25, 0, den2};
Point(511) = { -85.25,-102.25, 0, den2};
Point(512) = { -85.25,   -200, 0, den2}; // on model edge
Point(513) = { -91.75,   -200, 0, den2}; // on model edge
// Lines
Line(510) = {510,511};
Line(511) = {511,512};
Line(512) = {512,513};
Line(513) = {513,510};
// Curve Loop
Curve Loop(510) = {510,511,512,513};
// Plane Surface
Plane Surface(510) = {510};


// Reservoir Ground Plane Part 13 (index: 520-523)
// Points
Point(520) = { -105.75,-102.25, 0, den2};
Point(521) = {  -99.25,-102.25, 0, den2};
Point(522) = {  -99.25,   -200, 0, den2}; // on model edge
Point(523) = { -105.75,   -200, 0, den2}; // on model edge
// Lines
Line(520) = {520,521};
Line(521) = {521,522};
Line(522) = {522,523};
Line(523) = {523,520};
// Curve Loop
Curve Loop(520) = {520,521,522,523};
// Plane Surface
Plane Surface(520) = {520};


// Reservoir Ground Plane Part 14 (index: 530-533)
// Points
Point(530) = { -119.75,-102.25, 0, den2};
Point(531) = { -113.25,-102.25, 0, den2};
Point(532) = { -113.25,   -200, 0, den2}; // on model edge
Point(533) = { -119.75,   -200, 0, den2}; // on model edge
// Lines
Line(530) = {530,531};
Line(531) = {531,532};
Line(532) = {532,533};
Line(533) = {533,530};
// Curve Loop
Curve Loop(530) = {530,531,532,533};
// Plane Surface
Plane Surface(530) = {530};


// Reservoir Ground Plane Part 15 (index: 540-543)
// Points
Point(540) = { -133.75,-102.25, 0, den2};
Point(541) = { -127.25,-102.25, 0, den2};
Point(542) = { -127.25,   -200, 0, den2}; // on model edge
Point(543) = { -133.75,   -200, 0, den2}; // on model edge
// Lines
Line(540) = {540,541};
Line(541) = {541,542};
Line(542) = {542,543};
Line(543) = {543,540};
// Curve Loop
Curve Loop(540) = {540,541,542,543};
// Plane Surface
Plane Surface(540) = {540};


// Reservoir Ground Plane Part 16 (index: 550-553)
// Points
Point(550) = { -147.75,-102.25, 0, den2};
Point(551) = { -141.25,-102.25, 0, den2};
Point(552) = { -141.25,   -200, 0, den2}; // on model edge
Point(553) = { -147.75,   -200, 0, den2}; // on model edge
// Lines
Line(550) = {550,551};
Line(551) = {551,552};
Line(552) = {552,553};
Line(553) = {553,550};
// Curve Loop
Curve Loop(550) = {550,551,552,553};
// Plane Surface
Plane Surface(550) = {550};


// Reservoir Ground Plane Part 17 (index: 560-563)
// Points
Point(560) = { -161.75,-102.25, 0, den2};
Point(561) = { -155.25,-102.25, 0, den2};
Point(562) = { -155.25,   -200, 0, den2}; // on model edge
Point(563) = { -161.75,   -200, 0, den2}; // on model edge
// Lines
Line(560) = {560,561};
Line(561) = {561,562};
Line(562) = {562,563};
Line(563) = {563,560};
// Curve Loop
Curve Loop(560) = {560,561,562,563};
// Plane Surface
Plane Surface(560) = {560};


// Reservoir Ground Plane Part 18 (index: 570-573)
// Points
Point(570) = { -175.75,-102.25, 0, den2};
Point(571) = { -169.25,-102.25, 0, den2};
Point(572) = { -169.25,   -200, 0, den2}; // on model edge
Point(573) = { -175.75,   -200, 0, den2}; // on model edge
// Lines
Line(570) = {570,571};
Line(571) = {571,572};
Line(572) = {572,573};
Line(573) = {573,570};
// Curve Loop
Curve Loop(570) = {570,571,572,573};
// Plane Surface
Plane Surface(570) = {570};


// Reservoir Ground Plane Part 19 (index: 580-583)
// Points
Point(580) = { -189.75,-102.25, 0, den2};
Point(581) = { -183.25,-102.25, 0, den2};
Point(582) = { -183.25,   -200, 0, den2}; // on model edge
Point(583) = { -189.75,   -200, 0, den2}; // on model edge
// Lines
Line(580) = {580,581};
Line(581) = {581,582};
Line(582) = {582,583};
Line(583) = {583,580};
// Curve Loop
Curve Loop(580) = {580,581,582,583};
// Plane Surface
Plane Surface(580) = {580};


// Reservoir Ground Plane Part 20 (index: 590-593)
// Points
Point(590) = {   -200,-102.25, 0, den2}; // on model edge
Point(591) = { -197.5,-102.25, 0, den2};
Point(592) = { -197.5,   -200, 0, den2}; // on model edge
Point(593) = {   -200,   -200, 0, den2}; // on model edge
// Lines
Line(590) = {590,591};
Line(591) = {591,592};
Line(592) = {592,593};
Line(593) = {593,590};
// Curve Loop
Curve Loop(590) = {590,591,592,593};
// Plane Surface
Plane Surface(590) = {590};


// Top Dielectric Part 1 (index: 600-603)
// Points
Point(600) = {   197, -200, 0, den2}; // on model edge
Point(601) = {   197, -102, 0, den2};
Point(602) = {   200, -102, 0, den2}; // on model edge
// Lines
Line(600) = {403,600};
Line(601) = {600,601};
Line(602) = {601,602};
Line(603) = {602,401};
// Curve Loop
Curve Loop(600) = {600,601,602,603,-400,-403};
// Plane Surface
Plane Surface(600) = {600};


// Top Dielectric Part 2 (index: 610-614)
// Points
Point(610) = {  183, -200, 0, den2}; // on model edge
Point(611) = {  183, -102, 0, den2};
Point(612) = {  190, -102, 0, den2};
Point(613) = {  190, -200, 0, den2}; // on model edge
// Lines
Line(610) = {413,610};
Line(611) = {610,611};
Line(612) = {611,612};
Line(613) = {612,613};
Line(614) = {613,412};
// Curve Loop
Curve Loop(610) = {610,611,612,613,614,-411,-410,-413};
// Plane Surface
Plane Surface(610) = {610};


// Top Dielectric Part 3 (index: 620-624)
// Points
Point(620) = {  169, -200, 0, den2}; // on model edge
Point(621) = {  169, -102, 0, den2};
Point(622) = {  176, -102, 0, den2};
Point(623) = {  176, -200, 0, den2}; // on model edge
// Lines
Line(620) = {423,620};
Line(621) = {620,621};
Line(622) = {621,622};
Line(623) = {622,623};
Line(624) = {623,422};
// Curve Loop
Curve Loop(620) = {620,621,622,623,624,-421,-420,-423};
// Plane Surface
Plane Surface(620) = {620};


// Top Dielectric Part 4 (index: 630-634)
// Points
Point(630) = {  155, -200, 0, den2}; // on model edge
Point(631) = {  155, -102, 0, den2};
Point(632) = {  162, -102, 0, den2};
Point(633) = {  162, -200, 0, den2}; // on model edge
// Lines
Line(630) = {433,630};
Line(631) = {630,631};
Line(632) = {631,632};
Line(633) = {632,633};
Line(634) = {633,432};
// Curve Loop
Curve Loop(630) = {630,631,632,633,634,-431,-430,-433};
// Plane Surface
Plane Surface(630) = {630};


// Top Dielectric Part 5 (index: 640-644)
// Points
Point(640) = {  141, -200, 0, den2}; // on model edge
Point(641) = {  141, -102, 0, den2};
Point(642) = {  148, -102, 0, den2};
Point(643) = {  148, -200, 0, den2}; // on model edge
// Lines 
Line(640) = {443,640};
Line(641) = {640,641};
Line(642) = {641,642};
Line(643) = {642,643};
Line(644) = {643,442};
// Curve Loop
Curve Loop(640) = {640,641,642,643,644,-441,-440,-443};
// Plane Surface
Plane Surface(640) = {640};


// Top Dielectric Part 6 (index: 650-654)
// Points
Point(650) = {  127, -200, 0, den2}; // on model edge
Point(651) = {  127, -102, 0, den2};
Point(652) = {  134, -102, 0, den2};
Point(653) = {  134, -200, 0, den2}; // on model edge
// Lines
Line(650) = {453,650};
Line(651) = {650,651};
Line(652) = {651,652};
Line(653) = {652,653};
Line(654) = {653,452};
// Curve Loop
Curve Loop(650) = {650,651,652,653,654,-451,-450,-453};
// Plane Surface
Plane Surface(650) = {650};


// Top Dielectric Part 7 (index: 660-664)
// Points
Point(660) = {  113, -200, 0, den2}; // on model edge
Point(661) = {  113, -102, 0, den2};
Point(662) = {  120, -102, 0, den2};
Point(663) = {  120, -200, 0, den2}; // on model edge
// Lines
Line(660) = {463,660};
Line(661) = {660,661};
Line(662) = {661,662};
Line(663) = {662,663};
Line(664) = {663,462};
// Curve Loop
Curve Loop(660) = {660,661,662,663,664,-461,-460,-463};
// Plane Surface
Plane Surface(660) = {660};


// Top Dielectric Part 8 (index: 670-674)
// Points
Point(670) = {   99, -200, 0, den2}; // on model edge
Point(671) = {   99, -102, 0, den2};
Point(672) = {  106, -102, 0, den2};
Point(673) = {  106, -200, 0, den2}; // on model edge
// Lines
Line(670) = {473,670};
Line(671) = {670,671};
Line(672) = {671,672};
Line(673) = {672,673};
Line(674) = {673,472};
// Curve Loop
Curve Loop(670) = {670,671,672,673,674,-471,-470,-473};
// Plane Surface
Plane Surface(670) = {670};


// Top Dielectric Part 9 (index: 680-684)
// Points
Point(680) = {   85, -200, 0, den2}; // on model edge
Point(681) = {   85, -102, 0, den2};
Point(682) = {   92, -102, 0, den2};
Point(683) = {   92, -200, 0, den2}; // on model edge
// Lines
Line(680) = {483,680};
Line(681) = {680,681};
Line(682) = {681,682};
Line(683) = {682,683};
Line(684) = {683,482};
// Curve Loop
Curve Loop(680) = {680,681,682,683,684,-481,-480,-483};
// Plane Surface
Plane Surface(680) = {680};


// Top Dielectric Part 10 (index: 690-694)
// Points
Point(690) = {   71, -200, 0, den2}; // on model edge
Point(691) = {   71, -102, 0, den2};
Point(692) = {   78, -102, 0, den2};
Point(693) = {   78, -200, 0, den2}; // on model edge
// Lines
Line(690) = {493,690};
Line(691) = {690,691};
Line(692) = {691,692};
Line(693) = {692,693};
Line(694) = {693,492};
// Curve Loop
Curve Loop(690) = {690,691,692,693,694,-491,-490,-493};
// Plane Surface
Plane Surface(690) = {690};


// Top Dielectric Part 11 (index: 700-704)
// Points
Point(700) = {  -78, -200, 0, den2}; // on model edge
Point(701) = {  -78, -102, 0, den2};
Point(702) = {  -71, -102, 0, den2};
Point(703) = {  -71, -200, 0, den2}; // on model edge
// Lines
Line(700) = {503,700};
Line(701) = {700,701};
Line(702) = {701,702};
Line(703) = {702,703};
Line(704) = {703,502};
// Curve Loop
Curve Loop(700) = {700,701,702,703,704,-501,-500,-503};
// Plane Surface
Plane Surface(700) = {700};


// Top Dielectric Part 12 (index: 710-714)
// Points
Point(710) = {  -92, -200, 0, den2}; // on model edge
Point(711) = {  -92, -102, 0, den2};
Point(712) = {  -85, -102, 0, den2};
Point(713) = {  -85, -200, 0, den2}; // on model edge
// Lines
Line(710) = {513,710};
Line(711) = {710,711};
Line(712) = {711,712};
Line(713) = {712,713};
Line(714) = {713,512};
// Curve Loop
Curve Loop(710) = {710,711,712,713,714,-511,-510,-513};
// Plane Surface
Plane Surface(710) = {710};


// Top Dielectric Part 13 (index: 720-724)
// Points
Point(720) = { -106, -200, 0, den2}; // on model edge
Point(721) = { -106, -102, 0, den2};
Point(722) = {  -99, -102, 0, den2};
Point(723) = {  -99, -200, 0, den2}; // on model edge
// Lines
Line(720) = {523,720};
Line(721) = {720,721};
Line(722) = {721,722};
Line(723) = {722,723};
Line(724) = {723,522};
// Curve Loop
Curve Loop(720) = {720,721,722,723,724,-521,-520,-523};
// Plane Surface
Plane Surface(720) = {720};


// Top Dielectric Part 14 (index: 730-734)
// Points
Point(730) = { -120, -200, 0, den2}; // on model edge
Point(731) = { -120, -102, 0, den2};
Point(732) = { -113, -102, 0, den2};
Point(733) = { -113, -200, 0, den2}; // on model edge
// Lines
Line(730) = {533,730};
Line(731) = {730,731};
Line(732) = {731,732};
Line(733) = {732,733};
Line(734) = {733,532};
// Curve Loop
Curve Loop(730) = {730,731,732,733,734,-531,-530,-533};
// Plane Surface
Plane Surface(730) = {730};


// Top Dielectric Part 15 (index: 740-744)
// Points
Point(740) = { -134, -200, 0, den2}; // on model edge
Point(741) = { -134, -102, 0, den2};
Point(742) = { -127, -102, 0, den2};
Point(743) = { -127, -200, 0, den2}; // on model edge
// Lines
Line(740) = {543,740};
Line(741) = {740,741};
Line(742) = {741,742};
Line(743) = {742,743};
Line(744) = {743,542};
// Curve Loop
Curve Loop(740) = {740,741,742,743,744,-541,-540,-543};
// Plane Surface
Plane Surface(740) = {740};


// Top Dielectric Part 16 (index: 750-754)
// Points
Point(750) = { -148, -200, 0, den2}; // on model edge
Point(751) = { -148, -102, 0, den2};
Point(752) = { -141, -102, 0, den2};
Point(753) = { -141, -200, 0, den2}; // on model edge
// Lines
Line(750) = {553,750};
Line(751) = {750,751};
Line(752) = {751,752};
Line(753) = {752,753};
Line(754) = {753,552};
// Curve Loop
Curve Loop(750) = {750,751,752,753,754,-551,-550,-553};
// Plane Surface
Plane Surface(750) = {750};


// Top Dielectric Part 17 (index: 760-764)
// Points
Point(760) = { -162, -200, 0, den2}; // on model edge
Point(761) = { -162, -102, 0, den2};
Point(762) = { -155, -102, 0, den2};
Point(763) = { -155, -200, 0, den2}; // on model edge
// Lines
Line(760) = {563,760};
Line(761) = {760,761};
Line(762) = {761,762};
Line(763) = {762,763};
Line(764) = {763,562};
// Curve Loop
Curve Loop(760) = {760,761,762,763,764,-561,-560,-563};
// Plane Surface
Plane Surface(760) = {760};


// Top Dielectric Part 18 (index: 770-774)
// Points
Point(770) = { -176, -200, 0, den2}; // on model edge
Point(771) = { -176, -102, 0, den2};
Point(772) = { -169, -102, 0, den2};
Point(773) = { -169, -200, 0, den2}; // on model edge
// Lines
Line(770) = {573,770};
Line(771) = {770,771};
Line(772) = {771,772};
Line(773) = {772,773};
Line(774) = {773,572};
// Curve Loop
Curve Loop(770) = {770,771,772,773,774,-571,-570,-573};
// Plane Surface
Plane Surface(770) = {770};


// Top Dielectric Part 19 (index: 780-784)
// Points
Point(780) = { -190, -200, 0, den2}; // on model edge
Point(781) = { -190, -102, 0, den2};
Point(782) = { -183, -102, 0, den2};
Point(783) = { -183, -200, 0, den2}; // on model edge
// Lines
Line(780) = {583,780};
Line(781) = {780,781};
Line(782) = {781,782};
Line(783) = {782,783};
Line(784) = {783,582};
// Curve Loop
Curve Loop(780) = {780,781,782,783,784,-581,-580,-583};
// Plane Surface
Plane Surface(780) = {780};


// Top Dielectric Part 20 (index: 790-793)
// Points
Point(790) = { -200, -102, 0, den2}; // on model edge 
Point(791) = { -197, -102, 0, den2};
Point(792) = { -197, -200, 0, den2}; // on model edge
// Lines
Line(790) = {590,790};
Line(791) = {790,791};
Line(792) = {791,792};
Line(793) = {792,592};
// Curve Loop
Curve Loop(790) = {790,791,792,793,-591,-590};
// Plane Surface
Plane Surface(790) = {790};


// Top Dielectric Part 21 (index: 800-807)
// Points
Point(800) = {  31.45,   -200, 0, den2}; // on model edge
Point(801) = {  31.45, -87.75, 0, den2};
Point(802) = {     62, -87.75, 0, den3};
Point(803) = {     62,  -95.5, 0, den3};
Point(804) = {     63,  -95.5, 0, den3};
Point(805) = {     63,   -200, 0, den2}; // on model edge
// Lines
Line(800) = {135,800};
Line(801) = {800,801};
Line(802) = {801,802};
Line(803) = {802,803};
Line(804) = {803,804};
Line(805) = {804,805};
Line(806) = {805,128};
Line(807) = {129,134};
// Curve Loop
Curve Loop(800) = { 800, 801, 802, 803, 804, 805, 806,-127,-126,-125,-124,-123,-122,-121,-120,-129,
                    807,-133,-132,-131,-130,-135};
// Plane Surface
Plane Surface(800) = {800};


// Top Dielectric Part 22 (index: 810-817)
// Points
Point(810) = {    -63,    -200, 0, den2}; // on model edge
Point(811) = {    -63,   -95.5, 0, den3};
Point(812) = {    -62,   -95.5, 0, den3};
Point(813) = {    -62,  -87.75, 0, den3};
Point(814) = { -31.45,  -87.75, 0, den2};
Point(815) = { -31.45,    -200, 0, den2}; // on model edge
// Lines
Line(810) = {199,810};
Line(811) = {810,811};
Line(812) = {811,812};
Line(813) = {812,813};
Line(814) = {813,814};
Line(815) = {814,815};
Line(816) = {815,183};
Line(817) = {184,198};               
// Curve Loop
Curve Loop(810) = { 810, 811, 812, 813, 814, 815, 816,-182,-181,-180,-185,-184, 817,-197,-196,-195,
                   -194,-193,-192,-191,-190,-199};
// Plane Surface
Plane Surface(810) = {810};


// Top Dielectric Part 23 (index: 820-832)
// Points
Point(820) = { -25.95,   -200, 0, den2}; // on model edge
Point(821) = { -25.95, -82.25, 0, den2};
Point(822) = {    -62, -82.25, 0, den3};
Point(823) = {    -62,    -26, 0, den3};
Point(824) = {    -40,    -26, 0, den3}; // center of arc
Point(825) = {    -40,     -4, 0, den3};
Point(826) = {     40,     -4, 0, den3};
Point(827) = {     40,    -26, 0, den3}; // center of arc
Point(828) = {     62,    -26, 0, den3};
Point(829) = {     62, -82.25, 0, den3};
Point(830) = {  25.95, -82.25, 0, den2};
Point(831) = {  25.95,   -200, 0, den2}; // on model edge
// Lines
Line(820)   = {175,820};
Line(821)   = {820,821};
Line(822)   = {821,822};
Line(823)   = {822,823};
Circle(824) = {823,824,825};
Line(825)   = {825,826};
Circle(826) = {826,827,828};
Line(827)   = {828,829};
Line(828)   = {829,830};
Line(829)   = {830,831};
Line(830)   = {831,143};
Line(831)   = {144,168};
Line(832)   = {169,174};
// Curve Loop
Curve Loop(820) = { 820, 821, 822, 823, 824, 825, 826, 827, 828, 829, 830,-142,-141,-140,-145,-144,
                    831,-165,-164,-163,-162,-161,-160,-159,-158,-157,-156,-155,-154,-153,-152,-151,
                   -150,-167, 832,-173,-172,-171,-170,-175};
// Plane Surface
Plane Surface(820) = {820};


// Top Dielectric Part 24 (index: 840-846)
// Points
Point(840) = {    200,    -95, 0, den2}; // on model edge
Point(841) = {     74,    -95, 0, den3};
Point(842) = {     70,    -90, 0, den3};
Point(843) = {     70, -60.25, 0, den3};
Point(844) = {    200, -60.25, 0, den2}; // on model edge
// Lines
Line(840) = {117,840};
Line(841) = {840,841};
Line(842) = {841,842};
Line(843) = {842,843};
Line(844) = {843,844};
Line(845) = {844,102};
Line(846) = {103,116};
// Curve Loop
Curve Loop(840) = { 840, 841, 842, 843, 844, 845,-101,-100,-105,-104,-103, 846,-115,-114,-113,-112,
                   -111,-110,-118,-117};
// Plane Surface
Plane Surface(840) = {840};


// Top Dielectric Part 25 (index: 850-862)
// Points
Point(850) = {    200, -54.75, 0, den2}; // on model edge
Point(851) = {     70, -54.75, 0, den3};
Point(852) = {     70,    -26, 0, den3};
Point(853) = {     40,    -26, 0, den3}; // center of arc
Point(854) = {     40,      4, 0, den3};
Point(855) = {    -40,      4, 0, den3};
Point(856) = {    -40,    -26, 0, den3}; // center of arc
Point(857) = {    -70,    -26, 0, den3};
Point(858) = {    -70,    -90, 0, den3};
Point(859) = {    -74,    -95, 0, den3};
Point(860) = {   -200,    -95, 0, den2}; // on model edge
// Lines
Line(850)   = { 95,850};
Line(851)   = {850,851};
Line(852)   = {851,852};
Circle(853) = {852,853,854};
Line(854)   = {854,855};
Circle(855) = {855,856,857};
Line(856)   = {857,858};
Line(857)   = {858,859};
Line(858)   = {859,860};
Line(859)   = {860, 35};
Line(860)   = { 38, 59};
Line(861)   = { 60, 79};
Line(862)   = { 80, 94};
// Curve Loop
Curve Loop(850) = { 850, 851, 852, 853, 854, 855, 856, 857, 858, 859, -33, -32, -31, -30, -42, -41,
                    -40, -39, -38, -37, 860, -55, -54, -53, -52, -51, -50, -63, -62, -61, -60, -59,
                    -58, -57, 861, -75, -74, -73, -72, -71, -70, -83, -82, -81, -80, -79, -78, -77,
                    862, -93, -92, -91, -90, -95};
// Plane Surface
Plane Surface(850) = {850};


// Bottom Dielectric Part 1 (index: 900-901)
// Lines
Line(900) = {306,602};
Line(901) = {600,308};
// Curve Loop
Curve Loop(900) = { 900,-602,-601, 901,-307,-306};
// Plane Surface
Plane Surface(900) = {900};


// Bottom Dielectric Part 2 (index: 902-903)
// Lines
Line(902) = {309,613};
Line(903) = {610,312};
// Curve Loop
Curve Loop(902) = { 902,-613,-612,-611,903,-311,-310,-309};
// Plane Surface
Plane Surface(902) = {902};


// Bottom Dielectric Part 3 (index: 904-905)
// Lines
Line(904) = {313,623};
Line(905) = {620,316};
// Curve Loop
Curve Loop(904) = { 904,-623,-622,-621,905,-315,-314,-313};
// Plane Surface
Plane Surface(904) = {904};


// Bottom Dielectric Part 4 (index: 906-907)
// Lines
Line(906) = {317,633};
Line(907) = {630,320};
// Curve Loop
Curve Loop(906) = { 906,-633,-632,-631,907,-319,-318,-317};
// Plane Surface
Plane Surface(906) = {906};


// Bottom Dielectric Part 5 (index: 908-909)
// Lines
Line(908) = {321,643};
Line(909) = {640,324};
// Curve Loop
Curve Loop(908) = { 908,-643,-642,-641,909,-323,-322,-321};
// Plane Surface
Plane Surface(908) = {908};

// Bottom Dielectric Part 6 (index: 910-911)
// Lines
Line(910) = {325,653};
Line(911) = {650,328};
// Curve Loop
Curve Loop(910) = { 910,-653,-652,-651,911,-327,-326,-325};
// Plane Surface
Plane Surface(910) = {910};


// Bottom Dielectric Part 7 (index: 912-913)
// Lines
Line(912) = {329,663};
Line(913) = {660,332};
// Curve Loop
Curve Loop(912) = { 912,-663,-662,-661,913,-331,-330,-329};
// Plane Surface
Plane Surface(912) = {912};


// Bottom Dielectric Part 8 (index: 914-915)
// Lines
Line(914) = {333,673};
Line(915) = {670,336};
// Curve Loop
Curve Loop(914) = { 914,-673,-672,-671,915,-335,-334,-333};
// Plane Surface
Plane Surface(914) = {914};


// Bottom Dielectric Part 9 (index: 916-917)
// Lines
Line(916) = {337,683};
Line(917) = {680,340};
// Curve Loop
Curve Loop(916) = { 916,-683,-682,-681,917,-339,-338,-337};
// Plane Surface
Plane Surface(916) = {916};


// Bottom Dielectric Part 10 (index: 918-919)
// Lines
Line(918) = {341,693};
Line(919) = {690,344};
// Curve Loop
Curve Loop(918) = { 918,-693,-692,-691,919,-343,-342,-341};
// Plane Surface
Plane Surface(918) = {918};


// Bottom Dielectric Part 11 (index: 920-921)
// Lines
Line(920) = {356,703};
Line(921) = {700,359};
// Curve Loop
Curve Loop(920) = { 920,-703,-702,-701,921,-358,-357,-356};
// Plane Surface
Plane Surface(920) = {920};

// Bottom Dielectric Part 12 (index: 922-923)
// Lines
Line(922) = {360,713};
Line(923) = {710,363};
// Curve Loop
Curve Loop(922) = { 922,-713,-712,-711,923,-362,-361,-360};
// Plane Surface
Plane Surface(922) = {922};


// Bottom Dielectric Part 13 (index: 924-925)
// Lines
Line(924) = {364,723};
Line(925) = {720,367};
// Curve Loop
Curve Loop(924) = { 924,-723,-722,-721,925,-366,-365,-364};
// Plane Surface
Plane Surface(924) = {924};


// Bottom Dielectric Part 14 (index: 926-927)
// Lines
Line(926) = {368,733};
Line(927) = {730,371};
// Curve Loop
Curve Loop(926) = { 926,-733,-732,-731,927,-370,-369,-368};
// Plane Surface
Plane Surface(926) = {926};


// Bottom Dielectric Part 15 (index: 928-929)
// Lines
Line(928) = {372,743};
Line(929) = {740,375};
// Curve Loop
Curve Loop(928) = { 928,-743,-742,-741,929,-374,-373,-372};
// Plane Surface
Plane Surface(928) = {928};


// Bottom Dielectric Part 16 (index: 930-931)
// Lines
Line(930) = {376,753};
Line(931) = {750,379};
// Curve Loop
Curve Loop(930) = { 930,-753,-752,-751,931,-378,-377,-376};
// Plane Surface
Plane Surface(930) = {930};


// Bottom Dielectric Part 17 (index: 932-933)
// Lines
Line(932) = {380,763};
Line(933) = {760,383};
// Curve Loop
Curve Loop(932) = { 932,-763,-762,-761,933,-382,-381,-380};
// Plane Surface
Plane Surface(932) = {932};


// Bottom Dielectric Part 18 (index: 934-935)
// Lines
Line(934) = {384,773};
Line(935) = {770,387};
// Curve Loop
Curve Loop(934) = { 934,-773,-772,-771,935,-386,-385,-384};
// Plane Surface
Plane Surface(934) = {934};


// Bottom Dielectric Part 19 (index: 936-937)
// Lines
Line(936) = {388,783};
Line(937) = {780,391};
// Curve Loop
Curve Loop(936) = { 936,-783,-782,-781,937,-390,-389,-388};
// Plane Surface
Plane Surface(936) = {936};


// Bottom Dielectric Part 20 (index: 938-939)
// Lines
Line(938) = {392,792};
Line(939) = {790,394};
// Curve Loop
Curve Loop(938) = { 938,-792,-791,939,-393,-392};
// Plane Surface
Plane Surface(938) = {938};


// Bottom Dielectric Part 21 (index: 940-947)
// Lines
Line(940) = {345,805};
Line(941) = {800,206};
Line(942) = {207,831};
Line(943) = {820,214};
Line(944) = {215,815};
Line(945) = {810,355};
Line(946) = {395,860};
Line(947) = {850,  6};
Line(948) = {  7,844};
Line(949) = {840,305};
// Curve Loop
Curve Loop(940) = { 940,-805,-804,-803,-802,-801, 941,-205,-204,-203,-202,-201,-200,-207, 942,-829,
                   -828,-827,-826,-825,-824,-823,-822,-821, 943,-213,-212,-211,-210,-217,-216,-215, 
                    944,-815,-814,-813,-812,-811, 945,-354,-353,-352,-351,-350,-395, 946,-858,-857,
                   -856,-855,-854,-853,-852,-851, 947,  -4,  -3,  -2,  -1, -16, -15, -14, -13, -12,
                    -11, -10,  -9,  -8,  -7,  -6, 948,-844,-843,-842,-841, 949,-304,-303,-302,-301,
                   -300,-345}; 
// Plane Surface
Plane Surface(940) = {940};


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


// Channel Electrode
ChEl[]   = Extrude {0,0,zel} { Surface{1}; };
vChEl    = ChEl[1];                   // Select the volume at second index of the output array   
tChEl    = ChEl[0];                   // The top surface is the first index of the output array

// Helium above the channel electrode
ChHe[]   = Extrude {0,0,dEl} { Surface{tChEl}; };
vChHe    = ChHe[1];                   // Helium volume
tChHe    = ChHe[0];                   // Top surface of helium

// Right Reservoir Electrode
R1El[]   = Extrude {0,0,zel} { Surface{300}; };
vR1El    = R1El[1];                   // Electrode volume
tR1El    = R1El[0];                   // Top surface of electrode

// Helium above the Right Reservoir Electrode
R1He[]   = Extrude {0,0,dEl} { Surface{tR1El}; };
vR1He    = R1He[1];                   // Helium volume
tR1He    = R1He[0];                   // Top surface of helium

// Left Reservoir Electrode
R2El[]   = Extrude {0,0,zel} { Surface{350}; };
vR2El    = R2El[1];                   // Electrode volume
tR2El    = R2El[0];                   // Top surface of electrode

// Helium above the Left Reservoir Electrode
R2He[]   = Extrude {0,0,dEl} { Surface{tR2El}; };
vR2He    = R2He[1];                   // Helium volume
tR2He    = R2He[0];                   // Top surface of helium

// Gate electrode 1
G1El[]   = Extrude {0,0,zel} { Surface{200}; };
vG1El    = G1El[1];                   // Electrode volume
tG1El    = G1El[0];                   // Top surface of electrode

// Helium above the Gate electrode 1
G1He[]   = Extrude {0,0,dEl} { Surface{tG1El}; };
vG1He    = G1He[1];                   // Helium volume
tG1He    = G1He[0];                   // Top surface of helium

// Gate electrode 2
G2El[]   = Extrude {0,0,zel} { Surface{210}; };
vG2El    = G2El[1];                   // Electrode volume
tG2El    = G2El[0];                   // Top surface of electrode

// Helium above the Gate electrode 2
G2He[]   = Extrude {0,0,dEl} { Surface{tG2El}; };
vG2He    = G2He[1];                   // Helium volume
tG2He    = G2He[0];                   // Top surface of helium


// Reservoir Ground Plane 1 / Top Dielectric Part 1 / Bottom Dielectric Part 1
RGP1[]   = Extrude {0,0,dch} { Surface{400}; };  // Ground Plane Volume
vRGP1    = RGP1[1];
tRGP1    = RGP1[0];
TDE1[]   = Extrude {0,0,dch} { Surface{600}; };  // Top Dielectric Volume
vTDE1    = TDE1[1];
tTDE1    = TDE1[0];
BDE1[]   = Extrude {0,0,dHe} { Surface{900}; };  // Bottom Dielectric Volume
vBDE1    = BDE1[1];
tBDE1    = BDE1[0];


// Reservoir Ground Plane 2 / Top Dielectric Part 2 / Bottom Dielectric Part 2
RGP2[]   = Extrude {0,0,dch} { Surface{410}; };  // Ground Plane Volume
vRGP2    = RGP2[1];
tRGP2    = RGP2[0];
TDE2[]   = Extrude {0,0,dch} { Surface{610}; };  // Top Dielectric Volume
vTDE2    = TDE2[1];
tTDE2    = TDE2[0];
BDE2[]   = Extrude {0,0,dHe} { Surface{902}; };  // Bottom Dielectric Volume
vBDE2    = BDE2[1];
tBDE2    = BDE2[0];


// Reservoir Ground Plane 3 / Top Dielectric Part 3 / Bottom Dielectric Part 3
RGP3[]   = Extrude {0,0,dch} { Surface{420}; };  // Ground Plane Volume
vRGP3    = RGP3[1];
tRGP3    = RGP3[0];
TDE3[]   = Extrude {0,0,dch} { Surface{620}; };  // Top Dielectric Volume
vTDE3    = TDE3[1];
tTDE3    = TDE3[0];
BDE3[]   = Extrude {0,0,dHe} { Surface{904}; };  // Bottom Dielectric Volume
vBDE3    = BDE3[1];
tBDE3    = BDE3[0];


// Reservoir Ground Plane 4 / Top Dielectric Part 4 / Bottom Dielectric Part 4
RGP4[]   = Extrude {0,0,dch} { Surface{430}; };  // Ground Plane Volume
vRGP4    = RGP4[1];
tRGP4    = RGP4[0];
TDE4[]   = Extrude {0,0,dch} { Surface{630}; };  // Top Dielectric Volume
vTDE4    = TDE4[1];
tTDE4    = TDE4[0];
BDE4[]   = Extrude {0,0,dHe} { Surface{906}; };  // Bottom Dielectric Volume
vBDE4    = BDE4[1];
tBDE4    = BDE4[0];


// Reservoir Ground Plane 5 / Top Dielectric Part 5 / Bottom Dielectric Part 5
RGP5[]   = Extrude {0,0,dch} { Surface{440}; };  // Ground Plane Volume
vRGP5    = RGP5[1];
tRGP5    = RGP5[0];
TDE5[]   = Extrude {0,0,dch} { Surface{640}; };  // Top Dielectric Volume
vTDE5    = TDE5[1];
tTDE5    = TDE5[0];
BDE5[]   = Extrude {0,0,dHe} { Surface{908}; };  // Bottom Dielectric Volume
vBDE5    = BDE5[1];
tBDE5    = BDE5[0];


// Reservoir Ground Plane 6 / Top Dielectric Part 6 / Bottom Dielectric Part 6
RGP6[]   = Extrude {0,0,dch} { Surface{450}; };  // Ground Plane Volume
vRGP6    = RGP6[1];
tRGP6    = RGP6[0];
TDE6[]   = Extrude {0,0,dch} { Surface{650}; };  // Top Dielectric Volume
vTDE6    = TDE6[1];
tTDE6    = TDE6[0];
BDE6[]   = Extrude {0,0,dHe} { Surface{910}; };  // Bottom Dielectric Volume
vBDE6    = BDE6[1];
tBDE6    = BDE6[0];


// Reservoir Ground Plane 7 / Top Dielectric Part 7 / Bottom Dielectric Part 7
RGP7[]   = Extrude {0,0,dch} { Surface{460}; };  // Ground Plane Volume
vRGP7    = RGP7[1];
tRGP7    = RGP7[0];
TDE7[]   = Extrude {0,0,dch} { Surface{660}; };  // Top Dielectric Volume
vTDE7    = TDE7[1];
tTDE7    = TDE7[0];
BDE7[]   = Extrude {0,0,dHe} { Surface{912}; };  // Bottom Dielectric Volume
vBDE7    = BDE7[1];
tBDE7    = BDE7[0];


// Reservoir Ground Plane 8 / Top Dielectric Part 8 / Bottom Dielectric Part 8
RGP8[]   = Extrude {0,0,dch} { Surface{470}; };  // Ground Plane Volume
vRGP8    = RGP8[1];
tRGP8    = RGP8[0];
TDE8[]   = Extrude {0,0,dch} { Surface{670}; };  // Top Dielectric Volume
vTDE8    = TDE8[1];
tTDE8    = TDE8[0];
BDE8[]   = Extrude {0,0,dHe} { Surface{914}; };  // Bottom Dielectric Volume
vBDE8    = BDE8[1];
tBDE8    = BDE8[0];


// Reservoir Ground Plane 9 / Top Dielectric Part 9 / Bottom Dielectric Part 9
RGP9[]   = Extrude {0,0,dch} { Surface{480}; };  // Ground Plane Volume
vRGP9    = RGP9[1];
tRGP9    = RGP9[0];
TDE9[]   = Extrude {0,0,dch} { Surface{680}; };  // Top Dielectric Volume
vTDE9    = TDE9[1];
tTDE9    = TDE9[0];
BDE9[]   = Extrude {0,0,dHe} { Surface{916}; };  // Bottom Dielectric Volume
vBDE9    = BDE9[1];
tBDE9    = BDE9[0]; 


// Reservoir Ground Plane 10 / Top Dielectric Part 10 / Bottom Dielectric Part 10
RGP10[]  = Extrude {0,0,dch} { Surface{490}; };  // Ground Plane Volume
vRGP10   = RGP10[1];
tRGP10   = RGP10[0];
TDE10[]  = Extrude {0,0,dch} { Surface{690}; };  // Top Dielectric Volume
vTDE10   = TDE10[1];
tTDE10   = TDE10[0];
BDE10[]  = Extrude {0,0,dHe} { Surface{918}; };  // Bottom Dielectric Volume
vBDE10   = BDE10[1];
tBDE10   = BDE10[0];


// Reservoir Ground Plane 11 / Top Dielectric Part 11 / Bottom Dielectric Part 11
RGP11[]  = Extrude {0,0,dch} { Surface{500}; };  // Ground Plane Volume
vRGP11   = RGP11[1];
tRGP11   = RGP11[0];
TDE11[]  = Extrude {0,0,dch} { Surface{700}; };  // Top Dielectric Volume
vTDE11   = TDE11[1];
tTDE11   = TDE11[0];
BDE11[]  = Extrude {0,0,dHe} { Surface{920}; };  // Bottom Dielectric Volume
vBDE11   = BDE11[1];
tBDE11   = BDE11[0];


// Reservoir Ground Plane 12 / Top Dielectric Part 12 / Bottom Dielectric Part 12
RGP12[]  = Extrude {0,0,dch} { Surface{510}; };  // Ground Plane Volume
vRGP12   = RGP12[1];
tRGP12   = RGP12[0];
TDE12[]  = Extrude {0,0,dch} { Surface{710}; };  // Top Dielectric Volume
vTDE12   = TDE12[1];
tTDE12   = TDE12[0];
BDE12[]  = Extrude {0,0,dHe} { Surface{922}; };  // Bottom Dielectric Volume
vBDE12   = BDE12[1];
tBDE12   = BDE12[0];


// Reservoir Ground Plane 13 / Top Dielectric Part 13 / Bottom Dielectric Part 13
RGP13[]  = Extrude {0,0,dch} { Surface{520}; };  // Ground Plane Volume
vRGP13   = RGP13[1];
tRGP13   = RGP13[0];
TDE13[]  = Extrude {0,0,dch} { Surface{720}; };  // Top Dielectric Volume
vTDE13   = TDE13[1];
tTDE13   = TDE13[0];
BDE13[]  = Extrude {0,0,dHe} { Surface{924}; };  // Bottom Dielectric Volume
vBDE13   = BDE13[1];
tBDE13   = BDE13[0];


// Reservoir Ground Plane 14 / Top Dielectric Part 14 / Bottom Dielectric Part 14
RGP14[]  = Extrude {0,0,dch} { Surface{530}; };  // Ground Plane Volume
vRGP14   = RGP14[1];
tRGP14   = RGP14[0];
TDE14[]  = Extrude {0,0,dch} { Surface{730}; };  // Top Dielectric Volume
vTDE14   = TDE14[1];
tTDE14   = TDE14[0];
BDE14[]  = Extrude {0,0,dHe} { Surface{926}; };  // Bottom Dielectric Volume
vBDE14   = BDE14[1];
tBDE14   = BDE14[0]; 


// Reservoir Ground Plane 15 / Top Dielectric Part 15 / Bottom Dielectric Part 15
RGP15[]  = Extrude {0,0,dch} { Surface{540}; };  // Ground Plane Volume
vRGP15   = RGP15[1];
tRGP15   = RGP15[0];
TDE15[]  = Extrude {0,0,dch} { Surface{740}; };  // Top Dielectric Volume
vTDE15   = TDE15[1];
tTDE15   = TDE15[0];
BDE15[]  = Extrude {0,0,dHe} { Surface{928}; };  // Bottom Dielectric Volume
vBDE15   = BDE15[1];
tBDE15   = BDE15[0];


// Reservoir Ground Plane 16 / Top Dielectric Part 16 / Bottom Dielectric Part 16
RGP16[]  = Extrude {0,0,dch} { Surface{550}; };  // Ground Plane Volume
vRGP16   = RGP16[1];
tRGP16   = RGP16[0];
TDE16[]  = Extrude {0,0,dch} { Surface{750}; };  // Top Dielectric Volume
vTDE16   = TDE16[1];
tTDE16   = TDE16[0];
BDE16[]  = Extrude {0,0,dHe} { Surface{930}; };  // Bottom Dielectric Volume
vBDE16   = BDE16[1];
tBDE16   = BDE16[0];


// Reservoir Ground Plane 17 / Top Dielectric Part 17 / Bottom Dielectric Part 17
RGP17[]  = Extrude {0,0,dch} { Surface{560}; };  // Ground Plane Volume
vRGP17   = RGP17[1];
tRGP17   = RGP17[0];
TDE17[]  = Extrude {0,0,dch} { Surface{760}; };  // Top Dielectric Volume
vTDE17   = TDE17[1];
tTDE17   = TDE17[0];
BDE17[]  = Extrude {0,0,dHe} { Surface{932}; };  // Bottom Dielectric Volume
vBDE17   = BDE17[1];
tBDE17   = BDE17[0];


// Reservoir Ground Plane 18 / Top Dielectric Part 18 / Bottom Dielectric Part 18
RGP18[]  = Extrude {0,0,dch} { Surface{570}; };  // Ground Plane Volume
vRGP18   = RGP18[1];
tRGP18   = RGP18[0];
TDE18[]  = Extrude {0,0,dch} { Surface{770}; };  // Top Dielectric Volume
vTDE18   = TDE18[1];
tTDE18   = TDE18[0];
BDE18[]  = Extrude {0,0,dHe} { Surface{934}; };  // Bottom Dielectric Volume
vBDE18   = BDE18[1];
tBDE18   = BDE18[0];


// Reservoir Ground Plane 19 / Top Dielectric Part 19 / Bottom Dielectric Part 19
RGP19[]  = Extrude {0,0,dch} { Surface{580}; };  // Ground Plane Volume
vRGP19   = RGP19[1];
tRGP19   = RGP19[0];
TDE19[]  = Extrude {0,0,dch} { Surface{780}; };  // Top Dielectric Volume
vTDE19   = TDE19[1];
tTDE19   = TDE19[0];
BDE19[]  = Extrude {0,0,dHe} { Surface{936}; };  // Bottom Dielectric Volume
vBDE19   = BDE19[1];
tBDE19   = BDE19[0];


// Reservoir Ground Plane 20 / Top Dielectric Part 20 / Bottom Dielectric Part 20
RGP20[]  = Extrude {0,0,dch} { Surface{590}; };  // Ground Plane Volume
vRGP20   = RGP20[1];
tRGP20   = RGP20[0];
TDE20[]  = Extrude {0,0,dch} { Surface{790}; };  // Top Dielectric Volume
vTDE20   = TDE20[1];
tTDE20   = TDE20[0];
BDE20[]  = Extrude {0,0,dHe} { Surface{938}; };  // Bottom Dielectric Volume
vBDE20   = BDE20[1];
tBDE20   = BDE20[0];


// Top Dielectric Part 21
TDE21[]  = Extrude {0,0,dch} { Surface{800}; };  // Top Dielectric Volume
vTDE21   = TDE21[1];
tTDE21   = TDE21[0];

// Bottom Dielectric Part 21
BDE21[]  = Extrude {0,0,dHe} { Surface{940}; };
vBDE21   = BDE21[1];                             // Bottom Dielectric Volume
tBDE21   = BDE21[0];

// Top Dielectric Part 22
TDE22[]  = Extrude {0,0,dch} { Surface{810}; };  // Top Dielectric Volume
vTDE22   = TDE22[1];
tTDE22   = TDE22[0];

// Top Dielectric Part 23
TDE23[]  = Extrude {0,0,dch} { Surface{820}; };  // Top Dielectric Volume
vTDE23   = TDE23[1];
tTDE23   = TDE23[0];

// Top Dielectric Part 24
TDE24[]  = Extrude {0,0,dch} { Surface{840}; };  // Top Dielectric Volume
vTDE24   = TDE24[1];
tTDE24   = TDE24[0];

// Top Dielectric Part 25
TDE25[]  = Extrude {0,0,dch} { Surface{850}; };  // Top Dielectric Volume
vTDE25   = TDE25[1];
tTDE25   = TDE25[0];


// Resonator Dielectric Volume
RDE[]    = Extrude {0,0,dch} { Surface{50}; };   // Resonator Dielectric Volume
vRDE     = RDE[1];
tRDE     = RDE[0];


// Ground Plane part 1
GRP1[]    = Extrude {0,0,dch} { Surface{30}; };   // Ground Plane Volume
vGRP1     = GRP1[1];
tGRP1     = GRP1[0];
// Ground Plane part 2
GRP2[]    = Extrude {0,0,dch} { Surface{70}; };   // Ground Plane Volume
vGRP2     = GRP2[1];
tGRP2     = GRP2[0];
// Ground Plane part 3
GRP3[]    = Extrude {0,0,dch} { Surface{110}; };  // Ground Plane Volume
vGRP3     = GRP3[1];
tGRP3     = GRP3[0];
// Ground Plane part 4
GRP4[]    = Extrude {0,0,dch} { Surface{120}; };  // Ground Plane Volume
vGRP4     = GRP4[1];
tGRP4     = GRP4[0];
// Ground Plane part 5
GRP5[]    = Extrude {0,0,dch} { Surface{150}; };  // Ground Plane Volume
vGRP5     = GRP5[1];
tGRP5     = GRP5[0];
// Ground Plane part 6
GRP6[]    = Extrude {0,0,dch} { Surface{190}; };  // Ground Plane Volume
vGRP6     = GRP6[1];
tGRP6     = GRP6[0];


// Pinch gate part 1
PNG1[]    = Extrude {0,0,dch} { Surface{90}; };   // Pinch gate Volume
vPNG1     = PNG1[1];
tPNG1     = PNG1[0];
// Pinch gate part 2
PNG2[]    = Extrude {0,0,dch} { Surface{100}; };  // Pinch gate Volume
vPNG2     = PNG2[1];
tPNG2     = PNG2[0];
// Pinch gate part 3
PNG3[]    = Extrude {0,0,dch} { Surface{130}; };  // Pinch gate Volume
vPNG3     = PNG3[1];
tPNG3     = PNG3[0];
// Pinch gate part 4
PNG4[]    = Extrude {0,0,dch} { Surface{140}; };  // Pinch gate Volume
vPNG4     = PNG4[1];
tPNG4     = PNG4[0];
// Pinch gate part 5
PNG5[]    = Extrude {0,0,dch} { Surface{170}; };  // Pinch gate Volume
vPNG5     = PNG5[1];
tPNG5     = PNG5[0];
// Pinch gate part 6
PNG6[]    = Extrude {0,0,dch} { Surface{180}; };  // Pinch gate Volume
vPNG6     = PNG6[1];
tPNG6     = PNG6[0];


// Top Electrode Volumes ---------------------------------------------------------------------------------------------------------

// Resonator Electrode (above resonator dielectric)
REl[]    = Extrude {0,0,zel} { Surface{tRDE}; };
vREl     = REl[1];

// Reservoir Ground Plane 1 Electrode
RGP1El[]  = Extrude {0,0,zel} { Surface{tRGP1}; };
vRGP1El   = RGP1El[1];
// Reservoir Ground Plane 2 Electrode
RGP2El[]  = Extrude {0,0,zel} { Surface{tRGP2}; };
vRGP2El   = RGP2El[1];
// Reservoir Ground Plane 3 Electrode
RGP3El[]  = Extrude {0,0,zel} { Surface{tRGP3}; };
vRGP3El   = RGP3El[1];
// Reservoir Ground Plane 4 Electrode
RGP4El[]  = Extrude {0,0,zel} { Surface{tRGP4}; };
vRGP4El   = RGP4El[1];
// Reservoir Ground Plane 5 Electrode
RGP5El[]  = Extrude {0,0,zel} { Surface{tRGP5}; };
vRGP5El   = RGP5El[1];
// Reservoir Ground Plane 6 Electrode
RGP6El[]  = Extrude {0,0,zel} { Surface{tRGP6}; };
vRGP6El   = RGP6El[1];
// Reservoir Ground Plane 7 Electrode
RGP7El[]  = Extrude {0,0,zel} { Surface{tRGP7}; };
vRGP7El   = RGP7El[1];
// Reservoir Ground Plane 8 Electrode
RGP8El[]  = Extrude {0,0,zel} { Surface{tRGP8}; };
vRGP8El   = RGP8El[1];
// Reservoir Ground Plane 9 Electrode
RGP9El[]  = Extrude {0,0,zel} { Surface{tRGP9}; };
vRGP9El   = RGP9El[1];
// Reservoir Ground Plane 10 Electrode
RGP10El[] = Extrude {0,0,zel} { Surface{tRGP10}; };
vRGP10El  = RGP10El[1];
// Reservoir Ground Plane 11 Electrode
RGP11El[] = Extrude {0,0,zel} { Surface{tRGP11}; };
vRGP11El  = RGP11El[1];
// Reservoir Ground Plane 12 Electrode
RGP12El[] = Extrude {0,0,zel} { Surface{tRGP12}; };
vRGP12El  = RGP12El[1];
// Reservoir Ground Plane 13 Electrode
RGP13El[] = Extrude {0,0,zel} { Surface{tRGP13}; };
vRGP13El  = RGP13El[1];
// Reservoir Ground Plane 14 Electrode
RGP14El[] = Extrude {0,0,zel} { Surface{tRGP14}; };
vRGP14El  = RGP14El[1];
// Reservoir Ground Plane 15 Electrode
RGP15El[] = Extrude {0,0,zel} { Surface{tRGP15}; };
vRGP15El  = RGP15El[1];
// Reservoir Ground Plane 16 Electrode
RGP16El[] = Extrude {0,0,zel} { Surface{tRGP16}; };
vRGP16El  = RGP16El[1];
// Reservoir Ground Plane 17 Electrode
RGP17El[] = Extrude {0,0,zel} { Surface{tRGP17}; };
vRGP17El  = RGP17El[1];
// Reservoir Ground Plane 18 Electrode
RGP18El[] = Extrude {0,0,zel} { Surface{tRGP18}; };
vRGP18El  = RGP18El[1];
// Reservoir Ground Plane 19 Electrode
RGP19El[] = Extrude {0,0,zel} { Surface{tRGP19}; };
vRGP19El  = RGP19El[1];
// Reservoir Ground Plane 20 Electrode
RGP20El[] = Extrude {0,0,zel} { Surface{tRGP20}; };
vRGP20El  = RGP20El[1];


// Ground Plane part 1 Electrode
GP1El[]   = Extrude {0,0,zel} { Surface{tGRP1}; };
vGP1El    = GP1El[1];
// Ground Plane part 2 Electrode
GP2El[]   = Extrude {0,0,zel} { Surface{tGRP2}; };
vGP2El    = GP2El[1];
// Ground Plane part 3 Electrode
GP3El[]   = Extrude {0,0,zel} { Surface{tGRP3}; };
vGP3El    = GP3El[1];
// Ground Plane part 4 Electrode
GP4El[]   = Extrude {0,0,zel} { Surface{tGRP4}; };
vGP4El    = GP4El[1];
// Ground Plane part 5 Electrode
GP5El[]   = Extrude {0,0,zel} { Surface{tGRP5}; };
vGP5El    = GP5El[1];
// Ground Plane part 6 Electrode
GP6El[]   = Extrude {0,0,zel} { Surface{tGRP6}; };
vGP6El    = GP6El[1];


// Pinch gate part 1 Electrode
PG1El[]   = Extrude {0,0,zel} { Surface{tPNG1}; };
vPG1El    = PG1El[1];
// Pinch gate part 2 Electrode
PG2El[]   = Extrude {0,0,zel} { Surface{tPNG2}; };
vPG2El    = PG2El[1];
// Pinch gate part 3 Electrode
PG3El[]   = Extrude {0,0,zel} { Surface{tPNG3}; };
vPG3El    = PG3El[1];
// Pinch gate part 4 Electrode
PG4El[]   = Extrude {0,0,zel} { Surface{tPNG4}; };
vPG4El    = PG4El[1];
// Pinch gate part 5 Electrode
PG5El[]   = Extrude {0,0,zel} { Surface{tPNG5}; };
vPG5El    = PG5El[1];
// Pinch gate part 6 Electrode
PG6El[]   = Extrude {0,0,zel} { Surface{tPNG6}; };
vPG6El    = PG6El[1];


// Top Vacuum Volume
TVac[]    = Extrude {0,0, -tv + dch + zel} { Surface{9000}; };
vTVac     = TVac[1];

// Bottom Wafer Volume
BWaf[]    = Extrude {0,0, bw} { Surface{9010}; };
vBWaf     = BWaf[1];



// Vacuum Volumes ----------------------------------------------------------------------------------------------------------------

// Top Dielectric Vacuum parts

// Top Dielectric Vacuum part 1
TDEV1[]   = Extrude {0,0,zel} { Surface{tTDE1}; };
vTDEV1    = TDEV1[1];
// Top Dielectric Vacuum part 2
TDEV2[]   = Extrude {0,0,zel} { Surface{tTDE2}; };
vTDEV2    = TDEV2[1];
// Top Dielectric Vacuum part 3
TDEV3[]   = Extrude {0,0,zel} { Surface{tTDE3}; };
vTDEV3    = TDEV3[1];
// Top Dielectric Vacuum part 4
TDEV4[]   = Extrude {0,0,zel} { Surface{tTDE4}; };
vTDEV4    = TDEV4[1];
// Top Dielectric Vacuum part 5
TDEV5[]   = Extrude {0,0,zel} { Surface{tTDE5}; };
vTDEV5    = TDEV5[1];
// Top Dielectric Vacuum part 6
TDEV6[]   = Extrude {0,0,zel} { Surface{tTDE6}; };
vTDEV6    = TDEV6[1];
// Top Dielectric Vacuum part 7
TDEV7[]   = Extrude {0,0,zel} { Surface{tTDE7}; };
vTDEV7    = TDEV7[1];
// Top Dielectric Vacuum part 8
TDEV8[]   = Extrude {0,0,zel} { Surface{tTDE8}; };
vTDEV8    = TDEV8[1];
// Top Dielectric Vacuum part 9
TDEV9[]   = Extrude {0,0,zel} { Surface{tTDE9}; };
vTDEV9    = TDEV9[1];
// Top Dielectric Vacuum part 10
TDEV10[]  = Extrude {0,0,zel} { Surface{tTDE10}; };
vTDEV10   = TDEV10[1];
// Top Dielectric Vacuum part 11
TDEV11[]  = Extrude {0,0,zel} { Surface{tTDE11}; };
vTDEV11   = TDEV11[1];
// Top Dielectric Vacuum part 12
TDEV12[]  = Extrude {0,0,zel} { Surface{tTDE12}; };
vTDEV12   = TDEV12[1];
// Top Dielectric Vacuum part 13
TDEV13[]  = Extrude {0,0,zel} { Surface{tTDE13}; };
vTDEV13   = TDEV13[1];
// Top Dielectric Vacuum part 14
TDEV14[]  = Extrude {0,0,zel} { Surface{tTDE14}; };
vTDEV14   = TDEV14[1];
// Top Dielectric Vacuum part 15
TDEV15[]  = Extrude {0,0,zel} { Surface{tTDE15}; };
vTDEV15   = TDEV15[1];
// Top Dielectric Vacuum part 16
TDEV16[]  = Extrude {0,0,zel} { Surface{tTDE16}; };
vTDEV16   = TDEV16[1];
// Top Dielectric Vacuum part 17
TDEV17[]  = Extrude {0,0,zel} { Surface{tTDE17}; };
vTDEV17   = TDEV17[1];
// Top Dielectric Vacuum part 18
TDEV18[]  = Extrude {0,0,zel} { Surface{tTDE18}; };
vTDEV18   = TDEV18[1];
// Top Dielectric Vacuum part 19
TDEV19[]  = Extrude {0,0,zel} { Surface{tTDE19}; };
vTDEV19   = TDEV19[1];
// Top Dielectric Vacuum part 20
TDEV20[]  = Extrude {0,0,zel} { Surface{tTDE20}; };
vTDEV20   = TDEV20[1];
// Top Dielectric Vacuum part 21
TDEV21[]  = Extrude {0,0,zel} { Surface{tTDE21}; };
vTDEV21   = TDEV21[1];
// Top Dielectric Vacuum part 22
TDEV22[]  = Extrude {0,0,zel} { Surface{tTDE22}; };
vTDEV22   = TDEV22[1];
// Top Dielectric Vacuum part 23
TDEV23[]  = Extrude {0,0,zel} { Surface{tTDE23}; };
vTDEV23   = TDEV23[1];
// Top Dielectric Vacuum part 24
TDEV24[]  = Extrude {0,0,zel} { Surface{tTDE24}; };
vTDEV24   = TDEV24[1];
// Top Dielectric Vacuum part 25
TDEV25[]  = Extrude {0,0,zel} { Surface{tTDE25}; };
vTDEV25   = TDEV25[1];



// Bottom Dielectric Vacuum parts

// Bottom Dielectric Vacuum part 1
BDEV1[]   = Extrude {0,0,dVH} { Surface{tBDE1}; };
vBDEV1    = BDEV1[1];
// Bottom Dielectric Vacuum part 2
BDEV2[]   = Extrude {0,0,dVH} { Surface{tBDE2}; };
vBDEV2    = BDEV2[1];
// Bottom Dielectric Vacuum part 3
BDEV3[]   = Extrude {0,0,dVH} { Surface{tBDE3}; };
vBDEV3    = BDEV3[1];
// Bottom Dielectric Vacuum part 4
BDEV4[]   = Extrude {0,0,dVH} { Surface{tBDE4}; };
vBDEV4    = BDEV4[1];
// Bottom Dielectric Vacuum part 5
BDEV5[]   = Extrude {0,0,dVH} { Surface{tBDE5}; };
vBDEV5    = BDEV5[1];
// Bottom Dielectric Vacuum part 6
BDEV6[]   = Extrude {0,0,dVH} { Surface{tBDE6}; };
vBDEV6    = BDEV6[1];
// Bottom Dielectric Vacuum part 7
BDEV7[]   = Extrude {0,0,dVH} { Surface{tBDE7}; };
vBDEV7    = BDEV7[1];
// Bottom Dielectric Vacuum part 8
BDEV8[]   = Extrude {0,0,dVH} { Surface{tBDE8}; };
vBDEV8    = BDEV8[1];
// Bottom Dielectric Vacuum part 9
BDEV9[]   = Extrude {0,0,dVH} { Surface{tBDE9}; };
vBDEV9    = BDEV9[1];
// Bottom Dielectric Vacuum part 10
BDEV10[]  = Extrude {0,0,dVH} { Surface{tBDE10}; };
vBDEV10   = BDEV10[1];
// Bottom Dielectric Vacuum part 11
BDEV11[]  = Extrude {0,0,dVH} { Surface{tBDE11}; };
vBDEV11   = BDEV11[1];
// Bottom Dielectric Vacuum part 12
BDEV12[]  = Extrude {0,0,dVH} { Surface{tBDE12}; };
vBDEV12   = BDEV12[1];
// Bottom Dielectric Vacuum part 13
BDEV13[]  = Extrude {0,0,dVH} { Surface{tBDE13}; };
vBDEV13   = BDEV13[1];
// Bottom Dielectric Vacuum part 14
BDEV14[]  = Extrude {0,0,dVH} { Surface{tBDE14}; };
vBDEV14   = BDEV14[1];
// Bottom Dielectric Vacuum part 15
BDEV15[]  = Extrude {0,0,dVH} { Surface{tBDE15}; };
vBDEV15   = BDEV15[1];
// Bottom Dielectric Vacuum part 16
BDEV16[]  = Extrude {0,0,dVH} { Surface{tBDE16}; };
vBDEV16   = BDEV16[1];
// Bottom Dielectric Vacuum part 17
BDEV17[]  = Extrude {0,0,dVH} { Surface{tBDE17}; };
vBDEV17   = BDEV17[1];
// Bottom Dielectric Vacuum part 18
BDEV18[]  = Extrude {0,0,dVH} { Surface{tBDE18}; };
vBDEV18   = BDEV18[1];
// Bottom Dielectric Vacuum part 19
BDEV19[]  = Extrude {0,0,dVH} { Surface{tBDE19}; };
vBDEV19   = BDEV19[1];
// Bottom Dielectric Vacuum part 20
BDEV20[]  = Extrude {0,0,dVH} { Surface{tBDE20}; };
vBDEV20   = BDEV20[1];
// Bottom Dielectric Vacuum part 21
BDEV21[]  = Extrude {0,0,dVH} { Surface{tBDE21}; };
vBDEV21   = BDEV21[1];


// Bottom Electrode Vacuum parts

// Channel electrode
CEV[]     = Extrude {0,0,dVH} { Surface{tChHe}; };
vCEV      = CEV[1];
// Right reservoir electrode
R1V[]     = Extrude {0,0,dVH} { Surface{tR1He}; };
vR1V      = R1V[1];
// Left reservoir electrode
R2V[]     = Extrude {0,0,dVH} { Surface{tR2He}; };
vR2V      = R2V[1];
// Gate electrode 1
G1V[]     = Extrude {0,0,dVH} { Surface{tG1He}; };
vG1V      = G1V[1];
// Gate electrode 2
G2V[]     = Extrude {0,0,dVH} { Surface{tG2He}; };
vG2V      = G2V[1];



// Volume Operations -------------------------------------------------------------------------------------------------------------

// Create a unified Dielectric volume
DE1[]  = BooleanUnion{ Volume{ vRGP1   }; Delete; }{ Volume{ vTDE1  }; Delete; };
DE2[]  = BooleanUnion{ Volume{ DE1[0]  }; Delete; }{ Volume{ vTDE2  }; Delete; };
DE3[]  = BooleanUnion{ Volume{ DE2[0]  }; Delete; }{ Volume{ vTDE3  }; Delete; };
DE4[]  = BooleanUnion{ Volume{ DE3[0]  }; Delete; }{ Volume{ vTDE4  }; Delete; };
DE5[]  = BooleanUnion{ Volume{ DE4[0]  }; Delete; }{ Volume{ vTDE5  }; Delete; };
DE6[]  = BooleanUnion{ Volume{ DE5[0]  }; Delete; }{ Volume{ vTDE6  }; Delete; };
DE7[]  = BooleanUnion{ Volume{ DE6[0]  }; Delete; }{ Volume{ vTDE7  }; Delete; };
DE8[]  = BooleanUnion{ Volume{ DE7[0]  }; Delete; }{ Volume{ vTDE8  }; Delete; };
DE9[]  = BooleanUnion{ Volume{ DE8[0]  }; Delete; }{ Volume{ vTDE9  }; Delete; };
DE10[] = BooleanUnion{ Volume{ DE9[0]  }; Delete; }{ Volume{ vTDE10 }; Delete; };
DE11[] = BooleanUnion{ Volume{ DE10[0] }; Delete; }{ Volume{ vTDE11 }; Delete; };
DE12[] = BooleanUnion{ Volume{ DE11[0] }; Delete; }{ Volume{ vTDE12 }; Delete; };
DE13[] = BooleanUnion{ Volume{ DE12[0] }; Delete; }{ Volume{ vTDE13 }; Delete; };
DE14[] = BooleanUnion{ Volume{ DE13[0] }; Delete; }{ Volume{ vTDE14 }; Delete; };
DE15[] = BooleanUnion{ Volume{ DE14[0] }; Delete; }{ Volume{ vTDE15 }; Delete; };
DE16[] = BooleanUnion{ Volume{ DE15[0] }; Delete; }{ Volume{ vTDE16 }; Delete; };
DE17[] = BooleanUnion{ Volume{ DE16[0] }; Delete; }{ Volume{ vTDE17 }; Delete; };
DE18[] = BooleanUnion{ Volume{ DE17[0] }; Delete; }{ Volume{ vTDE18 }; Delete; };
DE19[] = BooleanUnion{ Volume{ DE18[0] }; Delete; }{ Volume{ vTDE19 }; Delete; };
DE20[] = BooleanUnion{ Volume{ DE19[0] }; Delete; }{ Volume{ vTDE20 }; Delete; };
DE21[] = BooleanUnion{ Volume{ DE20[0] }; Delete; }{ Volume{ vTDE21 }; Delete; };
DE22[] = BooleanUnion{ Volume{ DE21[0] }; Delete; }{ Volume{ vTDE22 }; Delete; };
DE23[] = BooleanUnion{ Volume{ DE22[0] }; Delete; }{ Volume{ vTDE23 }; Delete; };
DE24[] = BooleanUnion{ Volume{ DE23[0] }; Delete; }{ Volume{ vTDE24 }; Delete; };
DE25[] = BooleanUnion{ Volume{ DE24[0] }; Delete; }{ Volume{ vTDE25 }; Delete; };
DE26[] = BooleanUnion{ Volume{ DE25[0] }; Delete; }{ Volume{ vRGP2  }; Delete; };
DE27[] = BooleanUnion{ Volume{ DE26[0] }; Delete; }{ Volume{ vRGP3  }; Delete; };
DE28[] = BooleanUnion{ Volume{ DE27[0] }; Delete; }{ Volume{ vRGP4  }; Delete; };
DE29[] = BooleanUnion{ Volume{ DE28[0] }; Delete; }{ Volume{ vRGP5  }; Delete; };
DE30[] = BooleanUnion{ Volume{ DE29[0] }; Delete; }{ Volume{ vRGP6  }; Delete; };
DE31[] = BooleanUnion{ Volume{ DE30[0] }; Delete; }{ Volume{ vRGP7  }; Delete; };
DE32[] = BooleanUnion{ Volume{ DE31[0] }; Delete; }{ Volume{ vRGP8  }; Delete; };
DE33[] = BooleanUnion{ Volume{ DE32[0] }; Delete; }{ Volume{ vRGP9  }; Delete; };
DE34[] = BooleanUnion{ Volume{ DE33[0] }; Delete; }{ Volume{ vRGP10 }; Delete; };
DE35[] = BooleanUnion{ Volume{ DE34[0] }; Delete; }{ Volume{ vRGP11 }; Delete; };
DE36[] = BooleanUnion{ Volume{ DE35[0] }; Delete; }{ Volume{ vRGP12 }; Delete; };
DE37[] = BooleanUnion{ Volume{ DE36[0] }; Delete; }{ Volume{ vRGP13 }; Delete; };
DE38[] = BooleanUnion{ Volume{ DE37[0] }; Delete; }{ Volume{ vRGP14 }; Delete; };
DE39[] = BooleanUnion{ Volume{ DE38[0] }; Delete; }{ Volume{ vRGP15 }; Delete; };
DE40[] = BooleanUnion{ Volume{ DE39[0] }; Delete; }{ Volume{ vRGP16 }; Delete; };
DE41[] = BooleanUnion{ Volume{ DE40[0] }; Delete; }{ Volume{ vRGP17 }; Delete; };
DE42[] = BooleanUnion{ Volume{ DE41[0] }; Delete; }{ Volume{ vRGP18 }; Delete; };
DE43[] = BooleanUnion{ Volume{ DE42[0] }; Delete; }{ Volume{ vRGP19 }; Delete; };
DE44[] = BooleanUnion{ Volume{ DE43[0] }; Delete; }{ Volume{ vRGP20 }; Delete; };
DE45[] = BooleanUnion{ Volume{ DE44[0] }; Delete; }{ Volume{ vGRP1  }; Delete; };
DE46[] = BooleanUnion{ Volume{ DE45[0] }; Delete; }{ Volume{ vGRP2  }; Delete; };
DE47[] = BooleanUnion{ Volume{ DE46[0] }; Delete; }{ Volume{ vGRP3  }; Delete; };
DE48[] = BooleanUnion{ Volume{ DE47[0] }; Delete; }{ Volume{ vGRP4  }; Delete; };
DE49[] = BooleanUnion{ Volume{ DE48[0] }; Delete; }{ Volume{ vGRP5  }; Delete; };
DE50[] = BooleanUnion{ Volume{ DE49[0] }; Delete; }{ Volume{ vGRP6  }; Delete; };
DE51[] = BooleanUnion{ Volume{ DE50[0] }; Delete; }{ Volume{ vPNG1  }; Delete; };
DE52[] = BooleanUnion{ Volume{ DE51[0] }; Delete; }{ Volume{ vPNG2  }; Delete; };
DE53[] = BooleanUnion{ Volume{ DE52[0] }; Delete; }{ Volume{ vPNG3  }; Delete; };
DE54[] = BooleanUnion{ Volume{ DE53[0] }; Delete; }{ Volume{ vPNG4  }; Delete; };
DE55[] = BooleanUnion{ Volume{ DE54[0] }; Delete; }{ Volume{ vPNG5  }; Delete; };
DE56[] = BooleanUnion{ Volume{ DE55[0] }; Delete; }{ Volume{ vPNG6  }; Delete; };
DE57[] = BooleanUnion{ Volume{ DE56[0] }; Delete; }{ Volume{ vRDE   }; Delete; };
DE58[] = BooleanUnion{ Volume{ DE57[0] }; Delete; }{ Volume{ vRGP1  }; Delete; };
vDE    = DE58[0];


// Create a unified Helium volume
H1[]  = BooleanUnion{ Volume{ vBDE1  }; Delete; }{ Volume{ vBDE2  }; Delete; };
H2[]  = BooleanUnion{ Volume{ H1[0]  }; Delete; }{ Volume{ vBDE3  }; Delete; };
H3[]  = BooleanUnion{ Volume{ H2[0]  }; Delete; }{ Volume{ vBDE4  }; Delete; };
H4[]  = BooleanUnion{ Volume{ H3[0]  }; Delete; }{ Volume{ vBDE5  }; Delete; };
H5[]  = BooleanUnion{ Volume{ H4[0]  }; Delete; }{ Volume{ vBDE6  }; Delete; };
H6[]  = BooleanUnion{ Volume{ H5[0]  }; Delete; }{ Volume{ vBDE7  }; Delete; };
H7[]  = BooleanUnion{ Volume{ H6[0]  }; Delete; }{ Volume{ vBDE8  }; Delete; };
H8[]  = BooleanUnion{ Volume{ H7[0]  }; Delete; }{ Volume{ vBDE9  }; Delete; };
H9[]  = BooleanUnion{ Volume{ H8[0]  }; Delete; }{ Volume{ vBDE10 }; Delete; };
H10[] = BooleanUnion{ Volume{ H9[0]  }; Delete; }{ Volume{ vBDE11 }; Delete; };
H11[] = BooleanUnion{ Volume{ H10[0] }; Delete; }{ Volume{ vBDE12 }; Delete; };
H12[] = BooleanUnion{ Volume{ H11[0] }; Delete; }{ Volume{ vBDE13 }; Delete; };
H13[] = BooleanUnion{ Volume{ H12[0] }; Delete; }{ Volume{ vBDE14 }; Delete; };
H14[] = BooleanUnion{ Volume{ H13[0] }; Delete; }{ Volume{ vBDE15 }; Delete; };
H15[] = BooleanUnion{ Volume{ H14[0] }; Delete; }{ Volume{ vBDE16 }; Delete; };
H16[] = BooleanUnion{ Volume{ H15[0] }; Delete; }{ Volume{ vBDE17 }; Delete; };
H17[] = BooleanUnion{ Volume{ H16[0] }; Delete; }{ Volume{ vBDE18 }; Delete; };
H18[] = BooleanUnion{ Volume{ H17[0] }; Delete; }{ Volume{ vBDE19 }; Delete; };
H19[] = BooleanUnion{ Volume{ H18[0] }; Delete; }{ Volume{ vBDE20 }; Delete; };
H20[] = BooleanUnion{ Volume{ H19[0] }; Delete; }{ Volume{ vBDE21 }; Delete; };
H21[] = BooleanUnion{ Volume{ H20[0] }; Delete; }{ Volume{ vChHe  }; Delete; };
H22[] = BooleanUnion{ Volume{ H21[0] }; Delete; }{ Volume{ vR1He  }; Delete; };
H23[] = BooleanUnion{ Volume{ H22[0] }; Delete; }{ Volume{ vR2He  }; Delete; };
H24[] = BooleanUnion{ Volume{ H23[0] }; Delete; }{ Volume{ vG1He  }; Delete; };
H25[] = BooleanUnion{ Volume{ H24[0] }; Delete; }{ Volume{ vG2He  }; Delete; };
vHe   = H25[0];


// Create a unified Ground Plane volume
GP1[]  = BooleanUnion{ Volume{ vGP1El  }; Delete; }{ Volume{ vGP2El   }; Delete; };
GP2[]  = BooleanUnion{ Volume{ GP1[0]  }; Delete; }{ Volume{ vGP3El   }; Delete; };
GP3[]  = BooleanUnion{ Volume{ GP2[0]  }; Delete; }{ Volume{ vGP4El   }; Delete; };
GP4[]  = BooleanUnion{ Volume{ GP3[0]  }; Delete; }{ Volume{ vGP5El   }; Delete; };
GP5[]  = BooleanUnion{ Volume{ GP4[0]  }; Delete; }{ Volume{ vGP6El   }; Delete; };
GP6[]  = BooleanUnion{ Volume{ GP5[0]  }; Delete; }{ Volume{ vRGP1El  }; Delete; };
GP7[]  = BooleanUnion{ Volume{ GP6[0]  }; Delete; }{ Volume{ vRGP2El  }; Delete; };
GP8[]  = BooleanUnion{ Volume{ GP7[0]  }; Delete; }{ Volume{ vRGP3El  }; Delete; };
GP9[]  = BooleanUnion{ Volume{ GP8[0]  }; Delete; }{ Volume{ vRGP4El  }; Delete; };
GP10[] = BooleanUnion{ Volume{ GP9[0]  }; Delete; }{ Volume{ vRGP5El  }; Delete; };
GP11[] = BooleanUnion{ Volume{ GP10[0] }; Delete; }{ Volume{ vRGP6El  }; Delete; };
GP12[] = BooleanUnion{ Volume{ GP11[0] }; Delete; }{ Volume{ vRGP7El  }; Delete; };
GP13[] = BooleanUnion{ Volume{ GP12[0] }; Delete; }{ Volume{ vRGP8El  }; Delete; };
GP14[] = BooleanUnion{ Volume{ GP13[0] }; Delete; }{ Volume{ vRGP9El  }; Delete; };
GP15[] = BooleanUnion{ Volume{ GP14[0] }; Delete; }{ Volume{ vRGP10El }; Delete; };
GP16[] = BooleanUnion{ Volume{ GP15[0] }; Delete; }{ Volume{ vRGP11El }; Delete; };
GP17[] = BooleanUnion{ Volume{ GP16[0] }; Delete; }{ Volume{ vRGP12El }; Delete; };
GP18[] = BooleanUnion{ Volume{ GP17[0] }; Delete; }{ Volume{ vRGP13El }; Delete; };
GP19[] = BooleanUnion{ Volume{ GP18[0] }; Delete; }{ Volume{ vRGP14El }; Delete; };
GP20[] = BooleanUnion{ Volume{ GP19[0] }; Delete; }{ Volume{ vRGP15El }; Delete; };
GP21[] = BooleanUnion{ Volume{ GP20[0] }; Delete; }{ Volume{ vRGP16El }; Delete; };
GP22[] = BooleanUnion{ Volume{ GP21[0] }; Delete; }{ Volume{ vRGP17El }; Delete; };
GP23[] = BooleanUnion{ Volume{ GP22[0] }; Delete; }{ Volume{ vRGP18El }; Delete; };
GP24[] = BooleanUnion{ Volume{ GP23[0] }; Delete; }{ Volume{ vRGP19El }; Delete; };
GP25[] = BooleanUnion{ Volume{ GP24[0] }; Delete; }{ Volume{ vRGP20El }; Delete; };
vGPEl = GP25[0];


// Create a unified Pinch Gate volume
PG1[]  = BooleanUnion{ Volume{ vPG1El  }; Delete; }{ Volume{ vPG2El   }; Delete; };
PG2[]  = BooleanUnion{ Volume{ PG1[0]  }; Delete; }{ Volume{ vPG3El   }; Delete; };
PG3[]  = BooleanUnion{ Volume{ PG2[0]  }; Delete; }{ Volume{ vPG4El   }; Delete; };
PG4[]  = BooleanUnion{ Volume{ PG3[0]  }; Delete; }{ Volume{ vPG5El   }; Delete; };
PG5[]  = BooleanUnion{ Volume{ PG4[0]  }; Delete; }{ Volume{ vPG6El   }; Delete; };
vPGEl = PG5[0];


// Create a unified vacuum volume
Vac1[]  = BooleanUnion{ Volume{ vTDEV1   }; Delete; }{ Volume{ vTDEV2  }; Delete; };
Vac2[]  = BooleanUnion{ Volume{ Vac1[0]  }; Delete; }{ Volume{ vTDEV3  }; Delete; };
Vac3[]  = BooleanUnion{ Volume{ Vac2[0]  }; Delete; }{ Volume{ vTDEV4  }; Delete; };
Vac4[]  = BooleanUnion{ Volume{ Vac3[0]  }; Delete; }{ Volume{ vTDEV5  }; Delete; };
Vac5[]  = BooleanUnion{ Volume{ Vac4[0]  }; Delete; }{ Volume{ vTDEV6  }; Delete; };
Vac6[]  = BooleanUnion{ Volume{ Vac5[0]  }; Delete; }{ Volume{ vTDEV7  }; Delete; };
Vac7[]  = BooleanUnion{ Volume{ Vac6[0]  }; Delete; }{ Volume{ vTDEV8  }; Delete; };
Vac8[]  = BooleanUnion{ Volume{ Vac7[0]  }; Delete; }{ Volume{ vTDEV9  }; Delete; };
Vac9[]  = BooleanUnion{ Volume{ Vac8[0]  }; Delete; }{ Volume{ vTDEV10 }; Delete; };
Vac10[] = BooleanUnion{ Volume{ Vac9[0]  }; Delete; }{ Volume{ vTDEV11 }; Delete; };
Vac11[] = BooleanUnion{ Volume{ Vac10[0] }; Delete; }{ Volume{ vTDEV12 }; Delete; };
Vac12[] = BooleanUnion{ Volume{ Vac11[0] }; Delete; }{ Volume{ vTDEV13 }; Delete; };
Vac13[] = BooleanUnion{ Volume{ Vac12[0] }; Delete; }{ Volume{ vTDEV14 }; Delete; };
Vac14[] = BooleanUnion{ Volume{ Vac13[0] }; Delete; }{ Volume{ vTDEV15 }; Delete; };
Vac15[] = BooleanUnion{ Volume{ Vac14[0] }; Delete; }{ Volume{ vTDEV16 }; Delete; };
Vac16[] = BooleanUnion{ Volume{ Vac15[0] }; Delete; }{ Volume{ vTDEV17 }; Delete; };
Vac17[] = BooleanUnion{ Volume{ Vac16[0] }; Delete; }{ Volume{ vTDEV18 }; Delete; };
Vac18[] = BooleanUnion{ Volume{ Vac17[0] }; Delete; }{ Volume{ vTDEV19 }; Delete; };
Vac19[] = BooleanUnion{ Volume{ Vac18[0] }; Delete; }{ Volume{ vTDEV20 }; Delete; };
Vac20[] = BooleanUnion{ Volume{ Vac19[0] }; Delete; }{ Volume{ vTDEV21 }; Delete; };
Vac21[] = BooleanUnion{ Volume{ Vac20[0] }; Delete; }{ Volume{ vTDEV22 }; Delete; };
Vac22[] = BooleanUnion{ Volume{ Vac21[0] }; Delete; }{ Volume{ vTDEV23 }; Delete; };
Vac23[] = BooleanUnion{ Volume{ Vac22[0] }; Delete; }{ Volume{ vTDEV24 }; Delete; };
Vac24[] = BooleanUnion{ Volume{ Vac23[0] }; Delete; }{ Volume{ vTDEV25 }; Delete; };
Vac25[] = BooleanUnion{ Volume{ Vac24[0] }; Delete; }{ Volume{ vBDEV1  }; Delete; };
Vac26[] = BooleanUnion{ Volume{ Vac25[0] }; Delete; }{ Volume{ vBDEV2  }; Delete; };
Vac27[] = BooleanUnion{ Volume{ Vac26[0] }; Delete; }{ Volume{ vBDEV3  }; Delete; };
Vac28[] = BooleanUnion{ Volume{ Vac27[0] }; Delete; }{ Volume{ vBDEV4  }; Delete; };
Vac29[] = BooleanUnion{ Volume{ Vac28[0] }; Delete; }{ Volume{ vBDEV5  }; Delete; };
Vac30[] = BooleanUnion{ Volume{ Vac29[0] }; Delete; }{ Volume{ vBDEV6  }; Delete; };
Vac31[] = BooleanUnion{ Volume{ Vac30[0] }; Delete; }{ Volume{ vBDEV7  }; Delete; };
Vac32[] = BooleanUnion{ Volume{ Vac31[0] }; Delete; }{ Volume{ vBDEV8  }; Delete; };
Vac33[] = BooleanUnion{ Volume{ Vac32[0] }; Delete; }{ Volume{ vBDEV9  }; Delete; };
Vac34[] = BooleanUnion{ Volume{ Vac33[0] }; Delete; }{ Volume{ vBDEV10 }; Delete; };
Vac35[] = BooleanUnion{ Volume{ Vac34[0] }; Delete; }{ Volume{ vBDEV11 }; Delete; };
Vac36[] = BooleanUnion{ Volume{ Vac35[0] }; Delete; }{ Volume{ vBDEV12 }; Delete; };
Vac37[] = BooleanUnion{ Volume{ Vac36[0] }; Delete; }{ Volume{ vBDEV13 }; Delete; };
Vac38[] = BooleanUnion{ Volume{ Vac37[0] }; Delete; }{ Volume{ vBDEV14 }; Delete; };
Vac39[] = BooleanUnion{ Volume{ Vac38[0] }; Delete; }{ Volume{ vBDEV15 }; Delete; };
Vac40[] = BooleanUnion{ Volume{ Vac39[0] }; Delete; }{ Volume{ vBDEV16 }; Delete; };
Vac41[] = BooleanUnion{ Volume{ Vac40[0] }; Delete; }{ Volume{ vBDEV17 }; Delete; };
Vac42[] = BooleanUnion{ Volume{ Vac41[0] }; Delete; }{ Volume{ vBDEV18 }; Delete; };
Vac43[] = BooleanUnion{ Volume{ Vac42[0] }; Delete; }{ Volume{ vBDEV19 }; Delete; };
Vac44[] = BooleanUnion{ Volume{ Vac43[0] }; Delete; }{ Volume{ vBDEV20 }; Delete; };
Vac45[] = BooleanUnion{ Volume{ Vac44[0] }; Delete; }{ Volume{ vBDEV21 }; Delete; };
Vac46[] = BooleanUnion{ Volume{ Vac45[0] }; Delete; }{ Volume{ vCEV    }; Delete; };
Vac47[] = BooleanUnion{ Volume{ Vac46[0] }; Delete; }{ Volume{ vR1V    }; Delete; };
Vac48[] = BooleanUnion{ Volume{ Vac47[0] }; Delete; }{ Volume{ vR2V    }; Delete; };
Vac49[] = BooleanUnion{ Volume{ Vac48[0] }; Delete; }{ Volume{ vG1V    }; Delete; };
Vac50[] = BooleanUnion{ Volume{ Vac49[0] }; Delete; }{ Volume{ vG2V    }; Delete; };
Vac51[] = BooleanUnion{ Volume{ Vac50[0] }; Delete; }{ Volume{ vTVac   }; Delete; };
vVac = Vac51[0];


// Global BooleanFragments to imprint all shared surfaces

// in order: Helium, Dielectric, Channel Electrode, Right Reservoir Electrode, Left Reservoir Electrode, 
// Gate Electrode 1, Gate Electrode 2, Resonator Electrode, Ground Plane Electrode, Pinch Gate Electrode,
// Vacuum, Wafer
allVols[] = { vHe, vDE, vChEl, vR1El, vR2El, vG1El, vG2El, vREl, vGPEl, vPGEl, vVac, vBWaf };
volume[] = BooleanFragments{ Volume{ allVols[] }; Delete; }{};


// Re-map the returned volumes (order often corresponds)
vHelium = volume[0];
vDiElec = volume[1];
vChEl   = volume[2]; 
vR1El   = volume[3];
vR2El   = volume[4];
vG1El   = volume[5];
vG2El   = volume[6];
vREl    = volume[7];
vGPEl   = volume[8];
vPGEl   = volume[9];
vVac    = volume[10];
vWaf    = volume[11];


// Recreate physical volumes with new IDs from BooleanFragments
Physical Volume(1000) = { vHelium };   
Physical Volume(1001) = { vDiElec };
Physical Volume(1002) = { vVac    };
Physical Volume(1003) = { vWaf    };

Physical Volume(1010) = { vChEl   };
Physical Volume(1011) = { vR1El   };
Physical Volume(1012) = { vR2El   };
Physical Volume(1013) = { vG1El   };
Physical Volume(1014) = { vG2El   };
Physical Volume(1015) = { vREl    };
Physical Volume(1016) = { vGPEl   };
Physical Volume(1017) = { vPGEl   };


// Define physical surfaces after BooleanFragments
channel[] = Boundary{ Volume{ vChEl }; };  
resR[]    = Boundary{ Volume{ vR1El }; };
resL[]    = Boundary{ Volume{ vR2El }; };
gate1[]   = Boundary{ Volume{ vG1El }; };
gate2[]   = Boundary{ Volume{ vG2El }; };
reson[]   = Boundary{ Volume{ vREl  }; };
ground[]  = Boundary{ Volume{ vGPEl }; };
pinch[]   = Boundary{ Volume{ vPGEl }; };

Physical Surface(2010) = { channel };
Physical Surface(2011) = { resR    };
Physical Surface(2012) = { resL    };
Physical Surface(2013) = { gate1   };
Physical Surface(2014) = { gate2   };
Physical Surface(2015) = { reson   };
Physical Surface(2016) = { ground  };
Physical Surface(2017) = { pinch   };

// Helium surface above electrodes
Physical Surface(4010) = { tChHe };
Physical Surface(4011) = { tR1He };
Physical Surface(4012) = { tR2He };
