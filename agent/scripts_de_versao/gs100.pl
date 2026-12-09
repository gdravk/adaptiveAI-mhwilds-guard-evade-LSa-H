use strict; use warnings;
# Monta o mod novo (so Great Sword) a partir do aviso_lanca_v1.42.lua + codigo novo.
# Uso: perl gs100.pl aviso_lanca_v1.42.lua toque_padrao.lua > aviso_gs_v1.00.lua
my ($fonte, $toque_arq) = @ARGV;
open(my $f, "<:raw", $fonte) or die "fonte: $!"; my @L = <$f>; close $f;
open(my $t, "<:raw", $toque_arq) or die "toque: $!"; local $/; my $TOQUE = <$t>; close $t; $/ = "\n";
my $out = "";
sub R {
	my ($a, $b, @subs) = @_;
	my $txt = join("", @L[$a - 1 .. $b - 1]);
	while (@subs) {
		my ($re, $rep, $n) = splice(@subs, 0, 3);
		my $c = () = $txt =~ /$re/g;
		die "troca falhou ($a-$b): $re (achou $c, queria $n)\n" if $c != $n;
		$txt =~ s/$re/$rep/g;
	}
	$out .= $txt;
}
sub T { $out .= $_[0]; }

# ---------------------------------------------------------------- cabecalho
T(<<'FIM');
---@diagnostic disable: undefined-global

