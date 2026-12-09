local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }

troca(q|	Esta: aviso_gs_v1.00 = aviso_OnlyGreatsword_v1.42.
	Versao 1.00 - MOD NOVO,|,
q|	Esta: aviso_gs_v1.01 = aviso_OnlyGreatsword_v1.43.
	Versao 1.01 (aviso_OnlyGreatsword_v1.43) - (3 lutas 1.00 contra o Chatacabra) 1. MENU: saiu a opcao "Evasiva";
	para ficar sem esquiva e so desmarcar "Evasiva legitima" e "Evasiva forcada" (marcar uma desmarca a outra). A
	ordem agora e a mesma nos dois pares: legitimo primeiro, forcado depois. 2. AVISO DE CARGA: uma cor por nivel -
	amarelo claro (1), amarelo (2), laranja (3) e vermelho (passou da carga); antes o 3 era verde. 3. MEDIDA
	(automatica, sai quando responder): quanto tempo de Tackle ja tinha passado quando o golpe chegou, nos que
	seguraram e nos que derrubaram. O unico Tackle que caiu ja estava no fim de um Tackle anterior: com a medida
	da para saber a partir de quando pedir outro Tackle por cima. Na luta: Tackle forcado saiu 33 de 34 vezes
	(11 seguraram, 1 caiu); o aviso de carga achou o numero da carga (_ChargeLevel) e avisou 128 subidas; a
	esquiva legitima falhou 5 vezes no meio dos seus golpes longos (o jogo so aceita no fim do golpe).
	1.00 (aviso_OnlyGreatsword_v1.42) - MOD NOVO,|, "cabecalho");
troca(q|linha("== Defesa Automatica GS v1.00 (aviso_OnlyGreatsword v1.42) ==");|, q|linha("== Defesa Automatica GS v1.01 (aviso_OnlyGreatsword v1.43) ==");|, "relatorio");
troca(q|imgui.tree_node("Defesa Automatica GS v1.00 (OnlyGreatsword v1.42)")|, q|imgui.tree_node("Defesa Automatica GS v1.01 (OnlyGreatsword v1.43)")|, "menu");
troca(q|versao_mod = "1.00", versao_onlygreatsword = "1.42"|, q|versao_mod = "1.01", versao_onlygreatsword = "1.43"|, "versao");

# 1. opcao "Evasiva" sai: sem esquiva = nenhum modo marcado
troca(q|	esquivar = true,           -- usa a esquiva (golpes de lado / tras e onde o Tackle falha)
	esquiva_modo = "legitima", -- "legitima" (aperta o botao, o jogo decide) ou "forcada" (pedido direto)|,
q|	esquivar = true,           -- (1.01) interno: ha esquiva? (= esquiva_modo marcado; nao aparece no menu)
	esquiva_modo = "legitima", -- "legitima" (aperta o botao, o jogo decide), "forcada" (pedido direto) ou "" (sem esquiva)|, "op");
troca(q|	if op.esquiva_modo ~= "forcada" then op.esquiva_modo = "legitima"; end
|, q|	-- (1.01) a opcao "Evasiva" saiu: sem esquiva = nenhuma das duas marcada ("")
	if op.esquiva_modo ~= "forcada" and op.esquiva_modo ~= "" then op.esquiva_modo = "legitima"; end
	if type(salvo) == "table" and salvo.esquivar == false then op.esquiva_modo = ""; end
	op.esquivar = op.esquiva_modo ~= "";
|, "carregar");
troca(q|	-- Tackle: forcado ou legitimo (um ou outro)
	if imgui.checkbox("Tackle forcado", op.tackle_modo == "forcado") then op.tackle_modo = "forcado"; mudou = true; end
	if imgui.checkbox("Tackle legitimo", op.tackle_modo == "legitimo") then op.tackle_modo = "legitimo"; mudou = true; end

	-- Evasiva: liga / desliga; legitima ou forcada (uma ou outra)
	m_, op.esquivar = imgui.checkbox("Evasiva", op.esquivar == true);
	mudou = mudou or m_;
	if imgui.checkbox("Evasiva legitima", op.esquiva_modo == "legitima") then op.esquiva_modo = "legitima"; mudou = true; end
	if imgui.checkbox("Evasiva forcada", op.esquiva_modo == "forcada") then op.esquiva_modo = "forcada"; mudou = true; end
|, q|	-- Tackle: legitimo ou forcado (sempre um dos dois)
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
|, "menu modos");

# 2. cores do aviso de carga
troca(q|	if passou then texto, cor = "PASSOU DA CARGA", COR.impossivel;
	elseif nivel == 3 then texto, cor = "CARGA 3 - SOLTE AGORA!", COR.agora;
	elseif nivel == 2 then texto, cor = "CARGA 2 - PODE SOLTAR", COR.power_guard;
	else texto, cor = "CARGA 1 - PODE SOLTAR", COR.guarda; end|,
q|	-- (1.01) uma cor por nivel: amarelo claro (1), amarelo (2), laranja (3); passou da carga: vermelho
	if passou then texto, cor = "PASSOU DA CARGA", COR.impossivel;
	elseif nivel == 3 then texto, cor = "CARGA 3 - SOLTE AGORA!", CORES_CARGA[3];
	elseif nivel == 2 then texto, cor = "CARGA 2 - PODE SOLTAR", CORES_CARGA[2];
	else texto, cor = "CARGA 1 - PODE SOLTAR", CORES_CARGA[1]; end|, "cores texto");
