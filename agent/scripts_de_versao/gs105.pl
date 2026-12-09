local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_re { my ($re, $novo, $nome) = @_; my @m = ($s =~ /$re/g); die "$nome nao achado" if @m == 0; die "$nome repetido" if @m > 1; $s =~ s/$re/$novo/; }
sub troca_bloco { my ($ini_txt, $fim_txt, $novo, $nome) = @_; my $i = index($s, $ini_txt); die "$nome ini" if $i < 0; my $f = index($s, $fim_txt, $i); die "$nome fim" if $f < 0; substr($s, $i, $f - $i) = $novo; }
sub sem_fim { my $t = shift; $t =~ s/\n\z//; return $t; }

# =================== cabecalho e versoes ===================
my $cab = sem_fim(<<'FIM');
Esta: aviso_gs_v1.05 = aviso_OnlyGreatsword_v1.47.
    Versao 1.05 (aviso_OnlyGreatsword_v1.47) - (lutas 1.04; pedidos do usuario)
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
    1.04 (aviso_OnlyGreatsword_v1.46) - (pedido do usuario) TACKLE NO LUGAR DA ESQUIVA LEGITIMA
FIM
troca_re(qr/Esta: aviso_gs_v1\.04 = aviso_OnlyGreatsword_v1\.46\.\n\tVersao 1\.04 \(aviso_OnlyGreatsword_v1\.46\) - \(pedido do usuario\) TACKLE NO LUGAR DA ESQUIVA LEGITIMA/, $cab, "cabecalho");

troca(q^linha("== Defesa Automatica GS v1.04 (aviso_OnlyGreatsword v1.46) ==");^, q^linha("== Defesa Automatica GS v1.05 (aviso_OnlyGreatsword v1.47) ==");^, "relatorio titulo");
troca(q^imgui.tree_node("Defesa Automatica GS v1.04 (OnlyGreatsword v1.46)")^, q^imgui.tree_node("Defesa Automatica GS v1.05 (OnlyGreatsword v1.47)")^, "menu titulo");
troca(q^versao_mod = "1.04", versao_onlygreatsword = "1.46"^, q^versao_mod = "1.05", versao_onlygreatsword = "1.47"^, "versao");

# =================== opcoes ===================
my $op_menu = <<'FIM';
soltar_auto = false,       -- (1.03) soltar automatico: na carga 3 (hora perfeita) o mod solta o botao de ataque por voce
    tenho_earplugs = false,    -- (1.05) earplugs no maximo: o rugido nao faz nada em voce (o mod nao defende rugidos)
    guardar_forcado = false,   -- (1.05) o M4 com a arma na mao guarda a arma na hora (pedido direto ao jogo)
    funcionar_sempre = false,  -- (1.05) o mod age tambem com a arma guardada (so esquiva)
    mostrar_proxima = true,    -- (1.05) quadro da proxima carga (1 Charged, 2 Strong, 3 True Charged Slash)
    sem_visual = false,        -- (1.05) desligar ajudas visuais: nada do mod na tela (ele continua funcionando)
FIM
troca_re(qr/soltar_auto = false, +-- \(1\.03\) soltar automatico: na carga 3 \(hora perfeita\) o mod solta o botao de ataque por voce\n/, $op_menu, "op menu");

my $op_prox = <<'FIM';
gs_carga_base = 0,         -- (achado sozinho) valor desse numero com a carga vazia
    gs_combo = {},             -- (1.05, aprendido) contexto do combo -> proxima carga vista nas suas lutas

    -- (1.05) quadro da proxima carga (posicao e aparencia)
    prox_tamanho = 1.0,
    prox_opacidade = 1.0,
    prox_vertical = 0.53,
    prox_horizontal = 0.5,
FIM
troca_re(qr/gs_carga_base = 0, +-- \(achado sozinho\) valor desse numero com a carga vazia\n/, $op_prox, "op proxima");

# =================== rugido de ouvido (earplugs) ===================
my $ouvido_fn = <<'FIM';
-- (1.05) rugido de OUVIDO (EAR / ROAR...): e o que os earplugs seguram (o vento - WIND - nao)
local function e_rugido_ouvido(nome)
    if type(nome) ~= "string" then return false; end
    local n = string.upper(nome);
    return n == "EAR" or string.sub(n, 1, 4) == "EAR_" or string.find(n, "ROAR", 1, true) ~= nil
        or string.find(n, "HOWL", 1, true) ~= nil or string.find(n, "VOICE", 1, true) ~= nil
        or string.find(n, "SHOUT", 1, true) ~= nil;
end
local function anotar_sem_dano
FIM
troca(q^local function anotar_sem_dano^, sem_fim($ouvido_fn), "rugido ouvido fn");

my $ouvido_ativ = <<'FIM';
local rugido = e_rugido(tipo_dano);
        -- (1.05) rugido de ouvido SEM dano (o que os earplugs seguram; rugido com dano continua sendo defendido)
        local ouvido = e_rugido_ouvido(tipo_dano) and ataque ~= nil and ataque <= 0;
        -- (1.05) o golpe previsto deste monstro bem nesta hora e o rugido (para o "Tenho earplugs")
        if ouvido and not m.invalido then
            for _, p in ipairs(m.previstos or {}) do
                if math.abs(p.tempo - a.em) <= 0.15 then p.rugido = true; end
            end
        end
FIM
troca(q^local rugido = e_rugido(tipo_dano);^, sem_fim($ouvido_ativ), "rugido ativacao");
troca(q^pcall(estado.n82.rastrear, a, guarda)^, q^pcall(estado.n82.rastrear, a, guarda, ouvido)^, "rastrear chamada");

my $ouvido_reg = <<'FIM';
reg.n = reg.n + 1;
                    -- (1.05) rugido de ouvido: anota quando ele sai na animacao dele (a de agora, a 1a da lista) -
                    -- nas anteriores nao, para nao marcar golpe de verdade de outra animacao no mesmo tempo
                    if ouvido and usadas == 1 then
                        reg.rug = reg.rug or {};
                        reg.rug[#reg.rug + 1] = arredondar(ofs, 2);
                        while #reg.rug > 6 do table.remove(reg.rug, 1); end
                    end
FIM
troca(q^reg.n = reg.n + 1;^, sem_fim($ouvido_reg), "rugido por animacao");

troca(q^function n82.rastrear(a, guarda)^, q^function n82.rastrear(a, guarda, ouvido)^, "rastrear def");
troca(q^projetil = a.projetil, grupo = grupo };^, q^projetil = a.projetil, grupo = grupo, rugido = ouvido == true }; -- (1.05)^, "rastrear rugido");
troca(q^origem = "geometria", dist_max = 0, geometria = true^, q^origem = "geometria", dist_max = 0, geometria = true, rugido = r.rugido^, "geometria rugido");

