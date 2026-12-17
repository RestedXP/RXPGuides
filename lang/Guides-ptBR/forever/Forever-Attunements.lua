if GetLocale() ~= "ptBR" then return end
RXPGuides.RegisterGuide([[
#classic
#tbc
#forever

<< Alliance
#group Guias de Fim de Jogo
#subgroup Sintonizações
#name Onyxia Attunement (A)
#guideKind attunement
#guideIcon rxp-icon-ony

step
    #completewith next
    .zone Burning Steppes>>|cRXP_WARN_Vá às|r |cFFfa9602Estepes Ardentes|r
step
    .goto 1428/0,-2780.48,-8377.17--c:Burning Steppes,85.820,68.948
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Helendis Flumicórnio|r
    .accept 4182 >> Aceite Ameaça draconiana
    .target Helendis Riverhorn
step
    #loop
    .goto 1428/0,-2920.49,-7882.36,0--c:Burning Steppes,90.6,43.6
    .goto 1428/0,-2662.72,-7573.93,70,0--c:Burning Steppes,81.8,27.8
    .goto 1428/0,-2943.92,-7667.63,70,0--c:Burning Steppes,91.4,32.6
    .goto 1428/0,-2897.06,-8097.09,70,0--c:Burning Steppes,89.8,54.6
    .goto 1428/0,-2662.72,-8202.50,70,0--c:Burning Steppes,81.8,60.0
    .goto 1428/0,-2897.06,-8097.09,70,0--c:Burning Steppes,89.8,54.6
    .goto 1428/0,-2943.92,-7667.63,70,0--c:Burning Steppes,91.4,32.6
    .goto 1428/0,-2662.72,-7573.93,70,0--c:Burning Steppes,81.8,27.8
    .goto 1428/0,-2920.49,-7882.36,70,0--c:Burning Steppes,90.6,43.6
    >>Mate |cRXP_ENEMY_Filhotes Negros|r, |cRXP_ENEMY_Dragomorfos Negros|r, |cRXP_ENEMY_Draconoides Negros|r e um |cRXP_ENEMY_Draco Negro|r
    >>|cRXP_ENEMY_Black Dragonspawns|r|cRXP_WARN_,|r |cRXP_ENEMY_Black Wyrmkins|r |cRXP_WARN_e|r |cRXP_ENEMY_Black Drakes|r |cRXP_WARN_são elite. Forme um grupo se necessário|r
    .complete 4182,1 -- Black Broodling slain (15)
    .mob +Black Broodling
    .complete 4182,2 -- Black Dragonspawn slain (10)
    .mob +Black Dragonspawn
    .complete 4182,4 -- Black Wyrmkin slain (4)
    .mob +Black Drake
    .complete 4182,3 -- Black Drake slain
    .mob +Black Wyrmkin
step
    .isQuestComplete 4182
    .goto 1428/0,-2780.48,-8377.17--c:Burning Steppes,85.820,68.948
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Helendis Flumicórnio|r
    .turnin 4182 >> Entregue Ameaça draconiana
    .accept 4183 >> Aceite Os verdadeiros mestres
    .target Helendis Riverhorn
step
    .isQuestTurnedIn 4182
    .goto 1428/0,-2780.48,-8377.17--c:Burning Steppes,85.820,68.948
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Helendis Flumicórnio|r
    .accept 4183 >> Aceite Os verdadeiros mestres
    .target Helendis Riverhorn
step
    .isQuestTurnedIn 4182
    #completewith next
    .goto 1428/0,-2736.92,-8365.07--c:Burning Steppes,84.333,68.328
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Borgus Braçoforte|r
    .fly Redridge >> Voe para Montanhas Cristarrubra
    .target Borgus Stoutarm
step
    .isQuestTurnedIn 4182
    .goto 1433/0,-2221.65,-9218.60--c:Redridge Mountains,29.98,44.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Magistrado Salomão|r
    .turnin 4183 >> Entregue Os verdadeiros mestres
    .accept 4184 >> Aceite Os verdadeiros mestres
    .target Magistrate Solomon
step
    .isQuestTurnedIn 4182
    .goto 1433/0,-2234.89,-9435.21--c:Redridge Mountains,30.590,59.410
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ariena Penafúria|r
    .fly Stormwind >> Voe para Ventobravo
    .target Ariena Stormfeather
    .zoneskip Redridge Mountains,1
step
    .isQuestTurnedIn 4182
    .goto 1453/0,329.58,-8440.02--c:Stormwind City,78.213,17.980
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Grão-lorde Bolvar Fordragon|r
    .turnin 4184 >> Entregue Os verdadeiros mestres
    .accept 4185 >> Aceite Os verdadeiros mestres
    .target Highlord Bolvar Fordragon
step
    .isQuestTurnedIn 4182
    .goto 1453/0,331.07,-8437.95--c:Stormwind City,78.102,17.750
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Lady Katrana Prestor|r
    .complete 4185,1 -- Advice from Lady Prestor
    .skipgossip
    .target Lady Katrana Prestor
step
    .isQuestTurnedIn 4182
    .goto 1453/0,329.58,-8440.02--c:Stormwind City,78.213,17.980
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Grão-lorde Bolvar Fordragon|r
    .turnin 4185 >> Entregue Os verdadeiros mestres
    .accept 4186 >> Aceite Os verdadeiros mestres
    .target Highlord Bolvar Fordragon
step
    .isQuestTurnedIn 4182
    #completewith next
    .goto 1453/0,490.03,-8835.82--c:Stormwind City,66.277,62.137
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dungar Tragolongo|r
    .fly Redridge>> Voe para Montanhas Cristarrubra
    .target Dungar Longdrink
step
    .isQuestTurnedIn 4182
    .goto 1433/0,-2221.65,-9218.60--c:Redridge Mountains,29.98,44.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Magistrado Salomão|r
    .turnin 4186 >> Entregue Os verdadeiros mestres
    .accept 4223 >> Aceite Os verdadeiros mestres
    .target Magistrate Solomon
step
    .isQuestTurnedIn 4182
    #completewith next
    .goto 1433/0,-2234.89,-9435.21--c:Redridge Mountains,30.590,59.410
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ariena Penafúria|r
    .fly Burning Steppes >> Voe para Estepes Ardentes
    .target Ariena Stormfeather
step
    .isQuestTurnedIn 4182
    .goto 1428/0,-2748.96,-8378.48--c:Burning Steppes,84.744,69.015
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Oficial Maximiliano|r
    .turnin 4223 >> Entregue Os verdadeiros mestres
    .accept 4224 >> Aceite Os verdadeiros mestres
    .target Marshal Maxwell
step
    .isQuestTurnedIn 4182
    #completewith WindsorPickup
    .goto 1428/0,-2177.54,-7499.89--c:Burning Steppes,65.236,24.007
    .subzone 251 >> Vá para o Monte Candente
step
    .isQuestTurnedIn 4182
    .goto 1428/0,-2170.98,-7495.01--c:Burning Steppes,65.012,23.757
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_João Roto|r
    .complete 4224,1 -- Ragged John's Story (1)
    .skipgossip
    .target Ragged John
step
    #label WindsorPickup
    .isQuestTurnedIn 4182
    .goto 1428/0,-2748.96,-8378.48--c:Burning Steppes,84.744,69.015
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Oficial Maximiliano|r
    .turnin 4224 >> Entregue Os verdadeiros mestres
    .accept 4241 >> Aceite o Marechal Windsor
    .target Marshal Maxwell
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .isQuestTurnedIn 4182
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entre no Abismo Rocha Negra
    >>|cRXP_WARN_Certifique-se de que você tem um grupo pronto|r
step
    .isQuestTurnedIn 4182
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Marechal Vilasboas|r
    >>|cRXP_WARN_Se seu grupo não tiver um Ladino, você pode precisar matar|r |cRXP_ENEMY_High Interrogator Gerstahn|r |cRXP_WARN_pela|r |cRXP_LOOT_Prison Cell Chave|r |cRXP_WARN_para abrir as portas|r
    .turnin 4241 >> Entregue Marechal Vilasboas
    .accept 4242 >> Aceite Esperança Abandonada
step
    .isQuestTurnedIn 4182
    #completewith next
    .subzone 2418 >>Vá para A Vigia de Morgan em |cFFfa9602Estepes Ardentes|r
step
    .isQuestTurnedIn 4182
    .goto 1428/0,-2748.96,-8378.48--c:Burning Steppes,84.744,69.015
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Oficial Maximiliano|r
    >>|cRXP_WARN_A cadeia de missões irá parar aqui até você encontrar|r |T134331:0|t[Bilhete Amassado] |cRXP_WARN_em Abismo Rocha Negra|r
    .turnin 4242 >> Entregue Esperança Abandonada
    .target Marshal Maxwell
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .isQuestTurnedIn 4242
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    #completewith next
    .subzone 1584,2 >>Entre no Abismo Rocha Negra
step
    .isQuestTurnedIn 4242
    >>Mate os |cRXP_ENEMY_Anões|r em Abismo Rocha Negra. Saqueie-os para obter |T134331:0|t[Bilhete Amassado]
    .use 11446 >> |cRXP_WARN_Use o|r |T134331:0|t[Bilhete Amassado] |cRXP_WARN_para iniciar a missão|r
    >>|cRXP_WARN_É importante fazer isso antes de matar os chefes |cRXP_ENEMY_General Forjaversa|r e |rLorde Golem Argelmach|cRXP_ENEMY_|r
    >>|cRXP_WARN_Se você ainda não encontrou isso, limpe a área ao redor do Bloco de Detenção até que ele caia|r
    .collect 11446,1,4264,1 -- A Crumpled Up Note (1)
    .accept 4264 >> Aceite Bilhete Amassado
step
    .isOnQuest 4264
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Marechal Vilasboas|r
    .turnin 4264 >> Entregue Bilhete Amassado
    .accept 4282 >> Aceite Um fiapo de esperança
step
    .isQuestTurnedIn 4264
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Marechal Vilasboas|r
    .accept 4282 >> Aceite Um fiapo de esperança
step
    .isOnQuest 4282
    >>Mate |cRXP_ENEMY_General Forjaversa|r e |cRXP_ENEMY_Lorde Golem Argelmach|r. Saqueie-os para obter |cRXP_LOOT_Informações Perdidas do Marechal Vilasboas|r
    .complete 4282,1 -- Marshal Windsor's Lost Information (1)
    .complete 4282,2 -- Marshal Windsor's Lost Information (1)
step
    .isQuestTurnedIn 4264
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Marechal Vilasboas|r
    >>|cRXP_WARN_CERTIFIQUE-SE DE QUE TODOS OS MEMBROS DO GRUPO ESTEJAM COM A ACEITAÇÃO AUTOMÁTICA DESATIVADA PARA ESTE PASSO! O RestedXP TEM A ACEITAÇÃO AUTOMÁTICA DESATIVADA PARA ESTE PASSO|r
    >>|cRXP_WARN_Aceitar esta missão iniciará a escolta Fuga da Cadeia. Certifique-se de ter limpado toda a área do Bloco de Detenção para facilitar a escolta de |rMarechal Vilasboas|cRXP_FRIENDLY_|r
    .turnin 4282 >> Entregue Um fiapo de esperança
    .accept 4322,1 >> Aceite Fuga da Cadeia!
step
    .isOnQuest 4322
    >>Escolte |cRXP_FRIENDLY_Marechal Vilasboas|r pelo Abismo Rocha Negra
    .complete 4322,1 -- Jail Break! (1)
step
    #completewith Rendezvoes
    .subzone 2418 >>Vá para A Vigia de Morgan em |cFFfa9602Estepes Ardentes|r
step
    .isQuestComplete 4322
    .goto 1428/0,-2748.96,-8378.48--c:Burning Steppes,84.744,69.015
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Oficial Maximiliano|r
    .turnin 4322 >> Entregue Fuga da Cadeia!
    .accept 6402 >> Aceite Encontro em Ventobravo
    .target Marshal Maxwell
step
    .isQuestTurnedIn 4322
    #label Rendezvoes
    .goto 1428/0,-2748.96,-8378.48--c:Burning Steppes,84.744,69.015
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Oficial Maximiliano|r
    .accept 6402 >> Aceite Encontro em Ventobravo
    .target Marshal Maxwell
step
    .isQuestTurnedIn 4322
    #completewith next
    .goto 1453/0,434.28,-9042.28,5,0--c:StormwindClassic,70.424,85.171
    .goto 1453/0,443.89,-9050.46--c:StormwindClassic,69.709,86.083
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Escudeiro Rowe|r e |cRXP_FRIENDLY_Reginaldo Vilasboas|r
    >>|cRXP_FRIENDLY_Escudeiro Rowe|r chamará |cRXP_FRIENDLY_Reginaldo Vilasboas|r para chegar depois que você falar com ele nos Portões de Ventobravo
    >>|cRXP_WARN_SE VOCÊ ESTIVER EM UM GRUPO, CERTIFIQUE-SE DE QUE NINGUÉM ACEITE AUTOMATICAMENTE O Grande Baile de Máscaras. A ACEITAÇÃO AUTOMÁTICA FOI DESATIVADA PARA ESTE PASSO|r
    .turnin 6402 >> Entregue Encontro em Ventobravo
    .accept 6403,1 >> Aceite O Grande Baile de Máscaras
    .skipgossip
    .target Squire Rowe
    .target Reginald Windsor
step
    .isQuestTurnedIn 4322
    .goto 1453/0,359.93,-8450.18,-1--c:StormwindClassic,75.955,19.114
    .goto 1453/0,347.70,-8465.56,-1--c:StormwindClassic,76.865,20.830
    >>Escolte |cRXP_FRIENDLY_Reginaldo Vilasboas|r até a Fortaleza de Ventobravo
    >>Não ajude Reginaldo Vilasboas|cRXP_FRIENDLY_ em combate enquanto estiver dentro da Fortaleza. Se fizer isso, há uma grande chance de morrer. Fique no local indicado pela seta e deixe o evento terminar sozinho. Isso levará alguns minutos|r
    .complete 6403,1 -- Reginald's March (1)
    .target Reginald Windsor
step
    .isQuestComplete 6403
    .goto 1453/0,338.23,-8447.94--c:StormwindClassic,77.569,18.864
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Grão-lorde Bolvar Fordragon|r
    .turnin 6403 >> Entregue O Grande Baile de Máscaras
    .accept 6501 >> Aceite O Olho do Dragão
    .target Highlord Bolvar Fordragon
step
    .isQuestTurnedIn 6403
    .goto 1453/0,338.23,-8447.94--c:StormwindClassic,77.569,18.864
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Grão-lorde Bolvar Fordragon|r
    .accept 6501 >> Aceite O Olho do Dragão
    .target Highlord Bolvar Fordragon
step
    #completewith next
    .zone Winterspring >>Vá para |cFFfa9602Hibérnia|r
step
    .isQuestTurnedIn 6403
    #completewith next
    .goto 1452/1,-4335.27,6035.08,0--c:Winterspring,56.60,52.78
    .goto 1452/1,-4335.27,6035.08,50,0--c:Winterspring,56.60,52.78
    .goto 1452/1,-4318.23,5996.27,30,0--c:Winterspring,56.36,53.60
    .goto 1452/1,-4243.68,5984.91,20,0--c:Winterspring,55.31,53.84
    .goto 1452/1,-4206.05,6010.47,20,0--c:Winterspring,54.78,53.30
    .goto 1452/1,-4186.88,6003.84,20,0--c:Winterspring,54.51,53.44
    .goto 1452/1,-4160.61,6032.24,10,0--c:Winterspring,54.14,52.84
    .goto 1452/1,-4131.50,6070.11,10,0--c:Winterspring,53.73,52.04
    .goto 1452/1,-4189.01,6109.39,30 >>Realize o pulo da montanha para alcançar |cRXP_FRIENDLY_Haleh|r--c:Winterspring,54.54,51.21
    >>A localização inicial está marcada no seu mapa. Siga a seta de ponto de referência cuidadosamente
    >>|cRXP_WARN_Se você tem|r |T134863:0|t[Noggenfogger Elixirs]|cRXP_WARN_, você pode usá-los para obter|r |T135992:0|t[Queda Lenta] |cRXP_WARN_para tornar o salto mais fácil|r << !Priest !Mage
    >>|cRXP_WARN_Se você tem|r |T134863:0|t[Noggenfogger Elixirs] |cRXP_WARN_ou|r |T132917:0|t[Penas Leves]|cRXP_WARN_, você pode usá-los para obter|r |T135992:0|t[Queda Lenta] |cRXP_WARN_para tornar o salto mais fácil|r << Mage
    >>|cRXP_WARN_Se você tem|r |T134863:0|t[Noggenfogger Elixirs] |cRXP_WARN_ou|r |T132917:0|t[Penas Leves]|cRXP_WARN_, você pode usá-los para obter|r |T135992:0|t[Queda Lenta] |cRXP_WARN_ou|r |T135928:0|t[Levitar] |cRXP_WARN_para tornar o salto mais fácil|r << Priest
    .link https://www.youtube.com/watch?v=qjmkIzbfBbQ&ab_channel=RestedXP >> |cRXP_WARN_Clique aqui para referência de vídeo|r
step
    .isQuestTurnedIn 6403
    .goto 1452/1,-4189.01,6109.39--c:Winterspring,54.54,51.21
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Haleh|r
    .turnin 6501 >>Entregue O Olho do Dragão
    .accept 6502 >>Aceite Amuleto de Chama Dracônica
    .target Haleh
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    .isQuestTurnedIn 6403
    >>Mate |cRXP_ENEMY_General Drakkisath|r. Saqueie-o para obter |cRXP_LOOT_Blood of the Dragão Negro Campeão|r
    .complete 6502,1 --Blood of the Black Dragon Champion 1/1
    .mob General Drakkisath
step
    #completewith next
    .zone Winterspring >>Vá para |cFFfa9602Hibérnia|r
step
    #completewith next
    .goto 1452/1,-4335.27,6035.08,0--c:Winterspring,56.60,52.78
    .goto 1452/1,-4335.27,6035.08,50,0--c:Winterspring,56.60,52.78
    .goto 1452/1,-4318.23,5996.27,30,0--c:Winterspring,56.36,53.60
    .goto 1452/1,-4243.68,5984.91,20,0--c:Winterspring,55.31,53.84
    .goto 1452/1,-4206.05,6010.47,20,0--c:Winterspring,54.78,53.30
    .goto 1452/1,-4186.88,6003.84,20,0--c:Winterspring,54.51,53.44
    .goto 1452/1,-4160.61,6032.24,10,0--c:Winterspring,54.14,52.84
    .goto 1452/1,-4131.50,6070.11,10,0--c:Winterspring,53.73,52.04
    .goto 1452/1,-4189.01,6109.39,30 >>Realize o pulo da montanha para alcançar |cRXP_FRIENDLY_Haleh|r--c:Winterspring,54.54,51.21
    >>A localização inicial está marcada no seu mapa. Siga a seta de ponto de referência cuidadosamente
    >>|cRXP_WARN_Se você tem|r |T134863:0|t[Noggenfogger Elixirs]|cRXP_WARN_, você pode usá-los para obter|r |T135992:0|t[Queda Lenta] |cRXP_WARN_para tornar o salto mais fácil|r << !Priest !Mage
    >>|cRXP_WARN_Se você tem|r |T134863:0|t[Noggenfogger Elixirs] |cRXP_WARN_ou|r |T132917:0|t[Penas Leves]|cRXP_WARN_, você pode usá-los para obter|r |T135992:0|t[Queda Lenta] |cRXP_WARN_para tornar o salto mais fácil|r << Mage
    >>|cRXP_WARN_Se você tem|r |T134863:0|t[Noggenfogger Elixirs] |cRXP_WARN_ou|r |T132917:0|t[Penas Leves]|cRXP_WARN_, você pode usá-los para obter|r |T135992:0|t[Queda Lenta] |cRXP_WARN_ou|r |T135928:0|t[Levitar] |cRXP_WARN_para tornar o salto mais fácil|r << Priest
    .link https://www.youtube.com/watch?v=qjmkIzbfBbQ&ab_channel=RestedXP >> |cRXP_WARN_Clique aqui para referência de vídeo|r
step
    #softcore
    .isQuestTurnedIn 6403
    .goto 1452/1,-4189.01,6109.39--c:Winterspring,54.54,51.21
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Haleh|r
    >>|cRXP_WARN_Cuidado com o círculo azul na frente de |cRXP_FRIENDLY_Haleh|r. Pisar nele vai teleportá-lo para a caverna|r
    .turnin 6502 >>Entregue Amuleto de Chama Dracônica
    .target Haleh
step
    #hardcore
    .isQuestTurnedIn 6403
    .goto 1452/1,-4189.01,6109.39--c:Winterspring,54.54,51.21
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Haleh|r
    >>|cRXP_WARN_Cuidado! NÃO pise no círculo azul na frente de |cRXP_FRIENDLY_Haleh|r. Isso vai teleportá-lo para a caverna com um dragão élite e você pode MORRER|r
    .turnin 6502 >>Entregue Amuleto de Chama Dracônica
    .target Haleh

]])

