SCB.Schools = {}

SCB.Schools.data = {

    shadow = {
        name          = "Shadow",
        contour       = nil,
        frame         = SCB.TEX_PATH .. "shadow\\Frame_Shadow",
        fill          = SCB.TEX_PATH .. "shadow\\Fill_Shadow",
        bg            = SCB.TEX_PATH .. "shadow\\BG_Shadow",
        uvSpeed       = 0,
        uvDir         = 1,
        fillMarginL   = 0.1484,
        fillMarginR   = 0.1396,
        textNameOffX  =  31,
        textTimerOffX = -31,
        textOffY      =  2,
        bgFastFade    = true,
        circle  = SCB.TEX_PATH .. "shadow\\Circle_Shadow",
        contours = {
            SCB.TEX_PATH .. "shadow\\Flame_Shadow_01",
            SCB.TEX_PATH .. "shadow\\Flame_Shadow_02",
            SCB.TEX_PATH .. "shadow\\Flame_Shadow_03",
            SCB.TEX_PATH .. "shadow\\Flame_Shadow_04",
            SCB.TEX_PATH .. "shadow\\Flame_Shadow_05",
        },
    },

    nature = {
        name        = "Nature",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "nature\\Frame_Nature_01",
        fill        = SCB.TEX_PATH .. "nature\\Fill_Nature",
        bg          = SCB.TEX_PATH .. "nature\\BG_Nature",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        frames = {
            SCB.TEX_PATH .. "nature\\Frame_Nature_01",
            SCB.TEX_PATH .. "nature\\Frame_Nature_02",
            SCB.TEX_PATH .. "nature\\Frame_Nature_03",
        },
        leaves = {
            SCB.TEX_PATH .. "nature\\Leaf_01",
            SCB.TEX_PATH .. "nature\\Leaf_02",
            SCB.TEX_PATH .. "nature\\Leaf_03",
            SCB.TEX_PATH .. "nature\\Leaf_04",
            SCB.TEX_PATH .. "nature\\Leaf_05",
        },
    },

    thunder = {
        name        = "Thunder",
        bg          = SCB.TEX_PATH .. "thunder\\BG_Thunder",
        fill        = SCB.TEX_PATH .. "thunder\\Fill_Thunder",
        frame       = SCB.TEX_PATH .. "thunder\\Frame_Thunder",
        fillMarginL = 0.1709,
        fillMarginR = 0.1562,
        textOffY    = -2,
        textNameOffX  = 20,
        textTimerOffX = -21,
        light       = SCB.TEX_PATH .. "thunder\\Light_Thunder",
        lightnings  = {
            SCB.TEX_PATH .. "thunder\\Lightning_01",
            SCB.TEX_PATH .. "thunder\\Lightning_02",
            SCB.TEX_PATH .. "thunder\\Lightning_03",
        },
    },

    aim = {
        name         = "Aim",
        bg           = SCB.TEX_PATH .. "aim\\BG_Aim",

        fill         = SCB.TEX_PATH .. "aim\\Fill_Left_Aim",
        fillLeft     = SCB.TEX_PATH .. "aim\\Fill_Left_Aim",
        fillRight    = SCB.TEX_PATH .. "aim\\Fill_Right_Aim",
        fillEnding   = SCB.TEX_PATH .. "aim\\Fill_Aim_Ending",
        frame        = SCB.TEX_PATH .. "aim\\Frame_Aim",
        splitFill    = true,
        fillMarginL  = 0.0908,
        fillMarginR  = 0.0977,
        textOffY     = 2,

        leaves = {
            SCB.TEX_PATH .. "nature\\Leaf_01",
            SCB.TEX_PATH .. "nature\\Leaf_02",
            SCB.TEX_PATH .. "nature\\Leaf_03",
            SCB.TEX_PATH .. "nature\\Leaf_04",
            SCB.TEX_PATH .. "nature\\Leaf_05",
        },
        misc = {
            SCB.TEX_PATH .. "skinning\\Misc_Skinning_01",
            SCB.TEX_PATH .. "skinning\\Misc_Skinning_02",
        },
    },

    chaos = {
        name         = "Chaos",
        frame        = SCB.TEX_PATH .. "chaos\\Frame_Chaos",
        fill         = SCB.TEX_PATH .. "chaos\\Fill_Chaos",
        bg           = SCB.TEX_PATH .. "chaos\\BG_Chaos",
        fillMarginL  = 0.1221,
        fillMarginR  = 0.1162,
        spikes       = {
            SCB.TEX_PATH .. "chaos\\Spike_01",
            SCB.TEX_PATH .. "chaos\\Spike_02",
            SCB.TEX_PATH .. "chaos\\Spike_03",
            SCB.TEX_PATH .. "chaos\\Spike_04",
            SCB.TEX_PATH .. "chaos\\Spike_05",
            SCB.TEX_PATH .. "chaos\\Spike_06",
            SCB.TEX_PATH .. "chaos\\Spike_07",
            SCB.TEX_PATH .. "chaos\\Spike_08",
            SCB.TEX_PATH .. "chaos\\Spike_09",
        },
        spikeBGs     = {
            SCB.TEX_PATH .. "chaos\\Spike_BG_01",
            SCB.TEX_PATH .. "chaos\\Spike_BG_02",
            SCB.TEX_PATH .. "chaos\\Spike_BG_03",
            SCB.TEX_PATH .. "chaos\\Spike_BG_04",
        },
    },

    holy = {
        name         = "Holy",
        frame        = SCB.TEX_PATH .. "holy\\Frame_Holy",
        fill         = SCB.TEX_PATH .. "holy\\Fill_Holy",
        bg           = SCB.TEX_PATH .. "holy\\BG_Holy",
        uvSpeed      = 0,
        uvDir        = 1,
        fillMarginL  = 0.1758,
        fillMarginR  = 0.1709,
        light        = SCB.TEX_PATH .. "holy\\Light_Holy",
        stars        = SCB.TEX_PATH .. "holy\\Stars_Holy",
        misc         = {
            SCB.TEX_PATH .. "holy\\Misc_Holy_01",
            SCB.TEX_PATH .. "holy\\Misc_Holy_02",
        },
        textNameOffX  =  19,
        textTimerOffX = -25,
        textOffY      =   2,
    },

    moon = {
        name         = "Moon",
        frame        = SCB.TEX_PATH .. "moon\\Frame_Moon",
        fill         = SCB.TEX_PATH .. "moon\\Fill_Moon",
        bg           = SCB.TEX_PATH .. "moon\\BG_Moon",
        uvSpeed      = 0,
        uvDir        = 1,
        fillMarginL  = 0.0908,
        fillMarginR  = 0.0977,
        textOffY     = 2,
        light        = SCB.TEX_PATH .. "moon\\Frame_Moon_Light",

        misc         = {
            SCB.TEX_PATH .. "holy\\Misc_Holy_01",
            SCB.TEX_PATH .. "holy\\Misc_Holy_02",
        },
    },

    water = {
        name          = "Water",
        frame         = SCB.TEX_PATH .. "water\\Frame_Water",
        fill          = SCB.TEX_PATH .. "water\\Fill_Water",
        bg            = SCB.TEX_PATH .. "water\\BG_Water",
        uvSpeed       = 0,
        uvDir         = 1,
        fillMarginL   = 0.19,
        fillMarginR   = 0.21,
        textOffY      = 2,
        textNameOffX  = 40,
        textTimerOffX = -40,

        light         = SCB.TEX_PATH .. "water\\Frame_Water_Light",

        circle        = SCB.TEX_PATH .. "water\\Water_Circle",
    },

    fists = {
        name         = "Fists of Fury",
        frame        = SCB.TEX_PATH .. "fists\\Frame_Fists",
        fill         = SCB.TEX_PATH .. "fists\\Fill_Fists",
        bg           = SCB.TEX_PATH .. "fists\\BG_Fists",
        uvSpeed      = 0,
        uvDir        = 1,
        fillMarginL  = 0.1533,
        fillMarginR  = 0.0977,
        noReverse    = true,
        textOffY      = 2,
        textNameOffX  = 35,
        textTimerOffX = -15,
        light        = SCB.TEX_PATH .. "fists\\Frame_Fists_Light",
        fists = {
            SCB.TEX_PATH .. "fists\\Fists_01",
            SCB.TEX_PATH .. "fists\\Fists_02",
            SCB.TEX_PATH .. "fists\\Fists_03",
            SCB.TEX_PATH .. "fists\\Fists_04",
            SCB.TEX_PATH .. "fists\\Fists_Small",
        },

        leaves = {
            SCB.TEX_PATH .. "fists\\Leafpink_01",
            SCB.TEX_PATH .. "fists\\Leafpink_02",
            SCB.TEX_PATH .. "fists\\Leafpink_03",
            SCB.TEX_PATH .. "fists\\Leafpink_04",
            SCB.TEX_PATH .. "fists\\Leafpink_05",
        },
    },

    mistweaver = {
        name         = "Mistweaver",
        frame        = SCB.TEX_PATH .. "mistweaver\\Frame_Mistweaver",
        fill         = SCB.TEX_PATH .. "mistweaver\\Fill_Mistweaver",
        bg           = SCB.TEX_PATH .. "mistweaver\\BG_Mistweaver",
        uvSpeed      = 0,
        uvDir        = 1,
        fillMarginL  = 0.0908,
        fillMarginLPx = 20,
        fillMarginR  = 0.0977,
        textOffY     = 2,
        textNameOffX = 35,
        light        = SCB.TEX_PATH .. "mistweaver\\Frame_Mistweaver_Light",
    },

    chiji = {
        name         = "Chi'ji",
        frame        = SCB.TEX_PATH .. "chiji\\Frame_Chiji",
        fill         = SCB.TEX_PATH .. "chiji\\Fill_Chiji",
        bg           = SCB.TEX_PATH .. "chiji\\BG_Chiji",
        uvSpeed      = 0,
        uvDir        = 1,
        fillMarginL  = 0.0908,
        fillMarginLPx = 20,
        fillMarginR  = 0.0977,
        textOffY     = 2,
        textNameOffX = 35,
        light        = SCB.TEX_PATH .. "chiji\\Frame_Chiji_Light",
    },

    sacred = {
        name         = "Sacred",
        frame        = SCB.TEX_PATH .. "sacred\\Frame_Sacred",
        fill         = SCB.TEX_PATH .. "sacred\\Fill_Sacred",
        bg           = SCB.TEX_PATH .. "sacred\\BG_Sacred",
        uvSpeed      = 0,
        uvDir        = 1,
        fillMarginL  = 0.1258,
        fillMarginR  = 0.1460,
        light        = SCB.TEX_PATH .. "sacred\\Frame_Sacred_Light",
        misc         = {
            SCB.TEX_PATH .. "holy\\Misc_Holy_01",
            SCB.TEX_PATH .. "holy\\Misc_Holy_02",
        },
        textNameOffX  =  -1,
        textTimerOffX =  -5,
        textOffY      = -11,
    },

    paladin = {
        name         = "Paladin",
        frame        = SCB.TEX_PATH .. "paladin\\Frame_Paladin",
        fill         = SCB.TEX_PATH .. "paladin\\Fill_Paladin",
        bg           = SCB.TEX_PATH .. "paladin\\BG_Paladin",
        uvSpeed      = 0,
        uvDir        = 1,
        fillMarginL  = 0.075,
        fillMarginR  = 0.121,
        light        = SCB.TEX_PATH .. "paladin\\Frame_Paladin_Light",
        misc         = {
            SCB.TEX_PATH .. "holy\\Misc_Holy_01",
            SCB.TEX_PATH .. "holy\\Misc_Holy_02",
        },
        textNameOffX  =  -1,
        textTimerOffX =  -5,
        textOffY      = -11,
    },

    arcane = {
        name         = "Arcane",
        frame        = SCB.TEX_PATH .. "arcane\\Frame_Arcane",
        fill         = SCB.TEX_PATH .. "arcane\\Fill_Arcane",
        bg           = SCB.TEX_PATH .. "arcane\\BG_Arcane",
        contour      = nil,
        uvSpeed      = 0,
        uvDir        = 1,

        fillMarginL  = 0.1377,
        fillMarginR  = 0.1475,

        fillMask     = SCB.TEX_PATH .. "arcane\\Fill_Mask",
        fillBar      = SCB.TEX_PATH .. "arcane\\Fill_Bar_Arcane",
        runeBack     = SCB.TEX_PATH .. "arcane\\Rune_Back",
        rune01       = SCB.TEX_PATH .. "arcane\\Rune_01",
        rune02       = SCB.TEX_PATH .. "arcane\\Rune_02",
        textNameOffX  = 6,
        textTimerOffX = -14,
    },

    arcaneum = {
        name         = "Arcaneum",
        barScale     = 1.15,

        frame        = SCB.TEX_PATH .. "arctic\\Frame_Arctic",
        frameLight   = SCB.TEX_PATH .. "arcaneum\\Frame_Arcaneum_Light",
        fill         = SCB.TEX_PATH .. "arcaneum\\Fill_Arcaneum",
        bg           = SCB.TEX_PATH .. "arctic\\BG_Arctic",
        fillMarginL  = 0.0908,
        fillMarginR  = 0.0977,
        fillMarginRPx = 20,
        textOffY      = 4,
        textNameOffX  = 35,
        textTimerOffX = -35,
        rune01       = SCB.TEX_PATH .. "arcane\\Rune_01",
        rune02       = SCB.TEX_PATH .. "arcane\\Rune_02",
    },

    fishing = {
        name        = "Fishing",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "fishing\\Frame_Fishing",
        fill        = SCB.TEX_PATH .. "fishing\\Fill_Fishing",
        bg          = SCB.TEX_PATH .. "fishing\\BG_Fishing",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textTimerOffX = -5,
        textOffY    = 2,
    },

    fishing = {
        name        = "Fishing",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "fishing\\Frame_Fishing",
        fill        = SCB.TEX_PATH .. "fishing\\Fill_Fishing",
        bg          = SCB.TEX_PATH .. "fishing\\BG_Fishing",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textTimerOffX = -5,
        textOffY    = 2,
    },

    skinning = {
        name        = "Skinning",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "skinning\\Frame_Skinning",
        fill        = SCB.TEX_PATH .. "skinning\\Fill_Skinning",
        bg          = SCB.TEX_PATH .. "skinning\\BG_Skinning",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        reverseFill = true,
        reverseDir  = true,
        textOffY    = 2,
        misc = {
            SCB.TEX_PATH .. "skinning\\Misc_Skinning_01",
            SCB.TEX_PATH .. "skinning\\Misc_Skinning_02",
        },
    },
    mining = {
        name        = "Mining",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "mining\\Frame_Mining",
        fill        = SCB.TEX_PATH .. "mining\\Fill_Mining",
        bg          = SCB.TEX_PATH .. "mining\\BG_Mining",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,
        stones = {
            SCB.TEX_PATH .. "mining\\Stone_01",
            SCB.TEX_PATH .. "mining\\Stone_02",
            SCB.TEX_PATH .. "mining\\Stone_03",
            SCB.TEX_PATH .. "mining\\Stone_04",
            SCB.TEX_PATH .. "mining\\Stone_05",
            SCB.TEX_PATH .. "mining\\Stone_06",
        },
    },

    lumber = {
        name        = "Lumber",
        barScale    = 0.80,
        contour     = nil,

        bg          = SCB.TEX_PATH .. "lumber\\Lumber_01",
        fill        = SCB.TEX_PATH .. "lumber\\Lumber_01",
        frame       = nil,
        fillMask          = true,
        noCompletionHold  = true,
        fillMarginL = 0,
        fillMarginR = 0,
        uvSpeed     = 0,
        uvDir       = 1,
        textOffY    = 0,

        lumberStages = {
            SCB.TEX_PATH .. "lumber\\Lumber_01",
            SCB.TEX_PATH .. "lumber\\Lumber_02",
            SCB.TEX_PATH .. "lumber\\Lumber_03",
            SCB.TEX_PATH .. "lumber\\Lumber_04",
            SCB.TEX_PATH .. "lumber\\Lumber_05",
        },
        lumberLeft  = SCB.TEX_PATH .. "lumber\\Lumber_Left",
        lumberRight = SCB.TEX_PATH .. "lumber\\Lumber_Right",
        misc = {
            SCB.TEX_PATH .. "lumber\\Lumber_Misc_01",
            SCB.TEX_PATH .. "lumber\\Lumber_Misc_02",
            SCB.TEX_PATH .. "lumber\\Lumber_Misc_03",
            SCB.TEX_PATH .. "lumber\\Lumber_Misc_04",
            SCB.TEX_PATH .. "lumber\\Lumber_Misc_05",
        },
    },

    void = {
        name         = "Void",
        frame        = SCB.TEX_PATH .. "void\\Frame_Void",
        fill         = SCB.TEX_PATH .. "void\\Fill_Void",
        bg           = SCB.TEX_PATH .. "void\\BG_Void",
        uvSpeed      = 0,
        uvDir        = 1,
        fillMarginL  = 0.0908,
        fillMarginR  = 0.0977,
        textOffY     = 2,
        light        = SCB.TEX_PATH .. "void\\Frame_Void_Light",
        vortex       = SCB.TEX_PATH .. "void\\Vortex",

        misc         = {
            SCB.TEX_PATH .. "holy\\Misc_Holy_01",
            SCB.TEX_PATH .. "holy\\Misc_Holy_02",
        },
    },

    herbalism = {
        name        = "Herbalism",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "herbalism\\Frame_Herbalism_01",
        fill        = SCB.TEX_PATH .. "herbalism\\Fill_Herbalism",
        bg          = SCB.TEX_PATH .. "herbalism\\BG_Herbalism",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY     = 2,
        textNameOffX  =  10,
        textTimerOffX = -12,
        frames = {
            SCB.TEX_PATH .. "herbalism\\Frame_Herbalism_01",
            SCB.TEX_PATH .. "herbalism\\Frame_Herbalism_02",
            SCB.TEX_PATH .. "herbalism\\Frame_Herbalism_03",
        },

        leaves = {
            SCB.TEX_PATH .. "nature\\Leaf_01",
            SCB.TEX_PATH .. "nature\\Leaf_02",
            SCB.TEX_PATH .. "nature\\Leaf_03",
            SCB.TEX_PATH .. "nature\\Leaf_04",
            SCB.TEX_PATH .. "nature\\Leaf_05",
        },
    },

    earth = {
        name        = "Earth",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "earth\\Frame_Earth",
        fill        = SCB.TEX_PATH .. "earth\\Fill_Earth",
        bg          = SCB.TEX_PATH .. "earth\\BG_Earth",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.1230,
        fillMarginR = 0.1084,
        rocks = {
            SCB.TEX_PATH .. "earth\\Misc_Earth_01",
            SCB.TEX_PATH .. "earth\\Misc_Earth_02",
            SCB.TEX_PATH .. "earth\\Misc_Earth_03",
            SCB.TEX_PATH .. "earth\\Misc_Earth_04",
        },
        debris = {
            SCB.TEX_PATH .. "earth\\Misc_Earth_05",
            SCB.TEX_PATH .. "earth\\Misc_Earth_06",
            SCB.TEX_PATH .. "earth\\Misc_Earth_07",
            SCB.TEX_PATH .. "earth\\Misc_Earth_08",
            SCB.TEX_PATH .. "earth\\Misc_Earth_09",
            SCB.TEX_PATH .. "earth\\Misc_Earth_10",
            SCB.TEX_PATH .. "earth\\Misc_Earth_11",
        },
        textOffY = 2,
    },

    neutral = {
        name        = "Neutral",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "neutral\\Frame_Neutral",
        fill        = SCB.TEX_PATH .. "neutral\\Fill_Neutral",
        bg          = SCB.TEX_PATH .. "neutral\\BG_Neutral",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,
    },

    neutral3 = {
        name        = "Neutral 3",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "neutral3\\Frame_Neutral3",
        fill        = SCB.TEX_PATH .. "neutral3\\Fill_Neutral3",
        bg          = SCB.TEX_PATH .. "neutral3\\BG_Neutral3",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,
    },

    neutral2 = {
        name        = "Neutral 2",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "neutral2\\Frame_Neutral2",
        fill        = SCB.TEX_PATH .. "neutral2\\Fill_Neutral2",
        bg          = SCB.TEX_PATH .. "neutral2\\BG_Neutral2",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,

        leaves = {
            SCB.TEX_PATH .. "nature\\Leaf_01",
            SCB.TEX_PATH .. "nature\\Leaf_02",
            SCB.TEX_PATH .. "nature\\Leaf_03",
            SCB.TEX_PATH .. "nature\\Leaf_04",
            SCB.TEX_PATH .. "nature\\Leaf_05",
        },
    },

    viking = {
        name        = "Viking Icon",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "viking\\Frame_Neutral2_Ennemy",
        fill        = SCB.TEX_PATH .. "viking\\Fill_Neutral2_Ennemy",
        bg          = SCB.TEX_PATH .. "viking\\BG_Neutral2_Ennemy",
        bubble      = SCB.TEX_PATH .. "viking\\Bulle_Neutral2_Ennemy",
        circle      = SCB.TEX_PATH .. "viking\\Circle_Neutral2_Ennemy",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.2250,
        fillMarginR = 0.0850,
        textNameOffX = 57,
        textOffY    = 2,
    },

    metal = {
        name        = "Neutral - Metal",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "metal\\Frame_Metal",
        fill        = SCB.TEX_PATH .. "metal\\Fill_Metal",
        bg          = SCB.TEX_PATH .. "metal\\BG_Metal",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,
    },

    engrenages = {
        name          = "Engrenages",
        contour       = nil,
        frame         = SCB.TEX_PATH .. "engrenages\\Frame_Engrenages",
        fill          = SCB.TEX_PATH .. "engrenages\\Fill_Engrenages",
        bg            = SCB.TEX_PATH .. "engrenages\\BG_Engrenages",
        uvSpeed       = 0,
        uvDir         = 1,
        fillMarginL   = 0.1880,
        fillMarginR   = 0.0600,
        textNameOffX  = 62,
        textTimerOffX = 16,
        textOffY      = 2,
        misc          = SCB.TEX_PATH .. "engrenages\\Misc_Engrenages",
        iconMask      = SCB.TEX_PATH .. "engrenages\\Mask_Icon_Engrenages",
        circle        = SCB.TEX_PATH .. "engrenages\\Circle_Engrenages",
        fork          = SCB.TEX_PATH .. "engrenages\\Fork_Engrenages",
    },

    metal_icon = {
        name         = "Metal Icon",
        contour      = nil,
        frame        = SCB.TEX_PATH .. "Metal_Icon\\Frame_Metalicon",
        fill         = SCB.TEX_PATH .. "Metal_Icon\\Fill_Metalicon",
        bg           = SCB.TEX_PATH .. "Metal_Icon\\BG_Metalicon",
        uvSpeed      = 0,
        uvDir        = 1,

        fillMarginL   = 0.1820,
        fillMarginR   = 0.0600,

        textNameOffX  = 37,
        textTimerOffX = 8,
        textOffY      = 2,
    },

    honey_icon = {
        name          = "Honey - Icons",
        contour       = nil,
        frame         = SCB.TEX_PATH .. "honey\\Frame_Honey_Icon",
        fill          = SCB.TEX_PATH .. "honey\\Fill_Honey_Icon",
        bg            = SCB.TEX_PATH .. "honey\\BG_Honey_Icon",
        uvSpeed       = 0,
        uvDir         = 1,

        fillMarginL   = 0.1960,
        fillMarginR   = 0.1380,
        textNameOffX  = 52,
        textTimerOffX = -5,
        textOffY      = 2,
    },

    mossystone_icon = {
        name          = "Mossy Stone - Icons",
        contour       = nil,
        frame         = SCB.TEX_PATH .. "mossystone\\Frame_Mossystone_Icon",
        frameLight    = SCB.TEX_PATH .. "mossystone\\Frame_Mossystone_Icon_Light",
        frameLightBlend = "BLEND",
        fill          = SCB.TEX_PATH .. "mossystone\\Fill_Mossystone_Icon",
        bg            = SCB.TEX_PATH .. "mossystone\\BG_Mossystone_Icon",
        uvSpeed       = 0,
        uvDir         = 1,

        fillMarginL   = 0.1680,
        fillMarginR   = 0.0680,
        textNameOffX  = 52,
        textTimerOffX = -5,
        textOffY      = 2,
    },

    mossystone = {
        name            = "Mossy Stone",
        contour         = nil,
        frame           = SCB.TEX_PATH .. "mossystone\\Frame_Mossystone",
        frameLight      = SCB.TEX_PATH .. "mossystone\\Frame_Mossystone_Light",
        frameLightBlend = "BLEND",
        fill            = SCB.TEX_PATH .. "mossystone\\Fill_Mossystone",
        bg              = SCB.TEX_PATH .. "mossystone\\BG_Mossystone",
        uvSpeed         = 0,
        uvDir           = 1,

        fillMarginL     = 0.0000,
        fillMarginR     = 0.0977,
        textNameOffX    = -5,
        textOffY        = 2,
    },

    alliance = {
        name        = "Alliance",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "alliance\\Frame_Alliance",
        fill        = SCB.TEX_PATH .. "alliance\\Fill_Alliance",
        bg          = SCB.TEX_PATH .. "alliance\\BG_Alliance",
        bgLight     = SCB.TEX_PATH .. "alliance\\BG_Alliance_Light",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,
    },

    horde = {
        name        = "Horde",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "horde\\Frame_Horde",
        fill        = SCB.TEX_PATH .. "horde\\Fill_Horde",
        bg          = SCB.TEX_PATH .. "horde\\BG_Horde",
        bgLight     = SCB.TEX_PATH .. "horde\\BG_Light_Horde",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,

        ambPartColor  = { 1.0, 0.25, 0.05 },
        frontPartColor = { 1.0, 0.35, 0.05 },
    },

    bronze = {
        name        = "Bronze",
        frame       = SCB.TEX_PATH .. "bronze\\Frame_Bronze",
        frameRed    = SCB.TEX_PATH .. "bronze\\Frame_Bronze_Red",
        frameGreen  = SCB.TEX_PATH .. "bronze\\Frame_Bronze_Green",
        frameAzur   = SCB.TEX_PATH .. "bronze\\Frame_Bronze_Azur",
        fill        = SCB.TEX_PATH .. "bronze\\Fill_Bronze",
        fillEvoker  = SCB.TEX_PATH .. "bronze\\Fill_Bronze_Evoker",
        bg          = SCB.TEX_PATH .. "bronze\\BG_Bronze",
        uvSpeed     = 0.06,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,
        sable       = SCB.TEX_PATH .. "bronze\\Sable_Bronze",
        sableDropPx = 23,
    },

    frost = {
        name        = "Frost",
        contour     = SCB.TEX_PATH .. "frost\\Contour_Frost",
        frame       = SCB.TEX_PATH .. "frost\\Frame_Frost",
        fill        = SCB.TEX_PATH .. "frost\\Fill_Frost",
        bg          = SCB.TEX_PATH .. "frost\\BG_Frost",
        uvSpeed     = 0.10,
        uvDir       = -1,
        fillMarginL = 0.1338,
        fillMarginR = 0.1250,
    },

    arctic = {
        name         = "Arctic",
        barScale     = 1.15,
        contour      = nil,
        frame        = SCB.TEX_PATH .. "arctic\\Frame_Arctic",
        frameLight   = SCB.TEX_PATH .. "arctic\\Frame_Arctic_Light",
        fill         = SCB.TEX_PATH .. "arctic\\Fill_Arctic",
        bg           = SCB.TEX_PATH .. "arctic\\BG_Arctic",
        bgLight      = SCB.TEX_PATH .. "arctic\\FrostBG_Arctic",
        uvSpeed      = 0.10,
        uvDir        = -1,
        fillMarginL  = 0.1338,
        fillMarginR  = 0.1250,
        fillMarginRPx = 20,
        textOffY     = 4,
        textNameOffX = 35,
        textTimerOffX= -35,
    },

    frostfire = {
        name           = "Frostfire",
        frame          = SCB.TEX_PATH .. "frostfire\\Frame_Frostfire",
        fill           = SCB.TEX_PATH .. "frostfire\\Fill_Frostfire",
        bg             = SCB.TEX_PATH .. "frostfire\\BG_Frostfire",
        uvSpeed        = 0.18,
        uvDir          = 1,
        fillMarginL    = 0.1309,
        fillMarginR    = 0.1289,
        textOffY       = 2,

        frostfireGivre = SCB.TEX_PATH .. "frostfire\\Texture_Givre_Frostfire",

        frostfireEffects = {
            SCB.TEX_PATH .. "frostfire\\Effect_Frostfire_01",
            SCB.TEX_PATH .. "frostfire\\Effect_Frostfire_02",
            SCB.TEX_PATH .. "frostfire\\Effect_Frostfire_03",
            SCB.TEX_PATH .. "frostfire\\Effect_Frostfire_04",
            SCB.TEX_PATH .. "frostfire\\Effect_Frostfire_05",
        },
    },

    felfire = {
        name        = "Felfire",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "felfire\\Frame_Felfire",
        frameLight  = SCB.TEX_PATH .. "felfire\\Frame_Felfire_Light",
        fill        = SCB.TEX_PATH .. "felfire\\Fill_Felfire",
        bg          = SCB.TEX_PATH .. "felfire\\BG_Felfire",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,
    },

    lava = {
        name        = "Lava",
        contour     = nil,
        frame       = SCB.TEX_PATH .. "fire2\\Frame_Fire2",
        frameLight  = SCB.TEX_PATH .. "fire2\\Frame_Fire2_Light",
        fill        = SCB.TEX_PATH .. "fire2\\Fill_Fire2",
        bg          = SCB.TEX_PATH .. "fire2\\BG_Fire2",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginR = 0.0977,
        textOffY    = 2,
    },

    inferno = {
        name        = "Inferno",
        barScale    = 1.15,
        contour     = nil,
        frameLight      = SCB.TEX_PATH .. "inferno\\Frame_Inferno_Light",
        frameLightBlend = "BLEND",
        frame       = SCB.TEX_PATH .. "inferno\\Frame_Inferno",
        fill        = SCB.TEX_PATH .. "inferno\\Fill_Inferno",
        bg          = SCB.TEX_PATH .. "inferno\\BG_Inferno",
        uvSpeed     = 0,
        uvDir       = 1,
        fillMarginL = 0.0908,
        fillMarginLPx = 20,
        fillMarginR = 0.1477,
        textOffY      = 4,
        textNameOffX  = 35,
        textTimerOffX = -35,
    },

    fire = {
        name        = "Fire",
        contour     = SCB.TEX_PATH .. "fire\\Contour_Fire_01",
        frame       = SCB.TEX_PATH .. "fire\\Frame_Fire",
        fill        = SCB.TEX_PATH .. "fire\\Fill_Fire",
        bg          = SCB.TEX_PATH .. "fire\\BG_Fire",
        uvSpeed     = 0.28,
        uvDir       = 1,
        fillMarginL = 0.1309,
        fillMarginR = 0.1289,
        bgRed     = SCB.TEX_PATH .. "fire\\BG_Fire_Red",
        frameRed  = SCB.TEX_PATH .. "fire\\Frame_Fire_Red",
        fillEffects = {
            SCB.TEX_PATH .. "fire\\Fill_Fire_Effect_01",
            SCB.TEX_PATH .. "fire\\Fill_Fire_Effect_02",
            SCB.TEX_PATH .. "fire\\Fill_Fire_Effect_03",
            SCB.TEX_PATH .. "fire\\Fill_Fire_Effect_04",
            SCB.TEX_PATH .. "fire\\Fill_Fire_Effect_05",
            SCB.TEX_PATH .. "fire\\Fill_Fire_Effect_06",
        },
        contours  = {
            SCB.TEX_PATH .. "fire\\Contour_Fire_01",
            SCB.TEX_PATH .. "fire\\Contour_Fire_02",
            SCB.TEX_PATH .. "fire\\Contour_Fire_03",
            SCB.TEX_PATH .. "fire\\Contour_Fire_04",
            SCB.TEX_PATH .. "fire\\Contour_Fire_05",
            SCB.TEX_PATH .. "fire\\Contour_Fire_06",
        },
        particles = {
            SCB.TEX_PATH .. "fire\\Particle_Fire_01",
            SCB.TEX_PATH .. "fire\\Particle_Fire_02",
            SCB.TEX_PATH .. "fire\\Particle_Fire_03",
        },
        textOffY = 2,
    },
}

