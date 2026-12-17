if GetLocale() ~= "esES" and GetLocale() ~= "esMX" then return end
RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group RestedXP Guías de Contenido de Nivel Máximo
#subgroup Guía del conjunto Cuoroferal << Druid
#subgroup Guía del conjunto Maestro de bestias << Hunter
#subgroup Guía del conjunto Atavío de hechicero << Mage
#subgroup Guía del conjunto Forjaalma << Paladin
#subgroup Guía del conjunto Mantoscuro << Rogue
#subgroup Guía del conjunto Los Cinco Truenos << Shaman
#subgroup Guía del conjunto Brumamorta << Warlock
#subgroup Guía del conjunto Heroísmo << Warrior
#subgroup Guía del conjunto Virtuoso << Priest
#name Parte 1: Brazales
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 2: Cinturón y Guantes


step
    >>Obtén los |T132608:0|t[|cRXP_LOOT_Brazales Corazón Salvaje|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Druid
    >>Obtén las |T132616:0|t[|cRXP_LOOT_Ataduras de acechabestias|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r y |cFFfa9602Cumbre de Roca Negra|r << Hunter
    >>Obtén las |T133365:0|t[|cRXP_LOOT_Ataduras de magister|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Mage
    >>Obtén los |T132613:0|t[|cRXP_LOOT_Brazales Forjaluz|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Paladin
    >>Obtén los |T132520:0|t[|cRXP_LOOT_Brazales de devoto|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Priest
    >>Obtén los |T132606:0|t[|cRXP_LOOT_Brazales arte sombrío|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Scholomance|r << Rogue
    >>Obtén las |T132601:0|t[|cRXP_LOOT_Ataduras de elementos|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Shaman
    >>Obtén los |T132612:0|t[|cRXP_LOOT_Brazales calígine|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Warlock
    >>Obtén los |T132617:0|t[|cRXP_LOOT_Brazales de valor|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Warrior
    >>|cRXP_WARN_Alternativamente cómpralos en Auction House|r << !sod
    >>|cRXP_WARN_Como alternativa, cómpralos en la Casa de Subastas o a |cRXP_FRIENDLY_Pix Xizzix|r en Bahía del Botín a cambio de|r |T133799:0|t[|cRXP_FRIENDLY_Real de Minahonda deslustrado|r] << sod
    .collect 16714,1,84147,1 << Alliance Druid --Wildheart Bracers (x1)
    .collect 16681,1,84148,1 << Alliance Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,84149,1 << Alliance Mage --Magister's Bindings (x1)
    .collect 16722,1,84150,1 << Alliance Paladin --Lightforge Bracers (x1)
    .collect 16697,1,84151,1 << Alliance Priest --Devout Bracers (x1)
    .collect 16710,1,84152,1 << Alliance Rogue --Shadowcraft Bracers (x1)
    .collect 16703,1,84153,1 << Alliance Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,84154,1 << Alliance Warrior --Bracers of Valor (x1)
    .collect 16671,1,97447,1 << Alliance Shaman --Bindings of Elements (x1)
    .collect 16714,1,84155,1 << Horde Druid --Wildheart Bracers (x1)
    .collect 16681,1,84156,1 << Horde Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,84157,1 << Horde Mage --Magister's Bindings (x1)
    .collect 16697,1,84158,1 << Horde Priest --Devout Bracers (x1)
    .collect 16710,1,84159,1 << Horde Rogue --Shadowcraft Bracers (x1)
    .collect 16671,1,84160,1 << Horde Shaman --Bindings of Elements (x1)
    .collect 16703,1,84161,1 << Horde Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,84162,1 << Horde Warrior --Bracers of Valor (x1)
    .collect 16722,1,97411,1 << Horde Paladin --Lightforge Bracers (x1)
    .equip 9,16714 << Druid
    .equip 9,16681 << Hunter
    .equip 9,16683 << Mage
    .equip 9,16722 << Paladin
    .equip 9,16697 << Priest
    .equip 9,16710 << Rogue
    .equip 9,16703 << Warlock
    .equip 9,16735 << Warrior
    .equip 9,16671 << Shaman
step << Alliance
    #completewith next
    .zone Ironforge >>Viaja a |cFFfa9602Forjaz|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    .accept 84147 >>Acepta la misión Una propuesta seria << Druid
    .accept 84148 >>Acepta la misión Una propuesta seria << Hunter
    .accept 84149 >>Acepta la misión Una propuesta seria << Mage
    .accept 84150 >>Acepta la misión Una propuesta seria << Paladin
    .accept 84151 >>Acepta la misión Una propuesta seria << Priest
    .accept 84152 >>Acepta la misión Una propuesta seria << Rogue
    .accept 84153 >>Acepta la misión Una propuesta seria << Warlock
    .accept 84154 >>Acepta la misión Una propuesta seria << Warrior
    .accept 97447 >>Acepta la misión Una propuesta seria << Shaman
    .target Deliana
step << Alliance
    #completewith next
    .zone Winterspring >>Viaja a |cFFfa9602Cuna del Invierno|r
step << Alliance
    #loop
    .goto 1452/1,-3905.01,7857.89,0--c:Winterspring,50.54,14.27
    .goto 1452/1,-3905.01,7857.89,50,0--c:Winterspring,50.54,14.27
    .goto 1452/1,-3761.59,7958.23,50,0--c:Winterspring,48.52,12.15
    .goto 1452/1,-3846.79,8114.91,50,0--c:Winterspring,49.72,8.84
    .goto 1452/1,-3763.01,8159.87,50,0--c:Winterspring,48.54,7.89
    .goto 1452/1,-3843.24,8200.58,50,0--c:Winterspring,49.67,7.03
    .goto 1452/1,-4004.41,8092.66,50,0--c:Winterspring,51.94,9.31
    .goto 1452/1,-3983.11,7996.57,50,0--c:Winterspring,51.64,11.34
    >>Mata a todos los tipos de |cRXP_ENEMY_Osos Dentoesquirla|r y |cRXP_ENEMY_Sables de hielo|r. Despójalos para obtener sus |cRXP_LOOT_Muestras de sangre de Cuna del Invierno|r
    .complete 84147,1 << Druid --Winterspring Blood Sample (x15)
    .complete 84148,1 << Hunter --Winterspring Blood Sample (x15)
    .complete 84149,1 << Mage --Winterspring Blood Sample (x15)
    .complete 84150,1 << Paladin --Winterspring Blood Sample (x15)
    .complete 84151,1 << Priest --Winterspring Blood Sample (x15)
    .complete 84152,1 << Rogue --Winterspring Blood Sample (x15)
    .complete 84153,1 << Warlock --Winterspring Blood Sample (x15)
    .complete 84154,1 << Warrior --Winterspring Blood Sample (x15)
    .complete 97447,1 << Shaman --Winterspring Blood Sample (x15)
    .mob Frostsaber Cub
    .mob Frostsaber
    .mob Frostsaber Stalker
    .mob Frostsaber Huntress
    .mob Frostsaber Pride Watcher
    .mob Shardtooth Mauler
    .mob Elder Shardtooth
    .mob Rabid Shardtooth
    .mob Shardtooth Bear
step << Alliance
    #completewith next
    .zone Ironforge >>Viaja a |cFFfa9602Forjaz|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132608:0|t[|cRXP_LOOT_Brazales Corazón Salvaje|r] |cRXP_WARN_para entregar esta misión|r << Druid
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132616:0|t[|cRXP_LOOT_Ataduras de acechabestias|r] |cRXP_WARN_para entregar esta misión|r << Hunter
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T133365:0|t[|cRXP_LOOT_Ataduras de magister|r] |cRXP_WARN_para entregar esta misión|r << Mage
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132613:0|t[|cRXP_LOOT_Brazales Forjaluz|r] |cRXP_WARN_para entregar esta misión|r << Paladin
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132520:0|t[|cRXP_LOOT_Brazales de devoto|r] |cRXP_WARN_para entregar esta misión|r << Priest
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132606:0|t[|cRXP_LOOT_Brazales arte sombrío|r] |cRXP_WARN_para entregar esta misión|r << Rogue
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132612:0|t[|cRXP_LOOT_Brazales calígine|r] |cRXP_WARN_para entregar esta misión|r << Warlock
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132617:0|t[|cRXP_LOOT_Brazales de valor|r] |cRXP_WARN_para entregar esta misión|r << Warrior
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132601:0|t[|cRXP_LOOT_Ataduras de elementos|r] |cRXP_WARN_para entregar esta misión|r << Shaman
    .collect 16714,1,84147,1 << Druid --Wildheart Bracers (x1)
    .collect 16681,1,84148,1 << Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,84149,1 << Mage --Magister's Bindings (x1)
    .collect 16722,1,84150,1 << Paladin --Lightforge Bracers (x1)
    .collect 16697,1,84151,1 << Priest --Devout Bracers (x1)
    .collect 16710,1,84152,1 << Rogue --Shadowcraft Bracers (x1)
    .collect 16703,1,84153,1 << Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,84154,1 << Warrior --Bracers of Valor (x1)
    .collect 16671,1,97447,1 << Shaman --Bindings of Elements (x1)
    .turnin 84147 >>Entrega la misión Una propuesta seria << Druid
    .turnin 84148 >>Entrega la misión Una propuesta seria << Hunter
    .turnin 84149 >>Entrega la misión Una propuesta seria << Mage
    .turnin 84150 >>Entrega la misión Una propuesta seria << Paladin
    .turnin 84151 >>Entrega la misión Una propuesta seria << Priest
    .turnin 84152 >>Entrega la misión Una propuesta seria << Rogue
    .turnin 84153 >>Entrega la misión Una propuesta seria << Warlock
    .turnin 84154 >>Entrega la misión Una propuesta seria << Warrior
    .turnin 97447 >>Entrega la misión Una propuesta seria << Shaman
    .accept 8922 >>Acepta la misión Un artefacto sobrenatural
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Viaja a |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    .accept 84155 >>Acepta la misión Una propuesta seria << Druid
    .accept 84156 >>Acepta la misión Una propuesta seria << Hunter
    .accept 84157 >>Acepta la misión Una propuesta seria << Mage
    .accept 84158 >>Acepta la misión Una propuesta seria << Priest
    .accept 84159 >>Acepta la misión Una propuesta seria << Rogue
    .accept 84160 >>Acepta la misión Una propuesta seria << Shaman
    .accept 84161 >>Acepta la misión Una propuesta seria << Warlock
    .accept 84162 >>Acepta la misión Una propuesta seria << Warrior
    .accept 97411 >>Acepta la misión Una propuesta seria << Paladin
    .target Mokvar
step << Horde
    #completewith next
    .zone Silithus >>Viaja a |cFFfa9602Silithus|r
step << Horde
    #loop
    .goto 1451/1,279.60,-6921.65,0--c:Silithus,64.82,41.47
    .goto 1451/1,503.93,-6448.47,0--c:Silithus,58.38,21.10
    .goto 1451/1,1376.16,-6777.63,0--c:Silithus,33.34,35.27
    .goto 1451/1,1260.86,-7415.50,0--c:Silithus,36.65,62.73
    .goto 1451/1,1544.05,-7763.94,0--c:Silithus,28.52,77.73
    .goto 1451/1,956.07,-7821.31,0--c:Silithus,45.40,80.20
    .goto 1451/1,489.30,-7398.31,0--c:Silithus,58.80,61.99
    .goto 1451/1,279.60,-6921.65,90,0--c:Silithus,64.82,41.47
    .goto 1451/1,503.93,-6448.47,90,0--c:Silithus,58.38,21.10
    .goto 1451/1,1376.16,-6777.63,90,0--c:Silithus,33.34,35.27
    .goto 1451/1,1260.86,-7415.50,90,0--c:Silithus,36.65,62.73
    .goto 1451/1,1544.05,-7763.94,90,0--c:Silithus,28.52,77.73
    .goto 1451/1,956.07,-7821.31,90,0--c:Silithus,45.40,80.20
    .goto 1451/1,489.30,-7398.31,90,0--c:Silithus,58.80,61.99
    >>Mata a cualquier tipo de |cRXP_ENEMY_Araña|r y |cRXP_ENEMY_Escórpido|r. Despójalos para obtener sus |cRXP_LOOT_Muestras de veneno de Silithus|r
    .complete 84155,1 << Druid --Silithus Venom Sample (x15)
    .complete 84156,1 << Hunter --Silithus Venom Sample (x15)
    .complete 84157,1 << Mage --Silithus Venom Sample (x15)
    .complete 84158,1 << Priest --Silithus Venom Sample (x15)
    .complete 84159,1 << Rogue --Silithus Venom Sample (x15)
    .complete 84160,1 << Shaman --Silithus Venom Sample (x15)
    .complete 84161,1 << Warlock --Silithus Venom Sample (x15)
    .complete 84162,1 << Warrior --Silithus Venom Sample (x15)
    .complete 97411,1 << Paladin --Silithus Venom Sample (x15)
    .mob Sand Skitterer
    .mob Stonelash Pincer
    .mob Stonelash Scorpid
    .mob Stonelash Flayer
    .mob Rock Stalker
step << Horde
    #completewith next
    .zone Orgrimmar >>Viaja a |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132608:0|t[|cRXP_LOOT_Brazales Corazón Salvaje|r] |cRXP_WARN_para entregar esta misión|r << Druid
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132616:0|t[|cRXP_LOOT_Ataduras de acechabestias|r] |cRXP_WARN_para entregar esta misión|r << Hunter
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T133365:0|t[|cRXP_LOOT_Ataduras de magister|r] |cRXP_WARN_para entregar esta misión|r << Mage
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132520:0|t[|cRXP_LOOT_Brazales de devoto|r] |cRXP_WARN_para entregar esta misión|r << Priest
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132606:0|t[|cRXP_LOOT_Brazales arte sombrío|r] |cRXP_WARN_para entregar esta misión|r << Rogue
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132601:0|t[|cRXP_LOOT_Ataduras de elementos|r] |cRXP_WARN_para entregar esta misión|r << Shaman
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132612:0|t[|cRXP_LOOT_Brazales calígine|r] |cRXP_WARN_para entregar esta misión|r << Warlock
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132617:0|t[|cRXP_LOOT_Brazales de valor|r] |cRXP_WARN_para entregar esta misión|r << Warrior
    >>|cRXP_WARN_Necesitarás 20 de oro y|r |T132613:0|t[|cRXP_LOOT_Brazales Forjaluz|r] |cRXP_WARN_para entregar esta misión|r << Paladin
    .collect 16714,1,84155,1 << Druid --Wildheart Bracers (x1)
    .collect 16681,1,84156,1 << Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,84157,1 << Mage --Magister's Bindings (x1)
    .collect 16697,1,84158,1 << Priest --Devout Bracers (x1)
    .collect 16710,1,84159,1 << Rogue --Shadowcraft Bracers (x1)
    .collect 16671,1,84160,1 << Shaman --Bindings of Elements (x1)
    .collect 16703,1,84161,1 << Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,84162,1 << Warrior --Bracers of Valor (x1)
    .collect 16722,1,97411,1 << Paladin --Lightforge Bracers (x1)
    .turnin 84155 >>Entrega la misión Una propuesta seria << Druid
    .turnin 84156 >>Entrega la misión Una propuesta seria << Hunter
    .turnin 84157 >>Entrega la misión Una propuesta seria << Mage
    .turnin 84158 >>Entrega la misión Una propuesta seria << Priest
    .turnin 84159 >>Entrega la misión Una propuesta seria << Rogue
    .turnin 84160 >>Entrega la misión Una propuesta seria << Shaman
    .turnin 84161 >>Entrega la misión Una propuesta seria << Warlock
    .turnin 84162 >>Entrega la misión Una propuesta seria << Warrior
    .turnin 97411 >>Entrega la misión Una propuesta seria << Paladin
    .accept 8923 >>Acepta la misión Un artefacto sobrenatural
    .target Mokvar

    ]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group RestedXP Guías de Contenido de Nivel Máximo
#subgroup Guía del conjunto Cuoroferal << Druid
#subgroup Guía del conjunto Maestro de bestias << Hunter
#subgroup Guía del conjunto Atavío de hechicero << Mage
#subgroup Guía del conjunto Forjaalma << Paladin
#subgroup Guía del conjunto Mantoscuro << Rogue
#subgroup Guía del conjunto Los Cinco Truenos << Shaman
#subgroup Guía del conjunto Brumamorta << Warlock
#subgroup Guía del conjunto Heroísmo << Warrior
#subgroup Guía del conjunto Virtuoso << Priest
#name Parte 2: Cinturón y Guantes
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 3: Pantalones, Hombreras y Botas


step
    #optional
    +|cRXP_WARN_Debes completar la Parte 1: Brazales antes de empezar esta parte de la guía|r
    .isQuestAvailable 84147 << Alliance Druid
    .isQuestAvailable 84148 << Alliance Hunter
    .isQuestAvailable 84149 << Alliance Mage
    .isQuestAvailable 84150 << Alliance Paladin
    .isQuestAvailable 84151 << Alliance Priest
    .isQuestAvailable 84152 << Alliance Rogue
    .isQuestAvailable 84153 << Alliance Warlock
    .isQuestAvailable 84154 << Alliance Warrior
    .isQuestAvailable 97447 << Alliance Shaman
    .isQuestAvailable 84155 << Horde Druid
    .isQuestAvailable 84156 << Horde Hunter
    .isQuestAvailable 84157 << Horde Mage
    .isQuestAvailable 84158 << Horde Priest
    .isQuestAvailable 84159 << Horde Rogue
    .isQuestAvailable 84160 << Horde Shaman
    .isQuestAvailable 84161 << Horde Warlock
    .isQuestAvailable 84162 << Horde Warrior
    .isQuestAvailable 97411 << Horde Paladin
step
    >>Obtén el |T132504:0|t[|cRXP_LOOT_Cinturón Corazón Salvaje|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Scholomance|r y |cFFfa9602Cumbre de Roca Negra|r << Druid
    >>Obtén el |T132517:0|t[|cRXP_LOOT_Cinturón de acechabestias|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Hunter
    >>Obtén el |T132497:0|t[|cRXP_LOOT_Cinturón de magister|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r y |cFFfa9602Cumbre de Roca Negra|r << Mage
    >>Obtén el |T132500:0|t[|cRXP_LOOT_Cinturón Forjaluz|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Paladin
    >>Obtén el |T132499:0|t[|cRXP_LOOT_Cinturón de devoto|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Priest
    >>Obtén el |T132492:0|t[|cRXP_LOOT_Cinturón arte sombrío|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Rogue
    >>Obtén el |T132505:0|t[|cRXP_LOOT_Cordón de elementos|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Shaman
    >>Obtén el |T132501:0|t[|cRXP_LOOT_Cinturón calígine|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Warlock
    >>Obtén el |T132523:0|t[|cRXP_LOOT_Cinturón de valor|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r y |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Alternativamente cómpralos en Auction House|r << !sod
    >>|cRXP_WARN_Como alternativa, cómpralos en la Casa de Subastas o a |cRXP_FRIENDLY_Pix Xizzix|r en Bahía del Botín a cambio de|r |T133799:0|t[|cRXP_FRIENDLY_Real de Minahonda deslustrado|r] << sod
    .collect 16716,1,84163,1 << Alliance Druid --Wildheart Belt (x1)
    .collect 16680,1,84164,1 << Alliance Hunter --Beaststalker's Belt (x1)
    .collect 16685,1,84165,1 << Alliance Mage --Magister's Belt (x1)
    .collect 16723,1,84166,1 << Alliance Paladin --Lightforge Belt (x1)
    .collect 16696,1,84167,1 << Alliance Priest --Devout Belt (x1)
    .collect 16713,1,84168,1 << Alliance Rogue --Shadowcraft Belt (x1)
    .collect 16702,1,84169,1 << Alliance Warlock --Dreadmist Belt (x1)
    .collect 16736,1,84170,1 << Alliance Warrior --Belt of Valor (x1)
    .collect 16673,1,97448,1 << Alliance Shaman --Cord of Elements (x1)
    .collect 16716,1,84171,1 << Horde Druid --Wildheart Belt (x1)
    .collect 16680,1,84172,1 << Horde Hunter --Beaststalker's Belt (x1)
    .collect 16685,1,84173,1 << Horde Mage --Magister's Belt (x1)
    .collect 16696,1,84174,1 << Horde Priest --Devout Belt (x1)
    .collect 16713,1,84175,1 << Horde Rogue --Shadowcraft Belt (x1)
    .collect 16673,1,84176,1 << Horde Shaman --Cord of Elements (x1)
    .collect 16702,1,84177,1 << Horde Warlock --Dreadmist Belt (x1)
    .collect 16736,1,84178,1 << Horde Warrior --Belt of Valor (x1)
    .collect 16723,1,97412,1 << Horde Paladin --Lightforge Belt (x1)
    .equip 6,16716 << Druid
    .equip 6,16680 << Hunter
    .equip 6,16685 << Mage
    .equip 6,16723 << Paladin
    .equip 6,16696 << Priest
    .equip 6,16713 << Rogue
    .equip 6,16702 << Warlock
    .equip 6,16736 << Warrior
    .equip 6,16673 << Shaman
step
    >>Obtén los |T132951:0|t[|cRXP_LOOT_Guantes Corazón Salvaje|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Druid
    >>Obtén los |T132944:0|t[|cRXP_LOOT_Guantes de acechabestias|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Hunter
    >>Obtén los |T132951:0|t[|cRXP_LOOT_Guantes de magister|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Scholomance|r << Mage
    >>Obtén los |T132953:0|t[|cRXP_LOOT_Guanteletes Forjaluz|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Paladin
    >>Obtén los |T132948:0|t[|cRXP_LOOT_Guantes de devoto|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Priest
    >>Obtén los |T132958:0|t[|cRXP_LOOT_Guantes arte sombrío|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra|r << Rogue
    >>Obtén los |T132945:0|t[|cRXP_LOOT_Guanteletes de elementos|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Cumbre de Roca Negra Superior|r << Shaman
    >>Obtén los |T132966:0|t[|cRXP_LOOT_Brazaletes calígine|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Scholomance|r << Warlock
    >>Obtén los |T132960:0|t[|cRXP_LOOT_Guanteletes de valor|r]. Este objeto se liga al equipar y cae como botín en |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Alternativamente cómpralos en Auction House|r << !sod
    >>|cRXP_WARN_Como alternativa, cómpralos en la Casa de Subastas o a |cRXP_FRIENDLY_Pix Xizzix|r en Bahía del Botín a cambio de|r |T133799:0|t[|cRXP_FRIENDLY_Real de Minahonda deslustrado|r] << sod
    .collect 16717,1,84163,1 << Alliance Druid --Wildheart Gloves (x1)
    .collect 16676,1,84164,1 << Alliance Hunter --Beaststalker's Gloves (x1)
    .collect 16684,1,84165,1 << Alliance Mage --Magister's Gloves (x1)
    .collect 16724,1,84166,1 << Alliance Paladin --Lightforge Gauntlets (x1)
    .collect 16692,1,84167,1 << Alliance Priest --Devout Gloves (x1)
    .collect 16712,1,84168,1 << Alliance Rogue --Shadowcraft Gloves (x1)
    .collect 16705,1,84169,1 << Alliance Warlock --Dreadmist Wraps (x1)
    .collect 16737,1,84170,1 << Alliance Warrior --Gauntlets of Valor (x1)
    .collect 16672,1,97448,1 << Alliance Shaman --Gauntlets of Elements (x1)
    .collect 16717,1,84171,1 << Horde Druid --Wildheart Gloves (x1)
    .collect 16676,1,84172,1 << Horde Hunter --Beaststalker's Gloves (x1)
    .collect 16684,1,84173,1 << Horde Mage --Magister's Gloves (x1)
    .collect 16692,1,84174,1 << Horde Priest --Devout Gloves (x1)
    .collect 16712,1,84175,1 << Horde Rogue --Shadowcraft Gloves (x1)
    .collect 16672,1,84176,1 << Horde Shaman --Gauntlets of Elements (x1)
    .collect 16705,1,84177,1 << Horde Warlock --Dreadmist Wraps (x1)
    .collect 16737,1,84178,1 << Horde Warrior --Gauntlets of Valor (x1)
    .collect 16724,1,97412,1 << Horde Paladin --Lightforge Gauntlets (x1)
    .equip 10,16717 << Druid
    .equip 10,16676 << Hunter
    .equip 10,16684 << Mage
    .equip 10,16724 << Paladin
    .equip 10,16692 << Priest
    .equip 10,16712 << Rogue
    .equip 10,16705 << Warlock
    .equip 10,16737 << Warrior
    .equip 10,16672 << Shaman
step
    >>|cRXP_BUY_Reúne los siguientes objeto|r:
    >>|T133001:0|t[Conversores de arcanita delicados] |cRXP_WARN_los fabrican los ingenieros|r
    >>|T132864:0|t[|cRXP_FRIENDLY_Esencias eternas superiores|r] |cRXP_WARN_las obtienen los encantadores|r
    >>|T134848:0|t[Aceite de escama pétrea] |cRXP_WARN_lo fabrican los alquimistas|r
    >>|T132621:0|t[Combustible de cohete goblin] |cRXP_WARN_lo fabrican los ingenieros|r
    >>|cRXP_WARN_Cómpralos en la Casa de Subastas si es posible|r
    .collect 16006,1,8921,1 --Delicate Arcanite Converter (x1)
    .collect 16203,4,8921,1 --Greater Eternal Essence (x4)
    .collect 13423,10,8921,1 --Stonescale Oil (x10)
    .collect 9061,6,8924,1 --Goblin Rocket Fuel (x6)
step << Alliance
    #completewith next
    .zone Ironforge >>Viaja a |cFFfa9602Forjaz|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    .accept 8922 >>Acepta la misión Un artefacto sobrenatural
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Viaja a |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    .accept 8923 >>Acepta la misión Un artefacto sobrenatural
    .target Mokvar
step
    #completewith next
    .subzone 976 >>Viaja a Gadgetzan en |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mux Cazamaná|r
    .turnin 8922 >>Entrega la misión Un artefacto sobrenatural << Alliance
    .turnin 8923 >>Entrega la misión Un artefacto sobrenatural << Horde
    .accept 8921 >>Acepta la misión El destilador ectoplásmico
    .target Mux Manascrambler
step
    #completewith next
    .zone Burning Steppes >>Viaja a |cFFfa9602Las Estepas Ardientes|r
step
    #loop
    .goto 1428/0,-2371.86,-7608.48,0--c:Burning Steppes,71.87,29.57
    .goto 1428/0,-2163.01,-7686.37,0--c:Burning Steppes,64.74,33.56
    .goto 1428/0,-1741.50,-7719.16,0--c:Burning Steppes,50.35,35.24
    .goto 1428/0,-1792.18,-7862.45,0--c:Burning Steppes,52.08,42.58
    .goto 1428/0,-1457.67,-7885.87,0--c:Burning Steppes,40.66,43.78
    .goto 1428/0,-1290.41,-7960.64,0--c:Burning Steppes,34.95,47.61
    .goto 1428/0,-952.09,-7934.67,0--c:Burning Steppes,23.40,46.28
    .goto 1428/0,-1271.96,-8178.68,0--c:Burning Steppes,34.32,58.78
    .goto 1428/0,-1885.32,-7966.30,0--c:Burning Steppes,55.26,47.90
    .goto 1428/0,-2371.86,-7608.48,60,0--c:Burning Steppes,71.87,29.57
    .goto 1428/0,-2163.01,-7686.37,60,0--c:Burning Steppes,64.74,33.56
    .goto 1428/0,-1741.50,-7719.16,60,0--c:Burning Steppes,50.35,35.24
    .goto 1428/0,-1792.18,-7862.45,60,0--c:Burning Steppes,52.08,42.58
    .goto 1428/0,-1457.67,-7885.87,60,0--c:Burning Steppes,40.66,43.78
    .goto 1428/0,-1290.41,-7960.64,60,0--c:Burning Steppes,34.95,47.61
    .goto 1428/0,-952.09,-7934.67,60,0--c:Burning Steppes,23.40,46.28
    .goto 1428/0,-1271.96,-8178.68,60,0--c:Burning Steppes,34.32,58.78
    .goto 1428/0,-1885.32,-7966.30,60,0--c:Burning Steppes,55.26,47.90
    >>Despoja la |cRXP_LOOT_Ceniza volcánica|r del suelo
    >>|cRXP_WARN_Tienen aspecto de grandes montones de tierra gris y se pueden encontrar principalmente en el norte de las Estepas Ardientes, entre las piscinas y ríos de lava|r
    .collect 22338,25,8921,1 --Volcanic Ash (x25)
step
    >>|cRXP_BUY_Reúne los siguientes objeto|r:
    >>|T133001:0|t[Conversores de arcanita delicados] |cRXP_WARN_los fabrican los ingenieros|r
    >>|T132864:0|t[|cRXP_FRIENDLY_Esencias eternas superiores|r] |cRXP_WARN_las obtienen los encantadores|r
    >>|T134848:0|t[Aceite de escama pétrea] |cRXP_WARN_lo fabrican los alquimistas|r
    >>|T132621:0|t[Combustible de cohete goblin] |cRXP_WARN_lo fabrican los ingenieros|r
    >>|cRXP_WARN_Cómpralos en la Casa de Subastas si es posible|r
    .collect 16006,1,8921,1 --Delicate Arcanite Converter (x1)
    .collect 16203,4,8921,1 --Greater Eternal Essence (x4)
    .collect 13423,10,8921,1 --Stonescale Oil (x10)
    .collect 9061,6,8924,1 --Goblin Rocket Fuel (x6)
step
    #completewith next
    .subzone 976 >>Viaja a Gadgetzan en |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mux Cazamaná|r
    >>|cRXP_WARN_Necesitarás 40 de oro para entregar esta misión|r
    .turnin 8921 >>Entrega la misión El destilador ectoplásmico
    .accept 8924 >>Acepta la misión Caza de ectoplasmas
    .target Mux Manascrambler
step
    #optional
    >>|cRXP_WARN_Reúne al menos 3|r |T132621:0|t[Combustible de cohete goblin]|cRXP_WARN_. Lo fabrican los ingenieros|r
    >>|cRXP_WARN_Cómpralos en la Casa de Subastas si es posible|r
    .collect 9061,3,8924,1 --Goblin Rocket Fuel (x3)
step
    #completewith next
    .subzone 2738 >>Viaja a la Aldea del Viento del Sur en |cFFfa9602Silithus|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloca el|r |T133882:0|t[Destilador ectoplásmico] |cRXP_WARN_en el suelo. Dura 5 minutos|r
    .use 21946 >>|cRXP_WARN_Se necesita un|r |T132621:0|t[Combustible de cohete goblin] |cRXP_WARN_cada vez que uses el|r |T133882:0|t[Destilador ectoplásmico]
step
    #loop
	.goto 1451/1,391.77,-7087.27,0--c:Silithus,61.60,48.60
	.goto 1451/1,391.77,-7087.27,60,0--c:Silithus,61.60,48.60
	.goto 1451/1,315.13,-7087.27,60,0--c:Silithus,63.80,48.60
	.goto 1451/1,322.10,-7156.96,60,0--c:Silithus,63.60,51.60
	.goto 1451/1,356.93,-7249.88,60,0--c:Silithus,62.60,55.60
	.goto 1451/1,356.93,-7319.56,60,0--c:Silithus,62.60,58.60
	.goto 1451/1,447.50,-7254.52,60,0--c:Silithus,60.00,55.80
	.goto 1451/1,426.60,-7184.83,60,0--c:Silithus,60.60,52.80
    >>Mata |cRXP_ENEMY_Druidas torturados|r y |cRXP_ENEMY_Centinelas torturadas|r. Despójalos para obtener sus |cRXP_LOOT_Ectoplasmas agostados|r
    >>|cRXP_WARN_Atráelos hacia el|r |T133882:0|t[Destilador ectoplásmico] |cRXP_WARN_mientras los matas|r
    .complete 8924,1 --Scorched Ectoplasm (x12)
	.mob Tortured Druid
	.mob Tortured Sentinel
step
    #completewith next
    .zone Winterspring >>Viaja a |cFFfa9602Cuna del Invierno|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloca el|r |T133882:0|t[Destilador ectoplásmico] |cRXP_WARN_en el suelo. Dura 5 minutos|r
    .use 21946 >>|cRXP_WARN_Se necesita un|r |T132621:0|t[Combustible de cohete goblin] |cRXP_WARN_cada vez que uses el|r |T133882:0|t[Destilador ectoplásmico]
step
    #loop
    .goto 1452/1,-4251.49,6478.59,0--c:Winterspring,55.42,43.41
    .goto 1452/1,-4100.26,6459.19,0--c:Winterspring,53.29,43.82
    .goto 1452/1,-4051.27,6612.07,0--c:Winterspring,52.60,40.59
    .goto 1452/1,-4251.49,6478.59,50,0--c:Winterspring,55.42,43.41
    .goto 1452/1,-4100.26,6459.19,50,0--c:Winterspring,53.29,43.82
    .goto 1452/1,-4051.27,6612.07,50,0--c:Winterspring,52.60,40.59
    >>Mata a los |cRXP_ENEMY_Altonato sufrido|r y |cRXP_ENEMY_Altonato angustiada|r. Despójalos para obtener sus |cRXP_LOOT_Ectoplasmas congelados|r
    >>|cRXP_WARN_Atráelos hacia el|r |T133882:0|t[Destilador ectoplásmico] |cRXP_WARN_mientras los matas|r
    .complete 8924,2 --Frozen Ectoplasm (x12)
    .mob Suffering Highborne
    .mob Anguished Highborne
step
    #completewith FelElemRod
    .subzone 2256 >>Viaja a Garganta Negro Rumor en |cFFfa9602Cuna del Invierno|r
step
    #hardcore
    #completewith next
    +|cRXP_WARN_¡Ten cuidado! Encontrarás enemigos de nivel 60 de camino a|r |cRXP_FRIENDLY_Vi'el|r|cRXP_WARN_. Evítalos tanto como puedas|r
step
    #label FelElemRod
    .goto 1452/1,-4496.44,4822.40--c:Winterspring,58.87,78.40
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Vi'el|r
    >>|cRXP_BUY_Compra una|r |T135155:0|t[|cRXP_LOOT_Vara elemental vil|r] |cRXP_BUY_a este vendedor|r
    >>|cRXP_WARN_Esto costará 40 de oro|r
    .collect 21939,1,8928,1 --Fel Elemental Rod (x1)
    .target Vi'el
step
    #optional
    >>|cRXP_WARN_Reúne al menos 2|r |T132621:0|t[Combustible de cohete goblin]|cRXP_WARN_. Lo fabrican los ingenieros|r
    >>|cRXP_WARN_Cómpralos en la Casa de Subastas si es posible|r
    .collect 9061,2,8924,1 --Goblin Rocket Fuel (x2)
step
    #completewith next
    .subzone 2264 >>Viaja al Cruce de Corin en |cFFfa9602Tierras de la Peste del Este|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloca el|r |T133882:0|t[Destilador ectoplásmico] |cRXP_WARN_en el suelo. Dura 5 minutos|r
    .use 21946 >>|cRXP_WARN_Se necesita un|r |T132621:0|t[Combustible de cohete goblin] |cRXP_WARN_cada vez que uses el|r |T133882:0|t[Destilador ectoplásmico]
step
    #loop
    .goto 1423/0,-4533.85,2061.53,0--c:Eastern Plaguelands,60.67,67.35
    .goto 1423/0,-4533.85,2061.53,50,0--c:Eastern Plaguelands,60.67,67.35
    .goto 1423/0,-4451.79,1980.22,50,0--c:Eastern Plaguelands,58.55,70.50
    >>Mata |cRXP_ENEMY_Sirvientes Ocultos|r y |cRXP_ENEMY_Chillonas de odio|r. Despójalos para obtener sus |cRXP_LOOT_Ectoplasmas estables|r
    >>|cRXP_WARN_Atráelos hacia el|r |T133882:0|t[Destilador ectoplásmico] |cRXP_WARN_mientras los matas|r
    .complete 8924,3 --Stable Ectoplasm (x12)
    .mob Unseen Servant
    .mob Hate Shrieker
step
    #completewith next
    .subzone 976 >>Viaja a Gadgetzan en |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mux Cazamaná|r
    .turnin 8924 >>Entrega la misión Caza de ectoplasmas
    .accept 8925 >>Acepta la misión Fuente de energía portátil
    .target Mux Manascrambler
step
    #completewith next
    .zone Burning Steppes >>Viaja a |cFFfa9602Las Estepas Ardientes|r
step
    .goto 1428/0,-1303.01,-8158.19--c:Burning Steppes,35.38,57.73
    >>Mata al |cRXP_ENEMY_Señor del Magma Bokk|r. Despójalo para obtener su |cRXP_LOOT_Núcleo de arrabio|r
    .complete 8925,1 --Magma Core (x1)
    .mob Magma Lord Bokk
step
    #completewith next
    .subzone 976 >>Viaja a Gadgetzan en |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mux Cazamaná|r
    .turnin 8925 >>Entrega la misión Fuente de energía portátil
    .accept 8928 >>Acepta la misión Un mercader sospechoso
    .target Mux Manascrambler
step
    #optional
    #completewith FelElemRod2
    .subzone 2256 >>Viaja a Garganta Negro Rumor en |cFFfa9602Cuna del Invierno|r
step
    #optional
    #hardcore
    #completewith next
    +|cRXP_WARN_¡Ten cuidado! Encontrarás enemigos de nivel 60 de camino a|r |cRXP_FRIENDLY_Vi'el|r|cRXP_WARN_. Evítalos tanto como puedas|r
step
    #label FelElemRod2
    #optional --user should already have bought this during .complete 8924,2 earlier in Winterspring
    .goto 1452/1,-4496.44,4822.40--c:Winterspring,58.87,78.40
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Vi'el|r
    >>|cRXP_BUY_Compra una|r |T135155:0|t[|cRXP_LOOT_Vara elemental vil|r] |cRXP_BUY_a este vendedor|r
    >>|cRXP_WARN_Esto costará 40 de oro|r
    .collect 21939,1,8928,1 --Fel Elemental Rod (x1)
    .target Vi'el
step
    #optional
    #completewith next
    .subzone 976 >>Viaja a Gadgetzan en |cFFfa9602Tanaris|r
    .zoneskip Winterspring,1
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mux Cazamaná|r
    .turnin 8928 >>Entrega la misión Un mercader sospechoso
    .accept 8977 >>Acepta la misión Regresa junto a Deliana << Alliance
    .accept 8978 >>Acepta la misión Regresa junto a Mokvar << Horde
    .target Mux Manascrambler
step << Alliance
    #completewith next
    .zone Ironforge >>Viaja a |cFFfa9602Forjaz|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    .turnin 8977 >>Entrega la misión Regresa junto a Deliana
    .accept 84163 >>Acepta la misión Una compensación justa << Druid
    .accept 84164 >>Acepta la misión Una compensación justa << Hunter
    .accept 84165 >>Acepta la misión Una compensación justa << Mage
    .accept 84166 >>Acepta la misión Una compensación justa << Paladin
    .accept 84167 >>Acepta la misión Una compensación justa << Priest
    .accept 84168 >>Acepta la misión Una compensación justa << Rogue
    .accept 84169 >>Acepta la misión Una compensación justa << Warlock
    .accept 84170 >>Acepta la misión Una compensación justa << Warrior
    .accept 97448 >>Acepta la misión Una compensación justa << Shaman
    .target Deliana
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    >>Necesitarás el |T132504:0|t[|cRXP_LOOT_Cinturón Corazón Salvaje|r] y los |T132951:0|t[|cRXP_LOOT_Guantes Corazón Salvaje|r] para entregar esta misión << Druid
    >>Necesitarás el |T132517:0|t[|cRXP_LOOT_Cinturón de acechabestias|r] y los |T132944:0|t[|cRXP_LOOT_Guantes de acechabestias|r] para entregar esta misión << Hunter
    >>Necesitarás el |T132497:0|t[|cRXP_LOOT_Cinturón de magister|r] y los |T132951:0|t[|cRXP_LOOT_Guantes de magister|r] para entregar esta misión << Mage
    >>Necesitarás el |T132500:0|t[|cRXP_LOOT_Cinturón Forjaluz|r] y los |T132953:0|t[|cRXP_LOOT_Guanteletes Forjaluz|r] para entregar esta misión << Paladin
    >>Necesitarás el |T132499:0|t[|cRXP_LOOT_Cinturón de devoto|r] y los |T132948:0|t[|cRXP_LOOT_Guantes de devoto|r] para entregar esta misión << Priest
    >>Necesitarás el |T132492:0|t[|cRXP_LOOT_Cinturón arte sombrío|r] y los |T132958:0|t[|cRXP_LOOT_Guantes arte sombrío|r] para entregar esta misión << Rogue
    >>Necesitarás el |T132501:0|t[|cRXP_LOOT_Cinturón calígine|r] y los |T132966:0|t[|cRXP_LOOT_Brazaletes calígine|r] para entregar esta misión << Warlock
    >>Necesitarás |T132523:0|t[|cRXP_LOOT_Cinturón de valor|r] y |T132960:0|t[|cRXP_LOOT_Guanteletes de valor|r] para entregar esta misión << Warrior
    >>Necesitarás el |T132505:0|t[|cRXP_LOOT_Cordón de elementos|r] y los |T132945:0|t[|cRXP_LOOT_Guanteletes de elementos|r] para entregar esta misión << Shaman
    .collect 16716,1,84163,1 << Alliance Druid --Wildheart Belt (x1)
    .collect 16717,1,84163,1 << Alliance Druid --Wildheart Gloves (x1)
    .collect 16680,1,84164,1 << Alliance Hunter --Beaststalker's Belt (x1)
    .collect 16676,1,84164,1 << Alliance Hunter --Beaststalker's Gloves (x1)
    .collect 16685,1,84165,1 << Alliance Mage --Magister's Belt (x1)
    .collect 16684,1,84165,1 << Alliance Mage --Magister's Gloves (x1)
    .collect 16723,1,84166,1 << Alliance Paladin --Lightforge Belt (x1)
    .collect 16724,1,84166,1 << Alliance Paladin --Lightforge Gauntlets (x1)
    .collect 16696,1,84167,1 << Alliance Priest --Devout Belt (x1)
    .collect 16692,1,84167,1 << Alliance Priest --Devout Gloves (x1)
    .collect 16713,1,84168,1 << Alliance Rogue --Shadowcraft Belt (x1)
    .collect 16712,1,84168,1 << Alliance Rogue --Shadowcraft Gloves (x1)
    .collect 16702,1,84169,1 << Alliance Warlock --Dreadmist Belt (x1)
    .collect 16705,1,84169,1 << Alliance Warlock --Dreadmist Wraps (x1)
    .collect 16736,1,84170,1 << Alliance Warrior --Belt of Valor (x1)
    .collect 16737,1,84170,1 << Alliance Warrior --Gauntlets of Valor (x1)
    .collect 16673,1,97448,1 << Alliance Shaman --Cord of Elements (x1)
    .collect 16672,1,97448,1 << Alliance Shaman --Gauntlets of Elements (x1)
    .turnin 84163 >>Entrega la misión Una compensación justa << Druid
    .turnin 84164 >>Entrega la misión Una compensación justa << Hunter
    .turnin 84165 >>Entrega la misión Una compensación justa << Mage
    .turnin 84166 >>Entrega la misión Una compensación justa << Paladin
    .turnin 84167 >>Entrega la misión Una compensación justa << Priest
    .turnin 84168 >>Entrega la misión Una compensación justa << Rogue
    .turnin 84169 >>Entrega la misión Una compensación justa << Warlock
    .turnin 84170 >>Entrega la misión Una compensación justa << Warrior
    .turnin 97448 >>Entrega la misión Una compensación justa << Shaman
    .accept 8929 >>Acepta la misión Buscando a Anthion
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Viaja a |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    .turnin 8978 >>Entrega la misión Regresa junto a Mokvar
    .accept 84171 >>Acepta la misión Una compensación justa << Druid
    .accept 84172 >>Acepta la misión Una compensación justa << Hunter
    .accept 84173 >>Acepta la misión Una compensación justa << Mage
    .accept 84174 >>Acepta la misión Una compensación justa << Priest
    .accept 84175 >>Acepta la misión Una compensación justa << Rogue
    .accept 84176 >>Acepta la misión Una compensación justa << Shaman
    .accept 84177 >>Acepta la misión Una compensación justa << Warlock
    .accept 84178 >>Acepta la misión Una compensación justa << Warrior
    .accept 97412 >>Acepta la misión Una compensación justa << Paladin
    .target Mokvar
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    >>Necesitarás el |T132504:0|t[|cRXP_LOOT_Cinturón Corazón Salvaje|r] y los |T132951:0|t[|cRXP_LOOT_Guantes Corazón Salvaje|r] para entregar esta misión << Druid
    >>Necesitarás el |T132517:0|t[|cRXP_LOOT_Cinturón de acechabestias|r] y los |T132944:0|t[|cRXP_LOOT_Guantes de acechabestias|r] para entregar esta misión << Hunter
    >>Necesitarás el |T132497:0|t[|cRXP_LOOT_Cinturón de magister|r] y los |T132951:0|t[|cRXP_LOOT_Guantes de magister|r] para entregar esta misión << Mage
    >>Necesitarás el |T132499:0|t[|cRXP_LOOT_Cinturón de devoto|r] y los |T132948:0|t[|cRXP_LOOT_Guantes de devoto|r] para entregar esta misión << Priest
    >>Necesitarás el |T132492:0|t[|cRXP_LOOT_Cinturón arte sombrío|r] y los |T132958:0|t[|cRXP_LOOT_Guantes arte sombrío|r] para entregar esta misión << Rogue
    >>Necesitarás el |T132505:0|t[|cRXP_LOOT_Cordón de elementos|r] y los |T132945:0|t[|cRXP_LOOT_Guanteletes de elementos|r] para entregar esta misión << Shaman
    >>Necesitarás el |T132501:0|t[|cRXP_LOOT_Cinturón calígine|r] y los |T132966:0|t[|cRXP_LOOT_Brazaletes calígine|r] para entregar esta misión << Warlock
    >>Necesitarás |T132523:0|t[|cRXP_LOOT_Cinturón de valor|r] y |T132960:0|t[|cRXP_LOOT_Guanteletes de valor|r] para entregar esta misión << Warrior
    >>Necesitarás el |T132500:0|t[|cRXP_LOOT_Cinturón Forjaluz|r] y los |T132953:0|t[|cRXP_LOOT_Guanteletes Forjaluz|r] para entregar esta misión << Paladin
    .collect 16716,1,84171,1 << Horde Druid --Wildheart Belt (x1)
    .collect 16717,1,84171,1 << Horde Druid --Wildheart Gloves (x1)
    .collect 16680,1,84172,1 << Horde Hunter --Beaststalker's Belt (x1)
    .collect 16676,1,84172,1 << Horde Hunter --Beaststalker's Gloves (x1)
    .collect 16685,1,84173,1 << Horde Mage --Magister's Belt (x1)
    .collect 16684,1,84173,1 << Horde Mage --Magister's Gloves (x1)
    .collect 16696,1,84174,1 << Horde Priest --Devout Belt (x1)
    .collect 16692,1,84174,1 << Horde Priest --Devout Gloves (x1)
    .collect 16713,1,84175,1 << Horde Rogue --Shadowcraft Belt (x1)
    .collect 16712,1,84175,1 << Horde Rogue --Shadowcraft Gloves (x1)
    .collect 16673,1,84176,1 << Horde Shaman --Cord of Elements (x1)
    .collect 16672,1,84176,1 << Horde Shaman --Gauntlets of Elements (x1)
    .collect 16702,1,84177,1 << Horde Warlock --Dreadmist Belt (x1)
    .collect 16705,1,84177,1 << Horde Warlock --Dreadmist Wraps (x1)
    .collect 16736,1,84178,1 << Horde Warrior --Belt of Valor (x1)
    .collect 16737,1,84178,1 << Horde Warrior --Gauntlets of Valor (x1)
    .collect 16723,1,97412,1 << Horde Paladin --Lightforge Belt (x1)
    .collect 16724,1,97412,1 << Horde Paladin --Lightforge Gauntlets (x1)
    .turnin 84171 >>Entrega la misión Una compensación justa << Druid
    .turnin 84172 >>Entrega la misión Una compensación justa << Hunter
    .turnin 84173 >>Entrega la misión Una compensación justa << Mage
    .turnin 84174 >>Entrega la misión Una compensación justa << Priest
    .turnin 84175 >>Entrega la misión Una compensación justa << Rogue
    .turnin 84176 >>Entrega la misión Una compensación justa << Shaman
    .turnin 84177 >>Entrega la misión Una compensación justa << Warlock
    .turnin 84178 >>Entrega la misión Una compensación justa << Warrior
    .turnin 97412 >>Entrega la misión Una compensación justa << Paladin
    .accept 8930 >>Acepta la misión Buscando a Anthion
    .target Mokvar

    ]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group RestedXP Guías de Contenido de Nivel Máximo
#subgroup Guía del conjunto Cuoroferal << Druid
#subgroup Guía del conjunto Maestro de bestias << Hunter
#subgroup Guía del conjunto Atavío de hechicero << Mage
#subgroup Guía del conjunto Forjaalma << Paladin
#subgroup Guía del conjunto Mantoscuro << Rogue
#subgroup Guía del conjunto Los Cinco Truenos << Shaman
#subgroup Guía del conjunto Brumamorta << Warlock
#subgroup Guía del conjunto Heroísmo << Warrior
#subgroup Guía del conjunto Virtuoso << Priest
#name Parte 3: Pantalones, Hombreras y Botas
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 4: Casco y Pechera

step
    #optional
    +|cRXP_WARN_Debes completar la Parte 2: Cinturón y Guantes antes de comenzar esta parte de la guía|r
    .isQuestAvailable 84163 << Alliance Druid
    .isQuestAvailable 84164 << Alliance Hunter
    .isQuestAvailable 84165 << Alliance Mage
    .isQuestAvailable 84166 << Alliance Paladin
    .isQuestAvailable 84167 << Alliance Priest
    .isQuestAvailable 84168 << Alliance Rogue
    .isQuestAvailable 84169 << Alliance Warlock
    .isQuestAvailable 84170 << Alliance Warrior
    .isQuestAvailable 97448 << Alliance Shaman
    .isQuestAvailable 84171 << Horde Druid
    .isQuestAvailable 84172 << Horde Hunter
    .isQuestAvailable 84173 << Horde Mage
    .isQuestAvailable 84174 << Horde Priest
    .isQuestAvailable 84175 << Horde Rogue
    .isQuestAvailable 84176 << Horde Shaman
    .isQuestAvailable 84177 << Horde Warlock
    .isQuestAvailable 84178 << Horde Warrior
    .isQuestAvailable 97412 << Horde Paladin
step
    >>Obtén las |T132542:0|t[|cRXP_LOOT_Botas Corazón Salvaje|r]. Las suelta |cRXP_ENEMY_Madre Telabrasada|r en |cFFfa9602Cumbre de Roca Negra Inferior|r << Druid
    >>Obtén las |T132588:0|t[|cRXP_LOOT_Botas de acechabestias|r]. Las suelta |cRXP_ENEMY_Nerub'enkan|r en |cFFfa9602Stratholme|r << Hunter
    >>Obtén las |T132536:0|t[|cRXP_LOOT_Botas de magister|r]. Las suelta |cRXP_ENEMY_Cantachimeneas Forresten|r (raro) en |cFFfa9602Stratholme|r << Mage
    >>|cRXP_WARN_Ten en cuenta que, antes del parche de Ahn'Qiraj, se supone que este objeto lo suelta el|r |cRXP_ENEMY_Jefe de correos Gassol|r<<Mage
    >>Obtén las |T132584:0|t[|cRXP_LOOT_Botas Forjaluz|r]. Las sueltan el |cRXP_ENEMY_Gran cruzado Dathrohan|r y |cRXP_ENEMY_Balnazzar|r en |cFFfa9602Stratholme|r << Paladin
    >>Obtén |T132539:0|t[|cRXP_LOOT_Sandalias de devoto|r]. Lo suelta |cRXP_ENEMY_Maleki el Pálido|r en |cFFfa9602Stratholme|r << Priest
    >>Obtén las |T132542:0|t[|cRXP_LOOT_Botas arte sombrío|r]. Las suelta |cRXP_ENEMY_Traquesangre|r en |cFFfa9602Scholomance|r << Rogue
    >>Obtén las |T132592:0|t[|cRXP_LOOT_Botas de elementos|r]. Las suelta el |cRXP_ENEMY_Alto señor Omokk|r en |cFFfa9602Cumbre de Roca Negra Inferior|r << Shaman
    >>Obtén las |T132539:0|t[|cRXP_LOOT_Sandalias calígine|r]. Las suelta |cRXP_ENEMY_Baronesa Anastari|r en |cFFfa9602Stratholme|r << Warlock
    >>Obtén las |T132584:0|t[|cRXP_LOOT_Botas de valor|r]. Las suelta|cRXP_ENEMY_Kirtonos el Heraldo|r en |cFFfa9602Scholomance|r << Warrior
    >>|cRXP_WARN_Como alternativa, cómpralos a |cRXP_FRIENDLY_Pix Xizzix|r en Bahía del Botín a cambio de|r |T133799:0|t[|cRXP_FRIENDLY_Real de Minahonda deslustrado|r] << sod
    .collect 16715,1,84179,1 << Alliance Druid --Wildheart Boots (x1)
    .collect 16675,1,84180,1 << Alliance Hunter --Beaststalker's Boots (x1)
    .collect 16682,1,84181,1 << Alliance Mage --Magister's Boots (x1)
    .collect 16725,1,84182,1 << Alliance Paladin --Lightforge Boots (x1)
    .collect 16691,1,84183,1 << Alliance Priest --Devout Sandals (x1)
    .collect 16711,1,84184,1 << Alliance Rogue --Shadowcraft Boots (x1)
    .collect 16704,1,84185,1 << Alliance Warlock --Dreadmist Sandals (x1)
    .collect 16734,1,84186,1 << Alliance Warrior --Boots of Valor (x1)
    .collect 16670,1,97449,1 << Alliance Shaman --Boots of Elements (x1)
    .collect 16670,1,84192,1 << Horde Shaman --Boots of Elements (x1)
    .collect 16715,1,84187,1 << Horde Druid --Wildheart Boots (x1)
    .collect 16675,1,84188,1 << Horde Hunter --Beaststalker's Boots (x1)
    .collect 16682,1,84189,1 << Horde Mage --Magister's Boots (x1)
    .collect 16691,1,84190,1 << Horde Priest --Devout Sandals (x1)
    .collect 16711,1,84191,1 << Horde Rogue --Shadowcraft Boots (x1)
    .collect 16704,1,84193,1 << Horde Warlock --Dreadmist Sandals (x1)
    .collect 16734,1,84194,1 << Horde Warrior --Boots of Valor (x1)
    .collect 16725,1,97413,1 << Horde Paladin --Lightforge Boots (x1)
    .equip 8,16715 << Druid
    .equip 8,16675 << Hunter
    .equip 8,16682 << Mage
    .equip 8,16725 << Paladin
    .equip 8,16691 << Priest
    .equip 8,16711 << Rogue
    .equip 8,16704 << Warlock
    .equip 8,16734 << Warrior
    .equip 8,16670 << Shaman
step
    >>Obtén la |T134588:0|t[|cRXP_LOOT_Falda Corazón Salvaje|r]. La suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Druid
    >>Obtén los |T134583:0|t[|cRXP_LOOT_Pantalones de acechabestias|r]. Los suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Hunter
    >>Obtén los |T134586:0|t[|cRXP_LOOT_Leotardos de magister|r]. Los suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Mage
    >>Obtén los |T134584:0|t[|cRXP_LOOT_Quijotes Forjaluz|r]. Los suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Paladin
    >>Obtén la |T134588:0|t[|cRXP_LOOT_Saya de devoto|r]. La suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Priest
    >>Obtén los |T134582:0|t[|cRXP_LOOT_Pantalones arte sombrío|r]. Los suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Rogue
    >>Obtén la |T134583:0|t[|cRXP_LOOT_Falda de elementos|r]. La suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Shaman
    >>Obtén los |T134588:0|t[|cRXP_LOOT_Leotardos calígine|r]. Los suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Warlock
    >>Obtén los |T134584:0|t[|cRXP_LOOT_Quijotes de valor|r]. Los suelta el |cRXP_ENEMY_Barón Osahendido|r en |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Como alternativa, cómpralos a |cRXP_FRIENDLY_Pix Xizzix|r en Bahía del Botín a cambio de|r |T133799:0|t[|cRXP_FRIENDLY_Real de Minahonda deslustrado|r] << sod
    .collect 16719,1,84179,1 << Alliance Druid --Wildheart Kilt (x1)
    .collect 16678,1,84180,1 << Alliance Hunter --Beaststalker's Pants (x1)
    .collect 16687,1,84181,1 << Alliance Mage --Magister's Leggings (x1)
    .collect 16728,1,84182,1 << Alliance Paladin --Lightforge Legplates (x1)
    .collect 16694,1,84183,1 << Alliance Priest --Devout Skirt (x1)
    .collect 16709,1,84184,1 << Alliance Rogue --Shadowcraft Pants (x1)
    .collect 16699,1,84185,1 << Alliance Warlock --Dreadmist Leggings (x1)
    .collect 16732,1,84186,1 << Alliance Warrior --Legplates of Valor (x1)
    .collect 16668,1,97449,1 << Alliance Shaman --Kilt of Elements (x1)
    .collect 16668,1,84192,1 << Horde Shaman --Kilt of Elements (x1)
    .collect 16719,1,84187,1 << Horde Druid --Wildheart Kilt (x1)
    .collect 16678,1,84188,1 << Horde Hunter --Beaststalker's Pants (x1)
    .collect 16687,1,84189,1 << Horde Mage --Magister's Leggings (x1)
    .collect 16694,1,84190,1 << Horde Priest --Devout Skirt (x1)
    .collect 16709,1,84191,1 << Horde Rogue --Shadowcraft Pants (x1)
    .collect 16699,1,84193,1 << Horde Warlock --Dreadmist Leggings (x1)
    .collect 16732,1,84194,1 << Horde Warrior --Legplates of Valor (x1)
    .collect 16728,1,97413,1 << Horde Paladin --Lightforge Legplates (x1)
    .equip 7,16719 << Druid
    .equip 7,16678 << Hunter
    .equip 7,16687 << Mage
    .equip 7,16728 << Paladin
    .equip 7,16694 << Priest
    .equip 7,16709 << Rogue
    .equip 7,16699 << Warlock
    .equip 7,16732 << Warrior
    .equip 7,16668 << Shaman
step
    >>Obtén las |T135032:0|t[|cRXP_LOOT_Bufas Corazón Salvaje|r]. Las suelta |cRXP_ENEMY_Gizrul el Esclavista|r en |cFFfa9602Cumbre de Roca Negra Inferior|r << Druid
    >>Obtén el |T135041:0|t[|cRXP_LOOT_Manto de acechabestias|r]. Lo suelta el |cRXP_ENEMY_Señor supremo Vermiothalak|r en |cFFfa9602Cumbre de Roca Negra Inferior|r << Hunter
    >>Obtén el |T135054:0|t[|cRXP_LOOT_Manto de magister|r]. Lo suelta |cRXP_ENEMY_Ras Murmuhielo|r en |cFFfa9602Scholomance|r << Mage
    >>Obtén las |T135041:0|t[|cRXP_LOOT_Bufas Forjaluz|r]. Las suelta |cRXP_ENEMY_La Bestia|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Paladin
    >>Obtén el |T135033:0|t[|cRXP_LOOT_Manto de devoto|r]. Lo suelta |cRXP_ENEMY_Solakar Corona de Fuego|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Priest
    >>Obtén las |T135038:0|t[|cRXP_LOOT_Bufas arte sombrío|r]. Las suelta |cRXP_ENEMY_Maestro cañonero Willey|r en |cFFfa9602Stratholme|r << Rogue
    >>Obtén los |T135060:0|t[|cRXP_LOOT_Espaldares de elementos|r]. Los suelta |cRXP_ENEMY_Gyth|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Shaman
    >>Obtén el |T133732:0|t[|cRXP_LOOT_Manto calígine|r]. Lo suelta |cRXP_ENEMY_Jandice Barov|r en |cFFfa9602Scholomance|r << Warlock
    >>Obtén las |T135061:0|t[|cRXP_LOOT_Bufas de valor|r]. Las suelta el |cRXP_ENEMY_Jefe de Guerra Rend Puño Negro|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Warrior
    >>|cRXP_WARN_Como alternativa, cómpralos a |cRXP_FRIENDLY_Pix Xizzix|r en Bahía del Botín a cambio de|r |T133799:0|t[|cRXP_FRIENDLY_Real de Minahonda deslustrado|r] << sod
    .collect 16718,1,84179,1 << Alliance Druid --Wildheart Spaulders (x1)
    .collect 16679,1,84180,1 << Alliance Hunter --Beaststalker's Mantle (x1)
    .collect 16689,1,84181,1 << Alliance Mage --Magister's Mantle (x1)
    .collect 16729,1,84182,1 << Alliance Paladin --Lightforge Spaulders (x1)
    .collect 16695,1,84183,1 << Alliance Priest --Devout Mantle (x1)
    .collect 16708,1,84184,1 << Alliance Rogue --Shadowcraft Spaulders (x1)
    .collect 16701,1,84185,1 << Alliance Warlock --Dreadmist Mantle (x1)
    .collect 16733,1,84186,1 << Alliance Warrior --Spaulders of Valor (x1)
    .collect 16669,1,97449,1 << Alliance Shaman --Pauldrons of Elements (x1)
    .collect 16669,1,84192,1 << Horde Shaman --Pauldrons of Elements (x1)
    .collect 16718,1,84187,1 << Horde Druid --Wildheart Spaulders (x1)
    .collect 16679,1,84188,1 << Horde Hunter --Beaststalker's Mantle (x1)
    .collect 16689,1,84189,1 << Horde Mage --Magister's Mantle (x1)
    .collect 16695,1,84190,1 << Horde Priest --Devout Mantle (x1)
    .collect 16708,1,84191,1 << Horde Rogue --Shadowcraft Spaulders (x1)
    .collect 16701,1,84193,1 << Horde Warlock --Dreadmist Mantle (x1)
    .collect 16733,1,84194,1 << Horde Warrior --Spaulders of Valor (x1)
    .collect 16729,1,97413,1 << Horde Paladin --Lightforge Spaulders (x1)
    .equip 3,16718 << Druid
    .equip 3,16679 << Hunter
    .equip 3,16689 << Mage
    .equip 3,16729 << Paladin
    .equip 3,16695 << Priest
    .equip 3,16708 << Rogue
    .equip 3,16701 << Warlock
    .equip 3,16733 << Warrior
    .equip 3,16669 << Shaman
step
    >>|cRXP_BUY_Reúne los siguientes objeto|r:
    >>|T133233:0|t[Barras de hierro negro] |cRXP_WARN_las fabrican los mineros|r
    >>|T134418:0|t[Cuero encantado] |cRXP_WARN_y|r |T132873:0|t[Fragmento luminoso grande] |cRXP_WARN_lo fabrican los encantadores|r
    >>|T132895:0|t[Tela lunar] |cRXP_WARN_lo fabrican los sastres|r
    >>|T134355:0|t[Pellejos bastos curtidos] |cRXP_WARN_lo fabrican los peleteros|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Runas oscuras|r] |cRXP_WARN_caen aleatoriamente en|r |cFFfa9602Scholomance|r
    >>|cRXP_WARN_Cómpralos en la Casa de Subastas si es posible|r
    .collect 11371,3,8947,1 --Dark Iron Bar (x3)
    .collect 12810,20,8947,1 --Enchanted Leather (x20)
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 14342,3,8947,1 --Mooncloth (x3)
    .collect 15407,4,8947,1 --Cured Rugged Hide (x4)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step << Alliance
    #completewith next
    .zone Ironforge >>Viaja a |cFFfa9602Forjaz|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    .accept 8929 >>Acepta la misión Buscando a Anthion
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Viaja a |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    .accept 8930 >>Acepta la misión Buscando a Anthion
    .target Mokvar
step
    #completewith FindingAnthion
    +|cRXP_WARN_Inicia la búsqueda de un grupo sólido de 5 personas capaz de limpiar el lado de los no-muertos de Stratholme en 45 minutos|r
step
    #completewith next
    .zone Eastern Plaguelands >>Viaja a |cFFfa9602Tierras de la Peste del Este|r
step
    #label FindingAnthion
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Anthion|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8929 >>Entrega la misión Buscando a Anthion << Alliance
    .turnin 8930 >>Entrega la misión Buscando a Anthion << Horde
    .accept 8945 >>Acepta la misión La súplica de un muerto
    .target Anthion Harmon
step
    #completewith next
    .subzone 2017 >>Entra en Stratholme
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
step
    >>Mata al |cRXP_ENEMY_Barón Osahendido|r en menos de 45 minutos para salvar a |cRXP_FRIENDLY_Ysida Harmon|r
    >>|cRXP_WARN_El temporizador empieza cuando recibes el perjuicio|r |T136129:0|t[El ultimátum del barón] |cRXP_WARN_al entrar en el lado de los no-muertos|r
    .complete 8945,1 --Ysida Freed (x1)
    .mob Baron Rivendare
    .target Ysida Harmon
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Ysida Harmon|r
    .turnin 8945 >>Entrega la misión La súplica de un muerto
    .accept 8946 >>Acepta la misión Prueba de vida
    .target Ysida Harmon
step
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Anthion|r fuera de Stratholme
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8946 >>Entrega la misión Prueba de vida
    .accept 8947 >>Acepta la misión La extraña petición de Anthion
    .target Anthion Harmon
step
    >>|cRXP_BUY_Reúne los siguientes objeto|r:
    >>|T133233:0|t[Barras de hierro negro] |cRXP_WARN_las fabrican los mineros|r
    >>|T134418:0|t[Cuero encantado] |cRXP_WARN_lo fabrican los encantadores|r
    >>|T132895:0|t[Tela lunar] |cRXP_WARN_lo fabrican los sastres|r
    >>|T134355:0|t[Pellejos bastos curtidos] |cRXP_WARN_lo fabrican los peleteros|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Runas oscuras|r] |cRXP_WARN_caen aleatoriamente en|r |cFFfa9602Scholomance|r
    >>|cRXP_WARN_Cómpralos en la Casa de Subastas si es posible|r
    .collect 11371,3,8947,1 --Dark Iron Bar (x3)
    .collect 12810,20,8947,1 --Enchanted Leather (x20)
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 14342,3,8947,1 --Mooncloth (x3)
    .collect 15407,4,8947,1 --Cured Rugged Hide (x4)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Anthion|r fuera de Stratholme
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8947 >>Entrega la misión La extraña petición de Anthion
    .accept 8948 >>Acepta la misión Un viejo amigo de Anthion
    .target Anthion Harmon
step
    #softcore
    #completewith AnthionsFriend
    .zone Feralas >>Viaja a |cFFfa9602Feralas|r
    >>|cRXP_WARN_La próxima sección tiene lugar en La Masacre. Es posible hacerlo en solitario pero se recomienda encarecidamente ir en grupo|r
    .subzoneskip 2557
step
    #hardcore
    #completewith AnthionsFriend
    .zone Feralas >>Viaja a |cFFfa9602Feralas|r
    >>|cRXP_WARN_Esta próxima sección tiene lugar en La Masacre. Asegúrate de tener un grupo listo de al menos 3 jugadores|r
    .subzoneskip 2557
step
    #completewith AnthionsFriend
    .goto 1464/1,408.87,-3720.97,20 >>Entra por la entrada norte de La Masacre--c:Kalimdor,43.39,66.52
    >>|cRXP_WARN_Debes tener la|r |T134244:0|t[Llave creciente] |cRXP_WARN_para poder abrir la puerta de La Masacre Norte y la puerta de la biblioteca|r << !Rogue
    >>|cRXP_WARN_Debes tener la|r |T134244:0|t[Llave creciente] |cRXP_WARN_o tener 300 de habilidad en Forzar cerradura para poder abrir la puerta de La Masacre Norte y la puerta de la biblioteca|r << Rogue
    >>|cRXP_WARN_Alternativamente, pídele a otro jugador que te abra las puertas|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #optional
    #completewith AnthionsFriend
    .goto 1464/1,408.87,-3720.97,20 >>Entra por la entrada norte de La Masacre--c:Kalimdor,43.39,66.52
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label AnthionsFriend
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Falrin Tallarbol|r en la biblioteca de La Masacre
    .turnin 8948 >>Entrega la misión Un viejo amigo de Anthion
    .accept 8949 >>Acepta la misión La vendetta de Falrin
    .target Falrin Treeshaper
    --.link  >> |cRXP_WARN_You can reach the library without killing any mobs. Click here for video reference|r
    --VV TODO: Library skip video
step
    >>Mata |cRXP_ENEMY_Ogros Gordok|r en |cFFfa9602La Masacre Norte|r. Despójalos para obtener sus |cRXP_LOOT_Abalorios de guerra|r
    >>|cRXP_WARN_Alternativamente, puedes matar a los|r |cRXP_ENEMY_Ogros Cumbrerroca|r |cRXP_WARN_en|r |cFFfa9602Cumbre de Roca Negra Inferior|r
    .complete 8949,1 --Ogre Warbeads (x25)
    .mob Gordok Mage-Lord
    .mob Gordok Brute
    .mob Gordok Ogre-Mage
    .mob Gordok Enforcer
    .mob Gordok Mauler
    .mob Gordok Warlock
    .mob Gordok Captain
    .mob Gordok Reaver
    .mob Spirestone Battle Mage
    .mob Spirestone Reaver
    .mob Spirestone Enforcer
    .mob Spirestone Ogre Magus
    .mob Spirestone Mystic
    .mob Spirestone Warlord
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Falrin Tallarbol|r en la biblioteca de La Masacre
    .turnin 8949 >>Entrega la misión La vendetta de Falrin
    .accept 8950 >>Acepta la misión El encantamiento del provocador
    .target Falrin Treeshaper
step
    #completewith SpectreEssence
    .goto 1464/1,508.67,-4015.48,20 >>Entra en la instancia oeste de La Masacre--c:Kalimdor,42.98,67.73
    >>|cRXP_WARN_Debes tener la|r |T134244:0|t[Llave creciente] |cRXP_WARN_para poder abrir la puerta hacia el ala Oeste de La Masacre|r << !Rogue
    >>|cRXP_WARN_Debes tener la|r |T134244:0|t[Llave creciente] |cRXP_WARN_o tener 300 de habilidad en Forzar cerrradura para poder abrir la puerta del ala oeste de La Masacre|r << Rogue
    >>|cRXP_WARN_Alternativamente, pídele a otro jugador que te abra las puertas|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #completewith SpectreEssence
    .goto 1464/1,508.67,-4015.48,20 >>Entra por la entrada oeste de La Masacre--c:Kalimdor,42.98,67.73
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label SpectreEssence
    >>Mata |cRXP_ENEMY_Espíritus Eldreth|r en |cFFfa9602La Masacre Oeste|r. Despójalos para obtener su |cRXP_LOOT_Esencia de espectro bufón|r
    .complete 8950,1 --Jeering Spectre's Essence (x1)
    .mob Eldreth Wraith
    .mob Eldreth Seether
    .mob Eldreth Spectre
    .mob Eldreth Spirit
    .mob Eldreth Phantasm
    .mob Eldreth Apparition
    .mob Eldreth Sorcerer
step
    >>|cRXP_BUY_Reúne los siguientes objeto|r:
    >>|T132873:0|t[Fragmentos luminosos grandes] |cRXP_WARN_son fabricados por los encantadores|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Runas oscuras|r] |cRXP_WARN_caen aleatoriamente en|r |cFFfa9602Scholomance|r
    >>|cRXP_WARN_Cómpralos en la Casa de Subastas si es posible|r
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step
    #completewith AnthionsFriend2
    .goto 1464/1,408.87,-3720.97,20 >>Entra por la entrada norte de La Masacre--c:Kalimdor,43.39,66.52
    >>|cRXP_WARN_Debes tener la|r |T134244:0|t[Llave creciente] |cRXP_WARN_para poder abrir la puerta de La Masacre Norte y la puerta de la biblioteca|r << !Rogue
    >>|cRXP_WARN_Debes tener la|r |T134244:0|t[Llave creciente] |cRXP_WARN_o tener 300 de habilidad en Forzar cerradura para poder abrir la puerta de La Masacre Norte y la puerta de la biblioteca|r << Rogue
    >>|cRXP_WARN_Alternativamente, pídele a otro jugador que te abra las puertas|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #optional
    #completewith AnthionsFriend2
    .goto 1464/1,408.87,-3720.97,20 >>Entra por la entrada norte de La Masacre--c:Kalimdor,43.39,66.52
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label AnthionsFriend2
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Falrin Tallarbol|r en la biblioteca de La Masacre
    .turnin 8950 >>Entrega la misión El encantamiento del provocador
    .accept 9015 >>Acepta la misión El reto
    .target Falrin Treeshaper
    --.link  >> |cRXP_WARN_You can reach the library without killing any mobs. Click here for video reference|r
    --VV TODO: Library skip video
step
    #completewith next
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entra en Profundidades de Roca Negra
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
step
    .use 21986 >>Entra en la arena del Círculo de la Ley y usa el |T132619:0|t[Estandarte de provocación]
    >>Esto invocará a |cRXP_ENEMY_Theldren|r. Mátalo y despójalo para obtener la |cRXP_LOOT_Parte superior del amuleto de Lord Valthalak|r
    >>|cRXP_WARN_Este combate es difícil. |cRXP_ENEMY_Theldren|r aparecerá con varios esbirros élite de nivel 60. Asegúrate de que tu grupo tenga suficiente control de masas (CC) para ellos|r
    .complete 9015,1 --Theldren's Team Defeated
    .complete 9015,2 --Top Piece of Lord Valthalak's Amulet (x1)
    .mob Theldren
step
    #completewith next
    .zone Eastern Plaguelands >>Viaja a Tierras de la Peste del Este
step
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Anthion|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Anthion|r
    .turnin 9015 >>Entrega la misión El reto
    .accept 84179 >>Acepta la misión La despedida de Anthion << Alliance Druid
    .accept 84180 >>Acepta la misión La despedida de Anthion << Alliance Hunter
    .accept 84181 >>Acepta la misión La despedida de Anthion << Alliance Mage
    .accept 84182 >>Acepta la misión La despedida de Anthion << Alliance Paladin
    .accept 84183 >>Acepta la misión La despedida de Anthion << Alliance Priest
    .accept 84184 >>Acepta la misión La despedida de Anthion << Alliance Rogue
    .accept 84185 >>Acepta la misión La despedida de Anthion << Alliance Warlock
    .accept 84186 >>Acepta la misión La despedida de Anthion << Alliance Warrior
    .accept 97449 >>Acepta la misión La despedida de Anthion << Alliance Shaman
    .accept 84192 >>Acepta la misión La despedida de Anthion << Horde Shaman
    .accept 84187 >>Acepta la misión La despedida de Anthion << Horde Druid
    .accept 84188 >>Acepta la misión La despedida de Anthion << Horde Hunter
    .accept 84189 >>Acepta la misión La despedida de Anthion << Horde Mage
    .accept 84190 >>Acepta la misión La despedida de Anthion << Horde Priest
    .accept 84191 >>Acepta la misión La despedida de Anthion << Horde Rogue
    .accept 84193 >>Acepta la misión La despedida de Anthion << Horde Warlock
    .accept 84194 >>Acepta la misión La despedida de Anthion << Horde Warrior
    .accept 97413 >>Acepta la misión La despedida de Anthion << Horde Paladin
    .target Anthion Harmon
step << Alliance
    #completewith next
    .zone Ironforge >>Viaja a |cFFfa9602Forjaz|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    >>Necesitarás |T132542:0|t[|cRXP_LOOT_Botas Corazón Salvaje|r], |T134588:0|t[|cRXP_LOOT_Falda Corazón Salvaje|r] y |T135032:0|t[|cRXP_LOOT_Bufas Corazón Salvaje|r] para entregar esta misión << Druid
    >>Necesitarás |T132588:0|t[|cRXP_LOOT_Botas de acechabestias|r], |T134583:0|t[|cRXP_LOOT_Pantalones de acechabestias|r] y |T135041:0|t[|cRXP_LOOT_Manto de acechabestias|r] para entregar esta misión << Hunter
    >>Necesitarás |T132536:0|t[|cRXP_LOOT_Botas de magister|r], |T134586:0|t[|cRXP_LOOT_Leotardos de magister|r] y |T135054:0|t[|cRXP_LOOT_Manto de magister|r] para entregar esta misión << Mage
    >>Necesitarás |T132584:0|t[|cRXP_LOOT_Botas Forjaluz|r], |T134584:0|t[|cRXP_LOOT_Quijotes Forjaluz|r] y |T135041:0|t[|cRXP_LOOT_Bufas Forjaluz|r] para entregar esta misión << Paladin
    >>Necesitarás |T132539:0|t[|cRXP_LOOT_Sandalias de devoto|r], |T134588:0|t[|cRXP_LOOT_Saya de devoto|r] y |T135033:0|t[|cRXP_LOOT_Manto de devoto|r] para entregar esta misión << Priest
    >>Necesitarás |T132542:0|t[|cRXP_LOOT_Botas arte sombrío|r], |T134582:0|t[|cRXP_LOOT_Pantalones arte sombrío|r] y |T135038:0|t[|cRXP_LOOT_Bufas arte sombrío|r] para entregar esta misión << Rogue
    >>Necesitarás |T132539:0|t[|cRXP_LOOT_Sandalias calígine|r], |T134588:0|t[|cRXP_LOOT_Leotardos calígine|r] y |T133732:0|t[|cRXP_LOOT_Manto calígine|r] para entregar esta misión << Warlock
    >>Necesitarás |T132584:0|t[|cRXP_LOOT_Botas de valor|r], |T134584:0|t[|cRXP_LOOT_Quijotes de valor|r] y |T135061:0|t[|cRXP_LOOT_Bufas de valor|r] para entregar esta misión << Warrior
    >>Necesitarás |T132592:0|t[|cRXP_LOOT_Botas de elementos|r], |T134583:0|t[|cRXP_LOOT_Falda de elementos|r] y  |T135060:0|t[|cRXP_LOOT_Espaldares de elementos|r] para entregar esta misión << Shaman
    .collect 16715,1,84179,1 << Alliance Druid --Wildheart Boots (x1)
    .collect 16719,1,84179,1 << Alliance Druid --Wildheart Kilt (x1)
    .collect 16718,1,84179,1 << Alliance Druid --Wildheart Spaulders (x1)
    .collect 16675,1,84180,1 << Alliance Hunter --Beaststalker's Boots (x1)
    .collect 16678,1,84180,1 << Alliance Hunter --Beaststalker's Pants (x1)
    .collect 16679,1,84180,1 << Alliance Hunter --Beaststalker's Mantle (x1)
    .collect 16682,1,84181,1 << Alliance Mage --Magister's Boots (x1)
    .collect 16687,1,84181,1 << Alliance Mage --Magister's Leggings (x1)
    .collect 16689,1,84181,1 << Alliance Mage --Magister's Mantle (x1)
    .collect 16725,1,84182,1 << Alliance Paladin --Lightforge Boots (x1)
    .collect 16728,1,84182,1 << Alliance Paladin --Lightforge Legplates (x1)
    .collect 16729,1,84182,1 << Alliance Paladin --Lightforge Spaulders (x1)
    .collect 16691,1,84183,1 << Alliance Priest --Devout Sandals (x1)
    .collect 16694,1,84183,1 << Alliance Priest --Devout Skirt (x1)
    .collect 16695,1,84183,1 << Alliance Priest --Devout Mantle (x1)
    .collect 16711,1,84184,1 << Alliance Rogue --Shadowcraft Boots (x1)
    .collect 16709,1,84184,1 << Alliance Rogue --Shadowcraft Pants (x1)
    .collect 16708,1,84184,1 << Alliance Rogue --Shadowcraft Spaulders (x1)
    .collect 16704,1,84185,1 << Alliance Warlock --Dreadmist Sandals (x1)
    .collect 16699,1,84185,1 << Alliance Warlock --Dreadmist Leggings (x1)
    .collect 16701,1,84185,1 << Alliance Warlock --Dreadmist Mantle (x1)
    .collect 16734,1,84186,1 << Alliance Warrior --Boots of Valor (x1)
    .collect 16732,1,84186,1 << Alliance Warrior --Legplates of Valor (x1)
    .collect 16733,1,84186,1 << Alliance Warrior --Spaulders of Valor (x1)
    .collect 16670,1,97449,1 << Alliance Shaman --Boots of Elements (x1)
    .collect 16668,1,97449,1 << Alliance Shaman --Kilt of Elements (x1)
    .collect 16669,1,97449,1 << Alliance Shaman --Pauldrons of Elements (x1)
    .turnin 84179 >>Entrega la misión La despedida de Anthion << Druid
    .turnin 84180 >>Entrega la misión La despedida de Anthion << Hunter
    .turnin 84181 >>Entrega la misión La despedida de Anthion << Mage
    .turnin 84182 >>Entrega la misión La despedida de Anthion << Paladin
    .turnin 84183 >>Entrega la misión La despedida de Anthion << Priest
    .turnin 84184 >>Entrega la misión La despedida de Anthion << Rogue
    .turnin 84185 >>Entrega la misión La despedida de Anthion << Warlock
    .turnin 84186 >>Entrega la misión La despedida de Anthion << Warrior
    .turnin 97449 >>Entrega la misión La despedida de Anthion << Shaman
    .accept 8960 >>Acepta la misión El triste destino de Bodley
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Viaja a |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    >>Necesitarás |T132542:0|t[|cRXP_LOOT_Botas Corazón Salvaje|r], |T134588:0|t[|cRXP_LOOT_Falda Corazón Salvaje|r] y |T135032:0|t[|cRXP_LOOT_Bufas Corazón Salvaje|r] para entregar esta misión << Druid
    >>Necesitarás |T132588:0|t[|cRXP_LOOT_Botas de acechabestias|r], |T134583:0|t[|cRXP_LOOT_Pantalones de acechabestias|r] y |T135041:0|t[|cRXP_LOOT_Manto de acechabestias|r] para entregar esta misión << Hunter
    >>Necesitarás |T132536:0|t[|cRXP_LOOT_Botas de magister|r], |T134586:0|t[|cRXP_LOOT_Leotardos de magister|r] y |T135054:0|t[|cRXP_LOOT_Manto de magister|r] para entregar esta misión << Mage
    >>Necesitarás |T132539:0|t[|cRXP_LOOT_Sandalias de devoto|r], |T134588:0|t[|cRXP_LOOT_Saya de devoto|r] y |T135033:0|t[|cRXP_LOOT_Manto de devoto|r] para entregar esta misión << Priest
    >>Necesitarás |T132542:0|t[|cRXP_LOOT_Botas arte sombrío|r], |T134582:0|t[|cRXP_LOOT_Pantalones arte sombrío|r] y |T135038:0|t[|cRXP_LOOT_Bufas arte sombrío|r] para entregar esta misión << Rogue
    >>Necesitarás |T132592:0|t[|cRXP_LOOT_Botas de elementos|r], |T134583:0|t[|cRXP_LOOT_Falda de elementos|r] y  |T135060:0|t[|cRXP_LOOT_Espaldares de elementos|r] para entregar esta misión << Shaman
    >>Necesitarás |T132539:0|t[|cRXP_LOOT_Sandalias calígine|r], |T134588:0|t[|cRXP_LOOT_Leotardos calígine|r] y |T133732:0|t[|cRXP_LOOT_Manto calígine|r] para entregar esta misión << Warlock
    >>Necesitarás |T132584:0|t[|cRXP_LOOT_Botas de valor|r], |T134584:0|t[|cRXP_LOOT_Quijotes de valor|r] y |T135061:0|t[|cRXP_LOOT_Bufas de valor|r] para entregar esta misión << Warrior
    >>Necesitarás |T132584:0|t[|cRXP_LOOT_Botas Forjaluz|r], |T134584:0|t[|cRXP_LOOT_Quijotes Forjaluz|r] y |T135041:0|t[|cRXP_LOOT_Bufas Forjaluz|r] para entregar esta misión << Paladin
    .collect 16670,1,84192,1 << Horde Shaman --Boots of Elements (x1)
    .collect 16668,1,84192,1 << Horde Shaman --Kilt of Elements (x1)
    .collect 16669,1,84192,1 << Horde Shaman --Pauldrons of Elements (x1)
    .collect 16715,1,84187,1 << Horde Druid --Wildheart Boots (x1)
    .collect 16719,1,84187,1 << Horde Druid --Wildheart Kilt (x1)
    .collect 16718,1,84187,1 << Horde Druid --Wildheart Spaulders (x1)
    .collect 16675,1,84188,1 << Horde Hunter --Beaststalker's Boots (x1)
    .collect 16678,1,84188,1 << Horde Hunter --Beaststalker's Pants (x1)
    .collect 16679,1,84188,1 << Horde Hunter --Beaststalker's Mantle (x1)
    .collect 16682,1,84189,1 << Horde Mage --Magister's Boots (x1)
    .collect 16687,1,84189,1 << Horde Mage --Magister's Leggings (x1)
    .collect 16689,1,84189,1 << Horde Mage --Magister's Mantle (x1)
    .collect 16691,1,84190,1 << Horde Priest --Devout Sandals (x1)
    .collect 16694,1,84190,1 << Horde Priest --Devout Skirt (x1)
    .collect 16695,1,84190,1 << Horde Priest --Devout Mantle (x1)
    .collect 16711,1,84191,1 << Horde Rogue --Shadowcraft Boots (x1)
    .collect 16709,1,84191,1 << Horde Rogue --Shadowcraft Pants (x1)
    .collect 16708,1,84191,1 << Horde Rogue --Shadowcraft Spaulders (x1)
    .collect 16704,1,84193,1 << Horde Warlock --Dreadmist Sandals (x1)
    .collect 16699,1,84193,1 << Horde Warlock --Dreadmist Leggings (x1)
    .collect 16701,1,84193,1 << Horde Warlock --Dreadmist Mantle (x1)
    .collect 16734,1,84194,1 << Horde Warrior --Boots of Valor (x1)
    .collect 16732,1,84194,1 << Horde Warrior --Legplates of Valor (x1)
    .collect 16733,1,84194,1 << Horde Warrior --Spaulders of Valor (x1)
    .collect 16725,1,97413,1 << Horde Paladin --Lightforge Boots (x1)
    .collect 16728,1,97413,1 << Horde Paladin --Lightforge Legplates (x1)
    .collect 16729,1,97413,1 << Horde Paladin --Lightforge Spaulders (x1)
    .turnin 84192 >>Entrega la misión La despedida de Anthion << Shaman
    .turnin 84187 >>Entrega la misión La despedida de Anthion << Druid
    .turnin 84188 >>Entrega la misión La despedida de Anthion << Hunter
    .turnin 84189 >>Entrega la misión La despedida de Anthion << Mage
    .turnin 84190 >>Entrega la misión La despedida de Anthion << Priest
    .turnin 84191 >>Entrega la misión La despedida de Anthion << Rogue
    .turnin 84193 >>Entrega la misión La despedida de Anthion << Warlock
    .turnin 84194 >>Entrega la misión La despedida de Anthion << Warrior
    .turnin 97413 >>Entrega la misión La despedida de Anthion << Paladin
    .accept 8960 >>Acepta la misión El triste destino de Bodley
    .target Mokvar

]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group RestedXP Guías de Contenido de Nivel Máximo
#subgroup Guía del conjunto Cuoroferal << Druid
#subgroup Guía del conjunto Maestro de bestias << Hunter
#subgroup Guía del conjunto Atavío de hechicero << Mage
#subgroup Guía del conjunto Forjaalma << Paladin
#subgroup Guía del conjunto Mantoscuro << Rogue
#subgroup Guía del conjunto Los Cinco Truenos << Shaman
#subgroup Guía del conjunto Brumamorta << Warlock
#subgroup Guía del conjunto Heroísmo << Warrior
#subgroup Guía del conjunto Virtuoso << Priest
#name Parte 4: Casco y Pechera
#guideKind gearset
#guideIcon rxp-icon-quest


step
    #optional
    +|cRXP_WARN_Debes completar la Parte 3: Pantalones, Hombreras y Botas antes de comenzar esta parte de la guía|r
    .isQuestAvailable 84179 << Alliance Druid
    .isQuestAvailable 84180 << Alliance Hunter
    .isQuestAvailable 84181 << Alliance Mage
    .isQuestAvailable 84182 << Alliance Paladin
    .isQuestAvailable 84183 << Alliance Priest
    .isQuestAvailable 84184 << Alliance Rogue
    .isQuestAvailable 84185 << Alliance Warlock
    .isQuestAvailable 84186 << Alliance Warrior
    .isQuestAvailable 97449 << Alliance Shaman
    .isQuestAvailable 84192 << Horde Shaman
    .isQuestAvailable 84187 << Horde Druid
    .isQuestAvailable 84188 << Horde Hunter
    .isQuestAvailable 84189 << Horde Mage
    .isQuestAvailable 84190 << Horde Priest
    .isQuestAvailable 84191 << Horde Rogue
    .isQuestAvailable 84193 << Horde Warlock
    .isQuestAvailable 84194 << Horde Warrior
    .isQuestAvailable 97413 << Horde Paladin
step
    >>Obtén la |T133129:0|t[|cRXP_LOOT_Capucha Corazón Salvaje|r]. La suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Druid
    >>Obtén el |T133126:0|t[|cRXP_LOOT_Almete de acechabestias|r]. Lo suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Hunter
    >>Obtén el |T133076:0|t[|cRXP_LOOT_Yelmo Forjaluz|r]. Lo suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Paladin
    >>Obtén la |T132767:0|t[|cRXP_LOOT_Corona de devoto|r]. Lo suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Priest
    >>Obtén el |T133143:0|t[|cRXP_LOOT_Almete arte sombrío|r]. Lo suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Rogue
    >>Obtén el |T133072:0|t[|cRXP_LOOT_Almófar de elementos|r]. Lo suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Shaman
    >>Obtén la |T133131:0|t[|cRXP_LOOT_Máscara calígine|r]. Lo suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Warlock
    >>Obtén el |T133070:0|t[|cRXP_LOOT_Yelmo de valor|r]. Lo suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Warrior
    >>Obtén la |T132768:0|t[|cRXP_LOOT_Corona de magister|r]. Lo suelta el |cRXP_ENEMY_Maestro oscuro Gandling|r en |cFFfa9602Scholomance|r << Mage
    >>|cRXP_WARN_Como alternativa, cómpralos a |cRXP_FRIENDLY_Pix Xizzix|r en Bahía del Botín a cambio de|r |T133799:0|t[|cRXP_FRIENDLY_Real de Minahonda deslustrado|r] << sod
    .collect 16727,1,84198,1 << Alliance Paladin --Lightforge Helm (x1)
    .collect 16720,1,84195,1 << Alliance Druid --Wildheart Cowl (x1)
    .collect 16677,1,84196,1 << Alliance Hunter --Beaststalker's Cap (x1)
    .collect 16693,1,84199,1 << Alliance Priest --Devout Crown (x1)
    .collect 16707,1,84200,1 << Alliance Rogue --Shadowcraft Cap (x1)
    .collect 16698,1,84201,1 << Alliance Warlock --Dreadmist Mask (x1)
    .collect 16731,1,84202,1 << Alliance Warrior --Helm of Valor (x1)
    .collect 16686,1,84197,1 << Alliance Mage --Magister's Crown (x1)
    .collect 16667,1,97450,1 << Alliance Shaman --Coif of Elements (x1)
    .collect 16720,1,84203,1 << Horde Druid --Wildheart Cowl (x1)
    .collect 16677,1,84204,1 << Horde Hunter --Beaststalker's Cap (x1)
    .collect 16693,1,84206,1 << Horde Priest --Devout Crown (x1)
    .collect 16707,1,84207,1 << Horde Rogue --Shadowcraft Cap (x1)
    .collect 16667,1,84208,1 << Horde Shaman --Coif of Elements (x1)
    .collect 16698,1,84209,1 << Horde Warlock --Dreadmist Mask (x1)
    .collect 16731,1,84210,1 << Horde Warrior --Helm of Valor (x1)
    .collect 16686,1,84205,1 << Horde Mage --Magister's Crown (x1)
    .collect 16727,1,97414,1 << Horde Paladin --Lightforge Helm (x1)
    .equip 1,16727 << Paladin
    .equip 1,16720 << Druid
    .equip 1,16677 << Hunter
    .equip 1,16693 << Priest
    .equip 1,16707 << Rogue
    .equip 1,16698 << Warlock
    .equip 1,16731 << Warrior
    .equip 1,16686 << Mage
    .equip 1,16667 << Shaman
step
    >>Obtén el |T132741:0|t[|cRXP_LOOT_Jubón Corazón Salvaje|r]. Lo suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Druid
    >>Obtén la |T132625:0|t[|cRXP_LOOT_Guerrera de acechabestias|r]. La suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Hunter
    >>Obtén la |T132738:0|t[|cRXP_LOOT_Coraza Forjaluz|r]. Lo suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Paladin
    >>Obtén la |T132652:0|t[|cRXP_LOOT_Toga de devoto|r]. La suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Priest
    >>Obtén la |T132722:0|t[|cRXP_LOOT_Guerrera arte sombrío|r]. La suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Rogue
    >>Obtén el |T132633:0|t[|cRXP_LOOT_Jubón de elementos|r]. Lo suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Shaman
    >>Obtén la |T132690:0|t[|cRXP_LOOT_Toga calígine|r]. La suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Warlock
    >>Obtén la |T132738:0|t[|cRXP_LOOT_Coraza de valor|r]. La suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Warrior
    >>Obtén las |T132666:0|t[|cRXP_LOOT_Togas de magister|r]. Las suelta el |cRXP_ENEMY_General Drakkisath|r en |cFFfa9602Cumbre de Roca Negra Superior|r << Mage
    >>|cRXP_WARN_Como alternativa, cómpralos a |cRXP_FRIENDLY_Pix Xizzix|r en Bahía del Botín a cambio de|r |T133799:0|t[|cRXP_FRIENDLY_Real de Minahonda deslustrado|r] << sod
    .collect 16726,1,84198,1 << Alliance Paladin --Lightforge Breastplate (x1)
    .collect 16706,1,84195,1 << Alliance Druid --Wildheart Vest (x1)
    .collect 16674,1,84196,1 << Alliance Hunter --Beaststalker's Tunic (x1)
    .collect 16690,1,84199,1 << Alliance Priest --Devout Robe (x1)
    .collect 16721,1,84200,1 << Alliance Rogue --Shadowcraft Tunic (x1)
    .collect 16700,1,84201,1 << Alliance Warlock --Dreadmist Robe (x1)
    .collect 16730,1,84202,1 << Alliance Warrior --Breastplate of Valor (x1)
    .collect 16688,1,84197,1 << Alliance Mage --Magister's Robes (x1)
    .collect 16666,1,97450,1 << Alliance Shaman --Vest of Elements (x1)
    .collect 16706,1,84203,1 << Horde Druid --Wildheart Vest (x1)
    .collect 16674,1,84204,1 << Horde Hunter --Beaststalker's Tunic (x1)
    .collect 16690,1,84206,1 << Horde Priest --Devout Robe (x1)
    .collect 16721,1,84207,1 << Horde Rogue --Shadowcraft Tunic (x1)
    .collect 16666,1,84208,1 << Horde Shaman --Vest of Elements (x1)
    .collect 16700,1,84209,1 << Horde Warlock --Dreadmist Robe (x1)
    .collect 16730,1,84210,1 << Horde Warrior --Breastplate of Valor (x1)
    .collect 16688,1,84205,1 << Horde Mage --Magister's Robes (x1)
    .collect 16726,1,97414,1 << Horde Paladin --Lightforge Breastplate (x1)
    .equip 5,16726 << Paladin
    .equip 5,16706 << Druid
    .equip 5,16674 << Hunter
    .equip 5,16690 << Priest
    .equip 5,16721 << Rogue
    .equip 5,16700 << Warlock
    .equip 5,16730 << Warrior
    .equip 5,16688 << Mage
    .equip 5,16666 << Shaman
step << Alliance
    #completewith next
    .zone Ironforge >>Viaja a |cFFfa9602Forjaz|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    .accept 8960 >>Acepta la misión El triste destino de Bodley
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Viaja a |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    .accept 8960 >>Acepta la misión El triste destino de Bodley
    .target Mokvar
step
    >>|cRXP_BUY_Reúne los siguientes objeto|r:
    >>|cRXP_WARN_Al menos un|r |T132873:0|t[Fragmento luminoso grande]
    >>|cRXP_WARN_Un|r |T134821:0|t[Frasco de poder supremo]
    >>|cRXP_WARN_Cómpralo en la casa de subastas si es posible|r
    .collect 14344,1,8961,1 --Large Brilliant Shard (x1)
    .collect 13512,1,8994,1 --Flask of Supreme Power (x1)
step
    .reputation 529,honored >>|cRXP_WARN_Consigue reputación honorable con El Alba Argenta|r
step << Alliance
    #completewith next
    .subzone 3197 >>Viaja al Campamento del Orvallo en |cFFfa9602Tierras de la Peste del Oeste|r
step << Alliance
    .goto 1422/0,-1425.45,966.98--c:Western Plaguelands,42.84,83.71
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con el |cRXP_FRIENDLY_Intendente Argenta Chispillo|r
    >>|cRXP_BUY_Compra un|r |T133879:0|t[Blandón sacralizado] |cRXP_BUY_a este vendedor|r
    >>|cRXP_WARN_Esto cuesta 120 de oro|r
    .collect 22014,1,8961,1 --Hallowed Brazier (x1)
    .target Argent Quartermaster Lightspark
step << Horde
    #completewith next
    .subzone 2268 >>Viaja a la Capilla de la Esperanza de la Luz en |cFFfa9602Tierras de la Peste del Este|r
step << Horde
    .goto 1423/0,-5345.18,2251.25--c:Eastern Plaguelands,81.63,60.00
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con la |cRXP_FRIENDLY_Intendente Miranda Cerrobrecha|r
    >>|cRXP_BUY_Compra un|r |T133879:0|t[Blandón sacralizado] |cRXP_BUY_a esta vendedora|r
    >>|cRXP_WARN_Esto cuesta 120 de oro|r
    .collect 22014,1,8961,1 --Hallowed Brazier (x1)
    .target Quartermaster Miranda Breechlock
step
    #completewith next
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8960 >>Entrega la misión El triste destino de Bodley
    .accept 8961 >>Acepta la misión Tres reyes de Fuego
    .target Bodley
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entra en Cumbre de Roca Negra Superior
    >>|cRXP_WARN_Esta es una mazmorra de 10 jugadores. Tú o alguien en tu grupo debe tener el|r |T133343:0|t[|cRXP_LOOT_Sello de ascensión|r] |cRXP_WARN_para poder entrar en Cumbre de Roca Negra Superior|r
step
    >>Mata al |cRXP_ENEMY_Piroguardia Brasadivino|r. Despójalo para obtener el |cRXP_LOOT_Ascua del Brasadivino|r
    >>|cRXP_WARN_Este es el primer jefe en|r |cFFfa9602Cumbre de Roca Negra Superior|r
    .complete 8961,2 --Ember of Emberseer (x1)
    .mob Pyroguard Emberseer
step
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entra en Profundidades de Roca Negra
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
step
    >>Mata a |cRXP_ENEMY_Lord Incendius|r. Despójalo para obtener la |cRXP_LOOT_Incendicita de Lord Incendius|r
    .complete 8961,1 --Incendicite of Incendius (x1)
    .mob Lord Incendius
step
    #completewith next
    .zone Burning Steppes >>Viaja a |cFFfa9602Las Estepas Ardientes|r
step
    .goto 1428/0,-2426.500,-8329.200,30,0
    .goto 1428/0,-2392.500,-8377.000
    >>Haz clic en el |cRXP_PICK_Forgotten Brasero|r en la cueva
    >>Mata a |cRXP_ENEMY_Executor Asharell|r (62 elite) al aparecer. Despójalo para obtener la |cRXP_LOOT_Ash of Asharell|r
    >>|cRXP_WARN_Se recomienda hacer esto en un grupo de al menos 3 jugadores|r
    .complete 8961,3 --Ash of Asharell (x1)
    .mob Executor Asharell
step << skip
    #completewith DukeofCynders
    .zone Silithus >>Viaja a |cFFfa9602Silithus|r
step << skip
    #loop
    .goto 1451/1,1203.03,-7036.63,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,0--c:Silithus,20.47,86.11
    .goto 1451/1,1203.03,-7036.63,80,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,80,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,80,0--c:Silithus,20.47,86.11
    >>Mata a los miembros |cRXP_ENEMY_Crepuscular|r en |cFFfa9602Silithus|r. Despójalos para obtener su conjunto de |T132658:0|t[|cRXP_FRIENDLY_Cultor Crepuscular|r]
    >>|cRXP_WARN_Vas a necesitar varios conjuntos de|r |T132658:0|t[|cRXP_FRIENDLY_Cultor Crepuscular|r] |cRXP_WARN_. Se recomienda que tu grupo tenga al menos 5 conjuntos|r
    >>|cRXP_WARN_Como alternativa, cómpralos en la Casa de Subastas|r
    .collect 20407,1,8961,1 --Twilight Cultist Robe (x1)
    .collect 20406,1,8961,1 --Twilight Cultist Mantle (x1)
    .collect 20408,1,8961,1 --Twilight Cultist Cowl (x1)
    .mob Twilight Marauder
    .mob Twilight Marauder Morna
    .mob Twilight Avenger
    .mob Twilight Geolord
    .mob Twilight Stonecaller
    .mob Twilight Overlord
    .mob Twilight Flamereaver
    .mob Twilight Master
step << skip
    .reputation 609,friendly >>Consigue reputación amistoso con el Círculo Cenarion
    >>|cRXP_WARN_Mata miembros |cRXP_ENEMY_Crepuscular|r o completa las misiones del Círculo Cenarion en Silithus para obtener reputación|r
step << skip
    .goto 1451/1,843.90,-6838.02--c:Silithus,48.62,37.87
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Huum Ferocrín|r
    .accept 8331 >>Acepta la misión Aurel Hojaurea
    .target Huum Wildmane
    .itemcount 20422,<1
step << skip
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Aurel Hojaurea|r
    .turnin 8331 >>Entrega la misión Aurel Hojaurea
    .accept 8332 >>Acepta la misión Los Duques del Consejo
    .target Aurel Goldleaf
    .itemcount 20422,<1
step << skip
    .goto 1451/1,1203.03,-7036.63--c:Silithus,38.31,46.42
    .goto 1451/1,1203.03,-7036.63,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,0--c:Silithus,20.47,86.11
    >>Viaja a una |cRXP_PICK_Piedra de viento inferior|r en uno de los tres campamentos |cRXP_ENEMY_Crepuscular|r . Están marcados en tu mapa
    >>Invoca a los |cRXP_ENEMY_Templarios|r y mátalos. Despójalos para obtener sus |T133438:0|t[|cRXP_LOOT_Blasones abisales|r]
    >>|cRXP_WARN_Tú o alguien de vuestro grupo debe equipar un conjunto de|r |T132658:0|t[|cRXP_FRIENDLY_Cultor Crepuscular|r] |cRXP_WARN_cada vez para invocar a un|r |cRXP_ENEMY_Templario|r
    .collect 20513,3 --Abyssal Crest (x3)
    .itemcount 20422,<1
    .mob Earthen Templar
    .mob Crimson Templar
    .mob Hoary Templar
    .mob Azure Templar
step << skip
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Aurel Hojaurea|r
    .turnin 8332 >>Entrega la misión Los Duques del Consejo
    .target Aurel Goldleaf
    .itemcount 20513,3
step << skip
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Aurel Hojaurea|r
    .turnin 8333 >>Entrega la misión Medallón de estatus
    .target Aurel Goldleaf
    .itemcount 20513,3
step << skip
    #label DukeofCynders
    .goto 1451/1,1225.33,-6999.23--c:Silithus,37.67,44.81
    .goto 1451/1,1225.33,-6999.23,0--c:Silithus,37.67,44.81
    .goto 1451/1,1675.72,-6717.46,0--c:Silithus,24.74,32.68
    .goto 1451/1,1936.97,-7927.01,0--c:Silithus,17.24,84.75
    >>Viaja a una |cRXP_PICK_Piedra de viento|r en uno de los tres campamentos |cRXP_ENEMY_Crepuscular|r . Están marcados en tu mapa
    >>Invoca a los |cRXP_ENEMY_Duques|r hasta que aparezca el |cRXP_ENEMY_Duque de las Brasas|r |cRXP_WARN_(25% probabilidad de aparición)|r. Mata al Duque de las Brasas y despójalo para obtener el |cRXP_LOOT_Rescoldo de las brasas|r
    >>|cRXP_WARN_Tú o alguien en tu grupo debe tener un|r |T133281:0|t[|cRXP_LOOT_Medallón de estatus de cultor Crepuscular|r] |cRXP_WARN_y debe equiparse un conjunto|r |T132658:0|t[|cRXP_FRIENDLY_Cultor Crepuscular|r] |cRXP_WARN_cada vez para invocar a un nuevo|r |cRXP_ENEMY_Duque|r
    >>|cRXP_WARN_Posiblemente necesites conseguir más|r |T133281:0|t[|cRXP_LOOT_Medallones de estatus de cultor Crepuscular|r] |cRXP_WARN_y conjuntos de|r |T132658:0|t[|cRXP_FRIENDLY_Cultor Crepuscular|r] |cRXP_WARN_si tienes mala suerte|r
    .complete 8961,3 --Cinder of Cynders (x1)
    .mob The Duke of Cynders
step
    #completewith next
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8961 >>Entrega la misión Tres reyes de Fuego
    .acceptmultiple 8962,8963,8964,8965 >>Acepta la misión Componentes importantes
    .target Bodley
step
    #completewith next
    .subzone 2744 >>Viaja a Colmen'Regal en |cFFfa9602Silithus|r
    .isOnQuest 8962
step
    #loop
    .goto 1451/1,594.84,-7624.10,0--c:Silithus,55.77,71.71
    .goto 1451/1,415.45,-7864.05,0--c:Silithus,60.92,82.04
    .goto 1451/1,432.52,-8044.31,0--c:Silithus,60.43,89.80
    .goto 1451/1,566.98,-7973.23,0--c:Silithus,56.57,86.74
    .goto 1451/1,637.34,-7882.64,0--c:Silithus,54.55,82.84
    .goto 1451/1,594.84,-7624.10,70,0--c:Silithus,55.77,71.71
    .goto 1451/1,415.45,-7864.05,70,0--c:Silithus,60.92,82.04
    .goto 1451/1,432.52,-8044.31,70,0--c:Silithus,60.43,89.80
    .goto 1451/1,566.98,-7973.23,70,0--c:Silithus,56.57,86.74
    .goto 1451/1,637.34,-7882.64,70,0--c:Silithus,54.55,82.84
    >>Mata a los enemigos |cRXP_ENEMY_Colmen'Regal|r (élites). Despójalos para obtener los |cRXP_LOOT_Restos druidas|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8962,1 --Druidical Remains (x1)
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .isOnQuest 8962
step
    #completewith next
    .subzone 2249 >>Viaja al Cañón Levescarcha en |cFFfa9602Cuna del Invierno|r
    .isOnQuest 8963
step
    #loop
    .goto 1452/1,-4678.91,5302.36,0--c:Winterspring,61.44,68.26
    .goto 1452/1,-4551.11,5346.85,60,0--c:Winterspring,59.64,67.32
    .goto 1452/1,-4678.91,5302.36,60,0--c:Winterspring,61.44,68.26
    .goto 1452/1,-4833.69,5253.13,60,0--c:Winterspring,63.62,69.30
    .goto 1452/1,-4678.91,5302.36,60,0--c:Winterspring,61.44,68.26
    .goto 1452/1,-4551.11,5346.85,60,0--c:Winterspring,59.64,67.32
    .goto 1452/1,-4590.16,5458.56,60,0--c:Winterspring,60.19,64.96
    .goto 1452/1,-4864.93,5371.47,60,0--c:Winterspring,64.06,66.80
    .goto 1452/1,-4989.18,5260.23,60,0--c:Winterspring,65.81,69.15
    .goto 1452/1,-4938.77,5122.02,60,0--c:Winterspring,65.10,72.07
    .goto 1452/1,-4683.17,5095.04,60,0--c:Winterspring,61.50,72.64
    .goto 1452/1,-4548.27,5232.31,60,0--c:Winterspring,59.60,69.74
    .goto 1452/1,-4448.87,5334.07,60,0--c:Winterspring,58.20,67.59
    >>Mata |cRXP_ENEMY_Gigantes Machacahielo|r y |cRXP_ENEMY_Valedores Machacahielo|r (élite). Despójalos para obtener la |cRXP_LOOT_Reliquia de Aldea Brisaestelar|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8963,1 --Starbreeze Village Relic (x1)
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .isOnQuest 8963
step
    #completewith next
    .subzone 2266 >>Viajar a Mano de Tyr en |cFFfa9602Tierras de la Peste del Este|r
    .isOnQuest 8964
step
    #loop
    .goto 1423/0,-5443.50,1647.75,0--c:Eastern Plaguelands,84.17,83.38
    .goto 1423/0,-5443.50,1647.75,60,0--c:Eastern Plaguelands,84.17,83.38
    .goto 1423/0,-5529.43,1609.55,20,0--c:Eastern Plaguelands,86.39,84.86
    .goto 1423/0,-5566.98,1591.22,15,0--c:Eastern Plaguelands,87.36,85.57
    .goto 1423/0,-5484.53,1559.47,30,0--c:Eastern Plaguelands,85.23,86.80
    .goto 1423/0,-5559.23,1544.25,30,0--c:Eastern Plaguelands,87.16,87.39
    .goto 1423/0,-5528.27,1662.72,30,0--c:Eastern Plaguelands,86.36,82.80
    .goto 1423/0,-5579.75,1703.25,40,0--c:Eastern Plaguelands,87.69,81.23
    >>Mata |cRXP_ENEMY_Pretorianos Escarlata|r (élite). Despójalos para obtener la |cRXP_ENEMY_Espada luminosa de zelote|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8964,1 --Brilliant Sword of Zealotry (x1)
    .mob Scarlet Praetorian
    .isOnQuest 8964
step
    #completewith next
    .goto 1424/0,437.23,-1240.96--c:Hillsbrad Foothills,19.67,76.92
    .subzone 896 >>Viaja a la Isla del Purgatorio en |cFFfa9602Laderas de Trabalomas|r I
    .isOnQuest 8965
step
    #loop
    .goto 1424/0,563.63,-1336.75,0--c:Hillsbrad Foothills,15.72,81.41
    .goto 1424/0,437.23,-1240.96,30,0--c:Hillsbrad Foothills,19.67,76.92
    .goto 1424/0,570.67,-1256.32,30,0--c:Hillsbrad Foothills,15.50,77.64
    .goto 1424/0,645.55,-1339.31,30,0--c:Hillsbrad Foothills,13.16,81.53
    .goto 1424/0,601.71,-1399.04,30,0--c:Hillsbrad Foothills,14.53,84.33
    .goto 1424/0,550.19,-1394.77,30,0--c:Hillsbrad Foothills,16.14,84.13
    .goto 1424/0,527.79,-1338.24,30,0--c:Hillsbrad Foothills,16.84,81.48
    .goto 1424/0,563.63,-1336.75,40,0--c:Hillsbrad Foothills,15.72,81.41
    >>Mata |cRXP_ENEMY_Fantasmas|r (élite) en la isla. Despójalos para obtener |cRXP_LOOT_Cenizas de alma del Desterrado|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8965,1 --Soul Ashes of the Banished (x1)
    .mob Cursed Paladin
    .mob Writhing Mage
    .mob Condemned Acolyte
    .mob Condemned Monk
    .mob Cursed Justicar
    .isOnQuest 8965
step
    #completewith LeftPiecePU
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8962 >>Entrega la misión Componentes importantes
    .target Bodley
    .isQuestComplete 8962
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8963 >>Entrega la misión Componentes importantes
    .target Bodley
    .isQuestComplete 8963
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8964 >>Entrega la misión Componentes importantes
    .target Bodley
    .isQuestComplete 8964
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8965 >>Entrega la misión Componentes importantes
    .target Bodley
    .isQuestComplete 8965
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Acepta la misión La parte izquierda del amuleto de Lord Valthalak
    .target Bodley
    .isQuestTurnedIn 8962
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Acepta la misión La parte izquierda del amuleto de Lord Valthalak
    .target Bodley
    .isQuestTurnedIn 8963
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Acepta la misión La parte izquierda del amuleto de Lord Valthalak
    .target Bodley
    .isQuestTurnedIn 8964
step
    #label LeftPiecePU
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Acepta la misión La parte izquierda del amuleto de Lord Valthalak
    .target Bodley
    .isQuestTurnedIn 8965
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entra en Cumbre de Roca Negra
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
    .isOnQuest 8966
step
    >>Mata a |cRXP_ENEMY_Mor Pezuña Gris|r. Despójalo para obtener la |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de Lord Valthalak|r]
    .use 22049 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala del|r |cRXP_ENEMY_Maestro de guerra Voone|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Mor Pezuña Gris|r
    .complete 8966,1 --Mor Grayhoof Slain (x1)
    .complete 8966,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob War Master Voone
    .mob Mor Grayhoof
    .isOnQuest 8966
step
    #completewith next
    .zone Feralas >>Viaja a |cFFfa9602Feralas|r
    .subzoneskip 2557
    .isOnQuest 8967
step
    #completewith next
    .goto 1464/1,299.34,-3937.59,20 >>Entra por la entrada este de La Masacre--c:Kalimdor,43.84,67.41
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
    .isOnQuest 8967
step
    >>Mata a |cRXP_ENEMY_Isalien|r. Despójala para obtener la |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de Lord Valthalak|r]
    .use 22050 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala de|r|cRXP_ENEMY_Alzzin el Formaferal|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Isalien|r
    .complete 8967,1 --Isalien slain (x1)
    .complete 8967,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Alzzin the Wildshaper
    .mob Isalien
    .isOnQuest 8967
step
    #completewith next
    .zone Eastern Plaguelands >>Viaja a |cFFfa9602Tierras de la Peste del Este|r
    .subzoneskip 2017
    .isOnQuest 8968
step
    #completewith next
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    .subzone 2017 >>Entra en Stratholme
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
    .isOnQuest 8968
step
    >>Mata a |cRXP_ENEMY_Jarien|r y a |cRXP_ENEMY_Sothos|r. Despójalos para obtener la |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de Lord Valthalak|r]
    .use 22051 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala de|r |cRXP_ENEMY_Balnazzar|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Jarien|r |cRXP_WARN_y a|r |cRXP_ENEMY_Sothos|r
    .complete 8968,1 --Jarien slain (x1)
    .complete 8968,2 --Sothos slain (x1)
    .complete 8968,3 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Balnazzara
    .mob Jarien
    .mob Sothos
    .isOnQuest 8968
step
    #completewith next
    .zone Western Plaguelands >>Viaja a |cFFfa9602Tierras de la Peste del Oeste|r
    .subzoneskip 2057
    .isOnQuest 8969
step
    #completewith next
    .goto 1463/0,-1580.92,60.41--c:Eastern Kingdoms,52.75,26.41
    .subzone 2057 >>Entra en Scholomance
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
    .isOnQuest 8969
step
    >>Mata a |cRXP_ENEMY_Kormok|r. Despójalo para obtener la |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de Lord Valthalak|r]
    .use 22052 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala de|r |cRXP_ENEMY_Ras Murmuhielo|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Kormok|r
    .complete 8969,1 --Kormok slain (x1)
    .complete 8969,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Ras Frostwhisper
    .mob Kormok
    .isOnQuest 8969
step
    #completewith AlcazIslandPU
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8966 >>Entrega la misión La parte izquierda del amuleto de Lord Valthalak
    .accept 8970 >>Acepta la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
    .isQuestComplete 8966
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8967 >>Entrega la misión La parte izquierda del amuleto de Lord Valthalak
    .accept 8970 >>Acepta la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
    .isQuestComplete 8967
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8968 >>Entrega la misión La parte izquierda del amuleto de Lord Valthalak
    .accept 8970 >>Acepta la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
    .isQuestComplete 8968
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8969 >>Entrega la misión La parte izquierda del amuleto de Lord Valthalak
    .accept 8970 >>Acepta la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
    .isQuestComplete 8969
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Acepta la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
    .isQuestTurnedIn 8966
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Acepta la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
    .isQuestTurnedIn 8967
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Acepta la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
    .isQuestTurnedIn 8968
step
    #label AlcazIslandPU
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Acepta la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
    .isQuestTurnedIn 8969
step
    #completewith next
    .goto 1445/1,-4768.65,-2673.13--c:Dustwallow Marsh,72.26,18.28
    .subzone 2079 >>Viaja a la Isla de Alcaz en |cFFfa9602Marjal Revolcafango|r
step
    #loop
    .goto 1445/1,-5012.77,-2671.73,0--c:Dustwallow Marsh,76.91,18.24
    .goto 1445/1,-4879.95,-2662.98,50,0--c:Dustwallow Marsh,74.38,17.99
    .goto 1445/1,-4906.72,-2547.13,50,0--c:Dustwallow Marsh,74.89,14.68
    .goto 1445/1,-4879.95,-2662.98,50,0--c:Dustwallow Marsh,74.38,17.99
    .goto 1445/1,-5012.77,-2671.73,50,0--c:Dustwallow Marsh,76.91,18.24
    .goto 1445/1,-4994.40,-2808.58,50,0--c:Dustwallow Marsh,76.56,22.15
    .goto 1445/1,-4938.22,-2794.58,50,0--c:Dustwallow Marsh,75.49,21.75
    >>Mata a los |cRXP_ENEMY_Naga Strashaz|r (élite). Despójalos para obtener su |cRXP_LOOT_Kelp de sangre|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8970,1 --Bloodkelp (x20)
    .mob Strashaz Warrior
    .mob Strashaz Myrmidon
    .mob Strashaz Siren
    .mob Strashaz Sorceress
    .mob Strashaz Serpent Guard
step
    #completewith next
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8970 >>Entrega la misión En tu destino veo la Isla de Alcaz...
    .target Bodley
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8985,8986,8987,8988 >>Acepta la misión Más componentes importantes
    .target Bodley
    .isQuestTurnedIn 8970
step
    #completewith next
    .subzone 2744 >>Viaja a Colmen'Regal en |cFFfa9602Silithus|r
    .isOnQuest 8986
step
    #loop
    .goto 1451/1,594.84,-7624.10,0--c:Silithus,55.77,71.71
    .goto 1451/1,415.45,-7864.05,0--c:Silithus,60.92,82.04
    .goto 1451/1,432.52,-8044.31,0--c:Silithus,60.43,89.80
    .goto 1451/1,566.98,-7973.23,0--c:Silithus,56.57,86.74
    .goto 1451/1,637.34,-7882.64,0--c:Silithus,54.55,82.84
    .goto 1451/1,594.84,-7624.10,70,0--c:Silithus,55.77,71.71
    .goto 1451/1,415.45,-7864.05,70,0--c:Silithus,60.92,82.04
    .goto 1451/1,432.52,-8044.31,70,0--c:Silithus,60.43,89.80
    .goto 1451/1,566.98,-7973.23,70,0--c:Silithus,56.57,86.74
    .goto 1451/1,637.34,-7882.64,70,0--c:Silithus,54.55,82.84
    >>Mata a los enemigos |cRXP_ENEMY_Colmen'Regal|r (élites). Despójalos para obtener los |cRXP_LOOT_Restos druidas|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8986,1 --Druidical Remains (x1)
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .isOnQuest 8986
step
    #completewith next
    .subzone 2249 >>Viaja al Cañón Levescarcha en |cFFfa9602Cuna del Invierno|r
    .isOnQuest 8985
step
    #loop
    .goto 1452/1,-4678.91,5302.36,0--c:Winterspring,61.44,68.26
    .goto 1452/1,-4551.11,5346.85,60,0--c:Winterspring,59.64,67.32
    .goto 1452/1,-4678.91,5302.36,60,0--c:Winterspring,61.44,68.26
    .goto 1452/1,-4833.69,5253.13,60,0--c:Winterspring,63.62,69.30
    .goto 1452/1,-4678.91,5302.36,60,0--c:Winterspring,61.44,68.26
    .goto 1452/1,-4551.11,5346.85,60,0--c:Winterspring,59.64,67.32
    .goto 1452/1,-4590.16,5458.56,60,0--c:Winterspring,60.19,64.96
    .goto 1452/1,-4864.93,5371.47,60,0--c:Winterspring,64.06,66.80
    .goto 1452/1,-4989.18,5260.23,60,0--c:Winterspring,65.81,69.15
    .goto 1452/1,-4938.77,5122.02,60,0--c:Winterspring,65.10,72.07
    .goto 1452/1,-4683.17,5095.04,60,0--c:Winterspring,61.50,72.64
    .goto 1452/1,-4548.27,5232.31,60,0--c:Winterspring,59.60,69.74
    .goto 1452/1,-4448.87,5334.07,60,0--c:Winterspring,58.20,67.59
    >>Mata |cRXP_ENEMY_Gigantes Machacahielo|r y |cRXP_ENEMY_Valedores Machacahielo|r (élite). Despójalos para obtener la |cRXP_LOOT_Reliquia de Aldea Brisaestelar|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8985,1 --Starbreeze Village Relic (x1)
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .isOnQuest 8985
step
    #completewith next
    .subzone 2266 >>Viajar a Mano de Tyr en |cFFfa9602Tierras de la Peste del Este|r
    .isOnQuest 8987
step
    #loop
    .goto 1423/0,-5443.50,1647.75,0--c:Eastern Plaguelands,84.17,83.38
    .goto 1423/0,-5443.50,1647.75,60,0--c:Eastern Plaguelands,84.17,83.38
    .goto 1423/0,-5529.43,1609.55,20,0--c:Eastern Plaguelands,86.39,84.86
    .goto 1423/0,-5566.98,1591.22,15,0--c:Eastern Plaguelands,87.36,85.57
    .goto 1423/0,-5484.53,1559.47,30,0--c:Eastern Plaguelands,85.23,86.80
    .goto 1423/0,-5559.23,1544.25,30,0--c:Eastern Plaguelands,87.16,87.39
    .goto 1423/0,-5528.27,1662.72,30,0--c:Eastern Plaguelands,86.36,82.80
    .goto 1423/0,-5579.75,1703.25,40,0--c:Eastern Plaguelands,87.69,81.23
    >>Mata |cRXP_ENEMY_Pretorianos Escarlata|r (élite). Despójalos para obtener la |cRXP_ENEMY_Espada luminosa de zelote|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8987,1 --Brilliant Sword of Zealotry (x1)
    .mob Scarlet Praetorian
    .isOnQuest 8987
step
    #completewith next
    .goto 1424/0,437.23,-1240.96--c:Hillsbrad Foothills,19.67,76.92
    .subzone 896 >>Viaja a la Isla del Purgatorio en |cFFfa9602Laderas de Trabalomas|r I
    .isOnQuest 8988
step
    #loop
    .goto 1424/0,563.63,-1336.75,0--c:Hillsbrad Foothills,15.72,81.41
    .goto 1424/0,437.23,-1240.96,30,0--c:Hillsbrad Foothills,19.67,76.92
    .goto 1424/0,570.67,-1256.32,30,0--c:Hillsbrad Foothills,15.50,77.64
    .goto 1424/0,645.55,-1339.31,30,0--c:Hillsbrad Foothills,13.16,81.53
    .goto 1424/0,601.71,-1399.04,30,0--c:Hillsbrad Foothills,14.53,84.33
    .goto 1424/0,550.19,-1394.77,30,0--c:Hillsbrad Foothills,16.14,84.13
    .goto 1424/0,527.79,-1338.24,30,0--c:Hillsbrad Foothills,16.84,81.48
    .goto 1424/0,563.63,-1336.75,40,0--c:Hillsbrad Foothills,15.72,81.41
    >>Mata |cRXP_ENEMY_Fantasmas|r (élite) en la isla. Despójalos para obtener |cRXP_LOOT_Cenizas de alma del Desterrado|r
    >>|cRXP_WARN_Esto tiene una probabilidad de caída muy baja y puede llevar bastante tiempo. Se recomienda "farmear" en un grupo de 5 personas|r
    .complete 8988,1 --Soul Ashes of the Banished (x1)
    .mob Cursed Paladin
    .mob Writhing Mage
    .mob Condemned Acolyte
    .mob Condemned Monk
    .mob Cursed Justicar
    .isOnQuest 8988
step
    #completewith RightPiecePU
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8985 >>Entrega la misión Más componentes importantes
    .target Bodley
    .isQuestComplete 8985
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8986 >>Entrega la misión Más componentes importantes
    .target Bodley
    .isQuestComplete 8986
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8987 >>Entrega la misión Más componentes importantes
    .target Bodley
    .isQuestComplete 8987
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8988 >>Entrega la misión Más componentes importantes
    .target Bodley
    .isQuestComplete 8988
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Acepta la mision La parte derecha del amuleto de Lord Valthalak
    .target Bodley
    .isQuestTurnedIn 8985
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Acepta la mision La parte derecha del amuleto de Lord Valthalak
    .target Bodley
    .isQuestTurnedIn 8986
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Acepta la mision La parte derecha del amuleto de Lord Valthalak
    .target Bodley
    .isQuestTurnedIn 8987
step
    #label RightPiecePU
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Acepta la mision La parte derecha del amuleto de Lord Valthalak
    .target Bodley
    .isQuestTurnedIn 8988
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entra en Cumbre de Roca Negra
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
    .isOnQuest 8989
step
    >>Mata a |cRXP_ENEMY_Mor Pezuña Gris|r. Despójalo para obtener la |T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto Lord Valthalak|r]
    .use 22049 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala del|r |cRXP_ENEMY_Maestro de guerra Voone|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Mor Pezuña Gris|r
    .complete 8989,1 --Mor Grayhoof Slain (x1)
    .collect 22046,1,8989,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob War Master Voone
    .mob Mor Grayhoof
    .isOnQuest 8989
step
    #optional
    .use 22046 >>|cRXP_WARN_Usa la|r |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de lord Valthalak|r]|cRXP_WARN_, la |r|T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto de lord Valthalak|r] |cRXP_WARN_y la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r] |cRXP_WARN_para crear el|r |T133314:0|t[|cRXP_LOOT_Amuleto de lord Valthalak|r]
    .complete 8989,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8989
step
    .use 22046 >>|cRXP_WARN_Usa la|r |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de lord Valthalak|r]|cRXP_WARN_, la |r|T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto de lord Valthalak|r] |cRXP_WARN_y la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r] |cRXP_WARN_para crear el|r |T133314:0|t[|cRXP_LOOT_Amuleto de lord Valthalak|r]
    >>|cRXP_WARN_Si perdiste la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r]|cRXP_WARN_, habla con|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_para obtenerla de nuevo|r
    .complete 8989,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,<1
    .isOnQuest 8989
step
    #completewith next
    .zone Feralas >>Viaja a |cFFfa9602Feralas|r
    .subzoneskip 2557
    .isOnQuest 8990
step
    #completewith next
    .goto 1464/1,299.34,-3937.59,20 >>Entra por la entrada este de La Masacre--c:Kalimdor,43.84,67.41
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
    .isOnQuest 8990
step
    >>Mata a |cRXP_ENEMY_Isalien|r. Despójala para obtener la |T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto Lord Valthalak|r]
    .use 22050 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala de|r|cRXP_ENEMY_Alzzin el Formaferal|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Isalien|r
    .complete 8990,1 --Isalien slain (x1)
    .collect 22046,1,8990,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Alzzin the Wildshaper
    .mob Isalien
    .isOnQuest 8990
step
    #optional
    .use 22046 >>|cRXP_WARN_Usa la|r |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de lord Valthalak|r]|cRXP_WARN_, la |r|T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto de lord Valthalak|r] |cRXP_WARN_y la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r] |cRXP_WARN_para crear el|r |T133314:0|t[|cRXP_LOOT_Amuleto de lord Valthalak|r]
    .complete 8990,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8990
step
    .use 22046 >>|cRXP_WARN_Usa la|r |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de lord Valthalak|r]|cRXP_WARN_, la |r|T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto de lord Valthalak|r] |cRXP_WARN_y la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r] |cRXP_WARN_para crear el|r |T133314:0|t[|cRXP_LOOT_Amuleto de lord Valthalak|r]
    >>|cRXP_WARN_Si perdiste la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r]|cRXP_WARN_, habla con|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_para obtenerla de nuevo|r
    .complete 8990,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,<1
    .isOnQuest 8990