RXPGuides.RegisterGuide([[
#classic
#tbc

<< Horde
#group Guias de Fim de Jogo
#subgroup Sintonizações
#forever
#name Onyxia Attunement (H)
#guideKind attunement
#guideIcon rxp-icon-ony

step
    #completewith next
    .subzone 340 >>Vá a Karrath nos |cFFfa9602Ermos|r
step
    .goto 1418/0,-2223.69,-6677.62--c:Badlands,5.81,47.52
	>>Fale com |cRXP_FRIENDLY_Senhor da Guerra Trincador|r para receber |T133473:0|t[|cRXP_LOOT_Comando do Senhor da Guerra Trincador|r]. Use-o para aceitar a missão
    .collect 12563,1,4903 --Warlord Goretooth's Command 1/1
    .accept 4903 >>Aceite O comando do Senhor da Guerra
    .target Warlord Goretooth
    .skipgossip 0,1,1,1,1,1
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Esta é uma masmorra de 5-10 pessoas|r
step
    #sticky
    #label ImportantDocuments
    >>Pegue os |cRXP_LOOT_Documentos Importantes dos Rocha Negra|r
    >>Há 4 possíveis pontos de aparecimento na masmorra:
    >>|cRXP_WARN_Aos pés do|r |cRXP_ENEMY_Lorde Supremo Wyrmthalak|r
    >>|cRXP_WARN_Em um canto vazio ao lado do|r |cRXP_ENEMY_Senhor da Guerra Voone|r
    >>|cRXP_WARN_Perto do|r |cRXP_ENEMY_Grão-lorde Omokk|r
    >>|cRXP_WARN_Ao lado da Pilha de Tributo a|cRXP_ENEMY_ |rUrok Uivo-da-ruína|r
    .complete 4903,4 --Important Blackrock Documents 1/1
step
    >>Mate |cRXP_ENEMY_Grão-lorde Omokk|r, |cRXP_ENEMY_Senhor da Guerra Voone|r e |cRXP_ENEMY_Lorde Supremo Wyrmthalak|r
    .complete 4903,2 --Highlord Omokk 1/1
    .mob +Highlord Omokk
    .complete 4903,3 --War Master Voone 1/1
    .mob +War Master Voone
    .complete 4903,1 --Overlord Wyrmthalak 1/1
    .mob +Overlord Wyrmthalak
step
    #requires ImportantDocuments
    #completewith next
    .subzone 340 >>Vá a Karrath nos |cFFfa9602Ermos|r
step
    #requires ImportantDocuments
    .goto 1418/0,-2223.69,-6677.62--c:Badlands,5.81,47.52
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Senhor da Guerra Trincador|r
    .turnin 4903 >>Entregue O comando do Senhor da Guerra
    .accept 4941 >>Aceite A sabedoria de Eitrigg
    .target Warlord Goretooth
step
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step
    .goto 1454/1,-4161.27,1905.79,10,0--c:Orgrimmar,34.27,39.35
    .goto 1454/1,-4125.79,1920.10--c:Orgrimmar,31.74,37.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Eitrigg|r e avance pelo diálogo, depois fale com |cRXP_FRIENDLY_Thrall|r
    .turnin 4941 >>Entregue A sabedoria de Eitrigg
    .accept 4974 >>Aceite Pela Horda!
    .target Eitrigg
    .target Thrall
    .skipgossip
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .subzone 1583,2 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    >>Mate |cRXP_ENEMY_Laceral Mão Negra|r. Pegue dele a |cRXP_LOOT_Cabeça|r
    .complete 4974,1 --Head of Rend Blackhand 1/1
    .mob Rend Blackhand
step
    #completewith next
    .zone Orgrimmar >>Vá para |cFFfa9602Orgrimmar|r
step
    .goto 1454/1,-4125.79,1920.10--c:Orgrimmar,31.74,37.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thrall|r
    .turnin 4974 >>Entregue Pela Horda!
    .accept 6566 >>Aceite O Que o Vento Carrega
    .target Thrall
step
    .goto 1454/1,-4125.79,1920.10--c:Orgrimmar,31.74,37.82
    >>Ouça a história de |cRXP_FRIENDLY_Thrall's|r
    .complete 6566,1 --Thrall's Tale
    .target Thrall
    .skipgossip
step
    .goto 1454/1,-4125.79,1920.10--c:Orgrimmar,31.74,37.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Thrall|r
    .turnin 6566 >>Entregue O Que o Vento Carrega
    .accept 6567 >>Aceite O Campeão da Horda
    .target Thrall
step
    #completewith next
    .goto 1454/1,-4313.46,1676.25--c:Orgrimmar,45.120,63.889
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com|r |cRXP_FRIENDLY_Doraso|r
    .fly Sun Rock Retreat >> Voe para o Retiro Rocha do Sol
    .target Doras
    .zoneskip Stonetalon Mountains
    .zoneskip Desolace
    .zoneskip Feralas
step
    #loop
    .line Desolace,55.50,0.50,53.37,5.77,54.61,10.71,56.20,13.14,60.42,16.17,62.27,19.48,63.38,26.21,62.14,32.17,60.49,37.07,57.27,38.21,53.34,37.51,50.46,42.48,49.55,48.56,49.10,54.18,52.25,59.36,54.52,63.72,55.63,67.41,52.04,71.54,50.53,75.40,47.03,75.15,39.99,78.28,39.79,81.92,41.79,85.27,40.68,89.43,41.44,93.66,41.95,96.04
    .line Feralas,45.47,2.89,45.91,4.75,44.95,7.04,45.03,8.93,45.75,10.64,45.94,12.52,46.43,15.18,46.34,20.94,48.19,23.23
    .goto 1443/1,1738.15,437.09,60,0--c:Desolace,55.50,0.50
    .goto 1443/1,1833.91,279.10,60,0--c:Desolace,53.37,5.77
    .goto 1443/1,1778.16,131.01,60,0--c:Desolace,54.61,10.71
    .goto 1443/1,1706.67,58.16,60,0--c:Desolace,56.20,13.14
    .goto 1443/1,1516.95,-32.68,60,0--c:Desolace,60.42,16.17
    .goto 1443/1,1433.78,-131.91,60,0--c:Desolace,62.27,19.48
    .goto 1443/1,1383.87,-333.67,60,0--c:Desolace,63.38,26.21
    .goto 1443/1,1439.62,-512.35,60,0--c:Desolace,62.14,32.17
    .goto 1443/1,1513.80,-659.24,60,0--c:Desolace,60.49,37.07
    .goto 1443/1,1658.57,-693.42,60,0--c:Desolace,57.27,38.21
    .goto 1443/1,1835.26,-672.44,60,0--c:Desolace,53.34,37.51
    .goto 1443/1,1964.74,-821.43,60,0--c:Desolace,50.46,42.48
    .goto 1443/1,2005.65,-1003.70,60,0--c:Desolace,49.55,48.56
    .goto 1443/1,2025.88,-1172.19,60,0--c:Desolace,49.10,54.18
    .goto 1443/1,1884.26,-1327.48,60,0--c:Desolace,52.25,59.36
    .goto 1443/1,1782.20,-1458.19,60,0--c:Desolace,54.52,63.72
    .goto 1443/1,1732.30,-1568.81,60,0--c:Desolace,55.63,67.41
    .goto 1443/1,1893.70,-1692.63,60,0--c:Desolace,52.04,71.54
    .goto 1443/1,1961.59,-1808.35,60,0--c:Desolace,50.53,75.40
    .goto 1443/1,2118.94,-1800.85,60,0--c:Desolace,47.03,75.15
    .goto 1443/1,2435.45,-1894.69,60,0--c:Desolace,39.99,78.28
    .goto 1443/1,2444.44,-2003.81,60,0--c:Desolace,39.79,81.92
    .goto 1443/1,2354.52,-2104.24,60,0--c:Desolace,41.79,85.27
    .goto 1443/1,2404.43,-2228.95,60,0--c:Desolace,40.68,89.43
    .goto 1443/1,2370.26,-2355.77,60,0--c:Desolace,41.44,93.66
    .goto 1443/1,2347.33,-2427.12,60,0--c:Desolace,41.95,96.04
    .goto 1444/1,2281.50,-2500.57,60,0--c:Feralas,45.47,2.89
    .goto 1444/1,2250.92,-2586.75,60,0--c:Feralas,45.91,4.75
    .goto 1444/1,2317.64,-2692.85,60,0--c:Feralas,44.95,7.04
    .goto 1444/1,2312.08,-2780.42,60,0--c:Feralas,45.03,8.93
    .goto 1444/1,2262.04,-2859.65,60,0--c:Feralas,45.75,10.64
    .goto 1444/1,2248.84,-2946.76,60,0--c:Feralas,45.94,12.52
    .goto 1444/1,2214.78,-3070.01,60,0--c:Feralas,46.43,15.18
    .goto 1444/1,2221.04,-3336.89,60,0--c:Feralas,46.34,20.94
    .goto 1444/1,2092.46,-3442.99,60,0--c:Feralas,48.19,23.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rexxar|r
    >>|cRXP_FRIENDLY_Rexxar|r |cRXP_WARN_patrulha através de |cFFfa9602Desolação|r. Seu caminho de patrulha está marcado no mapa. Siga a seta de ponto de referência para garantir que você cubra todo seu caminho de patrulha|r
    .turnin 6567 >>Entregue O Campeão da Horda
    .accept 6568 >>Aceite O Testamento de Rexxar
    .unitscan Rexxar
step
    #completewith next
    .zone Western Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Ocidentais|r
step
    .goto 1422/0,-1767.30,1134.97--c:Western Plaguelands,50.79,77.85
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Myranda, a Bruxa Velha|r
    .turnin 6568 >>Entregue O Testamento de Rexxar
    .accept 6569 >>Aceite Oculus Illusions
    .target Myranda the Hag
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    >>Mate qualquer tipo de |cRXP_ENEMY_Draconiano|r. Saqueie-os para obter seus |cRXP_LOOT_Black Dragonspawn Olhos|r
    >>|cRXP_WARN_Apenas os |cRXP_ENEMY_Draconiano|r em Pico da Rocha Negra Superior podem soltar os |cRXP_LOOT_Olhos|r
    .complete 6569,1 --Black Dragonspawn Eye 20/20
step
    #completewith next
    .zone Western Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Ocidentais|r
step
    .goto 1422/0,-1767.30,1134.97--c:Western Plaguelands,50.79,77.85
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Myranda, a Bruxa Velha|r
    .turnin 6569 >>Entregue Oculus Illusions
    .accept 6570 >>Aceite Ardeluta
    .target Myranda the Hag
step
    #completewith next
    .zone Dustwallow Marsh >>Vá para |cFFfa9602Pântano Vadeoso|r
step
    #completewith Emberstrife1
    .goto 1445/1,-3829.42,-4981.03--c:Dustwallow Marsh,54.37,84.22
    .subzone 2158 >>Entre no Covil de Ardeluta
step
    #hardcore
    #completewith next
    .cast 19937 >>|cRXP_WARN_Cuidado! Certifique-se de usar o|r |T133608:0|t[Amuleto de Subversão Dracônica] |cRXP_WARN_ANTES de se aproximar de|cRXP_ENEMY_ Ardeluta|r ou ele pode matá-lo|r
    .use 16787
step
    #label Emberstrife1
    .goto 1445/1,-3950.17,-5100.73--c:Dustwallow Marsh,56.67,87.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ardeluta|r
    .use 16787 >>|cRXP_WARN_Use o|r |T133608:0|t[Amuleto de Subversão Dracônica] |cRXP_WARN_para se disfarçar|r
    .turnin 6570 >>Entregue Ardeluta
    .accept 6582 >>Aceite O Teste dos Crânios, Áugure
    .accept 6583 >>Aceite O Teste dos Crânios, Somnus
    .accept 6584 >>Aceite O Teste dos Crânios, Chronalis
    .target Emberstrife
step
    #sticky
    #label SkullofDragons
    >>Abate |cRXP_ENEMY_Áugure|r em |cFFfa9602Hibérnia|r
    >>Abate |cRXP_ENEMY_Somnus|r em |cFFfa9602Pântano das Mágoas|r
    >>Abate |cRXP_ENEMY_Chronalis|r em |cFFfa9602Tanaris|r
    >>Saque-os de suas |cRXP_LOOT_Caveiras|r
    >>|cRXP_WARN_Os locais deles estão marcados no mapa. É recomendado fazer isso com pelo menos 5 jogadores|r
    .complete 6582,1 --The Skull of Scryer 1/1
    .goto 1452/1,-4073.28,5893.55,0--c:Winterspring,52.91,55.77
    .complete 6583,1 --The Skull of Somnus 1/1
    .goto 1435/0,-4192.10,-10420.28,0--c:Swamp of Sorrows,85.85,52.28
    .line Swamp of Sorrows,85.85,52.28,84.66,48.44,80.35,45.41,78.44,50.46,79.44,57.58,77.47,62.39,76.08,66.50,76.25,70.23,82.55,72.08,85.42,63.68,86.68,55.89,85.85,52.28
    .complete 6584,1 --The Skull of Chronalis 1/1
    .goto 1446/1,-4693.40,-8198.92--c:Tanaris,64.85,50.52
    .unitscan Scryer
    .unitscan Somnus
    .unitscan Chronalis
step
    #completewith next
    .zone Winterspring >>Vá para |cFFfa9602Hibérnia|r
step
    #completewith next
    .goto 1452/1,-4368.64,6168.09--c:Winterspring,57.07,49.97
    .subzone 2245 >>Entre na Caverna de Mazthoril
step
    .goto 1452/1,-4073.28,5893.55--c:Winterspring,52.91,55.77
    >>Abate |cRXP_ENEMY_Áugure|r no fundo da caverna. Saque-o de seu |cRXP_LOOT_Caveira|r
    >>|cRXP_WARN_Cuidado com seu|r |T135848:0|t[Sopro Gélido] |cRXP_WARN_habilidade (pulverização AOE na frente dele)|r
    .complete 6582,1 --The Skull of Scryer 1/1
    .unitscan Scryer
step
    #completewith next
    .zone Swamp of Sorrows >>Vá ao |cFFfa9602Pântano das Mágoas|r
step
    #loop
    .goto 1435/0,-4192.10,-10420.28,0--c:Swamp of Sorrows,85.85,52.28
    .line Swamp of Sorrows,85.85,52.28,84.66,48.44,80.35,45.41,78.44,50.46,79.44,57.58,77.47,62.39,76.08,66.50,76.25,70.23,82.55,72.08,85.42,63.68,86.68,55.89,85.85,52.28
    .goto 1435/0,-4192.10,-10420.28,50,0--c:Swamp of Sorrows,85.85,52.28
    .goto 1435/0,-4164.81,-10361.56,50,0--c:Swamp of Sorrows,84.66,48.44
    .goto 1435/0,-4065.94,-10315.23,50,0--c:Swamp of Sorrows,80.35,45.41
    .goto 1435/0,-4022.13,-10392.45,50,0--c:Swamp of Sorrows,78.44,50.46
    .goto 1435/0,-4045.07,-10501.33,50,0--c:Swamp of Sorrows,79.44,57.58
    .goto 1435/0,-3999.88,-10574.88,50,0--c:Swamp of Sorrows,77.47,62.39
    .goto 1435/0,-3968.00,-10637.73,50,0--c:Swamp of Sorrows,76.08,66.50
    .goto 1435/0,-3971.90,-10694.77,50,0--c:Swamp of Sorrows,76.25,70.23
    .goto 1435/0,-4116.41,-10723.06,50,0--c:Swamp of Sorrows,82.55,72.08
    .goto 1435/0,-4182.24,-10594.61,50,0--c:Swamp of Sorrows,85.42,63.68
    .goto 1435/0,-4211.14,-10475.48,50,0--c:Swamp of Sorrows,86.68,55.89
    >>Abate |cRXP_ENEMY_Somnus|r. Saque-o de seu |cRXP_LOOT_Caveira|r
    >>|cRXP_WARN_Cuidado com seu|r |T136007:0|t[Sopro Ácido Corrosivo] |cRXP_WARN_habilidade (pulverização AOE na frente dele)|r
    >>|cRXP_WARN_Ele patrulha em um pequeno círculo sudeste do lago|r
    .complete 6583,1 --The Skull of Somnus 1/1
    .unitscan Somnus
step
    #completewith next
    .zone Tanaris >>Vá a |cFFfa9602Tanaris|r
step
    #completewith next
    .goto 1446/1,-4465.70,-8199.84--c:Tanaris,61.55,50.54
    .subzone 1941 >>Vá para as Cavernas do Tempo
step
    .goto 1446/1,-4693.40,-8198.92--c:Tanaris,64.85,50.52
    >>Abate |cRXP_ENEMY_Chronalis|r. Saque-o de seu |cRXP_LOOT_Caveira|r
    >>|cRXP_WARN_Cuidado com seu|r |T135831:0|t[Sopro de Areia] |cRXP_WARN_habilidade (pulverização AOE na frente dele)|r
    .complete 6584,1 --The Skull of Chronalis 1/1
    .unitscan Chronalis
step
    #requires SkullofDragons
    #completewith next
    .zone Dustwallow Marsh >>Vá para |cFFfa9602Pântano Vadeoso|r
step
    #requires SkullofDragons
    #completewith Emberstrife2
    .goto 1445/1,-3829.42,-4981.03--c:Dustwallow Marsh,54.37,84.22
    .subzone 2158 >>Entre no Covil de Ardeluta
step
    #requires SkullofDragons
    #hardcore
    #completewith next
    .cast 19937 >>|cRXP_WARN_Cuidado! Certifique-se de usar o|r |T133608:0|t[Amuleto de Subversão Dracônica] |cRXP_WARN_ANTES de se aproximar de|cRXP_ENEMY_ Ardeluta|r ou ele pode matá-lo|r
    .use 16787
step
    #label Emberstrife2
    #requires SkullofDragons
    .goto 1445/1,-3950.17,-5100.73--c:Dustwallow Marsh,56.67,87.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ardeluta|r
    .use 16787 >>|cRXP_WARN_Use o|r |T133608:0|t[Amuleto de Subversão Dracônica] |cRXP_WARN_para se disfarçar|r
    .turnin 6582 >>Entregue O Teste dos Crânios, Áugure
    .turnin 6583 >>Entregue O Teste dos Crânios, Somnus
    .turnin 6584 >>Entregue O Teste dos Crânios, Chronalis
    .accept 6585 >>Aceite O Teste dos Crânios, Axtroz
    .target Emberstrife
step
    #completewith next
    .zone Wetlands >>Vá para |cFFfa9602Pantanal|r
step
    #completewith next
    .goto 1437/0,-3509.34,-3436.74--c:Wetlands,75.44,46.76
    .subzone 1038 >>Vá para as Portas da Presa do Arrastarão
step
    #loop
    .goto 1437/0,-3841.42,-3492.42,0--c:Wetlands,83.47,48.78
    .line Wetlands,81.41,48.41,83.47,48.78,85.61,50.89
    .goto 1437/0,-3756.23,-3482.22,30,0--c:Wetlands,81.41,48.41
    .goto 1437/0,-3841.42,-3492.42,30,0--c:Wetlands,83.47,48.78
    .goto 1437/0,-3929.91,-3550.57,30,0--c:Wetlands,85.61,50.89
    >>Abate |cRXP_ENEMY_Axtroz|r. Saque-o de seu |cRXP_LOOT_Caveira|r
    >>|cRXP_WARN_Cuidado com seu|r |T135831:0|t[Sopro Flamejante] |cRXP_WARN_habilidade (pulverização AOE na frente dele)|r
    .complete 6585,1 --The Skull of Axtroz 1/1
    .unitscan Axtroz
step
    #completewith next
    .zone Dustwallow Marsh >>Vá para |cFFfa9602Pântano Vadeoso|r
step
    #completewith Emberstrife3
    .goto 1445/1,-3829.42,-4981.03--c:Dustwallow Marsh,54.37,84.22
    .subzone 2158 >>Entre no Covil de Ardeluta
step
    #hardcore
    #completewith next
    .cast 19937 >>|cRXP_WARN_Cuidado! Certifique-se de usar o|r |T133608:0|t[Amuleto de Subversão Dracônica] |cRXP_WARN_ANTES de se aproximar de|cRXP_ENEMY_ Ardeluta|r ou ele pode matá-lo|r
    .use 16787
step
    #label Emberstrife3
    .goto 1445/1,-3950.17,-5100.73--c:Dustwallow Marsh,56.67,87.64
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ardeluta|r
    .use 16787 >>|cRXP_WARN_Use o|r |T133608:0|t[Amuleto de Subversão Dracônica] |cRXP_WARN_para se disfarçar|r
    .turnin 6585 >>Entregue O Teste dos Crânios, Axtroz
    .accept 6601 >>Aceite Ascensão...
    .target Emberstrife
step
    #completewith next
    .zone Desolace >>Vá a |cFFfa9602Desolação|r
step
    #loop
    .line Desolace,55.50,0.50,53.37,5.77,54.61,10.71,56.20,13.14,60.42,16.17,62.27,19.48,63.38,26.21,62.14,32.17,60.49,37.07,57.27,38.21,53.34,37.51,50.46,42.48,49.55,48.56,49.10,54.18,52.25,59.36,54.52,63.72,55.63,67.41,52.04,71.54,50.53,75.40,47.03,75.15,39.99,78.28,39.79,81.92,41.79,85.27,40.68,89.43,41.44,93.66,41.95,96.04
    .line Feralas,45.47,2.89,45.91,4.75,44.95,7.04,45.03,8.93,45.75,10.64,45.94,12.52,46.43,15.18,46.34,20.94,48.19,23.23
    .goto 1443/1,1738.15,437.09,60,0--c:Desolace,55.50,0.50
    .goto 1443/1,1833.91,279.10,60,0--c:Desolace,53.37,5.77
    .goto 1443/1,1778.16,131.01,60,0--c:Desolace,54.61,10.71
    .goto 1443/1,1706.67,58.16,60,0--c:Desolace,56.20,13.14
    .goto 1443/1,1516.95,-32.68,60,0--c:Desolace,60.42,16.17
    .goto 1443/1,1433.78,-131.91,60,0--c:Desolace,62.27,19.48
    .goto 1443/1,1383.87,-333.67,60,0--c:Desolace,63.38,26.21
    .goto 1443/1,1439.62,-512.35,60,0--c:Desolace,62.14,32.17
    .goto 1443/1,1513.80,-659.24,60,0--c:Desolace,60.49,37.07
    .goto 1443/1,1658.57,-693.42,60,0--c:Desolace,57.27,38.21
    .goto 1443/1,1835.26,-672.44,60,0--c:Desolace,53.34,37.51
    .goto 1443/1,1964.74,-821.43,60,0--c:Desolace,50.46,42.48
    .goto 1443/1,2005.65,-1003.70,60,0--c:Desolace,49.55,48.56
    .goto 1443/1,2025.88,-1172.19,60,0--c:Desolace,49.10,54.18
    .goto 1443/1,1884.26,-1327.48,60,0--c:Desolace,52.25,59.36
    .goto 1443/1,1782.20,-1458.19,60,0--c:Desolace,54.52,63.72
    .goto 1443/1,1732.30,-1568.81,60,0--c:Desolace,55.63,67.41
    .goto 1443/1,1893.70,-1692.63,60,0--c:Desolace,52.04,71.54
    .goto 1443/1,1961.59,-1808.35,60,0--c:Desolace,50.53,75.40
    .goto 1443/1,2118.94,-1800.85,60,0--c:Desolace,47.03,75.15
    .goto 1443/1,2435.45,-1894.69,60,0--c:Desolace,39.99,78.28
    .goto 1443/1,2444.44,-2003.81,60,0--c:Desolace,39.79,81.92
    .goto 1443/1,2354.52,-2104.24,60,0--c:Desolace,41.79,85.27
    .goto 1443/1,2404.43,-2228.95,60,0--c:Desolace,40.68,89.43
    .goto 1443/1,2370.26,-2355.77,60,0--c:Desolace,41.44,93.66
    .goto 1443/1,2347.33,-2427.12,60,0--c:Desolace,41.95,96.04
    .goto 1444/1,2281.50,-2500.57,60,0--c:Feralas,45.47,2.89
    .goto 1444/1,2250.92,-2586.75,60,0--c:Feralas,45.91,4.75
    .goto 1444/1,2317.64,-2692.85,60,0--c:Feralas,44.95,7.04
    .goto 1444/1,2312.08,-2780.42,60,0--c:Feralas,45.03,8.93
    .goto 1444/1,2262.04,-2859.65,60,0--c:Feralas,45.75,10.64
    .goto 1444/1,2248.84,-2946.76,60,0--c:Feralas,45.94,12.52
    .goto 1444/1,2214.78,-3070.01,60,0--c:Feralas,46.43,15.18
    .goto 1444/1,2221.04,-3336.89,60,0--c:Feralas,46.34,20.94
    .goto 1444/1,2092.46,-3442.99,60,0--c:Feralas,48.19,23.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rexxar|r
    >>|cRXP_FRIENDLY_Rexxar|r |cRXP_WARN_patrulha através de |cFFfa9602Desolação|r. Seu caminho de patrulha está marcado no mapa. Siga a seta de ponto de referência para garantir que você cubra todo seu caminho de patrulha|r
    .turnin 6601 >>Entregue Ascensão...
    .accept 6602 >>Aceite Sanguíneo do Arrastarão Negro Campeão
    .unitscan Rexxar
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    .isQuestTurnedIn 6601
    >>Mate |cRXP_ENEMY_General Drakkisath|r. Saqueie-o para obter |cRXP_LOOT_Blood of the Dragão Negro Campeão|r
    .complete 6602,1 --Blood of the Black Dragon Champion 1/1
    .mob General Drakkisath
step
    #completewith next
    .zone Desolace >>Vá a |cFFfa9602Desolação|r
step
    .isQuestComplete 6602
    #loop
    .line Desolace,55.50,0.50,53.37,5.77,54.61,10.71,56.20,13.14,60.42,16.17,62.27,19.48,63.38,26.21,62.14,32.17,60.49,37.07,57.27,38.21,53.34,37.51,50.46,42.48,49.55,48.56,49.10,54.18,52.25,59.36,54.52,63.72,55.63,67.41,52.04,71.54,50.53,75.40,47.03,75.15,39.99,78.28,39.79,81.92,41.79,85.27,40.68,89.43,41.44,93.66,41.95,96.04
    .line Feralas,45.47,2.89,45.91,4.75,44.95,7.04,45.03,8.93,45.75,10.64,45.94,12.52,46.43,15.18,46.34,20.94,48.19,23.23
    .goto 1443/1,1738.15,437.09,60,0--c:Desolace,55.50,0.50
    .goto 1443/1,1833.91,279.10,60,0--c:Desolace,53.37,5.77
    .goto 1443/1,1778.16,131.01,60,0--c:Desolace,54.61,10.71
    .goto 1443/1,1706.67,58.16,60,0--c:Desolace,56.20,13.14
    .goto 1443/1,1516.95,-32.68,60,0--c:Desolace,60.42,16.17
    .goto 1443/1,1433.78,-131.91,60,0--c:Desolace,62.27,19.48
    .goto 1443/1,1383.87,-333.67,60,0--c:Desolace,63.38,26.21
    .goto 1443/1,1439.62,-512.35,60,0--c:Desolace,62.14,32.17
    .goto 1443/1,1513.80,-659.24,60,0--c:Desolace,60.49,37.07
    .goto 1443/1,1658.57,-693.42,60,0--c:Desolace,57.27,38.21
    .goto 1443/1,1835.26,-672.44,60,0--c:Desolace,53.34,37.51
    .goto 1443/1,1964.74,-821.43,60,0--c:Desolace,50.46,42.48
    .goto 1443/1,2005.65,-1003.70,60,0--c:Desolace,49.55,48.56
    .goto 1443/1,2025.88,-1172.19,60,0--c:Desolace,49.10,54.18
    .goto 1443/1,1884.26,-1327.48,60,0--c:Desolace,52.25,59.36
    .goto 1443/1,1782.20,-1458.19,60,0--c:Desolace,54.52,63.72
    .goto 1443/1,1732.30,-1568.81,60,0--c:Desolace,55.63,67.41
    .goto 1443/1,1893.70,-1692.63,60,0--c:Desolace,52.04,71.54
    .goto 1443/1,1961.59,-1808.35,60,0--c:Desolace,50.53,75.40
    .goto 1443/1,2118.94,-1800.85,60,0--c:Desolace,47.03,75.15
    .goto 1443/1,2435.45,-1894.69,60,0--c:Desolace,39.99,78.28
    .goto 1443/1,2444.44,-2003.81,60,0--c:Desolace,39.79,81.92
    .goto 1443/1,2354.52,-2104.24,60,0--c:Desolace,41.79,85.27
    .goto 1443/1,2404.43,-2228.95,60,0--c:Desolace,40.68,89.43
    .goto 1443/1,2370.26,-2355.77,60,0--c:Desolace,41.44,93.66
    .goto 1443/1,2347.33,-2427.12,60,0--c:Desolace,41.95,96.04
    .goto 1444/1,2281.50,-2500.57,60,0--c:Feralas,45.47,2.89
    .goto 1444/1,2250.92,-2586.75,60,0--c:Feralas,45.91,4.75
    .goto 1444/1,2317.64,-2692.85,60,0--c:Feralas,44.95,7.04
    .goto 1444/1,2312.08,-2780.42,60,0--c:Feralas,45.03,8.93
    .goto 1444/1,2262.04,-2859.65,60,0--c:Feralas,45.75,10.64
    .goto 1444/1,2248.84,-2946.76,60,0--c:Feralas,45.94,12.52
    .goto 1444/1,2214.78,-3070.01,60,0--c:Feralas,46.43,15.18
    .goto 1444/1,2221.04,-3336.89,60,0--c:Feralas,46.34,20.94
    .goto 1444/1,2092.46,-3442.99,60,0--c:Feralas,48.19,23.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rexxar|r
    >>|cRXP_FRIENDLY_Rexxar|r |cRXP_WARN_patrulha através de |cFFfa9602Desolação|r. Seu caminho de patrulha está marcado no mapa. Siga a seta de ponto de referência para garantir que você cubra todo seu caminho de patrulha|r
    .turnin 6602 >>Entregue Sanguíneo do Arrastarão Negro Campeão
    .unitscan Rexxar

]])