--[[
	Defesa Automatica GS - Monster Hunter Wilds (REFramework) - SO A GREAT SWORD
	Nomes: cada versao tem 2 copias iguais - greatsword/aviso_gs_vX.YY.lua (numeracao propria, desde 1.00) e,
	na raiz do projeto, aviso_OnlyGreatsword_vX.YY.lua (a numeracao continua a do aviso_lanca, desde 1.42).
	Esta: aviso_gs_v1.00 = aviso_OnlyGreatsword_v1.42.
	Versao 1.00 - MOD NOVO, SO DA GREAT SWORD (feito a partir do aviso_lanca 1.42; tudo das outras armas saiu).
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


FIM
R(309, 333); # AJUSTES

T(<<'FIM');

-- Opcoes do jogador (salvas em aviso_gs_opcoes.json)
local op = {
	-- menu
	ligado = true,             -- liga / desliga o mod (defesas e avisos na tela)
	tackle_modo = "forcado",   -- "forcado" (a qualquer momento) ou "legitimo" (so quando o jogo aceita)
	esquivar = true,           -- usa a esquiva (golpes de lado / tras e onde o Tackle falha)
	esquiva_modo = "legitima", -- "legitima" (aperta o botao, o jogo decide) ou "forcada" (pedido direto)
	tela_previsao = true,      -- barra de previsao na tela
	avisar_carga = true,       -- aviso da hora em que a carga 1, 2 e 3 ficou pronta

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

	-- tempos (ms antes do golpe)
	tackle_ms = 150,
	esquiva_ms_grande = 150,
	segurar_depois_ms = 250,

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
	if op.esquiva_modo ~= "forcada" then op.esquiva_modo = "legitima"; end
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


FIM
R(583, 701); # relogio, jogador e animacoes
T("\n\n");
R(704, 796); # conhecimento: cabecalho, conhecimento inicial, copiar
T(<<'FIM');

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

FIM
R(819, 887); # agrupar, grupos_de, aprender
T("\n");
R(889, 1096); # monstros
T("\n\n");
R(1099, 1109); # impactos: cabecalho e tabelas das defesas
T(<<'FIM');

pcall(function()
	local salvo = json.load_file("aviso_gs_defesas.json");
	if type(salvo) == "table" and type(salvo.golpes) == "table" then
		for chave, nivel in pairs(salvo.golpes) do defesas_aprendidas[chave] = nivel; end
	end
end);

FIM
R(1179, 1303, qr/\("lanca:" \.\. m\.variante/, '("grande:" .. m.variante', 1); # e_palico e ao_impacto
T("\n");
R(1341, 1350); # gancho do impacto
T(<<'FIM');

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
FIM
R(1368, 1429); # inicio do bloco, aprender_golpe_em, gancho da invencibilidade
R(1438, 1916,
	qr/\tlocal salvo = json\.load_file\("aviso_lanca_ativacoes\.json"\);\n\tif type\(salvo\) == "table" then ativacoes = salvo; end\n/,
	"\tlocal salvo = json.load_file(\"aviso_gs_ativacoes.json\");\n\t-- (1.00) primeira vez: as areas de ataque do mod antigo (aviso_lanca) sao o ponto de partida\n\tif type(salvo) ~= \"table\" then salvo = json.load_file(\"aviso_lanca_ativacoes.json\"); end\n\tif type(salvo) == \"table\" then ativacoes = salvo; end\n", 1,
	qr/pcall\(json\.dump_file, "aviso_lanca_ativacoes\.json", ativacoes\)/, 'pcall(json.dump_file, "aviso_gs_ativacoes.json", ativacoes)', 1,
	qr/Guardado em aviso_lanca_ativacoes\.json\./, 'Guardado em aviso_gs_ativacoes.json.', 1);
T(<<'FIM');

--[[
	(0.89) PEDIDO DIRETO DE ACAO: pede ao jogo a acao do jogador (o mesmo pedido que o botao gera).
	Great Sword: Tackle = (2, 15); esquiva = aprendida das suas esquivas (padrao 1, 19).
	Nao anula golpe, nao da invencibilidade, nao muda nenhum valor do jogo.
]]
FIM
R(2031, 2056); # acao_direta e tipo_arma
T(<<'FIM');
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
	return nil;
end;
FIM
R(2129, 2145); # stamina e forcar
T(<<'FIM');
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
FIM
R(2234, 2242); # exporta e fecha o bloco
T("\n");
R(2244, 2600, qr/GOLPES DA LS, LEITURA E PESQUISA/, 'ACAO DO CACADOR', 1); # geometria, raiva / cansaco, golpe pelo jogo
T(<<'FIM');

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
		if string.sub(nome, 1, 6) == "cDodge" and string.find(nome, "To", 7, true) == nil then tipo = "esquiva"; end
		local fp = estado.forcado_pendente;
		local confere = fp ~= nil and ((fp.tipo == "tackle" and string.find(nome, "Tackle", 1, true) ~= nil)
			or (fp.tipo == "esquiva" and (string.find(nome, "Dodge", 1, true) ~= nil or (function()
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
				if fp.padrao and fp.tipo == "esquiva" and r.ok == 0 and r.falha >= 3 and fp.wt ~= nil then
					op.acoes_aprendidas[tostring(fp.wt)] = op.acoes_aprendidas[tostring(fp.wt)] or {};
					op.acoes_aprendidas[tostring(fp.wt)][fp.tipo .. "_padrao_ruim"] = true;
					salvar_opcoes();
				end
			end
		end
		if tipo ~= nil then
			op.acoes_aprendidas[wt_v] = op.acoes_aprendidas[wt_v] or {};
			local atual = op.acoes_aprendidas[wt_v][tipo];
			local melhor = atual == nil or (string.find(nome, "Front", 1, true) ~= nil
				and not string.find(tostring(atual.nome), "Front", 1, true));
			if melhor and not (atual ~= nil and atual.cat == cat and atual.idx == idx) then
				op.acoes_aprendidas[wt_v][tipo] = { cat = cat, idx = idx, nome = nome };
				salvar_opcoes();
			end
		end
	end);
end);

FIM
R(2782, 2792); # por quadro e fecha o bloco
T(<<'FIM');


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
FIM
T($TOQUE);
T(<<'FIM');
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

FIM
R(3120, 3148); # teclas_agora, escrita, conjunto_de_comandos
T(<<'FIM');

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

FIM
R(3241, 3431); # escrita segura (escreve os botoes)
T(<<'FIM');


-- =====================================================================================
-- 7. DEFESA (TACKLE E ESQUIVA)
-- =====================================================================================

local NOME_ACAO = { tackle = "Tackle", esquiva = "esquiva" };

--[[
	PERFIL DA GREAT SWORD
	  - niveis: Tackle 1, esquiva 2 (a defesa de um golpe so sobe depois de 2 falhas seguidas nele);
	  - o Tackle so segura de frente: golpe de lado / tras comeca na esquiva;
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

FIM
R(3975, 4002); # jogadores na cacada
T(<<'FIM');

-- pode agir agora? (devolve verdadeiro/falso e o motivo quando nao pode)
local function pode_defender()
	local cacador = meu_cacador();
	if cacador == nil then return false, "sem cacador"; end

	local chave_perfil, perfil, classe = perfil_da_arma(cacador);
	estado.perfil, estado.chave_perfil = perfil, chave_perfil;
	if perfil == nil then return false, "nao e a Great Sword (" .. tostring(classe) .. ")"; end

	if cacador:call("get_IsWeaponOn") ~= true then return false, "arma guardada: o mod nao faz nada"; end

	return true, "";
end

FIM
R(4018, 4020); # marcar
T("\n");
R(4031, 4048); # toque gravado
T(<<'FIM');

local NOME_NIVEL = NOME_ACAO;

FIM
R(4324, 4392); # posicao no perfil, golpe especial, nivel inicial, chave do golpe
T(<<'FIM');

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
	d.modo = (defesa == "tackle" and op.tackle_modo) or (defesa == "esquiva" and op.esquiva_modo) or nil;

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
	if op.esquiva_modo == "forcada" and n78.forcar("esquiva", "esquiva") then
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

			-- a defesa e escolhida quando o golpe entra na janela e fica fixa ate o impacto
			if p.nivel == nil and falta <= janela_decisao and not longe then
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

			local defesa = p.defesa;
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
			if deu_certo then
				estado.ultimo_resultado = "defendeu com " .. nome_def .. " (" .. v.chave .. ")";
				if n78.falhas_seguidas[v.chave] ~= nil then n78.falhas_seguidas[v.chave] = nil; mudou = true; end
				if v.diag ~= nil then v.diag.resultado = (v.defesa == "tackle") and "OK (nao caiu)" or "OK (sem dano)"; end
			elseif v.sem_combo then
				if v.diag ~= nil then v.diag.resultado = falha_txt; end
				estado.ultimo_resultado = "FALHOU com a esquiva de reserva (" .. v.chave .. ") - aprendizado nao muda";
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

local function planejar_defesa()
	teclas_agora = {};
	pcall(conferir_defesas);

	--[[
		(0.81) REGRA: com a arma guardada o mod nao faz NADA - nenhum botao apertado e nenhum toque gravado
		continua (ele so continua lendo o jogo e aprendendo). Desligado no menu: o mesmo.
	]]
	local arma_guardada = false;
	pcall(function()
		local cacador_g = meu_cacador();
		arma_guardada = cacador_g ~= nil and cacador_g:call("get_IsWeaponOn") ~= true;
	end);
	if arma_guardada or not op.ligado then
		toque.quadro = nil;
		estado.motivo_parado = arma_guardada and "arma guardada: o mod nao faz nada" or "desligado";
		preparar_escrita();
		return;
	end

	decidir_botoes();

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


FIM
R(5714, 5803, qr/tostring\(combo\.animacao\)/, 'tostring(estado.acao_nome_ultimo)', 2); # acompanhamento (comeco)
T(<<'FIM');
		local anim_nova = tostring(banco) .. ":" .. tostring(id_cacador);
		estado.anim_cacador = anim_nova;
FIM
R(5829, 5955, qr/d\.depois = combo\.animacao or "\?"/, 'd.depois = estado.acao_nome_ultimo or estado.anim_cacador or "?"', 1); # acompanhamento (resto)
T("\n\n");
R(5958, 5976, qr/7\. BARRA DE AVISO NA TELA/, '8. BARRA DE PREVISAO E AVISO DE CARGA', 1); # cores
T(<<'FIM');

-- o que a barra mostra: a defesa escolhida para o golpe (ou, antes da escolha, pelo tipo do golpe)
local function estilo_do_golpe(guarda, defesa)
	if defesa == "esquiva" then return "ESQUIVA", COR.impossivel; end
	if guarda == 2 or guarda == 3 or guarda == 4 then return "TACKLE (golpe forte)", COR.power_guard; end
	return "TACKLE", COR.guarda;
end

FIM
R(5990, 5995); # texto_com_sombra e comeco da barra
R(6007, 6080,
	qr/if not op\.ativado or op\.barra_desligada then return; end -- \(0\.77\) "Desligar a barra"/, 'if not op.ligado or not op.tela_previsao then return; end -- (1.00) "Tela de previsao"', 1,
	qr/visiveis\[#visiveis \+ 1\] = \{ falta = falta, guarda = p\.guarda \};/, 'visiveis[#visiveis + 1] = { falta = falta, guarda = p.guarda, defesa = p.defesa };', 1,
	qr/estilo_do_golpe\(v\.guarda\)/, 'estilo_do_golpe(v.guarda, v.defesa)', 1,
	qr/estilo_do_golpe\(proximo\.guarda\)/, 'estilo_do_golpe(proximo.guarda, proximo.defesa)', 1);
T(<<'FIM');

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
	local carregando = eh_gs and estado.acao_cat_ultimo == 2 and string.find(atual, "Charge", 1, true) ~= nil
		and string.find(atual, "Tackle", 1, true) == nil;

	if carregando and not carga.carregando then
		carga.carregando, carga.inicio, carga.acao = true, momento, atual;
		carga.nivel, carga.maior, carga.subiu_em = nil, nil, -100;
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
		carga.nivel = nil;
		if carga.registros ~= nil then
			carga_avaliar(momento - carga.inicio);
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
		carga.nivel = nivel;
		if carga.maior == nil or nivel > carga.maior then carga.maior = nivel; end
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

-- o aviso na tela: 3 quadradinhos (um por nivel) e o texto; o aviso inteiro acende quando o nivel sobe
local function desenhar_carga()
	if not op.ligado or not op.avisar_carga then return; end
	local exemplo = estado.carga_exemplo_ate ~= nil and os.clock() < estado.carga_exemplo_ate;
	local nivel = carga.nivel;
	local recente = os.clock() - (carga.subiu_em or -100) < 0.35;
	if exemplo then
		nivel = 1 + math.floor(os.clock() % 4);
		recente = (os.clock() % 1) < 0.35;
	elseif not carga.carregando or nivel == nil or nivel < 1 then
		return;
	end
	local passou = nivel > 3 or (not exemplo and carga.maior ~= nil and nivel < carga.maior);
	local texto, cor;
	if passou then texto, cor = "PASSOU DA CARGA", COR.impossivel;
	elseif nivel == 3 then texto, cor = "CARGA 3 - SOLTE AGORA!", COR.agora;
	elseif nivel == 2 then texto, cor = "CARGA 2 - PODE SOLTAR", COR.power_guard;
	else texto, cor = "CARGA 1 - PODE SOLTAR", COR.guarda; end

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
	draw.filled_rect(x, y, larg, alt, o(recente and cor or COR.trilha));
	local q = 14 * e;
	for i = 1, 3 do
		local xq = x + 10 * e + (i - 1) * (q + 6 * e);
		local acesa = (not passou) and i <= nivel;
		draw.filled_rect(xq, y + (alt - q) / 2, q, q, o(acesa and (recente and COR.sombra or cor) or COR.sombra));
	end
	local xt = x + 10 * e + 3 * (q + 6 * e) + 6 * e;
	local yt = y + alt / 2 - 7;
	draw.text(texto, xt + 1, yt + 1, o(COR.sombra));
	draw.text(texto, xt, yt, o(recente and COR.texto or cor));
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

	local ok_defesa, erro_defesa = pcall(planejar_defesa);
	if not ok_defesa then teclas_agora = {}; escrita = {}; estado.mensagem = "erro defesa: " .. tostring(erro_defesa); end
end);


-- =====================================================================================
-- 9. MENU E RELATORIO (REFramework > Script Generated UI > "Defesa Automatica GS")
-- =====================================================================================

FIM
R(6494, 6524); # cobertura e conhecimento
T(<<'FIM');

-- (0.44) monta as linhas do relatorio; "linha" recebe cada linha
local function montar_prints(linha)
	local momento = agora();
	linha("== Defesa Automatica GS v1.00 (aviso_OnlyGreatsword v1.42) ==");

	local cacador = meu_cacador();
	local sacada = cacador and cacador:call("get_IsWeaponOn");
	local _, perfil_atual = perfil_da_arma(cacador or {});
	linha(string.format("Arma: %s - sacada: %s - mod: %s - Tackle: %s - esquiva: %s - jogadores: %d",
		perfil_atual and perfil_atual.nome or tostring(pesquisa.arma_tipo), tostring(sacada),
		not op.ligado and "desligado" or (estado.motivo_parado == "" and "agindo" or ("parado: " .. tostring(estado.motivo_parado))),
		op.tackle_modo, op.esquivar and op.esquiva_modo or "desligada", jogadores_na_cacada()));
	linha(string.format("Tempos (ms antes do golpe): Tackle %d - esquiva %d (+%d ms pela invencibilidade de agora) - segurar depois %d - tela de previsao %s - avisar carga %s",
		op.tackle_ms, op.esquiva_ms_grande, math.floor(n78.extra_inv(0, 0.2) * 1000 + 0.5), op.segurar_depois_ms,
		op.tela_previsao and "ligada" or "desligada", op.avisar_carga and "ligado" or "desligado"));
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
			.. " - golpes que a sua invencibilidade ja cobria (nada por cima): " .. tostring(estado.cobertos_pela_esquiva or 0));
	end

	-- historico das defesas
	linha("Ultimas defesas (nova primeiro): defesa - ms antes do golpe - sua acao antes -> 0,25s depois - resultado");
	if #(estado.historico or {}) == 0 then linha("   (nenhuma ainda)"); end
	for _, d in ipairs(estado.historico or {}) do
		linha(string.format("   %s (%s) - %d ms - %s -> %s - %s", NOME_ACAO[d.defesa] or tostring(d.defesa), tostring(d.modo or "-"),
			d.ms, tostring(d.antes), tostring(d.depois or "..."), tostring(d.resultado)));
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
	momento em que foi salvo) e TODAS as defesas da sessao. Salva 10s depois de cada defesa nova e a cada
	60s enquanto houver monstro grande por perto.
]]
FIM
R(6823, 6874,
	qr/aviso_lanca_prints\//, 'aviso_gs_prints/', 2,
	qr/versao_mod = "1\.42"/, 'versao_mod = "1.00", versao_onlygreatsword = "1.42"', 1,
	qr/aviso_ms = d\.aviso_ms, preso_em_golpe = d\.preso_em_golpe, trava_recente = d\.trava_recente -- \(0\.85\)/, 'aviso_ms = d.aviso_ms, modo = d.modo -- (1.00)', 1);
T(<<'FIM');

re.on_draw_ui(function()
	if not imgui.tree_node("Defesa Automatica GS v1.00 (OnlyGreatsword v1.42)") then return; end
	local mudou, m_ = false, false;

	m_, op.ligado = imgui.checkbox("Ligado", op.ligado == true);
	mudou = mudou or m_;

	-- Tackle: forcado ou legitimo (um ou outro)
	if imgui.checkbox("Tackle forcado", op.tackle_modo == "forcado") then op.tackle_modo = "forcado"; mudou = true; end
	if imgui.checkbox("Tackle legitimo", op.tackle_modo == "legitimo") then op.tackle_modo = "legitimo"; mudou = true; end

	-- Evasiva: liga / desliga; legitima ou forcada (uma ou outra)
	m_, op.esquivar = imgui.checkbox("Evasiva", op.esquivar == true);
	mudou = mudou or m_;
	if imgui.checkbox("Evasiva legitima", op.esquiva_modo == "legitima") then op.esquiva_modo = "legitima"; mudou = true; end
	if imgui.checkbox("Evasiva forcada", op.esquiva_modo == "forcada") then op.esquiva_modo = "forcada"; mudou = true; end

	m_, op.tela_previsao = imgui.checkbox("Tela de previsao", op.tela_previsao == true);
	mudou = mudou or m_;
	m_, op.avisar_carga = imgui.checkbox("Avisar carga", op.avisar_carga == true);
	mudou = mudou or m_;
	if op.avisar_carga and (op.gs_campo_carga or "") == "" then
		imgui.text("   (aprendendo: carregue o Charged Slash por 2s ou mais, 2 ou 3 vezes)");
	end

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
		if imgui.button("Voltar ao padrao") then
			op.barra_tamanho, op.barra_opacidade, op.altura_tela, op.barra_horizontal = 1.0, 1.0, 0.70, 0.5;
			op.carga_tamanho, op.carga_opacidade, op.carga_vertical, op.carga_horizontal = 1.0, 1.0, 0.58, 0.5;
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
FIM

print $out;