step
    #completewith next
    .zone Eastern Plaguelands >>Viaja a |cFFfa9602Tierras de la Peste del Este|r
    .subzoneskip 2017
    .isOnQuest 8991
step
    #completewith next
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    .subzone 2017 >>Entra en Stratholme
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
    .isOnQuest 8991
step
    >>Mata a |cRXP_ENEMY_Jarien|r y a |cRXP_ENEMY_Sothos|r. Despójalos para obtener la |T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto Lord Valthalak|r]
    .use 22051 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala de|r |cRXP_ENEMY_Balnazzar|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Jarien|r |cRXP_WARN_y a|r |cRXP_ENEMY_Sothos|r
    .complete 8991,1 --Jarien slain (x1)
    .complete 8991,2 --Sothos slain (x1)
    .collect 22046,1,8991,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Balnazzara
    .mob Jarien
    .mob Sothos
    .isOnQuest 8991
step
    #optional
    .use 22046 >>|cRXP_WARN_Usa la|r |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de lord Valthalak|r]|cRXP_WARN_, la |r|T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto de lord Valthalak|r] |cRXP_WARN_y la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r] |cRXP_WARN_para crear el|r |T133314:0|t[|cRXP_LOOT_Amuleto de lord Valthalak|r]
    .complete 8991,3 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8991