RXPGuides.RegisterGuide([[
#classic
#tbc

#subgroup Sintonizações
#group Guias de Fim de Jogo
#name Sintonização do Núcleo Derretido
#guideKind attunement
#guideIcon rxp-icon-mc

step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto 1463/0,-634.93,-8093.85--c:Eastern Kingdoms,48.41,63.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Lothos Fendespéril|r
    .accept 7848 >>Aceite Harmonização com o Núcleo
    .target Lothos Riftwaker
step
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entre no Abismo Rocha Negra
    >>|cRXP_WARN_Certifique-se de que você tem um grupo pronto|r
step
    #softcore
    >>Vire à direita antes de entrar em The Lyceum e pegue o |cRXP_LOOT_Fragmento de Núcleo|r no chão fora do portal da instância |cFFfa9602Núcleo Derretido|r
    >>|cRXP_WARN_The fastest way to get here is by doing the 'Lava - Feitiço skip'. This starts from the platform of|r |cRXP_ENEMY_Lorde Incendius|r
    --.link >> |cRXP_WARN_Click here for video reference|r
    .complete 7848,1 --Core Fragment 1/1
    --VV TODO: Lava skip video
step
    #hardcore
    >>Vire à direita antes de entrar em The Lyceum e pegue o |cRXP_LOOT_Fragmento de Núcleo|r no chão fora do portal da instância |cFFfa9602Núcleo Derretido|r
    .complete 7848,1 --Core Fragment 1/1
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    .goto 1463/0,-634.93,-8093.85--c:Eastern Kingdoms,48.41,63.82
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Lothos Fendespéril|r
    .turnin 7848 >>Entregue Harmonização com o Núcleo
    .target Lothos Riftwaker
    .isQuestComplete 7848

]])

