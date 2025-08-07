-- Gadgetzan2Gilneas Data File (Final Version)
-- Auto-generated on: Thu, 07 Aug 2025 02:17:51 GMT

G2G_Data = G2G_Data or {}

G2G_Data.Nodes = {
    ['SW01'] = { name = 'Stormwind City', continentID = 0, x = 764, y = 248 },
    ['OG01'] = { name = 'Orgrimmar', continentID = 0, x = 3674, y = 527 },
    ['IF01'] = { name = 'Ironforge', continentID = 0, x = 1485, y = 1176 },
    ['UC01'] = { name = 'Undercity', continentID = 0, x = 160, y = 307 },
    ['SWPORTAL01'] = { name = 'Stormwind Portal Room', continentID = 0, x = 819, y = 1532 },
    ['OGPORTAL01'] = { name = 'Orgrimmar Portal Room', continentID = 0, x = 783, y = 792 },
    ['SHATT01'] = { name = 'Shattrath City', continentID = 0, x = 1946, y = 1673 },
    ['DALN01'] = { name = 'Dalaran (Northrend)', continentID = 0, x = 1460, y = 1240 },
    ['DALL01'] = { name = 'Dalaran (Broken Isles)', continentID = 0, x = 1291, y = 1047 },
    ['VSHRINE_A'] = { name = 'Shrine of Seven Stars', continentID = 0, x = 2300, y = 1979 },
    ['VSHRINE_H'] = { name = 'Shrine of Two Moons', continentID = 0, x = 2031, y = 1275 },
    ['ORIBOS01'] = { name = 'Oribos', continentID = 0, x = 822, y = 1567 },
    ['VALD01'] = { name = 'Valdrakken', continentID = 0, x = 2826, y = 1619 },
    ['BBAY01'] = { name = 'Booty Bay', continentID = 0, x = 1865, y = 360 },
    ['GADG01'] = { name = 'Gadgetzan', continentID = 0, x = 2123, y = 1965 },
    ['DORN01'] = { name = 'Dornogal', continentID = 0, x = 2631, y = 303 },
    ['COT01'] = { name = 'Caverns of Time', continentID = 0, x = 2361, y = 2103 },
    ['STORMSHIELD01'] = { name = 'Stormshield', continentID = 0, x = 3372, y = 1760 },
    ['GRIMFP_A01'] = { name = 'Grimrail Deopt Flight Path (Alliance)', continentID = 0, x = 1188, y = 2031 },
    ['RAT01'] = { name = 'Ratchet', continentID = 0, x = 396, y = 800 },
    ['ICC_FP01'] = { name = 'The Argent Vanguard (ICC)', continentID = 0, x = 265, y = 1183 },
    ['THORIUM01'] = { name = 'Thorium Point', continentID = 0, x = 745, y = 1610 },
    ['HYJAL01'] = { name = 'Nordrassil (Mount Hyjal)', continentID = 0, x = 1349, y = 518 },
    ['WYRMREST01'] = { name = 'Wyrmrest Temple', continentID = 0, x = 148, y = 2027 },
    ['MC01'] = { name = 'Molten Core', continentID = 0, x = 1673, y = 1717 },
    ['FL01'] = { name = 'Firelands', continentID = 0, x = 800, y = 1523 },
    ['DS01'] = { name = 'Dragon Soul', continentID = 0, x = 414, y = 1595 },
    ['STOCKADE01'] = { name = 'The Stockade', continentID = 0, x = 3461, y = 1712 },
    ['RFC01'] = { name = 'Ragefire Chasm', continentID = 0, x = 2169, y = 2085 },
    ['GRIMRAIL01'] = { name = 'Grimrail Depot', continentID = 0, x = 2716, y = 2098 },
    ['ICC01'] = { name = 'Icecrown Citadel', continentID = 0, x = 2284, y = 96 },
    ['GILNEAS01'] = { name = 'Gilneas City', continentID = 0, x = 2527, y = 372 },
    ['MENETHIL01'] = { name = 'Menethil Harbor', continentID = 0, x = 3552, y = 1894 },
    ['RUTHERAN01'] = { name = 'Rut\'theran Village', continentID = 0, x = 3418, y = 797 },
    ['LORDANEL01'] = { name = 'Lor\'danel', continentID = 0, x = 3812, y = 1372 },
    ['BORALUS01'] = { name = 'Boralus', continentID = 0, x = 2618, y = 81 },
    ['ULDUMPORTAL_A'] = { name = 'Ramkahen, Uldum (Portal)', continentID = 0, x = 3201, y = 996 },
    ['MAGE_IF01'] = { name = 'Ironforge (Mage Teleport)', continentID = 0, x = 898, y = 271 },
    ['MAGE_DA01'] = { name = 'Darnassus (Mage Teleport)', continentID = 0, x = 1107, y = 1623 },
}