step
    .use 22046 >>|cRXP_WARN_Usa la|r |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de lord Valthalak|r]|cRXP_WARN_, la |r|T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto de lord Valthalak|r] |cRXP_WARN_y la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r] |cRXP_WARN_para crear el|r |T133314:0|t[|cRXP_LOOT_Amuleto de lord Valthalak|r]
    >>|cRXP_WARN_Si perdiste la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r]|cRXP_WARN_, habla con|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_para obtenerla de nuevo|r
    .complete 8991,3 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,<1
    .isOnQuest 8991
step
    #completewith next
    .zone Western Plaguelands >>Viaja a |cFFfa9602Tierras de la Peste del Oeste|r
    .subzoneskip 2057
    .isOnQuest 8992
step
    #completewith next
    .goto 1463/0,-1580.92,60.41--c:Eastern Kingdoms,52.75,26.41
    .subzone 2057 >>Entra en Scholomance
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
    .isOnQuest 8992
step
    >>Mata a |cRXP_ENEMY_Kormok|r. Despójalo para obtener la |T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto Lord Valthalak|r]
    .use 22052 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala de|r |cRXP_ENEMY_Ras Murmuhielo|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Kormok|r
    .complete 8992,1 --Kormok slain (x1)
    .collect 22046,1,8992,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Ras Frostwhisper
    .mob Kormok
    .isOnQuest 8992