my $nova_anim = <<'FIM';
-- (1.05) e o rugido desta animacao? (para o "Tenho earplugs")
                local rugido_g = false;
                if estado.rugido_anim ~= nil then
                    local ok_r, v_r = pcall(estado.rugido_anim, m.variante, animacao, g.tempo);
                    rugido_g = ok_r and v_r == true;
                end
                novos[#novos + 1] = { tempo = momento + g.tempo + correcao
FIM
troca(q^novos[#novos + 1] = { tempo = momento + g.tempo + correcao^, sem_fim($nova_anim), "nova animacao rugido 1");
troca(q^dist_max = dist_max, correcao = correcao, criado_em = momento };^, q^dist_max = dist_max, correcao = correcao, criado_em = momento, rugido = rugido_g };^, "nova animacao rugido 2");
my $confirma = <<'FIM';
p.tempo = momento + g.tempo;
                        -- (1.05) o golpe confirmado por esta animacao e o rugido dela? (para o "Tenho earplugs")
                        if estado.rugido_anim ~= nil and not p.rugido then
                            local ok_r, v_r = pcall(estado.rugido_anim, m.variante, animacao, g.tempo);
                            if ok_r and v_r == true then p.rugido = true; end
                        end
FIM
troca(q^p.tempo = momento + g.tempo;^, sem_fim($confirma), "nova animacao rugido confirmado");

my $rug_anim = <<'FIM';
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
FIM
troca_re(qr/return \(reg and tonumber\(reg\.alc\)\) or 0;\nend\n/, $rug_anim, "rugido anim");

# =================== acoes aprendidas: esquiva com a arma guardada e guardar a arma ===================
my $acao_de = <<'FIM';
if tipo == "esquiva" and not por.esquiva_padrao_ruim then return 1, 19, true; end
    -- (1.05) esquiva com a arma guardada (cDodge 0,23) e guardar a arma (cWpMoveOff 1,11), vistos nas suas lutas
    if tipo == "esquiva_guardada" and not por.esquiva_guardada_padrao_ruim then return 0, 23, true; end
    if tipo == "guardar" then return 1, 11, true; end
FIM
troca(q^if tipo == "esquiva" and not por.esquiva_padrao_ruim then return 1, 19, true; end^, sem_fim($acao_de), "acao de");

my $tipo_aprende = <<'FIM';
if string.sub(nome, 1, 6) == "cDodge" and string.find(nome, "To", 7, true) == nil then
            -- (1.05) com a arma guardada a esquiva e outra acao (cDodge 0,23): aprendida a parte
            tipo = (cacador:call("get_IsWeaponOn") ~= true) and "esquiva_guardada" or "esquiva";
        elseif nome == "cWpMoveOff" or nome == "cWpOff" then
            tipo = "guardar"; -- (1.05) guardar a arma (com o M4 correndo: cWpMoveOff)
        end
FIM
troca(q^if string.sub(nome, 1, 6) == "cDodge" and string.find(nome, "To", 7, true) == nil then tipo = "esquiva"; end^, sem_fim($tipo_aprende), "tipo aprende");

troca(q^or (fp.tipo == "esquiva" and (string.find(nome, "Dodge", 1, true)^,
	"or (fp.tipo == \"guardar\" and string.sub(nome, 1, 3) == \"cWp\" and string.find(nome, \"Off\", 1, true) ~= nil) -- (1.05)\n"
	. "            or ((fp.tipo == \"esquiva\" or fp.tipo == \"esquiva_guardada\") and (string.find(nome, \"Dodge\", 1, true)", "confere");
troca(q^if fp.padrao and fp.tipo == "esquiva" and r.ok == 0^, q^if fp.padrao and (fp.tipo == "esquiva" or fp.tipo == "esquiva_guardada") and r.ok == 0^, "padrao ruim");
my $melhor = <<'FIM';
local pref = (tipo == "guardar") and "Move" or "Front"; -- (1.05) guardar: a do M4 correndo (cWpMoveOff)
            local melhor = atual == nil or (string.find(nome, pref, 1, true) ~= nil
                and not string.find(tostring(atual.nome), pref, 1, true));
FIM
troca_re(qr/local melhor = atual == nil or \(string\.find\(nome, "Front", 1, true\) ~= nil\n\s+and not string\.find\(tostring\(atual\.nome\), "Front", 1, true\)\);\n/, $melhor, "melhor");

# =================== defesa: arma guardada (funcionar sempre) e earplugs ===================
my $pode = <<'FIM';
if cacador:call("get_IsWeaponOn") ~= true and not op.funcionar_sempre then return false, "arma guardada: o mod nao faz nada"; end -- (1.05)
    -- (1.05) montado no Seikret, viagem, acampamento, conversa: nada (com "Funcionar sempre" a arma guardada nao para mais o mod)
    local atual_p = estado.acao_nome_ultimo or "";
    if string.sub(atual_p, 1, 7) == "cPorter" or string.sub(atual_p, 1, 11) == "cFastTravel" or string.sub(atual_p, 1, 9) == "cTempTent"
        or string.sub(atual_p, 1, 11) == "cSimpleTalk" or string.sub(atual_p, 1, 6) == "cLobby" or string.sub(atual_p, 1, 6) == "cGetIn"
        or string.sub(atual_p, 1, 7) == "cGetOut" then
        return false, "montado / fora da luta: o mod nao faz nada";
    end
FIM
troca(q^if cacador:call("get_IsWeaponOn") ~= true then return false, "arma guardada: o mod nao faz nada"; end^, sem_fim($pode), "pode defender");

troca(q^and string.find(atual_c, "Tackle", 1, true) == nil;^,
	"and string.find(atual_c, \"Tackle\", 1, true) == nil;\n    local guardada_agora = estado.arma_guardada_agora == true; -- (1.05) \"Funcionar sempre\" com a arma guardada", "guardada agora");

troca(q^if p.nivel == nil and falta <= janela_decisao and not longe then^,
	q^if p.nivel == nil and falta <= janela_decisao and not longe and not (op.tenho_earplugs and p.rugido) then -- (1.05) earplugs^, "decisao earplugs");

my $troca_guardada = <<'FIM';
if p.diag == nil and not p.coberto and p.perfil == chave_perfil then
                -- (1.05) FUNCIONAR SEMPRE com a arma guardada: sem Tackle (ele precisa da arma na mao) - esquiva no
                -- lugar, so neste golpe (o aprendizado nao muda); se voce sacar a arma antes, volta para o Tackle
                if guardada_agora and p.defesa == "tackle" then
                    p.defesa, p.guardada, p.sem_combo_g = op.esquivar and "esquiva" or nil, true, p.sem_combo;
                    p.sem_combo, p.troca_carga = true, false;
                elseif p.guardada and not guardada_agora then
                    p.defesa, p.guardada, p.sem_combo = "tackle", false, p.sem_combo_g;
                end
FIM
troca(q^if p.diag == nil and not p.coberto and p.perfil == chave_perfil then^, sem_fim($troca_guardada), "troca guardada");

my $earplugs = <<'FIM';
-- (1.05) TENHO EARPLUGS: o rugido nao faz nada em voce - nenhuma defesa nele (vale tambem se ele foi marcado depois)
            if op.tenho_earplugs and p.rugido and falta <= janela_decisao then
                if not p.rugido_contado then
                    p.rugido_contado = true;
                    estado.rugidos_ignorados = (estado.rugidos_ignorados or 0) + 1;
                end
                if p.diag == nil then p.defesa = nil; end
            end

            local defesa = p.defesa;
FIM
troca(q^local defesa = p.defesa;^, sem_fim($earplugs), "earplugs defesa");

troca(q^if string.find(atual, "Tackle", 1, true) ~= nil then return; end -- ja no Tackle^,
	"if string.find(atual, \"Tackle\", 1, true) ~= nil then return; end -- ja no Tackle\n    if estado.arma_guardada_agora then return \"indisponivel\", \"arma guardada\"; end -- (1.05)", "tackle guardada");

my $esq_guardada = <<'FIM';
-- (1.05) com a arma guardada ("Funcionar sempre"), a esquiva da arma guardada (cDodge 0,23)
    local tipo_e = estado.arma_guardada_agora and "esquiva_guardada" or "esquiva";
    if op.esquiva_modo == "forcada" and n78.forcar(tipo_e, tipo_e == "esquiva" and "esquiva" or "esquiva (arma guardada)") then
FIM
troca(q^if op.esquiva_modo == "forcada" and n78.forcar("esquiva", "esquiva") then^, sem_fim($esq_guardada), "esquiva guardada");

troca(q^if defesa == "tackle" and p.troca_carga then d.modo = tostring(d.modo) .. " no lugar da esquiva (carga)"; end -- (1.04)^,
	"if defesa == \"tackle\" and p.troca_carga then d.modo = tostring(d.modo) .. \" no lugar da esquiva (carga)\"; end -- (1.04)\n"
	. "    if estado.arma_guardada_agora and d.modo ~= nil then d.modo = d.modo .. \" (arma guardada)\"; end -- (1.05)", "modo guardada");

# =================== planejar: guardar arma forcado, funcionar sempre ===================
my $guardar_fn = <<'FIM';
--[[
    (1.05) GUARDAR ARMA FORCADO (opcao no menu): apertou o M4 com a arma na mao -> o mod pede ao jogo a acao de guardar
    a arma (cWpMoveOff, a do seu M4 correndo; aprendida das suas acoes) na hora, por cima de qualquer animacao. Se o
    jogo ja comecou a guardar, nao pede. Repete a cada 0,12s ate a arma estar guardada (0,6s; com o M4 segurado,
    continua tentando).
]]
n78.guardar_forcado_quadro = function(m4, m4_novo, arma_guardada)
    if not op.guardar_forcado or not op.ligado then estado.guardar_ate = nil; return; end
    local momento = os.clock();
    if m4_novo and not arma_guardada then
        estado.guardar_ate, estado.guardar_tentou_em = momento + 0.6, -100;
        estado.guardar_pedidos = (estado.guardar_pedidos or 0) + 1;
    elseif m4 and estado.guardar_ate ~= nil then
        estado.guardar_ate = math.max(estado.guardar_ate, momento + 0.3); -- M4 segurado: continua tentando
    end
    if estado.guardar_ate == nil then return; end
    local atual = estado.acao_nome_ultimo or "";
    local guardando = string.sub(atual, 1, 3) == "cWp" and string.find(atual, "Off", 1, true) ~= nil;
    if arma_guardada or guardando or momento > estado.guardar_ate then
        if arma_guardada or guardando then estado.guardar_feitos = (estado.guardar_feitos or 0) + 1; end
        estado.guardar_ate = nil;
        return;
    end
    if momento - (estado.guardar_tentou_em or -100) >= 0.12 then
        estado.guardar_tentou_em = momento;
        if n78.forcar("guardar", "guardar arma") then estado.guardar_forcados = (estado.guardar_forcados or 0) + 1; end
    end
end;

local function planejar_defesa()
FIM
troca(q^local function planejar_defesa()^, sem_fim($guardar_fn), "guardar fn");

my $m4 = <<'FIM';
local m4 = n78.m4_apertado();
    local m4_novo = m4 and not estado.m4_antes; -- (1.05)
    if m4_novo then estado.m4_vezes = (estado.m4_vezes or 0) + 1; end
FIM
troca_re(qr/local m4 = n78\.m4_apertado\(\);\n\tif m4 and not estado\.m4_antes then estado\.m4_vezes = \(estado\.m4_vezes or 0\) \+ 1; end\n/, $m4, "m4 novo");

troca(q^local pausa_m4 = estado.m4_ate ~= nil and os.clock() < estado.m4_ate;^, q^-- (pausa do M4: calculada depois de ver se a arma esta guardada)^, "pausa m4 sai");

my $guardada = <<'FIM';
arma_guardada = cacador_g ~= nil and cacador_g:call("get_IsWeaponOn") ~= true;
    end);
    estado.arma_guardada_agora = arma_guardada; -- (1.05)
    -- (1.05) guardar arma forcado: o M4 com a arma na mao guarda a arma na hora (vale mesmo na pausa do M4)
    pcall(n78.guardar_forcado_quadro, m4, m4_novo, arma_guardada);
    -- (1.05) com "Funcionar sempre" e a arma ja guardada, o M4 (correr) nao para o mod: a prioridade dele e guardar a arma
    local pausa_m4 = estado.m4_ate ~= nil and os.clock() < estado.m4_ate and not (op.funcionar_sempre and arma_guardada);
    local parar_guardada = arma_guardada and not op.funcionar_sempre; -- (1.05) "Funcionar sempre"
    if parar_guardada or not op.ligado or pausa_m4 then
FIM
troca_re(qr/arma_guardada = cacador_g ~= nil and cacador_g:call\("get_IsWeaponOn"\) ~= true;\n\tend\);\n\tif arma_guardada or not op\.ligado or pausa_m4 then\n/, $guardada, "planejar guardada");
troca(q^estado.motivo_parado = arma_guardada and "arma guardada: o mod nao faz nada" or "desligado";^,
	q^estado.motivo_parado = parar_guardada and "arma guardada: o mod nao faz nada" or "desligado";^, "motivo guardada");

troca(q^gravado continua (ele so continua lendo o jogo e aprendendo). Desligado no menu: o mesmo.^,
	"gravado continua (ele so continua lendo o jogo e aprendendo). Desligado no menu: o mesmo.\n"
	. "        (1.05) Excecao: a opcao \"Funcionar sempre\" (desligada no comeco) - ai o mod age tambem com a arma guardada\n"
	. "        (so esquiva; montado no Seikret, viagem, acampamento e conversa continuam sem nada).", "regra guardada");

# =================== carga: tira o teste do botao (respondeu), proxima carga ===================
troca_bloco("-- (teste automatico 1.03, sai quando responder) todos os comandos do jogo apertados agora", "-- comeca a trava (acha uma vez os campos de cada tecla, como na escrita segura)", "", "tira comandos ligados");
troca_bloco("-- (1.03) TESTE AUTOMATICO (sai quando responder): os comandos do jogo apertados no meio da carga", "-- numero ja achado: nivel = valor - valor com a carga vazia", "", "tira teste comandos");
troca(q^carga.botoes_vistos, carga.depois = false, nil;^, q^carga.depois = nil;^, "tira botoes vistos");

my $combo_chamada = <<'FIM';
and string.find(atual, "Tackle", 1, true) == nil;
    -- (1.05) proxima carga: contexto do combo, aprendizado e previsao (a cada quadro)
    carga.gs_na_mao = eh_gs;
    pcall(n78.combo_quadro, atual, estado.acao_cat_ultimo, carregando);
FIM
troca(q^and string.find(atual, "Tackle", 1, true) == nil;^, sem_fim($combo_chamada), "combo chamada");

my $nao_saiu = <<'FIM';
carga.auto_nao_saiu = (carga.auto_nao_saiu or 0) + 1;
            -- (1.05) teste: onde a carga nao saiu (acao e nivel)
            carga.auto_nao_saiu_em = carga.auto_nao_saiu_em or {};
            table.insert(carga.auto_nao_saiu_em, 1, string.format("%s carga %s", tostring(estado.acao_nome_ultimo), tostring(carga.nivel)));
            if #carga.auto_nao_saiu_em > 8 then table.remove(carga.auto_nao_saiu_em); end
FIM
troca(q^carga.auto_nao_saiu = (carga.auto_nao_saiu or 0) + 1;^, sem_fim($nao_saiu), "nao saiu");

my $combo = <<'FIM';
--[[
    (1.05) PROXIMA CARGA: qual Charged Slash sai se voce segurar o ataque agora - 1 Charged Slash, 2 Strong Charged
    Slash, 3 True Charged Slash. Carregando: a carga de agora. Fora da carga: pelo que voce acabou de fazer (o
    "contexto": o golpe solto, o Tackle e de qual carga ele saiu, ou "neutro" - parado, andando, esquiva, dano).
    Padrao (wiki: Charged -> Strong -> True; o Tackle leva para a proxima): depois do Charged / Overhead Slash, 2;
    depois do Strong, 3; depois do True, 1; Tackle da carga 1, 2; da 2 ou 3, 3; Perforate (modo foco), 3; resto, 1.
    O mod tambem aprende das suas lutas: cada carga anota o contexto e a carga que saiu; com 2 vezes ou mais e 70%
    ou mais iguais, vale o aprendido. Teste (automatico, sai quando responder): quantas vezes a previsao acertou.
]]
local TIPO_DA_CARGA = { cIdleToCharge = 1, cCharge = 1, cStrongCharge = 2, cSpiritCharge = 3 };
local COMBO_PADRAO = { neutro = 1, cVerticalSlash = 2, cStrongVerticalSlash = 3, cSpiritVerticalSlash = 1,
    cSpiritVerticalSlash2 = 1, ["cTackle@1"] = 2, ["cTackle@2"] = 3, ["cTackle@3"] = 3, cPenetrateSlashHigh = 3,
    cPenetrateSlashHighHit = 3, cPenetrateSlashHighHitWeakGround = 3 };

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
                    table.insert(carga.combo_erros, 1, string.format("%s: %d -> %d", ctx, carga.combo_prev, tipo));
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
        carga.combo_acao = atual;
        if string.find(atual, "Tackle", 1, true) ~= nil then
            carga.combo_ctx = "cTackle@" .. tostring(carga.combo_tipo or 0);
        elseif COMBO_PADRAO[atual] ~= nil or (cat == 2 and string.find(atual, "To", 2, true) == nil) then
            carga.combo_ctx = atual; -- golpe solto (ou outro golpe da arma)
        elseif cat ~= 2 then
            carga.combo_ctx, carga.combo_tipo = "neutro", 0; -- parado, andando, esquiva, dano...
        end -- (transicao do golpe para andar, ex.: cAttackToWalk: continua o contexto do golpe)
    end
    carga.combo_prev = (n78.carga_do_contexto(carga.combo_ctx or "neutro"));
end;

--[[
FIM
troca("--[[\n\t(1.02) CORES DO AVISO DE CARGA", sem_fim($combo) . "\n\t(1.02) CORES DO AVISO DE CARGA", "combo funcoes");

my $proxima = <<'FIM';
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

local salvar_relatorio; -- (0.44)
FIM
troca(q^local salvar_relatorio; -- (0.44)^, sem_fim($proxima), "desenhar proxima");
troca(q^pcall(desenhar_carga);^, "pcall(desenhar_carga);\n    pcall(desenhar_proxima); -- (1.05)", "on_frame proxima");

# =================== visual: desligar ajudas visuais e earplugs na barra ===================
troca(q^if not op.ligado or not op.tela_previsao then return; end -- (1.00) "Tela de previsao"^,
	q^if not op.ligado or not op.tela_previsao or op.sem_visual then return; end -- (1.00) "Tela de previsao"; (1.05) ajudas visuais^, "visual barra");
troca(q^if falta <= janela and falta >= -0.15 then visiveis[#visiveis + 1]^,
	q^if falta <= janela and falta >= -0.15 and not (op.tenho_earplugs and p.rugido) then visiveis[#visiveis + 1]^, "barra earplugs");
troca(q^if not op.ligado or not op.avisar_carga then return; end^, q^if not op.ligado or not op.avisar_carga or op.sem_visual then return; end -- (1.05) ajudas visuais^, "visual carga");

# =================== relatorio ===================
my $rel_opcoes = <<'FIM';
op.soltar_auto and "ligado" or "desligado", op.soltar_golpe_ms));
    -- (1.05) opcoes novas
    linha(string.format("Opcoes (1.05): earplugs %s (rugidos ignorados %d; animacoes com rugido conhecidas %d) - guardar arma forcado %s (M4 com a arma na mao %d, pedidos ao jogo %d, guardou %d) - funcionar sempre %s - proxima carga %s - ajudas visuais %s",
        op.tenho_earplugs and "sim" or "nao", estado.rugidos_ignorados or 0, n78.contar_rugidos(),
        op.guardar_forcado and "ligado" or "desligado", estado.guardar_pedidos or 0, estado.guardar_forcados or 0, estado.guardar_feitos or 0,
        op.funcionar_sempre and "ligado" or "desligado", op.mostrar_proxima and "ligada" or "desligada", op.sem_visual and "desligadas" or "ligadas"));
FIM
troca(q^op.soltar_auto and "ligado" or "desligado", op.soltar_golpe_ms));^, sem_fim($rel_opcoes), "relatorio opcoes");

my $rel_carga = <<'FIM';
linha("Soltar automatico (teste 1.05): onde a carga nao saiu (acao e nivel): "
            .. (#(c.auto_nao_saiu_em or {}) > 0 and table.concat(c.auto_nao_saiu_em, " | ") or "-"));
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
FIM
troca_re(qr/linha\("Carga \(teste 1\.03\): comandos do jogo apertados no meio da carga[^\n]*\n[^\n]*\n/, sem_fim($rel_carga) . "\n", "relatorio carga");

# =================== menu ===================
my $menu = <<'FIM';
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
FIM
troca_re(qr/m_, op\.tela_previsao = imgui\.checkbox\("Tela de previsao", op\.tela_previsao == true\);\n\tmudou = mudou or m_;\n\tm_, op\.avisar_carga = imgui\.checkbox\("Avisar carga", op\.avisar_carga == true\);\n\tmudou = mudou or m_;\n/, $menu, "menu opcoes");

my $menu_visual = <<'FIM';
imgui.text("   (aprendendo: carregue o Charged Slash por 2s ou mais, 2 ou 3 vezes)");
    end
    -- (1.05) Desligar ajudas visuais: nada do mod na tela (ele continua funcionando)
    m_, op.sem_visual = imgui.checkbox("Desligar ajudas visuais", op.sem_visual == true);
    mudou = mudou or m_;
FIM
troca_re(qr/imgui\.text\("   \(aprendendo: carregue o Charged Slash por 2s ou mais, 2 ou 3 vezes\)"\);\n\tend\n/, $menu_visual, "menu visual");

my $menu_prox = <<'FIM';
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
FIM
troca_re(qr/m_, op\.carga_horizontal = imgui\.slider_float\("Aviso de carga: posicao horizontal \(0 = esquerda, 1 = direita\)"[^\n]*\n\t\tmudou = mudou or m_;\n/, $menu_prox, "menu proxima");
troca(q^op.carga_tamanho, op.carga_opacidade, op.carga_vertical, op.carga_horizontal = 1.0, 1.0, 0.58, 0.5;^,
	"op.carga_tamanho, op.carga_opacidade, op.carga_vertical, op.carga_horizontal = 1.0, 1.0, 0.58, 0.5;\n"
	. "            op.prox_tamanho, op.prox_opacidade, op.prox_vertical, op.prox_horizontal = 1.0, 1.0, 0.53, 0.5; -- (1.05)", "menu padrao");

# =================== indentacao: 4 espacos no comeco da linha = 1 tab ===================
$s =~ s/^((?:    )+)/"\t" x (length($1) \/ 4)/gme;
print $s;
