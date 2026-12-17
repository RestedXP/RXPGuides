if GetLocale() ~= "ptBR" then return end
RXPGuides.RegisterGuide([[
#tbc
#wotlk
#version 7
#group Guia RestedXP TBC (A)
<< Alliance
#name Personagem Melhorado 58-60
#subgroup RestedXP Aliança 1-20 58-60
#subweight -1
#title Personagem Melhorado 58-60
#next 59-61 Península Fogo do Inferno

step
+Assim que você entrar no jogo pela primeira vez, complete a pequena seção de tutorial na frente do seu treinador de classe para obter acesso a todo o equipamento potencializado
.use 185964
.use 186051
.use 186052
.use 186053
.use 186054
.use 186055
.use 186056
.use 186057
.isQuestAvailable 64035 << Alliance
.isQuestAvailable 64052 << Horde !Druid
.isQuestAvailable 64053 << Horde Druid
step
    .isOnQuest 64038
    .goto Stormwind City,66.277,62.137
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dungar Tragolongo|r
    .complete 64038,1 --Speak to Dungar Longdrink, the Gryphon Master (1)
    .fly Morgan's Vigil >> Fly to Vigia de Morgan
    .target Dungar Longdrink
step
    .goto Burning Steppes,85.820,68.948
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Helendis Flumicórnio|r
    .accept 4182 >> Aceite Ameaça draconiana
    .target Helendis Riverhorn
step
    #loop
    .goto Burning Steppes,81.8,27.8,0
    .goto Burning Steppes,91.4,32.6,0
    .goto Burning Steppes,89.8,54.6,0
    .goto Burning Steppes,90.6,43.6,0
    .goto Burning Steppes,81.8,27.8,70,0
    .goto Burning Steppes,91.4,32.6,70,0
    .goto Burning Steppes,89.8,54.6,70,0
    .goto Burning Steppes,90.6,43.6,70,0
    >>Mate |cRXP_ENEMY_Filhotes Negros|r, |cRXP_ENEMY_Dragomorfos Negros|r, |cRXP_ENEMY_Draconoides Negros|r e um |cRXP_ENEMY_Draco Negro|r
    .complete 4182,1 -- Black Broodling slain (15)
    .mob +Black Broodling
    .complete 4182,2 -- Black Dragonspawn slain (10)
    .mob +Black Dragonspawn
    .complete 4182,4 -- Black Wyrmkin slain (4)
    .mob +Black Wyrmkin
    .complete 4182,3 -- Black Drake slain
    .mob +Black Drake
    .isOnQuest 4182
step
    .goto Burning Steppes,85.820,68.948
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Helendis Flumicórnio|r
    .turnin 4182 >> Entregue Ameaça draconiana
    .accept 4183 >> Aceite Os verdadeiros mestres
    .target Helendis Riverhorn
step
    .isQuestTurnedIn 4182
    #completewith next
    .goto Burning Steppes,84.333,68.328
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Borgus Braçoforte|r
    .fly Redridge >> Voe para Montanhas Cristarrubra
    .target Borgus Stoutarm
step
    .isQuestTurnedIn 4182
    .goto Redridge Mountains,29.98,44.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Magistrado Salomão|r
    .turnin 4183 >> Entregue Os verdadeiros mestres
    .accept 4184 >> Aceite Os verdadeiros mestres
    .target Magistrate Solomon
step << Mage
    .isOnQuest 4184
    .cast 3561 >>|cRXP_WARN_Use|r |T135763:0|t[Teleporte: Ventobravo]
    .usespell 3561
    .zoneskip Stormwind City
step << !Mage
    .isQuestTurnedIn 4182
    .goto Redridge Mountains,30.590,59.410
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ariena Penafúria|r
    .fly Stormwind >> Voe para Ventobravo
    .target Ariena Stormfeather
    .zoneskip Redridge Mountains,1
step
    .isQuestTurnedIn 4182
    #completewith next
    .goto Stormwind City,47.87,31.31,8,0
    .goto Stormwind City,47.87,31.31,6 >>Vá em direção ao |cRXP_FRIENDLY_Administrador Real Bathrilor|r no andar de cima
step
    .isQuestTurnedIn 4182
    .goto Stormwind City,78.213,17.980
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Grão-lorde Bolvar Fordragon|r
    .turnin 4184 >> Entregue Os verdadeiros mestres
    .accept 4185 >> Aceite Os verdadeiros mestres
    .target Highlord Bolvar Fordragon
step
    .isQuestTurnedIn 4182
    .goto Stormwind City,78.102,17.750
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Lady Katrana Prestor|r
    .complete 4185,1 -- Advice from Lady Prestor
    .skipgossip
    .target Lady Katrana Prestor
step
    .isQuestTurnedIn 4182
    .goto Stormwind City,78.213,17.980
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Grão-lorde Bolvar Fordragon|r
    .turnin 4185 >> Entregue Os verdadeiros mestres
    .accept 4186 >> Aceite Os verdadeiros mestres
    .target Highlord Bolvar Fordragon
step
    #completewith next
    .goto Stormwind City,66.27,62.12
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Dungar Tragolongo|r
    .fly Redridge >> Voe para Montanhas Cristarrubra
    .target Dungar Longdrink
    .zoneskip Redridge Mountains
step
    .isQuestTurnedIn 4182
    .goto Redridge Mountains,29.98,44.45
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Magistrado Salomão|r
    .turnin 4186 >> Entregue Os verdadeiros mestres
    .accept 4223 >> Aceite Os verdadeiros mestres
    .target Magistrate Solomon
step
    #completewith next
    .goto Redridge Mountains,30.590,59.410
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Ariena Penafúria|r
    .fly Burning Steppes>> Voe para Estepes Ardentes
    .target Ariena Stormfeather
    .zoneskip Burning Steppes
step
    .isQuestTurnedIn 4182
    .goto Burning Steppes,84.744,69.015
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Oficial Maximiliano|r
    .turnin 4223 >> Entregue Os verdadeiros mestres
    .target Marshal Maxwell
step
    #completewith next
    .goto Burning Steppes,84.333,68.328
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Borgus Braçoforte|r
    .fly Southshore >>Voe até Costa Sul
    .target Borgus Stoutarm
step
    .goto Hillsbrad Foothills,51.170,58.927
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Estalajadeiro Anderson|r
    .home >> Defina sua Pedra de Regresso em Costa Sul
    .target Innkeeper Anderson
    .bindlocation 271
step
	#completewith next
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Darla Espargosa|r
    .goto Hillsbrad Foothills,49.338,52.272
    .fly Chillwind Camp >>Voe para Chillwind Camp
    .target Darla Harris
    .zoneskip Western Plaguelands
step
	.goto Western Plaguelands,42.909,84.494
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anchorite Truuen|r
    >>|cRXP_WARN_Pule este passo se ele não estiver aqui|r
    .accept 9474 >> Aceite The Marca of the Lightbringer
	.target Anchorite Truuen
step
    .goto Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .accept 5092 >> Aceite Abrindo caminho
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,42.967,83.546
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Oficial Argêntea Cândida|r
    .accept 5401 >> Aceite Ordem da Aurora Argêntea
    .turnin 5401 >> Entregue Ordem da Aurora Argêntea
    .target Argent Officer Pureheart
step
    #completewith ADC
    .cast 17670 >> |cRXP_WARN_Equipe a|r |T133440:0|t[Ordem da Aurora Argêntea] |cRXP_WARN_para começar a coletar|r |T133447:0|t[Pedras do Flagelo]
    .use 12846
step
    .goto Western Plaguelands,43.419,84.834
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nataniel Dumah|r
    .accept 5903 >> Aceite Praga de cupins!
    .target Nathaniel Dumah
step
    #completewith next
    .goto Western Plaguelands,42.924,85.061
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bibilfaz Penapita|r
    .fly Eastern Plaguelands >> Voe para as Terras Pestilentas Orientais
    .target Bibilfaz Featherwhistle
    .zoneskip Eastern Plaguelands
step
    .goto Eastern Plaguelands,79.405,63.983
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zelador Alen|r
    .accept 5281 >> Aceite As Almas Inquietas
    .accept 6021 >> Aceite Zaeldarr, o Proscrito
    .target Caretaker Alen
step << Hunter
    #sticky
    .tame 8602 >> |cRXP_WARN_Se seu pet não tem habilidades além de|r |T132270:0|t[Rosnar]|cRXP_WARN_, abandone seu pet e capture um |cRXP_ENEMY_Morcego|r de nível 58 no caminho para Plaguewood|r
    >>|cRXP_WARN_Compre alguns|r |T134526:0|t[Dried King Bolete] |cRXP_WARN_para alimentar seu novo pet|r
    .collect 8948,20
    .goto Eastern Plaguelands,79.5,64.0
step
    #sticky
    .abandon 5211 >>Abandone Defensores da Vila das Flechas se você tiver essa missão
step
    #loop
    .goto Eastern Plaguelands,41.2,25.2,0
    .goto Eastern Plaguelands,42.1,38.2,0
    .goto Eastern Plaguelands,32.0,35.8,0
    .goto Eastern Plaguelands,33.8,25.8,0
    .goto Eastern Plaguelands,29.9,23.1,0
    .goto Eastern Plaguelands,26.5,37.5,0
    .goto Eastern Plaguelands,20.4,20.8,0
    .goto Eastern Plaguelands,31.4,29.6,0
    .goto Eastern Plaguelands,41.2,25.2,70,0
    .goto Eastern Plaguelands,42.1,38.2,70,0
    .goto Eastern Plaguelands,32.0,35.8,70,0
    .goto Eastern Plaguelands,33.8,25.8,70,0
    .goto Eastern Plaguelands,29.9,23.1,70,0
    .goto Eastern Plaguelands,26.5,37.5,70,0
    .goto Eastern Plaguelands,20.4,20.8,70,0
    .goto Eastern Plaguelands,31.4,29.6,70,0
    >>Abra os |cRXP_PICK_Cupinzeiros Grandes|r espalhados pelo Bosque Pestilento. Pegue os |cRXP_LOOT_Cupins das Terras Pestilentas|r
    .complete 5903,1 --Collect Plagueland Termites (x100)
step
    #label Egan
    .goto Eastern Plaguelands,14.448,33.740
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Egan|r
    .turnin 5281 >> Entregue As Almas Inquietas
    .target Egan
step
    .hs >> Use sua Pedra de Regresso para ir à Costa Sul
    >>|cRXP_BUY_Compre comida/água se necessário|r << !Warrior !Rogue
	>>|cRXP_BUY_Compre comida se necessário|r << Warrior/Rogue
    .cooldown item,6948,>2,1
    .zoneskip Western Plaguelands
    .bindlocation 271,1
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Darla Espargosa|r
    .goto Hillsbrad Foothills,49.338,52.272
    .fly Chillwind Camp >>Voe para Chillwind Camp
    .target Darla Harris
    .zoneskip Western Plaguelands
step
	.goto Western Plaguelands,42.909,84.494
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anchorite Truuen|r
    >>|cRXP_WARN_Pule este passo se ele não estiver aqui|r
    .accept 9474 >> Aceite The Marca of the Lightbringer
	.target Anchorite Truuen
step
    .goto Western Plaguelands,48.91,80.84,70,0
    .goto Western Plaguelands,50.01,76.90
    >>Mate |cRXP_ENEMY_Esfoladores Descarnados|r e |cRXP_ENEMY_Carniçais Salivantes|r
    .complete 5092,1 -- Skeletal Flayer slain (10)
    .mob +Skeletal Flayer
    .complete 5092,2 -- Slavering Ghoul slain (10)
    .mob +Slavering Ghoul
step
    .goto Western Plaguelands,49.2,78.6
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Marlene Trilharrubra|r
    >>|cRXP_FRIENDLY_Marlene Trilharrubra|r também pode estar no andar de cima
    .accept 5142 >> Aceite A pequena Pâmela
    .target Marlene Redpath
step
    .goto Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .turnin 5092 >> Entregue Abrindo caminho
    .accept 5215 >> Aceite Os caldeirões do Flagelo
    .accept 5097 >> Aceite Você não vê as torres?
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,42.972,84.501
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-sacerdotisa Donélia|r
    .turnin 5215 >> Entregue Os caldeirões do Flagelo
    .accept 5216 >> Aceite Alvo: Campo Pedravil
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,43.418,84.834
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nataniel Dumah|r
    .turnin 5903 >> Entregue Praga de cupins!
    .accept 5904 >> Aceite Praga de cupins!
    .target Nathaniel Dumah
step
    .goto Western Plaguelands,40.116,71.561,-1
    .goto Western Plaguelands,40.038,71.713,-1
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_junto à entrada da torre|r
    .complete 5097,1 --Tower One marked
step
    .goto Western Plaguelands,37.015,57.145
    >>Mate o |cRXP_ENEMY_Mestre da Caldeira Bilevil|r. Pegue a |cRXP_LOOT_Chave do Caldeirão do Campo Pedravil|r
    >>|cRXP_ENEMY_Mestre da Caldeira Bilevil|r |cRXP_WARN_pode aparecer conforme você se aproxima do|r |cRXP_PICK_Caldeirão do Flagelo|r
    .complete 5216,1 -- Felstone Field Cauldron Key (1)
    .unitscan Cauldron Lord Bilemaw
step
    .goto Western Plaguelands,37.194,56.860
    >>Clique no |cRXP_PICK_Caldeirão do Flagelo|r
    .turnin 5216 >> Entregue Alvo: Campo Pedravil
    .accept 5217 >> Aceite Retorno ao Acampamento Ventogelante
step
    .goto Western Plaguelands,42.326,66.105,-1
    .goto Western Plaguelands,42.422,66.222,-1
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_junto à entrada da torre|r
    .complete 5097,2 --Tower Two marked
step
    .goto Western Plaguelands,44.217,63.319,-1
    .goto Western Plaguelands,44.247,63.131,-1
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_junto à entrada da torre|r
    .complete 5097,3 --Tower Three marked
step
    #label ADC
    .goto Western Plaguelands,46.681,71.135,-1
    .goto Western Plaguelands,46.558,71.156,-1
    .use 12815 >> |cRXP_WARN_Use a|r |T135432:0|t[Tocha Sinalizadora] |cRXP_WARN_junto à entrada da torre|r
    .complete 5097,4 --Tower Four marked
step
    #completewith next
    .subzone 3197 >> Vá para o Acampamento Ventogelante
step
    .goto Western Plaguelands,42.702,84.031
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .turnin 5097 >> Entregue Você não vê as torres?
    .accept 5533 >> Aceite Scolomântia
    .target Commander Ashlam Valorfist
step
    #sticky
    #optional
    .isQuestTurnedIn 5097
    .destroy 12815 >> Destrua a |T135432:0|t[Tocha Sinalizadora]
step
    .goto Western Plaguelands,42.665,83.774
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alquimista Arvignon|r
    >>|cRXP_WARN_Não aceite a próxima missão ainda|r
    .turnin 5533 >> Entregue Scolomântia
    .accept 5537 >>Aceite Fragmentos de Ossos
    .target Alchemist Arbington
step
    .goto Western Plaguelands,42.972,84.501
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-sacerdotisa Donélia|r
    .turnin 5217 >> Entregue Retorno ao Acampamento Ventogelante
    .accept 5219 >> Aceite Alvo: Lágrimas de Dalson
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,53.733,64.662
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mulgris Riofundo|r
    >>|cRXP_ENEMY_Carniçais Frientos|r |cRXP_WARN_lançam|r |T135848:0|t[Congelamento Instantâneo]|cRXP_WARN_. Essa habilidade atordoa por 5 segundos. Evite atrair mais de um por vez|r
    -->>|cRXP_WARN_If you have an Interact with Target/Mouseover keybind you can talk to |cRXP_FRIENDLY_Mulgris Deepriver|r from outside the house which is a lot safer|r
    .accept 4984 >> Aceite A vida selvagem também sofre
    .target Mulgris Deepriver
step
    #loop
    .goto Western Plaguelands,49.2,58.4,0
    .goto Western Plaguelands,51.6,47.6,0
    .goto Western Plaguelands,43.0,48.2,0
    .goto Western Plaguelands,43.4,57.8,0
    .goto Western Plaguelands,49.2,58.4,70,0
    .goto Western Plaguelands,51.6,47.6,70,0
    .goto Western Plaguelands,43.0,48.2,70,0
    .goto Western Plaguelands,43.4,57.8,70,0
    .goto Western Plaguelands,46.6,40.4,70,0
    >>Mate |cRXP_ENEMY_Lobos Doentes|r
    >>|cRXP_ENEMY_Lobos Doentes|r |cRXP_WARN_aparecem nos mesmos pontos que os |cRXP_ENEMY_Tocaieiras Carniceiras|r. Talvez seja preciso matar essas aranhas para que os |cRXP_ENEMY_Lobos Doentes|r apareçam|r
    .complete 4984,1 --Kill Diseased Wolf (x8)
    .unitscan Diseased Wolf
step
    .goto Western Plaguelands,47.796,50.671
    >>|cRXP_WARN_Entre no celeiro das Lágrimas de Dalson|r
    >>Clique no |cRXP_PICK_Diário da Sra. Dalson|r no chão
    .accept 5058 >> Accept Mrs. Dalson's Diary (NOT TRANSLATED IN :ptBR YET)
    .turnin 5058 >> Entregue Diário da Sra. Dalson
step
    .goto Western Plaguelands,47.86,49.88,25,0
    .goto Western Plaguelands,48.48,51.56,25,0
    .goto Western Plaguelands,47.39,51.77,25,0
    .goto Western Plaguelands,46.64,49.21,25,0
    .goto Western Plaguelands,47.86,49.88
    >>Mate o |cRXP_LOOT_Esqueleto Errante|r e pegue a |cRXP_LOOT_Chave da Casinha dos Dalson|r
    >>|cRXP_WARN_O |cRXP_LOOT_Esqueleto Errante|r patrulha os arredores do celeiro e da casa nas Lágrimas de Dalson|r
    .collect 12738,1,5060,1 --Collect Dalson Outhouse Key (x1)
    .unitscan Wandering Skeleton
step
    #completewith next
    .goto Western Plaguelands,48.109,49.654
    >>Clique na |cRXP_PICK_Casinha|r para invocar o |cRXP_ENEMY_Fazendeiro Dalson|r
    .turnin 5059 >> Entregue Trancafiado
step
    .goto Western Plaguelands,48.115,49.814
    >>Mate o |cRXP_ENEMY_Fazendeiro Dalson|r. Pegue a |cRXP_LOOT_Chave do Armário dos Dalson|r
    .collect 12739,1,5060,1 --Collect Dalson Cabinet Key (x1)
    .mob Farmer Dalson
step
    .goto Western Plaguelands,47.353,49.626
    >>Clique no |cRXP_PICK_Armário Trancado|r no andar de cima da casa
    .turnin 5060 >> Entregue Trancafiado
step
    .goto Western Plaguelands,46.156,52.427
    >>Mate |cRXP_ENEMY_Mestre da Caldeira Malvínio|r. Pegue a |cRXP_LOOT_Chave do Caldeirão das Lágrimas de Dalson|r dele
    >>|cRXP_ENEMY_Mestre da Caldeira Malvínio|r |cRXP_WARN_pode aparecer ao se aproximar do|r |cRXP_PICK_Caldeirão|r
    .complete 5219,1 -- Felstone Field Cauldron Key (1)
    .unitscan Cauldron Lord Malvinious
step
    #label DalsonCauldron
    .goto Western Plaguelands,46.176,52.009
    >>Clique no |cRXP_PICK_Caldeirão do Flagelo|r
    .turnin 5219 >> Entregue Alvo: Lágrimas de Dalson
    .accept 5220 >> Aceite Retorno ao Acampamento Ventogelante
step
    .goto Western Plaguelands,48.348,31.996
    >>Clique no |cRXP_PICK_Caixote da Serraria de Beiranorte|r para colocar o |cRXP_PICK_Barril de Cupins|r. Depois, clique no |cRXP_PICK_Barril de Cupins|r
    .skipgossip
    .turnin 5904 >> Entregue Praga de cupins!
    .accept 6389 >> Aceite Praga de cupins!
step
    .goto Western Plaguelands,51.923,28.062
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kirsta Sombrafunda|r
    .accept 6004 >> Aceite Negócios inacabados
    .target Kirsta Deepshadow
step
    .goto Western Plaguelands,50.85,40.68,60,0
    .goto Western Plaguelands,51.97,44.47,60,0
    .goto Western Plaguelands,41.23,51.54,60,0
    .goto Western Plaguelands,50.85,40.68
    >>Mate |cRXP_ENEMY_Socorristas Escarlate|r, |cRXP_ENEMY_Caçadores Escarlate|r, |cRXP_ENEMY_Magos Escarlate|r e |cRXP_ENEMY_Cavaleiros Escarlate|r
    >>|cRXP_ENEMY_Socorristas Escarlate|r |cRXP_WARN_e |cRXP_ENEMY_Caçadores Escarlate|r compartilham pontos de surgimento|r
    >>|cRXP_ENEMY_Magos Escarlate|r |cRXP_WARN_e |cRXP_ENEMY_Cavaleiros Escarlate|r compartilham pontos de surgimento|r
    .complete 6004,1 --Scarlet Medic (2)
    .mob +Scarlet Medic
    .complete 6004,2 --Scarlet Hunter (2)
    .mob +Scarlet Hunter
    .complete 6004,3 --Scarlet Mage (2)
    .mob +Scarlet Mage
    .complete 6004,4 --Scarlet Knight (2)
    .mob +Scarlet Knight
step
    .goto Western Plaguelands,51.923,28.062
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kirsta Sombrafunda|r
    .turnin 6004 >> Entregue Negócios inacabados
    .accept 6023 >> Aceite Negócios inacabados
    .target Kirsta Deepshadow
step
    .goto Western Plaguelands,56.38,34.11,50,0
    .goto Western Plaguelands,57.83,36.10
    >>Mate |cRXP_ENEMY_Guarda-caça Eiras|r
    .complete 6023,1 --Kill Huntsman Radley (x1)
    .mob Huntsman Radley
step
    #completewith next
    >>Mate |cRXP_ENEMY_Fidalgo Durgen|r
    .complete 6023,2 --Kill Cavalier Durgen (x1)
    *|cRXP_WARN_Há um inimigo de elite nível 63 que pode aparecer na torre, se esse for o caso apenas espere |cRXP_ENEMY_Fidalgo Durgen|r descer|r
    .unitscan Cavalier Durgen
step
    .isOnQuest 9474
    .goto Western Plaguelands,55.192,23.511
    >>Abra o top of the tower.Saqueie it for the |cRXP_LOOT_Mark of the Lightbringer|r
    .complete 9474,1 --Collect Mark of the Lightbringer (x1)
step
    #completewith next
    .goto Western Plaguelands,54.520,23.818
    >>Mate |cRXP_ENEMY_Fidalgo Durgen|r
    >>|cRXP_WARN_Ele pode estar patrulhando para cima e para baixo da torre|r
    .complete 6023,2 --Kill Cavalier Durgen (x1)
    .unitscan Cavalier Durgen
step
    .goto Western Plaguelands,51.923,28.062
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kirsta Sombrafunda|r
    .turnin 6023 >> Entregue Negócios inacabados
    .accept 6025 >> Aceite Negócios inacabados
    .target Kirsta Deepshadow
step
    #completewith next
    .goto Western Plaguelands,45.7,18.8
    .subzone 190 >> Vá a Amparo
step
    .goto Western Plaguelands,45.7,18.8
    >>Suba a torre de Amparo
    >>|cRXP_WARN_Corra direto até o topo e pule de lá ou elimine os inimigos durante a subida|r
    >>|cRXP_WARN_Evite o |cRXP_ENEMY_Sumo Protetor Lorik|r, um inimigo elite forte que patrulha Amparo|r
    .complete 6025,1 -- Overlook Hearthglen from a high vantage point
    .unitscan High Protector Lorik
step
    .goto Western Plaguelands,51.923,28.062
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Kirsta Sombrafunda|r
    .turnin 6025 >> Entregue Negócios inacabados
    .isQuestComplete 6025
    .target Kirsta Deepshadow
step
    #completewith next
    .subzone 3197 >> Vá para o Acampamento Ventogelante
step
    .goto Western Plaguelands,42.972,84.501
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-sacerdotisa Donélia|r
    .target High Priestess MacDonnell
    .turnin 5220 >> Entregue Retorno ao Acampamento Ventogelante
    .accept 5222 >> Aceite Alvo: Antro Repelente
step
    .isQuestComplete 9474
	.goto Western Plaguelands,42.909,84.494
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anchorite Truuen|r
    .turnin 9474 >> Entregue A Marca do Portador da Luz
	.target Anchorite Truuen
step
    .goto Western Plaguelands,43.418,84.834
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Nataniel Dumah|r
    .turnin 6389 >> Entregue Praga de cupins!
    .target Nathaniel Dumah
step
    #completewith CountingTime
    >>Mate |cRXP_ENEMY_Carrascos Descarnados|r e |cRXP_ENEMY_Acólitos Descarnados|r. Pegue os |cRXP_LOOT_Fragmentos de Ossos|r
    .complete 5537,1 -- Collect Skeletal Fragments (x15)
    .mob Skeletal Executioner
    .mob Skeletal Acolyte
step
    .goto Western Plaguelands,39.456,66.760
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Crona|r no andar de cima
    .accept 4971 >> Aceite É questão de tempo
    .target Chromie
step
    .goto Western Plaguelands,45.172,62.559,25,0
    .goto Western Plaguelands,46.858,62.040,25,0
    .goto Western Plaguelands,48.324,62.610,25,0
    .goto Western Plaguelands,48.10,63.92,20,0
    .goto Western Plaguelands,48.06,66.18
    >>Mate |cRXP_ENEMY_Parasitas Temporais|r
    .use 12627 >>|cRXP_WARN_Use o|r |T134229:0|t[Deslocador Temporal] |cRXP_WARN_junto aos silos para fazer os parasitas aparecerem. Se o silo não estiver pulsando em azul, nenhum |r |cRXP_ENEMY_Parasita Temporal|r aparecerá
    >>|cRXP_WARN_Vários |cRXP_ENEMY_Parasitas Temporais|r podem aparecer ao mesmo tempo. Quando um morre, outro pode aparecer na hora. Eles também lançam repetidamente|r |T136091:0|t[Retardar] |cRXP_WARN_em você, reduzindo muito suas velocidades de movimento e de ataque|r
    >>|cRXP_WARN_Os |cRXP_ENEMY_Parasites|r não conseguem nadar! Se você ficar sobrecarregado, tente correr para|r |T135861:0|t[|cRXP_LOOT_Água|r] |cRXP_WARN_para evitá-los|r
    .complete 4971,1 -- Temporal Parasite slain (15)
    .mob Temporal Parasite
step
    #label CountingTime
    .isQuestTurnedIn 4971
    .goto Western Plaguelands,39.456,66.760
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Crona|r
    .turnin 4972 >> Entregue Contando o tempo
    .target Chromie
step
    #loop
    .goto Western Plaguelands,37.8,70.6,0
    .goto Western Plaguelands,42.6,73.8,0
    .goto Western Plaguelands,49.6,69.4,0
    .goto Western Plaguelands,49.6,63.6,0
    .goto Western Plaguelands,43.0,63.4,0
    .goto Western Plaguelands,39.8,67.4,0
    .goto Western Plaguelands,37.8,70.6,70,0
    .goto Western Plaguelands,42.6,73.8,70,0
    .goto Western Plaguelands,49.6,69.4,70,0
    .goto Western Plaguelands,49.6,63.6,70,0
    .goto Western Plaguelands,43.0,63.4,70,0
    .goto Western Plaguelands,39.8,67.4,70,0
    >>Mate |cRXP_ENEMY_Carrascos Descarnados|r e |cRXP_ENEMY_Acólitos Descarnados|r. Pegue os |cRXP_LOOT_Fragmentos de Ossos|r
    .complete 5537,1 -- Collect Skeletal Fragments (x15)
    .mob Skeletal Executioner
    .mob Skeletal Acolyte
step
    .goto Western Plaguelands,53.020,65.718
    >>Clique no |cRXP_PICK_Caldeirão do Flagelo|r
    .turnin 5222 >> Entregue Alvo: Antro Repelente
    .accept 5223 >> Aceite Retorno ao Acampamento Ventogelante
step
    .goto Western Plaguelands,53.733,64.662
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mulgris Riofundo|r
    >>|cRXP_ENEMY_Carniçais Frientos|r |cRXP_WARN_lançam|r |T135848:0|t[Congelamento Instantâneo]|cRXP_WARN_. Essa habilidade atordoa por 5 segundos. Evite atrair mais de um por vez|r
    -->>|cRXP_WARN_If you have an Interact with Target/Mouseover keybind you can talk to |cRXP_FRIENDLY_Mulgris Deepriver|r from outside the house which is a lot safer|r
    .turnin 4984 >> Entregue A vida selvagem também sofre
    .accept 4985 >> Aceite A vida selvagem também sofre
    .target Mulgris Deepriver
step
    #loop
    .goto Western Plaguelands,58.8,58.6,0
    .goto Western Plaguelands,53.6,48.0,0
    .goto Western Plaguelands,58.8,52.6,0
    .goto Western Plaguelands,67.2,46.6,0
    .goto Western Plaguelands,66.0,55.6,0
    .goto Western Plaguelands,60.8,50.8,0
    .goto Western Plaguelands,58.8,58.6,70,0
    .goto Western Plaguelands,53.6,48.0,70,0
    .goto Western Plaguelands,58.8,52.6,70,0
    .goto Western Plaguelands,67.2,46.6,70,0
    .goto Western Plaguelands,66.0,55.6,70,0
    .goto Western Plaguelands,60.8,50.8,70,0
    >>Mate |cRXP_ENEMY_Ursos-cinzentos Doentes|r
    >>|cRXP_ENEMY_Ursos-cinzentos Doentes|r |cRXP_WARN_aparecem nos mesmos pontos que as |cRXP_ENEMY_Tocaieiras Pestilentas|r. Talvez seja preciso matar essas aranhas para que os |cRXP_ENEMY_Ursos-cinzentos Doentes|r apareçam|r
    .complete 4985,1 -- Diseased Grizzly slain (8)
    .unitscan Diseased Grizzly
step
    .goto Western Plaguelands,53.733,64.662
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Mulgris Riofundo|r
    >>|cRXP_ENEMY_Carniçais Frientos|r |cRXP_WARN_lançam|r |T135848:0|t[Congelamento Instantâneo]|cRXP_WARN_. Essa habilidade atordoa por 5 segundos. Evite atrair mais de um por vez|r
    -->>|cRXP_WARN_If you have an Interact with Target/Mouseover keybind you can talk to |cRXP_FRIENDLY_Mulgris Deepriver|r from outside the house which is a lot safer|r
    .turnin 4985 >> Entregue A vida selvagem também sofre
    .accept 4986 >> Aceite Galho de carvalho com glifos << Mage
    .target Mulgris Deepriver
step
    #completewith next
    .subzone 3197 >> Vá para o Acampamento Ventogelante
    .zoneskip Hillsbrad Foothills
step
    .goto Western Plaguelands,42.972,84.501
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-sacerdotisa Donélia|r
    .turnin 5223 >> Entregue Retorno ao Acampamento Ventogelante
    .accept 5225 >> Aceite Alvo: Aridez de Garrão
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,62.573,58.573
    >>Clique no |cRXP_PICK_Caldeirão do Flagelo|r
    .turnin 5225 >> Entregue Alvo: Aridez de Garrão
    .accept 5226 >> Aceite Retorno ao Acampamento Ventogelante
step
    #completewith next
    .goto Eastern Plaguelands,27.850,86.245,15 >> Entre na cripta da Chácara Secreta
step
    .goto Eastern Plaguelands,27.467,84.853
    >>Mate |cRXP_ENEMY_Zaeldarr, o Proscrito|r. Pegue a |cRXP_LOOT_Cabeça de Zaeldarr|r
    .complete 6021,1 -- Zaeldarr's Head (1)
    .mob Zaeldarr the Outcast
step
    .isOnQuest 5142
    .goto Eastern Plaguelands,36.489,90.718
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pâmela Trilharrubra|r
    .turnin 5142 >> Entregue A pequena Pâmela
    .accept 5149 >> Aceite A boneca de Pâmela
    .target Pamela Redpath
step
    .isQuestTurnedIn 5601,5142
    .goto Eastern Plaguelands,36.489,90.718
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pâmela Trilharrubra|r
    .accept 5149 >> Aceite A boneca de Pâmela
    .target Pamela Redpath
step
    .goto Eastern Plaguelands,38.038,92.549,15,0
    .goto Eastern Plaguelands,39.643,92.522,15,0
    .goto Eastern Plaguelands,39.622,90.079
    >>Pegue a |T134164:0|t[|cRXP_LOOT_Cabeça da Boneca de Pâmela|r], a |T134230:0|t[|cRXP_LOOT_Parte Esquerda da Boneca de Pâmela|r] e a |T134230:0|t[|cRXP_LOOT_Parte Direita da Boneca de Pâmela|r] nos prédios
    >>|cRXP_WARN_As três partes aparecem aleatoriamente em qualquer um dos 3 prédios da Vila das Flechas|r
    .collect 12886,1,5149,1 -- Pamela's Doll's Head (1)
    .collect 12887,1,5149,1 -- Pamela's Doll's Left Side (1)
    .collect 12888,1,5149,1 -- Pamela's Doll's Right Side (1)
step
    >>|cRXP_WARN_Usar|r |T134164:0|t[|cRXP_LOOT_Cabeça da Boneca de Pâmela|r]|cRXP_WARN_,|r |T134230:0|t[|cRXP_LOOT_Lado Esquerdo da Boneca de Pâmela|r] |cRXP_WARN_ou|r |T134230:0|t[|cRXP_LOOT_Lado Direito da Boneca de Pâmela|r] |cRXP_WARN_para combiná-los em|r |cRXP_LOOT_A boneca de Pâmela|r
    .complete 5149,1 --Collect Pamela's Doll (x1)
    .use 12886
    .use 12887
    .use 12888
step
    .goto Eastern Plaguelands,36.489,90.718
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Pâmela Trilharrubra|r
    .turnin 5149 >> Entregue A boneca de Pâmela
    .accept 5152 >> Aceite Tia Marlene
    .accept 5241 >> Aceite Tio Carlin
    .target Pamela Redpath
step
    .hs >> Use sua Pedra de Regresso para ir à Costa Sul
    >>|cRXP_BUY_Compre comida/água se necessário|r << !Warrior !Rogue
	>>|cRXP_BUY_Compre comida se necessário|r << Warrior/Rogue
    .cooldown item,6948,>2,1
    .zoneskip Western Plaguelands
    .bindlocation 271,1
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Darla Espargosa|r
    .goto Hillsbrad Foothills,49.338,52.272
    .fly Chillwind Camp >>Voe para Chillwind Camp
    .target Darla Harris
    .zoneskip Western Plaguelands
step
    .goto Western Plaguelands,42.972,84.501
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alta-sacerdotisa Donélia|r
    .turnin 5226 >> Entregue Retorno ao Acampamento Ventogelante
    .target High Priestess MacDonnell
step
    .isQuestComplete 9474
	.goto Western Plaguelands,42.909,84.494
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Anchorite Truuen|r
    .turnin 9474 >> Entregue A Marca do Portador da Luz
	.target Anchorite Truuen
step
    .goto Western Plaguelands,42.702,84.031
    .target Commander Ashlam Valorfist
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com o |cRXP_FRIENDLY_Comandante Ashlam Punhobom|r
    .accept 5237 >> Aceite Missão cumprida!
    .turnin 5237 >> Entregue Missão cumprida!
step
    .goto Western Plaguelands,42.665,83.774
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Alquimista Arvignon|r
    .turnin 5537 >> Entregue Fragmentos de Ossos
    .target Alchemist Arbington
step
    .goto Western Plaguelands,49.2,78.6
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Marlene Trilharrubra|r
    >>|cRXP_FRIENDLY_Marlene Trilharrubra|r também pode estar no andar de cima
    .turnin 5152 >> Entregue Tia Marlene
    .accept 5153 >> Aceite Uma historiadora estranha
    .target Marlene Redpath
step
    .goto Western Plaguelands,49.696,76.754
    >>Clique no |cRXP_PICK_Monumento do Josefo Trilharrubra|r. Pegue o |cRXP_LOOT_Anel de Casamento do Josefo|r
    .complete 5153,1 -- Collect Joseph's Wedding Ring (x1)
step
    .isQuestComplete 4971
    .goto Western Plaguelands,39.456,66.760
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Crona|r no andar de cima
    .turnin 4971 >>Entregue É questão de tempo
    .accept 4972 >>Aceite Contando o tempo
    .turnin 5153 >>Entregue Uma historiadora estranha
    .accept 5154 >>Aceite Os Anais da Vila das Flechas
    .target Chromie
step
    .isQuestTurnedIn 4971
    #loop
    .goto Western Plaguelands,38.71,68.25,0
    .goto Western Plaguelands,38.51,69.74,0
    .goto Western Plaguelands,40.63,68.40,0
    .goto Western Plaguelands,41.08,67.45,0
    .goto Western Plaguelands,40.69,66.16,0
    .goto Western Plaguelands,41.46,69.85,0
    .goto Western Plaguelands,42.17,68.88,0
    .goto Western Plaguelands,42.67,70.31,0
    .goto Western Plaguelands,38.71,68.25,20,0
    .goto Western Plaguelands,38.51,69.74,20,0
    .goto Western Plaguelands,40.63,68.40,20,0
    .goto Western Plaguelands,41.08,67.45,20,0
    .goto Western Plaguelands,40.69,66.16,20,0
    .goto Western Plaguelands,41.46,69.85,15,0
    .goto Western Plaguelands,42.17,68.88,20,0
    .goto Western Plaguelands,42.67,70.31,20,0
    >>Abra os |cRXP_PICK_Cofres Pequenos|r. Pegue os |cRXP_LOOT_Relógios de Andorhal|r
    >>|cRXP_WARN_Os cofres ficam dentro das casas queimadas|r
    .complete 4972,1 --Collect Andorhal Watch (x5)
step
    #completewith next
    .goto Western Plaguelands,43.822,69.250,10,0 >> Entre na prefeitura das Ruínas de Andorhal
step
    .goto Western Plaguelands,43.50,69.46
    >>Entre na prefeitura das Ruínas de Andorhal
    >>Abra os |cRXP_PICK_Tomos Mofados|r. Pegue os |cRXP_LOOT_Anais da Vila das Flechas|r
    >>|cRXP_WARN_O |cRXP_PICK_Tomo Mofado|r correto tem páginas totalmente escuras ou com uma mancha marrom. Se as páginas forem metade brancas e metade pretas, é uma armadilha|r
    >>|cRXP_WARN_Às vezes, todos os |cRXP_PICK_Tomos Mofados|r são armadilhas. Nesse caso, abra-os para fazer o tomo correto aparecer|r
    .complete 5154,1 --Collect Annals of Darrowshire (x1)
    .link https://youtu.be/GUb1Ny4NwQw >> |cRXP_WARN_Clique aqui para ver no vídeo como identificar o|r |cRXP_PICK_Tomo Mofado|r correto
step
    .goto Western Plaguelands,39.456,66.760
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Crona|r
    .turnin 4972 >>Entregue Contando o tempo
    .turnin 5154 >>Entregue Os Anais da Vila das Flechas
    .accept 5210 >>Aceite Irmão Carlin
    .target Chromie
step
    .goto Western Plaguelands,42.924,85.061
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Bibilfaz Penapita|r
    .fly Eastern Plaguelands >> Voe para as Terras Pestilentas Orientais
    .target Bibilfaz Featherwhistle
    .zoneskip Eastern Plaguelands
step
    .goto Eastern Plaguelands,81.518,59.766
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Carlin Trilharrubra|r
    .turnin 5241 >>Entregue Tio Carlin
    .turnin 5210 >>Entregue Irmão Carlin
    .accept 5181 >>Aceite Vilões da Vila das Flechas
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,79.405,63.983
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Zelador Alen|r
    .turnin 6021 >> Entregue Zaeldarr, o Proscrito
    .target Caretaker Alen
step
    .goto Eastern Plaguelands,51.41,49.70,0
    .xp 60-8750 >> Farme XP até estar a 8750xp antes do nível 60
step
    .goto Eastern Plaguelands,51.106,49.937
    >>Pegue o |cRXP_LOOT_Crânio de Horgus|r debaixo d’água
    .complete 5181,1 --Collect Skull of Horgus (x1)
step
    .goto Eastern Plaguelands,53.913,65.755
    >>Pegue a |cRXP_LOOT_Espada Estilhaçada de Marduk|r no chão
    .complete 5181,2 --Collect Shattered Sword of Marduk (x1)
step
    .goto Eastern Plaguelands,81.518,59.766
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Carlin Trilharrubra|r
    .turnin 5181 >>Entregue Vilões da Vila das Flechas
    .target Carlin Redpath
step << Mage
    .cast 3561 >>|cRXP_WARN_Use|r |T135763:0|t[Teleporte: Ventobravo]
    .usespell 3561
    .zoneskip Stormwind City
step << !Mage
    .goto Eastern Plaguelands,81.637,59.280
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cRXP_FRIENDLY_Khaelyn Asadaço|r
    .fly Stormwind >> Voe para Ventobravo
    .target Khaelyn Steelwing
    .zoneskip Stormwind City
    .zoneskip Hellfire Peninsula
]])