step
    #optional
    .use 22046 >>|cRXP_WARN_Usa la|r |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de lord Valthalak|r]|cRXP_WARN_, la |r|T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto de lord Valthalak|r] |cRXP_WARN_y la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r] |cRXP_WARN_para crear el|r |T133314:0|t[|cRXP_LOOT_Amuleto de lord Valthalak|r]
    .complete 8992,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8992
step
    .use 22046 >>|cRXP_WARN_Usa la|r |T133320:0|t[|cRXP_LOOT_Parte izquierda del amuleto de lord Valthalak|r]|cRXP_WARN_, la |r|T133318:0|t[|cRXP_LOOT_Parte derecha del amuleto de lord Valthalak|r] |cRXP_WARN_y la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r] |cRXP_WARN_para crear el|r |T133314:0|t[|cRXP_LOOT_Amuleto de lord Valthalak|r]
    >>|cRXP_WARN_Si perdiste la|r |T133316:0|t[|cRXP_LOOT_Parte superior del amuleto de lord Valthalak|r]|cRXP_WARN_, habla con|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_para obtenerla de nuevo|r
    .complete 8992,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,<1
    .isOnQuest 8992
step
    #completewith FinalPrepPU
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8989 >>Entrega la misión La parte derecha del amuleto de Lord Valthalak
    .accept 8994 >>Acepta la misión Últimos preparativos
    .target Bodley
    .isQuestComplete 8989
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8990 >>Entrega la misión La parte derecha del amuleto de Lord Valthalak
    .accept 8994 >>Acepta la misión Últimos preparativos
    .target Bodley
    .isQuestComplete 8990
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8991 >>Entrega la misión La parte derecha del amuleto de Lord Valthalak
    .accept 8994 >>Acepta la misión Últimos preparativos
    .target Bodley
    .isQuestComplete 8991
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8992 >>Entrega la misión La parte derecha del amuleto de Lord Valthalak
    .accept 8994 >>Acepta la misión Últimos preparativos
    .target Bodley
    .isQuestComplete 8992
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Acepta la misión Últimos preparativos
    .target Bodley
    .isQuestTurnedIn 8989
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Acepta la misión Últimos preparativos
    .target Bodley
    .isQuestTurnedIn 8990
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Acepta la misión Últimos preparativos
    .target Bodley
    .isQuestTurnedIn 8991