RXPGuides.RegisterGuide([[
#classic
#tbc

#group Guias de Fim de Jogo
#subgroup Sintonizações
#name Blackwing Lair Attunement
#guideKind attunement
#guideIcon rxp-icon-bwl

step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #hardcore
    .goto 1463/0,-750.45,-8115.64,10,0--c:Eastern Kingdoms,48.94,63.92
    .goto 1463/0,-765.71,-8159.24,10,0--c:Eastern Kingdoms,49.01,64.12
    .goto 1463/0,-789.69,-8152.70--c:Eastern Kingdoms,49.12,64.09
    .use 18987 >>Mate o |cRXP_ENEMY_Intendente do Escudo Marcado|r. Saqueie-o para obter |T133473:0|t[|cRXP_LOOT_Comando do Mão Negra|r]. Use-o para aceitar a missão
    >>|cRXP_WARN_Este é um elite forte de nível 55. Faça isso com um grupo por segurança|r
    >>|cRXP_WARN_Ele fica no corredor à direita do portal da instância do Pico da Rocha Negra|r
    .collect 18987,1,7761 --Blackhand's Command 1/1
    .accept 7761 >>Aceite Comando da Mão Negra
    .unitscan Scarshield Quartermaster
step
    #softcore
    .goto 1463/0,-750.45,-8115.64,10,0--c:Eastern Kingdoms,48.94,63.92
    .goto 1463/0,-765.71,-8159.24,10,0--c:Eastern Kingdoms,49.01,64.12
    .goto 1463/0,-789.69,-8152.70--c:Eastern Kingdoms,49.12,64.09
    .use 18987 >>Mate o |cRXP_ENEMY_Intendente do Escudo Marcado|r. Saqueie-o para obter |T133473:0|t[|cRXP_LOOT_Comando do Mão Negra|r]. Use-o para aceitar a missão
    >>|cRXP_WARN_Ele fica no corredor à direita do portal da instância do Pico da Rocha Negra|r
    .collect 18987,1,7761 --Blackhand's Command 1/1
    .accept 7761 >>Aceite Comando da Mão Negra
    .unitscan Scarshield Quartermaster
step
    #completewith next
    .goto 1463/0,-752.63,-8109.10--c:Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Esta é uma masmorra para 10 jogadores. Você ou alguém do seu grupo deve ter o|r |T133343:0|t[|cRXP_LOOT_Selo da Ascensão|r] |cRXP_WARN_para conseguir entrar no Pico Rocha Negra Superior|r
step
    >>Clique na |cRXP_PICK_Marca de Drakkisath|r na sala final do Pico da Rocha Negra Superior, atrás de |cRXP_ENEMY_General Drakkisath|r
    .turnin 7761 >>Entregue Comando da Mão Negra

]])

