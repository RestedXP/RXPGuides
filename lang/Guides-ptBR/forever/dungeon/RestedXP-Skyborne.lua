if GetLocale() ~= "ptBR" then return end
-- Main 1-14 Skyborne leveling guide
RXPGuides.RegisterGuide([[
#forever
#version 1
#name 1-9 Zephras Isle
#displayname 1-9 Skyborne << Alliance
#displayname 1-9 Skyborne << Horde
#group Guia de Masmorras do RestedXP Forever (A) << Alliance
#group Guia de Masmorras do RestedXP Forever (H) << Horde
#subgroup Guia de Masmorra 1-20 << Alliance
#subgroup Guia de Masmorra 1-22 << Horde
#defaultfor Skyborne
#next 9-13 Zephras Isle

step << Horde
    .enabledungeon RFC
    #include Guia RestedXP Forever (H)\1-9 Zephras Isle V2
step << Alliance
    #include Guia RestedXP Forever (A)\1-9 Zephras Isle V2
]])

RXPGuides.RegisterGuide([[
#forever
#version 1
#name 9-13 Zephras Isle
#displayname 9-13 Skyborne << Alliance
#displayname 9-12 Skyborne << Horde
#group Guia de Masmorras do RestedXP Forever (A) << Alliance
#group Guia de Masmorras do RestedXP Forever (H) << Horde
#subgroup Guia de Masmorra 1-20 << Alliance
#subgroup Guia de Masmorra 1-22 << Horde
#defaultfor Skyborne
#next 13-15 Cerro Oeste << Alliance
#next 12-14 Floresta de Pinhaprata << Horde !Hunter
#next 12-16 Terras Devastadas << Horde Hunter

step << Horde
    .enabledungeon RFC
    #include Guia RestedXP Forever (H)\Nível 9-13 Zephras Isle V2
step << Alliance
    #include Guia RestedXP Forever (A)\Nível 9-13 Zephras Isle V2
]])