troca(q|	draw.filled_rect(x, y, larg, alt, o(recente and cor or COR.trilha));
	local q = 14 * e;
	for i = 1, 3 do
		local xq = x + 10 * e + (i - 1) * (q + 6 * e);
		local acesa = (not passou) and i <= nivel;
		draw.filled_rect(xq, y + (alt - q) / 2, q, q, o(acesa and (recente and COR.sombra or cor) or COR.sombra));
	end
	local xt = x + 10 * e + 3 * (q + 6 * e) + 6 * e;
	local yt = y + alt / 2 - 7;
	draw.text(texto, xt + 1, yt + 1, o(COR.sombra));
	draw.text(texto, xt, yt, o(recente and COR.texto or cor));|,
q|	-- o aviso acende (fundo na cor do nivel) quando o nivel acabou de subir
	draw.filled_rect(x, y, larg, alt, o(recente and cor or COR.trilha));
	local q = 14 * e;
	for i = 1, 3 do
		local xq = x + 10 * e + (i - 1) * (q + 6 * e);
		-- (1.01) cada quadradinho com a cor do seu nivel (vermelhos quando passou da carga)
		local cor_q = CINZA_CARGA;
		if passou then cor_q = COR.impossivel;
		elseif i <= nivel then cor_q = CORES_CARGA[i]; end
		if recente and cor_q ~= CINZA_CARGA then cor_q = COR.sombra; end
		draw.filled_rect(xq, y + (alt - q) / 2, q, q, o(cor_q));
	end
	local xt = x + 10 * e + 3 * (q + 6 * e) + 6 * e;
	local yt = y + alt / 2 - 7;
	if recente then
		-- fundo claro: texto preto (no vermelho, branco)
		draw.text(texto, xt, yt, o(passou and COR.texto or COR.sombra));
	else
		draw.text(texto, xt + 1, yt + 1, o(COR.sombra));
		draw.text(texto, xt, yt, o(cor));
	end|, "cores desenho");
troca(q|-- o aviso na tela: 3 quadradinhos|, q|-- (1.01) cores do aviso de carga (formato 0xAABBGGRR): amarelo claro, amarelo, laranja; cinza = nivel ainda nao chegou
local CORES_CARGA = { 0xFF99FFFF, 0xFF00D7FF, 0xFF0080FF };
local CINZA_CARGA = 0xFF505050;

-- o aviso na tela: 3 quadradinhos|, "cores tabela");

# 3. medida: tempo de Tackle quando o golpe chegou
troca(q|			estado.acao_nome_ultimo = nome;
			estado.acao_cat_ultimo = cat;
|, q|			estado.acao_nome_ultimo = nome;
			estado.acao_cat_ultimo = cat;
			estado.acao_inicio_em = os.clock(); -- (1.01) quando a acao atual comecou
|, "inicio acao");
troca(q|				sem_combo = casado.sem_combo, diag = casado.diag, geometria = casado.geometria -- (1.39)
|, q|				sem_combo = casado.sem_combo, diag = casado.diag, geometria = casado.geometria, -- (1.39)
				-- (1.01) medida: quanto tempo de Tackle ja tinha passado quando o golpe chegou
				tackle_idade = (string.find(estado.acao_nome_ultimo or "", "Tackle", 1, true) ~= nil and estado.acao_inicio_em ~= nil)
					and (os.clock() - estado.acao_inicio_em) or nil
|, "verificacao");
troca(q|			local falha_txt = (v.defesa == "tackle") and "CAIU (o Tackle nao segurou)" or "LEVOU DANO";
|, q|			local falha_txt = (v.defesa == "tackle") and "CAIU (o Tackle nao segurou)" or "LEVOU DANO";
			-- (1.01) medida: tempo de Tackle quando o golpe chegou, nos que seguraram e nos que derrubaram
			if v.defesa == "tackle" and v.tackle_idade ~= nil then
				estado.tackle_idades = estado.tackle_idades or { ok = {}, caiu = {} };
				local lista_t = deu_certo and estado.tackle_idades.ok or estado.tackle_idades.caiu;
				lista_t[#lista_t + 1] = math.floor(v.tackle_idade * 1000 + 0.5);
				if #lista_t > 60 then table.remove(lista_t, 1); end
				if v.diag ~= nil then v.diag.tackle_ms = math.floor(v.tackle_idade * 1000 + 0.5); end
			end
|, "medida conferir");
troca(q|			.. " - golpes que a sua invencibilidade ja cobria (nada por cima): " .. tostring(estado.cobertos_pela_esquiva or 0));
	end
|, q|			.. " - golpes que a sua invencibilidade ja cobria (nada por cima): " .. tostring(estado.cobertos_pela_esquiva or 0));
	end
	do
		local ti = estado.tackle_idades or { ok = {}, caiu = {} };
		linha(string.format("Tackle (medida 1.01): tempo de Tackle quando o golpe chegou (ms) - segurou: %s - caiu: %s",
			#ti.ok > 0 and table.concat(ti.ok, ", ") or "-", #ti.caiu > 0 and table.concat(ti.caiu, ", ") or "-"));
	end
|, "relatorio medida");
troca(q|			aviso_ms = d.aviso_ms, modo = d.modo -- (1.00)|, q|			aviso_ms = d.aviso_ms, modo = d.modo, tackle_ms = d.tackle_ms -- (1.00 / 1.01)|, "relatorio defesas");
print $s;