RXPGuides.RegisterGuide([[
#classic
#tbc
#forever

#group Guias de Fim de Jogo
#subgroup Chaves
#name Chave do Pico da Rocha Negra Superior
#guideKind key
#guideIcon rxp-icon-ring

step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1583 >>Entre no Pico da Rocha Negra
    >>|cRXP_WARN_Certifique-se de que você tem um grupo pronto|r
step
    >>Mate todos os tipos de inimigos em Blackrock Spire até obter um |T135725:0|t[|cRXP_LOOT_Unadorned Selo da Ascensão|r]
    .collect 12219,1,4742 --Unadorned Seal of Ascension
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Acrídeo <Legião do Escudo Marcado>|r
    >>|cRXP_WARN_Ao entrar em Hordemar City no início da masmorra, ele estará localizado em uma plataforma à sua esquerda|r
    .accept 4742 >>Aceite o Selo da Ascensão
    .target Scarshield Infiltrator
    .target Vaelan
step
    >>Mate |cRXP_ENEMY_Grão-lorde Omokk|r. Saque |cRXP_LOOT_Gemstone of Spirestone|r dele
    >>Mate |cRXP_ENEMY_Senhor da Guerra Voone|r. Saque |cRXP_LOOT_Gemstone of Smolderthorn|r dele
    >>Mate |cRXP_ENEMY_Lorde Supremo Wyrmthalak|r. Saque |cRXP_LOOT_Gemstone of Bloodaxe|r dele
    >>|cRXP_WARN_Os|r |cRXP_LOOT_Gemstones|r |cRXP_WARN_têm ~30% de chance de queda. Você provavelmente terá que completar múltiplas execuções de LBRS|r
    .complete 4742,1 --Gemstone of Spirestone 1/1
    .target +Highlord Omokk
    .complete 4742,2 --Gemstone of Smolderthorn 1/1
    .target +War Master Voone
    .complete 4742,3 --Gemstone of Bloodaxe 1/1
    .target +Overlord Wyrmthalak
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Acrídeo <Legião do Escudo Marcado>|r
    >>|cRXP_WARN_Ao entrar em Hordemar City no início da masmorra, ele estará localizado em uma plataforma à sua esquerda|r
    .turnin 4742 >>Entregue o Selo da Ascensão
    .accept 4743 >>Aceite o Selo da Ascensão
    .target Scarshield Infiltrator
    .target Vaelan
step
    #completewith ForgedSeal
    .use 12339 >>|cRXP_WARN_Abra|r |T132595:0|t[Vaelan's Gift] |cRXP_WARN_para obter|r |T133276:0|t[|cRXP_LOOT_Selo da Ascensão de Metal Bruto|r] |cRXP_WARN_e|r |T134334:0|t[|cRXP_LOOT_Orbe de Energia Dracônica|r]
    .collect 12323,1,4743,1 --Unforged Seal of Ascension
    .collect 12300,1,4743,1 --Orb of Draconic Energy
step
    #completewith next
    .zone Dustwallow Marsh >>Vá para |cFFfa9602Pântano Vadeoso|r
step
    #softcore
    .goto 1445/1,-3829.42,-4981.03--c:Dustwallow Marsh,54.37,84.22
    .subzone 2158 >>Entre no Covil de Ardeluta
    >>|cRXP_WARN_Você precisará de um grupo de pelo menos 3 jogadores para completar esta próxima seção|r
step
    #hardcore
    .goto 1445/1,-3829.42,-4981.03--c:Dustwallow Marsh,54.37,84.22
    .subzone 2158 >>Entre no Covil de Ardeluta
    >>|cRXP_WARN_Você precisará de um grupo de pelo menos 3 jogadores para completar esta próxima seção, incluindo um tanque e um curador para segurança!|r
step
    #completewith next
    .cast 16057 >>|cRXP_WARN_Coloque o|r |T133276:0|t[|cRXP_LOOT_Selo da Ascensão de Metal Bruto|r] |cRXP_WARN_no chão antes de puxar|r |cRXP_ENEMY_Ardeluta|r
    .use 12323
step
    #label ForgedSeal
    .goto 1445/1,-3950.17,-5100.73--c:Dustwallow Marsh,56.67,87.64
    .use 12300 >>|cRXP_WARN_Ataque|r |cRXP_ENEMY_Ardeluta|r. |cRXP_WARN_Quando ele estiver abaixo de 10% dos pontos de vida, use o|r |T134334:0|t[|cRXP_LOOT_Orbe de Energia Dracônica|r] |cRXP_WARN_para ganhar controle de|r |cRXP_ENEMY_Ardeluta|r
    >>|cRXP_WARN_Lance|r |T135824:0|t[Chamas da Revoada Negra] |cRXP_WARN_para forjar o|r |T133276:0|t[|cRXP_LOOT_Selo da Ascensão de Metal Bruto|r] |cRXP_WARN_que você colocou no chão|r
    >>Uma vez concluído, pegue o |cRXP_PICK_Selo da Ascensão Forjado|r no chão
    .complete 4743,1 --Forged Seal of Ascension
    .mob Emberstrife
step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1583 >>Entre no Pico da Rocha Negra
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Acrídeo <Legião do Escudo Marcado>|r
    >>|cRXP_WARN_Ao entrar em Hordemar City no início da masmorra, ele estará localizado em uma plataforma à sua esquerda|r
    .turnin 4743 >>Entregue o Selo da Ascensão
    .target Scarshield Infiltrator
    .target Vaelan

]])

RXPGuides.RegisterGuide([[
#classic
#tbc
#forever

<< Alliance
#group Guias de Fim de Jogo
#subgroup Chaves
#name Chave de Scolomântia (A)
#guideKind key
#guideIcon rxp-icon-key-2

step
    #sticky
    #label ThoriumBars
    >>|cRXP_WARN_Vá para a Casa de Leilões em qualquer Cidade Principal e compre 2|r |T133221:0|t[Thorium Bars]
    .collect 12359,2,5801,1 --Thorium Bar x2
step
    #completewith next
	.zone Ironforge >> Vá para |cFFfa9602Ironforge|r
step
    #loop
    .goto 1455/0,-977.66,-4674.76,0--c:Ironforge,33.4,20.0
    .goto 1455/0,-977.66,-4674.76,70,0--c:Ironforge,33.4,20.0
    .goto 1455/0,-915.99,-4894.25,70,0--c:Ironforge,25.6,61.6
    .goto 1455/0,-1225.92,-4979.72,70,0--c:Ironforge,64.8,77.8
    .goto 1455/0,-1271.77,-4822.49,70,0--c:Ironforge,70.6,48.0
    .goto 1455/0,-1227.50,-4688.48,70,0--c:Ironforge,65.0,22.6
    .goto 1455/0,-1112.07,-4624.11,70,0--c:Ironforge,50.4,10.4
    .goto 1455/0,-971.34,-4680.04,70,0--c:Ironforge,32.6,21.0
    .goto 1455/0,-1036.17,-4777.12,70,0--c:Ironforge,40.8,39.4
    .goto 1455/0,-1118.39,-4867.87,70,0--c:Ironforge,51.2,56.6
    .goto 1455/0,-1154.76,-4754.96,70,0--c:Ironforge,55.8,35.2
    .goto 1455/0,-974.50,-4687.42,70,0--c:Ironforge,33.0,22.4
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mensageiro Desçomalho|r
    >>|cRXP_FRIENDLY_Mensageiro Desçomalho|r |cRXP_WARN_patrulha toda Altaforja|r
    >>|cRXP_WARN_Esta missão também pode ser aceita em|r |cFFfa9602Stormwind City|r |cRXP_WARN_ou|r |cFFfa9602Darnassus|r
    .acceptmultiple 5091,5090,5066 >> Aceite Um chamado às armas: as Terras Pestilentas!
    .unitscan Courier Hammerfall --IF
    .unitscan Herald Moonstalker --DARN
    .unitscan Crier Goodman --SW
    .isQuestAvailable 5092
step
    #requires ThoriumBars
    #completewith ClearTheWayPU
    .subzone 3197 >>Vá para Chillwind Camp em |cFFfa9602Terras Pestilentas Ocidentais|r
step
    #requires ThoriumBars
    #optional
    .isOnQuest 5066
    .goto 1422/0,-1419.52,957.78--c:Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .turnin 5066 >> Entregue Um chamado às armas: as Terras Pestilentas!
    .accept 5092 >> Aceite Abrindo caminho
    .target Commander Ashlam Valorfist
step
    #requires ThoriumBars
    #optional
    .isQuestTurnedIn 5066
    .goto 1422/0,-1419.52,957.78--c:Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .accept 5092 >> Aceite Abrindo caminho
    .target Commander Ashlam Valorfist
step
    #requires ThoriumBars
    #optional
    .isOnQuest 5091
    .goto 1422/0,-1419.52,957.78--c:Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .turnin 5091 >> Entregue Um chamado às armas: as Terras Pestilentas!
    .accept 5092 >> Aceite Abrindo caminho
    .target Commander Ashlam Valorfist
step
    #requires ThoriumBars
    #optional
    .isQuestTurnedIn 5091
    .goto 1422/0,-1419.52,957.78--c:Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .accept 5092 >> Aceite Abrindo caminho
    .target Commander Ashlam Valorfist
step
    #requires ThoriumBars
    .isOnQuest 5090
    .goto 1422/0,-1419.52,957.78--c:Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .turnin 5090 >> Entregue Um chamado às armas: as Terras Pestilentas!
    .accept 5092 >> Aceite Abrindo caminho
    .target Commander Ashlam Valorfist
step
    #requires ThoriumBars
    #label ClearTheWayPU
    .isQuestTurnedIn 5090
    .goto 1422/0,-1419.52,957.78--c:Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .accept 5092 >> Aceite Abrindo caminho
    .target Commander Ashlam Valorfist
step
    #loop
    .goto 1422/0,-1729.03,1172.52,0--c:Western Plaguelands,49.90,76.54
    .goto 1422/0,-1677.43,1062.73,60,0--c:Western Plaguelands,48.70,80.37
    .goto 1422/0,-1729.03,1172.52,60,0--c:Western Plaguelands,49.90,76.54
    .goto 1422/0,-1771.17,1183.99,60,0--c:Western Plaguelands,50.88,76.14
    .goto 1422/0,-1735.48,1052.12,60,0--c:Western Plaguelands,50.05,80.74
    >>Mate |cRXP_ENEMY_Esfoladores Descarnados|r e |cRXP_ENEMY_Carniçais Salivantes|r
    .complete 5092,1 -- Skeletal Flayer slain (10)
    .mob +Skeletal Flayer
    .complete 5092,2 -- Slavering Ghoul slain (10)
    .mob +Slavering Ghoul
step
    .goto 1422/0,-1419.52,957.78--c:Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .accept 5098 >> Aceite Você não vê as torres?
    .target Commander Ashlam Valorfist
step
    .goto 1422/0,-1590.62,1327.46,-1--c:Western Plaguelands,46.681,71.135
    .goto 1422/0,-1585.33,1326.86,-1--c:Western Plaguelands,46.558,71.156
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_ao lado da entrada da torre. Dá para fazer isso sem atrair o |cRXP_ENEMY_Senhor da Guerra Descarnado|r elite que está lá dentro|r
    .complete 5098,4 --Tower Four marked
step
    .goto 1422/0,-1484.66,1551.52,-1--c:Western Plaguelands,44.217,63.319
    .goto 1422/0,-1485.95,1556.91,-1--c:Western Plaguelands,44.247,63.131
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_ao lado da entrada da torre. Dá para fazer isso sem atrair o |cRXP_ENEMY_Senhor da Guerra Descarnado|r elite que está lá dentro|r
    .complete 5098,3 --Tower Three marked
step
    .goto 1422/0,-1403.35,1471.66,-1--c:Western Plaguelands,42.326,66.105
    .goto 1422/0,-1407.48,1468.30,-1--c:Western Plaguelands,42.422,66.222
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_ao lado da entrada da torre. Dá para fazer isso sem atrair o |cRXP_ENEMY_Senhor da Guerra Descarnado|r elite que está lá dentro|r
    .complete 5098,2 --Tower Two marked
step
    .goto 1422/0,-1308.32,1315.25,-1--c:Western Plaguelands,40.116,71.561
    .goto 1422/0,-1304.97,1310.89,-1--c:Western Plaguelands,40.038,71.713
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_ao lado da entrada da torre. Dá para fazer isso sem atrair o |cRXP_ENEMY_Senhor da Guerra Descarnado|r elite que está lá dentro|r
    .complete 5098,1 --Tower One marked
step
    .goto 1422/0,-1419.52,957.78--c:Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .turnin 5098 >> Entregue Você não vê as torres?
    .accept 5533 >> Aceite Scolomântia
    .target Commander Ashlam Valorfist
step
    #completewith SkeletalFragments
    .isQuestTurnedIn 5098
    .destroy 12815 >> Destrua a |T135432:0|t[Tocha Sinalizadora]
step
    .goto 1422/0,-1417.93,965.15--c:Western Plaguelands,42.665,83.774
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alquimista Arvignon|r
    .turnin 5533 >>Entregue Scolomântia
    .accept 5537 >>Aceite Fragmentos de Ossos
    .target Alchemist Arbington
step
    #label SkeletalFragments
    #loop
	.line Western Plaguelands,46.4,70.0,45.6,72.2,42.6,71.4,41.6,73.2,38.8,71.0,38.8,68.2,40.4,66.4,42.6,70.0,43.4,64.4,45.8,65.8,46.4,70.0
	.goto 1422/0,-1578.53,1360.00,60,0--c:Western Plaguelands,46.40,70.00
	.goto 1422/0,-1544.13,1296.93,60,0--c:Western Plaguelands,45.60,72.20
	.goto 1422/0,-1415.13,1319.87,60,0--c:Western Plaguelands,42.60,71.40
	.goto 1422/0,-1372.13,1268.27,60,0--c:Western Plaguelands,41.60,73.20
	.goto 1422/0,-1251.73,1331.33,60,0--c:Western Plaguelands,38.80,71.00
	.goto 1422/0,-1251.73,1411.60,60,0--c:Western Plaguelands,38.80,68.20
	.goto 1422/0,-1320.53,1463.20,60,0--c:Western Plaguelands,40.40,66.40
	.goto 1422/0,-1415.13,1360.00,60,0--c:Western Plaguelands,42.60,70.00
	.goto 1422/0,-1449.53,1520.53,60,0--c:Western Plaguelands,43.40,64.40
	.goto 1422/0,-1552.73,1480.40,60,0--c:Western Plaguelands,45.80,65.80
	.goto 1422/0,-1578.53,1360.00,60,0--c:Western Plaguelands,46.40,70.00
    >>Mate |cRXP_ENEMY_Carrascos Descarnados|r e |cRXP_ENEMY_Acólitos Descarnados|r. Pegue os |cRXP_LOOT_Fragmentos de Ossos|r
    .complete 5537,1 -- Collect Skeletal Fragments (x15)
    .mob Skeletal Executioner
    .mob Skeletal Acolyte
step
    .goto 1422/0,-1417.93,965.15--c:Western Plaguelands,42.665,83.774
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alquimista Arvignon|r
    .turnin 5537 >>Entregue Fragmentos de Ossos
    .accept 5538 >>Aceite Mold Rhymes With...
    .target Alchemist Arbington
step
    #completewith next
    .subzone 976 >>Voe para Gadgetzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3769.49,-7200.26--c:Tanaris,51.46,28.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rugov A. Massoaço|r
    >>|cRXP_WARN_Entregar esta missão exige que você pague 15 Ouro|r
    .turnin 5538 >>Entregue Mold Rhymes With...
    .accept 5801 >>Aceite Fogo Plume Forged
    .target Krinkle Goodsteel
step
    >>|cRXP_WARN_Se você não os comprou antes, vá para a Casa de Leilões em qualquer grande cidade e compre 2|r |T133221:0|t[Thorium Bars]
    .collect 12359,2,5801,1 --Thorium Bar x2
step
    #completewith next
    .goto 1446/1,-3738.16,-7224.87--c:Tanaris,51.006,29.345
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bera Rochamalho|r
    .fly Un'Goro >> Voe para a Cratera Un'Goro
    .target Bera Stonehammer
    .zoneskip Un'Goro Crater
step
    #completewith next
    .goto 1449/1,-1302.61,-7139.81,100 >>Voe para o topo da montanha em Fogo Plume Serra--c:Un'Goro Crater,49.62,47.56
step
    .goto 1449/1,-1290.03,-7126.99--c:Un'Goro Crater,49.28,47.04
    .use 14644 >>|cRXP_WARN_Use o|r |T134457:0|t[Molde de Chave-mestra] |cRXP_WARN_na piscina de lava para criar a|r |cRXP_LOOT_Chave-mestra Inacabada|r
    .complete 5801,1 --Unfinished Skeleton Key (1)
step
    #completewith next
    .subzone 3197 >>Vá para Chillwind Camp em |cFFfa9602Terras Pestilentas Ocidentais|r
step
    .goto 1422/0,-1417.93,965.15--c:Western Plaguelands,42.665,83.774
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alquimista Arvignon|r
    .turnin 5801 >>Entregue Fogo Plume Forged
    .accept 5803 >>Aceite Araj's Scarab
    .target Alchemist Arbington
step
    #completewith ArajTheSummoner
    .goto 1422/0,-1544.13,1380.64,100 >>Voe para o centro das Ruínas de Andorhal--c:Western Plaguelands,45.60,69.28
step
    #softcore
    .goto 1422/0,-1544.13,1380.64--c:Western Plaguelands,45.60,69.28
    >>Mate |cRXP_ENEMY_Araj, o Evocador|r. Saque |cRXP_PICK_Filactério de Araj|r do chão para |cRXP_LOOT_Scarab de Araj|r
    >>|cRXP_ENEMY_Araj|r |cRXP_WARN_é uma élite poderosa. É recomendado matá-lo em um grupo de pelo menos 3 jogadores|r
    .use 12650 >>|cRXP_WARN_Use um|r |T134961:0|t[Amortecedor Sintonizado] |cRXP_WARN_nele se você tiver um|r
    .complete 5803,1 --Araj's Scarab (1x)
    .mob Araj the Summoner
    .itemcount 12650,1 --Attuned Dampener
step
    #softcore
    #label ArajTheSummoner
    .goto 1422/0,-1544.13,1380.64--c:Western Plaguelands,45.60,69.28
    >>Mate |cRXP_ENEMY_Araj, o Evocador|r. Saque |cRXP_PICK_Filactério de Araj|r do chão para |cRXP_LOOT_Scarab de Araj|r
    >>|cRXP_ENEMY_Araj|r |cRXP_WARN_é uma élite poderosa. É recomendado matá-lo em um grupo de pelo menos 3 jogadores|r
    .complete 5803,1 --Araj's Scarab (1x)
    .mob Araj the Summoner
step
    #hardcore
    .goto 1422/0,-1544.13,1380.64--c:Western Plaguelands,45.60,69.28
    >>Mate |cRXP_ENEMY_Araj, o Evocador|r. Saque |cRXP_PICK_Filactério de Araj|r do chão para |cRXP_LOOT_Scarab de Araj|r
    >>|cRXP_ENEMY_Araj|r |cRXP_WARN_é uma élite poderosa e está cercado por muitos inimigos, derrote-os cuidadosamente. É recomendado matá-lo em um grupo de pelo menos 4 jogadores|r
    .use 12650 >>|cRXP_WARN_Use um|r |T134961:0|t[Amortecedor Sintonizado] |cRXP_WARN_nele se você tiver um|r
    .complete 5803,1 --Araj's Scarab (1x)
    .mob Araj the Summoner
    .itemcount 12650,1 --Attuned Dampener
step
    #hardcore
    #label ArajTheSummoner
    .goto 1422/0,-1544.13,1380.64--c:Western Plaguelands,45.60,69.28
    >>Mate |cRXP_ENEMY_Araj, o Evocador|r. Saque |cRXP_PICK_Filactério de Araj|r do chão para |cRXP_LOOT_Scarab de Araj|r
    >>|cRXP_ENEMY_Araj|r |cRXP_WARN_é uma élite poderosa e está cercado por muitos inimigos, derrote-os cuidadosamente. É recomendado matá-lo em um grupo de pelo menos 4 jogadores|r
    .complete 5803,1 --Araj's Scarab (1x)
    .mob Araj the Summoner
step
    .goto 1422/0,-1417.93,965.15--c:Western Plaguelands,42.665,83.774
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alquimista Arvignon|r
    .turnin 5803 >>Entregue Araj's Scarab
    .target Alchemist Arbington
step
    .goto 1422/0,-1417.93,965.15--c:Western Plaguelands,42.665,83.774
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alquimista Arvignon|r
    .turnin 5505 >>Entregue A Chave para Scolomântia
    .target Alchemist Arbington

]])

RXPGuides.RegisterGuide([[
#classic
#tbc
#forever

<< Horde
#group Guias de Fim de Jogo
#subgroup Chaves
#name Chave de Scolomântia (H)
#guideKind key
#guideIcon rxp-icon-key-2

step
    #sticky
    #label ThoriumBars
    >>|cRXP_WARN_Vá para a Casa de Leilões em qualquer Cidade Principal e compre 2|r |T133221:0|t[Thorium Bars]
    .collect 12359,2,5801,1 --Thorium Bar x2
step
    #completewith next
    .zone Undercity >>Vá para |cFFfa9602Cidade Baixa|r
step
    #loop
    .goto 1458/0,226.29,1582.54,0--c:Undercity,67.43,46.15
    .goto 1458/0,226.29,1582.54,50,0--c:Undercity,67.43,46.15
    .goto 1458/0,189.83,1547.40,50,0--c:Undercity,71.23,51.64
    .goto 1458/0,172.94,1595.08,50,0--c:Undercity,72.99,44.19
    .goto 1458/0,192.90,1645.91,50,0--c:Undercity,70.91,36.25
    .goto 1458/0,241.54,1663.25,50,0--c:Undercity,65.84,33.54
    .goto 1458/0,288.93,1643.92,50,0--c:Undercity,60.90,36.56
    .goto 1458/0,308.22,1594.38,50,0--c:Undercity,58.89,44.30
    .goto 1458/0,288.17,1547.08,50,0--c:Undercity,60.98,51.69
    .goto 1458/0,239.33,1528.19,50,0--c:Undercity,66.07,54.64
    .goto 1458/0,193.86,1548.36,50,0--c:Undercity,70.81,51.49
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Emissário Baltazar|r
    .acceptmultiple 5093,5094,5095 >>Aceite Um chamado às armas: as Terras Pestilentas!
    >>|cRXP_WARN_Esta missão também pode ser aceita em|r |cFFfa9602Orgrimmar|r |cRXP_WARN_ou|r |cFFfa9602Thunder Blefe|r
    .unitscan Warcaller Gorlach --ORG
    .unitscan Harbinger Balthazadd --UC
    .unitscan Bluff Runner Windstrider --TB
    .isQuestAvailable 5096
    --VV TODO: Patrol paths
step
    #requires ThoriumBars
	#completewith ScarletDiversionsPU
	.subzone 152 >> Voe para o Baluarte em |cFFfa9602Tirisfal Glades|r
step
    #optional
    #requires ThoriumBars
    .goto 1420/0,-724.01,1761.28--c:Tirisfal Glades,83.15,68.92
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Arcabuz|r
    .turnin 5093 >>Entregue Um chamado às armas: as Terras Pestilentas!
    .accept 5096 >>Aceite Distrações escarlate
	.target High Executor Derrington
    .isOnQuest 5093
step
    #optional
    #requires ThoriumBars
    .goto 1420/0,-724.01,1761.28--c:Tirisfal Glades,83.15,68.92
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Arcabuz|r
    .accept 5096 >>Aceite Distrações escarlate
	.target High Executor Derrington
    .isQuestTurnedIn 5093
step
    #optional
    #requires ThoriumBars
    .goto 1420/0,-724.01,1761.28--c:Tirisfal Glades,83.15,68.92
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Arcabuz|r
    .turnin 5094 >>Entregue Um chamado às armas: as Terras Pestilentas!
    .accept 5096 >>Aceite Distrações escarlate
	.target High Executor Derrington
    .isOnQuest 5094
step
    #optional
    #requires ThoriumBars
    .goto 1420/0,-724.01,1761.28--c:Tirisfal Glades,83.15,68.92
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Arcabuz|r
    .accept 5096 >>Aceite Distrações escarlate
	.target High Executor Derrington
    .isQuestTurnedIn 5094
step
    #requires ThoriumBars
    .goto 1420/0,-724.01,1761.28--c:Tirisfal Glades,83.15,68.92
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Arcabuz|r
    .turnin 5095 >>Entregue Um chamado às armas: as Terras Pestilentas!
    .accept 5096 >>Aceite Distrações escarlate
	.target High Executor Derrington
    .isOnQuest 5095
step
	.goto 1422/0,-724.98,1756.17--c:Western Plaguelands,26.55,56.18
	>>Clique na |cRXP_PICK_Caixa de Explosivos|r perto da fogueira
	.collect 12814,1,5095,1 --Flame in a Bottle (1)
    .isOnQuest 5095
step
    #label ScarletDiversionsPU
    #requires ThoriumBars
    .goto 1420/0,-724.01,1761.28--c:Tirisfal Glades,83.15,68.92
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Arcabuz|r
    .accept 5096 >>Aceite Distrações escarlate
	.target High Executor Derrington
    .isQuestTurnedIn 5095
step
    .goto 1422/0,-1324.83,1881.73--c:Western Plaguelands,40.5,51.8
    .use 12807 >>Clique na |cRXP_PICK_Tenda de Comando|r e use seu |T132484:0|t[Estandarte do Flagelo]
	>>|cRXP_WARN_Esses inimigos são relativamente difíceis e podem atrair outros para o combate, então tenha cuidado|r
    .complete 5096,1 --Destroy the command tent and plant the Scourge banner in the camp (1)
step
    .goto 1420/0,-724.01,1761.28--c:Tirisfal Glades,83.15,68.92
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Arcabuz|r
    .turnin 5096 >>Entregue Distrações escarlate
    .accept 5098 >>Aceite Você não vê as torres?
	.target High Executor Derrington
step
    .goto 1422/0,-1590.62,1327.46,-1--c:Western Plaguelands,46.681,71.135
    .goto 1422/0,-1585.33,1326.86,-1--c:Western Plaguelands,46.558,71.156
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_ao lado da entrada da torre. Dá para fazer isso sem atrair o |cRXP_ENEMY_Senhor da Guerra Descarnado|r elite que está lá dentro|r
    .complete 5098,4 --Tower Four marked
step
    .goto 1422/0,-1484.66,1551.52,-1--c:Western Plaguelands,44.217,63.319
    .goto 1422/0,-1485.95,1556.91,-1--c:Western Plaguelands,44.247,63.131
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_ao lado da entrada da torre. Dá para fazer isso sem atrair o |cRXP_ENEMY_Senhor da Guerra Descarnado|r elite que está lá dentro|r
    .complete 5098,3 --Tower Three marked
step
    .goto 1422/0,-1403.35,1471.66,-1--c:Western Plaguelands,42.326,66.105
    .goto 1422/0,-1407.48,1468.30,-1--c:Western Plaguelands,42.422,66.222
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_ao lado da entrada da torre. Dá para fazer isso sem atrair o |cRXP_ENEMY_Senhor da Guerra Descarnado|r elite que está lá dentro|r
    .complete 5098,2 --Tower Two marked
step
    .goto 1422/0,-1308.32,1315.25,-1--c:Western Plaguelands,40.116,71.561
    .goto 1422/0,-1304.97,1310.89,-1--c:Western Plaguelands,40.038,71.713
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_ao lado da entrada da torre. Dá para fazer isso sem atrair o |cRXP_ENEMY_Senhor da Guerra Descarnado|r elite que está lá dentro|r
    .complete 5098,1 --Tower One marked
step
    .goto 1420/0,-724.01,1761.28--c:Tirisfal Glades,83.15,68.92
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alto-executor Arcabuz|r
    .turnin 5098 >>Entregue Você não vê as torres?
    .accept 838 >>Aceite Scolomântia
	.target High Executor Derrington
 step
    #completewith SkeletalFragments
    .isQuestTurnedIn 5098
    .destroy 12815 >> Destrua a |T135432:0|t[Tocha Sinalizadora]
step
 	#era/som
    .goto 1420/0,-729.88,1751.95--c:Tirisfal Glades,83.28,69.23
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Trépido|r
    .turnin 838 >>Entregue Scolomântia
    .accept 964 >>Aceite Fragmentos de Ossos
	.target Apothecary Dithers
step
    #label SkeletalFragments
    #loop
	.line Western Plaguelands,46.4,70.0,45.6,72.2,42.6,71.4,41.6,73.2,38.8,71.0,38.8,68.2,40.4,66.4,42.6,70.0,43.4,64.4,45.8,65.8,46.4,70.0
	.goto 1422/0,-1578.53,1360.00,60,0--c:Western Plaguelands,46.40,70.00
	.goto 1422/0,-1544.13,1296.93,60,0--c:Western Plaguelands,45.60,72.20
	.goto 1422/0,-1415.13,1319.87,60,0--c:Western Plaguelands,42.60,71.40
	.goto 1422/0,-1372.13,1268.27,60,0--c:Western Plaguelands,41.60,73.20
	.goto 1422/0,-1251.73,1331.33,60,0--c:Western Plaguelands,38.80,71.00
	.goto 1422/0,-1251.73,1411.60,60,0--c:Western Plaguelands,38.80,68.20
	.goto 1422/0,-1320.53,1463.20,60,0--c:Western Plaguelands,40.40,66.40
	.goto 1422/0,-1415.13,1360.00,60,0--c:Western Plaguelands,42.60,70.00
	.goto 1422/0,-1449.53,1520.53,60,0--c:Western Plaguelands,43.40,64.40
	.goto 1422/0,-1552.73,1480.40,60,0--c:Western Plaguelands,45.80,65.80
	.goto 1422/0,-1578.53,1360.00,60,0--c:Western Plaguelands,46.40,70.00
    >>Mate |cRXP_ENEMY_Carrascos Descarnados|r e |cRXP_ENEMY_Acólitos Descarnados|r. Pegue os |cRXP_LOOT_Fragmentos de Ossos|r
    .complete 964,1 -- Collect Skeletal Fragments (x15)
    .mob Skeletal Executioner
    .mob Skeletal Acolyte
step
    .goto 1420/0,-729.88,1751.95--c:Tirisfal Glades,83.28,69.23
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Trépido|r
    .turnin 964 >>Entregue Fragmentos de Ossos
    .accept 5514 >>Aceite Mold Rhymes With...
	.target Apothecary Dithers
step
    #completewith next
    .subzone 976 >>Voe para Gadgetzan em |cFFfa9602Tanaris|r
step
    .goto 1446/1,-3769.49,-7200.26--c:Tanaris,51.46,28.81
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Rugov A. Massoaço|r
    >>|cRXP_WARN_Entregar esta missão exige que você pague 15 Ouro|r
    .turnin 5514 >>Entregue Mold Rhymes With...
    .accept 5802 >>Aceite Fogo Plume Forged
    .target Krinkle Goodsteel
step
    >>|cRXP_WARN_Se você não os comprou antes, vá para a Casa de Leilões em qualquer grande cidade e compre 2|r |T133221:0|t[Thorium Bars]
    .collect 12359,2,5802,1 --Thorium Bar x2
step
    #completewith next
    .goto 1451/1,841.46,-6810.15--c:Silithus,48.69,36.67
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Runk Adestra Vento|r
    .fly Un'Goro >>Voe para a Cratera Un'Goro
	.target Runk Windtamer
	.zoneskip Un'Goro Crater
step
    #completewith next
    .goto 1449/1,-1302.61,-7139.81,100 >>Voe para o topo da montanha em Fogo Plume Serra--c:Un'Goro Crater,49.62,47.56
step
    .goto 1449/1,-1290.03,-7126.99--c:Un'Goro Crater,49.28,47.04
    .use 14644 >>|cRXP_WARN_Use o|r |T134457:0|t[Molde de Chave-mestra] |cRXP_WARN_na piscina de lava para criar a|r |cRXP_LOOT_Chave-mestra Inacabada|r
    .complete 5802,1 --Unfinished Skeleton Key (1)
step
    #completewith next
	.subzone 152 >> Voe para o Baluarte em |cFFfa9602Tirisfal Glades|r
step
    .goto 1420/0,-729.88,1751.95--c:Tirisfal Glades,83.28,69.23
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Trépido|r
    .turnin 5802 >>Entregue Fogo Plume Forged
    .accept 5804 >>Aceite Araj's Scarab
	.target Apothecary Dithers
step
    #completewith ArajTheSummoner
    .goto 1422/0,-1544.13,1380.64,100 >>Voe para o centro das Ruínas de Andorhal--c:Western Plaguelands,45.60,69.28
step
    #softcore
    .goto 1422/0,-1544.13,1380.64--c:Western Plaguelands,45.60,69.28
    >>Mate |cRXP_ENEMY_Araj, o Evocador|r. Saque |cRXP_PICK_Filactério de Araj|r do chão para |cRXP_LOOT_Scarab de Araj|r
    >>|cRXP_ENEMY_Araj|r |cRXP_WARN_é uma élite poderosa. É recomendado matá-lo em um grupo de pelo menos 3 jogadores|r
    .use 12650 >>|cRXP_WARN_Use um|r |T134961:0|t[Amortecedor Sintonizado] |cRXP_WARN_nele se você tiver um|r
    .complete 5804,1 --Araj's Scarab (1x)
    .mob Araj the Summoner
    .itemcount 12650,1 --Attuned Dampener
step
    #softcore
    #label ArajTheSummoner
    .goto 1422/0,-1544.13,1380.64--c:Western Plaguelands,45.60,69.28
    >>Mate |cRXP_ENEMY_Araj, o Evocador|r. Saque |cRXP_PICK_Filactério de Araj|r do chão para |cRXP_LOOT_Scarab de Araj|r
    >>|cRXP_ENEMY_Araj|r |cRXP_WARN_é uma élite poderosa. É recomendado matá-lo em um grupo de pelo menos 3 jogadores|r
    .complete 5804,1 --Araj's Scarab (1x)
    .mob Araj the Summoner
step
    #hardcore
    .goto 1422/0,-1544.13,1380.64--c:Western Plaguelands,45.60,69.28
    >>Mate |cRXP_ENEMY_Araj, o Evocador|r. Saque |cRXP_PICK_Filactério de Araj|r do chão para |cRXP_LOOT_Scarab de Araj|r
    >>|cRXP_ENEMY_Araj|r |cRXP_WARN_é uma élite poderosa e está cercado por muitos inimigos, derrote-os cuidadosamente. É recomendado matá-lo em um grupo de pelo menos 4 jogadores|r
    .use 12650 >>|cRXP_WARN_Use um|r |T134961:0|t[Amortecedor Sintonizado] |cRXP_WARN_nele se você tiver um|r
    .complete 5804,1 --Araj's Scarab (1x)
    .mob Araj the Summoner
    .itemcount 12650,1 --Attuned Dampener
step
    #hardcore
    #label ArajTheSummoner
    .goto 1422/0,-1544.13,1380.64--c:Western Plaguelands,45.60,69.28
    >>Mate |cRXP_ENEMY_Araj, o Evocador|r. Saque |cRXP_PICK_Filactério de Araj|r do chão para |cRXP_LOOT_Scarab de Araj|r
    >>|cRXP_ENEMY_Araj|r |cRXP_WARN_é uma élite poderosa e está cercado por muitos inimigos, derrote-os cuidadosamente. É recomendado matá-lo em um grupo de pelo menos 4 jogadores|r
    .complete 5804,1 --Araj's Scarab (1x)
    .mob Araj the Summoner
step
    .goto 1420/0,-729.88,1751.95--c:Tirisfal Glades,83.28,69.23
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Trépido|r
    .turnin 5804 >>Entregue Araj's Scarab
	.target Apothecary Dithers
step
    .goto 1420/0,-729.88,1751.95--c:Tirisfal Glades,83.28,69.23
	>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Boticário Trépido|r
    .turnin 5511 >>Entregue A Chave para Scolomântia
	.target Apothecary Dithers

]])

RXPGuides.RegisterGuide([[
#classic
#tbc
#forever

#group Guias de Fim de Jogo
#subgroup Chaves
#name Chave do Abismo Rocha Negra
#guideKind key
#guideIcon rxp-icon-key-3

step
    #completewith next
    .subzone 254 >>Vá à |cFFfa9602Montanha Rocha Negra|r
step
    #softcoreserver
    #softcore
    .goto 1415/0,-1115.60,-7595.67--c:1415,48.624,64.186
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Franclorn Forjífice|r
    >>|cRXP_WARN_Você deve ser um|r |T132331:0|t[Fantasma] |cRXP_WARN_para poder falar com|r |cRXP_FRIENDLY_Franclorn Forjífice|r
    >>|cRXP_WARN_Morra de propósito na lava em Blackrock Mountain, idealmente perto da entrada de Núcleo Derretido|r
    .accept 3801 >> Aceite Legado dos Ferros Negros
    .turnin 3801 >> Entregue Legado dos Ferros Negros
    .accept 3802 >> Aceite Legado dos Ferros Negros
    .target Franclorn Forgewright
step
    #hardcoreserver
    #completewith next
    .goto 1415/0,-1126.86,-7583.47--c:1415,48.656,64.134
    .cast 417803 >>|cRXP_WARN_Clique|r |cRXP_PICK_Braseiro de Embersight|r |cRXP_WARN_para ganhar|r |T136215:0|t[Visão de Brilhâmbar] |cRXP_WARN_enfraquecimento|r
step
    #hardcoreserver
    .goto 1415/0,-1115.60,-7595.67--c:1415,48.624,64.186
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Franclorn Forjífice|r
    >>|cRXP_WARN_Você precisa estar com o efeito negativo|r |T136215:0|t[Visão de Brilhâmbar] |cRXP_WARN_para vê-lo|r
    .accept 3801 >> Aceite Legado dos Ferros Negros
    .turnin 3801 >> Entregue Legado dos Ferros Negros
    .accept 3802 >> Aceite Legado dos Ferros Negros
    .target Franclorn Forgewright
step
    #softcore
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Ressurreição no seu cadáver e entre em Abismo Rocha Negra
    >>|cRXP_WARN_Certifique-se de que você tem um grupo pronto|r
step
    #hardcoreserver
    #completewith next
    .goto 1463/0,-560.82,-7788.69--c:Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Entre no Abismo Rocha Negra
    >>|cRXP_WARN_Certifique-se de que você tem um grupo pronto|r
step
    >>Mate |cRXP_ENEMY_Fineous Forjanegra|r. Saqueie-o para obter o |cRXP_LOOT_Ferrovil|r
    >>|cRXP_WARN_Ele patrulha a pedreira fora da câmara de Lorde Incendius|r
    .complete 3802,1 -- Ironfel (1)
    .target Fineous Darkvire
    .isOnQuest 3802
step
    >>Corra de volta para perto do local acima do Anel da Lei
    >>Clique no |cRXP_PICK_Monumento de Franclorn Forjifícil|r
    .turnin 3802 >> Entregue Legado dos Ferros Negros
    .isQuestComplete 3802

]])

RXPGuides.RegisterGuide([[
#classic
#tbc
#forever

#group Guias de Fim de Jogo
#subgroup Chaves
#name Chave de Martelo do Gládio Cruel
#guideKind key

step
    #completewith next
    .zone Feralas >>Viaje para |cFFfa9602Feralas|r
    .subzoneskip 2557
step
    #completewith next
    .goto 1464/1,299.34,-3937.59,20 >>Entre na entrada oriental de Martelo do Gládio Cruel--c:Kalimdor,43.84,67.41
    >>|cRXP_WARN_Certifique-se de que você tem um grupo pronto|r
step
    #completewith next
    +|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pusillin|r
    >>|cRXP_WARN_Este é um |cRXP_FRIENDLY_Diabrete|r verde no início da instância. Ele fugirá depois de falar com ele. Você terá que persegui-lo e falar com ele várias vezes até ficar hostil na câmara The Escondido Reach|r
    .skipgossip
    .unitscan Pusillin
step
    >>Abata |cRXP_ENEMY_Pusillin|r quando ele fica hostil. Saque-o para obter |T134244:0|t[|cRXP_LOOT_Crescent Chave|r]
    .collect 18249,1 --Crescent Key
    .unitscan Pusillin

]])

RXPGuides.RegisterGuide([[
#classic
#tbc

#group Guias de Fim de Jogo
#name Naxxramas Attunement
#guideKind attunement
#subgroup Sintonizações

step
    >>|cRXP_BUY_Coletar os seguintes itens|r:
    >>Cinco |T134135:0|t[|cRXP_FRIENDLY_Arcane Cristais|r]
    >>Dois |T132880:0|t[|cRXP_PICK_Cristais do Nexus|r]
    >>Um |T134122:0|t[|cRXP_FRIENDLY_Righteous Orbe|r]
    >>|cRXP_WARN_Compre-os da casa de leilões se possível|r
    >>|cRXP_WARN_Você precisará deles para entregar a missão que o sintoniza a Naxxramas. Atingir limiares de reputação mais altos com a Aurora Argêntea reduz o custo de materiais e ouro!|r
    .collect 12363,5 --Arcane Crystal (x5)
    .collect 20725,2 --Nexus Crystal (x2)
    .collect 12811,1 --Righteous Orb (x1)
    .reputation 529,revered,>0,1 --Below Revered AD
    .isQuestAvailable 9121 --The Dread Citadel - Naxxramas
step
    >>|cRXP_BUY_Coletar os seguintes itens|r:
    >>Dois |T134135:0|t[|cRXP_FRIENDLY_Arcane Cristais|r]
    >>Um |T132880:0|t[|cRXP_PICK_Cristal do Nexus|r]
    >>|cRXP_WARN_Compre-os da casa de leilões se possível|r
    >>|cRXP_WARN_Você precisará deles para entregar a missão que o sintoniza a Naxxramas. Atingir limiares de reputação mais altos com a Aurora Argêntea reduz o custo de materiais e ouro!|r
    .collect 12363,2 --Arcane Crystal (x2)
    .collect 20725,1 --Nexus Crystal (x1)
    .reputation 529,exalted,>0,1 --Below Exalted AD
    .reputation 529,revered,<0,1 --Revered AD
    .isQuestAvailable 9122 --The Dread Citadel - Naxxramas
step
    #completewith AttuneComplete
    .zone Eastern Plaguelands >>Vá às |cFFfa9602Terras Pestilentas Orientais|r
step
    #optional
    .reputation 529,honored >>Alcance a reputação Honrada com a Aurora Argêntea
    >>|cRXP_WARN_Triturar |cRXP_ENEMY_Morto-vivo|r inimigos em EPL/WPL ou faça masmorras com sua|r |T133440:0|t[Ordem da Aurora Argêntea] |cRXP_WARN_equipada para coletar e entregar|r |T133447:0|t[Pedra do Flagelo]
step
    .goto 1423/0,-5341.04,2295.93--c:Eastern Plaguelands,81.523,58.269
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimaga Ângela Santoro|r
    >>|cRXP_WARN_Sua reputação deve ser Honrado para aceitar esta missão|r
    >>|cRXP_WARN_Você também precisará pagar|r |cRXP_WARN_60 ouro|r |cRXP_WARN_para entregar a missão|r
    .accept 9121 >>Aceite A Cidadela Medonha: Naxxramas
    .turnin 9121 >>Entregue A Cidadela Medonha: Naxxramas
    .target Archmage Angela Dosantos
    .reputation 529,revered,>0,1 --Below Revered AD
    .isQuestAvailable 9121 --The Dread Citadel - Naxxramas
step
    .goto 1423/0,-5341.04,2295.93--c:Eastern Plaguelands,81.523,58.269
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimaga Ângela Santoro|r
    >>|cRXP_WARN_Sua reputação deve ser Venerado para aceitar esta missão|r
    >>|cRXP_WARN_Você também precisará pagar|r |cRXP_WARN_30 ouro|r |cRXP_WARN_para entregar a missão|r
    .accept 9122 >>Aceite A Cidadela Medonha: Naxxramas
    .turnin 9122 >>Entregue A Cidadela Medonha: Naxxramas
    .target Archmage Angela Dosantos
    .reputation 529,exalted,>0,1 --Below Exalted AD
    .reputation 529,revered,<0,1 --Revered AD
    .isQuestAvailable 9122 --The Dread Citadel - Naxxramas
step
    #label AttuneComplete
    .goto 1423/0,-5341.04,2295.93--c:Eastern Plaguelands,81.523,58.269
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Arquimaga Ângela Santoro|r
    >>|cRXP_WARN_Sua reputação deve ser Exaltado para aceitar esta missão|r
    .accept 9123 >>Aceite A Cidadela Medonha: Naxxramas
    .turnin 9123 >>Entregue A Cidadela Medonha: Naxxramas
    .target Archmage Angela Dosantos
    .reputation 529,exalted,<0,1 --Exalted AD
    .isQuestAvailable 9123 --The Dread Citadel - Naxxramas

]])

RXPGuides.RegisterGuide([[
#classic
#tbc

#group Guias de Fim de Jogo
#name Ativação do Cânion da Queda Demônioíaca
#guideKind attunement
#subgroup Sintonizações
<<sod

step
    #completewith next
    .subzone 2479 >>Viagem para Emerald Santuário em |cFFfa9602Selva Maleva|r
    .itemcount 228172,<1 --Only shows if you don't have the trinket
step
    .goto 1448/1,-1313.83,3990.00--c:Felwood,51.4,82.0
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com a |cRXP_FRIENDLY_Emissária Caninegro|r
    .accept 84384 >> Aceite Artimanha Demônioíaca
    .target Shadowtooth Emissary
    .itemcount 228172,<1 --Only shows if you don't have the trinket
step
    #completewith next
    .zone Winterspring >> Vá para |cFFfa9602Hibérnia|r
    .itemcount 228172,<1 --Only shows if you don't have the trinket
step
	.line Winterspring,64.0,22.6,65.6,23.2,67.6,22.6,65.6,19.6,63.6,16.2,65.6,19.6,64.0,20.8,64.0,22.6
	.goto 1452/1,-4860.67,7463.60,25,0--c:Winterspring,64.00,22.60
	.goto 1452/1,-4974.27,7435.20,25,0--c:Winterspring,65.60,23.20
	.goto 1452/1,-5116.27,7463.60,25,0--c:Winterspring,67.60,22.60
	.goto 1452/1,-4974.27,7605.60,25,0--c:Winterspring,65.60,19.60
	.goto 1452/1,-4832.27,7766.53,25,0--c:Winterspring,63.60,16.20
	.goto 1452/1,-4974.27,7605.60,25,0--c:Winterspring,65.60,19.60
	.goto 1452/1,-4860.67,7548.80,25,0--c:Winterspring,64.00,20.80
	.goto 1452/1,-4860.67,7463.60,25,0--c:Winterspring,64.00,22.60
    >>Mate os |cRXP_ENEMY_Berserk Owlbeasts|r. Saqueie-os para obter seus |T237413:0|t[|cRXP_LOOT_Owlbeast Pineal Glands|r]
    .complete 84384,1
    .mob Berserk Owlbeast
    .itemcount 228172,<1 --Only shows if you don't have the trinket
step
    #completewith next
    .subzone 2479 >>Viagem para Emerald Santuário em |cFFfa9602Selva Maleva|r
    .itemcount 228172,<1 --Only shows if you don't have the trinket
step
    .goto 1448/1,-1313.83,3990.00--c:Felwood,51.4,82.0
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com a |cRXP_FRIENDLY_Emissária Caninegro|r
    .turnin 84384 >> Entregue Artimanha Demônioíaca
    .target Shadowtooth Emissary
    .itemcount 228172,<1 --Only shows if you don't have the trinket

]])
