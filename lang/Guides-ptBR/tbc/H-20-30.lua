if GetLocale() ~= "ptBR" then return end
RXPGuides.RegisterGuide([[
#tbc
#version 7
#group Guia RestedXP TBC (H)
<< Horde !Shaman
#name 20-23 Stonetalon/Savanas
#version 7
#subgroup RestedXP Horda 1-30
#next 23-25 Encosta de Hillsbrad

step
    #completewith MeetingTW
    .goto Orgrimmar,48.97,92.84,50,0
    .zone Orgrimmar >> Entre em Orgrimmar
    .zoneskip Orgrimmar
step << Mage
    #completewith Horthus
    .goto Orgrimmar,49.59,94.74,30,0
    .goto Orgrimmar,49.42,90.90,30,0
    .goto Orgrimmar,52.26,88.65,30,0
    .goto Orgrimmar,50.93,67.97,30,0
    .goto Orgrimmar,49.02,61.46,30,0
    .goto Orgrimmar,45.78,57.19,20,0
    .goto Orgrimmar,45.44,56.55,10 >>Vá em direção à |cRXP_FRIENDLY_Horthus|r
    .itemcount 17031,<2
    .train 3567,1 << Troll Mage
step << Troll Mage
    #completewith Horthus
    .goto Orgrimmar,39.53,75.82,30,0
    .goto Orgrimmar,42.68,62.42,30,0
    .goto Orgrimmar,45.57,57.46,20,0
    .goto Orgrimmar,45.44,56.55,10 >>Vá em direção à |cRXP_FRIENDLY_Horthus|r
    .train 3567,3
    .zoneskip Durotar
step << Mage
    #label Horthus
    .goto Orgrimmar,45.44,56.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Horthus|r
    >>|cRXP_BUY_Compre|r |T134419:0|t[Runa de Teleporte] |cRXP_BUY_dele|r
    .collect 17031,2,496,1 --Rune of Teleportation (2)
    .target Horthus
step << Troll Mage
    #completewith MeetingTW
    #label MageRune1
    .goto Orgrimmar,41.83,61.66,6,0
    .goto Orgrimmar,42.01,60.77,6,0
    .goto Orgrimmar,41.73,62.41,8,0
    .goto Orgrimmar,38.65,56.58,25,0
    .goto Orgrimmar,38.78,54.87,25,0
    .goto Orgrimmar,40.94,45.20,25,0
    .goto Orgrimmar,42.30,37.44,30,0
    .goto Orgrimmar,39.50,37.17,20 >>Suba até a torre, depois em direção ao Bastião Grommash
    .zoneskip Durotar
    .isOnQuest 9813
step << !Troll Mage
    #completewith OrgFP
    #label MageRune1
    .goto Orgrimmar,49.02,61.46,30,0
    .goto Orgrimmar,47.41,65.07,10,0
    .goto Orgrimmar,46.59,64.54,6,0
    .goto Orgrimmar,46.75,63.84,6,0
    .goto Orgrimmar,46.59,64.54,6,0
    .goto Orgrimmar,46.75,63.84,6,0
    .goto Orgrimmar,46.59,64.54,6,0
    .goto Orgrimmar,46.75,63.84,6,0
    .goto Orgrimmar,45.12,63.88,10 >>Voe para a torre em direção a |cRXP_FRIENDLY_Doraso|r
    .zoneskip Durotar
step << !Shaman !Troll !Orc
    #completewith OrgFP
    #requires MageRune1 << Mage
    .goto Orgrimmar,49.59,94.74,30,0
    .goto Orgrimmar,49.42,90.90,30,0
    .goto Orgrimmar,52.26,88.65,30,0
    .goto Orgrimmar,51.01,68.03,30,0
    .goto Orgrimmar,49.72,66.08,30,0
    .goto Orgrimmar,47.41,65.07,10,0
    .goto Orgrimmar,46.59,64.54,6,0
    .goto Orgrimmar,46.75,63.84,6,0
    .goto Orgrimmar,46.59,64.54,6,0
    .goto Orgrimmar,46.75,63.84,6,0
    .goto Orgrimmar,46.59,64.54,6,0
    .goto Orgrimmar,46.75,63.84,6,0
    .goto Orgrimmar,45.12,63.88,10 >>Voe para a torre em direção a |cRXP_FRIENDLY_Doraso|r
step << !Shaman !Troll !Orc
    #label OrgFP
    .goto Orgrimmar,45.12,63.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Doraso|r
    .fp Orgrimmar >> Aprenda a rota de voo de Orgrimmar
    .target Doras
step << !Shaman
    .goto Orgrimmar,31.62,37.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thrall|r
    .turnin 9626 >> Entregue Encontro com os Orcs << BloodElf
    --.accept 9627 >> Accept Allegiance to the Horde << BloodElf
    .turnin 9813 >> Entregue Encontro com os Orcs << !BloodElf
    .target Thrall
    .isOnQuest 9626 << BloodElf
    .isOnQuest 9813 << !BloodElf
step << BloodElf
    .goto Orgrimmar,31.62,38.39
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dawnsinger|r
    .accept 9428 >> Aceite Reporte ao Posto Machadada
    .target Ambassador Dawnsinger
    .isQuestTurnedIn 9626
step << Paladin
    .goto Orgrimmar,32.29,35.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pyreanor|r
    .train 879 >> Treine suas magias de classe
    .target Master Pyreanor
step
    #xprate <1.5
    .goto Orgrimmar,38.93,38.39
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zor Solárbol|r
    .accept 1061 >> Aceite Os espíritos das Torres de Pedra
    .target Zor Lonetree
step
    #optional
    #label MeetingTW
step << Mage
    .goto Orgrimmar,38.36,85.56
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pefreda|r
    .train 1953 >> Treine suas magias de classe
    .target Pephredo
step << Mage
    .goto Orgrimmar,38.66,85.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thuul|r no topo da cabana
    .train 3567 >> Aprenda |T135759:0|t[Teleporte: Orgrimmar]
    .target Thuul
step << Priest
    .goto Orgrimmar,35.59,87.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ur'kyo|r
    .train 14914 >> Treine suas magias de classe
    .target Ur'kyo
step << Rogue
    .goto Orgrimmar,43.05,53.73
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Shenthul|r
    .turnin 10794 >> Entregue Malandrins da Mão Estilhaçada
    .accept 2460 >> Aceite A saudação dos Mão Despedaçada
    .target Shenthul
step << Rogue
    .goto Orgrimmar,43.05,53.73
    >>|cRXP_WARN_Mire em |cRXP_FRIENDLY_Shenthul|r para cumprimentá-lo|r
    .complete 2460,1 --Shattered Salute Performed
    .target Shenthul
	.emote salute,3401
step << Rogue
    .goto Orgrimmar,43.05,53.73
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Shenthul|r
    .turnin 2460 >> Entregue A saudação dos Mão Despedaçada
    .accept 2458 >> Aceite Missão secreta
    .target Shenthul
step << Warlock
    .goto Orgrimmar,47.99,45.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Grol'dar|r
    .train 1094 >> Treine suas magias de classe
    .target Grol'dar
step << Warlock
    #optional
    .goto Orgrimmar,48.25,45.27
    .abandon 10605 >>Abandone Invocações de Carendin
step << Warlock
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gan'rul|r e |cRXP_FRIENDLY_Cazul|r
    .accept 1507 >>Aceite Devorador de Almas
    .target +Gan'rul Bloodeye
    .goto Orgrimmar,48.25,45.27
    .turnin 1507 >> Entregue Devorador de Almas
    .accept 1508 >> Aceite Cazul cego
    --.accept 65601 >> Accept Love Hurts
    .target +Cazul
    .goto Orgrimmar,47.05,46.43
step << Warlock
    #completewith next
    .goto Orgrimmar,45.37,51.02,15,0
    .goto Orgrimmar,44.07,53.50,15,0
    .goto Orgrimmar,43.82,56.28,20,0
    .goto Orgrimmar,39.24,54.35,20,0
    .goto Orgrimmar,38.14,60.48,10,0
    .goto Orgrimmar,37.04,59.45,10 >> Vá em direção à |cRXP_FRIENDLY_Zankaja|r
step << Warlock
    .goto Orgrimmar,37.04,59.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zankaja|r
    .turnin 1508 >>Entregue Cazul cego
    .accept 1509 >>Aceite Notícias de Dogran
    .target Zankaja
step << skip --Warlock
    #completewith next
    .goto Orgrimmar,42.01,63.34,30,0
    .goto Orgrimmar,52.99,57.59,30,0
    .goto Orgrimmar,55.88,56.81,30,0
    .goto Orgrimmar,61.49,50.55,15,0
    .goto Orgrimmar,63.65,49.93,15 >> Vá em direção à |cRXP_FRIENDLY_Magar|r
step << skip --Warlock
    .goto Orgrimmar,63.65,49.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Magar|r
    .turnin 65601 >> Entregue O Amor Machuca
    .accept 65610 >> Aceite Queria Estar Aqui
    .target Magar
step << Mage
    #completewith next
    .goto Orgrimmar,37.22,87.73,8,0
    .goto Orgrimmar,37.74,88.56,8,0
    .goto Orgrimmar,38.64,85.42,10 >>Travel no andar de cima toward |cRXP_FRIENDLY_Thuul|r
step << Mage
    .goto Orgrimmar,38.64,85.42
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thuul|r
    .train 3567 >> Aprenda |T135759:0|t[Teleporte: Orgrimmar]
    .money <0.2000
    .target Thuul
step << Hunter
    .goto Orgrimmar,66.05,18.52
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormak|r
    .train 5118 >> Treine suas magias de classe
    .target Ormak Grimshot
step << Paladin
    #completewith HanashiWepT
    .goto Orgrimmar,63.08,39.25,40,0 << Paladin
    .goto Orgrimmar,64.31,38.12,30,0 << Paladin
    .goto Orgrimmar,66.07,40.04,30,0 << Paladin
    .goto Orgrimmar,74.19,25.89,30,0 << Paladin
    .goto Orgrimmar,76.76,22.12,30,0 << Paladin/Shaman/Warrior
    .goto Orgrimmar,81.53,19.64,10 >> Vá em direção à |cRXP_FRIENDLY_Hanashi|r
step << Paladin
    #label HanashiWepT
    .goto Orgrimmar,81.53,19.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hanashi|r
    .train 197 >>Treine Machados de Duas Mãos
    .money <0.0950 << Warrior
    .money <0.1 << Paladin
    .target Hanashi
step << !Tauren
    #xprate <1.5
    #completewith next
    .subzone 392 >>Vá para Vila Catraca
step << Tauren
    #xprate <1.5
    #completewith next
    .goto Orgrimmar,45.12,63.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Doraso|r
    .fly Ratchet >>Voe para Vila Catraca
    .target Doras
    .subzoneskip 392
step << !Tauren
    #xprate <1.5
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fp Ratchet >> Aprenda a rota de voo de Vila Catraca
    .target Bragok
step
    #xprate <1.5
    .goto The Barrens,63.09,37.61
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Operador de Grua Mafuá|r
    .accept 959 >>Aceite Encrencas nas docas
    .target Crane Operator Bigglefuzz
step
    #xprate <1.5
    .goto The Barrens,62.98,37.22
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Cobogó|r
    .accept 1483 >> Aceite Zé Fízzica
    .target Sputtervalve
step
    #xprate <1.5
    #optional
    .goto The Barrens,62.37,37.62
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cáliper Porcatraca|r
    .accept 1069 >>Aceite Ovos de Aranha de Fundolimo
    .accept 1491 >>Aceite Bebidas inteligentes
    .target Mebok Mizzyrix
    .isQuestTurnedIn 865
step
    #xprate <1.5
    .goto The Barrens,62.37,37.62
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cáliper Porcatraca|r
    .accept 865 >>Aceite Chifres de raptor
    .accept 1069 >>Aceite Ovos de Aranha de Fundolimo
    .target Mebok Mizzyrix
step << !Tauren
    #xprate >1.49
    #completewith next
    .subzone 392 >>Vá para Vila Catraca
step << Tauren
    #xprate >1.49
    #completewith next
    .goto Orgrimmar,45.12,63.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Doraso|r
    .fly Ratchet >>Voe para Vila Catraca
    .target Doras
    .subzoneskip 392
    .dungeon WC
step << !Tauren
    #xprate >1.49
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fp Ratchet >> Aprenda a rota de voo de Vila Catraca
    .target Bragok
step
    #xprate >1.49
    .goto The Barrens,63.09,37.61
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Operador de Grua Mafuá|r
    .accept 959 >>Aceite Encrencas nas docas
    .target Crane Operator Bigglefuzz
    .dungeon WC
step
    #xprate >1.49
    .goto The Barrens,62.37,37.62
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cáliper Porcatraca|r
    .accept 1491 >>Aceite Bebidas inteligentes
    .target Mebok Mizzyrix
    .isQuestTurnedIn 865
    .dungeon WC
step
    #xprate >1.49
    .goto The Barrens,62.05,39.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Estalajadeiro Wiley|r
    .home >>Defina sua Pedra de Regresso em Vila Catraca
    .target Innkeeper Wiley
    .bindlocation 392
    .dungeon WC
step << Warrior/Paladin
    #optional
    .goto The Barrens,62.20,38.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xaveco|r
    .vendor >>Compre |T134583:0|t[|cRXP_FRIENDLY_Calças Encadeadas Potentes|r] dele se estiver disponível
    .target Grazlix
    .money <0.619
    .itemStat 7,ITEM_MOD_ARMOR_SHORT,<155
    .equip 9,4800
    .subzoneskip 392,1
step << Rogue/Hunter/Warrior/Shaman/Druid
    #optional
    .goto The Barrens,62.16,38.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Irriteixon|r
    .vendor >> Compre dele |T132603:0|t[|cRXP_FRIENDLY_Braçadeiras do Lobo|r] se estiver disponível
    .target Vexspindle
    .money <0.3515
    .itemStat 9,ITEM_MOD_ARMOR_SHORT,<37
    .equip 9,4794
    .subzoneskip 392,1
step << Warrior/Paladin
    #optional
    #completewith XroadsPickups
    +|cRXP_WARN_Equipe as|r |T134583:0|t[|cRXP_FRIENDLY_Calças Encadeadas Potentes|r]
    .use 4800
    .itemcount 4800,1
    .itemStat 7,ITEM_MOD_ARMOR_SHORT,<155
    .equip 7,4800
step << Rogue/Hunter/Warrior/Shaman/Druid
    #optional
    #completewith XroadsPickups
    +|cRXP_WARN_Equipe as|r |T132603:0|t[|cRXP_FRIENDLY_Braçadeiras do Lobo|r]
    .use 4794
    .itemcount 4794,1
    .itemStat 9,ITEM_MOD_ARMOR_SHORT,<37
    .equip 9,4794
step << Rogue
    .goto The Barrens,65.04,45.44
    +|cRXP_WARN_Pule no navio, desça ao segundo andar e aumente sua perícia em Arrombamento para pelo menos 70|r
    .skill lockpicking,70,1
step << !Tauren
    #completewith XroadsPickups
    .subzone 380 >>Viaje até the Crossroads
step << Tauren
    #xprate <1.5
    #completewith XroadsPickups
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fly Crossroads >>Voe para A Encruzilhada
    .target Bragok
    .subzoneskip 392,1
step << Tauren
    #xprate >1.49
    #completewith XroadsPickups
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fly Crossroads >>Voe para A Encruzilhada
    .target Bragok
    .subzoneskip 392,1
    .dungeon WC
step << Tauren
    #xprate >1.49
    #completewith next
    .goto Orgrimmar,45.12,63.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Doraso|r
    .fly Crossroads >>Voe para A Encruzilhada
    .target Doras
    .zoneskip Orgrimmar,1
    .dungeon !WC
step
    #xprate <1.5
    .goto The Barrens,52.26,31.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tonga Runa Totem|r
    .accept 870 >>Aceite Os Charcos Esquecidos
    .target Tonga Runetotem
step
    .goto The Barrens,51.95,31.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mankrik|r
    .accept 899 >>Aceite Consumido pelo ódio
    .accept 4921 >>Aceite Perdida em combate
    .target Mankrik
step
    #xprate <1.5
    .goto The Barrens,51.99,29.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeiro Boorand Vento das Planícies|r
    .home >>Defina sua Pedra de Regresso em A Encruzilhada
    .target Innkeeper Boorand Plainswind
    .isQuestAvailable 899
    .bindlocation 380
step
    #xprate >1.49
    .goto The Barrens,51.99,29.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeiro Boorand Vento das Planícies|r
    .home >>Defina sua Pedra de Regresso em A Encruzilhada
    .target Innkeeper Boorand Plainswind
    .isQuestAvailable 899
    .bindlocation 380
    .dungeon !BFD
    .dungeon !WC
step << Warlock
    .goto The Barrens,51.93,30.32
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gazrog|r
    .turnin 1509 >>Entregue Notícias de Dogran
    .accept 1510 >>Aceite Notícias de Dogran
    .target Gazrog
step << !Tauren
    .goto The Barrens,51.50,30.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Devrak|r
    .fp The Crossroads >> Aprenda a rota de voo da Encruzilhada
    .target Devrak
    .subzoneskip 380,1
step
    #xprate <1.5
    .goto The Barrens,51.44,30.15
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Hermógenes|r
    .accept 848 >>Aceite Esporos de Fungos
    .target Apothecary Helbrim
step
    #optional
    #label XroadsPickups
step
    #xprate <1.5
    .goto The Barrens,45.35,28.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Regthar Portões-da-morte|r
    .accept 850 >>Aceite Os líderes Kolkar
    .target Regthar Deathgate
step
    #xprate <1.5
    #completewith next
    >>Pegue |cRXP_LOOT_Cogumelos Carregados|r ao redor dos Charcos Esquecidos
    .complete 848,1 --Collect Fungal Spores (x4)
step
    #xprate <1.5
    .goto The Barrens,45.06,22.54
    >>Mergulhe até a |cRXP_PICK_Rachadura Borbulhante|r
    .complete 870,1 --Explore the waters of the Forgotten Pools
step
    #xprate <1.5
    #loop
    .goto The Barrens,44.55,23.65,0
    .goto The Barrens,45.52,22.42,40,0
    .goto The Barrens,44.63,22.55,40,0
    .goto The Barrens,44.55,23.65,40,0
    >>Pegue |cRXP_LOOT_Cogumelos Carregados|r ao redor dos Charcos Esquecidos
    .complete 848,1 --Collect Fungal Spores (x4)
step
    #xprate <1.5
    #label Barak
    .goto The Barrens,42.82,23.52
    >>Mate |cRXP_ENEMY_Barak Findekodo|r. Pegue sua |cRXP_LOOT_Cabeça|r
    >>|cRXP_WARN_Cuidado! Os ataques corpo a corpo de |cRXP_ENEMY_Barak Findekodo|r causam MUITO dano, e ele é protegido por um |cRXP_ENEMY_Cavalgante Kolkar|r. Eles podem prendê-lo com redes e atirar à distância|r
    .complete 850,1 --Kodobane's Head (1)
    .mob Barak Kodobane
step
    #xprate <1.5 << !Warlock
    #completewith next
    .zone Stonetalon Mountains >>Viaje para as Montanhas de Pedralva
step
    #xprate <1.5
    #label StonetalonPickups
    #map Stonetalon Mountains
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Seereth|r e |cRXP_FRIENDLY_Makaba|r
    .turnin 1061 >>Entregue Os espíritos das Torres de Pedra
    .accept 1062 >>Aceite Invasores goblins
    .target +Seereth Stonebreak
    .goto The Barrens,35.26,27.88
    .accept 6548 >>Aceite Vingue minha vila
    .target +Makaba Flathoof
    .goto The Barrens,35.19,27.79
step
    #xprate <1.5
    #loop
    .goto Stonetalon Mountains,80.62,89.99,0
    .goto Stonetalon Mountains,80.62,89.99,40,0
    .goto Stonetalon Mountains,79.79,88.75,40,0
    .goto Stonetalon Mountains,81.19,87.56,40,0
    .goto Stonetalon Mountains,81.70,86.44,40,0
    .goto Stonetalon Mountains,82.26,86.10,40,0
    .goto Stonetalon Mountains,82.55,85.22,40,0
    .goto Stonetalon Mountains,83.64,85.02,40,0
    .goto Stonetalon Mountains,84.20,85.20,40,0
    .goto Stonetalon Mountains,83.80,86.38,40,0
    .goto Stonetalon Mountains,83.25,87.23,40,0
    .goto Stonetalon Mountains,82.33,89.73,40,0
    .goto Stonetalon Mountains,82.33,90.43,40,0
    .goto Stonetalon Mountains,81.34,90.78,40,0
    >>Mate |cRXP_ENEMY_Rufiões do Temível Totem|r e |cRXP_ENEMY_Mercenários Temível Totem|r na área
    .complete 6548,1 --Kill Grimtotem Ruffian (x8)
    .mob +Grimtotem Ruffian
    .complete 6548,2 --Kill Grimtotem Mercenary (x6)
    .mob +Grimtotem Mercenary
step
    #xprate <1.5
    #map Stonetalon Mountains
    .goto The Barrens,35.19,27.79
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Makaba Casco Chato|r
    .turnin 6548 >>Entregue Vingue minha vila
    .accept 6629 >>Aceite Mate Grundig Nuvem Negra
    .target Makaba Flathoof
step << Warlock
    .goto Stonetalon Mountains,73.25,95.13
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ken'zigla|r
    .turnin 1510 >>Entregue Notícias de Dogran
    .accept 1511 >>Aceite Trago do Ken'zigla
    .target Ken'zigla
step
    #xprate <1.5
    .goto Stonetalon Mountains,71.25,95.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xen'Zilla|r
    .accept 6461 >>Aceite Fome sangrenta
    .target Xen'Zilla
step
    #xprate <1.5
    #completewith next
    .goto Stonetalon Mountains,75.89,87.49,30 >>Suba pelo caminho até a fogueira
    .isQuestTurnedIn 6548
step
    #xprate <1.5
    .goto Stonetalon Mountains,73.65,86.13
    >>Mate |cRXP_ENEMY_Grundig Nuvem Negra|r e |cRXP_ENEMY_Brutos Temível Totem|r
    >>|cRXP_WARN_Mate todos os seis|r |cRXP_ENEMY_Brutos Temível Totem|r |cRXP_WARN_antes de iniciar a missão lá dentro|r
    .complete 6629,1 --Kill Grundig Darkcloud (x1)
    .mob +Grundig Darkcloud
    .complete 6629,2 --Kill Grimtotem Brute (x6)
    .mob +Grimtotem Brute
    .isQuestTurnedIn 6548
step
    #xprate <1.5
    .goto Stonetalon Mountains,73.48,85.59
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kaya Casco Chato|r
    .accept 6523,1 >> Aceite Proteja Kaya
    .target Kaya Flathoof
    .isQuestTurnedIn 6548
step
    #xprate <1.5
    .goto Stonetalon Mountains,71.82,86.79,40,0
    .goto Stonetalon Mountains,71.83,89.79,40,0
    .goto Stonetalon Mountains,76.73,90.85
    >>Escolte |cRXP_FRIENDLY_Kaya|r e fique perto dela
    >>|cRXP_WARN_Cuidado! Três|r |cRXP_ENEMY_Temíveis Totens|r |cRXP_WARN_aparecerão quando você chegar à fogueira no Acampamento Aparaje|r
    .complete 6523,1 --Kaya Escorted to Camp Aparaje
    .target Kaya Flathoof
    .isQuestTurnedIn 6548
step
    #xprate <1.5
    .goto Stonetalon Mountains,71.25,95.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xen'Zilla|r
    .accept 6461 >> Aceite Fome sangrenta
    .target Xen'Zilla
step
    #xprate <1.5
    #completewith next
    .goto Stonetalon Mountains,68.59,88.34,100,0
    .goto Stonetalon Mountains,64.95,83.88,100,0
    .goto Stonetalon Mountains,61.47,81.51,100,0
    >>Mate todos os |cRXP_ENEMY_Rastejantes de Fundolimo|r que encontrar
    >>|cRXP_WARN_Guarde as|r |T134339:0|t[Vesículas Pequenas de Peçonha] |cRXP_WARN_que pegar|r << Rogue
    .complete 6461,1 --Kill Deepmoss Creeper (x10)
    .mob Deepmoss Creeper
step
    #xprate <1.5
    .goto Stonetalon Mountains,59.08,75.70
    >>Clique no |cRXP_PICK_Cartaz de Procurado|r
    .accept 6284 >>Aceite Aracnofobia
step
    #xprate <1.5
    #completewith Besseleth1
    >>Mate |cRXP_ENEMY_Cospeçonhas de Fundolimo|r e |cRXP_ENEMY_Rastejantes de Fundolimo|r
    >>|cRXP_WARN_Guarde as|r |T134339:0|t[Vesículas Pequenas de Peçonha] |cRXP_WARN_que pegar|r << Rogue
    .complete 6461,2 --Kill Deepmoss Venomspitter (x7)
    .complete 6461,1 --Kill Deepmoss Creeper (x10)
    .mob Deepmoss Venomspitter
step
    #xprate <1.5
    #completewith next
    >>Pegue os |cRXP_PICK_Ovos de Aranha|r perto das árvores
    >>|cRXP_WARN_Cuidado! Os|r |cRXP_ENEMY_Filhotes de Aranha de Fundolimo|r |cRXP_WARN_podem invocar uma|r |cRXP_ENEMY_Matriarca de Fundolimo|r de nível 22
    .complete 1069,1 --Collect Deepmoss Egg (x15)
step
    #xprate <1.5
    #label Besseleth1
    #loop
    .goto Stonetalon Mountains,54.80,71.95,0
    .goto Stonetalon Mountains,51.89,73.81,50,0
    .goto Stonetalon Mountains,52.46,71.67,50,0
    .goto Stonetalon Mountains,54.80,71.95,50,0
    >>Mate |cRXP_ENEMY_Besseleth|r. Pegue a |cRXP_LOOT_Presa de Besseleth|r
    .complete 6284,1 --Collect Besseleth's Fang (x1)
	.unitscan Besseleth
step
    #xprate <1.5
    .goto Stonetalon Mountains,54.99,76.03
    >>Mate |cRXP_ENEMY_Rastejantes de Fundolimo|r
    >>|cRXP_WARN_Guarde as|r |T134339:0|t[Vesículas Pequenas de Peçonha] |cRXP_WARN_que pegar|r << Rogue
    .complete 6461,1 --Kill Deepmoss Creeper (x10)
    .mob Deepmoss Creeper
step
    #xprate <1.5
    #completewith next
    .goto Stonetalon Mountains,58.99,62.60,15 >> Vá em direção a |cRXP_FRIENDLY_Zé Fízzica|r
step
    #xprate <1.5
    .goto Stonetalon Mountains,58.99,62.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zé Fízzica|r
    .turnin 1483 >>Entregue Zé Fízzica
    .accept 1093 >>Aceite o Super Ceifador 6000
    .target Ziz Fizziks
step
    #xprate <1.5
    #completewith BluePrints
    >>Pegue os |cRXP_PICK_Ovos de Aranha|r perto das árvores
    >>|cRXP_WARN_Cuidado! Os|r |cRXP_ENEMY_Filhotes de Aranha de Fundolimo|r |cRXP_WARN_podem invocar uma|r |cRXP_ENEMY_Matriarca de Fundolimo|r de nível 22
    .complete 1069,1 --Collect Deepmoss Egg (x15)
step
    #xprate <1.5
    #completewith BluePrints
    >>Mate |cRXP_ENEMY_Madeireiros da Empreendimentos S.A.|r
    .complete 1062,1 --Kill Venture Co. Logger (x15)
    .mob Venture Co. Logger
step
    #xprate <1.5
    #loop
    .goto Stonetalon Mountains,59.25,61.55,0
    .goto Stonetalon Mountains,59.25,61.55,50,0
    .goto Stonetalon Mountains,60.37,60.10,50,0
    .goto Stonetalon Mountains,61.34,59.15,50,0
    .goto Stonetalon Mountains,61.15,57.85,50,0
    .goto Stonetalon Mountains,61.41,56.77,50,0
    .goto Stonetalon Mountains,62.21,58.55,50,0
    .goto Stonetalon Mountains,63.12,60.02,50,0
    .goto Stonetalon Mountains,64.69,60.03,50,0
    .goto Stonetalon Mountains,62.76,61.69,50,0
    .goto Stonetalon Mountains,62.50,62.92,50,0
    .goto Stonetalon Mountains,62.48,64.15,50,0
    .goto Stonetalon Mountains,61.85,66.07,50,0
    .goto Stonetalon Mountains,60.71,66.12,50,0
    .goto Stonetalon Mountains,60.96,63.99,50,0
    .goto Stonetalon Mountains,60.25,63.21,50,0
    >>Mate |cRXP_ENEMY_Cospeçonhas de Fundolimo|r
    >>|cRXP_WARN_Guarde as|r |T134339:0|t[Vesículas Pequenas de Peçonha] |cRXP_WARN_que pegar|r << Rogue
    .complete 6461,2 --Kill Deepmoss Venomspitter (x7)
    .mob Deepmoss Venomspitter
step << Warrior/Paladin/Shaman
    #xprate <1.5
    .goto Stonetalon Mountains,58.22,51.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Conversar para|r |cRXP_FRIENDLY_Veenix|r|cRXP_BUY_. Compre um|r |T135423:0|t[Machado de Batalha] |cRXP_BUY_dele|r
    .collect 926,1,899,1 --Collect Battle Axe (1)
    .money <1.021
    .target Veenix
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<15.2
step << Warrior/Paladin/Shaman
    #xprate <1.5
    #optional
    #completewith BluePrints
    +|cRXP_WARN_Equipe o|r |T135423:0|t[Machado de Batalha]
    .use 926
    .itemcount 926,1
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<15.2
step << Rogue
    #xprate <1.5
    .goto Stonetalon Mountains,58.22,51.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Veenix|r|cRXP_BUY_. Compre uma|r |T135324:0|t[Espada Longa] |cRXP_BUY_dele.|r
    .collect 923,1,899,1 --Collect Longsword (1)
    .money <0.8743
    .target Veenix
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<12.1
step << Rogue
    #xprate <1.5
    #optional
    #completewith BluePrints
    +Equipe a [Espada Longa]
    .use 923
    .itemcount 923,1
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<12.1
step
    #xprate <1.5
    #label BluePrints
    #loop
    .goto Stonetalon Mountains,62.8,53.7,0
    .goto Stonetalon Mountains,62.8,53.7,100,0
    .goto Stonetalon Mountains,61.7,51.5,100,0
    .goto Stonetalon Mountains,66.8,45.3,100,0
    .goto Stonetalon Mountains,71.7,49.9,100,0
    .goto Stonetalon Mountains,74.3,54.7,100,0
    >>Mate |cRXP_ENEMY_Operadores da Empreendimentos S.A.|r. Pegue seus |cRXP_LOOT_Diagramas|r
    .complete 1093,1 --Collect Super Reaper 6000 Blueprints (x1)
    .mob Venture Co. Operator
step
    #xprate <1.5
    #loop
    .goto Stonetalon Mountains,61.50,55.12,0
    .goto Stonetalon Mountains,61.50,55.12,50,0
    .goto Stonetalon Mountains,60.48,55.10,50,0
    .goto Stonetalon Mountains,59.80,53.69,50,0
    .goto Stonetalon Mountains,59.53,52.52,50,0
    .goto Stonetalon Mountains,60.80,51.23,50,0
    .goto Stonetalon Mountains,62.06,54.39,50,0
    .goto Stonetalon Mountains,62.63,55.35,50,0
    .goto Stonetalon Mountains,63.63,54.42,50,0
    .goto Stonetalon Mountains,65.42,54.15,50,0
    .goto Stonetalon Mountains,66.83,54.92,50,0
    .goto Stonetalon Mountains,68.64,54.03,50,0
    .goto Stonetalon Mountains,69.86,53.53,50,0
    .goto Stonetalon Mountains,70.34,56.41,50,0
    .goto Stonetalon Mountains,67.90,56.96,50,0
    .goto Stonetalon Mountains,66.25,56.64,50,0
    .goto Stonetalon Mountains,65.29,57.14,50,0
    .goto Stonetalon Mountains,64.27,57.63,50,0
    >>Mate |cRXP_ENEMY_Madeireiros da Empreendimentos S.A.|r
    .complete 1062,1 --Kill Venture Co. Logger (x15)
    .mob Venture Co. Logger
step
    #xprate <1.5
    #loop
    .goto Stonetalon Mountains,61.41,56.77,0
    .goto Stonetalon Mountains,59.25,61.55,30,0
    .goto Stonetalon Mountains,60.37,60.10,30,0
    .goto Stonetalon Mountains,61.34,59.15,30,0
    .goto Stonetalon Mountains,61.15,57.85,30,0
    .goto Stonetalon Mountains,61.41,56.77,30,0
    .goto Stonetalon Mountains,62.21,58.55,30,0
    .goto Stonetalon Mountains,63.12,60.02,30,0
    .goto Stonetalon Mountains,64.69,60.03,30,0
    .goto Stonetalon Mountains,62.76,61.69,30,0
    .goto Stonetalon Mountains,62.50,62.92,30,0
    .goto Stonetalon Mountains,62.48,64.15,30,0
    .goto Stonetalon Mountains,61.85,66.07,30,0
    .goto Stonetalon Mountains,60.71,66.12,30,0
    .goto Stonetalon Mountains,60.96,63.99,30,0
    .goto Stonetalon Mountains,60.25,63.21,30,0
    >>Pegue os |cRXP_PICK_Ovos de Aranha|r perto das árvores
    >>|cRXP_WARN_Cuidado! Os|r |cRXP_ENEMY_Filhotes de Aranha de Fundolimo|r |cRXP_WARN_podem invocar uma|r |cRXP_ENEMY_Matriarca de Fundolimo|r de nível 22
    .complete 1069,1 --Collect Deepmoss Egg (x15)
step
    #xprate <1.5
	#completewith next
	+|cRXP_WARN_Se tiver mais de 15 |cRXP_LOOT_Ovos de Fundolimo|r|cRXP_WARN_, separe os excedentes da pilha (Shift + clique) e descarte-os|r
    .itemcount 5570,16
step
    #xprate <1.5
    .goto Stonetalon Mountains,58.99,62.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zé Fízzica|r
    .turnin 1093 >> Entregue o Super Ceifador 6000
    .accept 1094 >> Aceite as instruções adicionais
    .target Ziz Fizziks
step
    #xprate <1.5
    #loop
    .goto Stonetalon Mountains,59.04,73.01,0
    .goto Stonetalon Mountains,60.83,71.84,80,0
    .goto Stonetalon Mountains,59.04,73.01,80,0
    .goto Stonetalon Mountains,60.36,76.28,80,0
    .goto Stonetalon Mountains,61.47,81.51,80,0
    .goto Stonetalon Mountains,64.95,83.88,80,0
    .goto Stonetalon Mountains,68.59,88.34,80,0
    >>Termine de matar |cRXP_ENEMY_Rastejantes de Fundolimo|r
    >>|cRXP_WARN_Guarde as|r |T134339:0|t[Vesículas Pequenas de Peçonha] |cRXP_WARN_que pegar|r << Rogue
    .complete 6461,1 --Kill Deepmoss Creeper (x10)
    .mob Deepmoss Creeper
step << Druid
    #xprate <1.5
    #completewith DruidTraining2
    .cast 18960 >>Lance [Teleporte: Clareira da Lua]
    .zoneskip Moonglade
step << Druid
    #xprate <1.5
    #optional
    .goto Moonglade,52.53,40.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Loganaar|r
    .train 768 >>Treine suas magias de classe
    .target Loganaar
    .xp <20,1
    .xp >22,1
step << Druid
    #xprate <1.5
    #label DruidTraining2
    .goto Moonglade,52.53,40.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Loganaar|r
    .train 5221 >>Treine suas magias de classe
    .target Loganaar
    .xp <22,1
step
    #xprate <1.5
    #completewith HSXroads1
    .hs >>Use sua Pedra de Regresso para ir à Encruzilhada
    .use 6948
    .bindlocation 380,1
    .subzoneskip 380
step
    #xprate <1.5
    .goto The Barrens,52.26,31.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tonga Runa Totem|r
    .turnin 870 >>Entregue Os Charcos Esquecidos
    .accept 877 >>Aceite O Oásis Estagnado
    .target Tonga Runetotem
step
    #xprate <1.5
    .goto The Barrens,51.44,30.15
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Hermógenes|r
    >>|cRXP_WARN_Espere a cena terminar|r
    >>|cRXP_FRIENDLY_Boticário Hermógenes|r |cRXP_WARN_inicia uma missão com prazo de 45 minutos|r
    .turnin 848 >>Entregue Esporos de Fungos
    .timer 7,Esporos de Fungos RP
    .accept 853 >>Aceite Boticária Zaqueia
    .target Apothecary Helbrim
    .isQuestComplete 848
step
    #xprate <1.5
    #optional
    .goto The Barrens,51.44,30.15
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Hermógenes|r
    >>|cRXP_FRIENDLY_Boticário Hermógenes|r |cRXP_WARN_inicia uma missão com prazo de 45 minutos|r
    .accept 853 >> Aceite Boticária Zaqueia
    .target Apothecary Helbrim
    .isQuestTurnedIn 848
step
    #xprate <1.5
    #optional
    #label HSXroads1
step
    #xprate <1.5
    #sticky
    #completewith Zamah
    +|cRXP_WARN_Você está em uma missão com limite de tempo, não fique afk. Pule esta missão se falhar|r
    .isOnQuest 853
step
    #xprate <1.5
    #label TestSeeds
    .goto The Barrens,55.61,42.75
    >>Clique na |cRXP_PICK_Rachadura Borbulhante|r debaixo d'água
    .complete 877,1 --Test the Dried Seeds (1)
step
    #xprate <1.5
    #completewith next
    .subzone 380 >>Return to A Encruzilhada
    .dungeon WC
step
    #xprate <1.5
    .goto The Barrens,52.26,31.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tonga Runa Totem|r
    .turnin 877 >>Entregue O Oásis Estagnado
    .accept 880 >>Aceite Seres alterados
    .target Tonga Runetotem
    .dungeon WC
step
    #xprate <1.5
    #loop
    .goto The Barrens,55.59,43.39,0
    .goto The Barrens,55.59,43.39,40,0
    .goto The Barrens,55.09,43.00,40,0
    .goto The Barrens,55.03,42.21,40,0
    .goto The Barrens,55.47,41.51,40,0
    .goto The Barrens,55.99,42.00,40,0
    .goto The Barrens,56.15,42.53,40,0
    .goto The Barrens,56.01,43.40,40,0
    >>Mate |cRXP_ENEMY_Mordeliscas do Oásis|r no lago e ao redor dele. Pegue seus |cRXP_LOOT_Cascos|r
    .complete 880,1 --Altered Snapjaw Shell (8)
    .mob Oasis Snapjaw
    .dungeon WC
step
    #xprate <1.5
    #completewith next
    .subzone 380 >>Return to A Encruzilhada
    .dungeon WC
step
    #xprate <1.5
    .goto The Barrens,52.26,31.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tonga Runa Totem|r
    .turnin 880 >>Entregue Seres alterados
    .accept 1489 >>Aceite Hamuul Runa Totem
    .accept 3301 >>Aceite Mura Runa Totem
    .target Tonga Runetotem
    .dungeon WC
step
    #xprate <1.5
    #completewith next
    .goto The Barrens,52.33,46.58,60,0
    >>Mate |cRXP_ENEMY_Garrafoices Helióscamo|r. Pegue seus |cRXP_LOOT_Chifres|r
    .complete 865,1 --Intact Raptor Horn (5)
    .mob Sunscale Scytheclaw
step
    #label LostmyWife
    .goto The Barrens,49.33,50.32
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cadáver Arrebentado|r
    .complete 4921,1 --Find Mankrik's Wife (1)
    .target Beaten Corpse
    .skipgossip
step
    #xprate <1.5
    #loop
    .goto The Barrens,48.95,48.70,0
    .goto The Barrens,49.10,47.16,0
    .goto The Barrens,52.53,46.33,0
    .goto The Barrens,48.95,48.70,60,0
    .goto The Barrens,49.10,47.16,60,0
    .goto The Barrens,52.53,46.33,60,0
    >>Mate |cRXP_ENEMY_Garrafoices Helióscamo|r. Pegue seus |cRXP_LOOT_Chifres|r
    .complete 865,1 --Intact Raptor Horn (5)
    .mob Sunscale Scytheclaw
step
    #loop
    .goto The Barrens,45.14,52.82,0
    .goto The Barrens,45.93,49.08,0
    .goto The Barrens,47.43,51.37,0
    .goto The Barrens,50.10,53.34,0
    .goto The Barrens,45.14,52.82,80,0
    .goto The Barrens,45.93,49.08,80,0
    .goto The Barrens,47.43,51.37,80,0
    .goto The Barrens,50.10,53.34,80,0
	>>Mate |cRXP_ENEMY_Lakota'mani|r. Pegue o |T132318:0|t[|cRXP_LOOT_Casco de Lakota'mani|r]
    >>|cRXP_WARN_Use o |T132318:0|t[|cRXP_LOOT_Casco de Lakota'mani|r] para iniciar a missão|r
    >>|cRXP_WARN_Ele tem 4 pontos de aparecimento (marcados no mapa)|r
    >>|cRXP_WARN_Pule esta etapa se não conseguir encontrá-lo|r
	.collect 5099,1,883 --Collect Hoof of Lakota'Mani
	.accept 883 >>Aceite Lakota'mani
    .use 5099
    .unitscan Lakota'mani
step
    #completewith CampTFP
    .subzone 378 >>Vá ao Acampamento Taurajo
step
    .goto The Barrens,44.85,59.14
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Jorn Vidente do Céu|r
    .turnin 883 >>Entregue Lakota'mani
    .target Jorn Skyseer
    .isOnQuest 883
step << Warlock
    .goto The Barrens,44.62,59.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bruto Logmar|r
    .turnin 1511 >>Entregue Trago do Ken'zigla
    .accept 1515 >>Aceite O cativeiro de Dogran
    .target Grunt Logmar
step
    #label CampTFP
    .goto The Barrens,44.55,59.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Denterroto|r
    .accept 878 >>Aceite Tribos em guerra
    .target Mangletooth
step << !Tauren
    .goto The Barrens,44.45,59.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Omusa Chifre Troante|r
    .fp >>Aprenda a rota de voo de Acampamento Taurajo
    .target Omusa Thunderhorn
    .subzoneskip 378,1
step << Warlock
    #completewith next
    >>Abate os |cRXP_ENEMY_Costagulha Quilboars|r. Saque os |cRXP_LOOT_Tusks|r deles
    >>|cRXP_WARN_Guarde os|r |T134128:0|t[|cRXP_LOOT_Estilhaços de Sangue|r] |cRXP_WARN_que você receber|r
	.complete 878,1 --Kill Bristleback Water Seeker (x6)
    .mob +Bristleback Water Seeker
    .complete 878,2 --Kill Bristleback Thornweaver (x12)
    .mob +Bristleback Thornweaver
    .complete 878,3 --Kill Bristleback Geomancer (x12)
    .mob +Bristleback Geomancer
    .complete 899,1 --Collect Bristleback Quilboar Tusk (x60)
    .mob +Bristleback Water Seeker
    .mob +Bristleback Thornweaver
    .mob +Bristleback Geomancer
step << Warlock
    .goto The Barrens,43.31,47.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bruto Dogran|r
    .turnin 1515 >>Entregue O cativeiro de Dogran
    .accept 1512 >>Aceite Presente do amor
    .target Grunt Dogran
step
    #loop
    .goto The Barrens,45.16,53.98,0
    .goto The Barrens,44.85,51.73,0
    .goto The Barrens,43.32,48.08,0
    .goto The Barrens,40.91,45.33,0
    .goto The Barrens,43.40,52.22,0
    .goto The Barrens,43.00,55.21,0
    .goto The Barrens,45.16,53.98,60,0
    .goto The Barrens,44.85,51.73,60,0
    .goto The Barrens,43.32,48.08,60,0
    .goto The Barrens,40.91,45.33,60,0
    .goto The Barrens,43.11,48.70,60,0
    .goto The Barrens,43.40,52.22,60,0
    .goto The Barrens,43.00,55.21,60,0
    >>Abate os |cRXP_ENEMY_Costagulha Quilboars|r. Saque os |cRXP_LOOT_Tusks|r deles
    >>|cRXP_WARN_Guarde os|r |T134128:0|t[|cRXP_LOOT_Estilhaços de Sangue|r] |cRXP_WARN_que você receber|r
	.complete 878,1 --Kill Bristleback Water Seeker (x6)
    .mob +Bristleback Water Seeker
    .complete 878,2 --Kill Bristleback Thornweaver (x12)
    .mob +Bristleback Thornweaver
    .complete 878,3 --Kill Bristleback Geomancer (x12)
    .mob +Bristleback Geomancer
    .complete 899,1 --Collect Bristleback Quilboar Tusk (x60)
    .mob +Bristleback Water Seeker
    .mob +Bristleback Thornweaver
    .mob +Bristleback Geomancer
step
    .goto The Barrens,44.55,59.27
    >>Mate |cRXP_ENEMY_Javatuscos Costagulha|r. Pegue |T134128:0|t[|cRXP_LOOT_Estilhaço de Sangue|r]
    .collect 5075,1,5052,1 --Blood Shard (1)
    .mob Bristleback Water Seeker
    .mob Bristleback Thornweaver
    .mob Bristleback Geomancer
step
    #label TribesTurnin
    .goto The Barrens,44.55,59.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Denterroto|r
    .turnin 878 >>Entregue Tribos em guerra
    .accept 5052 >>Aceite Estilhaços de Sangue de Agamaggan
    .turnin 5052 >>Entregue Estilhaços de Sangue de Agamaggan
    .target Mangletooth
    .addquestitem 5075,5052
step << !Tauren
    .goto The Barrens,44.55,59.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Denterroto|r
    .aura 16618 >>|cRXP_WARN_Use seu|r |T134128:0|t[|cRXP_LOOT_Estilhaços de Sangue|r] |cRXP_WARN_para obter|r |T136022:0|t[Espírito of the Vento - Missão - Missão] |cRXP_WARN_de|r |cRXP_FRIENDLY_Denterroto|r
    >>|cRXP_WARN_Pule esta etapa se tiver a rota de voo de Penhasco do Trovão|r
    .itemcount 5075,10
    .train 5118,1 << Hunter --skip step if aspect of the cheetah trained
    .train 2645,1 << Shaman --skips this step if ghost wolf is trained
    .target Mangletooth
step << skip
    .goto The Barrens,44.85,59.14
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Jorn Vidente do Céu|r
    .accept 6382 >>Aceite A Caçada do Vale Gris
    .target Jorn Skyseer
step << !Tauren
    #completewith Zamah
    .goto Mulgore,68.68,60.34,120,0
    .zone Mulgore >>Entre em Mulgore
    .zoneskip Thunder Bluff
step << !Tauren
    #completewith Zamah
    .goto Thunder Bluff,31.78,65.92
    .zone Thunder Bluff >>Pegue o elevador para Penhasco do Trovão
step << Tauren
    #completewith Zamah
    .goto The Barrens,44.45,59.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Omusa Chifre Troante|r
    .fly Thunder Bluff >>Voe para Penhasco do Trovão
    .target Omusa Thunderhorn
    .zoneskip Thunder Bluff
step
    #completewith TBvisit1
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mensageiro do Penhasco Andaventos|r
	>>|cRXP_WARN_Ele patrulha os terraços, então talvez precise procurá-lo|r
    .accept 742 >>Aceite A Caçada do Vale Gris
	.unitscan Bluff Runner Windstrider
    .isNotOnQuest 6382
    .isNotOnQuest 235
step << !Tauren
    #xprate <1.5
    .goto Thunder Bluff,45.83,64.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com a |cRXP_FRIENDLY_Estalajadeira Pala|r
    .home >>Defina sua Pedra de Regresso em Penhasco do Trovão
    .target Innkeeper Pala
    .bindlocation 1638
    .isQuestAvailable 962
    .dungeon !WC
step << !Tauren
    #xprate >1.49
    .goto Thunder Bluff,45.83,64.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com a |cRXP_FRIENDLY_Estalajadeira Pala|r
    .home >>Defina sua Pedra de Regresso em Penhasco do Trovão
    .target Innkeeper Pala
    .bindlocation 1638
    .isQuestAvailable 962
    .dungeon !WC
    .dungeon BFD
step << Troll Hunter/Orc Hunter/Warrior/Warlock/Priest
    .goto Thunder Bluff,40.93,62.73
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ansekhwa|r
    .train 227 >>Treine Cajados
    .target Ansekhwa
step
    #completewith WCRFCTUrnins
    .goto Thunder Bluff,69.88,30.90,80 >> Vá ao Platô dos Anciãos
step
    .goto Thunder Bluff,70.4,29.6
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rahauro|r
    .turnin 5724 >>Entregue Devolvendo a algibeira perdida
    .turnin 5723 >>Entregue Testando a força do inimigo
    .target Rahauro
    .isOnQuest 5724
    .isQuestComplete 5723
    .dungeon RFC
step
    #optional
    .goto Thunder Bluff,70.4,29.6
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rahauro|r
    .turnin 5724 >>Entregue Devolvendo a algibeira perdida
    .target Rahauro
    .isOnQuest 5724
    .dungeon RFC
step
    #optional
    .goto Thunder Bluff,70.4,29.6
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rahauro|r
    .turnin 5723 >>Entregue Testando a força do inimigo
    .target Rahauro
    .isQuestComplete 5723
    .dungeon RFC
step
    #xprate <1.5
    .goto Thunder Bluff,78.61,28.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .turnin 1489 >> Entregue Hamuul Runa Totem
    .accept 1490 >> Aceite Nara Juba Agreste
    .dungeon WC
step
    #xprate <1.5
    .goto Thunder Bluff,75.65,31.57
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nara Juba Agreste|r
    .turnin 1490 >> Entregue Nara Juba Agreste
    .accept 914 >> Aceite Líderes da Presa
    .target Nara Wildmane
    .dungeon WC
step << Druid
    .goto Thunder Bluff,76.48,27.25
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Turak Runa Totem|r
    .trainer >> Treine suas magias de classe
    .accept 27 >> Aceite Uma lição a aprender
    .target Turak Runetotem
step
    #optional
    #label WCRFCTUrnins
step
    #xprate <1.5
    #completewith ZamahTurnin
    .goto Thunder Bluff,28.14,32.97,40,0
    .goto Thunder Bluff,28.51,28.95,10 >>Vá ao Platô dos Espíritos e entre nos Poços da Visão
step
    #xprate <1.5
    #completewith ZamahTurnin
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Clarice Nourrice|r
    >>|cRXP_WARN_Ela patrulha a área|r
    .accept 264 >> Aceite Até que a morte nos separe
    .target Clarice Foster
step
    #xprate <1.5
    .goto Thunder Bluff,22.82,20.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Zaqueu|r
    .turnin 853 >> Entregue Boticária Zaqueia
    .accept 962 >> Aceite Ofídeas
    .target Apothecary Zamah
    .isOnQuest 853
step
    #xprate <1.5
    #optional
    .goto Thunder Bluff,22.82,20.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Zaqueu|r
    .accept 962 >> Aceite Ofídeas
    .target Apothecary Zamah
step
    #xprate <1.5
    #optional
    #label ZamahTurnin
    .goto Thunder Bluff,22.82,20.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Zaqueu|r
    .turnin 853 >> Entregue Boticária Zaqueia
    .target Apothecary Zamah
    .isOnQuest 853
step
    #xprate >1.49
    #completewith ZamahTurnin
    .goto Thunder Bluff,28.14,32.97,40,0
    .goto Thunder Bluff,28.51,28.95,10 >>Vá ao Platô dos Espíritos e entre nos Poços da Visão
    .dungeon WC
step
    #xprate >1.49
    #completewith ZamahTurnin
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Clarice Nourrice|r
    >>|cRXP_WARN_Ela patrulha a área|r
    .accept 264 >> Aceite Até que a morte nos separe
    .target Clarice Foster
    .dungeon WC
step
    #xprate >1.49
    #label ZamahTurnin
    .goto Thunder Bluff,22.82,20.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Zaqueu|r
    .accept 962 >> Aceite Ofídeas
    .target Apothecary Zamah
    .dungeon WC
step << Priest
    #optional
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 14914 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <20,1
    .xp >22,1
step << Priest
    #optional
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 8103 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <22,1
    .xp >24,1
step << Priest
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 15262 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <24,1
step << Mage
    #optional
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 12051 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <20,1
    .xp >22,1
step << Mage
    #optional
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 2138 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <22,1
    .xp >24,1
step << Mage
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 2121 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <24,1
step
    #xprate <1.5
    #label Zamah
    .goto Thunder Bluff,28.55,25.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Clarice Nourrice|r
    >>|cRXP_WARN_Ela patrulha a área|r
    .accept 264 >> Aceite Até que a morte nos separe
    .target Clarice Foster
step << Shaman
    #optional
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 2645 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <20,1
    .xp >22,1
step << Shaman
    #optional
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 905 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <22,1
    .xp >24,1
step << Shaman
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 8498 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <24,1
step << Shaman
    #optional
    .goto Thunder Bluff,25.21,20.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xanis|r
    .accept 1529 >>Aceite Clamor da água
    .target Xanis Flameweaver
    .isQuestAvailable 1530
    .isNotOnQuest 1528,2985,2986
step
    #completewith next
    .skill firstaid,80 >> |cRXP_WARN_Crie|r |T133688:0|t[Bandagem de Linho Grossa] |cRXP_WARN_até atingir nível 80 ou mais de profissão|r
    .skill firstaid,<1,1
step
    .goto Thunder Bluff,29.68,21.19
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Pand Junta Pedras|r
    >>|cRXP_WARN_Pule esta etapa se não tiver|r |T132889:0|t[Linho] |cRXP_WARN_suficiente para atingir nível 80 de profissão|r
    .train 3277 >> Aprenda |T133684:0|t[Bandagem de Lã]
    .train 7934 >> Aprenda |T134437:0|t[Antipeçonha] << Rogue
    .target Pand Stonebinder
    .skill firstaid,<1,1
step << Rogue
    >>|cRXP_WARN_Crie|r |T134437:0|t[Antipeçonha] |cRXP_WARN_se encontrou algumas|r |T134339:0|t[Vesículas Pequenas de Peçonha]
    >>|cRXP_WARN_Guarde-os para depois|r
    .collect 6452,1 --Anti Venom
    .itemcount 1475,1
step << Tauren
    #xprate <1.5
    .goto Thunder Bluff,45.83,64.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com a |cRXP_FRIENDLY_Estalajadeira Pala|r
    .home >>Defina sua Pedra de Regresso em Penhasco do Trovão
    .target Innkeeper Pala
    .bindlocation 1638
    .isQuestAvailable 962
    .dungeon !WC
step << Tauren
    #xprate >1.49
    .goto Thunder Bluff,45.83,64.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com a |cRXP_FRIENDLY_Estalajadeira Pala|r
    .home >>Defina sua Pedra de Regresso em Penhasco do Trovão
    .target Innkeeper Pala
    .bindlocation 1638
    .isQuestAvailable 962
    .dungeon !WC
    .dungeon BFD
step
    #completewith Steelsnap1
    .goto Thunder Bluff,61.31,78.25,60 >> Vá ao Platô dos Caçadores
step
    .goto Thunder Bluff,61.53,80.92
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Melor Casco de Pedra|r
    .turnin 1130 >> Entregue Melor mandou lembranças
    .accept 1131 >> Aceite Estalaço
    .target Melor Stonehoof
    .isOnQuest 1130
step
    #label Steelsnap1
    #optional
    .goto Thunder Bluff,61.53,80.92
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Melor Casco de Pedra|r
    .accept 1131 >> Aceite Estalaço
    .target Melor Stonehoof
    .isQuestAvailable 1131
step << Hunter
    #optional
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 5118 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <20,1
    .xp >22,1
step << Hunter
    #optional
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 5118 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <22,1
    .xp >24,1
step << Hunter
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 14262 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <24,1
step << Hunter
    #optional
    .goto Thunder Bluff,54.07,84.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hesuwa Chifre Troante|r
    .train 24494 >> Treine as magias do seu mascote
    .target Hesuwa Thunderhorn
    .xp <20,1
    .xp >24,1
step << Hunter
    #optional
    .goto Thunder Bluff,54.07,84.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hesuwa Chifre Troante|r
    .train 24558 >> Treine as magias do seu mascote
    .target Hesuwa Thunderhorn
    .xp <24,1
step << Warrior
    .goto Thunder Bluff,57.27,87.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Torm Totem da Fúria|r
    .train 845 >> Treine suas magias de classe
    .accept 1823 >> Aceite Fale com Ruga
    .target Torm Ragetotem
step
    #label TBvisit1
    .goto Thunder Bluff,54.96,51.42
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zangan Casco de Pedra|r
    .accept 1195 >> Aceite A Chama Sagrada
    .target Zangen Stonehoof
step
    #loop
    .goto Thunder Bluff,41.54,57.87,70,0
    .goto Thunder Bluff,52.76,62.07,30,0
    .goto Thunder Bluff,55.63,50.08,70,0
    .goto Thunder Bluff,41.54,57.87,0
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mensageiro do Penhasco Andaventos|r
	>>|cRXP_WARN_Ele patrulha os terraços, então talvez precise procurá-lo|r
    .accept 742 >>Aceite A Caçada do Vale Gris
	.unitscan Bluff Runner Windstrider
    .isNotOnQuest 6382
    .isNotOnQuest 235
step
    #xprate <1.5
    #completewith next
    .goto Thunder Bluff,47.00,49.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tal|r
    .fly Ratchet >> Voe para Vila Catraca
    .target Tal
    .zoneskip The Barrens
step
    #xprate <1.5
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Sputtervalve|r e |cRXP_FRIENDLY_Mebok|r
    .turnin 1094 >>Entregue instruções adicionais
    .accept 1095 >>Aceite as instruções adicionais
    .target +Sputtervalve
    .goto The Barrens,62.98,37.22
    .turnin 865 >>Entregue Chifres de raptor
    .turnin 1069 >>Entregue Ovos de Aranha de Fundolimo
    .accept 1491 >>Aceite Bebidas inteligentes
    .target +Mebok Mizzyrix
    .goto The Barrens,62.37,37.62
step
    #xprate <1.5
    .goto The Barrens,62.05,39.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Estalajadeiro Wiley|r
    .home >>Defina sua Pedra de Regresso em Vila Catraca
    .target Innkeeper Wiley
    .bindlocation 392
    .dungeon WC
step
    #sticky
    #completewith EnterWC
    .subzone 718 >> Agora procure um grupo para a Caverna Ululante
    .dungeon WC
step
    #xprate <1.5
    #label FlytoXroads
    #completewith next
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fly Crossroads >>Voe para A Encruzilhada
    .target Bragok
    .subzoneskip 380
step
    #xprate >1.49
    #completewith next
    .goto Thunder Bluff,47.00,49.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tal|r
    .fly Crossroads >>Voe para A Encruzilhada
    .target Tal
    .zoneskip The Barrens
    .dungeon WC
step
    #xprate <1.5
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mankrik|r e |cRXP_FRIENDLY_Tonga Runa Totem|r
    .turnin 4921 >>Entregue Perdida em combate
    .turnin 899 >> Entregue Consumido pelo ódio
    .target +Mankrik
    .goto The Barrens,51.95,31.58
    .turnin 877 >>Entregue O Oásis Estagnado
    .target +Tonga Runetotem
    .goto The Barrens,52.26,31.93
step
    #xprate >1.49
    .goto The Barrens,51.95,31.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mankrik|r
    .turnin 4921 >>Entregue Perdida em combate
    .turnin 899 >> Entregue Consumido pelo ódio
    .target Mankrik
    .dungeon WC
step
    #xprate <1.5
    #optional
    #completewith WCcavepickups
    .destroy 5085 >>|cRXP_WARN_Destruir os restantes|r |T133721:0|t[Presa de Javatusco Costagulha] |cRXP_WARN_pois não são mais necessários|r
step
    #xprate >1.49
    #optional
    #completewith WCcavepickups
    .destroy 5085 >>|cRXP_WARN_Destruir os restantes|r |T133721:0|t[Presa de Javatusco Costagulha] |cRXP_WARN_pois não são mais necessários|r
    .dungeon WC
step
    #xprate <1.5
    .goto The Barrens,46.15,36.93,100 >> Vá à Caverna Ululante
step
    #xprate >1.49
    .goto The Barrens,46.15,36.93,100 >> Vá à Caverna Ululante
    .dungeon WC
step
    #xprate <1.5
    #completewith WCcavepickups
    .goto The Barrens,46.95,35.18,0
    .goto The Barrens,46.95,35.18,30,0
    .goto The Barrens,46.83,34.74,20,0
    .goto Kalimdor,51.98,55.36,20,0
    .goto Kalimdor,51.89,55.55,10,0
    .goto Kalimdor,51.87,55.50,10 >>Suba a montanha junto à pedra de encontro da Caverna Ululante
    >>|cRXP_WARN_Siga a seta com atenção para chegar à caverna escondida|r
step
    #xprate <1.5
    .goto Kalimdor,51.91,55.42
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nalpak|r
    >>|cRXP_WARN_Ele fica acima da entrada da Caverna Ululante|r
    .accept 1486 >>Aceite Pelegos anormais
    .target Nalpak
    .maxlevel 21
    .dungeon !WC
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nalpak|r e |cRXP_FRIENDLY_Ebru|r
    >>|cRXP_WARN_Eles ficam acima da entrada da Caverna Ululante|r
    .accept 1486 >> Aceite Pelegos anormais
    .target +Nalpak
    .goto Kalimdor,51.91,55.42
    .accept 1487 >> Aceite Erradicação de Anormais
    .target +Ebru
    .goto Kalimdor,51.92,55.44
    .dungeon WC
step
    #optional
    #label WCcavepickups
step
    #xprate <1.5
    #optional
    #completewith EnterWC
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Lance|r |T133939:0|t[Localizar Plantas] |cRXP_WARN_para vê-las no minimapa|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,<1,1
    .isOnQuest 962
step
    #xprate <1.5
    #completewith EnterWC
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,1,1
    .isOnQuest 962
step
    #xprate <1.5
    #completewith EnterWC
    >>Abate os |cRXP_ENEMY_Deviate Beasts|r. Saque os |cRXP_LOOT_Hides|r deles
    .complete 1486,1 --Deviate Hide (20)
    .isOnQuest 1486
step
    #xprate <1.5
    #completewith EnterWC
    >>Mate |cRXP_ENEMY_Ectoplasmas|r. Pegue sua |cRXP_LOOT_Essência|r
    .complete 1491,1 --Wailing Essence (6)
    .isOnQuest 1491
step
    #xprate <1.5
    #label MadMagg
    #loop
    .goto Kalimdor,51.97,55.23,0
    .goto Kalimdor,51.82,54.86,0
    .goto Kalimdor,52.01,55.02,0
    .goto Kalimdor,52.15,55.15,0
    .goto Kalimdor,51.97,55.23,30,0
    .goto Kalimdor,51.82,54.86,30,0
    .goto Kalimdor,52.01,55.02,30,0
    .goto Kalimdor,52.15,55.15,30,0
    >>Mate |cRXP_ENEMY_Maluc Insano|r. Saqueie-o para obter o |cRXP_LOOT_Xerez de 99 Anos|r
    >>|cRXP_WARN_Ele está invisível e tem múltiplos locais de reaparição|r
    >>|cRXP_WARN_Ele demora para reaparecer. Pule esta etapa se não conseguir encontrá-lo|r
    .complete 959,1 --99-Year-Old Port (1)
    .mob Mad Magglish
    .isOnQuest 959
step
    #xprate >1.49
    #optional
    #completewith EnterWC
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Lance|r |T133939:0|t[Localizar Plantas] |cRXP_WARN_para vê-las no minimapa|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,<1,1
    .isOnQuest 962
    .dungeon WC
step
    #xprate >1.49
    #completewith EnterWC
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,1,1
    .isOnQuest 962
    .dungeon WC
step
    #xprate >1.49
    #completewith EnterWC
    >>Abate os |cRXP_ENEMY_Deviate Beasts|r. Saque os |cRXP_LOOT_Hides|r deles
    .complete 1486,1 --Deviate Hide (20)
    .mob +Deviate Slayer
    .mob +Deviate Stinglash
    .isOnQuest 1486
    .dungeon WC
step
    #xprate >1.49
    #completewith EnterWC
    >>Mate |cRXP_ENEMY_Ectoplasmas|r. Pegue sua |cRXP_LOOT_Essência|r
    .complete 1491,1 --Wailing Essence (6)
    .mob +Devouring Ectoplasm
    .isOnQuest 1491
    .dungeon WC
step
    #xprate >1.49
    #label MadMagg
    #loop
    .goto Kalimdor,51.97,55.23,0
    .goto Kalimdor,51.82,54.86,0
    .goto Kalimdor,52.01,55.02,0
    .goto Kalimdor,52.15,55.15,0
    .goto Kalimdor,51.97,55.23,30,0
    .goto Kalimdor,51.82,54.86,30,0
    .goto Kalimdor,52.01,55.02,30,0
    .goto Kalimdor,52.15,55.15,30,0
    >>Mate |cRXP_ENEMY_Maluc Insano|r. Saqueie-o para obter o |cRXP_LOOT_Xerez de 99 Anos|r
    >>|cRXP_WARN_Ele está invisível e tem múltiplos locais de reaparição|r
    >>|cRXP_WARN_Ele demora para reaparecer. Pule esta etapa se não conseguir encontrá-lo|r
    .complete 959,1 --99-Year-Old Port (1)
    .mob Mad Magglish
    .isOnQuest 959
    .dungeon WC
step
    .goto Kalimdor,51.89,54.77,20,0
    .goto Kalimdor,51.95,54.56,20,0
    .goto Kalimdor,52.27,54.65,30,0
    .goto Kalimdor,52.40,55.20,30 >> Atravesse o portal para entrar na instância da Caverna Ululante
    .dungeon WC
step
    #optional
    #label EnterWC
step
    #optional
    #hardcore
    #completewith DeviateRaptors
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Recomenda-se que no máximo 3 jogadores tentem concluir esta missão se fizerem apenas uma incursão. Não há|r |cRXP_PICK_Ofídeas|r |cRXP_WARN_suficientes para todos|r
    >>|cRXP_WARN_Lance|r |T133939:0|t[Localizar Plantas] |cRXP_WARN_para vê-las no minimapa|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,<1,1
    .isOnQuest 962
    .dungeon WC
step
    #optional
    #hardcore
    #completewith DeviateRaptors
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Recomenda-se que no máximo 3 jogadores tentem concluir esta missão se fizerem apenas uma incursão. Não há|r |cRXP_PICK_Ofídeas|r |cRXP_WARN_suficientes para todos|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,1,1
    .isOnQuest 962
    .dungeon WC
step
    #optional
    #softcore
    #completewith DeviateRaptors
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Lance|r |T133939:0|t[Localizar Plantas] |cRXP_WARN_para vê-las no minimapa|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,<1,1
    .isOnQuest 962
    .dungeon WC
step
    #optional
    #softcore
    #completewith DeviateRaptors
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,1,1
    .isOnQuest 962
    .dungeon WC
step
    #completewith DeviateRaptors
    >>Mate |cRXP_ENEMY_Ectoplasmas|r. Pegue sua |cRXP_LOOT_Essência|r
    .complete 1491,1 --Wailing Essence (6)
    .isOnQuest 1491
    .dungeon WC
step
    #completewith GlowingShard
    >>Mate |cRXP_ENEMY_Assoladores Anormais|r, |cRXP_ENEMY_Víboras|r, |cRXP_ENEMY_Trôpegos|r e |cRXP_ENEMY_Presáteras|r
    .complete 1487,1 --Deviate Ravager (7)
    .mob +Deviate Ravager
    .complete 1487,2 --Deviate Viper (7)
    .mob +Deviate Viper
    .complete 1487,3 --Deviate Shambler (7)
    .mob +Deviate Shambler
    .complete 1487,4 --Deviate Dreadfang (7)
    .mob +Deviate Dreadfang
    .complete 1486,1 --Deviate Hide (20)
    .disablecheckbox
    .isOnQuest 1487
    .dungeon WC
step
    #label Gems
    >>Mate |cRXP_ENEMY_Lorde Cobrahn|r, |cRXP_ENEMY_Lady Sucurina|r, |cRXP_ENEMY_Lorde Pítias|r e |cRXP_ENEMY_Lorde Serpentis|r. Pegue suas |cRXP_LOOT_Gemas|r
    .complete 914,1 --Gem of Cobrahn (1)
    .mob +Lord Cobrahn
    .complete 914,2 --Gem of Anacondra (1)
    .mob +Lady Anacondra
    .complete 914,3 --Gem of Pythas (1)
    .mob +Lord Pythas
    .complete 914,4 --Gem of Serpentis (1)
    .mob +Lord Serpentis
    .isOnQuest 914
    .dungeon WC
step
    #requires Gems
    #completewith next
    +|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Discípulo de Naralex|r na entrada da Caverna Ululante. Escolte-o em segurança até |cRXP_FRIENDLY_Naralex|r
    .target Disciple of Naralex
    .skipgossip
    .dungeon WC
step
    #label GlowingShard
    >>Ao chegar a |cRXP_FRIENDLY_Naralex|r, você será atacado por duas ondas de inimigos e, por fim, por |cRXP_ENEMY_Mutanus, o Devorador|r
    >>Mate-o, pegue o |T135229:0|t[|cRXP_LOOT_Estilhaço Chamejante|r] e use-o para iniciar a missão
    .collect 10441,1 --Collect Glowing Shard (x1)
    .accept 6981 >> Aceite A lasca faiscante
    .use 10441
    .mob Mutanus the Devourer
    .dungeon WC
step
    #label DeviateRaptors
    >>Mate |cRXP_ENEMY_Assoladores Anormais|r, |cRXP_ENEMY_Víboras|r, |cRXP_ENEMY_Trôpegos|r e |cRXP_ENEMY_Presáteras|r
    .complete 1487,1 --Deviate Ravager (7)
    .mob +Deviate Ravager
    .complete 1487,2 --Deviate Viper (7)
    .mob +Deviate Viper
    .complete 1487,3 --Deviate Shambler (7)
    .mob +Deviate Shambler
    .complete 1487,4 --Deviate Dreadfang (7)
    .mob +Deviate Dreadfang
    .complete 1486,1 --Deviate Hide (20)
    .disablecheckbox
    .isOnQuest 1487
    .dungeon WC
step
    #optional
    #completewith EssenceHides
    +|cRXP_WARN_O resto dessas missões pode ser completado fora do portal de instância Wailing Caverns|r
    .dungeon WC
step
    #xprate <1.5
    #optional
    #completewith EssenceHides
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Lance|r |T133939:0|t[Localizar Plantas] |cRXP_WARN_para vê-las no minimapa|r
    >>|cRXP_WARN_Esta missão pode ser pulada se há muita concorrência|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,<1,1
step
    #xprate <1.5
    #optional
    #completewith EssenceHides
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Esta missão pode ser pulada se há muita concorrência|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,1,1
step
    #xprate <1.5
    #optional
    #completewith next
    >>Abate os |cRXP_ENEMY_Deviate Beasts|r. Saque os |cRXP_LOOT_Hides|r deles
    .complete 1486,1 --Deviate Hide (20)
    .mob Deviate Slayer
    .mob Deviate Stinglash
    .isOnQuest 1486
step
    #xprate <1.5
    #loop
    .goto Kalimdor,52.21,54.62,0
    .goto Kalimdor,51.93,54.93,30,0
    .goto Kalimdor,51.87,54.76,30,0
    .goto Kalimdor,52.05,54.52,30,0
    .goto Kalimdor,52.21,54.62,30,0
    .goto Kalimdor,52.57,54.49,30,0
    .goto Kalimdor,52.77,54.82,30,0
    .goto Kalimdor,52.52,55.04,30,0
    .goto Kalimdor,52.32,55.03,30,0
    .goto Kalimdor,52.33,54.70,30,0
    >>Mate |cRXP_ENEMY_Ectoplasmas|r. Pegue sua |cRXP_LOOT_Essência|r
    .complete 1491,1 --Wailing Essence (6)
    .mob Devouring Ectoplasm
    .isOnQuest 1491
step
    #xprate <1.5
    #label EssenceHides
    #optional
    #loop
    .goto Kalimdor,52.21,54.62,0
    .goto Kalimdor,51.93,54.93,30,0
    .goto Kalimdor,51.87,54.76,30,0
    .goto Kalimdor,52.05,54.52,30,0
    .goto Kalimdor,52.21,54.62,30,0
    .goto Kalimdor,52.57,54.49,30,0
    .goto Kalimdor,52.77,54.82,30,0
    .goto Kalimdor,52.52,55.04,30,0
    .goto Kalimdor,52.32,55.03,30,0
    .goto Kalimdor,52.33,54.70,30,0
    >>Abate os |cRXP_ENEMY_Deviate Beasts|r. Saque os |cRXP_LOOT_Hides|r deles
    .complete 1486,1 --Deviate Hide (20)
    .mob Deviate Slayer
    .mob Deviate Stinglash
    .isOnQuest 1486
step
    #xprate <1.5
    #optional
    #loop
    .goto Kalimdor,52.05,54.52,0
    .goto Kalimdor,51.93,54.93,30,0
    .goto Kalimdor,51.87,54.76,30,0
    .goto Kalimdor,52.05,54.52,30,0
    .goto Kalimdor,52.21,54.62,30,0
    .goto Kalimdor,52.57,54.49,30,0
    .goto Kalimdor,52.77,54.82,30,0
    .goto Kalimdor,52.52,55.04,30,0
    .goto Kalimdor,52.32,55.03,30,0
    .goto Kalimdor,52.33,54.70,30,0
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Lance|r |T133939:0|t[Localizar Plantas] |cRXP_WARN_para vê-las no minimapa|r
    >>|cRXP_WARN_Esta missão pode ser pulada se há muita concorrência|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,<1,1
step
    #xprate <1.5
    #label SerpBlooms
    #loop
    .goto Kalimdor,52.05,54.52,0
    .goto Kalimdor,51.93,54.93,30,0
    .goto Kalimdor,51.87,54.76,30,0
    .goto Kalimdor,52.05,54.52,30,0
    .goto Kalimdor,52.21,54.62,30,0
    .goto Kalimdor,52.57,54.49,30,0
    .goto Kalimdor,52.77,54.82,30,0
    .goto Kalimdor,52.52,55.04,30,0
    .goto Kalimdor,52.32,55.03,30,0
    .goto Kalimdor,52.33,54.70,30,0
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Esta missão pode ser pulada se há muita concorrência|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,1,1
step
    #xprate >1.49
    #optional
    #completewith EssenceHides
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Lance|r |T133939:0|t[Localizar Plantas] |cRXP_WARN_para vê-las no minimapa|r
    >>|cRXP_WARN_Esta missão pode ser pulada se há muita concorrência|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,<1,1
    .dungeon WC
step
    #xprate >1.49
    #optional
    #completewith EssenceHides
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Esta missão pode ser pulada se há muita concorrência|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,1,1
    .dungeon WC
step
    #xprate >1.49
    #completewith EssenceHides
    >>Mate |cRXP_ENEMY_Ectoplasmas|r. Pegue sua |cRXP_LOOT_Essência|r
    .complete 1491,1 --Wailing Essence (6)
    .mob +Devouring Ectoplasm
    .isOnQuest 1491
    .dungeon WC
step
    #xprate >1.49
    #loop
    .goto Kalimdor,52.21,54.62,0
    .goto Kalimdor,51.93,54.93,30,0
    .goto Kalimdor,51.87,54.76,30,0
    .goto Kalimdor,52.05,54.52,30,0
    .goto Kalimdor,52.21,54.62,30,0
    .goto Kalimdor,52.57,54.49,30,0
    .goto Kalimdor,52.77,54.82,30,0
    .goto Kalimdor,52.52,55.04,30,0
    .goto Kalimdor,52.32,55.03,30,0
    .goto Kalimdor,52.33,54.70,30,0
    >>Abate os |cRXP_ENEMY_Deviate Beasts|r. Saque os |cRXP_LOOT_Hides|r deles
    .complete 1486,1 --Deviate Hide (20)
    .mob +Deviate Slayer
    .mob +Deviate Stinglash
    .isOnQuest 1486
    .dungeon WC
step
    #xprate >1.49
    #label EssenceHides
    #loop
    .goto Kalimdor,52.21,54.62,0
    .goto Kalimdor,51.93,54.93,30,0
    .goto Kalimdor,51.87,54.76,30,0
    .goto Kalimdor,52.05,54.52,30,0
    .goto Kalimdor,52.21,54.62,30,0
    .goto Kalimdor,52.57,54.49,30,0
    .goto Kalimdor,52.77,54.82,30,0
    .goto Kalimdor,52.52,55.04,30,0
    .goto Kalimdor,52.32,55.03,30,0
    .goto Kalimdor,52.33,54.70,30,0
    >>Mate |cRXP_ENEMY_Ectoplasmas|r. Pegue sua |cRXP_LOOT_Essência|r
    .complete 1491,1 --Wailing Essence (6)
    .mob +Devouring Ectoplasm
    .isOnQuest 1491
    .dungeon WC
step
    #xprate >1.49
    #optional
    #loop
    .goto Kalimdor,52.05,54.52,0
    .goto Kalimdor,51.93,54.93,30,0
    .goto Kalimdor,51.87,54.76,30,0
    .goto Kalimdor,52.05,54.52,30,0
    .goto Kalimdor,52.21,54.62,30,0
    .goto Kalimdor,52.57,54.49,30,0
    .goto Kalimdor,52.77,54.82,30,0
    .goto Kalimdor,52.52,55.04,30,0
    .goto Kalimdor,52.32,55.03,30,0
    .goto Kalimdor,52.33,54.70,30,0
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Lance|r |T133939:0|t[Localizar Plantas] |cRXP_WARN_para vê-las no minimapa|r
    >>|cRXP_WARN_Esta missão pode ser pulada se há muita concorrência|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,<1,1
    .dungeon WC
step
    #xprate >1.49
    #label SerpBlooms
    #loop
    .goto Kalimdor,52.05,54.52,0
    .goto Kalimdor,51.93,54.93,30,0
    .goto Kalimdor,51.87,54.76,30,0
    .goto Kalimdor,52.05,54.52,30,0
    .goto Kalimdor,52.21,54.62,30,0
    .goto Kalimdor,52.57,54.49,30,0
    .goto Kalimdor,52.77,54.82,30,0
    .goto Kalimdor,52.52,55.04,30,0
    .goto Kalimdor,52.32,55.03,30,0
    .goto Kalimdor,52.33,54.70,30,0
    >>Pegue as|cRXP_PICK_Ofídeas|r no chão
    >>|cRXP_WARN_Esta missão pode ser pulada se há muita concorrência|r
    .complete 962,1 --Serpentbloom (10)
    .skill herbalism,1,1
    .dungeon WC
step
    #completewith GShard
    .hs >> Use sua Pedra de Regresso para ir a Vila Catraca
    .use 6948
    .cooldown item,6948,>2,1
    .bindlocation 392,1
    .subzoneskip 392
    .dungeon WC
step
    #optional
    #completewith GShard
    .subzone 392 >>|cRXP_WARN_Realize uma 'Ghetto Lar' em Caverna Ululante|r
	.link /run InviteUnit("aa");C_Timer.After(1,function() LeaveParty() end) >> |cRXP_WARN_Copie e cole esta macro dentro de Caverna Ululante para ghetto Lar de volta a Ratchet|r
    .cooldown item,6948,<0
    .bindlocation 392,1
    .dungeon WC
step
    .goto The Barrens,62.37,37.62
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cáliper Porcatraca|r
    .turnin 1491 >>Entregue Bebidas inteligentes
    .target Mebok Mizzyrix
    .isQuestComplete 1491
    .dungeon WC
step
    .goto The Barrens,63.09,37.61
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Operador de Grua Mafuá|r
    .turnin 959 >> Entregue Encrencas nas Docas
    .target Crane Operator Bigglefuzz
    .isQuestComplete 959
    .dungeon WC
step
    #label GShard
    .goto The Barrens,62.99,37.22
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Cobogó|r
    .complete 6981,1 --Speak with someone in Ratchet about the Glowing Shard
    .skipgossip
    .target Sputtervalve
    .isOnQuest 6981
    .dungeon WC
step
    #completewith WCTurnins
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fly Crossroads >> Voe para A Encruzilhada
    .target Bragok
    .subzoneskip 392,1
    .isQuestComplete 1486
    .dungeon WC
step
    #xprate >1.49
    .goto The Barrens,51.99,29.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeiro Boorand Vento das Planícies|r
    .home >>Defina sua Pedra de Regresso em A Encruzilhada
    .target Innkeeper Boorand Plainswind
    .bindlocation 380
    .dungeon WC
    .dungeon !BFD
step
    #completewith next
    .goto The Barrens,50.49,34.36,20,0
    .goto The Barrens,49.61,34.54,20,0
    .goto The Barrens,49.14,34.02,20,0
    .goto The Barrens,48.18,32.78,50 >> Suba a montanha
    .dungeon WC
step
    .goto The Barrens,48.18,32.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Falla Vento Sábio|r
    .turnin 6981 >> Entregue A lasca faiscante
    .accept 3369 >> Aceite Em pesadelos
    .target Falla Sagewind
    .isOnQuest 6981
    .dungeon WC
step
    .goto The Barrens,48.18,32.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Falla Vento Sábio|r
    .accept 3369 >> Aceite Em pesadelos
    .target Falla Sagewind
    .isQuestTurnedIn 6981
    .dungeon WC
step
    .goto Kalimdor,51.92,55.44
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ebru|r
    >>|cRXP_WARN_Ele fica acima da entrada da Caverna Ululante|r
    .turnin 1487 >> Entregue Erradicação de Anormais
    .target Ebru
    .isQuestComplete 1487
    .dungeon WC
step
    #xprate <1.5
    .goto Kalimdor,51.91,55.42
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nalpak|r
    >>|cRXP_WARN_Ele fica acima da entrada da Caverna Ululante|r
    .turnin 1486 >>Entregue Pelegos anormais
    .target Nalpak
    .isQuestComplete 1486
step
    #xprate >1.49
    .goto Kalimdor,51.91,55.42
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nalpak|r
    >>|cRXP_WARN_Ele fica acima da entrada da Caverna Ululante|r
    .turnin 1486 >>Entregue Pelegos anormais
    .target Nalpak
    .isQuestComplete 1486
    .dungeon WC
step
    #xprate <1.5
    .goto The Barrens,45.35,28.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Regthar Portões-da-morte|r
    .turnin 850 >>Entregue Os líderes Kolkar
    .target Regthar Deathgate
step
    #optional
    #label WCTurnins
step
    #xprate <1.5
    #label EnterSTM2
    #completewith STMturnins1
    .zone Stonetalon Mountains >> Viaje para as Montanhas de Pedralva
    .zoneskip Stonetalon Mountains
step
    #xprate <1.5
    #optional
    #map Stonetalon Mountains
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Seereth|r e |cRXP_FRIENDLY_Makaba|r
    .turnin 1062 >>Entregue Invasores goblins
    .timer 4,Cena de Invasores Goblins
    .accept 1063 >>Aceite A Bruxa Anciã
    .target +Seereth Stonebreak
    .goto The Barrens,35.26,27.88
    .turnin 6629 >>Entregue Mate Grundig Nuvem Negra
    .turnin 6523 >>Entregue Proteja Kaya
    .accept 6401 >>Aceite Kaya está viva
    .target +Makaba Flathoof
    .goto The Barrens,35.19,27.79
    .isQuestComplete 6629
    .isQuestComplete 6523
step
    #xprate <1.5
    #optional
    #map Stonetalon Mountains
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Seereth|r e |cRXP_FRIENDLY_Makaba|r
    .turnin 1062 >>Entregue Invasores goblins
    .timer 4,Cena de Invasores Goblins
    .accept 1063 >>Aceite A Bruxa Anciã
    .target +Seereth Stonebreak
    .goto The Barrens,35.26,27.88
    .turnin 6629 >>Entregue Mate Grundig Nuvem Negra
    .target +Makaba Flathoof
    .goto The Barrens,35.19,27.79
    .isQuestComplete 6629
step
    #xprate <1.5
    #optional
    #map Stonetalon Mountains
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Seereth|r e |cRXP_FRIENDLY_Makaba|r
    .turnin 1062 >>Entregue Invasores goblins
    .timer 4,Cena de Invasores Goblins
    .accept 1063 >>Aceite A Bruxa Anciã
    .target +Seereth Stonebreak
    .goto The Barrens,35.26,27.88
    .turnin 6523 >>Entregue Proteja Kaya
    .accept 6401 >>Aceite Kaya está viva
    .target +Makaba Flathoof
    .goto The Barrens,35.19,27.79
    .isQuestComplete 6523
step
    #xprate <1.5
    #label STMturnins1
    #map Stonetalon Mountains
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Seereth Quebra-pedra|r
    .turnin 1062 >>Entregue Invasores goblins
    .timer 4,Cena de Invasores Goblins
    .accept 1063 >>Aceite A Bruxa Anciã
    .goto The Barrens,35.26,27.88
    .target Seereth Stonebreak
step
    #xprate <1.5
    #completewith next
    .goto Stonetalon Mountains,82.57,98.63,60,0
    .goto Stonetalon Mountains,80.10,98.20,40,0
    .goto Stonetalon Mountains,77.17,98.61,40 >> Suba pelo caminho à esquerda
step
    #xprate <1.5
    .goto Stonetalon Mountains,71.25,95.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xen'Zilla|r
    .turnin 6461 >>Entregue Fome sangrenta
    .target Xen'Zilla
step
    #xprate <1.5
    #completewith next
    .goto Stonetalon Mountains,51.40,61.14,50,0
    .goto Stonetalon Mountains,49.96,61.04
    .subzone 460 >>Vá ao Retiro Rocha do Sol
step
    #xprate <1.5
    .goto Stonetalon Mountains,47.47,62.13
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeira Jayka|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
    .target Innkeeper Jayka
    .isQuestAvailable 6641
step
    #xprate <1.5
    .goto Stonetalon Mountains,47.61,61.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Jeeda|r no segundo andar da estalagem
    .vendor >>|cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura] |cRXP_BUY_dela se estiverem disponíveis|r << !Warrior
    .vendor >>|cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura] |cRXP_BUY_e|r |T134413:0|t[Raiz-da-vida] |cRXP_BUY_dela se estiverem disponíveis|r << Warrior
    .target Jeeda
    .isQuestAvailable 6641
step
    #xprate <1.5
    .goto Stonetalon Mountains,47.20,61.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Maggran Ata Terra|r
	.turnin 6284 >>Entregue Aracnofobia
    .target Maggran Earthbinder
step
    #xprate <1.5
    .goto Stonetalon Mountains,47.30,61.10
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Maggran Ata Terra|r
    .accept 5881 >> Aceite Chamando as reservas
    .target Maggran Earthbinder
    .xp <23,1
step
    #xprate <1.5
    .goto Stonetalon Mountains,47.46,58.37
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tammra Campo de Vento|r
    .turnin 6401 >>Entregue Kaya está viva
    .target Tammra Windfield
    .isOnQuest 6401
step
    #xprate <1.5
    #label SRRFP
    .goto Stonetalon Mountains,45.13,59.85
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tharm|r
    .fp Sun Rock Retreat >>Aprenda a rota de voo de Retiro Rocha do Sol
    .target Tharm
    .subzoneskip 460,1
step
    #xprate <1.5
    #completewith next
    .goto Stonetalon Mountains,49.38,61.68,30,0
    .goto Stonetalon Mountains,48.92,62.71,30,0
    .goto Stonetalon Mountains,48.11,63.88,30,0
    .goto Stonetalon Mountains,47.21,64.05,30 >> Suba pelo caminho à direita
step
    #xprate <1.5
    #label Tsunaman1
    .goto Stonetalon Mountains,47.36,64.25
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tsunomem|r
    .accept 6562 >>Aceite Problemas nas Profundezas
    .target Tsunaman
step
    #xprate <1.5
    .goto Stonetalon Mountains,58.99,62.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zé Fízzica|r
    .turnin 1095 >>Entregue instruções adicionais
    .target Ziz Fizziks
step
    #xprate <1.5
    #completewith next
    .goto Stonetalon Mountains,78.29,42.51,30 >> Entre no Túnel Garracava
step
    #xprate <1.5
	#completewith ZoramFP
    .goto Ashenvale,34.14,53.61,50,0
    .goto Ashenvale,18.43,32.94,50,0
    .goto Ashenvale,11.96,34.28,80 >>Vá em direção ao Assentamento Zoram'gar
    .subzoneskip 2897
    >>|cRXP_WARN_Evite os guardas de Astranaar no caminho. Siga o ponto indicado por segurança|r
    .unitscan Astranaar Sentinel
step
    #xprate <1.5
    #label ZoramFP
    .goto Ashenvale,12.24,33.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Andruk|r
    .fp Zoram'gar Outpost >> Obtenha a rota de voo do Assentamento Zoram'gar
    .target Andruk
    .isQuestAvailable 6442
step
    #xprate <1.5
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Je'neu|r, |cRXP_FRIENDLY_Karang|r, |cRXP_FRIENDLY_Mitsuwa|r e |cRXP_FRIENDLY_Marukai|r
    .turnin 6562 >>Entregue Problemas nas Profundezas
    .accept 6563 >>Aceitar A essência de Aku'mai
    .accept 6921 >>Aceitar Nas ruínas
    .target +Je'neu Sancrea
    .goto Ashenvale,11.56,34.29
    .accept 216 >>Aceitar No meio do caminho tinha uma pedra... e um pelocardo...
    .target +Karang Amakkar
    .goto Ashenvale,11.90,34.53
    .accept 6462 >>Aceite Patuá troll
    .target +Mitsuwa
    .goto Ashenvale,11.65,34.85
    .accept 6442 >>Aceite Nagas na Praia de Zoram
    .target +Marukai
    .goto Ashenvale,11.69,34.90
    .dungeon BFD
step
    #xprate <1.5
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Je'neu|r, |cRXP_FRIENDLY_Karang|r, |cRXP_FRIENDLY_Mitsuwa|r e |cRXP_FRIENDLY_Marukai|r
    .turnin 6562 >>Entregue Problemas nas Profundezas
    .accept 6563 >>Aceitar A essência de Aku'mai
    .target +Je'neu Sancrea
    .goto Ashenvale,11.56,34.29
    .accept 216 >>Aceitar No meio do caminho tinha uma pedra... e um pelocardo...
    .target +Karang Amakkar
    .goto Ashenvale,11.90,34.53
    .accept 6462 >>Aceite Patuá troll
    .target +Mitsuwa
    .goto Ashenvale,11.65,34.85
    .accept 6442 >>Aceite Nagas na Praia de Zoram
    .target +Marukai
    .goto Ashenvale,11.69,34.90
    .dungeon !BFD
step
    #xprate <1.5
    #softcore
    .goto Ashenvale,12.06,34.63
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Muglash|r
    >>|cRXP_WARN_Isso iniciará uma missão de escolta. Cuidado, ela é difícil|r
    .accept 6641,1 >> Aceite Vorsha, a Açoitadora
    .target Muglash
step
    #xprate <1.5
    #hardcore
    .goto Ashenvale,12.06,34.63
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Muglash|r
    >>|cRXP_WARN_isto iniciará uma missão de escolta. Tenha MUITO cuidado! |cRXP_ENEMY_Vorsha|r causa dano muito alto. Agrupar-se é recomendado|r
    .accept 6641,1 >> Aceite Vorsha, a Açoitadora
    .target Muglash
step
    #xprate <1.5
    #completewith next
    >>Mate |cRXP_ENEMY_Nagas Cauda da Ira|r. Saqueie-os para obter os deles |cRXP_LOOT_Cabeças|r
    .complete 6442,1 --Wrathtail Head (20)
    .mob Wrathtail Razortail
    .mob Wrathtail Wave Rider
    .mob Wrathtail Sorceress
    .mob Wrathtail Sea Witch
    .mob Wrathtail Priestess
    .mob Wrathtail Myrmidon
    .mob Lady Vespia
step
    #xprate <1.5
    #softcore
    .goto Ashenvale,9.63,27.63
    >>Clique no |cRXP_PICK_Braseiro|r quando chegar lá
    >>|cRXP_WARN_Aparecerão ondas de|r |cRXP_ENEMY_Nagas|r |cRXP_WARN_. Cuidado quando|r |cRXP_ENEMY_Vorsha|r |cRXP_WARN_aparecer, ela causa muito dano|r
    >>|cRXP_WARN_deixe|r |cRXP_FRIENDLY_Muglash|r |cRXP_WARN_ganhar ameaça antes de atacar |cRXP_ENEMY_Vorsha|r!|r
    .complete 6641,1 --Defeat Vorsha the Lasher
    .mob Vorsha the Lasher
step
    #xprate <1.5
    #hardcore
    .goto Ashenvale,9.63,27.63
    >>Clique no |cRXP_PICK_Braseiro|r quando chegar lá
    >>|cRXP_WARN_Aparecerão ondas de|r |cRXP_ENEMY_Nagas|r |cRXP_WARN_. Cuidado quando|r |cRXP_ENEMY_Vorsha|r |cRXP_WARN_aparecer, ela causa muito dano|r
    >>|cRXP_WARN_deixe|r |cRXP_FRIENDLY_Muglash|r |cRXP_WARN_ganhar ameaça antes de lutar com ele!|r
    >>|cRXP_WARN_esteja pronto para usar recargas e poções pois |cRXP_ENEMY_Vorsha|r pode criticar você causando dano alto!|r
    .complete 6641,1 --Defeat Vorsha the Lasher
    .mob Vorsha the Lasher
step
    #xprate <1.5
    #sticky
    #completewith EnterBFD
    .subzone 2797,2 >> Agora procure um grupo para as Profundezas Negras
    .dungeon BFD
step
    #xprate <1.5
    #loop
    .goto Ashenvale,10.86,26.99,0
    .goto Ashenvale,10.86,26.99,50,0
    .goto Ashenvale,11.23,25.73,50,0
    .goto Ashenvale,11.83,25.75,50,0
    .goto Ashenvale,12.51,24.09,50,0
    .goto Ashenvale,14.18,24.03,50,0
    .goto Ashenvale,14.85,23.08,50,0
    .goto Ashenvale,14.13,20.77,50,0
    .goto Ashenvale,14.73,19.56,50,0
    .goto Ashenvale,14.59,17.90,50,0
    .goto Ashenvale,13.38,16.39,50,0
    .goto Ashenvale,13.62,14.48,50,0
    .goto Ashenvale,14.15,15.31,50,0
    .goto Ashenvale,15.88,15.42,50,0
    .goto Ashenvale,15.40,16.96,50,0
    .goto Ashenvale,15.22,18.81,50,0
    .goto Ashenvale,15.33,20.78,50,0
    .goto Ashenvale,15.33,22.51,50,0
    .goto Ashenvale,15.32,24.90,50,0
    .goto Ashenvale,14.76,25.52,50,0
    .goto Ashenvale,14.62,26.49,50,0
    .goto Ashenvale,14.52,28.25,50,0
    .goto Ashenvale,13.55,29.36,50,0
    .goto Ashenvale,12.41,29.15,50,0
    .goto Ashenvale,11.22,31.04,50,0
    .goto Ashenvale,10.38,29.60,50,0
    .goto Ashenvale,11.01,28.57,50,0
    >>Mate |cRXP_ENEMY_Nagas Cauda da Ira|r. Saqueie-os para obter os deles |cRXP_LOOT_Cabeças|r
    .complete 6442,1 --Wrathtail Head (20)
    .mob Wrathtail Razortail
    .mob Wrathtail Wave Rider
    .mob Wrathtail Sorceress
    .mob Wrathtail Sea Witch
    .mob Wrathtail Priestess
    .mob Wrathtail Myrmidon
    .mob Lady Vespia
step
    #xprate <1.5
    #completewith Sapphires
    .goto Kalimdor,43.98,35.30,40 >>Vá à entrada das Profundezas Negras
step
    #xprate <1.5
    #completewith next
    >>Pegue a |cRXP_LOOT_Safira de Aku'Mai|r na parede
    .complete 6563,1 --Sapphire of Aku'Mai (20)
step
    #xprate <1.5
    #loop
    .goto Kalimdor,43.94,34.86,0
    .goto Kalimdor,43.81,35.16,20,0
    .goto Kalimdor,43.94,34.86,20,0
    .goto Kalimdor,43.90,34.59,20,0
    .goto Kalimdor,44.00,34.57,20,0
    .goto Kalimdor,44.16,34.85,20,0
    .goto Kalimdor,44.35,34.97,20,0
    .goto Kalimdor,44.53,34.86,20,0
    >>Mate |cRXP_ENEMY_Sacerdotisas da Maré das Profundezas Negras|r. Pegue um |T134332:0|t[|cRXP_LOOT_Bilhete Úmido|r] e use-o para iniciar a missão
    .collect 16790,1,6564 --Collect Damp Note (1)
    .accept 6564 >> Aceitar Lealdade aos Deuses Antigos
    .mob Blackfathom Tide Priestess
    .use 16790
step
    #xprate <1.5
    #completewith EnterBFD
    .goto Ashenvale,11.56,34.29,0
    >>|cRXP_WARN_opcionalmente fale com|r |cRXP_FRIENDLY_Je'neu Sancrea|r |cRXP_WARN_de volta a Zoram'gar Posto Avançado para obter outra missão de continuação de BFD|r
    .turnin 6564 >>Entregue Lealdade aos Deuses Antigos
    .accept 6565 >>Aceitar Lealdade aos Deuses Antigos
    .target Je'neu Sancrea
    .dungeon BFD
step
    #xprate <1.5
    #label Sapphires
    #loop
    .goto Kalimdor,44.34,35.11,0
    .goto Kalimdor,44.53,34.86,20,0
    .goto Kalimdor,44.35,34.97,20,0
    .goto Kalimdor,44.16,34.85,20,0
    .goto Kalimdor,44.00,34.57,20,0
    .goto Kalimdor,43.90,34.59,20,0
    .goto Kalimdor,43.94,34.86,20,0
    .goto Kalimdor,43.81,35.16,20,0
    .goto Kalimdor,44.34,35.11,20,0
    >>Pegue a |cRXP_LOOT_Safira de Aku'Mai|r na parede
    .complete 6563,1 --Sapphire of Aku'Mai (20
step
    #xprate >1.49
    #completewith Tsunaman1
    .zone Stonetalon Mountains >> Viaje para as Montanhas de Pedralva
    .zoneskip Stonetalon Mountains
    .dungeon BFD
step
    #xprate >1.49
    #completewith next
    .goto Stonetalon Mountains,51.40,61.14,50,0
    .goto Stonetalon Mountains,49.96,61.04
    .subzone 460 >>Vá ao Retiro Rocha do Sol
    .dungeon BFD
step
    #xprate >1.49
    .goto Stonetalon Mountains,47.47,62.13
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeira Jayka|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
    .target Innkeeper Jayka
    .isQuestAvailable 6562
    .dungeon BFD
step
    #xprate >1.49
    .goto Stonetalon Mountains,47.30,61.10
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Maggran Ata Terra|r
    .accept 5881 >> Aceite Chamando as reservas
    .target Maggran Earthbinder
    .xp <23,1
    .dungeon BFD
step
    #xprate >1.49
    .goto Stonetalon Mountains,45.13,59.85
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tharm|r
    .fp Sun Rock Retreat >>Aprenda a rota de voo de Retiro Rocha do Sol
    .target Tharm
    .subzoneskip 460,1
    .dungeon BFD
step
    #xprate >1.49
    #completewith next
    .goto Stonetalon Mountains,49.38,61.68,30,0
    .goto Stonetalon Mountains,48.92,62.71,30,0
    .goto Stonetalon Mountains,48.11,63.88,30,0
    .goto Stonetalon Mountains,47.21,64.05,30 >> Suba pelo caminho à direita
    .dungeon BFD
step
    #xprate >1.49
    #label Tsunaman1
    .goto Stonetalon Mountains,47.36,64.25
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tsunomem|r
    .accept 6562 >>Aceite Problemas nas Profundezas
    .target Tsunaman
    .dungeon BFD
step
    #xprate >1.49
    #sticky
    #completewith EnterBFD
    .subzone 2797,2 >> Agora procure um grupo para as Profundezas Negras
    .dungeon BFD
step
    #xprate >1.49
    #completewith next
    .goto Stonetalon Mountains,78.29,42.51,30 >> Entre no Túnel Garracava
    .dungeon BFD
step
    #xprate >1.49
	#completewith ZoramFP
    .goto Ashenvale,34.14,53.61,50,0
    .goto Ashenvale,18.43,32.94,50,0
    .goto Ashenvale,11.96,34.28,80 >>Vá em direção ao Assentamento Zoram'gar
    .subzoneskip 2897
    >>|cRXP_WARN_Evite os guardas de Astranaar no caminho. Siga o ponto indicado por segurança|r
    .unitscan Astranaar Sentinel
    .dungeon BFD
step
    #xprate >1.49
    #label ZoramFP
    .goto Ashenvale,12.24,33.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Andruk|r
    .fp Zoram'gar Outpost >> Obtenha a rota de voo do Assentamento Zoram'gar
    .target Andruk
    .isQuestAvailable 6442
    .dungeon BFD
step
    #xprate >1.49
    .goto Ashenvale,11.56,34.29
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6562 >>Entregue Problemas nas Profundezas
    .accept 6563 >>Aceitar A essência de Aku'mai
    .accept 6921 >>Aceitar Nas ruínas
    .target Je'neu Sancrea
    .dungeon BFD
step
    #xprate >1.49
    #completewith Sapphires
    .goto Kalimdor,43.98,35.30,40 >>Vá à entrada das Profundezas Negras
    .dungeon BFD
step
    #xprate >1.49
    #completewith next
    >>Pegue a |cRXP_LOOT_Safira de Aku'Mai|r na parede
    .complete 6563,1 --Sapphire of Aku'Mai (20)
    .dungeon BFD
step
    #xprate >1.49
    #loop
    .goto Kalimdor,43.94,34.86,0
    .goto Kalimdor,43.81,35.16,20,0
    .goto Kalimdor,43.94,34.86,20,0
    .goto Kalimdor,43.90,34.59,20,0
    .goto Kalimdor,44.00,34.57,20,0
    .goto Kalimdor,44.16,34.85,20,0
    .goto Kalimdor,44.35,34.97,20,0
    .goto Kalimdor,44.53,34.86,20,0
    >>Mate |cRXP_ENEMY_Sacerdotisas da Maré das Profundezas Negras|r. Pegue um |T134332:0|t[|cRXP_LOOT_Bilhete Úmido|r] e use-o para iniciar a missão
    .collect 16790,1,6564 --Collect Damp Note (1)
    .accept 6564 >> Aceitar Lealdade aos Deuses Antigos
    .mob Blackfathom Tide Priestess
    .use 16790
    .dungeon BFD
step
    #xprate >1.49
    #completewith EnterBFD
    .goto Ashenvale,11.56,34.29,0
    >>|cRXP_WARN_opcionalmente fale com|r |cRXP_FRIENDLY_Je'neu Sancrea|r |cRXP_WARN_de volta a Zoram'gar Posto Avançado para obter outra missão de continuação de BFD|r
    .turnin 6564 >>Entregue Lealdade aos Deuses Antigos
    .accept 6565 >>Aceitar Lealdade aos Deuses Antigos
    .target Je'neu Sancrea
    .dungeon BFD
step
    #xprate >1.49
    #label Sapphires
    #loop
    .goto Kalimdor,44.34,35.11,0
    .goto Kalimdor,44.53,34.86,20,0
    .goto Kalimdor,44.35,34.97,20,0
    .goto Kalimdor,44.16,34.85,20,0
    .goto Kalimdor,44.00,34.57,20,0
    .goto Kalimdor,43.90,34.59,20,0
    .goto Kalimdor,43.94,34.86,20,0
    .goto Kalimdor,43.81,35.16,20,0
    .goto Kalimdor,44.34,35.11,20,0
    >>Pegue a |cRXP_LOOT_Safira de Aku'Mai|r na parede
    .complete 6563,1 --Sapphire of Aku'Mai (20
    .dungeon BFD
step
    #label EnterBFD
    .goto Kalimdor,44.36,34.86
    .subzone 2797,2 >> Vá até o Portal da instância de Profundezas Negras. Entre na instância
    .dungeon BFD
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Guarda Argênteo Thaelrid|r
    .accept 6561 >>Aceite Vilania nas Profundezas Negras
    .target Argent Guard Thaelrid
    .dungeon BFD
step
    >>Mate |cRXP_ENEMY_Lorgus Jett|r
    .complete 6565,1 --Lorgus Jett slain (1)
    .mob Lorgus Jett
    .isOnQuest 6565
    .dungeon BFD
step
    #completewith next
    >>Pegue o |cRXP_PICK_Núcleo das Profundezas|r na |cRXP_LOOT_Pedra das Profundezas|r no fundo da água
    >>|cRXP_WARN_Pegar este item fará aparecer|r |cRXP_ENEMY_Barão Aquanis|r
    .complete 6921,1 --Fathom Core (1)
    .isOnQuest 6921
    .dungeon BFD
step
    >>Mate |cRXP_ENEMY_Barão Aquanis|r. Pegue um |T136222:0|t[|cRXP_LOOT_Globo d'Água Estranho|r]. Use-o para aceitar a missão
    .collect 16782,1,6782 --Strange Water Globe (1)
    .accept 6922 >>Aceitar O Barão Aquanis
    .mob Baron Aquanis
    .use 16782
    .dungeon BFD
step
    >>Pegue o |cRXP_PICK_Núcleo das Profundezas|r na |cRXP_LOOT_Pedra das Profundezas|r no fundo da água
    .complete 6921,1 --Fathom Core (1)
    .isOnQuest 6921
    .dungeon BFD
step
    >>Mate o |cRXP_ENEMY_Senhor do Crepúsculo Kelris|r. Saqueie-o para obter sua |cRXP_LOOT_Cabeça|r
    .complete 6561,1 --Head of Kelris (1)
    .mob Twilight Lord Kelris
    .isOnQuest 6561
    .dungeon BFD
step
    #completewith BFDTurnins
    .zone Ashenvale >>Saia da masmorra
    >>|cRXP_WARN_Mate|r |cRXP_ENEMY_Aku'mai|r |cRXP_WARN_primeiro se quiser. É o último chefe da masmorra|r
    .dungeon BFD
step
    #xprate <1.5
    #optional
    #completewith ZoramTurnins
    .subzone 2897 >>Vá para Zoram'gar Posto Avançado
step
    #xprate >1.49
    #optional
    #completewith ZoramTurnins
    .subzone 2897 >>Vá para Zoram'gar Posto Avançado
    .dungeon BFD
step
    #xprate <1.5
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mensageiro do Brado Guerreiro|r e |cRXP_FRIENDLY_Marukai|r
    .turnin 6641 >>Entregue Vorsha, a Açoitadora
    .goto Ashenvale,12.22,34.21
    .target +Warsong Runner
    .turnin 6442 >>Entregue Nagas na Praia de Zoram
    .target +Marukai
    .goto Ashenvale,11.69,34.90
step
    #xprate <1.5
    .goto Ashenvale,11.56,34.29
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6563 >>Entregue A essência de Aku'mai
    .turnin 6564 >>Entregue Lealdade aos Deuses Antigos
    .target Je'neu Sancrea
step
    .goto Ashenvale,11.56,34.29
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6565 >>Entregue Lealdade aos Deuses Antigos
    .target Je'neu Sancrea
    .dungeon BFD
    .isQuestComplete 6565
step
    .goto Ashenvale,11.56,34.29
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6921 >>Entregue Nas ruínas
    .target Je'neu Sancrea
    .dungeon BFD
    .isQuestComplete 6521
step
    #label BFDTurnins
    .goto Ashenvale,11.56,34.29
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6922 >>Entregue O Barão Aquanis
    .target Je'neu Sancrea
    .dungeon BFD
    .isQuestComplete 6922
step
    #optional
    #label ZoramTurnins
step << Druid
    #completewith next
    .cast 18960 >>Lance [Teleporte: Clareira da Lua]
    .zoneskip Moonglade
step << Druid
    .goto Moonglade,56.21,30.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dendrite Stellardor|r
    .turnin 27 >> Entregar Uma Lição a Aprender
    .accept 28 >> Aceitar Prova do Lago
    .target Dendrite Starblaze
step << Druid
    #optional
    .goto Moonglade,52.53,40.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Loganaar|r
    .train 1075 >> Treine suas magias de classe
    .target Loganaar
    .xp <22,1
    .xp >24,1
step << Druid
    .goto Moonglade,52.53,40.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Loganaar|r
    .train 1075 >> Treine suas magias de classe
    .target Loganaar
    .xp <24,1
step << Druid
    #completewith next
    .goto Moonglade,54.30,55.68
    .collect 15877,1,30,1 >>Pegue o |cRXP_PICK_Recipiente de Adorno|r no fundo do lago para um |T134125:0|t[|cRXP_LOOT_Adorno de Altar|r]
    >>|cRXP_WARN_Só mergulhe quando estiver diretamente acima do Adorno|r
step << Druid
    .goto Moonglade,36.40,42.01
    .cast 19719 >> |cRXP_WARN_Use o|r |T134125:0|t[Adorno de Altar] |cRXP_WARN_no Santuário de Remulos|r
    .complete 28,1 -- Complete the Trial of the Lake
    .use 15877
step << Druid
    .goto Moonglade,36.52,40.10
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Jaeana|r
    .turnin 28 >> Entregar Prova do Lago
    .accept 30 >> Aceitar Prova do Leão Marinho
    .target Tajarri
step
    #xprate <1.5
    #optional
    #completewith JourneytoTM
    .destroy 16784 >>|cRXP_WARN_Apague seus restantes|r |T134133:0|t[|cRXP_LOOT_Safira de Aku'Mai|r] |cRXP_WARN_pois não são mais necessários|r
step
    #xprate >1.49
    #optional
    #completewith JourneytoTM
    .destroy 16784 >>|cRXP_WARN_Apague seus restantes|r |T134133:0|t[|cRXP_LOOT_Safira de Aku'Mai|r] |cRXP_WARN_pois não são mais necessários|r
    .dungeon BFD
step
    #xprate <1.5
    #completewith JourneytoTM
    .hs >> Use a Pedra de Regresso para voltar ao Penhasco do Trovão
    .use 6948
    .bindlocation 1638,1
    .subzoneskip 1638
    .dungeon !WC
step
    #xprate >1.49
    #completewith JourneytoTM
    .hs >> Use a Pedra de Regresso para voltar ao Penhasco do Trovão
    .use 6948
    .bindlocation 1638,1
    .subzoneskip 1638
    .dungeon BFD
    .dungeon !WC
step << Druid
    .goto Moonglade,44.29,45.87
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bonthen Vento do Prado|r
    .fly Thunder Bluff >> Voe para Penhasco do Trovão
    .target Bunthen Plainswind
    .cooldown item,6948,<0
    .zoneskip Moonglade,1
step
    #xprate <1.5 << !Druid
    #completewith JourneytoTM
    .goto Ashenvale,12.24,33.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Andruk|r
    .fly Thunder Bluff >>Voe para Penhasco do Trovão
    .target Andruk
    .zoneskip Thunder Bluff << !Druid
    .zoneskip Ashenvale,1 << Druid
    .dungeon WC
    --WC users still have HS in Ratchet
step << !Druid
    #xprate >1.49
    #completewith JourneytoTM
    .goto Ashenvale,12.24,33.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Andruk|r
    .fly Thunder Bluff >>Voe para Penhasco do Trovão
    .target Andruk
    .zoneskip Thunder Bluff << !Druid
    .zoneskip Ashenvale,1 << Druid
    .dungeon WC
    .dungeon BFD
    --WC users still have HS in Ratchet
step
    #xprate <1.5
    #completewith next
    .goto Thunder Bluff,69.88,30.90,80 >> Vá ao Platô dos Anciãos
step
    #xprate <1.5
    .goto Thunder Bluff,69.88,30.90
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Magatha Temível Totem|r
    .turnin 1063 >>Entregue A Bruxa Anciã
    .accept 1064 >>Aceite Ajuda Renegada
    .timer 6,Cena de A Velha Anciã
    .target Magatha Grimtotem
step
    .goto Thunder Bluff,75.65,31.57
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nara Juba Agreste|r
    .turnin 914 >>Entregue Líderes da Presa
    .target Nara Wildmane
    .isQuestComplete 914
    .dungeon WC
step
    .goto Thunder Bluff,78.61,28.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .turnin 3369 >>Entregue Em pesadelos
    .target Arch Druid Hamuul Runetotem
    .isOnQuest 3369
    .dungeon WC
step
    .goto Thunder Bluff,71.04,34.19
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bashana|r
    .turnin 6561 >>Entregue Vilania nas Profundezas Negras
    .target Bashana Runetotem
    .isQuestComplete 6561
    .dungeon BFD
step
    #xprate <1.5
    .goto Thunder Bluff,22.82,20.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zamah|r nos poços de visão
    .turnin 1064 >>Entregue Ajuda Renegada
    .accept 1065 >>Aceite A jornada para Serraria Tarren
    .turnin 962 >>Entregue Ofídeas
    .target Apothecary Zamah
step
    #optional
    #label JourneytoTM
step
    #xprate <1.5 << !Shaman
    #completewith DockTrouble << !Shaman
    #completewith CallofWater << Shaman
    .goto Thunder Bluff,47.00,49.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tal|r
    .fly Ratchet >>Voe para Vila Catraca
    .target Tal
    .zoneskip The Barrens
    .dungeon !WC << !Shaman
step
    #xprate <1.5
    .goto The Barrens,62.37,37.62
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cáliper Porcatraca|r
    .turnin 1491 >>Entregue Bebidas inteligentes
    .target Mebok Mizzyrix
    .isQuestComplete 1491
    .dungeon !WC
step
    #xprate <1.5
    #label DockTrouble
    .goto The Barrens,63.09,37.61
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Operador de Grua Mafuá|r
    .turnin 959 >> Entregue Encrencas nas Docas
    .target Crane Operator Bigglefuzz
    .isQuestComplete 959
    .dungeon !WC
step << Shaman
    #optional
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Islen Vidente da Água|r
    .turnin 1529 >>Entregue Clamor da água
    .accept 1530 >>Aceite Clamor da água
    .target +Islen Waterseer
    .goto The Barrens,65.83,43.78
    .isOnQuest 1529
step << Shaman
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Islen Vidente da Água|r
    .turnin 1528 >>Entregue Clamor da água
    .accept 1530 >>Aceite Clamor da água
    .target +Islen Waterseer
    .goto The Barrens,65.83,43.78
    .isOnQuest 1528
step << Shaman
    #optional
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Islen Vidente da Água|r
    .accept 1530 >>Aceite Clamor da água
    .target +Islen Waterseer
    .goto The Barrens,65.83,43.78
    .isQuestTurnedIn 1529
step << Shaman
    #optional
    #label CallofWater
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Islen Vidente da Água|r
    .accept 1530 >>Aceite Clamor da água
    .target +Islen Waterseer
    .goto The Barrens,65.83,43.78
step << Shaman
    #completewith next
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fly Camp Taurajo >>Voe para o Acampamento Taurajo
    .target Bragok
    .subzoneskip 378
step << Shaman
    .goto The Barrens,45.58,59.04
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeira Byula|r
    .home >>Defina sua Pedra de Regresso ao Acampamento Taurajo
    .target Innkeeper Byula
    .bindlocation 378
step << Shaman
    .goto The Barrens,43.42,77.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Salma|r
    .turnin 1530 >>Entregue Clamor da água
    .accept 1535 >>Aceite Clamor da água
    .target Brine
step << Shaman
    .goto The Barrens,44.22,76.75
    .use 7766 >> |cRXP_WARN_Encha seu|r |T132825:0|t[Odre Marrom Vazio] |cRXP_WARN_na fonte abaixo da cabana de Salma|r
    .complete 1535,1 --Filled Brown Waterskin (1)
step << Shaman
    .goto The Barrens,43.42,77.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Salma|r
    .turnin 1535 >>Entregue Clamor da água
    .accept 1536 >>Aceite Clamor da água
    .target Brine
step << Shaman
    #optional
    #completewith FlyOrg
    .hs >> Use a Pedra de Regresso para voltar ao Acampamento Taurajo
    .use 6948
    .cooldown item,6948,>0
    .bindlocation 378,1
    .subzoneskip 378
step << Shaman
    #completewith FlyOrg
    .goto The Barrens,44.85,59.14,200 >>Vá de volta para Camp Taurajo
    .cooldown item,6948,<0
    .subzoneskip 378
step << !Shaman !Tauren
    #xprate >1.49
    .goto Thunder Bluff,47.00,49.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tal|r
    .fp Thunder Bluff >>Aprenda a rota de voo de Penhasco do Trovão
    .target Tal
    .zoneskip Thunder Bluff,1
    .dungeon !BFD
    .dungeon !WC
    .cooldown item,6948,>2,1
step << !Shaman
    #xprate >1.49
    #completewith MankrikTurnins
    .hs >> Use sua Pedra de Regresso para ir à Encruzilhada
    .use 6948
    .bindlocation 380,1
    .subzoneskip 380
    .dungeon !BFD
    .cooldown item,6948,>2,1
step << !Shaman
    #xprate >1.49
    #completewith MankrikTurnins
    .goto Thunder Bluff,47.00,49.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tal|r
    .fly Crossroads >>Voe para A Encruzilhada
    .target Tal
    .zoneskip Thunder Bluff,1
    .cooldown item,6948,<0
step << Shaman
    #xprate >1.49
    #completewith MankrikTurnins
    #completewith
    .goto The Barrens,44.45,59.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Omusa Chifre Troante|r
    .fly Crossroads >>Voe para A Encruzilhada
    .target Omusa Thunderhorn
    .subzoneskip 380
step
    #xprate >1.49
    #label MankrikTurnins
    .goto The Barrens,51.95,31.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mankrik|r
    .turnin 4921 >>Entregue Perdida em combate
    .turnin 899 >> Entregue Consumido pelo ódio
    .target Mankrik
step
    #xprate >1.49
    #optional
    #completewith BarrensEnd
    .destroy 5085 >>|cRXP_WARN_Destruir os restantes|r |T133721:0|t[Presa de Javatusco Costagulha] |cRXP_WARN_pois não são mais necessários|r
step
    #xprate >1.49
    .goto The Barrens,51.50,30.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Devrak|r
    .fly Orgrimmar >> Voe para Orgrimmar
    .subzoneskip 380,1
    .target Devrak
step << Shaman
    .goto The Barrens,44.45,59.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Omusa Chifre Troante|r
    .fly Orgrimmar >>Voe para Orgrimmar
    .target Omusa Thunderhorn
    .zoneskip Orgrimmar
    .subzoneskip 380
step << !Shaman
    #completewith BarrensEnd
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fly Orgrimmar >>Voe para Orgrimmar
    .target Bragok
    .subzoneskip 392,1
step << !Shaman
    #completewith BarrensEnd
    .goto Thunder Bluff,47.00,49.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tal|r
    .fly Orgrimmar >>Voe para Orgrimmar
    .target Tal
    .zoneskip Thunder Bluff,1
step
    #optional
    #label FlyOrg
step << Warlock
    .goto Orgrimmar,48.25,45.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gan'rul Olho de Sangue|r
    .turnin 1512 >>Entregue Presente do amor
    .accept 1513 >>Aceite A vinculação
    .target Gan'rul Bloodeye
step << Warlock
    #completewith next
    .cast 9224 >>|cRXP_WARN_Use o|r |T133290:0|t[Pingente de Dogran] |cRXP_WARN_no Círculo de Evocação|r
    .use 6626
step << Warlock
    .goto Orgrimmar,49.66,50.15
    >>Mate |cRXP_ENEMY_Súcubo Evocado|r
    .complete 1513,1 --Kill Summoned Succubus (1)
    .mob Summoned Succubus
    .use 6626
step << Warlock
    .goto Orgrimmar,48.25,45.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gan'rul Olho de Sangue|r
    .turnin 1513 >>Entregue A Vinculação
    .target Gan'rul Bloodeye
step << Warlock
    .goto Orgrimmar,48.62,46.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mirket|r
    .train 6202 >> Treine suas magias de classe
    .target Mirket
    .xp <22,1
    .xp >24,1
step << Warlock
    #optional
    .goto Orgrimmar,48.62,46.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mirket|r
    .train 6223 >> Treine suas magias de classe
    .target Mirket
    .xp <24,1
step << Rogue
    #completewith next
    .goto Orgrimmar,45.64,55.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kareth|r|cRXP_BUY_. Compre uma|r |T135640:0|t[Jambiya] |cRXP_BUY_dele se você não tiver uma adaga|r
    .collect 2207,1 --Collect Jambiya (1)
    .target Kareth
step << Rogue
    .goto Orgrimmar,43.05,53.73
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Shenthul|r
    .train 921 >> Treine |T133644:0|t [Bater Carteira]
    .train 8676 >> Aprenda |T132282:0|t[Emboscar]
    .train 1943 >> Aprenda |T132302:0|t[Ruptura]
    .train 1856 >> Aprenda |T132331:0|t[Sumir]
    .train 1725 >> Aprenda |T132289:0|t[Distração]
    .train 1785 >> Aprenda |T132320:0|t[Furtividade Grau 2]
    .accept 2460 >>Aceite A saudação dos Mão Despedaçada
    .target Shenthul
step << Rogue
    .goto Orgrimmar,43.05,53.73
    >>Após |cRXP_FRIENDLY_Shenthul|r fazer a saudação, selecione-o e digite /salute
    .complete 2460,1 --Shattered Salute Performed (1)
    .target Shenthul
step << Rogue
    .goto Orgrimmar,43.05,53.73
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Shenthul|r
    .turnin 2460 >>Entregue A saudação dos Mão Despedaçada
    .accept 2458 >>Aceite Missão secreta
    .target Shenthul
step << Rogue
    .goto Orgrimmar,42.10,49.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Rekkol|r|cRXP_BUY_. Compre|r |T134387:0|t[Pó de Clarão] |cRXP_BUY_dele|r
    .collect 2928,40,2479,1 --Collect Dust of Decay (40)
    .collect 3371,40,2479,1 --Collect Empty Vial (40)
    .collect 5140,20,2479,1 --Collect Flash Powder (20)
    .target Rekkul
step << Priest/Warlock
    #ah
    .goto Orgrimmar,44.16,48.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Katis|r|cRXP_BUY_. Compre uma|r |T135139:0|t[Varinha Incandescente] |cRXP_BUY_dela|r
    >>|cRXP_WARN_Você também pode procurar algo melhor na Casa de Leilões|r
    .collect 5210,1,493,1 --Collect Burning Wand (1)
    .money <0.5808
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<17.4
    .target Katis
step << Priest/Warlock
    #ssf
    .goto Orgrimmar,44.16,48.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Katis|r|cRXP_BUY_. Compre uma|r |T135139:0|t[Varinha Incandescente] |cRXP_BUY_dela|r
    .collect 5210,1,493,1 --Collect Burning Wand (1)
    .money <0.5808
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<17.4
    .target Katis
step << Mage
    .goto Orgrimmar,38.36,85.54
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t Fale com|r |cRXP_FRIENDLY_Pephredo|r
    .train 2138 >> Treine suas magias de classe
    .target Pephredo
    .xp <22,1
    .xp >24,1
step << Mage
    #optional
    .goto Orgrimmar,38.36,85.54
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t Fale com|r |cRXP_FRIENDLY_Pephredo|r
    .train 2121 >> Treine suas magias de classe
    .target Pephredo
    .xp <24,1
step << Mage
    .goto Orgrimmar,38.66,85.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thuul|r no topo da cabana
    .train 3567 >> Aprenda |T135759:0|t[Teleporte: Orgrimmar]
    .target Thuul
step << Priest
    .goto Orgrimmar,35.59,87.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Ur'kyo|r
    .train 8103 >> Treine suas magias de classe
    .target Ur'kyo
    .xp <22,1
    .xp >24,1
step << Priest
    #optional
    .goto Orgrimmar,35.59,87.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Ur'kyo|r
    .train 3747 >> Treine suas magias de classe
    .target Ur'kyo
    .xp <24,1
step << Rogue
    #completewith MissionProbable
    .goto Orgrimmar,26.22,61.58,80,0
    .goto Orgrimmar,15.66,63.33,30,0
    .goto Orgrimmar,18.03,60.51,50 >> Entre nas Savanas pela saída ocidental
    .zoneskip The Barrens
    .isOnQuest 30 << Druid
step << Rogue/Druid
    #completewith MissionProbable
    .goto The Barrens,57.63,7.48,120,0
    .subzone 382 >> Travel to The Sludge Fen (NOT TRANSLATED IN :ptBR YET)
    .isOnQuest 30 << Druid
step << Druid
    .goto The Barrens,56.67,8.32
    >>Saqueie water for the |T133443:0|t[|cRXP_LOOT_Half Pendant of Aquatic Agility|r]
    .collect 15883,1,31,1 --Half Pendant of Aquatic Agility (1)
    .isOnQuest 30
step << Rogue
    #completewith next
    .goto The Barrens,55.70,5.89
	+Selecione |cRXP_FRIENDLY_Capataz Arruela|r, use seu |T134536:0|t[Sinalizador] DUAS VEZES e digite /salute
    >>|cRXP_WARN_Cuidado! NÃO se aproxime até ele ficar amigável ou ele atacará você!|r
    .use 8051
    .target Taskmaster Fizzule
step << Rogue
    .goto The Barrens,55.44,5.56
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Capataz Arruela|r
    .turnin 2458 >>Entregue Missão secreta
    .accept 2478 >>Aceite Missão: possível, mas não provável
    .target Taskmaster Fizzule
step << Rogue/Druid
    #optional
    #label MissionProbable
step << Rogue
    .goto The Barrens,54.80,5.97
    >>Use |T133644:0|t[Bater Carteira] no |cRXP_ENEMY_Capataz Biela|r para pegar sua |cRXP_LOOT_Chave da Torre|r
    .complete 2478,5 --Silixiz's Tower Key (1)
    .mob Foreman Silixiz
step << Rogue
    #completewith roguetowerq
    +|cRXP_WARN_Cada inimigo aqui recebe mais dano de certas habilidades|r
    >>Use |T132282:0|t[Emboscar] nos |cRXP_ENEMY_Peões Mutantes da Empreendimentos S.A.|r
    >>Use |T132302:0|t[Ruptura] nos |cRXP_ENEMY_Patrulheiros da Empreendimentos S.A.|r
    >>Use |T132292:0|t[Eviscerar] nos |cRXP_ENEMY_Vigias da Empreendimentos S.A.|r uma vez (1 ponto de combo)
step << Rogue
    #label roguetowerq
    .goto The Barrens,54.72,5.74
    >>Entre na Torre dos Ladinos e mate |cRXP_ENEMY_Peões|r, |cRXP_ENEMY_Patrulheiros|r e |cRXP_ENEMY_Vigias|r
    .complete 2478,1 --Mutated Venture Co. Drone (2)
    .mob +Mutated Venture Co. Drone
    .complete 2478,3 --Venture Co. Patroller (2)
    .mob +Venture Co. Patroller
    .complete 2478,2 --Venture Co. Lookout (2)
    .mob +Venture Co. Lookout
step << Rogue
    .goto The Barrens,54.77,5.57
    >>No topo da torre, você encontrará |cRXP_ENEMY_Capataz-chefe Puzik Gallywix|r. Pegue sua |cRXP_LOOT_Cabeça|r
    >>|cRXP_WARN_Use|r |T132282:0|t[Emboscar] |cRXP_WARN_para reduzir a vida dele à metade. Use|r |T132155:0|t[Esfaquear] |cRXP_WARN_para recuperar energia e use|r |T136205:0|t[Evasão]
	>>|cRXP_WARN_Lembre-se de usar uma Poção e|r |T132819:0|t[Chá de Cardo] |cRXP_WARN_se necessário|r
    .complete 2478,4 --Gallywix's Head (1)
    .mob Grand Foreman Puzik Gallywix
step << Rogue
    .goto The Barrens,54.77,5.57
    >>Usar sua habilidade de arrombamento para abrir a |cRXP_PICK_Caixa-forte de Gallywix|r e pegue o |cRXP_LOOT_Mistura|r.
    .complete 2478,6 --Cache of Zanzil's Altered Mixture (1)
step << Rogue/Druid
    #softcore
    #completewith next
    .deathskip >> Morra e reviva no |cRXP_FRIENDLY_Spirit Healer|r,or run to Orgrimmar through the western entrance
    .isOnQuest 30 << Druid
step << Rogue/Druid
    #hardcore
    #completewith next
    .goto Kalimdor,56.80,45.50,20,0
    .goto Orgrimmar,15.54,62.86
    .zone Orgrimmar >>Viaje para Orgrimmar pela entrada ocidental
    .isOnQuest 30 << Druid
step << Rogue/Druid
    #softcore
    .goto The Barrens,51.50,30.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Devrak|r
    .fly Orgrimmar >> Voe para Orgrimmar
    .zoneskip Orgrimmar
    .target Devrak
    .isOnQuest 30 << Druid
step << Rogue
    .goto Orgrimmar,43.05,53.73
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Shenthul|r
    .turnin 2478 >>Entregue Missão: possível, mas não provável
    .accept 2479 >>Aceite A ajuda de Hinoto
    .target Shenthul
step << Rogue
    .goto Orgrimmar,42.10,49.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Rekkol|r|cRXP_BUY_. Compre|r |T134387:0|t[Pó de Clarão] |cRXP_BUY_dele|r
    .collect 2928,40,2479,1 --Collect Dust of Decay (40)
    .collect 3371,40,2479,1 --Collect Empty Vial (40)
    .collect 5140,20,2479,1 --Collect Flash Powder (20)
    .target Rekkul
step << Shaman
    .goto Orgrimmar,38.82,36.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kardris|r
    .train 8498 >> Treine suas magias de classe
    .target Kardris Dreamseeker
    .xp <22,1
    .xp >24,1
step << Shaman
    #optional
    .goto Orgrimmar,38.82,36.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kardris|r
    .train 905 >> Treine suas magias de classe
    .target Kardris Dreamseeker
    .xp <24,1
step << Warrior
    .goto Orgrimmar,79.91,31.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Grezz|r
    .train 6192 >> Treine suas magias de classe
    .target Grezz Ragefist
    .xp <22,1
    .xp >24,1
step << Warrior
    #optional
    .goto Orgrimmar,79.91,31.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Grezz|r
    .train 5308 >> Treine suas magias de classe
    .target Grezz Ragefist
    .xp <24,1
step << Hunter
    .goto Orgrimmar,66.05,18.52
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormak|r
    .train 14323 >> Treine suas magias de classe
    .target Ormak Grimshot
    .xp <22,1
    .xp >24,1
step << Hunter
    #optional
    .goto Orgrimmar,66.05,18.52
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormak|r
    .train 14262 >> Treine suas magias de classe
    .target Ormak Grimshot
    .xp <24,1
step << Hunter
    .goto Orgrimmar,66.34,14.83
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xao'tsu|r
    .train 24558 >> Treine as magias do seu mascote
    .target Xao'tsu
    .xp <24,1
step << Rogue
    .goto Orgrimmar,48.12,80.52
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Trak'gen|r|cRXP_BUY_. Compre |r |T135423:0|t[Machado de Arremesso Mortal] |cRXP_BUY_dele|r
    .collect 25875,1,493,1 --Deadly Throwing Axe (200)
    .target Trak'gen
step << Rogue
    >>|cRXP_WARN_Se tiver|r |T134437:0|t[Antipeçonha]|cRXP_WARN_, use uma para se curar do|r |T136230:0|t[Toque de Zanzil]
    .itemcount 6452,1
    .aura 9991
    .aura 9810
step << Rogue
    .destroy 8051 >> |cRXP_WARN_Descarte o|r |T134536:0|t[Sinalizador] |cRXP_WARN_da bolsa, pois não precisa mais dela|r
    .destroy 8066 >> |cRXP_WARN_Destrua o|r |T134374:0|t[Apito do Arruela] |cRXP_WARN_da bolsa, pois não precisa mais dele|r
step << !Shaman
    .goto Orgrimmar,54.10,68.42
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeira Gryshka|r
    .home >> Defina sua Pedra de Regresso em Orgrimmar
	.target Innkeeper Gryshka
    .bindlocation 1637
    .train 3567,1 << Mage --Skips if Teleport Orgrimmar is trained
step
    #label BarrensEnd
    .goto Orgrimmar,49.1,94.5,30 >>Saia de Orgrimmar
    .zoneskip Durotar
step
    #optional
    .abandon 1486 >>Abandone Pelegos anormais
step
    #optional
    .abandon 1487 >>Abandone Erradicação de Anormais
step
    #optional
    .abandon 914 >>Abandone Líderes da Presa
step
    #optional
    .abandon 855 >>Abandone Braçadeiras de centauro
step
    #optional
    .abandon 959 >>Abandone Encrencas nas docas
step
    #optional
    .abandon 1491 >>Abandone Bebidas inteligentes
]])

RXPGuides.RegisterGuide([[
#tbc
#version 7
#group Guia RestedXP TBC (H)
<< Horde
#name 23-25 Encosta de Hillsbrad
#version 7
#subgroup RestedXP Horda 1-30
#next 25-27 Vale Gris

step
    #sticky
    #completewith EnterSFK
    .subzone 209,2 >> Agora você deve procurar um grupo para a Bastilha da Presa Negra
    .dungeon SFK
step << !Mage
    #optional
    #completewith next
    .goto Orgrimmar,49.1,94.5,30 >>Saia de Orgrimmar
    .zoneskip Durotar
step << !Mage
    .goto Durotar,50.8,13.8,40 >>Suba a Torre do Zepelim
    .zone Tirisfal Glades >>Pegue o Zepelim para Clareiras de Tirisfal
    .zoneskip Tirisfal Glades
    .zoneskip Undercity
    .zoneskip Silverpine Forest
    .zoneskip Hillsbrad Foothills
step << !Mage
    #completewith JourneytoHillsbrad
    .goto Tirisfal Glades,61.80,65.06,20,0
    .zone Undercity >> Entre em Cidade Baixa
    .zoneskip Undercity
    .dungeon SFK << !Shaman
step << !Mage
    #completewith JourneytoHillsbrad
    .goto Undercity,66.09,20.06,35,0
    .goto Undercity,64.37,23.94,35,0
    .goto Undercity,65.93,26.71,10,0
    .goto Undercity,65.89,34.03,10,0
    .goto Undercity,64.22,39.77,10,0
    .goto Undercity,65.53,43.62,15 >> Pegue o elevador até Cidade Baixa
    .dungeon SFK << !Shaman
step << Mage
    #completewith JourneytoHillsbrad
    .cast 3563 >>Lance |T135766:0|t[Teleporte: Cidade Baixa]
    .zoneskip Undercity
step << !Undead
    .goto Undercity,63.25,48.56
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Miguel|r
    .fp Undercity >> Aprenda a rota de voo de Cidade Baixa
    .target Michael Garrett
    .isQuestAvailable 9621 << BloodElf
    .isQuestAvailable 9812 << !BloodElf
    --fp not picked up yet if Barrens guide was chosen instead of Ghostlands
step
    .goto Undercity,53.74,54.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Guardião Bel'dugur|r
    .accept 1013 >>Aceite O Livro de Ur
    .target Keeper Bel'dugur
    .dungeon SFK
step
    #completewith JourneytoHillsbrad
    .goto Undercity,47.25,39.12,50,0
    .goto Undercity,46.35,43.86,10,0
    .goto Undercity,45.24,39.35,10,0
    .goto Undercity,41.32,38.40,10,0
    .goto Undercity,40.74,33.95,10,0
    .goto Undercity,34.80,33.19,15,0
    .goto Undercity,27.39,30.23,35,0
    .goto Undercity,21.89,43.35,35,0
    .goto Tirisfal Glades,51.10,71.53,50,0
    .zone Tirisfal Glades >> Saia de Cidade Baixa pelos Esgotos
    .zoneskip Silverpine Forest
    .dungeon SFK << !Shaman !Mage
step
    #completewith next
    .goto Silverpine Forest,66.69,5.09,80,0
    .zone Silverpine Forest >> Vá para Floresta de Pinhaprata
step << Druid
    #completewith next
    .goto Silverpine Forest,36.12,28.30,120 >> Viaje para o Nordeste em direção ao Grande Mar
step << Druid
    .goto Silverpine Forest,29.58,29.30
    >>Saqueie water for the |T133442:0|t[|cRXP_LOOT_Half Pendant of Aquatic Endurance|r]
    .collect 15882,1,30,1 --Half Pendant of Aquatic Agility (1)
step
    #completewith JourneytoHillsbrad
    .subzone 228 >>Vá para o Sepulcro
step
    .goto Silverpine Forest,45.62,42.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Carlos Razok|r
    .fp Sepulcher >> Aprenda a rota de voo para The Sepulcher
    .target Karos Razok
step
    .goto Silverpine Forest,44.22,39.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dalar Tessalba|r
    .accept 1014 >>Aceite Arugal tem que morrer
    .target Dalar Dawnweaver
    .dungeon SFK
step
    .goto Silverpine Forest,42.90,40.86
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Renferrel|r
    .accept 493 >> Aceite Jornada ao Contraforte de Eira dos Montes
    .target Apothecary Renferrel
step
    .goto Silverpine Forest,43.43,40.85
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hadrec|r no andar de baixo da cripta
    .accept 1098 >>Aceite Sicários na Presa Negra
    .target High Executor Hadrec
    .dungeon SFK
step
    .goto Silverpine Forest,42.90,41.99
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mura|r
    .turnin 3301 >> Entregue Mura Runa Totem
    .target Mura Runetotem
    .isOnQuest 3301
    .dungeon WC << !Shaman
step
    #label JourneytoHillsbrad
    .goto Silverpine Forest,44.18,42.68
    >>Interaja com |cRXP_PICK_Lápide de Yuriv|r no chão
    .turnin 264 >> Entregue Até que a morte nos separe
    .target Clarice Foster
    .isOnQuest 264
step
    #label EnterSFK
    .goto Silverpine Forest,44.87,67.86
    .subzone 209,2 >> Entre no portal da Bastilha da Presa Negra
    .dungeon SFK
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Sicário Vicente|r
    .turnin 1098 >> Entregue Sicários na Presa Negra
    .target Deathstalker Vincent
    .dungeon SFK
    .isOnQuest 1098
step
    >>Pegue o |cRXP_PICK_Livro de Ur|r na estante da sala de |cRXP_ENEMY_Fenrus, o Devorador|r
    .complete 1013,1 --Book of Ur(1)
    .dungeon SFK
    .isOnQuest 1013
step
    >>Mate |cRXP_ENEMY_Arquimago Arugal|r. Pegue sua |cRXP_LOOT_Cabeça|r
    .complete 1014,1 --Head of Arugal (1)
    .mob Archmage Arugal
    .dungeon SFK
    .isOnQuest 1014
step
    #hardcore
    #completewith SFKTurnins
    .goto Silverpine Forest,45.51,41.26,150,0
    .subzone 228 >>Vá para o Sepulcro
    .dungeon SFK
step
    #softcore
    #completewith SFKTurnins
    .deathskip >> Morra e reviva no |cRXP_FRIENDLY_Anjo da Cura|r
    .dungeon SFK
step
    .goto Silverpine Forest,43.43,40.85
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Hadrec|r
    .turnin 1098 >>Entregue Sicários na Presa Negra
    .target High Executor Hadrec
    .dungeon SFK
    .isQuestComplete 1098
step
    #label SFKTurnins
    .goto Silverpine Forest,44.22,39.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dalar Tessalba|r
    .turnin 1014 >>Entregue Arugal tem que morrer
    .target Dalar Dawnweaver
    .dungeon SFK
    .isQuestComplete 1014
step
    #completewith next
    .zone Hillsbrad Foothills >> Vá para Contraforte de Eira dos Montes
    .zoneskip Hillsbrad Foothills
step
    .goto Hillsbrad Foothills,20.79,47.40
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|cRXP_FRIENDLY_ Sicário Açoute|r
    .accept 494 >> Aceite Hora de atacar
    .target Deathstalker Lesh
step
    #completewith next
    .goto Hillsbrad Foothills,62.06,20.19,120 >> Vá para Serraria Tarren
    .subzoneskip 272
step
    .goto Hillsbrad Foothills,60.14,18.62
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Clarissa|r
    .fp Tarren Mill>> Aprenda a rota de voo de Serraria Tarren
    .target Zarise
    .isQuestAvailable 498
step << Rogue
    .goto Hillsbrad Foothills,61.55,19.19
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Serguei Hinoto|r
    .turnin 2479 >>Entregue A ajuda de Hinoto
    .accept 2480 >>Aceite A ajuda de Hinoto
    .timer 30,Cena de A ajuda de Hinoto
    .target Serge Hinott
step << Rogue
    .goto Hillsbrad Foothills,61.55,19.19
    >>Espere |cRXP_FRIENDLY_Serguei Hinoto|r concluir a cura
    .complete 2480,1 --Cure Completed (1)
step << Rogue
    .goto Hillsbrad Foothills,61.64,19.19
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Serguei Hinoto|r
    .turnin 2480 >>Entregue A ajuda de Hinoto
    .target Serge Hinott
step << Rogue
    #completewith TarrenMillPickups
    .cast 10723 >>|cRXP_WARN_Use|r |T134807:0|t[Óleo do Hinoto] |cRXP_WARN_para se curar de|r |T136230:0|t[Toque de Zanzil]
step << Rogue
    #completewith TarrenMillPickups
    >>|cRXP_WARN_Crie|r |T132273:0|t[Venenos Instantâneos]
    .collect 6947,20,498,1 --Collect Instant Poison (20)
step
    #xprate <1.5
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Boticário Lindolfo|r
    .turnin 1065 >> Entregue A jornada para Serraria Tarren
    .accept 1066 >> Aceite Sangue dos Inocentes
    .turnin 493 >> Entregue Jornada ao Contraforte de Eira dos Montes
    .accept 496 >> Aceite Elixir do Sofrimento
    .accept 501 >> Aceite Elixir da dor
    .target Apothecary Lydon
    .isOnQuest 1065
step
    #xprate <1.5
    #optional
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Boticário Lindolfo|r
    .accept 1066 >> Aceite Sangue dos Inocentes
    .target Apothecary Lydon
    .isQuestTurnedIn 1065
step
    #xprate >1.49
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Boticário Lindolfo|r
    .turnin 493 >> Entregue Jornada ao Contraforte de Eira dos Montes
    .accept 496 >> Aceite Elixir do Sofrimento
    .accept 501 >> Aceite Elixir da dor
    .target Apothecary Lydon
    .isOnQuest 1065
step << Shaman
    .goto Hillsbrad Foothills,62.18,20.78
    .use 7768 >>|cRXP_WARN_Use o|r |T132829:0|t[Odre Vermelho Vazio] |cRXP_WARN_no poço no meio de Serraria Tarren|r
    .complete 1536,1 --Filled Red Waterskin (1)
step
    .goto Hillsbrad Foothills,62.37,20.32
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-executora Darthalia|r
    .turnin 494 >> Entregue Hora de atacar
    .accept 527 >> Aceite A batalha de Eira dos Montes
    .target High Executor Darthalia
step << BloodElf
    .goto Hillsbrad Foothills,62.58,20.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Duskingdawn|r
    .turnin 9425 >> Entregue Relatório para Tarren Moinho
    .target Advisor Duskingdawn
    .isOnQuest 9425
step
    .goto Hillsbrad Foothills,62.64,20.76
    >>Clique no |cRXP_PICK_Cartaz de Procurado|r
    .accept 549 >> Aceite PROCURA-SE: integrantes da Camarilha
step
    .goto Hillsbrad Foothills,63.24,20.65
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Krusk|r
    .accept 498 >> Aceite O resgate
    .target Krusk
step << Hunter
    .goto Hillsbrad Foothills,62.56,19.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Keila Fuligissacra|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Afiadas] |cRXP_BUY_dele|r
    .collect 2515,1800,549,1 << Hunter --Sharp Arrow (1800)
    .target Kayren Soothallow
    .xp >25,1
step << Hunter
    .goto Hillsbrad Foothills,62.56,19.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Keila Fuligissacra|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Navalhas] |cRXP_BUY_dela|r
    .collect 3030,1800,549,1 << Hunter --Razor Arrow (1800)
    .target Kayren Soothallow
    .xp <25,1
step
    #label TarrenMillPickups
    .goto Hillsbrad Foothills,62.56,19.65
    >>Clique no |cRXP_FRIENDLY_Cartaz de Procurado|r
    .accept 567 >> Aceite Perigo!
step << Mage
	.goto Hillsbrad Foothills,62.76,19.05
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Estalajadeiro Chê|r
    .home >>Defina sua Pedra de Retorno em Tarren Moinho
	.target Innkeeper Shay
    .isQuestAvailable 498
    .bindlocation 272
    .train 3567,3 --Skips if Teleport Orgrimmar isn't trained
step
	.goto Hillsbrad Foothills,62.76,19.05
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Estalajadeiro Chê|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
	.target Innkeeper Shay
    .isQuestAvailable 498
step << Shaman/Warrior
    .goto Hillsbrad Foothills,60.43,26.18
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ott|r
    .vendor >> |cRXP_BUY_Compre um|r |T132408:0|t[Machado Impiedoso] |cRXP_BUY_dele se estiver disponível e você não tiver ainda|r
    .money <3.0195
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<21.0
    .itemcount 12249,<1
    .target Ott
    .subzoneskip 272,1
step << Rogue
    .goto Hillsbrad Foothills,60.43,26.18
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ott|r
    .vendor >> |cRXP_BUY_Compre uma|r |T135640:0|t[Faca de Lâmina Larga] |cRXP_BUY_dele se estiver disponível e você não a tiver ainda|r
    .money <2.8372
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.7
    .itemcount 12247,<1
    .target Ott
    .subzoneskip 272,1
step << Hunter
    #completewith next
    .goto Hillsbrad Foothills,62.31,19.70
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Teodoro Mont Claire|r
    .stable >> Deixe seu ajudante no estábulo. Em breve, você domará um |cRXP_ENEMY_Urso Cinzento|r e um |cRXP_ENEMY_Rastejante do Musgo da Floresta|r
    .target Theodore Mont Claire
step << Hunter
    #loop
    .goto Hillsbrad Foothills,57.93,27.85,0
    .goto Hillsbrad Foothills,57.93,27.85,60,0
    .goto Hillsbrad Foothills,58.88,32.28,60,0
    .goto Hillsbrad Foothills,61.77,36.16,60,0
    .train 16829 >>|cRXP_WARN_Lance|r |T132164:0|t[Domar Fera] |cRXP_WARN_em um|cRXP_ENEMY_ |rUrso Cinzento|r. Ataque inimigos com ele para aprender |T132140:0|t[Garra (Grau 3)]
    .train 17263 >>|cRXP_WARN_Lance|r |T132164:0|t[Domar Fera] |cRXP_WARN_em um|cRXP_ENEMY_ |rRastejante do Musgo da Floresta|r. Ataque inimigos com ele para aprender |T132278:0|t[Mordida (Grau 3)]
    .link https://www.wow-petopia.com/classic/training.php >> Clique no link para mais informações sobre treinamento de pets: https://www.wow-petopia.com/classic/training.php
    .mob Gray Bear
    .mob Forest Moss Creeper
step << Hunter
    .goto Hillsbrad Foothills,62.31,19.70
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Teodoro Mont Claire|r
    .stable >> Abandone o |cRXP_ENEMY_Urso Cinzento|r ou o |cRXP_ENEMY_Rastejante do Musgo da Floresta|r e retire seu ajudante habitual do estábulo
    .target Theodore Mont Claire
step << Rogue
    #completewith Durnholde1
    .cast 8679 >>|cRXP_WARN_Use o|r |T132273:0|t[Veneno Instantâneo] |cRXP_WARN_em suas armas|r
    .itemcount 6947,2
step
	#completewith next
    >>Mate |cRXP_ENEMY_Ursos|r e |cRXP_ENEMY_Aranhas|r pelo caminho. Pegue deles |cRXP_LOOT_Línguas|r e |cRXP_LOOT_Linfa|r
    >>|cRXP_WARN_Evite|r |cRXP_ENEMY_Ursos Cinzentos Anciãos|r |cRXP_WARN_e|r |cRXP_ENEMY_Rastejantes do Musgo Gigantes|r |cRXP_WARN_, pois são de nível alto e não vale a pena matá-los|r
	.complete 496,1 --Collect Gray Bear Tongue (x10)
    .mob +Gray Bear
    .mob +Vicious Gray Bear
    .complete 496,2 --Collect Creeper Ichor (x1)
    .mob +Forest Moss Creeper
    .isOnQuest 496
step
    #label Durnholde1
    .goto Hillsbrad Foothills,76.57,46.48,120 >> Viaje até Durnholde Keep
    .isOnQuest 549,1066,498
step
    #xprate <1.5
    #completewith Drull
    >>Mate os |cRXP_ENEMY_Ladinos da Camarilha|r, os |cRXP_ENEMY_Vigias da Camarilha|r e os |cRXP_ENEMY_Magos das Sombras da Camarilha|r.
    >>Saqueie os |cRXP_ENEMY_Magos das Sombras|r para obter |cRXP_LOOT_Ampolas de Sangue Inocente|r
    .complete 549,1 --Kill Syndicate Rogue (x10)
    .mob +Syndicate Rogue
	.complete 549,2 --Kill Syndicate Watchman (x10)
    .mob +Syndicate Watchman
	.complete 1066,1 --Collect Vial of Innocent Blood (x5)
    .mob +Syndicate Shadow Mage
    .isOnQuest 1066
step
    #optional
    #xprate <1.5
    #completewith Drull
    >>Mate os |cRXP_ENEMY_Ladinos da Camarilha|r e os |cRXP_ENEMY_Vigias da Camarilha|r
    .complete 549,1 --Kill Syndicate Rogue (x10)
    .mob +Syndicate Rogue
	.complete 549,2 --Kill Syndicate Watchman (x10)
    .mob +Syndicate Watchman
    .isNotOnQuest 1066
step
    #xprate >1.49
    #completewith Drull
    >>Mate os |cRXP_ENEMY_Ladinos da Camarilha|r e os |cRXP_ENEMY_Vigias da Camarilha|r
    .complete 549,1 --Kill Syndicate Rogue (x10)
    .mob +Syndicate Rogue
	.complete 549,2 --Kill Syndicate Watchman (x10)
    .mob +Syndicate Watchman
step
    #completewith Togthar
    .goto Hillsbrad Foothills,79.55,41.85,15,0
    >>Mate |cRXP_ENEMY_Carcereiro Elton|r. Pegue dele a |cRXP_LOOT_Chave de Ouro Desluzido|r
    >>|cRXP_WARN_Ele pode ser encontrado em frente ao quartel de|cRXP_FRIENDLY_ Tog'thar|r ou em frente a|r |cRXP_FRIENDLY_Drull|r
	.collect 3467,1,498,1 --Dull Iron Key (1)
	.mob Jailor Eston
step
    #loop
    .goto Hillsbrad Foothills,79.45,40.57,0
	.goto Hillsbrad Foothills,77.99,40.19,0
    .goto Hillsbrad Foothills,79.45,40.57,15,0
	.goto Hillsbrad Foothills,77.99,40.19,15,0
	>>Mate |cRXP_ENEMY_Carcereiro Mairo|r. Pegue dele a |cRXP_LOOT_Chave de Ouro Lustroso|r
    >>|cRXP_WARN_Ele pode ser encontrado em frente a|cRXP_FRIENDLY_ Tog'thar|r ou na base da torre|r
    .collect 3499,1,498,2 --Burnished Gold Key (1)
    .mob Jailor Marlgen
step
    #label Togthar
	.goto Hillsbrad Foothills,79.79,39.65
    >>Clique na |cRXP_PICK_Bola e Corrente|r no chão
    .complete 498,2 --Rescue Tog'thar (1)
step << Rogue/Hunter/Shaman
	.goto Hillsbrad Foothills,80.14,38.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cris|r
    >>|cRXP_BUY_Compre|r |T134590:0|t[|cRXP_FRIENDLY_Calças de Espreitar|r] |cRXP_BUY_e|r |T132603:0|t[|cRXP_FRIENDLY_Braçadeiras do Lobo|r] |cRXP_BUY_dela se estiverem disponíveis|r
    .vendor >> Venda e Repare
    .target Cris Legace
    .money <1.1374
    .itemcount 4831,<1
    .itemcount 4794,<1
    .itemStat 7,ITEM_MOD_ARMOR_SHORT,<76
    .itemStat 9,ITEM_MOD_ARMOR_SHORT,<37
    .isOnQuest 498
step << Rogue/Hunter/Shaman/Druid
	.goto Hillsbrad Foothills,80.14,38.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cris|r
    >>|cRXP_BUY_Compre|r |T134590:0|t[|cRXP_FRIENDLY_Calças de Espreitar|r] |cRXP_BUY_dela se estiver disponível|r
    .vendor >> Venda e Repare
    .target Cris Legace
    .money <0.7859
    .itemcount 4831,<1
    .itemStat 7,ITEM_MOD_ARMOR_SHORT,<76
    .isOnQuest 498
step << Rogue/Hunter/Shaman/Druid
	.goto Hillsbrad Foothills,80.14,38.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cris|r
    >>|cRXP_BUY_Compre|r |T132603:0|t[|cRXP_FRIENDLY_Braçadeiras do Lobo|r] |cRXP_BUY_dela se estiver disponível|r
    .vendor >> Venda e Repare
    .target Cris Legace
    .money <0.3515
    .itemcount 4794,<1
    .itemStat 9,ITEM_MOD_ARMOR_SHORT,<37
    .isOnQuest 498
step << Rogue/Hunter/Shaman/Druid
    #optional
    #completewith Drull
    +|cRXP_WARN_Equipe as|r |T134590:0|t[|cRXP_FRIENDLY_Calças de Espreitar|r] |cRXP_WARN_e as|r |T132603:0|t[|cRXP_FRIENDLY_Braçadeiras do Lobo|r]
    .use 4831
    .use 4794
    .itemcount 4831,1
    .itemcount 4794,1
    .itemStat 7,ITEM_MOD_ARMOR_SHORT,<76
    .itemStat 9,ITEM_MOD_ARMOR_SHORT,<37
    .isOnQuest 498
    .equip 9,4794
    .equip 7,1831
step << Rogue/Hunter/Shaman/Druid
    #optional
    #completewith Drull
    +|cRXP_WARN_Equipe as|r |T134590:0|t[|cRXP_FRIENDLY_Calças de Espreitar|r]
    .use 4831
    .itemcount 4831,1
    .itemStat 7,ITEM_MOD_ARMOR_SHORT,<76
    .isOnQuest 498
    .equip 9,4794
step << Rogue/Hunter/Shaman/Druid
    #optional
    #completewith Drull
    +|cRXP_WARN_Equipe as|r |T132603:0|t[|cRXP_FRIENDLY_Braçadeiras do Lobo|r]
    .use 4794
    .itemcount 4794,1
    .itemStat 9,ITEM_MOD_ARMOR_SHORT,<37
    .isOnQuest 498
    .equip 9,4794
step << !Rogue !Hunter !Shaman !Druid
	.goto Hillsbrad Foothills,80.14,38.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Cris|r
    .vendor >> Venda e Repare
    .target Cris Legace
    .isOnQuest 498
    .subzoneskip 275,1
step
    #loop
    .goto Hillsbrad Foothills,79.55,41.85,0
    .goto Hillsbrad Foothills,75.31,41.63,0
    .goto Hillsbrad Foothills,79.55,41.85,15,0
    .goto Hillsbrad Foothills,75.31,41.63,15,0
    >>Mate |cRXP_ENEMY_Carcereiro Elton|r. Pegue dele a |cRXP_LOOT_Chave de Ouro Desluzido|r
    >>|cRXP_WARN_Ele pode ser encontrado em frente ao quartel de|cRXP_FRIENDLY_ Tog'thar|r ou em frente a|r |cRXP_FRIENDLY_Drull|r
	.collect 3467,1,498,1 --Dull Iron Key (1)
	.mob Jailor Eston
step
    #label Drull
    .goto Hillsbrad Foothills,75.33,41.50
    >>Clique na |cRXP_PICK_Bola e Corrente|r no chão
    .complete 498,1 --Rescue Drull (1)
step
    #xprate <1.5
    #optional
    #completewith next
    >>Mate |cRXP_ENEMY_Ladinos da Camarilha|r e |cRXP_ENEMY_Vigias da Camarilha|r
    .complete 549,1 --Kill Syndicate Rogue (x10)
    .mob +Syndicate Rogue
    .complete 549,2 --Kill Syndicate Watchman (x10)
    .mob +Syndicate Watchman
step
    #xprate <1.5
    #optional
    #loop
	.goto Hillsbrad Foothills,67.22,45.85,0
	.goto Hillsbrad Foothills,67.88,47.93,40,0
	.goto Hillsbrad Foothills,67.06,50.84,40,0
	.goto Hillsbrad Foothills,66.24,48.79,40,0
	.goto Hillsbrad Foothills,65.36,48.65,40,0
	.goto Hillsbrad Foothills,64.86,47.05,40,0
	.goto Hillsbrad Foothills,65.37,46.46,40,0
	.goto Hillsbrad Foothills,66.13,45.63,40,0
	.goto Hillsbrad Foothills,67.22,45.85,40,0
    >>Mate |cRXP_ENEMY_Magos das Sombras da Camarilha|r. Saqueie-os para pegar suas |cRXP_LOOT_Ampolas|r
    >>|cRXP_WARN_Mais deles podem ser encontrados na torre ao sudoeste do forte|r
    .complete 1066,1 --Collect Vial of Innocent Blood (x5)
    .mob Syndicate Shadow Mage
    .isOnQuest 1066
step
    #loop
	.goto Hillsbrad Foothills,67.22,45.85,0
	.goto Hillsbrad Foothills,67.88,47.93,40,0
	.goto Hillsbrad Foothills,67.06,50.84,40,0
	.goto Hillsbrad Foothills,66.24,48.79,40,0
	.goto Hillsbrad Foothills,65.36,48.65,40,0
	.goto Hillsbrad Foothills,64.86,47.05,40,0
	.goto Hillsbrad Foothills,65.37,46.46,40,0
	.goto Hillsbrad Foothills,66.13,45.63,40,0
	.goto Hillsbrad Foothills,67.22,45.85,40,0
    >>Mate |cRXP_ENEMY_Ladinos da Camarilha|r e |cRXP_ENEMY_Vigias da Camarilha|r
    >>|cRXP_WARN_Mais deles podem ser encontrados na torre ao sudoeste do forte|r
    .complete 549,1 --Kill Syndicate Rogue (x10)
    .mob +Syndicate Rogue
    .complete 549,2 --Kill Syndicate Watchman (x10)
    .mob +Syndicate Watchman
step
	#completewith next
    >>Mate |cRXP_ENEMY_Ursos|r e |cRXP_ENEMY_Aranhas|r no caminho de volta à Serraria Tarren. Pegue deles |cRXP_LOOT_Línguas|r e |cRXP_LOOT_Linfa|r
    >>|cRXP_WARN_Evite|r |cRXP_ENEMY_Ursos Cinzentos Anciãos|r |cRXP_WARN_e|r |cRXP_ENEMY_Rastejantes do Musgo Gigantes|r |cRXP_WARN_, pois são de nível alto e não vale a pena matá-los|r
	.complete 496,1 --Collect Gray Bear Tongue (x10)
    .mob +Gray Bear
    .mob +Vicious Gray Bear
    .complete 496,2 --Collect Creeper Ichor (x1)
    .mob +Forest Moss Creeper
    .isOnQuest 496
step
    #completewith next
    .subzone 272 >> Volte para Serraria Tarren
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Krusk|r e |cRXP_FRIENDLY_Alta-executora Darthalia|r
    .turnin 498 >> Entregue O Resgate
    .target +Krusk
    .goto Hillsbrad Foothills,63.24,20.65
    .turnin 549 >> Entregue PROCURA-SE: integrantes da Camarilha
    .target +High Executor Darthalia
    .goto Hillsbrad Foothills,62.37,20.32
step << Hunter
    .goto Hillsbrad Foothills,62.56,19.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Keila Fuligissacra|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Afiadas] |cRXP_BUY_dele|r
    .collect 2515,1800,501,1 << Hunter --Sharp Arrow (1800)
    .target Kayren Soothallow
    .xp >25,1
    .itemcount 2515,<1000
step << Hunter
    .goto Hillsbrad Foothills,62.56,19.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Keila Fuligissacra|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Navalhas] |cRXP_BUY_dela|r
    .collect 3030,1800,501,1 << Hunter --Razor Arrow (1800)
    .target Kayren Soothallow
    .xp <25,1
    .itemcount 3030,<1000
step
	.goto Hillsbrad Foothills,62.76,19.05
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Estalajadeiro Chê|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
	.target Innkeeper Shay
    .isOnQuest 527
    .subzoneskip 272,1
step
    #xprate <1.5
    #optional
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r e |cRXP_FRIENDLY_Umpi|r
    .turnin 496 >> Entregue Elixir do Sofrimento
    .accept 499 >> Aceite Elixir do Sofrimento
    .target +Apothecary Lydon
    .goto Hillsbrad Foothills,61.44,19.05
    .turnin 499 >> Entregue Elixir do Sofrimento
    .target +Umpi
    .goto Hillsbrad Foothills,61.53,19.17
    .isQuestComplete 496
step
    #xprate <1.5
    #optional
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r e |cRXP_FRIENDLY_Umpi|r
    .accept 499 >> Aceite Elixir do Sofrimento
    .target +Apothecary Lydon
    .goto Hillsbrad Foothills,61.44,19.05
    .turnin 499 >> Entregue Elixir do Sofrimento
    .target +Umpi
    .goto Hillsbrad Foothills,61.53,19.17
    .isQuestTurnedIn 496
step
    #xprate <1.5
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r
    .turnin 1066 >> Entregue Sangue dos Inocentes
    .goto Hillsbrad Foothills,61.44,19.05
    .target Apothecary Lydon
    .isQuestComplete 1066
step
    #optional
    #completewith FarmerRay
    .destroy 3499 >>|cRXP_WARN_Descarte a|r |T134238:0|t[Chave de Ouro Lustroso] |cRXP_WARN_das suas bolsas, pois ela não é mais necessária|r
step
    #optional
    #completewith FarmerRay
    .destroy 3467 >>|cRXP_WARN_Descarte a|r |T134237:0|t[Chave de Ouro Desluzido] |cRXP_WARN_das suas bolsas, pois ela não é mais necessária|r
step
	#completewith Fields1
    >>Mate |cRXP_ENEMY_Leões da Montanha Esfomeados|r. Pegue deles |cRXP_LOOT_Sangue de Leão da Montanha|r
	.complete 501,1 --Collect Mountain Lion Blood (x10)
    .mob Starving Mountain Lion
step
	#completewith Fields1
    >>Mate |cRXP_ENEMY_Ursos|r e |cRXP_ENEMY_Aranhas|r no caminho de volta à Serraria Tarren. Pegue deles |cRXP_LOOT_Línguas|r e |cRXP_LOOT_Linfa|r
    >>|cRXP_WARN_Evite|r |cRXP_ENEMY_Ursos Cinzentos Anciãos|r |cRXP_WARN_e|r |cRXP_ENEMY_Rastejantes do Musgo Gigantes|r |cRXP_WARN_, pois são de nível alto e não vale a pena matá-los|r
	.complete 496,1 --Collect Gray Bear Tongue (x10)
    .mob +Gray Bear
    .mob +Vicious Gray Bear
    .complete 496,2 --Collect Creeper Ichor (x1)
    .mob +Forest Moss Creeper
    .isOnQuest 496
step
    #label Fields1
    .goto Hillsbrad Foothills,36.7,39.4
    .subzone 286 >> Vá aos Campos de Eira dos Montes
    .isOnQuest 527
step
    #completewith FarmerRay
	>>Mate |cRXP_ENEMY_Fazendeiros de Eira dos Montes|r e |cRXP_ENEMY_Lavradores de Eira dos Montes|r nos campos e ao redor deles
    >>|cRXP_WARN_Cuidado.|r |cRXP_ENEMY_Fazendeiros de Eira dos Montes|r |cRXP_WARN_podem usar|r |T132343:0|t[Desarmar] |cRXP_WARN_em você|r << Rogue/Warrior/Shaman/Paladin
    .complete 527,1 --Kill Hillsbrad Farmer (x6)
    .mob +Hillsbrad Farmer
	.complete 527,2 --Kill Hillsbrad Farmhand (x6)
    .mob +Hillsbrad Farmhand
    .isOnQuest 527
step
    #loop
    .goto Hillsbrad Foothills,36.7,39.4,0
    .goto Hillsbrad Foothills,35.2,37.6,0
    .goto Hillsbrad Foothills,35.1,41.0,0
    .goto Hillsbrad Foothills,36.7,39.4,30,0
    .goto Hillsbrad Foothills,35.2,37.6,30,0
    .goto Hillsbrad Foothills,35.1,41.0,30,0
    >>Mate |cRXP_ENEMY_Fazendeiro Pegaz|r
    >>|cRXP_WARN_Ele pode aparecer em três locais diferentes: na casa, no celeiro ou no campo|r
    .complete 527,4 --Farmer Getz (1)
    .unitscan Farmer Getz
    .isOnQuest 527
step
    #label FarmerRay
    #loop
    .goto Hillsbrad Foothills,33.28,34.65,0
    .goto Hillsbrad Foothills,33.65,35.44,30,0
    .goto Hillsbrad Foothills,32.90,35.23,10,0
    .goto Hillsbrad Foothills,33.23,34.65,10,0
    .goto Hillsbrad Foothills,32.69,34.77,8,0
    .goto Hillsbrad Foothills,32.88,34.99,8,0
    .goto Hillsbrad Foothills,33.28,34.65,10,0
    >>Mate |cRXP_ENEMY_Fazendeiro Raí|r
    >>|cRXP_WARN_Ele pode aparecer do lado de fora, sob a parreira, ou no primeiro ou segundo andar da casa|r
    .complete 527,3 --Farmer Ray (1)
    .unitscan Farmer Ray
    .isOnQuest 527
step
    #loop
    .goto Hillsbrad Foothills,31.30,37.08,0
    .goto Hillsbrad Foothills,31.30,37.08,40,0
    .goto Hillsbrad Foothills,33.81,40.91,40,0
    .goto Hillsbrad Foothills,35.49,40.36,40,0
	>>Mate |cRXP_ENEMY_Fazendeiros de Eira dos Montes|r e |cRXP_ENEMY_Lavradores de Eira dos Montes|r nos campos e ao redor deles
    >>|cRXP_WARN_Cuidado.|r |cRXP_ENEMY_Fazendeiros de Eira dos Montes|r |cRXP_WARN_podem usar|r |T132343:0|t[Desarmar] |cRXP_WARN_em você|r << Rogue/Warrior/Shaman/Paladin
    .complete 527,1 --Kill Hillsbrad Farmer (x6)
    .mob +Hillsbrad Farmer
	.complete 527,2 --Kill Hillsbrad Farmhand (x6)
    .mob +Hillsbrad Farmhand
    .isOnQuest 527
step
    #optional
	#completewith TarrenMillTurnins2
    .subzone 272 >>Vá para Serraria Tarren
step
	#completewith TarrenMillTurnins2
    >>Mate |cRXP_ENEMY_Ursos Cinzentos|r e |cRXP_ENEMY_Leões da Montanha Esfomeados|r. Pegue deles |cRXP_LOOT_Línguas de Urso Cinzento|r e |cRXP_LOOT_Sangue de Leão da Montanha|r
	.complete 496,1 --Collect Gray Bear Tongue (x10)
    .mob +Gray Bear
    .mob +Vicious Gray Bear
	.complete 501,1 --Collect Mountain Lion Blood (x10)
    .mob +Starving Mountain Lion
    .isOnQuest 496
step
    #optional
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r, |cRXP_FRIENDLY_Alta-executora Darthalia|r e |cRXP_FRIENDLY_Necroguarda Sandoval|r
    .turnin 496 >> Entregue Elixir do Sofrimento
    .accept 499 >> Aceite Elixir do Sofrimento
    .turnin 501 >> Entregue Elixir da dor
    .accept 502 >> Aceite Elixir da dor
    .target +Apothecary Lydon
    .goto Hillsbrad Foothills,61.44,19.05
    .turnin 527 >> Entregue A batalha de Eira dos Montes
    .accept 528 >> Aceite A batalha de Eira dos Montes
    .target +High Executor Darthalia
    .goto Hillsbrad Foothills,62.37,20.32
    .accept 546 >> Aceite Lembrancinhas da morte
    .target +Deathguard Samsa
    .goto Hillsbrad Foothills,62.11,19.68
    .isQuestComplete 496
    .isQuestComplete 501
step
    #optional
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r, |cRXP_FRIENDLY_Alta-executora Darthalia|r e |cRXP_FRIENDLY_Necroguarda Sandoval|r
    .turnin 496 >> Entregue Elixir do Sofrimento
    .accept 499 >> Aceite Elixir do Sofrimento
    .target +Apothecary Lydon
    .goto Hillsbrad Foothills,61.44,19.05
    .turnin 527 >> Entregue A batalha de Eira dos Montes
    .accept 528 >> Aceite A batalha de Eira dos Montes
    .target +High Executor Darthalia
    .goto Hillsbrad Foothills,62.37,20.32
    .accept 546 >> Aceite Lembrancinhas da morte
    .target +Deathguard Samsa
    .goto Hillsbrad Foothills,62.11,19.68
    .isQuestComplete 496
step
    #optional
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r, |cRXP_FRIENDLY_Alta-executora Darthalia|r e |cRXP_FRIENDLY_Necroguarda Sandoval|r
    .turnin 501 >> Entregue Elixir da dor
    .accept 502 >> Aceite Elixir da dor
    .target +Apothecary Lydon
    .goto Hillsbrad Foothills,61.44,19.05
    .turnin 527 >> Entregue A batalha de Eira dos Montes
    .accept 528 >> Aceite A batalha de Eira dos Montes
    .target +High Executor Darthalia
    .goto Hillsbrad Foothills,62.37,20.32
    .accept 546 >> Aceite Lembrancinhas da morte
    .target +Deathguard Samsa
    .goto Hillsbrad Foothills,62.11,19.68
    .isQuestComplete 501
step
    #optional
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r
    .accept 499 >> Aceite Elixir do Sofrimento
    .isQuestTurnedIn 496
step
    #optional
    .goto Hillsbrad Foothills,61.55,19.18
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Umpi|r
    .turnin 499 >> Entregue Elixir do Sofrimento
    .target Umpi
    .isQuestTurnedIn 496
step
    #optional
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-executora Darthalia|r e |cRXP_FRIENDLY_Necroguarda Sandoval|r
    .turnin 527 >> Entregue A batalha de Eira dos Montes
    .accept 528 >> Aceite A batalha de Eira dos Montes
    .target +High Executor Darthalia
    .goto Hillsbrad Foothills,62.37,20.32
    .accept 546 >> Aceite Lembrancinhas da morte
    .target +Deathguard Samsa
    .goto Hillsbrad Foothills,62.11,19.68
    .isQuestComplete 527
step
    #optional
    #label TarrenMillTurnins2
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-executora Darthalia|r e |cRXP_FRIENDLY_Necroguarda Sandoval|r
    .accept 528 >> Aceite A batalha de Eira dos Montes
    .target +High Executor Darthalia
    .goto Hillsbrad Foothills,62.37,20.32
    .accept 546 >> Aceite Lembrancinhas da morte
    .goto Hillsbrad Foothills,62.11,19.68
    .target +Deathguard Samsa
    .isQuestTurnedIn 527
step
	.goto Hillsbrad Foothills,62.76,19.05
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Estalajadeiro Chê|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
	.target Innkeeper Shay
    .isQuestAvailable 528
    .subzoneskip 272,1
step
	#completewith Fields2
    >>Mate |cRXP_ENEMY_Ursos Cinzentos|r e |cRXP_ENEMY_Leões da Montanha Esfomeados|r. Pegue deles |cRXP_LOOT_Línguas de Urso Cinzento|r e |cRXP_LOOT_Sangue de Leão da Montanha|r
	.complete 496,1 --Collect Gray Bear Tongue (x10)
    .mob +Gray Bear
    .mob +Vicious Gray Bear
	.complete 501,1 --Collect Mountain Lion Blood (x10)
    .mob +Starving Mountain Lion
    .isOnQuest 496
    .isOnQuest 501
step
	#completewith Fields2
    >>Mate |cRXP_ENEMY_Ursos Cinzentos|r. Pegue deles |cRXP_LOOT_Línguas de Urso Cinzento|r
	.complete 496,1 --Collect Gray Bear Tongue (x10)
    .mob Gray Bear
    .mob Vicious Gray Bear
    .isQuestTurnedIn 501
    .isOnQuest 496
step
	#completewith Fields2
    >>Mate |cRXP_ENEMY_Leões da Montanha Esfomeados|r. Pegue deles |cRXP_LOOT_Sangue de Leão da Montanha|r
	.complete 501,1 --Collect Mountain Lion Blood (x10)
    .mob Starving Mountain Lion
    .isQuestTurnedIn 496
    .isOnQuest 501
step
    #label Fields2
	.goto Hillsbrad Foothills,32.67,35.33
    .subzone 286 >> Vá aos Campos de Eira dos Montes
    .isOnQuest 528
step
    #completewith HillsbradPeasants
    >>Mate |cRXP_ENEMY_Hillsbrad Humans|r. Saqueie-os para obter |cRXP_LOOT_Caveira|r
    >>|cRXP_WARN_Não é necessário concluir esta missão agora|r
    .complete 546,1 --Hillsbrad Human Skull (30)
    .isOnQuest 546
step
    #completewith next
	.goto Hillsbrad Foothills,32.67,35.33
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Fido|r
    >>|cRXP_WARN_Aguarde o fim da cena e depois mate|r |cRXP_ENEMY_Fido Enraivecido|r
    >>|cRXP_ENEMY_Fido Enraivecido|r |cRXP_WARN_concede tanta experiência quanto uma missão completa|r
    .turnin 502 >> Entregue Elixir da dor
    .timer 9,Cena de Fido (FIQUE ALERTA)
    .mob Stanley
    .isQuestTurnedIn 501
step
    #loop
    .line Hillsbrad Foothills,36.54,39.44,35.36,38.73,33.98,38.78,32.56,40.03,32.58,38.17,32.66,36.08,32.92,35.25,32.66,36.08,32.58,38.17,32.56,40.03,32.65,41.12,32.45,42.58,31.27,42.06,30.53,40.56,31.27,42.06,32.45,42.58,32.41,43.85,32.46,44.59,32.29,45.13
    .goto Hillsbrad Foothills,36.54,39.44,0
    .goto Hillsbrad Foothills,36.54,39.44,40,0
    .goto Hillsbrad Foothills,35.36,38.73,40,0
    .goto Hillsbrad Foothills,33.98,38.78,40,0
    .goto Hillsbrad Foothills,32.56,40.03,40,0
    .goto Hillsbrad Foothills,32.58,38.17,40,0
    .goto Hillsbrad Foothills,32.66,36.08,40,0
    .goto Hillsbrad Foothills,32.92,35.25,40,0
    .goto Hillsbrad Foothills,32.56,40.03,40,0
    .goto Hillsbrad Foothills,32.65,41.12,40,0
    .goto Hillsbrad Foothills,32.45,42.58,40,0
    .goto Hillsbrad Foothills,31.27,42.06,40,0
    .goto Hillsbrad Foothills,30.53,40.56,40,0
    .goto Hillsbrad Foothills,31.27,42.06,40,0
    .goto Hillsbrad Foothills,32.45,42.58,40,0
    .goto Hillsbrad Foothills,32.41,43.85,40,0
    .goto Hillsbrad Foothills,32.46,44.59,40,0
    .goto Hillsbrad Foothills,32.29,45.13,40,0
    .goto Hillsbrad Foothills,32.45,42.58,40,0
    .goto Hillsbrad Foothills,32.56,40.03,40,0
    >>Mate o |cRXP_ENEMY_Cidadão Wilkes|r
    >>|cRXP_WARN_Ele patrulha as ruas da cidade|r
	.complete 567,2 --Kill Citizen Wilkes (x1)
    .unitscan Citizen Wilkes
    .unitscan Enraged Stanley
    .isOnQuest 567
step
	.goto Hillsbrad Foothills,32.67,35.33
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Fido|r
    >>|cRXP_WARN_Aguarde o fim da cena e depois mate|r |cRXP_ENEMY_Fido Enraivecido|r
    >>|cRXP_ENEMY_Fido Enraivecido|r |cRXP_WARN_concede tanta experiência quanto uma missão completa|r
    .turnin 502 >> Entregue Elixir da dor
    .timer 9,Cena de Fido (FIQUE ALERTA)
    .mob Stanley
    .isQuestTurnedIn 501
step
    #completewith next
	>>Mate |cRXP_ENEMY_Camponeses de Eira dos Montes|r
	.complete 528,1 --Kill Hillsbrad Peasant (x15)
    .mob Hillsbrad Peasant
    .isQuestTurnedIn 527
step
    #label Kalaba
	.goto Hillsbrad Foothills,36.00,46.50
    >>Mate |cRXP_ENEMY_Fazendeira Kalaba|r
    .complete 567,4 --Kill Farmer Kalaba (x1)
    .mob Farmer Kalaba
    .isOnQuest 567
step
    #label HillsbradPeasants
    #loop
	.goto Hillsbrad Foothills,36.64,45.21,0
	.goto Hillsbrad Foothills,36.03,44.40,25,0
	.goto Hillsbrad Foothills,34.36,44.62,25,0
	.goto Hillsbrad Foothills,33.82,45.75,25,0
	.goto Hillsbrad Foothills,33.25,48.54,25,0
	.goto Hillsbrad Foothills,34.59,48.13,25,0
	.goto Hillsbrad Foothills,35.29,47.28,25,0
	.goto Hillsbrad Foothills,36.49,47.49,25,0
	.goto Hillsbrad Foothills,36.64,45.21,25,0
	>>Mate |cRXP_ENEMY_Camponeses de Eira dos Montes|r
	.complete 528,1 --Kill Hillsbrad Peasant (x15)
    .mob Hillsbrad Peasant
    .isQuestTurnedIn 527
step
    #completewith next
    >>Termine de matar |cRXP_ENEMY_Leões da Montanha|r. Pegue o |cRXP_LOOT_Sangue|r deles
	.complete 501,1 --Collect Mountain Lion Blood (x10)
    .mob Starving Mountain Lion
    .isOnQuest 501
step
    #loop
	.goto Hillsbrad Foothills,40.88,33.87,60,0
	.goto Hillsbrad Foothills,40.86,37.40,60,0
	.goto Hillsbrad Foothills,40.85,39.42,60,0
	.goto Hillsbrad Foothills,38.50,38.04,60,0
	.goto Hillsbrad Foothills,37.68,41.23,60,0
	.goto Hillsbrad Foothills,38.71,42.66,60,0
	.goto Hillsbrad Foothills,40.40,44.65,60,0
	.goto Hillsbrad Foothills,44.39,41.34,60,0
	.goto Hillsbrad Foothills,45.23,39.62,60,0
	.goto Hillsbrad Foothills,43.87,37.01,60,0
	.goto Hillsbrad Foothills,49.75,34.33,60,0
	.goto Hillsbrad Foothills,52.06,36.86,60,0
	.goto Hillsbrad Foothills,51.91,32.97,60,0
	.goto Hillsbrad Foothills,52.39,29.27,60,0
	.goto Hillsbrad Foothills,57.38,22.85,60,0
	.goto Hillsbrad Foothills,57.09,25.67,60,0
	.goto Hillsbrad Foothills,58.08,28.07,60,0
	.goto Hillsbrad Foothills,56.88,28.85,60,0
	.goto Hillsbrad Foothills,59.68,30.90,60,0
	.goto Hillsbrad Foothills,57.71,34.06,60,0
	.goto Hillsbrad Foothills,59.89,36.74,60,0
	.goto Hillsbrad Foothills,62.63,37.64,60,0
	.goto Hillsbrad Foothills,64.73,38.03,60,0
	.goto Hillsbrad Foothills,66.52,34.52,60,0
    >>Termine de matar |cRXP_ENEMY_Ursos|r. Pegue as |cRXP_LOOT_Línguas|r deles
	.complete 496,1 --Collect Gray Bear Tongue (x10)
    .mob Gray Bear
    .mob Vicious Gray Bear
    .isOnQuest 496
step
    #loop
	.goto Hillsbrad Foothills,40.88,33.87,60,0
	.goto Hillsbrad Foothills,40.86,37.40,60,0
	.goto Hillsbrad Foothills,40.85,39.42,60,0
	.goto Hillsbrad Foothills,38.50,38.04,60,0
	.goto Hillsbrad Foothills,37.68,41.23,60,0
	.goto Hillsbrad Foothills,38.71,42.66,60,0
	.goto Hillsbrad Foothills,40.40,44.65,60,0
	.goto Hillsbrad Foothills,44.39,41.34,60,0
	.goto Hillsbrad Foothills,45.23,39.62,60,0
	.goto Hillsbrad Foothills,43.87,37.01,60,0
	.goto Hillsbrad Foothills,49.75,34.33,60,0
	.goto Hillsbrad Foothills,52.06,36.86,60,0
	.goto Hillsbrad Foothills,51.91,32.97,60,0
	.goto Hillsbrad Foothills,52.39,29.27,60,0
	.goto Hillsbrad Foothills,57.38,22.85,60,0
	.goto Hillsbrad Foothills,57.09,25.67,60,0
	.goto Hillsbrad Foothills,58.08,28.07,60,0
	.goto Hillsbrad Foothills,56.88,28.85,60,0
	.goto Hillsbrad Foothills,59.68,30.90,60,0
	.goto Hillsbrad Foothills,57.71,34.06,60,0
	.goto Hillsbrad Foothills,59.89,36.74,60,0
	.goto Hillsbrad Foothills,62.63,37.64,60,0
	.goto Hillsbrad Foothills,64.73,38.03,60,0
	.goto Hillsbrad Foothills,66.52,34.52,60,0
    >>Termine de matar |cRXP_ENEMY_Leões da Montanha|r. Pegue o |cRXP_LOOT_Sangue|r deles
	.complete 501,1 --Collect Mountain Lion Blood (x10)
    .isOnQuest 501
    .mob Starving Mountain Lion
step
    #loop
	.goto Hillsbrad Foothills,62.85,38.74,60,0
	.goto Hillsbrad Foothills,62.24,39.96,60,0
	.goto Hillsbrad Foothills,60.92,37.92,60,0
	.goto Hillsbrad Foothills,59.62,33.33,60,0
	.goto Hillsbrad Foothills,56.88,29.73,60,0
	.goto Hillsbrad Foothills,59.80,27.72,60,0
	.goto Hillsbrad Foothills,57.63,24.16,60,0
	.goto Hillsbrad Foothills,56.47,16.42,60,0
	.goto Hillsbrad Foothills,59.36,14.55,60,0
	.goto Hillsbrad Foothills,60.54,13.67,60,0
	.goto Hillsbrad Foothills,62.65,12.90,60,0
	.goto Hillsbrad Foothills,64.43,10.22,60,0
	.goto Hillsbrad Foothills,65.18,6.93,60,0
	.goto Hillsbrad Foothills,65.31,5.76,60,0
	.goto Hillsbrad Foothills,66.90,9.02,60,0
	.goto Hillsbrad Foothills,70.39,8.89,60,0
	.goto Hillsbrad Foothills,68.86,10.18,60,0
	.goto Hillsbrad Foothills,67.35,12.95,60,0
	.goto Hillsbrad Foothills,71.38,19.81,60,0
	.goto Hillsbrad Foothills,71.78,21.89,60,0
	.goto Hillsbrad Foothills,64.85,24.92,60,0
	.goto Hillsbrad Foothills,66.68,28.15,60,0
	.goto Hillsbrad Foothills,69.76,31.89,60,0
	.goto Hillsbrad Foothills,67.62,37.65,60,0
	>>Termine de matar |cRXP_ENEMY_Rastejantes do Musgo da Floresta|r e |cRXP_ENEMY_Rastejantes do Musgo Gigantes|r. Pegue o |cRXP_LOOT_Pus|r deles
    .complete 496,2 --Collect Creeper Ichor (x1)
    .mob Forest Moss Creeper
    .mob Giant Moss Creeper
    .isOnQuest 496
step << Mage
    .hs >>Use sua Pedra de Regresso para ir a Serraria Tarren
    .use 6948
    .subzoneskip 272
    .bindlocation 272,1
    .cooldown item,6948,>0,1
    .train 3567,3 --Skips if Teleport Orgrimmar isn't trained
step << !Mage
    #optional
	#completewith TarrenMillTurnins3
    .subzone 272 >>Vá para Serraria Tarren
step
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r
    .turnin 496 >> Entregue Elixir do Sofrimento
    .accept 499 >> Aceite Elixir do Sofrimento
    .turnin 501 >> Entregue Elixir da dor
    .accept 502 >> Aceite Elixir da dor
    .target Apothecary Lydon
    .isQuestComplete 496
    .isQuestComplete 501
step
    #optional
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r
    .turnin 496 >> Entregue Elixir do Sofrimento
    .accept 499 >> Aceite Elixir do Sofrimento
    .target Apothecary Lydon
    .isQuestComplete 496
step
    #optional
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r
    .turnin 501 >> Entregue Elixir da dor
    .accept 502 >> Aceite Elixir da dor
    .target Apothecary Lydon
    .isQuestComplete 501
step
    #optional
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r
    .accept 499 >> Aceite Elixir do Sofrimento
    .target Apothecary Lydon
    .isQuestTurnedIn 496
step
    #optional
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r
    .accept 502 >> Aceite Elixir da dor
    .target Apothecary Lydon
    .isQuestTurnedIn 501
step
    #xprate <1.5
    .goto Hillsbrad Foothills,61.44,19.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Lindolfo|r
    .accept 1067 >> Aceite Volte ao Penhasco do Trovão
    .target Apothecary Lydon
    .isQuestTurnedIn 1066
step
    .goto Hillsbrad Foothills,61.53,19.17
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Umpi|r
    .turnin 499 >> Entregue Elixir do Sofrimento
    .target Umpi
    .isQuestTurnedIn 496
step
    .goto Hillsbrad Foothills,62.37,20.32
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-executora Darthalia|r
    .turnin 528 >> Entregue A batalha de Eira dos Montes
    .accept 529 >> Aceite A batalha de Eira dos Montes
    .target High Executor Darthalia
    .isQuestComplete 528
step
    #optional
    .goto Hillsbrad Foothills,62.37,20.32
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-executora Darthalia|r
    .accept 529 >> Aceite A batalha de Eira dos Montes
    .target High Executor Darthalia
    .isQuestTurnedIn 528
step
    #label TarrenMillTurnins3
	.goto Hillsbrad Foothills,62.76,19.05
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Estalajadeiro Chê|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
	.target Innkeeper Shay
    .isOnQuest 529
    .subzoneskip 272,1
step << Hunter
    .goto Hillsbrad Foothills,62.56,19.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Keila Fuligissacra|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Afiadas] |cRXP_BUY_dele|r
    .collect 2515,1800,529,1 << Hunter --Sharp Arrow (1800)
    .target Kayren Soothallow
    .itemcount 2515,<1000
    .xp >25,1
step << Hunter
    .goto Hillsbrad Foothills,62.56,19.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Keila Fuligissacra|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Navalhas] |cRXP_BUY_dela|r
    .collect 3030,1800,529,1 << Hunter --Razor Arrow (1800)
    .target Kayren Soothallow
    .xp <25,1
    .itemcount 3030,<1000
step << Shaman/Warrior
    #optional
    .goto Hillsbrad Foothills,60.43,26.18
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ott|r
    .vendor >> |cRXP_BUY_Compre um|r |T132408:0|t[Machado Impiedoso] |cRXP_BUY_dele se estiver disponível e você não tiver ainda|r
    .money <3.0195
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<21.0
    .itemcount 12249,<1
    .target Ott
    .subzoneskip 272,1
step << Rogue
    #optional
    .goto Hillsbrad Foothills,60.43,26.18
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ott|r
    .vendor >> |cRXP_BUY_Compre uma|r |T135640:0|t[Faca de Lâmina Larga] |cRXP_BUY_dele se estiver disponível e você não a tiver ainda|r
    .money <2.8372
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.7
    .itemcount 12247,<1
    .target Ott
    .subzoneskip 272,1
step
    #label Fields3
	.goto Hillsbrad Foothills,32.67,35.33
    .subzone 286 >> Vá aos Campos de Eira dos Montes
    .isOnQuest 529
step
	.goto Hillsbrad Foothills,32.67,35.33
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Fido|r
    >>|cRXP_WARN_Aguarde o fim da cena e depois mate|r |cRXP_ENEMY_Fido Enraivecido|r
    >>|cRXP_ENEMY_Fido Enraivecido|r |cRXP_WARN_concede tanta experiência quanto uma missão completa|r
    .turnin 502 >> Entregue Elixir da dor
    .timer 9,Cena de Fido (FIQUE ALERTA)
    .mob Stanley
    .isQuestTurnedIn 501
step
    #hardcore
    #completewith HillsbradBlacksmith
    +|cRXP_WARN_Há até 4 inimigos dentro da ferraria e mais diretamente fora. Puxe-os para longe com segurança até que a ferraria seja limpa|r
    >>|cRXP_WARN_Cuidado com |cRXP_ENEMY_Conselheiro de Eira dos Montes|r quando lançam|r |T135846:0|t[Seta de Gelo] |cRXP_WARN_o que torna a fuga difícil|r
step
    #completewith next
	>>Mate |cRXP_ENEMY_Ferreiro Verrintão|r e |cRXP_ENEMY_Ferreiros Aprendizes de Eira dos Montes|r
	.complete 529,1 --Kill Blacksmith Verringtan (x1)
	.unitscan +Blacksmith Verringtan
    .complete 529,2 --Kill Hillsbrad Apprentice Blacksmith (x4)
	.mob +Hillsbrad Apprentice Blacksmith
    .isQuestTurnedIn 528
step
    .goto Hillsbrad Foothills,32.02,45.45
    >>Pegue o |cRXP_PICK_Carregamento de Ferro|r para obter o |T132761:0|t[|cRXP_LOOT_Carregamento de Ferro|r]
    .complete 529,3 --Collect Shipment of Iron (x1)
    .isQuestTurnedIn 528
step
    #label HillsbradBlacksmith
    .goto Hillsbrad Foothills,32.65,45.48,20,0
    .goto Hillsbrad Foothills,31.87,46.66,20,0
    .goto Hillsbrad Foothills,32.23,45.32
	>>Mate |cRXP_ENEMY_Ferreiro Verrintão|r e |cRXP_ENEMY_Ferreiros Aprendizes de Eira dos Montes|r
	.complete 529,1 --Kill Blacksmith Verringtan (x1)
	.unitscan +Blacksmith Verringtan
    .complete 529,2 --Kill Hillsbrad Apprentice Blacksmith (x4)
	.mob +Hillsbrad Apprentice Blacksmith
    .isQuestTurnedIn 528
step << Druid
    #completewith AquaticFormQ
    .cast 18960 >>Lance [Teleporte: Clareira da Lua]
    .zoneskip Moonglade
step << Druid
    #optional
    .goto Moonglade,52.53,40.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Loganaar|r
    .train 1822 >>Treine suas magias de classe
    .target Loganaar
    .xp <24,1
    .xp >26,1
step << Druid
    .goto Moonglade,52.53,40.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Loganaar|r
    .train 1850 >>Treine suas magias de classe
    .target Loganaar
    .xp <26,1
step << Druid
    .goto Moonglade,36.026,41.374
    >>|cRXP_WARN_Combine as duas metades do pingente no Santuário de Remulos para obter o|r |cRXP_LOOT_Pingente do Leão Marinho|r
    .collect 15882,1,30,1,1
    .collect 15883,1,30,1,1
    .complete 30,1 --Pendant of the Sea Lion
    .itemcount 15882,1
step << Druid
    .goto Moonglade,56.21,30.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dendrite Stellardor|r
    .turnin 30 >> Entregue Missão do leão marinho
    .accept 31 >> Aceite Forma aquática
    .target Dendrite Starblaze
    .isQuestComplete 30
step << Druid
    #label AquaticFormQ
    #optional
    .goto Moonglade,56.21,30.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dendrite Stellardor|r
    .accept 31 >> Aceite Forma aquática
    .target Dendrite Starblaze
    .isQuestTurnedIn 30
step << Mage
    .cast 3567 >>|cRXP_WARN_Lance|r |T135759:0|t[Teleporte: Orgrimmar]
    .zoneskip Orgrimmar
    .train 3567,3
step << !Shaman
    .hs >> Use sua Pedra de Regresso para Orgrimmar
    .use 6948
    .bindlocation 1637,1
    .zoneskip Orgrimmar
    .train 3567,1 << Mage--Skips if Teleport Orgrimmar is trained
step << Shaman
    .hs >> Use a Pedra de Regresso para voltar ao Acampamento Taurajo
    .use 6948
    .zoneskip Orgrimmar
    .bindlocation 378,1
    .subzoneskip 378
step << Shaman
    #completewith CallofWater4
    .goto The Barrens,43.42,77.41,100 >>Vá para o sul em direção a |cRXP_FRIENDLY_Salma|r
step << Shaman
    #label CallofWater4
    .goto The Barrens,43.42,77.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Salma|r
    .turnin 1536 >>Entregue Clamor da água
    .accept 1534 >>Aceite Clamor da água
    .target Brine
step << Shaman
    #completewith next
    .subzone 378 >>Vá de volta para Camp Taurajo
step << Shaman
    #completewith next
    .goto The Barrens,44.45,59.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Omusa Chifre Troante|r
    .fly Orgrimmar >>Voe para Orgrimmar
    .target Omusa Thunderhorn
    .zoneskip Orgrimmar
step << !Mage !Shaman
    .goto Orgrimmar,54.65,67.65
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Taberneiro Morag|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
	.target Barkeep Morag
    .isQuestAvailable 6503
step
    .goto Orgrimmar,49.57,69.07
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Karus|r
    .bankdeposit 3692 >> Deposite seus |T133730:0|t[|cRXP_LOOT_Crânios Humanos de Eira dos Montes|r] se você os tiver
    .bankdeposit 3564 >> Deposite os |T132761:0|t[|cRXP_LOOT_Carregamento de Ferro|r]
    .target Karus
step
    #ah
    .goto Orgrimmar,55.59,62.92
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Leiloeiro Bendotado|r
    >>|cRXP_BUY_Compre as|r |T134332:0|t[Páginas do Manual de Operação do Retalhador] |cRXP_BUY_restantes na Casa de Leilões, se disponíveis|r --Shredder Operating Manual Page 1-12
    >>|cRXP_WARN_Combine them into|r |T133677:0|t[|cRXP_LOOT_Shredder Operating Manuals|r] (NOT TRANSLATED IN :ptBR YET)
    >>|cRXP_WARN_Skip this step if you cannot obtain them all|r (NOT TRANSLATED IN :ptBR YET)
	.target Auctioneer Thathung
    .collect 16642,1,6504,1 --Shredder Operating Manual - Chapter 1
    .collect 16643,1,6504,1 --Shredder Operating Manual - Chapter 2
    .collect 16644,1,6504,1 --Shredder Operating Manual - Chapter 3
	--.collect 16645,1,6504,1 -- Page 1
    --.collect 16646,1,6504,1 -- Page 2
    --.collect 16647,1,6504,1 -- Page 3
    --.collect 16648,1,6504,1 -- Page 4
    --.collect 16649,1,6504,1 -- Page 5
    --.collect 16650,1,6504,1 -- Page 6
    --.collect 16651,1,6504,1 -- Page 7
    --.collect 16652,1,6504,1 -- Page 8
    --.collect 16653,1,6504,1 -- Page 9
    --.collect 16654,1,6504,1 -- Page 10
    --.collect 16655,1,6504,1 -- Page 11
    --.collect 16656,1,6504,1 -- Page 12
step << Paladin
    #optional
    .goto Orgrimmar,32.29,35.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pyreanor|r
    .train 5599 >> Treine suas magias de classe
    .target Master Pyreanor
    .xp <24,1
    .xp >26,1
step << Paladin
    .goto Orgrimmar,32.29,35.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pyreanor|r
    .train 19939 >> Treine suas magias de classe
    .target Master Pyreanor
    .xp <26,1
step << Mage
    #optional
    .goto Orgrimmar,38.36,85.56
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pefreda|r
    .train 2121 >> Treine suas magias de classe
    .target Pephredo
    .xp <24,1
    .xp >26,1
step << Mage
    .goto Orgrimmar,38.36,85.56
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pefreda|r
    .train 120 >> Treine suas magias de classe
    .target Pephredo
    .xp <26,1
step << Mage
    .goto Orgrimmar,38.66,85.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thuul|r no topo da cabana
    .train 3567 >> Aprenda |T135759:0|t[Teleporte: Orgrimmar]
    .target Thuul
step << Priest
    #optional
    .goto Orgrimmar,35.59,87.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ur'kyo|r
    .train 3747 >> Treine suas magias de classe
    .target Ur'kyo
    .xp <24,1
    .xp >26,1
step << Priest
    .goto Orgrimmar,35.59,87.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ur'kyo|r
    .train 992 >> Treine suas magias de classe
    .target Ur'kyo
    .xp <26,1
step << Shaman
    #optional
    .goto Orgrimmar,38.82,36.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kardris|r
    .train 8046 >> Treine suas magias de classe
    .target Kardris Dreamseeker
    .xp <24,1
    .xp >26,1
step << Shaman
    .goto Orgrimmar,38.82,36.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kardris|r
    .train 943 >> Treine suas magias de classe
    .target Kardris Dreamseeker
    .xp <26,1
step << Rogue
    #optional
    .goto Orgrimmar,43.90,54.65
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormok|r
    .train 6762 >> Treine suas magias de classe
    .target Ormok
    .xp <24,1
    .xp >26,1
step << Rogue
    .goto Orgrimmar,43.90,54.65
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormok|r
    .train 1833 >> Treine suas magias de classe
    .target Ormok
    .xp <26,1
step << Rogue
    .goto Orgrimmar,42.10,49.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Rekkul|r
	.vendor >>|cRXP_BUY_Abasteça-se de|r |T134387:0|t[Pó de Clarão] |cRXP_BUY_e|r |T132273:0|t[Venenos]
    .target Rekkul
    .zoneskip Orgrimmar,1
step << Warlock
    #optional
    .goto Orgrimmar,48.62,46.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mirket|r
    .train 6223 >> Treine suas magias de classe
    .target Mirket
    .xp <24,1
    .xp >26,1
step << Warlock
    #optional
    .goto Orgrimmar,48.62,46.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mirket|r
    .train 1456 >> Treine suas magias de classe
    .target Mirket
    .xp <26,1
step << Warrior
    #optional
    .goto Orgrimmar,79.91,31.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Grezz|r
    .train 5308 >> Treine suas magias de classe
    .target Grezz Ragefist
    .xp <24,1
    .xp >26,1
step << Warrior
    .goto Orgrimmar,79.91,31.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Grezz|r
    .train 6178 >> Treine suas magias de classe
    .target Grezz Ragefist
    .xp <26,1
step << Hunter
    #optional
    .goto Orgrimmar,66.05,18.52
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormak|r
    .train 14262 >> Treine suas magias de classe
    .target Ormak Grimshot
    .xp <24,1
    .xp >26,1
step << Hunter
    .goto Orgrimmar,66.05,18.52
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormak|r
    .train 3045 >> Treine suas magias de classe
    .target Ormak Grimshot
    .xp <26,1
step << Hunter
    .goto Orgrimmar,66.34,14.83
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xao'tsu|r
	.train 24558 >>Treine as magias do seu mascote
    .target Xao'tsu
    .xp <24,1
step
    .goto Orgrimmar,76.00,25.39
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nogg|r
    .accept 2841 >>Aceite Guerra dos robôs
    .target Nogg
    .dungeon GNOMER
step
    .goto Orgrimmar,75.50,25.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Sovik|r
    >>|cRXP_WARN_Avance pelo diálogo dele para aceitar esta missão|r
    .accept 2842 >>Aceite Engenheiro-chefe Scooty
    .target Sovik
    .dungeon GNOMER
step
    #optional
    .abandon 1014 >>Abandone Arugal tem que morrer
    .dungeon SFK
step
    #optional
    .abandon 1098 >>Abandone Sicários na Presa Negra
    .dungeon SFK

    ]])

RXPGuides.RegisterGuide([[
#tbc
#version 7
#group Guia RestedXP TBC (H)
<< Horde
#name 25-27 Vale Gris
#version 7
#subgroup RestedXP Horda 1-30
#next 27-30 South Barrens/Mil Agulhas

step << Rogue
    #optional
    #completewith Splintertree1
    >>|cRXP_WARN_Crie|r |T132273:0|t[Venenos Instantâneos]
    .collect 6947,40,1067,1 --Collect Instant Poison (40)
step
    #completewith next
    .goto Orgrimmar,26.22,61.58,80,0
    .goto Orgrimmar,15.66,63.33,30,0
    .zone The Barrens >> Saia de Orgrimmar pela saída oeste
    .zoneskip The Barrens
step
    #completewith next
    .goto Kalimdor,56.80,45.45,15,0
    .goto Ashenvale,94.54,76.15,40,0
    .goto Ashenvale,93.49,73.76,40,0
    .goto Ashenvale,92.47,71.18,40,0
    .goto Ashenvale,91.85,68.71,40,0
    .goto Ashenvale,91.39,65.86,25 >> Siga para o norte, acompanhando o rio até o Vale Gris
step
    .goto Ashenvale,89.87,68.07,40,0
    .goto Ashenvale,86.89,68.65,40,0
    .goto Ashenvale,79.89,68.38,40,0
    .goto Ashenvale,73.52,63.50,30 >>Vá até o Posto Machadada
    >>|cRXP_WARN_Você pode encontrar alguns inimigos de nível 29–30. Evite-os, se possível|r
    .subzoneskip 431
    .isQuestAvailable 6503
step
    #optional
    .goto Ashenvale,73.78,61.46
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Senani Coração Trovejante|r
    .turnin 6382 >> Entregue A Caçada do Vale Gris
    .target Senani Thunderheart
    .isOnQuest 6382 --Camp T pickup
step
    #optional
    .goto Ashenvale,73.78,61.46
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Senani Coração Trovejante|r
    .turnin 742 >> Entregue A Caçada do Vale Gris
    .target Senani Thunderheart
    .isOnQuest 742 --TB pickup
step
    #optional
    .goto Ashenvale,73.78,61.46
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Senani Coração Trovejante|r
    .turnin 235 >> Entregue A Caçada do Vale Gris
    .target Senani Thunderheart
    .isOnQuest 235 --Org Pickup
step
    .goto Ashenvale,73.78,61.46
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Senani Coração Trovejante|r
    .turnin 6383 >> Entregue A Caçada do Vale Gris
    .target Senani Thunderheart
step
    .goto Ashenvale,74.00,60.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeira Kailisk|r
    .home >>Defina sua Pedra de Regresso para Posto Machadada
    .target Innkeeper Kaylisk
    .bindlocation 431
    .subzoneskip 431,1
step
    .goto Ashenvale,73.67,60.01
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mastok Wrilehiss|r
    .accept 25 >> Aceite Paralisação nas Torres de Pedra
    .target Mastok Wrilehiss
step
    .goto Ashenvale,73.06,61.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pixel|r
    .accept 6441 >> Aceite Chifres de Sátiro
    .target Pixel
    .maxlevel 26
step
    .goto Ashenvale,73.18,61.59
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vhulgra|r
    .fp Splintertree Post >> Aprenda a rota de voo do Posto Machadada
    .target Vhulgra
    .subzoneskip 431,1
step
    #label Splintertree1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kuray'bin|r e |cRXP_FRIENDLY_Sunsworn|r << BloodElf
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Koray'bin|r << !BloodElf
    .accept 6503 >> Aceite Vanguardeiros do Vale Gris
    .target +Kuray'bin
    .goto Ashenvale,71.10,68.12
    .turnin 9428 >> Entregue Relatório em Posto Machadada << BloodElf
    .target +Advisor Sunsworn << BloodElf
    .goto Ashenvale,71.33,67.69 << BloodElf
    .isOnQuest 9428 << BloodElf
step << Hunter
    #completewith ClawBiteAshenvale1
    .goto Ashenvale,73.38,61.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Quoiju|r
    .stable >> Deixe seu ajudante no estábulo. Em breve, você domará um |cRXP_ENEMY_Urso Ancião do Vale Gris|r e um |cRXP_ENEMY_Patalmas Alfa|r
    .target Qeeju
step << Hunter
    #loop
    .goto Ashenvale,65.31,64.65,0
    .goto Ashenvale,69.12,64.45,0
    .goto Ashenvale,69.12,64.45,50,0
    .goto Ashenvale,68.59,60.53,50,0
    .goto Ashenvale,66.62,62.81,50,0
    .goto Ashenvale,65.31,64.65,50,0
    .train 16830 >>|cRXP_WARN_Lance|r |T132164:0|t[Domar Fera] |cRXP_WARN_em um|cRXP_ENEMY_ Urso Ancião do Vale Gris|r. Ataque inimigos com ele para aprender|r |T132140:0|t[Garra (Grau 4)]
    .mob +Elder Ashenvale Bear
    .train 17264 >>|cRXP_WARN_Lance|r |T132164:0|t[Domar Fera] |cRXP_WARN_em um|cRXP_ENEMY_ Patalmas Alfa|r. Ataque inimigos com ele para aprender|r |T132278:0|t[Morder (Grau 4)]
    .mob +Ghostpaw Alpha
    .link https://www.wow-petopia.com/classic/training.php >> Clique no link para mais informações sobre treinamento de pets: https://www.wow-petopia.com/classic/training.php
    .xp <27,1 --Ghostpaw Alphas are lvl 27-28
step << Hunter
    #label ClawBiteAshenvale1
    #optional
    #loop
    .goto Ashenvale,65.31,64.65,0
    .goto Ashenvale,68.59,60.53,50,0
    .goto Ashenvale,66.62,62.81,50,0
    .goto Ashenvale,65.31,64.65,50,0
    .train 16830 >>|cRXP_WARN_Lance|r |T132164:0|t[Domar Fera] |cRXP_WARN_em um|cRXP_ENEMY_ Urso Ancião do Vale Gris|r. Ataque inimigos com ele para aprender|r |T132140:0|t[Garra (Grau 4)]
    .mob Elder Ashenvale Bear
    .link https://www.wow-petopia.com/classic/training.php >> Clique no link para mais informações sobre treinamento de pets: https://www.wow-petopia.com/classic/training.php
    .xp >27,1 --Ghostpaw Alphas are lvl 27-28
step << Hunter
    .goto Ashenvale,73.38,61.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Quoiju|r
    .stable >> Abandone o |cRXP_ENEMY_Urso Ancião do Vale Gris|r ou o |cRXP_ENEMY_Patalmas Alfa|r e recupere seu ajudante habitual
    .target Qeeju
    .zoneskip Ashenvale,1
    .train 16830,3
step << BloodElf
    #optional
    .goto Ashenvale,71.10,68.12
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Koray'bin|r
    .accept 6503 >> Aceite Vanguardeiros do Vale Gris
    .target Kuray'bin
step
    #ah
    #completewith Outrunners
    .goto Ashenvale,70.01,71.15
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gurda Marcafúria|r
    >>|cRXP_WARN_Pule esta etapa se não tiver todas as páginas|r
    .accept 6504 >> Aceite As páginas perdidas
    .turnin 6504 >> Entregue As páginas perdidas
    .target Gurda Ragescar
step
    #completewith Outrunners
    .line Ashenvale,71.46,70.10,72.08,70.47,72.50,70.60,72.94,70.67,73.33,70.61,74.36,70.10,74.86,70.06,75.26,69.96,75.94,69.80,76.11,68.95,76.93,68.04,77.35,66.96,77.60,66.33,77.93,65.93,78.24,65.72
    >>Mate |cRXP_ENEMY_Garraguda|r. Pegue a |T136063:0|t[|cRXP_LOOT_Garra de Garraguda|r] e use-a para iniciar a missão
    >>|cRXP_WARN_Cuidado!|r |cRXP_ENEMY_Garraguda|r |cRXP_WARN_é nível 31 e patrulha a área. Se tiver dificuldade para matá-lo, atraia-o até o Posto Machadada ou o acampamento dos Renegados. Nesse caso, cause pelo menos 50% do dano para receber crédito. Você também pode fazer esta missão depois|r
    .collect 16305,1,2 --Sharptalon's Claw (1)
    .accept 2 >> Aceite Garra de Garraguda
    .unitscan Sharptalon
    .use 16305
step << Hunter
    #completewith next
    .cast 19885 >>|cRXP_WARN_lançou|r |T132320:0|t[Track Hidden] |cRXP_WARN_to find the |cRXP_ENEMY_Ashenvale Outrunners|r more easily|r
    .train 19885,3
step
    #label Outrunners
    #loop
    .goto Ashenvale,76.15,67.60,0
    .goto Ashenvale,76.15,67.60,15,0
    .goto Ashenvale,76.03,69.02,15,0
    .goto Ashenvale,76.25,70.62,15,0
    .goto Ashenvale,75.76,71.61,15,0
    .goto Ashenvale,75.57,70.33,15,0
    .goto Ashenvale,75.20,70.62,15,0
    .goto Ashenvale,74.37,69.31,15,0
    .goto Ashenvale,73.61,70.91,15,0
    .goto Ashenvale,72.96,70.34,15,0
    .goto Ashenvale,72.66,69.46,15,0
    .goto Ashenvale,72.09,70.17,15,0
    .goto Ashenvale,71.07,72.60,15,0
    .goto Ashenvale,71.92,73.64,15,0
    .goto Ashenvale,72.53,72.58,15,0
    .goto Ashenvale,72.32,74.64,15,0
    .goto Ashenvale,73.36,74.43,15,0
    .goto Ashenvale,73.85,75.03,15,0
    >>Mate |cRXP_ENEMY_Vanguardeiros do Vale Gris|r
    >>|cRXP_WARN_Eles estão furtivos|r
    .complete 6503,1 --Kill Ashenvale Outrunner (x9)
    .mob Ashenvale Outrunner
step
    #loop
    .goto Ashenvale,76.15,67.60,0
    .goto Ashenvale,78.24,65.72,45,0
    .goto Ashenvale,77.93,65.93,45,0
    .goto Ashenvale,77.60,66.33,45,0
    .goto Ashenvale,77.35,66.96,45,0
    .goto Ashenvale,76.93,68.04,45,0
    .goto Ashenvale,76.11,68.95,45,0
    .goto Ashenvale,75.94,69.80,45,0
    .goto Ashenvale,75.26,69.96,45,0
    .goto Ashenvale,74.86,70.06,45,0
    .goto Ashenvale,74.36,70.10,45,0
    .goto Ashenvale,73.33,70.61,45,0
    .goto Ashenvale,72.94,70.67,45,0
    .goto Ashenvale,72.50,70.60,45,0
    .goto Ashenvale,72.08,70.47,45,0
    .goto Ashenvale,71.46,70.10,45,0
    .line Ashenvale,71.46,70.10,72.08,70.47,72.50,70.60,72.94,70.67,73.33,70.61,74.36,70.10,74.86,70.06,75.26,69.96,75.94,69.80,76.11,68.95,76.93,68.04,77.35,66.96,77.60,66.33,77.93,65.93,78.24,65.72
    >>Mate |cRXP_ENEMY_Garraguda|r. Pegue a |T136063:0|t[|cRXP_LOOT_Garra de Garraguda|r] e use-a para iniciar a missão
    >>|cRXP_WARN_Cuidado!|r |cRXP_ENEMY_Garraguda|r |cRXP_WARN_é nível 31 e patrulha a área. Se tiver dificuldade para matá-lo, atraia-o até o Posto Machadada ou o acampamento dos Renegados. Nesse caso, cause pelo menos 50% do dano para receber crédito. Você também pode fazer esta missão depois|r
    .collect 16305,1,2 --Sharptalon's Claw (1)
    .accept 2 >> Aceite Garra de Garraguda
    .unitscan Sharptalon
    .use 16305
step
    .goto Ashenvale,68.34,75.30
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Torek|r para iniciar a escolta
    >>|cRXP_FRIENDLY_Torek|r |cRXP_WARN_reaparece em 5 minutos|r
    .accept 6544,1 >> Aceite Junte-se aos bons
    .target Torek
step
    .goto Ashenvale,66.08,74.50,60,0
    .goto Ashenvale,65.07,75.36,20,0
    .goto Ashenvale,64.28,75.33,10,0
    .goto Ashenvale,64.81,75.34
    >>Siga |cRXP_FRIENDLY_Torek|r
    >>Deixe |cRXP_FRIENDLY_Torek|r e seus |cRXP_FRIENDLY_Saqueadores de Machadada|r receberem os ataques dos |cRXP_ENEMY_Guerreiros da Asa de Prata|r e dos |cRXP_ENEMY_Sentinelas da Asa de Prata|r
    >>|cRXP_WARN_Após eliminar os inimigos do prédio, corra até a sacada. Quando |cRXP_ENEMY_Duriel Flameluna|r chegar, deixe |cRXP_FRIENDLY_Torek|r e seus |cRXP_FRIENDLY_Saqueadores de Machadada|r atraírem os ataques antes de causar dano|r
    .complete 6544,1 --Take Silverwing Outpost
    .mob Silverwing Warrior
    .mob Silverwing Sentinel
    .unitscan Duriel Moonfire
    .isOnQuest 6544
step
    .goto Ashenvale,59.73,62.81,80,0
    .goto Ashenvale,62.99,44.16,50 >> Vá em direção à entrada oeste da Trilha da Noite
    >>|cRXP_WARN_Cuidado! Um|r |cRXP_ENEMY_Protetor Errante|r |cRXP_WARN_de nível 35 (elite JxJ) pode patrulhar a área!|r
    .subzoneskip 428
    .isOnQuest 6441
step
    #completewith next
    .goto Ashenvale,64.88,43.81,50,0
    .goto Ashenvale,67.04,50.73,80 >> Vá até a Trilha da Noite
    .subzoneskip 428
step
    #loop
	.goto Ashenvale,67.85,51.34,0
	.goto Ashenvale,66.78,51.71,50,0
	.goto Ashenvale,66.19,53.44,50,0
	.goto Ashenvale,66.17,54.40,50,0
	.goto Ashenvale,66.22,55.27,50,0
	.goto Ashenvale,66.20,56.37,50,0
	.goto Ashenvale,66.77,57.14,50,0
	.goto Ashenvale,67.11,56.39,50,0
	.goto Ashenvale,67.35,55.53,50,0
	.goto Ashenvale,67.92,54.42,50,0
	.goto Ashenvale,68.92,53.44,50,0
	.goto Ashenvale,68.63,52.69,50,0
	.goto Ashenvale,67.85,51.34,50,0
    >>Mate |cRXP_ENEMY_Assombrantes Malmíscar|r, |cRXP_ENEMY_Sátiros Malmíscar|r e |cRXP_ENEMY_Devotos Vis Malmíscar|r. Pegue seus |cRXP_LOOT_Chifres de Sátiro|r
    >>|cRXP_WARN_Cuidado! Todos Malmíscares lançam|r |T136119:0|t[Fedor Subjugador]|cRXP_WARN_, um silêncio instantâneo de 6 segundos|r << Mage/Warlock/Priest/Druid/Shaman
    .complete 6441,1 --Collect Satyr Horns (x16)
    .mob Felmusk Shadowstalker
    .mob Felmusk Felsworn
    .mob Felmusk Satyr
    .isOnQuest 6441
step
    #completewith Shadumbra
    .subzone 426 >> Viaje para o oeste em direção a Refúgio Bosquepinho
    .isOnQuest 1195
step
    #completewith next
    .line Ashenvale,62.39,49.80,61.99,49.81,61.30,50.03,61.03,50.43,61.01,51.09,60.94,51.53,60.49,52.41,59.83,53.40,59.55,53.71,59.26,54.25,59.10,54.76,58.80,55.24,58.17,55.57,57.91,55.90,57.54,56.03,56.93,56.06,56.37,55.90,56.16,55.46,55.62,55.41,54.80,55.09,54.06,54.91,53.01,54.54,52.68,54.42,52.24,54.38
    .goto Ashenvale,60.94,51.53,40,0
    .goto Ashenvale,60.49,52.41,40,0
    .goto Ashenvale,59.83,53.40,40,0
    .goto Ashenvale,59.55,53.71,40,0
    .goto Ashenvale,59.26,54.25,40,0
    .goto Ashenvale,59.10,54.76,40,0
    .goto Ashenvale,58.80,55.24,40,0
    .goto Ashenvale,58.17,55.57,40,0
    .goto Ashenvale,57.91,55.90,40,0
    .goto Ashenvale,56.93,56.06,40,0
    .goto Ashenvale,57.54,56.03,40,0
    .goto Ashenvale,56.37,55.90,40,0
    .goto Ashenvale,56.16,55.46,40,0
    .goto Ashenvale,55.62,55.41,40,0
    .goto Ashenvale,54.80,55.09,40,0
    .goto Ashenvale,53.01,54.54,40,0
    .goto Ashenvale,54.06,54.91,40,0
    .goto Ashenvale,52.68,54.42,40,0
    .goto Ashenvale,52.24,54.38,40,0
    >>Mate |cRXP_ENEMY_Shadumbra|r. Pegue a |T132225:0|t[|cRXP_LOOT_Cabeça de Shadumbra|r] e use-a para iniciar a missão
    >>|cRXP_ENEMY_Shadumbra|r |cRXP_WARN_patrulha uma pequena área nas proximidades|r
    .collect 16304,1,24 --Collect Shadumbra's Head
	.accept 24 >> Aceite Cabeça de Shadumbra
	.unitscan Shadu
step
    #loop
    .goto Ashenvale,58.08,56.06,0
    .goto Ashenvale,58.08,56.06,40,0
    .goto Ashenvale,58.69,55.18,40,0
    .goto Ashenvale,59.27,54.47,40,0
    .goto Ashenvale,59.83,53.26,40,0
    .goto Ashenvale,60.40,52.83,40,0
    .goto Ashenvale,61.03,51.96,40,0
    .goto Ashenvale,60.99,49.19,40,0
    .goto Ashenvale,62.51,50.16,40,0
    >>Mate |cRXP_ENEMY_Irmãs Risonhas|r. Pegue delas um |T134776:0|t[|cRXP_LOOT_Frasco Cinzelado|r]
    .collect 5867,1,1195,1 --Etched Phial (1)
    .mob Laughing Sister
    .isOnQuest 1195
step
    #label Shadumbra
    #loop
    .line Ashenvale,62.39,49.80,61.99,49.81,61.30,50.03,61.03,50.43,61.01,51.09,60.94,51.53,60.49,52.41,59.83,53.40,59.55,53.71,59.26,54.25,59.10,54.76,58.80,55.24,58.17,55.57,57.91,55.90,57.54,56.03,56.93,56.06,56.37,55.90,56.16,55.46,55.62,55.41,54.80,55.09,54.06,54.91,53.01,54.54,52.68,54.42,52.24,54.38
    .goto Ashenvale,60.94,51.53,0
    .goto Ashenvale,60.94,51.53,40,0
    .goto Ashenvale,60.49,52.41,40,0
    .goto Ashenvale,59.83,53.40,40,0
    .goto Ashenvale,59.55,53.71,40,0
    .goto Ashenvale,59.26,54.25,40,0
    .goto Ashenvale,59.10,54.76,40,0
    .goto Ashenvale,58.80,55.24,40,0
    .goto Ashenvale,58.17,55.57,40,0
    .goto Ashenvale,57.91,55.90,40,0
    .goto Ashenvale,57.54,56.03,40,0
    .goto Ashenvale,56.93,56.06,40,0
    .goto Ashenvale,56.37,55.90,40,0
    .goto Ashenvale,56.16,55.46,40,0
    .goto Ashenvale,55.62,55.41,40,0
    .goto Ashenvale,54.80,55.09,40,0
    .goto Ashenvale,54.06,54.91,40,0
    .goto Ashenvale,53.01,54.54,40,0
    .goto Ashenvale,52.68,54.42,40,0
    .goto Ashenvale,52.24,54.38,40,0
    .goto Ashenvale,62.39,49.80,40,0
    >>Mate |cRXP_ENEMY_Shadumbra|r. Pegue a |T132225:0|t[|cRXP_LOOT_Cabeça de Shadumbra|r] e use-a para iniciar a missão
    >>|cRXP_ENEMY_Shadumbra|r |cRXP_WARN_patrulha uma pequena área nas proximidades|r
    .collect 16304,1,24 --Collect Shadumbra's Head
	.accept 24 >> Aceite Cabeça de Shadumbra
	.unitscan Shadumbra
    .use 16304
step
    #xprate <1.5
   .goto Ashenvale,36.81,33.48,200 >> Vá até a Aldeia dos Pelocardo
   >>|cRXP_WARN_Evite os guardas de Astranaar no caminho|r
   .subzoneskip 2301
   .isOnQuest 216
step
    #xprate <1.5
    #completewith next
    >>Mate |cRXP_ENEMY_Xamãs Pelocardo|r e |cRXP_ENEMY_Vingadores Pelocardo|r a caminho da caverna
    .complete 216,2 --Kill Thistlefur Shaman (x8)
    .mob +Thistlefur Shaman
	.complete 216,1 --Kill Thistlefur Avenger (x8)
    .mob +Thistlefur Avenger
step
    #xprate <1.5
    #label EntertheHold
    .goto Ashenvale,38.67,30.62,40 >>Entre no Covil dos Pelocardo
    .isOnQuest 6462
step
    #xprate <1.5
    #loop
    .goto Ashenvale,40.39,33.22,0
    .goto Ashenvale,40.39,33.22,20,0
    .goto Ashenvale,40.77,32.81,20,0
    .goto Ashenvale,41.36,32.19,20,0
    .goto Ashenvale,41.75,32.94,20,0
    .goto Ashenvale,41.77,33.68,20,0
    .goto Ashenvale,42.37,33.61,20,0
    .goto Ashenvale,42.82,34.11,20,0
    .goto Ashenvale,41.73,34.47,20,0
    .goto Ashenvale,41.66,35.70,20,0
	>>Abra os |cRXP_PICK_Baús dos Trolls|r no chão para pegar os |cRXP_LOOT_Patuás Troll|r
	.complete 6462,1 --Collect Troll Charm (x8)
step
    #xprate <1.5
    .goto Ashenvale,41.49,34.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ruul|r no fundo da caverna. Isso iniciará uma escolta
    .accept 6482 >> Aceite Liberdade para Ruul!
    .target Ruul Snowhoof
step
    #xprate <1.5
    .goto Ashenvale,38.73,36.86,0
    .goto Ashenvale,40.68,33.21,20,0
    .goto Ashenvale,40.29,32.25,20,0
    .goto Ashenvale,39.41,31.00,20,0
    .goto Ashenvale,38.28,30.68,20,0
    .goto Ashenvale,37.39,32.74,30,0
    .goto Ashenvale,37.30,34.49,30,0
    .goto Ashenvale,38.73,36.86
    >>Escolte |cRXP_FRIENDLY_Ruul|r para fora da Aldeia dos Pelocardo
    >>|cRXP_WARN_Cuidado! 3|r |cRXP_ENEMY_Pelocardos|r |cRXP_WARN_aparecerão na metade do caminho pela caverna e outros 3 do lado de fora do portão da Aldeia dos Pelocardo|r
    .complete 6482,1 --Escort Ruul from the Thistlefurs
    .target Ruul Snowhoof
step
    #xprate <1.5
    #loop
    .goto Ashenvale,35.75,32.01,0
    .goto Ashenvale,37.91,34.49,40,0
    .goto Ashenvale,35.89,36.65,40,0
    .goto Ashenvale,35.75,32.01,40,0
    .goto Ashenvale,34.09,38.48,40,0
    .goto Ashenvale,31.86,39.25,40,0
    .goto Ashenvale,32.57,42.78,40,0
    .goto Ashenvale,30.98,44.40,40,0
    >>Termine de matar |cRXP_ENEMY_Xamãs Pelocardo|r e |cRXP_ENEMY_Vingadores Pelocardo|r
    .complete 216,2 --Kill Thistlefur Shaman (x8)
    .mob +Thistlefur Shaman
	.complete 216,1 --Kill Thistlefur Avenger (x8)
    .mob +Thistlefur Avenger
step << Shaman
    .goto Ashenvale,33.55,67.47
    >>|cRXP_WARN_Use o|r |T132821:0|t[Odre Azul Vazio] |cRXP_WARN_debaixo do coreto|r
    .complete 1534,1 --Filled Blue Waterskin (1)
    .use 7767
step
    #loop
    .line Ashenvale,39.81,62.94,39.65,63.74,39.77,65.40,40.22,66.23,41.41,66.56,41.46,67.44,41.55,67.71,41.79,68.28,42.08,68.71,42.46,68.39,42.96,68.43,43.33,68.09,43.78,68.86
    .goto Ashenvale,43.78,68.86,0
    .goto Ashenvale,43.78,68.86,40,0
    .goto Ashenvale,43.33,68.09,40,0
    .goto Ashenvale,42.46,68.39,40,0
    .goto Ashenvale,42.08,68.71,40,0
    .goto Ashenvale,41.79,68.28,40,0
    .goto Ashenvale,41.55,67.71,40,0
    .goto Ashenvale,41.46,67.44,40,0
    .goto Ashenvale,41.41,66.56,40,0
    .goto Ashenvale,40.22,66.23,40,0
    .goto Ashenvale,39.77,65.40,40,0
    .goto Ashenvale,39.65,63.74,40,0
    .goto Ashenvale,39.81,62.94,40,0
    >>Mate |cRXP_ENEMY_Ursangous|r. Pegue a |T132941:0|t[|cRXP_LOOT_Pata de Ursangous|r] e use-a para iniciar a missão
    >>|cRXP_WARN_Ele patrulha um pouco pela área|r
    .collect 16303,1,23 --Collect Ursangous's Paw (x1)
    .accept 23 >> Aceite Pata de Ursangous
    .unitscan Ursangous
    .use 16303
step
    #completewith Tideress
    .subzone 421 >> Vá até o Lago Mistral
    .isOnQuest 25
step
    #completewith Tideress
    >>Mate |cRXP_ENEMY_Elementais da Água Contaminados|r
    .complete 25,1 --Kill Befouled Water Elemental (x12)
    .mob Befouled Water Elemental
step
    #completewith next
    .line Ashenvale,45.84,70.67,46.07,70.83,46.53,70.80,46.72,70.63,47.22,70.44,47.57,70.42,47.79,69.90,48.04,69.67,48.71,69.54,48.36,69.74,48.43,70.14,48.93,70.82,49.49,70.76,50.21,70.36,50.47,70.43,50.54,71.08,50.74,71.31,51.42,70.86,51.75,70.86,52.13,71.14,52.18,71.60,52.08,72.10
    .goto Ashenvale,52.08,72.10,40,0
    .goto Ashenvale,52.18,71.60,40,0
    .goto Ashenvale,52.13,71.14,40,0
    .goto Ashenvale,51.42,70.86,40,0
    .goto Ashenvale,50.74,71.31,40,0
    .goto Ashenvale,50.54,71.08,40,0
    .goto Ashenvale,50.47,70.43,40,0
    .goto Ashenvale,50.21,70.36,40,0
    .goto Ashenvale,49.49,70.76,40,0
    .goto Ashenvale,48.93,70.82,40,0
    .goto Ashenvale,48.43,70.14,40,0
    .goto Ashenvale,48.36,69.74,40,0
    >>Mate |cRXP_ENEMY_Mareante|r. Pegue o |T136222:0|t[|cRXP_LOOT_Globo d'Água Conspurcado|r] e use-o para iniciar a missão
    >>|cRXP_ENEMY_Mareante|r |cRXP_WARN_patrulha ao redor da ilha e debaixo d'água|r
    .collect 16408,1,1918 --Collect Befouled Water Globe (x1)
    .accept 1918 >>Aceite O elemento conspurcado
    .use 16408
    .unitscan Tideress
step
	.goto Ashenvale,48.93,69.56
    >>Vá embaixo do Gazebo
    .complete 25,2 --Scout the gazebo on Mystral Lake that overlooks the nearby Alliance outpost
step
    #label Tideress
    #loop
    .line Ashenvale,45.84,70.67,46.07,70.83,46.53,70.80,46.72,70.63,47.22,70.44,47.57,70.42,47.79,69.90,48.04,69.67,48.71,69.54,48.36,69.74,48.43,70.14,48.93,70.82,49.49,70.76,50.21,70.36,50.47,70.43,50.54,71.08,50.74,71.31,51.42,70.86,51.75,70.86,52.13,71.14,52.18,71.60,52.08,72.10
    .goto Ashenvale,45.84,70.67,0
    .goto Ashenvale,48.71,69.54,40,0
    .goto Ashenvale,48.04,69.67,40,0
    .goto Ashenvale,47.79,69.90,40,0
    .goto Ashenvale,47.57,70.42,40,0
    .goto Ashenvale,47.22,70.44,40,0
    .goto Ashenvale,46.72,70.63,40,0
    .goto Ashenvale,46.53,70.80,40,0
    .goto Ashenvale,46.07,70.83,40,0
    .goto Ashenvale,45.84,70.67,40,0
    >>Mate |cRXP_ENEMY_Mareante|r. Pegue o |T136222:0|t[|cRXP_LOOT_Globo d'Água Conspurcado|r] e use-o para iniciar a missão
    >>|cRXP_ENEMY_Mareante|r |cRXP_WARN_patrulha ao redor da ilha e debaixo d'água|r
    .collect 16408,1,1918,1 --Collect Befouled Water Globe (x1)
    .accept 1918 >>Aceite O elemento conspurcado
    .use 16408
    .unitscan Tideress
step
    #loop
	.goto Ashenvale,48.36,69.74,0
	.goto Ashenvale,48.36,69.74,50,0
	.goto Ashenvale,48.43,70.14,50,0
	.goto Ashenvale,48.93,70.82,50,0
	.goto Ashenvale,49.49,70.76,50,0
	.goto Ashenvale,50.21,70.36,50,0
	.goto Ashenvale,50.47,70.43,50,0
	.goto Ashenvale,50.54,71.08,50,0
	.goto Ashenvale,50.74,71.31,50,0
	.goto Ashenvale,51.42,70.86,50,0
	.goto Ashenvale,52.13,71.14,50,0
	.goto Ashenvale,52.18,71.60,50,0
	.goto Ashenvale,52.08,72.10,50,0
	.goto Ashenvale,45.84,70.67,50,0
    >>Mate |cRXP_ENEMY_Elementais da Água Contaminados|r
    .complete 25,1 --Kill Befouled Water Elemental (x12)
    .mob Befouled Water Elemental
step
    .goto Ashenvale,60.20,72.90
	>>|cRXP_WARN_Use o|r |T134776:0|t[|cRXP_LOOT_Frasco Cinzelado|r] |cRXP_WARN_no Poço Lunar|r
    .complete 1195,1 --Collect Filled Etched Phial (x1)
    .use 5867
    .isOnQuest 1195
step
    #completewith next
    .goto Ashenvale,71.10,68.12,80 >>Vá até o Posto Machadada
    .subzoneskip 431
step
    .goto Ashenvale,71.10,68.12
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Koray'bin|r
    .turnin 6503 >> Entregue Vanguardeiros do Vale Gris
    .target Kuray'bin
step
    #loop
    .goto Ashenvale,76.15,67.60,0
    .goto Ashenvale,78.24,65.72,45,0
    .goto Ashenvale,77.93,65.93,45,0
    .goto Ashenvale,77.60,66.33,45,0
    .goto Ashenvale,77.35,66.96,45,0
    .goto Ashenvale,76.93,68.04,45,0
    .goto Ashenvale,76.11,68.95,45,0
    .goto Ashenvale,75.94,69.80,45,0
    .goto Ashenvale,75.26,69.96,45,0
    .goto Ashenvale,74.86,70.06,45,0
    .goto Ashenvale,74.36,70.10,45,0
    .goto Ashenvale,73.33,70.61,45,0
    .goto Ashenvale,72.94,70.67,45,0
    .goto Ashenvale,72.50,70.60,45,0
    .goto Ashenvale,72.08,70.47,45,0
    .goto Ashenvale,71.46,70.10,45,0
    .line Ashenvale,71.46,70.10,72.08,70.47,72.50,70.60,72.94,70.67,73.33,70.61,74.36,70.10,74.86,70.06,75.26,69.96,75.94,69.80,76.11,68.95,76.93,68.04,77.35,66.96,77.60,66.33,77.93,65.93,78.24,65.72
    >>Mate |cRXP_ENEMY_Garraguda|r. Pegue a |T136063:0|t[|cRXP_LOOT_Garra de Garraguda|r] e use-a para iniciar a missão
    >>|cRXP_WARN_Cuidado!|r |cRXP_ENEMY_Garraguda|r |cRXP_WARN_é nível 31 e patrulha a área. Se tiver dificuldade para matá-lo, atraia-o até o Posto Machadada ou o acampamento dos Renegados. Nesse caso, cause pelo menos 50% do dano para receber crédito|r
    >>|cRXP_WARN_Pule isto se você não conseguir matá-lo|r
    .collect 16305,1,2 --Sharptalon's Claw (1)
    .accept 2 >> Aceite Garra de Garraguda
    .unitscan Sharptalon
    .use 16305
step
    .goto Ashenvale,73.04,62.47
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ertog Raivatusco|r
    .turnin 6544 >> Entregue Junte-se aos bons
    .target Ertog Ragetusk
    .isQuestComplete 6544
step
    .goto Ashenvale,73.78,61.46
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Senani Coração Trovejante|r
    .turnin 2 >> Entregue Garra de Garraguda
    .turnin 24 >> Entregue Cabeça de Shadumbra
    .turnin 23 >> Entregue Pata de Ursangous
    .turnin 247 >> Entregue Caçada do Vale Gris terminada
    .target Senani Thunderheart
    .isOnQuest 2
step
    #optional
    .goto Ashenvale,73.78,61.46
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Senani Coração Trovejante|r
    .turnin 24 >> Entregue Cabeça de Shadumbra
    .turnin 23 >> Entregue Pata de Ursangous
    .turnin 247 >> Entregue Caçada do Vale Gris terminada
    .target Senani Thunderheart
    .isQuestTurnedIn 2
step
    .goto Ashenvale,73.78,61.46
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Senani Coração Trovejante|r
    .turnin 24 >> Entregue Cabeça de Shadumbra
    .turnin 23 >> Entregue Pata de Ursangous
    .target Senani Thunderheart
step
    .goto Ashenvale,73.06,61.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pixel|r
    .turnin 6441 >> Entregue Chifres de Sátiro
    .target Pixel
    .isQuestComplete 6441
step
    #xprate <1.5
    .goto Ashenvale,73.67,60.01
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mastok Wrilehiss|r
    .turnin 25 >> Entregue Paralisação nas Torres de Pedra
    .turnin 1918 >> Entregue O elemento conspurcado
    .accept 824 >> Aceite Je'neu da Harmonia Telúrica
    .target Mastok Wrilehiss
step
    #xprate >1.49
    .goto Ashenvale,73.67,60.01
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mastok Wrilehiss|r
    .turnin 25 >> Entregue Paralisação nas Torres de Pedra
    .turnin 1918 >> Entregue O elemento conspurcado
    --.accept 824 >> Accept Je'neu of the Earthen Ring
    .target Mastok Wrilehiss
step
    #xprate <1.5
    .goto Ashenvale,74.11,60.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Yama Casco de Neve|r
    .turnin 6482 >> Entregue Liberdade para Ruul!
    .target Yama Snowhoof
step << Hunter
    #optional
    #completewith ClawBiteAshenvale2
    .goto Ashenvale,73.38,61.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Quoiju|r
    .stable >> Deixe seu ajudante no estábulo. Em breve, você domará um |cRXP_ENEMY_Urso Ancião do Vale Gris|r e um |cRXP_ENEMY_Patalmas Alfa|r
    .target Qeeju
step << Hunter
    #optional
    #loop
    .goto Ashenvale,65.31,64.65,0
    .goto Ashenvale,69.12,64.45,0
    .goto Ashenvale,69.12,64.45,50,0
    .goto Ashenvale,68.59,60.53,50,0
    .goto Ashenvale,66.62,62.81,50,0
    .goto Ashenvale,65.31,64.65,50,0
    .train 16830 >>|cRXP_WARN_Lance|r |T132164:0|t[Domar Fera] |cRXP_WARN_em um|cRXP_ENEMY_ Urso Ancião do Vale Gris|r. Ataque inimigos com ele para aprender|r |T132140:0|t[Garra (Grau 4)]
    .mob +Elder Ashenvale Bear
    .train 17264 >>|cRXP_WARN_Lance|r |T132164:0|t[Domar Fera] |cRXP_WARN_em um|cRXP_ENEMY_ Patalmas Alfa|r. Ataque inimigos com ele para aprender|r |T132278:0|t[Morder (Grau 4)]
    .mob +Ghostpaw Alpha
    .link https://www.wow-petopia.com/classic/training.php >> Clique no link para mais informações sobre treinamento de pets: https://www.wow-petopia.com/classic/training.php
    .xp <27,1 --Ghostpaw Alphas are lvl 27-28
step << Hunter
    #label ClawBiteAshenvale2
    #optional
    #loop
    .goto Ashenvale,65.31,64.65,0
    .goto Ashenvale,68.59,60.53,50,0
    .goto Ashenvale,66.62,62.81,50,0
    .goto Ashenvale,65.31,64.65,50,0
    .train 16830 >>|cRXP_WARN_Lance|r |T132164:0|t[Domar Fera] |cRXP_WARN_em um|cRXP_ENEMY_ Urso Ancião do Vale Gris|r. Ataque inimigos com ele para aprender|r |T132140:0|t[Garra (Grau 4)]
    .mob Elder Ashenvale Bear
    .link https://www.wow-petopia.com/classic/training.php >> Clique no link para mais informações sobre treinamento de pets: https://www.wow-petopia.com/classic/training.php
    .xp >26,1 --Ghostpaw Alphas are lvl 27-28
step
    #xprate <1.5
    #completewith ZoramVisit2
    .goto Ashenvale,73.18,61.59
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vhulgra|r
    .fly Zoram'gar >> Voe para o Assentamento Zoram'gar
    .target Vhulgra
    .subzoneskip 2897
step
    #xprate <1.5
    .goto Ashenvale,11.90,34.53
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Karang Amakkar|r
    .turnin 216 >> Entregue No meio do caminho tinha uma pedra... e um pelocardo...
    .target Karang Amakkar
step
    #xprate <1.5
    .goto Ashenvale,11.65,34.85
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mitsuwa|r
    .turnin 6462 >> Entregue Patuá troll
    .target Mitsuwa
step
    #xprate <1.5
    #label ZoramVisit2
    .goto Ashenvale,11.56,34.29
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 824 >> Entregue Je'neu da Harmonia Telúrica
    .target Je'neu Sancrea
step << Druid
    #xprate <1.5
    #completewith DruidTraining3
    .cast 18960 >>Lance [Teleporte: Clareira da Lua]
    .zoneskip Moonglade
step << Druid
    #xprate <1.5
    #optional
    .goto Moonglade,52.53,40.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Loganaar|r
    .train 1850 >> Treine suas magias de classe
    .target Loganaar
    .xp <26,1
    .xp >28,1
    .bindlocation 431,1
    .cooldown item,6948,>0,1
step << Druid
    #xprate <1.5
    #label DruidTraining3
    .goto Moonglade,52.53,40.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Loganaar|r
    .train 3029 >> Treine suas magias de classe
    .target Loganaar
    .xp <28,1
    .bindlocation 431,1
    .cooldown item,6948,>0,1
step
    #xprate <1.5
    #completewith FlyTB
    .hs >> Use a Pedra de Regresso para voltar ao Posto Machadada
    .use 6948
    .bindlocation 431,1
    .subzoneskip 431
step << Rogue/Warlock
    #completewith FlyTB
    .goto Ashenvale,73.18,61.59
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vhulgra|r
    .fly Orgrimmar>> Voe para Orgrimmar
    .target Vhulgra
    .zoneskip Orgrimmar
step << Rogue
    #optional
    .goto Orgrimmar,43.90,54.65
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormok|r
    .train 1833 >> Treine suas magias de classe
    .target Ormok
    .xp <26,1
    .xp >28,1
step << Rogue
    .goto Orgrimmar,43.90,54.65
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormok|r
    .train 8687 >> Treine suas magias de classe
    >>|T132273:0|t[Veneno Instantâneo II] |cRXP_WARN_requer 120 de perícia em Venenos!|r
    .target Ormok
    .xp <28,1
step << Rogue
    .goto Orgrimmar,42.10,49.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Rekkul|r
	.vendor >>|cRXP_BUY_Abasteça-se de|r |T134387:0|t[Pó de Clarão] |cRXP_BUY_e|r |T132273:0|t[Venenos]
    .target Rekkul
    .zoneskip Orgrimmar,1
step << Warlock
    .goto Orgrimmar,48.62,46.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mirket|r
    .train 1456 >> Treine suas magias de classe
    .target Mirket
    .xp <26,1
    .xp >28,1
step << Warlock
    #optional
    .goto Orgrimmar,48.62,46.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mirket|r
    .train 6217 >> Treine suas magias de classe
    .target Mirket
    .xp <28,1
step << Warlock
    .goto Orgrimmar,47.52,46.73
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kurgul|r
	.vendor >>Compre as melhorias para seu ajudante que puder pagar
	.target Kurgul
    .zoneskip Orgrimmar,1
step << Warlock
    #ah
    .goto Orgrimmar,44.16,48.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Katis|r|cRXP_BUY_. Compre uma|r |T135466:0|t[Varinha Pestilenta] |cRXP_BUY_dela|r
    >>|cRXP_WARN_Você também pode procurar algo melhor na Casa de Leilões|r
    .collect 5347,1 --Collect Pestilent Wand (1)
    .money <1.5713
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<26.9
    .target Katis
    .zoneskip Orgrimmar,1
step << Warlock
    #ssf
    .goto Orgrimmar,44.16,48.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Katis|r|cRXP_BUY_. Compre uma|r |T135466:0|t[Varinha Pestilenta] |cRXP_BUY_dela|r
    .collect 5347,1 --Collect Pestilent Wand (1)
    .money <1.5713
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<26.9
    .target Katis
    .zoneskip Orgrimmar,1
step << Rogue/Warlock
    .goto Orgrimmar,45.12,63.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Doraso|r
    .fly Thunder Bluff >> Voe para Penhasco do Trovão
    .target Doras
    .zoneskip Orgrimmar,1
step
    #label FlyTB
    .goto Ashenvale,73.18,61.59
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vhulgra|r
    .fly Thunder Bluff >> Voe para Penhasco do Trovão
    .target Vhulgra
    .zoneskip Ashenvale,1
]])

RXPGuides.RegisterGuide([[
#tbc
#version 7
#group Guia RestedXP TBC (H)
<< Horde
#name 27-30 South Barrens/Mil Agulhas
#version 7
#subgroup RestedXP Horda 1-30
#next 30-33 Hillsbrad/Arathi parte 1

step << Shaman/Warrior
    #ah
    .goto Thunder Bluff,54.06,57.25
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Delgo Totem da Fúria|r
    .vendor >> |cRXP_BUY_Compre um|r |T132408:0|t[Machado Impiedoso] |cRXP_BUY_dele se estiver disponível e você não tiver ainda|r
    >>|cRXP_WARN_Você também pode procurar algo melhor na Casa de Leilões|r
    .money <3.0195
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<21.0
    .itemcount 12249,<1
    .target Delgo Totem da Fúria
    .isQuestAvailable 4821,4841,1149
step << Shaman/Warrior
    #ssf
    .goto Thunder Bluff,54.06,57.25
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Delgo Totem da Fúria|r
    .vendor >> |cRXP_BUY_Compre um|r |T132408:0|t[Machado Impiedoso] |cRXP_BUY_dele se estiver disponível e você não tiver ainda|r
    .money <3.0195
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<21.0
    .itemcount 12249,<1
    .target Delgo Totem da Fúria
    .isQuestAvailable 4821,4841,1149
step << Rogue
    #ah
    .goto Thunder Bluff,53.00,56.63
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kard Totem da Fúria|r|cRXP_BUY_. Compre uma|r |T135651:0|t[Adaga de Bloqueio] |cRXP_BUY_dele para sua mão secundária|r
    >>|cRXP_WARN_Você também pode procurar algo melhor na Casa de Leilões|r
    .collect 2526,1,5881,1 --Collect Main Gauche (1)
    .money <2.0353
    .target Kard Ragetotem
    .itemStat 17,QUALITY,<7
    .itemStat 17,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .isQuestAvailable 4821,4841,1149
step << Rogue
    #ssf
    .goto Thunder Bluff,53.00,56.63
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kard Totem da Fúria|r|cRXP_BUY_. Compre uma|r |T135651:0|t[Adaga de Bloqueio] |cRXP_BUY_dele para sua mão secundária|r
    .collect 2526,1,5881,1 --Collect Main Gauche (1)
    .money <2.0353
    .target Kard Ragetotem
    .itemStat 17,QUALITY,<7
    .itemStat 17,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .isQuestAvailable 4821,4841,1149
step << Rogue
    #optional
    #completewith FreewindHome
    +|cRXP_WARN_Equipe a|r |T135651:0|t[Adaga de Bloqueio]
    .use 2526
    .itemcount 2526,1
    .itemStat 17,QUALITY,<7
    .itemStat 17,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .xp <29,1
step
    .goto Thunder Bluff,54.90,51.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zangan Casco de Pedra|r
    .turnin 1195 >> Entregue A Chama Sagrada
    .accept 1196 >> Aceite A Chama Sagrada
    .target Zangen Stonehoof
step << Druid
    .goto Thunder Bluff,76.79,31.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kym Juba Agreste|r
    .train 1850 >> Treine suas magias de classe
    .target Kym Wildmane
    .xp <26,1
    .xp >28,1
step << Druid
    #optional
    .goto Thunder Bluff,76.79,31.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kym Juba Agreste|r
    .train 3029 >> Treine suas magias de classe
    .target Kym Wildmane
    .xp <28,1
    .xp >30,1
step << Druid
    #optional
    .goto Thunder Bluff,76.79,31.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kym Juba Agreste|r
    .train 783 >> Treine suas magias de classe
    .target Kym Wildmane
    .xp <30,1
step
    .goto Thunder Bluff,61.53,80.92
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Melor Casco de Pedra|r
    .accept 1131 >>Aceite Estalaço
    .target Melor Stonehoof
    .isQuestAvailable 1131
step << Hunter
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 3045 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <26,1
    .xp >28,1
step << Hunter
    #optional
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 14319 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <28,1
    .xp >30,1
step << Hunter
    #optional
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 5384 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <30,1
step << Hunter
    .goto Thunder Bluff,54.07,84.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hesuwa Chifre Troante|r
    .train 24559 >> Treine as magias do seu mascote
    .target Hesuwa Thunderhorn
    .xp <30,1
step << Warrior
    .goto Thunder Bluff,57.59,85.50
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ker Totem da Fúria|r
    .train 6178 >> Treine suas magias de classe
    .target Ker Ragetotem
    .xp <26,1
    .xp >28,1
step << Warrior
    #optional
    .goto Thunder Bluff,57.59,85.50
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ker Totem da Fúria|r
    .train 7887 >> Treine suas magias de classe
    .target Ker Ragetotem
    .xp <28,1
    .xp >30,1
step << Warrior
    #optional
    .goto Thunder Bluff,57.27,87.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Torm Totem da Fúria|r
    .train 7369 >> Treine suas magias de classe
    .accept 1718 >>Aceite O ilhéu
    .target Torm Ragetotem
    .xp <30,1
step
    .goto Thunder Bluff,36.01,59.90
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Auld Agulha de Pedra|r
    .accept 1102 >> Aceite Um destino vingativo
    .target Auld Stonespire
    .dungeon RFK
step
    .goto Thunder Bluff,45.83,64.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com a |cRXP_FRIENDLY_Estalajadeira Pala|r
    .home >>Defina sua Pedra de Regresso em Penhasco do Trovão
    .target Innkeeper Pala
    .bindlocation 1638
    .isQuestAvailable 1131,4821,4841,1149
step
    #completewith PRMAtraining
    .goto Thunder Bluff,28.14,32.97,40,0
    .goto Thunder Bluff,28.51,28.95,10 >> Vá ao Platô dos Espíritos e entre nos Poços da Visão
step
    #xprate <1.5
	.goto Thunder Bluff,22.90,21.00
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Zaqueu|r
    .turnin 1067 >> Entregue Volte ao Penhasco do Trovão
    .target Apothecary Zamah
    .isQuestTurnedIn 1066
step << Priest
    #optional
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 992 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <26,1
    .xp >28,1
step << Priest
    #optional
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 8104 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <28,1
    .xp >30,1
step << Priest
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 602 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <30,1
step << Mage
    #optional
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 120 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <26,1
    .xp >28,1
step << Mage
    #optional
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 759 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <28,1
    .xp >30,1
step << Mage
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 8412 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <30,1
step << Mage
    .goto Thunder Bluff,22.48,16.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Brígida Cranston|r
    .train 3566 >> Aprenda |T135765:0|t[Teleporte: Penhasco do Trovão]
    .target Birgitte Cranston
    .xp <30,1
step << Mage/Priest
    #optional
    #label PRMAtraining
step << Shaman
    #optional
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 943 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <26,1
    .xp >28,1
step << Shaman
    #optional
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 8053 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <28,1
    .xp >30,1
step << Shaman
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 556 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <30,1
step
    #optional
    #label SilkBandage
step
    #completewith next
    .skill firstaid,115 >> |cRXP_WARN_Crie|r |T133684:0|t[Bandagens de Lã] |cRXP_WARN_até atingir 115 de habilidade|r
    .skill firstaid,<1,1
step
    .goto Thunder Bluff,29.68,21.19
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Pand Junta Pedras|r
    .train 3278 >> Aprenda |T133687:0|t[Bandagem Grossa de Lã]
    .target Pand Stonebinde
    .skill firstaid,<1,1
step
    #completewith next
    .skill firstaid,150 >> |cRXP_WARN_Crie|r |T133687:0|t[Bandagens Grossas de Lã] |cRXP_WARN_até atingir 150 de habilidade|r
    .skill firstaid,<1,1
step
    .goto Thunder Bluff,29.68,21.19
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Pand Junta Pedras|r
    .train 7928 >> Aprenda |T133671:0|t[Bandagem de Seda]
    >>|cRXP_WARN_Pule esta etapa se não tiver Lã suficiente para atingir 150 de habilidade|r
    .target Pand Stonebinder
    .skill firstaid,<1,1
step << Hunter
    .goto Thunder Bluff,46.98,45.69
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kina Chifre Troante|r
    .vendor >>|cRXP_BUY_Compre um|r |T135495:0|t[Arco Recurvo Robusto] |cRXP_BUY_dela se estiver disponível|r
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<12.9
    .target Kina Chifre Troante
    .money <1.9467
step << Hunter
    .goto Thunder Bluff,46.98,45.69
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kina Chifre Troante|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Navalhas] |cRXP_BUY_dela|r
    .collect 3030,1800,5881,1 << Hunter --Razor Arrow (1800)
    .target Kina Chifre Troante
    .itemcount 3030,<1400
step
    #optional
    .abandon 6561 >>Abandone Vilania das Profundezas
    .dungeon BFD
step
    #optional
    .abandon 6565 >>Abandone Lealdade aos Deuses Antigos
    .dungeon BFD
step
    #optional
    .abandon 6563 >>Abandone A essência de Aku'mai
    .dungeon BFD
step
    #optional
    .abandon 6921 >>Abandone Nas ruínas
    .dungeon BFD
step
    #completewith Owatanka
    .goto Thunder Bluff,47.00,49.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tal|r
    .fly Camp Taurajo >>Voe para o Acampamento Taurajo
    .target Tal
    .zoneskip The Barrens
step
    #completewith next
    +|cRXP_WARN_Use seus|r |T134128:0|t[Estilhaços de Sangue] |cRXP_WARN_restantes para obter bônus|r
    +|cRXP_WARN_Desative as funções de conclusão automática de addons como Questie ou Leatrix Plus para isso!|r
    .itemcount 5075,4
step
    .goto The Barrens,44.55,59.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Denterroto|r
    .accept 879 >> Aceite Traição intestina
    .target Mangletooth
    .isQuestTurnedIn 5052
step << Warrior
    .goto The Barrens,44.67,59.42
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ruga Totem da Fúria|r dentro do prédio
	.turnin 1823 >>Entregue Fale com Ruga
    .accept 1824 >>Aceite Provação no Campo dos Gigantes
    .target Ruga Ragetotem
step
    #label Owatanka
    #loop
    .goto The Barrens,44.63,62.71,0
    .goto The Barrens,45.78,63.09,0
    .goto The Barrens,49.57,59.36,0
    .goto The Barrens,49.21,61.42,0
    .goto The Barrens,44.63,62.71,80,0
    .goto The Barrens,45.78,63.09,80,0
    .goto The Barrens,49.21,61.42,80,0
    .goto The Barrens,49.57,59.36,80,0
    >>Encontre e mate |cRXP_ENEMY_Owatanka|r (Lagarto Trovejante azul) nesta área. Pegue a |T133723:0|t[|cRXP_LOOT_Ponta da Cauda de Owatanka|r] dele. Use-a para iniciar a missão
    >>|cRXP_WARN_Pule esta missão se não conseguir encontrá-lo|r
    .collect 5102,1,884 --Collect Owatanka's Tailspike
    .accept 884 >>Aceite Owatanka
    .use 5102
    .unitscan Owatanka
step << Warrior
    #loop
	.goto The Barrens,45.17,69.08,0
	.goto The Barrens,45.17,69.08,50,0
	.goto The Barrens,43.87,68.84,50,0
	.goto The Barrens,42.17,69.65,50,0
	.goto The Barrens,42.35,71.85,50,0
	.goto The Barrens,42.77,72.28,50,0
	.goto The Barrens,43.86,72.06,50,0
	.goto The Barrens,45.38,72.25,50,0
    >>Mate |cRXP_ENEMY_Protetores Silitídeos|r, |cRXP_ENEMY_Enxameadores Silitídeos|r, |cRXP_ENEMY_Rastejantes Silitídeos|r e |cRXP_ENEMY_Larvas Silitídeas|r. Pegue as |T133027:0|t[Antenas Agitadas] deles
    >>|cRXP_WARN_ATENÇÃO: As |T133027:0|t[Antenas Agitadas] duram apenas 15 minutos. Não fique ausente nem desconecte durante esta missão|r
    .complete 1824,1 --Twitching Antenna (5)
    .mob Silithid Protector
    .mob Silithid Swarmer
    .mob Silithid Creeper
    .mob Silithid Grub
step << Warrior
    .goto The Barrens,44.67,59.42
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ruga Totem da Fúria|r dentro do prédio
    >>|cRXP_WARN_Pule a próxima missão da sequência|r
    .turnin 1824 >>Entregue Provação no Campo dos Gigantes
    .target Ruga Ragetotem
step << Shaman
    #completewith next
    .goto The Barrens,44.76,74.79,45,0
    >>Mate |cRXP_ENEMY_Anhan Guera|r. Pegue a |T135992:0|t[|cRXP_LOOT_Pena de Anhan Guera|r] dele. Use-a para iniciar a missão
    .collect 5103,1,885 --Collect Washte Pawne's Feather
    .accept 885 >>Aceite Anhan Guera
    .use 5103
    .unitscan Washte Pawne
step << Shaman
    #completewith next
    .goto The Barrens,43.84,77.28,25,0
    .goto The Barrens,43.62,77.29,25,0
    .goto The Barrens,43.42,77.41,15 >>Vá até |cRXP_FRIENDLY_Salma|r
step << Shaman
    .goto The Barrens,43.42,77.41
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Salma|r
    .turnin 1534 >>Entregue Clamor da água
    .accept 220 >>Aceite Clamor da água
    .target Brine
step
    #completewith Backstabber
    >>Mate |cRXP_ENEMY_Anhan Guera|r. Pegue a |T135992:0|t[|cRXP_LOOT_Pena de Anhan Guera|r] dele. Use-a para iniciar a missão
    .collect 5103,1,885 --Collect Washte Pawne's Feather
    .accept 885 >>Aceite Anhan Guera
    .use 5103
    .unitscan Washte Pawne
step
    #label Gann1
    #loop
    .line The Barrens,46.12,81.25,46.09,80.54,46.16,79.66,46.14,79.37,46.07,79.19,45.86,78.77,45.79,78.47,45.83,77.21,45.91,76.97,46.02,76.71,46.08,76.33,46.14,75.40
    .goto The Barrens,46.14,75.40,0
    .goto The Barrens,46.14,75.40,40,0
    .goto The Barrens,46.08,76.33,40,0
    .goto The Barrens,46.02,76.71,40,0
    .goto The Barrens,45.91,76.97,40,0
    .goto The Barrens,45.83,77.21,40,0
    .goto The Barrens,45.79,78.47,40,0
    .goto The Barrens,45.86,78.77,40,0
    .goto The Barrens,46.07,79,19,40,0
    .goto The Barrens,46.14,79.37,40,0
    .goto The Barrens,46.16,79.66,40,0
    .goto The Barrens,46.09,80.54,40,0
    .goto The Barrens,46.12,81.25,40,0
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gann Agulha de Pedra|r
    >>|cRXP_FRIENDLY_Gann|r |cRXP_WARN_patrula para o norte e para o sul na estrada|r
    .accept 843 >> Aceite Reivindicação de Gann
    .target Gann Stonespire
    .maxlevel 27
step
    #loop
    .goto The Barrens,44.06,80.02,0
    .goto The Barrens,44.06,80.02,45,0
    .goto The Barrens,43.91,80.46,45,0
    .goto The Barrens,44.03,80.38,45,0
    .goto The Barrens,44.16,80.46,45,0
    .goto The Barrens,44.31,80.79,45,0
    .goto The Barrens,44.66,80.49,45,0
    .goto The Barrens,45.10,80.30,45,0
    .goto The Barrens,45.52,80.47,45,0
    .goto The Barrens,45.46,80.91,45,0
    .goto The Barrens,44.83,80.95,45,0
    .goto The Barrens,44.15,81.44,45,0
    .goto The Barrens,43.79,81.40,45,0
    .goto The Barrens,43.63,80.97,45,0
    .goto The Barrens,43.49,80.48,45,0
    .goto The Barrens,43.24,80.49,45,0
    .goto The Barrens,42.82,80.23,45,0
    .goto The Barrens,42.65,79.87,45,0
    .goto The Barrens,43.07,78.98,45,0
    .goto The Barrens,43.48,78.95,45,0
    .goto The Barrens,43.66,79.12,45,0
    .goto The Barrens,43.80,79.46,45,0
    .goto The Barrens,44.43,78.71,45,0
    .goto The Barrens,44.89,78.87,45,0
    .goto The Barrens,45.12,79.20,45,0
    .goto The Barrens,45.05,79.75,45,0
    .goto The Barrens,44.83,79.87,45,0
    .goto The Barrens,44.37,79.85,45,0
	.line The Barrens,44.37,79.85,44.83,79.87,45.05,79.75,45.12,79.20,44.89,78.87,44.43,78.71,43.80,79.46,43.66,79.12,43.48,78.95,43.07,78.98,42.65,79.87,42.82,80.23,43.24,80.49,43.49,80.48,43.63,80.97,43.79,81.40,44.15,81.44,44.83,80.95,45.46,80.91,45.52,80.47,45.10,80.30,44.66,80.49,44.31,80.79,44.16,80.46,44.03,80.38,43.91,80.46,44.06,80.02,44.37,79.85
    >>Mate |cRXP_ENEMY_Kâz|r. Pegue o |cRXP_LOOT_Crânio de Kaz|r
    >>|cRXP_ENEMY_Kâz|r |cRXP_WARN_patrulha os arredores|r
    .complete 879,1 --Kuz's Skull (1)
    .unitscan Kuz
    .isOnQuest 879
step
    #label Lok
    .goto The Barrens,40.31,80.70,20,0
    .goto The Barrens,40.14,80.56
    >>Mate |cRXP_ENEMY_Lok Mataorc|r. Pegue o |cRXP_LOOT_Crânio de Lok|r
    .complete 879,3 --Lok's Skull (1)
    .mob Lok Orcbane
    .isOnQuest 879
step
    #completewith NakSkull
    >>Mate |cRXP_ENEMY_Espreitadores Crinavalha|r e |cRXP_ENEMY_Desbravadores Crinavalha|r. Pegue um |T135640:0|t[|cRXP_LOOT_Punhal Crinavalha|r] deles
    >>|cRXP_WARN_Os|cRXP_ENEMY_ Espreitadores Crinavalha|r estão furtivos|r
    .collect 5093,1,893,1 --Collect Razormane Backstabber
    .mob Razormane Stalker
    .mob Razormane Pathfinder
step
    #label WandShield
    #loop
	.goto The Barrens,42.57,78.81,0
	.goto The Barrens,42.57,78.81,50,0
	.goto The Barrens,42.12,78.48,50,0
	.goto The Barrens,41.49,78.69,50,0
	.goto The Barrens,41.22,79.72,50,0
	.goto The Barrens,40.91,80.60,50,0
	.goto The Barrens,40.55,80.84,50,0
	.goto The Barrens,41.62,80.92,50,0
	.goto The Barrens,41.54,82.28,50,0
	.goto The Barrens,42.48,82.28,50,0
    >>Mate |cRXP_ENEMY_Videntes Crinavalha|r. Pegue uma |T135139:0|t[|cRXP_LOOT_Varinha de Crinavalha Carbonizada|r] deles
    >>Mate |cRXP_ENEMY_Belicosos Crinavalha|r. Pegue um |T134955:0|t[|cRXP_LOOT_Escudo de Guerra Crinavalha|r] deles
    .collect 5092,1,893,1 --Charred Razormane Wand
    .mob +Razormane Seer
    .collect 5094,1,893,1 --Collect Razormane War Shield
    .mob +Razormane Warfrenzy
step
    #label NakSkull
    .goto The Barrens,43.87,83.43
    >>Mate |cRXP_ENEMY_Nak|r. Pegue o |cRXP_LOOT_Crânio de Nak|r
    .complete 879,2 --Nak's Skull (1)
    .mob Nak
    .isOnQuest 879
step
    #label Backstabber
    #loop
    .goto The Barrens,45.48,79.89,0
    .goto The Barrens,44.09,83.70,15,0
    .goto The Barrens,44.15,83.34,15,0
    .goto The Barrens,44.38,83.05,15,0
    .goto The Barrens,44.22,82.67,15,0
    .goto The Barrens,44.10,82.38,15,0
    .goto The Barrens,43.85,82.25,15,0
    .goto The Barrens,43.76,80.84,40,0
    .goto The Barrens,44.14,80.03,40,0
    .goto The Barrens,44.17,81.02,40,0
    .goto The Barrens,44.66,81.18,40,0
    .goto The Barrens,45.08,80.34,40,0
    .goto The Barrens,45.48,79.89,40,0
    >>Mate |cRXP_ENEMY_Espreitadores Crinavalha|r e |cRXP_ENEMY_Desbravadores Crinavalha|r. Pegue um |T135640:0|t[|cRXP_LOOT_Punhal Crinavalha|r] deles
    >>|cRXP_WARN_Os|cRXP_ENEMY_ Espreitadores Crinavalha|r estão furtivos|r
    .collect 5093,1,893,1 --Collect Razormane Backstabber
    .mob Razormane Stalker
    .mob Razormane Pathfinder
step
    #completewith next
    >>Mate |cRXP_ENEMY_Escavadores de Bael'Dun|r e |cRXP_ENEMY_Encarregados de Bael'Dun|r
    .complete 843,1 --Kill Bael'dun Excavator (x15)
    .mob +Bael'dun Excavator
    .complete 843,2 --Kill Bael'dun Foreman (x5)
    .mob +Bael'dun Foreman
    .isOnQuest 843
step
	.goto The Barrens,48.34,86.19,0
    .goto The Barrens,47.51,85.04,15,0
	.goto The Barrens,47.44,85.71,15,0
	.goto The Barrens,47.94,85.68,15,0
	.goto The Barrens,48.34,86.19,15,0
	>>Mate |cRXP_ENEMY_Prospector Khazgorm|r. Pegue o |cRXP_LOOT_Diário de Khazgorm|r
	.complete 843,3 --Collect Khazgorm's Journal (x1)
    .mob Prospector Khazgorm
    .isOnQuest 843
step
    #loop
    .goto The Barrens,47.22,84.98,0
    .goto The Barrens,47.22,84.98,40,0
    .goto The Barrens,47.28,85.74,40,0
    .goto The Barrens,47.60,85.66,40,0
    .goto The Barrens,48.43,86.34,40,0
    .goto The Barrens,48.03,85.46,40,0
    .goto The Barrens,47.94,84.86,40,0
    .goto The Barrens,47.37,84.01,40,0
    .goto The Barrens,46.92,84.22,40,0
    .goto The Barrens,46.99,85.82,40,0
    >>Mate |cRXP_ENEMY_Escavadores de Bael'Dun|r e |cRXP_ENEMY_Encarregados de Bael'Dun|r
    .complete 843,1 --Kill Bael'dun Excavator (x15)
    .mob +Bael'dun Excavator
    .complete 843,2 --Kill Bael'dun Foreman (x5)
    .mob +Bael'dun Foreman
    .isOnQuest 843
step
    #completewith BaelModan
    .goto The Barrens,47.21,79.35,45,0
    .goto The Barrens,47.22,79.72,45,0
    >>Mate |cRXP_ENEMY_Anhan Guera|r. Pegue a |T135992:0|t[|cRXP_LOOT_Pena de Anhan Guera|r] dele. Use-a para iniciar a missão
    .collect 5103,1,885 --Collect Washte Pawne's Feather
    .accept 885 >>Aceite Anhan Guera
    .use 5103
    .unitscan Washte Pawne
step
    #loop
    .line The Barrens,46.12,81.25,46.09,80.54,46.16,79.66,46.14,79.37,46.07,79.19,45.86,78.77,45.79,78.47,45.83,77.21,45.91,76.97,46.02,76.71,46.08,76.33,46.14,75.40
    .goto The Barrens,46.14,75.40,0
    .goto The Barrens,46.14,75.40,40,0
    .goto The Barrens,46.08,76.33,40,0
    .goto The Barrens,46.02,76.71,40,0
    .goto The Barrens,45.91,76.97,40,0
    .goto The Barrens,45.83,77.21,40,0
    .goto The Barrens,45.79,78.47,40,0
    .goto The Barrens,45.86,78.77,40,0
    .goto The Barrens,46.07,79,19,40,0
    .goto The Barrens,46.14,79.37,40,0
    .goto The Barrens,46.16,79.66,40,0
    .goto The Barrens,46.09,80.54,40,0
    .goto The Barrens,46.12,81.25,40,0
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gann Agulha de Pedra|r
    >>|cRXP_FRIENDLY_Gann|r |cRXP_WARN_patrula para o norte e para o sul na estrada|r
    .turnin 843 >> Entregue Reivindicação de Gann
    .accept 846 >> Aceite A vingança de Gann
    .target Gann Stonespire
    .isQuestComplete 843
step
    #optional
    #loop
    .line The Barrens,46.12,81.25,46.09,80.54,46.16,79.66,46.14,79.37,46.07,79.19,45.86,78.77,45.79,78.47,45.83,77.21,45.91,76.97,46.02,76.71,46.08,76.33,46.14,75.40
    .goto The Barrens,46.14,75.40,0
    .goto The Barrens,46.14,75.40,40,0
    .goto The Barrens,46.08,76.33,40,0
    .goto The Barrens,46.02,76.71,40,0
    .goto The Barrens,45.91,76.97,40,0
    .goto The Barrens,45.83,77.21,40,0
    .goto The Barrens,45.79,78.47,40,0
    .goto The Barrens,45.86,78.77,40,0
    .goto The Barrens,46.07,79,19,40,0
    .goto The Barrens,46.14,79.37,40,0
    .goto The Barrens,46.16,79.66,40,0
    .goto The Barrens,46.09,80.54,40,0
    .goto The Barrens,46.12,81.25,40,0
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gann Agulha de Pedra|r
    >>|cRXP_FRIENDLY_Gann|r |cRXP_WARN_patrula para o norte e para o sul na estrada|r
    .accept 846 >> Aceite A vingança de Gann
    .target Gann Stonespire
    .isQuestTurnedIn 843
step
    #label BaelModan
    #completewith RevengeofGann2
    .goto The Barrens,48.63,84.49,110 >>Vá a Bael Modan
    .subzoneskip 359
    .isQuestTurnedIn 843
step
    #completewith TearMoons2
    >>Mate |cRXP_ENEMY_Anões de Bael'dun|r. Pegue a |cRXP_LOOT_Nitroglicerina|r, a |cRXP_LOOT_Polpa de Madeira|r e o |cRXP_LOOT_Nitrato de Sódio|r deles
    >>|cRXP_WARN_Cuidado!|r |cRXP_ENEMY_Oficiais de Bael'dun|r |cRXP_WARN_têm a chance de aparar aumentada em 50% por 8 segundos após a animação de postura defensiva|r << Rogue/Warrior/Druid/Shaman/Paladin
    .complete 846,1 --Collect Nitroglycerin (x6)
    .complete 846,2 --Collect Wood Pulp (x6)
    .complete 846,3 --Collect Sodium Nitrate (x6)
    .mob Bael'dun Rifleman
    .mob Bael'dun Soldier
    .mob Bael'dun Officer
    .group 0 << !Hunter !Warlock
    .isQuestTurnedIn 843
step
    .goto The Barrens,48.94,86.31
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Feegly, o Exilado|r
    .accept 857 >> Aceite A Lágrima das Luas
    .target Feegly the Exiled
    .group 3 << !Hunter !Warlock
    .isQuestTurnedIn 843
step
    #completewith next
    .goto The Barrens,49.01,84.48,8,0
    .goto The Barrens,49.06,84.59,8,0
    .goto The Barrens,49.38,84.48,8,0
    .goto The Barrens,49.53,84.42,8,0
    .goto The Barrens,49.43,84.28,6 >>Desça até o andar mais baixo da Bastilha Bael'Dun
    .group << !Hunter !Warlock
    .isQuestTurnedIn 843
step
    .goto The Barrens,49.13,84.25
    >>Abra o |cRXP_PICK_Cofre do General Duas-tranças|r. Pegue a |cRXP_LOOT_Lágrima das Luas|r nele
    >>|cRXP_WARN_Cuidado! É muito fácil atrair inimigos demais na sala do|cRXP_ENEMY_ |rGeneral Duas-tranças|r
    >>|cRXP_WARN_Puxe diretamente qualquer mob, exceto |cRXP_ENEMY_General Duas-tranças|r << !Hunter !Warlock
    >>|cRXP_WARN_Puxe diretamente qualquer mob, exceto |cRXP_ENEMY_General Duas-tranças|r, e use seu mascote para tankar. Alternativamente, envie seu mascote e saque o cofre|r << Hunter/Warlock
    .complete 857,1 --Tear of the Moons (1)
    .group 3 << !Hunter !Warlock
    .isQuestTurnedIn 843
step
    #completewith next
    .goto The Barrens,49.43,84.28,8,0
    .goto The Barrens,49.53,84.42,8,0
    .goto The Barrens,49.38,84.48,8,0
    .goto The Barrens,49.06,84.59,8,0
    .goto The Barrens,49.01,84.48,8,0
    .goto The Barrens,48.75,84.63,20 >>Saia da Bastilha Bael'dun
    .group << !Hunter !Warlock
    .isQuestTurnedIn 843
step
    #label TearMoons2
    .goto The Barrens,48.94,86.31
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Feegly, o Exilado|r
    .turnin 857 >> Entregue A Lágrima das Luas
    .target Feegly the Exiled
    .isQuestComplete 857
    .group << !Hunter !Warlock
step
    #label RevengeofGann2
    #loop
    .goto The Barrens,48.96,84.36,30,0
    .goto The Barrens,48.88,84.02,30,0
    .goto The Barrens,49.28,83.76,30,0
    .goto The Barrens,49.22,84.21,30,0
    .goto The Barrens,49.47,84.41,30,0
    .goto The Barrens,49.09,84.67,30,0
    .goto The Barrens,48.96,84.36,30,0
    >>Mate |cRXP_ENEMY_Anões de Bael'dun|r. Pegue a |cRXP_LOOT_Nitroglicerina|r, a |cRXP_LOOT_Polpa de Madeira|r e o |cRXP_LOOT_Nitrato de Sódio|r deles
    >>|cRXP_WARN_Cuidado!|r |cRXP_ENEMY_Oficiais de Bael'dun|r |cRXP_WARN_têm a chance de aparar aumentada em 50% por 8 segundos após a animação de postura defensiva|r << Rogue/Warrior/Druid/Shaman/Paladin
    .complete 846,1 --Collect Nitroglycerin (x6)
    .complete 846,2 --Collect Wood Pulp (x6)
    .complete 846,3 --Collect Sodium Nitrate (x6)
    .mob Bael'dun Rifleman
    .mob Bael'dun Soldier
    .mob Bael'dun Officer
    .isQuestTurnedIn 843
step
    #sticky
    #completewith EnterRFK
    .subzone 491,2 >> Agora procure um grupo para o Urzal dos Tuscos
    .dungeon RFK
step
    #loop
    .line The Barrens,46.12,81.25,46.09,80.54,46.16,79.66,46.14,79.37,46.07,79.19,45.86,78.77,45.79,78.47,45.83,77.21,45.91,76.97,46.02,76.71,46.08,76.33,46.14,75.40
    .goto The Barrens,46.14,75.40,0
    .goto The Barrens,46.14,75.40,40,0
    .goto The Barrens,46.08,76.33,40,0
    .goto The Barrens,46.02,76.71,40,0
    .goto The Barrens,45.91,76.97,40,0
    .goto The Barrens,45.83,77.21,40,0
    .goto The Barrens,45.79,78.47,40,0
    .goto The Barrens,45.86,78.77,40,0
    .goto The Barrens,46.07,79,19,40,0
    .goto The Barrens,46.14,79.37,40,0
    .goto The Barrens,46.16,79.66,40,0
    .goto The Barrens,46.09,80.54,40,0
    .goto The Barrens,46.12,81.25,40,0
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gann Agulha de Pedra|r
    >>|cRXP_FRIENDLY_Gann|r |cRXP_WARN_patrula para o norte e para o sul na estrada|r
    .turnin 846 >> Entregue A vingança de Gann
    .accept 849 >> Aceite A vingança de Gann
    .target Gann Stonespire
    .isQuestTurnedIn 843
step
    .goto The Barrens,46.97,85.63
    >>Clique na |cRXP_PICK_Máquina Voadora de Bael Modan|r no topo da plataforma
    >>|cRXP_WARN_Isso tem um alcance de 50 metros|r
    .complete 849,1 --Collect Bael Modan Flying Machine destroyed (x1)
    .isQuestTurnedIn 843
step
    #loop
    .line The Barrens,46.12,81.25,46.09,80.54,46.16,79.66,46.14,79.37,46.07,79.19,45.86,78.77,45.79,78.47,45.83,77.21,45.91,76.97,46.02,76.71,46.08,76.33,46.14,75.40
    .goto The Barrens,46.14,75.40,0
    .goto The Barrens,46.14,75.40,40,0
    .goto The Barrens,46.08,76.33,40,0
    .goto The Barrens,46.02,76.71,40,0
    .goto The Barrens,45.91,76.97,40,0
    .goto The Barrens,45.83,77.21,40,0
    .goto The Barrens,45.79,78.47,40,0
    .goto The Barrens,45.86,78.77,40,0
    .goto The Barrens,46.07,79,19,40,0
    .goto The Barrens,46.14,79.37,40,0
    .goto The Barrens,46.16,79.66,40,0
    .goto The Barrens,46.09,80.54,40,0
    .goto The Barrens,46.12,81.25,40,0
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Gann Agulha de Pedra|r
    >>|cRXP_FRIENDLY_Gann|r |cRXP_WARN_patrula para o norte e para o sul na estrada|r
    .turnin 849 >> Entregue A vingança de Gann
    .target Gann Stonespire
    .isQuestTurnedIn 843
step
    #label WashtethePawne
    #loop
	.goto The Barrens,44.44,78.97,0
	.goto The Barrens,44.85,78.81,60,0
	.goto The Barrens,44.44,78.97,60,0
	.goto The Barrens,43.14,80.75,60,0
	.goto The Barrens,43.35,81.16,60,0
	.goto The Barrens,47.22,79.72,60,0
	.goto The Barrens,47.21,79.35,60,0
	.goto The Barrens,44.76,74.79,60,0
	.goto The Barrens,44.85,78.81,60,0
    >>Mate |cRXP_ENEMY_Anhan Guera|r. Pegue a |T135992:0|t[|cRXP_LOOT_Pena de Anhan Guera|r] dele. Use-a para iniciar a missão
    >>|cRXP_WARN_Ele tem 4 locais de aparecimento diferentes, pule este passo se você não conseguir encontrá-lo|r
    .collect 5103,1,885 --Collect Washte Pawne's Feather
    .accept 885 >>Aceite Anhan Guera
    .use 5103
    .unitscan Washte Pawne
step
    #completewith next
    >>|cRXP_WARN_Se possível, peça ao grupo para compartilhar a missão a seguir. Caso contrário, pule esta etapa|r
    .accept 1109 >> Aceite Matéria orguânica
    .dungeon RFK
step
    #label EnterRFK
    .goto The Barrens,43.46,90.18,0
    .goto The Barrens,43.46,90.18,40,0
    .goto 1414,50.89,70.35
    .subzone 491,2 >> Entre Urzal dos Tuscos
    .dungeon RFK
step
    >>Mate |cRXP_ENEMY_Morcegos do Urzal|r. Pegue |cRXP_LOOT_Guano de Morcego|r
    .complete 1109,1 --Kraul Guano (1)
    .mob Kraul Bat
    .mob Greater Kraul Bat
    .dungeon RFK
    .isOnQuest 1109
step
    >>Mate |cRXP_ENEMY_Charlga Talhaflanco|r. Pegue seu |cRXP_LOOT_Coração|r e o |T134939:0|t[|cRXP_LOOT_Pergaminho Pequeno|r]. Use o pergaminho para iniciar a missão
    .complete 1102,1 --Razorflank's Heart (1)
    .collect 17008,1,6522 --Collect Small Scroll (1)
    .accept 6522 >>Aceite Uma aliança profana
    .mob Charlga Razorflank
    .use 17008
    .dungeon RFK
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Importador Willix|r
    >>|cRXP_WARN_Isso iniciará uma escolta|r
    .accept 1144 >> Aceite Importador Willix
    .target Willix the Importer
    .dungeon RFK
step
    >>Escolte |cRXP_FRIENDLY_Importador Willix|r pelo Urzal dos Tuscos
    >>|cRXP_WARN_Certifique-se de ficar perto de |cRXP_FRIENDLY_Willix|r, caso contrário a missão pode não ser completada!|r
    .complete 1144,1 -- Help Willix the Importer escape from Razorfen Kraul
    .isOnQuest 1144
    .target Willix the Importer
    .dungeon RFK
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Importador Willix|r
    .turnin 1144 >> Entregue Importador Willix
    .target Willix the Importer
    .isQuestComplete 1144
    .dungeon RFK
step
    .zone The Barrens >>Saia de RFK
    .zoneskip Thousand Needles
    .zoneskip Thunder Bluff
    .dungeon RFK
step
    .goto Thousand Needles,31.87,21.66
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Grish Pisa Léguas|r
    .turnin 5881 >> Entregue Chamando as reservas
    .target Grish Longrunner
    .isOnQuest 5881
step
    .goto Thousand Needles,32.24,22.17
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Valente Chifre da Lua|r
    .accept 4542 >> Aceite Mensagem para a Aldeia Vento Livre
    .target Brave Moonhorn
step
    .goto Thousand Needles,31.97,23.76,30 >> Desça pelo elevador até Mil Agulhas
    >>|cRXP_WARN_Não caia! Você vai MORRER!|r
    .isOnQuest 4542
step
    #completewith next
    .goto Thousand Needles,38.46,32.60,0
    .goto Thousand Needles,38.61,31.49,50,0
    .line Thousand Needles,39.51,33.43,39.34,32.31,38.81,31.73,37.34,29.29,36.57,29.47,35.84,28.59,35.19,28.11,34.25,29.49,33.89,29.77,33.81,30.12,33.27,30.86,32.73,30.68,32.29,30.52,31.55,30.61,30.69,32.43,29.51,33.89,29.24,33.96,28.64,33.43,28.24,33.37,27.34,34.02,25.29,34.23,24.56,32.76,22.05,30.61,20.83,28.26,20.45,27.87,19.96,27.67,19.46,27.04,18.98,26.71,18.63,26.19,18.70,24.42,18.47,23.06,18.72,22.53,18.32,22.10,19.14,22.81,19.06,23.80,18.60,25.14
    >>Mate |cRXP_ENEMY_Mensageiro Galath|r. Pegue dele o |T133473:0|t[|cRXP_LOOT_Bilhete de Assassinato|r]. Use-o para iniciar a missão
    >>|cRXP_WARN_Ele aparece em Splithoof Crag (o acampamento Centauro oriental)|r
    .collect 12564,1,4881 --Collect Assassination Note
    .accept 4881 >>Aceite Plano de assassinato
    .use 12564
    .unitscan Galak Messenger
step
    #completewith next
    .goto Thousand Needles,46.73,48.27,30 >> Vá aos elevadores da Aldeia Vento Livre
step
    .goto Thousand Needles,45.91,49.91,25 >> Suba pelo elevador até a Aldeia Vento Livre
    .isQuestAvailable 4821,4841,1149
step
    .goto Thousand Needles,46.1,50.5
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Elosai|r
    .accept 9431 >> Aceite Uma Metodologia Diferente
    .target Magistrix Elosai
step
    .goto Thousand Needles,46.00,50.80
    >>Clique no |cRXP_FRIENDLY_Pôster de Procura-se|r
    .accept 5147 >> Aceite Procura-se: Arnak Temível Totem
step
    #optional
    .goto Thousand Needles,46.10,51.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rau Corta Montes|r
    .turnin 1196 >> Entregue A Chama Sagrada
    .target Rau Cliffrunner
step
    .goto Thousand Needles,45.70,50.66
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .turnin 4542 >> Entregue Mensagem para a Aldeia Vento Livre
    .accept 4841 >> Aceite Pacifique o Centauro
    .target Cliffwatcher Longhorn
    .maxlevel 30
step
    #optional
    .goto Thousand Needles,45.70,50.66
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .turnin 4542 >> Entregue Mensagem para a Aldeia Vento Livre
    .target Cliffwatcher Longhorn
step
    .goto Thousand Needles,45.15,50.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Montarr|r
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura] |cRXP_BUY_e|r |T134937:0|t[Pergaminhos] |cRXP_BUY_dele se estiverem disponíveis|r << !Warrior
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura]|cRXP_BUY_, |r|T134937:0|t[Pergaminhos] |cRXP_BUY_e|r |T134413:0|t[Raiz-da-vida] |cRXP_BUY_dele se estiverem disponíveis|r << Warrior
    .target Montarr
    .isQuestAvailable 4821,4841,1149
    .subzoneskip 484,1
step << Hunter
    .goto Thousand Needles,44.89,50.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Starn|r
    .vendor >>|cRXP_BUY_Compre um|r |T135495:0|t[|cRXP_FRIENDLY_Arco Curto Denso|r] |cRXP_BUY_dele se estiver disponível|r
    .target Starn
    .money <2.7172
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<14.2
    .isQuestAvailable 4821,4841,1149
    .subzoneskip 484,1
step << Mage
    .goto Thousand Needles,45.15,50.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Montarr|r
    >>|cRXP_BUY_Compre uma ou mais|r |T134419:0|t[Runa de Teleporte] |cRXP_BUY_dele|r
    .collect 17031,1,4767,1 --Rune of Teleportation (1)
    .target Montarr
step << Mage
    #optional
    .goto Thousand Needles,46.07,51.50
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeiro Abeqwa|r
    .home >> Vincule sua Pedra de Regresso à Aldeia Vento Livre
    .target Innkeeper Abeqwa
    .bindlocation 484
    .isQuestAvailable 4767
    .train 3566,3 --Skips step if Teleport Thunder Bluff isn't trained
step
    .goto Thousand Needles,44.70,50.30
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hagar Casco de Raio|r
    .accept 4821 >> Aceite Ovo alienígena
    .target Hagar Lightninghoof
step
    .goto Thousand Needles,44.90,48.90
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Elu|r
    .accept 4767 >> Aceite Mantícora
    .target Elu
    .maxlevel 30
step
    .goto Thousand Needles,45.14,49.11
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nyse|r
    .fp Freewind Post >> Aprenda a rota de voo da Aldeia Vento Livre
    .target Nyse
    .isQuestAvailable 4821,4841,1149
    .subzoneskip 484,1
step
    #completewith Clovenhoof
    >>Mate |cRXP_ENEMY_Batedores Galath|r, |cRXP_ENEMY_Cavalgantes Galath|r e |cRXP_ENEMY_Ventilhões Galath|r
    >>|cRXP_WARN_Mate todos os|r |cRXP_ENEMY_Batedores Galath|r |cRXP_WARN_que encontrar, pois são menos comuns|r
    .complete 4841,1 --Kill Galak Scout (x12)
    .mob +Galak Scout
    .complete 4841,2 --Kill Galak Wrangler (x10)
    .mob +Galak Wrangler
    .complete 4841,3 --Kill Galak Windchaser (x6)
    .mob +Galak Windchaser
    .isOnQuest 4841
step
    #label Splithoofcave
    #completewith Clovenhoof
    .goto Thousand Needles,44.12,37.22,20 >>Entre na caverna
    .isOnQuest 1197
step
    #requires Splithoofcave
    #completewith Clovenhoof
    .goto Thousand Needles,44.44,36.32,12,0
    .goto Thousand Needles,43.14,35.19,12,0
    .goto Thousand Needles,42.11,34.54,12,0
    .goto Thousand Needles,42.01,31.47,20 >>Vá em direção ao |cRXP_PICK_Braseiro Antigo|r
    .isOnQuest 1197
step
    #requires Splithoofcave
    #label Clovenhoof
    .goto Thousand Needles,42.01,31.47
    >>Abra o |cRXP_PICK_Antigo Braseiro|r. Pegue o |cRXP_LOOT_Casco Fendido|r
    >>|cRXP_WARN_Cuidado! O braseiro é protegido por dois|r Guardas das Chamas Galath|cRXP_ENEMY_ de nível 30|r
    .complete 1197,1 --Collect Cloven Hoof (x1)
    .mob Galak Flame Guard
    .isOnQuest 1197
step
    #completewith next
    .goto Thousand Needles,38.46,32.60,0
    .goto Thousand Needles,38.46,32.60,50,0
    .line Thousand Needles,39.51,33.43,39.34,32.31,38.81,31.73,37.34,29.29,36.57,29.47,35.84,28.59,35.19,28.11,34.25,29.49,33.89,29.77,33.81,30.12,33.27,30.86,32.73,30.68,32.29,30.52,31.55,30.61,30.69,32.43,29.51,33.89,29.24,33.96,28.64,33.43,28.24,33.37,27.34,34.02,25.29,34.23,24.56,32.76,22.05,30.61,20.83,28.26,20.45,27.87,19.96,27.67,19.46,27.04,18.98,26.71,18.63,26.19,18.70,24.42,18.47,23.06,18.72,22.53,18.32,22.10,19.14,22.81,19.06,23.80,18.60,25.14
    >>Mate |cRXP_ENEMY_Mensageiro Galath|r. Pegue dele o |T133473:0|t[|cRXP_LOOT_Bilhete de Assassinato|r]. Use-o para iniciar a missão
    >>|cRXP_WARN_Ele patrulha a área. Aparece no Rochedo do Casco Fendido (o acampamento de centauros a leste)|r
    .collect 12564,1,4881 --Collect Assassination Note
    .accept 4881 >>Aceite Plano de assassinato
    .use 12564
    .unitscan Galak Messenger
step
    #loop
	.goto Thousand Needles,43.12,36.86,0
	.goto Thousand Needles,43.12,36.86,50,0
	.goto Thousand Needles,41.18,34.83,50,0
	.goto Thousand Needles,40.42,34.45,50,0
	.goto Thousand Needles,39.00,32.56,50,0
	.goto Thousand Needles,39.68,34.93,50,0
	.goto Thousand Needles,39.76,35.82,50,0
	.goto Thousand Needles,39.32,36.93,50,0
	.goto Thousand Needles,40.43,37.96,50,0
	.goto Thousand Needles,41.04,39.03,50,0
	.goto Thousand Needles,41.12,41.34,50,0
	.goto Thousand Needles,42.33,40.54,50,0
	.goto Thousand Needles,42.84,39.09,50,0
	.goto Thousand Needles,44.15,40.72,50,0
	.goto Thousand Needles,44.98,41.03,50,0
	.goto Thousand Needles,45.66,43.81,50,0
	.goto Thousand Needles,47.23,41.98,50,0
	.goto Thousand Needles,48.57,43.53,50,0
	.goto Thousand Needles,49.39,41.24,50,0
	.goto Thousand Needles,48.14,40.43,50,0
	.goto Thousand Needles,47.11,40.29,50,0
	.goto Thousand Needles,45.89,40.32,50,0
	.goto Thousand Needles,44.43,38.36,50,0
    >>Mate |cRXP_ENEMY_Batedores Galath|r, |cRXP_ENEMY_Cavalgantes Galath|r e |cRXP_ENEMY_Ventilhões Galath|r
    .complete 4841,1 --Kill Galak Scout (x12)
    .mob +Galak Scout
    .complete 4841,2 --Kill Galak Wrangler (x10)
    .mob +Galak Wrangler
    .complete 4841,3 --Kill Galak Windchaser (x6)
    .mob +Galak Windchaser
    .isOnQuest 4841
step
    #completewith next
    .goto Thousand Needles,54.57,44.36,12,0
    .goto Thousand Needles,53.71,42.59,10,0
    .goto Thousand Needles,53.95,41.49,10 >>Vá em direção a |cRXP_FRIENDLY_Dorn Espreitaprados|r
step
    .goto Thousand Needles,53.95,41.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dorn Espreitaprados|r
    .accept 1149 >> Aceite Teste da Fé
    .timer 7,Cena de Teste da Fé
    .target Dorn Plainstalker
step
    .goto Thousand Needles,26.63,34.23
    >>|cRXP_WARN_Espere a sequência de RP terminar|r
    >>|cRXP_WARN_Salte da ponta da plataforma de madeira. Você será teleportado em vez de morrer por dano de queda|r
    .complete 1149,1 --Explore Zone (1)
step
    .goto Thousand Needles,53.95,41.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dorn Espreitaprados|r
    .turnin 1149 >> Entregue Teste da Fé
    .accept 1150 >> Aceite Teste de resistência
    .target Dorn Plainstalker
step
    #completewith next
    .goto Thousand Needles,56.36,50.39,20,0
    >>Pegue o |cRXP_LOOT_Ovo Alienígena|r no chão
    .complete 4821,1 --Collect Alien Egg (x1)
step
    #loop
    .goto Thousand Needles,60.49,58.82,0
    .goto Thousand Needles,63.69,60.43,0
    .goto Thousand Needles,65.84,61.77,0
    .goto Thousand Needles,63.67,48.03,0
    .goto Thousand Needles,60.49,58.82,50,0
    .goto Thousand Needles,63.69,60.43,50,0
    .goto Thousand Needles,65.84,61.77,50,0
    .goto Thousand Needles,63.67,48.03,50,0
    >>Mate |cRXP_ENEMY_Thundering Boulderkins|r. Saqueie-os para obter |cRXP_LOOT_Purifying Earth|r
    .complete 9431,1 --Collect Purifying Earth (x2)
    .mob Thundering Boulderkin
step
    #loop
    .goto Thousand Needles,52.34,55.24,0
    .goto Thousand Needles,37.63,56.11,0
    .goto Thousand Needles,56.36,50.39,0
    .goto Thousand Needles,52.34,55.24,20,0
    .goto Thousand Needles,37.63,56.11,20,0
    .goto Thousand Needles,56.36,50.39,20,0
    >>Pegue o |cRXP_LOOT_Ovo Alienígena|r no chão
    >>|cRXP_WARN_Ele pode aparecer em 3 locais diferentes, marcados no mapa|r
    .complete 4821,1 --Collect Alien Egg (x1)
step
    #completewith Freewind2
    .goto Thousand Needles,46.73,48.27,30 >> Vá aos elevadores da Aldeia Vento Livre
step
    .goto Thousand Needles,45.70,50.66
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .turnin 4841 >> Entregue Pacifique o Centauro
    .accept 5064 >> Aceite Espiando os Temível Totem
    .target Cliffwatcher Longhorn
    .isQuestComplete 4841
step
    #optional
    .goto Thousand Needles,45.70,50.66
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .accept 5064 >> Aceite Espiando os Temível Totem
    .target Cliffwatcher Longhorn
    .isQuestTurnedIn 4841
step
    .goto Thousand Needles,46.10,51.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rau Corta Montes|r
    .turnin 1197 >> Entregue A Chama Sagrada
    .target Rau Cliffrunner
    .isQuestComplete 1197
step
    .goto Thousand Needles,44.70,50.30
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hagar Casco de Raio|r
    .turnin 4821 >> Entregue Ovo alienígena
    .accept 4865 >> Aceite Selva da serpente
    .target Hagar Lightninghoof
step << Hunter
    .goto Thousand Needles,44.89,50.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Starn|r
    .vendor >>|cRXP_BUY_Compre um|r |T135495:0|t[|cRXP_FRIENDLY_Arco Curto Denso|r] |cRXP_BUY_dele se estiver disponível|r
    .target Starn
    .money <2.7172
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<14.2
    .subzoneskip 484,1
    .isQuestAvailable 4767
step << Hunter
    .goto Thousand Needles,44.89,50.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Starn|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Navalhas] |cRXP_BUY_dela|r
    .collect 3030,1800,4767,1 --Razor Arrow (1800)
    .target Starn
    .subzoneskip 484,1
step
    #label Freewind2
    .goto Thousand Needles,45.15,50.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Montarr|r
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura] |cRXP_BUY_e|r |T134937:0|t[Pergaminhos] |cRXP_BUY_dele se estiverem disponíveis|r << !Warrior
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura]|cRXP_BUY_, |r|T134937:0|t[Pergaminhos] |cRXP_BUY_e|r |T134413:0|t[Raiz-da-vida] |cRXP_BUY_dele se estiverem disponíveis|r << Warrior
    .target Montarr
    .subzoneskip 484,1
    .isQuestAvailable 4767
step
    #label GrenkaCave
    .goto Thousand Needles,27.59,49.86,12,0
    .goto Thousand Needles,28.65,51.30,12,0
    .goto Thousand Needles,27.29,51.30,12 >>Entre no Covil Plumerrante
    .isOnQuest 1150
step
    #completewith Grenka
    +|cRXP_WARN_Cuidado: |cRXP_ENEMY_Arautos do Vento Guinchadores|r lançam|r |T136022:0|t[Rajada de Vento]|cRXP_WARN_, que atordoa em área por 4 segundos num raio de 10 metros do |cRXP_ENEMY_Arauto do Vento Guinchador|r
    +|cRXP_ENEMY_Harpias Guinchadoras|r lançam|r |T136122:0|t[Guinchado Ensurdecedor]|cRXP_WARN_, que silencia por 8 segundos|r << Mage/Warlock/Priest/Druid/Shaman/Paladin
    .isOnQuest 1150
step
    #completewith next
    .goto Thousand Needles,25.84,54.78
    +Abra o ground in the back of the cave to summon |cRXP_ENEMY_Grenka|r
    .isOnQuest 1150
step
    #label Grenka
    .goto Thousand Needles,26.16,55.89,15,0
    .goto Thousand Needles,26.69,55.62,15,0
    .goto Thousand Needles,25.90,55.23
    >>Mate |cRXP_ENEMY_Grenka Sangrunhidos|r. Pegue dela a |cRXP_LOOT_Garra da Grenka|r
    >>|cRXP_WARN_Esta missão foi enfraquecida em TBC. Nenhum inimigo adicional aparecerá|r
    .complete 1150,1 --Collect Grenka's Claw (x1)
    .mob Grenka Bloodscreech
    .isOnQuest 1150
step
    #completewith next
    .line Thousand Needles,14.34,30.13,15.08,31.63,15.67,31.56,16.59,30.34,17.19,29.60,17.82,27.50,18.48,26.74,18.64,25.90,18.68,24.68,18.57,24.07,18.11,23.65,17.66,22.98,17.24,22.32,17.54,21.49,17.87,20.78,17.96,20.18,17.66,19.46,17.28,18.93,16.70,18.61,16.20,18.53,15.69,18.65,14.49,20.04,12.89,19.97,11.88,20.90,11.50,21.61,11.20,22.29,11.16,23.21,11.49,24.07,11.55,24.44,11.91,25.02,13.01,26.31,13.36,26.97,13.75,28.54,14.34,30.13
    >>Mate |cRXP_ENEMY_Estalaço|r. Pegue dele a |cRXP_LOOT_Costela do Estalaço|r
    >>|cRXP_WARN_Cuidado, duas|cRXP_ENEMY_ Hienas|r o protegem!|r
    .complete 1131,1 --Collect Steelsnap's Rib (x1)
	.unitscan Steelsnap
step
    #label HighPerchArrive
    #completewith Paoka1
    .goto Thousand Needles,14.41,32.44,20,0
    .goto Thousand Needles,14.04,32.37,12,0
    .goto Thousand Needles,14.04,32.37,20 >>Vá em direção a Alcândora
    .subzoneskip 482
    .isOnQuest 4767
step
    #requires HighPerchArrive
    #completewith Paoka1
    .goto Thousand Needles,13.18,39.55,15,0
    .goto Thousand Needles,13.52,40.27,15,0
    .goto Thousand Needles,14.01,40.27,15,0
    .goto Thousand Needles,14.92,39.63,15,0
    .goto Thousand Needles,16.46,41.09,25,0
    .goto Thousand Needles,17.89,40.57,20 >>Suba pelo caminho. Vá até |cRXP_FRIENDLY_Pae'ka Monte Veloz|r
    .isOnQuest 4767
step
    #requires HighPerchArrive
    #completewith PaokaEscort
    >>Pegue os |cRXP_LOOT_Ovos de Mantícora de Alcândora|r no chão
    .complete 4767,1 --Collect Highperch Wyvern Egg (x10)
    .isOnQuest 4767
step
    #requires HighPerchArrive
    #label Paoka1
    .goto Thousand Needles,17.89,40.57
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pae'ka Monte Veloz|r para iniciar a escolta
    >>|cRXP_WARN_Cuidado se|cRXP_ENEMY_ Lamicárdio|r estiver por perto! É um elite raro de nível 32|r
    .accept 4770,1 >> Aceite Vínculo fraterno
    .target Pao'ka Swiftmountain
    .unitscan Heartrazor
    .isOnQuest 4767
step
    #requires HighPerchArrive
    #label PaokaEscort
    .goto Thousand Needles,11.06,34.95,40,0
    .goto Thousand Needles,15.17,32.66
    >>|cRXP_WARN_Escolte|r |cRXP_FRIENDLY_Pae'ka Monte Veloz|r
    >>|cRXP_WARN_Três Mantícoras de Alcândora aparecerão quando|cRXP_FRIENDLY_ Pae'ka|r chegar ao centro de Alcândora. Basta atrair a do leste para que as outras desapareçam|r
    .complete 4770,1 --Escort Pao'ka from Highperch
    .target Pao'ka
    .isOnQuest 4767
step
    #requires HighPerchArrive
    #loop
    .goto Thousand Needles,13.91,39.11,0
    .goto Thousand Needles,11.31,33.07,50,0
    .goto Thousand Needles,9.57,34.90,50,0
    .goto Thousand Needles,10.68,40.95,50,0
    .goto Thousand Needles,11.98,36.72,50,0
    .goto Thousand Needles,13.91,39.11,50,0
    >>Pegue os |cRXP_LOOT_Ovos de Mantícora de Alcândora|r no chão
    .complete 4767,1 --Collect Highperch Wyvern Egg (x10)
    .isOnQuest 4767
step
    #completewith Messenger
    .line Thousand Needles,14.34,30.13,15.08,31.63,15.67,31.56,16.59,30.34,17.19,29.60,17.82,27.50,18.48,26.74,18.64,25.90,18.68,24.68,18.57,24.07,18.11,23.65,17.66,22.98,17.24,22.32,17.54,21.49,17.87,20.78,17.96,20.18,17.66,19.46,17.28,18.93,16.70,18.61,16.20,18.53,15.69,18.65,14.49,20.04,12.89,19.97,11.88,20.90,11.50,21.61,11.20,22.29,11.16,23.21,11.49,24.07,11.55,24.44,11.91,25.02,13.01,26.31,13.36,26.97,13.75,28.54,14.34,30.13
    >>Mate |cRXP_ENEMY_Estalaço|r. Pegue dele a |cRXP_LOOT_Costela do Estalaço|r
    >>|cRXP_WARN_Cuidado, duas|cRXP_ENEMY_ Hienas|r o protegem!|r
    .complete 1131,1 --Collect Steelsnap's Rib (x1)
    .unitscan Steelsnap
step
    .goto Thousand Needles,21.06,31.87
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Laer Corre Estepes|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
    .target Laer Stepperunner
    .isQuestAvailable 5151
step
    #optional
    .goto Thousand Needles,21.25,32.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kanati Nuvem Cinzenta|r
    >>|cRXP_WARN_Cuidado! Entregar esta missão invocará três|cRXP_ENEMY_ Assassinos Galath|r |cRXP_WARN_dos quais você deve proteger|cRXP_FRIENDLY_ |rKanati|r
    .turnin 4881 >> Entregue Plano de assassinato
    .accept 4966 >> Aceite Proteja Kanati Nuvem Cinzenta
    .target Kanati Greycloud
    .isOnQuest 4881
step
    #optional
    .goto Thousand Needles,21.25,32.05
    >>Mate os |cRXP_ENEMY_Galak Assassins|r para proteger |cRXP_FRIENDLY_Kanati|r
    .complete 4966,1 --Protect Kanati Greycloud
    .mob Galak Assassin
    .isOnQuest 4966
step
    #optional
    .goto Thousand Needles,21.25,32.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kanati Nuvem Cinzenta|r
    .turnin 4966 >> Entregue Proteja Kanati Nuvem Cinzenta
    .isQuestComplete 4966
step
    .goto Thousand Needles,21.54,32.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Motega Barba de Fogo|r
    .turnin 4865 >> Entregue Selva da serpente
    .accept 5062 >> Aceite Fogo sagrado
    .turnin 4770 >> Entregue Vínculo fraterno
    .target Motega Firemane
    .isQuestComplete 4770
step
    #optional
    .goto Thousand Needles,21.54,32.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Motega Barba de Fogo|r
    .turnin 4865 >> Entregue Selva da serpente
    .accept 5062 >> Aceite Fogo sagrado
    .target Motega Firemane
step
    .goto Thousand Needles,21.43,32.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vizlo Limpajunta|r
    .turnin 9431 >> Entregue Uma Metodologia Diferente
    .accept 9433 >> Um Mergulho no Poço Lunar
    .accept 5151 >> Aceite Dispositivo hipercapacitador
    .target Wizlo Bearingshiner
step
    .goto Thousand Needles,22.78,24.53
    >>Abra a jaula e mate a |cRXP_ENEMY_Pantera Enfurecida|r. Pegue dela o |cRXP_LOOT_Dispositivo Hipercapacitador|r
    >>|cRXP_WARN_Forme um grupo se precisar. Esta missão é DIFÍCIL|r
    .complete 5151,1 --Hypercapacitor Gizmo (1)
    .mob Enraged Panther
step
    #completewith MoonWellWater
    .line Thousand Needles,39.51,33.43,39.34,32.31,38.81,31.73,37.34,29.29,36.57,29.47,35.84,28.59,35.19,28.11,34.25,29.49,33.89,29.77,33.81,30.12,33.27,30.86,32.73,30.68,32.29,30.52,31.55,30.61,30.69,32.43,29.51,33.89,29.24,33.96,28.64,33.43,28.24,33.37,27.34,34.02,25.29,34.23,24.56,32.76,22.05,30.61,20.83,28.26,20.45,27.87,19.96,27.67,19.46,27.04,18.98,26.71,18.63,26.19,18.70,24.42,18.47,23.06,18.72,22.53,18.32,22.10,19.14,22.81,19.06,23.80,18.60,25.14
    >>Mate |cRXP_ENEMY_Mensageiro Galath|r. Pegue dele o |T133473:0|t[|cRXP_LOOT_Bilhete de Assassinato|r]. Use-o para iniciar a missão
    >>|cRXP_WARN_Ele patrulha a área. Aparece no Rochedo do Casco Fendido (o acampamento de centauros a leste)|r
    >>|cRXP_WARN_Procure por ele com|r |T132172:0|t[Olho de Águia] |cRXP_WARN_se você tiver aprendido essa habilidade|r << Hunter
    >>|cRXP_WARN_Procure por ele com|r |T136034:0|t[Visão Distante] |cRXP_WARN_se você tiver aprendido essa habilidade|r << Shaman
    .collect 12564,1,4881 --Collect Assassination Note
    .accept 4881 >>Aceite Plano de assassinato
    .use 12564
    .unitscan Galak Messenger
step
    .goto Thousand Needles,9.46,18.69
    .cast 30009 >>|cRXP_WARN_Use o|r |T132995:0|t[Robotron Control Unit] |cRXP_WARN_perto do|r |cRXP_PICK_Oculto Painel de Controle|r
    .aura 29989
    .use 23675
    .isOnQuest 9433
step
    #label MoonWellWater
    .goto Feralas,89.54,46.31
    >>|cRXP_WARN_Enquanto você controla o|r |cRXP_FRIENDLY_Robotron 3000|r|cRXP_WARN_, entre no Moonwell e use a|r |T134754:0|t[Recolher Água] |cRXP_WARN_habilidade para coletar|r |cRXP_LOOT_Thalanaar Água do Poço Lunar|r
    .complete 9433,1 --Collect Thalanaar Moonwell Water (x1)
    .target Robotron 3000
    .use 23675
step
    #label Messenger
    #loop
    .line Thousand Needles,39.51,33.43,39.34,32.31,38.81,31.73,37.34,29.29,36.57,29.47,35.84,28.59,35.19,28.11,34.25,29.49,33.89,29.77,33.81,30.12,33.27,30.86,32.73,30.68,32.29,30.52,31.55,30.61,30.69,32.43,29.51,33.89,29.24,33.96,28.64,33.43,28.24,33.37,27.34,34.02,25.29,34.23,24.56,32.76,22.05,30.61,20.83,28.26,20.45,27.87,19.96,27.67,19.46,27.04,18.98,26.71,18.63,26.19,18.70,24.42,18.47,23.06,18.72,22.53,18.32,22.10,19.14,22.81,19.06,23.80,18.60,25.14
    .goto Thousand Needles,38.46,32.60,0
    .goto Thousand Needles,18.32,22.10,0
    .goto Thousand Needles,18.32,22.10,40,0
    .goto Thousand Needles,18.72,22.53,40,0
    .goto Thousand Needles,18.47,23.06,40,0
    .goto Thousand Needles,18.70,24.42,40,0
    .goto Thousand Needles,18.63,26.19,40,0
    .goto Thousand Needles,18.98,26.71,40,0
    .goto Thousand Needles,19.46,27.04,40,0
    .goto Thousand Needles,19.96,27.67,40,0
    .goto Thousand Needles,20.45,27.87,40,0
    .goto Thousand Needles,20.83,28.26,40,0
    .goto Thousand Needles,22.05,30.61,40,0
    .goto Thousand Needles,24.56,32.76,40,0
    .goto Thousand Needles,25.29,34.23,40,0
    .goto Thousand Needles,27.34,34.02,40,0
    .goto Thousand Needles,28.24,33.37,40,0
    .goto Thousand Needles,28.64,33.43,40,0
    .goto Thousand Needles,29.24,33.96,40,0
    .goto Thousand Needles,29.51,33.89,40,0
    .goto Thousand Needles,30.69,32.43,40,0
    .goto Thousand Needles,31.55,30.61,40,0
    .goto Thousand Needles,32.29,30.52,40,0
    .goto Thousand Needles,33.27,30.86,40,0
    .goto Thousand Needles,33.81,30.12,40,0
    .goto Thousand Needles,34.25,29.49,40,0
    .goto Thousand Needles,35.19,28.11,40,0
    .goto Thousand Needles,35.84,28.59,40,0
    .goto Thousand Needles,36.57,29.47,40,0
    .goto Thousand Needles,37.34,29.29,40,0
    .goto Thousand Needles,38.81,31.73,40,0
    .goto Thousand Needles,39.51,33.43,40,0
    >>Mate |cRXP_ENEMY_Mensageiro Galath|r. Pegue dele o |T133473:0|t[|cRXP_LOOT_Bilhete de Assassinato|r]. Use-o para iniciar a missão
    >>|cRXP_WARN_Ele patrulha a área. Aparece no Rochedo do Casco Fendido (o acampamento de centauros a leste)|r
    >>|cRXP_WARN_Procure por ele com|r |T132172:0|t[Olho de Águia] |cRXP_WARN_se você tiver aprendido essa habilidade|r << Hunter
    >>|cRXP_WARN_Procure por ele com|r |T136034:0|t[Visão Distante] |cRXP_WARN_se você tiver aprendido essa habilidade|r << Shaman
    .collect 12564,1,4881 --Collect Assassination Note
    .accept 4881 >>Aceite Plano de assassinato
    .use 12564
    .unitscan Galak Messenger
step
    #loop
    .line Thousand Needles,14.34,30.13,15.08,31.63,15.67,31.56,16.59,30.34,17.19,29.60,17.82,27.50,18.48,26.74,18.64,25.90,18.68,24.68,18.57,24.07,18.11,23.65,17.66,22.98,17.24,22.32,17.54,21.49,17.87,20.78,17.96,20.18,17.66,19.46,17.28,18.93,16.70,18.61,16.20,18.53,15.69,18.65,14.49,20.04,12.89,19.97,11.88,20.90,11.50,21.61,11.20,22.29,11.16,23.21,11.49,24.07,11.55,24.44,11.91,25.02,13.01,26.31,13.36,26.97,13.75,28.54,14.34,30.13
    .goto 1441/1,-1200.300,-4617.700,0
    .goto 1441/1,-1200.300,-4617.700,50,0
    .goto 1441/1,-1209.500,-4538.400,50,0
    .goto 1441/1,-1132.900,-4505.800,50,0
    .goto 1441/1,-1053.200,-4554.600,50,0
    .goto 1441/1,-977.200,-4563.400,50,0
    .goto 1441/1,-920.300,-4635.000,50,0
    .goto 1441/1,-979.500,-4719.800,50,0
    .goto 1441/1,-1088.500,-4871.300,50,0
    .goto 1441/1,-1195.600,-4825.600,50,0
    .goto 1441/1,-1256.300,-4693.300,50,0
    >>Mate |cRXP_ENEMY_Estalaço|r. Pegue dele a |cRXP_LOOT_Costela do Estalaço|r
    >>|cRXP_WARN_Ele patrulha no sentido anti-horário|r
    >>|cRXP_WARN_Cuidado, duas|cRXP_ENEMY_ Hienas|r o protegem!|r
    >>|cRXP_WARN_Procure por ele com|r |T132172:0|t[Olho de Águia] |cRXP_WARN_se você tiver aprendido essa habilidade|r << Hunter
    >>|cRXP_WARN_Procure por ele com|r |T136034:0|t[Visão Distante] |cRXP_WARN_se você tiver aprendido essa habilidade|r << Shaman
    .complete 1131,1 --Collect Steelsnap's Rib (x1)
	.unitscan Steelsnap
step
    .goto Thousand Needles,18.7,22.2,40,0
    .xp 29+500 >> Farme até o nível 29 500+/36300 XP
step
    .goto Thousand Needles,21.25,32.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kanati Nuvem Cinzenta|r
    >>|cRXP_WARN_Cuidado! Entregar esta missão invocará três|cRXP_ENEMY_ Assassinos Galath|r |cRXP_WARN_dos quais você deve proteger|cRXP_FRIENDLY_ |rKanati|r
    .turnin 4881 >> Entregue Plano de assassinato
    .accept 4966 >> Aceite Proteja Kanati Nuvem Cinzenta
    .target Kanati Greycloud
    .isOnQuest 4881
step
    .goto Thousand Needles,21.25,32.05
    >>Mate os |cRXP_ENEMY_Galak Assassins|r para proteger |cRXP_FRIENDLY_Kanati|r
    .complete 4966,1 --Protect Kanati Greycloud
    .mob Galak Assassin
    .isOnQuest 4966
step
    .goto Thousand Needles,21.25,32.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kanati Nuvem Cinzenta|r
    .turnin 4966 >> Entregue Proteja Kanati Nuvem Cinzenta
    .isQuestComplete 4966
step
    .goto Thousand Needles,21.43,32.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vizlo Limpajunta|r
    .turnin 9433 >> Entregue A Dip in the Moonwell
    .accept 9434 >> Aceite Testando a Poção
    .turnin 5151 >> Entregue Dispositivo hipercapacitador
    .target Wizlo Bearingshiner
    .isQuestComplete 5151
step
    #optional
    .goto Thousand Needles,21.43,32.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vizlo Limpajunta|r
    .turnin 9433 >> Entregue A Dip in the Moonwell
    .accept 9434 >> Aceite Testando a Poção
    .target Wizlo Bearingshiner
step
    #loop
    .goto Thousand Needles,36.58,38.77,0
    .goto Thousand Needles,36.58,38.77,35,0
    .goto Thousand Needles,37.77,38.17,35,0
    .goto Thousand Needles,36.63,36.23,35,0
    .goto Thousand Needles,34.96,33.22,35,0
    .goto Thousand Needles,33.37,32.85,35,0
    .goto Thousand Needles,33.67,34.09,35,0
    .goto Thousand Needles,34.88,34.82,35,0
    .goto Thousand Needles,35.62,36.20,35,0
    .goto Thousand Needles,36.05,37.41,35,0
    >>Colete as |cRXP_PICK_Plantas de Agave Incendia|r no chão e debaixo d'água
    >>|cRXP_ENEMY_Elementais Escaldantes|r e |cRXP_ENEMY_Elementais Ferventes|r são imunes a dano de Gelo e muito resistentes a Fogo. Tente evitá-los ou use feitiços Arcanos << Mage
    >>|cRXP_WARN_Cuidado! Os|r |cRXP_ENEMY_Elementais Ferventes|r |cRXP_WARN_lançam|r |T132156:0|t[Jato de Vapor]|cRXP_WARN_, reduzindo sua chance de acerto em 30% por 10 segundos|r << Warrior/Rogue/Shaman/Druid
    >>|cRXP_WARN_Cuidado! Os|r |cRXP_ENEMY_Elementais Escaldantes|r |cRXP_WARN_lançam|r |T135807:0|t[Escaldo]|cRXP_WARN_, causando instantaneamente 150 de dano de Fogo e atordoando você por 4 segundos|r
    .complete 5062,1 --Collect Incendia Agave (x10)
    .maxlevel 31
step
    #completewith HSTB
    .hs >> Use a Pedra de Regresso para voltar ao Penhasco do Trovão
    .bindlocation 1638,1
    .zoneskip Thunder Bluff
    .use 6948
    .train 3566,1 << Mage
step << Mage
    #completewith HSTB
    .cast 3566 >>|cRXP_WARN_Lance|r |T135765:0|t[Teleporte: Penhasco do Trovão]
    .zoneskip Thunder Bluff
    .train 3566,3
step << Mage
    #optional
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 8412 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <30,1
    .xp >32,1
    .train 3566,3
step << Mage
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 8422 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <32,1
    .train 3566,3
step
    #label HSTB
    .goto Thunder Bluff,45.83,64.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com a |cRXP_FRIENDLY_Estalajadeira Pala|r
	.vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida e água se necessário|r << !Rogue !Warrior
    .vendor >>|cRXP_BUY_Venda seus itens desnecessários, depois reabasteça-se de comida se necessário|r << Rogue/Warrior
    .target Innkeeper Pala
    .isQuestAvailable 4904,1151,5088,5147
step
    .goto Thunder Bluff,61.53,80.92
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Melor Casco de Pedra|r
    .turnin 1131 >> Entregue Estalaço
    .accept 1136 >> Aceite Bocarragelo
    .target Melor Stonehoof
step << Hunter
    #optional
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 14319 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <28,1
    .xp >30,1
step << Hunter
    #optional
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 5384 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <30,1
    .xp >32,1
step << Hunter
    .goto Thunder Bluff,59.13,86.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Urek Chifre Troante|r
    .train 14263 >> Treine suas magias de classe
    .target Urek Thunderhorn
    .xp <32,1
step << Hunter
    .goto Thunder Bluff,54.07,84.02
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hesuwa Chifre Troante|r
    .train 24559 >> Treine as magias do seu mascote
    .target Hesuwa Thunderhorn
    .xp <30,1
step << Warrior
    #optional
    .goto Thunder Bluff,57.59,85.50
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ker Totem da Fúria|r
    .train 7887 >> Treine suas magias de classe
    .target Ker Ragetotem
    .xp <28,1
    .xp >30,1
step << Warrior
    #optional
    .goto Thunder Bluff,57.27,87.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Torm Totem da Fúria|r
    .train 7369 >> Treine suas magias de classe
    .accept 1718 >>Aceite O ilhéu
    .target Torm Ragetotem
    .xp <30,1
    .xp >32,1
step << Warrior
    .goto Thunder Bluff,57.27,87.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Torm Totem da Fúria|r
    .train 20658 >> Treine suas magias de classe
    .accept 1718 >>Aceite O ilhéu
    .target Torm Ragetotem
    .xp <32,1
step
    .goto Thunder Bluff,69.88,30.90
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Magatha Temível Totem|r
    .turnin 5062 >> Entregue Fogo sagrado
    .target Magatha Grimtotem
    .isQuestComplete 5062
step
    .goto Thunder Bluff,69.88,30.90
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Magatha Temível Totem|r
    .accept 5088 >> Aceite Arikara
    .target Magatha Grimtotem
    .isQuestTurnedIn 5062
step << Druid
    #optional
    .goto Thunder Bluff,76.79,31.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kym Juba Agreste|r
    .train 3029 >> Treine suas magias de classe
    .target Kym Wildmane
    .xp <28,1
    .xp >30,1
step << Druid
    #optional
    .goto Thunder Bluff,76.79,31.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kym Juba Agreste|r
    .train 783 >> Treine suas magias de classe
    .target Kym Wildmane
    .xp <30,1
    .xp >32,1
step << Druid
    .goto Thunder Bluff,76.79,31.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kym Juba Agreste|r
    .train 22568 >> Treine suas magias de classe
    .target Kym Wildmane
    .xp <32,1
step << Priest
    #optional
    #completewith PRMAtraining2
    .goto Thunder Bluff,28.14,32.97,40,0
    .goto Thunder Bluff,28.51,28.95,10 >>Vá ao Platô dos Espíritos e entre nos Poços da Visão
step << Priest
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 8104 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <28,1
    .xp >30,1
step << Priest
    #optional
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 602 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <30,1
    .xp >32,1
step << Priest
    .goto Thunder Bluff,25.31,15.24
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Milo Gálico|r
    .train 6077 >> Treine suas magias de classe
    .target Miles Welsh
    .xp <32,1
step << Mage
    #optional
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 759 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <28,1
    .xp >30,1
step << Mage
    #optional
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 8412 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <30,1
    .xp >32,1
step << Mage
    .goto Thunder Bluff,22.74,14.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimago Shymm|r
    .train 8422 >> Treine suas magias de classe
    .target Archmage Shymm
    .xp <32,1
step << Mage
    .goto Thunder Bluff,22.48,16.91
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Brígida Cranston|r
    .train 3566 >> Aprenda |T135765:0|t[Teleporte: Penhasco do Trovão]
    .target Birgitte Cranston
    .xp <30,1
step << Mage/Priest
    #optional
    #label PRMAtraining2
step << Shaman
    #optional
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 8053 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <28,1
    .xp >30,1
step << Shaman
    #optional
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 556 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <30,1
    .xp >32,1
step << Shaman
    .goto Thunder Bluff,23.64,18.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tigor Persegue-céus|r
    .train 421 >> Treine suas magias de classe
    .target Tigor Skychaser
    .xp <32,1
step
    #completewith next
    .skill firstaid,150 >> |cRXP_WARN_Crie|r |T133687:0|t[Bandagens Grossas de Lã] |cRXP_WARN_até atingir 150 de habilidade|r
    .skill firstaid,<1,1
step
    .goto Thunder Bluff,29.68,21.19
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Pand Junta Pedras|r
    .train 7928 >> Aprenda |T133671:0|t[Bandagem de Seda]
    >>|cRXP_WARN_Pule esta etapa se não tiver Lã suficiente para atingir 150 de habilidade|r
    .target Pand Stonebinder
    .skill firstaid,<1,1
step << !Undead --Quest unavailable to Undeads
    .goto Thunder Bluff,34.42,46.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Sábio Devoto da Verdade|r
    .accept 1049 >> Aceite O Compêndio dos Caídos
    .target Sage Truthseeker
    .dungeon SM
step << Hunter
    .goto Thunder Bluff,46.98,45.69
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kina Chifre Troante|r
    .vendor >>|cRXP_BUY_Compre um|r |T135495:0|t[Arco Recurvo Robusto] |cRXP_BUY_dela se estiver disponível|r
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<12.9
    .target Kina Chifre Troante
    .money <1.9467
    .isQuestAvailable 4904,1151,5088,5147
step << Hunter
    .goto Thunder Bluff,46.98,45.69
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kina Chifre Troante|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Navalhas] |cRXP_BUY_dela|r
    .collect 3030,1800,1153,1 --Razor Arrow (1800)
    .target Kina Chifre Troante
step << Shaman/Warrior
    #ssf
    .goto Thunder Bluff,54.06,57.25
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Delgo Totem da Fúria|r
    .vendor >> |cRXP_BUY_Compre um|r |T132408:0|t[Machado Impiedoso] |cRXP_BUY_dele se estiver disponível|r
    >>|cRXP_WARN_Como alternativa, compre uma|r |T135576:0|t[Bullova]
    .money <3.0195
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<21.0
    .itemcount 12249,<1
    .target Delgo Totem da Fúria
    .isQuestAvailable 4904,1151,5088,5147
step << Shaman/Warrior
    #ah
    .goto Thunder Bluff,54.06,57.25
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Delgo Totem da Fúria|r
    .vendor >> |cRXP_BUY_Compre um|r |T132408:0|t[Machado Impiedoso] |cRXP_BUY_dele se estiver disponível|r
    >>|cRXP_WARN_Alternativamente, você pode comprar um|r |T135576:0|t[Bullova] |cRXP_WARN_ou verifique a Casa de Leilões se houver algo melhor disponível|r
    .money <3.0195
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<21.0
    .itemcount 12249,<1
    .target Delgo Totem da Fúria
    .isQuestAvailable 4904,1151,5088,5147
step << Rogue
    #ah
    .goto Thunder Bluff,53.00,56.63
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kard Totem da Fúria|r|cRXP_BUY_. Compre uma|r |T135275:0|t[Espada Larga] |cRXP_BUY_dele|r
    >>|cRXP_WARN_Você também pode procurar algo melhor na Casa de Leilões|r
    .collect 2520,1,1153,1 --Collect Broadsword (1)
    .money <2.5924
    .target Kard Ragetotem
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<17.6
    .isQuestAvailable 4904,1151,5088,5147
step << Rogue
    #ssf
    .goto Thunder Bluff,53.00,56.63
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kard Totem da Fúria|r|cRXP_BUY_. Compre uma|r |T135275:0|t[Espada Larga] |cRXP_BUY_dele|r
    .collect 2520,1,1153,1 --Collect Broadsword (1)
    .money <2.5924
    .target Kard Ragetotem
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<17.6
    .isQuestAvailable 4904,1151,5088,5147
step << Rogue
    #optional
    #completewith FreewindHome
    +|cRXP_WARN_Equipe a|r |T135275:0|t[Espada Larga]
    .use 2520
    .itemcount 2520,1
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<17.6
step << Rogue
    #ah
    .goto Thunder Bluff,53.00,56.63
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kard Totem da Fúria|r|cRXP_BUY_. Compre uma|r |T135651:0|t[Adaga de Bloqueio] |cRXP_BUY_dele para sua mão secundária|r
    >>|cRXP_WARN_Você também pode procurar algo melhor na Casa de Leilões|r
    .collect 2526,1,1153,1 --Collect Main Gauche (1)
    .money <2.0353
    .target Kard Ragetotem
    .itemStat 17,QUALITY,<7
    .itemStat 17,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .isQuestAvailable 4904,1151,5088,5147
step << Rogue
    #ssf
    .goto Thunder Bluff,53.00,56.63
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Kard Totem da Fúria|r|cRXP_BUY_. Compre uma|r |T135651:0|t[Adaga de Bloqueio] |cRXP_BUY_dele para sua mão secundária|r
    .collect 2526,1,1153,1 --Collect Main Gauche (1)
    .money <2.0353
    .target Kard Ragetotem
    .itemStat 17,QUALITY,<7
    .itemStat 17,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .isQuestAvailable 4904,1151,5088,5147
step << Rogue
    #optional
    #completewith FreewindHome
    +|cRXP_WARN_Equipe a|r |T135651:0|t[Adaga de Bloqueio]
    .use 2526
    .itemcount 2526,1
    .itemStat 17,QUALITY,<7
    .itemStat 17,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<16.5
step
    .goto Thunder Bluff,36.01,59.90
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Auld Agulha de Pedra|r
    .turnin 1102 >> Entregue Um destino vingativo
    .target Auld Stonespire
    .isQuestComplete 1102
    .dungeon RFK
step
    #completewith next
    .goto Thunder Bluff,47.00,49.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Tal|r
    .fly Camp Taurajo >>Voe para o Acampamento Taurajo
    .target Tal
    .zoneskip The Barrens
step
    .goto The Barrens,44.54,59.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Denterroto|r
    .turnin 879 >> Entregue Traição fatal
    .accept 906 >> Aceite Traição intestina
    .target Mangletooth
    .isOnQuest 879
step
    .goto The Barrens,44.54,59.27
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Denterroto|r
    .accept 906 >> Aceite Traição intestina
    .target Mangletooth
    .isQuestTurnedIn 879
step
    .goto The Barrens,45.10,57.70
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Trapista Forjaço|r
    .accept 893 >> Aceite Armas preferidas
    .turnin 893 >> Entregue Armas preferidas
    .accept 1153 >> Aceite Uma nova amostra de minério
    .target Tatternack Steelforge
step
    .goto The Barrens,44.86,59.13
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Jorn Vidente do Céu|r
    .accept 884 >>Aceite Owatanka
    .turnin 884 >>Entregue Owatanka
    .itemcount 5102,1
    .target Jorn Skyseer
step
    .goto The Barrens,44.86,59.13
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Jorn Vidente do Céu|r
    .accept 885 >>Aceite Anhan Guera
    .turnin 885 >>Entregue Anhan Guera
    .target Jorn Skyseer
    .itemcount 5103,1
step << Tauren
    #optional
    #completewith next
    .subzone 222 >> Vá à Aldeia Casco Sangrento
    .xp <30,1
    .money <38
    .skill riding,75,1
step << Tauren
    #optional
    #label KodoRiding
    .goto Mulgore,47.64,58.47
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xar'Ti|r e |cRXP_FRIENDLY_Zjolnir|r
    .train 132245 >>Aprenda |T136103:0|t[Cavalgar Kodo]
    .vendor >>|cRXP_BUY_Compre um|r |T132253:0|t[|cFF0070FFKodo|r]
    .xp <30,1
    .money <38
    .skill riding,75,1
    .target Kar Stormsinger
    .target Harb Clawhoof
step
    .goto The Barrens,50.48,78.72,100 >> Vá para o Pântano Vadeoso
    .zoneskip Dustwallow Marsh
    .isQuestAvailable 4904,1151,5088,5147
step
    #optional
	.goto Dustwallow Marsh,29.7,47.6
    >>Clique no |cRXP_PICK_Suspicious Hoofprints|r no chão
    .accept 1268 >> Aceite Pegadas em forma de casco
    .zoneskip Dustwallow Marsh,1
    .xp <30,1
step
    #optional
	.goto Dustwallow Marsh,29.83,48.24
    >>Clique no plank of wood on the ground
    .accept 1269 >> Aceite Tenente Paval Reethe
    .zoneskip Dustwallow Marsh,1
    .xp <30,1
step
    #optional
    .goto Dustwallow Marsh,29.63,48.60
    >>Clique no |cRXP_PICK_Escudo Negro|r acima da lareira
    .accept 1251 >> Aceite O escudo negro
    .zoneskip Dustwallow Marsh,1
    .xp <30,1
step
    #completewith FlyFreewind
    .goto Dustwallow Marsh,30.65,45.34,40,0
    .goto Dustwallow Marsh,32.28,42.80,40,0
    .goto Dustwallow Marsh,33.12,40.85,40,0
    .goto Dustwallow Marsh,33.55,38.71,40,0
    .goto Dustwallow Marsh,34.73,37.66,40,0
    .goto Dustwallow Marsh,34.31,34.40,40,0
    .goto Dustwallow Marsh,33.30,31.23,40,0
    .goto Dustwallow Marsh,36.64,31.72,120,0
    .subzone 496 >> Vá para a Aldeia Muralha Verde
    >>|cRXP_WARN_Cuidado! Há inimigos de nível 36–38 na área. Siga a seta do guia para sua segurança|r
step
    #optional
    .goto Dustwallow Marsh,36.41,31.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Krog|r
    .turnin 1268 >> Entregue Pegadas em forma de casco
    .target Krog
    .isOnQuest 1268
step
    #optional
    .goto Dustwallow Marsh,36.41,31.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Krog|r
    .turnin 1269 >> Entregue Tenente Paval Reethe
    .target Krog
    .isOnQuest 1269
step
    #optional
    .goto Dustwallow Marsh,36.41,31.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Krog|r
    .turnin 1251 >> Entregue O escudo negro
    .accept 1321 >> Aceite O escudo negro
    .target Krog
    .isOnQuest 1251
step
    #optional
    .goto Dustwallow Marsh,36.41,31.88
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Krog|r
    .accept 1321 >> Aceite O escudo negro
    .target Krog
    .isQuestTurnedIn 1251
step
    #optional
    .goto Dustwallow Marsh,36.50,30.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Do'gol|r
    .turnin 1321 >> Entregue O escudo negro
    .target Do'gol
    .isQuestTurnedIn 1251
step << Warrior/Shaman
    .goto Dustwallow Marsh,36.17,31.79
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Zulrg|r
    .vendor >>|cRXP_BUY_Compre um|r |T135158:0|t[Trocho] |cRXP_BUY_dele se estiver disponível|r
    --.collect 12251,1,873,1 --Collect Big Stick (1)
    .money <4.3117
    .target Zulrg
    .itemStat 16,QUALITY,<7
    .itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<25.6
step
    .goto Dustwallow Marsh,36.49,30.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Balai Lok'Wein|r
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura] |cRXP_BUY_e|r |T134937:0|t[Pergaminhos] |cRXP_BUY_dela se estiverem disponíveis|r
    .target Balai Lok'Wein
step
    .goto Dustwallow Marsh,36.49,30.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Balai Lok'Wein|r
    >>|cRXP_BUY_Compre os|r |T133735:0|t[Manuais de Primeiros Socorros] |cRXP_BUY_dela|r
    .collect 16112,1,873,1 >> Manual: Bandagem Grossa de Seda (1)
    .collect 16113,1,873,1 >> Manual: Bandagem de Magitrama (1)
    .collect 16084,1,873,1 >> Manual: Socorrista Perito – Enfaixado (1)
    .target Balai Lok'Wein
    .skill firstaid,<1,1
step
    #label FlyFreewind
    #completewith FreewindHome
    .goto Dustwallow Marsh,35.57,31.87
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Shardi|r
    .fp Brackenwall >> Aprenda a rota de voo de Aldeia Muralha Verde
    .fly Freewind Post >>Voe para a Aldeia Vento Livre
    .target Shardi
    .zoneskip Thousand Needles
step
    .goto Thousand Needles,44.90,48.90
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Elu|r
    .turnin 4767 >> Entregue Mantícora
    .target Elu
    .isQuestComplete 4767
step << Hunter
    .goto Thousand Needles,44.89,50.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Starn|r
    .vendor >>|cRXP_BUY_Compre um|r |T135495:0|t[|cRXP_FRIENDLY_Arco Curto Denso|r] |cRXP_BUY_dele se estiver disponível|r
    .target Starn
    .money <2.7172
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<14.2
    .isQuestAvailable 4904,1151,5088,5147
    .subzoneskip 484,1
step
    .goto Thousand Needles,45.15,50.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Montarr|r
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura] |cRXP_BUY_e|r |T134937:0|t[Pergaminhos] |cRXP_BUY_dele se estiverem disponíveis|r << !Warrior
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura]|cRXP_BUY_, |r|T134937:0|t[Pergaminhos] |cRXP_BUY_e|r |T134413:0|t[Raiz-da-vida] |cRXP_BUY_dele se estiverem disponíveis|r << Warrior
    .target Montarr
    .isQuestAvailable 4904,1151,5088,5147
    .subzoneskip 484,1
step
    #label FreewindHome
    .goto Thousand Needles,46.07,51.50
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Estalajadeiro Abeqwa|r
    .home >> Vincule sua Pedra de Regresso à Aldeia Vento Livre
    .target Innkeeper Abeqwa
    .bindlocation 484
    .subzoneskip 484,1
step
    .goto Thousand Needles,46.1,50.5
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .turnin 9434 >> Entregue Testando a Poção
    .target Magistrix Elosai
step
    #softcore
    .goto Thousand Needles,53.95,41.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dorn Espreitaprados|r
    .turnin 1150 >> Entregue Teste de resistência
    .accept 1151 >> Aceite Teste de força
    .target Dorn Plainstalker
    .isQuestComplete 1150
step
    #hardcore
    .goto Thousand Needles,53.95,41.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dorn Espreitaprados|r
    .turnin 1150 >> Entregue Teste de resistência
    .accept 1151 >> Aceite Teste de força
    .target Dorn Plainstalker
    .isQuestComplete 1150
    .group
step
    #optional
    .goto Thousand Needles,53.95,41.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dorn Espreitaprados|r
    .accept 1151 >> Aceite Teste de força
    .target Dorn Plainstalker
    .isQuestTurnedIn 1150
    .maxlevel 31
step
    #completewith DarkcloudPin
    .goto Thousand Needles,36.10,55.02,0
    .goto Thousand Needles,30.35,51.58,0
    .goto Thousand Needles,24.34,44.72,0
    .goto Thousand Needles,20.88,39.84,0
    .goto Thousand Needles,17.33,36.72,0
    .goto Thousand Needles,13.27,26.74,0
    .goto Thousand Needles,9.98,21.71,0
    .goto Thousand Needles,36.10,55.02,100,0
    .goto Thousand Needles,30.35,51.58,40,0
    .goto Thousand Needles,24.34,44.72,60,0
    .goto Thousand Needles,20.88,39.84,60,0
    .goto Thousand Needles,17.33,36.72,60,0
    >>Encontre e mate |cRXP_ENEMY_Petra'lim, o Batedor|r. Pegue dele os |cRXP_LOOT_Fragmentos|r
    >>|cRXP_WARN_Ele patrulha boa parte do norte e oeste da zona|r
    >>|cRXP_WARN_Pule esta etapa por enquanto se não conseguir encontrá-lo|r
    .complete 1151,1 -- Fragments of Rok'Alim (1)
    .unitscan Rok'Alim the Pounder
	.isOnQuest 1151
    .maxlevel 31
step
    #label DarkcloudPin
    .goto Thousand Needles,31.47,36.71,30 >> Vá ao Pináculo da Nuvem Negra
    .isOnQuest 5064,5147,4904
    .maxlevel 31
step
    #completewith next
    .goto Thousand Needles,33.08,35.33,20,0
    .goto Thousand Needles,32.78,32.24,20,0
    .goto Thousand Needles,32.03,31.36,20,0
    .goto Thousand Needles,32.37,28.64,20,0
    .goto Thousand Needles,32.60,27.51,20,0
    .goto Thousand Needles,34.87,31.76,20,0
    .goto Thousand Needles,34.15,35.77,20,0
    .goto Thousand Needles,33.32,36.24,20 >> Suba o Pináculo da Nuvem Negra
    .maxlevel 31
step
    .goto Thousand Needles,31.79,32.58
    >>Abra o |cRXP_PICK_Baú de Documentos|r no topo do platô. Pegue nele o |cRXP_LOOT_Bilhete Secreto Nº 1|r
    .complete 5064,1 --Secret Note #1 (1)
    .maxlevel 31
step
    .goto Thousand Needles,33.80,39.90
    >>Abra o |cRXP_PICK_Baú de Documentos|r dentro da tenda grande. Pegue nele o |cRXP_LOOT_Bilhete Secreto Nº 2|r
    .complete 5064,2 --Secret Note #2 (1)
    .maxlevel 31
step
    .goto Thousand Needles,39.20,41.60
    >>Abra o |cRXP_PICK_Baú de Documentos|r dentro da tenda no platô a leste. Pegue nele o |cRXP_LOOT_Bilhete Secreto Nº 3|r
    .complete 5064,3 --Secret Note #3 (1)
    .maxlevel 31
step
    #completewith next
    .goto Thousand Needles,35.68,39.25,20,0
    .goto Thousand Needles,34.32,35.74,20,0
    .goto Thousand Needles,35.56,30.94,20,0
    .goto Thousand Needles,36.97,31.97,20 >> Vá em direção à the |cRXP_PICK_Fogueira|ron the northern/eastern plateau
.maxlevel 31
step
    >>Clear the |cRXP_ENEMY_Grimtotems|re then light the |cRXP_PICK_Fogueira|r
	>>Mate |cRXP_ENEMY_Arikara|r. Saqueie-a para obter o |cRXP_LOOT_Skin|r
    .goto Thousand Needles,38.00,35.30
    .complete 5088,2 --Incendia Powder (1)
    .complete 5088,1 --Arikara Serpent Skin (2)
    .mob Arikara
    .maxlevel 31
step
    .goto Thousand Needles,38.00,26.80
    >>Mate |cRXP_ENEMY_Arnak Temível Totem|r. Pegue dele o |cRXP_LOOT_Casco|r
    .complete 5147,1 --Arnak's Hoof (1)
    .mob Arnak Grimtotem
    .maxlevel 31
step
    .goto Thousand Needles,38.00,26.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Lakota Cantéolo|r
    >>|cRXP_WARN_Isso iniciará uma escolta|r
    .accept 4904,1 >> Aceite Liberdade, liberdade
    .target Lakota Windsong
    .maxlevel 31
step
    #label LakoteEscort
    .goto Thousand Needles,38.96,29.46,20,0
    .goto Thousand Needles,37.56,31.43,20,0
    .goto Thousand Needles,36.89,31.73,20,0
    .goto Thousand Needles,35.64,31.01,20,0
    .goto Thousand Needles,34.53,30.78,20,0
    .goto Thousand Needles,33.19,28.54,20,0
    .goto Thousand Needles,32.53,27.44,20,0
    .goto Thousand Needles,32.28,28.67,20,0
    .goto Thousand Needles,32.04,31.37,20,0
    .goto Thousand Needles,32.86,32.62,20,0
    .goto Thousand Needles,33.05,35.42,20,0
    .goto Thousand Needles,31.06,36.89
	>>Escolte |cRXP_FRIENDLY_Lakota|r até um local seguro
    >>|cRXP_WARN_Dois|r |cRXP_ENEMY_Temível Totem|r |cRXP_WARN_aparecerão sempre que ela chegar a uma nova plataforma. Tente ir à frente dela para limpar as plataformas se os inimigos reaparecerem atrás de vocês|r
	>>|cRXP_WARN_Cuidado, esta missão é DIFÍCIL. Não hesite em recuar para fugir, mesmo que a escolta falhe|r
    .complete 4904,1 --Escort Lakota Windsong from the Darkcloud Pinnacle. (1)
    .target Lakota Windsong
    .maxlevel 31
step
    .goto Thousand Needles,21.54,32.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Motega Barba de Fogo|r
    .turnin 5088 >> Entregue Arikara
    .target Motega Firemane
    .isQuestComplete 5088
step
    .goto Thousand Needles,21.25,32.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kanati Nuvem Cinzenta|r
    >>|cRXP_WARN_Cuidado! Entregar esta missão invocará três|cRXP_ENEMY_ Assassinos Galath|r |cRXP_WARN_dos quais você deve proteger|cRXP_FRIENDLY_ |rKanati|r
    .turnin 4881 >> Entregue Plano de assassinato
    .accept 4966 >> Aceite Proteja Kanati Nuvem Cinzenta
    .target Kanati Greycloud
    .isOnQuest 4881
step
    .goto Thousand Needles,21.25,32.05
    >>Mate os |cRXP_ENEMY_Galak Assassins|r para proteger |cRXP_FRIENDLY_Kanati|r
    .complete 4966,1 --Protect Kanati Greycloud
    .mob Galak Assassin
    .isOnQuest 4966
step
    .goto Thousand Needles,21.25,32.05
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kanati Nuvem Cinzenta|r
    .turnin 4966 >> Entregue Proteja Kanati Nuvem Cinzenta
    .isQuestComplete 4966
step
    #loop
    .goto Thousand Needles,36.10,55.02,0
    .goto Thousand Needles,30.35,51.58,0
    .goto Thousand Needles,24.34,44.72,0
    .goto Thousand Needles,20.88,39.84,0
    .goto Thousand Needles,17.33,36.72,0
    .goto Thousand Needles,13.27,26.74,0
    .goto Thousand Needles,9.98,21.71,0
    .goto Thousand Needles,13.27,26.74,60,0
    .goto Thousand Needles,9.98,21.71,60,0
    .goto Thousand Needles,24.34,44.72,60,0
    .goto Thousand Needles,36.10,55.02,100,0
    .goto Thousand Needles,30.35,51.58,40,0
    .goto Thousand Needles,24.34,44.72,60,0
    .goto Thousand Needles,20.88,39.84,60,0
    .goto Thousand Needles,17.33,36.72,60,0
    >>Encontre e mate |cRXP_ENEMY_Petra'lim, o Batedor|r. Pegue dele os |cRXP_LOOT_Fragmentos|r
    >>|cRXP_WARN_Ele patrulha boa parte do norte e oeste da zona|r
    >>|cRXP_WARN_Pule esta missão se não o encontrar|r
    .complete 1151,1 -- Fragments of Rok'Alim (1)
    .unitscan Rok'Alim the Pounder
	.isOnQuest 1151
step
    #completewith next
    .goto Thousand Needles,12.51,13.83,80,0
    .goto Thousand Needles,11.21,22.09,80,0
    >>Mate Saqueie them for an |cRXP_LOOT_Ore Sample|r
    >>|cRXP_WARN_Pule esta etapa por enquanto se não cair|r
    .complete 1153,1 --Unrefined Ore Sample (1)
    .unitscan Gravelsnout Digger;Gravelsnout Surveyor;Gibblesnik
    .zoneskip Feralas
step
    #completewith FeralasFP
    .subzone 1099 >>Viaje até Camp Mojache in Feralas
    >>|cRXP_WARN_Cuidado! Siga pela estrada para evitar inimigos de nível alto|r
step
    .goto Feralas,76.06,43.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bronk|r
    .vendor >> |cRXP_BUY_Compre|r |T134833:0|t[Poções Superiores de Cura] |cRXP_BUY_dele se estiverem disponíveis|r
    .target Bronk
    .isQuestAvailable 1151
step
    #label FeralasFP
    .goto Feralas,75.45,44.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Shyn|r
    .fp Camp Mojache >> Aprenda a rota de voo da Aldeia Mojache
    .fly freewind Post >> Voe para a Aldeia Vento Livre
    .target Shyn
    .subzoneskip 484
step
    .goto Thousand Needles,45.70,50.66
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .turnin 5064 >> Entregue Espiando os Temível Totem
    .turnin 5147 >> Entregue Procura-se: Arnak Temível Totem
    .target Cliffwatcher Longhorn
    .isQuestComplete 5064
    .isQuestComplete 5147
step
    #optional
    .goto Thousand Needles,45.70,50.66
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .turnin 5064 >> Entregue Espiando os Temível Totem
    .target Cliffwatcher Longhorn
    .isQuestComplete 5064
step
    #optional
    .goto Thousand Needles,45.70,50.66
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .turnin 5147 >> Entregue Procura-se: Arnak Temível Totem
    .target Cliffwatcher Longhorn
    .isQuestComplete 5147
step
    .goto Thousand Needles,46.00,51.50
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thalia Couro Âmbar|r
    .turnin 4904 >> Entregue Liberdade, liberdade
    .target Thalia Amberhide
    .isQuestComplete 4904
step
    .goto Thousand Needles,45.15,50.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Montarr|r
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura] |cRXP_BUY_e|r |T134937:0|t[Pergaminhos] |cRXP_BUY_dele se estiverem disponíveis|r << !Warrior
    .vendor >> |cRXP_BUY_Compre|r |T134831:0|t[Poções de Cura]|cRXP_BUY_, |r|T134937:0|t[Pergaminhos] |cRXP_BUY_e|r |T134413:0|t[Raiz-da-vida] |cRXP_BUY_dele se estiverem disponíveis|r << Warrior
    .target Montarr
    .subzoneskip 484,1
step << Hunter
    .goto Thousand Needles,44.89,50.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Starn|r
    .vendor >>|cRXP_BUY_Compre um|r |T135495:0|t[|cRXP_FRIENDLY_Arco Curto Denso|r] |cRXP_BUY_dele se estiver disponível e encha sua aljava de flechas|r
    .collect 3030,1800,1151,1 --Razor Arrow (1800)
    .target Starn
    .money <2.7172
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<14.2
    .subzoneskip 484,1
step << Hunter
    .goto Thousand Needles,44.89,50.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Starn|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Navalhas] |cRXP_BUY_dela|r
    .collect 3030,1800,1151,1 --Razor Arrow (1800)
    .target Starn
    .subzoneskip 484,1
step
    #label TestofStrengthTI
    .goto Thousand Needles,53.95,41.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dorn Espreitaprados|r
    .turnin 1151 >> Entregue Teste de força
    .target Dorn Plainstalker
    .isQuestComplete 1151
step
    #loop
    .line Thousand Needles,51.89,43.02,53.41,46.19,54.05,44.96
    .line Thousand Needles,53.47,46.65,52.61,48.28,53.64,48.50,52.61,48.28,51.48,48.06
    .line Thousand Needles,62.21,47.76,63.05,48.92,62.63,48.38,62.96,47.64,64.01,47.52,63.92,46.63,63.10,45.53
    .line Thousand Needles,65.83,51.44,65.87,51.01,65.44,50.11,64.91,50.30,65.44,50.11,66.11,49.91,66.32,49.13
    .line Thousand Needles,59.79,58.16,59.53,58.57,58.87,58.69,57.66,57.70,58.87,58.69,58.93,57.68,58.94,56.55,58.97,54.98,59.32,53.69,59.79,58.16
    .goto Thousand Needles,51.89,43.02,40,0
    .goto Thousand Needles,53.41,46.19,40,0
    .goto Thousand Needles,54.05,44.96,40,0
    .goto Thousand Needles,53.47,46.65,40,0
    .goto Thousand Needles,52.61,48.28,40,0
    .goto Thousand Needles,53.64,48.50,40,0
    .goto Thousand Needles,51.48,48.06,40,0
    .goto Thousand Needles,59.69,47.76,40,0
    .goto Thousand Needles,62.21,47.76,40,0
    .goto Thousand Needles,62.63,48.38,40,0
    .goto Thousand Needles,64.01,47.52,40,0
    .goto Thousand Needles,63.92,46.63,40,0
    .goto Thousand Needles,63.10,45.53,40,0
    .goto Thousand Needles,65.83,51.44,40,0
    .goto Thousand Needles,65.44,50.11,40,0
    .goto Thousand Needles,64.91,50.30,40,0
    .goto Thousand Needles,66.11,49.91,40,0
    .goto Thousand Needles,66.32,49.13,40,0
    .goto Thousand Needles,59.79,58.16,40,0
    .goto Thousand Needles,58.87,58.69,40,0
    .goto Thousand Needles,57.66,57.70,40,0
    .goto Thousand Needles,58.93,57.68,40,0
    .goto Thousand Needles,58.94,56.55,40,0
    .goto Thousand Needles,58.97,54.98,40,0
    .goto Thousand Needles,59.32,53.69,40,0
    .goto Thousand Needles,59.79,58.16,40,0
    .goto Thousand Needles,59.79,58.16,0
    >>Mate |cRXP_ENEMY_Topógrafos Britanapa|r, |cRXP_ENEMY_Escavadores Britanapa|r e |cRXP_ENEMY_Quiproquó|r (se estiver por lá). Pegue deles uma |cRXP_LOOT_Amostra de Minério|r
    .complete 1153,1 --Unrefined Ore Sample (1)
    .unitscan Gravelsnout Digger;Gravelsnout Surveyor;Gibblesnik
step
    #optional
    .abandon 1151 >>Abandone Teste de força
step
    #optional
    .abandon 5147 >>Abandone Procura-se: Arnak Temível Totem
step
    #optional
    .abandon 5064 >>Abandone Espiando os Temível Totem
step
    #optional
    .abandon 5088 >>Abandone Arikara
step
    #optional
    .abandon 1152 >>Abandone Teste de Saber
step
    #optional
    .goto Thousand Needles,43.12,36.86
    .xp 30 >> Mate inimigos até o nível 30
step
    #completewith next
    .goto Thousand Needles,70.58,62.69,200 >> Vá para a Chapada Cintilante
    .subzoneskip 439
step
    .goto Thousand Needles,77.79,77.26
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kravel Barbakarvão|r
    .accept 1111 >> Aceite Mestre Portuário Caruncho
	.accept 5762 >> Aceite Rosarães Guima
	.target Kravel Koalbeard
step
    #completewith FWHS
    .goto Thousand Needles,75.44,97.37,40,0
    .goto Tanaris,51.60,25.44,100 >> Vá a Geringontzan
    .zoneskip Tanaris
step
    .goto Tanaris,51.60,25.40
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bulkrek Iracarpos|r
	.fp Gadgetzan >> Aprenda a rota de voo de Geringontzan
    .fly Camp Taurajo >> Voe para o Acampamento Taurajo
    .target Bulkrek Ragefist
    .cooldown item,6948,<0
    .zoneskip The Barrens
step
    .goto Tanaris,51.60,25.40
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bulkrek Iracarpos|r
	.fp Gadgetzan >> Aprenda a rota de voo de Geringontzan
    .target Bulkrek Ragefist
    .cooldown item,6948,>0,1
step
    #label FWHS
    .hs >> Use a Pedra de Regresso para voltar à Aldeia Vento Livre
    .goto Thousand Needles,46.06,51.41,30 >>Chegue no Posto Vento Livre
    .use 6948
    .cooldown item,6948,>0,1
    .subzoneskip 484
    .bindlocation 484,1
step
    #completewith OreSampleTI
    .goto Thousand Needles,45.15,49.11
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nyse|r
    .fly Camp Taurajo >> Voe para o Acampamento Taurajo
    .target Nyse
    .zoneskip Thousand Needles,1
step
    #label OreSampleTI
    .goto The Barrens,45.10,57.70
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Trapista Forjaço|r
    .turnin 1153 >> Entregue Uma nova amostra de minério
    .target Tatternack Steelforge
step << Tauren
    #optional
    #completewith next
    .subzone 222 >> Vá à Aldeia Casco Sangrento
    .xp <30,1
    .money <38
    .skill riding,75,1
step << Tauren
    #optional
    #label KodoRiding
    .goto Mulgore,47.64,58.47
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xar'Ti|r e |cRXP_FRIENDLY_Zjolnir|r
    .train 132245 >>Aprenda |T136103:0|t[Cavalgar Kodo]
    .vendor >>|cRXP_BUY_Compre um|r |T132253:0|t[|cFF0070FFKodo|r]
    .xp <30,1
    .money <38
    .skill riding,75,1
    .target Kar Stormsinger
    .target Harb Clawhoof
step << Tauren
    #optional
    #completewith FlyCR
    .subzone 378 >>Vá ao Acampamento Taurajo
    .skill riding,<75,1
step
    #label FlyCR
    #completewith SwarmGrows
    .goto The Barrens,44.45,59.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Omusa Chifre Troante|r
    .fly Crossroads>> Voe para A Encruzilhada
    .target Omusa Thunderhorn
step
    .goto The Barrens,51.50,30.87
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thork|r
    .turnin 906 >> Entregue Traição fatal
    .target Thork
    .isOnQuest 906
step
    #label SwarmGrows
    .goto The Barrens,51.10,29.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Korran|r
    .accept 1145 >> Aceite O enxame se adensa
    .target Korran
step << !Warrior
    #completewith WharfDizzy
    .goto The Barrens,51.50,30.34
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Devrak|r
    .fly Ratchet >> Voe para Vila Catraca
	.target Devrak
    .subzoneskip 392
step << Warrior
    #completewith WharfDizzy
    .goto The Barrens,51.50,30.34
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Devrak|r
    .fly Ratchet >> Voe para Vila Catraca
	.target Devrak
    .subzoneskip 392
    .isOnQuest 1718
step << Warrior
    #completewith IslanderPickUp
    .goto The Barrens,51.50,30.34
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Devrak|r
    .fly Orgrimmar >> Voe para Orgrimmar
	.target Devrak
    .zoneskip Orgrimmar
    .isNotOnQuest 1718
step << Warrior
    #completewith next
    .goto Orgrimmar,75.00,34.10
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Belgrom Pedramalho|r
    .turnin 1145 >> Entregue O enxame se adensa
    .accept 1146 >> Aceite O enxame se adensa
    .target Belgrom Rockmaul
step << Warrior
    #label IslanderPickUp
    .goto Orgrimmar,80.37,32.38
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Sorek|r
	.accept 1718 >> Aceite O ilhéu
    .target Sorek
step
    #sticky
    #completewith EnterGNOMER
    .zone 721,2 >> Agora procure um grupo para Gnomeregan
    .dungeon GNOMER
step << Warrior
    #completewith WharfDizzy
    .goto Orgrimmar,45.12,63.89
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Doraso|r
    .fly Ratchet >> Voe para Vila Catraca
    .target Doras
    .zoneskip Orgrimmar,1
step
    #label WharfDizzy
    .goto The Barrens,63.35,38.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mestre Portuário Caruncho|r
    .turnin 1111 >> Entregue Mestre Portuário Caruncho
    .accept 1112 >> Aceite Peças para Kravel
    .target Wharfmaster Dizzywig
step << Shaman
    .goto The Barrens,65.83,43.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Islen Vidente da Água|r
    .turnin 220 >>Entregue Clamor da água
    .accept 63 >>Aceite Clamor da água
    .target Islen Waterseer
step << Shaman
    .goto The Barrens,65.83,43.78
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Islen Vidente da Água|r
    >>|cRXP_WARN_Certifique-se de pegar|r |T134754:0|t[|cRXP_LOOT_Sapta da Água|r
    .turnin 972 >>Entregue Sapta da Água
	.collect 6637,1 --Water Sapta (1)
    .target Islen Waterseer
    .itemcount 6637,<1
step
    #optional << !Warrior !Shaman
    .goto The Barrens,65.84,43.86
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mahren Vidente do Céu|r
    .turnin 874 >>Entregue Mahren Vidente do Céu
    .accept 873 >>Aceite Isha Awak
    .target Mahren Skyseer
    .isOnQuest 874
step
    #optional
    .goto The Barrens,65.84,43.86
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mahren Vidente do Céu|r
    .accept 873 >>Aceite Isha Awak
    .target Mahren Skyseer
    .isQuestTurnedIn 874
step
    #optional << !Warrior !Shaman
    #loop
    .goto The Barrens,65.67,46.63,0
    .goto The Barrens,64.74,50.35,0
    .goto The Barrens,63.60,53.54,0
    .goto The Barrens,65.77,45.28,50,0
    .goto The Barrens,65.67,46.63,50,0
    .goto The Barrens,64.74,50.35,50,0
    .goto The Barrens,63.60,53.54,50,0
    >>Mate |cRXP_ENEMY_Isha Awak|r. Pegue o |cRXP_LOOT_Coração de Isha Awak|r
    >>|cRXP_WARN_Ele pode aparecer em quatro locais ao longo da costa|r
    .complete 873,1 --Heart of Isha Awak
    .unitscan Isha Awak
    .isOnQuest 873
step << Warrior
    #completewith next
    .goto The Barrens,65.09,47.81,90,0
    .goto The Barrens,68.61,49.16,100 >> Vá à Ilha da Peleja
step << Warrior
    .goto The Barrens,68.62,49.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Klannoc Macleod|r
    .turnin 1718 >>Entregue O ilhéu
    .accept 1719 >>Aceite A contenda
    .target Klannoc Macleod
step << Warrior
	>>Pise na grade atrás de você. Mate rapidamente os |cRXP_ENEMY_Desafiantes da Contenda|r que vêm um por vez
    >>Mate |cRXP_ENEMY_Grande Gui|r assim que aparecer
    .goto The Barrens,68.59,48.76
    .complete 1719,1 --Step on the grate to begin the Affray (1)
    .complete 1719,2 --Big Will (1)
    .mob Big Will
step << Warrior
    .goto The Barrens,68.62,49.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Klannoc Macleod|r
    >>|cRXP_WARN_Isso ensinará a você a Postura de Berserker|r
    .turnin 1719 >>Entregue A contenda
    .accept 1791 >>Aceite O vigia dos ventos
    .target Klannoc Macleod
step
    #optional << !Warrior !Shaman
    .goto The Barrens,65.84,43.86
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mahren Vidente do Céu|r
    .turnin 873 >> Entregue Isha Awak
    .target Mahren Skyseer
    .isQuestComplete 873
step << !Mage
    #optional << !Warrior !Shaman
    .goto The Barrens,62.81,37.91,200 >>Volte à Vila Catraca
    .subzoneskip 392
step
    #completewith next
    .goto The Barrens,63.74,38.66
    .zone Stranglethorn Vale >> Pegue o barco para a Selva do Espinhaço
    .zoneskip Stranglethorn Vale
    .dungeon GNOMER
step
    .goto Stranglethorn Vale,27.60,77.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Scooty|r
    .turnin 2842 >>Entregue Engenheiro-chefe Scooty
    .accept 2843 >>Aceite E lá vamos nós!
    .target Scooty
    .timer 9 >> Transponder Goblínico
    .dungeon GNOMER
step
    .goto Stranglethorn Vale,27.60,77.48
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Scooty|r
    .turnin 2843 >>Entregue E lá vamos nós!
    .target Scooty
    .dungeon GNOMER
step
    .goto Stranglethorn Vale,27.63,77.55
    .goto Eastern Kingdoms,42.75,59.93,30 >> Pise no Transponder de Gnomeregan
    .dungeon GNOMER
step
    #label EnterGNOMER
    .goto Eastern Kingdoms,42.64,59.80,20,0
    .goto Eastern Kingdoms,42.58,59.82,20,0
    .goto Eastern Kingdoms,42.56,59.87,20,0
    .goto Eastern Kingdoms,42.51,60.15,20,0
    .goto Eastern Kingdoms,42.34,60.18
    .zone 721,2 >> Entre em Gnomeregan
    .dungeon GNOMER
step
    >>Mate |cRXP_ENEMY_Mecangenheiro Termaplugue|r. Pegue sua |cRXP_LOOT_Combinação do Cofre|r
    >>Pegue os itens do |cRXP_PICK_Cofre do Termaplugue|r no lado norte da sala para obter os |cRXP_LOOT_Projeto de Mecatraje|r
    .complete 2841,2 --Thermaplugg's Safe Combination (1)
    .complete 2841,1 --Rig Blueprints (1)
    .mob Mekgineer Thermaplugg
    .dungeon GNOMER
step << !Mage
	.hs >> Use a Pedra de Regresso para voltar à Aldeia Vento Livre
    .use 6948
    .subzoneskip 484
    .bindlocation 484,1
    .dungeon GNOMER
step << !Mage
    .goto Thousand Needles,45.14,49.11
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nyse|r
    .fly Orgrimmar >> Voe para Orgrimmar
    .target Nyse
    .zoneskip Thousand Needles,1
    .dungeon GNOMER
step << !Mage
    .goto The Barrens,63.09,37.16
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bragok|r
    .fly Orgrimmar >> Voe para Orgrimmar
    .target Bragok
    .zoneskip The Barrens,1
step << Mage
    .cast 3567 >>|cRXP_WARN_Lance|r |T135759:0|t[Teleporte: Orgrimmar]
    .zoneskip Orgrimmar
step << Mage
    .goto Orgrimmar,38.36,85.54
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t Fale com|r |cRXP_FRIENDLY_Pephredo|r
    .train 8412 >> Treine suas magias de classe
    .target Pephredo
    .xp <30,1
    .xp >32,1
step << Mage
    #optional
    .goto Orgrimmar,38.36,85.54
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t Fale com|r |cRXP_FRIENDLY_Pephredo|r
    .train 8422 >> Treine suas magias de classe
    .target Pephredo
    .xp <32,1
step << Mage
    .goto Orgrimmar,45.43,56.58
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Conversar com|r |cRXP_FRIENDLY_Horthus|r|cRXP_BUY_. Compre dois ou mais|r |T134419:0|t[Runa de Teleporte] |cRXP_BUY_dele|r
    .collect 17031,2 --Rune of Teleportation (2)
    .target Horthus
step << Rogue
    .goto Orgrimmar,43.90,54.65
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormok|r
    .train 1760 >> Treine suas magias de classe
    .target Ormok
    .xp <30,1
    .xp >32,1
step << Rogue
    #optional
    .goto Orgrimmar,43.90,54.65
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormok|r
    .train 8623 >> Treine suas magias de classe
    .target Ormok
    .xp <32,1
step << Rogue
    .goto Orgrimmar,42.10,49.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Rekkul|r
	.vendor >>|cRXP_BUY_Abasteça-se de|r |T134387:0|t[Pó de Clarão] |cRXP_BUY_e|r |T132273:0|t[Venenos]
    .target Rekkul
    .zoneskip Orgrimmar,1
step << Shaman
    .goto 1454/1,-4212.89,1920.76
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Searn Guardafogo|r
    .accept 1531 >> Aceite Clamor do ar
    .target Searn Firewarder
step << Shaman
    .goto 1454/1,-4225.09,1933.29
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kardris|r
    .train 8232 >> Treine suas magias de classe
    .target Kardris Dreamseeker
    .xp <30,1
    .xp >32,1
step << Shaman
    #optional
    .goto 1454/1,-4225.09,1933.29
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kardris|r
    .train 945 >> Treine suas magias de classe
    .target Kardris Dreamseeker
    .xp <32,1
step << Warlock
    .goto Orgrimmar,48.62,46.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mirket|r
    .train 5784 >> Aprenda |T136103:0|t[Evocar Corcel Vil]
    .target Mirket
    .xp <30,1
    .xp >32,1
step << Warlock
    #optional
    .goto Orgrimmar,48.62,46.95
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mirket|r
    .train 6213 >> Treine suas magias de classe
    .target Mirket
    .xp <32,1
step << Warlock
    .goto Orgrimmar,47.52,46.73
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kurgul|r
	.vendor >>Compre as melhorias para seu ajudante que puder pagar
	.target Kurgul
    .zoneskip Orgrimmar,1
step << Priest/Warlock
    #ah
    .goto Orgrimmar,44.16,48.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Katis|r|cRXP_BUY_. Compre uma|r |T135466:0|t[Varinha Pestilenta] |cRXP_BUY_dela|r
    .collect 5347,1 --Collect Pestilent Wand (1)
    .money <1.5713
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<26.9
    .target Katis
    .zoneskip Orgrimmar,1
step << Priest/Warlock
    #ssf
    .goto Orgrimmar,44.16,48.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Katis|r|cRXP_BUY_. Compre uma|r |T135466:0|t[Varinha Pestilenta] |cRXP_BUY_dela|r
    >>|cRXP_WARN_Você também pode procurar algo melhor na Casa de Leilões|r
    .collect 5347,1 --Collect Pestilent Wand (1)
    .money <1.5713
    .itemStat 18,QUALITY,<7
    .itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<26.9
    .target Katis
    .zoneskip Orgrimmar,1
step
    .goto Orgrimmar,75.00,34.10
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Belgrom Pedramalho|r
    .turnin 1145 >> Entregue O enxame se adensa
    .accept 1146 >> Aceite O enxame se adensa
    .target Belgrom Rockmaul
step << Warrior
    .goto Orgrimmar,79.91,31.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Grezz|r
    .train 7369 >> Treine suas magias de classe
    .target Grezz Ragefist
    .xp <30,1
    .xp >32,1
step << Warrior
    #optional
    .goto Orgrimmar,79.91,31.36
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Grezz|r
    .train 20658 >> Treine suas magias de classe
    .target Grezz Ragefist
    .xp <32,1
step << Hunter
    .goto Orgrimmar,66.05,18.52
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormak|r
    .train 5384 >> Treine suas magias de classe
    .target Ormak Grimshot
    .xp <30,1
    .xp >32,1
step << Hunter
    #optional
    .goto Orgrimmar,66.05,18.52
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ormak|r
    .train 14263 >> Treine suas magias de classe
    .target Ormak Grimshot
    .xp <32,1
step << Hunter
    .goto Orgrimmar,66.34,14.83
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xao'tsu|r
    .train 24559 >> Treine as magias do seu mascote
    .target Xao'tsu
    .xp <30,1
step << Hunter
    .goto Orgrimmar,78.11,38.46
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|t|cRXP_BUY_Fale com|r |cRXP_FRIENDLY_Jin'sora|r
    >>|cRXP_BUY_Compre|r |T132382:0|t[Flechas Navalhas] |cRXP_BUY_dela|r
    .collect 3030,1800,549,1 << Hunter --Razor Arrow (1800)
    .target Jin'sora
step << Hunter
    .goto Orgrimmar,81.52,19.60
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Hanashi|r
    .train 197 >>Treine Machados de Duas Mãos
    .target Hanashi
step << Priest
    .goto Orgrimmar,35.59,87.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Ur'kyo|r
    .train 602 >> Treine suas magias de classe
    .target Ur'kyo
    .xp <30,1
    .xp >32,1
step << Priest
    #optional
    .goto Orgrimmar,35.59,87.80
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Ur'kyo|r
    .train 6077 >> Treine suas magias de classe
    .target Ur'kyo
    .xp <32,1
step << Paladin
    .goto Orgrimmar,32.29,35.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pyreanor|r
    .train 34769 >> Aprenda |T136103:0|t[Evocar Cavalo de Guerra]
    .target Master Pyreanor
    .xp <30,1
    .xp >32,1
step << Paladin
    #optional
    .goto Orgrimmar,32.29,35.74
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pyreanor|r
    .train 19836 >> Treine suas magias de classe
    .target Master Pyreanor
    .xp <32,1
step
    .goto Orgrimmar,76.00,25.39
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nogg|r
    .turnin 2841 >>Entregue Guerra dos robôs
    .target Nogg
    .dungeon GNOMER
    .isQuestComplete 2841
step << Orc !Warlock
    #optional
    .goto Orgrimmar,69.40,13.14
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kildar|r e |cRXP_FRIENDLY_Ogunaro Correlobos|r
    .train 825 >>Aprenda |T136103:0|t[Cavalgar Lobo]
    .vendor >>|cRXP_BUY_Compre um|r |T132224:0|t[|cFF0070FFLobo|r]
    .xp <30,1
    .money <38
    .skill riding,75,1
    .target Kildar
    .target Ogunaro Wolfrunner
step << Troll
    #optional
    #completewith next
    .subzone 367 >> Vá para Aldeia Sen'jin
    .xp <30,1
    .money <38
    .skill riding,75,1
step << Troll
    #optional
    .goto Durotar,55.28,75.49
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Xar'Ti|r e |cRXP_FRIENDLY_Zjolnir|r
    .train 10861 >>Aprenda |T136103:0|t[Cavalgar Raptor]
    .vendor >>|cRXP_BUY_Compre um|r |T132253:0|t[|cFF0070FFRaptor|r]
    .xp <30,1
    .money <38
    .skill riding,75,1
    .target Xar'Ti
    .target Zjolnir

]])
