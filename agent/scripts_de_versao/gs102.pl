local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_bloco { my ($ini_txt, $fim_txt, $novo, $nome) = @_; my $i = index($s, $ini_txt); die "$nome ini" if $i < 0; my $f = index($s, $fim_txt, $i); die "$nome fim" if $f < 0; substr($s, $i, $f - $i) = $novo; }

troca(q|	Esta: aviso_gs_v1.01 = aviso_OnlyGreatsword_v1.43.
	Versao 1.01 (aviso_OnlyGreatsword_v1.43) -|,
q|	Esta: aviso_gs_v1.02 = aviso_OnlyGreatsword_v1.44.
	Versao 1.02 (aviso_OnlyGreatsword_v1.44) - AVISO DE CARGA (pedido do usuario): a hora perfeita de soltar (carga 3)
	fica VERMELHA e acesa ate soltar; passou do ponto fica AZUL e aceso. Antes disso: carregando (amarelo claro),
	carga 1 (amarelo), carga 2 (laranja) - o aviso agora aparece desde o comeco da carga. PASSOU DO PONTO: vale se o
	nivel do jogo passar de 3 ou voltar depois da 3; se o jogo mostrar isso em outro numero, o mod acha sozinho
	(um numero que nao muda antes da carga 3 e sempre muda um tempo depois dela, em 2 cargas ou mais). O relatorio
	mostra as ultimas cargas (nivel@segundos) para conferir.
	1.01 (aviso_OnlyGreatsword_v1.43) -|, "cabecalho");
troca(q|linha("== Defesa Automatica GS v1.01 (aviso_OnlyGreatsword v1.43) ==");|, q|linha("== Defesa Automatica GS v1.02 (aviso_OnlyGreatsword v1.44) ==");|, "relatorio");
troca(q|imgui.tree_node("Defesa Automatica GS v1.01 (OnlyGreatsword v1.43)")|, q|imgui.tree_node("Defesa Automatica GS v1.02 (OnlyGreatsword v1.44)")|, "menu");
troca(q|versao_mod = "1.01", versao_onlygreatsword = "1.43"|, q|versao_mod = "1.02", versao_onlygreatsword = "1.44"|, "versao");

troca(q|	gs_carga_base = 0,         -- (achado sozinho) valor desse numero com a carga vazia
|, q|	gs_carga_base = 0,         -- (achado sozinho) valor desse numero com a carga vazia
	gs_campo_sobrecarga = "",  -- (1.02, achado sozinho) numero do jogo que muda quando passa do ponto (se o nivel nao mostrar)
|, "op");
troca(q|	return string.find(l, "charge", 1, true) ~= nil or string.find(l, "lv", 1, true) ~= nil
		or string.find(l, "level", 1, true) ~= nil;|,
q|	return string.find(l, "charge", 1, true) ~= nil or string.find(l, "lv", 1, true) ~= nil
		or string.find(l, "level", 1, true) ~= nil or string.find(l, "heat", 1, true) ~= nil; -- (1.02) "OverHeat" = passou do ponto|, "nomes");