SCB.Schools.maskMap = {
    [64] = "arcane",
    [32] = "shadow",
    [16] = "frost",
    [8]  = "nature",
    [4]  = "lava",
    [2]  = "sacred",
    [1]  = "physical",
    [20] = "frostfire",
}

SCB.Schools.spellTable = {

    [585]    = "sacred",
    [591]    = "sacred",
    [598]    = "sacred",
    [984]    = "sacred",
    [1004]   = "sacred",
    [6060]   = "sacred",
    [10933]  = "sacred",
    [10934]  = "sacred",
    [25363]  = "sacred",
    [25364]  = "sacred",
    [48122]  = "sacred",
    [48123]  = "sacred",
    [14914]  = "sacred",
    [15262]  = "sacred",
    [15263]  = "sacred",
    [15264]  = "sacred",
    [15265]  = "sacred",
    [15266]  = "sacred",
    [15267]  = "sacred",
    [15261]  = "sacred",
    [25384]  = "sacred",
    [48134]  = "sacred",
    [48135]  = "sacred",
    [47540]  = "sacred",
    [47666]  = "sacred",
    [47750]  = "sacred",
    [47758]  = "sacred",
    [47757]  = "sacred",
    [1232567]= "sacred",
    [1232571]= "sacred",
    [2060]   = "sacred",
    [2061]   = "sacred",
    [2062]   = "sacred",
    [2063]   = "sacred",
    [25314]  = "sacred",
    [48070]  = "sacred",
    [48071]  = "sacred",
    [17]     = "sacred",
    [592]    = "sacred",
    [600]    = "sacred",
    [3747]   = "sacred",
    [6064]   = "sacred",
    [6065]   = "sacred",
    [10963]  = "sacred",
    [10964]  = "sacred",
    [10965]  = "sacred",
    [25213]  = "sacred",
    [25218]  = "sacred",
    [48062]  = "sacred",
    [48063]  = "sacred",
    [2050]   = "sacred",
    [2052]   = "sacred",
    [2053]   = "sacred",
    [2054]   = "sacred",
    [2055]   = "sacred",
    [9472]   = "sacred",
    [9473]   = "sacred",
    [9474]   = "sacred",
    [10916]  = "sacred",
    [10917]  = "sacred",
    [25235]  = "sacred",
    [48069]  = "sacred",
    [596]    = "sacred",
    [996]    = "sacred",
    [10960]  = "sacred",
    [10961]  = "sacred",
    [25316]  = "sacred",
    [48068]  = "sacred",
    [48072]  = "sacred",

    [589]    = "shadow",
    [594]    = "shadow",
    [970]    = "shadow",
    [8092]   = "shadow",
    [8103]   = "shadow",
    [8105]   = "shadow",
    [8106]   = "shadow",
    [10945]  = "shadow",
    [10946]  = "shadow",
    [10947]  = "shadow",
    [25372]  = "shadow",
    [25375]  = "shadow",
    [48126]  = "shadow",
    [48127]  = "shadow",

    [9484]   = "sacred",
    [9485]   = "sacred",
    [10955]  = "sacred",

    [2006]   = "sacred",
    [2010]   = "sacred",
    [10880]  = "sacred",
    [10881]  = "sacred",
    [20770]  = "sacred",
    [25435]  = "sacred",
    [48171]  = "sacred",
    [15407]  = "shadow",
    [34914]  = "shadow",
    [48160]  = "shadow",
    [2944]   = "shadow",

    [20271]  = "paladin",
    [25742]  = "paladin",
    [20473]  = "paladin",
    [20929]  = "paladin",
    [20930]  = "paladin",
    [27174]  = "paladin",
    [33072]  = "paladin",
    [48824]  = "paladin",
    [48825]  = "paladin",
    [633]    = "paladin",
    [24275]  = "paladin",
    [24274]  = "paladin",
    [24239]  = "paladin",
    [27180]  = "paladin",
    [48805]  = "paladin",
    [48806]  = "paladin",
    [26573]  = "paladin",
    [20116]  = "paladin",
    [20922]  = "paladin",
    [20923]  = "paladin",
    [20924]  = "paladin",
    [27173]  = "paladin",
    [48818]  = "paladin",
    [48819]  = "paladin",
    [35395]  = "paladin",
    [53600]  = "paladin",

    [19750]  = "paladin",
    [639]    = "paladin",
    [647]    = "paladin",
    [1026]   = "paladin",
    [1042]   = "paladin",
    [3472]   = "paladin",
    [10328]  = "paladin",
    [10329]  = "paladin",
    [25276]  = "paladin",
    [27135]  = "paladin",
    [27136]  = "paladin",
    [48781]  = "paladin",
    [48782]  = "paladin",
    [19750]  = "paladin",
    [19939]  = "paladin",
    [19940]  = "paladin",
    [19941]  = "paladin",
    [19942]  = "paladin",
    [19943]  = "paladin",
    [19944]  = "paladin",
    [48784]  = "paladin",
    [48785]  = "paladin",

    [403]    = "thunder",
    [529]    = "thunder",
    [548]    = "thunder",
    [915]    = "thunder",
    [943]    = "thunder",
    [6041]   = "thunder",
    [10391]  = "thunder",
    [10392]  = "thunder",
    [15207]  = "thunder",
    [15208]  = "thunder",
    [25448]  = "thunder",
    [49237]  = "thunder",
    [49238]  = "thunder",
    [188196] = "thunder",
    [421]    = "thunder",
    [930]    = "thunder",
    [2860]   = "thunder",
    [10605]  = "thunder",
    [25439]  = "thunder",
    [25442]  = "thunder",
    [49270]  = "thunder",
    [49271]  = "thunder",
    [188443] = "thunder",
    [51490]  = "thunder",

    [51505]  = "lava",
    [60043]  = "lava",
    [77451]  = "lava",

    [331]    = "nature",
    [332]    = "nature",
    [547]    = "nature",
    [913]    = "nature",
    [939]    = "nature",
    [959]    = "nature",
    [8005]   = "nature",
    [10395]  = "nature",
    [10396]  = "nature",
    [25357]  = "nature",
    [25391]  = "nature",
    [25396]  = "nature",
    [49272]  = "nature",
    [49273]  = "nature",
    [77472]  = "nature",
    [1064]   = "nature",
    [10622]  = "nature",
    [10623]  = "nature",
    [25422]  = "nature",
    [25423]  = "nature",
    [55459]  = "nature",
    [55460]  = "nature",
    [61295]  = "nature",

    [8004]   = "nature",
    [8008]   = "nature",
    [8010]   = "nature",
    [10466]  = "nature",
    [10467]  = "nature",
    [10468]  = "nature",
    [25356]  = "nature",
    [25357]  = "nature",
    [49269]  = "nature",
    [73685]  = "nature",

    [191634] = "thunder",
    [319930] = "thunder",

    [452350] = "thunder",

    [45284]  = "thunder",

    [17364]  = "thunder",
    [32175]  = "thunder",

    [73920]  = "water",

    [375982] = "water",

    [8004]   = "water",
    [8008]   = "water",
    [8010]   = "water",
    [10466]  = "water",
    [10467]  = "water",
    [10468]  = "water",
    [25356]  = "water",
    [49269]  = "water",
    [73685]  = "water",
    [331]    = "water",
    [332]    = "water",
    [547]    = "water",
    [913]    = "water",
    [939]    = "water",
    [959]    = "water",
    [8005]   = "water",
    [10395]  = "water",
    [10396]  = "water",
    [25357]  = "water",
    [25391]  = "water",
    [25396]  = "water",
    [49272]  = "water",
    [49273]  = "water",
    [77472]  = "water",
    [1064]   = "water",
    [10622]  = "water",
    [10623]  = "water",
    [25422]  = "water",
    [25423]  = "water",
    [55459]  = "water",
    [55460]  = "water",
    [61295]  = "water",
    [207778] = "water",

    [133]    = "inferno",
    [143]    = "inferno",
    [145]    = "inferno",
    [3140]   = "inferno",
    [8400]   = "inferno",
    [8401]   = "inferno",
    [8402]   = "inferno",
    [10148]  = "inferno",
    [10149]  = "inferno",
    [10150]  = "inferno",
    [10151]  = "inferno",
    [25306]  = "inferno",
    [27070]  = "inferno",
    [38692]  = "inferno",
    [42833]  = "inferno",
    [42834]  = "inferno",
    [11366]  = "inferno",
    [2136]   = "inferno",
    [2120]   = "inferno",
    [108853] = "inferno",
    [257541] = "inferno",
    [190319] = "inferno",
    [44614]  = "frostfire",
    [47610]  = "frostfire",
    [401502] = "frostfire",
    [431044] = "frostfire",

    [228600] = "frostfire",
    [205021] = "frost",
    [153595] = "frostfire",
    [31661]  = "inferno",
    [11113]  = "inferno",

    [116]    = "frost",
    [205]    = "frost",
    [837]    = "frost",
    [7322]   = "frost",
    [8406]   = "frost",
    [8407]   = "frost",
    [8408]   = "frost",
    [10179]  = "frost",
    [10180]  = "frost",
    [10181]  = "frost",
    [25304]  = "frost",
    [27071]  = "frost",
    [38697]  = "frost",
    [42841]  = "frost",
    [42842]  = "frost",
    [122]    = "frost",
    [120]    = "frost",
    [228598] = "frost",
    [84714]  = "frost",
    [199786] = "frost",
    [30455]  = "frost",
    [212653] = "frost",
    [148022] = "frost",

    [5143]   = "arcane",
    [5144]   = "arcane",
    [5145]   = "arcane",
    [8416]   = "arcane",
    [8417]   = "arcane",
    [10211]  = "arcane",
    [10212]  = "arcane",
    [25345]  = "arcane",
    [27075]  = "arcane",
    [38699]  = "arcane",
    [42843]  = "arcane",
    [42846]  = "arcane",
    [30451]  = "arcane",
    [7268]   = "arcane",

    [365350] = "arcane",
    [1241462]= "arcane",

    [153626] = "arcane",
    [44425]  = "arcane",
    [1449]   = "arcane",
    [167083] = "arcane",
    [12051]  = "arcane",

    [3561]   = "arcane",
    [3562]   = "arcane",
    [3565]   = "arcane",
    [32271]  = "arcane",
    [49360]  = "arcane",
    [3567]   = "arcane",
    [3563]   = "arcane",
    [3566]   = "arcane",
    [35715]  = "arcane",
    [35716]  = "arcane",
    [33690]  = "arcane",
    [53140]  = "arcane",
    [53142]  = "arcane",
    [120145] = "arcane",
    [88342]  = "arcane",
    [132621] = "arcane",
    [176244] = "arcane",
    [176248] = "arcane",
    [193759] = "arcane",
    [224869] = "arcane",
    [281400] = "arcane",
    [281403] = "arcane",
    [281404] = "arcane",
    [296270] = "arcane",
    [296272] = "arcane",
    [369350] = "arcane",
    [395277] = "arcane",
    [446540] = "arcane",
    [344587] = "arcane",
    [1259190]= "arcane",
    [32272]  = "arcane",
    [49358]  = "arcane",
    [49359]  = "arcane",
    [88344]  = "arcane",
    [132627] = "arcane",
    [176242] = "arcane",

    [10059]  = "arcane",
    [11416]  = "arcane",
    [11418]  = "arcane",
    [32266]  = "arcane",
    [49361]  = "arcane",
    [11417]  = "arcane",
    [11420]  = "arcane",
    [11419]  = "arcane",
    [35717]  = "arcane",
    [35718]  = "arcane",
    [33691]  = "arcane",
    [53156]  = "arcane",
    [53170]  = "arcane",
    [120146] = "arcane",
    [88345]  = "arcane",
    [132620] = "arcane",
    [193760] = "arcane",
    [224871] = "arcane",
    [176246] = "arcane",
    [281406] = "arcane",
    [281408] = "arcane",
    [369352] = "arcane",
    [395289] = "arcane",
    [446534] = "arcane",
    [344597] = "arcane",
    [1259194]= "arcane",
    [32267]  = "arcane",
    [88346]  = "arcane",
    [132626] = "arcane",
    [281402] = "arcane",

    [5504]   = "arcane",
    [5505]   = "arcane",
    [5506]   = "arcane",
    [6129]   = "arcane",
    [10144]  = "arcane",
    [10145]  = "arcane",
    [28612]  = "arcane",
    [33717]  = "arcane",
    [42955]  = "arcane",
    [190336] = "arcane",

    [686]    = "shadow",
    [695]    = "shadow",
    [705]    = "shadow",
    [1088]   = "shadow",
    [1106]   = "shadow",
    [7641]   = "shadow",
    [11659]  = "shadow",
    [11660]  = "shadow",
    [11661]  = "shadow",
    [25307]  = "shadow",
    [27209]  = "shadow",
    [47808]  = "shadow",
    [47809]  = "shadow",
    [172]    = "shadow",
    [980]    = "shadow",
    [1120]   = "shadow",
    [30108]  = "shadow",
    [2944]   = "shadow",
    [48181]  = "shadow",
    [348]    = "lava",
    [707]    = "lava",
    [1094]   = "lava",
    [2941]   = "lava",
    [11665]  = "lava",
    [11667]  = "lava",
    [11668]  = "lava",
    [25309]  = "lava",
    [47810]  = "lava",
    [47811]  = "lava",
    [5740]   = "lava",
    [6219]   = "lava",
    [11677]  = "lava",
    [11678]  = "lava",
    [25311]  = "lava",
    [47813]  = "lava",
    [47814]  = "lava",

    [5176]   = "nature",
    [5177]   = "nature",
    [5178]   = "nature",
    [5179]   = "nature",
    [5180]   = "nature",
    [6780]   = "nature",
    [8905]   = "nature",
    [9739]   = "nature",
    [9910]   = "nature",
    [10611]  = "nature",
    [26984]  = "nature",
    [48459]  = "nature",
    [48461]  = "nature",
    [190984] = "nature",
    [8921]   = "nature",
    [164812] = "nature",

    [8936]   = "nature",
    [774]    = "nature",
    [18562]  = "nature",
    [5185]   = "nature",
    [5186]   = "nature",
    [5187]   = "nature",
    [5188]   = "nature",
    [5189]   = "nature",
    [6778]   = "nature",
    [8903]   = "nature",
    [9758]   = "nature",
    [9888]   = "nature",
    [9889]   = "nature",
    [25297]  = "nature",
    [26978]  = "nature",
    [48377]  = "nature",
    [48378]  = "nature",
    [33763]  = "nature",
    [48438]  = "nature",
    [740]    = "nature",
    [8914]   = "nature",
    [9750]   = "nature",
    [9856]   = "nature",
    [9857]   = "nature",
    [9858]   = "nature",
    [25299]  = "nature",
    [26980]  = "nature",
    [48442]  = "nature",
    [48443]  = "nature",
    [20484]  = "nature",
    [20739]  = "nature",
    [20742]  = "nature",
    [20747]  = "nature",
    [20748]  = "nature",
    [26994]  = "nature",
    [48477]  = "nature",

    [50769]  = "nature",
    [212040] = "nature",

    [2008]   = "water",
    [20610]  = "nature",
    [20776]  = "nature",
    [20777]  = "nature",
    [20778]  = "nature",
    [25590]  = "nature",
    [48522]  = "nature",
    [212048] = "water",
    [50464]  = "nature",

    [162794] = "chaos",
    [228477] = "chaos",
    [179057] = "chaos",
    [201427] = "shadow",

    [45477]  = "frost",
    [45462]  = "physical",
    [47541]  = "shadow",
    [49998]  = "physical",
    [49143]  = "frost",

    [139]    = "sacred",
    [6074]   = "sacred",
    [6075]   = "sacred",
    [6076]   = "sacred",
    [6077]   = "sacred",
    [6078]   = "sacred",
    [10927]  = "sacred",
    [10928]  = "sacred",
    [25315]  = "sacred",
    [48067]  = "sacred",
    [48068]  = "sacred",
    [32546]  = "sacred",
    [88625]  = "sacred",
    [200196] = "sacred",
    [64843]  = "sacred",
    [47788]  = "sacred",
    [33206]  = "sacred",

    [85673]  = "paladin",
    [136494] = "paladin",
    [85256]  = "paladin",
    [224266] = "paladin",
    [53385]  = "paladin",
    [20473]  = "paladin",

    [30451]  = "arcane",
    [1449]   = "arcane",
    [167083] = "arcane",
    [153626] = "arcane",
    [210833] = "arcane",

    [190356] = "frost",
    [1248829] = "frost",
    [10]     = "frost",
    [6141]   = "frost",
    [8427]   = "frost",
    [10185]  = "frost",
    [10186]  = "frost",
    [10187]  = "frost",
    [27085]  = "frost",
    [42939]  = "frost",
    [42940]  = "frost",

    [1454]   = "shadow",
    [1455]   = "shadow",
    [1456]   = "shadow",
    [11699]  = "shadow",
    [11700]  = "shadow",
    [27221]  = "shadow",
    [47857]  = "shadow",

    [5138]   = "shadow",
    [13443]  = "shadow",
    [13444]  = "shadow",
    [13445]  = "shadow",
    [13446]  = "shadow",
    [27220]  = "shadow",
    [47855]  = "shadow",

    [688]    = "shadow",
    [697]    = "shadow",
    [712]    = "shadow",
    [691]    = "shadow",
    [30146]  = "shadow",
    [1122]   = "shadow",
    [18540]  = "shadow",
    [698]    = "shadow",
    [29893]  = "shadow",
    [48018]  = "shadow",
    [366222] = "shadow",

    [32375]  = "sacred",

    [419305] = "sacred",
    [421256] = "sacred",
    [421354] = "sacred",
    [421434] = "sacred",
    [421453] = "sacred",
    [421543] = "sacred",
    [421544] = "sacred",
    [421602] = "sacred",
    [432154] = "sacred",

    [450215] = "shadow",

    [205065] = "shadow",
    [263165] = "shadow",

    [8921]   = "moon",
    [8924]   = "moon",
    [8925]   = "moon",
    [8926]   = "moon",
    [8927]   = "moon",
    [8928]   = "moon",
    [8929]   = "moon",
    [9833]   = "moon",
    [9834]   = "moon",
    [9835]   = "moon",
    [26987]  = "moon",
    [48462]  = "moon",
    [48463]  = "moon",
    [164812] = "moon",

    [2912]   = "moon",
    [8949]   = "moon",
    [8950]   = "moon",
    [8951]   = "moon",
    [9875]   = "moon",
    [9876]   = "moon",
    [25298]  = "moon",
    [26986]  = "moon",
    [48464]  = "moon",
    [48465]  = "moon",
    [194153] = "moon",
    [197628] = "moon",

    [78674]  = "moon",
    [197626] = "moon",
    [162627] = "moon",
    [191034] = "moon",
    [93402]  = "moon",
    [164815] = "moon",
    [202767] = "moon",
    [202768] = "moon",
    [202771] = "moon",
    [274281] = "moon",
    [274282] = "moon",
    [274283] = "moon",
    [78675]  = "moon",
    [202770] = "moon",
    [373269] = "moon",
    [194223] = "moon",
    [383410] = "moon",
    [202347] = "moon",
    [366653] = "moon",
    [202359] = "moon",
    [400636] = "moon",
    [88747]  = "moon",
    [324846] = "moon",
    [205636] = "moon",

    [49184]  = "frost",
    [55090]  = "frost",
    [55095]  = "shadow",
    [77575]  = "shadow",
    [43265]  = "shadow",

    [19434]  = "aim",
    [20900]  = "aim",
    [20901]  = "aim",
    [20902]  = "aim",
    [20903]  = "aim",
    [20904]  = "aim",
    [27065]  = "aim",
    [49049]  = "aim",
    [49050]  = "aim",
    [56641]  = "aim",
    [185358] = "aim",
    [19386]  = "aim",
    [1261193]= "aim",
    [257044] = "aim",
    [120360] = "aim",
    [392060] = "aim",
    [359844] = "aim",

    [2643]   = "aim",
    [14288]  = "aim",
    [14289]  = "aim",
    [14290]  = "aim",
    [25294]  = "aim",
    [27022]  = "aim",
    [49047]  = "aim",
    [49048]  = "aim",

    [212431] = "lava",

    [5782]   = "shadow",
    [6213]   = "shadow",
    [6215]   = "shadow",

    [1098]   = "shadow",
    [11725]  = "shadow",
    [11726]  = "shadow",

    [205179] = "shadow",

    [55342]  = "arcane",
    [342245] = "arcane",

    [30449]  = "arcane",
    [198100] = "arcane",
    [353128] = "arcane",

    [2139]   = "arcane",

    [80353]  = "arcane",

    [5570]   = "nature",
    [24974]  = "nature",
    [24975]  = "nature",
    [24976]  = "nature",
    [24977]  = "nature",
    [27013]  = "nature",
    [48468]  = "nature",

    [48505]  = "moon",
    [48504]  = "moon",

    [8056]   = "frost",
    [8058]   = "frost",
    [10472]  = "frost",
    [10473]  = "frost",
    [25464]  = "frost",
    [49235]  = "frost",
    [49236]  = "frost",
    [196840] = "frost",

    [8042]   = "nature",
    [8044]   = "nature",
    [8045]   = "nature",
    [8046]   = "nature",
    [10412]  = "nature",
    [10413]  = "nature",
    [10414]  = "nature",
    [25454]  = "nature",

    [51514]  = "nature",
    [210873] = "nature",
    [211004] = "nature",
    [211010] = "nature",
    [211015] = "nature",
    [269352] = "nature",
    [309328] = "nature",
    [332605] = "nature",
    [343198] = "nature",
    [361690] = "nature",
    [1239172] = "nature",
    [1256008] = "nature",
    [1270766] = "nature",

    [8050]   = "lava",
    [8052]   = "lava",
    [8053]   = "lava",
    [10447]  = "lava",
    [10448]  = "lava",
    [25457]  = "lava",
    [49232]  = "lava",
    [49233]  = "lava",
    [188389] = "lava",

    [605]    = "shadow",
    [10911]  = "shadow",
    [10912]  = "shadow",

    [8122]   = "shadow",
    [8124]   = "shadow",
    [10888]  = "shadow",
    [10890]  = "shadow",

    [7620]    = "fishing",
    [7731]    = "fishing",
    [7732]    = "fishing",
    [13620]   = "fishing",
    [18248]   = "fishing",
    [33095]   = "fishing",
    [51294]   = "fishing",
    [63275]   = "fishing",
    [88868]   = "fishing",
    [110410]  = "fishing",
    [111541]  = "fishing",
    [116562]  = "fishing",
    [122529]  = "fishing",
    [124755]  = "fishing",
    [131474]  = "fishing",
    [131476]  = "fishing",
    [131490]  = "fishing",
    [144736]  = "fishing",
    [158743]  = "fishing",
    [197463]  = "fishing",
    [201756]  = "fishing",
    [202834]  = "fishing",
    [202843]  = "fishing",
    [215172]  = "fishing",
    [218375]  = "fishing",
    [219847]  = "fishing",
    [224208]  = "fishing",
    [227511]  = "fishing",
    [240217]  = "fishing",
    [247829]  = "fishing",
    [255498]  = "fishing",
    [259561]  = "fishing",
    [260037]  = "fishing",
    [261762]  = "fishing",
    [262860]  = "fishing",
    [265700]  = "fishing",
    [271616]  = "fishing",
    [271617]  = "fishing",
    [272011]  = "fishing",
    [274371]  = "fishing",
    [275095]  = "fishing",
    [277915]  = "fishing",
    [296495]  = "fishing",
    [347868]  = "fishing",
    [360716]  = "fishing",
    [373299]  = "fishing",
    [373301]  = "fishing",
    [377831]  = "fishing",
    [382908]  = "fishing",
    [384481]  = "fishing",
    [386039]  = "fishing",
    [386040]  = "fishing",
    [386041]  = "fishing",
    [386042]  = "fishing",
    [389234]  = "fishing",
    [391669]  = "fishing",
    [391853]  = "fishing",
    [409658]  = "fishing",
    [433758]  = "fishing",
    [437890]  = "fishing",
    [438491]  = "fishing",
    [443066]  = "fishing",
    [450647]  = "fishing",
    [450648]  = "fishing",
    [454010]  = "fishing",
    [454752]  = "fishing",
    [454753]  = "fishing",
    [454754]  = "fishing",
    [454755]  = "fishing",
    [454757]  = "fishing",
    [454758]  = "fishing",
    [454759]  = "fishing",
    [454760]  = "fishing",
    [454761]  = "fishing",
    [463743]  = "fishing",

    [1234750] = "fishing",
    [1239033] = "fishing",
    [1239040] = "fishing",
    [1239227] = "fishing",
    [1241356] = "fishing",
    [1257770] = "fishing",
    [1281811] = "fishing",
    [1281821] = "fishing",
    [1281822] = "fishing",
    [1281823] = "fishing",
    [1281824] = "fishing",
    [1281825] = "fishing",
    [1281827] = "fishing",
    [1281828] = "fishing",
    [1281829] = "fishing",
    [1281830] = "fishing",
    [1281831] = "fishing",
    [1281833] = "fishing",

    [7620]    = "fishing", [7731]    = "fishing", [7732]    = "fishing",
    [13620]   = "fishing", [18248]   = "fishing", [33095]   = "fishing",
    [51294]   = "fishing", [63275]   = "fishing", [88868]   = "fishing",
    [110410]  = "fishing", [111541]  = "fishing", [116562]  = "fishing",
    [122529]  = "fishing",
    [124755]  = "fishing", [131474]  = "fishing", [131476]  = "fishing",
    [131490]  = "fishing", [144736]  = "fishing", [158743]  = "fishing",
    [197463]  = "fishing", [201756]  = "fishing", [202834]  = "fishing",
    [202843]  = "fishing", [215172]  = "fishing", [218375]  = "fishing",
    [219847]  = "fishing", [224208]  = "fishing", [227511]  = "fishing",
    [240217]  = "fishing", [247829]  = "fishing", [255498]  = "fishing",
    [259561]  = "fishing", [260037]  = "fishing", [261762]  = "fishing",
    [262860]  = "fishing", [265700]  = "fishing", [271616]  = "fishing",
    [271617]  = "fishing", [272011]  = "fishing", [274371]  = "fishing",
    [275095]  = "fishing", [277915]  = "fishing", [296495]  = "fishing",
    [347868]  = "fishing", [360716]  = "fishing", [373299]  = "fishing",
    [373301]  = "fishing", [377831]  = "fishing", [382908]  = "fishing",
    [384481]  = "fishing", [386039]  = "fishing", [386040]  = "fishing",
    [386041]  = "fishing", [386042]  = "fishing", [389234]  = "fishing",
    [391669]  = "fishing", [391853]  = "fishing", [409658]  = "fishing",
    [433758]  = "fishing", [437890]  = "fishing", [438491]  = "fishing",
    [443066]  = "fishing", [450647]  = "fishing", [450648]  = "fishing",
    [454010]  = "fishing", [454752]  = "fishing", [454753]  = "fishing",
    [454754]  = "fishing", [454755]  = "fishing", [454757]  = "fishing",
    [454758]  = "fishing", [454759]  = "fishing", [454760]  = "fishing",
    [454761]  = "fishing", [463743]  = "fishing",

    [1234750] = "fishing", [1239033] = "fishing", [1239040] = "fishing",
    [1239227] = "fishing", [1241356] = "fishing", [1281811] = "fishing",
    [1281821] = "fishing", [1281822] = "fishing", [1281823] = "fishing",
    [1281824] = "fishing", [1281825] = "fishing", [1281827] = "fishing",
    [1281828] = "fishing", [1281829] = "fishing", [1281830] = "fishing",
    [1281831] = "fishing", [1281833] = "fishing",
    [1224771] = "fishing",

    [2575]   = "mining",
    [2576]   = "mining",
    [3564]   = "mining",
    [10248]  = "mining",
    [29354]  = "mining",
    [32606]  = "mining",
    [49811]  = "mining",
    [49815]  = "mining",
    [50310]  = "mining",
    [74517]  = "mining",
    [102161] = "mining",
    [135120] = "mining",
    [158754] = "mining",
    [170599] = "mining",
    [184377] = "mining",
    [195122] = "mining",
    [265837] = "mining",
    [265838] = "mining",
    [265839] = "mining",
    [265841] = "mining",
    [265843] = "mining",
    [265845] = "mining",
    [265847] = "mining",
    [265849] = "mining",
    [265851] = "mining",
    [265853] = "mining",
    [274126] = "mining",
    [274127] = "mining",
    [274128] = "mining",
    [274129] = "mining",
    [309835] = "mining",
    [346758] = "mining",
    [366260] = "mining",
    [367115] = "mining",
    [381827] = "mining",
    [382705] = "mining",
    [382710] = "mining",
    [404022] = "mining",
    [438767] = "mining",
    [423341] = "mining",
    [450846] = "mining",
    [451103] = "mining",
    [451105] = "mining",
    [451106] = "mining",

    [1215464]  = "mining",
    [1243516]  = "mining",
    [1243517]  = "mining",
    [1243518]  = "mining",
    [1243519]  = "mining",
    [1243520]  = "mining",
    [1251313]  = "mining",
    [1251314]  = "mining",
    [1251315]  = "mining",
    [1251316]  = "mining",
    [1252075]  = "mining",
    [1254015]  = "mining",
    [1258339]  = "mining",
    [1258340]  = "mining",
    [1281748]  = "mining",
    [1281794]  = "mining",
    [1281795]  = "mining",
    [471013]   = "mining",
    [471028]   = "mining",

    [8613]    = "skinning",
    [8617]    = "skinning",
    [8618]    = "skinning",
    [10768]   = "skinning",
    [32678]   = "skinning",
    [50305]   = "skinning",
    [74523]   = "skinning",
    [102220]  = "skinning",
    [158756]  = "skinning",
    [195125]  = "skinning",
    [265856]  = "skinning",
    [309811]  = "skinning",
    [366259]  = "skinning",
    [438769]  = "skinning",

    [2366]   = "herbalism",
    [2368]   = "herbalism",
    [2369]   = "herbalism",
    [2371]   = "herbalism",
    [3570]   = "herbalism",
    [11993]  = "herbalism",
    [28695]  = "herbalism",
    [32605]  = "herbalism",
    [50300]  = "herbalism",
    [61413]  = "herbalism",
    [74519]  = "herbalism",
    [110413] = "herbalism",
    [158745] = "herbalism",
    [195114] = "herbalism",
    [265819] = "herbalism",
    [265821] = "herbalism",
    [265823] = "herbalism",
    [265825] = "herbalism",
    [265827] = "herbalism",
    [265829] = "herbalism",
    [265831] = "herbalism",
    [265834] = "herbalism",
    [265835] = "herbalism",
    [309780] = "herbalism",
    [366252] = "herbalism",
    [441327] = "herbalism",
    [451082] = "herbalism",
    [451083] = "herbalism",
    [451108] = "herbalism",
    [451109] = "herbalism",
    [451110] = "herbalism",
    [451111] = "herbalism",
    [471009] = "herbalism",

    [122934] = "herbalism",

    [1263670] = "herbalism",
    [1281796] = "herbalism",
    [1281797] = "herbalism",
    [1281799] = "herbalism",
    [1281800] = "herbalism",
    [1281801] = "herbalism",

    [1258284] = "herbalism",
    [1258286] = "herbalism",

    [1223244] = "herbalism",
    [1223248] = "herbalism",
    [1223249] = "herbalism",
    [1223250] = "herbalism",
    [1223251] = "herbalism",
    [1223252] = "herbalism",
    [1224738] = "herbalism",
    [1224740] = "herbalism",
    [1224741] = "herbalism",
    [1224742] = "herbalism",
    [1224743] = "herbalism",
    [1224744] = "herbalism",
    [1224745] = "herbalism",
    [1224746] = "herbalism",
    [1224747] = "herbalism",
    [1224748] = "herbalism",
    [1224750] = "herbalism",
    [1224753] = "herbalism",
    [1224754] = "herbalism",
    [1224755] = "herbalism",
    [1224756] = "herbalism",
    [1224757] = "herbalism",
    [1224758] = "herbalism",
    [1224759] = "herbalism",

    [1239682] = "lumber",

    [1213636] = "void",
    [1256964] = "void",
    [1256968] = "void",
    [1264881] = "void",
    [1264882] = "void",

    [1227681] = "void",
    [1227682] = "void",
    [1227685] = "void",
    [1239507] = "void",
    [1239519] = "void",
    [1239525] = "void",
    [1239541] = "void",
    [1239542] = "void",

    [1217605] = "void",
    [1217607] = "void",
    [1225789] = "void",
    [1261907] = "void",

    [1261906] = "void",
    [1261908] = "void",
    [1261932] = "void",
    [1261934] = "void",
    [1262004] = "void",
    [1262007] = "void",
    [1262168] = "void",
    [1262169] = "void",
    [1262198] = "void",
    [1262395] = "void",

    [1217611] = "void",
    [1217617] = "void",

    [1228265] = "void",
    [1228280] = "void",
    [1228293] = "void",
    [1228317] = "void",
    [1231101] = "void",
    [1231142] = "void",
    [1231150] = "void",

    [1227555] = "void",
    [1227556] = "void",
    [1227557] = "void",
    [1227559] = "void",
    [1238843] = "void",
    [1238865] = "void",
    [1238882] = "void",
    [1261387] = "void",
    [1261388] = "void",

    [1243409] = "void",
    [1243470] = "void",
    [1243473] = "void",

    [1257693] = "void",
    [1248151] = "void",
    [1248153] = "void",
    [1245839] = "void",
    [1259403] = "void",
    [1259824] = "void",

    [1264670] = "void",
    [1264678] = "void",
    [1264755] = "void",
    [1264687] = "void",

    [1222911] = "void",
    [1222914] = "void",
    [1222915] = "void",
    [1222921] = "void",
    [1222926] = "void",
    [1222927] = "void",
    [1255741] = "void",
    [1255742] = "void",
    [1271618] = "void",
    [1271644] = "void",
    [1271646] = "void",
    [1271650] = "void",
    [1271672] = "void",
    [1272113] = "void",
    [1277482] = "void",
    [1225312] = "void",

    [1240025] = "void",
    [1240027] = "void",
    [1228059] = "void",
    [1228069] = "void",
    [1228070] = "void",
    [1228144] = "void",
    [1240194] = "void",
    [1240215] = "void",
    [1240260] = "void",
    [1245693] = "void",

    [1227704] = "void",
    [1227710] = "void",
    [1227713] = "void",

    [1227688] = "void",
    [1227705] = "void",
    [1227757] = "void",
    [1227761] = "void",
    [1227763] = "void",
    [1227766] = "void",
    [1227767] = "void",
    [1227780] = "void",
    [1229334] = "void",
    [1229335] = "void",
    [1229379] = "void",
    [1233991] = "void",
    [1233993] = "void",
    [1234011] = "void",
    [1234012] = "void",
    [1235150] = "void",
    [1235152] = "void",

    [1229325] = "void",
    [1229326] = "void",
    [1229327] = "void",
    [1230666] = "void",
    [1249077] = "void",

    [1220609] = "void",
    [1220622] = "void",
    [1220766] = "void",
    [1239540] = "void",
    [1230214] = "void",

    [1227659] = "void",
    [1227663] = "void",
    [1227665] = "void",
    [1243053] = "void",
    [1243054] = "void",
    [1243055] = "void",
    [1243056] = "void",
    [1243057] = "void",
    [1244609] = "void",
    [1244610] = "void",
    [1252103] = "void",

    [1227420] = "void",
    [1251978] = "void",
    [1244547] = "void",
    [1244550] = "void",
    [1244553] = "void",

    [1228117] = "void",
    [1228147] = "void",
    [1228174] = "void",
    [1228201] = "void",
    [1243344] = "void",
    [1228203] = "void",

    [1240187] = "void",
    [1241345] = "void",
    [1240201] = "void",
    [1241532] = "void",
    [1241534] = "void",
    [1222232] = "void",
    [1224005] = "void",
    [1226269] = "void",
    [1226330] = "void",
    [1226367] = "void",
    [1226539] = "void",
    [1226768] = "void",
    [1245575] = "void",
    [1245578] = "void",
    [1246377] = "void",
    [1244222] = "void",

    [1227276] = "void",
    [1227277] = "void",
    [1227279] = "void",
    [1240197] = "void",
    [1241357] = "void",
    [1246539] = "void",

    [1223157] = "void",
    [1227299] = "void",
    [1227355] = "void",
    [1227359] = "void",
    [1227361] = "void",
    [1237205] = "void",
    [1239520] = "void",
    [1239526] = "void",
    [473215]  = "void",
    [473293]  = "void",
    [473294]  = "void",
    [473295]  = "void",

    [1241285] = "void",
    [1245412] = "void",
    [1245414] = "void",

    [1228072] = "void",
    [1241877] = "void",
    [1244537] = "void",

    [1232420] = "void",
    [1261838] = "void",

    [1215893] = "void",
    [1215896] = "void",
    [1215897] = "void",
    [1269629] = "void",
    [1269642] = "void",
    [1269647] = "void",
    [1284558] = "void",

    [1215999] = "void",
    [1216000] = "void",
    [1216002] = "void",
    [1216003] = "void",
    [1216004] = "void",
    [1221130] = "void",
    [1221131] = "void",

    [1221133] = "void",
    [394413]  = "void",

    [1227221] = "void",
    [1227224] = "void",
    [1227225] = "void",
    [1227233] = "void",

    [1228179] = "void",
    [1228181] = "void",
    [1228182] = "void",
    [1228184] = "void",
    [1228194] = "void",
    [1236689] = "void",
    [1236690] = "void",
    [1258585] = "void",
    [1258586] = "void",

    [1228248] = "void",
    [1228250] = "void",
    [1228263] = "void",
    [1243854] = "void",
    [1252102] = "void",
    [1252104] = "void",
    [1252105] = "void",
    [1252107] = "void",
    [1264806] = "void",
    [1264931] = "void",
    [1264941] = "void",
    [1264943] = "void",
    [1264951] = "void",
    [1282415] = "void",
    [1281524] = "void",

    [1222755] = "void",
    [1222756] = "void",
    [1222758] = "void",
    [1227247] = "void",

    [1221150] = "void",
    [1217610] = "void",

    [473662] = "void",

    [473728] = "void",

    [1254851] = "inferno",

    [30283]  = "shadow",
    [20707]  = "shadow",
    [6201]   = "shadow",
    [6202]   = "shadow",
    [5699]   = "shadow",
    [11729]  = "shadow",
    [11730]  = "shadow",
    [27230]  = "shadow",
    [47871]  = "shadow",
    [342601] = "shadow",

    [1120]   = "shadow",
    [8288]   = "shadow",
    [8289]   = "shadow",
    [11675]  = "shadow",
    [11676]  = "shadow",
    [27217]  = "shadow",
    [47855]  = "shadow",
    [198590] = "shadow",

    [452201] = "thunder",

    [391528] = "moon",

    [289666]  = "sacred",
    [375901]  = "shadow",
    [1262766] = "sacred",

    [198013]  = "chaos",
    [391058]  = "chaos",
    [1271144] = "chaos",
    [1287949] = "chaos",

    [212084]  = "chaos",
    [452497]  = "chaos",

    [339]    = "nature",
    [1062]   = "nature",
    [5195]   = "nature",
    [5196]   = "nature",
    [9852]   = "nature",
    [9853]   = "nature",
    [26989]  = "nature",
    [53308]  = "nature",
    [235963] = "nature",

    [7328]   = "paladin",

    [391054] = "paladin",

    [212056] = "paladin",

    [433568] = "paladin",

    [82326]  = "paladin",

    [2948]   = "inferno",
    [12873]  = "inferno",
    [383675] = "inferno",
    [2121]   = "inferno",
    [8422]   = "inferno",
    [8423]   = "inferno",
    [10215]  = "inferno",
    [10216]  = "inferno",
    [27086]  = "inferno",
    [42925]  = "inferno",
    [42926]  = "inferno",

    [153561] = "inferno",

    [148002] = "inferno",
    [203286] = "inferno",
    [450421] = "inferno",

    [353082] = "inferno",
    [353084] = "inferno",
    [363405] = "inferno",

    [118]    = "arcane",
    [28271]  = "arcane",
    [28272]  = "arcane",
    [61025]  = "arcane",
    [61305]  = "arcane",
    [61721]  = "arcane",
    [61780]  = "arcane",
    [126819] = "arcane",
    [161353] = "arcane",
    [161354] = "arcane",
    [161355] = "arcane",
    [161372] = "arcane",
    [277787] = "arcane",
    [277788] = "arcane",
    [277792] = "arcane",
    [277793] = "arcane",
    [391622] = "arcane",
    [391631] = "arcane",
    [460392] = "arcane",
    [460396] = "arcane",

    [361095] = "arcane",
    [383121] = "arcane",
    [413094] = "arcane",

    [82691]  = "frost",
    [91264]  = "frost",
    [113724] = "frost",
    [221701] = "frost",
    [321329] = "frost",
    [228596] = "frost",
    [235219] = "frost",
    [352278] = "frost",

    [31687]  = "arctic",

    [194509] = "sacred",
    [186263] = "shadow",
    [214621] = "sacred",
    [585]    = "sacred",
    [8129]   = "shadow",
    [335467] = "shadow",
    [228260] = "shadow",
    [205448] = "shadow",
    [186257] = "shadow",

    [120517] = "sacred",
    [120644] = "shadow",

    [212036] = "sacred",

    [391403] = "shadow",

    [450983] = "void",

    [117014] = "thunder",
    [344357] = "thunder",
    [305485] = "thunder",

    [316099] = "shadow",
    [1259790]= "shadow",

    [387016] = "shadow",
    [387018] = "shadow",
    [1257052] = "shadow",

    [170619] = "shadow",
    [235155] = "shadow",
    [1261149] = "shadow",
    [27243]  = "shadow",
    [689]    = "shadow",
    [234153] = "shadow",
    [321938] = "shadow",
    [126]    = "shadow",
    [6243]   = "shadow",

    [264178] = "shadow",
    [265187] = "shadow",
    [104316] = "shadow",

    [86040]  = "shadow",
    [105174] = "shadow",
    [196282] = "shadow",
    [206844] = "shadow",
    [270215] = "shadow",

    [116858] = "felfire",
    [17962]  = "felfire",
    [196447] = "felfire",
    [333]    = "felfire",
    [385899] = "felfire",
    [111771] = "felfire",

    [428522] = "felfire",
    [433885] = "felfire",
    [434635] = "felfire",
    [434636] = "felfire",

    [434506] = "felfire",

    [29722]  = "lava",
    [29975]  = "lava",
    [47837]  = "lava",
    [47838]  = "lava",
    [196396] = "lava",
    [152108] = "lava",
    [6353]   = "lava",

    [357211] = "lava",
    [382731] = "lava",
    [357210] = "lava",
    [370452] = "lava",
    [382266] = "lava",

    [359073] = "arcane",
    [387839] = "arcane",
    [382411] = "arcane",
    [368432] = "arcane",
    [362969] = "arcane",

    [367226] = "nature",
    [409895] = "nature",
    [355913] = "nature",
    [360995] = "sacred",
    [373861] = "bronze",

    [395152] = "bronze",
    [403631] = "bronze",
    [409311] = "bronze",
    [396286] = "bronze",
    [404977] = "bronze",
    [431443] = "bronze",

    [361178] = "bronze",
    [361227] = "bronze",

    [115175] = "mistweaver",
    [116670] = "mistweaver",
    [124682] = "mistweaver",
    [115151] = "mistweaver",
    [191837] = "mistweaver",
    [116694] = "mistweaver",
    [388615] = "mistweaver",
    [116680] = "mistweaver",
    [117952] = "thunder",
    [325209] = "mistweaver",
    [388477] = "mistweaver",

    [115310] = "mistweaver",
    [116849] = "mistweaver",
    [322118] = "mistweaver",
    [325197] = "mistweaver",
    [443028] = "mistweaver",
    [209584] = "mistweaver",

    [100780] = "physical",
    [100784] = "physical",
    [107428] = "physical",
    [101546] = "physical",
    [116705] = "physical",
    [113656] = "fists",
    [392983] = "physical",
    [398478] = "physical",

    [116841] = "mistweaver",
    [115294] = "mistweaver",
    [119611] = "mistweaver",
    [212051] = "mistweaver",
    [126892] = "mistweaver",

    [115178] = "mistweaver",

    [123986] = "mistweaver",

    [399491] = "mistweaver",

    [101546]  = "chiji",
    [107270]  = "chiji",
    [1217413] = "chiji",
    [433089]  = "chiji",

}

