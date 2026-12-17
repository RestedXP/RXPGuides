if GetLocale() ~= "ptBR" then return end
RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group Guias de Fim de Jogo
#subgroup Guia do Traje do Coração Feral << Druid
#subgroup Guia da Armadura do Senhor das Feras << Hunter
#subgroup Guia do Conjunto do Feiticeiro << Mage
#subgroup Guia do Conjunto da Forja da Alma << Paladin
#subgroup Guia da Armadura do Manto Negro << Rogue
#subgroup Guia do Conjunto Os Cinco Trovões << Shaman
#subgroup Guia do Conjunto Bruma Mortal << Warlock
#subgroup Guia do Conjunto Heroísmo << Warrior
#subgroup Guia da Vestimenta do Virtuoso << Priest
#name Parte 1: Braçadeiras
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 2: Cinturão e luvas


step
    >>Obtenha as |T132608:0|t[|cRXP_LOOT_Braçadeiras do Coração Selvagem|r]. Este é um item que Vincula-se quando equipado |cFFfa9602Stratholme|r << Druid
    >>Obtenha |T132616:0|t[|cRXP_LOOT_Braceletes do Espreitador de Feras|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r e no |cFFfa9602Pico da Rocha Negra|r << Hunter
    >>Obtenha |T133365:0|t[|cRXP_LOOT_Braceletes do Magíster|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Mage
    >>Obtenha |T132613:0|t[|cRXP_LOOT_Braçadeiras da Forja de Luz|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha |T132520:0|t[|cRXP_LOOT_Braçadeiras do Devoto|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Priest
    >>Obtenha |T132606:0|t[|cRXP_LOOT_Braçadeiras da Arte Sombria|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Scolomântia|r << Rogue
    >>Obtenha |T132601:0|t[|cRXP_LOOT_Braceletes dos Elementos|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Shaman
    >>Obtenha |T132612:0|t[|cRXP_LOOT_Braçadeiras de Brumedo|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Warlock
    >>Obtenha |T132617:0|t[|cRXP_LOOT_Braçadeiras do Valor|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Warrior
    >>|cRXP_WARN_Alternativamente, compre-os do Auction House|r << !sod
    >>|cRXP_WARN_Como alternativa, compre-os na Casa de Leilões ou com |cRXP_FRIENDLY_Pix Xizzix|r na Angra do Butim, em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Real da Inframina Desgastado|r] << sod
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
    .zone Ironforge >>Vá para |cFFfa9602Altaforja|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .accept 84147 >>Aceite Uma proposta honesta << Druid
    .accept 84148 >>Aceite Uma proposta honesta << Hunter
    .accept 84149 >>Aceite Uma proposta honesta << Mage
    .accept 84150 >>Aceite Uma proposta honesta << Paladin
    .accept 84151 >>Aceite Uma proposta honesta << Priest
    .accept 84152 >>Aceite Uma proposta honesta << Rogue
    .accept 84153 >>Aceite Uma proposta honesta << Warlock
    .accept 84154 >>Aceite Uma proposta honesta << Warrior
    .accept 97447 >>Aceite Uma proposta honesta << Shaman
    .target Deliana
step << Alliance
    #completewith next
    .zone Winterspring >>Vá para |cFFfa9602Hibérnia|r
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
    .zone Ironforge >>Vá para |cFFfa9602Altaforja|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132608:0|t[|cRXP_LOOT_Braçadeiras do Coração Selvagem|r] |cRXP_WARN_para entregar esta missão|r << Druid
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132616:0|t[|cRXP_LOOT_Braceletes do Espreitador de Feras|r] |cRXP_WARN_para entregar esta missão|r << Hunter
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T133365:0|t[|cRXP_LOOT_Braceletes do Magíster|r] |cRXP_WARN_para entregar esta missão|r << Mage
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132613:0|t[|cRXP_LOOT_Braçadeiras da Forja de Luz|r] |cRXP_WARN_para entregar esta missão|r << Paladin
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132520:0|t[|cRXP_LOOT_Braçadeiras do Devoto|r] |cRXP_WARN_para entregar esta missão|r << Priest
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132606:0|t[|cRXP_LOOT_Braçadeiras da Arte Sombria|r] |cRXP_WARN_para entregar esta missão|r << Rogue
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132612:0|t[|cRXP_LOOT_Braçadeiras de Brumedo|r] |cRXP_WARN_para entregar esta missão|r << Warlock
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132617:0|t[|cRXP_LOOT_Braçadeiras do Valor|r] |cRXP_WARN_para entregar esta missão|r << Warrior
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132601:0|t[|cRXP_LOOT_Braceletes dos Elementos|r] |cRXP_WARN_para entregar esta missão|r << Shaman
    .collect 16714,1,84147,1 << Druid --Wildheart Bracers (x1)
    .collect 16681,1,84148,1 << Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,84149,1 << Mage --Magister's Bindings (x1)
    .collect 16722,1,84150,1 << Paladin --Lightforge Bracers (x1)
    .collect 16697,1,84151,1 << Priest --Devout Bracers (x1)
    .collect 16710,1,84152,1 << Rogue --Shadowcraft Bracers (x1)
    .collect 16703,1,84153,1 << Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,84154,1 << Warrior --Bracers of Valor (x1)
    .collect 16671,1,97447,1 << Shaman --Bindings of Elements (x1)
    .turnin 84147 >>Entregue Uma proposta honesta << Druid
    .turnin 84148 >>Entregue Uma proposta honesta << Hunter
    .turnin 84149 >>Entregue Uma proposta honesta << Mage
    .turnin 84150 >>Entregue Uma proposta honesta << Paladin
    .turnin 84151 >>Entregue Uma proposta honesta << Priest
    .turnin 84152 >>Entregue Uma proposta honesta << Rogue
    .turnin 84153 >>Entregue Uma proposta honesta << Warlock
    .turnin 84154 >>Entregue Uma proposta honesta << Warrior
    .turnin 97447 >>Entregue Uma proposta honesta << Shaman
    .accept 8922 >>Aceite Um dispositivo sobrenatural
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .accept 84155 >>Aceite Uma proposta honesta << Druid
    .accept 84156 >>Aceite Uma proposta honesta << Hunter
    .accept 84157 >>Aceite Uma proposta honesta << Mage
    .accept 84158 >>Aceite Uma proposta honesta << Priest
    .accept 84159 >>Aceite Uma proposta honesta << Rogue
    .accept 84160 >>Aceite Uma proposta honesta << Shaman
    .accept 84161 >>Aceite Uma proposta honesta << Warlock
    .accept 84162 >>Aceite Uma proposta honesta << Warrior
    .accept 97411 >>Aceite Uma proposta honesta << Paladin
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
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132608:0|t[|cRXP_LOOT_Braçadeiras do Coração Selvagem|r] |cRXP_WARN_para entregar esta missão|r << Druid
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132616:0|t[|cRXP_LOOT_Braceletes do Espreitador de Feras|r] |cRXP_WARN_para entregar esta missão|r << Hunter
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T133365:0|t[|cRXP_LOOT_Braceletes do Magíster|r] |cRXP_WARN_para entregar esta missão|r << Mage
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132520:0|t[|cRXP_LOOT_Braçadeiras do Devoto|r] |cRXP_WARN_para entregar esta missão|r << Priest
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132606:0|t[|cRXP_LOOT_Braçadeiras da Arte Sombria|r] |cRXP_WARN_para entregar esta missão|r << Rogue
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132601:0|t[|cRXP_LOOT_Braceletes dos Elementos|r] |cRXP_WARN_para entregar esta missão|r << Shaman
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132612:0|t[|cRXP_LOOT_Braçadeiras de Brumedo|r] |cRXP_WARN_para entregar esta missão|r << Warlock
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132617:0|t[|cRXP_LOOT_Braçadeiras do Valor|r] |cRXP_WARN_para entregar esta missão|r << Warrior
    >>|cRXP_WARN_Serão necessárias 20 moedas de ouro e|r |T132613:0|t[|cRXP_LOOT_Braçadeiras da Forja de Luz|r] |cRXP_WARN_para entregar esta missão|r << Paladin
    .collect 16714,1,84155,1 << Druid --Wildheart Bracers (x1)
    .collect 16681,1,84156,1 << Hunter --Beaststalker's Bindings (x1)
    .collect 16683,1,84157,1 << Mage --Magister's Bindings (x1)
    .collect 16697,1,84158,1 << Priest --Devout Bracers (x1)
    .collect 16710,1,84159,1 << Rogue --Shadowcraft Bracers (x1)
    .collect 16671,1,84160,1 << Shaman --Bindings of Elements (x1)
    .collect 16703,1,84161,1 << Warlock --Dreadmist Bracers (x1)
    .collect 16735,1,84162,1 << Warrior --Bracers of Valor (x1)
    .collect 16722,1,97411,1 << Paladin --Lightforge Bracers (x1)
    .turnin 84155 >>Entregue Uma proposta honesta << Druid
    .turnin 84156 >>Entregue Uma proposta honesta << Hunter
    .turnin 84157 >>Entregue Uma proposta honesta << Mage
    .turnin 84158 >>Entregue Uma proposta honesta << Priest
    .turnin 84159 >>Entregue Uma proposta honesta << Rogue
    .turnin 84160 >>Entregue Uma proposta honesta << Shaman
    .turnin 84161 >>Entregue Uma proposta honesta << Warlock
    .turnin 84162 >>Entregue Uma proposta honesta << Warrior
    .turnin 97411 >>Entregue Uma proposta honesta << Paladin
    .accept 8923 >>Aceite Um dispositivo sobrenatural
    .target Mokvar

    ]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group Guias de Fim de Jogo
#subgroup Guia do Traje do Coração Feral << Druid
#subgroup Guia da Armadura do Senhor das Feras << Hunter
#subgroup Guia do Conjunto do Feiticeiro << Mage
#subgroup Guia do Conjunto da Forja da Alma << Paladin
#subgroup Guia da Armadura do Manto Negro << Rogue
#subgroup Guia do Conjunto Os Cinco Trovões << Shaman
#subgroup Guia do Conjunto Bruma Mortal << Warlock
#subgroup Guia do Conjunto Heroísmo << Warrior
#subgroup Guia da Vestimenta do Virtuoso << Priest
#name Parte 2: Cinturão e luvas
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 3: Calças, ombreiras e botas


step
    #optional
    +|cRXP_WARN_Conclua a Parte 1: Braçadeiras antes de iniciar esta parte do guia|r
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
    >>Obtenha |T132504:0|t[|cRXP_LOOT_Cinto do Coração Selvagem|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Scolomântia|r e no |cFFfa9602Pico da Rocha Negra|r << Druid
    >>Obtenha |T132517:0|t[|cRXP_LOOT_Cinto do Espreitador de Feras|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Hunter
    >>Obtenha |T132497:0|t[|cRXP_LOOT_Cinto do Magíster|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r e no |cFFfa9602Pico da Rocha Negra|r << Mage
    >>Obtenha |T132500:0|t[|cRXP_LOOT_Cinto da Forja de Luz|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha |T132499:0|t[|cRXP_LOOT_Cinto do Devoto|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Priest
    >>Obtenha |T132492:0|t[|cRXP_LOOT_Cinto da Arte Sombria|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Rogue
    >>Obtenha |T132505:0|t[|cRXP_LOOT_Cordão dos Elementos|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Shaman
    >>Obtenha |T132501:0|t[|cRXP_LOOT_Cinto de Brumedo|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Warlock
    >>Obtenha |T132523:0|t[|cRXP_LOOT_Cinto do Valor|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r e em |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Alternativamente, compre-os do Auction House|r << !sod
    >>|cRXP_WARN_Como alternativa, compre-os na Casa de Leilões ou com |cRXP_FRIENDLY_Pix Xizzix|r na Angra do Butim, em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Real da Inframina Desgastado|r] << sod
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
    >>Obtenha |T132951:0|t[|cRXP_LOOT_Luvas do Coração Selvagem|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Druid
    >>Obtenha |T132944:0|t[|cRXP_LOOT_Luvas do Espreitador de Feras|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Hunter
    >>Obtenha |T132951:0|t[|cRXP_LOOT_Luvas do Magíster|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Scolomântia|r << Mage
    >>Obtenha |T132953:0|t[|cRXP_LOOT_Manoplas da Forja de Luz|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha |T132948:0|t[|cRXP_LOOT_Luvas do Devoto|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Priest
    >>Obtenha |T132958:0|t[|cRXP_LOOT_Luvas da Arte Sombria|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra|r << Rogue
    >>Obtenha |T132945:0|t[|cRXP_LOOT_Manoplas dos Elementos|r]. O item vincula-se ao equipar e pode cair no |cFFfa9602Pico da Rocha Negra Superior|r << Shaman
    >>Obtenha |T132966:0|t[|cRXP_LOOT_Guarda-braços de Brumedo|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Scolomântia|r << Warlock
    >>Obtenha |T132960:0|t[|cRXP_LOOT_Manoplas do Valor|r]. O item vincula-se ao equipar e pode cair em |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Alternativamente, compre-os do Auction House|r << !sod
    >>|cRXP_WARN_Como alternativa, compre-os na Casa de Leilões ou com |cRXP_FRIENDLY_Pix Xizzix|r na Angra do Butim, em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Real da Inframina Desgastado|r] << sod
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
    >>|cRXP_BUY_Colete os seguintes itens|r:
    >>|T133001:0|t[Conversores Delicados de Arcanita] |cRXP_WARN_são fabricados por engenheiros|r
    >>|T132864:0|t[|cRXP_FRIENDLY_Essências Eternas Maiores|r] |cRXP_WARN_são obtidas por encantadores|r
    >>|T134848:0|t[Óleo de Petrescama] |cRXP_WARN_é produzido por alquimistas|r
    >>|T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_é fabricado por engenheiros|r
    >>|cRXP_WARN_Compre-os na Casa de Leilões, se possível|r
    .collect 16006,1,8921,1 --Delicate Arcanite Converter (x1)
    .collect 16203,4,8921,1 --Greater Eternal Essence (x4)
    .collect 13423,10,8921,1 --Stonescale Oil (x10)
    .collect 9061,6,8924,1 --Goblin Rocket Fuel (x6)
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Altaforja|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .accept 8922 >>Aceite Um dispositivo sobrenatural
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .accept 8923 >>Aceite Um dispositivo sobrenatural
    .target Mokvar
step
    #completewith next
    .subzone 976 >>Vá para Geringontzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    .turnin 8922 >>Entregue Um dispositivo sobrenatural << Alliance
    .turnin 8923 >>Entregue Um dispositivo sobrenatural << Horde
    .accept 8921 >>Aceite O destilador ectoplásmico
    .target Mux Manascrambler
step
    #completewith next
    .zone Burning Steppes >>Vá às |cFFfa9602Estepes Ardentes|r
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
    >>Pegue |cRXP_LOOT_Cinza Vulcânica|r no chão
    >>|cRXP_WARN_Parecem grandes montes de terra cinzenta e ficam principalmente no norte das Estepes Ardentes, entre as poças e os rios de lava|r
    .collect 22338,25,8921,1 --Volcanic Ash (x25)
step
    >>|cRXP_BUY_Colete os seguintes itens|r:
    >>|T133001:0|t[Conversores Delicados de Arcanita] |cRXP_WARN_são fabricados por engenheiros|r
    >>|T132864:0|t[|cRXP_FRIENDLY_Essências Eternas Maiores|r] |cRXP_WARN_são obtidas por encantadores|r
    >>|T134848:0|t[Óleo de Petrescama] |cRXP_WARN_é produzido por alquimistas|r
    >>|T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_é fabricado por engenheiros|r
    >>|cRXP_WARN_Compre-os na Casa de Leilões, se possível|r
    .collect 16006,1,8921,1 --Delicate Arcanite Converter (x1)
    .collect 16203,4,8921,1 --Greater Eternal Essence (x4)
    .collect 13423,10,8921,1 --Stonescale Oil (x10)
    .collect 9061,6,8924,1 --Goblin Rocket Fuel (x6)
step
    #completewith next
    .subzone 976 >>Vá para Geringontzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    >>|cRXP_WARN_Serão necessárias 40 moedas de ouro para entregar esta missão|r
    .turnin 8921 >>Entregue O destilador ectoplásmico
    .accept 8924 >>Aceite Em busca de ectoplasma
    .target Mux Manascrambler
step
    #optional
    >>|cRXP_WARN_Consiga pelo menos 3|r |T132621:0|t[Combustível de Foguete Goblínico]|cRXP_WARN_. Engenheiros fabricam esse item|r
    >>|cRXP_WARN_Compre-os na Casa de Leilões, se possível|r
    .collect 9061,3,8924,1 --Goblin Rocket Fuel (x3)
step
    #completewith next
    .subzone 2738 >>Vá para a Vila do Vento Sul em |cFFfa9602Silithus|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloque o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_no chão. Ele dura 5 minutos|r
    .use 21946 >>|cRXP_WARN_É preciso 1|r |T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_a cada uso do|r |T133882:0|t[Destilador Ectoplásmico]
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
    >>Mate |cRXP_ENEMY_Druidas Torturados|r e |cRXP_ENEMY_Sentinelas Torturadas|r. Pegue deles |cRXP_LOOT_Ectoplasmas Chamuscados|r
    >>|cRXP_WARN_Atraia-os até o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_enquanto os mata|r
    .complete 8924,1 --Scorched Ectoplasm (x12)
	.mob Tortured Druid
	.mob Tortured Sentinel
step
    #completewith next
    .zone Winterspring >>Vá para |cFFfa9602Hibérnia|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloque o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_no chão. Ele dura 5 minutos|r
    .use 21946 >>|cRXP_WARN_É preciso 1|r |T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_a cada uso do|r |T133882:0|t[Destilador Ectoplásmico]
step
    #loop
    .goto 1452/1,-4251.49,6478.59,0--c:Winterspring,55.42,43.41
    .goto 1452/1,-4100.26,6459.19,0--c:Winterspring,53.29,43.82
    .goto 1452/1,-4051.27,6612.07,0--c:Winterspring,52.60,40.59
    .goto 1452/1,-4251.49,6478.59,50,0--c:Winterspring,55.42,43.41
    .goto 1452/1,-4100.26,6459.19,50,0--c:Winterspring,53.29,43.82
    .goto 1452/1,-4051.27,6612.07,50,0--c:Winterspring,52.60,40.59
    >>Mate |cRXP_ENEMY_Altaneiros Sofredores|r e |cRXP_ENEMY_Altaneiros Angustiados|r. Pegue deles |cRXP_LOOT_Ectoplasmas Congelados|r
    >>|cRXP_WARN_Atraia-os até o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_enquanto os mata|r
    .complete 8924,2 --Frozen Ectoplasm (x12)
    .mob Suffering Highborne
    .mob Anguished Highborne
step
    #completewith FelElemRod
    .subzone 2256 >>Vá para a Garganta do Sussurro Sombrio em |cFFfa9602Hibérnia|r
step
    #hardcore
    #completewith next
    +|cRXP_WARN_Cuidado! Há inimigos de nível 60 no caminho até|r |cRXP_FRIENDLY_Vi'el|r|cRXP_WARN_. Evite-os sempre que possível|r
step
    #label FelElemRod
    .goto 1452/1,-4496.44,4822.40--c:Winterspring,58.87,78.40
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Vi'el|r
    >>|cRXP_BUY_Compre um|r |T135155:0|t[|cRXP_LOOT_Bastão de Elemental Vil|r] |cRXP_BUY_com ele|r
    >>|cRXP_WARN_Isso custará 40 moedas de ouro|r
    .collect 21939,1,8928,1 --Fel Elemental Rod (x1)
    .target Vi'el
step
    #optional
    >>|cRXP_WARN_Consiga pelo menos 2|r |T132621:0|t[Combustível de Foguete Goblínico]|cRXP_WARN_. Engenheiros fabricam esse item|r
    >>|cRXP_WARN_Compre-os na Casa de Leilões, se possível|r
    .collect 9061,2,8924,1 --Goblin Rocket Fuel (x2)
step
    #completewith next
    .subzone 2264 >>Vá para o Cruzamento de Corin nas |cFFfa9602Terras Pestilentas Orientais|r
step
    #completewith next
    .cast 27433 >>|cRXP_WARN_Coloque o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_no chão. Ele dura 5 minutos|r
    .use 21946 >>|cRXP_WARN_É preciso 1|r |T132621:0|t[Combustível de Foguete Goblínico] |cRXP_WARN_a cada uso do|r |T133882:0|t[Destilador Ectoplásmico]
step
    #loop
    .goto 1423/0,-4533.85,2061.53,0--c:Eastern Plaguelands,60.67,67.35
    .goto 1423/0,-4533.85,2061.53,50,0--c:Eastern Plaguelands,60.67,67.35
    .goto 1423/0,-4451.79,1980.22,50,0--c:Eastern Plaguelands,58.55,70.50
    >>Mate |cRXP_ENEMY_Serviçais Evanescentes|r e |cRXP_ENEMY_Guinchas Odiosas|r. Pegue deles |cRXP_LOOT_Ectoplasmas Estáveis|r
    >>|cRXP_WARN_Atraia-os até o|r |T133882:0|t[Destilador Ectoplásmico] |cRXP_WARN_enquanto os mata|r
    .complete 8924,3 --Stable Ectoplasm (x12)
    .mob Unseen Servant
    .mob Hate Shrieker
step
    #completewith next
    .subzone 976 >>Vá para Geringontzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    .turnin 8924 >>Entregue Em busca de ectoplasma
    .accept 8925 >>Aceite Fonte de energia portátil
    .target Mux Manascrambler
step
    #completewith next
    .zone Burning Steppes >>Vá às |cFFfa9602Estepes Ardentes|r
step
    .goto 1428/0,-1303.01,-8158.19--c:Burning Steppes,35.38,57.73
    >>Mate |cRXP_ENEMY_Bokk, Senhor do Magma|r. Pegue dele |cRXP_LOOT_Núcleo de Magma|r
    .complete 8925,1 --Magma Core (x1)
    .mob Magma Lord Bokk
step
    #completewith next
    .subzone 976 >>Vá para Geringontzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    .turnin 8925 >>Entregue Fonte de energia portátil
    .accept 8928 >>Aceite Comerciante ardiloso
    .target Mux Manascrambler
step
    #optional
    #completewith FelElemRod2
    .subzone 2256 >>Vá para a Garganta do Sussurro Sombrio em |cFFfa9602Hibérnia|r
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
    >>|cRXP_BUY_Compre um|r |T135155:0|t[|cRXP_LOOT_Bastão de Elemental Vil|r] |cRXP_BUY_com ele|r
    >>|cRXP_WARN_Isso custará 40 moedas de ouro|r
    .collect 21939,1,8928,1 --Fel Elemental Rod (x1)
    .target Vi'el
step
    #optional
    #completewith next
    .subzone 976 >>Vá para Geringontzan em |cFFfa9602Tanaris|r
    .zoneskip Winterspring,1
step
    .goto 1446/1,-3839.18,-7127.58--c:Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mux Zoamana|r
    .turnin 8928 >>Entregue Comerciante ardiloso
    .accept 8977 >>Aceite Fale novamente com Deliana << Alliance
    .accept 8978 >>Aceite Fale novamente com Mokvar << Horde
    .target Mux Manascrambler
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Altaforja|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .turnin 8977 >>Entregue Fale novamente com Deliana
    .accept 84163 >>Aceite Recompensa justa << Druid
    .accept 84164 >>Aceite Recompensa justa << Hunter
    .accept 84165 >>Aceite Recompensa justa << Mage
    .accept 84166 >>Aceite Recompensa justa << Paladin
    .accept 84167 >>Aceite Recompensa justa << Priest
    .accept 84168 >>Aceite Recompensa justa << Rogue
    .accept 84169 >>Aceite Recompensa justa << Warlock
    .accept 84170 >>Aceite Recompensa justa << Warrior
    .accept 97448 >>Aceite Recompensa justa << Shaman
    .target Deliana
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    >>Para entregar esta missão, é preciso ter |T132504:0|t[|cRXP_LOOT_Cinto do Coração Selvagem|r] e |T132951:0|t[|cRXP_LOOT_Luvas do Coração Selvagem|r] << Druid
    >>Para entregar esta missão, é preciso ter |T132517:0|t[|cRXP_LOOT_Cinto do Espreitador de Feras|r] e |T132944:0|t[|cRXP_LOOT_Luvas do Espreitador de Feras|r] << Hunter
    >>Para entregar esta missão, é preciso ter |T132497:0|t[|cRXP_LOOT_Cinto do Magíster|r] e |T132951:0|t[|cRXP_LOOT_Luvas do Magíster|r] << Mage
    >>Para entregar esta missão, é preciso ter |T132500:0|t[|cRXP_LOOT_Cinto da Forja de Luz|r] e |T132953:0|t[|cRXP_LOOT_Manoplas da Forja de Luz|r] << Paladin
    >>Para entregar esta missão, é preciso ter |T132499:0|t[|cRXP_LOOT_Cinto do Devoto|r] e |T132948:0|t[|cRXP_LOOT_Luvas do Devoto|r] << Priest
    >>Para entregar esta missão, é preciso ter |T132492:0|t[|cRXP_LOOT_Cinto da Arte Sombria|r] e |T132958:0|t[|cRXP_LOOT_Luvas da Arte Sombria|r] << Rogue
    >>Para entregar esta missão, é preciso ter |T132501:0|t[|cRXP_LOOT_Cinto de Brumedo|r] e |T132966:0|t[|cRXP_LOOT_Guarda-braços de Brumedo|r] << Warlock
    >>Você precisará de |T132523:0|t[|cRXP_LOOT_Cinto do Bravura|r] e |T132960:0|t[|cRXP_LOOT_Manoplas do Bravura|r] para entregar esta missão << Warrior
    >>Para entregar esta missão, será preciso ter |T132505:0|t[|cRXP_LOOT_Cordão dos Elementos|r] e |T132945:0|t[|cRXP_LOOT_Manoplas dos Elementos|r] << Shaman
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
    .turnin 84163 >>Entregue Recompensa justa << Druid
    .turnin 84164 >>Entregue Recompensa justa << Hunter
    .turnin 84165 >>Entregue Recompensa justa << Mage
    .turnin 84166 >>Entregue Recompensa justa << Paladin
    .turnin 84167 >>Entregue Recompensa justa << Priest
    .turnin 84168 >>Entregue Recompensa justa << Rogue
    .turnin 84169 >>Entregue Recompensa justa << Warlock
    .turnin 84170 >>Entregue Recompensa justa << Warrior
    .turnin 97448 >>Entregue Recompensa justa << Shaman
    .accept 8929 >>Aceite À procura de Anthion
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .turnin 8978 >>Entregue Fale novamente com Mokvar
    .accept 84171 >>Aceite Recompensa justa << Druid
    .accept 84172 >>Aceite Recompensa justa << Hunter
    .accept 84173 >>Aceite Recompensa justa << Mage
    .accept 84174 >>Aceite Recompensa justa << Priest
    .accept 84175 >>Aceite Recompensa justa << Rogue
    .accept 84176 >>Aceite Recompensa justa << Shaman
    .accept 84177 >>Aceite Recompensa justa << Warlock
    .accept 84178 >>Aceite Recompensa justa << Warrior
    .accept 97412 >>Aceite Recompensa justa << Paladin
    .target Mokvar
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    >>Para entregar esta missão, é preciso ter |T132504:0|t[|cRXP_LOOT_Cinto do Coração Selvagem|r] e |T132951:0|t[|cRXP_LOOT_Luvas do Coração Selvagem|r] << Druid
    >>Para entregar esta missão, é preciso ter |T132517:0|t[|cRXP_LOOT_Cinto do Espreitador de Feras|r] e |T132944:0|t[|cRXP_LOOT_Luvas do Espreitador de Feras|r] << Hunter
    >>Para entregar esta missão, é preciso ter |T132497:0|t[|cRXP_LOOT_Cinto do Magíster|r] e |T132951:0|t[|cRXP_LOOT_Luvas do Magíster|r] << Mage
    >>Para entregar esta missão, é preciso ter |T132499:0|t[|cRXP_LOOT_Cinto do Devoto|r] e |T132948:0|t[|cRXP_LOOT_Luvas do Devoto|r] << Priest
    >>Para entregar esta missão, é preciso ter |T132492:0|t[|cRXP_LOOT_Cinto da Arte Sombria|r] e |T132958:0|t[|cRXP_LOOT_Luvas da Arte Sombria|r] << Rogue
    >>Para entregar esta missão, será preciso ter |T132505:0|t[|cRXP_LOOT_Cordão dos Elementos|r] e |T132945:0|t[|cRXP_LOOT_Manoplas dos Elementos|r] << Shaman
    >>Para entregar esta missão, é preciso ter |T132501:0|t[|cRXP_LOOT_Cinto de Brumedo|r] e |T132966:0|t[|cRXP_LOOT_Guarda-braços de Brumedo|r] << Warlock
    >>Você precisará de |T132523:0|t[|cRXP_LOOT_Cinto do Bravura|r] e |T132960:0|t[|cRXP_LOOT_Manoplas do Bravura|r] para entregar esta missão << Warrior
    >>Para entregar esta missão, é preciso ter |T132500:0|t[|cRXP_LOOT_Cinto da Forja de Luz|r] e |T132953:0|t[|cRXP_LOOT_Manoplas da Forja de Luz|r] << Paladin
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
    .turnin 84171 >>Entregue Recompensa justa << Druid
    .turnin 84172 >>Entregue Recompensa justa << Hunter
    .turnin 84173 >>Entregue Recompensa justa << Mage
    .turnin 84174 >>Entregue Recompensa justa << Priest
    .turnin 84175 >>Entregue Recompensa justa << Rogue
    .turnin 84176 >>Entregue Recompensa justa << Shaman
    .turnin 84177 >>Entregue Recompensa justa << Warlock
    .turnin 84178 >>Entregue Recompensa justa << Warrior
    .turnin 97412 >>Entregue Recompensa justa << Paladin
    .accept 8930 >>Aceite À procura de Anthion
    .target Mokvar

    ]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group Guias de Fim de Jogo
#subgroup Guia do Traje do Coração Feral << Druid
#subgroup Guia da Armadura do Senhor das Feras << Hunter
#subgroup Guia do Conjunto do Feiticeiro << Mage
#subgroup Guia do Conjunto da Forja da Alma << Paladin
#subgroup Guia da Armadura do Manto Negro << Rogue
#subgroup Guia do Conjunto Os Cinco Trovões << Shaman
#subgroup Guia do Conjunto Bruma Mortal << Warlock
#subgroup Guia do Conjunto Heroísmo << Warrior
#subgroup Guia da Vestimenta do Virtuoso << Priest
#name Parte 3: Calças, ombreiras e botas
#guideKind gearset
#guideIcon rxp-icon-quest
#next Parte 4: Elmo e peitoral

step
    #optional
    +|cRXP_WARN_Conclua a Parte 2: Cinturão e luvas antes de iniciar esta parte do guia|r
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
    >>Obtenha |T132542:0|t[|cRXP_LOOT_Botas do Coração Selvagem|r]. O item cai da |cRXP_ENEMY_Mãe Queimateia|r no |cFFfa9602Pico da Rocha Negra Inferior|r << Druid
    >>Obtenha |T132588:0|t[|cRXP_LOOT_Botas do Espreitador de Feras|r]. O item cai de |cRXP_ENEMY_Nerub'enkan|r em |cFFfa9602Stratholme|r << Hunter
    >>Obtenha |T132536:0|t[|cRXP_LOOT_Botas do Magíster|r]. O item cai de |cRXP_ENEMY_Cantalar Forresten|r (raro) em |cFFfa9602Stratholme|r << Mage
    >>|cRXP_WARN_Antes da atualização de Ahn'Qiraj, esse item deve cair do|r |cRXP_ENEMY_Chefe do Correio Malown|r<<Mage
    >>Obtenha |T132584:0|t[|cRXP_LOOT_Botas da Forja de Luz|r]. O item cai de |cRXP_ENEMY_Grão-Cruzado Dathrohan|r e de |cRXP_ENEMY_Balnazzar|r em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha as |T132539:0|t[|cRXP_LOOT_Sandálias do Devoto|r]. Elas são obtidas de |cRXP_ENEMY_Malaki, o Pálido|r em |cFFfa9602Stratholme|r << Priest
    >>Obtenha |T132542:0|t[|cRXP_LOOT_Botas da Arte Sombria|r]. O item cai de |cRXP_ENEMY_Ossorrange|r em |cFFfa9602Scolomântia|r << Rogue
    >>Obtenha |T132592:0|t[|cRXP_LOOT_Botas dos Elementos|r]. O item cai do |cRXP_ENEMY_Grão-lorde Omokk|r no |cFFfa9602Pico da Rocha Negra Inferior|r << Shaman
    >>Obtenha |T132539:0|t[|cRXP_LOOT_Sandálias de Brumedo|r]. O item cai da |cRXP_ENEMY_Baronesa Anastari|r em |cFFfa9602Stratholme|r << Warlock
    >>Obtenha |T132584:0|t[|cRXP_LOOT_Botas do Valor|r]. O item cai de |cRXP_ENEMY_Kirtonos, o Arauto|r em |cFFfa9602Scolomântia|r << Warrior
    >>|cRXP_WARN_Como alternativa, compre-os com |cRXP_FRIENDLY_Pix Xizzix|r na Angra do Butim, em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Real da Inframina Desgastado|r] << sod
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
    >>Obtenha |T134588:0|t[|cRXP_LOOT_Kilt do Coração Selvagem|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Druid
    >>Obtenha |T134583:0|t[|cRXP_LOOT_Calças do Espreitador de Feras|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Hunter
    >>Obtenha |T134586:0|t[|cRXP_LOOT_Perneiras do Magíster|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Mage
    >>Obtenha |T134584:0|t[|cRXP_LOOT_Coxotes da Forja de Luz|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Paladin
    >>Obtenha |T134588:0|t[|cRXP_LOOT_Saia do Devoto|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Priest
    >>Obtenha |T134582:0|t[|cRXP_LOOT_Calças da Arte Sombria|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Rogue
    >>Obtenha |T134583:0|t[|cRXP_LOOT_Kilt dos Elementos|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Shaman
    >>Obtenha |T134588:0|t[|cRXP_LOOT_Perneiras de Brumedo|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Warlock
    >>Obtenha |T134584:0|t[|cRXP_LOOT_Coxotes do Valor|r]. O item cai do |cRXP_ENEMY_Barão Rivendare|r em |cFFfa9602Stratholme|r << Warrior
    >>|cRXP_WARN_Como alternativa, compre-os com |cRXP_FRIENDLY_Pix Xizzix|r na Angra do Butim, em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Real da Inframina Desgastado|r] << sod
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
    >>Obtenha |T135032:0|t[|cRXP_LOOT_Dragonas do Coração Selvagem|r]. O item cai de |cRXP_ENEMY_Gizrul, o Subjugador|r no |cFFfa9602Pico da Rocha Negra Inferior|r << Druid
    >>Obtenha |T135041:0|t[|cRXP_LOOT_Dragonas do Espreitador de Feras|r]. O item cai do |cRXP_ENEMY_Lorde Supremo Wyrmthalak|r no |cFFfa9602Pico da Rocha Negra Inferior|r << Hunter
    >>Obtenha |T135054:0|t[|cRXP_LOOT_Dragonas do Magíster|r]. O item cai de |cRXP_ENEMY_Ras Friomúrmuro|r em |cFFfa9602Scolomântia|r << Mage
    >>Obtenha |T135041:0|t[|cRXP_LOOT_Espaldares da Forja de Luz|r]. O item cai da |cRXP_ENEMY_Fera|r no |cFFfa9602Pico da Rocha Negra Superior|r << Paladin
    >>Obtenha |T135033:0|t[|cRXP_LOOT_Dragonas do Devoto|r]. O item cai de |cRXP_ENEMY_Solakar Chamarco|r no |cFFfa9602Pico da Rocha Negra Superior|r << Priest
    >>Obtenha |T135038:0|t[|cRXP_LOOT_Espaldares da Arte Sombria|r]. O item cai do |cRXP_ENEMY_Mestre de Canhões Gualter|r em |cFFfa9602Stratholme|r << Rogue
    >>Obtenha as |T135060:0|t[|cRXP_LOOT_Brafoneiras dos Elementos|r]. O item cai de |cRXP_ENEMY_Gyth|r no |cFFfa9602Pico da Rocha Negra Superior|r << Shaman
    >>Obtenha as |T133732:0|t[|cRXP_LOOT_Dragonas de Brumedo|r]. O item cai de |cRXP_ENEMY_Janice Barov|r em |cFFfa9602Scolomântia|r << Warlock
    >>Obtenha os |T135061:0|t[|cRXP_LOOT_Espaldares do Valor|r]. O item cai do |cRXP_ENEMY_Chefe Guerreiro Laceral Mão Negra|r no |cFFfa9602Pico da Rocha Negra Superior|r << Warrior
    >>|cRXP_WARN_Como alternativa, compre-os com |cRXP_FRIENDLY_Pix Xizzix|r na Angra do Butim, em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Real da Inframina Desgastado|r] << sod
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
    >>|cRXP_BUY_Colete os seguintes itens|r:
    >>|T133233:0|t[Barras de Ferro Negro] |cRXP_WARN_são produzidas por mineradores|r
    >>|T134418:0|t[Couro Encantado] |cRXP_WARN_e|r |T132873:0|t[Estilhaços Brilhantes Grandes] |cRXP_WARN_são produzidos por encantadores|r
    >>|T132895:0|t[Lunatrama] |cRXP_WARN_é produzida por alfaiates|r
    >>|T134355:0|t[Pelegos Rústicos Curados] |cRXP_WARN_são produzidos por coureiros|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Runas Negras|r] |cRXP_WARN_podem cair de inimigos em|r |cFFfa9602Scolomântia|r
    >>|cRXP_WARN_Compre-os na Casa de Leilões, se possível|r
    .collect 11371,3,8947,1 --Dark Iron Bar (x3)
    .collect 12810,20,8947,1 --Enchanted Leather (x20)
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 14342,3,8947,1 --Mooncloth (x3)
    .collect 15407,4,8947,1 --Cured Rugged Hide (x4)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Altaforja|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .accept 8929 >>Aceite À procura de Anthion
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .accept 8930 >>Aceite À procura de Anthion
    .target Mokvar
step
    #completewith FindingAnthion
    +|cRXP_WARN_Comece a procurar um bom grupo de 5 jogadores para limpar a ala dos mortos-vivos de Stratholme em até 45 minutos|r
step
    #completewith next
    .zone Eastern Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Orientais|r
step
    #label FindingAnthion
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anthion|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8929 >>Entregue À procura de Anthion << Alliance
    .turnin 8930 >>Entregue À procura de Anthion << Horde
    .accept 8945 >>Aceite Súplica de um morto
    .target Anthion Harmon
step
    #completewith next
    .subzone 2017 >>Entre em Stratholme
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
step
    >>Mate o |cRXP_ENEMY_Barão Rivendare|r em até 45 minutos para salvar |cRXP_FRIENDLY_Ysida Harmon|r
    >>|cRXP_WARN_A contagem começa ao receber o efeito negativo|r |T136129:0|t[Ultimato do Barão] |cRXP_WARN_ao entrar na ala dos mortos-vivos|r
    .complete 8945,1 --Ysida Freed (x1)
    .mob Baron Rivendare
    .target Ysida Harmon
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ysida Harmon|r
    .turnin 8945 >>Entregue Súplica de um morto
    .accept 8946 >>Aceite Prova de vida
    .target Ysida Harmon
step
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anthion|r do lado de fora de Stratholme
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8946 >>Entregue Prova de vida
    .accept 8947 >>Aceite O estranho pedido de Anthion
    .target Anthion Harmon
step
    >>|cRXP_BUY_Colete os seguintes itens|r:
    >>|T133233:0|t[Barras de Ferro Negro] |cRXP_WARN_são produzidas por mineradores|r
    >>|T134418:0|t[Couro Encantado] |cRXP_WARN_é feito por encantadores|r
    >>|T132895:0|t[Lunatrama] |cRXP_WARN_é produzida por alfaiates|r
    >>|T134355:0|t[Pelegos Rústicos Curados] |cRXP_WARN_são produzidos por coureiros|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Runas Negras|r] |cRXP_WARN_podem cair de inimigos em|r |cFFfa9602Scolomântia|r
    >>|cRXP_WARN_Compre-os na Casa de Leilões, se possível|r
    .collect 11371,3,8947,1 --Dark Iron Bar (x3)
    .collect 12810,20,8947,1 --Enchanted Leather (x20)
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 14342,3,8947,1 --Mooncloth (x3)
    .collect 15407,4,8947,1 --Cured Rugged Hide (x4)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anthion|r do lado de fora de Stratholme
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8947 >>Entregue O estranho pedido de Anthion
    .accept 8948 >>Aceite Um velho amigo de Anthion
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
    >>|cRXP_WARN_A próxima parte se passa no Gládio Cruel. Certifique-se de ter um grupo de pelo menos 3 jogadores pronto|r
    .subzoneskip 2557
step
    #completewith AnthionsFriend
    .goto 1464/1,408.87,-3720.97,20 >>Entre pela entrada norte do Gládio Cruel--c:Kalimdor,43.39,66.52
    >>|cRXP_WARN_É preciso ter a|r |T134244:0|t[Chave do Crescente] |cRXP_WARN_para abrir a porta da ala norte do Gládio Cruel e acessar a biblioteca|r << !Rogue
    >>|cRXP_WARN_É preciso ter a|r |T134244:0|t[Chave do Crescente] |cRXP_WARN_ou 300 pontos em arrombamento para abrir a porta da ala norte do Gládio Cruel e acessar a biblioteca|r << Rogue
    >>|cRXP_WARN_Como alternativa, peça a outro jogador que abra as portas|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #optional
    #completewith AnthionsFriend
    .goto 1464/1,408.87,-3720.97,20 >>Entre pela entrada norte do Gládio Cruel--c:Kalimdor,43.39,66.52
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label AnthionsFriend
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Falrin Arboril|r na biblioteca do Gládio Cruel
    .turnin 8948 >>Entregue Um velho amigo de Anthion
    .accept 8949 >>Aceite A vendeta de Falrin
    .target Falrin Treeshaper
    --.link  >> |cRXP_WARN_You can reach the library without killing any mobs. Click here for video reference|r
    --VV TODO: Library skip video
step
    >>Mate os |cRXP_ENEMY_ogros Gordok|r na |cFFfa9602ala norte do Gládio Cruel|r. Pegue deles os |cRXP_LOOT_Colares de Guerra dos Ogros|r
    >>|cRXP_WARN_Como alternativa, mate os|r |cRXP_ENEMY_ogros Agulhapétrea|r |cRXP_WARN_no|r |cFFfa9602Pico da Rocha Negra Inferior|r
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
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Falrin Arboril|r na biblioteca do Gládio Cruel
    .turnin 8949 >>Entregue A vendeta de Falrin
    .accept 8950 >>Aceite O encantamento do instigador
    .target Falrin Treeshaper
step
    #completewith SpectreEssence
    .goto 1464/1,508.67,-4015.48,20 >>Entre na ala oeste do Gládio Cruel--c:Kalimdor,42.98,67.73
    >>|cRXP_WARN_É preciso ter a|r |T134244:0|t[Chave do Crescente] |cRXP_WARN_para abrir a porta da ala oeste do Gládio Cruel|r << !Rogue
    >>|cRXP_WARN_É preciso ter a|r |T134244:0|t[Chave do Crescente] |cRXP_WARN_ou 300 pontos em arrombamento para abrir a porta da ala oeste do Gládio Cruel|r << Rogue
    >>|cRXP_WARN_Como alternativa, peça a outro jogador que abra a porta|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #completewith SpectreEssence
    .goto 1464/1,508.67,-4015.48,20 >>Entre pela entrada oeste do Gládio Cruel--c:Kalimdor,42.98,67.73
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label SpectreEssence
    >>Mate os |cRXP_ENEMY_fantasmas eldretianos|r na |cFFfa9602ala oeste do Gládio Cruel|r. Pegue deles a |cRXP_LOOT_Essência de Espírito Zombeteiro|r
    .complete 8950,1 --Jeering Spectre's Essence (x1)
    .mob Eldreth Wraith
    .mob Eldreth Seether
    .mob Eldreth Spectre
    .mob Eldreth Spirit
    .mob Eldreth Phantasm
    .mob Eldreth Apparition
    .mob Eldreth Sorcerer
step
    >>|cRXP_BUY_Colete os seguintes itens|r:
    >>|T132873:0|t[Estilhaços Brilhantes Grandes] |cRXP_WARN_são obtidos por encantadores|r
    >>|T136192:0|t[|cRXP_FRIENDLY_Runas Negras|r] |cRXP_WARN_podem cair de inimigos em|r |cFFfa9602Scolomântia|r
    >>|cRXP_WARN_Compre-os na Casa de Leilões, se possível|r
    .collect 14344,8,8950,1 --Large Brilliant Shard (x8)
    .collect 20520,4,8950,1 --Dark Rune (x4)
step
    #completewith AnthionsFriend2
    .goto 1464/1,408.87,-3720.97,20 >>Entre pela entrada norte do Gládio Cruel--c:Kalimdor,43.39,66.52
    >>|cRXP_WARN_É preciso ter a|r |T134244:0|t[Chave do Crescente] |cRXP_WARN_para abrir a porta da ala norte do Gládio Cruel e acessar a biblioteca|r << !Rogue
    >>|cRXP_WARN_É preciso ter a|r |T134244:0|t[Chave do Crescente] |cRXP_WARN_ou 300 pontos em arrombamento para abrir a porta da ala norte do Gládio Cruel e acessar a biblioteca|r << Rogue
    >>|cRXP_WARN_Como alternativa, peça a outro jogador que abra as portas|r
    .itemcount 18249,<1 << !Rogue --Crescent Key
    .skill lockpicking,300,1 << Rogue
step
    #optional
    #completewith AnthionsFriend2
    .goto 1464/1,408.87,-3720.97,20 >>Entre pela entrada norte do Gládio Cruel--c:Kalimdor,43.39,66.52
    .itemcount 18249,1 << !Rogue --Crescent Key
    .skill lockpicking,<300,1 << Rogue
step
    #label AnthionsFriend2
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Falrin Arboril|r na biblioteca do Gládio Cruel
    .turnin 8950 >>Entregue O encantamento do instigador
    .accept 9015 >>Aceite O desafio
    .target Falrin Treeshaper
    --.link  >> |cRXP_WARN_You can reach the library without killing any mobs. Click here for video reference|r
    --VV TODO: Library skip video
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entre no Abismo Rocha Negra
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
step
    .use 21986 >>Entre na arena do Círculo da Lei e use o |T132619:0|t[Estandarte da Provocação]
    >>Isso evocará |cRXP_ENEMY_Theldren|r. Mate-o e pegue a |cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r
    >>|cRXP_WARN_Esta luta é difícil. |cRXP_ENEMY_Theldren|r aparecerá com vários inimigos elites de nível 60. Certifique-se de que o grupo tenha controle de grupo suficiente para lidar com eles|r
    .complete 9015,1 --Theldren's Team Defeated
    .complete 9015,2 --Top Piece of Lord Valthalak's Amulet (x1)
    .mob Theldren
step
    #completewith next
    .zone Eastern Plaguelands >>Viaje para as Terras Pestilentas Orientais
step
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anthion|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Anthion|r
    .turnin 9015 >>Entregue O desafio
    .accept 84179 >>Aceite As últimas palavras de Anthion << Alliance Druid
    .accept 84180 >>Aceite As últimas palavras de Anthion << Alliance Hunter
    .accept 84181 >>Aceite As últimas palavras de Anthion << Alliance Mage
    .accept 84182 >>Aceite As últimas palavras de Anthion << Alliance Paladin
    .accept 84183 >>Aceite As últimas palavras de Anthion << Alliance Priest
    .accept 84184 >>Aceite As últimas palavras de Anthion << Alliance Rogue
    .accept 84185 >>Aceite As últimas palavras de Anthion << Alliance Warlock
    .accept 84186 >>Aceite As últimas palavras de Anthion << Alliance Warrior
    .accept 97449 >>Aceite As últimas palavras de Anthion << Alliance Shaman
    .accept 84192 >>Aceite As últimas palavras de Anthion << Horde Shaman
    .accept 84187 >>Aceite As últimas palavras de Anthion << Horde Druid
    .accept 84188 >>Aceite As últimas palavras de Anthion << Horde Hunter
    .accept 84189 >>Aceite As últimas palavras de Anthion << Horde Mage
    .accept 84190 >>Aceite As últimas palavras de Anthion << Horde Priest
    .accept 84191 >>Aceite As últimas palavras de Anthion << Horde Rogue
    .accept 84193 >>Aceite As últimas palavras de Anthion << Horde Warlock
    .accept 84194 >>Aceite As últimas palavras de Anthion << Horde Warrior
    .accept 97413 >>Aceite As últimas palavras de Anthion << Horde Paladin
    .target Anthion Harmon
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Altaforja|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    >>Para entregar esta missão, serão necessários |T132542:0|t[|cRXP_LOOT_Botas do Coração Selvagem|r], |T134588:0|t[|cRXP_LOOT_Kilt do Coração Selvagem|r] e |T135032:0|t[|cRXP_LOOT_Dragonas do Coração Selvagem|r] << Druid
    >>Para entregar esta missão, serão necessários |T132588:0|t[|cRXP_LOOT_Botas do Espreitador de Feras|r], |T134583:0|t[|cRXP_LOOT_Calças do Espreitador de Feras|r] e |T135041:0|t[|cRXP_LOOT_Dragonas do Espreitador de Feras|r] << Hunter
    >>Para entregar esta missão, serão necessários |T132536:0|t[|cRXP_LOOT_Botas do Magíster|r], |T134586:0|t[|cRXP_LOOT_Perneiras do Magíster|r] e |T135054:0|t[|cRXP_LOOT_Dragonas do Magíster|r] << Mage
    >>Para entregar esta missão, serão necessários |T132584:0|t[|cRXP_LOOT_Botas da Forja de Luz|r], |T134584:0|t[|cRXP_LOOT_Coxotes da Forja de Luz|r] e |T135041:0|t[|cRXP_LOOT_Espaldares da Forja de Luz|r] << Paladin
    >>Para entregar esta missão, serão necessários |T132539:0|t[|cRXP_LOOT_Sandálias do Devoto|r], |T134588:0|t[|cRXP_LOOT_Saia do Devoto|r] e |T135033:0|t[|cRXP_LOOT_Dragonas do Devoto|r] << Priest
    >>Para entregar esta missão, serão necessários |T132542:0|t[|cRXP_LOOT_Botas da Arte Sombria|r], |T134582:0|t[|cRXP_LOOT_Calças da Arte Sombria|r] e |T135038:0|t[|cRXP_LOOT_Espaldares da Arte Sombria|r] << Rogue
    >>Para entregar esta missão, serão necessários |T132539:0|t[|cRXP_LOOT_Sandálias de Brumedo|r], |T134588:0|t[|cRXP_LOOT_Perneiras de Brumedo|r] e |T133732:0|t[|cRXP_LOOT_Dragonas de Brumedo|r] << Warlock
    >>Para entregar esta missão, serão necessários |T132584:0|t[|cRXP_LOOT_Botas do Valor|r], |T134584:0|t[|cRXP_LOOT_Coxotes do Valor|r] e |T135061:0|t[|cRXP_LOOT_Espaldares do Valor|r] << Warrior
    >>Para entregar esta missão, serão necessários |T132592:0|t[|cRXP_LOOT_Botas dos Elementos|r], |T134583:0|t[|cRXP_LOOT_Kilt dos Elementos|r] e  |T135060:0|t[|cRXP_LOOT_Brafoneiras dos Elementos|r] << Shaman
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
    .turnin 84179 >>Entregue As últimas palavras de Anthion << Druid
    .turnin 84180 >>Entregue As últimas palavras de Anthion << Hunter
    .turnin 84181 >>Entregue As últimas palavras de Anthion << Mage
    .turnin 84182 >>Entregue As últimas palavras de Anthion << Paladin
    .turnin 84183 >>Entregue As últimas palavras de Anthion << Priest
    .turnin 84184 >>Entregue As últimas palavras de Anthion << Rogue
    .turnin 84185 >>Entregue As últimas palavras de Anthion << Warlock
    .turnin 84186 >>Entregue As últimas palavras de Anthion << Warrior
    .turnin 97449 >>Entregue As últimas palavras de Anthion << Shaman
    .accept 8960 >>Aceite O infeliz destino de Bodley
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    >>Para entregar esta missão, serão necessários |T132542:0|t[|cRXP_LOOT_Botas do Coração Selvagem|r], |T134588:0|t[|cRXP_LOOT_Kilt do Coração Selvagem|r] e |T135032:0|t[|cRXP_LOOT_Dragonas do Coração Selvagem|r] << Druid
    >>Para entregar esta missão, serão necessários |T132588:0|t[|cRXP_LOOT_Botas do Espreitador de Feras|r], |T134583:0|t[|cRXP_LOOT_Calças do Espreitador de Feras|r] e |T135041:0|t[|cRXP_LOOT_Dragonas do Espreitador de Feras|r] << Hunter
    >>Para entregar esta missão, serão necessários |T132536:0|t[|cRXP_LOOT_Botas do Magíster|r], |T134586:0|t[|cRXP_LOOT_Perneiras do Magíster|r] e |T135054:0|t[|cRXP_LOOT_Dragonas do Magíster|r] << Mage
    >>Para entregar esta missão, serão necessários |T132539:0|t[|cRXP_LOOT_Sandálias do Devoto|r], |T134588:0|t[|cRXP_LOOT_Saia do Devoto|r] e |T135033:0|t[|cRXP_LOOT_Dragonas do Devoto|r] << Priest
    >>Para entregar esta missão, serão necessários |T132542:0|t[|cRXP_LOOT_Botas da Arte Sombria|r], |T134582:0|t[|cRXP_LOOT_Calças da Arte Sombria|r] e |T135038:0|t[|cRXP_LOOT_Espaldares da Arte Sombria|r] << Rogue
    >>Para entregar esta missão, serão necessários |T132592:0|t[|cRXP_LOOT_Botas dos Elementos|r], |T134583:0|t[|cRXP_LOOT_Kilt dos Elementos|r] e  |T135060:0|t[|cRXP_LOOT_Brafoneiras dos Elementos|r] << Shaman
    >>Para entregar esta missão, serão necessários |T132539:0|t[|cRXP_LOOT_Sandálias de Brumedo|r], |T134588:0|t[|cRXP_LOOT_Perneiras de Brumedo|r] e |T133732:0|t[|cRXP_LOOT_Dragonas de Brumedo|r] << Warlock
    >>Para entregar esta missão, serão necessários |T132584:0|t[|cRXP_LOOT_Botas do Valor|r], |T134584:0|t[|cRXP_LOOT_Coxotes do Valor|r] e |T135061:0|t[|cRXP_LOOT_Espaldares do Valor|r] << Warrior
    >>Para entregar esta missão, serão necessários |T132584:0|t[|cRXP_LOOT_Botas da Forja de Luz|r], |T134584:0|t[|cRXP_LOOT_Coxotes da Forja de Luz|r] e |T135041:0|t[|cRXP_LOOT_Espaldares da Forja de Luz|r] << Paladin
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
    .turnin 84192 >>Entregue As últimas palavras de Anthion << Shaman
    .turnin 84187 >>Entregue As últimas palavras de Anthion << Druid
    .turnin 84188 >>Entregue As últimas palavras de Anthion << Hunter
    .turnin 84189 >>Entregue As últimas palavras de Anthion << Mage
    .turnin 84190 >>Entregue As últimas palavras de Anthion << Priest
    .turnin 84191 >>Entregue As últimas palavras de Anthion << Rogue
    .turnin 84193 >>Entregue As últimas palavras de Anthion << Warlock
    .turnin 84194 >>Entregue As últimas palavras de Anthion << Warrior
    .turnin 97413 >>Entregue As últimas palavras de Anthion << Paladin
    .accept 8960 >>Aceite O infeliz destino de Bodley
    .target Mokvar

]])


RXPGuides.RegisterGuide([[
#classic
#tbc
#forever
#group Guias de Fim de Jogo
#subgroup Guia do Traje do Coração Feral << Druid
#subgroup Guia da Armadura do Senhor das Feras << Hunter
#subgroup Guia do Conjunto do Feiticeiro << Mage
#subgroup Guia do Conjunto da Forja da Alma << Paladin
#subgroup Guia da Armadura do Manto Negro << Rogue
#subgroup Guia do Conjunto Os Cinco Trovões << Shaman
#subgroup Guia do Conjunto Bruma Mortal << Warlock
#subgroup Guia do Conjunto Heroísmo << Warrior
#subgroup Guia da Vestimenta do Virtuoso << Priest
#name Parte 4: Elmo e peitoral
#guideKind gearset
#guideIcon rxp-icon-quest


step
    #optional
    +|cRXP_WARN_Conclua a Parte 3: Calças, Ombreiras e Botas antes de iniciar esta parte do guia|r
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
    >>Obtenha o |T133129:0|t[|cRXP_LOOT_Capucho do Coração Selvagem|r]. Ele cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Druid
    >>Obtenha o |T133126:0|t[|cRXP_LOOT_Casquete do Espreitador de Feras|r]. Ele cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Hunter
    >>Obtenha o |T133076:0|t[|cRXP_LOOT_Elmo da Forja de Luz|r]. Ele cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Paladin
    >>Obtenha a |T132767:0|t[|cRXP_LOOT_Coroa do Devoto|r]. Ela cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Priest
    >>Obtenha o |T133143:0|t[|cRXP_LOOT_Capuz da Arte Sombria|r]. Ele cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Rogue
    >>Obtenha a |T133072:0|t[|cRXP_LOOT_Coifa dos Elementos|r]. Ela cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Shaman
    >>Obtenha a |T133131:0|t[|cRXP_LOOT_Máscara de Brumedo|r]. Ela cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Warlock
    >>Obtenha o |T133070:0|t[|cRXP_LOOT_Elmo do Valor|r]. Ele cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Warrior
    >>Obtenha a |T132768:0|t[|cRXP_LOOT_Coroa do Magíster|r]. Ela cai de |cRXP_ENEMY_Umbromestre Gandling|r em |cFFfa9602Scolomântia|r << Mage
    >>|cRXP_WARN_Como alternativa, compre-os com |cRXP_FRIENDLY_Pix Xizzix|r na Angra do Butim, em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Real da Inframina Desgastado|r] << sod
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
    >>Obtenha o |T132741:0|t[|cRXP_LOOT_Colete do Coração Selvagem|r]. Ele cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Druid
    >>Obtenha a |T132625:0|t[|cRXP_LOOT_Túnica do Espreitador de Feras|r]. Ela cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Hunter
    >>Obtenha o |T132738:0|t[|cRXP_LOOT_Peitoral da Forja de Luz|r]. Ele cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Paladin
    >>Obtenha a |T132652:0|t[|cRXP_LOOT_Veste do Devoto|r]. Ela cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Priest
    >>Obtenha a |T132722:0|t[|cRXP_LOOT_Túnica da Arte Sombria|r]. Ela cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Rogue
    >>Obtenha o |T132633:0|t[|cRXP_LOOT_Colete dos Elementos|r]. Ele cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Shaman
    >>Obtenha a |T132690:0|t[|cRXP_LOOT_Veste de Brumedo|r]. Ela cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Warlock
    >>Obtenha o |T132738:0|t[|cRXP_LOOT_Peitoral do Valor|r]. Ele cai de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Warrior
    >>Obtenha as |T132666:0|t[|cRXP_LOOT_Vestes do Magíster|r]. Elas caem de |cRXP_ENEMY_General Drakkisath|r no |cFFfa9602Pico da Rocha Negra Superior|r << Mage
    >>|cRXP_WARN_Como alternativa, compre-os com |cRXP_FRIENDLY_Pix Xizzix|r na Angra do Butim, em troca de|r |T133799:0|t[|cRXP_FRIENDLY_Real da Inframina Desgastado|r] << sod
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
    .zone Ironforge >>Vá para |cFFfa9602Altaforja|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .accept 8960 >>Aceite O infeliz destino de Bodley
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .accept 8960 >>Aceite O infeliz destino de Bodley
    .target Mokvar
step
    >>|cRXP_BUY_Colete os seguintes itens|r:
    >>|cRXP_WARN_Pelo menos um|r |T132873:0|t[Estilhaço Brilhante Grande]
    >>|cRXP_WARN_Um|r |T134821:0|t[Frasco de Poder Supremo]
    >>|cRXP_WARN_Compre na Casa de Leilões, se possível|r
    .collect 14344,1,8961,1 --Large Brilliant Shard (x1)
    .collect 13512,1,8994,1 --Flask of Supreme Power (x1)
step
    .reputation 529,honored >>|cRXP_WARN_Alcance reputação Honrado com a Aurora Argêntea|r
step << Alliance
    #completewith next
    .subzone 3197 >>Vá ao Acampamento Ventogelante nas |cFFfa9602Terras Pestilentas Ocidentais|r
step << Alliance
    .goto 1422/0,-1425.45,966.98--c:Western Plaguelands,42.84,83.71
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Intendente Argênteo Centelhuz|r
    >>|cRXP_BUY_Compre um|r |T133879:0|t[Braseiro Santificado] |cRXP_BUY_dele|r
    >>|cRXP_WARN_Custa 120 de ouro|r
    .collect 22014,1,8961,1 --Hallowed Brazier (x1)
    .target Argent Quartermaster Lightspark
step << Horde
    #completewith next
    .subzone 2268 >>Vá à Capela Esperança da Luz nas |cFFfa9602Terras Pestilentas Orientais|r
step << Horde
    .goto 1423/0,-5345.18,2251.25--c:Eastern Plaguelands,81.63,60.00
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Intendente Miranda Cerraculatra|r
    >>|cRXP_BUY_Compre um|r |T133879:0|t[Braseiro Santificado] |cRXP_BUY_dela|r
    >>|cRXP_WARN_Custa 120 de ouro|r
    .collect 22014,1,8961,1 --Hallowed Brazier (x1)
    .target Quartermaster Miranda Breechlock
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8960 >>Entregue O infeliz destino de Bodley
    .accept 8961 >>Aceite Três reis das chamas
    .target Bodley
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra Superior
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    >>Mate |cRXP_ENEMY_Piroguarda Mirabrasa|r. Pegue a |cRXP_LOOT_Brasa do Mirabrasa|r
    >>|cRXP_WARN_Este é o primeiro chefe do|r |cFFfa9602Pico da Rocha Negra Superior|r
    .complete 8961,2 --Ember of Emberseer (x1)
    .mob Pyroguard Emberseer
step
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entre no Abismo Rocha Negra
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
step
    >>Mate |cRXP_ENEMY_Lorde Incendius|r. Pegue a |cRXP_LOOT_Incendicita de Incendius|r
    .complete 8961,1 --Incendicite of Incendius (x1)
    .mob Lord Incendius
step
    #completewith next
    .zone Burning Steppes >>Vá às |cFFfa9602Estepes Ardentes|r
step
    .goto 1428/0,-2426.500,-8329.200,30,0
    .goto 1428/0,-2392.500,-8377.000
    >>Clique no |cRXP_PICK_Braseiro Abandonado|r na caverna
    >>Abate |cRXP_ENEMY_Executor Asharell|r (elite 62) quando aparece. Saqueie-o pelo |cRXP_LOOT_Ash of Asharell|r
    >>|cRXP_WARN_É recomendado fazer isso em um grupo de pelo menos 3 jogadores|r
    .complete 8961,3 --Ash of Asharell (x1)
    .mob Executor Asharell
step << skip
    #completewith DukeofCynders
    .zone Silithus >>Vá a |cFFfa9602Silithus|r
step << skip
    #loop
    .goto 1451/1,1203.03,-7036.63,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,0--c:Silithus,20.47,86.11
    .goto 1451/1,1203.03,-7036.63,80,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,80,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,80,0--c:Silithus,20.47,86.11
    >>Mate inimigos |cRXP_ENEMY_do Crepúsculo|r em |cFFfa9602Silithus|r. Pegue o equipamento |T132658:0|t[|cRXP_FRIENDLY_de Sectário do Crepúsculo|r]
    >>|cRXP_WARN_Serão necessários vários|r |T132658:0|t[|cRXP_FRIENDLY_conjuntos de Sectário do Crepúsculo|r] |cRXP_WARN_para o grupo. Recomenda-se ter pelo menos 5 conjuntos|r
    >>|cRXP_WARN_Como alternativa, compre os conjuntos na Casa de Leilões|r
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
    .reputation 609,friendly >>Alcance o nível Respeitado com o Círculo Cenariano
    >>|cRXP_WARN_Mate inimigos |cRXP_ENEMY_do Crepúsculo|r ou complete missões do Círculo Cenariano em Silithus para ganhar reputação|r
step << skip
    .goto 1451/1,843.90,-6838.02--c:Silithus,48.62,37.87
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Huum Juba Agreste|r
    .accept 8331 >>Aceite Aurel Folháurea
    .target Huum Wildmane
    .itemcount 20422,<1
step << skip
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Aurel Folháurea|r
    .turnin 8331 >>Entregue Aurel Folháurea
    .accept 8332 >>Aceite Duques do Conselho
    .target Aurel Goldleaf
    .itemcount 20422,<1
step << skip
    .goto 1451/1,1203.03,-7036.63--c:Silithus,38.31,46.42
    .goto 1451/1,1203.03,-7036.63,0--c:Silithus,38.31,46.42
    .goto 1451/1,1564.60,-6670.54,0--c:Silithus,27.93,30.66
    .goto 1451/1,1824.46,-7958.60,0--c:Silithus,20.47,86.11
    >>Vá até uma |cRXP_PICK_Pedra Eólica Menor|r em um dos três acampamentos |cRXP_ENEMY_do Crepúsculo|r. Os acampamentos estão marcados no mapa
    >>Evoque os |cRXP_ENEMY_Templários|r e mate-os. Pegue os |T133438:0|t[|cRXP_LOOT_Escudos Abissais|r]
    >>|cRXP_WARN_Alguém do grupo deve equipar um|r |T132658:0|t[|cRXP_FRIENDLY_conjunto de Sectário do Crepúsculo|r] |cRXP_WARN_a cada evocação de um|r |cRXP_ENEMY_Templário|r
    .collect 20513,3 --Abyssal Crest (x3)
    .itemcount 20422,<1
    .mob Earthen Templar
    .mob Crimson Templar
    .mob Hoary Templar
    .mob Azure Templar
step << skip
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Aurel Folháurea|r
    .turnin 8332 >>Entregue Duques do Conselho
    .target Aurel Goldleaf
    .itemcount 20513,3
step << skip
    .goto 1451/1,727.56,-6843.36--c:Silithus,51.96,38.1
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Aurel Folháurea|r
    .turnin 8333 >>Entregue O medalhão de posto
    .target Aurel Goldleaf
    .itemcount 20513,3
step << skip
    #label DukeofCynders
    .goto 1451/1,1225.33,-6999.23--c:Silithus,37.67,44.81
    .goto 1451/1,1225.33,-6999.23,0--c:Silithus,37.67,44.81
    .goto 1451/1,1675.72,-6717.46,0--c:Silithus,24.74,32.68
    .goto 1451/1,1936.97,-7927.01,0--c:Silithus,17.24,84.75
    >>Vá até uma |cRXP_PICK_Pedra Eólica|r em um dos três acampamentos |cRXP_ENEMY_do Crepúsculo|r. Os acampamentos estão marcados no mapa
    >>Evoque |cRXP_ENEMY_Duques|r até que |cRXP_ENEMY_O Duque das Cinzas|r apareça |cRXP_WARN_(25% de chance de aparecer)|r. Mate-o e pegue a |cRXP_LOOT_Cinza das Cinzas|r
    >>|cRXP_WARN_Alguém do grupo deve ter um|r |T133281:0|t[|cRXP_LOOT_Medalhão de Posto do Sectário do Crepúsculo|r] |cRXP_WARN_e equipar um|r |T132658:0|t[|cRXP_FRIENDLY_conjunto de Sectário do Crepúsculo|r] |cRXP_WARN_a cada evocação de um novo|r |cRXP_ENEMY_Duque|r
    >>|cRXP_WARN_Se der azar, talvez seja preciso coletar mais|r |T133281:0|t[|cRXP_LOOT_Medalhões de Posto do Sectário do Crepúsculo|r] |cRXP_WARN_e|r |T132658:0|t[|cRXP_FRIENDLY_conjuntos de Sectário do Crepúsculo|r] |cRXP_WARN_para novas tentativas|r
    .complete 8961,3 --Cinder of Cynders (x1)
    .mob The Duke of Cynders
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8961 >>Entregue Três reis das chamas
    .acceptmultiple 8962,8963,8964,8965 >>Aceite Componentes importantes
    .target Bodley
step
    #completewith next
    .subzone 2744 >>Vá para Colme'Régia em |cFFfa9602Silithus|r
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
    >>Mate inimigos elites |cRXP_ENEMY_de Colme'Régia|r. Pegue os |cRXP_LOOT_Restos Mortais Druídicos|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
    .complete 8962,1 --Druidical Remains (x1)
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .isOnQuest 8962
step
    #completewith next
    .subzone 2249 >>Vá para a Garganta dos Sussurros Gelados em |cFFfa9602Hibérnia|r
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
    >>Mate os |cRXP_ENEMY_Gigantes Friomalho|r e os |cRXP_ENEMY_Preservadores Friomalho|r (elites). Pegue a |cRXP_LOOT_Relíquia do Vilarejo Brisastral|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
    .complete 8963,1 --Starbreeze Village Relic (x1)
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .isOnQuest 8963
step
    #completewith next
    .subzone 2266 >>Vá para a Manopla de Tyr nas |cFFfa9602Terras Pestilentas Orientais|r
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
    >>Mate os |cRXP_ENEMY_Pretorianos Escarlates|r (elites). Pegue a |cRXP_ENEMY_Espada Brilhante do Fanatismo|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
    .complete 8964,1 --Brilliant Sword of Zealotry (x1)
    .mob Scarlet Praetorian
    .isOnQuest 8964
step
    #completewith next
    .goto 1424/0,437.23,-1240.96--c:Hillsbrad Foothills,19.67,76.92
    .subzone 896 >>Vá para a Ilha da Purgação no |cFFfa9602Contraforte de Eira dos Montes|r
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
    >>Mate os |cRXP_ENEMY_fantasmas mortos-vivos|r (elites) na ilha. Pegue as |cRXP_LOOT_Cinzas de Alma Banida|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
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
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8962 >>Entregue Componentes importantes
    .target Bodley
    .isQuestComplete 8962
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8963 >>Entregue Componentes importantes
    .target Bodley
    .isQuestComplete 8963
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8964 >>Entregue Componentes importantes
    .target Bodley
    .isQuestComplete 8964
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8965 >>Entregue Componentes importantes
    .target Bodley
    .isQuestComplete 8965
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Aceite A parte esquerda do amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8962
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Aceite A parte esquerda do amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8963
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Aceite A parte esquerda do amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8964
step
    #label LeftPiecePU
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8966,8967,8968,8969 >>Aceite A parte esquerda do amuleto do Lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8965
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
    .isOnQuest 8966
step
    >>Mate |cRXP_ENEMY_Mor Casco Gris|r. Pegue dele a |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]
    .use 22049 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala do|r |cRXP_ENEMY_Senhor da Guerra Voone|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Mor Casco Gris|r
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
    .goto 1464/1,299.34,-3937.59,20 >>Entre pela entrada leste do Gládio Cruel--c:Kalimdor,43.84,67.41
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
    .isOnQuest 8967
step
    >>Mate |cRXP_ENEMY_Isalien|r. Pegue dela a |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]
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
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    .subzone 2017 >>Entre em Stratholme
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
    .isOnQuest 8968
step
    >>Mate |cRXP_ENEMY_Jil|r e |cRXP_ENEMY_Soeiro|r. Pegue deles a |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]
    .use 22051 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_Balnazzar|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Jil|r |cRXP_WARN_e|r |cRXP_ENEMY_Soeiro|r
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
    .goto 1463/0,-1580.92,60.41--c:Eastern Kingdoms,52.75,26.41
    .subzone 2057 >>Entre em Scolomântia
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
    .isOnQuest 8969
step
    >>Mate |cRXP_ENEMY_Kormok|r. Pegue dele a |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]
    .use 22052 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_Ras Friomúrmuro|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Kormok|r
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
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8966 >>Entregue A parte esquerda do amuleto do Lorde Valthalak
    .accept 8970 >>Aceite Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
    .isQuestComplete 8966
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8967 >>Entregue A parte esquerda do amuleto do Lorde Valthalak
    .accept 8970 >>Aceite Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
    .isQuestComplete 8967
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8968 >>Entregue A parte esquerda do amuleto do Lorde Valthalak
    .accept 8970 >>Aceite Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
    .isQuestComplete 8968
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8969 >>Entregue A parte esquerda do amuleto do Lorde Valthalak
    .accept 8970 >>Aceite Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
    .isQuestComplete 8969
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Aceite Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
    .isQuestTurnedIn 8966
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Aceite Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
    .isQuestTurnedIn 8967
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Aceite Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
    .isQuestTurnedIn 8968
step
    #label AlcazIslandPU
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8970 >>Aceite Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
    .isQuestTurnedIn 8969
step
    #completewith next
    .goto 1445/1,-4768.65,-2673.13--c:Dustwallow Marsh,72.26,18.28
    .subzone 2079 >>Vá para a Ilha Alcaz no |cFFfa9602Pântano Vadeoso|r
step
    #loop
    .goto 1445/1,-5012.77,-2671.73,0--c:Dustwallow Marsh,76.91,18.24
    .goto 1445/1,-4879.95,-2662.98,50,0--c:Dustwallow Marsh,74.38,17.99
    .goto 1445/1,-4906.72,-2547.13,50,0--c:Dustwallow Marsh,74.89,14.68
    .goto 1445/1,-4879.95,-2662.98,50,0--c:Dustwallow Marsh,74.38,17.99
    .goto 1445/1,-5012.77,-2671.73,50,0--c:Dustwallow Marsh,76.91,18.24
    .goto 1445/1,-4994.40,-2808.58,50,0--c:Dustwallow Marsh,76.56,22.15
    .goto 1445/1,-4938.22,-2794.58,50,0--c:Dustwallow Marsh,75.49,21.75
    >>Mate as |cRXP_ENEMY_nagas Strashaz|r (elites). Pegue as |cRXP_LOOT_Algassangue|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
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
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8970 >>Entregue Eu vejo a Ilha Alcaz no seu futuro...
    .target Bodley
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8985,8986,8987,8988 >>Aceite Mais componentes importantes
    .target Bodley
    .isQuestTurnedIn 8970
step
    #completewith next
    .subzone 2744 >>Vá para Colme'Régia em |cFFfa9602Silithus|r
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
    >>Mate inimigos elites |cRXP_ENEMY_de Colme'Régia|r. Pegue os |cRXP_LOOT_Restos Mortais Druídicos|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
    .complete 8986,1 --Druidical Remains (x1)
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .isOnQuest 8986
step
    #completewith next
    .subzone 2249 >>Vá para a Garganta dos Sussurros Gelados em |cFFfa9602Hibérnia|r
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
    >>Mate os |cRXP_ENEMY_Gigantes Friomalho|r e os |cRXP_ENEMY_Preservadores Friomalho|r (elites). Pegue a |cRXP_LOOT_Relíquia do Vilarejo Brisastral|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
    .complete 8985,1 --Starbreeze Village Relic (x1)
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .isOnQuest 8985
step
    #completewith next
    .subzone 2266 >>Vá para a Manopla de Tyr nas |cFFfa9602Terras Pestilentas Orientais|r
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
    >>Mate os |cRXP_ENEMY_Pretorianos Escarlates|r (elites). Pegue a |cRXP_ENEMY_Espada Brilhante do Fanatismo|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
    .complete 8987,1 --Brilliant Sword of Zealotry (x1)
    .mob Scarlet Praetorian
    .isOnQuest 8987
step
    #completewith next
    .goto 1424/0,437.23,-1240.96--c:Hillsbrad Foothills,19.67,76.92
    .subzone 896 >>Vá para a Ilha da Purgação no |cFFfa9602Contraforte de Eira dos Montes|r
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
    >>Mate os |cRXP_ENEMY_fantasmas mortos-vivos|r (elites) na ilha. Pegue as |cRXP_LOOT_Cinzas de Alma Banida|r
    >>|cRXP_WARN_A chance de saque é muito baixa, e isso pode demorar bastante. Recomenda-se matar esses inimigos em um grupo de 5 jogadores|r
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
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8985 >>Entregue Mais componentes importantes
    .target Bodley
    .isQuestComplete 8985
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8986 >>Entregue Mais componentes importantes
    .target Bodley
    .isQuestComplete 8986
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8987 >>Entregue Mais componentes importantes
    .target Bodley
    .isQuestComplete 8987
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8988 >>Entregue Mais componentes importantes
    .target Bodley
    .isQuestComplete 8988
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Aceite A parte direita do amuleto do lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8985
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Aceite A parte direita do amuleto do lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8986
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Aceite A parte direita do amuleto do lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8987
step
    #label RightPiecePU
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .acceptmultiple 8989,8990,8991,8992 >>Aceite A parte direita do amuleto do lorde Valthalak
    .target Bodley
    .isQuestTurnedIn 8988
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
    .isOnQuest 8989
step
    >>Mate |cRXP_ENEMY_Mor Casco Gris|r. Pegue dele a |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r]
    .use 22049 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala do|r |cRXP_ENEMY_Senhor da Guerra Voone|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Mor Casco Gris|r
    .complete 8989,1 --Mor Grayhoof Slain (x1)
    .collect 22046,1,8989,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob War Master Voone
    .mob Mor Grayhoof
    .isOnQuest 8989
step
    #optional
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, a|r |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar o|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    .complete 8989,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8989
step
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, a|r |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar o|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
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
    .goto 1464/1,299.34,-3937.59,20 >>Entre pela entrada leste do Gládio Cruel--c:Kalimdor,43.84,67.41
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
    .isOnQuest 8990
step
    >>Mate |cRXP_ENEMY_Isalien|r. Pegue dela a |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r]
    .use 22050 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_Azzin, o Selvamorfo|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Isalien|r
    .complete 8990,1 --Isalien slain (x1)
    .collect 22046,1,8990,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Alzzin the Wildshaper
    .mob Isalien
    .isOnQuest 8990
step
    #optional
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, a|r |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar o|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    .complete 8990,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8990
step
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, a|r |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar o|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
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
    .goto 1463/0,-2084.43,2000.35--c:Eastern Kingdoms,55.06,17.51
    .subzone 2017 >>Entre em Stratholme
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
    .isOnQuest 8991
step
    >>Mate |cRXP_ENEMY_Jil|r e |cRXP_ENEMY_Soeiro|r. Pegue deles a |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r]
    .use 22051 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_Balnazzar|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Jil|r |cRXP_WARN_e|r |cRXP_ENEMY_Soeiro|r
    .complete 8991,1 --Jarien slain (x1)
    .complete 8991,2 --Sothos slain (x1)
    .collect 22046,1,8991,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Balnazzara
    .mob Jarien
    .mob Sothos
    .isOnQuest 8991
step
    #optional
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, a|r |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar o|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    .complete 8991,3 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8991
step
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, a|r |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar o|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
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
    .goto 1463/0,-1580.92,60.41--c:Eastern Kingdoms,52.75,26.41
    .subzone 2057 >>Entre em Scolomântia
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
    .isOnQuest 8992
step
    >>Mate |cRXP_ENEMY_Kormok|r. Pegue dele a |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r]
    .use 22052 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_Ras Friomúrmuro|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Kormok|r
    .complete 8992,1 --Kormok slain (x1)
    .collect 22046,1,8992,1 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Ras Frostwhisper
    .mob Kormok
    .isOnQuest 8992
step
    #optional
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, a|r |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar o|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
    .complete 8992,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .itemcount 22047,1
    .isOnQuest 8992
step
    .use 22046 >>|cRXP_WARN_Use a|r |T133320:0|t[|cRXP_LOOT_Parte Esquerda do Amuleto do Lorde Valthalak|r]|cRXP_WARN_, a|r |T133318:0|t[|cRXP_LOOT_Parte Direita do Amuleto do Lorde Valthalak|r] |cRXP_WARN_e a|r |T133316:0|t[|cRXP_LOOT_Parte Superior do Amuleto do Lorde Valthalak|r] |cRXP_WARN_para criar o|r |T133314:0|t[|cRXP_LOOT_Amuleto do Lorde Valthalak|r]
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
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8989 >>Entregue A parte direita do amuleto do lorde Valthalak
    .accept 8994 >>Aceite Preparativos finais
    .target Bodley
    .isQuestComplete 8989
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8990 >>Entregue A parte direita do amuleto do lorde Valthalak
    .accept 8994 >>Aceite Preparativos finais
    .target Bodley
    .isQuestComplete 8990
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8991 >>Entregue A parte direita do amuleto do lorde Valthalak
    .accept 8994 >>Aceite Preparativos finais
    .target Bodley
    .isQuestComplete 8991
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8992 >>Entregue A parte direita do amuleto do lorde Valthalak
    .accept 8994 >>Aceite Preparativos finais
    .target Bodley
    .isQuestComplete 8992
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Aceite Preparativos finais
    .target Bodley
    .isQuestTurnedIn 8989
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Aceite Preparativos finais
    .target Bodley
    .isQuestTurnedIn 8990
step
    #optional
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Aceite Preparativos finais
    .target Bodley
    .isQuestTurnedIn 8991
step
    #label FinalPrepPU
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .accept 8994 >>Aceite Preparativos finais
    .target Bodley
    .isQuestTurnedIn 8992
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Certifique-se de que o grupo está pronto|r
step
    >>Mate os |cRXP_ENEMY_orcs|r no Pico da Rocha Negra. Pegue os |cRXP_LOOT_Braceletes de Rocha Negra|r
    .complete 8994,1 --Blackrock Bracer (x40)
    --too many .mobs, would cause clutter
step
    >>|cRXP_BUY_Consiga um|r |T134821:0|t[Frasco de Poder Supremo]
    >>|cRXP_WARN_Compre na Casa de Leilões, se possível|r
    .collect 13512,1,8994,1 --Flask of Supreme Power (x1)
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8994 >>Entregue Preparativos finais
    .accept 8995 >>Aceite Mea culpa, Lorde Valthalak
    .target Bodley
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra Superior
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    .use 22048 >>Mate |cRXP_ENEMY_Lorde Valthalak|r. |cRXP_WARN_Depois use o|r |T133314:0|t[Amuleto do Lorde Valthalak] |cRXP_WARN_no cadáver dele|r
    .use 22056 >>|cRXP_WARN_Use o|r |T133881:0|t[Braseiro de Sinalização] |cRXP_WARN_na sala de|r |cRXP_ENEMY_A Fera|r |cRXP_WARN_para evocar|r |cRXP_ENEMY_Lorde Valthalak|r
    .complete 8995,1 --Lord Valthalak slain (x1)
    .complete 8995,2 --Lord Valthalak's Amulet (x1)
    .mob The Beast
    .mob Lord Valthalak
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Espírito de Lorde Valthalak|r que aparece
    .turnin 8995 >>Entregue Mea culpa, Lorde Valthalak
    .accept 8996 >>Aceite Fale novamente com Bodley
    .target Spirit of Lord Valthalak
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto 1463/0,-741.73,-8117.82--c:Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bodley|r
    .use 22115 >>|cRXP_WARN_Use o|r |T133878:0|t[Revelador Extradimensional de Fantasmas] |cRXP_WARN_para revelar|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8996 >>Entregue Fale novamente com Bodley
    .accept 8997 >>Aceite De volta ao começo << Alliance
    .accept 8998 >>Aceite De volta ao começo << Horde
    .target Bodley
step << Alliance
    #completewith next
    .zone Ironforge >>Vá para |cFFfa9602Altaforja|r
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    .turnin 8997 >>Entregar De volta ao começo
    .accept 84195 >>Aceite Deixando o melhor para o final << Druid
    .accept 84196 >>Aceite Deixando o melhor para o final << Hunter
    .accept 84197 >>Aceite Deixando o melhor para o final << Mage
    .accept 84198 >>Aceite Deixando o melhor para o final << Paladin
    .accept 84199 >>Aceite Deixando o melhor para o final << Priest
    .accept 84200 >>Aceite Deixando o melhor para o final << Rogue
    .accept 84201 >>Aceite Deixando o melhor para o final << Warlock
    .accept 84202 >>Aceite Deixando o melhor para o final << Warrior
    .accept 97450 >>Aceite Deixando o melhor para o final << Shaman
    .target Deliana
step << Alliance
    .goto 1455/0,-1057.83,-4847.18--c:Ironforge,43.54,52.68
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Deliana|r
    >>Para entregar esta missão, será preciso ter |T133129:0|t[|cRXP_LOOT_Capucho do Coração Selvagem|r] e |T132741:0|t[|cRXP_LOOT_Colete do Coração Selvagem|r] << Druid
    >>Para entregar esta missão, será preciso ter |T133126:0|t[|cRXP_LOOT_Casquete do Espreitador de Feras|r] e |T132625:0|t[|cRXP_LOOT_Túnica do Espreitador de Feras|r] <<  Hunter
    >>Para entregar esta missão, será preciso ter |T132768:0|t[|cRXP_LOOT_Coroa do Magíster|r] e |T132666:0|t[|cRXP_LOOT_Vestes do Magíster|r] << Mage
    >>Para entregar esta missão, será preciso ter |T133076:0|t[|cRXP_LOOT_Elmo da Forja de Luz|r] e |T132738:0|t[|cRXP_LOOT_Peitoral da Forja de Luz|r] << Paladin
    >>Para entregar esta missão, será preciso ter |T132767:0|t[|cRXP_LOOT_Coroa do Devoto|r] e |T132652:0|t[|cRXP_LOOT_Veste do Devoto|r] << Priest
    >>Para entregar esta missão, será preciso ter |T133143:0|t[|cRXP_LOOT_Capuz da Arte Sombria|r] e |T132722:0|t[|cRXP_LOOT_Túnica da Arte Sombria|r] << Rogue
    >>Para entregar esta missão, será preciso ter |T133131:0|t[|cRXP_LOOT_Máscara de Brumedo|r] e |T132690:0|t[|cRXP_LOOT_Veste de Brumedo|r] << Warlock
    >>Para entregar esta missão, será preciso ter |T133070:0|t[|cRXP_LOOT_Elmo do Valor|r] e |T132738:0|t[|cRXP_LOOT_Peitoral do Valor|r] << Warrior
    >>Para entregar esta missão, será preciso ter |T133072:0|t[|cRXP_LOOT_Coifa dos Elementos|r] e |T132633:0|t[|cRXP_LOOT_Colete dos Elementos|r] << Shaman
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
    .turnin 84195 >>Entregar Deixando o melhor para o final << Druid
    .turnin 84196 >>Entregar Deixando o melhor para o final << Hunter
    .turnin 84197 >>Entregar Deixando o melhor para o final << Mage
    .turnin 84198 >>Entregar Deixando o melhor para o final << Paladin
    .turnin 84199 >>Entregar Deixando o melhor para o final << Priest
    .turnin 84200 >>Entregar Deixando o melhor para o final << Rogue
    .turnin 84201 >>Entregar Deixando o melhor para o final << Warlock
    .turnin 84202 >>Entregar Deixando o melhor para o final << Warrior
    .turnin 97450 >>Entregar Deixando o melhor para o final << Shaman
    .target Deliana
step << Horde
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    .turnin 8998 >>Entregar De volta ao começo
    .accept 84203 >>Aceite Deixando o melhor para o final << Druid
    .accept 84204 >>Aceite Deixando o melhor para o final << Hunter
    .accept 84206 >>Aceite Deixando o melhor para o final << Priest
    .accept 84207 >>Aceite Deixando o melhor para o final << Rogue
    .accept 84208 >>Aceite Deixando o melhor para o final << Shaman
    .accept 84209 >>Aceite Deixando o melhor para o final << Warlock
    .accept 84210 >>Aceite Deixando o melhor para o final << Warrior
    .accept 84205 >>Aceite Deixando o melhor para o final << Mage
    .accept 97414 >>Aceite Deixando o melhor para o final << Paladin
    .target Mokvar
step << Horde
    .goto 1454/1,-4170.95,1915.80--c:Orgrimmar,34.96,38.28
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mokvar|r
    >>Para entregar esta missão, será preciso ter |T133129:0|t[|cRXP_LOOT_Capucho do Coração Selvagem|r] e |T132741:0|t[|cRXP_LOOT_Colete do Coração Selvagem|r] << Druid
    >>Para entregar esta missão, será preciso ter |T133126:0|t[|cRXP_LOOT_Casquete do Espreitador de Feras|r] e |T132625:0|t[|cRXP_LOOT_Túnica do Espreitador de Feras|r] <<  Hunter
    >>Para entregar esta missão, será preciso ter |T132768:0|t[|cRXP_LOOT_Coroa do Magíster|r] e |T132666:0|t[|cRXP_LOOT_Vestes do Magíster|r] << Mage
    >>Para entregar esta missão, será preciso ter |T132767:0|t[|cRXP_LOOT_Coroa do Devoto|r] e |T132652:0|t[|cRXP_LOOT_Veste do Devoto|r] << Priest
    >>Para entregar esta missão, será preciso ter |T133143:0|t[|cRXP_LOOT_Capuz da Arte Sombria|r] e |T132722:0|t[|cRXP_LOOT_Túnica da Arte Sombria|r] << Rogue
    >>Para entregar esta missão, será preciso ter |T133072:0|t[|cRXP_LOOT_Coifa dos Elementos|r] e |T132633:0|t[|cRXP_LOOT_Colete dos Elementos|r] << Shaman
    >>Para entregar esta missão, será preciso ter |T133131:0|t[|cRXP_LOOT_Máscara de Brumedo|r] e |T132690:0|t[|cRXP_LOOT_Veste de Brumedo|r] << Warlock
    >>Para entregar esta missão, será preciso ter |T133070:0|t[|cRXP_LOOT_Elmo do Valor|r] e |T132738:0|t[|cRXP_LOOT_Peitoral do Valor|r] << Warrior
    >>Para entregar esta missão, será preciso ter |T133076:0|t[|cRXP_LOOT_Elmo da Forja de Luz|r] e |T132738:0|t[|cRXP_LOOT_Peitoral da Forja de Luz|r] << Paladin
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
    .turnin 84203 >>Entregar Deixando o melhor para o final << Druid
    .turnin 84204 >>Entregar Deixando o melhor para o final << Hunter
    .turnin 84206 >>Entregar Deixando o melhor para o final << Priest
    .turnin 84207 >>Entregar Deixando o melhor para o final << Rogue
    .turnin 84208 >>Entregar Deixando o melhor para o final << Shaman
    .turnin 84209 >>Entregar Deixando o melhor para o final << Warlock
    .turnin 84210 >>Entregar Deixando o melhor para o final << Warrior
    .turnin 84205 >>Entregar Deixando o melhor para o final << Mage
    .turnin 97414 >>Entregar Deixando o melhor para o final << Paladin
    .target Mokvar

]])