step
    #label FinalPrepPU
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Acepta la misión Últimos preparativos
    .target Bodley
    .isQuestTurnedIn 8992
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entra en Cumbre de Roca Negra
    >>|cRXP_WARN_Asegúrate de tener un grupo listo|r
step
    >>Mata |cRXP_ENEMY_Orcos|r en Cumbre de Roca Negra. Despójalos para obtener sus |cRXP_LOOT_Brazales Roca Negra|r
    .complete 8994,1 --Blackrock Bracer (x40)
    --too many .mobs, would cause clutter
step
    >>|cRXP_BUY_Consigue un |r |T134821:0|t[Frasco de poder supremo]
    >>|cRXP_WARN_Cómpralo en la casa de subastas si es posible|r
    .collect 13512,1,8994,1 --Flask of Supreme Power (x1)
step
    #completewith next
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8994 >>Entrega la misión Últimos preparativos
    .accept 8995 >>Acepta la misión Mea Culpa, Lord Valthalak
    .target Bodley
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entra en Cumbre de Roca Negra Superior
    >>|cRXP_WARN_Esta es una mazmorra de 10 jugadores. Tú o alguien en tu grupo debe tener el|r |T133343:0|t[|cRXP_LOOT_Sello de ascensión|r] |cRXP_WARN_para poder entrar en Cumbre de Roca Negra Superior|r