function SCB.Schools:Get(key)
    return self.data[key] or self.data["neutral"] or self.data["frost"]
end

function SCB.Schools:Exists(key)
    return self.data[key] ~= nil
end

function SCB.Schools:_firstAvailable()
    if SCB.Config and SCB.Config:Get("useThemeAssignments") then
        local assignments = SCB.Config:Get("themeAssignments") or {}
        local misc = assignments.misc

        if misc == "blizzard" then return "blizzard" end

        if misc and misc ~= "none" and self.data[misc] then return misc end
    end

    local default = SCB.Config and SCB.Config:Get("defaultSchool")
    if default and self.data[default] then return default end
    local priority = {"neutral", "frost", "fire", "arcane", "shadow", "nature", "mistweaver", "sacred", "physical"}
    for _, key in ipairs(priority) do
        if self.data[key] then return key end
    end
    return next(self.data)
end

function SCB.Schools:_applyThemeAssignment(schoolKey)
    if not schoolKey then return schoolKey end
    if SCB.Config and SCB.Config:Get("useThemeAssignments") then
        local assignments = SCB.Config:Get("themeAssignments") or {}

        local PARENT = {
            neutral  = "misc",
            lava     = "inferno",
            frost    = "arctic",
            arcane   = "arcaneum",
        }
        local lookupKey = PARENT[schoolKey] or schoolKey
        local mapped = assignments[schoolKey] or (lookupKey ~= schoolKey and assignments[lookupKey])

        if mapped == "none" then
            return schoolKey
        end

        if mapped == "blizzard" then
            return "blizzard"
        end
        if mapped and self.data[mapped] then
            return mapped
        end
    end
    return schoolKey
