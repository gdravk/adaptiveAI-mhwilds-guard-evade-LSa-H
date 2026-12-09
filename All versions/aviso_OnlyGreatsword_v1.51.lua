---@diagnostic disable: undefined-global

--[[
	Defesa Automatica GS - Monster Hunter Wilds (REFramework) - SO A GREAT SWORD
	Nomes: cada versao tem 2 copias iguais - greatsword/aviso_gs_vX.YY.lua (numeracao propria, desde 1.00) e,
	na raiz do projeto, aviso_OnlyGreatsword_vX.YY.lua (a numeracao continua a do aviso_lanca, desde 1.42).
	Esta: aviso_gs_v1.09 = aviso_OnlyGreatsword_v1.51.
	Versao 1.09 (aviso_OnlyGreatsword_v1.51) - REVISAO (procura de erros):
	1. APRENDIZADO SEM DEFESA: golpe que chegava antes da hora da defesa (ou com o mod parado pelo M4 / arma guardada)
	   contava como falha da defesa - depois de 2, aquele golpe passava para a esquiva sem o Tackle nem ter saido. Agora
	   so conta a defesa que saiu; as outras aparecem no relatorio e nao mudam o aprendizado.
	2. SOLTAR AUTOMATICO: a carga que acabava num Tackle (ou dano) logo depois do pedido contava como "o golpe saiu".
	   E se o Tackle saisse com a trava do botao ligada (o golpe ainda nao tinha saido), o jogo nao via o seu botao
	   apertado e voce nao voltava para a carga depois do Tackle - agora a trava sai na hora do Tackle.
	3. Na tela, "ESPERA O TACKLE" tambem quando o mod espera o Tackle entre uma tentativa e outra de soltar.
	1.08 (aviso_OnlyGreatsword_v1.50) - (lutas 1.07: Rey Dau, Ajarakan, Blangonga, Congalala, Uth Duna, Gore Magala e
	Lagiacrus)
	1. SOLTAR AUTOMATICO NA CARGA QUE JA COMECA NA 3: depois do Tackle que segura um golpe, o jogo volta para a carga do
	   Strong Charged Slash ja no nivel 3. O mod soltava o botao no 1o quadro dela, o jogo nao aceitava e o mod nao
	   tentava de novo: a carga ficava presa ate o jogo soltar sozinho (ate 2,7s), e os golpes do monstro nesse tempo
	   viravam mais Tackles seguidos (6 vezes nas lutas, todas nessa carga). Agora, se o golpe nao sair em 0,2s, o mod
	   solta a trava por 0,05s e tenta outra vez (ate 4 vezes).
	2. NO TACKLE, NADA DE ESQUIVA: golpe de lado / tras chegando durante o Tackle apertava a esquiva legitima, que ali
	   nao sai (14 vezes, nenhuma ajudou; 1 saiu depois do Tackle e cortou a carga). Agora o golpe fica com o Tackle,
	   que ja segura; se ele acabar antes e voce continuar carregando, sai outro Tackle; sem carga, a esquiva.
	3. PROXIMA CARGA: nos Tackles seguidos (Tackle -> carga -> Tackle) o 2o Tackle ficava com o contexto do 1o. Corrigido.
	4. Testes novos (automaticos, saem quando responderem): como acaba a carga que ja comeca na 3, e de onde o Tackle
	   saiu quando a proxima carga nao foi a prevista. Saiu o teste ja respondido do guardar arma forcado (37 de 37).
	1.07 (aviso_OnlyGreatsword_v1.49) - REVISAO (procura de erros):
	1. ACAO PARADA NO FIM DA QUEST: no fim da quest e na troca de cena o mod para de ler a acao do personagem (de
	   proposito, para o jogo nao travar) e ela ficava parada na ultima lida. O aviso de carga e o quadro da proxima
	   carga podiam ficar na tela, e foi por isso que o guardar arma forcado da 1.47 repetia o pedido sem fim (ele
	   nunca via a arma sendo guardada). Agora a acao so vale se foi lida agora.
	2. A barra de previsao nao mostra mais golpe que o mod decidiu nao defender por nao ser para voce (longe, monstro
	   virado para outro lado, multiplayer).
	3. MENOS PESO NA LUTA: o aprendizado (1,6 MB), as areas de ataque e o relatorio eram salvos a cada 10 a 20s
	   durante a luta (cada um pesa um pouco na tela). Com monstro por perto agora e a cada 60s; sem monstro (depois
	   da luta), como antes.
	1.06 (aviso_OnlyGreatsword_v1.48) - (lutas 1.05: Seregios, Arkveld e Lagiacrus)
	1. TRAVADA NO FIM DA LUTA: o "Guardar arma forcado" pedia ao jogo para guardar a arma de novo a cada 0,12s
	   enquanto o M4 estava apertado - no fim da quest o jogo nao deixa e o personagem ficava duro, com passos
	   travados para frente (cWpMoveOff e guardar andando). Na luta: 2 apertos do M4 nunca guardaram e houve 29
	   pedidos repetidos. Agora: no maximo 2 pedidos por aperto; nada no fim da quest / troca de cena (15s, nem
	   Tackle, esquiva ou soltar automatico - nao ha monstro); nada montado no monstro ou no Seikret, retalhando,
	   conversando ou caido.
	2. ESQUIVA A TOA DE LONGE: o filtro de distancia usava o alcance da area de ataque, que nos raios e projeteis e
	   enorme (com a arma guardada, 60 de 62 esquivas foram sem golpe em voce). Agora o mod aprende DE ONDE cada golpe
	   ja acertou voce: a distancia e para onde o monstro olhava no comeco da animacao. Golpe previsto com voce mais
	   longe que todas as vezes (+4 m), ou com o monstro virado para outro lado (+40 graus), nao e defendido - se ele
	   vier mesmo, a geometria (a area chegando no seu corpo) ainda defende. Vale depois de 3 vezes (distancia) / 5
	   vezes (direcao) desse golpe em voce. Com a arma guardada e 10 m ou mais do monstro: so a geometria.
	3. Caido (carted, cDie): nada. Montado no monstro (cBattleRide): nada - o mod apertava o Espaco montado.
	4. O relatorio mostra a distancia e para onde o monstro olhava em cada defesa, e os ultimos pedidos de guardar.
	1.05 (aviso_OnlyGreatsword_v1.47) - (lutas 1.04; pedidos do usuario)
	1. TENHO EARPLUGS (opcao): com earplugs no maximo o rugido nao faz nada em voce - o mod nao defende rugidos (dano
	   de ouvido, "EAR"; o vento continua sendo defendido). O mod anota, em cada animacao do monstro, a hora em que o
	   rugido sai (pela area de ataque do rugido); da segunda vez em diante esse rugido nem entra na defesa.
	2. DESLIGAR AJUDAS VISUAIS (opcao): nada do mod na tela (barra, aviso de carga, proxima carga); ele continua
	   funcionando.
	3. PROXIMA CARGA (opcao + posicao, tamanho e opacidade): um quadro em cima do aviso de carga mostra qual Charged
	   Slash sai - 1 Charged Slash (azul bebe), 2 Strong Charged Slash (roxo violeta), 3 True Charged Slash (rosa
	   vibrante). Carregando: a carga de agora; fora dela, pelo combo (padrao da wiki + o que o mod aprende das suas
	   lutas).
	4. GUARDAR ARMA FORCADO (opcao): o M4 com a arma na mao guarda a arma na hora (pedido direto ao jogo da acao de
	   guardar - cWpMoveOff, a do seu M4 - por cima de qualquer animacao).
	5. FUNCIONAR SEMPRE (opcao): o mod age tambem com a arma guardada - so esquiva (o Tackle precisa da arma na mao;
	   a forcada usa a esquiva da arma guardada, cDodge). Com a arma ja guardada, correr com o M4 nao para o mod.
	6. Testes: o do botao da carga (1.03) saiu - a soltura funciona com 12, 21, 46, 50 e 55 (410 de 417 cargas
	   sairam). Novos (automaticos, saem quando responderem): onde a carga nao saiu e se a previsao da proxima
	   carga acerta.
	1.04 (aviso_OnlyGreatsword_v1.46) - (pedido do usuario) TACKLE NO LUGAR DA ESQUIVA LEGITIMA, NA CARGA: a
	esquiva legitima nao sai durante a carga (o jogo nao deixa; nas lutas 1.02 ela falhou todas as vezes ali, ex.:
	Seregios 140 -> 57 na Strong Charge, golpe de lado). Agora, com voce carregando, o golpe que iria para a esquiva
	(de lado / tras, ou aprendido como esquiva) vai para o Tackle - so neste golpe e so enquanto voce carrega (se a
	carga acabar antes de a defesa sair, volta para a esquiva). O aprendizado nao muda. Com o soltar automatico, a
	carga 3 tambem espera esse Tackle. Fora da carga nada muda. Teste (automatico, sai quando responder): o Tackle de
	lado / tras segura? (segurou / caiu, com o angulo) - se segurar, a regra "Tackle so de frente" pode mudar.
	1.03 (aviso_OnlyGreatsword_v1.45) - (lutas 1.02: Mizutsune, Uth Duna, Seregios, Rathian, Congalala)
	1. SOLTAR AUTOMATICO (opcao nova no menu, comeca desmarcada): na carga 3 (a hora perfeita) o mod solta o botao
	   de ataque por voce e o jogo faz o golpe na carga 3. O mod so "solta" o botao (escreve "nao apertado" no botao
	   de ataque, como um soltar de verdade); a trava fica ate voce soltar o botao de verdade. Sobreviver primeiro:
	   se um golpe que o Tackle vai segurar chega em menos de 0,45s, ele espera o Tackle (no maximo 0,35s na carga 3).
	2. AVISO DA CARGA 3 (vermelho) 25% maior que os outros, no mesmo lugar. Com o soltar automatico ele mostra
	   "SOLTANDO" e, depois, "SOLTOU!" por meio segundo.
	3. PASSOU DO PONTO corrigido: na Wilds o proprio jogo solta o golpe quando passa do ponto (sai com a forca da
	   carga 2). Agora o azul aparece quando a carga 3 acaba num golpe com o seu botao ainda apertado. O sinal que
	   a 1.02 achou (_ChargeContinue) muda quando o botao e solto: o azul aparecia em toda carga 3 que voce soltava.
	4. M4 = PRIORIDADE 0 (como no mod antigo): apertou o M4 (guardar a arma; comando 26 do jogo), o mod para TUDO
	   na hora (Tackle, esquiva, toque e soltar automatico) e fica parado ate 1,5s depois de voce soltar. Arma
	   guardada: o mod nao faz nada (ja era assim; vale tambem para o soltar automatico).
	5. A medida do tempo de Tackle (1.01) saiu, ja respondeu: nenhum Tackle caiu por estar no fim de outro (seguraram
	   de 8 a 515 ms de Tackle); os 4 que cairam foram golpes vistos so na hora (0 a 51 ms de aviso). Teste novo
	   (automatico, sai quando responder): os comandos do jogo apertados no meio da carga (confirma o botao de ataque).
	1.02 (aviso_OnlyGreatsword_v1.44) - AVISO DE CARGA (pedido do usuario): a hora perfeita de soltar (carga 3)
	fica VERMELHA e acesa ate soltar; passou do ponto fica AZUL e aceso. Antes disso: carregando (amarelo claro),
	carga 1 (amarelo), carga 2 (laranja) - o aviso agora aparece desde o comeco da carga. PASSOU DO PONTO: vale se o
	nivel do jogo passar de 3 ou voltar depois da 3; se o jogo mostrar isso em outro numero, o mod acha sozinho
	(um numero que nao muda antes da carga 3 e sempre muda um tempo depois dela, em 2 cargas ou mais). O relatorio
	mostra as ultimas cargas (nivel@segundos) para conferir.
	1.01 (aviso_OnlyGreatsword_v1.43) - (3 lutas 1.00 contra o Chatacabra) 1. MENU: saiu a opcao "Evasiva";
	para ficar sem esquiva e so desmarcar "Evasiva legitima" e "Evasiva forcada" (marcar uma desmarca a outra). A
	ordem agora e a mesma nos dois pares: legitimo primeiro, forcado depois. 2. AVISO DE CARGA: uma cor por nivel -
	amarelo claro (1), amarelo (2), laranja (3) e vermelho (passou da carga); antes o 3 era verde. 3. MEDIDA
	(automatica, sai quando responder): quanto tempo de Tackle ja tinha passado quando o golpe chegou, nos que
	seguraram e nos que derrubaram. O unico Tackle que caiu ja estava no fim de um Tackle anterior: com a medida
	da para saber a partir de quando pedir outro Tackle por cima. Na luta: Tackle forcado saiu 33 de 34 vezes
	(11 seguraram, 1 caiu); o aviso de carga achou o numero da carga (_ChargeLevel) e avisou 128 subidas; a
	esquiva legitima falhou 5 vezes no meio dos seus golpes longos (o jogo so aceita no fim do golpe).
	1.00 (aviso_OnlyGreatsword_v1.42) - MOD NOVO, SO DA GREAT SWORD (feito a partir do aviso_lanca 1.42; tudo das outras armas saiu).
	  - Defesas: Tackle (1) e esquiva (2). A guarda nao e usada.
	  - Tackle FORCADO: pedido direto ao jogo (cTackle, acao 2,15) a qualquer momento, por cima de qualquer
	    acao, de novo a cada 0,12s ate sair. Tackle LEGITIMO: so durante a carga (Charged / Strong / True
	    Charged Slash), onde o jogo aceita o Tackle a qualquer momento. Fora da carga sai a esquiva (se ligada).
	  - Esquiva LEGITIMA: aperta o botao de esquiva (o toque gravado do Espaco) e o jogo decide quando ela
	    sai - nunca por cima de outra acao. Esquiva FORCADA: pedido direto ao jogo na hora.
	  - Golpe de lado / por tras (o Tackle nao segura): esquiva. Golpe especial de frente: Tackle (nos
	    monstros com golpes que nem o Guard Up segura, ex.: Omega, esquiva).
	  - O Tackle sempre perde vida: ele deu certo quando o personagem NAO entrou em animacao de dano.
	    A defesa de um golpe so muda (Tackle -> esquiva) depois de 2 falhas seguidas nele.
	  - Se a SUA esquiva ja cobre o golpe (invencibilidade ate depois dele), o mod nao faz nada por cima.
	  - AVISAR CARGA: mostra na tela a hora em que a carga 1, 2 e 3 ficou pronta (pode soltar). O mod acha
	    sozinho, no jogo, o numero que guarda o nivel da carga (depois de 2 ou 3 cargas suas de 2s ou mais).
	  - Arma guardada (ou outra arma na mao): o mod nao faz nada.
	  - Aproveita do mod antigo (aviso_lanca): o aprendizado dos golpes dos monstros, a previsao, a
	    invencibilidade lida do jogo (Evade Window), os pedidos de acao ao jogo, o toque da esquiva, o
	    relatorio e a barra de previsao.

	Pesquisa (wiki do Monster Hunter, Wilds): a carga sobe 1 nivel a cada 1 segundo (3 niveis; segurar demais
	passa da carga). Tackle: durante a carga, botao circulo (B no Xbox); da armadura (menos dano, nao cai) e,
	no tempo certo (Tackle perfeito), guarda o nivel da carga. Depois da esquiva, triangulo (Y) faz o Tackle.
	(1.03) Medido nas suas lutas: carga 1 em 0,64s, carga 2 em 1,28s e carga 3 em 1,92s. Segurar demais na carga 3:
	o proprio jogo solta o golpe sozinho, com a forca da carga 2 (GamesRadar e guias da Great Sword).

	Arquivos (em <pasta do jogo>/reframework/data/):
	  - aviso_gs_opcoes.json, aviso_gs_aprendizado.json, aviso_gs_ativacoes.json, aviso_gs_defesas.json
	  - aviso_gs_prints/ (relatorio de cada sessao)
	  Na primeira vez, se existirem, o aprendizado dos monstros e as areas de ataque do mod antigo
	  (aviso_lanca_aprendizado.json e aviso_lanca_ativacoes.json) viram o ponto de partida.

	Partes do arquivo:
	  1. Ajustes e opcoes            2. Relogio, jogador e animacoes
	  3. Conhecimento e previsao     4. Monstros (todos os grandes)
	  5. Impactos e aprendizado      6. Botoes (toque da esquiva)
	  7. Defesa (Tackle e esquiva)   8. Barra de previsao e aviso de carga   9. Menu e relatorio
]]


-- =====================================================================================
-- 1. AJUSTES E OPCOES
-- =====================================================================================

local AJUSTES = {
	-- monstros cobertos (ID da lista do HunterPie). Normal, temperado, arquitemperado e todas
	-- as dificuldades usam o mesmo ID.
	-- (versao 0.23: todos os monstros grandes; a lista fixa do Arkveld nao e mais usada)

	-- enderecos dentro do monstro (conferidos no HunterPie, versoes 1.20 a 1.42.0.2 do jogo)
	dados_basicos = 0x108,
	id_nos_dados_basicos = 0x48,
	inteligencia = 0xE8, -- gerenciador de IA (tem o "objeto de jogo" do monstro)

	-- aprendizado
	historico_animacoes = 4,     -- quantas animacoes recentes de cada monstro guardar
	animacoes_por_impacto = 3,   -- cada impacto ensina as 3 ultimas animacoes
	idade_maxima_animacao = 4.0, -- animacao que comecou ha mais que isso nao conta
	maximo_amostras = 80,        -- medicoes guardadas por animacao (0.45: era 40; com 40, golpes raros
	                             -- de animacoes com muitos golpes eram esquecidos)
	juntar_ate = 0.12,           -- impactos com diferenca menor que isso sao o mesmo impacto
	confirmar_ate = 0.20,        -- tolerancia para uma animacao nova "confirmar" um aviso
	minimo_amostras = 2,         -- precisa ter visto o golpe pelo menos 2 vezes para avisar
	minimo_antecedencia = 0.20   -- nao cria aviso para impacto em menos que isso (nao da tempo)
};

-- Opcoes do jogador (salvas em aviso_gs_opcoes.json)
local op = {
	-- menu
	ligado = true,             -- liga / desliga o mod (defesas e avisos na tela)
	tackle_modo = "forcado",   -- "forcado" (a qualquer momento) ou "legitimo" (so quando o jogo aceita)
	esquivar = true,           -- (1.01) interno: ha esquiva? (= esquiva_modo marcado; nao aparece no menu)
	esquiva_modo = "legitima", -- "legitima" (aperta o botao, o jogo decide), "forcada" (pedido direto) ou "" (sem esquiva)
	tela_previsao = true,      -- barra de previsao na tela
	avisar_carga = true,       -- aviso da hora em que a carga 1, 2 e 3 ficou pronta
	soltar_auto = false,       -- (1.03) soltar automatico: na carga 3 (hora perfeita) o mod solta o botao de ataque por voce
	tenho_earplugs = false,    -- (1.05) earplugs no maximo: o rugido nao faz nada em voce (o mod nao defende rugidos)
	guardar_forcado = false,   -- (1.05) o M4 com a arma na mao guarda a arma na hora (pedido direto ao jogo)
	funcionar_sempre = false,  -- (1.05) o mod age tambem com a arma guardada (so esquiva)
	mostrar_proxima = true,    -- (1.05) quadro da proxima carga (1 Charged, 2 Strong, 3 True Charged Slash)
	sem_visual = false,        -- (1.05) desligar ajudas visuais: nada do mod na tela (ele continua funcionando)

	-- barra de previsao (posicao e aparencia)
	barra_tamanho = 1.0,
	barra_opacidade = 1.0,
	altura_tela = 0.70,        -- 0 = topo, 1 = embaixo
	barra_horizontal = 0.5,    -- 0 = esquerda, 1 = direita
	barra_sempre_visivel = false,
	antecedencia_ms = 120,     -- "AGORA!" aparece este tanto antes do impacto

	-- aviso de carga (posicao e aparencia)
	carga_tamanho = 1.0,
	carga_opacidade = 1.0,
	carga_vertical = 0.58,
	carga_horizontal = 0.5,
	gs_campo_carga = "",       -- (achado sozinho) o numero do jogo que guarda o nivel da carga
	gs_carga_base = 0,         -- (achado sozinho) valor desse numero com a carga vazia
	gs_combo = {},             -- (1.05, aprendido) contexto do combo -> proxima carga vista nas suas lutas

	-- (1.05) quadro da proxima carga (posicao e aparencia)
	prox_tamanho = 1.0,
	prox_opacidade = 1.0,
	prox_vertical = 0.53,
	prox_horizontal = 0.5,

	-- tempos (ms antes do golpe)
	tackle_ms = 150,
	esquiva_ms_grande = 150,
	segurar_depois_ms = 250,
	soltar_golpe_ms = 450,     -- (1.03) golpe que o Tackle vai segurar chegando em menos que isso: o soltar automatico espera o Tackle
	m4_pausa_ms = 1500,        -- (1.03) M4 (guardar a arma): o mod fica parado ate este tanto depois de voce soltar

	-- golpe vindo de lado / tras: angulo (graus) a partir do qual o Tackle nao segura
	angulo_frontal = 70,

	-- multiplayer: so defende golpes que ja chegaram em voce desta distancia (+ margem)
	checar_distancia = true,
	margem_distancia = 3.0,

	-- aprendizado
	aprender = true,
	aprender_com_outros = true, -- golpes no Palico (so com voce sozinho)
	aprender_por_contato = true,
	aprender_por_ativacao = true,
	defesa_geometria = true,   -- area de ataque chegando no seu corpo vira golpe previsto

	-- acoes do jogo aprendidas das suas acoes: [tipo de arma][acao] = { cat, idx, nome }
	acoes_aprendidas = {},

	-- botoes: o que escrever para "apertar" a esquiva (comandos do jogo, iguais em todo PC)
	botoes = {},
	campos = {},
	-- toques gravados quadro a quadro (o da esquiva vem embutido, da sua gravacao)
	toques = {}
};