step
    .use 22048 >>Mata a |cRXP_ENEMY_Lord Valthalak|r. |cRXP_WARN_Luego usa el|r |T133314:0|t[Amuleto de Lord Valthalak] |cRXP_WARN_en su cadáver|r
    .use 22056 >>|cRXP_WARN_Usa el|r |T133881:0|t[Blandón de señalización] |cRXP_WARN_en la sala de|r |cRXP_ENEMY_La Bestia|r |cRXP_WARN_para invocar a|r |cRXP_ENEMY_Lord Valthalak|r
    .complete 8995,1 --Lord Valthalak slain (x1)
    .complete 8995,2 --Lord Valthalak's Amulet (x1)
    .mob The Beast
    .mob Lord Valthalak
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con el |cRXP_FRIENDLY_Espíritu de Lord Valthalak|r que aparece
    .turnin 8995 >>Entrega la misión Mea Culpa, Lord Valthalak
    .accept 8996 >>Acepta la misión Regresa junto a Bodley
    .target Spirit of Lord Valthalak
step
    #completewith next
    .subzone 254 >>Viaja a |cFFfa9602Montaña Roca Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Usa el|r |T133878:0|t[Detector de fantasmas extradimensional] |cRXP_WARN_para revelar a|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8996 >>Entrega la misión Regresa junto a Bodley
    .accept 8997 >>Acepta la misión Regreso al principio << Alliance
    .accept 8998 >>Acepta la misión Regreso al principio << Horde
    .target Bodley