end

SCB.Schools.empowerTable = {
    [357208] = { frame="red",    fill=true  },
    [382266] = { frame="red",    fill=true  },
    [359073] = { frame="azur",   fill=true  },
    [387839] = { frame="azur",   fill=true  },
    [382411] = { frame="azur",   fill=true  },
    [355936] = { frame="green",  fill=true  },
    [382614] = { frame="green",  fill=true  },
    [367226] = { frame="green",  fill=true  },
    [409895] = { frame="green",  fill=true  },
    [396286] = { frame="bronze", fill=true  },
    [408092] = { frame="bronze", fill=true  },
}

SCB.Schools.evokerBronzeTable = {
    [361469] = { frame="red",  fill=false },
    [431443] = { frame="red",  fill=false },
    [395160] = { frame="red",  fill=false },
    [356995] = { frame="azur", fill=false },
}

SCB.Schools.pendingEmpowerFrame = nil
SCB.Schools.pendingEmpowerFill  = false

SCB.Schools.greenFireSpells = {
    [196396] = true,
    [29722]  = true,
    [29975]  = true,
    [47837]  = true,
    [47838]  = true,
    [348]    = true,
    [707]    = true,
    [1094]   = true,
    [2941]   = true,
    [11665]  = true,
    [11667]  = true,
    [11668]  = true,
    [25309]  = true,
    [47810]  = true,
    [47811]  = true,
    [348527] = true,
    [152108] = true,
    [6353]   = true,
    [196447] = true,
}

