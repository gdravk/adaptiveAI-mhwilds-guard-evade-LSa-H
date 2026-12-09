local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_re { my ($re, $novo, $nome) = @_; my @m = ($s =~ /$re/g); die "$nome nao achado" if @m == 0; die "$nome repetido" if @m > 1; $s =~ s/$re/$novo/; }
sub troca_bloco { my ($ini_txt, $fim_txt, $novo, $nome) = @_; my $i = index($s, $ini_txt); die "$nome ini" if $i < 0; my $f = index($s, $fim_txt, $i); die "$nome fim" if $f < 0; substr($s, $i, $f - $i) = $novo; }

# ---------- cabecalho e versoes ----------
my $cab = <<'FIM';
Esta: aviso_gs_v1.03 = aviso_OnlyGreatsword_v1.45.
    Versao 1.03 (aviso_OnlyGreatsword_v1.45) - (lutas 1.02: Mizutsune, Uth Duna, Seregios, Rathian, Congalala)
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
    1.02 (aviso_OnlyGreatsword_v1.44) - AVISO DE CARGA
FIM
$cab =~ s/\n\z//;
troca_re(qr/Esta: aviso_gs_v1\.02 = aviso_OnlyGreatsword_v1\.44\.\n\tVersao 1\.02 \(aviso_OnlyGreatsword_v1\.44\) - AVISO DE CARGA/, $cab, "cabecalho");

my $pesq = <<'FIM';
guarda o nivel da carga. Depois da esquiva, triangulo (Y) faz o Tackle.
    (1.03) Medido nas suas lutas: carga 1 em 0,64s, carga 2 em 1,28s e carga 3 em 1,92s. Segurar demais na carga 3:
    o proprio jogo solta o golpe sozinho, com a forca da carga 2 (GamesRadar e guias da Great Sword).
FIM
troca(q^guarda o nivel da carga. Depois da esquiva, triangulo (Y) faz o Tackle.
^, $pesq, "pesquisa");

troca(q^linha("== Defesa Automatica GS v1.02 (aviso_OnlyGreatsword v1.44) ==");^, q^linha("== Defesa Automatica GS v1.03 (aviso_OnlyGreatsword v1.45) ==");^, "relatorio titulo");
troca(q^imgui.tree_node("Defesa Automatica GS v1.02 (OnlyGreatsword v1.44)")^, q^imgui.tree_node("Defesa Automatica GS v1.03 (OnlyGreatsword v1.45)")^, "menu titulo");
troca(q^versao_mod = "1.02", versao_onlygreatsword = "1.44"^, q^versao_mod = "1.03", versao_onlygreatsword = "1.45"^, "versao");

# ---------- opcoes ----------
troca_re(qr/\tgs_campo_sobrecarga = "",[^\n]*\n/, "", "op sobrecarga");
troca_re(qr/avisar_carga = true, +-- aviso da hora em que a carga 1, 2 e 3 ficou pronta\n/,
	"avisar_carga = true,       -- aviso da hora em que a carga 1, 2 e 3 ficou pronta\n"
	. "    soltar_auto = false,       -- (1.03) soltar automatico: na carga 3 (hora perfeita) o mod solta o botao de ataque por voce\n", "op soltar");
my $tempos = <<'FIM';
    segurar_depois_ms = 250,
    soltar_golpe_ms = 450,     -- (1.03) golpe que o Tackle vai segurar chegando em menos que isso: o soltar automatico espera o Tackle
    m4_pausa_ms = 1500,        -- (1.03) M4 (guardar a arma): o mod fica parado ate este tanto depois de voce soltar
FIM
troca_re(qr/\tsegurar_depois_ms = 250,\n/, $tempos, "op tempos");

# ---------- medida do tempo de Tackle (1.01): respondeu, sai ----------
troca_re(qr/geometria = casado\.geometria, -- \(1\.39\)\n\t+-- \(1\.01\) medida: quanto tempo de Tackle[^\n]*\n\t+tackle_idade = [^\n]*\n\t+and \(os\.clock\(\) - estado\.acao_inicio_em\) or nil\n/,
	"geometria = casado.geometria -- (1.39)\n", "verificacao medida");