step << Alliance
    #completewith next
    .zone Ironforge >>Viaja a |cFFfa9602Forjaz|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    .turnin 8997 >>Entrega la misión Regreso al principio
    .accept 84195 >>Acepta la misión Guardar lo mejor para el final << Druid
    .accept 84196 >>Acepta la misión Guardar lo mejor para el final << Hunter
    .accept 84197 >>Acepta la misión Guardar lo mejor para el final << Mage
    .accept 84198 >>Acepta la misión Guardar lo mejor para el final << Paladin
    .accept 84199 >>Acepta la misión Guardar lo mejor para el final << Priest
    .accept 84200 >>Acepta la misión Guardar lo mejor para el final << Rogue
    .accept 84201 >>Acepta la misión Guardar lo mejor para el final << Warlock
    .accept 84202 >>Acepta la misión Guardar lo mejor para el final << Warrior
    .accept 97450 >>Acepta la misión Guardar lo mejor para el final << Shaman
    .target Deliana
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Deliana|r
    >>Necesitarás la |T133129:0|t[|cRXP_LOOT_Capucha Corazón Salvaje|r] y el |T132741:0|t[|cRXP_LOOT_Jubón Corazón Salvaje|r] para entregar esta misión << Druid
    >>Necesitarás el |T133126:0|t[|cRXP_LOOT_Almete de acechabestias|r] y la |T132625:0|t[|cRXP_LOOT_Guerrera de acechabestias|r] para entregar esta misión <<  Hunter
    >>Necesitarás la |T132768:0|t[|cRXP_LOOT_Corona de magister|r] y las |T132666:0|t[|cRXP_LOOT_Togas de magister|r] para entregar esta misión << Mage
    >>Necesitarás el |T133076:0|t[|cRXP_LOOT_Yelmo Forjaluz|r] y la |T132738:0|t[|cRXP_LOOT_Coraza Forjaluz|r] para entregar esta misión << Paladin
    >>Necesitarás la |T132767:0|t[|cRXP_LOOT_Corona de devoto|r] y la |T132652:0|t[|cRXP_LOOT_Toga de devoto|r] para entregar esta misión << Priest
    >>Necesitarás el |T133143:0|t[|cRXP_LOOT_Almete arte sombrío|r] y la |T132722:0|t[|cRXP_LOOT_Guerrera arte sombrío|r] para entregar esta misión << Rogue
    >>Necesitarás la |T133131:0|t[|cRXP_LOOT_Máscara calígine|r] y la |T132690:0|t[|cRXP_LOOT_Toga calígine|r] para entregar esta misión << Warlock
    >>Necesitarás el |T133070:0|t[|cRXP_LOOT_Yelmo de valor|r] y la |T132738:0|t[|cRXP_LOOT_Coraza de valor|r] para entregar esta misión << Warrior
    >>Necesitarás el |T133072:0|t[|cRXP_LOOT_Almófar de elementos|r] y el |T132633:0|t[|cRXP_LOOT_Jubón de elementos|r] para entregar esta misión << Shaman
    .collect 16720,1,84195,1 << Alliance Druid --Wildheart Cowl (x1)
    .collect 16677,1,84196,1 << Alliance Hunter --Beaststalker's Cap (x1)
    .collect 16686,1,84197,1 << Alliance Mage --Magister's Crown (x1)
    .collect 16727,1,84198,1 << Alliance Paladin --Lightforge Helm (x1)
    .collect 16693,1,84199,1 << Alliance Priest --Devout Crown (x1)
    .collect 16707,1,84200,1 << Alliance Rogue --Shadowcraft Cap (x1)
    .collect 16698,1,84201,1 << Alliance Warlock --Dreadmist Mask (x1)
    .collect 16731,1,84202,1 << Alliance Warrior --Helm of Valor (x1)
    .collect 16726,1,84198,1 << Alliance Paladin --Lightforge Breastplate (x1)
    .collect 16688,1,84197,1 << Alliance Mage --Magister's Robes (x1)
    .collect 16706,1,84195,1 << Alliance Druid --Wildheart Vest (x1)
    .collect 16674,1,84196,1 << Alliance Hunter --Beaststalker's Tunic (x1)
    .collect 16690,1,84199,1 << Alliance Priest --Devout Robe (x1)
    .collect 16721,1,84200,1 << Alliance Rogue --Shadowcraft Tunic (x1)
    .collect 16700,1,84201,1 << Alliance Warlock --Dreadmist Robe (x1)
    .collect 16730,1,84202,1 << Alliance Warrior --Breastplate of Valor (x1)
    .collect 16667,1,97450,1 << Alliance Shaman --Coif of Elements (x1)
    .collect 16666,1,97450,1 << Alliance Shaman --Vest of Elements (x1)
    .turnin 84195 >>Entrega la misión Guardar lo mejor para el final << Druid
    .turnin 84196 >>Entrega la misión Guardar lo mejor para el final << Hunter
    .turnin 84197 >>Entrega la misión Guardar lo mejor para el final << Mage
    .turnin 84198 >>Entrega la misión Guardar lo mejor para el final << Paladin
    .turnin 84199 >>Entrega la misión Guardar lo mejor para el final << Priest
    .turnin 84200 >>Entrega la misión Guardar lo mejor para el final << Rogue
    .turnin 84201 >>Entrega la misión Guardar lo mejor para el final << Warlock
    .turnin 84202 >>Entrega la misión Guardar lo mejor para el final << Warrior
    .turnin 97450 >>Entrega la misión Guardar lo mejor para el final << Shaman
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Viaja a |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    .turnin 8998 >>Entrega la misión Regreso al principio
    .accept 84203 >>Acepta la misión Guardar lo mejor para el final << Druid
    .accept 84204 >>Acepta la misión Guardar lo mejor para el final << Hunter
    .accept 84206 >>Acepta la misión Guardar lo mejor para el final << Priest
    .accept 84207 >>Acepta la misión Guardar lo mejor para el final << Rogue
    .accept 84208 >>Acepta la misión Guardar lo mejor para el final << Shaman
    .accept 84209 >>Acepta la misión Guardar lo mejor para el final << Warlock
    .accept 84210 >>Acepta la misión Guardar lo mejor para el final << Warrior
    .accept 84205 >>Acepta la misión Guardar lo mejor para el final << Mage
    .accept 97414 >>Acepta la misión Guardar lo mejor para el final << Paladin
    .target Mokvar
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |cRXP_FRIENDLY_Mokvar|r
    >>Necesitarás la |T133129:0|t[|cRXP_LOOT_Capucha Corazón Salvaje|r] y el |T132741:0|t[|cRXP_LOOT_Jubón Corazón Salvaje|r] para entregar esta misión << Druid
    >>Necesitarás el |T133126:0|t[|cRXP_LOOT_Almete de acechabestias|r] y la |T132625:0|t[|cRXP_LOOT_Guerrera de acechabestias|r] para entregar esta misión <<  Hunter
    >>Necesitarás la |T132768:0|t[|cRXP_LOOT_Corona de magister|r] y las |T132666:0|t[|cRXP_LOOT_Togas de magister|r] para entregar esta misión << Mage
    >>Necesitarás la |T132767:0|t[|cRXP_LOOT_Corona de devoto|r] y la |T132652:0|t[|cRXP_LOOT_Toga de devoto|r] para entregar esta misión << Priest
    >>Necesitarás el |T133143:0|t[|cRXP_LOOT_Almete arte sombrío|r] y la |T132722:0|t[|cRXP_LOOT_Guerrera arte sombrío|r] para entregar esta misión << Rogue
    >>Necesitarás el |T133072:0|t[|cRXP_LOOT_Almófar de elementos|r] y el |T132633:0|t[|cRXP_LOOT_Jubón de elementos|r] para entregar esta misión << Shaman
    >>Necesitarás la |T133131:0|t[|cRXP_LOOT_Máscara calígine|r] y la |T132690:0|t[|cRXP_LOOT_Toga calígine|r] para entregar esta misión << Warlock
    >>Necesitarás el |T133070:0|t[|cRXP_LOOT_Yelmo de valor|r] y la |T132738:0|t[|cRXP_LOOT_Coraza de valor|r] para entregar esta misión << Warrior
    >>Necesitarás el |T133076:0|t[|cRXP_LOOT_Yelmo Forjaluz|r] y la |T132738:0|t[|cRXP_LOOT_Coraza Forjaluz|r] para entregar esta misión << Paladin
    .collect 16720,1,84203,1 << Horde Druid --Wildheart Cowl (x1)
    .collect 16677,1,84204,1 << Horde Hunter --Beaststalker's Cap (x1)
    .collect 16693,1,84206,1 << Horde Priest --Devout Crown (x1)
    .collect 16707,1,84207,1 << Horde Rogue --Shadowcraft Cap (x1)
    .collect 16667,1,84208,1 << Horde Shaman --Coif of Elements (x1)
    .collect 16698,1,84209,1 << Horde Warlock --Dreadmist Mask (x1)
    .collect 16731,1,84210,1 << Horde Warrior --Helm of Valor (x1)
    .collect 16686,1,84205,1 << Horde Mage --Magister's Crown (x1)
    .collect 16706,1,84203,1 << Horde Druid --Wildheart Vest (x1)
    .collect 16674,1,84204,1 << Horde Hunter --Beaststalker's Tunic (x1)
    .collect 16690,1,84206,1 << Horde Priest --Devout Robe (x1)
    .collect 16721,1,84207,1 << Horde Rogue --Shadowcraft Tunic (x1)
    .collect 16666,1,84208,1 << Horde Shaman --Vest of Elements (x1)
    .collect 16700,1,84209,1 << Horde Warlock --Dreadmist Robe (x1)
    .collect 16730,1,84210,1 << Horde Warrior --Breastplate of Valor (x1)
    .collect 16688,1,84205,1 << Horde Mage --Magister's Robes (x1)
    .collect 16727,1,97414,1 << Horde Paladin --Lightforge Helm (x1)
    .collect 16726,1,97414,1 << Horde Paladin --Lightforge Breastplate (x1)
    .turnin 84203 >>Entrega la misión Guardar lo mejor para el final << Druid
    .turnin 84204 >>Entrega la misión Guardar lo mejor para el final << Hunter
    .turnin 84206 >>Entrega la misión Guardar lo mejor para el final << Priest
    .turnin 84207 >>Entrega la misión Guardar lo mejor para el final << Rogue
    .turnin 84208 >>Entrega la misión Guardar lo mejor para el final << Shaman
    .turnin 84209 >>Entrega la misión Guardar lo mejor para el final << Warlock
    .turnin 84210 >>Entrega la misión Guardar lo mejor para el final << Warrior
    .turnin 84205 >>Entrega la misión Guardar lo mejor para el final << Mage
    .turnin 97414 >>Entrega la misión Guardar lo mejor para el final << Paladin
    .target Mokvar

]])