SCB.Schools._greenFireCache = nil
SCB.Schools._greenFireCacheTime = 0

function SCB.Schools:HasGreenFire()
    local now = GetTime()
    if self._greenFireCache ~= nil and (now - self._greenFireCacheTime) < 10 then
        return self._greenFireCache
    end

    local GREEN_FIRE_AURAS = { [101508]=true, [101511]=true, [138949]=true }
    local hasGF = false
    if C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID then
        for id in pairs(GREEN_FIRE_AURAS) do
            if C_UnitAuras.GetPlayerAuraBySpellID(id) ~= nil then
                hasGF = true ; break
            end
        end
    elseif UnitAura then

        local i = 1
        while true do
            local name, _, _, _, _, _, _, _, _, _, spellId = UnitAura("player", i, "HELPFUL")
            if not name then break end
            if spellId and GREEN_FIRE_AURAS[spellId] then hasGF = true ; break end
            i = i + 1
            if i > 40 then break end
        end
    end

    if not hasGF and IsSpellKnown then

        for _, id in ipairs({138200, 101508, 101511}) do
            if IsSpellKnown(id) then hasGF = true ; break end
        end
    end
    self._greenFireCache = hasGF
    self._greenFireCacheTime = now
    return hasGF
end

function SCB.Schools:_remapDetectedSchoolForPlayer(key)

    if key ~= "frost" and key ~= "arcane" then return key end
    if UnitClass then
        local _, classFile = UnitClass("player")
        if classFile == "MAGE" then
            if key == "frost" then
                return "arctic"
            end
            if key == "arcane" then
                return "arcaneum"
            end
        end
    end
    return key