troca_re(qr/\t+estado\.acao_inicio_em = os\.clock\(\); -- \(1\.01\) quando a acao atual comecou\n/, "", "inicio acao");
troca_bloco("-- (1.01) medida: tempo de Tackle quando o golpe chegou, nos que seguraram", "if deu_certo then", "", "conferir medida");
troca_re(qr/\tdo\n\t\tlocal ti = estado\.tackle_idades[^\n]*\n\t\tlinha\(string\.format\("Tackle \(medida 1\.01\)[^\n]*\n[^\n]*\n\tend\n/, "", "relatorio medida");
troca(q^aviso_ms = d.aviso_ms, modo = d.modo, tackle_ms = d.tackle_ms -- (1.00 / 1.01)^, q^aviso_ms = d.aviso_ms, modo = d.modo -- (1.00)^, "relatorio defesas");

# ---------- trava do soltar automatico (parte 6) ----------
my $soltura = <<'FIM';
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

-- (teste automatico 1.03, sai quando responder) todos os comandos do jogo apertados agora
n78.comandos_ligados = function()
    local lista = {};
    for _, entrada_jogador in ipairs(entradas_ativas()) do
        pcall(function()
            local teclas = entrada_jogador:get_field("_Keys");
            if teclas == nil then return; end
            local ok_t, total = pcall(teclas.get_size, teclas);
            if not ok_t or type(total) ~= "number" then total = 64; end
            for n = 0, math.min(total, 160) - 1 do
                local ok_e, tecla = pcall(teclas.get_element, teclas, n);
                if ok_e and tecla ~= nil and (tecla:get_field("_On") == true or tecla:get_field("_RawOn") == true) then
                    lista[#lista + 1] = n;
                end
            end
        end);
    end
    return lista;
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

FIM
troca(q^-- Liga os pontos onde a escrita acontece (chamado no INICIO, depois de ler as opcoes)^,
	$soltura . q^-- Liga os pontos onde a escrita acontece (chamado no INICIO, depois de ler as opcoes)^, "soltura");

my $gancho = <<'FIM';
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
FIM
troca_re(qr/\t\tlocal funcao = gerente_tipo and gerente_tipo:get_method\(nome_funcao\);\n\t\tif funcao ~= nil and pcall\(sdk\.hook, funcao, nil, function\(retorno\)\n\t\t\tapertar_teclas\(\);\n\t\t\treturn retorno;\n\t\tend\) then\n\t\t\tpontos_de_escrita\[#pontos_de_escrita \+ 1\] = "depois de GameInputManager\." \.\. nome_funcao;\n/, $gancho, "gancho");

# ---------- M4 = prioridade 0 e planejar_defesa ----------
my $planejar = <<'FIM';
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

local function planejar_defesa()
    teclas_agora = {};
    pcall(conferir_defesas);

    -- (1.03) M4 = prioridade 0: apertou, o mod para tudo ate 1,5s depois de soltar
    local m4 = n78.m4_apertado();
    if m4 and not estado.m4_antes then estado.m4_vezes = (estado.m4_vezes or 0) + 1; end
    estado.m4_antes = m4;
    if m4 then estado.m4_ate = os.clock() + (op.m4_pausa_ms or 1500) / 1000; end
    local pausa_m4 = estado.m4_ate ~= nil and os.clock() < estado.m4_ate;

    --[[
        (0.81) REGRA: com a arma guardada o mod nao faz NADA - nenhum botao apertado, nenhuma trava e nenhum toque
        gravado continua (ele so continua lendo o jogo e aprendendo). Desligado no menu: o mesmo.
    ]]
    local arma_guardada = false;
    pcall(function()
        local cacador_g = meu_cacador();
        arma_guardada = cacador_g ~= nil and cacador_g:call("get_IsWeaponOn") ~= true;
    end);
    if arma_guardada or not op.ligado or pausa_m4 then
        toque.quadro = nil;
        n78.soltura_parar();
        if pausa_m4 then
            estado.motivo_parado = string.format("M4 (guardar a arma): prioridade 0 - parado ate %.1fs depois de soltar", (op.m4_pausa_ms or 1500) / 1000);
        else
            estado.motivo_parado = arma_guardada and "arma guardada: o mod nao faz nada" or "desligado";
        end
        preparar_escrita();
        return;
    end

    decidir_botoes();
    pcall(n78.soltar_auto_quadro); -- (1.03) soltar automatico (depois da defesa: sobreviver primeiro)

FIM
$planejar .= "    ";
troca_bloco("local function planejar_defesa()", "-- toque gravado em andamento: um quadro da gravacao por quadro do jogo", $planejar, "planejar");

# ---------- carga: passou do ponto (jogo soltou sozinho) e soltar automatico ----------
troca(q^ or string.find(l, "heat", 1, true) ~= nil; -- (1.02) "OverHeat" = passou do ponto^, q^;^, "nome de carga");

my $carga = <<'FIM';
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
    local carregando = eh_gs and estado.acao_cat_ultimo == 2 and string.find(atual, "Charge", 1, true) ~= nil
        and string.find(atual, "Tackle", 1, true) == nil;

    if carregando and not carga.carregando then
        carga.carregando, carga.inicio, carga.acao = true, momento, atual;
        carga.nivel, carga.maior, carga.subiu_em = nil, nil, -100;
        carga.passou, carga.chegou3_em, carga.seq = false, nil, {};
        -- (1.03) soltar automatico e teste dos comandos: de novo a cada carga
        carga.soltou_auto, carga.soltou_auto_em, carga.auto_falhou, carga.esperando_golpe = false, nil, false, false;
        carga.botoes_vistos, carga.depois = false, nil;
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
        if carga.soltou_auto and not carga.auto_falhou and momento - (carga.soltou_auto_em or 0) <= 0.4 then
            fim = "auto";
            carga.auto_saiu = (carga.auto_saiu or 0) + 1;
            carga.depois, carga.depois_ate = "soltou", momento + 0.5;
        elseif fim == "soltou" and (carga.maior or 0) >= 3 and not soltura.ativa and n78.ataque_apertado() == true then
            fim = "jogo";
            carga.passou_vezes = (carga.passou_vezes or 0) + 1;
            carga.depois, carga.depois_ate = "passou", momento + 0.8;
        end
        if duracao >= 1.0 and carga.seq ~= nil and #carga.seq > 0 then
            carga.ultimas = carga.ultimas or {};
            table.insert(carga.ultimas, 1, table.concat(carga.seq, " ") .. string.format(" %s@%.2f", fim, duracao));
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

    -- (1.03) TESTE AUTOMATICO (sai quando responder): os comandos do jogo apertados no meio da carga - confirma o
    -- botao de ataque que o soltar automatico solta
    if not carga.botoes_vistos and momento - carga.inicio >= 0.4 and not soltura.ativa then
        carga.botoes_vistos = true;
        local lig = n78.comandos_ligados();
        carga.comandos_vistos = carga.comandos_vistos or {};
        table.insert(carga.comandos_vistos, 1, #lig > 0 and table.concat(lig, ",") or "nenhum");
        if #carga.comandos_vistos > 6 then table.remove(carga.comandos_vistos); end
    end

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
    soltar sozinho (passou do ponto). Se a carga nao acabar em 0,35s, o jogo nao aceitou: destrava e anota.
    Chamado a cada quadro, depois da defesa (so com a arma na mao, sem M4 e com o mod ligado).
]]
n78.soltar_auto_quadro = function()
    soltura.novo_quadro = true;
    if soltura.ativa then soltura.quadros = soltura.quadros + 1; end
    if not op.soltar_auto then
        if soltura.ativa then n78.soltura_parar(); end
        return;
    end
    if not carga.carregando then return; end
    local momento = os.clock();
    if carga.soltou_auto then
        if not carga.auto_falhou and momento - (carga.soltou_auto_em or momento) > 0.35 then
            carga.auto_falhou = true;
            carga.auto_nao_saiu = (carga.auto_nao_saiu or 0) + 1;
            if soltura.ativa then n78.soltura_parar(); end
        end
        return;
    end
    if (carga.maior or 0) < 3 or carga.chegou3_em == nil then return; end
    if momento - carga.chegou3_em < 0.35 then
        local t = agora();
        local limite = (op.soltar_golpe_ms or 450) / 1000;
        for _, m in pairs(monstros) do
            for _, p in ipairs(m.previstos) do
                local falta = p.tempo - t;
                if p.defesa == "tackle" and not p.coberto and falta > -0.05 and falta <= limite then
                    if not carga.esperando_golpe then carga.auto_esperou = (carga.auto_esperou or 0) + 1; end
                    carga.esperando_golpe = true;
                    return;
                end
            end
        end
    end
    carga.esperando_golpe = false;
    if n78.soltura_comecar() then
        carga.soltou_auto, carga.soltou_auto_em = true, momento;
        carga.auto_pedidos = (carga.auto_pedidos or 0) + 1;
    end
end;

FIM
troca_bloco("--[[\n\t(1.02) PASSOU DO PONTO (sobrecarga)", "--[[\n\t(1.02) CORES DO AVISO DE CARGA", $carga, "carga");

my $desenho = <<'FIM';
-- o aviso na tela: 3 quadradinhos (um por nivel) e o texto. Na carga 3 (hora perfeita) e quando passou do ponto o
-- aviso fica aceso; nos outros niveis ele acende so quando o nivel sobe. (1.03) A carga 3 (vermelha) fica 25% maior
-- que os outros avisos, com o mesmo centro; depois da carga, "SOLTOU!" (soltar automatico) e "PASSOU DO PONTO" (o
-- jogo soltou sozinho) ficam um pouco na tela.
local function desenhar_carga()
    if not op.ligado or not op.avisar_carga then return; end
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

FIM
troca_bloco("-- o aviso na tela: 3 quadradinhos (um por nivel) e o texto.", "local salvar_relatorio; -- (0.44)", $desenho, "desenho");

troca(q^if not ok_defesa then teclas_agora = {}; escrita = {}; estado.mensagem^, q^if not ok_defesa then teclas_agora = {}; escrita = {}; pcall(n78.soltura_parar); estado.mensagem^, "erro defesa");

# ---------- relatorio ----------
troca(q^linha(string.format("Arma: %s - sacada: %s - mod: %s - Tackle: %s - esquiva: %s - jogadores: %d",^,
	q^linha(string.format("Arma: %s - sacada: %s - mod: %s - Tackle: %s - esquiva: %s - jogadores: %d - M4 (guardar a arma, prioridade 0): comando %s, apertado %d vezes",^, "relatorio arma 1");
troca(q^op.tackle_modo, op.esquivar and op.esquiva_modo or "desligada", jogadores_na_cacada()));^,
	"op.tackle_modo, op.esquivar and op.esquiva_modo or \"desligada\", jogadores_na_cacada(),\n        table.concat(n78.comandos_m4, \",\"), estado.m4_vezes or 0));", "relatorio arma 2");
troca(q^segurar depois %d - tela de previsao %s - avisar carga %s",^,
	q^segurar depois %d - tela de previsao %s - avisar carga %s - soltar automatico %s (espera o Tackle se o golpe chega em menos de %d ms)",^, "relatorio tempos 1");
troca(q^op.tela_previsao and "ligada" or "desligada", op.avisar_carga and "ligado" or "desligado"));^,
	"op.tela_previsao and \"ligada\" or \"desligada\", op.avisar_carga and \"ligado\" or \"desligado\",\n        op.soltar_auto and \"ligado\" or \"desligado\", op.soltar_golpe_ms));", "relatorio tempos 2");

my $rel_carga = <<'FIM';
-- (1.03) passou do ponto (o jogo soltou sozinho) e soltar automatico
        linha(string.format("Carga (1.03): passou do ponto (o jogo soltou sozinho, com o seu botao ainda apertado) %d vezes - soltar automatico %s: pedidos %d, a carga saiu %d, nao saiu %d, esperou o Tackle %d",
            c.passou_vezes or 0, op.soltar_auto and "ligado" or "desligado", c.auto_pedidos or 0, c.auto_saiu or 0,
            c.auto_nao_saiu or 0, c.auto_esperou or 0));
        linha("Carga (teste 1.03): comandos do jogo apertados no meio da carga (o soltar automatico solta "
            .. table.concat(n78.botao_ataque, ",") .. "): " .. (#(c.comandos_vistos or {}) > 0 and table.concat(c.comandos_vistos, " | ") or "-"));
        linha("Ultimas cargas (nivel@segundos; fim: soltou = voce, auto = soltar automatico, jogo = passou do ponto, tackle, parou): "
            .. (#(c.ultimas or {}) > 0 and table.concat(c.ultimas, " | ") or "-"));
FIM
$rel_carga =~ s/\n\z//;
troca_bloco("local sob = {};\n\t\tfor nome, nota in pairs(c.notas_sobra or {}) do", "\n\tend\n\n\t-- monstro mais perto e conhecimento", $rel_carga, "relatorio carga");

# ---------- menu ----------
my $menu = <<'FIM';
    -- (1.03) soltar automatico: na carga 3 (hora perfeita) o mod solta o botao de ataque por voce
    m_, op.soltar_auto = imgui.checkbox("Soltar automatico", op.soltar_auto == true);
    mudou = mudou or m_;
    if (op.avisar_carga or op.soltar_auto) and (op.gs_campo_carga or "") == "" then
FIM
troca_re(qr/\tif op\.avisar_carga and \(op\.gs_campo_carga or ""\) == "" then\n/, $menu, "menu soltar");

# ---------- indentacao: 4 espacos no comeco da linha = 1 tab (o arquivo nao tem linhas com espacos no comeco) ----------
$s =~ s/^((?:    )+)/"\t" x (length($1) \/ 4)/gme;
print $s;