G2G_Data.Adjacency = {
    ['GADG01'] = {
        { target = 'COT01', type = "Run/Mount", cost = 120 },
        { target = 'RAT01', type = "Run/Mount", cost = 240 },
        { target = 'COT01', type = "Run/Mount", cost = 120 },
        { target = 'MAGE_IF01', type = "Mage Teleport", cost = 10 },
        { target = 'MAGE_DA01', type = "Mage Teleport", cost = 10 },
    },
    ['DALL01'] = {
        { target = 'SWPORTAL01', type = "Static Portal", cost = 40 },
    },
    ['COT01'] = {
        { target = 'SWPORTAL01', type = "Static Portal", cost = 40 },
        { target = 'DALN01', type = "Static Portal", cost = 40 },
        { target = 'VSHRINE_A', type = "Static Portal", cost = 40 },
        { target = 'SWPORTAL01', type = "Static Portal", cost = 40 },
        { target = 'DALN01', type = "Static Portal", cost = 40 },
        { target = 'OGPORTAL01', type = "Static Portal", cost = 40 },
    },
    ['RAT01'] = {
        { target = 'BBAY01', type = "Boat", cost = 495 },
    },
    ['BBAY01'] = {
        { target = 'SWPORTAL01', type = "Flight Path", cost = 615 },
    },
    ['DALN01'] = {
        { target = 'SWPORTAL01', type = "Static Portal", cost = 40 },
        { target = 'ICC_FP01', type = "Flight Path", cost = 250 },
        { target = 'ICC_FP01', type = "Flight Path", cost = 250 },
        { target = 'SHATT01', type = "Static Portal", cost = 40 },
    },
    ['VSHRINE_A'] = {
        { target = 'SWPORTAL01', type = "Static Portal", cost = 40 },
    },
    ['SWPORTAL01'] = {
        { target = 'STORMSHIELD01', type = "Static Portal", cost = 35 },
        { target = 'STORMSHIELD01', type = "Static Portal", cost = 35 },
        { target = 'THORIUM01', type = "Flight Path", cost = 315 },
        { target = 'STOCKADE01', type = "Run/Mount", cost = 40 },
        { target = 'HYJAL01', type = "Static Portal", cost = 40 },
        { target = 'WYRMREST01', type = "Static Portal", cost = 40 },
        { target = 'THORIUM01', type = "Flight Path", cost = 315 },
        { target = 'HYJAL01', type = "Static Portal", cost = 40 },
        { target = 'WYRMREST01', type = "Static Portal", cost = 40 },
        { target = 'STOCKADE01', type = "Run/Mount", cost = 40 },
        { target = 'SW01', type = "Run/Mount", cost = 90 },
        { target = 'BORALUS01', type = "Static Portal", cost = 40 },
        { target = 'ULDUMPORTAL_A', type = "Static Portal", cost = 40 },
        { target = 'SW01', type = "Run/Mount", cost = 90 },
    },
    ['STORMSHIELD01'] = {
        { target = 'GRIMFP_A01', type = "Flight Path", cost = 160 },
        { target = 'GRIMFP_A01', type = "Flight Path", cost = 160 },
    },
    ['GRIMFP_A01'] = {
        { target = 'GRIMRAIL01', type = "Run/Mount", cost = 40 },
        { target = 'GRIMRAIL01', type = "Run/Mount", cost = 40 },
        { target = 'GRIMRAIL01', type = "Run/Mount", cost = 40 },
    },
    ['THORIUM01'] = {
        { target = 'MC01', type = "Run/Mount", cost = 90 },
        { target = 'MC01', type = "Run/Mount", cost = 90 },
    },
    ['ICC_FP01'] = {
        { target = 'ICC01', type = "Run/Mount", cost = 45 },
        { target = 'ICC01', type = "Run/Mount", cost = 45 },
        { target = 'DALN01', type = "Flight Path", cost = 250 },
    },
    ['HYJAL01'] = {
        { target = 'FL01', type = "Run/Mount", cost = 60 },
        { target = 'FL01', type = "Run/Mount", cost = 60 },
    },
    ['WYRMREST01'] = {
        { target = 'DS01', type = "Run/Mount", cost = 30 },
        { target = 'DS01', type = "Run/Mount", cost = 30 },
    },
    ['OGPORTAL01'] = {
        { target = 'RFC01', type = "Run/Mount", cost = 50 },
    },
    ['SW01'] = {
        { target = 'SWPORTAL01', type = "Run/Mount", cost = 90 },
        { target = 'IF01', type = "Flight Path", cost = 135 },
    },
    ['ICC01'] = {
        { target = 'ICC_FP01', type = "Run/Mount", cost = 45 },
    },
    ['DORN01'] = {
        { target = 'SWPORTAL01', type = "Static Portal", cost = 40 },
    },
    ['MAGE_IF01'] = {
        { target = 'IF01', type = "Run/Mount", cost = 30 },
    },
    ['MAGE_DA01'] = {
        { target = 'RUTHERAN01', type = "Run/Mount", cost = 60 },
    },
    ['IF01'] = {
        { target = 'MENETHIL01', type = "Flight Path", cost = 195 },
    },
    ['MENETHIL01'] = {
        { target = 'RUTHERAN01', type = "Boat", cost = 435 },
        { target = 'RUTHERAN01', type = "Boat", cost = 435 },
    },
    ['RUTHERAN01'] = {
        { target = 'LORDANEL01', type = "Flight Path", cost = 130 },
    },
    ['LORDANEL01'] = {
        { target = 'GILNEAS01', type = "Flight Path", cost = 315 },
    },
    ['BORALUS01'] = {
        { target = 'IF01', type = "Static Portal", cost = 40 },
    },
    ['ULDUMPORTAL_A'] = {
        { target = 'GADG01', type = "Flight Path", cost = 255 },
    },
}