end

function SCB.Schools:DetectFromSpell(spellID, isEmpower)

    if isEmpower and spellID and self.empowerTable[spellID] then
        local e = self.empowerTable[spellID]
        self.pendingEmpowerFrame = e.frame
        self.pendingEmpowerFill  = e.fill
        if SCB._debugMode then
            print(string.format("|cffFF9900[SCB Debug]|r DetectFromSpell spellID=%s → |cffFFAA00EMPOWER bronze/%s fill=%s|r",
                tostring(spellID), tostring(e.frame), tostring(e.fill)))
        end
        return "bronze"
    end

    if spellID and self.evokerBronzeTable[spellID] then
        local e = self.evokerBronzeTable[spellID]
        self.pendingEmpowerFrame = e.frame
        self.pendingEmpowerFill  = e.fill
        if SCB._debugMode then
            print(string.format("|cffFF9900[SCB Debug]|r DetectFromSpell spellID=%s → |cffAAFFAAevokerBronze/%s fill=%s|r",
                tostring(spellID), tostring(e.frame), tostring(e.fill)))
        end
        return "bronze"
    end

    self.pendingEmpowerFrame = nil
    self.pendingEmpowerFill  = false

    if SCB.Config and not SCB.Config:Get("useSchoolDetection") then
        return self:_firstAvailable()
    end

    if spellID and SCB.Config and SCB.Config:Get("useThemeAssignments")
       and OCBSpellOverridesDB and OCBSpellOverridesDB[spellID] then
        local forced = OCBSpellOverridesDB[spellID]
        if self.data[forced] then
            return forced
        end
    end

    if not spellID then return self:_firstAvailable() end

    local manual = self.spellTable[spellID]
    if manual then

        if manual == "lava" and self.greenFireSpells[spellID] and self:HasGreenFire() then
            return self:_applyThemeAssignment("felfire")
        end
        local mapped = self:_remapDetectedSchoolForPlayer(manual)
        if self.data[mapped] then return self:_applyThemeAssignment(mapped) end
    end

    if C_Spell and C_Spell.GetSpellSchools then
        local schools = C_Spell.GetSpellSchools(spellID)
        if schools then
            for _, bits in ipairs({64, 32, 16, 8, 4, 2, 1}) do
                for _, s in ipairs(schools) do
                    if s == bits then
                        local key = self.maskMap[bits]
                        if key and self.data[key] then
                            if key == "lava" and self.greenFireSpells[spellID] and self:HasGreenFire() then
                                return self:_applyThemeAssignment("felfire")
                            end
                            key = self:_remapDetectedSchoolForPlayer(key)
                            return self:_applyThemeAssignment(key)
                        end
                    end
                end
            end
        end
    end

    if C_Spell and C_Spell.GetSpellInfo then
        local info = C_Spell.GetSpellInfo(spellID)
        if info then
            local mask = info.schoolMask or info.spellSchool
            if mask and mask > 0 then
                for _, bits in ipairs({64, 32, 16, 8, 4, 2, 1}) do
                    if (mask % (bits * 2)) >= bits then
                        local key = self.maskMap[bits]
                        key = self:_remapDetectedSchoolForPlayer(key)
                        if key and self.data[key] then return self:_applyThemeAssignment(key) end
                    end
                end
            end
        end
    end

    local cached = SCB.Schools._schoolCache and SCB.Schools._schoolCache[spellID];
    if cached and cached > 0 then
        for _, bits in ipairs({64, 32, 16, 8, 4, 2, 1}) do
            if (cached % (bits * 2)) >= bits then
                local key = self.maskMap[bits]
                if key == "lava" and self.greenFireSpells[spellID] and self:HasGreenFire() then
                    return self:_applyThemeAssignment("felfire")
                end
                key = self:_remapDetectedSchoolForPlayer(key)
                if key and self.data[key] then return self:_applyThemeAssignment(key) end
            end
        end
    end

    return self:_firstAvailable()
end

SCB.Schools._schoolCache = SCB.Schools._schoolCache or {};

if not (C_Spell and C_Spell.GetSpellSchools) then
    local cacheFrame = CreateFrame("Frame");
    local myGUID;
    cacheFrame:RegisterEvent("PLAYER_LOGIN");
    cacheFrame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED");
    cacheFrame:SetScript("OnEvent", function(self, event, ...)
        if event == "PLAYER_LOGIN" then
            myGUID = UnitGUID and UnitGUID("player");
            return;
        end
        local _, sub, srcGUID, _, _, _, _, _, spellId, _, spellSchool = ...;

        if not spellId or not spellSchool then return; end
        if srcGUID ~= myGUID then return; end
        if SCB.Schools._schoolCache[spellId] then return; end
        if type(sub) ~= "string" or string.sub(sub, 1, 6) ~= "SPELL_" then return; end
        SCB.Schools._schoolCache[spellId] = spellSchool;
    end);
end