--[[
	Esquiva (botao Espaco): comandos 24, 25, 32, 42 e 51 do jogo (so o buffer de entrada). Sao comandos
	do proprio jogo (depois do mapeamento das teclas), entao valem em qualquer PC.
]]
local function aperto_so_buffer(lista, comando)
	lista[#lista + 1] = { t = comando, l = false, c = "_LastRawTriggerIndex", v = 0 };
	lista[#lista + 1] = { t = comando, l = true, c = "_LagFrameCounter", v = -1 };
	lista[#lista + 1] = { t = comando, l = true, c = "_LagTimer", v = -0.06666667 };
end

local function campos_padrao(alvo)
	local lista = {};
	if alvo == "esquiva" then
		for _, n in ipairs({ 24, 25, 32, 42, 51 }) do aperto_so_buffer(lista, n); end
	end
	return lista;
end

-- numeros de comando usados por uma lista de campos
local function comandos_de(lista)
	local vistos, numeros = {}, {};
	for _, item in ipairs(lista or {}) do
		if not vistos[item.t] then vistos[item.t] = true; numeros[#numeros + 1] = item.t; end
	end
	table.sort(numeros);
	return numeros;
end

local function garantir_campos()
	if type(op.botoes) ~= "table" then op.botoes = {}; end
	if type(op.campos) ~= "table" then op.campos = {}; end
	if type(op.toques) ~= "table" then op.toques = {}; end
	if type(op.acoes_aprendidas) ~= "table" then op.acoes_aprendidas = {}; end
	if type(op.campos.esquiva) ~= "table" or #op.campos.esquiva == 0 then op.campos.esquiva = campos_padrao("esquiva"); end
	op.botoes.esquiva = comandos_de(op.campos.esquiva);
end

garantir_campos();

local function carregar_opcoes()
	local salvo = json.load_file("aviso_gs_opcoes.json");
	if type(salvo) == "table" then
		for chave, valor in pairs(op) do
			if type(salvo[chave]) == type(valor) then op[chave] = salvo[chave]; end
		end
	end
	if op.tackle_modo ~= "legitimo" then op.tackle_modo = "forcado"; end
	-- (1.01) a opcao "Evasiva" saiu: sem esquiva = nenhuma das duas marcada ("")
	if op.esquiva_modo ~= "forcada" and op.esquiva_modo ~= "" then op.esquiva_modo = "legitima"; end
	if type(salvo) == "table" and salvo.esquivar == false then op.esquiva_modo = ""; end
	op.esquivar = op.esquiva_modo ~= "";
	garantir_campos();
end

local function salvar_opcoes()
	json.dump_file("aviso_gs_opcoes.json", op);
end

local estado = {
	mensagem = "",
	ultimo_erro_ms = nil,   -- diferenca entre o impacto previsto e o real (ultimo golpe)
	avisos_certos = 0,
	impactos_vistos = 0,
	motivo_parado = ""      -- por que a defesa automatica nao esta agindo agora
};


-- =====================================================================================
-- 2. RELOGIO, JOGADOR E ANIMACOES
-- =====================================================================================

local relogio = nil;

-- Relogio do proprio jogo (mais preciso); se nao der, usa o do Lua
local function agora()
	if relogio == nil then
		local aplicacao = sdk.get_native_singleton("via.Application");
		local tipo_aplicacao = sdk.find_type_definition("via.Application");
		local relogio_jogo = function()
			return sdk.call_native_func(aplicacao, tipo_aplicacao, "get_UpTimeSecond");
		end;
		local ok, valor = pcall(relogio_jogo);
		relogio = (ok and type(valor) == "number") and relogio_jogo or os.clock;
	end
	return relogio();
end

local function arredondar(valor, casas)
	if type(valor) ~= "number" then return valor; end
	local fator = 10 ^ (casas or 3);
	return math.floor(valor * fator + 0.5) / fator;
end

local function meu_cacador()
	local gerente = sdk.get_managed_singleton("app.PlayerManager");
	local info = gerente and gerente:call("getMasterPlayer");
	return info and info:call("get_Character");
end

local function objeto_de_jogo(personagem)
	local ok, objeto = pcall(personagem.call, personagem, "get_GameObject");
	return ok and objeto or nil;
end

local function posicao(objeto)
	local ok, p = pcall(function() return objeto:call("get_Transform"):call("get_Position"); end);
	if ok and p ~= nil then return p.x, p.y, p.z; end
	return nil;
end

local function distancia(x1, y1, z1, x2, y2, z2)
	if x1 == nil or x2 == nil then return nil; end
	local dx, dy, dz = x1 - x2, y1 - y2, z1 - z2;
	return math.sqrt(dx * dx + dy * dy + dz * dz);
end

local function seguir(objeto, deslocamento)
	if objeto == nil then return nil; end
	local endereco = objeto:read_qword(deslocamento);
	if endereco == nil or endereco == 0 then return nil; end
	return sdk.to_managed_object(endereco);
end

--[[
	(0.82) ATUALIZACOES DO JOGO: a cada atualizacao a Capcom pode mudar o FINAL do nome das funcoes
	(ex.: "getBadConditionByHitDef280817"). O mod procura primeiro pelo nome exato e, se nao achar,
	pelo comeco do nome. As achadas pelo comeco aparecem no relatorio.
]]
local function achar_metodo(nome_tipo, nome_metodo)
	local tipo = sdk.find_type_definition(nome_tipo);
	if tipo == nil then return nil; end
	local metodo = nil;
	pcall(function() metodo = tipo:get_method(nome_metodo); end);
	if metodo ~= nil then return metodo; end
	local base = string.match(nome_metodo, "^([^%(]+)") or nome_metodo;
	pcall(function()
		for _, candidato in ipairs(tipo:get_methods()) do
			local n = candidato:get_name();
			if type(n) == "string" and string.sub(n, 1, #base) == base then metodo = candidato; break; end
		end
	end);
	if metodo ~= nil then
		estado.metodos_por_prefixo = estado.metodos_por_prefixo or {};
		estado.metodos_por_prefixo[#estado.metodos_por_prefixo + 1] = nome_tipo .. "." .. base;
	end
	return metodo;
end
estado.achar_metodo = achar_metodo;

-- Animacao atual: numero, banco (grupo), quadro atual e final
local tipo_motion = sdk.typeof("via.motion.Motion");

local function animacao_de(objeto)
	if objeto == nil or tipo_motion == nil then return nil; end

	local ok, camada = pcall(function()
		local motion = objeto:call("getComponent(System.Type)", tipo_motion);
		return motion and motion:call("getLayer", 0);
	end);
	if not ok or camada == nil then return nil; end

	local ok_dados, id, banco, quadro, fim = pcall(function()
		return camada:call("get_MotionID"), camada:call("get_MotionBankID"),
			camada:call("get_Frame"), camada:call("get_EndFrame");
	end);
	if not ok_dados then return nil; end
	local vel = nil;
	pcall(function() vel = camada:call("get_Speed"); end); -- (0.82)

	return id, banco, quadro, fim, vel;
end

-- Tamanho da tela (para posicionar a barra)
local tipo_cena = sdk.find_type_definition("via.SceneManager");
local metodo_tamanho = sdk.find_type_definition("via.SceneView"):get_method("get_Size");

local function tamanho_tela()
	local ok, l, a = pcall(function()
		local cena = sdk.get_native_singleton("via.SceneManager");
		local visao = sdk.call_native_func(cena, tipo_cena, "get_MainView");
		local tamanho = metodo_tamanho:call(visao);
		return tamanho.w, tamanho.h;
	end);
	if ok and l and a then return l, a; end
	return 1920, 1080;
end


-- =====================================================================================
-- 3. CONHECIMENTO E PREVISAO
--
-- Para cada monstro e cada animacao ("banco:numero"), guardamos medicoes de quanto tempo
-- depois do inicio daquela animacao veio um impacto. Cada medicao = { segundos, tipo de
-- guarda do golpe, distancia }. Tipo de guarda: 0 normal, 1 qualquer direcao,
-- 2 impossivel de guardar, 3 so com habilidade/Power Guard.
-- =====================================================================================

-- O que ja foi medido nas gravacoes (Arkveld normal, lanca, solo, The Chains of Life)
local CONHECIMENTO_INICIAL = {
	["27"] = {
		["2:108"] = { {1.473,1,10.6}, {3.488,0,10.0} },
		["2:109"] = { {1.743,1,19.3} },
		["2:123"] = { {0.162,0,9.4} },
		["2:136"] = { {0.220,0,6.8}, {0.427,0,5.7}, {0.198,0,8.6}, {0.394,0,7.1}, {3.081,0,7.2}, {0.225,0,7.2}, {0.420,0,7.1} },
		["2:137"] = { {0.393,0,7.2}, {0.186,0,7.0} },
		["2:147"] = { {0.093,0,11.6}, {0.118,0,11.1} },
		["2:172"] = { {1.277,0,3.3}, {1.331,0,3.3}, {1.306,0,3.2}, {1.391,0,3.2}, {1.284,0,2.8}, {1.445,0,2.9} },
		["2:175"] = { {0.094,0,3.3}, {0.148,0,3.3}, {0.134,0,3.2}, {0.219,0,3.2}, {0.078,0,2.8}, {0.239,0,2.9} },
		["2:177"] = { {1.383,0,11.6}, {1.413,0,11.1}, {2.556,1,10.6} },
		["2:178"] = { {0.062,0,2.5}, {0.058,0,2.4}, {0.079,0,2.7}, {0.170,0,3.0} },
		["2:180"] = { {1.326,0,3.8} },
		["2:181"] = { {1.292,0,2.5}, {1.217,0,2.4}, {1.178,0,2.7}, {1.269,0,3.0} },
		["2:191"] = { {0.374,0,5.1}, {0.674,2,2.8}, {0.344,0,2.0}, {0.669,2,0.3}, {0.667,2,15.9}, {0.677,2,5.2}, {0.407,0,10.6}, {0.663,2,10.9} },
		["2:201"] = { {1.358,0,5.2} },
		["2:219"] = { {2.175,0,16.8} },
		["2:221"] = { {3.055,1,19.3} },
		["2:240"] = { {0.130,0,2.9}, {0.167,0,4.4} },
		["2:241"] = { {0.147,0,3.8} },
		["2:26"] = { {0.010,0,3.8}, {0.170,0,3.3} },
		["2:295"] = { {0.110,0,16.8}, {0.064,0,8.9} },
		["2:302"] = { {2.306,0,3.3} },
		["2:305"] = { {0.069,0,11.6}, {0.041,0,10.0} },
		["2:4"] = { {0.160,0,6.5} },
		["2:43"] = { {0.074,0,9.1} },
		["2:50"] = { {1.756,1,6.9} },
		["2:58"] = { {0.011,0,1.7}, {3.092,3,4.7} },
		["2:68"] = { {1.12,1,11.5}, {2.176,2,10.3} },
		["4:106"] = { {1.938,0,7.3} },
		["4:14"] = { {1.542,0,3.6} },
		["5:13"] = { {0.709,3,4.7} },
		["5:14"] = { {1.449,0,8.2} },
		["5:23"] = { {2.110,0,4.1}, {1.386,0,8.2} },
		["50:150"] = { {2.366,0,6.5} },
		["50:160"] = { {0.936,0,3.8} },
		["50:161"] = { {1.593,0,16.8}, {1.529,0,8.9} },
		["50:170"] = { {1.512,0,9.1} },
		["50:174"] = { {1.299,0,1.7} },
		["50:178"] = { {3.613,1,11.5} },
		["50:184"] = { {2.190,1,10.6} },
		["50:185"] = { {2.478,1,19.3} },
		["50:188"] = { {1.622,0,6.8}, {1.829,0,5.7}, {1.624,0,8.6}, {1.820,0,7.1}, {1.687,0,7.2}, {1.882,0,7.1} },
		["50:191"] = { {1.844,0,7.2}, {1.576,0,7.0} },
		["50:195"] = { {1.488,0,11.6}, {1.432,0,10.0} },
		["50:196"] = { {1.015,0,11.6}, {1.040,0,11.1} },
		["50:200"] = { {2.206,0,9.4} },
		["50:210"] = { {0.453,0,3.3}, {0.507,0,3.3}, {0.491,0,3.2}, {0.576,0,3.2}, {0.467,0,2.8}, {0.628,0,2.9} },
		["50:211"] = { {0.480,0,2.5}, {0.468,0,2.4}, {0.454,0,2.7}, {0.545,0,3.0} },
		["50:215"] = { {2.627,0,5.1}, {2.927,2,2.8}, {2.600,0,2.0}, {2.925,2,0.3}, {2.875,2,15.9}, {2.982,2,5.2}, {2.645,0,10.6}, {2.901,2,10.9} },
		["50:217"] = { {2.227,0,5.1}, {2.527,2,2.8}, {2.194,0,2.0}, {2.519,2,0.3}, {2.508,2,15.9}, {2.518,2,5.2}, {2.251,0,10.6}, {2.507,2,10.9} },
		["50:23"] = { {3.069,0,6.5} },
		["50:241"] = { {0.748,0,7.7} },
		["50:244"] = { {0.735,0,8.2} },
		["50:255"] = { {1.412,0,4.1} },
		["50:257"] = { {0.587,0,4.1} },
		["50:266"] = { {2.173,3,4.7} },
		["50:270"] = { {2.182,0,2.9}, {2.226,0,4.4} },
		["50:271"] = { {2.198,0,3.8} },
		["50:272"] = { {1.427,0,2.9}, {1.445,0,4.4} },
		["50:273"] = { {1.437,0,3.8} },
		["50:285"] = { {2.637,0,1.7} },
		["50:300"] = { {2.247,0,5.2} },
		["50:312"] = { {1.598,0,3.3} },
		["50:65"] = { {3.085,0,7.3} }
	}
};

-- conhecimento atual: [id do monstro como texto][animacao] = lista de medicoes
local conhecimento = {};
local nomes_monstros = {}; -- (0.47) id -> nome do monstro no jogo (salvo junto com o aprendizado)
local grupos_cache = {};    -- impactos ja agrupados, por monstro e animacao
local precisa_salvar = false;
local salvo_em = 0;

local function copiar(tabela)
	local nova = {};
	for chave, valor in pairs(tabela) do
		nova[chave] = (type(valor) == "table") and copiar(valor) or valor;
	end
	return nova;
end


local function carregar_conhecimento()
	conhecimento = copiar(CONHECIMENTO_INICIAL);

	local salvo = json.load_file("aviso_gs_aprendizado.json");
	-- (1.00) primeira vez: o aprendizado dos monstros do mod antigo (aviso_lanca) e o ponto de partida
	if type(salvo) ~= "table" then
		salvo = json.load_file("aviso_lanca_aprendizado.json");
		if type(salvo) == "table" then estado.aprendizado_herdado = true; precisa_salvar = true; end
	end
	if type(salvo) == "table" and type(salvo.monstros) == "table" then
		conhecimento = salvo.monstros;
	end
	if type(salvo) == "table" and type(salvo.nomes) == "table" then nomes_monstros = salvo.nomes; end
	for chave_nome, nome in pairs(nomes_monstros) do -- (0.51) conserta "Tempered Tempered ..."
		nomes_monstros[chave_nome] = string.gsub(string.gsub(tostring(nome), "^Tempered Tempered ", "Tempered "),
			"^Arch%-tempered Arch%-tempered ", "Arch-tempered ");
	end

	grupos_cache = {};
end

local function salvar_conhecimento()
	json.dump_file("aviso_gs_aprendizado.json", { versao = 1, monstros = conhecimento, nomes = nomes_monstros });
	precisa_salvar = false;
	salvo_em = agora();
end

--[[
	Agrupa as medicoes de uma animacao em "impactos": medicoes com tempos parecidos (ate
	0,12s de diferenca) sao o mesmo impacto. Para cada impacto devolve o tempo tipico
	(mediana), quantas vezes foi visto e o tipo de guarda mais restritivo visto nele.
]]
local RESTRICAO = { [0] = 0, [1] = 0, [3] = 1, [4] = 1, [2] = 2 }; -- 2 (impossivel) e o pior

local function agrupar(medicoes)
	local tempos = {};
	for _, m in ipairs(medicoes) do tempos[#tempos + 1] = m; end
	table.sort(tempos, function(a, b) return a[1] < b[1]; end);

	local grupos, atual = {}, nil;

	local function fechar()
		if atual == nil then return; end
		local n = #atual.lista;
		local meio = atual.lista[math.floor((n + 1) / 2)];
		atual.tempo = meio[1];
		atual.vezes = n;
		grupos[#grupos + 1] = atual;
	end

	for _, m in ipairs(tempos) do
		if atual ~= nil and m[1] - atual.lista[#atual.lista][1] <= AJUSTES.juntar_ate then
			atual.lista[#atual.lista + 1] = m;
		else
			fechar();
			atual = { lista = { m }, guarda = 0 };
		end
		local g = m[2] or 0;
		if (RESTRICAO[g] or 0) > (RESTRICAO[atual.guarda] or 0) then atual.guarda = g; end
	end
	fechar();

	return grupos;
end

local function grupos_de(id, animacao)
	local monstro = conhecimento[tostring(id)];
	local medicoes = monstro and monstro[animacao];
	if medicoes == nil then return nil; end

	local cache_monstro = grupos_cache[tostring(id)];
	if cache_monstro == nil then
		cache_monstro = {};
		grupos_cache[tostring(id)] = cache_monstro;
	end

	if cache_monstro[animacao] == nil then
		cache_monstro[animacao] = agrupar(medicoes);
	end

	return cache_monstro[animacao];
end

local function aprender(id, animacao, segundos, guarda, dist, marca, dist_ini, virado_ini)
	local chave_monstro = tostring(id);
	conhecimento[chave_monstro] = conhecimento[chave_monstro] or {};
	local lista = conhecimento[chave_monstro][animacao] or {};
	conhecimento[chave_monstro][animacao] = lista;

	--[[
		(1.06) DE ONDE O GOLPE VEIO: golpe que acertou / encostou em voce guarda tambem a distancia e para onde o
		monstro olhava (0 = para voce) no comeco da animacao - [4] = 0 (contato), [5] distancia, [6] graus.
	]]
	if type(dist_ini) == "number" and type(virado_ini) == "number" then
		lista[#lista + 1] = { arredondar(segundos, 3), guarda or 0, arredondar(dist or 0, 1), marca or 0,
			arredondar(dist_ini, 1), math.floor(virado_ini + 0.5) };
		estado.amostras_inicio = (estado.amostras_inicio or 0) + 1;
	else
		lista[#lista + 1] = { arredondar(segundos, 3), guarda or 0, arredondar(dist or 0, 1), marca };
	end
	while #lista > AJUSTES.maximo_amostras do table.remove(lista, 1); end

	if grupos_cache[chave_monstro] then grupos_cache[chave_monstro][animacao] = nil; end
	precisa_salvar = true;
end


-- =====================================================================================
-- 4. MONSTROS (ARKVELD)
-- Acha os monstros cobertos, acompanha a animacao de cada um e, a cada animacao nova,
-- atualiza a lista de impactos previstos daquele monstro.
-- =====================================================================================

local monstros = {}; -- chave: endereco do contexto

local function endereco_de(objeto)
	local ok, endereco = pcall(objeto.get_address, objeto);
	return (ok and endereco) or objeto;
end

--[[
	TODOS OS MONSTROS GRANDES (versao 0.23)
	Em vez de uma lista fixa (so o Arkveld), o mod acompanha todo monstro que o proprio jogo
	marca como monstro grande ("get_IsBoss"). Assim monstros de atualizacoes futuras tambem
	entram sozinhos. O nome vem do jogo, ja com a variacao (Tempered, Arch-tempered,
	Guardian...). O aprendizado continua separado por ID do monstro.

	IDs (lista do HunterPie): 0 Rathian, 1 Rathalos, 2 Guardian Rathalos, 3 Gravios,
	4 Yian Kut-Ku, 5 Gypceros, 6 Congalala, 7 Blangonga, 8 Lagiacrus, 9 Nerscylla,
	10 Gore Magala, 11 Seregios, 12 Gogmazios, 13 Mizutsune, 14 Guardian Fulgur Anjanath,
	15 Guardian Ebony Odogaron, 16 Doshaguma, 17 Guardian Doshaguma, 18 Balahara,
	19 Chatacabra, 20 Quematrice, 21 Lala Barina, 22 Rompopolo, 23 Rey Dau, 24 Uth Duna,
	25 Nu Udra, 26 Ajarakan, 27 Arkveld, 28 Guardian Arkveld, 29 Hirabami, 30 Jin Dahaad,
	31 Xu Wu, 32 Zoh Shia, 34 Omega Planetes. O 33 e o boneco da arena (fica de fora).
]]
local IDS_IGNORADOS = { [33] = true };
local nao_sao_grandes = {}; -- monstros ja conferidos que nao sao grandes (para nao conferir de novo)
local metodo_nome_do_monstro = sdk.find_type_definition("app.EnemyDef"):get_method("NameString");

local function nome_do_monstro(contexto, id)
	local ok, nome = pcall(function()
		return metodo_nome_do_monstro:call(nil, contexto:call("get_EmID"), contexto:call("get_RoleID"),
			contexto:call("get_LegendaryID"));
	end);
	if ok and type(nome) == "string" and nome ~= "" then return nome; end
	return "Monstro " .. tostring(id);
end

local function conhecer_monstro(contexto)
	-- (0.78) fim da quest / troca de cena: nao registra nem atualiza monstros
	if (estado.parar_monstros_ate or 0) > os.clock() then return; end
	local chave = endereco_de(contexto);
	local m = monstros[chave];

	if m == nil then
		-- a marcacao expira em 30s: o jogo reaproveita enderecos entre missoes
		local marcado_em = nao_sao_grandes[chave];
		if marcado_em ~= nil and os.clock() - marcado_em < 30 then return; end

		if contexto:call("get_IsBoss") ~= true then
			nao_sao_grandes[chave] = os.clock();
			return;
		end

		local dados = seguir(contexto, AJUSTES.dados_basicos);
		local id = dados and dados:read_dword(AJUSTES.id_nos_dados_basicos);
		if id == nil or IDS_IGNORADOS[id] then
			nao_sao_grandes[chave] = os.clock();
			return;
		end

		local inteligencia = seguir(contexto, AJUSTES.inteligencia);
		local objeto = inteligencia and inteligencia:get_field("OwnerObject");
		if objeto == nil then return; end

		local legendary = contexto:call("get_LegendaryID");

		-- (0.68) onde ler a vida (mesmo caminho do seu mod de barras de vida)
		local gerenciador_vida = nil;
		pcall(function()
			local navegador = contexto:call("get_Browser");
			local portador = navegador and navegador:get_field("_Context");
			local personagem = portador and portador:call("get_Chara");
			gerenciador_vida = personagem and personagem:call("get_HealthManager");
		end);

		m = {
			gerenciador_vida = gerenciador_vida,
			id = id,
			nome = nome_do_monstro(contexto, id),
			variacao = (legendary == 2 and "arquitemperado") or (legendary == 1 and "temperado") or "normal",
			objeto = objeto,
			animacao = nil, animacao_desde = 0, quadro = 0, fim = 0,
			historico = {},  -- ultimas animacoes: { chave, inicio }
			previstos = {},  -- impactos previstos: { tempo, guarda }
			distancia = nil,
			visto_em = 0
		};
		monstros[chave] = m;
		m.contexto = contexto; -- (0.82) para ler raiva / cansaco

		--[[
			(0.49) VARIANTES SEPARADAS: normal, Tempered e Arch-tempered tem golpes, sequencias e
			velocidades diferentes (ex.: o Arch-tempered Arkveld e mais rapido e faz ate 4 golpes
			seguidos). Cada variante tem o seu proprio aprendizado:
			  normal = "27" (o mesmo de antes: tudo que ja foi aprendido era da versao normal),
			  Tempered = "27:t", Arch-tempered = "27:at".
			(Os Guardian ja sao monstros separados no jogo, com outro numero.)
		]]
		local sufixo, prefixo = "", "";
		if legendary == 1 then sufixo, prefixo = ":t", "Tempered ";
		elseif legendary == 2 then sufixo, prefixo = ":at", "Arch-tempered "; end
		m.variante = tostring(id) .. sufixo;
		-- (0.51) o nome do jogo ja vem com "Tempered" / "Arch-tempered": nao repete
		if string.find(string.lower(tostring(m.nome)), "tempered", 1, true) then prefixo = ""; end
		m.nome_completo = prefixo .. tostring(m.nome);
		-- (1.36) o Savage Omega Planetes vem com o mesmo nome do normal e a marca 1 (nao existe Tempered Omega)
		if m.variante == "34:t" then m.nome_completo = "Savage Omega Planetes"; end

		-- (0.47) guarda o nome do monstro (para a lista de monstros com a porcentagem)
		if m.nome ~= nil and nomes_monstros[m.variante] ~= m.nome_completo then
			nomes_monstros[m.variante] = m.nome_completo;
			precisa_salvar = true;
		end
	end

	m.visto_em = agora();
end

sdk.hook(achar_metodo("app.cEnemyContext", "get_IsAngry"), function(argumentos)
	pcall(function() conhecer_monstro(sdk.to_managed_object(argumentos[2])); end);
	local guardado = thread.get_hook_storage();
	if guardado ~= nil then guardado.ctx_082 = argumentos[2]; end
end, function(retorno)
	-- (0.82) a resposta do jogo diz se o monstro esta com raiva
	pcall(function()
		local guardado = thread.get_hook_storage();
		local ptr = guardado and guardado.ctx_082;
		if ptr == nil then return; end
		guardado.ctx_082 = nil;
		local m = monstros[endereco_de(sdk.to_managed_object(ptr))];
		if m ~= nil then m.raiva = (sdk.to_int64(retorno) & 1) == 1; end
	end);
	return retorno;
end);

local function monstro_do_objeto(objeto)
	for _, m in pairs(monstros) do
		if m.objeto == objeto then return m; end
	end
	return nil;
end

local function monstro_mais_perto()
	local melhor = nil;
	for _, m in pairs(monstros) do
		if m.distancia ~= nil and (melhor == nil or m.distancia < melhor.distancia) then melhor = m; end
	end
	return melhor;
end

--[[
	Uma animacao nova comecou. Regras:
	  - impactos ja previstos continuam so se a nova animacao "confirma" (ela tambem tem um
	    impacto medido perto daquele momento). O tempo e corrigido pela medicao mais nova.
	    Isso derruba avisos de golpes que o monstro interrompeu (ex.: levou um derrube);
	  - impactos da nova animacao vistos pelo menos 2 vezes viram avisos novos.
]]
local function nova_animacao(m, animacao, momento)
	local grupos = grupos_de(m.variante, animacao);
	local novos = {};
	local usados = {};

	if grupos ~= nil then
		for _, p in ipairs(m.previstos) do
			if p.tempo > momento - 0.1 then
				local relativo = p.tempo - momento;
				for i, g in ipairs(grupos) do
					if not usados[i] and math.abs(g.tempo - relativo) <= AJUSTES.confirmar_ate then
						usados[i] = true;
						p.tempo = momento + g.tempo;
						-- (1.05) o golpe confirmado por esta animacao e o rugido dela? (para o "Tenho earplugs")
						if estado.rugido_anim ~= nil and not p.rugido then
							local ok_r, v_r = pcall(estado.rugido_anim, m.variante, animacao, g.tempo);
							if ok_r and v_r == true then p.rugido = true; end
						end
						if (RESTRICAO[g.guarda] or 0) > (RESTRICAO[p.guarda] or 0) then p.guarda = g.guarda; end
						novos[#novos + 1] = p;
						break;
					end
				end
			end
		end

		for i, g in ipairs(grupos) do
			if not usados[i] and g.vezes >= AJUSTES.minimo_amostras and g.tempo >= AJUSTES.minimo_antecedencia then
				-- "origem": a animacao que previu o golpe (identifica o golpe no aprendizado das defesas)
				-- maior distancia em que este golpe ja chegou em voce (para o multiplayer)
				local dist_max = 0;
				local ini_n, dist_ini_max, vir_min, vir_max = 0, 0, nil, nil; -- (1.06)
				for _, medicao in ipairs(g.lista) do
					if (medicao[3] or 0) > dist_max then dist_max = medicao[3]; end
					-- (1.06) de onde este golpe ja acertou voce (comeco da animacao)
					if type(medicao[5]) == "number" and type(medicao[6]) == "number" then
						ini_n = ini_n + 1;
						if medicao[5] > dist_ini_max then dist_ini_max = medicao[5]; end
						vir_min = math.min(vir_min or medicao[6], medicao[6]);
						vir_max = math.max(vir_max or medicao[6], medicao[6]);
					end
				end
				-- (1.29) a area de ataque desta animacao pode ir mais longe do que os golpes que ja acertaram voce
				if estado.alcance_anim ~= nil then
					local ok_a, alc_a = pcall(estado.alcance_anim, m.variante, animacao);
					if ok_a and type(alc_a) == "number" and alc_a > dist_max then dist_max = alc_a; end
				end
				local correcao = 0; -- (0.82) raiva / cansaco
				if estado.n82 ~= nil and estado.n82.correcao ~= nil then
					local ok_c, valor_c = pcall(estado.n82.correcao, m);
					if ok_c and type(valor_c) == "number" then correcao = valor_c; end
				end
				-- (1.05) e o rugido desta animacao? (para o "Tenho earplugs")
				local rugido_g = false;
				if estado.rugido_anim ~= nil then
					local ok_r, v_r = pcall(estado.rugido_anim, m.variante, animacao, g.tempo);
					rugido_g = ok_r and v_r == true;
				end
				novos[#novos + 1] = { tempo = momento + g.tempo + correcao, guarda = g.guarda, vezes = g.vezes, origem = animacao,
					dist_max = dist_max, correcao = correcao, criado_em = momento, rugido = rugido_g,
					ini_n = ini_n, dist_ini_max = dist_ini_max, vir_min = vir_min, vir_max = vir_max, -- (1.06)
					dist_ini_agora = m.distancia, vir_agora = m.virado };
			end
		end
	end

	m.previstos = novos;
end


-- =====================================================================================
-- 5. IMPACTOS E APRENDIZADO
-- Quando um golpe do monstro acerta VOCE (guardando ou nao), o mod anota quanto tempo
-- passou desde cada uma das ultimas animacoes do monstro. E assim que ele aprende.
-- =====================================================================================


-- defesas aprendidas por golpe ("id do monstro:animacao que previu" = nivel 1 a 4) e
-- golpes esperando a conferencia (o jogo confirmou a defesa?)
local defesas_aprendidas = {};
local verificacoes_defesa = {};

pcall(function()
	local salvo = json.load_file("aviso_gs_defesas.json");
	if type(salvo) == "table" and type(salvo.golpes) == "table" then
		for chave, nivel in pairs(salvo.golpes) do defesas_aprendidas[chave] = nivel; end
	end
end);

-- (0.54) o alvo e um Palico? (bots / cacadores de suporte sao cacadores, nao Palicos)
local tipo_palico = sdk.typeof("app.OtomoCharacter");

local function e_palico(objeto)
	if tipo_palico == nil or objeto == nil then return false; end
	local ok, componente = pcall(function() return objeto:call("getComponent(System.Type)", tipo_palico); end);
	return ok and componente ~= nil;
end

local function ao_impacto(argumentos)
	local monstro_char = sdk.to_managed_object(argumentos[2]);
	local acerto = sdk.to_managed_object(argumentos[3]);
	if monstro_char == nil or acerto == nil then return; end

	local cacador = meu_cacador();
	local alvo = acerto:call("get_DamageOwner");
	if cacador == nil or alvo == nil then return; end

	local m = monstro_do_objeto(monstro_char:call("get_GameObject"));
	if m == nil then return; end

	--[[
		(0.45) Antes so os golpes em VOCE ensinavam. Agora os golpes no Palico, em outros
		jogadores e em objetos tambem ensinam o TEMPO do golpe (ele nao depende de quem e
		acertado). So nao contam golpes em outro monstro (briga entre monstros). A conferencia
		das defesas, a guarda de golpes seguidos e as estatisticas continuam so com voce.
	]]
	local em_mim = (alvo == objeto_de_jogo(cacador));
	if not em_mim then
		if not op.aprender_com_outros then return; end
		--[[
			(0.52) So quando voce esta sem outros jogadores (voce + Palico). No SOS, o golpe
			num outro jogador chega ao seu jogo ATRASADO pela rede: o relatorio mostrou a Lala
			Barina com 91% de conhecimento (461 de 473 medicoes vindas de outros) e 0 de 4
			golpes em voce previstos. Golpes no Palico com voce sozinho continuam ensinando.
		]]
		if (estado.jogadores or 1) > 1 then return; end
		-- (0.54) e so com o PALICO: golpes em bots (cacadores de suporte), em objetos ou em
		-- qualquer outro alvo nao ensinam nada
		if not e_palico(alvo) then return; end
		if monstro_do_objeto(alvo) ~= nil then return; end
	end

	local momento = agora();
	-- um golpe que acerta varios alvos no mesmo instante ensina uma vez so
	local repetido = m.ultimo_aprendizado ~= nil and math.abs(momento - m.ultimo_aprendizado) < 0.05;

	if not em_mim then
		if op.aprender and not repetido then
			local guarda_o = 0;
			pcall(function()
				local golpe_o = acerto:call("get_AttackData");
				if golpe_o ~= nil then guarda_o = golpe_o:get_field("_GuardType") or 0; end
			end);
			local usadas = 0;
			for i = #m.historico, 1, -1 do
				local h = m.historico[i];
				local passou = momento - h.inicio;
				if passou > AJUSTES.idade_maxima_animacao or usadas >= AJUSTES.animacoes_por_impacto then break; end
				aprender(m.variante, h.chave, passou, guarda_o, 0); -- distancia 0: nao mexe no alcance ate voce
				usadas = usadas + 1;
			end
			m.ultimo_aprendizado = momento;
			estado.aprendidos_outros = (estado.aprendidos_outros or 0) + 1;
		end
		return;
	end

	estado.ultimo_impacto_em = momento; -- (0.32) usado para manter a guarda em golpes seguidos

	-- (0.45) previsao por monstro (para saber quanto o mod ja conhece de cada um)
	estado.por_monstro = estado.por_monstro or {};
	local stat = estado.por_monstro[m.variante] or { nome = m.nome_completo, vistos = 0, certos = 0 };
	estado.por_monstro[m.variante] = stat;
	stat.vistos = stat.vistos + 1;

	local guarda, forca = 0, nil;
	local golpe = acerto:call("get_AttackData");
	if golpe ~= nil then
		guarda = golpe:get_field("_GuardType") or 0;
		forca = golpe:get_field("_VersusGuardPower");
	end

	-- confere a previsao: qual impacto previsto estava mais perto do real?
	estado.impactos_vistos = estado.impactos_vistos + 1;
	local menor, casado = nil, nil;
	for _, p in ipairs(m.previstos) do
		local erro = momento - p.tempo;
		if menor == nil or math.abs(erro) < math.abs(menor) then menor, casado = erro, p; end
	end
	if menor ~= nil and math.abs(menor) <= 0.3 then
		if estado.n82 ~= nil and estado.n82.anotar_erro ~= nil then
			pcall(estado.n82.anotar_erro, m, menor + (casado.correcao or 0)); -- (0.82) erro sem a correcao
		end
		estado.ultimo_erro_ms = math.floor(menor * 1000 + 0.5);
		estado.avisos_certos = estado.avisos_certos + 1;
		stat.certos = stat.certos + 1;

		-- o mod defendeu este golpe? confere daqui a 0,3s se o jogo confirmou a defesa
		if casado.defesa ~= nil and not casado.conferido then
			casado.conferido = true;
			verificacoes_defesa[#verificacoes_defesa + 1] = {
				chave = casado.chave or ("grande:" .. m.variante .. ":" .. tostring(casado.origem)),
				perfil = casado.perfil, nivel = casado.nivel, defesa = casado.defesa, em = os.clock(),
				monstro = m.nome,
				sem_combo = casado.sem_combo, diag = casado.diag, geometria = casado.geometria, -- (1.39)
				troca_carga = casado.troca_carga, angulo = casado.angulo_troca -- (1.04) Tackle no lugar da esquiva, na carga
			};
		end
	else
		estado.ultimo_erro_ms = nil;
	end

	-- aprende: as ultimas animacoes do monstro antes deste impacto
	if op.aprender and not repetido then
		m.ultimo_aprendizado = momento;
		local usadas = 0;
		for i = #m.historico, 1, -1 do
			local h = m.historico[i];
			local passou = momento - h.inicio;
			if passou > AJUSTES.idade_maxima_animacao or usadas >= AJUSTES.animacoes_por_impacto then break; end
			aprender(m.variante, h.chave, passou, guarda, m.distancia, nil, h.dist, h.virado); -- (1.06)
			usadas = usadas + 1;
		end
	end
end

local tipo_monstro_char = sdk.find_type_definition("app.EnemyCharacter");
local funcao_impacto = achar_metodo("app.EnemyCharacter", "evHit_AttackPreProcess");
if funcao_impacto ~= nil then
	pcall(sdk.hook, funcao_impacto, function(argumentos)
		local ok, erro = pcall(ao_impacto, argumentos);
		if not ok then estado.mensagem = "erro impacto: " .. tostring(erro); end
	end, function(retorno)
		return retorno;
	end);
end

-- =====================================================================================
-- (0.78) NOVAS FONTES DE APRENDIZADO, FIM DA QUEST, INVENCIBILIDADE E PEDIDOS DE ACAO AO JOGO
--
-- Tudo aqui e lido no SEU jogo (nada vem pela internet, como os golpes em outros jogadores
-- no SOS, que chegavam atrasados e foram tirados na 0.52).
-- =====================================================================================

local n78 = {}; -- (0.78) o Lua tem limite de variaveis locais: estas funcoes ficam dentro desta tabela
n78.falhas_seguidas = {}; -- (1.39) [golpe] = falhas seguidas no nivel atual
pcall(function()
	local salvo = json.load_file("aviso_gs_defesas.json");
	if type(salvo) == "table" and type(salvo.falhas_seguidas) == "table" then
		for k_d, v_d in pairs(salvo.falhas_seguidas) do n78.falhas_seguidas[k_d] = v_d; end
	end
end);
(function()
estado.ganchos_078 = {};

local function ponteiro_para_objeto(ponteiro)
	local ok, objeto = pcall(function()
		local valor = sdk.to_valuetype(ponteiro, "System.UInt64");
		local endereco = valor and valor:get_field("m_value");
		if endereco == nil or endereco == 0 then return nil; end
		return sdk.to_managed_object(endereco);
	end);
	return ok and objeto or nil;
end

-- aprende um golpe que chegou em "momento" (pode ser no passado): todas as ultimas animacoes
-- do monstro que comecaram antes dele
local function aprender_golpe_em(m, momento, guarda, contador)
	local com_inicio = contador == "aprendidos_contato"; -- (1.06) so o golpe que encostou em voce ensina de onde veio
	local usadas = 0;
	for i = #m.historico, 1, -1 do
		local h = m.historico[i];
		local passou = momento - h.inicio;
		if passou >= 0 then
			if passou > AJUSTES.idade_maxima_animacao or usadas >= AJUSTES.animacoes_por_impacto then break; end
			aprender(m.variante, h.chave, passou, guarda or 0, m.distancia or 0, nil, com_inicio and h.dist or nil, com_inicio and h.virado or nil);
			usadas = usadas + 1;
		end
	end
	m.ultimo_aprendizado = momento;
	estado[contador] = (estado[contador] or 0) + 1;
end

--[[
	A. INVENCIBILIDADE (esquiva, FS...): o jogo avisa quando ela comeca e de que tipo e.
	Tipos: 0 esquiva rolando, 1 passo, 6 FS, 7 FS vermelho (os outros sao de outras armas).
	A duracao vem do proprio jogo (ja com a skill Evade Window).
]]
local NOMES_INVENCIBILIDADE = { [0] = "esquiva", [1] = "passo", [6] = "FS", [7] = "FS vermelho" };
local invencibilidade = { desde = nil, ate = nil, tipo = nil, stats = {} };

pcall(function()
	local tipo_cacador = sdk.find_type_definition("app.HunterCharacter");
	local metodo = tipo_cacador and tipo_cacador:get_method("beginDodgeNoHit");
	if metodo == nil then return; end
	sdk.hook(metodo, function(args)
		pcall(function()
			local cacador = meu_cacador();
			if cacador == nil or sdk.to_managed_object(args[2]) ~= cacador then return; end
			local tipo = sdk.to_int64(args[3]) & 0xFFFFFFFF;
			local duracao = nil;
			pcall(function() duracao = cacador:call("get_HunterSkill"):call("getDodgeNoHitTime", tipo); end);
			invencibilidade.desde = agora();
			invencibilidade.tipo = tipo;
			invencibilidade.ate = invencibilidade.desde + (tonumber(duracao) or 0.25);
			invencibilidade.duracao = tonumber(duracao);
			-- (1.30) menor e maior valor informado pelo jogo (para o relatorio)
			estado.inv_informada = estado.inv_informada or {};
			local inf = estado.inv_informada[tipo] or {};
			local d_inf = tonumber(duracao);
			if d_inf ~= nil then
				inf.min = math.min(inf.min or d_inf, d_inf);
				inf.max = math.max(inf.max or d_inf, d_inf);
			end
			estado.inv_informada[tipo] = inf;
		end);
	end, function(retorno) return retorno; end);
	estado.ganchos_078.invencibilidade = true;
end);

local function anotar_invencibilidade(momento)
	if invencibilidade.desde == nil or momento > (invencibilidade.ate or 0) + 0.05 or momento < invencibilidade.desde then return; end
	local nome = NOMES_INVENCIBILIDADE[invencibilidade.tipo] or ("tipo " .. tostring(invencibilidade.tipo));
	local s = invencibilidade.stats[nome] or { n = 0, soma = 0, janela = 0 };
	s.n = s.n + 1;
	s.soma = s.soma + (momento - invencibilidade.desde) * 1000;
	s.janela = math.floor((invencibilidade.duracao or 0) * 1000 + 0.5);
	invencibilidade.stats[nome] = s;
end

--[[
	B. CONTATO DO GOLPE. Antes de decidir se um golpe acertou, o jogo testa o CONTATO da area
	de ataque com o corpo (app.HitController.checkHitSuccess). O teste acontece tambem quando
	voce esta invencivel (esquiva, FS, ISS) - so que ai ele "falha". O acerto que passa ja ensina
	pelo caminho de sempre (ao_impacto); aqui entram so os que FALHARAM em voce: as defesas.
	Cuidados (so medicao precisa):
	  - 0,6s depois de um golpe ja aprendido do mesmo monstro, nada (a area continua encostando
	    nos quadros seguintes);
	  - se o monstro ja tem golpe previsto mas o contato veio longe (> 0,3s) de um golpe que o mod
	    conhece bem (5 vezes ou mais), o contato e descartado e so contado no relatorio.
]]
--[[
	(0.79) 1o teste: em ~30 esquivas so 3 contatos "falharam". O jogo testa o contato como acerto
	("passou") e so DEPOIS decide que voce esquivou - e nesse caso o aviso de acerto que o mod ja
	usava (ao_impacto) nem sempre vem. Agora o contato que passou fica guardado 0,15s: se nenhum
	outro caminho aprendeu aquele golpe, ele ensina.
]]
local contatos_pendentes = {};
local function anotar_contato(chave_contagem)
	estado.contatos_em_voce = estado.contatos_em_voce or {};
	estado.contatos_em_voce[chave_contagem] = (estado.contatos_em_voce[chave_contagem] or 0) + 1;
end

local function contato_falhou(info_ptr, acerto_ptr, passou)
	local cacador = meu_cacador();
	local meu_objeto = cacador and objeto_de_jogo(cacador);
	if meu_objeto == nil then return; end

	local atacante, alvo, guarda = nil, nil, 0;
	local acerto = acerto_ptr and ponteiro_para_objeto(acerto_ptr);
	if acerto ~= nil then
		pcall(function()
			atacante = acerto:call("getActualAttackOwner");
			alvo = acerto:call("getActualDamageOwner");
		end);
		local forca, tipo_dano = nil, nil;
		pcall(function()
			local dados = acerto:call("get_AttackData");
			if dados ~= nil then
				guarda = dados:get_field("_GuardType") or 0;
				forca = dados:get_field("_Attack");
				tipo_dano = n78.nome_tipo_dano and n78.nome_tipo_dano(dados:get_field("_DamageType")); -- (1.10)
			end
		end);
		-- (0.80) vento, dano continuo de area: sem dano, nao e golpe; (0.82) o rugido e
		if type(forca) == "number" and forca <= 0 and not (n78.e_rugido and n78.e_rugido(tipo_dano)) then return; end -- (1.10)
	end
	if alvo == nil and info_ptr ~= nil then
		pcall(function()
			local info = sdk.to_valuetype(sdk.to_int64(info_ptr) & 0x7FFFFFFFFFFFFFFF, "ace.UNIVERSAL_COLLISION_INFO");
			local a = info:get_field("CollidableA"):call("get_GameObject");
			local b = info:get_field("CollidableB"):call("get_GameObject");
			if b == meu_objeto then atacante, alvo = a, b; elseif a == meu_objeto then atacante, alvo = b, a; end
		end);
	end
	if alvo == nil or alvo ~= meu_objeto or atacante == nil then return; end
	if passou then estado.contato_em_mim_em = agora(); end -- (1.25) um golpe com dano encostou em voce (perda de vida = golpe)
	if not op.aprender or not op.aprender_por_contato then return; end

	local m = monstro_do_objeto(atacante);
	if m == nil or m.invalido then return; end

	local momento = agora();
	-- os quadros seguintes do mesmo contato nao contam
	if m.ultimo_contato ~= nil and momento - m.ultimo_contato < 0.6 and momento >= m.ultimo_contato then return; end
	m.ultimo_contato = momento;
	anotar_contato(passou and "passou" or "falhou");
	if invencibilidade.desde ~= nil and momento >= invencibilidade.desde and momento <= (invencibilidade.ate or 0) + 0.05 then
		anotar_contato("na invencibilidade");
		anotar_invencibilidade(momento);
	end
	if m.ultimo_aprendizado ~= nil and math.abs(momento - m.ultimo_aprendizado) < 0.6 then return; end
	if passou then
		contatos_pendentes[#contatos_pendentes + 1] = { m = m, em = momento, guarda = guarda };
		return;
	end

	local mais_perto, conhecido = nil, false;
	for _, p in ipairs(m.previstos or {}) do
		local erro = math.abs(momento - p.tempo);
		if mais_perto == nil or erro < mais_perto then mais_perto = erro; end
		if (p.vezes or 0) >= 5 then conhecido = true; end
	end
	if mais_perto ~= nil and mais_perto > 0.3 and conhecido then
		estado.contatos_descartados = (estado.contatos_descartados or 0) + 1;
		m.ultimo_aprendizado = momento; -- os quadros seguintes do mesmo contato tambem nao contam
		return;
	end

	aprender_golpe_em(m, momento, guarda, "aprendidos_contato");
end

pcall(function()
	local tipo_hit = sdk.find_type_definition("app.HitController");
	local metodo = tipo_hit and tipo_hit:get_method("checkHitSuccess(ace.UNIVERSAL_COLLISION_INFO, app.CollisionFilter.LAYER, app.HitInfo)");
	if metodo == nil then return; end
	sdk.hook(metodo, function(args)
		local guardado = thread.get_hook_storage();
		if guardado == nil then return; end
		if not op.aprender_por_contato then guardado.info_078 = nil; return; end
		guardado.info_078, guardado.acerto_078 = args[3], args[5];
	end, function(retorno)
		local guardado = thread.get_hook_storage();
		if guardado == nil or guardado.info_078 == nil then return retorno; end
		local info_ptr, acerto_ptr = guardado.info_078, guardado.acerto_078;
		guardado.info_078 = nil;
		local passou = false;
		pcall(function() passou = (sdk.to_int64(retorno) & 1) == 1; end);
		pcall(contato_falhou, info_ptr, acerto_ptr, passou); -- (0.79) passou tambem
		return retorno;
	end);
	estado.ganchos_078.contato = true;
end);

--[[
	C. AREA DE ATAQUE LIGANDO (app.ColliderSwitcher.activateAttack): o jogo liga a area de
	ataque do monstro, acertando alguem ou nao. "Ligar" nao e "encostar" (num golpe que anda, a
	area fica ligada um tempo), entao o mod CONFERE antes de usar: para cada animacao ele mede
	quanto tempo depois de a area ligar o golpe chega (pelos golpes ja aprendidos). Quando isso
	e sempre igual (4 medicoes ou mais, variando no maximo 0,08s), a animacao fica CONFIAVEL e:
	  - o relogio do golpe previsto e acertado na hora em que a area liga;
	  - se o golpe errar todo mundo, ele ensina mesmo assim (no tempo conferido).
	Guardado em aviso_gs_ativacoes.json.
]]
local ativacoes = {};
pcall(function()
	local salvo = json.load_file("aviso_gs_ativacoes.json");
	-- (1.00) primeira vez: as areas de ataque do mod antigo (aviso_lanca) sao o ponto de partida
	if type(salvo) ~= "table" then salvo = json.load_file("aviso_lanca_ativacoes.json"); end
	if type(salvo) == "table" then ativacoes = salvo; end
end);
local ativacoes_mudou, ativacoes_salvo_em = false, 0;
local fila_ativacoes, golpes_pendentes = {}, {};

pcall(function()
	local tipo_sw = sdk.find_type_definition("app.ColliderSwitcher");
	local metodo = tipo_sw and tipo_sw:get_method("activateAttack(System.Boolean, System.UInt32, System.UInt32, System.Nullable`1<System.Boolean>, app.Hit.HIT_ID_GROUP, System.Nullable`1<System.Single>, System.Nullable`1<System.Single>)");
	if metodo == nil then return; end
	sdk.hook(metodo, function(args)
		if not op.aprender_por_ativacao then return; end
		pcall(function()
			if (sdk.to_int64(args[3]) & 1) ~= 1 then return; end
			local sw = sdk.to_managed_object(args[2]);
			if sw == nil then return; end
			local dono = sw:get_field("_HitController"):call("get_Owner");
			local m = monstro_do_objeto(dono);
			if m == nil or m.invalido then return; end
			local momento = agora();
			if m.ultima_ativacao ~= nil and momento - m.ultima_ativacao < 0.1 then return; end
			m.ultima_ativacao = momento;
			fila_ativacoes[#fila_ativacoes + 1] = {
				m = m, em = momento, rsc = sw:get_field("_RequestSetCollider"),
				res = sdk.to_int64(args[4]) & 0xFFFFFFFF, req = sdk.to_int64(args[5]) & 0xFFFFFFFF
			};
		end);
	end, function(retorno) return retorno; end);
	estado.ganchos_078.ativacao = true;
end);

--[[
	(0.82) TIPO DO GOLPE: nome do tipo de dano (enum do jogo). Golpes sem dano (forca 0) sao
	ignorados, MENOS o rugido (nomes com ROAR / HOWL / VOICE / SHOUT): ele atordoa, entao e golpe.
	Os tipos sem dano vistos aparecem no relatorio (para conferir os nomes).
]]
local nomes_tipo_dano = nil;
local function nome_tipo_dano(valor)
	if valor == nil then return nil; end
	if nomes_tipo_dano == nil then
		nomes_tipo_dano = {};
		pcall(function()
			for _, campo in ipairs(sdk.find_type_definition("app.HitDef.DAMAGE_TYPE"):get_fields()) do
				if campo:is_static() then
					local v = campo:get_data(nil);
					if type(v) == "number" then nomes_tipo_dano[v] = campo:get_name(); end
				end
			end
		end);
	end
	return nomes_tipo_dano[tonumber(valor) or -999] or ("tipo " .. tostring(valor));
end
local function e_rugido(nome)
	if type(nome) ~= "string" then return false; end
	local n = string.upper(nome);
	-- (0.83) no relatorio o rugido veio como "EAR" (protecao de ouvido) e o vento como "WIND"
	if n == "EAR" or n == "WIND" or string.sub(n, 1, 4) == "EAR_" or string.sub(n, 1, 5) == "WIND_" then return true; end
	return string.find(n, "ROAR", 1, true) ~= nil or string.find(n, "HOWL", 1, true) ~= nil
		or string.find(n, "VOICE", 1, true) ~= nil or string.find(n, "SHOUT", 1, true) ~= nil;
end
-- (1.05) rugido de OUVIDO (EAR / ROAR...): e o que os earplugs seguram (o vento - WIND - nao)
local function e_rugido_ouvido(nome)
	if type(nome) ~= "string" then return false; end
	local n = string.upper(nome);
	return n == "EAR" or string.sub(n, 1, 4) == "EAR_" or string.find(n, "ROAR", 1, true) ~= nil
		or string.find(n, "HOWL", 1, true) ~= nil or string.find(n, "VOICE", 1, true) ~= nil
		or string.find(n, "SHOUT", 1, true) ~= nil;
end
local function anotar_sem_dano(nome)
	estado.tipos_sem_dano = estado.tipos_sem_dano or {};
	estado.tipos_sem_dano[tostring(nome)] = (estado.tipos_sem_dano[tostring(nome)] or 0) + 1;
end

local function dados_do_collider(col)
	local ataque, guarda, tipo = nil, 0, nil;
	pcall(function()
		local dados = col and col:call("get_UserData");
		dados = dados and dados:call("get_ParentUserData");
		if dados ~= nil and dados:get_type_definition():is_a("app.col_user_data.AttackParamEm") then
			ataque = dados:get_field("_Attack");
			guarda = dados:call("get_GuardType") or 0;
			tipo = nome_tipo_dano(dados:call("get_DamageType"));
		end
	end);
	return ataque, guarda, tipo;
end

-- dados do golpe (forca, tipo de guarda e tipo de dano) da primeira area ligada
local function dados_da_area(a)
	if a.dados ~= nil then return a.dados[1], a.dados[2], a.dados[3]; end
	local col = nil;
	pcall(function() col = a.rsc:call("getCollidable", a.res, a.req, 0); end);
	return dados_do_collider(col);
end

--[[
	(0.82) PROJETEIS: bola de fogo, raio, cuspe... nascem como um objeto separado. Quando a area
	deles e criada (app.mcShellColHit.setupCollision), o mod acha o monstro dono (subindo ate a
	raiz do objeto) e trata como uma area de ataque ligando.
]]
local tipo_shell = sdk.typeof("ace.ShellBase");
local function projetil_criado(ponteiro)
	local sch = sdk.to_managed_object(ponteiro);
	if sch == nil then return; end
	local dono = nil;
	pcall(function()
		local base = sch:call("get_Owner"):call("getComponent(System.Type)", tipo_shell);
		dono = base and base:call("get_ShellOwner");
	end);
	if dono == nil then return; end
	local m = monstro_do_objeto(dono);
	if m == nil then
		pcall(function()
			local tr = dono:call("get_Transform");
			for _ = 1, 16 do
				local pai = tr:call("get_Parent");
				if pai == nil then break; end
				tr = pai;
			end
			m = monstro_do_objeto(tr:call("get_GameObject"));
		end);
	end
	if m == nil or m.invalido then return; end
	local col = sch:get_field("_FirstCollider");
	local ataque, guarda, tipo = dados_do_collider(col);
	estado.projeteis_vistos = (estado.projeteis_vistos or 0) + 1;
	local cols = { col };
	pcall(function()
		local subs = sch:get_field("_SubColliders");
		for i = 0, math.min(subs:call("get_Count"), 8) - 1 do cols[#cols + 1] = subs:call("get_Item", i); end
	end);
	fila_ativacoes[#fila_ativacoes + 1] = { m = m, em = agora(), dados = { ataque, guarda, tipo }, cols = cols, projetil = true };
end
pcall(function()
	local metodo = achar_metodo("app.mcShellColHit", "setupCollision()");
	if metodo == nil then return; end
	sdk.hook(metodo, function(args)
		local guardado = thread.get_hook_storage();
		if guardado ~= nil then guardado.shell_082 = args[2]; end
	end, function(retorno)
		local guardado = thread.get_hook_storage();
		local ptr = guardado and guardado.shell_082;
		if guardado ~= nil then guardado.shell_082 = nil; end
		if ptr ~= nil and op.aprender_por_ativacao then pcall(projetil_criado, ptr); end
		return retorno;
	end);
	estado.ganchos_078.projetil = true;
end);

--[[
	(0.79) 1o teste: 34 animacoes com area vista e so 1 confiavel. Nas animacoes com varios golpes
	uma medicao cai no golpe vizinho (ex.: 2:23 do Chatacabra: 0,03 0,03 0,03 0,115 0,025...). Agora
	vale a MAIORIA: 5 medicoes ou mais e pelo menos 2 de cada 3 a no maximo 0,04s da mediana; o
	tempo usado e a media dessas.
]]
local function area_confiavel(reg)
	local d = reg and reg.d;
	if d == nil or #d < 5 then return nil; end
	local copia = {};
	for _, v in ipairs(d) do copia[#copia + 1] = v; end
	table.sort(copia);
	local mediana = copia[math.floor((#copia + 1) / 2)];
	local perto, soma = 0, 0;
	for _, v in ipairs(d) do
		if math.abs(v - mediana) <= 0.04 then perto, soma = perto + 1, soma + v; end
	end
	if perto * 3 < #d * 2 then return nil; end
	return soma / perto;
end

local function processar_ativacoes()
	local momento = agora();

	-- golpes que ligaram a area numa animacao confiavel: se ninguem aprendeu, ensina agora
	local restantes = {};
	for _, g in ipairs(golpes_pendentes) do
		if momento < g.impacto + 0.6 then
			restantes[#restantes + 1] = g;
		elseif op.aprender and not g.m.invalido and not (g.m.ultimo_aprendizado ~= nil
			and math.abs(g.m.ultimo_aprendizado - g.impacto) < 0.35) then
			aprender_golpe_em(g.m, g.impacto, g.guarda, "aprendidos_ativacao");
		end
	end
	golpes_pendentes = restantes;

	-- (0.79) contatos que passaram: ensinam se nenhum outro caminho aprendeu o golpe
	local contatos_restantes = {};
	for _, c in ipairs(contatos_pendentes) do
		if momento < c.em + 0.15 then
			contatos_restantes[#contatos_restantes + 1] = c;
		elseif op.aprender and not c.m.invalido and not (c.m.ultimo_aprendizado ~= nil
			and math.abs(c.m.ultimo_aprendizado - c.em) < 0.35) then
			local mais_perto, conhecido = nil, false;
			for _, p in ipairs(c.m.previstos or {}) do
				local erro = math.abs(c.em - p.tempo);
				if mais_perto == nil or erro < mais_perto then mais_perto = erro; end
				if (p.vezes or 0) >= 5 then conhecido = true; end
			end
			if mais_perto ~= nil and mais_perto > 0.3 and conhecido then
				estado.contatos_descartados = (estado.contatos_descartados or 0) + 1;
			else
				aprender_golpe_em(c.m, c.em, c.guarda, "aprendidos_contato");
			end
		end
	end
	contatos_pendentes = contatos_restantes;

	local fila = fila_ativacoes;
	fila_ativacoes = {};
	for _, a in ipairs(fila) do
		local m = a.m;
		local ataque, guarda, tipo_dano = dados_da_area(a);
		local rugido = e_rugido(tipo_dano);
		-- (1.05) rugido de ouvido SEM dano (o que os earplugs seguram; rugido com dano continua sendo defendido)
		local ouvido = e_rugido_ouvido(tipo_dano) and ataque ~= nil and ataque <= 0;
		-- (1.05) o golpe previsto deste monstro bem nesta hora e o rugido (para o "Tenho earplugs")
		if ouvido and not m.invalido then
			for _, p in ipairs(m.previstos or {}) do
				if math.abs(p.tempo - a.em) <= 0.15 then p.rugido = true; end
			end
		end
		if ataque ~= nil and ataque <= 0 then anotar_sem_dano(tipo_dano); end
		if rugido then estado.rugidos_vistos = (estado.rugidos_vistos or 0) + 1; end
		-- (0.82) acompanha a forma da area (alcance / geometria)
		if not m.invalido and (ataque == nil or ataque > 0 or rugido) and estado.n82 ~= nil then
			pcall(estado.n82.rastrear, a, guarda, ouvido);
		end
		if not m.invalido and (ataque == nil or ataque > 0 or rugido) then
			estado.ativacoes_vistas = (estado.ativacoes_vistas or 0) + 1;
			ativacoes[m.variante] = ativacoes[m.variante] or {};
			local agendado = false;
			local usadas = 0;
			for i = #m.historico, 1, -1 do
				local h = m.historico[i];
				local ofs = a.em - h.inicio;
				if ofs >= 0 then
					if ofs > AJUSTES.idade_maxima_animacao or usadas >= AJUSTES.animacoes_por_impacto then break; end
					usadas = usadas + 1;
					local reg = ativacoes[m.variante][h.chave] or { n = 0, d = {} };
					ativacoes[m.variante][h.chave] = reg;
					reg.n = reg.n + 1;
					-- (1.05) rugido de ouvido: anota quando ele sai na animacao dele (a de agora, a 1a da lista) -
					-- nas anteriores nao, para nao marcar golpe de verdade de outra animacao no mesmo tempo
					if ouvido and usadas == 1 then
						reg.rug = reg.rug or {};
						reg.rug[#reg.rug + 1] = arredondar(ofs, 2);
						while #reg.rug > 6 do table.remove(reg.rug, 1); end
					end
					-- confere com os golpes ja aprendidos desta animacao
					local melhor = nil;
					for _, g in ipairs(grupos_de(m.variante, h.chave) or {}) do
						local dif = g.tempo - ofs;
						if g.vezes >= 3 and dif >= -0.05 and dif <= 0.6 and (melhor == nil or math.abs(dif) < math.abs(melhor)) then
							melhor = dif;
						end
					end
					if melhor ~= nil then
						reg.d[#reg.d + 1] = arredondar(melhor, 3);
						while #reg.d > 20 do table.remove(reg.d, 1); end
					end
					ativacoes_mudou = true;

					local d = area_confiavel(reg);
					local perto_de_golpe = false;
					if d ~= nil then
						for _, g in ipairs(grupos_de(m.variante, h.chave) or {}) do
							if g.vezes >= 3 and math.abs(g.tempo - (ofs + d)) <= 0.15 then perto_de_golpe = true; end
						end
					end
					if d ~= nil and not agendado and perto_de_golpe then
						agendado = true;
						local impacto = a.em + d;
						-- acerta o relogio do golpe previsto
						for _, p in ipairs(m.previstos or {}) do
							if math.abs(p.tempo - impacto) <= 0.2 then
								p.tempo = impacto;
								if (RESTRICAO[guarda] or 0) > (RESTRICAO[p.guarda] or 0) then p.guarda = guarda; end
								estado.relogios_acertados = (estado.relogios_acertados or 0) + 1;
								break;
							end
						end
						golpes_pendentes[#golpes_pendentes + 1] = { m = m, impacto = impacto, guarda = guarda };
					end
				end
			end
		end
	end

	if ativacoes_mudou and os.clock() - ativacoes_salvo_em > (next(monstros) ~= nil and 60 or 20) then -- (1.07) 60s na luta
		ativacoes_mudou, ativacoes_salvo_em = false, os.clock();
		pcall(json.dump_file, "aviso_gs_ativacoes.json", ativacoes);
	end
end

-- resumo das areas de ataque (relatorio)
local function resumo_ativacoes(variante)
	local vistas, confiaveis, so_area = 0, 0, 0;
	for chave_v, por_anim in pairs(ativacoes) do
		if variante == nil or chave_v == variante then
			for anim, reg in pairs(por_anim) do
				if reg.n >= 3 then
					vistas = vistas + 1;
					if area_confiavel(reg) ~= nil then confiaveis = confiaveis + 1; end
					if grupos_de(chave_v, anim) == nil then so_area = so_area + 1; end
				end
			end
		end
	end
	return vistas, confiaveis, so_area;
end

--[[
	D. FIM DA QUEST E TROCA DE CENA. O jogo avisa quando a quest acaba (qualquer resultado) e
	quando a cena vai trocar. Nesses momentos o mod solta TODOS os monstros na hora (nao chama
	mais nada neles) e nao registra monstros por alguns segundos - era chamando funcoes em
	monstros sendo destruidos que o jogo travava no fim da luta.
]]
local function soltar_monstros(segundos, motivo)
	estado.parar_monstros_ate = math.max(estado.parar_monstros_ate or 0, os.clock() + segundos);
	for _, m in pairs(monstros) do
		m.invalido = true;
		m.previstos = {};
	end
	golpes_pendentes, fila_ativacoes = {}, {};
	if motivo ~= nil then
		estado.solturas = estado.solturas or {};
		estado.solturas[motivo] = (estado.solturas[motivo] or 0) + 1;
	end
end

for _, gancho in ipairs({ { "app.cQuestPlaying", "exit()" }, { "app.cQuestReward", "enter()" } }) do
	pcall(function()
		local tipo = sdk.find_type_definition(gancho[1]);
		local metodo = tipo and (tipo:get_method(gancho[2]) or tipo:get_method((string.gsub(gancho[2], "%(%)", ""))));
		if metodo == nil then return; end
		sdk.hook(metodo, function(args)
			pcall(soltar_monstros, 15, "fim da quest");
		end, function(retorno) return retorno; end);
		estado.ganchos_078.fim_quest = true;
	end);
end

local function vigiar_troca_de_cena()
	local ok, proximo = pcall(function()
		local fluxo = sdk.get_managed_singleton("app.GameFlowManager");
		return fluxo and fluxo:call("get_NextGameStateType");
	end);
	if ok and proximo ~= nil then
		-- seguranca: se o jogo disser "trocando de cena" por mais de 20s seguidos, a leitura nao serve
		if not estado.trocando_cena then estado.troca_desde = os.clock(); end
		if os.clock() - (estado.troca_desde or os.clock()) > 20 then
			estado.troca_leitura_ruim = true;
			return;
		end
		if not estado.trocando_cena then soltar_monstros(3, "troca de cena"); end
		estado.trocando_cena = true;
		estado.parar_monstros_ate = math.max(estado.parar_monstros_ate or 0, os.clock() + 3);
	else
		estado.trocando_cena = false;
	end
end

--[[
	(0.89) PEDIDO DIRETO DE ACAO: pede ao jogo a acao do jogador (o mesmo pedido que o botao gera).
	Great Sword: Tackle = (2, 15); esquiva = aprendida das suas esquivas (padrao 1, 19).
	Nao anula golpe, nao da invencibilidade, nao muda nenhum valor do jogo.
]]
local tipo_acao_id = sdk.find_type_definition("ace.ACTION_ID");
n78.acao_direta = function(categoria, indice, nome)
	local cacador = meu_cacador();
	if cacador == nil or tipo_acao_id == nil then return false; end
	local ok = pcall(function()
		local id = ValueType.new(tipo_acao_id);
		id._Category = categoria;
		id._Index = indice;
		local feito = pcall(function()
			cacador:call("changeActionRequest(app.AppActionDef.LAYER, ace.ACTION_ID, System.Boolean)", 0, id, false);
		end);
		if not feito then cacador:call("changeActionRequest", 0, id, false); end
	end);
	if ok then
		estado.acoes_diretas = estado.acoes_diretas or {};
		estado.acoes_diretas[nome or "?"] = (estado.acoes_diretas[nome or "?"] or 0) + 1;
	end
	return ok;
end;
-- (0.89) FORCAR: numero da acao (aprendido das suas acoes; FS da LS e esquiva padrao conhecidos)
local function tipo_arma()
	local t = nil;
	pcall(function() t = meu_cacador():call("get_WeaponType"); end);
	return tonumber(t);
end
n78.tipo_arma = tipo_arma;
n78.acao_de = function(tipo)
	local wt = tipo_arma();
	if wt == nil then return nil; end
	local por = (op.acoes_aprendidas or {})[tostring(wt)] or {};
	-- (1.42) Tackle da Great Sword (cTackle, visto nas suas lutas)
	if tipo == "tackle" then
		if wt == 0 and not por.tackle_padrao_ruim then return 2, 15, true; end
		return nil;
	end
	local a = por[tipo];
	if a ~= nil and a.cat ~= nil and not a.ruim then return a.cat, a.idx, false; end
	if tipo == "esquiva" and not por.esquiva_padrao_ruim then return 1, 19, true; end
	-- (1.05) esquiva com a arma guardada (cDodge 0,23) e guardar a arma (cWpMoveOff 1,11), vistos nas suas lutas
	if tipo == "esquiva_guardada" and not por.esquiva_guardada_padrao_ruim then return 0, 23, true; end
	if tipo == "guardar" then return 1, 11, true; end
	return nil;
end;
-- (1.06) stamina do cacador (nil se nao der para ler)
n78.stamina = function()
	local valor = nil;
	pcall(function() valor = meu_cacador():call("get_HunterStamina"):call("get_Stamina"); end);
	return tonumber(valor);
end;
n78.forcar = function(tipo, nome)
	local cat, idx, padrao = n78.acao_de(tipo);
	if cat == nil then return false; end
	local ok = n78.acao_direta(cat, idx, nome or tipo);
	if ok then
		local st = n78.stamina();
		estado.forcado_pendente = { tipo = tipo, em = os.clock(), em_agora = agora(), wt = tipo_arma(), padrao = padrao,
			sem_stamina = st ~= nil and st <= 1 }; -- (1.06)
	end
	return ok;
end;
-- (1.35 / 1.38) pede a acao ao jogo e repete a cada 0,12s enquanto ela nao estiver na tela, ate a hora do golpe
n78.forcar_uma_vez = function(p, tipo, nome)
	p.estado_pg = p.estado_pg or {};
	local e = p.estado_pg;
	local chave_t = "forcou_" .. tipo;
	local momento_f = agora();
	if e[chave_t] ~= nil then
		if momento_f - e[chave_t] < 0.12 then return false; end
		if momento_f > (p.tempo or momento_f) + 0.03 then return false; end
	end
	e[chave_t] = momento_f;
	local atual = estado.acao_nome_ultimo or "";
	if tipo == "tackle" and string.find(atual, "Tackle", 1, true) ~= nil then return false; end -- ja no Tackle
	e["vezes_" .. tipo] = (e["vezes_" .. tipo] or 0) + 1;
	if e["vezes_" .. tipo] >= 2 then estado.forcados_de_novo = (estado.forcados_de_novo or 0) + 1; end
	return n78.forcar(tipo, nome);
end;
n78.processar_ativacoes = processar_ativacoes;
n78.nome_tipo_dano = nome_tipo_dano;
n78.e_rugido = e_rugido; -- (1.10) usada no contato (definida depois dele)
n78.vigiar_troca_de_cena = vigiar_troca_de_cena;
n78.resumo_ativacoes = resumo_ativacoes;
n78.ativacoes_tab = function() return ativacoes; end; -- (1.29) alcance das animacoes
n78.marcar_ativacoes = function() ativacoes_mudou = true; end;
n78.invencibilidade = invencibilidade;
end)();

-- =====================================================================================
-- (0.82) GEOMETRIA, RAIVA / CANSACO, RESULTADO DA GUARDA, ACAO DO CACADOR
-- (tudo so leitura; o unico efeito no jogo continua sendo os seus botoes)
-- =====================================================================================
(function()
local n82 = {};
estado.n82 = n82;

-- ---------- 2 / 3. ALCANCE E GEOMETRIA
local nomes_forma = nil;
local function nome_forma(valor)
	if nomes_forma == nil then
		nomes_forma = {};
		pcall(function()
			for _, campo in ipairs(sdk.find_type_definition("via.physics.ShapeType"):get_fields()) do
				if campo:is_static() then
					local v = campo:get_data(nil);
					if type(v) == "number" then nomes_forma[v] = campo:get_name(); end
				end
			end
		end);
	end
	return nomes_forma[tonumber(valor) or -1];
end

-- forma da area em coordenadas do mundo: segmento a-b com raio r (esfera: a = b)
local function forma_de(col)
	local forma = col:call("get_TransformedShape");
	if forma == nil then return nil; end
	local nome = nome_forma(forma:call("get_ShapeType")) or "";
	local function f(off) return forma:read_float(off); end
	if nome == "Sphere" or nome == "ContinuousSphere" then
		local c = { f(0x60), f(0x64), f(0x68) };
		return { a = c, b = c, r = f(0x6C) };
	elseif nome == "Capsule" or nome == "Cylinder" or nome == "ContinuousCapsule" then
		return { a = { f(0x60), f(0x64), f(0x68) }, b = { f(0x70), f(0x74), f(0x78) }, r = f(0x80) };
	elseif nome == "Box" or nome == "Triangle" then
		local c = { f(0x90), f(0x94), f(0x98) };
		local ex, ey, ez = f(0xA0), f(0xA4), f(0xA8);
		return { a = c, b = c, r = math.sqrt(ex * ex + ey * ey + ez * ez) };
	end
	return nil;
end

-- menor distancia entre dois segmentos (descontando os raios)
local function distancia_segmentos(s1, s2)
	local d1, d2, r = {}, {}, {};
	local a, e, b, c, ff = 0, 0, 0, 0, 0;
	for i = 1, 3 do
		d1[i] = s1.b[i] - s1.a[i]; d2[i] = s2.b[i] - s2.a[i]; r[i] = s1.a[i] - s2.a[i];
		a = a + d1[i] * d1[i]; e = e + d2[i] * d2[i]; b = b + d1[i] * d2[i];
		c = c + d1[i] * r[i]; ff = ff + d2[i] * r[i];
	end
	local function lim(x) return math.max(0, math.min(1, x)); end
	local s, t = 0, 0;
	if a <= 1e-9 and e <= 1e-9 then
		s, t = 0, 0;
	elseif a <= 1e-9 then
		t = lim(ff / e);
	elseif e <= 1e-9 then
		s = lim(-c / a);
	else
		local den = a * e - b * b;
		if den > 1e-9 then s = lim((b * ff - c * e) / den); end
		t = (b * s + ff) / e;
		if t < 0 then t = 0; s = lim(-c / a); elseif t > 1 then t = 1; s = lim((b - c) / a); end
	end
	local soma = 0;
	for i = 1, 3 do
		local dd = (s1.a[i] + s * d1[i]) - (s2.a[i] + t * d2[i]);
		soma = soma + dd * dd;
	end
	return math.sqrt(soma) - (s1.r or 0) - (s2.r or 0);
end

-- corpo do cacador: segmento dos pes ate a cabeca
local function corpo_do_cacador()
	local cacador = meu_cacador();
	local objeto = cacador and objeto_de_jogo(cacador);
	if objeto == nil then return nil; end
	local ok, p = pcall(function() return objeto:call("get_Transform"):call("get_Position"); end);
	if not ok or p == nil then return nil; end
	return { a = { p.x, p.y + 0.3, p.z }, b = { p.x, p.y + 1.5, p.z }, r = 0.45 };
end

local rastreadas = {};
function n82.rastrear(a, guarda, ouvido)
	local cols = a.cols;
	if cols == nil then
		cols = {};
		pcall(function()
			local n = a.rsc:call("getNumCollidables", a.res, a.req);
			for i = 0, math.min(n, 8) - 1 do cols[#cols + 1] = a.rsc:call("getCollidable", a.res, a.req, i); end
		end);
	end
	-- (1.20) as partes de uma mesma area ensinam uma vez so (projetil fica de fora)
	local grupo = (not a.projetil) and { restantes = 0, alcance = 0, guarda = guarda or 0 } or nil;
	for _, col in ipairs(cols) do
		if col ~= nil and #rastreadas < 48 then
			rastreadas[#rastreadas + 1] = { m = a.m, col = col, em = a.em, guarda = guarda or 0, projetil = a.projetil, grupo = grupo, rugido = ouvido == true }; -- (1.05)
			if grupo ~= nil then grupo.restantes = grupo.restantes + 1; end
		end
	end
end

-- (1.20) APRENDER PELA AREA SOZINHA: a animacao que estava na tela quando a area ligou ganha um golpe
-- em (area + 0,10s) com o alcance da area - so se nenhum golpe de CONTATO ja explica essa area
function n82.aprender_area(m, em, grupo)
	if not op.aprender or not op.aprender_por_ativacao or m == nil or m.invalido then return; end
	if (grupo.alcance or 0) <= 0 then return; end
	local h = nil;
	for i = #m.historico, 1, -1 do
		if m.historico[i].inicio <= em then h = m.historico[i]; break; end
	end
	if h == nil then return; end
	local ofs = em - h.inicio;
	if ofs < 0 or ofs > AJUSTES.idade_maxima_animacao then return; end
	-- (1.29) o alcance da animacao vale tambem para os golpes ja aprendidos por contato
	pcall(function()
		local tab = n78.ativacoes_tab();
		tab[m.variante] = tab[m.variante] or {};
		local reg = tab[m.variante][h.chave] or { n = 0, d = {} };
		tab[m.variante][h.chave] = reg;
		local alc = arredondar(grupo.alcance, 1);
		if alc > (reg.alc or 0) then reg.alc = alc; n78.marcar_ativacoes(); end
	end);
	local tempo = ofs + 0.10;
	for _, g in ipairs(grupos_de(m.variante, h.chave) or {}) do
		local de_contato = false;
		for _, md in ipairs(g.lista) do
			if md[4] == nil or md[4] == 0 then de_contato = true; break; end -- (1.06) 0 = contato com o comeco da animacao
		end
		if de_contato and math.abs(g.tempo - tempo) <= 0.25 then return; end
	end
	aprender(m.variante, h.chave, tempo, grupo.guarda, grupo.alcance, 1);
	estado.aprendidos_area_sozinha = (estado.aprendidos_area_sozinha or 0) + 1;
end

-- (1.29) maior alcance medido pela area de ataque nesta animacao (0 = nunca vista)
estado.alcance_anim = function(variante, chave)
	local tab = n78.ativacoes_tab();
	local por_v = tab[tostring(variante)];
	local reg = por_v and por_v[chave];
	return (reg and tonumber(reg.alc)) or 0;
end

-- (1.05) a animacao tem um rugido de ouvido perto deste tempo? (anotado pela area de ataque do rugido)
estado.rugido_anim = function(variante, chave, tempo)
	local tab = n78.ativacoes_tab();
	local por_v = tab[tostring(variante)];
	local reg = por_v and por_v[chave];
	for _, ofs in ipairs((reg and reg.rug) or {}) do
		if math.abs(ofs - tempo) <= 0.2 then return true; end
	end
	return false;
end
-- (1.05) quantas animacoes com rugido o mod ja conhece (relatorio)
n78.contar_rugidos = function()
	local total = 0;
	for _, por_v in pairs(n78.ativacoes_tab()) do
		for _, reg in pairs(por_v) do
			if type(reg) == "table" and type(reg.rug) == "table" and #reg.rug > 0 then total = total + 1; end
		end
	end
	return total;
end;

-- (1.20) de onde veio um dano (para o relatorio): monstro mais perto, animacao, previsao e invencibilidade
n78.info_dano = function()
	local partes = {};
	local momento = agora();
	local m = monstro_mais_perto();
	if m ~= nil then
		local h = m.historico[#m.historico];
		local perto = nil;
		for _, p in ipairs(m.previstos or {}) do
			local e = momento - p.tempo;
			if perto == nil or math.abs(e) < math.abs(perto) then perto = e; end
		end
		partes[#partes + 1] = string.format("golpe: %s anim %s (%.2fs) a %.1f m - previsto: %s", tostring(m.variante),
			h and tostring(h.chave) or "-", h and (momento - h.inicio) or 0, m.distancia or -1,
			perto ~= nil and string.format("%+d ms", math.floor(perto * 1000 + 0.5)) or "nao");
	end
	local inv = n78.invencibilidade or {};
	if inv.desde ~= nil and momento - inv.desde < 1.5 then
		partes[#partes + 1] = string.format("invencibilidade comecou ha %d ms (dura %d ms)",
			math.floor((momento - inv.desde) * 1000 + 0.5), math.floor((inv.duracao or 0) * 1000 + 0.5));
	end
	return table.concat(partes, " - ");
end;

local function processar_geometria(momento)
	if #rastreadas == 0 then return; end
	local corpo = corpo_do_cacador();
	local restantes = {};
	for _, r in ipairs(rastreadas) do
		local manter = not r.m.invalido and momento - r.em < 4;
		if manter and corpo ~= nil then
			local ligada = false;
			pcall(function() ligada = r.col:call("get_Enabled") == true; end);
			if ligada then
				r.vista = true;
				local ok, forma = pcall(forma_de, r.col);
				if ok and forma ~= nil then
					-- (1.20) alcance: ponto mais longe da area ate o monstro (+ raio da area e do corpo)
					local pm = r.m.pos;
					if r.grupo ~= nil and pm ~= nil then
						for _, ponto in ipairs({ forma.a, forma.b }) do
							local dx, dy, dz = ponto[1] - pm[1], ponto[2] - pm[2], ponto[3] - pm[3];
							local alc = math.sqrt(dx * dx + dy * dy + dz * dz) + (forma.r or 0) + 0.45;
							if alc > r.grupo.alcance then r.grupo.alcance = alc; end
						end
					end
					local gap = distancia_segmentos(forma, corpo);
					if r.gap ~= nil and momento > r.t then
						local chegando = (r.gap - gap) / (momento - r.t);
						r.tti = (gap <= 0 and 0) or (chegando > 0.05 and gap / chegando) or nil;
					end
					r.gap, r.t = gap, momento;
					r.menor = math.min(r.menor or 99, gap);
					-- 3. contato previsto pela geometria vira golpe previsto (o mod defende com botoes reais)
					if op.defesa_geometria and not r.previsto and r.tti ~= nil and r.tti <= 0.35 and gap <= 2.5 then
						local quando = momento + r.tti;
						local ja_previsto = false;
						for _, p in ipairs(r.m.previstos or {}) do
							if math.abs(p.tempo - quando) <= 0.3 then ja_previsto = true; end
						end
						r.previsto = true;
						if not ja_previsto then
							r.m.previstos = r.m.previstos or {};
							r.m.previstos[#r.m.previstos + 1] = { tempo = quando, guarda = r.guarda, vezes = 1,
								origem = "geometria", dist_max = 0, geometria = true, rugido = r.rugido, criado_em = momento };
							estado.previstos_geometria = (estado.previstos_geometria or 0) + 1;
						end
					end
				end
			elseif r.vista then
				manter = false; -- ligou e desligou: acabou
			end
		end
		if not manter and r.grupo ~= nil then
			r.grupo.restantes = r.grupo.restantes - 1;
			if r.grupo.restantes <= 0 and r.grupo.alcance > 0 then pcall(n82.aprender_area, r.m, r.em, r.grupo); end
		end
		if manter then
			restantes[#restantes + 1] = r;
		elseif r.vista then
			estado.areas_medidas = (estado.areas_medidas or 0) + 1;
			if (r.menor or 99) <= 0.3 then estado.areas_alcancaram = (estado.areas_alcancaram or 0) + 1;
			elseif (r.menor or 99) <= 3 then estado.areas_passaram_perto = (estado.areas_passaram_perto or 0) + 1;
			else estado.areas_longe = (estado.areas_longe or 0) + 1; end
		end
	end
	rastreadas = restantes;
end

-- ---------- 5. RAIVA / CANSACO
local function estado_do_monstro(m)
	if m.cansado then return "cansado"; end
	if m.raiva then return "raiva"; end
	return "normal";
end
function n82.anotar_erro(m, erro)
	estado.erro_por_estado = estado.erro_por_estado or {};
	local por_v = estado.erro_por_estado[m.variante] or {};
	estado.erro_por_estado[m.variante] = por_v;
	local chave = estado_do_monstro(m);
	local s = por_v[chave] or { n = 0, soma = 0 };
	s.n, s.soma = s.n + 1, s.soma + erro;
	if s.n > 40 then s.soma, s.n = s.soma * 40 / s.n, 40; end
	por_v[chave] = s;
end
function n82.correcao(m)
	local por_v = (estado.erro_por_estado or {})[m.variante];
	local s = por_v and por_v[estado_do_monstro(m)];
	if s == nil or s.n < 8 then return 0; end
	local media = s.soma / s.n;
	if math.abs(media) < 0.02 then return 0; end
	return math.max(-0.2, math.min(0.2, media));
end
local cansaco_lido_em = 0;
local function ler_cansaco()
	if os.clock() - cansaco_lido_em < 0.5 then return; end
	cansaco_lido_em = os.clock();
	for _, m in pairs(monstros) do
		if not m.invalido and m.contexto ~= nil then
			pcall(function()
				local lista = m.contexto:get_field("Conditions"):get_field("_Conditions");
				local cansado = false;
				for i = 0, math.min(lista:call("get_Count"), 64) - 1 do
					local cond = lista:call("get_Item", i);
					if cond ~= nil and cond:get_type_definition():get_name() == "cEnemyTiredCondition" then
						cansado = cond:call("get_IsActive") == true;
					end
				end
				m.cansado = cansado;
			end);
		end
	end
end

-- ---------- 12. RESULTADO DA GUARDA PELO JOGO
local nomes_reacao = nil;
local function nome_reacao(valor)
	if nomes_reacao == nil then
		nomes_reacao = {};
		pcall(function()
			for _, campo in ipairs(sdk.find_type_definition("app.HunterDef.GUARD_REACTION"):get_fields()) do
				if campo:is_static() then
					local v = campo:get_data(nil);
					if type(v) == "number" then nomes_reacao[v] = campo:get_name(); end
				end
			end
		end);
	end
	return nomes_reacao[tonumber(valor) or -1] or ("reacao " .. tostring(valor));
end
pcall(function()
	local metodo = estado.achar_metodo("app.HunterCharacter", "evHit_Damage(app.HitInfo)");
	if metodo == nil then return; end
	sdk.hook(metodo, function(args)
		local guardado = thread.get_hook_storage();
		if guardado ~= nil then guardado.cac_082, guardado.hit_126 = args[2], args[3]; end
	end, function(retorno)
		pcall(function()
			local guardado = thread.get_hook_storage();
			local ptr = guardado and guardado.cac_082;
			if ptr == nil then return; end
			local hit_ptr = guardado.hit_126;
			guardado.cac_082, guardado.hit_126 = nil, nil;
			local cacador = meu_cacador();
			if cacador == nil or sdk.to_managed_object(ptr) ~= cacador then return; end
			local info = cacador:call("get_DamageInfo");
			local reacao = info and tonumber(info:get_field("_GuardReaction")) or 0;
			if reacao ~= 0 then
				local nome = nome_reacao(reacao);
				estado.guarda_jogo_em = os.clock();
				estado.reacoes_jogo = estado.reacoes_jogo or {};
				estado.reacoes_jogo[nome] = (estado.reacoes_jogo[nome] or 0) + 1;
			end
			--[[
				(1.26) O GOLPE ACERTOU VOCE? Resposta do jogo: 0 = o golpe foi processado em voce (nao
				esquivou); outro valor = evitou (invencibilidade). Guarda (reacao) e contra-ataque (guarda de
				skill) nao sao acerto. Vale qualquer skill: escudo, Divine Blessing, Rocksteady, defesa -
				o golpe acertou mesmo se tirou 0 de vida. Golpe sem forca (rugido, vento) nao conta.
			]]
			local codigo = 0;
			pcall(function() codigo = sdk.to_int64(retorno) & 0xFFFFFFFF; end);
			local forca, guarda_skill, amigo = nil, false, false;
			pcall(function()
				local hit = hit_ptr and sdk.to_managed_object(hit_ptr);
				local dados = hit and hit:call("get_AttackData");
				if dados ~= nil then forca = tonumber(dados:get_field("_Attack")); end
				-- golpe de outro jogador ou de um Palico (fogo amigo) nao e golpe de monstro
				local dono = hit and hit:call("getActualAttackOwner");
				if dono ~= nil then
					for _, nome_t in ipairs({ "app.HunterCharacter", "app.OtomoCharacter" }) do
						local t = sdk.typeof(nome_t);
						if t ~= nil and dono:call("getComponent(System.Type)", t) ~= nil then amigo = true; end
					end
				end
			end);
			pcall(function() guarda_skill = info ~= nil and info:get_field("_IsSkillGuard") == true; end);
			if amigo or (forca ~= nil and forca <= 0) then return; end
			local tipo_r = (reacao ~= 0 or guarda_skill) and "guardou" or ((codigo == 0) and "acertou" or "evitou");
			estado.golpes_jogo = estado.golpes_jogo or {};
			estado.golpes_jogo[tipo_r] = (estado.golpes_jogo[tipo_r] or 0) + 1;
			if tipo_r == "acertou" then
				estado.golpe_jogo_em = agora();
				estado.levou_dano_em = os.clock();
				estado.golpe_jogo_pendente = { em = os.clock(), vida = estado.vida_anterior };
			end
		end);
		return retorno;
	end);
	estado.ganchos_078.golpe_jogo = true; -- (1.26)
	estado.ganchos_078.resultado_guarda = true;
end);

-- ---------- 11. ACAO ATUAL DO CACADOR (nome que o jogo da)
local function ler_acao_cacador(cacador)
	local cat, idx, nome = nil, nil, nil;
	pcall(function()
		local ctrl = cacador:call("get_BaseActionController");
		local id = ctrl:call("get_CurrentActionID");
		cat, idx = id:get_field("_Category"), id:get_field("_Index");
		nome = ctrl:call("get_CurrentAction"):get_type_definition():get_name();
	end);
	return cat, idx, nome;
end

-- ---------- 15. LEITURA DO CACADOR LOGO ANTES DA TELA SER DESENHADA
re.on_pre_application_entry("BeginRendering", function()
	-- (0.88) troca de cena / fim da quest: nao le nada (o jogo travou no "Saving..." na 0.87)
	if estado.trocando_cena or (estado.parar_monstros_ate or 0) > os.clock() then estado.foto_cacador = nil; return; end
	pcall(function()
		local cacador = meu_cacador();
		local objeto = cacador and objeto_de_jogo(cacador);
		if objeto == nil then estado.foto_cacador = nil; return; end
		local id, banco, quadro, _, vel = animacao_de(objeto);
		local cat, idx, nome = ler_acao_cacador(cacador);
		estado.foto_cacador = { em = os.clock(), cacador = cacador, id = id, banco = banco, quadro = quadro,
			vel = vel, cat = cat, idx = idx, acao = nome };
		if cat == nil or idx == nil or type(nome) ~= "string" then return; end
		local wt_v = tostring(cacador:call("get_WeaponType"));

		-- (0.94) acoes vistas nesta sessao, por arma (nome, numero e quantas vezes comecou)
		estado.acoes_vistas = estado.acoes_vistas or {};
		local por_v = estado.acoes_vistas[wt_v] or { qtd = 0, lista = {} };
		estado.acoes_vistas[wt_v] = por_v;
		local chave_v = nome .. "(" .. tostring(cat) .. "," .. tostring(idx) .. ")";
		if estado.acao_vista_antes ~= chave_v then
			estado.acao_vista_antes = chave_v;
			estado.acao_nome_ultimo = nome;
			estado.acao_cat_ultimo = cat;
			-- (1.42) entrou em animacao de dano (caiu, foi empurrado): usado para conferir o Tackle
			if string.sub(nome, 1, 7) == "cDamage" or string.sub(nome, 1, 6) == "cSmash" or string.sub(nome, 1, 5) == "cDown"
				or string.sub(nome, 1, 4) == "cDie" then
				estado.reacao_dano_em = os.clock();
			end
			if por_v.lista[chave_v] ~= nil then por_v.lista[chave_v] = por_v.lista[chave_v] + 1;
			elseif por_v.qtd < 80 then por_v.lista[chave_v], por_v.qtd = 1, por_v.qtd + 1; end
		end

		-- (0.89) numero da esquiva pelo nome do jogo + conferencia das acoes pedidas ao jogo
		local tipo = nil;
		if string.sub(nome, 1, 6) == "cDodge" and string.find(nome, "To", 7, true) == nil then
			-- (1.05) com a arma guardada a esquiva e outra acao (cDodge 0,23): aprendida a parte
			tipo = (cacador:call("get_IsWeaponOn") ~= true) and "esquiva_guardada" or "esquiva";
		elseif nome == "cWpMoveOff" or nome == "cWpOff" then
			tipo = "guardar"; -- (1.05) guardar a arma (com o M4 correndo: cWpMoveOff)
		end
		local fp = estado.forcado_pendente;
		local confere = fp ~= nil and ((fp.tipo == "tackle" and string.find(nome, "Tackle", 1, true) ~= nil)
			or (fp.tipo == "guardar" and string.sub(nome, 1, 3) == "cWp" and string.find(nome, "Off", 1, true) ~= nil) -- (1.05)
			or ((fp.tipo == "esquiva" or fp.tipo == "esquiva_guardada") and (string.find(nome, "Dodge", 1, true) ~= nil or (function()
				local inv_f = n78.invencibilidade or {};
				return inv_f.desde ~= nil and fp.em_agora ~= nil and inv_f.desde >= fp.em_agora - 0.02;
			end)())));
		if fp ~= nil then
			estado.forcados = estado.forcados or {};
			local r = estado.forcados[fp.tipo] or { ok = 0, falha = 0 };
			estado.forcados[fp.tipo] = r;
			if confere then
				r.ok = r.ok + 1;
				estado.forcado_pendente = nil;
			elseif os.clock() - fp.em > 0.3 then
				r.falha = r.falha + 1;
				estado.forcado_pendente = nil;
				-- a esquiva padrao nao saiu 3 vezes (e nunca saiu): o mod para de pedir e so aperta o botao. O Tackle
				-- nunca e desligado assim (pedido fora da carga pode falhar e na carga funcionar)
				if fp.padrao and (fp.tipo == "esquiva" or fp.tipo == "esquiva_guardada") and r.ok == 0 and r.falha >= 3 and fp.wt ~= nil then
					op.acoes_aprendidas[tostring(fp.wt)] = op.acoes_aprendidas[tostring(fp.wt)] or {};
					op.acoes_aprendidas[tostring(fp.wt)][fp.tipo .. "_padrao_ruim"] = true;
					salvar_opcoes();
				end
			end
		end
		if tipo ~= nil then
			op.acoes_aprendidas[wt_v] = op.acoes_aprendidas[wt_v] or {};
			local atual = op.acoes_aprendidas[wt_v][tipo];
			local pref = (tipo == "guardar") and "Move" or "Front"; -- (1.05) guardar: a do M4 correndo (cWpMoveOff)
			local melhor = atual == nil or (string.find(nome, pref, 1, true) ~= nil
				and not string.find(tostring(atual.nome), pref, 1, true));
			if melhor and not (atual ~= nil and atual.cat == cat and atual.idx == idx) then
				op.acoes_aprendidas[wt_v][tipo] = { cat = cat, idx = idx, nome = nome };
				salvar_opcoes();
			end
		end
	end);
end);

-- ---------- por quadro

function n82.processar()
	if estado.trocando_cena or (estado.parar_monstros_ate or 0) > os.clock() then rastreadas = {}; return; end -- (0.88)
	local momento = agora();
	pcall(processar_geometria, momento);
	pcall(ler_cansaco);
end


end)();


-- =====================================================================================
-- 6. BOTOES (toque da esquiva)
-- =====================================================================================

local pesquisa = { arma_tipo = nil }; -- classe da arma na mao (para o relatorio)
local entrada = { campos_mudaram = false };

--[[
	(1.00) TOQUE DA ESQUIVA EMBUTIDO: a sua gravacao do Espaco (40 quadros), feita no mod antigo. Sao os
	comandos do proprio jogo (24, 25, 32, 42, 51), entao valem em qualquer PC. Cada quadro e uma lista
	"comando,buffer,campo,valor" (T = verdadeiro, F = falso).
]]
local TOQUE_ESQUIVA_PADRAO = {
	"42,0,_OnTrigger,T;32,0,_Success,T;42,1,_LagFrameCounter,-1;42,0,_AnalogValue,1;24,0,_RawOn,T;32,0,_LastRawTriggerIndex,0;51,0,_Success,T;32,0,_AnalogValue,1;24,0,_Repeat,T;24,0,_LastRawTriggerIndex,0;51,1,_LagTimer,-0.053639505058527;51,0,_AnalogValue,1;51,1,_LagFrameCounter,-1;25,0,_Success,T;51,0,_OnTrigger,T;24,0,_On,T;51,0,_RawOn,T;25,0,_Repeat,T;32,1,_LagTimer,-0.053639505058527;24,0,_Success,T;24,1,_LagFrameCounter,-1;32,0,_RawOn,T;51,0,_Repeat,T;24,0,_OnTrigger,T;24,0,_AnalogValue,1;24,1,_LagTimer,-0.053639505058527;32,0,_Repeat,T;32,0,_On,T;42,0,_RawOn,T;51,0,_LastRawTriggerIndex,0;25,0,_On,T;42,0,_On,T;51,0,_On,T;25,0,_AnalogValue,1;32,1,_LagFrameCounter,-1;42,0,_Repeat,T;25,1,_LagTimer,-0.053639505058527;25,0,_OnTrigger,T;25,1,_LagFrameCounter,-1;42,0,_LastRawTriggerIndex,0;32,0,_OnTrigger,T;25,0,_RawOn,T;42,1,_LagTimer,-0.053639505058527;42,0,_Success,T;25,0,_LastRawTriggerIndex,0",
	"24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;42,0,_AnalogValue,1;25,0,_LastRawTriggerIndex,0;24,0,_RawOn,T;51,0,_On,T;32,0,_LastRawTriggerIndex,0;24,0,_AnalogValue,1;24,1,_LagTimer,-0.053639505058527;25,0,_RawOn,T;51,0,_AnalogValue,1;32,0,_AnalogValue,1;32,0,_On,T;42,0,_LastRawTriggerIndex,0;51,1,_LagTimer,-0.053639505058527;25,0,_On,T;42,0,_On,T;32,1,_LagFrameCounter,-1;51,1,_LagFrameCounter,-1;32,0,_RawOn,T;24,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;42,0,_RawOn,T;24,0,_On,T;51,0,_RawOn,T;42,1,_LagTimer,-0.053639505058527;25,0,_AnalogValue,1;32,1,_LagTimer,-0.053639505058527;25,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0",
	"24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,0,_OffTrigger,T;51,0,_OffTrigger,T;24,1,_LagTimer,-0.053639505058527;32,0,_OffTrigger,T;24,0,_LastRawTriggerIndex,0;51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;51,1,_LagFrameCounter,-1;24,0,_OffTrigger,T;25,1,_LagTimer,-0.053639505058527;32,0,_LastRawTriggerIndex,0;42,0,_LastRawTriggerIndex,0;42,0,_OffTrigger,T;42,1,_LagTimer,-0.053639505058527;25,1,_LagFrameCounter,-1;32,1,_LagTimer,-0.053639505058527;51,0,_LastRawTriggerIndex,0;25,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0",
	"51,1,_LagTimer,-0.053639505058527;32,1,_LagFrameCounter,-1;24,1,_LagFrameCounter,-1;42,1,_LagFrameCounter,-1;25,1,_LagFrameCounter,-1;25,0,_LastRawTriggerIndex,0;25,1,_LagTimer,-0.053639505058527;24,0,_LastRawTriggerIndex,0;32,0,_LastRawTriggerIndex,0;24,1,_LagTimer,-0.053639505058527;51,1,_LagFrameCounter,-1;51,0,_LastRawTriggerIndex,0;32,1,_LagTimer,-0.053639505058527;42,1,_LagTimer,-0.053639505058527;42,0,_LastRawTriggerIndex,0"
};
local toque_esquiva_padrao = nil;
local function toque_padrao()
	if toque_esquiva_padrao ~= nil then return toque_esquiva_padrao; end
	local quadros = {};
	for _, texto in ipairs(TOQUE_ESQUIVA_PADRAO) do
		local itens = {};
		for item in string.gmatch(texto, "[^;]+") do
			local t, l, c, v = string.match(item, "^(%d+),(%d),([%w_]+),(.+)$");
			if t ~= nil then
				local valor = (v == "T" and true) or (v == "F" and false) or tonumber(v);
				if valor ~= nil then itens[#itens + 1] = { t = tonumber(t), l = (l == "1"), c = c, v = valor }; end
			end
		end
		quadros[#quadros + 1] = itens;
	end
	toque_esquiva_padrao = quadros;
	return quadros;
end

--[[
	"APERTAR" BOTOES
	Cada botao do jogo vira um objeto em "_Keys[N]" (N = numero do comando), dentro da
	entrada de mouse/teclado e da entrada de controle. Para "apertar" uma acao, o mod
	escreve exatamente os valores que o jogo tinha quando VOCE apertou de verdade (vieram
	das capturas): o estado do botao e o buffer de entrada (LagWorker), que e onde o jogo
	anota "acabou de ser apertado". A versao 0.8 nao escrevia o buffer, por isso a guarda
	so funcionava junto com o seu M5 e a esquiva nao funcionava.

	"teclas_agora" diz quais acoes ("guarda", "especial", "esquiva") estao apertadas
	neste quadro. Quem decide e o planejador da defesa (mais abaixo) ou o botao de teste.
	A escrita vai POR CIMA da sua entrada: voce pode continuar atacando normalmente.

	Versao 0.11 (contra o travamento):
	  - escreve SO na entrada de mouse/teclado (opcao no menu para incluir o controle).
	    Escrever no controle pode fazer o jogo trocar a interface para "modo controle" e
	    voltar logo depois, o que costuma travar;
	  - os objetos dos botoes sao achados UMA vez por quadro ("preparar_escrita"); os
	    ganchos so repetem os valores, sem procurar nada;
]]
local teclas_agora = {};
local escrita = {};       -- preparada a cada quadro: lista de { objeto, campo, valor }

-- comandos de uma lista de campos, como conjunto
local function conjunto_de_comandos(lista)
	local c = {};
	for _, item in ipairs(lista or {}) do c[item.t] = true; end
	return c;
end

-- gravacao de um toque (a da esquiva: a sua, se houver nas opcoes; senao a embutida)
local function gravacao(nome)
	nome = nome or "esquiva";
	local gravado = op.toques[nome];
	if type(gravado) == "table" and #gravado > 0 then return gravado; end
	if nome == "esquiva" then return toque_padrao(); end
	return {};
end

-- campos que cada acao escreve
local function campos_da_acao(acao)
	if string.sub(acao, 1, 6) == "toque:" then
		-- um quadro de um toque gravado ("toque:esquiva:12")
		local nome, quadro = string.match(acao, "^toque:([%w_]+):(%d+)$");
		return gravacao(nome)[tonumber(quadro or 0)] or {};
	elseif acao == "esquiva" then
		-- a captura da esquiva so pegou o buffer; somamos o aperto completo do botao
		local lista = {};
		for _, item in ipairs(op.campos.esquiva or {}) do lista[#lista + 1] = item; end
		for n in pairs(conjunto_de_comandos(op.campos.esquiva)) do
			lista[#lista + 1] = { t = n, l = false, c = "_On", v = true };
			lista[#lista + 1] = { t = n, l = false, c = "_RawOn", v = true };
			lista[#lista + 1] = { t = n, l = false, c = "_AnalogValue", v = 1.0 };
		end
		return lista;
	end
	return op.campos[acao] or {};
end

--[[
	ESCRITA SEGURA (versao 0.15)

	Historico:
	  - 0.7 a 0.11: escrita pelo nome do campo ("set_field"), feita dentro de ganchos em
	    onApplyFromMouseKeyboard/onApplyFromPad. Funcionava, mas TRAVAVA;
	  - 0.12 a 0.14: escrita direta na memoria. O jogo FECHOU: o log mostrou o erro dentro
	    de app.PressController, que processa os botoes em VARIAS linhas de execucao ao mesmo
	    tempo ("executeParallel"). Escrever ali sem protecao, enquanto o jogo le, derruba.

	A causa mais provavel do travamento: aqueles ganchos rodam DENTRO do processamento
	paralelo dos botoes. Cada vez que um gancho do Lua roda numa dessas linhas, ela espera
	o Lua ficar livre, e o jogo todo espera junto.

	Agora:
	  - escrita segura do REFramework (pelo campo ja encontrado, sem buscar pelo nome toda
	    vez e sem escrever direto na memoria);
	  - SO na linha principal do jogo: logo depois de ler mouse/teclado ("UpdateHID") e antes
	    de os personagens agirem ("UpdateBehavior");
	  - os ganchos dentro do processamento paralelo ficam DESLIGADOS. Ha uma opcao no menu
	    para religar (precisa reiniciar os scripts), caso a guarda nao funcione sem eles.
]]
local cache_escrita = { chave_entrada = nil, conferido_em = 0, acoes = {} };

-- acha o campo (procurando tambem nas classes-mae)
local function campo_do_objeto(objeto, nome)
	local tipo = objeto:get_type_definition();
	while tipo ~= nil do
		local campo = tipo:get_field(nome);
		if campo ~= nil then return campo; end
		tipo = tipo:get_parent_type();
	end
	return nil;
end

-- objeto de entrada do mouse/teclado
local function entradas_ativas()
	local gerente = sdk.get_managed_singleton("app.GameInputManager");
	if gerente == nil then return {}; end

	local nomes = { "_MkbPlayerInput" };

	local lista_entradas = {};
	for _, nome in ipairs(nomes) do
		local ok, entrada_jogador = pcall(function()
			local lista = gerente:get_field(nome);
			return lista and lista:get_element(0);
		end);
		if ok and entrada_jogador ~= nil then lista_entradas[#lista_entradas + 1] = entrada_jogador; end
	end
	return lista_entradas;
end

-- monta (uma vez) a lista de escritas de uma acao: { objeto, campo, nome do campo, valor }
local function montar_escritas(acao, lista_entradas)
	local escritas = {};
	for _, entrada_jogador in ipairs(lista_entradas) do
		pcall(function()
			local teclas = entrada_jogador:get_field("_Keys");
			if teclas == nil then return; end

			-- MODO SEGURO do Espaco (versao 0.18): o teste do Power Guard da 0.17 fechou o jogo
			-- dentro da interface (GUIBase.update). Suspeita: "_LastRawTriggerIndex" e um
			-- INDICE para uma lista ligada a tecla fisica; fingindo o aperto, ele aponta para
			-- uma lista vazia e a interface le fora dela. Nas acoes do Espaco (esquiva, Espaco
			-- do Power Guard e o toque gravado) o mod nao escreve esse indice nem o buffer.
			-- (0.36) o toque gravado do M5 (Iai) precisa do buffer: so o toque do Espaco e seguro
			local modo_seguro = (acao == "esquiva" or acao == "espaco" or string.sub(acao, 1, 14) == "toque:esquiva:");

			for _, item in ipairs(campos_da_acao(acao)) do
				local pular = modo_seguro and (item.l or item.c == "_LastRawTriggerIndex");
				-- (0.42) Espaco da espada longa: escreve o buffer; so o indice (suspeito do
				-- travamento da 0.17) continua de fora
				if string.sub(acao, 1, 15) == "toque:esquivab:" and item.c == "_LastRawTriggerIndex" then pular = true; end
				if not pular then

				local alvo = teclas:get_element(item.t);
				if alvo ~= nil and item.l then
					--[[
						(0.67) BUFFER: guarda a TECLA (fixa) e acha o buffer dela na hora de escrever.
						Antes o objeto do buffer ficava guardado; se o jogo o trocasse (fim da luta,
						corte de camera), o mod escrevia num objeto que nao existia mais.
					]]
					local buffer = alvo:get_field("<LagWorker>k__BackingField");
					local amostra = buffer and buffer:get_element(0);
					local campo = amostra and campo_do_objeto(amostra, item.c);
					if campo ~= nil then escritas[#escritas + 1] = { alvo, campo, item.c, item.v, true }; end
				elseif alvo ~= nil then
					local campo = campo_do_objeto(alvo, item.c);
					if campo ~= nil then escritas[#escritas + 1] = { alvo, campo, item.c, item.v }; end
				end

				end
			end
		end);
	end
	return escritas;
end

-- confere (no maximo a cada meio segundo) se o objeto de entrada ainda e o mesmo
local function conferir_cache()
	local momento = os.clock();
	if momento - cache_escrita.conferido_em < 0.5 and cache_escrita.chave_entrada ~= nil then return; end
	cache_escrita.conferido_em = momento;

	local lista_entradas = entradas_ativas();
	local chave = "mkb";
	for _, e in ipairs(lista_entradas) do
		local ok, endereco = pcall(e.get_address, e);
		chave = chave .. ":" .. tostring(ok and endereco or "?");
	end

	if chave ~= cache_escrita.chave_entrada then
		cache_escrita.chave_entrada = chave;
		cache_escrita.acoes = {};
		cache_escrita.entradas = lista_entradas;
	end
end

-- escolhe as escritas deste quadro (chamado uma vez por quadro)
local function preparar_escrita()
	escrita = {};

	-- campos aprendidos de novo: refaz a lista
	if entrada.campos_mudaram then
		entrada.campos_mudaram = false;
		cache_escrita.acoes = {};
	end

	if next(teclas_agora) == nil then return; end

	conferir_cache();
	for acao in pairs(teclas_agora) do
		local lista = cache_escrita.acoes[acao];
		if lista == nil then
			lista = montar_escritas(acao, cache_escrita.entradas or {});
			cache_escrita.acoes[acao] = lista;
		end
		for i = 1, #lista do escrita[#escrita + 1] = lista[i]; end
	end
end

-- escreve os valores (chamado na linha principal do jogo, 2 vezes por quadro)
local function apertar_teclas()
	if #escrita == 0 then return; end

	for i = 1, #escrita do
		local e = escrita[i];
		if e[5] then
			-- (0.67) buffer: achado agora (o objeto pode ter sido trocado pelo jogo)
			pcall(function()
				local buffer = e[1]:get_field("<LagWorker>k__BackingField");
				local alvo = buffer and buffer:get_element(0);
				if alvo ~= nil then
					local ok = pcall(e[2].set_data, e[2], alvo, e[4]);
					if not ok then alvo:set_field(e[3], e[4]); end
				end
			end);
		else
			local ok = pcall(e[2].set_data, e[2], e[1], e[4]);
			if not ok then pcall(e[1].set_field, e[1], e[3], e[4]); end
		end
	end
end

--[[
	(1.03) SOLTAR AUTOMATICO - A TRAVA DO BOTAO DE ATAQUE ("soltura")
	Na carga 3 o mod "solta" o botao de ataque por voce: escreve "nao apertado" nos comandos do botao de ataque
	(triangulo / Y; no mouse o M1: comandos 12, 21, 46, 50 e 55 do jogo, das suas gravacoes no mod antigo) e, no
	1o quadro, o "acabou de soltar" (_OffTrigger), igual a um soltar de verdade - e o jogo faz o golpe na carga em
	que ela estiver. A trava fica ate VOCE soltar o botao de verdade (senao o jogo veria um aperto novo e faria
	outro golpe), no maximo 3s, e sai na hora com a arma guardada, o M4, o mod desligado ou a opcao desmarcada.
	O seu botao e lido logo depois de o jogo ler o mouse (updatePlayerInput), antes de o mod escrever.
	Nao aperta nada, nao anula golpe e nao muda nenhum valor do jogo.
]]
n78.botao_ataque = { 12, 21, 46, 50, 55 };
local soltura = { ativa = false, quadros = 0, novo_quadro = false, ate = 0, objetos = {}, itens = {} };
n78.soltura = soltura;
local CAMPOS_SOLTO = { { "_On", false }, { "_RawOn", false }, { "_OnTrigger", false }, { "_Repeat", false },
	{ "_Success", false }, { "_AnalogValue", 0.0 } };

-- os objetos das teclas do botao de ataque (entrada de mouse/teclado)
n78.teclas_do_ataque = function()
	local lista = {};
	for _, entrada_jogador in ipairs(entradas_ativas()) do
		pcall(function()
			local teclas = entrada_jogador:get_field("_Keys");
			for _, n in ipairs(n78.botao_ataque) do
				local tecla = teclas and teclas:get_element(n);
				if tecla ~= nil then lista[#lista + 1] = tecla; end
			end
		end);
	end
	return lista;
end;

-- o botao de ataque esta apertado? (nil: nao deu para ler)
n78.ataque_apertado = function(objetos)
	local lido, apertado = false, false;
	for _, tecla in ipairs(objetos or n78.teclas_do_ataque()) do
		pcall(function()
			local ligado, cru = tecla:get_field("_On"), tecla:get_field("_RawOn");
			if ligado ~= nil or cru ~= nil then lido = true; end
			if ligado == true or cru == true then apertado = true; end
		end);
	end
	if not lido then return nil; end
	return apertado;
end;

-- comeca a trava (acha uma vez os campos de cada tecla, como na escrita segura)
n78.soltura_comecar = function()
	if soltura.ativa then return false; end
	local objetos, itens = {}, {};
	for _, tecla in ipairs(n78.teclas_do_ataque()) do
		pcall(function()
			local item = { tecla = tecla, campos = {} };
			for _, cv in ipairs(CAMPOS_SOLTO) do
				local campo = campo_do_objeto(tecla, cv[1]);
				if campo ~= nil then item.campos[#item.campos + 1] = { campo, cv[1], cv[2] }; end
			end
			item.solto = campo_do_objeto(tecla, "_OffTrigger");
			objetos[#objetos + 1] = tecla;
			itens[#itens + 1] = item;
		end);
	end
	if #itens == 0 then return false; end
	soltura.ativa, soltura.quadros, soltura.novo_quadro = true, 0, true;
	soltura.objetos, soltura.itens, soltura.ate = objetos, itens, os.clock() + 3.0;
	return true;
end;

n78.soltura_parar = function()
	soltura.ativa, soltura.objetos, soltura.itens = false, {}, {};
end;

-- escreve a trava (nos pontos de escrita, 2 vezes por quadro); "checar": o jogo acabou de ler o mouse
n78.soltura_escrever = function(checar)
	if not soltura.ativa then return; end
	if os.clock() > soltura.ate then n78.soltura_parar(); return; end
	if checar and soltura.novo_quadro then
		soltura.novo_quadro = false;
		-- voce ja soltou o botao de verdade: a trava acaba (o 1o quadro sempre escreve)
		if soltura.quadros > 0 and n78.ataque_apertado(soltura.objetos) == false then n78.soltura_parar(); return; end
	end
	local primeiro = soltura.quadros == 0;
	for _, item in ipairs(soltura.itens) do
		for _, c in ipairs(item.campos) do
			if not pcall(c[1].set_data, c[1], item.tecla, c[3]) then pcall(item.tecla.set_field, item.tecla, c[2], c[3]); end
		end
		if item.solto ~= nil and not pcall(item.solto.set_data, item.solto, item.tecla, primeiro) then
			pcall(item.tecla.set_field, item.tecla, "_OffTrigger", primeiro);
		end
		-- buffer de entrada parado (nenhum aperto guardado); achado agora, o jogo pode trocar o objeto
		pcall(function()
			local buffer = item.tecla:get_field("<LagWorker>k__BackingField");
			local b = buffer and buffer:get_element(0);
			if b ~= nil then b:set_field("_LagFrameCounter", 0); b:set_field("_LagTimer", 0.0); end
		end);
	end
end;

-- Liga os pontos onde a escrita acontece (chamado no INICIO, depois de ler as opcoes)
local pontos_de_escrita = {};

local function ligar_pontos_de_escrita()
	--[[
		Versao 0.16: na 0.15 o mod escrevia em "UpdateHID" e antes de "UpdateBehavior", mas
		o jogo recalculava os botoes a partir do mouse DEPOIS disso e apagava a escrita
		(nao travava, mas nao fazia nada).

		O GameInputManager atualiza a entrada do jogador em "updatePlayerInput", uma vez por
		quadro, na linha principal (ele e um componente normal do jogo). Escrevendo logo
		DEPOIS dessa funcao, o mod fica depois da leitura do mouse e antes de o cacador
		agir, sem entrar no processamento paralelo. "update" fica como reserva.
	]]
	local gerente_tipo = sdk.find_type_definition("app.GameInputManager");
	for _, nome_funcao in ipairs({ "updatePlayerInput", "update" }) do
		local funcao = gerente_tipo and gerente_tipo:get_method(nome_funcao);
		-- (1.03) a trava do soltar automatico le o seu botao logo depois de o jogo ler o mouse (updatePlayerInput)
		local checar = nome_funcao == "updatePlayerInput" or not n78.le_entrada;
		if funcao ~= nil and pcall(sdk.hook, funcao, nil, function(retorno)
			apertar_teclas();
			pcall(n78.soltura_escrever, checar);
			return retorno;
		end) then
			pontos_de_escrita[#pontos_de_escrita + 1] = "depois de GameInputManager." .. nome_funcao;
			if nome_funcao == "updatePlayerInput" then n78.le_entrada = true; end
		end
	end

end


-- =====================================================================================
-- 7. DEFESA (TACKLE E ESQUIVA)
-- =====================================================================================

local NOME_ACAO = { tackle = "Tackle", esquiva = "esquiva" };

--[[
	PERFIL DA GREAT SWORD
	  - niveis: Tackle 1, esquiva 2 (a defesa de um golpe so sobe depois de 2 falhas seguidas nele);
	  - o Tackle so segura de frente: golpe de lado / tras comeca na esquiva (1.04: na carga, com a esquiva legitima, Tackle);
	  - golpe especial de frente (o jogo marca como forte / impossivel de guardar): Tackle; nos monstros com
	    golpes que nem o Guard Up segura (ex.: Omega), esquiva.
]]
local PERFIS = {
	grande = {
		nome = "Great Sword",
		classe = "app.cHunterWp00Handling",
		niveis = { "tackle", "esquiva" },
		so_de_frente = { tackle = true },
		especial = "tackle",
		forte = "esquiva",
		falhas_para_subir = 2,
		antecedencia = { tackle = "tackle_ms", esquiva = "esquiva_ms_grande" },
		desligavel = { esquiva = "esquivar" }
	}
};

-- perfil da arma que o cacador esta usando (nil se nao for a Great Sword)
local function perfil_da_arma(cacador)
	local ok, classe = pcall(function()
		return cacador:call("get_WeaponHandling"):get_type_definition():get_full_name();
	end);
	if not ok or classe == nil then return nil, nil, nil; end
	for chave_perfil, perfil in pairs(PERFIS) do
		if perfil.classe == classe then return chave_perfil, perfil, classe; end
	end
	return nil, nil, classe;
end

--[[
	(1.27) INVENCIBILIDADE DE AGORA, PELO JOGO: quanto dura a invencibilidade da esquiva com as skills,
	mantos e efeitos que voce tem agora (Evade Window...). Lido no maximo a cada 0,5s. Sem leitura: 217 ms.
]]
local INV_BASE = { [0] = 0.217 };
local inv_cache = { em = -100, valores = {} };
n78.janela_inv = function(tipo)
	if os.clock() - inv_cache.em > 0.5 then
		inv_cache.em = os.clock();
		local cacador = meu_cacador();
		for t in pairs(INV_BASE) do
			local v = nil;
			pcall(function() v = tonumber(cacador:call("get_HunterSkill"):call("getDodgeNoHitTime", t)); end);
			inv_cache.valores[t] = (v ~= nil and v > 0.05 and v < 3) and v or nil;
		end
	end
	return inv_cache.valores[tipo] or INV_BASE[tipo];
end;
-- quanto a esquiva sai mais cedo: metade do que a invencibilidade cresceu (golpe no meio dela)
n78.extra_inv = function(tipo, maximo)
	local extra = (n78.janela_inv(tipo) - INV_BASE[tipo]) / 2;
	return math.max(0, math.min(maximo or 1, extra));
end;

local contagem_jogadores = { valor = 1, lida_em = -10 };

-- quantos jogadores estao na cacada (lido a cada 2 segundos)
local function jogadores_na_cacada()
	local momento = agora();
	if momento - contagem_jogadores.lida_em < 2 then return contagem_jogadores.valor; end
	contagem_jogadores.lida_em = momento;

	local total = 0;
	pcall(function()
		local gerente = sdk.get_managed_singleton("app.PlayerManager");
		local lista = gerente and gerente:get_field("_PlayerList");
		if lista == nil then return; end

		local ok_t, tamanho = pcall(function() return lista:get_size(); end);
		if not ok_t or type(tamanho) ~= "number" then tamanho = lista:call("get_Count"); end

		for i = 0, (tamanho or 0) - 1 do
			local ok_i, item = pcall(lista.get_element, lista, i);
			if not ok_i or item == nil then item = lista:call("get_Item", i); end
			local info = item and item:get_field("_PlayerInfo");
			if info and info:get_field("<Character>k__BackingField") ~= nil then total = total + 1; end
		end
	end);

	contagem_jogadores.valor = math.max(total, 1);
	return contagem_jogadores.valor;
end

-- pode agir agora? (devolve verdadeiro/falso e o motivo quando nao pode)
--[[
	(1.06) FORA DA LUTA: caido (carted), montado no monstro ou no Seikret, viagem, acampamento, conversa - o mod nao
	faz nada (com o "Funcionar sempre" a arma guardada nao para mais o mod; montado no monstro ele apertava o Espaco).
	"retalhar" (cHagitori) conta so para o guardar arma forcado.
]]
local PREFIXOS_FORA = { "cDie", "cPorter", "cBattleRide", "cFastTravel", "cTempTent", "cSimpleTalk", "cLobby", "cGetIn", "cGetOut" };
n78.fora_da_luta = function(nome, com_retalhar)
	nome = tostring(nome or "");
	for _, prefixo in ipairs(PREFIXOS_FORA) do
		if string.sub(nome, 1, #prefixo) == prefixo then return true; end
	end
	return com_retalhar == true and string.sub(nome, 1, 9) == "cHagitori";
end;

local function pode_defender()
	local cacador = meu_cacador();
	if cacador == nil then return false, "sem cacador"; end

	local chave_perfil, perfil, classe = perfil_da_arma(cacador);
	estado.perfil, estado.chave_perfil = perfil, chave_perfil;
	if perfil == nil then return false, "nao e a Great Sword (" .. tostring(classe) .. ")"; end

	if cacador:call("get_IsWeaponOn") ~= true and not op.funcionar_sempre then return false, "arma guardada: o mod nao faz nada"; end -- (1.05)
	-- (1.05 / 1.06) caido, montado no monstro ou no Seikret, viagem, acampamento, conversa: nada
	if n78.fora_da_luta(estado.acao_nome_ultimo) then
		return false, "caido / montado / fora da luta: o mod nao faz nada";
	end

	return true, "";
end

local function marcar(acao)
	if #campos_da_acao(acao) > 0 then teclas_agora[acao] = true; end
end

--[[
	TOQUE GRAVADO: reproduz a gravacao do Espaco quadro a quadro.
	  - exclusivo (esquiva): nada mais e apertado enquanto toca;
	  - junto (Power Guard): toca por cima da guarda + especial que estao segurados.
]]
local toque = { quadro = nil, exclusivo = true, nome = "esquiva" };

-- (0.34) "nome": qual gravacao tocar ("esquiva" = Espaco, padrao; "m5" = M5 do Iai)
local function comecar_toque(exclusivo, nome)
	nome = nome or "esquiva";
	if toque.quadro == nil and #gravacao(nome) > 0 then
		toque.quadro = 1;
		toque.exclusivo = exclusivo;
		toque.nome = nome;
		return true;
	end
	return false;
end

local NOME_NIVEL = NOME_ACAO;

-- posicao de uma defesa na lista de prioridade do perfil
local function posicao_no_perfil(perfil, acao)
	for i, nome in ipairs(perfil.niveis) do
		if nome == acao then return i; end
	end
	return nil;
end

-- (0.31) monstros com ataques de arena inteira que nem o Guard Up segura (pesquisa: Game8)
local IMBLOQUEAVEIS = { "zoh shia", "jin dahaad", "omega" };

local function monstro_imbloqueavel(nome)
	local texto = string.lower(tostring(nome or ""));
	for _, parte in ipairs(IMBLOQUEAVEIS) do
		if string.find(texto, parte, 1, true) then return true; end
	end
	return false;
end

-- golpe que o jogo marca como "especial" (2 impossivel, 3 e 4 guarda forte)
local function golpe_especial(p)
	return p.guarda == 2 or p.guarda == 3 or p.guarda == 4;
end

-- (0.31) maior nivel que o aprendizado pode alcancar nesta arma e neste monstro
local function teto_do_aprendizado(perfil, nome_monstro)
	local teto = perfil.nivel_maximo_aprendido or #perfil.niveis;
	if perfil.teto_com_guard_up and not monstro_imbloqueavel(nome_monstro) then
		teto = math.min(teto, perfil.teto_com_guard_up);
	end
	return teto;
end

local function nivel_inicial(p, m, perfil)
	local de_lado = p.guarda ~= 1 and m.angulo ~= nil and m.angulo > op.angulo_frontal;

	if golpe_especial(p) then
		local guarda = posicao_no_perfil(perfil, perfil.especial or "guarda"); -- (1.42) Great Sword: Tackle
		if guarda ~= nil and not de_lado and not monstro_imbloqueavel(m.nome) then
			-- com Guard Up: e so segurar a guarda
			return guarda;
		end
		local forte = perfil.forte and posicao_no_perfil(perfil, perfil.forte);
		if forte then return forte; end
	end

	-- golpe de lado/tras: pula as defesas que so protegem de frente
	if p.guarda ~= 1 and m.angulo ~= nil and m.angulo > op.angulo_frontal then
		for i, nome in ipairs(perfil.niveis) do
			if not perfil.so_de_frente[nome] then return i; end
		end
	end

	return 1;
end

-- primeiro nivel disponivel a partir de "nivel" (pula as defesas desligadas no menu)
local function nivel_disponivel(nivel, perfil)
	for n = nivel, #perfil.niveis do
		local opcao = perfil.desligavel[perfil.niveis[n]];
		if opcao == nil or op[opcao] then return n; end
	end
	return nil;
end

-- chave do golpe no aprendizado das defesas: arma, monstro e animacao que previu o golpe
local function chave_do_golpe(chave_perfil, m, p)
	return chave_perfil .. ":" .. m.variante .. ":" .. tostring(p.origem); -- (0.49) por variante
end

local function escolher_defesa(p, m, chave_perfil, perfil)
	local nivel = nivel_inicial(p, m, perfil);
	local aprendido = defesas_aprendidas[chave_do_golpe(chave_perfil, m, p)] or 1;
	if p.geometria then aprendido = 1; end -- (1.39) geometria: sempre a defesa inicial
	local teto = teto_do_aprendizado(perfil, m.nome);
	if aprendido > teto then aprendido = teto; end
	if aprendido > nivel then nivel = aprendido; end
	if nivel > teto and nivel_inicial(p, m, perfil) <= teto then nivel = teto; end
	-- (1.00) defesa desligada no menu (ex.: esquiva desligada): a de cima; se nao houver, a de baixo
	local disponivel = nivel_disponivel(nivel, perfil);
	if disponivel ~= nil then return disponivel; end
	for n = nivel - 1, 1, -1 do
		local opcao = perfil.desligavel[perfil.niveis[n]];
		if opcao == nil or op[opcao] then return n; end
	end
	return nil;
end

--[[
	(0.35) HISTORICO DAS DEFESAS: as ultimas 8 (relatorio): a sua acao antes do aperto e 0,25s depois
	(se ficou igual, o jogo ignorou) e o resultado.
]]
local function anotar_defesa(p, defesa, falta)
	if p.diag ~= nil then return; end
	local d = { defesa = defesa, ms = math.floor(falta * 1000 + 0.5), antes = estado.acao_nome_ultimo or "?",
		em = os.clock(), depois = nil, resultado = "..." };
	p.diag = d;
	estado.historico = estado.historico or {};
	table.insert(estado.historico, 1, d);
	if #estado.historico > 8 then table.remove(estado.historico); end

	-- (0.84) com quanto tempo de aviso o golpe foi previsto
	if p.criado_em ~= nil then d.aviso_ms = math.floor((p.tempo - p.criado_em) * 1000 + 0.5); end
	-- (1.00) o modo de cada defesa (forcado / legitimo)
	d.dist = p.dist_d and arredondar(p.dist_d, 1) or nil; -- (1.06) distancia do monstro e para onde ele olhava
	d.virado = p.vir_d and math.floor(p.vir_d + 0.5) or nil;
	d.modo = (defesa == "tackle" and op.tackle_modo) or (defesa == "esquiva" and op.esquiva_modo) or nil;
	if defesa == "tackle" and p.troca_carga then d.modo = tostring(d.modo) .. (p.troca_no_tackle and " no lugar da esquiva (no Tackle)" or " no lugar da esquiva (carga)"); end -- (1.04 / 1.08)
	if estado.arma_guardada_agora and d.modo ~= nil then d.modo = d.modo .. " (arma guardada)"; end -- (1.05)

	-- (0.44) relatorio automatico: guarda tambem a arma, o golpe e a hora
	d.arma, d.golpe = estado.chave_perfil, p.chave;
	local ok_hora, hora = pcall(os.date, "%H:%M:%S");
	d.hora = ok_hora and hora or nil;
	estado.defesas_sessao = estado.defesas_sessao or {};
	estado.defesas_sessao[#estado.defesas_sessao + 1] = d;
	if #estado.defesas_sessao > 3000 then table.remove(estado.defesas_sessao, 1); end
end

--[[
	(1.00) TACKLE
	  - FORCADO: pedido direto ao jogo (cTackle) por cima de qualquer acao, de novo a cada 0,12s ate sair.
	  - LEGITIMO: so durante a carga do Charged / Strong / True Charged Slash (wiki do Monster Hunter, Wilds:
	    ali o jogo aceita o Tackle a qualquer momento). No Wide Slash e depois da esquiva o jogo so aceita a
	    partir de um quadro que o mod nao sabe - um pedido antes cortaria o golpe. Fora da carga: esquiva.
]]
local function tackle_aceito()
	local atual = estado.acao_nome_ultimo or "";
	if string.find(atual, "Tackle", 1, true) ~= nil then return true; end
	if estado.acao_cat_ultimo == 2 and string.find(atual, "Charge", 1, true) ~= nil then return true; end
	return false;
end

local function executar_tackle(p)
	local atual = estado.acao_nome_ultimo or "";
	if string.find(atual, "Tackle", 1, true) ~= nil then return; end -- ja no Tackle
	if estado.arma_guardada_agora then return "indisponivel", "arma guardada"; end -- (1.05)
	if n78.acao_de("tackle") == nil then return "indisponivel", "o jogo nao aceita o Tackle pedido"; end
	if op.tackle_modo == "legitimo" and not tackle_aceito() then return "indisponivel", "fora da carga (Tackle legitimo)"; end
	n78.forcar_uma_vez(p, "tackle", "Tackle");
end

--[[
	(1.00) ESQUIVA
	  - LEGITIMA: aperta o botao de esquiva (o toque gravado do Espaco); o jogo decide quando ela sai, como
	    se fosse voce - nunca por cima de outra acao;
	  - FORCADA: pedido direto ao jogo na hora; se o jogo nao tiver a acao, aperta o botao.
]]
local function fazer_esquiva()
	if os.clock() - (estado.esquiva_feita_em or -100) <= 0.15 then return; end
	-- (1.05) com a arma guardada ("Funcionar sempre"), a esquiva da arma guardada (cDodge 0,23)
	local tipo_e = estado.arma_guardada_agora and "esquiva_guardada" or "esquiva";
	if op.esquiva_modo == "forcada" and n78.forcar(tipo_e, tipo_e == "esquiva" and "esquiva" or "esquiva (arma guardada)") then
		estado.esquiva_feita_em = os.clock();
		return;
	end
	estado.esquiva_feita_em = os.clock();
	if not comecar_toque(true, "esquiva") and toque.quadro == nil then marcar("esquiva"); end
end

-- (1.00) a sua esquiva (ou o Tackle) ja deixa voce invencivel ate depois do golpe? Entao nada por cima
local function invencivel_no_golpe(p, momento)
	local inv = n78.invencibilidade or {};
	return inv.desde ~= nil and inv.ate ~= nil and inv.desde <= momento and inv.ate >= p.tempo + 0.03;
end

local function decidir_botoes()
	local momento = agora();
	if not op.ligado then estado.motivo_parado = "desligado"; return; end

	local pode, motivo = pode_defender();
	estado.motivo_parado = motivo;
	if not pode then return; end
	local perfil, chave_perfil = estado.perfil, estado.chave_perfil;
	-- (1.04) voce esta carregando (Charged / Strong / True Charged Slash)? Ali a esquiva legitima nao sai
	local atual_c = estado.acao_nome_ultimo or "";
	local carregando_agora = estado.acao_cat_ultimo == 2 and string.find(atual_c, "Charge", 1, true) ~= nil
		and string.find(atual_c, "Tackle", 1, true) == nil;
	-- (1.08) no Tackle a esquiva legitima tambem nao sai (lutas 1.07: 14 vezes, nenhuma ajudou) e ele ja segura o golpe
	local no_tackle_agora = estado.acao_cat_ultimo == 2 and string.find(atual_c, "Tackle", 1, true) ~= nil;
	local guardada_agora = estado.arma_guardada_agora == true; -- (1.05) "Funcionar sempre" com a arma guardada

	-- quantos segundos antes do impacto cada defesa comeca
	local antes = {};
	for acao, opcao in pairs(perfil.antecedencia) do antes[acao] = (op[opcao] or 0) / 1000; end
	-- (1.27) invencibilidade maior (Evade Window, manto, bolhas...): a esquiva sai mais cedo
	antes.esquiva = antes.esquiva + n78.extra_inv(0, 0.2);
	local depois = op.segurar_depois_ms / 1000;
	local janela_decisao = 1.0;
	for _, t_a in pairs(antes) do
		if t_a + 0.15 > janela_decisao then janela_decisao = t_a + 0.15; end
	end
	local vai_esquivar = false;

	for _, m in pairs(monstros) do
		for _, p in ipairs(m.previstos) do
			local falta = p.tempo - momento;

			-- MULTIPLAYER (0.25): golpe que nunca chegou em voce desta distancia: nao defende
			local longe = op.checar_distancia and m.distancia ~= nil and (p.dist_max or 0) > 0
				and m.distancia > p.dist_max + op.margem_distancia;
			-- (0.52) com outros jogadores, golpe que NUNCA acertou voce nao e defendido (a geometria e contra o seu corpo)
			if (estado.jogadores or 1) > 1 and (p.dist_max or 0) <= 0 and not p.geometria then longe = true; end
			--[[
				(1.06) DE ONDE ESTE GOLPE JA ACERTOU VOCE (comeco da animacao): voce mais longe que todas as vezes
				(+4 m, depois de 3 vezes) ou o monstro virado para outro lado (+40 graus, depois de 5 vezes) - o golpe
				nao e para voce: nao defende. Se ele vier mesmo, a geometria (a area chegando no seu corpo) defende.
			]]
			if not longe and not p.geometria and op.checar_distancia then
				if (p.ini_n or 0) >= 3 and p.dist_ini_agora ~= nil and p.dist_ini_agora > (p.dist_ini_max or 0) + 4 then
					longe, p.filtro = true, "longe";
				elseif (p.ini_n or 0) >= 5 and p.vir_agora ~= nil and p.vir_min ~= nil
					and (p.vir_agora < p.vir_min - 40 or p.vir_agora > p.vir_max + 40) then
					longe, p.filtro = true, "monstro virado para outro lado";
				end
			end
			-- (1.06) arma guardada ("Funcionar sempre") e 10 m ou mais do monstro: so a geometria
			if not longe and not p.geometria and guardada_agora and m.distancia ~= nil and m.distancia >= 10 then
				longe, p.filtro = true, "arma guardada e longe";
			end
			if longe and p.filtro ~= nil and not p.filtro_contado and falta <= janela_decisao and p.nivel == nil then
				p.filtro_contado = true;
				estado.filtrados = estado.filtrados or {};
				estado.filtrados[p.filtro] = (estado.filtrados[p.filtro] or 0) + 1;
			end

			-- (1.07) a barra de previsao nao mostra golpe que nao e para voce (o ja decidido continua: ele vai ser defendido)
			p.longe = longe and p.nivel == nil;

			-- a defesa e escolhida quando o golpe entra na janela e fica fixa ate o impacto
			if p.nivel == nil and falta <= janela_decisao and not longe and not (op.tenho_earplugs and p.rugido) then -- (1.05) earplugs
				p.nivel = escolher_defesa(p, m, chave_perfil, perfil);
				p.defesa = p.nivel and perfil.niveis[p.nivel] or nil;
				p.perfil = chave_perfil;
				p.chave = chave_do_golpe(chave_perfil, m, p);
				p.estado_pg = {};
				if p.defesa ~= nil then
					estado.ultima_decisao = string.format("%s em %s (nivel %d, angulo %s)",
						NOME_NIVEL[p.defesa], tostring(p.origem), p.nivel,
						m.angulo and string.format("%.0f", m.angulo) or "?");
				end
			end

			--[[
				(1.04) A ESQUIVA LEGITIMA NAO SAI NA CARGA (o jogo nao deixa; nas lutas 1.02 falhou todas as vezes ali).
				Com voce carregando, o golpe que iria para a esquiva (de lado / tras, ou aprendido como esquiva) vai para
				o Tackle - so neste golpe e so enquanto voce carrega: se a carga acabar antes de a defesa sair, volta
				para a esquiva. O aprendizado nao muda (o Tackle aqui e reserva).
			]]
			if p.diag == nil and not p.coberto and p.perfil == chave_perfil then
				-- (1.05) FUNCIONAR SEMPRE com a arma guardada: sem Tackle (ele precisa da arma na mao) - esquiva no
				-- lugar, so neste golpe (o aprendizado nao muda); se voce sacar a arma antes, volta para o Tackle
				if guardada_agora and p.defesa == "tackle" then
					p.defesa, p.guardada, p.sem_combo_g = op.esquivar and "esquiva" or nil, true, p.sem_combo;
					p.sem_combo, p.troca_carga = true, false;
				elseif p.guardada and not guardada_agora then
					p.defesa, p.guardada, p.sem_combo = "tackle", false, p.sem_combo_g;
				end
				if p.defesa == "esquiva" and op.esquiva_modo == "legitima" and (carregando_agora or no_tackle_agora) then
					p.defesa, p.troca_carga, p.sem_combo_antes, p.sem_combo = "tackle", true, p.sem_combo, true;
					p.angulo_troca, p.troca_no_tackle = m.angulo, no_tackle_agora; -- (1.08)
					estado.ultima_decisao = string.format("esquiva legitima nao sai %s -> Tackle em %s (angulo %s)", no_tackle_agora and "no Tackle" or "na carga",
						tostring(p.origem), m.angulo and string.format("%.0f", m.angulo) or "?");
				elseif p.troca_carga and not (carregando_agora or no_tackle_agora) then
					p.defesa, p.troca_carga, p.sem_combo = "esquiva", false, p.sem_combo_antes;
				end
			end

			-- (1.05) TENHO EARPLUGS: o rugido nao faz nada em voce - nenhuma defesa nele (vale tambem se ele foi marcado depois)
			if op.tenho_earplugs and p.rugido and falta <= janela_decisao then
				if not p.rugido_contado then
					p.rugido_contado = true;
					estado.rugidos_ignorados = (estado.rugidos_ignorados or 0) + 1;
				end
				if p.diag == nil then p.defesa = nil; end
			end

			local defesa = p.defesa;
			p.dist_d, p.vir_d = m.distancia, m.virado; -- (1.06) para o historico
			if p.perfil ~= nil and p.perfil ~= chave_perfil then
				-- golpe decidido com outra arma (voce trocou de arma no meio): ignora
			elseif defesa ~= nil and falta <= (antes[defesa] or 0) and invencivel_no_golpe(p, momento) then
				-- (1.00) voce ja esta invencivel ate depois do golpe: nada por cima
				if not p.coberto then
					p.coberto = true;
					p.sem_combo = true; -- o mod nao agiu: o resultado deste golpe nao muda o aprendizado
					estado.cobertos_pela_esquiva = (estado.cobertos_pela_esquiva or 0) + 1;
				end
			elseif defesa == "esquiva" then
				-- um toque, 0,1s a partir do 1o quadro na janela (o golpe previsto em cima da hora tambem)
				if not p.esquiva_feita and falta <= antes.esquiva and falta > -0.03 then
					p.esquiva_ini = p.esquiva_ini or momento;
					if momento - p.esquiva_ini <= 0.1 then
						vai_esquivar = true;
						anotar_defesa(p, "esquiva", falta);
					end
				end
			elseif defesa == "tackle" and falta <= antes.tackle and falta >= -depois then
				anotar_defesa(p, "tackle", falta);
				local resultado, motivo_t = executar_tackle(p);
				if resultado == "indisponivel" then
					-- o Tackle nao sai agora: esquiva no lugar, so neste golpe (nao muda o aprendizado)
					if p.diag ~= nil then p.diag.resultado = "nao deu (" .. tostring(motivo_t or "?") .. ")"; end
					p.diag = nil;
					if op.esquivar then
						p.defesa, p.sem_combo, p.estado_pg = "esquiva", true, {};
						estado.ultima_decisao = "Tackle indisponivel agora (" .. tostring(motivo_t) .. ") -> esquiva";
					else
						p.defesa = nil;
						estado.ultima_decisao = "Tackle indisponivel agora (" .. tostring(motivo_t) .. ") e a esquiva esta desligada";
					end
				end
			end
		end
	end

	-- esquiva: solta o resto (senao o jogo pode fazer outra coisa com o Espaco)
	if vai_esquivar then
		teclas_agora = {};
		fazer_esquiva();
	end
end

-- tudo o que foi aprendido das defesas (um lugar so para salvar)
n78.salvar_defesas = function()
	json.dump_file("aviso_gs_defesas.json", { golpes = defesas_aprendidas, falhas_seguidas = n78.falhas_seguidas });
end;

-- (1.37) a defesa comecou com menos da metade do tempo dela: a falha e falta de tempo, nao a defesa errada
n78.defesa_tarde = function(v)
	local perfil_t = PERFIS[v.perfil or "grande"];
	local opcao = perfil_t and perfil_t.antecedencia and perfil_t.antecedencia[v.defesa];
	local ms = v.diag and tonumber(v.diag.ms);
	if opcao == nil or ms == nil or (op[opcao] or 0) <= 0 then return false; end
	return ms < op[opcao] * 0.5;
end;

--[[
	CONFERENCIA (0,3s depois do golpe):
	  - Tackle: deu certo se o personagem NAO entrou em animacao de dano (o Tackle sempre perde vida);
	  - esquiva: deu certo se o jogo nao disse que o golpe acertou voce.
	Falhou: o golpe sobe para a esquiva depois de 2 falhas seguidas (um acerto zera a conta). Nao mudam o
	aprendizado: a esquiva de reserva, os golpes da geometria e a defesa que comecou tarde.
]]
local function conferir_defesas()
	local agora_lua = os.clock();
	local restantes = {};
	local mudou = false;

	for _, v in ipairs(verificacoes_defesa) do
		if agora_lua - v.em < 0.3 then
			restantes[#restantes + 1] = v;
		else
			local deu_certo;
			if v.defesa == "tackle" then
				deu_certo = (estado.reacao_dano_em or -100) < v.em - 0.05;
			else
				deu_certo = (estado.levou_dano_em or -100) < v.em - 0.05;
			end
			local nome_def = NOME_NIVEL[v.defesa] or tostring(v.defesa);
			local falha_txt = (v.defesa == "tackle") and "CAIU (o Tackle nao segurou)" or "LEVOU DANO";
			-- (1.04) TESTE (sai quando responder): o Tackle no lugar da esquiva, na carga - de lado / tras ele segura?
			if v.troca_carga and v.defesa == "tackle" and v.diag ~= nil then -- (1.09) so o Tackle que saiu
				local tc = estado.tackle_carga or { lado_ok = 0, lado_caiu = 0, frente_ok = 0, frente_caiu = 0, angulos = {} };
				estado.tackle_carga = tc;
				local de_lado = (v.angulo or 0) > op.angulo_frontal;
				local chave_tc = (de_lado and "lado_" or "frente_") .. (deu_certo and "ok" or "caiu");
				tc[chave_tc] = tc[chave_tc] + 1;
				if de_lado then
					tc.angulos[#tc.angulos + 1] = string.format("%.0f%s", v.angulo or 0, deu_certo and "" or "x");
					if #tc.angulos > 20 then table.remove(tc.angulos, 1); end
				end
			end
			if v.diag == nil and not v.sem_combo then
				-- (1.09) a defesa nem saiu (o golpe chegou antes da hora dela, ou o mod estava parado: M4, arma guardada):
				-- nao e falha nem acerto da defesa - o aprendizado nao muda
				estado.sem_defesa_feita = (estado.sem_defesa_feita or 0) + 1;
				estado.ultimo_resultado = "golpe chegou sem a defesa ter saido (" .. v.chave .. ") - aprendizado nao muda";
			elseif deu_certo then
				estado.ultimo_resultado = "defendeu com " .. nome_def .. " (" .. v.chave .. ")";
				if n78.falhas_seguidas[v.chave] ~= nil then n78.falhas_seguidas[v.chave] = nil; mudou = true; end
				if v.diag ~= nil then v.diag.resultado = (v.defesa == "tackle") and "OK (nao caiu)" or "OK (sem dano)"; end
			elseif v.sem_combo then
				if v.diag ~= nil then v.diag.resultado = falha_txt; end
				estado.ultimo_resultado = "FALHOU com " .. (v.troca_carga and "o Tackle no lugar da esquiva (carga)" or "a esquiva de reserva")
				.. " (" .. v.chave .. ") - aprendizado nao muda";
			elseif v.geometria then
				if v.diag ~= nil then v.diag.resultado = falha_txt .. " (geometria)"; end
				estado.ultimo_resultado = "FALHOU com " .. nome_def .. " na geometria (" .. v.chave .. ") - aprendizado nao muda";
			elseif n78.defesa_tarde(v) then
				if v.diag ~= nil then v.diag.resultado = falha_txt .. " (comecou tarde)"; end
				estado.defesas_tarde = (estado.defesas_tarde or 0) + 1;
				estado.ultimo_resultado = "FALHOU com " .. nome_def .. " que comecou tarde (" .. v.chave .. ") - aprendizado nao muda";
			else
				if v.diag ~= nil then v.diag.resultado = falha_txt; end
				local perfil_v = PERFIS[v.perfil] or PERFIS.grande;
				local proximo = math.min((v.nivel or 1) + 1, teto_do_aprendizado(perfil_v, v.monstro));
				local seguidas = (n78.falhas_seguidas[v.chave] or 0) + 1;
				if seguidas < (perfil_v.falhas_para_subir or 1) then
					n78.falhas_seguidas[v.chave] = seguidas;
					mudou = true;
					estado.ultimo_resultado = string.format("FALHOU com %s (%s) - falha %d de %d para mudar", nome_def, v.chave,
						seguidas, perfil_v.falhas_para_subir);
				else
					n78.falhas_seguidas[v.chave] = nil;
					if (defesas_aprendidas[v.chave] or 1) < proximo then
						defesas_aprendidas[v.chave] = proximo;
						mudou = true;
					end
					estado.ultimo_resultado = "FALHOU com " .. nome_def .. " (" .. v.chave .. ") -> proxima vez: "
						.. tostring(NOME_NIVEL[perfil_v.niveis[proximo]]);
				end
			end
		end
	end

	verificacoes_defesa = restantes;
	if mudou then n78.salvar_defesas(); end
end

--[[
	(1.03) M4 = PRIORIDADE 0 (como no mod antigo, 0.49): o M4 guarda a arma. Apertou o M4 (comando 26 do jogo, das
	suas gravacoes no mod antigo), o mod para TUDO na hora - Tackle, esquiva, toque em andamento e soltar automatico -
	e fica parado ate "m4_pausa_ms" (1,5s) depois de voce soltar. O mod nunca escreve no comando 26.
]]
n78.comandos_m4 = { 26 };
n78.m4_apertado = function()
	conferir_cache();
	local apertado = false;
	for _, entrada_jogador in ipairs(cache_escrita.entradas or {}) do
		pcall(function()
			local teclas = entrada_jogador:get_field("_Keys");
			for _, n in ipairs(n78.comandos_m4) do
				local tecla = teclas and teclas:get_element(n);
				if tecla ~= nil and (tecla:get_field("_On") == true or tecla:get_field("_OnTrigger") == true) then apertado = true; end
			end
		end);
	end
	return apertado;
end;

--[[
	(1.05) GUARDAR ARMA FORCADO (opcao no menu): apertou o M4 com a arma na mao -> o mod pede ao jogo a acao de guardar
	a arma (cWpMoveOff, a do seu M4 correndo; aprendida das suas acoes) na hora, por cima de qualquer animacao. Se o
	jogo ja comecou a guardar, nao pede.
	(1.06) No maximo 2 pedidos por aperto do M4 (antes repetia a cada 0,12s com o M4 segurado: no fim da quest o jogo
	nao deixa guardar e o personagem ficava duro, com passos travados para frente). Nada no fim da quest / troca de
	cena, caido, montado, retalhando ou conversando.
]]
n78.guardar_forcado_quadro = function(m4, m4_novo, arma_guardada)
	if not op.guardar_forcado or not op.ligado then estado.guardar_ate = nil; return; end
	local momento = os.clock();
	local atual = estado.acao_nome_ultimo or "";
	local especial = (estado.parar_monstros_ate or 0) > momento or n78.fora_da_luta(atual, true);
	if m4_novo and not arma_guardada and not especial then
		estado.guardar_ate, estado.guardar_tentou_em, estado.guardar_tentativas = momento + 0.5, -100, 0;
		estado.guardar_pedidos = (estado.guardar_pedidos or 0) + 1;
	end
	if estado.guardar_ate == nil then return; end
	local guardando = string.sub(atual, 1, 3) == "cWp" and string.find(atual, "Off", 1, true) ~= nil;
	if arma_guardada or guardando or especial or momento > estado.guardar_ate then
		local saiu = arma_guardada or guardando;
		if saiu then estado.guardar_feitos = (estado.guardar_feitos or 0) + 1; end
		estado.guardar_ate = nil;
		return;
	end
	if (estado.guardar_tentativas or 0) < 2 and momento - (estado.guardar_tentou_em or -100) >= 0.15 then
		estado.guardar_tentou_em = momento;
		estado.guardar_tentativas = (estado.guardar_tentativas or 0) + 1;
		if n78.forcar("guardar", "guardar arma") then estado.guardar_forcados = (estado.guardar_forcados or 0) + 1; end
	end
end;

local function planejar_defesa()
	teclas_agora = {};
	pcall(conferir_defesas);

	-- (1.03) M4 = prioridade 0: apertou, o mod para tudo ate 1,5s depois de soltar
	local m4 = n78.m4_apertado();
	local m4_novo = m4 and not estado.m4_antes; -- (1.05)
	if m4_novo then estado.m4_vezes = (estado.m4_vezes or 0) + 1; end
	estado.m4_antes = m4;
	if m4 then estado.m4_ate = os.clock() + (op.m4_pausa_ms or 1500) / 1000; end
	-- (pausa do M4: calculada depois de ver se a arma esta guardada)

	--[[
		(0.81) REGRA: com a arma guardada o mod nao faz NADA - nenhum botao apertado, nenhuma trava e nenhum toque
		gravado continua (ele so continua lendo o jogo e aprendendo). Desligado no menu: o mesmo.
		(1.05) Excecao: a opcao "Funcionar sempre" (desligada no comeco) - ai o mod age tambem com a arma guardada
		(so esquiva; montado no Seikret, viagem, acampamento e conversa continuam sem nada).
	]]
	local arma_guardada = false;
	pcall(function()
		local cacador_g = meu_cacador();
		arma_guardada = cacador_g ~= nil and cacador_g:call("get_IsWeaponOn") ~= true;
	end);
	estado.arma_guardada_agora = arma_guardada; -- (1.05)
	-- (1.05) guardar arma forcado: o M4 com a arma na mao guarda a arma na hora (vale mesmo na pausa do M4)
	pcall(n78.guardar_forcado_quadro, m4, m4_novo, arma_guardada);
	-- (1.05) com "Funcionar sempre" e a arma ja guardada, o M4 (correr) nao para o mod: a prioridade dele e guardar a arma
	local pausa_m4 = estado.m4_ate ~= nil and os.clock() < estado.m4_ate and not (op.funcionar_sempre and arma_guardada);
	local parar_guardada = arma_guardada and not op.funcionar_sempre; -- (1.05) "Funcionar sempre"
	-- (1.06) fim da quest / troca de cena: nada (nao ha monstro; o jogo pode estar numa animacao dele)
	local fim_quest = (estado.parar_monstros_ate or 0) > os.clock();
	if parar_guardada or not op.ligado or pausa_m4 or fim_quest then
		toque.quadro = nil;
		n78.soltura_parar();
		if pausa_m4 then
			estado.motivo_parado = string.format("M4 (guardar a arma): prioridade 0 - parado ate %.1fs depois de soltar", (op.m4_pausa_ms or 1500) / 1000);
		else
			estado.motivo_parado = (parar_guardada and "arma guardada: o mod nao faz nada") or (fim_quest and "fim da quest / troca de cena") or "desligado";
		end
		preparar_escrita();
		return;
	end

	decidir_botoes();
	pcall(n78.soltar_auto_quadro); -- (1.03) soltar automatico (depois da defesa: sobreviver primeiro)

	-- toque gravado em andamento: um quadro da gravacao por quadro do jogo
	if toque.quadro ~= nil then
		local quadros = gravacao(toque.nome);
		if toque.quadro > #quadros then
			toque.quadro = nil;
		else
			if toque.exclusivo then teclas_agora = {}; end
			marcar("toque:" .. (toque.nome or "esquiva") .. ":" .. toque.quadro);
			toque.quadro = toque.quadro + 1;
		end
	end

	preparar_escrita();
end


-- =====================================================================================
-- ACOMPANHAMENTO A CADA QUADRO
-- =====================================================================================


local function acompanhar()
	local momento = agora();
	pcall(n78.vigiar_troca_de_cena); -- (0.78)
	pcall(n78.processar_ativacoes);  -- (0.78)
	if estado.n82 ~= nil then pcall(estado.n82.processar); end -- (0.82)
	estado.jogadores = jogadores_na_cacada(); -- (0.52) usado no aprendizado (contado a cada 2s)
	local cacador = meu_cacador();
	local objeto_cacador = cacador and objeto_de_jogo(cacador);
	local cx, cy, cz;

	--[[
		(0.34) DANO PELA VIDA: na 0.33 a espada longa marcou 14 golpes como "falhou" e o
		Foresight virou Iai neles. O mod achava que voce levou dano quando o cacador entrava
		numa animacao do "banco 14", que talvez nao seja so de dano. Agora, se a vida do
		cacador puder ser lida, "levou dano" = a vida caiu.
	]]
	if cacador ~= nil then
		local ok_vida, vida = pcall(function()
			return cacador:call("get_HunterHealth"):call("get_HealthMgr"):call("get_Health");
		end);
		vida = ok_vida and tonumber(vida) or nil;
		if vida ~= nil then
			estado.vida_lida = true;
			-- (1.25) perda de vida sem contato de golpe em voce (veneno, fogo, efeito do monstro) nao e golpe
			estado.vida_maior = math.max(estado.vida_maior or 0, vida);
			-- (1.26) com o aviso do jogo (evHit_Damage) so ele diz se houve golpe; sem ele, o contato e o impacto
			local jogo_avisa = next(estado.golpes_jogo or {}) ~= nil; -- (1.29) o aviso ja chegou nesta sessao
			local golpe_recente = agora() - (estado.golpe_jogo_em or -100) <= 0.5
				or (not jogo_avisa and agora() - math.max(estado.contato_em_mim_em or -100, estado.ultimo_impacto_em or -100) <= 0.5);
			-- (1.26) golpe que acertou sem tirar vida (escudo, skill): anota e mostra na lista de danos
			local gp = estado.golpe_jogo_pendente;
			if gp ~= nil and os.clock() - gp.em > 0.3 then
				estado.golpe_jogo_pendente = nil;
				if gp.vida ~= nil and vida >= gp.vida - 0.5 then
					estado.golpes_sem_vida = (estado.golpes_sem_vida or 0) + 1;
					estado.danos_log = estado.danos_log or {};
					table.insert(estado.danos_log, 1, string.format("%s - GOLPE SEM PERDER VIDA (escudo / skill) - vida %.0f - sua animacao %s - ultima decisao: %s",
						os.date("%H:%M:%S"), vida, tostring(estado.acao_nome_ultimo), tostring(estado.ultima_decisao)));
					if #estado.danos_log > 60 then table.remove(estado.danos_log); end
				end
			end
			local limite_efeito = math.max(2.5, (estado.vida_maior or 150) * 0.08);
			if estado.vida_anterior ~= nil and vida < estado.vida_anterior - 0.5 and not golpe_recente
				and vida >= estado.vida_anterior - limite_efeito then
				estado.danos_pequenos = (estado.danos_pequenos or 0) + 1;
			elseif estado.vida_anterior ~= nil and vida < estado.vida_anterior - 0.5 then
				-- (1.26) o jogo ja marcou o golpe: mantem a hora do golpe (a vida cai um quadro depois)
				-- (1.41) com o aviso do jogo funcionando, perda de vida sem o "acertou" e dano na guarda / efeito, nao golpe
				local sem_golpe_jogo = jogo_avisa and not golpe_recente;
				if sem_golpe_jogo then
					estado.danos_na_guarda = (estado.danos_na_guarda or 0) + 1;
				elseif agora() - (estado.golpe_jogo_em or -100) > 0.5 then
					estado.levou_dano_em = os.clock();
				end
				-- (1.06) todos os danos, para achar onde voce morreu
				estado.danos_log = estado.danos_log or {};
				table.insert(estado.danos_log, 1, string.format("%s - %svida %.0f -> %.0f - sacada %s - sua animacao %s - mod: %s - ultima decisao: %s",
					os.date("%H:%M:%S"), sem_golpe_jogo and "DANO NA GUARDA / EFEITO (nao e golpe) - " or "", estado.vida_anterior, vida, tostring(cacador:call("get_IsWeaponOn") == true),
					tostring(estado.acao_nome_ultimo), (estado.motivo_parado ~= nil and estado.motivo_parado ~= "") and ("parado (" .. estado.motivo_parado .. ")") or "agindo",
					tostring(estado.ultima_decisao)) .. (function()
						local ok_i, info_i = pcall(n78.info_dano);
						return (ok_i and info_i ~= nil and info_i ~= "") and (" - " .. info_i) or "";
					end)());
				if #estado.danos_log > 60 then table.remove(estado.danos_log); end
			end
			estado.vida_anterior = vida;
		end
	end
	if objeto_cacador ~= nil then cx, cy, cz = posicao(objeto_cacador); end

	-- para onde o cacador esta olhando (vetor "frente", so no chao)
	local frente_x, frente_z = nil, nil;
	if objeto_cacador ~= nil then
		pcall(function()
			local eixo = objeto_cacador:call("get_Transform"):call("get_AxisZ");
			local tamanho = math.sqrt(eixo.x * eixo.x + eixo.z * eixo.z);
			if tamanho > 0.01 then frente_x, frente_z = eixo.x / tamanho, eixo.z / tamanho; end
		end);
	end

	-- quando o cacador entra numa animacao de levar dano (banco 14), anota o momento
	-- (usado para saber se a defesa falhou nas armas sem evento de sucesso)
	if objeto_cacador ~= nil then
		local id_cacador, banco = animacao_de(objeto_cacador);

		local anim_nova = tostring(banco) .. ":" .. tostring(id_cacador);
		estado.anim_cacador = anim_nova;
		-- (0.35) historico: animacao 0,25s depois de cada defesa
		for _, d in ipairs(estado.historico or {}) do
			if d.depois == nil and os.clock() - d.em >= 0.25 then d.depois = estado.acao_nome_ultimo or estado.anim_cacador or "?"; end
		end
		-- (0.34) se a vida do cacador puder ser lida, ela decide (ver abaixo); o banco 14 so
		-- fica como reserva
		if banco == 14 and estado.banco_cacador ~= 14 and not estado.vida_lida then estado.levou_dano_em = os.clock(); end
		estado.banco_cacador = banco;
	end

	-- so anota qual arma voce esta usando (para o menu). Nenhum gancho e ligado aqui.
	if cacador ~= nil then
		pcall(function()
			local arma = cacador:call("get_WeaponHandling");
			pesquisa.arma_tipo = arma and arma:get_type_definition():get_full_name() or nil;
		end);
	end

	for chave, m in pairs(monstros) do
		if momento - m.visto_em > 1 then
			monstros[chave] = nil;
		elseif momento - m.visto_em > 0.25 or m.invalido then
			--[[
				(0.51) o jogo parou de atualizar este monstro (morreu, foi capturado ou a missao
				acabou). O mod continuava chamando funcoes no objeto dele por ate 1 segundo: no
				fim das missoes o registro do REFramework mostrou ~100 erros por segundo disso, e
				o jogo fechou 1 segundo depois. Agora nao chama mais nada nele.
			]]
		else
			--[[
				(0.68) MONSTRO MORTO: le a vida (objeto de dados, nao o corpo do monstro). Vida 0 =
				morto: o mod nao chama mais NADA no corpo dele (posicao, animacao). No fim da luta o
				jogo destroi o corpo, e chamar funcoes nele trava o jogo (log de 18:04:21: posicao e
				animacao chamadas num monstro destruido, e o jogo parou).
			]]
			if m.gerenciador_vida ~= nil then
				local ok_v, vida_m = pcall(function() return m.gerenciador_vida:call("get_Health"); end);
				if ok_v and type(vida_m) == "number" and vida_m <= 0 then m.invalido, m.morto = true, true; end
			end
			local mx, my, mz = nil, nil, nil;
			if not m.invalido then
				mx, my, mz = posicao(m.objeto);
				if mx == nil then m.invalido = true; end -- objeto ja destruido: para na hora
			end
			if m.invalido then
				m.previstos = {}; -- (0.68) e NAO chama a animacao (antes chamava no mesmo quadro)
			else
			m.distancia = distancia(mx, my, mz, cx, cy, cz);
			m.pos = { mx, my, mz }; -- (1.20) alcance da area de ataque

			-- angulo entre para onde o cacador olha e a direcao do monstro (no chao)
			m.angulo = nil;
			if frente_x ~= nil and mx ~= nil and cx ~= nil then
				local dx, dz = mx - cx, mz - cz;
				local tamanho = math.sqrt(dx * dx + dz * dz);
				if tamanho > 0.01 then
					local cosseno = (dx * frente_x + dz * frente_z) / tamanho;
					m.angulo = math.deg(math.acos(math.max(-1, math.min(1, cosseno))));
				end
			end
			-- (1.19) para onde o MONSTRO olha em relacao a voce (0 = de frente para voce, 180 = de costas)
			m.virado = nil;
			if mx ~= nil and cx ~= nil then
				pcall(function()
					local eixo_m = m.objeto:call("get_Transform"):call("get_AxisZ");
					local fx, fz = eixo_m.x, eixo_m.z;
					local tam_f = math.sqrt(fx * fx + fz * fz);
					local vx, vz = cx - mx, cz - mz;
					local tam_v = math.sqrt(vx * vx + vz * vz);
					if tam_f > 0.01 and tam_v > 0.01 then
						local cos_v = (fx * vx + fz * vz) / (tam_f * tam_v);
						m.virado = math.deg(math.acos(math.max(-1, math.min(1, cos_v))));
					end
				end);
			end

			local id, banco, quadro, fim, vel = animacao_de(m.objeto);
			if id ~= nil then
				m.velocidade = tonumber(vel); -- (0.82)
				local quadro_antes = m.quadro; -- (0.78)
				m.quadro, m.fim = quadro or 0, fim or 0;
				local animacao = tostring(banco) .. ":" .. tostring(id);

				--[[
					(0.78) GOLPE REPETIDO: a mesma animacao de ataque comecando de novo (o quadro
					voltou para o inicio). Antes o mod so via animacao NOVA quando o nome mudava, e o
					2o golpe igual seguido nao era previsto. So vale para animacoes que tem golpe
					aprendido (as de andar / parado repetem o tempo todo).
				]]
				local reiniciou = animacao == m.animacao and quadro ~= nil and quadro_antes ~= nil
					and quadro + 5 < quadro_antes and momento - (m.animacao_desde or momento) > 0.3
					and grupos_de(m.variante, animacao) ~= nil;
				if reiniciou then estado.reinicios_vistos = (estado.reinicios_vistos or 0) + 1; end

				if animacao ~= m.animacao or reiniciou then
					m.animacao, m.animacao_desde = animacao, momento;
					-- (0.82) velocidade das animacoes de golpe deste monstro
					if m.velocidade ~= nil and grupos_de(m.variante, animacao) ~= nil then
						estado.velocidades = estado.velocidades or {};
						local v = estado.velocidades[m.variante] or { n = 0, soma = 0, menor = 99, maior = 0 };
						v.n, v.soma = v.n + 1, v.soma + m.velocidade;
						v.menor, v.maior = math.min(v.menor, m.velocidade), math.max(v.maior, m.velocidade);
						estado.velocidades[m.variante] = v;
					end

					m.historico[#m.historico + 1] = { chave = animacao, inicio = momento, dist = m.distancia, virado = m.virado }; -- (1.06) de onde
					while #m.historico > AJUSTES.historico_animacoes do table.remove(m.historico, 1); end

					nova_animacao(m, animacao, momento);
				end
			end

			-- tira avisos que ja passaram
			local restantes = {};
			for _, p in ipairs(m.previstos) do
				if p.tempo > momento - 0.25 then restantes[#restantes + 1] = p; end
			end
			m.previstos = restantes;
			end -- (0.68) fim do "monstro vivo"
		end
	end

	-- salva o aprendizado de vez em quando (nao a cada golpe, para nao pesar)
	-- (1.07) com monstro por perto, a cada 60s (o arquivo tem 1,6 MB e salvar pesa um pouco na tela); sem monstro, 10s
	local intervalo_salvar = next(monstros) ~= nil and 60 or 10;
	if precisa_salvar and momento - salvo_em > intervalo_salvar then
		pcall(salvar_conhecimento);
	end
end


-- =====================================================================================
-- 8. BARRA DE PREVISAO E AVISO DE CARGA
--
-- Uma trilha horizontal com uma linha-alvo na esquerda. Cada impacto previsto e um
-- marcador que anda da direita para a esquerda e chega na linha no momento do impacto.
-- Em cima, o que fazer (cor pelo tipo de golpe). Pouco antes do impacto, pisca "AGORA!".
-- =====================================================================================

-- cores no formato do REFramework (0xAABBGGRR)
local COR = {
	trilha = 0xA0000000,
	alvo = 0xFFFFFFFF,
	sombra = 0xFF000000,
	texto = 0xFFFFFFFF,
	guarda = 0xFF00D7FF,       -- amarelo
	power_guard = 0xFF0080FF,  -- laranja
	impossivel = 0xFF2020FF,   -- vermelho
	agora = 0xFF40FF40         -- verde
};

-- o que a barra mostra: a defesa escolhida para o golpe (ou, antes da escolha, pelo tipo do golpe)
local function estilo_do_golpe(guarda, defesa)
	if defesa == "esquiva" then return "ESQUIVA", COR.impossivel; end
	if guarda == 2 or guarda == 3 or guarda == 4 then return "TACKLE (golpe forte)", COR.power_guard; end
	return "TACKLE", COR.guarda;
end

local function texto_com_sombra(texto, x, y, cor)
	draw.text(texto, x + 1, y + 1, COR.sombra);
	draw.text(texto, x, y, cor);
end

local function desenhar_aviso()
	if not op.ligado or not op.tela_previsao or op.sem_visual then return; end -- (1.00) "Tela de previsao"; (1.05) ajudas visuais

	local momento = agora();
	-- (0.74) a barra mostra sempre 4s (o mod preve golpes ate 4s depois da animacao do monstro)
	local janela = 4.0;
	local antecedencia = op.antecedencia_ms / 1000;

	-- junta os impactos visiveis de todos os monstros cobertos
	local visiveis = {};
	for _, m in pairs(monstros) do
		for _, p in ipairs(m.previstos) do
			local falta = p.tempo - momento;
			if falta <= janela and falta >= -0.15 and not (op.tenho_earplugs and p.rugido) and not p.longe then visiveis[#visiveis + 1] = { falta = falta, guarda = p.guarda, defesa = p.defesa }; end
		end
	end
	-- (0.75) barra de exemplo enquanto a aba "Configurar Barra de previsao" esta aberta
	if estado.barra_exemplo_ate ~= nil and os.clock() < estado.barra_exemplo_ate then
		local ciclo = os.clock() % 4.0;
		visiveis[#visiveis + 1] = { falta = 4.0 - ciclo, guarda = 0 };
		visiveis[#visiveis + 1] = { falta = (6.0 - ciclo) % 4.0, guarda = 2 };
	end
	if #visiveis == 0 and not op.barra_sempre_visivel then return; end -- (0.76)
	table.sort(visiveis, function(a, b) return a.falta < b.falta; end);

	local largura_tela, altura_tela = tamanho_tela();
	local e = altura_tela / 1080 * (op.barra_tamanho or 1); -- (0.75) tamanho ajustavel

	-- (0.75) opacidade: muda so o canal alfa das cores (formato 0xAABBGGRR)
	local opac = math.max(0.1, math.min(1, op.barra_opacidade or 1));
	local function o(cor)
		local alfa = math.floor(cor / 0x1000000);
		return math.floor(alfa * opac) * 0x1000000 + cor % 0x1000000;
	end
	local function texto_o(txt, x, y, cor)
		draw.text(txt, x + 1, y + 1, o(COR.sombra));
		draw.text(txt, x, y, o(cor));
	end

	local largura = 900 * e; -- (0.74) mais larga para caber os 4s (era 420 para 1,2s)
	local x_centro = largura_tela * (op.barra_horizontal or 0.5); -- (0.75) posicao horizontal
	local x0 = x_centro - largura / 2;
	local y0 = altura_tela * op.altura_tela;
	local x_alvo = x0 + 30 * e;
	local x_fim = x0 + largura;

	-- trilha e linha-alvo
	draw.filled_rect(x0, y0, largura, 10 * e, o(COR.trilha));
	draw.filled_rect(x_alvo - 2 * e, y0 - 8 * e, 4 * e, 26 * e, o(COR.alvo));
	-- (0.73) marcas de 1 em 1 segundo (para ler quanto falta)
	for s = 1, math.floor(janela) do
		local xs = x_alvo + (s / janela) * (x_fim - x_alvo);
		draw.filled_rect(xs - 1 * e, y0 + 10 * e, 2 * e, 6 * e, o(COR.alvo));
	end

	-- marcadores
	for _, v in ipairs(visiveis) do
		local _, cor = estilo_do_golpe(v.guarda, v.defesa);
		local fracao = math.max(0, math.min(1, v.falta / janela));
		local x = x_alvo + fracao * (x_fim - x_alvo);
		draw.filled_rect(x - 5 * e, y0 - 6 * e, 10 * e, 22 * e, o(cor));
	end

	-- o que fazer (pelo proximo impacto)
	local proximo = visiveis[1];
	if proximo == nil then return; end -- (0.76) sempre visivel e nenhum golpe vindo: so a trilha
	local texto, cor = estilo_do_golpe(proximo.guarda, proximo.defesa);
	texto_o(texto, x0, y0 - 30 * e, cor);

	-- "AGORA!" pouco antes do impacto
	if proximo.falta <= antecedencia then
		draw.filled_rect(x0, y0 + 16 * e, largura, 22 * e, o(COR.agora));
		texto_o("AGORA!", x_centro - 24, y0 + 19 * e, COR.sombra);
	end
end

--[[
	(1.00) AVISAR CARGA
	O jogo guarda o nivel da carga da Great Sword num numero dentro da arma, mas o nome dele nao e conhecido.
	O mod acha sozinho: enquanto voce carrega (acoes do jogo com "Charge" no nome: cIdleToCharge, cCharge,
	cStrongCharge, cSpiritCharge), ele olha os numeros da arma com "Charge", "Lv" ou "Level" no nome e anota
	como cada um muda. O nivel da carga sobe de 1 em 1, com pelo menos 0,3s entre uma subida e outra, e nao
	desce no meio da carga (so pode voltar depois de 2 subidas: passou da carga). O numero que fizer isso em
	2 cargas de 2s ou mais (e nunca outra coisa) e o nivel da carga; fica salvo nas opcoes. Depois disso,
	cada vez que o nivel sobe aparece "CARGA 1 / 2 / 3" (a 3 e a hora perfeita: SOLTE AGORA) e, se passar,
	"PASSOU DA CARGA". Tudo so leitura.
]]
local carga = { carregando = false, inicio = 0, acao = nil, nivel = nil, maior = nil, subiu_em = -100,
	candidatos = nil, registros = nil, notas = {}, inicios = {}, cargas = 0, cargas_longas = 0, avisos = 0 };
n78.carga = carga;

local TIPOS_SIMPLES = { ["System.Int32"] = true, ["System.UInt32"] = true, ["System.Int16"] = true,
	["System.UInt16"] = true, ["System.Byte"] = true, ["System.SByte"] = true, ["System.Int64"] = true,
	["System.UInt64"] = true, ["System.Single"] = true, ["System.Double"] = true, ["System.Boolean"] = true };

local function nome_de_carga(n)
	local l = string.lower(tostring(n));
	return string.find(l, "charge", 1, true) ~= nil or string.find(l, "lv", 1, true) ~= nil
		or string.find(l, "level", 1, true) ~= nil;
end

-- valor de um numero da arma: "f:_Campo", "m:get_Metodo" ou "s:_Objeto._Campo"
local function ler_candidato(arma, nome)
	if arma == nil then return nil; end
	local tipo_c, resto = string.sub(nome, 1, 1), string.sub(nome, 3);
	local ok, v = pcall(function()
		if tipo_c == "f" then return arma:get_field(resto); end
		if tipo_c == "m" then return arma:call(resto); end
		local sub, campo = string.match(resto, "^([^%.]+)%.(.+)$");
		local obj = sub and arma:get_field(sub);
		return obj and obj:get_field(campo);
	end);
	if not ok then return nil; end
	if type(v) == "boolean" then return v and 1 or 0; end
	return tonumber(v);
end

-- os numeros da arma (e das classes-mae) com "Charge", "Lv" ou "Level" no nome
local function montar_candidatos(arma)
	local lista, vistos = {}, {};
	if arma == nil then return lista; end
	pcall(function()
		local tipo = arma:get_type_definition();
		while tipo ~= nil and #lista < 60 do
			local nome_tipo = tipo:get_full_name();
			if nome_tipo == "System.Object" or nome_tipo == "via.Component" then break; end
			for _, campo in ipairs(tipo:get_fields() or {}) do
				local n = campo:get_name();
				if #lista < 60 and not campo:is_static() and not vistos["f" .. n] and nome_de_carga(n) then
					vistos["f" .. n] = true;
					local ok, v = pcall(campo.get_data, campo, arma);
					if ok and (type(v) == "number" or type(v) == "boolean") then
						lista[#lista + 1] = "f:" .. n;
					elseif ok and type(v) == "userdata" then
						-- um objeto da carga: os numeros dentro dele
						pcall(function()
							for _, c2 in ipairs(v:get_type_definition():get_fields() or {}) do
								if #lista < 60 and not c2:is_static() then
									local ok2, v2 = pcall(c2.get_data, c2, v);
									if ok2 and (type(v2) == "number" or type(v2) == "boolean") then
										lista[#lista + 1] = "s:" .. n .. "." .. c2:get_name();
									end
								end
							end
						end);
					end
				end
			end
			for _, metodo in ipairs(tipo:get_methods() or {}) do
				local n = metodo:get_name();
				if #lista < 60 and type(n) == "string" and not vistos["m" .. n] and string.sub(n, 1, 4) == "get_" and nome_de_carga(n) then
					vistos["m" .. n] = true;
					local simples = false;
					pcall(function()
						local rt = metodo:get_return_type();
						simples = not metodo:is_static() and metodo:get_num_params() == 0
							and (TIPOS_SIMPLES[rt:get_full_name()] == true or (rt:is_value_type() and rt:is_a("System.Enum")));
					end);
					if simples then lista[#lista + 1] = "m:" .. n; end
				end
			end
			tipo = tipo:get_parent_type();
		end
	end);
	return lista;
end

-- fim de uma carga: cada numero que se comportou como o nivel da carga ganha um ponto
local function carga_avaliar(duracao)
	carga.cargas = carga.cargas + 1;
	if duracao < 2.0 then return; end
	carga.cargas_longas = carga.cargas_longas + 1;
	local do_zero = carga.acao == "cCharge" or carga.acao == "cIdleToCharge";
	for nome, r in pairs(carga.registros or {}) do
		local nota = carga.notas[nome] or { sim = 0, nao = 0 };
		carga.notas[nome] = nota;
		if r.ruim then
			nota.nao = nota.nao + 1;
		elseif r.subidas >= 2 then
			nota.sim = nota.sim + 1;
			if do_zero and r.inicial ~= nil then
				carga.inicios[nome] = carga.inicios[nome] or {};
				local lista = carga.inicios[nome];
				lista[#lista + 1] = r.inicial;
			end
		end
	end
	-- escolhe: 2 cargas certas ou mais e nenhuma errada; empate: o nome com "Lv" / "Level"
	local melhor, melhor_pontos = nil, nil;
	for nome, nota in pairs(carga.notas) do
		if nota.sim >= 2 and nota.nao == 0 then
			local l = string.lower(nome);
			local bonus = (string.find(l, "lv", 1, true) or string.find(l, "level", 1, true)) and 0.5 or 0;
			local pontos = nota.sim + bonus;
			if melhor == nil or pontos > melhor_pontos or (pontos == melhor_pontos and nome < melhor) then
				melhor, melhor_pontos = nome, pontos;
			end
		end
	end
	if melhor ~= nil then
		local base = nil;
		for _, v in ipairs(carga.inicios[melhor] or {}) do
			if base == nil or v < base then base = v; end
		end
		op.gs_campo_carga = melhor;
		op.gs_carga_base = base or 0;
		salvar_opcoes();
		estado.mensagem = "Aviso de carga: nivel da carga achado (" .. melhor .. ").";
	end
end

--[[
	(1.03) PASSOU DO PONTO: na Wilds, segurar demais faz o PROPRIO JOGO soltar o golpe sozinho, com a forca da
	carga 2 (GamesRadar e guias da Great Sword). Entao "passou do ponto" e: a carga chegou na 3 e acabou num golpe
	(Slash) com o seu botao de ataque AINDA apertado - quem soltou foi o jogo. O aviso azul aparece logo depois.
	A 1.02 procurava um numero da arma que mudasse depois da carga 3 e achou o "_ChargeContinue", mas ele muda
	quando o botao e solto (por voce ou pelo jogo), 1 ou 2 quadros antes do golpe: o azul aparecia em toda carga 3
	que voce soltava. Esse jeito saiu.
]]

-- a cada quadro: esta carregando? qual o nivel? (e, enquanto procura, como cada numero muda)
local function carga_atualizar()
	local momento = os.clock();
	local cacador = meu_cacador();
	local arma, eh_gs = nil, false;
	pcall(function()
		arma = cacador:call("get_WeaponHandling");
		eh_gs = arma ~= nil and cacador:call("get_IsWeaponOn") == true
			and arma:get_type_definition():get_full_name() == "app.cHunterWp00Handling";
	end);
	local atual = estado.acao_nome_ultimo or "";
	-- (1.07) a acao do cacador so vale se foi lida agora (no fim da quest / troca de cena o mod nao le: ela fica parada)
	local acao_valida = estado.foto_cacador ~= nil and os.clock() - (estado.foto_cacador.em or -100) < 0.5;
	local carregando = acao_valida and eh_gs and estado.acao_cat_ultimo == 2 and string.find(atual, "Charge", 1, true) ~= nil
		and string.find(atual, "Tackle", 1, true) == nil;
	-- (1.05) proxima carga: contexto do combo, aprendizado e previsao (a cada quadro)
	carga.gs_na_mao = eh_gs and acao_valida;
	pcall(n78.combo_quadro, atual, estado.acao_cat_ultimo, carregando);

	if carregando and not carga.carregando then
		carga.carregando, carga.inicio, carga.acao = true, momento, atual;
		carga.nivel, carga.maior, carga.subiu_em = nil, nil, -100;
		carga.passou, carga.chegou3_em, carga.seq = false, nil, {};
		-- (1.03) soltar automatico e teste dos comandos: de novo a cada carga
		carga.soltou_auto, carga.soltou_auto_em, carga.auto_falhou, carga.esperando_golpe = false, nil, false, false;
		carga.auto_tentativas, carga.auto_pausa_ate, carga.comecou3 = 0, nil, false; -- (1.08)
		carga.depois = nil;
		carga.registros = nil;
		if (op.gs_campo_carga or "") == "" then
			if carga.candidatos == nil then carga.candidatos = montar_candidatos(arma); end
			carga.registros = {};
			for _, nome in ipairs(carga.candidatos) do
				local v = ler_candidato(arma, nome);
				carga.registros[nome] = { ultimo = v, inicial = v, subidas = 0, ruim = false, parou = false, subiu_em = nil };
			end
		end
	elseif not carregando and carga.carregando then
		carga.carregando = false;
		local duracao = momento - carga.inicio;
		-- (1.03) como a carga acabou: voce soltou, o soltar automatico soltou, o jogo soltou sozinho (passou do
		-- ponto: o seu botao ainda apertado) ou outra acao (Tackle, dano)
		local fim = "parou";
		if string.find(atual, "Slash", 1, true) ~= nil then fim = "soltou";
		elseif string.find(atual, "Tackle", 1, true) ~= nil then fim = "tackle"; end
		-- (1.09) o soltar automatico pediu, mas a carga acabou em outra coisa (Tackle, dano): nao conta como "saiu"
		if carga.soltou_auto and not carga.auto_falhou and fim ~= "soltou" then carga.auto_outro = (carga.auto_outro or 0) + 1; end
		if fim == "soltou" and carga.soltou_auto and not carga.auto_falhou and momento - (carga.soltou_auto_em or 0) <= 0.4 then -- (1.09) so golpe solto
			fim = "auto";
			carga.auto_saiu = (carga.auto_saiu or 0) + 1;
			if (carga.auto_tentativas or 1) > 1 then -- (1.08) saiu na 2a tentativa ou depois
				fim = "auto" .. tostring(carga.auto_tentativas);
				carga.auto_de_novo = (carga.auto_de_novo or 0) + 1;
			end
			carga.depois, carga.depois_ate = "soltou", momento + 0.5;
		elseif fim == "soltou" and (carga.maior or 0) >= 3 and not soltura.ativa and n78.ataque_apertado() == true then
			fim = "jogo";
			carga.passou_vezes = (carga.passou_vezes or 0) + 1;
			carga.depois, carga.depois_ate = "passou", momento + 0.8;
		end
		-- (1.08) teste: como acabou a carga que ja comecou na 3 (contexto da carga, fim@segundos)
		if carga.comecou3 then
			carga.c3_ultimas = carga.c3_ultimas or {};
			table.insert(carga.c3_ultimas, 1, string.format("%s %s@%.2f", tostring(carga.ctx_da_carga or "?"), fim, duracao));
			if #carga.c3_ultimas > 8 then table.remove(carga.c3_ultimas); end
		end
		if duracao >= 1.0 and carga.seq ~= nil and #carga.seq > 0 then
			carga.ultimas = carga.ultimas or {};
			-- (1.08) com a carga no comeco: C = Charged, S = Strong, T = True Charged Slash
			local letra = string.find(carga.acao or "", "Spirit", 1, true) and "T" or (string.find(carga.acao or "", "Strong", 1, true) and "S" or "C");
			table.insert(carga.ultimas, 1, letra .. ": " .. table.concat(carga.seq, " ") .. string.format(" %s@%.2f", fim, duracao));
			if #carga.ultimas > 8 then table.remove(carga.ultimas); end
		end
		carga.nivel, carga.passou, carga.esperando_golpe = nil, false, false;
		if carga.registros ~= nil then
			carga_avaliar(duracao);
			carga.registros = nil;
		else
			carga.cargas = carga.cargas + 1;
		end
		return;
	end
	if not carregando then return; end

	-- numero ja achado: nivel = valor - valor com a carga vazia
	if (op.gs_campo_carga or "") ~= "" then
		local v = ler_candidato(arma, op.gs_campo_carga);
		if v == nil then return; end
		local nivel = math.floor(v - (op.gs_carga_base or 0) + 0.5);
		-- (1.08) a carga ja comecou na 3 (depois do Tackle que segurou um golpe)
		if carga.nivel == nil and nivel >= 3 and not carga.comecou3 then
			carga.comecou3 = true;
			carga.c3_vezes = (carga.c3_vezes or 0) + 1;
		end
		if carga.nivel ~= nil and nivel > carga.nivel and nivel >= 1 then
			carga.subiu_em = momento;
			carga.avisos = carga.avisos + 1;
		end
		if nivel ~= carga.nivel and carga.seq ~= nil and #carga.seq < 12 then
			carga.seq[#carga.seq + 1] = string.format("%d@%.2f", nivel, momento - carga.inicio);
		end
		carga.nivel = nivel;
		if carga.maior == nil or nivel > carga.maior then carga.maior = nivel; end
		if nivel >= 3 and carga.chegou3_em == nil then carga.chegou3_em = momento; end
		-- passou do ponto ainda na carga, se o jogo mostrar no proprio nivel (passa de 3 ou volta depois da 3)
		carga.passou = nivel > 3 or (carga.maior >= 3 and nivel < carga.maior);
		return;
	end

	-- procurando o numero do nivel da carga (os primeiros 0,15s so acertam o valor inicial)
	local cedo = momento - carga.inicio < 0.15;
	for nome, r in pairs(carga.registros or {}) do
		if not r.ruim and not r.parou then
			local v = ler_candidato(arma, nome);
			if cedo then
				r.ultimo, r.inicial = v, v;
			elseif v ~= r.ultimo then
				if v == nil or r.ultimo == nil or v ~= math.floor(v) or v < 0 or v > 6 then
					r.ruim = true;
				elseif v == r.ultimo + 1 and (r.subiu_em == nil or momento - r.subiu_em >= 0.3) and momento - carga.inicio >= 0.3 then
					r.subidas, r.subiu_em = r.subidas + 1, momento;
				elseif v < r.ultimo and r.subidas >= 2 then
					r.parou = true; -- passou da carga: o que foi visto ate aqui vale
				else
					r.ruim = true;
				end
				r.ultimo = v;
			end
		end
	end
end

--[[
	(1.03) SOLTAR AUTOMATICO (opcao no menu): a carga chegou na 3 (a hora perfeita) -> o mod solta o botao de ataque
	por voce (a trava "soltura", na parte 6) e o jogo faz o golpe na carga 3. SOBREVIVER PRIMEIRO: se um golpe que
	o mod vai segurar com o Tackle chega em menos de "soltar_golpe_ms" (450 ms), ele espera o Tackle (o Tackle sai
	da carga; com o golpe ja solto, o Tackle legitimo nao sairia) - mas no maximo 0,35s na carga 3, para o jogo nao
	soltar sozinho (passou do ponto). Se a carga nao acabar em 0,2s, o jogo nao aceitou: destrava por 0,05s e tenta de
	novo, ate 4 vezes (1.08); depois anota.
	Chamado a cada quadro, depois da defesa (so com a arma na mao, sem M4 e com o mod ligado).
]]
-- (1.08) um golpe que o mod vai segurar com o Tackle chega em menos de "soltar_golpe_ms"? (so nos primeiros 0,35s na
-- carga 3, para o jogo nao soltar sozinho)
n78.esperar_tackle = function(momento)
	if carga.chegou3_em == nil or momento - carga.chegou3_em >= 0.35 then return false; end
	local t = agora();
	local limite = (op.soltar_golpe_ms or 450) / 1000;
	for _, m in pairs(monstros) do
		for _, p in ipairs(m.previstos) do
			local falta = p.tempo - t;
			if p.defesa == "tackle" and not p.coberto and falta > -0.05 and falta <= limite then return true; end
		end
	end
	return false;
end;

n78.soltar_auto_quadro = function()
	soltura.novo_quadro = true;
	if soltura.ativa then soltura.quadros = soltura.quadros + 1; end
	if not op.soltar_auto then
		if soltura.ativa then n78.soltura_parar(); end
		return;
	end
	-- (1.09) o Tackle saiu com a trava ligada (o golpe ainda nao tinha saido): a trava sai na hora - senao o jogo nao ve o
	-- seu botao apertado e voce nao volta para a carga depois do Tackle
	if soltura.ativa and string.find(estado.acao_nome_ultimo or "", "Tackle", 1, true) ~= nil then n78.soltura_parar(); end
	if not carga.carregando then return; end
	local momento = os.clock();
	if carga.soltou_auto then
		if carga.auto_falhou then return; end
		--[[
			(1.08) TENTA DE NOVO: o jogo nao fez o golpe em 0,2s -> o mod solta a trava por 0,05s (o jogo ve o seu botao
			apertado de novo, como na carga) e solta outra vez, ate 4 vezes. Visto na carga que ja comeca na 3 (depois do
			Tackle que segurou um golpe): o soltar no 1o quadro dela o jogo nao aceitava, e a carga ficava ate o jogo
			soltar sozinho (ate 2,7s).
		]]
		if momento - (carga.soltou_auto_em or momento) <= 0.2 then return; end
		if soltura.ativa then
			n78.soltura_parar();
			carga.auto_pausa_ate = momento + 0.05;
			return;
		end
		if momento < (carga.auto_pausa_ate or 0) then return; end
		if (carga.auto_tentativas or 1) >= 4 then
			carga.auto_falhou = true;
			carga.auto_nao_saiu = (carga.auto_nao_saiu or 0) + 1;
			-- (1.05) teste: onde a carga nao saiu (acao e nivel; 1.08: se ela ja comecou na 3 e o tempo de carga)
			carga.auto_nao_saiu_em = carga.auto_nao_saiu_em or {};
			table.insert(carga.auto_nao_saiu_em, 1, string.format("%s carga %s (%s%.2fs)", tostring(estado.acao_nome_ultimo),
				tostring(carga.nivel), carga.comecou3 and "comecou na 3, " or "", momento - (carga.inicio or momento)));
			if #carga.auto_nao_saiu_em > 8 then table.remove(carga.auto_nao_saiu_em); end
			return;
		end
		-- (1.09) esperando o Tackle tambem entre as tentativas (na tela: "ESPERA O TACKLE")
		carga.esperando_golpe = n78.esperar_tackle(momento);
		if carga.esperando_golpe then return; end
		if n78.soltura_comecar() then
			carga.soltou_auto_em = momento;
			carga.auto_tentativas = (carga.auto_tentativas or 1) + 1;
		end
		return;
	end
	if (carga.maior or 0) < 3 or carga.chegou3_em == nil then return; end
	if n78.esperar_tackle(momento) then
		if not carga.esperando_golpe then carga.auto_esperou = (carga.auto_esperou or 0) + 1; end
		carga.esperando_golpe = true;
		return;
	end
	carga.esperando_golpe = false;
	if n78.soltura_comecar() then
		carga.soltou_auto, carga.soltou_auto_em, carga.auto_tentativas = true, momento, 1;
		carga.auto_pedidos = (carga.auto_pedidos or 0) + 1;
	end
end;

--[[
	(1.05) PROXIMA CARGA: qual Charged Slash sai se voce segurar o ataque agora - 1 Charged Slash, 2 Strong Charged
	Slash, 3 True Charged Slash. Carregando: a carga de agora. Fora da carga: pelo que voce acabou de fazer (o
	"contexto": o golpe solto, o Tackle e de qual carga ele saiu, ou "neutro" - parado, andando, esquiva, dano).
	Padrao (wiki: Charged -> Strong -> True; corrigido pelas suas lutas 1.05): depois do Charged / Overhead Slash, 2;
	depois do Strong, 3; depois do True, 1; Tackle de qualquer carga, 2 (68 de 68); Perforate e pulo, 2; resto, 1.
	O mod tambem aprende das suas lutas: cada carga anota o contexto e a carga que saiu; com 2 vezes ou mais e 70%
	ou mais iguais, vale o aprendido. Teste (automatico, sai quando responder): quantas vezes a previsao acertou.
]]
local TIPO_DA_CARGA = { cIdleToCharge = 1, cCharge = 1, cStrongCharge = 2, cSpiritCharge = 3 };
local COMBO_PADRAO = { neutro = 1, cVerticalSlash = 2, cStrongVerticalSlash = 3, cSpiritVerticalSlash = 1,
	cSpiritVerticalSlash2 = 1, ["cTackle@0"] = 2, ["cTackle@1"] = 2, ["cTackle@2"] = 2, ["cTackle@3"] = 2, cPenetrateSlashHigh = 2,
	cPenetrateSlashHighHit = 2, cPenetrateSlashHighHitWeakGround = 3, cVerticalFlyLand = 2 };

local function tipo_da_carga(nome)
	local t = TIPO_DA_CARGA[nome];
	if t ~= nil then return t; end
	if string.find(nome, "Spirit", 1, true) ~= nil then return 3; end
	if string.find(nome, "Strong", 1, true) ~= nil then return 2; end
	return 1;
end

-- a carga que sai neste contexto: o aprendido (2 vezes ou mais, 70% iguais) ou o padrao
n78.carga_do_contexto = function(ctx)
	local vistos = (op.gs_combo or {})[ctx];
	if type(vistos) == "table" then
		local total, melhor, melhor_n = 0, nil, 0;
		for t = 1, 3 do
			local n = tonumber(vistos["c" .. t]) or 0;
			total = total + n;
			if n > melhor_n then melhor, melhor_n = t, n; end
		end
		if melhor ~= nil and melhor_n >= 2 and melhor_n >= total * 0.7 then return melhor, true; end
	end
	return COMBO_PADRAO[ctx] or 1, false;
end;

-- a cada quadro (do carga_atualizar): contexto do combo, aprendizado e previsao
n78.combo_quadro = function(atual, cat, carregando)
	if carregando then
		if not carga.combo_carregando then
			-- uma carga comecou: aprende "contexto -> carga" e confere a previsao
			local tipo = tipo_da_carga(atual);
			local ctx = carga.combo_ctx or "neutro";
			carga.ctx_da_carga = ctx; -- (1.08) para o teste da carga que ja comeca na 3
			-- (1.08) Tackles seguidos (Tackle -> carga -> Tackle): a acao anterior passa a ser a carga (senao o 2o Tackle
			-- ficava com o contexto do 1o)
			carga.combo_acao = atual;
			if type(op.gs_combo) ~= "table" then op.gs_combo = {}; end
			local vistos = op.gs_combo[ctx];
			if type(vistos) ~= "table" then vistos = {}; op.gs_combo[ctx] = vistos; end
			vistos["c" .. tipo] = (tonumber(vistos["c" .. tipo]) or 0) + 1;
			if carga.combo_prev ~= nil then
				carga.combo_vistas = (carga.combo_vistas or 0) + 1;
				if carga.combo_prev == tipo then
					carga.combo_certas = (carga.combo_certas or 0) + 1;
				else
					carga.combo_erros = carga.combo_erros or {};
					-- (1.08) teste: depois do Tackle, de qual acao ele saiu e se segurou um golpe
					local extra = "";
					if string.find(ctx, "cTackle", 1, true) ~= nil then
						extra = string.format(" (Tackle saiu de %s%s)", tostring(carga.tackle_de or "?"),
							(estado.levou_dano_em or -100) >= (carga.tackle_em or 1e9) and ", segurou golpe" or "");
					end
					table.insert(carga.combo_erros, 1, string.format("%s: %d -> %d%s", ctx, carga.combo_prev, tipo, extra));
					if #carga.combo_erros > 8 then table.remove(carga.combo_erros); end
				end
			end
			carga.combo_tipo, carga.combo_carregando = tipo, true;
			if os.clock() - (carga.combo_salvo_em or -100) > 30 then
				carga.combo_salvo_em = os.clock();
				salvar_opcoes();
			end
		end
		carga.combo_prev = carga.combo_tipo;
		return;
	end
	carga.combo_carregando = false;
	if atual ~= carga.combo_acao then
		local acao_antes = carga.combo_acao; -- (1.08)
		carga.combo_acao = atual;
		if string.find(atual, "Tackle", 1, true) ~= nil then
			carga.combo_ctx = "cTackle@" .. tostring(carga.combo_tipo or 0);
			-- (1.08) teste: de qual acao o Tackle saiu (a carga ou outro golpe, ex.: o Strong Charged Slash) e quando
			carga.tackle_de, carga.tackle_em = tostring(acao_antes), os.clock();
		elseif COMBO_PADRAO[atual] ~= nil or (cat == 2 and string.find(atual, "To", 2, true) == nil) then
			carga.combo_ctx = atual; -- golpe solto (ou outro golpe da arma)
		elseif cat ~= 2 then
			carga.combo_ctx, carga.combo_tipo = "neutro", 0; -- parado, andando, esquiva, dano...
		end -- (transicao do golpe para andar, ex.: cAttackToWalk: continua o contexto do golpe)
	end
	carga.combo_prev = (n78.carga_do_contexto(carga.combo_ctx or "neutro"));
end;

--[[
	(1.02) CORES DO AVISO DE CARGA (formato 0xAABBGGRR): carregando = amarelo claro, carga 1 = amarelo,
	carga 2 = laranja, carga 3 (a hora perfeita de soltar) = vermelho, passou do ponto = azul. Cinza = o nivel
	daquele quadradinho ainda nao chegou.
]]
local CORES_CARGA = { [0] = 0xFF99FFFF, 0xFF00D7FF, 0xFF0080FF, 0xFF2020FF };
local AZUL_CARGA = 0xFFFF8C1E;
local CINZA_CARGA = 0xFF505050;

-- o aviso na tela: 3 quadradinhos (um por nivel) e o texto. Na carga 3 (hora perfeita) e quando passou do ponto o
-- aviso fica aceso; nos outros niveis ele acende so quando o nivel sobe. (1.03) A carga 3 (vermelha) fica 25% maior
-- que os outros avisos, com o mesmo centro; depois da carga, "SOLTOU!" (soltar automatico) e "PASSOU DO PONTO" (o
-- jogo soltou sozinho) ficam um pouco na tela.
local function desenhar_carga()
	if not op.ligado or not op.avisar_carga or op.sem_visual then return; end -- (1.05) ajudas visuais
	local exemplo = estado.carga_exemplo_ate ~= nil and os.clock() < estado.carga_exemplo_ate;
	local nivel = carga.nivel;
	local recente = os.clock() - (carga.subiu_em or -100) < 0.35;
	local passou = carga.passou == true;
	local texto3 = "CARGA 3 - SOLTE AGORA!";
	if op.soltar_auto then texto3 = carga.esperando_golpe and "CARGA 3 - ESPERA O TACKLE" or "CARGA 3 - SOLTANDO!"; end
	if exemplo then
		-- exemplo no menu: carregando, 1, 2, 3 e passou do ponto (1 segundo cada)
		nivel = math.floor(os.clock() % 5);
		passou = nivel >= 4;
		recente = (os.clock() % 1) < 0.35;
		if op.soltar_auto then texto3 = "CARGA 3 - SOLTOU!"; end
	elseif not carga.carregando and carga.depois ~= nil and os.clock() < (carga.depois_ate or 0) then
		-- (1.03) logo depois da carga: o soltar automatico soltou (vermelho) ou o jogo soltou sozinho (azul)
		nivel, passou, recente, texto3 = 3, carga.depois == "passou", false, "CARGA 3 - SOLTOU!";
	elseif not carga.carregando or nivel == nil or nivel < 0 then
		return;
	end
	local texto, cor;
	if passou then texto, cor = "PASSOU DO PONTO", AZUL_CARGA;
	elseif nivel >= 3 then texto, cor = texto3, CORES_CARGA[3];
	elseif nivel == 2 then texto, cor = "CARGA 2 - PODE SOLTAR", CORES_CARGA[2];
	elseif nivel == 1 then texto, cor = "CARGA 1 - PODE SOLTAR", CORES_CARGA[1];
	else texto, cor = "CARREGANDO", CORES_CARGA[0]; end
	local aceso = passou or nivel >= 3 or recente;
	local fundo_forte = passou or nivel >= 3; -- vermelho / azul: texto e quadradinhos brancos

	local largura_t, altura_t = tamanho_tela();
	local e = altura_t / 1080 * (op.carga_tamanho or 1);
	local opac = math.max(0.1, math.min(1, op.carga_opacidade or 1));
	local function o(c)
		local alfa = math.floor(c / 0x1000000);
		return math.floor(alfa * opac) * 0x1000000 + c % 0x1000000;
	end
	-- (1.03) a carga 3 (vermelha) e 25% maior, com o mesmo centro dos outros avisos
	local centro_y = altura_t * (op.carga_vertical or 0.58) + 17 * e;
	if not passou and nivel >= 3 then e = e * 1.25; end
	local larg, alt = 300 * e, 34 * e;
	local x = largura_t * (op.carga_horizontal or 0.5) - larg / 2;
	local y = centro_y - alt / 2;
	draw.filled_rect(x, y, larg, alt, o(aceso and cor or COR.trilha));
	local q = 14 * e;
	for i = 1, 3 do
		local xq = x + 10 * e + (i - 1) * (q + 6 * e);
		local cor_q = CINZA_CARGA;
		if passou then cor_q = AZUL_CARGA;
		elseif i <= nivel then cor_q = CORES_CARGA[i]; end
		if aceso and cor_q ~= CINZA_CARGA then cor_q = fundo_forte and COR.texto or COR.sombra; end
		draw.filled_rect(xq, y + (alt - q) / 2, q, q, o(cor_q));
	end
	local xt = x + 10 * e + 3 * (q + 6 * e) + 6 * e;
	local yt = y + alt / 2 - 7;
	if aceso then
		draw.text(texto, xt, yt, o(fundo_forte and COR.texto or COR.sombra));
	else
		draw.text(texto, xt + 1, yt + 1, o(COR.sombra));
		draw.text(texto, xt, yt, o(cor));
	end
end

--[[
	(1.05) QUADRO DA PROXIMA CARGA (em cima do aviso de carga): qual Charged Slash sai - 1 Charged Slash (azul bebe:
	calmo), 2 Strong Charged Slash (roxo violeta: energia do meio, ainda frio), 3 True Charged Slash (rosa vibrante:
	quente, o finalizador). Aparece com a Great Sword na mao. Cores no formato 0xAABBGGRR.
]]
local CORES_PROXIMA = { 0xFFF0CF89, 0xFFE22B8A, 0xFF9314FF };
local NOMES_PROXIMA = { "1 - CHARGED SLASH", "2 - STRONG CHARGED SLASH", "3 - TRUE CHARGED SLASH" };

local function desenhar_proxima()
	if not op.ligado or op.sem_visual or not op.mostrar_proxima then return; end
	local tipo = carga.combo_prev;
	if estado.carga_exemplo_ate ~= nil and os.clock() < estado.carga_exemplo_ate then
		tipo = 1 + math.floor(os.clock() % 3); -- exemplo no menu: 1, 2 e 3 (1 segundo cada)
	elseif not carga.gs_na_mao then
		return;
	end
	if tipo == nil or CORES_PROXIMA[tipo] == nil then return; end
	local largura_t, altura_t = tamanho_tela();
	local e = altura_t / 1080 * (op.prox_tamanho or 1);
	local opac = math.max(0.1, math.min(1, op.prox_opacidade or 1));
	local function o(c)
		local alfa = math.floor(c / 0x1000000);
		return math.floor(alfa * opac) * 0x1000000 + c % 0x1000000;
	end
	local larg, alt = 300 * e, 26 * e;
	local x = largura_t * (op.prox_horizontal or 0.5) - larg / 2;
	local y = altura_t * (op.prox_vertical or 0.53);
	draw.filled_rect(x, y, larg, alt, o(CORES_PROXIMA[tipo]));
	-- texto preto no azul bebe (claro); branco no roxo e no rosa
	draw.text(NOMES_PROXIMA[tipo], x + 10 * e, y + alt / 2 - 7, o(tipo == 1 and COR.sombra or COR.texto));
end

local salvar_relatorio; -- (0.44) definido no fim (relatorio)

re.on_frame(function()
	if salvar_relatorio ~= nil then pcall(salvar_relatorio, false); end

	local ok, erro = pcall(acompanhar);
	if not ok then estado.mensagem = "erro: " .. tostring(erro); end

	local ok_c, erro_c = pcall(carga_atualizar);
	if not ok_c then estado.mensagem = "erro carga: " .. tostring(erro_c); end

	pcall(desenhar_aviso);
	pcall(desenhar_carga);
	pcall(desenhar_proxima); -- (1.05)

	local ok_defesa, erro_defesa = pcall(planejar_defesa);
	if not ok_defesa then teclas_agora = {}; escrita = {}; pcall(n78.soltura_parar); estado.mensagem = "erro defesa: " .. tostring(erro_defesa); end
end);


-- =====================================================================================
-- 9. MENU E RELATORIO (REFramework > Script Generated UI > "Defesa Automatica GS")
-- =====================================================================================

-- conhecimento de um monstro (ou de todos, se "id" for nil): monstros, animacoes, medicoes
--[[
	(0.45) COBERTURA: de todas as medicoes de um monstro, quantas estao em golpes vistos pelo
	menos 2 vezes (os que o mod ja consegue prever). E uma estimativa de quantos golpes
	daquele monstro o mod ja conhece.
]]
local function cobertura(id)
	local total, cobertas = 0, 0;
	for animacao in pairs(conhecimento[tostring(id)] or {}) do
		for _, g in ipairs(grupos_de(id, animacao) or {}) do
			total = total + g.vezes;
			if g.vezes >= AJUSTES.minimo_amostras then cobertas = cobertas + g.vezes; end
		end
	end
	if total == 0 then return 0; end
	return math.floor(100 * cobertas / total + 0.5);
end

local function contar_conhecimento(id)
	local quantos_monstros, animacoes, medicoes = 0, 0, 0;
	for chave_monstro, golpes in pairs(conhecimento) do
		if id == nil or chave_monstro == tostring(id) then
			quantos_monstros = quantos_monstros + 1;
			for _, lista in pairs(golpes) do
				animacoes = animacoes + 1;
				medicoes = medicoes + #lista;
			end
		end
	end
	return animacoes, medicoes, quantos_monstros;
end

-- (0.44) monta as linhas do relatorio; "linha" recebe cada linha
local function montar_prints(linha)
	local momento = agora();
	linha("== Defesa Automatica GS v1.09 (aviso_OnlyGreatsword v1.51) ==");

	local cacador = meu_cacador();
	local sacada = cacador and cacador:call("get_IsWeaponOn");
	local _, perfil_atual = perfil_da_arma(cacador or {});
	linha(string.format("Arma: %s - sacada: %s - mod: %s - Tackle: %s - esquiva: %s - jogadores: %d - M4 (guardar a arma, prioridade 0): comando %s, apertado %d vezes",
		perfil_atual and perfil_atual.nome or tostring(pesquisa.arma_tipo), tostring(sacada),
		not op.ligado and "desligado" or (estado.motivo_parado == "" and "agindo" or ("parado: " .. tostring(estado.motivo_parado))),
		op.tackle_modo, op.esquivar and op.esquiva_modo or "desligada", jogadores_na_cacada(),
		table.concat(n78.comandos_m4, ","), estado.m4_vezes or 0));
	linha(string.format("Tempos (ms antes do golpe): Tackle %d - esquiva %d (+%d ms pela invencibilidade de agora) - segurar depois %d - tela de previsao %s - avisar carga %s - soltar automatico %s (espera o Tackle se o golpe chega em menos de %d ms)",
		op.tackle_ms, op.esquiva_ms_grande, math.floor(n78.extra_inv(0, 0.2) * 1000 + 0.5), op.segurar_depois_ms,
		op.tela_previsao and "ligada" or "desligada", op.avisar_carga and "ligado" or "desligado",
		op.soltar_auto and "ligado" or "desligado", op.soltar_golpe_ms));
	-- (1.05) opcoes novas
	-- (1.06) filtro de distancia / mira
	do
		local filt = {};
		for motivo_f, n_f in pairs(estado.filtrados or {}) do filt[#filt + 1] = motivo_f .. " " .. tostring(n_f); end
		table.sort(filt);
		linha(string.format("De onde o golpe veio (1.06): golpes nao defendidos - %s - golpes aprendidos com o comeco da animacao nesta sessao: %d",
			#filt > 0 and table.concat(filt, ", ") or "nenhum", estado.amostras_inicio or 0));
	end
	linha(string.format("Opcoes (1.05): earplugs %s (rugidos ignorados %d; animacoes com rugido conhecidas %d) - guardar arma forcado %s (M4 com a arma na mao %d, pedidos ao jogo %d, guardou %d) - funcionar sempre %s - proxima carga %s - ajudas visuais %s",
		op.tenho_earplugs and "sim" or "nao", estado.rugidos_ignorados or 0, n78.contar_rugidos(),
		op.guardar_forcado and "ligado" or "desligado", estado.guardar_pedidos or 0, estado.guardar_forcados or 0, estado.guardar_feitos or 0,
		op.funcionar_sempre and "ligado" or "desligado", op.mostrar_proxima and "ligada" or "desligada", op.sem_visual and "desligadas" or "ligadas"));
	linha(string.format("Vida: %s - ultimo dano ha %.1fs",
		estado.vida_lida and string.format("%.0f", estado.vida_anterior or 0) or "NAO LIDA",
		os.clock() - (estado.levou_dano_em or -1000)));

	-- resumo das defesas da sessao, por defesa e modo
	do
		local por = {};
		for _, d in ipairs(estado.defesas_sessao or {}) do
			local chave = (NOME_ACAO[d.defesa] or tostring(d.defesa)) .. " " .. tostring(d.modo or "-");
			local r = por[chave] or { ok = 0, falha = 0, nao_deu = 0, sem_golpe = 0 };
			por[chave] = r;
			local res = tostring(d.resultado);
			if string.sub(res, 1, 2) == "OK" then r.ok = r.ok + 1;
			elseif res == "..." then r.sem_golpe = r.sem_golpe + 1;
			elseif string.find(res, "LEVOU", 1, true) or string.find(res, "CAIU", 1, true) then r.falha = r.falha + 1;
			else r.nao_deu = r.nao_deu + 1; end
		end
		local partes = {};
		for chave, r in pairs(por) do
			partes[#partes + 1] = string.format("%s: %d ok, %d falharam, %d nao deram, %d sem golpe em voce", chave, r.ok, r.falha, r.nao_deu, r.sem_golpe);
		end
		table.sort(partes);
		linha("Defesas nesta sessao: " .. (#partes > 0 and table.concat(partes, " - ") or "nenhuma ainda")
			.. " - golpes que a sua invencibilidade ja cobria (nada por cima): " .. tostring(estado.cobertos_pela_esquiva or 0)
			.. " - golpes que chegaram sem a defesa ter saido (antes da hora dela / mod parado; nao mudam o aprendizado - 1.09): " .. tostring(estado.sem_defesa_feita or 0));
	end

	-- (1.04) teste: o Tackle no lugar da esquiva legitima, na carga (de lado / tras ele segura?)
	do
		local tc = estado.tackle_carga or { lado_ok = 0, lado_caiu = 0, frente_ok = 0, frente_caiu = 0, angulos = {} };
		linha(string.format("Tackle no lugar da esquiva legitima, na carga (teste 1.04): de lado / tras - segurou %d, caiu %d (angulos, x = caiu: %s) - de frente - segurou %d, caiu %d",
			tc.lado_ok, tc.lado_caiu, #tc.angulos > 0 and table.concat(tc.angulos, ", ") or "-", tc.frente_ok, tc.frente_caiu));
	end

	-- historico das defesas
	linha("Ultimas defesas (nova primeiro): defesa - ms antes do golpe - sua acao antes -> 0,25s depois - resultado");
	if #(estado.historico or {}) == 0 then linha("   (nenhuma ainda)"); end
	for _, d in ipairs(estado.historico or {}) do
		linha(string.format("   %s (%s) - %d ms - %s -> %s - %s - %s m, monstro virado %s", NOME_ACAO[d.defesa] or tostring(d.defesa), tostring(d.modo or "-"),
			d.ms, tostring(d.antes), tostring(d.depois or "..."), tostring(d.resultado), tostring(d.dist or "?"), tostring(d.virado or "?"))); -- (1.06)
	end
	linha("Ultima decisao: " .. (estado.ultima_decisao or "-"));
	linha("Ultimo resultado: " .. (estado.ultimo_resultado or "-"));

	-- aviso de carga
	do
		local c = n78.carga or {};
		local cand = {};
		for nome, nota in pairs(c.notas or {}) do cand[#cand + 1] = { nome = nome, sim = nota.sim, nao = nota.nao }; end
		table.sort(cand, function(a, b) if a.sim ~= b.sim then return a.sim > b.sim; end return a.nao < b.nao; end);
		local cand_txt = {};
		for i = 1, math.min(8, #cand) do cand_txt[#cand_txt + 1] = string.format("%s %d/%d", cand[i].nome, cand[i].sim, cand[i].nao); end
		linha(string.format("Aviso de carga: %s - numero do nivel: %s (vazia = %s) - cargas vistas %d (2s ou mais: %d) - niveis avisados %d - numeros olhados %d - melhores (certas/erradas): %s",
			op.avisar_carga and "ligado" or "desligado",
			(op.gs_campo_carga ~= "" and op.gs_campo_carga) or "procurando", tostring(op.gs_carga_base),
			c.cargas or 0, c.cargas_longas or 0, c.avisos or 0, #(c.candidatos or {}),
			#cand_txt > 0 and table.concat(cand_txt, ", ") or "nenhum ainda"));
		-- (1.03) passou do ponto (o jogo soltou sozinho) e soltar automatico
		linha(string.format("Carga (1.03): passou do ponto (o jogo soltou sozinho, com o seu botao ainda apertado) %d vezes - soltar automatico %s: pedidos %d, a carga saiu %d, nao saiu %d, esperou o Tackle %d - saiu na 2a tentativa ou depois (1.08) %d - pediu e a carga acabou em Tackle / dano (1.09) %d",
			c.passou_vezes or 0, op.soltar_auto and "ligado" or "desligado", c.auto_pedidos or 0, c.auto_saiu or 0,
			c.auto_nao_saiu or 0, c.auto_esperou or 0, c.auto_de_novo or 0, c.auto_outro or 0));
		linha("Soltar automatico (teste 1.05): onde a carga nao saiu (acao e nivel): "
			.. (#(c.auto_nao_saiu_em or {}) > 0 and table.concat(c.auto_nao_saiu_em, " | ") or "-"));
		linha(string.format("Carga que ja comeca na 3 (teste 1.08: depois do Tackle que segurou um golpe?): %d vezes - como acabou (contexto da carga, fim@segundos): %s",
			c.c3_vezes or 0, #(c.c3_ultimas or {}) > 0 and table.concat(c.c3_ultimas, " | ") or "-"));
		-- (1.05) proxima carga
		local combo_txt = {};
		for ctx, vistos in pairs(op.gs_combo or {}) do
			if type(vistos) == "table" then
				combo_txt[#combo_txt + 1] = string.format("%s -> %d (%d/%d/%d)", tostring(ctx), (n78.carga_do_contexto(ctx)),
					tonumber(vistos.c1) or 0, tonumber(vistos.c2) or 0, tonumber(vistos.c3) or 0);
			end
		end
		table.sort(combo_txt);
		linha(string.format("Proxima carga (teste 1.05): previsao certa %d de %d - erros (contexto: previsto -> saiu): %s - combo das suas lutas (contexto -> proxima; vezes 1/2/3): %s",
			c.combo_certas or 0, c.combo_vistas or 0, #(c.combo_erros or {}) > 0 and table.concat(c.combo_erros, " | ") or "-",
			#combo_txt > 0 and table.concat(combo_txt, ", ") or "-"));
		linha("Ultimas cargas (C / S / T = carga do Charged / Strong / True Charged Slash; nivel@segundos; fim: soltou = voce, auto = soltar automatico (auto2 = na 2a tentativa), jogo = passou do ponto, tackle, parou): "
			.. (#(c.ultimas or {}) > 0 and table.concat(c.ultimas, " | ") or "-"));
	end

	-- monstro mais perto e conhecimento
	local m = monstro_mais_perto();
	if m ~= nil then
		local proximo = nil;
		for _, p in ipairs(m.previstos) do
			local falta = p.tempo - momento;
			if falta >= 0 and (proximo == nil or falta < proximo.falta) then proximo = { falta = falta, guarda = p.guarda }; end
		end
		local a_m, med_m = contar_conhecimento(m.variante);
		local stat = (estado.por_monstro or {})[m.variante] or { vistos = 0, certos = 0 };
		linha(string.format("Monstro: %s (%s) - %.1f m - animacao %s%s",
			m.nome_completo, m.variante, m.distancia or -1, tostring(m.animacao),
			proximo and string.format(" - proximo golpe em %.2fs (tipo %d)", proximo.falta, proximo.guarda) or ""));
		linha(string.format("Conhecimento deste monstro: %d animacoes, %d medicoes - cobertura %d%% - previstos nesta sessao: %d de %d",
			a_m, med_m, cobertura(m.variante), stat.certos, stat.vistos));
	else
		linha("Monstro: nenhum monstro grande por perto");
	end
	local animacoes, medicoes, quantos = contar_conhecimento(nil);
	linha(string.format("Conhecimento (todos): %d monstros, %d animacoes, %d medicoes%s - previstos nesta sessao: %d de %d - ultimo erro: %s - aprendidos no seu Palico: %d",
		quantos, animacoes, medicoes, estado.aprendizado_herdado and " (comecou com o do mod antigo)" or "",
		estado.avisos_certos, estado.impactos_vistos,
		estado.ultimo_erro_ms and (estado.ultimo_erro_ms .. " ms") or "-", estado.aprendidos_outros or 0));

	-- fontes de aprendizado
	local g78 = estado.ganchos_078 or {};
	local vistas_a, conf_a, so_area = n78.resumo_ativacoes(nil);
	linha(string.format("Aprendizado: por contato %d - contatos descartados %d - pela area de ataque %d, pela area sozinha %d (areas vistas %d, relogios acertados %d) - golpes repetidos vistos %d",
		estado.aprendidos_contato or 0, estado.contatos_descartados or 0, estado.aprendidos_ativacao or 0, estado.aprendidos_area_sozinha or 0,
		estado.ativacoes_vistas or 0, estado.relogios_acertados or 0, estado.reinicios_vistos or 0));
	linha(string.format("Area de ataque: %d animacoes com area vista, %d confiaveis, %d so com area - ganchos: contato %s, area %s, invencibilidade %s, fim da quest %s, golpe do jogo %s",
		vistas_a, conf_a, so_area, g78.contato and "ok" or "NAO", g78.ativacao and "ok" or "NAO",
		g78.invencibilidade and "ok" or "NAO", g78.fim_quest and "ok" or "NAO", g78.golpe_jogo and "ok" or "NAO"));
	linha(string.format("Geometria: areas medidas %d (encostaram em voce %d, passaram perto %d, longe %d) - golpes previstos pela geometria %d - projeteis vistos %d - rugidos %d",
		estado.areas_medidas or 0, estado.areas_alcancaram or 0, estado.areas_passaram_perto or 0, estado.areas_longe or 0,
		estado.previstos_geometria or 0, estado.projeteis_vistos or 0, estado.rugidos_vistos or 0));
	local sd_txt = {};
	for nome, n in pairs(estado.tipos_sem_dano or {}) do sd_txt[#sd_txt + 1] = nome .. " " .. n; end
	linha("Tipos de golpe sem dano vistos: " .. (#sd_txt > 0 and table.concat(sd_txt, ", ") or "nenhum"));
	local ep_txt = {};
	for var, por in pairs(estado.erro_por_estado or {}) do
		for est, s in pairs(por) do
			ep_txt[#ep_txt + 1] = string.format("%s %s: %+d ms (%d)", tostring(nomes_monstros[var] or var), est,
				math.floor(s.soma / math.max(1, s.n) * 1000 + 0.5), s.n);
		end
	end
	linha("Golpes por estado do monstro (chegam antes - / depois +): " .. (#ep_txt > 0 and table.concat(ep_txt, " - ") or "sem dados"));
	local vel_txt = {};
	for var, v in pairs(estado.velocidades or {}) do
		vel_txt[#vel_txt + 1] = string.format("%s %.2f (%.2f a %.2f)", tostring(nomes_monstros[var] or var), v.soma / math.max(1, v.n), v.menor, v.maior);
	end
	linha("Velocidade das animacoes de golpe: " .. (#vel_txt > 0 and table.concat(vel_txt, " - ") or "sem dados"));

	-- por que as defesas falharam
	do
		local falhas, curto, sem_aviso = 0, 0, 0;
		for _, d in ipairs(estado.defesas_sessao or {}) do
			local res = tostring(d.resultado);
			if res == "LEVOU DANO" or string.sub(res, 1, 4) == "CAIU" then
				falhas = falhas + 1;
				if d.aviso_ms == nil then sem_aviso = sem_aviso + 1;
				elseif d.aviso_ms < 800 then curto = curto + 1; end
			end
		end
		linha(string.format("Falhas (aprendizado conta): %d - previstas com menos de 0,8s de aviso: %d - sem dado de aviso: %d - comecaram tarde (sem aprender): %d",
			falhas, curto, sem_aviso, estado.defesas_tarde or 0));
	end
	do
		local fz, ap = {}, {};
		for tipo, r in pairs(estado.forcados or {}) do fz[#fz + 1] = string.format("%s %d saiu / %d nao", tipo, r.ok, r.falha); end
		for wt, por in pairs(op.acoes_aprendidas or {}) do
			for tipo, a in pairs(por) do
				if type(a) == "table" then ap[#ap + 1] = string.format("arma %s %s=(%s,%s)", wt, tipo, tostring(a.cat), tostring(a.idx)); end
			end
		end
		linha("Pedidos ao jogo: " .. (#fz > 0 and table.concat(fz, ", ") or "nenhum") .. " - pedidos de novo: " .. tostring(estado.forcados_de_novo or 0)
			.. " - acoes aprendidas: " .. (#ap > 0 and table.concat(ap, ", ") or "nenhuma ainda"));
		linha("Todos os danos levados (novo primeiro): " .. #(estado.danos_log or {})
			.. " - perdas sem golpe ignoradas (veneno / fogo / efeito): " .. tostring(estado.danos_pequenos or 0)
			.. " - dano sem golpe do jogo (efeito): " .. tostring(estado.danos_na_guarda or 0));
		for _, d in ipairs(estado.danos_log or {}) do linha("   " .. d); end
		-- (0.94) acoes do jogo vistas nesta sessao
		for wt_v, por_v in pairs(estado.acoes_vistas or {}) do
			local itens_v = {};
			for chave_v, vezes_v in pairs(por_v.lista) do itens_v[#itens_v + 1] = chave_v .. " x" .. vezes_v; end
			table.sort(itens_v);
			linha("Acoes vistas (arma " .. wt_v .. "): " .. table.concat(itens_v, ", "));
		end
	end
	do
		local ad = {};
		for nome, n in pairs(estado.acoes_diretas or {}) do ad[#ad + 1] = nome .. " " .. n; end
		linha("Pedidos diretos ao jogo: " .. (#ad > 0 and table.concat(ad, ", ") or "nenhum"));
	end
	local ct = estado.contatos_em_voce or {};
	linha(string.format("Contatos de golpes em voce: %d passaram, %d falharam, %d na sua invencibilidade",
		ct.passou or 0, ct.falhou or 0, ct["na invencibilidade"] or 0));
	local gj = estado.golpes_jogo or {};
	linha(string.format("Golpes do jogo em voce: acertou %d (sem perder vida: %d), guardou %d, evitou %d",
		gj.acertou or 0, estado.golpes_sem_vida or 0, gj.guardou or 0, gj.evitou or 0));
	local inv_txt = {};
	for nome, s in pairs(n78.invencibilidade.stats) do
		inv_txt[#inv_txt + 1] = string.format("%s: %d golpes, chegaram em media %d ms depois do inicio (invencibilidade de %d ms)",
			nome, s.n, math.floor(s.soma / math.max(1, s.n) + 0.5), s.janela);
	end
	linha("Invencibilidade: " .. (#inv_txt > 0 and table.concat(inv_txt, " - ") or "nenhum golpe pego na invencibilidade ainda"));
	local partes_inv = {};
	for tipo_i, inf in pairs(estado.inv_informada or {}) do
		partes_inv[#partes_inv + 1] = string.format("tipo %s %s a %s ms", tostring(tipo_i),
			inf.min and tostring(math.floor(inf.min * 1000 + 0.5)) or "-", inf.max and tostring(math.floor(inf.max * 1000 + 0.5)) or "-");
	end
	linha(string.format("Invencibilidade agora: esquiva %d ms (sem nada 217) - informada pelo jogo nesta sessao: %s",
		math.floor(n78.janela_inv(0) * 1000 + 0.5), #partes_inv > 0 and table.concat(partes_inv, " - ") or "nenhuma esquiva ainda"));
	local so_txt = {};
	for motivo, n in pairs(estado.solturas or {}) do so_txt[#so_txt + 1] = motivo .. " " .. n; end
	linha("Monstros soltos (fim da quest / troca de cena): " .. (#so_txt > 0 and table.concat(so_txt, ", ") or "nenhuma vez"));
	if estado.metodos_por_prefixo ~= nil then
		linha("Funcoes achadas pelo comeco do nome (o jogo mudou o nome): " .. table.concat(estado.metodos_por_prefixo, ", "));
	end
	if estado.mensagem ~= "" then linha("Mensagem: " .. estado.mensagem); end
end

--[[
	(0.44) RELATORIO AUTOMATICO
	Um arquivo por vez que o jogo abre, em reframework/data/aviso_gs_prints/. Tem as linhas acima (do
	momento em que foi salvo) e TODAS as defesas da sessao. Salva 10s depois de cada defesa nova (1.07: na luta, 60s) e a cada
	60s enquanto houver monstro grande por perto.
]]
salvar_relatorio = function(forcar)
	local r = estado.relatorio;
	if r == nil then
		local ok_nome, nome = pcall(os.date, "%Y-%m-%d_%H-%M-%S");
		r = { arquivo = "aviso_gs_prints/relatorio_" .. (ok_nome and nome or tostring(math.floor(os.time and os.time() or 0))) .. ".json",
			salvo_em = os.clock(), defesas_salvas = 0, nova_desde = nil };
		estado.relatorio = r;
	end

	local agora_lua = os.clock();
	local total = #(estado.defesas_sessao or {});
	if total ~= r.defesas_salvas and r.nova_desde == nil then r.nova_desde = agora_lua; end

	local tem_monstro = next(monstros) ~= nil;
	local salvar = forcar
		or (r.nova_desde ~= nil and agora_lua - r.nova_desde >= (tem_monstro and 60 or 10)) -- (1.07) 60s na luta
		or (tem_monstro and agora_lua - r.salvo_em >= 60);
	if not salvar then return; end

	local linhas = {};
	pcall(montar_prints, function(texto) linhas[#linhas + 1] = texto; end);

	local defesas = {};
	for _, d in ipairs(estado.defesas_sessao or {}) do
		defesas[#defesas + 1] = {
			hora = d.hora, arma = d.arma, golpe = d.golpe, defesa = d.defesa, ms_antes = d.ms,
			animacao_antes = d.antes, animacao_depois = d.depois, resultado = d.resultado, apertos = d.toques,
			aviso_ms = d.aviso_ms, modo = d.modo, dist = d.dist, virado = d.virado -- (1.00 / 1.06)
		};
	end

	local ok_hora, hora = pcall(os.date, "%Y-%m-%d %H:%M:%S");
	local por_monstro = {};
	for chave_monstro in pairs(conhecimento) do
		local id = chave_monstro;
		local stat = (estado.por_monstro or {})[chave_monstro] or {};
		local a_m, med_m = contar_conhecimento(chave_monstro);
		por_monstro[#por_monstro + 1] = {
			id = id, nome = nomes_monstros[chave_monstro] or stat.nome, animacoes = a_m, medicoes = med_m, cobertura = cobertura(chave_monstro),
			golpes_em_voce_sessao = stat.vistos, previstos_sessao = stat.certos
		};
	end

	json.dump_file(r.arquivo, {
		versao_mod = "1.09", versao_onlygreatsword = "1.51", salvo_as = ok_hora and hora or nil,
		aprendidos_com_outros = estado.aprendidos_outros or 0,
		monstros = por_monstro, prints = linhas, defesas = defesas
	});
	-- (0.47) so a cobertura de cada monstro (para atualizar a "Lista de monstros.txt")
	json.dump_file("aviso_gs_prints/cobertura.json", { salvo_as = ok_hora and hora or nil, monstros = por_monstro });
	r.salvo_em, r.defesas_salvas, r.nova_desde = agora_lua, total, nil;
end

re.on_draw_ui(function()
	if not imgui.tree_node("Defesa Automatica GS v1.09 (OnlyGreatsword v1.51)") then return; end
	local mudou, m_ = false, false;

	m_, op.ligado = imgui.checkbox("Ligado", op.ligado == true);
	mudou = mudou or m_;

	-- Tackle: legitimo ou forcado (sempre um dos dois)
	if imgui.checkbox("Tackle legitimo", op.tackle_modo == "legitimo") then op.tackle_modo = "legitimo"; mudou = true; end
	if imgui.checkbox("Tackle forcado", op.tackle_modo == "forcado") then op.tackle_modo = "forcado"; mudou = true; end

	-- (1.01) Evasiva: legitima ou forcada (marcar uma desmarca a outra); nenhuma marcada = sem esquiva
	if imgui.checkbox("Evasiva legitima", op.esquiva_modo == "legitima") then
		op.esquiva_modo = (op.esquiva_modo == "legitima") and "" or "legitima";
		mudou = true;
	end
	if imgui.checkbox("Evasiva forcada", op.esquiva_modo == "forcada") then
		op.esquiva_modo = (op.esquiva_modo == "forcada") and "" or "forcada";
		mudou = true;
	end
	op.esquivar = op.esquiva_modo ~= "";

	-- (1.05) Tenho earplugs: o rugido nao faz nada em voce - o mod nao defende rugidos
	m_, op.tenho_earplugs = imgui.checkbox("Tenho earplugs", op.tenho_earplugs == true);
	mudou = mudou or m_;
	-- (1.05) Guardar arma forcado: o M4 com a arma na mao guarda a arma na hora
	m_, op.guardar_forcado = imgui.checkbox("Guardar arma forcado", op.guardar_forcado == true);
	mudou = mudou or m_;
	-- (1.05) Funcionar sempre: tambem com a arma guardada (so esquiva: o Tackle precisa da arma na mao)
	m_, op.funcionar_sempre = imgui.checkbox("Funcionar sempre", op.funcionar_sempre == true);
	mudou = mudou or m_;
	if op.funcionar_sempre and not op.esquivar then
		imgui.text("   (com a arma guardada so a esquiva funciona: marque uma das Evasivas)");
	end

	m_, op.tela_previsao = imgui.checkbox("Tela de previsao", op.tela_previsao == true);
	mudou = mudou or m_;
	m_, op.avisar_carga = imgui.checkbox("Avisar carga", op.avisar_carga == true);
	mudou = mudou or m_;
	-- (1.05) proxima carga: qual Charged Slash sai (1, 2 ou 3)
	m_, op.mostrar_proxima = imgui.checkbox("Mostrar proxima carga", op.mostrar_proxima == true);
	mudou = mudou or m_;
	-- (1.03) soltar automatico: na carga 3 (hora perfeita) o mod solta o botao de ataque por voce
	m_, op.soltar_auto = imgui.checkbox("Soltar automatico", op.soltar_auto == true);
	mudou = mudou or m_;
	if (op.avisar_carga or op.soltar_auto) and (op.gs_campo_carga or "") == "" then
		imgui.text("   (aprendendo: carregue o Charged Slash por 2s ou mais, 2 ou 3 vezes)");
	end
	-- (1.05) Desligar ajudas visuais: nada do mod na tela (ele continua funcionando)
	m_, op.sem_visual = imgui.checkbox("Desligar ajudas visuais", op.sem_visual == true);
	mudou = mudou or m_;

	-- posicao e aparencia dos avisos (com exemplos na tela enquanto esta aba estiver aberta)
	if imgui.tree_node("Posicao e aparencia dos avisos") then
		estado.barra_exemplo_ate = os.clock() + 0.3;
		estado.carga_exemplo_ate = os.clock() + 0.3;
		imgui.text("Tela de previsao:");
		m_, op.barra_sempre_visivel = imgui.checkbox("Sempre visivel (desligado: so aparece com golpe vindo)", op.barra_sempre_visivel == true);
		mudou = mudou or m_;
		m_, op.barra_tamanho = imgui.slider_float("Tamanho da barra", op.barra_tamanho or 1, 0.5, 2.0, "%.2f");
		mudou = mudou or m_;
		m_, op.barra_opacidade = imgui.slider_float("Opacidade da barra", op.barra_opacidade or 1, 0.1, 1.0, "%.2f");
		mudou = mudou or m_;
		m_, op.altura_tela = imgui.slider_float("Barra: posicao vertical (0 = topo, 1 = embaixo)", op.altura_tela or 0.7, 0.05, 0.95, "%.2f");
		mudou = mudou or m_;
		m_, op.barra_horizontal = imgui.slider_float("Barra: posicao horizontal (0 = esquerda, 1 = direita)", op.barra_horizontal or 0.5, 0.05, 0.95, "%.2f");
		mudou = mudou or m_;
		imgui.text("Aviso de carga:");
		m_, op.carga_tamanho = imgui.slider_float("Tamanho do aviso de carga", op.carga_tamanho or 1, 0.5, 2.0, "%.2f");
		mudou = mudou or m_;
		m_, op.carga_opacidade = imgui.slider_float("Opacidade do aviso de carga", op.carga_opacidade or 1, 0.1, 1.0, "%.2f");
		mudou = mudou or m_;
		m_, op.carga_vertical = imgui.slider_float("Aviso de carga: posicao vertical (0 = topo, 1 = embaixo)", op.carga_vertical or 0.58, 0.05, 0.95, "%.2f");
		mudou = mudou or m_;
		m_, op.carga_horizontal = imgui.slider_float("Aviso de carga: posicao horizontal (0 = esquerda, 1 = direita)", op.carga_horizontal or 0.5, 0.05, 0.95, "%.2f");
		mudou = mudou or m_;
		imgui.text("Proxima carga:");
		m_, op.prox_tamanho = imgui.slider_float("Tamanho da proxima carga", op.prox_tamanho or 1, 0.5, 2.0, "%.2f");
		mudou = mudou or m_;
		m_, op.prox_opacidade = imgui.slider_float("Opacidade da proxima carga", op.prox_opacidade or 1, 0.1, 1.0, "%.2f");
		mudou = mudou or m_;
		m_, op.prox_vertical = imgui.slider_float("Proxima carga: posicao vertical (0 = topo, 1 = embaixo)", op.prox_vertical or 0.53, 0.05, 0.95, "%.2f");
		mudou = mudou or m_;
		m_, op.prox_horizontal = imgui.slider_float("Proxima carga: posicao horizontal (0 = esquerda, 1 = direita)", op.prox_horizontal or 0.5, 0.05, 0.95, "%.2f");
		mudou = mudou or m_;
		if imgui.button("Voltar ao padrao") then
			op.barra_tamanho, op.barra_opacidade, op.altura_tela, op.barra_horizontal = 1.0, 1.0, 0.70, 0.5;
			op.carga_tamanho, op.carga_opacidade, op.carga_vertical, op.carga_horizontal = 1.0, 1.0, 0.58, 0.5;
			op.prox_tamanho, op.prox_opacidade, op.prox_vertical, op.prox_horizontal = 1.0, 1.0, 0.53, 0.5; -- (1.05)
			mudou = true;
		end
		imgui.tree_pop();
	end

	if mudou then salvar_opcoes(); end
	imgui.tree_pop();
end);


-- =====================================================================================
-- INICIO
-- =====================================================================================

pcall(carregar_opcoes);
pcall(ligar_pontos_de_escrita);
pcall(carregar_conhecimento);
