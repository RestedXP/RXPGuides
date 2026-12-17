if GetLocale() ~= "ptBR" then return end
RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group RestedXP Guias de Fim de Jogo
#subgroup Guia do Traje do Coração Feral << Druid
#subgroup Guia da Armadura do Senhor das Feras << Hunter
#subgroup Guia do Set Sorcerer's << Mage
#subgroup Guia do Conjunto da Forja da Alma << Paladin
#subgroup Guia do Set Darkmantle << Rogue
#subgroup Guia do Set The Cinco Thunders << Shaman
#subgroup Guia do Set Deathmist << Warlock
#subgroup Guia do Set Heroísmo << Warrior
#subgroup Guia do Set Virtuous << Priest
#name Parte 1: Braçadeiras
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 2: Cinturão e luvas


step
    >>Obtenha as |T132608:0|t[|cRXP_LOOT_Braçadeiras do Coração Selvagem|r]. Este é um item que Vincula-se quando equipado |cFFfa9602Stratholme|r << Druid
    >>Obtenha |T132616:0|t[|cRXP_LOOT_Braceletes do Espreitador de Feras|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r e no |cFFfa9602Pico da Rocha Negra|r << Hunter
    >>Obtenha |T133365:0|t[|cRXP_LOOT_Braceletes do Magíster|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Mage
    >>Obtenha o |T132613:0|t[|cRXP_LOOT_Braçadeiras da Forja de Luz|r]. Este é um drop com Vinculação ao Equipar em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha |T132520:0|t[|cRXP_LOOT_Braçadeiras do Devoto|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Priest
    >>Obtenha |T132606:0|t[|cRXP_LOOT_Braçadeiras da Arte Sombria|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Scolomântia|r << Rogue
    >>Obtenha o |T132601:0|t[|cRXP_LOOT_Braceletes dos Elementos|r]. Este é um drop com Vinculação ao Equipar em |cFFfa9602Stratholme|r << Shaman
    >>Obtenha |T132612:0|t[|cRXP_LOOT_Braçadeiras de Brumedo|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Warlock
    >>Obtenha |T132617:0|t[|cRXP_LOOT_Braçadeiras do Valor|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Warrior
    >>|cRXP_WARN_Alternativamente, compre-os da Casa de Leilões|r << !sod
    >>|cRXP_WARN_Alternativamente, compre-os da Casa de Leilões ou de |cRXP_FRIENDLY_Pix Xizzix|r em Booty Bay em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Tarnished Inframina Real|r] << sod
    .collect 16714,1,8905,1 << Alliance Druid --Wildheart Bracers (x1)
    .collect 16681,1,8906,1 << Alliance Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,8907,1 << Alliance Mage --Magister's Bindings (x1)
    .collect 16722,1,8908,1 << Alliance Paladin --Lightforge Bracers (x1)
    .collect 16697,1,8909,1 << Alliance Priest --Devout Bracers (x1)
    .collect 16710,1,8910,1 << Alliance Rogue --Shadowcraft Bracers (x1)
    .collect 16703,1,8911,1 << Alliance Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,8912,1 << Alliance Warrior --Bracers of Valor (x1)
    .collect 16714,1,8913,1 << Horde Druid --Wildheart Bracers (x1)
    .collect 16681,1,8914,1 << Horde Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,8915,1 << Horde Mage --Magister's Bindings (x1)
    .collect 16697,1,8916,1 << Horde Priest --Devout Bracers (x1)
    .collect 16710,1,8917,1 << Horde Rogue --Shadowcraft Bracers (x1)
    .collect 16671,1,8918,1 << Horde Shaman --Bindings of Elements (x1)
    .collect 16703,1,8919,1 << Horde Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,8920,1 << Horde Warrior --Bracers of Valor (x1)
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
    .zone Ironforge >>Vá para |cFFfa9602Ironforge|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .accept 8905 >>Aceite An Earnest Proposition - Missão - Missão << Druid
    .accept 8906 >>Aceite An Earnest Proposition - Missão - Missão << Hunter
    .accept 8907 >>Aceite An Earnest Proposition - Missão - Missão << Mage
    .accept 8908 >>Aceite An Earnest Proposition - Missão - Missão << Paladin
    .accept 8909 >>Aceite An Earnest Proposition - Missão - Missão << Priest
    .accept 8910 >>Aceite An Earnest Proposition - Missão - Missão << Rogue
    .accept 8911 >>Aceite An Earnest Proposition - Missão - Missão << Warlock
    .accept 8912 >>Aceite An Earnest Proposition - Missão - Missão << Warrior
    .target Deliana
step << Alliance
    #completewith next
    .zone Winterspring >>Voe para |cFFfa9602Hibérnia|r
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
    >>Mate |cRXP_ENEMY_Ursos Dentilhaços|r e |cRXP_ENEMY_Sabres-de-gelo|r de todos os tipos. Pegue deles |cRXP_LOOT_Amostras de Sangue de Hibérnia|r
    .complete 8905,1 << Druid --Winterspring Blood Sample (x15)
    .complete 8906,1 << Hunter --Winterspring Blood Sample (x15)
    .complete 8907,1 << Mage --Winterspring Blood Sample (x15)
    .complete 8908,1 << Paladin --Winterspring Blood Sample (x15)
    .complete 8909,1 << Priest --Winterspring Blood Sample (x15)
    .complete 8910,1 << Rogue --Winterspring Blood Sample (x15)
    .complete 8911,1 << Warlock --Winterspring Blood Sample (x15)
    .complete 8912,1 << Warrior --Winterspring Blood Sample (x15)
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
    .zone Ironforge >>Vá para |cFFfa9602Ironforge|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132608:0|t[|cRXP_LOOT_Braçadeiras do Coração Selvagem|r] |cRXP_WARN_para entregar esta missão|r << Druid
    >>|cRXP_WARN_Você precisará de 20 ouro e|r |T132616:0|t[|cRXP_LOOT_Braceletes do Espreitador de Feras|r] |cRXP_WARN_para entregar esta missão|r << Hunter
    >>|cRXP_WARN_Você precisará de 20 ouro e|r |T133365:0|t[|cRXP_LOOT_Braceletes do Magíster|r] |cRXP_WARN_para entregar esta missão|r << Mage
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132613:0|t[|cRXP_LOOT_Braçadeiras da Forja de Luz|r] |cRXP_WARN_para entregar esta missão|r << Paladin
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132520:0|t[|cRXP_LOOT_Braçadeiras do Devoto|r] |cRXP_WARN_para entregar esta missão|r << Priest
    >>|cRXP_WARN_Você precisará de 20 ouro e|r |T132606:0|t[|cRXP_LOOT_Braçadeiras da Arte Sombria|r] |cRXP_WARN_para entregar esta missão|r << Rogue
    >>|cRXP_WARN_Você precisará de 20 ouro e|r |T132612:0|t[|cRXP_LOOT_Braçadeiras de Brumedo|r] |cRXP_WARN_para entregar esta missão|r << Warlock
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132617:0|t[|cRXP_LOOT_Braçadeiras do Valor|r] |cRXP_WARN_para entregar esta missão|r << Warrior
    .collect 16714,1,8905,1 << Druid --Wildheart Bracers (x1)
    .collect 16681,1,8906,1 << Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,8907,1 << Mage --Magister's Bindings (x1)
    .collect 16722,1,8908,1 << Paladin --Lightforge Bracers (x1)
    .collect 16697,1,8909,1 << Priest --Devout Bracers (x1)
    .collect 16710,1,8910,1 << Rogue --Shadowcraft Bracers (x1)
    .collect 16703,1,8911,1 << Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,8912,1 << Warrior --Bracers of Valor (x1)
    .turnin 8905 >>Entregue An Earnest Proposition - Missão - Missão << Druid
    .turnin 8906 >>Entregue An Earnest Proposition - Missão - Missão << Hunter
    .turnin 8907 >>Entregue An Earnest Proposition - Missão - Missão << Mage
    .turnin 8908 >>Entregue An Earnest Proposition - Missão - Missão << Paladin
    .turnin 8909 >>Entregue An Earnest Proposition - Missão - Missão << Priest
    .turnin 8910 >>Entregue An Earnest Proposition - Missão - Missão << Rogue
    .turnin 8911 >>Entregue An Earnest Proposition - Missão - Missão << Warlock
    .turnin 8912 >>Entregue An Earnest Proposition - Missão - Missão << Warrior
    .accept 8922 >>Aceite A Sobrenatureza Device - Missão
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .accept 8913 >>Aceite An Earnest Proposition - Missão - Missão << Druid
    .accept 8914 >>Aceite An Earnest Proposition - Missão - Missão << Hunter
    .accept 8915 >>Aceite An Earnest Proposition - Missão - Missão << Mage
    .accept 8916 >>Aceite An Earnest Proposition - Missão - Missão << Priest
    .accept 8917 >>Aceite An Earnest Proposition - Missão - Missão << Rogue
    .accept 8918 >>Aceite An Earnest Proposition - Missão - Missão << Shaman
    .accept 8919 >>Aceite An Earnest Proposition - Missão - Missão << Warlock
    .accept 8920 >>Aceite An Earnest Proposition - Missão - Missão << Warrior
    .target Mokvar
step << Horde
    #completewith next
    .zone Silithus >>Vá a |cFFfa9602Silithus|r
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
    >>Mate |cRXP_ENEMY_aranhas|r e |cRXP_ENEMY_escorpiões|r de todos os tipos. Pegue deles |cRXP_LOOT_Amostras de Peçonha de Silithus|r
    .complete 8913,1 << Druid --Silithus Venom Sample (x15)
    .complete 8914,1 << Hunter --Silithus Venom Sample (x15)
    .complete 8915,1 << Mage --Silithus Venom Sample (x15)
    .complete 8916,1 << Priest --Silithus Venom Sample (x15)
    .complete 8917,1 << Rogue --Silithus Venom Sample (x15)
    .complete 8918,1 << Shaman --Silithus Venom Sample (x15)
    .complete 8919,1 << Warlock --Silithus Venom Sample (x15)
    .complete 8920,1 << Warrior --Silithus Venom Sample (x15)
    .mob Sand Skitterer
    .mob Stonelash Pincer
    .mob Stonelash Scorpid
    .mob Stonelash Flayer
    .mob Rock Stalker
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132608:0|t[|cRXP_LOOT_Braçadeiras do Coração Selvagem|r] |cRXP_WARN_para entregar esta missão|r << Druid
    >>|cRXP_WARN_Você precisará de 20 ouro e|r |T132616:0|t[|cRXP_LOOT_Braceletes do Espreitador de Feras|r] |cRXP_WARN_para entregar esta missão|r << Hunter
    >>|cRXP_WARN_Você precisará de 20 ouro e|r |T133365:0|t[|cRXP_LOOT_Braceletes do Magíster|r] |cRXP_WARN_para entregar esta missão|r << Mage
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132520:0|t[|cRXP_LOOT_Braçadeiras do Devoto|r] |cRXP_WARN_para entregar esta missão|r << Priest
    >>|cRXP_WARN_Você precisará de 20 ouro e|r |T132606:0|t[|cRXP_LOOT_Braçadeiras da Arte Sombria|r] |cRXP_WARN_para entregar esta missão|r << Rogue
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132601:0|t[|cRXP_LOOT_Braceletes dos Elementos|r] |cRXP_WARN_para entregar esta missão|r << Shaman
    >>|cRXP_WARN_Você precisará de 20 ouro e|r |T132612:0|t[|cRXP_LOOT_Braçadeiras de Brumedo|r] |cRXP_WARN_para entregar esta missão|r << Warlock
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132617:0|t[|cRXP_LOOT_Braçadeiras do Valor|r] |cRXP_WARN_para entregar esta missão|r << Warrior
    .collect 16714,1,8913,1 << Druid --Wildheart Bracers (x1)
    .collect 16681,1,8914,1 << Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,8915,1 << Mage --Magister's Bindings (x1)
    .collect 16697,1,8916,1 << Priest --Devout Bracers (x1)
    .collect 16710,1,8917,1 << Rogue --Shadowcraft Bracers (x1)
    .collect 16671,1,8918,1 << Shaman --Bindings of Elements (x1)
    .collect 16703,1,8919,1 << Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,8920,1 << Warrior --Bracers of Valor (x1)
    .turnin 8913 >>Entregue An Earnest Proposition - Missão - Missão << Druid
    .turnin 8914 >>Entregue An Earnest Proposition - Missão - Missão << Hunter
    .turnin 8915 >>Entregue An Earnest Proposition - Missão - Missão << Mage
    .turnin 8916 >>Entregue An Earnest Proposition - Missão - Missão << Priest
    .turnin 8917 >>Entregue An Earnest Proposition - Missão - Missão << Rogue
    .turnin 8918 >>Entregue An Earnest Proposition - Missão - Missão << Shaman
    .turnin 8919 >>Entregue An Earnest Proposition - Missão - Missão << Warlock
    .turnin 8920 >>Entregue An Earnest Proposition - Missão - Missão << Warrior
    .accept 8923 >>Aceite Um Dispositivo Sobrenatural
    .target Mokvar

    ]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group RestedXP Guias de Fim de Jogo
#subgroup Guia do Traje do Coração Feral << Druid
#subgroup Guia da Armadura do Senhor das Feras << Hunter
#subgroup Guia do Set Sorcerer's << Mage
#subgroup Guia do Conjunto da Forja da Alma << Paladin
#subgroup Guia do Set Darkmantle << Rogue
#subgroup Guia do Set The Cinco Thunders << Shaman
#subgroup Guia do Set Deathmist << Warlock
#subgroup Guia do Set Heroísmo << Warrior
#subgroup Guia do Set Virtuous << Priest
#name Parte 2: Cinturão e luvas
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 3: Calças, Ombros e Botas


step
    #optional
    +|cRXP_WARN_Conclua a Parte 1: Braçadeiras antes de iniciar esta parte do guia|r
    .isQuestAvailable 8905 << Alliance Druid
    .isQuestAvailable 8906 << Alliance Hunter
    .isQuestAvailable 8907 << Alliance Mage
    .isQuestAvailable 8908 << Alliance Paladin
    .isQuestAvailable 8909 << Alliance Priest
    .isQuestAvailable 8910 << Alliance Rogue
    .isQuestAvailable 8911 << Alliance Warlock
    .isQuestAvailable 8912 << Alliance Warrior
    .isQuestAvailable 8913 << Horde Druid
    .isQuestAvailable 8914 << Horde Hunter
    .isQuestAvailable 8915 << Horde Mage
    .isQuestAvailable 8916 << Horde Priest
    .isQuestAvailable 8917 << Horde Rogue
    .isQuestAvailable 8918 << Horde Shaman
    .isQuestAvailable 8919 << Horde Warlock
    .isQuestAvailable 8920 << Horde Warrior
step
    >>Obtenha |T132504:0|t[|cRXP_LOOT_Cinto do Coração Selvagem|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Scolomântia|r e no |cFFfa9602Pico da Rocha Negra|r << Druid
    >>Obtenha |T132517:0|t[|cRXP_LOOT_Cinto do Espreitador de Feras|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Hunter
    >>Obtenha |T132497:0|t[|cRXP_LOOT_Cinto do Magíster|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r e no |cFFfa9602Pico da Rocha Negra|r << Mage
    >>Obtenha o |T132500:0|t[|cRXP_LOOT_Cinto da Forja de Luz|r]. É um drop Vinculado ao Equipar de |cFFfa9602Stratholme|r << Paladin
    >>Obtenha |T132499:0|t[|cRXP_LOOT_Cinto do Devoto|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Priest
    >>Obtenha |T132492:0|t[|cRXP_LOOT_Cinto da Arte Sombria|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Rogue
    >>Obtenha o |T132505:0|t[|cRXP_LOOT_Cordão dos Elementos|r]. É um drop Vinculado ao Equipar de |cFFfa9602Blackrock Spire|r << Shaman
    >>Obtenha |T132501:0|t[|cRXP_LOOT_Cinto de Brumedo|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Warlock
    >>Obtenha |T132523:0|t[|cRXP_LOOT_Cinto do Valor|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r e em |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Alternativamente, compre-os da Casa de Leilões|r << !sod
    >>|cRXP_WARN_Alternativamente, compre-os na Casa de Leilões ou de |cRXP_FRIENDLY_Pix Xizzix|r em Booty Bay em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Tarnished Inframina Real|r] << sod
    .collect 16716,1,8926,1 << Alliance Druid --Wildheart Belt (x1)
    .collect 16680,1,8931,1 << Alliance Hunter --Beaststalker's Belt (x1)
    .collect 16685,1,8932,1 << Alliance Mage --Magister's Belt (x1)
    .collect 16723,1,8933,1 << Alliance Paladin --Lightforge Belt (x1)
    .collect 16696,1,8934,1 << Alliance Priest --Devout Belt (x1)
    .collect 16713,1,8935,1 << Alliance Rogue --Shadowcraft Belt (x1)
    .collect 16702,1,8936,1 << Alliance Warlock --Dreadmist Belt (x1)
    .collect 16736,1,8937,1 << Alliance Warrior --Belt of Valor (x1)
    .collect 16716,1,8927,1 << Horde Druid --Wildheart Belt (x1)
    .collect 16680,1,8938,1 << Horde Hunter --Beaststalker's Belt (x1)
    .collect 16685,1,8939,1 << Horde Mage --Magister's Belt (x1)
    .collect 16696,1,8940,1 << Horde Priest --Devout Belt (x1)
    .collect 16713,1,8941,1 << Horde Rogue --Shadowcraft Belt (x1)
    .collect 16673,1,8942,1 << Horde Shaman --Cord of Elements (x1)
    .collect 16702,1,8943,1 << Horde Warlock --Dreadmist Belt (x1)
    .collect 16736,1,8944,1 << Horde Warrior --Belt of Valor (x1)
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
    >>Obtenha |T132951:0|t[|cRXP_LOOT_Luvas do Coração Selvagem|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Druid
    >>Obtenha o |T132944:0|t[|cRXP_LOOT_Luvas do Espreitador de Feras|r]. Esta é uma queda de Vincular-ao-Equipar em |cFFfa9602Blackrock Spire|r << Hunter
    >>Obtenha o |T132951:0|t[|cRXP_LOOT_Luvas do Magíster|r]. Esta é uma queda de Vincular-ao-Equipar em |cFFfa9602Scolomântia|r << Mage
    >>Obtenha |T132953:0|t[|cRXP_LOOT_Manoplas da Forja de Luz|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha |T132948:0|t[|cRXP_LOOT_Luvas do Devoto|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Priest
    >>Obtenha o |T132958:0|t[|cRXP_LOOT_Luvas da Arte Sombria|r]. Esta é uma queda de Vincular-ao-Equipar em |cFFfa9602Blackrock Spire|r << Rogue
    >>Obtenha |T132945:0|t[|cRXP_LOOT_Manoplas dos Elementos|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra Superior|r << Shaman
    >>Obtenha |T132966:0|t[|cRXP_LOOT_Guarda-braços de Brumedo|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Scolomântia|r << Warlock
    >>Obtenha o |T132960:0|t[|cRXP_LOOT_Manoplas do Bravura|r]. Esta é uma queda de Vincular-ao-Equipar em |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Alternativamente, compre-os da Casa de Leilões|r << !sod
    >>|cRXP_WARN_Alternativamente, compre-os na Casa de Leilões ou de |cRXP_FRIENDLY_Pix Xizzix|r em Booty Bay em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Tarnished Inframina Real|r] << sod
    .collect 16717,1,8926,1 << Alliance Druid --Wildheart Gloves (x1)
    .collect 16676,1,8931,1 << Alliance Hunter --Beaststalker's Gloves (x1)
    .collect 16684,1,8932,1 << Alliance Mage --Magister's Gloves (x1)
    .collect 16724,1,8933,1 << Alliance Paladin --Lightforge Gauntlets (x1)
    .collect 16692,1,8934,1 << Alliance Priest --Devout Gloves (x1)
    .collect 16712,1,8935,1 << Alliance Rogue --Shadowcraft Gloves (x1)
    .collect 16705,1,8936,1 << Alliance Warlock --Dreadmist Wraps (x1)
    .collect 16737,1,8937,1 << Alliance Warrior --Gauntlets of Valor (x1)
    .collect 16717,1,8927,1 << Horde Druid --Wildheart Gloves (x1)
    .collect 16676,1,8938,1 << Horde Hunter --Beaststalker's Gloves (x1)
    .collect 16684,1,8939,1 << Horde Mage --Magister's Gloves (x1)
    .collect 16692,1,8940,1 << Horde Priest --Devout Gloves (x1)
    .collect 16712,1,8941,1 << Horde Rogue --Shadowcraft Gloves (x1)
    .collect 16672,1,8942,1 << Horde Shaman --Gauntlets of Elements (x1)
    .collect 16705,1,8943,1 << Horde Warlock --Dreadmist Wraps (x1)
    .collect 16737,1,8944,1 << Horde Warrior --Gauntlets of Valor (x1)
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
    >>|cRXP_BUY_Coletar os itens seguintes|r:
    >>|T133001:0|t[Delicate Arcanite Converters] |cRXP_WARN_são feitos por engenheiros|r
    >>|T132864:0|t[|cRXP_FRIENDLY_Greater Eternal Essences|r] |cRXP_WARN_são obtidos por encantadores|r
    >>|T134848:0|t[Óleo de Petrescama] |cRXP_WARN_é feito por alquimistas|r
    >>|T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_é feito por engenheiros|r
    >>|cRXP_WARN_Compre-os da Casa de Leilões se possível|r
    .collect 16006,1,8921,1 --Delicate Arcanite Converter (x1)
    .collect 16203,4,8921,1 --Greater Eternal Essence (x4)
    .collect 13423,10,8921,1 --Stonescale Oil (x10)
    .collect 9061,6,8924,1 --Goblin Rocket Fuel (x6)
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Ironforge|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .accept 8922 >>Aceite Um Dispositivo Sobrenatural
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .accept 8923 >>Aceite Um Dispositivo Sobrenatural
    .target Mokvar
step
    #completewith next
    .subzone 976 >>Vá para Gadgetzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    .turnin 8922 >>Entregue Um dispositivo sobrenatural << Alliance
    .turnin 8923 >>Entregue Um dispositivo sobrenatural << Horde
    .accept 8921 >>Aceite O Destilador Ectoplásmico
    .target Mux Manascrambler
step
    #completewith next
    .zone Burning Steppes >>Vá às |cFFfa9602Estepes Ardentes|r
step
    #loop
    .goto Burning Steppes,71.87,29.57,0
    .goto Burning Steppes,64.74,33.56,0
    .goto Burning Steppes,50.35,35.24,0
    .goto Burning Steppes,52.08,42.58,0
    .goto Burning Steppes,40.66,43.78,0
    .goto Burning Steppes,34.95,47.61,0
    .goto Burning Steppes,23.40,46.28,0
    .goto Burning Steppes,34.32,58.78,0
    .goto Burning Steppes,55.26,47.90,0
    .goto Burning Steppes,71.87,29.57,60,0
    .goto Burning Steppes,64.74,33.56,60,0
    .goto Burning Steppes,50.35,35.24,60,0
    .goto Burning Steppes,52.08,42.58,60,0
    .goto Burning Steppes,40.66,43.78,60,0
    .goto Burning Steppes,34.95,47.61,60,0
    .goto Burning Steppes,23.40,46.28,60,0
    .goto Burning Steppes,34.32,58.78,60,0
    .goto Burning Steppes,55.26,47.90,60,0
    >>Saqueie |cRXP_LOOT_Volcanic Cinza|r no chão
    >>|cRXP_WARN_Parecem grandes montes de terra cinzenta e ficam principalmente no norte das Estepes Ardentes, entre as poças e os rios de lava|r
    .collect 22338,25,8921,1 --Volcanic Ash (x25)
step
    >>|cRXP_BUY_Coletar os itens seguintes|r:
    >>|T133001:0|t[Delicate Arcanite Converters] |cRXP_WARN_são feitos pelos engenheiros|r
    >>|T132864:0|t[|cRXP_FRIENDLY_Greater Eternal Essences|r] |cRXP_WARN_são obtidos pelos encantadores|r
    >>|T134848:0|t[Óleo de Petrescama] |cRXP_WARN_é feito pelos alquimistas|r
    >>|T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_é feito pelos engenheiros|r
    >>|cRXP_WARN_Compre-os da Casa de Leilões se possível|r
    .collect 16006,1,8921,1 --Delicate Arcanite Converter (x1)
    .collect 16203,4,8921,1 --Greater Eternal Essence (x4)
    .collect 13423,10,8921,1 --Stonescale Oil (x10)
    .collect 9061,6,8924,1 --Goblin Rocket Fuel (x6)
step
    #completewith next
    .subzone 976 >>Vá para Gadgetzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    >>|cRXP_WARN_Você precisará de 40 ouro para entregar esta missão|r
    .turnin 8921 >>Entregue para o Destilador Ectoplásmico
    .accept 8924 >>Aceite Em busca de ectoplasma
    .target Mux Manascrambler
step
    #optional
    >>|cRXP_WARN_Colete pelo menos 3|r |T132621:0|t[Combustível de Foguete Goblínico]|cRXP_WARN_. É feito por engenheiros|r
    >>|cRXP_WARN_Compre-os da Casa de Leilões se possível|r
    .collect 9061,3,8924,1 --Goblin Rocket Fuel (x3)
step
    #completewith next
    .subzone 2738 >>Vá para a Vila do Vento Sul em |cFFfa9602Silithus|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloque o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_no chão. Dura 5 minutos|r
    .use 21946 >>|cRXP_WARN_Um|r |T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_é necessário cada vez que você usa o|r |T133882:0|t[Destilador Ectoplásmico]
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
    >>Abate |cRXP_ENEMY_Druidas Torturados|r e |cRXP_ENEMY_Sentinelas Torturadas|r. Saqueie-os pelos |cRXP_LOOT_Ectoplasmas Calcinados|r
    >>|cRXP_WARN_Puxe-os para o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_ao matá-los|r
    .complete 8924,1 --Scorched Ectoplasm (x12)
	.mob Tortured Druid
	.mob Tortured Sentinel
step
    #completewith next
    .zone Winterspring >>Voe para |cFFfa9602Hibérnia|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloque o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_no chão. Dura 5 minutos|r
    .use 21946 >>|cRXP_WARN_Um|r |T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_é necessário cada vez que você usa o|r |T133882:0|t[Destilador Ectoplásmico]
step
    #loop
    .goto 1452/1,-4251.49,6478.59,0--c:Winterspring,55.42,43.41
    .goto 1452/1,-4100.26,6459.19,0--c:Winterspring,53.29,43.82
    .goto 1452/1,-4051.27,6612.07,0--c:Winterspring,52.60,40.59
    .goto 1452/1,-4251.49,6478.59,50,0--c:Winterspring,55.42,43.41
    .goto 1452/1,-4100.26,6459.19,50,0--c:Winterspring,53.29,43.82
    .goto 1452/1,-4051.27,6612.07,50,0--c:Winterspring,52.60,40.59
    >>Mate |cRXP_ENEMY_Altaneiros Sofredores|r e |cRXP_ENEMY_Altaneiros Angustiados|r. Pegue deles |cRXP_LOOT_Ectoplasmas Congelados|r
    >>|cRXP_WARN_Puxe os para o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_enquanto mata|r
    .complete 8924,2 --Frozen Ectoplasm (x12)
    .mob Suffering Highborne
    .mob Anguished Highborne
step
    #completewith FelElemRod
    .subzone 2256 >>Voe para Garganta do Sussurro Sombrio em |cFFfa9602Hibérnia|r
step
    #hardcore
    #completewith next
    +|cRXP_WARN_Cuidado! Há inimigos de nível 60 no caminho até|r |cRXP_FRIENDLY_Vi'el|r|cRXP_WARN_. Evite-os sempre que possível|r
step
    #label FelElemRod
    .goto 1452/1,-4496.44,4822.40--c:Winterspring,58.87,78.40
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vi'el|r
    >>|cRXP_BUY_Compre uma|r |T135155:0|t[|cRXP_LOOT_Fel Elemental Rod|r] |cRXP_BUY_dele|r
    >>|cRXP_WARN_Isso custará 40 moedas de ouro|r
    .collect 21939,1,8928,1 --Fel Elemental Rod (x1)
    .target Vi'el
step
    #optional
    >>|cRXP_WARN_Consiga pelo menos 2|r |T132621:0|t[Combustível de Foguete Goblínico]|cRXP_WARN_. Engenheiros fabricam esse item|r
    >>|cRXP_WARN_Compre-os da Casa de Leilões se possível|r
    .collect 9061,2,8924,1 --Goblin Rocket Fuel (x2)
step
    #completewith next
    .subzone 2264 >>Vá para o Cruzamento de Corin nas |cFFfa9602Terras Pestilentas Orientais|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloque o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_no chão. Tem duração de 5 minutos|r
    .use 21946 >>|cRXP_WARN_Um|r |T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_é necessário cada vez que você usa o|r |T133882:0|t[Destilador Ectoplásmico]
step
    #loop
    .goto Eastern Plaguelands,60.67,67.35,0
    .goto Eastern Plaguelands,60.67,67.35,50,0
    .goto Eastern Plaguelands,58.55,70.50,50,0
    >>Mate |cRXP_ENEMY_Serviçais Evanescentes|r e |cRXP_ENEMY_Guinchas Odiosas|r. Pegue deles |cRXP_LOOT_Ectoplasmas Estáveis|r
    >>|cRXP_WARN_Puxe os para o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_enquanto mata|r
    .complete 8924,3 --Stable Ectoplasm (x12)
    .mob Unseen Servant
    .mob Hate Shrieker
step
    #completewith next
    .subzone 976 >>Vá para Gadgetzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    .turnin 8924 >>Entregue Em busca de ectoplasma
    .accept 8925 >>Aceite A Portable Poder Source
    .target Mux Manascrambler
step
    #completewith next
    .zone Burning Steppes >>Vá às |cFFfa9602Estepes Ardentes|r
step
    .goto Burning Steppes,35.38,57.73
    >>Mate |cRXP_ENEMY_Bokk, Senhor do Magmático|r. Saqueie seu |cRXP_LOOT_Magma Núcleo|r
    .complete 8925,1 --Magma Core (x1)
    .mob Magma Lord Bokk
step
    #completewith next
    .subzone 976 >>Vá para Gadgetzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    .turnin 8925 >>Entregue Fonte de energia portátil
    .accept 8928 >>Aceite Comerciante ardiloso
    .target Mux Manascrambler
step
    #optional
    #completewith FelElemRod2
    .subzone 2256 >>Voe para Garganta do Sussurro Sombrio em |cFFfa9602Hibérnia|r
step
    #optional
    #hardcore
    #completewith next
    +|cRXP_WARN_Cuidado! Há inimigos de nível 60 no caminho até|r |cRXP_FRIENDLY_Vi'el|r|cRXP_WARN_. Evite-os sempre que possível|r
step
    #label FelElemRod2
    #optional --user should already have bought this during .complete 8924,2 earlier in Winterspring
    .goto 1452/1,-4496.44,4822.40--c:Winterspring,58.87,78.40
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vi'el|r
    >>|cRXP_BUY_Compre um|r |T135155:0|t[|cRXP_LOOT_Fel Elemental Rod|r] |cRXP_BUY_dele|r
    >>|cRXP_WARN_Isso custará 40 moedas de ouro|r
    .collect 21939,1,8928,1 --Fel Elemental Rod (x1)
    .target Vi'el
step
    #optional
    #completewith next
    .subzone 976 >>Vá para Gadgetzan em |cFFfa9602Tanaris|r
    .zoneskip Winterspring,1
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    .turnin 8928 >>Entregue Comerciante ardiloso
    .accept 8977 >>Aceite Fale novamente com Deliana << Alliance
    .accept 8978 >>Aceite Retornar a Mokvar << Horde
    .target Mux Manascrambler
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Ironforge|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .turnin 8977 >>Entregue Fale novamente com Deliana
    .accept 8926 >>Aceite Just Compensation - Missão << Druid
    .accept 8931 >>Aceite Just Compensation - Missão << Hunter
    .accept 8932 >>Aceite Just Compensation - Missão << Mage
    .accept 8933 >>Aceite Just Compensation - Missão << Paladin
    .accept 8934 >>Aceite Just Compensation - Missão << Priest
    .accept 8935 >>Aceite Just Compensation - Missão << Rogue
    .accept 8936 >>Aceite Just Compensation - Missão << Warlock
    .accept 8937 >>Aceite Just Compensation - Missão << Warrior
    .target Deliana
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    >>Para entregar esta missão, é preciso ter |T132504:0|t[|cRXP_LOOT_Cinto do Coração Selvagem|r] e |T132951:0|t[|cRXP_LOOT_Luvas do Coração Selvagem|r] << Druid
    >>Você precisa de |T132517:0|t[|cRXP_LOOT_Cinto do Espreitador de Feras|r] e |T132944:0|t[|cRXP_LOOT_Luvas do Espreitador de Feras|r] para entregar esta missão << Hunter
    >>Você precisa de |T132497:0|t[|cRXP_LOOT_Cinto do Magíster|r] e |T132951:0|t[|cRXP_LOOT_Luvas do Magíster|r] para entregar esta missão << Mage
    >>Você precisa de |T132500:0|t[|cRXP_LOOT_Cinto da Forja de Luz|r] e |T132953:0|t[|cRXP_LOOT_Manoplas da Forja de Luz|r] para entregar esta missão << Paladin
    >>Você precisa de |T132499:0|t[|cRXP_LOOT_Cinto do Devoto|r] e |T132948:0|t[|cRXP_LOOT_Luvas do Devoto|r] para entregar esta missão << Priest
    >>Você precisa de |T132492:0|t[|cRXP_LOOT_Cinto da Arte Sombria|r] e |T132958:0|t[|cRXP_LOOT_Luvas da Arte Sombria|r] para entregar esta missão << Rogue
    >>Você precisa de |T132501:0|t[|cRXP_LOOT_Cinto de Brumedo|r] e |T132966:0|t[|cRXP_LOOT_Guarda-braços de Brumedo|r] para entregar esta missão << Warlock
    >>Você precisará de |T132523:0|t[|cRXP_LOOT_Cinto do Bravura|r] e de |T132960:0|t[|cRXP_LOOT_Manoplas do Bravura|r] para entregar esta missão << Warrior
    .collect 16716,1,8926,1 << Alliance Druid --Wildheart Belt (x1)
    .collect 16717,1,8926,1 << Alliance Druid --Wildheart Gloves (x1)
    .collect 16680,1,8931,1 << Alliance Hunter --Beaststalker's Belt (x1)
    .collect 16676,1,8931,1 << Alliance Hunter --Beaststalker's Gloves (x1)
    .collect 16685,1,8932,1 << Alliance Mage --Magister's Belt (x1)
    .collect 16684,1,8932,1 << Alliance Mage --Magister's Gloves (x1)
    .collect 16723,1,8933,1 << Alliance Paladin --Lightforge Belt (x1)
    .collect 16724,1,8933,1 << Alliance Paladin --Lightforge Gauntlets (x1)
    .collect 16696,1,8934,1 << Alliance Priest --Devout Belt (x1)
    .collect 16692,1,8934,1 << Alliance Priest --Devout Gloves (x1)
    .collect 16713,1,8935,1 << Alliance Rogue --Shadowcraft Belt (x1)
    .collect 16712,1,8935,1 << Alliance Rogue --Shadowcraft Gloves (x1)
    .collect 16702,1,8936,1 << Alliance Warlock --Dreadmist Belt (x1)
    .collect 16705,1,8936,1 << Alliance Warlock --Dreadmist Wraps (x1)
    .collect 16736,1,8937,1 << Alliance Warrior --Belt of Valor (x1)
    .collect 16737,1,8937,1 << Alliance Warrior --Gauntlets of Valor (x1)
    .turnin 8926 >>Entregue Just Compensation - Missão - Missão << Druid
    .turnin 8931 >>Entregue Just Compensation - Missão - Missão << Hunter
    .turnin 8932 >>Entregue Just Compensation - Missão - Missão << Mage
    .turnin 8933 >>Entregue Just Compensation - Missão - Missão << Paladin
    .turnin 8934 >>Entregue Just Compensation - Missão - Missão << Priest
    .turnin 8935 >>Entregue Just Compensation - Missão << Rogue
    .turnin 8936 >>Entregue Just Compensation - Missão - Missão << Warlock
    .turnin 8937 >>Entregue Just Compensation - Missão - Missão << Warrior
    .accept 8929 >>Aceite In Procurar of Anthion - Missão
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .turnin 8978 >>Entregue Devolver para Mokvar
    .accept 8927 >>Aceite Just Compensation - Missão - Missão << Druid
    .accept 8938 >>Aceite Just Compensation - Missão - Missão << Hunter
    .accept 8939 >>Aceite Just Compensation - Missão - Missão << Mage
    .accept 8940 >>Aceite Just Compensation - Missão - Missão << Priest
    .accept 8941 >>Aceite Just Compensation - Missão - Missão << Rogue
    .accept 8942 >>Aceite Just Compensation - Missão - Missão << Shaman
    .accept 8943 >>Aceite Just Compensation - Missão - Missão << Warlock
    .accept 8944 >>Aceite Just Compensation - Missão - Missão << Warrior
    .target Mokvar
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    >>Para entregar esta missão, é preciso ter |T132504:0|t[|cRXP_LOOT_Cinto do Coração Selvagem|r] e |T132951:0|t[|cRXP_LOOT_Luvas do Coração Selvagem|r] << Druid
    >>Você vai precisar de |T132517:0|t[|cRXP_LOOT_Cinto do Espreitador de Feras|r] e |T132944:0|t[|cRXP_LOOT_Luvas do Espreitador de Feras|r] para entregar esta missão << Hunter
    >>Você vai precisar de |T132497:0|t[|cRXP_LOOT_Cinto do Magíster|r] e |T132951:0|t[|cRXP_LOOT_Luvas do Magíster|r] para entregar esta missão << Mage
    >>Você vai precisar de |T132499:0|t[|cRXP_LOOT_Cinto do Devoto|r] e |T132948:0|t[|cRXP_LOOT_Luvas do Devoto|r] para entregar esta missão << Priest
    >>Você vai precisar de |T132492:0|t[|cRXP_LOOT_Cinto da Arte Sombria|r] e |T132958:0|t[|cRXP_LOOT_Luvas da Arte Sombria|r] para entregar esta missão << Rogue
    >>Você vai precisar de |T132505:0|t[|cRXP_LOOT_Cordão dos Elementos|r] e |T132945:0|t[|cRXP_LOOT_Manoplas dos Elementos|r] para entregar esta missão << Shaman
    >>Você vai precisar de |T132501:0|t[|cRXP_LOOT_Cinto de Brumedo|r] e |T132966:0|t[|cRXP_LOOT_Guarda-braços de Brumedo|r] para entregar esta missão << Warlock
    >>Você precisará de |T132523:0|t[|cRXP_LOOT_Cinto do Bravura|r] e de |T132960:0|t[|cRXP_LOOT_Manoplas do Bravura|r] para entregar esta missão << Warrior
    .collect 16716,1,8927,1 << Horde Druid --Wildheart Belt (x1)
    .collect 16717,1,8927,1 << Horde Druid --Wildheart Gloves (x1)
    .collect 16680,1,8938,1 << Horde Hunter --Beaststalker's Belt (x1)
    .collect 16676,1,8938,1 << Horde Hunter --Beaststalker's Gloves (x1)
    .collect 16685,1,8939,1 << Horde Mage --Magister's Belt (x1)
    .collect 16684,1,8939,1 << Horde Mage --Magister's Gloves (x1)
    .collect 16696,1,8940,1 << Horde Priest --Devout Belt (x1)
    .collect 16692,1,8940,1 << Horde Priest --Devout Gloves (x1)
    .collect 16713,1,8941,1 << Horde Rogue --Shadowcraft Belt (x1)
    .collect 16712,1,8941,1 << Horde Rogue --Shadowcraft Gloves (x1)
    .collect 16673,1,8942,1 << Horde Shaman --Cord of Elements (x1)
    .collect 16672,1,8942,1 << Horde Shaman --Gauntlets of Elements (x1)
    .collect 16702,1,8943,1 << Horde Warlock --Dreadmist Belt (x1)
    .collect 16705,1,8943,1 << Horde Warlock --Dreadmist Wraps (x1)
    .collect 16736,1,8944,1 << Horde Warrior --Belt of Valor (x1)
    .collect 16737,1,8944,1 << Horde Warrior --Gauntlets of Valor (x1)
    .turnin 8927 >>Entregue Just Compensation - Missão - Missão << Druid
    .turnin 8938 >>Entregue Just Compensation - Missão - Missão << Hunter
    .turnin 8939 >>Entregue Just Compensation - Missão - Missão << Mage
    .turnin 8940 >>Entregue Just Compensation - Missão - Missão << Priest
    .turnin 8941 >>Entregue Just Compensation - Missão - Missão << Rogue
    .turnin 8942 >>Entregue Just Compensation - Missão - Missão << Shaman
    .turnin 8943 >>Entregue Just Compensation - Missão - Missão << Warlock
    .turnin 8944 >>Entregue Just Compensation - Missão - Missão << Warrior
    .accept 8930 >>Aceite In Procurar of Anthion - Missão
    .target Mokvar

    ]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group RestedXP Guias de Fim de Jogo
#subgroup Guia do Traje do Coração Feral << Druid
#subgroup Guia da Armadura do Senhor das Feras << Hunter
#subgroup Guia do Set Sorcerer's << Mage
#subgroup Guia do Conjunto da Forja da Alma << Paladin
#subgroup Guia do Set Darkmantle << Rogue
#subgroup Guia do Set The Cinco Thunders << Shaman
#subgroup Guia do Set Deathmist << Warlock
#subgroup Guia do Set Heroísmo << Warrior
#subgroup Guia do Set Virtuous << Priest
#name Parte 3: Calças, Ombros e Botas
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 4: Helm & Baú

step
    #optional
    +|cRXP_WARN_Conclua a Parte 2: Cinturão e luvas antes de iniciar esta parte do guia|r
    .isQuestAvailable 8926 << Alliance Druid
    .isQuestAvailable 8931 << Alliance Hunter
    .isQuestAvailable 8932 << Alliance Mage
    .isQuestAvailable 8933 << Alliance Paladin
    .isQuestAvailable 8934 << Alliance Priest
    .isQuestAvailable 8935 << Alliance Rogue
    .isQuestAvailable 8936 << Alliance Warlock
    .isQuestAvailable 8937 << Alliance Warrior
    .isQuestAvailable 8927 << Horde Druid
    .isQuestAvailable 8938 << Horde Hunter
    .isQuestAvailable 8939 << Horde Mage
    .isQuestAvailable 8940 << Horde Priest
    .isQuestAvailable 8941 << Horde Rogue
    .isQuestAvailable 8942 << Horde Shaman
    .isQuestAvailable 8943 << Horde Warlock
    .isQuestAvailable 8944 << Horde Warrior
step
    >>Obtenha |T132542:0|t[|cRXP_LOOT_Botas do Coração Selvagem|r]. O item cai da |cRXP_ENEMY_Mãe Queimateia|r no |cFFfa9602Pico da Rocha Negra Inferior|r << Druid
    >>Obtenha |T132588:0|t[|cRXP_LOOT_Botas do Espreitador de Feras|r]. O item cai de |cRXP_ENEMY_Nerub'enkan|r em |cFFfa9602Stratholme|r << Hunter
    >>Obtenha |T132536:0|t[|cRXP_LOOT_Botas do Magíster|r]. O item cai de |cRXP_ENEMY_Cantalar Forresten|r (raro) em |cFFfa9602Stratholme|r << Mage
    >>|cRXP_WARN_Antes da atualização de Ahn'Qiraj, esse item deve cair do|r |cRXP_ENEMY_Chefe do Correio Malown|r<<Mage
    >>Obtenha |T132584:0|t[|cRXP_LOOT_Botas da Forja de Luz|r]. O item cai de |cRXP_ENEMY_Grão-Cruzado Dathrohan|r e de |cRXP_ENEMY_Balnazzar|r em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha as |T132539:0|t[|cRXP_LOOT_Sandálias do Devoto|r]. Elas são dropadas por |cRXP_ENEMY_Malaki, o Pálido|r em |cFFfa9602Stratholme|r << Priest
    >>Obtenha |T132542:0|t[|cRXP_LOOT_Botas da Arte Sombria|r]. O item cai de |cRXP_ENEMY_Ossorrange|r em |cFFfa9602Scolomântia|r << Rogue
    >>Obtenha |T132592:0|t[|cRXP_LOOT_Botas dos Elementos|r]. O item cai do |cRXP_ENEMY_Grão-lorde Omokk|r no |cFFfa9602Pico da Rocha Negra Inferior|r << Shaman
    >>Obtenha |T132539:0|t[|cRXP_LOOT_Sandálias de Brumedo|r]. O item cai da |cRXP_ENEMY_Baronesa Anastari|r em |cFFfa9602Stratholme|r << Warlock
    >>Obtenha |T132584:0|t[|cRXP_LOOT_Botas do Valor|r]. O item cai de |cRXP_ENEMY_Kirtonos, o Arauto|r em |cFFfa9602Scolomântia|r << Warrior
    >>|cRXP_WARN_Alternativamente compre-os de |cRXP_FRIENDLY_Pix Xizzix|r em Booty Bay em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Tarnished Inframina Real|r] << sod
    .collect 16715,1,8951,1 << Alliance Druid --Wildheart Boots (x1)
    .collect 16675,1,8952,1 << Alliance Hunter --Beaststalker's Boots (x1)
    .collect 16682,1,8953,1 << Alliance Mage --Magister's Boots (x1)
    .collect 16725,1,8954,1 << Alliance Paladin --Lightforge Boots (x1)
    .collect 16691,1,8955,1 << Alliance Priest --Devout Sandals (x1)
    .collect 16711,1,8956,1 << Alliance Rogue --Shadowcraft Boots (x1)
    .collect 16704,1,8958,1 << Alliance Warlock --Dreadmist Sandals (x1)
    .collect 16734,1,8959,1 << Alliance Warrior --Boots of Valor (x1)
    .collect 16670,1,8957,1 << Horde Shaman --Boots of Elements (x1)
    .collect 16715,1,9016,1 << Horde Druid --Wildheart Boots (x1)
    .collect 16675,1,9017,1 << Horde Hunter --Beaststalker's Boots (x1)
    .collect 16682,1,9018,1 << Horde Mage --Magister's Boots (x1)
    .collect 16691,1,9019,1 << Horde Priest --Devout Sandals (x1)
    .collect 16711,1,9020,1 << Horde Rogue --Shadowcraft Boots (x1)
    .collect 16704,1,9021,1 << Horde Warlock --Dreadmist Sandals (x1)
    .collect 16734,1,9022,1 << Horde Warrior --Boots of Valor (x1)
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
    >>Obtenha |T134588:0|t[|cRXP_LOOT_Kilt do Coração Selvagem|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Druid
    >>Obtenha |T134583:0|t[|cRXP_LOOT_Calças do Espreitador de Feras|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Hunter
    >>Obtenha |T134586:0|t[|cRXP_LOOT_Perneiras do Magíster|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Mage
    >>Obtenha |T134584:0|t[|cRXP_LOOT_Coxotes da Forja de Luz|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha o |T134588:0|t[|cRXP_LOOT_Saia do Devoto|r]. É largado por |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Priest
    >>Obtenha |T134582:0|t[|cRXP_LOOT_Calças da Arte Sombria|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Rogue
    >>Obtenha |T134583:0|t[|cRXP_LOOT_Kilt dos Elementos|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Shaman
    >>Obtenha o |T134588:0|t[|cRXP_LOOT_Perneiras de Brumedo|r]. É largado por |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Warlock
    >>Obtenha o |T134584:0|t[|cRXP_LOOT_Coxotes do Bravura|r]. É largado por |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Alternativamente, compre-os de |cRXP_FRIENDLY_Pix Xizzix|r em Booty Bay em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Tarnished Inframina Real|r] << sod
    .collect 16719,1,8951,1 << Alliance Druid --Wildheart Kilt (x1)
    .collect 16678,1,8952,1 << Alliance Hunter --Beaststalker's Pants (x1)
    .collect 16687,1,8953,1 << Alliance Mage --Magister's Leggings (x1)
    .collect 16728,1,8954,1 << Alliance Paladin --Lightforge Legplates (x1)
    .collect 16694,1,8955,1 << Alliance Priest --Devout Skirt (x1)
    .collect 16709,1,8956,1 << Alliance Rogue --Shadowcraft Pants (x1)
    .collect 16699,1,8958,1 << Alliance Warlock --Dreadmist Leggings (x1)
    .collect 16732,1,8959,1 << Alliance Warrior --Legplates of Valor (x1)
    .collect 16668,1,8957,1 << Horde Shaman --Kilt of Elements (x1)
    .collect 16719,1,9016,1 << Horde Druid --Wildheart Kilt (x1)
    .collect 16678,1,9017,1 << Horde Hunter --Beaststalker's Pants (x1)
    .collect 16687,1,9018,1 << Horde Mage --Magister's Leggings (x1)
    .collect 16694,1,9019,1 << Horde Priest --Devout Skirt (x1)
    .collect 16709,1,9020,1 << Horde Rogue --Shadowcraft Pants (x1)
    .collect 16699,1,9021,1 << Horde Warlock --Dreadmist Leggings (x1)
    .collect 16732,1,9022,1 << Horde Warrior --Legplates of Valor (x1)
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
    >>Obtenha o |T135032:0|t[|cRXP_LOOT_Dragonas do Coração Selvagem|r]. É largado por |cRXP_ENEMY_Gizrul the Slavener|r em |cFFfa9602Lower Blackrock Spire|r << Druid
    >>Obtenha o |T135041:0|t[|cRXP_LOOT_Dragonas do Espreitador de Feras|r]. É largado por |cRXP_ENEMY_Lorde Supremo Wyrmthalak|r em |cFFfa9602Lower Blackrock Spire|r << Hunter
    >>Obtenha o |T135054:0|t[|cRXP_LOOT_Dragonas do Magíster|r]. É largado por |cRXP_ENEMY_Ras Friomúrmuro|r em |cFFfa9602Scolomântia|r << Mage
    >>Obtenha o |T135041:0|t[|cRXP_LOOT_Espaldares da Forja de Luz|r]. É largado por |cRXP_ENEMY_A Fera|r em |cFFfa9602Pico da Rocha Negra Superior|r << Paladin
    >>Obtenha o |T135033:0|t[|cRXP_LOOT_Dragonas do Devoto|r]. Isso cai de |cRXP_ENEMY_Solakar Flamewreath|r em |cFFfa9602Pico da Rocha Negra Superior|r << Priest
    >>Obtenha o |T135038:0|t[|cRXP_LOOT_Espaldares da Arte Sombria|r]. Isso cai de |cRXP_ENEMY_Cannon Master Willey|r em |cFFfa9602Stratholme|r << Rogue
    >>Obtenha o |T135060:0|t[|cRXP_LOOT_Brafoneiras dos Elementos|r]. Isso cai de |cRXP_ENEMY_Gyth|r em |cFFfa9602Pico da Rocha Negra Superior|r << Shaman
    >>Obtenha as |T133732:0|t[|cRXP_LOOT_Dragonas de Brumedo|r]. O item cai de |cRXP_ENEMY_Janice Barov|r em |cFFfa9602Scolomântia|r << Warlock
    >>Obtenha o |T135061:0|t[|cRXP_LOOT_Espaldares do Bravura|r]. Isso cai de |cRXP_ENEMY_Warchief Laceral Mão Negra|r em |cFFfa9602Pico da Rocha Negra Superior|r << Warrior
    >>|cRXP_WARN_Como alternativa, compre-os de |cRXP_FRIENDLY_Pix Xizzix|r em Booty Bay em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Tarnished Inframina Real|r] << sod
    .collect 16718,1,8951,1 << Alliance Druid --Wildheart Spaulders (x1)
    .collect 16679,1,8952,1 << Alliance Hunter --Beaststalker's Mantle (x1)
    .collect 16689,1,8953,1 << Alliance Mage --Magister's Mantle (x1)
    .collect 16729,1,8954,1 << Alliance Paladin --Lightforge Spaulders (x1)
    .collect 16695,1,8955,1 << Alliance Priest --Devout Mantle (x1)
    .collect 16708,1,8956,1 << Alliance Rogue --Shadowcraft Spaulders (x1)
    .collect 16701,1,8958,1 << Alliance Warlock --Dreadmist Mantle (x1)
    .collect 16733,1,8959,1 << Alliance Warrior --Spaulders of Valor (x1)
    .collect 16669,1,8957,1 << Horde Shaman --Pauldrons of Elements (x1)
    .collect 16718,1,9016,1 << Horde Druid --Wildheart Spaulders (x1)
    .collect 16679,1,9017,1 << Horde Hunter --Beaststalker's Mantle (x1)
    .collect 16689,1,9018,1 << Horde Mage --Magister's Mantle (x1)
    .collect 16695,1,9019,1 << Horde Priest --Devout Mantle (x1)
    .collect 16708,1,9020,1 << Horde Rogue --Shadowcraft Spaulders (x1)
    .collect 16701,1,9021,1 << Horde Warlock --Dreadmist Mantle (x1)
    .collect 16733,1,9022,1 << Horde Warrior --Spaulders of Valor (x1)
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
    >>|cRXP_BUY_Coletar os itens seguintes|r:
    >>|T133233:0|t[Escuridão Ferro Bars] |cRXP_WARN_são criados por mineiros|r
    >>|T134418:0|t[Couro Encantado] |cRXP_WARN_e|r |T132873:0|t[Grande Brilliant Fragmentos] |cRXP_WARN_são criados por encantadores|r
    >>|T132895:0|t[Lunatrama] |cRXP_WARN_é criada por alfaiates|r
    >>|T134355:0|t[Pelegos Rústicos Curados] |cRXP_WARN_são produzidos por coureiros|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Dark Runas|r] |cRXP_WARN_são quedas aleatórias em|r |cFFfa9602Scolomântia|r
    >>|cRXP_WARN_Compre-os da Casa de Leilões se possível|r
    .collect 11371,3,8947,1 --Dark Iron Bar (x3)
    .collect 12810,20,8947,1 --Enchanted Leather (x20)
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 14342,3,8947,1 --Mooncloth (x3)
    .collect 15407,4,8947,1 --Cured Rugged Hide (x4)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Ironforge|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .accept 8929 >>Aceite In Procurar of Anthion - Missão
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .accept 8930 >>Aceite In Procurar of Anthion - Missão
    .target Mokvar
step
    #completewith FindingAnthion
    +|cRXP_WARN_Comece a procurar um bom grupo de 5 jogadores para limpar a ala dos mortos-vivos de Stratholme em até 45 minutos|r
step
    #completewith next
    .zone Eastern Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Orientais|r
step
    #label FindingAnthion
    .goto Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anthion|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8929 >>Entregue Em Busca de Anthion << Alliance
    .turnin 8930 >>Entregue Em Busca de Anthion << Horde
    .accept 8945 >>Aceite Morto Man's Plea
    .target Anthion Harmon
step
    #completewith next
    .subzone 2017 >>Entre em Stratholme
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
step
    >>Abata |cRXP_ENEMY_Barão Rivendare|r dentro de 45 minutos para salvar |cRXP_FRIENDLY_Ysida Harmon|r
    >>|cRXP_WARN_A contagem começa ao receber o efeito negativo|r |T136129:0|t[Ultimato do Barão] |cRXP_WARN_ao entrar na ala dos mortos-vivos|r
    .complete 8945,1 --Ysida Freed (x1)
    .mob Baron Rivendare
    .target Ysida Harmon
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ysida Harmon|r
    .turnin 8945 >>Entregue Morto Man's Plea
    .accept 8946 >>Aceite Proof of Vida - Missão - Missão
    .target Ysida Harmon
step
    .goto Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anthion|r fora de Stratholme
    .use 22115 >>|cRXP_WARN_use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8946 >>Entregue Proof of Vida - Missão - Missão
    .accept 8947 >>Aceite Anthion's Strange Request - Missão - Missão
    .target Anthion Harmon
step
    >>|cRXP_BUY_Coletar os itens seguintes|r:
    >>|T133233:0|t[Escuridão Ferro Bars] |cRXP_WARN_são criadas por mineiros|r
    >>|T134418:0|t[Couro Encantado] |cRXP_WARN_é criado por encantadores|r
    >>|T132895:0|t[Lunatrama] |cRXP_WARN_é criada por alfaiates|r
    >>|T134355:0|t[Pelegos Rústicos Curados] |cRXP_WARN_são produzidos por coureiros|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Dark Runas|r] |cRXP_WARN_são dropados aleatoriamente em|r |cFFfa9602Scolomântia|r
    >>|cRXP_WARN_Compre-os da Casa de Leilões se possível|r
    .collect 11371,3,8947,1 --Dark Iron Bar (x3)
    .collect 12810,20,8947,1 --Enchanted Leather (x20)
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 14342,3,8947,1 --Mooncloth (x3)
    .collect 15407,4,8947,1 --Cured Rugged Hide (x4)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step
    .goto Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anthion|r fora de Stratholme
    .use 22115 >>|cRXP_WARN_use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8947 >>Entregue Anthion's Strange Request - Missão - Missão
    .accept 8948 >>Aceite Anthion's Old Amigo - Missão - Missão
    .target Anthion Harmon
step
    #softcore
    #completewith AnthionsFriend
    .zone Feralas >>Viaje para |cFFfa9602Feralas|r
    >>|cRXP_WARN_A próxima parte se passa no Gládio Cruel. É possível fazê-la solo, mas é altamente recomendável formar um grupo|r
    .subzoneskip 2557
step
    #hardcore
    #completewith AnthionsFriend
    .zone Feralas >>Viaje para |cFFfa9602Feralas|r
    >>|cRXP_WARN_A próxima seção ocorre em Martelo do Gládio Cruel. Tenha um grupo pronto de pelo menos 3 jogadores|r
    .subzoneskip 2557
step
    #completewith AnthionsFriend
    .goto 1464/1,408.87,-3720.97,20 >>Entre na entrada norte de Martelo do Gládio Cruel--c:Kalimdor,43.39,66.52
    >>|cRXP_WARN_Você deve ter a|r |T134244:0|t[Crescent Chave] |cRXP_WARN_para poder abrir a porta para Martelo do Gládio Cruel Norte|r << !Rogue
    >>|cRXP_WARN_Você deve ter a|r |T134244:0|t[Crescent Chave] |cRXP_WARN_ou ter 300 de habilidade em invasão de fechaduras para poder abrir a porta para Martelo do Gládio Cruel Norte|r << Rogue
    >>|cRXP_WARN_Alternativamente, peça a outro jogador para abrir a porta|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #optional
    #completewith AnthionsFriend
    .goto 1464/1,408.87,-3720.97,20 >>Entre na entrada norte de Martelo do Gládio Cruel--c:Kalimdor,43.39,66.52
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label AnthionsFriend
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Falrin Arboril|r na biblioteca de Martelo do Gládio Cruel
    .turnin 8948 >>Entregue Anthion's Old Amigo - Missão - Missão
    .accept 8949 >>Aceite Falrin's Vendeta - Missão - Missão
    .target Falrin Treeshaper
    --.link  >> |cRXP_WARN_You can reach the library without killing any mobs. Click here for video reference|r
    --VV TODO: Library skip video
step
    >>Mate os |cRXP_ENEMY_Gordok Ogres|r em |cFFfa9602Martelo do Gládio Cruel Norte|r. Saque-os para obter as |cRXP_LOOT_Warbeads|r
    >>|cRXP_WARN_Alternativamente você pode matar|r os |cRXP_ENEMY_Spirestone Ogres|r |cRXP_WARN_em|r |cFFfa9602Lower Blackrock Spire|r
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
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Falrin Arboril|r na biblioteca de Martelo do Gládio Cruel
    .turnin 8949 >>Entregue Falrin's Vendeta - Missão - Missão
    .accept 8950 >>Aceite The Instigator's Enchantment - Missão - Missão
    .target Falrin Treeshaper
step
    #completewith SpectreEssence
    .goto 1464/1,508.67,-4015.48,20 >>Entre na ala oeste do Gládio Cruel--c:Kalimdor,42.98,67.73
    >>|cRXP_WARN_É preciso ter a|r |T134244:0|t[Chave do Crescente] |cRXP_WARN_para abrir a porta da ala oeste do Gládio Cruel|r << !Rogue
    >>|cRXP_WARN_Você deve ter a|r |T134244:0|t[Crescent Chave] |cRXP_WARN_ou ter 300 de habilidade em invasão de fechaduras para poder abrir a porta para Martelo do Gládio Cruel Oeste|r << Rogue
    >>|cRXP_WARN_Alternativamente, peça a outro jogador para abrir a porta|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #completewith SpectreEssence
    .goto 1464/1,508.67,-4015.48,20 >>Entre na entrada oeste de Martelo do Gládio Cruel--c:Kalimdor,42.98,67.73
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label SpectreEssence
    >>Mate os |cRXP_ENEMY_Eldreth Ghosts|r em |cFFfa9602Martelo do Gládio Cruel Oeste|r. Saqueie-os para |cRXP_LOOT_Jeering Spectre's Essência|r
    .complete 8950,1 --Jeering Spectre's Essence (x1)
    .mob Eldreth Wraith
    .mob Eldreth Seether
    .mob Eldreth Spectre
    .mob Eldreth Spirit
    .mob Eldreth Phantasm
    .mob Eldreth Apparition
    .mob Eldreth Sorcerer
step
    >>|cRXP_BUY_Coletar os itens seguintes|r:
    >>|T132873:0|t[Grande Brilliant Fragmentos] |cRXP_WARN_são criados por encantadores|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Dark Runas|r] |cRXP_WARN_são dropados aleatoriamente em|r |cFFfa9602Scolomântia|r
    >>|cRXP_WARN_Compre-os da Casa de Leilões se possível|r
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step
    #completewith AnthionsFriend2
    .goto 1464/1,408.87,-3720.97,20 >>Entre na entrada norte de Martelo do Gládio Cruel--c:Kalimdor,43.39,66.52
    >>|cRXP_WARN_Você deve ter a|r |T134244:0|t[Crescent Chave] |cRXP_WARN_para poder abrir a porta para Martelo do Gládio Cruel Norte|r << !Rogue
    >>|cRXP_WARN_Você deve ter a|r |T134244:0|t[Crescent Chave] |cRXP_WARN_ou ter 300 de habilidade em invasão de fechaduras para poder abrir a porta para Martelo do Gládio Cruel Norte|r << Rogue
    >>|cRXP_WARN_Alternativamente, peça a outro jogador para abrir a porta|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #optional
    #completewith AnthionsFriend2
    .goto 1464/1,408.87,-3720.97,20 >>Entre na entrada norte de Martelo do Gládio Cruel--c:Kalimdor,43.39,66.52
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label AnthionsFriend2
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Falrin Arboril|r na biblioteca de Martelo do Gládio Cruel
    .turnin 8950 >>Entregue The Instigator's Enchantment - Missão - Missão
    .accept 9015 >>Aceite O Desafio
    .target Falrin Treeshaper
    --.link  >> |cRXP_WARN_You can reach the library without killing any mobs. Click here for video reference|r
    --VV TODO: Library skip video
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .goto Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entre no Abismo Rocha Negra
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
step
    .use 21986 >>Entre na arena do Anel da Lei e use o |T132619:0|t[Estandarte of Provocação]
    >>Isso invocará |cRXP_ENEMY_Theldren|r. Mate-o e saqueie-o para obter a |cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r
    >>|cRXP_WARN_Este combate é difícil. |cRXP_ENEMY_Theldren|r aparecerá com múltiplos inimigos de élite nível 60. Certifique-se de que seu grupo tem controle de multidão suficiente para eles|r
    .complete 9015,1 --Theldren's Team Defeated
    .complete 9015,2 --Top Piece of Lord Valthalak's Amulet (x1)
    .mob Theldren
step
    #completewith next
    .zone Eastern Plaguelands >>Viaje para as Terras Pestilentas Orientais
step
    .goto Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anthion|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Anthion|r
    .turnin 9015 >>Entregue O Desafio
    .accept 8951 >>Aceite As Palavras de Despedida de Anthion << Alliance Druid
    .accept 8952 >>Aceite As Palavras de Despedida de Anthion << Alliance Hunter
    .accept 8953 >>Aceite As Palavras de Despedida de Anthion << Alliance Mage
    .accept 8954 >>Aceite As Palavras de Despedida de Anthion << Alliance Paladin
    .accept 8955 >>Aceite As Palavras de Despedida de Anthion << Alliance Priest
    .accept 8956 >>Aceite As Palavras de Despedida de Anthion << Alliance Rogue
    .accept 8958 >>Aceite As Palavras de Despedida de Anthion << Alliance Warlock
    .accept 8959 >>Aceite As Palavras de Despedida de Anthion << Alliance Warrior
    .accept 8957 >>Aceite As Palavras de Despedida de Anthion << Horde Shaman
    .accept 9016 >>Aceite As Palavras de Despedida de Anthion << Horde Druid
    .accept 9017 >>Aceite As Palavras de Despedida de Anthion << Horde Hunter
    .accept 9018 >>Aceite As Palavras de Despedida de Anthion << Horde Mage
    .accept 9019 >>Aceite As Palavras de Despedida de Anthion << Horde Priest
    .accept 9020 >>Aceite As Palavras de Despedida de Anthion << Horde Rogue
    .accept 9021 >>Aceite As Palavras de Despedida de Anthion << Horde Warlock
    .accept 9022 >>Aceite As Palavras de Despedida de Anthion << Horde Warrior
    .target Anthion Harmon
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Ironforge|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    >>Você precisará do |T132542:0|t[|cRXP_LOOT_Botas do Coração Selvagem|r], do |T134588:0|t[|cRXP_LOOT_Kilt do Coração Selvagem|r] e das |T135032:0|t[|cRXP_LOOT_Dragonas do Coração Selvagem|r] para entregar esta missão << Druid
    >>Você precisará de |T132588:0|t[|cRXP_LOOT_Botas do Espreitador de Feras|r], |T134583:0|t[|cRXP_LOOT_Calças do Espreitador de Feras|r] e |T135041:0|t[|cRXP_LOOT_Dragonas do Espreitador de Feras|r] para entregar esta missão << Hunter
    >>Você precisará de |T132536:0|t[|cRXP_LOOT_Botas do Magíster|r], |T134586:0|t[|cRXP_LOOT_Perneiras do Magíster|r] e |T135054:0|t[|cRXP_LOOT_Dragonas do Magíster|r] para entregar esta missão << Mage
    >>Para entregar esta missão, serão necessários |T132584:0|t[|cRXP_LOOT_Botas da Forja de Luz|r], |T134584:0|t[|cRXP_LOOT_Coxotes da Forja de Luz|r] e |T135041:0|t[|cRXP_LOOT_Espaldares da Forja de Luz|r] << Paladin
    >>Você precisará de |T132539:0|t[|cRXP_LOOT_Sandálias do Devoto|r], |T134588:0|t[|cRXP_LOOT_Saia do Devoto|r] e |T135033:0|t[|cRXP_LOOT_Dragonas do Devoto|r] para entregar esta missão << Priest
    >>Você precisará de |T132542:0|t[|cRXP_LOOT_Botas da Arte Sombria|r], |T134582:0|t[|cRXP_LOOT_Calças da Arte Sombria|r] e |T135038:0|t[|cRXP_LOOT_Espaldares da Arte Sombria|r] para entregar esta missão << Rogue
    >>Você precisará de |T132539:0|t[|cRXP_LOOT_Sandálias de Brumedo|r], |T134588:0|t[|cRXP_LOOT_Perneiras de Brumedo|r] e |T133732:0|t[|cRXP_LOOT_Dragonas de Brumedo|r] para entregar esta missão << Warlock
    >>Você precisará de |T132584:0|t[|cRXP_LOOT_Botas do Bravura|r], |T134584:0|t[|cRXP_LOOT_Coxotes do Bravura|r] e |T135061:0|t[|cRXP_LOOT_Espaldares do Bravura|r] para entregar esta missão << Warrior
    .collect 16715,1,8951,1 << Alliance Druid --Wildheart Boots (x1)
    .collect 16719,1,8951,1 << Alliance Druid --Wildheart Kilt (x1)
    .collect 16718,1,8951,1 << Alliance Druid --Wildheart Spaulders (x1)
    .collect 16675,1,8952,1 << Alliance Hunter --Beaststalker's Boots (x1)
    .collect 16678,1,8952,1 << Alliance Hunter --Beaststalker's Pants (x1)
    .collect 16679,1,8952,1 << Alliance Hunter --Beaststalker's Mantle (x1)
    .collect 16682,1,8953,1 << Alliance Mage --Magister's Boots (x1)
    .collect 16687,1,8953,1 << Alliance Mage --Magister's Leggings (x1)
    .collect 16689,1,8953,1 << Alliance Mage --Magister's Mantle (x1)
    .collect 16725,1,8954,1 << Alliance Paladin --Lightforge Boots (x1)
    .collect 16728,1,8954,1 << Alliance Paladin --Lightforge Legplates (x1)
    .collect 16729,1,8954,1 << Alliance Paladin --Lightforge Spaulders (x1)
    .collect 16691,1,8955,1 << Alliance Priest --Devout Sandals (x1)
    .collect 16694,1,8955,1 << Alliance Priest --Devout Skirt (x1)
    .collect 16695,1,8955,1 << Alliance Priest --Devout Mantle (x1)
    .collect 16711,1,8956,1 << Alliance Rogue --Shadowcraft Boots (x1)
    .collect 16709,1,8956,1 << Alliance Rogue --Shadowcraft Pants (x1)
    .collect 16708,1,8956,1 << Alliance Rogue --Shadowcraft Spaulders (x1)
    .collect 16704,1,8958,1 << Alliance Warlock --Dreadmist Sandals (x1)
    .collect 16699,1,8958,1 << Alliance Warlock --Dreadmist Leggings (x1)
    .collect 16701,1,8958,1 << Alliance Warlock --Dreadmist Mantle (x1)
    .collect 16734,1,8959,1 << Alliance Warrior --Boots of Valor (x1)
    .collect 16732,1,8959,1 << Alliance Warrior --Legplates of Valor (x1)
    .collect 16733,1,8959,1 << Alliance Warrior --Spaulders of Valor (x1)
    .turnin 8951 >>Entregue Anthion's Parting Words - Missão - Missão << Druid
    .turnin 8952 >>Entregue Anthion's Parting Words - Missão - Missão << Hunter
    .turnin 8953 >>Entregue Anthion's Parting Words - Missão - Missão << Mage
    .turnin 8954 >>Entregue Anthion's Parting Words - Missão - Missão << Paladin
    .turnin 8955 >>Entregue Anthion's Parting Words - Missão - Missão << Priest
    .turnin 8956 >>Entregue Anthion's Parting Words - Missão - Missão << Rogue
    .turnin 8958 >>Entregue Anthion's Parting Words - Missão - Missão << Warlock
    .turnin 8959 >>Entregue Anthion's Parting Words - Missão - Missão << Warrior
    .accept 8960 >>Aceite Bodley's Unfortunate Sina - Missão - Missão
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    >>Você precisará de |T132542:0|t[|cRXP_LOOT_Botas do Coração Selvagem|r], |T134588:0|t[|cRXP_LOOT_Kilt do Coração Selvagem|r] e |T135032:0|t[|cRXP_LOOT_Dragonas do Coração Selvagem|r] para entregar esta missão << Druid
    >>Você precisará de |T132588:0|t[|cRXP_LOOT_Botas do Espreitador de Feras|r], |T134583:0|t[|cRXP_LOOT_Calças do Espreitador de Feras|r] e |T135041:0|t[|cRXP_LOOT_Dragonas do Espreitador de Feras|r] para entregar esta missão << Hunter
    >>Você precisará de |T132536:0|t[|cRXP_LOOT_Botas do Magíster|r], |T134586:0|t[|cRXP_LOOT_Perneiras do Magíster|r] e |T135054:0|t[|cRXP_LOOT_Dragonas do Magíster|r] para entregar esta missão << Mage
    >>Você precisará de |T132539:0|t[|cRXP_LOOT_Sandálias do Devoto|r], |T134588:0|t[|cRXP_LOOT_Saia do Devoto|r] e |T135033:0|t[|cRXP_LOOT_Dragonas do Devoto|r] para entregar esta missão << Priest
    >>Você precisará de |T132542:0|t[|cRXP_LOOT_Botas da Arte Sombria|r], |T134582:0|t[|cRXP_LOOT_Calças da Arte Sombria|r] e |T135038:0|t[|cRXP_LOOT_Espaldares da Arte Sombria|r] para entregar esta missão << Rogue
    >>Para entregar esta missão, serão necessários |T132592:0|t[|cRXP_LOOT_Botas dos Elementos|r], |T134583:0|t[|cRXP_LOOT_Kilt dos Elementos|r] e  |T135060:0|t[|cRXP_LOOT_Brafoneiras dos Elementos|r] << Shaman
    >>Você precisará de |T132539:0|t[|cRXP_LOOT_Sandálias de Brumedo|r], |T134588:0|t[|cRXP_LOOT_Perneiras de Brumedo|r] e |T133732:0|t[|cRXP_LOOT_Dragonas de Brumedo|r] para entregar esta missão << Warlock
    >>Você precisará de |T132584:0|t[|cRXP_LOOT_Botas do Bravura|r], |T134584:0|t[|cRXP_LOOT_Coxotes do Bravura|r] e |T135061:0|t[|cRXP_LOOT_Espaldares do Bravura|r] para entregar esta missão << Warrior
    .collect 16670,1,8957,1 << Horde Shaman --Boots of Elements (x1)
    .collect 16668,1,8957,1 << Horde Shaman --Kilt of Elements (x1)
    .collect 16669,1,8957,1 << Horde Shaman --Pauldrons of Elements (x1)
    .collect 16715,1,9016,1 << Horde Druid --Wildheart Boots (x1)
    .collect 16719,1,9016,1 << Horde Druid --Wildheart Kilt (x1)
    .collect 16718,1,9016,1 << Horde Druid --Wildheart Spaulders (x1)
    .collect 16675,1,9017,1 << Horde Hunter --Beaststalker's Boots (x1)
    .collect 16678,1,9017,1 << Horde Hunter --Beaststalker's Pants (x1)
    .collect 16679,1,9017,1 << Horde Hunter --Beaststalker's Mantle (x1)
    .collect 16682,1,9018,1 << Horde Mage --Magister's Boots (x1)
    .collect 16687,1,9018,1 << Horde Mage --Magister's Leggings (x1)
    .collect 16689,1,9018,1 << Horde Mage --Magister's Mantle (x1)
    .collect 16691,1,9019,1 << Horde Priest --Devout Sandals (x1)
    .collect 16694,1,9019,1 << Horde Priest --Devout Skirt (x1)
    .collect 16695,1,9019,1 << Horde Priest --Devout Mantle (x1)
    .collect 16711,1,9020,1 << Horde Rogue --Shadowcraft Boots (x1)
    .collect 16709,1,9020,1 << Horde Rogue --Shadowcraft Pants (x1)
    .collect 16708,1,9020,1 << Horde Rogue --Shadowcraft Spaulders (x1)
    .collect 16704,1,9021,1 << Horde Warlock --Dreadmist Sandals (x1)
    .collect 16699,1,9021,1 << Horde Warlock --Dreadmist Leggings (x1)
    .collect 16701,1,9021,1 << Horde Warlock --Dreadmist Mantle (x1)
    .collect 16734,1,9022,1 << Horde Warrior --Boots of Valor (x1)
    .collect 16732,1,9022,1 << Horde Warrior --Legplates of Valor (x1)
    .collect 16733,1,9022,1 << Horde Warrior --Spaulders of Valor (x1)
    .turnin 8957 >>Entregue Anthion's Parting Words - Missão - Missão << Shaman
    .turnin 9016 >>Entregue Anthion's Parting Words - Missão - Missão << Druid
    .turnin 9017 >>Entregue Anthion's Parting Words - Missão - Missão << Hunter
    .turnin 9018 >>Entregue Anthion's Parting Words - Missão - Missão << Mage
    .turnin 9019 >>Entregue Anthion's Parting Words - Missão - Missão << Priest
    .turnin 9020 >>Entregue Anthion's Parting Words - Missão - Missão << Rogue
    .turnin 9021 >>Entregue Anthion's Parting Words - Missão - Missão << Warlock
    .turnin 9022 >>Entregue Anthion's Parting Words - Missão - Missão << Warrior
    .accept 8960 >>Aceite Bodley's Unfortunate Sina - Missão - Missão
    .target Mokvar

]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group RestedXP Guias de Fim de Jogo
#subgroup Guia do Traje do Coração Feral << Druid
#subgroup Guia da Armadura do Senhor das Feras << Hunter
#subgroup Guia do Set Sorcerer's << Mage
#subgroup Guia do Conjunto da Forja da Alma << Paladin
#subgroup Guia do Set Darkmantle << Rogue
#subgroup Guia do Set The Cinco Thunders << Shaman
#subgroup Guia do Set Deathmist << Warlock
#subgroup Guia do Set Heroísmo << Warrior
#subgroup Guia do Set Virtuous << Priest
#name Parte 4: Helm & Baú
#guideKind gearset
#guideIcon rxp-icon-quest


step
    #optional
    +|cRXP_WARN_Você deve completar a Parte 3: calças, ombros e botas antes de iniciar esta parte do guia|r
    .isQuestAvailable 8951 << Alliance Druid
    .isQuestAvailable 8952 << Alliance Hunter
    .isQuestAvailable 8953 << Alliance Mage
    .isQuestAvailable 8954 << Alliance Paladin
    .isQuestAvailable 8955 << Alliance Priest
    .isQuestAvailable 8956 << Alliance Rogue
    .isQuestAvailable 8958 << Alliance Warlock
    .isQuestAvailable 8959 << Alliance Warrior
    .isQuestAvailable 8957 << Horde Shaman
    .isQuestAvailable 9016 << Horde Druid
    .isQuestAvailable 9017 << Horde Hunter
    .isQuestAvailable 9018 << Horde Mage
    .isQuestAvailable 9019 << Horde Priest
    .isQuestAvailable 9020 << Horde Rogue
    .isQuestAvailable 9021 << Horde Warlock
    .isQuestAvailable 9022 << Horde Warrior
step
    >>Obtenha o |T133129:0|t[|cRXP_LOOT_Capucho do Coração Selvagem|r]. Ele cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Druid
    >>Obtenha o |T133126:0|t[|cRXP_LOOT_Casquete do Espreitador de Feras|r]. Ele cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Hunter
    >>Obtenha o |T133076:0|t[|cRXP_LOOT_Elmo da Forja de Luz|r]. Solto por |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Paladin
    >>Obtenha a |T132767:0|t[|cRXP_LOOT_Coroa do Devoto|r]. Solto por |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Priest
    >>Obtenha o |T133143:0|t[|cRXP_LOOT_Capuz da Arte Sombria|r]. Solto por |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Rogue
    >>Obtenha o |T133072:0|t[|cRXP_LOOT_Coifa dos Elementos|r]. Solto por |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Shaman
    >>Obtenha a |T133131:0|t[|cRXP_LOOT_Máscara de Brumedo|r]. Solto por |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Warlock
    >>Obtenha o |T133070:0|t[|cRXP_LOOT_Elmo do Bravura|r]. Solto por |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Warrior
    >>Obtenha a |T132768:0|t[|cRXP_LOOT_Coroa do Magíster|r]. Solto por |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Mage
    >>|cRXP_WARN_Como alternativa, compre-os de |cRXP_FRIENDLY_Pix Xizzix|r em Booty Bay em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Tarnished Inframina Real|r] << sod
    .collect 16727,1,9002,1 << Alliance Paladin --Lightforge Helm (x1)
    .collect 16720,1,8999,1 << Alliance Druid --Wildheart Cowl (x1)
    .collect 16677,1,9000,1 << Alliance Hunter --Beaststalker's Cap (x1)
    .collect 16693,1,9003,1 << Alliance Priest --Devout Crown (x1)
    .collect 16707,1,9004,1 << Alliance Rogue --Shadowcraft Cap (x1)
    .collect 16698,1,9005,1 << Alliance Warlock --Dreadmist Mask (x1)
    .collect 16731,1,9006,1 << Alliance Warrior --Helm of Valor (x1)
    .collect 16686,1,9001,1 << Alliance Mage --Magister's Crown (x1)
    .collect 16720,1,9007,1 << Horde Druid --Wildheart Cowl (x1)
    .collect 16677,1,9008,1 << Horde Hunter --Beaststalker's Cap (x1)
    .collect 16693,1,9009,1 << Horde Priest --Devout Crown (x1)
    .collect 16707,1,9010,1 << Horde Rogue --Shadowcraft Cap (x1)
    .collect 16667,1,9011,1 << Horde Shaman --Coif of Elements (x1)
    .collect 16698,1,9012,1 << Horde Warlock --Dreadmist Mask (x1)
    .collect 16731,1,9013,1 << Horde Warrior --Helm of Valor (x1)
    .collect 16686,1,9014,1 << Horde Mage --Magister's Crown (x1)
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
    >>Obtenha o |T132741:0|t[|cRXP_LOOT_Colete do Coração Selvagem|r]. Solto por |cRXP_ENEMY_General Drakkisath|r em |cFFfa9602Pico da Rocha Negra Superior|r << Druid
    >>Obtenha o |T132625:0|t[|cRXP_LOOT_Túnica do Espreitador de Feras|r]. Solto por |cRXP_ENEMY_General Drakkisath|r em |cFFfa9602Pico da Rocha Negra Superior|r << Hunter
    >>Obtenha o |T132738:0|t[|cRXP_LOOT_Peitoral da Forja de Luz|r]. Solto por |cRXP_ENEMY_General Drakkisath|r em |cFFfa9602Pico da Rocha Negra Superior|r << Paladin
    >>Obtenha a |T132652:0|t[|cRXP_LOOT_Veste do Devoto|r]. Solto por |cRXP_ENEMY_General Drakkisath|r em |cFFfa9602Pico da Rocha Negra Superior|r << Priest
    >>Obtenha a |T132722:0|t[|cRXP_LOOT_Túnica da Arte Sombria|r]. Ela cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Rogue
    >>Obtenha o |T132633:0|t[|cRXP_LOOT_Colete dos Elementos|r]. Solto por |cRXP_ENEMY_General Drakkisath|r em |cFFfa9602Pico da Rocha Negra Superior|r << Shaman
    >>Obtenha o |T132690:0|t[|cRXP_LOOT_Veste de Brumedo|r]. Solto por |cRXP_ENEMY_General Drakkisath|r em |cFFfa9602Pico da Rocha Negra Superior|r << Warlock
    >>Obtenha o |T132738:0|t[|cRXP_LOOT_Peitoral do Bravura|r]. Solto por |cRXP_ENEMY_General Drakkisath|r em |cFFfa9602Pico da Rocha Negra Superior|r << Warrior
    >>Obtenha as |T132666:0|t[|cRXP_LOOT_Vestes do Magíster|r]. Elas caem de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Mage
    >>|cRXP_WARN_Como alternativa, compre-os de |cRXP_FRIENDLY_Pix Xizzix|r em Booty Bay em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Tarnished Inframina Real|r] << sod
    .collect 16726,1,9002,1 << Alliance Paladin --Lightforge Breastplate (x1)
    .collect 16706,1,8999,1 << Alliance Druid --Wildheart Vest (x1)
    .collect 16674,1,9000,1 << Alliance Hunter --Beaststalker's Tunic (x1)
    .collect 16690,1,9003,1 << Alliance Priest --Devout Robe (x1)
    .collect 16721,1,9004,1 << Alliance Rogue --Shadowcraft Tunic (x1)
    .collect 16700,1,9005,1 << Alliance Warlock --Dreadmist Robe (x1)
    .collect 16730,1,9006,1 << Alliance Warrior --Breastplate of Valor (x1)
    .collect 16688,1,9001,1 << Alliance Mage --Magister's Robes (x1)
    .collect 16706,1,9007,1 << Horde Druid --Wildheart Vest (x1)
    .collect 16674,1,9008,1 << Horde Hunter --Beaststalker's Tunic (x1)
    .collect 16690,1,9009,1 << Horde Priest --Devout Robe (x1)
    .collect 16721,1,9010,1 << Horde Rogue --Shadowcraft Tunic (x1)
    .collect 16666,1,9011,1 << Horde Shaman --Vest of Elements (x1)
    .collect 16700,1,9012,1 << Horde Warlock --Dreadmist Robe (x1)
    .collect 16730,1,9013,1 << Horde Warrior --Breastplate of Valor (x1)
    .collect 16688,1,9014,1 << Horde Mage --Magister's Robes (x1)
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
    .zone Ironforge >>Vá para |cFFfa9602Ironforge|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .accept 8960 >>Aceite Bodley's Unfortunate Sina - Missão - Missão
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .accept 8960 >>Aceite Bodley's Unfortunate Sina - Missão - Missão
    .target Mokvar
step
    >>|cRXP_BUY_Coletar os itens seguintes|r:
    >>|cRXP_WARN_Pelo menos um|r |T132873:0|t[Grande Brilliant Shard]
    >>|cRXP_WARN_Um|r |T134821:0|t[Frasco de Poder Supremo]
    >>|cRXP_WARN_Compre-o no leilão se possível|r
    .collect 14344,1,8961,1 --Large Brilliant Shard (x1)
    .collect 13512,1,8994,1 --Flask of Supreme Power (x1)
step
    .reputation 529,honored >>|cRXP_WARN_Obtenha reputação Honrada com Aurora Argêntea|r
step << Alliance
    #completewith next
    .subzone 3197 >>Vá para Chillwind Camp em |cFFfa9602Terras Pestilentas Ocidentais|r
step << Alliance
    .goto Western Plaguelands,42.84,83.71
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Intendente Argênteo Centelhuz|r
    >>|cRXP_BUY_Compre um|r |T133879:0|t[Hallowed Braseiro] |cRXP_BUY_dela|r
    >>|cRXP_WARN_Isto custa 120 ouro|r
    .collect 22014,1,8961,1 --Hallowed Brazier (x1)
    .target Argent Quartermaster Lightspark
step << Horde
    #completewith next
    .subzone 2268 >>Viaje para Capela Esperança da Luz em |cFFfa9602Terras Pestilentas Orientais|r
step << Horde
    .goto Eastern Plaguelands,81.63,60.00
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Intendente Miranda Cerraculatra|r
    >>|cRXP_BUY_Compre um|r |T133879:0|t[Hallowed Braseiro] |cRXP_BUY_dela|r
    >>|cRXP_WARN_Isto custa 120 ouro|r
    .collect 22014,1,8961,1 --Hallowed Brazier (x1)
    .target Quartermaster Miranda Breechlock
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8960 >>Entregue O infeliz destino de Bodley
    .accept 8961 >>Aceite Três Reis das Chamas
    .target Bodley
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre em Pico da Rocha Negra Superior
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    >>Abate o |cRXP_ENEMY_Piroguarda Mirabrasa|r. Saque-o para o |cRXP_LOOT_Ember of Emberseer|r
    >>|cRXP_WARN_Este é o primeiro chefe em|r |cFFfa9602Pico da Rocha Negra Superior|r
    .complete 8961,2 --Ember of Emberseer (x1)
    .mob Pyroguard Emberseer
step
    #completewith next
    .goto Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entre no Abismo Rocha Negra
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
step
    >>Mate |cRXP_ENEMY_Lorde Incendius|r. Pegue a |cRXP_LOOT_Incendicita de Incendius|r
    .complete 8961,1 --Incendicite of Incendius (x1)
    .mob Lord Incendius
step
    #completewith DukeofCynders
    .zone Silithus >>Vá a |cFFfa9602Silithus|r
step
    #loop
    .goto 1451/1,1203.03,-7036.63,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,0--c:Silithus,20.47,86.11
    .goto 1451/1,1203.03,-7036.63,80,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,80,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,80,0--c:Silithus,20.47,86.11
    >>Abate os inimigos |cRXP_ENEMY_Crepúsculo|r em |cFFfa9602Silithus|r. Saque-os para obter |T132658:0|t[|cRXP_FRIENDLY_Sectário do Crepúsculo|r]
    >>|cRXP_WARN_Você vai precisar de múltiplos|r |T132658:0|t[|cRXP_FRIENDLY_Sectário do Crepúsculo|r] |cRXP_WARN_conjuntos. É recomendado que seu grupo tenha pelo menos 5 conjuntos|r
    >>|cRXP_WARN_Alternativamente, compre-os no leilão|r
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
step
    .reputation 609,friendly >>Obtenha uma reputação aliada com o Círculo Cenariano
    >>|cRXP_WARN_Mate os inimigos |cRXP_ENEMY_Crepúsculo|r ou complete missões do Círculo Cenariano em Silithus para obter reputação|r
step
    .goto 1451/1,843.90,-6838.02--c:Silithus,48.62,37.87
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Huum Juba Agreste|r
    .accept 8331 >>Aceite Aurel Folháurea
    .target Huum Wildmane
    .itemcount 20422,<1
step
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Aurel Folháurea|r
    .turnin 8331 >>Entregue Aurel Folháurea
    .accept 8332 >>Aceite Dukes of the Council
    .target Aurel Goldleaf
    .itemcount 20422,<1
step
    .goto 1451/1,1203.03,-7036.63--c:Silithus,38.31,46.42
    .goto 1451/1,1203.03,-7036.63,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,0--c:Silithus,20.47,86.11
    >>Vá até uma |cRXP_PICK_Pedra Eólica Menor|r em um dos três acampamentos |cRXP_ENEMY_do Crepúsculo|r. Os acampamentos estão marcados no mapa
    >>Evoque os |cRXP_ENEMY_Templários|r e mate-os. Pegue os |T133438:0|t[|cRXP_LOOT_Escudos Abissais|r]
    >>|cRXP_WARN_Você ou alguém no seu grupo deve equipar um|r |T132658:0|t[|cRXP_FRIENDLY_Crepúsculo Sectário|r] |cRXP_WARN_conjunto toda vez para invocar um|r |cRXP_ENEMY_Templário|r
    .collect 20513,3 --Abyssal Crest (x3)
    .itemcount 20422,<1
    .mob Earthen Templar
    .mob Crimson Templar
    .mob Hoary Templar
    .mob Azure Templar
step
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Aurel Folháurea|r
    .turnin 8332 >>Entregue Duques do Conselho
    .target Aurel Goldleaf
    .itemcount 20513,3
step
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Aurel Folháurea|r
    .turnin 8333 >>Entregue O medalhão de posto
    .target Aurel Goldleaf
    .itemcount 20513,3
step
    #label DukeofCynders
    .goto 1451/1,1225.33,-6999.23--c:Silithus,37.67,44.81
    .goto 1451/1,1225.33,-6999.23,0--c:Silithus,37.67,44.81
    .goto 1451/1,1675.72,-6717.46,0--c:Silithus,24.74,32.68
    .goto 1451/1,1936.97,-7927.01,0--c:Silithus,17.24,84.75
    >>Vá para uma |cRXP_PICK_Vento Pedra|r em um dos três acampamentos |cRXP_ENEMY_Crepúsculo|r. Eles estão marcados no seu mapa
    >>Evoque os |cRXP_ENEMY_Dukes|r até que o |cRXP_ENEMY_The Duque of Cynders|r apareça |cRXP_WARN_(25% de chance de aparição)|r. Mate-o e Saque-o pela |cRXP_LOOT_Brasa de Cynders|r
    >>|cRXP_WARN_Você ou alguém no seu grupo deve ter um|r |T133281:0|t[|cRXP_LOOT_Crepúsculo Sectário Medallion of Station - Missão - Missão|r] |cRXP_WARN_e deve equipar um|r |T132658:0|t[|cRXP_FRIENDLY_Crepúsculo Sectário|r] |cRXP_WARN_conjunto toda vez para invocar um novo|r |cRXP_ENEMY_Duque|r
    >>|cRXP_WARN_Se der azar, talvez seja preciso coletar mais|r |T133281:0|t[|cRXP_LOOT_Medalhões de Posto do Sectário do Crepúsculo|r] |cRXP_WARN_e|r |T132658:0|t[|cRXP_FRIENDLY_conjuntos de Sectário do Crepúsculo|r] |cRXP_WARN_para novas tentativas|r
    .complete 8961,3 --Cinder of Cynders (x1)
    .mob The Duke of Cynders
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8961 >>Entregue Três reis das chamas
    .acceptmultiple 8962,8963,8964,8965 >>Aceite Components of Importance - Missão - Missão
    .target Bodley
step
    #completewith next
    .subzone 2744 >>Voe para Hive'Regal em |cFFfa9602Silithus|r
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
    >>Mate os |cRXP_ENEMY_Hive'Regal|r inimigos (elite). Saqueie-os para obter |cRXP_LOOT_Druidical Remains|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8962,1 --Druidical Remains (x1)
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .isOnQuest 8962
step
    #completewith next
    .subzone 2249 >>Voe para Frostwhisper Engolir em |cFFfa9602Hibérnia|r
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
    >>Mate os |cRXP_ENEMY_Frostmaul Giants|r e os |cRXP_ENEMY_Frostmaul Preservers|r (elite). Saqueie-os para obter a |cRXP_LOOT_Starbreeze Village Relíquia|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8963,1 --Starbreeze Village Relic (x1)
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .isOnQuest 8963
step
    #completewith next
    .subzone 2266 >>Voe para Manopla de Tyr em |cFFfa9602Terras Pestilentas Orientais|r
    .isOnQuest 8964
step
    #loop
    .goto Eastern Plaguelands,84.17,83.38,0
    .goto Eastern Plaguelands,84.17,83.38,60,0
    .goto Eastern Plaguelands,86.39,84.86,20,0
    .goto Eastern Plaguelands,87.36,85.57,15,0
    .goto Eastern Plaguelands,85.23,86.80,30,0
    .goto Eastern Plaguelands,87.16,87.39,30,0
    .goto Eastern Plaguelands,86.36,82.80,30,0
    .goto Eastern Plaguelands,87.69,81.23,40,0
    >>Mate os |cRXP_ENEMY_Scarlet Praetorians|r (elite). Saqueie-os para obter a |cRXP_ENEMY_Brilliant Espada of Fanatismo|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8964,1 --Brilliant Sword of Zealotry (x1)
    .mob Scarlet Praetorian
    .isOnQuest 8964
step
    #completewith next
    .goto Hillsbrad Foothills,19.67,76.92
    .subzone 896 >>Viaje para Purgation Isle em |cFFfa9602Contraforte de Eira dos Montes|r
    .isOnQuest 8965
step
    #loop
    .goto Hillsbrad Foothills,15.72,81.41,0
    .goto Hillsbrad Foothills,19.67,76.92,30,0
    .goto Hillsbrad Foothills,15.50,77.64,30,0
    .goto Hillsbrad Foothills,13.16,81.53,30,0
    .goto Hillsbrad Foothills,14.53,84.33,30,0
    .goto Hillsbrad Foothills,16.14,84.13,30,0
    .goto Hillsbrad Foothills,16.84,81.48,30,0
    .goto Hillsbrad Foothills,15.72,81.41,40,0
    >>Abate |cRXP_ENEMY_Morto-vivo Fantasmas|r (élite) na ilha. Saque-os para |cRXP_LOOT_Alma Cinzas do Banido|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8965,1 --Soul Ashes of the Banished (x1)
    .mob Cursed Paladin
    .mob Writhing Mage
    .mob Condemned Acolyte
    .mob Condemned Monk
    .mob Cursed Justicar
    .isOnQuest 8965
step
    #completewith LeftPiecePU
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8962 >>Entregue Componentes de Importância
    .target Bodley
    .isQuestComplete 8962
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8963 >>Entregue Componentes de Importância
    .target Bodley
    .isQuestComplete 8963
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8964 >>Entregue Componentes de Importância
    .target Bodley
    .isQuestComplete 8964
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8965 >>Entregue Components of Importance - Missão - Missão - Missão
    .target Bodley
    .isQuestComplete 8965
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Aceite A Parte Esquerda do Amuleto do Lorde Valthalak - Missão
    .target Bodley
    .isQuestTurnedIn 8962
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Aceite A Parte Esquerda do Amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8963
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Aceite A Parte Esquerda do Amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8964
step
    #label LeftPiecePU
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Aceite A Parte Esquerda do Amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8965
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
    .isOnQuest 8966
step
    >>Mate |cRXP_ENEMY_Mor Casco Gris|r. Pegue dele a |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]
    .use 22049 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro do Chamamento] |cRXP_WARN_em quarto do|r |cRXP_ENEMY_Senhor da Guerra Voone|r |cRXP_WARN_para convocar|r |cRXP_ENEMY_Mor Casco Gris|r
    .complete 8966,1 --Mor Grayhoof Slain (x1)
    .complete 8966,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob War Master Voone
    .mob Mor Grayhoof
    .isOnQuest 8966
step
    #completewith next
    .zone Feralas >>Viaje para |cFFfa9602Feralas|r
    .subzoneskip 2557
    .isOnQuest 8967
step
    #completewith next
    .goto 1464/1,299.34,-3937.59,20 >>Entre na entrada oriental de Martelo do Gládio Cruel--c:Kalimdor,43.84,67.41
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
    .isOnQuest 8967
step
    >>Abate |cRXP_ENEMY_Isalien|r. Saque-a para o |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]
    .use 22050 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_Azzin, o Selvamorfo|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Isalien|r
    .complete 8967,1 --Isalien slain (x1)
    .complete 8967,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Alzzin the Wildshaper
    .mob Isalien
    .isOnQuest 8967
step
    #completewith next
    .zone Eastern Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Orientais|r
    .subzoneskip 2017
    .isOnQuest 8968
step
    #completewith next
    .goto Eastern Kingdoms,55.06,17.51
    .subzone 2017 >>Entre em Stratholme
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
    .isOnQuest 8968
step
    >>Abate |cRXP_ENEMY_Jil|r e |cRXP_ENEMY_Soeiro|r. Saque-os para o |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]
    .use 22051 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro do Chamamento] |cRXP_WARN_em quarto do|r |cRXP_ENEMY_Balnazzar|r |cRXP_WARN_para convocar|r |cRXP_ENEMY_Jil|r |cRXP_WARN_e|r |cRXP_ENEMY_Soeiro|r
    .complete 8968,1 --Jarien slain (x1)
    .complete 8968,2 --Sothos slain (x1)
    .complete 8968,3 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Balnazzara
    .mob Jarien
    .mob Sothos
    .isOnQuest 8968
step
    #completewith next
    .zone Western Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Ocidentais|r
    .subzoneskip 2057
    .isOnQuest 8969
step
    #completewith next
    .goto Eastern Kingdoms,52.75,26.41
    .subzone 2057 >>Entre em Scolomântia
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
    .isOnQuest 8969
step
    >>Mate |cRXP_ENEMY_Kormok|r. Pegue dele a |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]
    .use 22052 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro do Chamamento] |cRXP_WARN_em quarto do|r |cRXP_ENEMY_Ras Friomúrmuro|r |cRXP_WARN_para convocar|r |cRXP_ENEMY_Kormok|r
    .complete 8969,1 --Kormok slain (x1)
    .complete 8969,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Ras Frostwhisper
    .mob Kormok
    .isOnQuest 8969
step
    #completewith AlcazIslandPU
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8966 >>Entregue A Parte Esquerda do Amuleto do Lorde Valthalak
    .accept 8970 >>Aceite Eu Vejo a Ilha de Alcaz no Seu Futuro...
    .target Bodley
    .isQuestComplete 8966
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8967 >>Entregue A Parte Esquerda do Amuleto do Lorde Valthalak - Missão
    .accept 8970 >>Aceite Eu Vejo a Ilha de Alcaz no Seu Futuro...
    .target Bodley
    .isQuestComplete 8967
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8968 >>Entregue A Parte Esquerda do Amuleto do Lorde Valthalak
    .accept 8970 >>Aceite Eu Vejo a Ilha de Alcaz no Seu Futuro...
    .target Bodley
    .isQuestComplete 8968
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8969 >>Entregue A Parte Esquerda do Amuleto do Lorde Valthalak
    .accept 8970 >>Aceite Eu Vejo a Ilha de Alcaz no Seu Futuro...
    .target Bodley
    .isQuestComplete 8969
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Aceite Eu Vejo a Ilha de Alcaz no Seu Futuro...
    .target Bodley
    .isQuestTurnedIn 8966
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Aceite Eu Vejo a Ilha de Alcaz no Seu Futuro...
    .target Bodley
    .isQuestTurnedIn 8967
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Aceite Vejo a Ilha de Alcaz em Seu Futuro... - Missão
    .target Bodley
    .isQuestTurnedIn 8968
step
    #label AlcazIslandPU
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Aceite Eu Vejo a Ilha de Alcaz no Seu Futuro...
    .target Bodley
    .isQuestTurnedIn 8969
step
    #completewith next
    .goto Dustwallow Marsh,72.26,18.28
    .subzone 2079 >>Voe para Alcaz Ilha em |cFFfa9602Pântano Vadeoso|r
step
    #loop
    .goto Dustwallow Marsh,76.91,18.24,0
    .goto Dustwallow Marsh,74.38,17.99,50,0
    .goto Dustwallow Marsh,74.89,14.68,50,0
    .goto Dustwallow Marsh,74.38,17.99,50,0
    .goto Dustwallow Marsh,76.91,18.24,50,0
    .goto Dustwallow Marsh,76.56,22.15,50,0
    .goto Dustwallow Marsh,75.49,21.75,50,0
    >>Mate |cRXP_ENEMY_Strashaz Naga|r (elite). Saqueie-os para obter |cRXP_LOOT_Bloodkelp|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8970,1 --Bloodkelp (x20)
    .mob Strashaz Warrior
    .mob Strashaz Myrmidon
    .mob Strashaz Siren
    .mob Strashaz Sorceress
    .mob Strashaz Serpent Guard
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8970 >>Entregue I See Alcaz Ilha In Your Future... - Missão - Missão
    .target Bodley
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8985,8986,8987,8988 >>Aceite Mais Componentes de Importância - Missão - Missão
    .target Bodley
    .isQuestTurnedIn 8970
step
    #completewith next
    .subzone 2744 >>Voe para Hive'Regal em |cFFfa9602Silithus|r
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
    >>Mate os |cRXP_ENEMY_Hive'Regal|r inimigos (elite). Saqueie-os para obter |cRXP_LOOT_Druidical Remains|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8986,1 --Druidical Remains (x1)
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .isOnQuest 8986
step
    #completewith next
    .subzone 2249 >>Voe para Frostwhisper Engolir em |cFFfa9602Hibérnia|r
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
    >>Mate os |cRXP_ENEMY_Frostmaul Giants|r e os |cRXP_ENEMY_Frostmaul Preservers|r (elite). Saqueie-os para obter a |cRXP_LOOT_Starbreeze Village Relíquia|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8985,1 --Starbreeze Village Relic (x1)
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .isOnQuest 8985
step
    #completewith next
    .subzone 2266 >>Voe para Manopla de Tyr em |cFFfa9602Terras Pestilentas Orientais|r
    .isOnQuest 8987
step
    #loop
    .goto Eastern Plaguelands,84.17,83.38,0
    .goto Eastern Plaguelands,84.17,83.38,60,0
    .goto Eastern Plaguelands,86.39,84.86,20,0
    .goto Eastern Plaguelands,87.36,85.57,15,0
    .goto Eastern Plaguelands,85.23,86.80,30,0
    .goto Eastern Plaguelands,87.16,87.39,30,0
    .goto Eastern Plaguelands,86.36,82.80,30,0
    .goto Eastern Plaguelands,87.69,81.23,40,0
    >>Mate os |cRXP_ENEMY_Scarlet Praetorians|r (elite). Saqueie-os para obter a |cRXP_ENEMY_Brilliant Espada of Fanatismo|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8987,1 --Brilliant Sword of Zealotry (x1)
    .mob Scarlet Praetorian
    .isOnQuest 8987
step
    #completewith next
    .goto Hillsbrad Foothills,19.67,76.92
    .subzone 896 >>Viaje para Purgation Isle em |cFFfa9602Contraforte de Eira dos Montes|r
    .isOnQuest 8988
step
    #loop
    .goto Hillsbrad Foothills,15.72,81.41,0
    .goto Hillsbrad Foothills,19.67,76.92,30,0
    .goto Hillsbrad Foothills,15.50,77.64,30,0
    .goto Hillsbrad Foothills,13.16,81.53,30,0
    .goto Hillsbrad Foothills,14.53,84.33,30,0
    .goto Hillsbrad Foothills,16.14,84.13,30,0
    .goto Hillsbrad Foothills,16.84,81.48,30,0
    .goto Hillsbrad Foothills,15.72,81.41,40,0
    >>Mate os |cRXP_ENEMY_Undead Ghosts|r (élite) na ilha. Saqueie-os para |cRXP_LOOT_Soul Cinzas of the Banido|r
    >>|cRXP_WARN_Isto tem uma chance de queda muito baixa e pode levar bastante tempo. Recomenda-se farmear-los em um grupo de 5|r
    .complete 8988,1 --Soul Ashes of the Banished (x1)
    .mob Cursed Paladin
    .mob Writhing Mage
    .mob Condemned Acolyte
    .mob Condemned Monk
    .mob Cursed Justicar
    .isOnQuest 8988
step
    #completewith RightPiecePU
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8985 >>Entregue Mais Componentes de Importância
    .target Bodley
    .isQuestComplete 8985
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8986 >>Entregue Mais Componentes de Importância
    .target Bodley
    .isQuestComplete 8986
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8987 >>Entregue Mais Componentes de Importância
    .target Bodley
    .isQuestComplete 8987
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8988 >>Entregue Mais Componentes de Importância - Missão - Missão
    .target Bodley
    .isQuestComplete 8988
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Aceite A Parte Direita do Amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8985
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Aceite A Parte Direita do Amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8986
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Aceite A Parte Direita do Amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8987
step
    #label RightPiecePU
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Aceite A Parte Direita do Amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8988
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
    .isOnQuest 8989
step
    >>Mate |cRXP_ENEMY_Mor Casco Gris|r. Saque-o pelo |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r]
    .use 22049 >>|cRXP_WARN_Use the|r |T133881:0|t[Braseiro of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_War Master Voone's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Mor Casco Gris|r
    .complete 8989,1 --Mor Grayhoof Slain (x1)
    .collect 22046,1,8989,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob War Master Voone
    .mob Mor Grayhoof
    .isOnQuest 8989
step
    #optional
    .use 22046 >>|cRXP_WARN_Use the|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, |r|T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_and|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_to create|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    .complete 8989,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8989
step
    .use 22046 >>|cRXP_WARN_Use the|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, |r|T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_and|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_to create|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    >>|cRXP_WARN_Se perdeu a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, fale com|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_para obtê-la novamente|r
    .complete 8989,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,<1
    .isOnQuest 8989
step
    #completewith next
    .zone Feralas >>Viaje para |cFFfa9602Feralas|r
    .subzoneskip 2557
    .isOnQuest 8990
step
    #completewith next
    .goto 1464/1,299.34,-3937.59,20 >>Entre na entrada oriental de Martelo do Gládio Cruel--c:Kalimdor,43.84,67.41
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
    .isOnQuest 8990
step
    >>Mate |cRXP_ENEMY_Isalien|r. Saque-a pela |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r]
    .use 22050 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_Azzin, o Selvamorfo|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Isalien|r
    .complete 8990,1 --Isalien slain (x1)
    .collect 22046,1,8990,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Alzzin the Wildshaper
    .mob Isalien
    .isOnQuest 8990
step
    #optional
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, |r|T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    .complete 8990,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8990
step
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, |r|T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    >>|cRXP_WARN_Se perdeu a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, fale com|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_para obtê-la novamente|r
    .complete 8990,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,<1
    .isOnQuest 8990
step
    #completewith next
    .zone Eastern Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Orientais|r
    .subzoneskip 2017
    .isOnQuest 8991
step
    #completewith next
    .goto Eastern Kingdoms,55.06,17.51
    .subzone 2017 >>Entre em Stratholme
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
    .isOnQuest 8991
step
    >>Mate |cRXP_ENEMY_Jil|r e |cRXP_ENEMY_Soeiro|r. Saque-os pela |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r]
    .use 22051 >>|cRXP_WARN_Use the|r |T133881:0|t[Braseiro of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_Balnazzar's|r |cRXP_WARN_sala para invocar|r |cRXP_ENEMY_Jil|r |cRXP_WARN_and|r |cRXP_ENEMY_Soeiro|r
    .complete 8991,1 --Jarien slain (x1)
    .complete 8991,2 --Sothos slain (x1)
    .collect 22046,1,8991,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Balnazzara
    .mob Jarien
    .mob Sothos
    .isOnQuest 8991
step
    #optional
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, |r|T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    .complete 8991,3 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8991
step
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, |r|T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    >>|cRXP_WARN_Se perdeu a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, fale com|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_para obtê-la novamente|r
    .complete 8991,3 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,<1
    .isOnQuest 8991
step
    #completewith next
    .zone Western Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Ocidentais|r
    .subzoneskip 2057
    .isOnQuest 8992
step
    #completewith next
    .goto Eastern Kingdoms,52.75,26.41
    .subzone 2057 >>Entre em Scolomântia
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
    .isOnQuest 8992
step
    >>Mate |cRXP_ENEMY_Kormok|r. Saque-o pelo |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r]
    .use 22052 >>|cRXP_WARN_Use the|r |T133881:0|t[Braseiro of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_Ras Frostwhisper's|r |cRXP_WARN_sala para invocar|r |cRXP_ENEMY_Kormok|r
    .complete 8992,1 --Kormok slain (x1)
    .collect 22046,1,8992,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Ras Frostwhisper
    .mob Kormok
    .isOnQuest 8992
step
    #optional
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, |r|T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    .complete 8992,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8992
step
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, |r|T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    >>|cRXP_WARN_Se perdeu a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, fale com|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_para obtê-la novamente|r
    .complete 8992,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,<1
    .isOnQuest 8992
step
    #completewith FinalPrepPU
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8989 >>Entregue A Parte Direita do Amuleto do Lorde Valthalak
    .accept 8994 >>Aceite Preparativos Finais
    .target Bodley
    .isQuestComplete 8989
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8990 >>Entregue A Parte Direita do Amuleto do Lorde Valthalak
    .accept 8994 >>Aceite Preparativos Finais
    .target Bodley
    .isQuestComplete 8990
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8991 >>Entregue A Parte Direita do Amuleto do Lorde Valthalak
    .accept 8994 >>Aceite Preparativos Finais
    .target Bodley
    .isQuestComplete 8991
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8992 >>Entregue A Parte Direita do Amuleto do Lorde Valthalak
    .accept 8994 >>Aceite Preparativos Finais
    .target Bodley
    .isQuestComplete 8992
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Aceite Preparativos Finais
    .target Bodley
    .isQuestTurnedIn 8989
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Aceite Preparativos Finais
    .target Bodley
    .isQuestTurnedIn 8990
step
    #optional
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Aceite Preparativos Finais
    .target Bodley
    .isQuestTurnedIn 8991
step
    #label FinalPrepPU
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Aceite Preparativos Finais
    .target Bodley
    .isQuestTurnedIn 8992
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Tenha certeza de que tem um grupo pronto|r
step
    >>Mate os |cRXP_ENEMY_Orcs|r em Blackrock Spire. Saqueie os |cRXP_LOOT_Blackrock Bracers|r
    .complete 8994,1 --Blackrock Bracer (x40)
    --too many .mobs, would cause clutter
step
    >>|cRXP_BUY_Consiga um|r |T134821:0|t[Frasco de Poder Supremo]
    >>|cRXP_WARN_Compre-o no leilão se possível|r
    .collect 13512,1,8994,1 --Flask of Supreme Power (x1)
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8994 >>Entregue Preparativos Finais
    .accept 8995 >>Aceite Mea Culpa, Lorde Valthalak - Missão
    .target Bodley
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre em Pico da Rocha Negra Superior
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    .use 22048 >>Mate |cRXP_ENEMY_Lorde Valthalak|r. |cRXP_WARN_Depois use o|r |T133314:0|t[Amuleto do Lorde Valthalak] |cRXP_WARN_no cadáver dele|r
    .use 22056 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_A Fera|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Lorde Valthalak|r
    .complete 8995,1 --Lord Valthalak slain (x1)
    .complete 8995,2 --Lord Valthalak's Amulet (x1)
    .mob The Beast
    .mob Lord Valthalak
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Espírito de Lorde Valthalak|r que aparece
    .turnin 8995 >>Entregue Mea Culpa, Lorde Valthalak - Missão
    .accept 8996 >>Aceite Devolver para Bodley - Missão
    .target Spirit of Lord Valthalak
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8996 >>Entregue Fale novamente com Bodley
    .accept 8997 >>Aceite Volta ao Começo << Alliance
    .accept 8998 >>Aceite Trás para o Começo - Missão << Horde
    .target Bodley
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Ironforge|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .turnin 8997 >>Entregue Trás para o Começo - Missão
    .accept 8999 >>Aceite Salvando o Melhor para o Último << Druid
    .accept 9000 >>Aceite Salvando o Melhor para o Último << Hunter
    .accept 9001 >>Aceite Salvando o Melhor para o Último << Mage
    .accept 9002 >>Aceite Salvando o Melhor para o Último << Paladin
    .accept 9003 >>Aceite Salvando o Melhor para Último - Missão << Priest
    .accept 9004 >>Aceite Salvando o Melhor para o Último << Rogue
    .accept 9005 >>Aceite Salvando o Melhor para o Último << Warlock
    .accept 9006 >>Aceite Salvando o Melhor para o Último << Warrior
    .target Deliana
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    >>Para entregar esta missão, será preciso ter |T133129:0|t[|cRXP_LOOT_Capucho do Coração Selvagem|r] e |T132741:0|t[|cRXP_LOOT_Colete do Coração Selvagem|r] << Druid
    >>Você precisará de |T133126:0|t[|cRXP_LOOT_Casquete do Espreitador de Feras|r] e |T132625:0|t[|cRXP_LOOT_Túnica do Espreitador de Feras|r] para entregar esta missão <<  Hunter
    >>Você precisará de |T132768:0|t[|cRXP_LOOT_Coroa do Magíster|r] e |T132666:0|t[|cRXP_LOOT_Vestes do Magíster|r] para entregar esta missão << Mage
    >>Para entregar esta missão, será preciso ter |T133076:0|t[|cRXP_LOOT_Elmo da Forja de Luz|r] e |T132738:0|t[|cRXP_LOOT_Peitoral da Forja de Luz|r] << Paladin
    >>Você precisará de |T132767:0|t[|cRXP_LOOT_Coroa do Devoto|r] e |T132652:0|t[|cRXP_LOOT_Veste do Devoto|r] para entregar esta missão << Priest
    >>Você precisará de |T133143:0|t[|cRXP_LOOT_Capuz da Arte Sombria|r] e |T132722:0|t[|cRXP_LOOT_Túnica da Arte Sombria|r] para entregar esta missão << Rogue
    >>Você precisará de |T133131:0|t[|cRXP_LOOT_Máscara de Brumedo|r] e |T132690:0|t[|cRXP_LOOT_Veste de Brumedo|r] para entregar esta missão << Warlock
    >>Você precisará de |T133070:0|t[|cRXP_LOOT_Elmo do Bravura|r] e |T132738:0|t[|cRXP_LOOT_Peitoral do Bravura|r] para entregar esta missão << Warrior
    .collect 16720,1,8999,1 << Alliance Druid --Wildheart Cowl (x1)
    .collect 16677,1,9000,1 << Alliance Hunter --Beaststalker's Cap (x1)
    .collect 16686,1,9001,1 << Alliance Mage --Magister's Crown (x1)
    .collect 16727,1,9002,1 << Alliance Paladin --Lightforge Helm (x1)
    .collect 16693,1,9003,1 << Alliance Priest --Devout Crown (x1)
    .collect 16707,1,9004,1 << Alliance Rogue --Shadowcraft Cap (x1)
    .collect 16698,1,9005,1 << Alliance Warlock --Dreadmist Mask (x1)
    .collect 16731,1,9006,1 << Alliance Warrior --Helm of Valor (x1)
    .collect 16726,1,9002,1 << Alliance Paladin --Lightforge Breastplate (x1)
    .collect 16688,1,9001,1 << Alliance Mage --Magister's Robes (x1)
    .collect 16706,1,8999,1 << Alliance Druid --Wildheart Vest (x1)
    .collect 16674,1,9000,1 << Alliance Hunter --Beaststalker's Tunic (x1)
    .collect 16690,1,9003,1 << Alliance Priest --Devout Robe (x1)
    .collect 16721,1,9004,1 << Alliance Rogue --Shadowcraft Tunic (x1)
    .collect 16700,1,9005,1 << Alliance Warlock --Dreadmist Robe (x1)
    .collect 16730,1,9006,1 << Alliance Warrior --Breastplate of Valor (x1)
    .turnin 8999 >>Entregue Salvando the Best for Último - Missão << Druid
    .turnin 9000 >>Entregue Salvando the Best for Último - Missão << Hunter
    .turnin 9001 >>Entregue Salvando the Best for Último - Missão << Mage
    .turnin 9002 >>Entregue Salvando o Melhor para Último - Missão << Paladin
    .turnin 9003 >>Entregue Salvando the Best for Último - Missão << Priest
    .turnin 9004 >>Entregue Salvando the Best for Último - Missão << Rogue
    .turnin 9005 >>Entregue Salvando the Best for Último - Missão << Warlock
    .turnin 9006 >>Entregue Salvando the Best for Último - Missão << Warrior
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .turnin 8998 >>Entregue Trás to the Beginning - Missão
    .accept 9007 >>Aceite Salvando the Best for Último - Missão << Druid
    .accept 9008 >>Aceite Salvando the Best for Último - Missão << Hunter
    .accept 9009 >>Aceite Salvando the Best for Último - Missão << Priest
    .accept 9010 >>Aceite Salvando the Best for Último - Missão << Rogue
    .accept 9011 >>Aceite Salvando the Best for Último - Missão << Shaman
    .accept 9012 >>Aceite Salvando the Best for Último - Missão << Warlock
    .accept 9013 >>Aceite Salvando the Best for Último - Missão << Warrior
    .accept 9014 >>Aceite Salvando the Best for Último - Missão << Mage
    .target Mokvar
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    >>Para entregar esta missão, será preciso ter |T133129:0|t[|cRXP_LOOT_Capucho do Coração Selvagem|r] e |T132741:0|t[|cRXP_LOOT_Colete do Coração Selvagem|r] << Druid
    >>Você precisará de |T133126:0|t[|cRXP_LOOT_Casquete do Espreitador de Feras|r] e |T132625:0|t[|cRXP_LOOT_Túnica do Espreitador de Feras|r] para entregar esta missão <<  Hunter
    >>Você precisará de |T132768:0|t[|cRXP_LOOT_Coroa do Magíster|r] e |T132666:0|t[|cRXP_LOOT_Vestes do Magíster|r] para entregar esta missão << Mage
    >>Você precisará de |T132767:0|t[|cRXP_LOOT_Coroa do Devoto|r] e |T132652:0|t[|cRXP_LOOT_Veste do Devoto|r] para entregar esta missão << Priest
    >>Você precisará de |T133143:0|t[|cRXP_LOOT_Capuz da Arte Sombria|r] e |T132722:0|t[|cRXP_LOOT_Túnica da Arte Sombria|r] para entregar esta missão << Rogue
    >>Você precisará de |T133072:0|t[|cRXP_LOOT_Coifa dos Elementos|r] e |T132633:0|t[|cRXP_LOOT_Colete dos Elementos|r] para entregar essa missão << Shaman
    >>Você precisará de |T133131:0|t[|cRXP_LOOT_Máscara de Brumedo|r] e |T132690:0|t[|cRXP_LOOT_Veste de Brumedo|r] para entregar esta missão << Warlock
    >>Você precisará de |T133070:0|t[|cRXP_LOOT_Elmo do Bravura|r] e |T132738:0|t[|cRXP_LOOT_Peitoral do Bravura|r] para entregar esta missão << Warrior
    .collect 16720,1,9007,1 << Horde Druid --Wildheart Cowl (x1)
    .collect 16677,1,9008,1 << Horde Hunter --Beaststalker's Cap (x1)
    .collect 16693,1,9009,1 << Horde Priest --Devout Crown (x1)
    .collect 16707,1,9010,1 << Horde Rogue --Shadowcraft Cap (x1)
    .collect 16667,1,9011,1 << Horde Shaman --Coif of Elements (x1)
    .collect 16698,1,9012,1 << Horde Warlock --Dreadmist Mask (x1)
    .collect 16731,1,9013,1 << Horde Warrior --Helm of Valor (x1)
    .collect 16686,1,9014,1 << Horde Mage --Magister's Crown (x1)
    .collect 16706,1,9007,1 << Horde Druid --Wildheart Vest (x1)
    .collect 16674,1,9008,1 << Horde Hunter --Beaststalker's Tunic (x1)
    .collect 16690,1,9009,1 << Horde Priest --Devout Robe (x1)
    .collect 16721,1,9010,1 << Horde Rogue --Shadowcraft Tunic (x1)
    .collect 16666,1,9011,1 << Horde Shaman --Vest of Elements (x1)
    .collect 16700,1,9012,1 << Horde Warlock --Dreadmist Robe (x1)
    .collect 16730,1,9013,1 << Horde Warrior --Breastplate of Valor (x1)
    .collect 16688,1,9014,1 << Horde Mage --Magister's Robes (x1)
    .turnin 9007 >>Entregue Salvando the Best for Último - Missão << Druid
    .turnin 9008 >>Entregue Salvando the Best for Último - Missão << Hunter
    .turnin 9009 >>Entregue Salvando the Best for Último - Missão << Priest
    .turnin 9010 >>Entregue Salvando the Best for Último - Missão << Rogue
    .turnin 9011 >>Entregue Salvando the Best for Último - Missão << Shaman
    .turnin 9012 >>Entregue Salvando the Best for Último - Missão << Warlock
    .turnin 9013 >>Entregue Salvando the Best for Último - Missão << Warrior
    .turnin 9014 >>Entregue Salvando the Best for Último - Missão << Mage
    .target Mokvar

]])
