if GetLocale() ~= "deDE" then return end
-- Main 1-14 Skyborne leveling guide
RXPGuides.RegisterGuide([[
#forever
#version 1
#name 1-9 Insel Zephras
#displayname 1-9 Himmelsgeborene << Alliance
#displayname 1-9 Himmelsgeborene << Horde
#group RestedXP Forever Dungeonführer (A) << Alliance
#group RestedXP Forever Dungeonführer (H) << Horde
#subgroup Dungeonführer 1-20 << Alliance
#subgroup Dungeonführer 1-22 << Horde
#defaultfor Skyborne
#next 9-13 Die Insel Zephras

step << Horde
    .enabledungeon RFC
    #include RestedXP Forever Route (H)\1-9 Die Insel Zephras V2
step << Alliance
    #include RestedXP Forever Guide (A)\1-9 Zephras Isle V2
]])

RXPGuides.RegisterGuide([[
#forever
#version 1
#name 9-13 Die Insel Zephras
#displayname 9-13 Himmelsgeborene << Alliance
#displayname 9-12 Himmelsgeborene << Horde
#group RestedXP Forever Dungeonführer (A) << Alliance
#group RestedXP Forever Dungeonführer (H) << Horde
#subgroup Dungeonführer 1-20 << Alliance
#subgroup Dungeonführer 1-22 << Horde
#defaultfor Skyborne
#next 13-15 Westfall << Alliance
#next 12-14 Silberwald << Horde !Hunter
#next 14-18 Das Brachland << Horde Hunter

step << Horde
    .enabledungeon RFC
    #include RestedXP Forever Route (H)\9-13 Die Insel Zephras V2
step << Alliance
    #include RestedXP Forever Guide (A)\9-13 Zephras Isle V2
]])

