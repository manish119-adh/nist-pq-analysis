
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DilithiumNTT {
    uint256 constant N = 256;
    uint256 constant Q = 8380417;

    // Primitive root (example; not exact Dilithium constants)
    uint256 constant ROOT = 1753;
    uint256 constant ROOT_INV = 731434; 
    uint256 constant N_INV = 8347681; // inverse of 256 mod Q
    // ZETAS array holds ZETAS[i] = ROOT^i=psi^i
    uint256[512] public ZETAS_ = [uint256(1), 1753, 3073009, 6757063, 3602218, 4234153, 5801164, 3994671, 5010068, 8352605, 1528066, 5346675, 3415069, 2998219, 1356448, 6195333, 7778734, 1182243, 2508980, 6903432, 394148, 3747250, 7062739, 3105558, 5152541, 6695264, 4213992, 3980599, 5483103, 7921677, 348812, 8077412, 5178923, 2660408, 4183372, 586241, 5269599, 2387513, 3482206, 3363542, 4855975, 6400920, 7814814, 5767564, 3756790, 7025525, 4912752, 5365997, 3764867, 4423672, 2811291, 507927, 2071829, 3195676, 3901472, 860144, 7737789, 4829411, 1736313, 1665318, 2917338, 2039144, 4561790, 1900052, 3765607, 5720892, 5744944, 6006015, 2740543, 2192938, 5989328, 7009900, 2663378, 1009365, 1148858, 2647994, 7562881, 8291116, 2683270, 2358373, 2682288, 636927, 1937570, 2491325, 1095468, 1239911, 3035980, 508145, 2453983, 2678278, 1987814, 6764887, 556856, 4040196, 1011223, 4405932, 5234739, 8321269, 5258977, 527981, 3704823, 8111961, 7080401, 545376, 676590, 4423473, 2462444, 749577, 6663429, 7070156, 7727142, 2926054, 557458, 5095502, 7270901, 7655613, 3241972, 1254190, 2925816, 140244, 2815639, 8129971, 5130263, 1163598, 3345963, 7561656, 6143691, 1054478, 4808194, 6444997, 1277625, 2105286, 3182878, 6607829, 1787943, 8368538, 4317364, 822541, 482649, 8041997, 1759347, 141835, 5604662, 3123762, 3542485, 87208, 2028118, 1994046, 928749, 2296099, 2461387, 7277073, 1714295, 4969849, 4892034, 2569011, 3192354, 6458423, 8052569, 3531229, 5496691, 6600190, 5157610, 7200804, 2101410, 4768667, 4197502, 214880, 7946292, 1596822, 169688, 4148469, 6444618, 613238, 2312838, 6663603, 7375178, 6084020, 5396636, 7192532, 4361428, 2642980, 7153756, 3430436, 4795319, 635956, 235407, 2028038, 1853806, 6500539, 6458164, 7598542, 3761513, 6924527, 3852015, 6346610, 4793971, 6653329, 6125690, 3020393, 6705802, 5926272, 5418153, 3009748, 4805951, 2513018, 5601629, 6187330, 2129892, 4415111, 4564692, 6987258, 4874037, 4541938, 621164, 7826699, 1460718, 4611469, 5183169, 1723229, 3870317, 4908348, 6026202, 4606686, 5178987, 2772600, 8106357, 5637006, 1159875, 5199961, 6018354, 7609976, 7044481, 4620952, 5046034, 4357667, 4430364, 6161950, 7921254, 7987710, 7159240, 4663471, 4158088, 6545891, 2156050, 8368000, 3374250, 6866265, 2283733, 5925040, 3258457, 5011144, 1858416, 6201452, 1744507, 7648983, 8380416, 8378664, 5307408, 1623354, 4778199, 4146264, 2579253, 4385746, 3370349, 27812, 6852351, 3033742, 4965348, 5382198, 7023969, 2185084, 601683, 7198174, 5871437, 1476985, 7986269, 4633167, 1317678, 5274859, 3227876, 1685153, 4166425, 4399818, 2897314, 458740, 8031605, 303005, 3201494, 5720009, 4197045, 7794176, 3110818, 5992904, 4898211, 5016875, 3524442, 1979497, 565603, 2612853, 4623627, 1354892, 3467665, 3014420, 4615550, 3956745, 5569126, 7872490, 6308588, 5184741, 4478945, 7520273, 642628, 3551006, 6644104, 6715099, 5463079, 6341273, 3818627, 6480365, 4614810, 2659525, 2635473, 2374402, 5639874, 6187479, 2391089, 1370517, 5717039, 7371052, 7231559, 5732423, 817536, 89301, 5697147, 6022044, 5698129, 7743490, 6442847, 5889092, 7284949, 7140506, 5344437, 7872272, 5926434, 5702139, 6392603, 1615530, 7823561, 4340221, 7369194, 3974485, 3145678, 59148, 3121440, 7852436, 4675594, 268456, 1300016, 7835041, 7703827, 3956944, 5917973, 7630840, 1716988, 1310261, 653275, 5454363, 7822959, 3284915, 1109516, 724804, 5138445, 7126227, 5454601, 8240173, 5564778, 250446, 3250154, 7216819, 5034454, 818761, 2236726, 7325939, 3572223, 1935420, 7102792, 6275131, 5197539, 1772588, 6592474, 11879, 4063053, 7557876, 7897768, 338420, 6621070, 8238582, 2775755, 5256655, 4837932, 8293209, 6352299, 6386371, 7451668, 6084318, 5919030, 1103344, 6666122, 3410568, 3488383, 5811406, 5188063, 1921994, 327848, 4849188, 2883726, 1780227, 3222807, 1179613, 6279007, 3611750, 4182915, 8165537, 434125, 6783595, 8210729, 4231948, 1935799, 7767179, 6067579, 1716814, 1005239, 2296397, 2983781, 1187885, 4018989, 5737437, 1226661, 4949981, 3585098, 7744461, 8145010, 6352379, 6526611, 1879878, 1922253, 781875, 4618904, 1455890, 4528402, 2033807, 3586446, 1727088, 2254727, 5360024, 1674615, 2454145, 2962264, 5370669, 3574466, 5867399, 2778788, 2193087, 6250525, 3965306, 3815725, 1393159, 3506380, 3838479, 7759253, 553718, 6919699, 3768948, 3197248, 6657188, 4510100, 3472069, 2354215, 3773731, 3201430, 5607817, 274060, 2743411, 7220542, 3180456, 2362063, 770441, 1335936, 3759465, 3334383, 4022750, 3950053, 2218467, 459163, 392707, 1221177, 3716946, 4222329, 1834526, 6224367, 12417, 5006167, 1514152, 6096684, 2455377, 5121960, 3369273, 6522001, 2178965, 6635910, 731434];

    // Store once (e.g. in constructor or factory)
    

    

    // --- modular exponentiation ---
    function modExp(uint256 base, uint256 exp) internal pure returns (uint256) {
        uint256 result = 1;
        base %= Q;

        while (exp > 0) {
            if (exp & 1 != 0) {
                result = mulmod(result, base, Q);
            }
            base = mulmod(base, base, Q);
            exp >>= 1;
        }
        return result;
    }

    

    function bit_reverse(uint256 num) public pure returns (uint256){
        // Bit reverse
        num = num & 0xff; // keep only 8 bits
        uint256 mask1 = 0xf0; // 11110000
        uint256 mask2 = 0xcc; // 11001100
        uint256 mask3 = 0xaa; // 10101010

        num = ((num << 4)&mask1)| ((num >> 4) & (0xff^mask1));
        num = ((num << 2)&mask2)| ((num >> 2) & (0xff^mask2));
        num = ((num << 1)&mask3)| ((num >> 1) & (0xff^mask3));
        return num;

    }

    

    function singlehash(bytes memory d) public pure returns (bytes32){
        keccak256(d);
        return keccak256(d);
    }

    

    function singlemul2(uint256 a)public pure returns (uint256) {
        return mulmod(a, ROOT, Q);
    }



    function _twist__internal(uint256[256] memory a, uint256[512] memory ZETAS) internal pure{
        // Step1 twist coefficients
        for (uint i=0; i < a.length;i++){
            a[i] = mulmod(a[i], ZETAS[i], Q);
        }
    }


    function twist(uint256[256] memory a) public view returns (uint256) {
        uint256[512] memory ZETAS;
        fillLookupTable(ZETAS);
        uint256 startgas = gasleft();
        _twist__internal(a, ZETAS);
        return startgas - gasleft();
        

    }

    function _untwist__internal(uint256[256] memory a, uint256[512] memory ZETAS) internal pure{
        for (uint i=0; i < a.length;i++){
            a[i] = mulmod(a[i], ZETAS[N - i], Q);
        }
    }

    function untwist(uint256[256] memory a) public view returns (uint256) {
        // Forward ntt
        // Step1 twist coefficients
        uint256[512] memory ZETAS;
        fillLookupTable(ZETAS);
        uint256 startgas = gasleft();
        _untwist__internal(a, ZETAS);
        return startgas - gasleft();
        

    }

    function fillLookupTable(uint256[512] memory tbl) internal pure{
        
        assembly {
            mstore(add(tbl, 0x0),   1)
            mstore(add(tbl, 0x20),   1753)
            mstore(add(tbl, 0x40),   3073009)
            mstore(add(tbl, 0x60),   6757063)
            mstore(add(tbl, 0x80),   3602218)
            mstore(add(tbl, 0xa0),   4234153)
            mstore(add(tbl, 0xc0),   5801164)
            mstore(add(tbl, 0xe0),   3994671)
            mstore(add(tbl, 0x100),   5010068)
            mstore(add(tbl, 0x120),   8352605)
            mstore(add(tbl, 0x140),   1528066)
            mstore(add(tbl, 0x160),   5346675)
            mstore(add(tbl, 0x180),   3415069)
            mstore(add(tbl, 0x1a0),   2998219)
            mstore(add(tbl, 0x1c0),   1356448)
            mstore(add(tbl, 0x1e0),   6195333)
            mstore(add(tbl, 0x200),   7778734)
            mstore(add(tbl, 0x220),   1182243)
            mstore(add(tbl, 0x240),   2508980)
            mstore(add(tbl, 0x260),   6903432)
            mstore(add(tbl, 0x280),   394148)
            mstore(add(tbl, 0x2a0),   3747250)
            mstore(add(tbl, 0x2c0),   7062739)
            mstore(add(tbl, 0x2e0),   3105558)
            mstore(add(tbl, 0x300),   5152541)
            mstore(add(tbl, 0x320),   6695264)
            mstore(add(tbl, 0x340),   4213992)
            mstore(add(tbl, 0x360),   3980599)
            mstore(add(tbl, 0x380),   5483103)
            mstore(add(tbl, 0x3a0),   7921677)
            mstore(add(tbl, 0x3c0),   348812)
            mstore(add(tbl, 0x3e0),   8077412)
            mstore(add(tbl, 0x400),   5178923)
            mstore(add(tbl, 0x420),   2660408)
            mstore(add(tbl, 0x440),   4183372)
            mstore(add(tbl, 0x460),   586241)
            mstore(add(tbl, 0x480),   5269599)
            mstore(add(tbl, 0x4a0),   2387513)
            mstore(add(tbl, 0x4c0),   3482206)
            mstore(add(tbl, 0x4e0),   3363542)
            mstore(add(tbl, 0x500),   4855975)
            mstore(add(tbl, 0x520),   6400920)
            mstore(add(tbl, 0x540),   7814814)
            mstore(add(tbl, 0x560),   5767564)
            mstore(add(tbl, 0x580),   3756790)
            mstore(add(tbl, 0x5a0),   7025525)
            mstore(add(tbl, 0x5c0),   4912752)
            mstore(add(tbl, 0x5e0),   5365997)
            mstore(add(tbl, 0x600),   3764867)
            mstore(add(tbl, 0x620),   4423672)
            mstore(add(tbl, 0x640),   2811291)
            mstore(add(tbl, 0x660),   507927)
            mstore(add(tbl, 0x680),   2071829)
            mstore(add(tbl, 0x6a0),   3195676)
            mstore(add(tbl, 0x6c0),   3901472)
            mstore(add(tbl, 0x6e0),   860144)
            mstore(add(tbl, 0x700),   7737789)
            mstore(add(tbl, 0x720),   4829411)
            mstore(add(tbl, 0x740),   1736313)
            mstore(add(tbl, 0x760),   1665318)
            mstore(add(tbl, 0x780),   2917338)
            mstore(add(tbl, 0x7a0),   2039144)
            mstore(add(tbl, 0x7c0),   4561790)
            mstore(add(tbl, 0x7e0),   1900052)
            mstore(add(tbl, 0x800),   3765607)
            mstore(add(tbl, 0x820),   5720892)
            mstore(add(tbl, 0x840),   5744944)
            mstore(add(tbl, 0x860),   6006015)
            mstore(add(tbl, 0x880),   2740543)
            mstore(add(tbl, 0x8a0),   2192938)
            mstore(add(tbl, 0x8c0),   5989328)
            mstore(add(tbl, 0x8e0),   7009900)
            mstore(add(tbl, 0x900),   2663378)
            mstore(add(tbl, 0x920),   1009365)
            mstore(add(tbl, 0x940),   1148858)
            mstore(add(tbl, 0x960),   2647994)
            mstore(add(tbl, 0x980),   7562881)
            mstore(add(tbl, 0x9a0),   8291116)
            mstore(add(tbl, 0x9c0),   2683270)
            mstore(add(tbl, 0x9e0),   2358373)
            mstore(add(tbl, 0xa00),   2682288)
            mstore(add(tbl, 0xa20),   636927)
            mstore(add(tbl, 0xa40),   1937570)
            mstore(add(tbl, 0xa60),   2491325)
            mstore(add(tbl, 0xa80),   1095468)
            mstore(add(tbl, 0xaa0),   1239911)
            mstore(add(tbl, 0xac0),   3035980)
            mstore(add(tbl, 0xae0),   508145)
            mstore(add(tbl, 0xb00),   2453983)
            mstore(add(tbl, 0xb20),   2678278)
            mstore(add(tbl, 0xb40),   1987814)
            mstore(add(tbl, 0xb60),   6764887)
            mstore(add(tbl, 0xb80),   556856)
            mstore(add(tbl, 0xba0),   4040196)
            mstore(add(tbl, 0xbc0),   1011223)
            mstore(add(tbl, 0xbe0),   4405932)
            mstore(add(tbl, 0xc00),   5234739)
            mstore(add(tbl, 0xc20),   8321269)
            mstore(add(tbl, 0xc40),   5258977)
            mstore(add(tbl, 0xc60),   527981)
            mstore(add(tbl, 0xc80),   3704823)
            mstore(add(tbl, 0xca0),   8111961)
            mstore(add(tbl, 0xcc0),   7080401)
            mstore(add(tbl, 0xce0),   545376)
            mstore(add(tbl, 0xd00),   676590)
            mstore(add(tbl, 0xd20),   4423473)
            mstore(add(tbl, 0xd40),   2462444)
            mstore(add(tbl, 0xd60),   749577)
            mstore(add(tbl, 0xd80),   6663429)
            mstore(add(tbl, 0xda0),   7070156)
            mstore(add(tbl, 0xdc0),   7727142)
            mstore(add(tbl, 0xde0),   2926054)
            mstore(add(tbl, 0xe00),   557458)
            mstore(add(tbl, 0xe20),   5095502)
            mstore(add(tbl, 0xe40),   7270901)
            mstore(add(tbl, 0xe60),   7655613)
            mstore(add(tbl, 0xe80),   3241972)
            mstore(add(tbl, 0xea0),   1254190)
            mstore(add(tbl, 0xec0),   2925816)
            mstore(add(tbl, 0xee0),   140244)
            mstore(add(tbl, 0xf00),   2815639)
            mstore(add(tbl, 0xf20),   8129971)
            mstore(add(tbl, 0xf40),   5130263)
            mstore(add(tbl, 0xf60),   1163598)
            mstore(add(tbl, 0xf80),   3345963)
            mstore(add(tbl, 0xfa0),   7561656)
            mstore(add(tbl, 0xfc0),   6143691)
            mstore(add(tbl, 0xfe0),   1054478)
            mstore(add(tbl, 0x1000),   4808194)
            mstore(add(tbl, 0x1020),   6444997)
            mstore(add(tbl, 0x1040),   1277625)
            mstore(add(tbl, 0x1060),   2105286)
            mstore(add(tbl, 0x1080),   3182878)
            mstore(add(tbl, 0x10a0),   6607829)
            mstore(add(tbl, 0x10c0),   1787943)
            mstore(add(tbl, 0x10e0),   8368538)
            mstore(add(tbl, 0x1100),   4317364)
            mstore(add(tbl, 0x1120),   822541)
            mstore(add(tbl, 0x1140),   482649)
            mstore(add(tbl, 0x1160),   8041997)
            mstore(add(tbl, 0x1180),   1759347)
            mstore(add(tbl, 0x11a0),   141835)
            mstore(add(tbl, 0x11c0),   5604662)
            mstore(add(tbl, 0x11e0),   3123762)
            mstore(add(tbl, 0x1200),   3542485)
            mstore(add(tbl, 0x1220),   87208)
            mstore(add(tbl, 0x1240),   2028118)
            mstore(add(tbl, 0x1260),   1994046)
            mstore(add(tbl, 0x1280),   928749)
            mstore(add(tbl, 0x12a0),   2296099)
            mstore(add(tbl, 0x12c0),   2461387)
            mstore(add(tbl, 0x12e0),   7277073)
            mstore(add(tbl, 0x1300),   1714295)
            mstore(add(tbl, 0x1320),   4969849)
            mstore(add(tbl, 0x1340),   4892034)
            mstore(add(tbl, 0x1360),   2569011)
            mstore(add(tbl, 0x1380),   3192354)
            mstore(add(tbl, 0x13a0),   6458423)
            mstore(add(tbl, 0x13c0),   8052569)
            mstore(add(tbl, 0x13e0),   3531229)
            mstore(add(tbl, 0x1400),   5496691)
            mstore(add(tbl, 0x1420),   6600190)
            mstore(add(tbl, 0x1440),   5157610)
            mstore(add(tbl, 0x1460),   7200804)
            mstore(add(tbl, 0x1480),   2101410)
            mstore(add(tbl, 0x14a0),   4768667)
            mstore(add(tbl, 0x14c0),   4197502)
            mstore(add(tbl, 0x14e0),   214880)
            mstore(add(tbl, 0x1500),   7946292)
            mstore(add(tbl, 0x1520),   1596822)
            mstore(add(tbl, 0x1540),   169688)
            mstore(add(tbl, 0x1560),   4148469)
            mstore(add(tbl, 0x1580),   6444618)
            mstore(add(tbl, 0x15a0),   613238)
            mstore(add(tbl, 0x15c0),   2312838)
            mstore(add(tbl, 0x15e0),   6663603)
            mstore(add(tbl, 0x1600),   7375178)
            mstore(add(tbl, 0x1620),   6084020)
            mstore(add(tbl, 0x1640),   5396636)
            mstore(add(tbl, 0x1660),   7192532)
            mstore(add(tbl, 0x1680),   4361428)
            mstore(add(tbl, 0x16a0),   2642980)
            mstore(add(tbl, 0x16c0),   7153756)
            mstore(add(tbl, 0x16e0),   3430436)
            mstore(add(tbl, 0x1700),   4795319)
            mstore(add(tbl, 0x1720),   635956)
            mstore(add(tbl, 0x1740),   235407)
            mstore(add(tbl, 0x1760),   2028038)
            mstore(add(tbl, 0x1780),   1853806)
            mstore(add(tbl, 0x17a0),   6500539)
            mstore(add(tbl, 0x17c0),   6458164)
            mstore(add(tbl, 0x17e0),   7598542)
            mstore(add(tbl, 0x1800),   3761513)
            mstore(add(tbl, 0x1820),   6924527)
            mstore(add(tbl, 0x1840),   3852015)
            mstore(add(tbl, 0x1860),   6346610)
            mstore(add(tbl, 0x1880),   4793971)
            mstore(add(tbl, 0x18a0),   6653329)
            mstore(add(tbl, 0x18c0),   6125690)
            mstore(add(tbl, 0x18e0),   3020393)
            mstore(add(tbl, 0x1900),   6705802)
            mstore(add(tbl, 0x1920),   5926272)
            mstore(add(tbl, 0x1940),   5418153)
            mstore(add(tbl, 0x1960),   3009748)
            mstore(add(tbl, 0x1980),   4805951)
            mstore(add(tbl, 0x19a0),   2513018)
            mstore(add(tbl, 0x19c0),   5601629)
            mstore(add(tbl, 0x19e0),   6187330)
            mstore(add(tbl, 0x1a00),   2129892)
            mstore(add(tbl, 0x1a20),   4415111)
            mstore(add(tbl, 0x1a40),   4564692)
            mstore(add(tbl, 0x1a60),   6987258)
            mstore(add(tbl, 0x1a80),   4874037)
            mstore(add(tbl, 0x1aa0),   4541938)
            mstore(add(tbl, 0x1ac0),   621164)
            mstore(add(tbl, 0x1ae0),   7826699)
            mstore(add(tbl, 0x1b00),   1460718)
            mstore(add(tbl, 0x1b20),   4611469)
            mstore(add(tbl, 0x1b40),   5183169)
            mstore(add(tbl, 0x1b60),   1723229)
            mstore(add(tbl, 0x1b80),   3870317)
            mstore(add(tbl, 0x1ba0),   4908348)
            mstore(add(tbl, 0x1bc0),   6026202)
            mstore(add(tbl, 0x1be0),   4606686)
            mstore(add(tbl, 0x1c00),   5178987)
            mstore(add(tbl, 0x1c20),   2772600)
            mstore(add(tbl, 0x1c40),   8106357)
            mstore(add(tbl, 0x1c60),   5637006)
            mstore(add(tbl, 0x1c80),   1159875)
            mstore(add(tbl, 0x1ca0),   5199961)
            mstore(add(tbl, 0x1cc0),   6018354)
            mstore(add(tbl, 0x1ce0),   7609976)
            mstore(add(tbl, 0x1d00),   7044481)
            mstore(add(tbl, 0x1d20),   4620952)
            mstore(add(tbl, 0x1d40),   5046034)
            mstore(add(tbl, 0x1d60),   4357667)
            mstore(add(tbl, 0x1d80),   4430364)
            mstore(add(tbl, 0x1da0),   6161950)
            mstore(add(tbl, 0x1dc0),   7921254)
            mstore(add(tbl, 0x1de0),   7987710)
            mstore(add(tbl, 0x1e00),   7159240)
            mstore(add(tbl, 0x1e20),   4663471)
            mstore(add(tbl, 0x1e40),   4158088)
            mstore(add(tbl, 0x1e60),   6545891)
            mstore(add(tbl, 0x1e80),   2156050)
            mstore(add(tbl, 0x1ea0),   8368000)
            mstore(add(tbl, 0x1ec0),   3374250)
            mstore(add(tbl, 0x1ee0),   6866265)
            mstore(add(tbl, 0x1f00),   2283733)
            mstore(add(tbl, 0x1f20),   5925040)
            mstore(add(tbl, 0x1f40),   3258457)
            mstore(add(tbl, 0x1f60),   5011144)
            mstore(add(tbl, 0x1f80),   1858416)
            mstore(add(tbl, 0x1fa0),   6201452)
            mstore(add(tbl, 0x1fc0),   1744507)
            mstore(add(tbl, 0x1fe0),   7648983)
            mstore(add(tbl, 0x2000),   8380416)
            mstore(add(tbl, 0x2020),   8378664)
            mstore(add(tbl, 0x2040),   5307408)
            mstore(add(tbl, 0x2060),   1623354)
            mstore(add(tbl, 0x2080),   4778199)
            mstore(add(tbl, 0x20a0),   4146264)
            mstore(add(tbl, 0x20c0),   2579253)
            mstore(add(tbl, 0x20e0),   4385746)
            mstore(add(tbl, 0x2100),   3370349)
            mstore(add(tbl, 0x2120),   27812)
            mstore(add(tbl, 0x2140),   6852351)
            mstore(add(tbl, 0x2160),   3033742)
            mstore(add(tbl, 0x2180),   4965348)
            mstore(add(tbl, 0x21a0),   5382198)
            mstore(add(tbl, 0x21c0),   7023969)
            mstore(add(tbl, 0x21e0),   2185084)
            mstore(add(tbl, 0x2200),   601683)
            mstore(add(tbl, 0x2220),   7198174)
            mstore(add(tbl, 0x2240),   5871437)
            mstore(add(tbl, 0x2260),   1476985)
            mstore(add(tbl, 0x2280),   7986269)
            mstore(add(tbl, 0x22a0),   4633167)
            mstore(add(tbl, 0x22c0),   1317678)
            mstore(add(tbl, 0x22e0),   5274859)
            mstore(add(tbl, 0x2300),   3227876)
            mstore(add(tbl, 0x2320),   1685153)
            mstore(add(tbl, 0x2340),   4166425)
            mstore(add(tbl, 0x2360),   4399818)
            mstore(add(tbl, 0x2380),   2897314)
            mstore(add(tbl, 0x23a0),   458740)
            mstore(add(tbl, 0x23c0),   8031605)
            mstore(add(tbl, 0x23e0),   303005)
            mstore(add(tbl, 0x2400),   3201494)
            mstore(add(tbl, 0x2420),   5720009)
            mstore(add(tbl, 0x2440),   4197045)
            mstore(add(tbl, 0x2460),   7794176)
            mstore(add(tbl, 0x2480),   3110818)
            mstore(add(tbl, 0x24a0),   5992904)
            mstore(add(tbl, 0x24c0),   4898211)
            mstore(add(tbl, 0x24e0),   5016875)
            mstore(add(tbl, 0x2500),   3524442)
            mstore(add(tbl, 0x2520),   1979497)
            mstore(add(tbl, 0x2540),   565603)
            mstore(add(tbl, 0x2560),   2612853)
            mstore(add(tbl, 0x2580),   4623627)
            mstore(add(tbl, 0x25a0),   1354892)
            mstore(add(tbl, 0x25c0),   3467665)
            mstore(add(tbl, 0x25e0),   3014420)
            mstore(add(tbl, 0x2600),   4615550)
            mstore(add(tbl, 0x2620),   3956745)
            mstore(add(tbl, 0x2640),   5569126)
            mstore(add(tbl, 0x2660),   7872490)
            mstore(add(tbl, 0x2680),   6308588)
            mstore(add(tbl, 0x26a0),   5184741)
            mstore(add(tbl, 0x26c0),   4478945)
            mstore(add(tbl, 0x26e0),   7520273)
            mstore(add(tbl, 0x2700),   642628)
            mstore(add(tbl, 0x2720),   3551006)
            mstore(add(tbl, 0x2740),   6644104)
            mstore(add(tbl, 0x2760),   6715099)
            mstore(add(tbl, 0x2780),   5463079)
            mstore(add(tbl, 0x27a0),   6341273)
            mstore(add(tbl, 0x27c0),   3818627)
            mstore(add(tbl, 0x27e0),   6480365)
            mstore(add(tbl, 0x2800),   4614810)
            mstore(add(tbl, 0x2820),   2659525)
            mstore(add(tbl, 0x2840),   2635473)
            mstore(add(tbl, 0x2860),   2374402)
            mstore(add(tbl, 0x2880),   5639874)
            mstore(add(tbl, 0x28a0),   6187479)
            mstore(add(tbl, 0x28c0),   2391089)
            mstore(add(tbl, 0x28e0),   1370517)
            mstore(add(tbl, 0x2900),   5717039)
            mstore(add(tbl, 0x2920),   7371052)
            mstore(add(tbl, 0x2940),   7231559)
            mstore(add(tbl, 0x2960),   5732423)
            mstore(add(tbl, 0x2980),   817536)
            mstore(add(tbl, 0x29a0),   89301)
            mstore(add(tbl, 0x29c0),   5697147)
            mstore(add(tbl, 0x29e0),   6022044)
            mstore(add(tbl, 0x2a00),   5698129)
            mstore(add(tbl, 0x2a20),   7743490)
            mstore(add(tbl, 0x2a40),   6442847)
            mstore(add(tbl, 0x2a60),   5889092)
            mstore(add(tbl, 0x2a80),   7284949)
            mstore(add(tbl, 0x2aa0),   7140506)
            mstore(add(tbl, 0x2ac0),   5344437)
            mstore(add(tbl, 0x2ae0),   7872272)
            mstore(add(tbl, 0x2b00),   5926434)
            mstore(add(tbl, 0x2b20),   5702139)
            mstore(add(tbl, 0x2b40),   6392603)
            mstore(add(tbl, 0x2b60),   1615530)
            mstore(add(tbl, 0x2b80),   7823561)
            mstore(add(tbl, 0x2ba0),   4340221)
            mstore(add(tbl, 0x2bc0),   7369194)
            mstore(add(tbl, 0x2be0),   3974485)
            mstore(add(tbl, 0x2c00),   3145678)
            mstore(add(tbl, 0x2c20),   59148)
            mstore(add(tbl, 0x2c40),   3121440)
            mstore(add(tbl, 0x2c60),   7852436)
            mstore(add(tbl, 0x2c80),   4675594)
            mstore(add(tbl, 0x2ca0),   268456)
            mstore(add(tbl, 0x2cc0),   1300016)
            mstore(add(tbl, 0x2ce0),   7835041)
            mstore(add(tbl, 0x2d00),   7703827)
            mstore(add(tbl, 0x2d20),   3956944)
            mstore(add(tbl, 0x2d40),   5917973)
            mstore(add(tbl, 0x2d60),   7630840)
            mstore(add(tbl, 0x2d80),   1716988)
            mstore(add(tbl, 0x2da0),   1310261)
            mstore(add(tbl, 0x2dc0),   653275)
            mstore(add(tbl, 0x2de0),   5454363)
            mstore(add(tbl, 0x2e00),   7822959)
            mstore(add(tbl, 0x2e20),   3284915)
            mstore(add(tbl, 0x2e40),   1109516)
            mstore(add(tbl, 0x2e60),   724804)
            mstore(add(tbl, 0x2e80),   5138445)
            mstore(add(tbl, 0x2ea0),   7126227)
            mstore(add(tbl, 0x2ec0),   5454601)
            mstore(add(tbl, 0x2ee0),   8240173)
            mstore(add(tbl, 0x2f00),   5564778)
            mstore(add(tbl, 0x2f20),   250446)
            mstore(add(tbl, 0x2f40),   3250154)
            mstore(add(tbl, 0x2f60),   7216819)
            mstore(add(tbl, 0x2f80),   5034454)
            mstore(add(tbl, 0x2fa0),   818761)
            mstore(add(tbl, 0x2fc0),   2236726)
            mstore(add(tbl, 0x2fe0),   7325939)
            mstore(add(tbl, 0x3000),   3572223)
            mstore(add(tbl, 0x3020),   1935420)
            mstore(add(tbl, 0x3040),   7102792)
            mstore(add(tbl, 0x3060),   6275131)
            mstore(add(tbl, 0x3080),   5197539)
            mstore(add(tbl, 0x30a0),   1772588)
            mstore(add(tbl, 0x30c0),   6592474)
            mstore(add(tbl, 0x30e0),   11879)
            mstore(add(tbl, 0x3100),   4063053)
            mstore(add(tbl, 0x3120),   7557876)
            mstore(add(tbl, 0x3140),   7897768)
            mstore(add(tbl, 0x3160),   338420)
            mstore(add(tbl, 0x3180),   6621070)
            mstore(add(tbl, 0x31a0),   8238582)
            mstore(add(tbl, 0x31c0),   2775755)
            mstore(add(tbl, 0x31e0),   5256655)
            mstore(add(tbl, 0x3200),   4837932)
            mstore(add(tbl, 0x3220),   8293209)
            mstore(add(tbl, 0x3240),   6352299)
            mstore(add(tbl, 0x3260),   6386371)
            mstore(add(tbl, 0x3280),   7451668)
            mstore(add(tbl, 0x32a0),   6084318)
            mstore(add(tbl, 0x32c0),   5919030)
            mstore(add(tbl, 0x32e0),   1103344)
            mstore(add(tbl, 0x3300),   6666122)
            mstore(add(tbl, 0x3320),   3410568)
            mstore(add(tbl, 0x3340),   3488383)
            mstore(add(tbl, 0x3360),   5811406)
            mstore(add(tbl, 0x3380),   5188063)
            mstore(add(tbl, 0x33a0),   1921994)
            mstore(add(tbl, 0x33c0),   327848)
            mstore(add(tbl, 0x33e0),   4849188)
            mstore(add(tbl, 0x3400),   2883726)
            mstore(add(tbl, 0x3420),   1780227)
            mstore(add(tbl, 0x3440),   3222807)
            mstore(add(tbl, 0x3460),   1179613)
            mstore(add(tbl, 0x3480),   6279007)
            mstore(add(tbl, 0x34a0),   3611750)
            mstore(add(tbl, 0x34c0),   4182915)
            mstore(add(tbl, 0x34e0),   8165537)
            mstore(add(tbl, 0x3500),   434125)
            mstore(add(tbl, 0x3520),   6783595)
            mstore(add(tbl, 0x3540),   8210729)
            mstore(add(tbl, 0x3560),   4231948)
            mstore(add(tbl, 0x3580),   1935799)
            mstore(add(tbl, 0x35a0),   7767179)
            mstore(add(tbl, 0x35c0),   6067579)
            mstore(add(tbl, 0x35e0),   1716814)
            mstore(add(tbl, 0x3600),   1005239)
            mstore(add(tbl, 0x3620),   2296397)
            mstore(add(tbl, 0x3640),   2983781)
            mstore(add(tbl, 0x3660),   1187885)
            mstore(add(tbl, 0x3680),   4018989)
            mstore(add(tbl, 0x36a0),   5737437)
            mstore(add(tbl, 0x36c0),   1226661)
            mstore(add(tbl, 0x36e0),   4949981)
            mstore(add(tbl, 0x3700),   3585098)
            mstore(add(tbl, 0x3720),   7744461)
            mstore(add(tbl, 0x3740),   8145010)
            mstore(add(tbl, 0x3760),   6352379)
            mstore(add(tbl, 0x3780),   6526611)
            mstore(add(tbl, 0x37a0),   1879878)
            mstore(add(tbl, 0x37c0),   1922253)
            mstore(add(tbl, 0x37e0),   781875)
            mstore(add(tbl, 0x3800),   4618904)
            mstore(add(tbl, 0x3820),   1455890)
            mstore(add(tbl, 0x3840),   4528402)
            mstore(add(tbl, 0x3860),   2033807)
            mstore(add(tbl, 0x3880),   3586446)
            mstore(add(tbl, 0x38a0),   1727088)
            mstore(add(tbl, 0x38c0),   2254727)
            mstore(add(tbl, 0x38e0),   5360024)
            mstore(add(tbl, 0x3900),   1674615)
            mstore(add(tbl, 0x3920),   2454145)
            mstore(add(tbl, 0x3940),   2962264)
            mstore(add(tbl, 0x3960),   5370669)
            mstore(add(tbl, 0x3980),   3574466)
            mstore(add(tbl, 0x39a0),   5867399)
            mstore(add(tbl, 0x39c0),   2778788)
            mstore(add(tbl, 0x39e0),   2193087)
            mstore(add(tbl, 0x3a00),   6250525)
            mstore(add(tbl, 0x3a20),   3965306)
            mstore(add(tbl, 0x3a40),   3815725)
            mstore(add(tbl, 0x3a60),   1393159)
            mstore(add(tbl, 0x3a80),   3506380)
            mstore(add(tbl, 0x3aa0),   3838479)
            mstore(add(tbl, 0x3ac0),   7759253)
            mstore(add(tbl, 0x3ae0),   553718)
            mstore(add(tbl, 0x3b00),   6919699)
            mstore(add(tbl, 0x3b20),   3768948)
            mstore(add(tbl, 0x3b40),   3197248)
            mstore(add(tbl, 0x3b60),   6657188)
            mstore(add(tbl, 0x3b80),   4510100)
            mstore(add(tbl, 0x3ba0),   3472069)
            mstore(add(tbl, 0x3bc0),   2354215)
            mstore(add(tbl, 0x3be0),   3773731)
            mstore(add(tbl, 0x3c00),   3201430)
            mstore(add(tbl, 0x3c20),   5607817)
            mstore(add(tbl, 0x3c40),   274060)
            mstore(add(tbl, 0x3c60),   2743411)
            mstore(add(tbl, 0x3c80),   7220542)
            mstore(add(tbl, 0x3ca0),   3180456)
            mstore(add(tbl, 0x3cc0),   2362063)
            mstore(add(tbl, 0x3ce0),   770441)
            mstore(add(tbl, 0x3d00),   1335936)
            mstore(add(tbl, 0x3d20),   3759465)
            mstore(add(tbl, 0x3d40),   3334383)
            mstore(add(tbl, 0x3d60),   4022750)
            mstore(add(tbl, 0x3d80),   3950053)
            mstore(add(tbl, 0x3da0),   2218467)
            mstore(add(tbl, 0x3dc0),   459163)
            mstore(add(tbl, 0x3de0),   392707)
            mstore(add(tbl, 0x3e00),   1221177)
            mstore(add(tbl, 0x3e20),   3716946)
            mstore(add(tbl, 0x3e40),   4222329)
            mstore(add(tbl, 0x3e60),   1834526)
            mstore(add(tbl, 0x3e80),   6224367)
            mstore(add(tbl, 0x3ea0),   12417)
            mstore(add(tbl, 0x3ec0),   5006167)
            mstore(add(tbl, 0x3ee0),   1514152)
            mstore(add(tbl, 0x3f00),   6096684)
            mstore(add(tbl, 0x3f20),   2455377)
            mstore(add(tbl, 0x3f40),   5121960)
            mstore(add(tbl, 0x3f60),   3369273)
            mstore(add(tbl, 0x3f80),   6522001)
            mstore(add(tbl, 0x3fa0),   2178965)
            mstore(add(tbl, 0x3fc0),   6635910)
            mstore(add(tbl, 0x3fe0),   731434)
        }

    }

    function _ntt__internal(uint256[256] memory a, uint256[512] memory ZETAS) internal pure  {
        for (uint stage=1;stage<N;stage <<= 1){
            // Run for log256 = 8 stages
            // root = w^{N/(2 * stage)} = psi^{N/stage}
            uint256 root = ZETAS[N/stage];
            

            
            for (uint i=0; i < a.length; i+= 2 * stage){
                // For each stage s divide each coeffient between 
                // a_j and a_{j+s}
                uint256 w = 1;
                for (uint j=i; j< i+stage; j++){
                    uint256 u = a[j];
                    uint256 v = mulmod(a[j+stage], w, Q);
                    a[j] = addmod(u, v, Q);
                    a[j+stage] = addmod(u, Q-v, Q);
                    w = mulmod(w, root, Q);

                }

            }
        }

    }







    
    function ntt(uint256[256] memory a) public view returns (uint256) {
        // Do usual positive cyclic ntt
        //common NTT with normal coeficients
        uint256[512] memory ZETAS;
        fillLookupTable(ZETAS);
        uint256 startgas = gasleft();
        _ntt__internal(a, ZETAS);
        return startgas - gasleft();
        
        
        
    }

    function _intt__internal(uint256[256] memory a, uint256[512] memory ZETAS) internal pure  {
        for (uint stage=N/2;stage>0;stage >>= 1){
            // Run for log256 = 8 stages
            // root = w^{-N/(2 * stage)}
            uint256 root = ZETAS[N - N/stage];
            

            
            for (uint i=0; i < a.length; i+= 2 * stage){
                // same as forward ntt except the stages are reversed
                // For each stage s divide each coeffient between 
                // a_j and a_{j+s}
                uint256 w = 1;
                for (uint j=i; j< i+stage; j++){
                    uint256 u = a[j];
                    uint256 v = a[j + stage];
                    a[j] = addmod(u, v, Q);
                    a[j+stage] = mulmod(addmod(u, Q - v, Q), w, Q);
                    w = mulmod(w, root, Q);

                }

            }
        }
        // Finally scale by 1/n the coefficients
        for (uint i=0; i < a.length;i++){  
            a[i] = mulmod(a[i], N_INV, Q);
        }
        
    }




    function intt(uint256[256] memory a) public view returns (uint256) {
        // Inverse ntt
        //
        uint256[512] memory ZETAS;
        fillLookupTable(ZETAS);
        uint256 startgas = gasleft();
        _intt__internal(a, ZETAS);
        return startgas - gasleft();
        
    }



    // --- inverse NTT ---
    // function intt(uint256[256] memory a) public pure returns (uint256[256] memory) {
    //     uint256 len = N / 2;
    //     uint256 rootInv = ROOT_INV;

    //     while (len > 0) {
    //         uint256 wlen = modExp(rootInv, N / (2 * len));

    //         for (uint256 i = 0; i < N; i += 2 * len) {
    //             uint256 w = 1;
    //             for (uint256 j = 0; j < len; j++) {
    //                 uint256 u = a[i + j];
    //                 uint256 v = a[i + j + len];

    //                 a[i + j] = addmod(u, v, Q);
    //                 a[i + j + len] = mulmod(addmod(u, Q - v, Q), w, Q);

    //                 w = mulmod(w, wlen, Q);
    //             }
    //         }
    //         len /= 2;
    //     }

    //     // scale by n^{-1}
    //     for (uint256 i = 0; i < N; i++) {
    //         a[i] = mulmod(a[i], N_INV, Q);
    //     }

    //     return a;
    // }

    // --- pointwise multiplication ---
    function pointwiseMul(
        uint256[256] memory a,
        uint256[256] memory b
    ) public view returns (uint256[256] memory result, uint256 gas) {
        uint256 startgas = gasleft();
        for (uint256 i = 0; i < N; i++) {
            result[i] = mulmod(a[i], b[i], Q);
        }
        gas = startgas - gasleft();
    }

    function copy(uint256[256] memory a) internal pure returns (uint256[256] memory){
        uint256[256] memory b;
        for (uint i=0;i<256;i++){
            b[i] = a[i];
        }
        return b;
    }

    function areequal(uint256[256] memory a, uint256[256] memory b) internal pure returns (bool){
        for (uint i=0; i< 256; i++){
            if (a[i] != b[i]){
                return false;
            }
        }
        return true;

    }

    function verifyequal(uint256[256] memory a) public pure {
        uint256[512] memory ZETAS;
        fillLookupTable(ZETAS);

        uint256[256] memory original = copy(a);
        _twist__internal(a, ZETAS);
        uint256[256] memory twisted = copy(a);
        _ntt__internal(a, ZETAS);
        _intt__internal(a, ZETAS);
        require(areequal(twisted, a), "NTT, INTT not correct");
        _untwist__internal(a, ZETAS);
        require(areequal(original, a), "Original not recovered");

    }

    // --- full polynomi, al multiplication ---
    function polyMul(
        uint256[256] memory a,
        uint256[256] memory b
    ) public view returns (uint256[256] memory) {
        uint256[512] memory ZETAS;
        fillLookupTable(ZETAS);
        _twist__internal(a, ZETAS);
        _twist__internal(b, ZETAS);
        _ntt__internal(a, ZETAS);
        _ntt__internal(b, ZETAS);

        (uint256[256] memory c, uint256 gas) = pointwiseMul(a, b);
        _intt__internal(c, ZETAS);
        _untwist__internal(c, ZETAS);

        return c;
    }

    function polyAdd(uint256[256] memory a,
        uint256[256] memory b
    ) public view returns (uint256[256] memory result, uint256 gas){
        uint256 start = gasleft();
        for (uint256 i=0; i<256; i++){
            result[i] = addmod(a[i], b[i], Q);
        }
        gas = start - gasleft();

    }

    function polyMulNaive(
    uint256[256] memory a,
    uint256[256] memory b
    ) public pure returns (uint256[256] memory result) {

        for (uint256 i = 0; i < N; i++) {
            for (uint256 j = 0; j < N; j++) {
                uint256 prod = mulmod(a[i], b[j], Q);

                uint256 idx = i + j;

                if (idx < N) {
                    result[idx] = addmod(result[idx], prod, Q);
                } else {
                    //  add - a[i] * b[j] at (i + j)% Q
                    result[idx - N] = addmod(
                        result[idx - N],
                        Q - prod,
                        Q
                    );
                }
            }
        }
    }
}