troca_bloco("-- a cada quadro: esta carregando? qual o nivel?", "local salvar_relatorio;", <<'FIM', "bloco da carga");
--[[
	(1.02) PASSOU DO PONTO (sobrecarga): o jogo pode mostrar isso no proprio nivel (passa de 3 ou volta) ou em outro
	numero da arma ("OverHeat"). Para o outro numero, o mod acha sozinho, como no nivel: um numero que NAO muda
	antes da carga 3 e muda sempre um tempo depois dela (0,2s ou mais), em 2 cargas ou mais, com quase o mesmo
	atraso (ate 0,2s de diferenca). Fica salvo nas opcoes.
]]
local function sobrecarga_comecar(arma)
	carga.sobra_regs, carga.sobra_inicial = nil, nil;
	if (op.gs_campo_sobrecarga or "") ~= "" then
		carga.sobra_inicial = ler_candidato(arma, op.gs_campo_sobrecarga);
		return;
	end
	if carga.cand_sobra == nil then
		carga.cand_sobra = {};
		for _, nome in ipairs(montar_candidatos(arma)) do
			if nome ~= op.gs_campo_carga then carga.cand_sobra[#carga.cand_sobra + 1] = nome; end
		end
	end
	carga.sobra_regs = {};
	for _, nome in ipairs(carga.cand_sobra) do
		carga.sobra_regs[nome] = { ultimo = ler_candidato(arma, nome), antes3 = false, depois3 = nil };
	end
end

local function sobrecarga_observar(arma, momento)
	for nome, r in pairs(carga.sobra_regs or {}) do
		if not r.antes3 and r.depois3 == nil then
			local v = ler_candidato(arma, nome);
			if v ~= r.ultimo then
				if carga.chegou3_em == nil then
					if momento - carga.inicio >= 0.15 then r.antes3 = true; end -- (os primeiros 0,15s so acertam o inicio)
				else
					r.depois3 = momento - carga.chegou3_em;
				end
				r.ultimo = v;
			end
		end
	end
end

local function sobrecarga_avaliar(momento)
	if carga.sobra_regs == nil or carga.chegou3_em == nil or momento - carga.chegou3_em < 0.3 then return; end
	carga.notas_sobra = carga.notas_sobra or {};
	for nome, r in pairs(carga.sobra_regs) do
		local nota = carga.notas_sobra[nome] or { sim = 0, nao = 0, atrasos = {} };
		carga.notas_sobra[nome] = nota;
		if r.antes3 then
			nota.nao = nota.nao + 1;
		elseif r.depois3 ~= nil and r.depois3 >= 0.2 then
			nota.sim = nota.sim + 1;
			nota.atrasos[#nota.atrasos + 1] = r.depois3;
		end
	end
	for nome, nota in pairs(carga.notas_sobra) do
		if nota.sim >= 2 and nota.nao == 0 then
			local menor, maior_a = 99, 0;
			for _, a in ipairs(nota.atrasos) do menor, maior_a = math.min(menor, a), math.max(maior_a, a); end
			if maior_a - menor <= 0.2 then
				op.gs_campo_sobrecarga = nome;
				salvar_opcoes();
				estado.mensagem = "Aviso de carga: sinal de passou do ponto achado (" .. nome .. ").";
				return;
			end
		end
	end
end

-- a cada quadro: esta carregando? qual o nivel? passou do ponto? (e, enquanto procura, como cada numero muda)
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
	local carregando = eh_gs and estado.acao_cat_ultimo == 2 and string.find(atual, "Charge", 1, true) ~= nil
		and string.find(atual, "Tackle", 1, true) == nil;

	if carregando and not carga.carregando then
		carga.carregando, carga.inicio, carga.acao = true, momento, atual;
		carga.nivel, carga.maior, carga.subiu_em = nil, nil, -100;
		carga.passou, carga.chegou3_em, carga.seq = false, nil, {};
		carga.registros = nil;
		if (op.gs_campo_carga or "") == "" then
			if carga.candidatos == nil then carga.candidatos = montar_candidatos(arma); end
			carga.registros = {};
			for _, nome in ipairs(carga.candidatos) do
				local v = ler_candidato(arma, nome);
				carga.registros[nome] = { ultimo = v, inicial = v, subidas = 0, ruim = false, parou = false, subiu_em = nil };
			end
		else
			pcall(sobrecarga_comecar, arma);
		end
	elseif not carregando and carga.carregando then
		carga.carregando = false;
		local duracao = momento - carga.inicio;
		-- (1.02) como foi esta carga (nivel@segundos), para o relatorio
		if duracao >= 1.0 and carga.seq ~= nil and #carga.seq > 0 then
			carga.ultimas = carga.ultimas or {};
			table.insert(carga.ultimas, 1, table.concat(carga.seq, " ") .. string.format(" soltou@%.2f", duracao));
			if #carga.ultimas > 8 then table.remove(carga.ultimas); end
		end
		pcall(sobrecarga_avaliar, momento);
		carga.nivel, carga.passou = nil, false;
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
		-- (1.02) passou do ponto: o nivel passou de 3 ou voltou depois da 3, ou o sinal do jogo (achado sozinho) mudou
		local passou = nivel > 3 or (carga.maior >= 3 and nivel < carga.maior);
		if not passou and carga.chegou3_em ~= nil and (op.gs_campo_sobrecarga or "") ~= "" and carga.sobra_inicial ~= nil then
			local vs = ler_candidato(arma, op.gs_campo_sobrecarga);
			if vs ~= nil and vs ~= carga.sobra_inicial then passou = true; end
		end
		if passou and not carga.passou then
			carga.passou_vezes = (carga.passou_vezes or 0) + 1;
			if carga.seq ~= nil and #carga.seq < 12 then
				carga.seq[#carga.seq + 1] = string.format("passou@%.2f", momento - carga.inicio);
			end
		end
		carga.passou = passou;
		if (op.gs_campo_sobrecarga or "") == "" then pcall(sobrecarga_observar, arma, momento); end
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
	(1.02) CORES DO AVISO DE CARGA (formato 0xAABBGGRR): carregando = amarelo claro, carga 1 = amarelo,
	carga 2 = laranja, carga 3 (a hora perfeita de soltar) = vermelho, passou do ponto = azul. Cinza = o nivel
	daquele quadradinho ainda nao chegou.
]]
local CORES_CARGA = { [0] = 0xFF99FFFF, 0xFF00D7FF, 0xFF0080FF, 0xFF2020FF };
local AZUL_CARGA = 0xFFFF8C1E;
local CINZA_CARGA = 0xFF505050;

-- o aviso na tela: 3 quadradinhos (um por nivel) e o texto. Na carga 3 (hora perfeita) e quando passou do ponto o
-- aviso fica aceso; nos outros niveis ele acende so quando o nivel sobe
local function desenhar_carga()
	if not op.ligado or not op.avisar_carga then return; end
	local exemplo = estado.carga_exemplo_ate ~= nil and os.clock() < estado.carga_exemplo_ate;
	local nivel = carga.nivel;
	local recente = os.clock() - (carga.subiu_em or -100) < 0.35;
	local passou = carga.passou == true;
	if exemplo then
		-- exemplo no menu: carregando, 1, 2, 3 e passou do ponto (1 segundo cada)
		nivel = math.floor(os.clock() % 5);
		passou = nivel >= 4;
		recente = (os.clock() % 1) < 0.35;
	elseif not carga.carregando or nivel == nil or nivel < 0 then
		return;
	end
	local texto, cor;
	if passou then texto, cor = "PASSOU DO PONTO", AZUL_CARGA;
	elseif nivel >= 3 then texto, cor = "CARGA 3 - SOLTE AGORA!", CORES_CARGA[3];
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
	local larg, alt = 300 * e, 34 * e;
	local x = largura_t * (op.carga_horizontal or 0.5) - larg / 2;
	local y = altura_t * (op.carga_vertical or 0.58);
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

FIM

# relatorio: passou do ponto e as ultimas cargas
troca(q|			#cand_txt > 0 and table.concat(cand_txt, ", ") or "nenhum ainda"));
	end
|, q^			#cand_txt > 0 and table.concat(cand_txt, ", ") or "nenhum ainda"));
		local sob = {};
		for nome, nota in pairs(c.notas_sobra or {}) do
			if nota.sim > 0 or nota.nao > 0 then sob[#sob + 1] = string.format("%s %d/%d", nome, nota.sim, nota.nao); end
		end
		table.sort(sob);
		linha(string.format("Passou do ponto (1.02): %d vezes - sinal do jogo: %s - candidatos (certas/erradas): %s - ultimas cargas (nivel@segundos): %s",
			c.passou_vezes or 0, (op.gs_campo_sobrecarga ~= "" and op.gs_campo_sobrecarga) or "pelo nivel / procurando",
			#sob > 0 and table.concat(sob, ", ") or "-", #(c.ultimas or {}) > 0 and table.concat(c.ultimas, " | ") or "-"));
	end
^, "relatorio carga");
print $s;
