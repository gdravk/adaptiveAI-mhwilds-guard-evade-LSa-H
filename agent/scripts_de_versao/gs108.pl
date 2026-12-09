local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_re { my ($re, $novo, $nome) = @_; my @m = ($s =~ /$re/g); die "$nome nao achado" if @m == 0; die "$nome repetido" if @m > 1; $s =~ s/$re/$novo/; }
sub troca_entre { my ($ini, $fim, $novo, $nome) = @_; my $i = index($s, $ini); die "$nome: inicio nao achado" if $i < 0; die "$nome: inicio repetido" if index($s, $ini, $i + 1) >= 0; my $j = index($s, $fim, $i); die "$nome: fim nao achado" if $j < 0; substr($s, $i, $j - $i) = $novo; }
sub sem_fim { my $t = shift; $t =~ s/\n\z//; return $t; }

# =================== cabecalho e versoes ===================
my $cab = sem_fim(<<'FIM');
Esta: aviso_gs_v1.08 = aviso_OnlyGreatsword_v1.50.
    Versao 1.08 (aviso_OnlyGreatsword_v1.50) - (lutas 1.07: Rey Dau, Ajarakan, Blangonga, Congalala, Uth Duna, Gore Magala e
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
FIM
troca_re(qr/Esta: aviso_gs_v1\.07 = aviso_OnlyGreatsword_v1\.49\.\n\tVersao 1\.07 \(aviso_OnlyGreatsword_v1\.49\) - REVISAO \(procura de erros\):/, $cab, "cabecalho");

troca(q^linha("== Defesa Automatica GS v1.07 (aviso_OnlyGreatsword v1.49) ==");^, q^linha("== Defesa Automatica GS v1.08 (aviso_OnlyGreatsword v1.50) ==");^, "relatorio titulo");
troca(q^imgui.tree_node("Defesa Automatica GS v1.07 (OnlyGreatsword v1.49)")^, q^imgui.tree_node("Defesa Automatica GS v1.08 (OnlyGreatsword v1.50)")^, "menu titulo");
troca(q^versao_mod = "1.07", versao_onlygreatsword = "1.49"^, q^versao_mod = "1.08", versao_onlygreatsword = "1.50"^, "versao");

# =================== 2. no Tackle, nada de esquiva: o golpe fica com o Tackle ===================
my $no_tackle = sem_fim(<<'FIM');
-- (1.08) no Tackle a esquiva legitima tambem nao sai (lutas 1.07: 14 vezes, nenhuma ajudou) e ele ja segura o golpe
    local no_tackle_agora = estado.acao_cat_ultimo == 2 and string.find(atual_c, "Tackle", 1, true) ~= nil;
    local guardada_agora = estado.arma_guardada_agora == true; -- (1.05) "Funcionar sempre" com a arma guardada
FIM
troca(q^local guardada_agora = estado.arma_guardada_agora == true; -- (1.05) "Funcionar sempre" com a arma guardada^, $no_tackle, "no tackle agora");
troca(q^if p.defesa == "esquiva" and op.esquiva_modo == "legitima" and carregando_agora then^,
	q^if p.defesa == "esquiva" and op.esquiva_modo == "legitima" and (carregando_agora or no_tackle_agora) then^, "troca no tackle");
troca(q^p.angulo_troca = m.angulo;^, q^p.angulo_troca, p.troca_no_tackle = m.angulo, no_tackle_agora; -- (1.08)^, "troca no tackle marca");
troca(q^estado.ultima_decisao = string.format("esquiva legitima nao sai na carga -> Tackle em %s (angulo %s)",^,
	q^estado.ultima_decisao = string.format("esquiva legitima nao sai %s -> Tackle em %s (angulo %s)", no_tackle_agora and "no Tackle" or "na carga",^, "troca no tackle texto");
troca(q^elseif p.troca_carga and not carregando_agora then^, q^elseif p.troca_carga and not (carregando_agora or no_tackle_agora) then^, "troca no tackle volta");
troca(q^if defesa == "tackle" and p.troca_carga then d.modo = tostring(d.modo) .. " no lugar da esquiva (carga)"; end -- (1.04)^,
	q^if defesa == "tackle" and p.troca_carga then d.modo = tostring(d.modo) .. (p.troca_no_tackle and " no lugar da esquiva (no Tackle)" or " no lugar da esquiva (carga)"); end -- (1.04 / 1.08)^, "modo no tackle");

# =================== teste respondido: guardar arma forcado (ultimos pedidos) sai ===================
troca_re(qr/\n\t\testado\.guardar_antes = atual;/, "", "guardar antes");
troca_re(qr/\t\t-- \(1\.06\) relatorio: os ultimos pedidos[^\n]*\n(?:\t\t[^\n]*\n){6}/, "", "guardar diag");
troca(q^-- (1.06) filtro de distancia / mira e os ultimos pedidos de guardar a arma^, q^-- (1.06) filtro de distancia / mira^, "guardar diag comentario");
troca_re(qr/\n\t\tlinha\("Guardar arma forcado \(1\.06\): ultimos pedidos[^\n]*\n[^\n]*\);/, "", "guardar diag linha");

# =================== 1. soltar automatico: tenta de novo ===================
troca(q^soltar sozinho (passou do ponto). Se a carga nao acabar em 0,35s, o jogo nao aceitou: destrava e anota.^,
	"soltar sozinho (passou do ponto). Se a carga nao acabar em 0,2s, o jogo nao aceitou: destrava por 0,05s e tenta de\n"
	. "\tnovo, ate 4 vezes (1.08); depois anota.", "soltar comentario");

my $soltar = <<'FIM';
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
        if n78.esperar_tackle(momento) then return; end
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

FIM
troca_entre("n78.soltar_auto_quadro = function()", "--[[\n\t(1.05) PROXIMA CARGA", $soltar, "soltar automatico");

# carga: comeco (tentativas), carga que ja comeca na 3, fim (tentativas, teste, letra da carga)
troca(q^carga.soltou_auto, carga.soltou_auto_em, carga.auto_falhou, carga.esperando_golpe = false, nil, false, false;^,
	"carga.soltou_auto, carga.soltou_auto_em, carga.auto_falhou, carga.esperando_golpe = false, nil, false, false;\n"
	. "\t\tcarga.auto_tentativas, carga.auto_pausa_ate, carga.comecou3 = 0, nil, false; -- (1.08)", "carga comeco");
my $c3 = sem_fim(<<'FIM');
local nivel = math.floor(v - (op.gs_carga_base or 0) + 0.5);
        -- (1.08) a carga ja comecou na 3 (depois do Tackle que segurou um golpe)
        if carga.nivel == nil and nivel >= 3 and not carga.comecou3 then
            carga.comecou3 = true;
            carga.c3_vezes = (carga.c3_vezes or 0) + 1;
        end
FIM
troca(q^local nivel = math.floor(v - (op.gs_carga_base or 0) + 0.5);^, $c3, "carga na 3");
my $auto_saiu = sem_fim(<<'FIM');
carga.auto_saiu = (carga.auto_saiu or 0) + 1;
            if (carga.auto_tentativas or 1) > 1 then -- (1.08) saiu na 2a tentativa ou depois
                fim = "auto" .. tostring(carga.auto_tentativas);
                carga.auto_de_novo = (carga.auto_de_novo or 0) + 1;
            end
FIM
troca(q^carga.auto_saiu = (carga.auto_saiu or 0) + 1;^, $auto_saiu, "auto saiu");
my $fim_c3 = sem_fim(<<'FIM');
-- (1.08) teste: como acabou a carga que ja comecou na 3 (contexto da carga, fim@segundos)
        if carga.comecou3 then
            carga.c3_ultimas = carga.c3_ultimas or {};
            table.insert(carga.c3_ultimas, 1, string.format("%s %s@%.2f", tostring(carga.ctx_da_carga or "?"), fim, duracao));
            if #carga.c3_ultimas > 8 then table.remove(carga.c3_ultimas); end
        end
        if duracao >= 1.0 and carga.seq ~= nil and #carga.seq > 0 then
FIM
troca(q^if duracao >= 1.0 and carga.seq ~= nil and #carga.seq > 0 then^, $fim_c3, "fim c3");
my $ultimas = sem_fim(<<'FIM');
-- (1.08) com a carga no comeco: C = Charged, S = Strong, T = True Charged Slash
            local letra = string.find(carga.acao or "", "Spirit", 1, true) and "T" or (string.find(carga.acao or "", "Strong", 1, true) and "S" or "C");
            table.insert(carga.ultimas, 1, letra .. ": " .. table.concat(carga.seq, " ") .. string.format(" %s@%.2f", fim, duracao));
FIM
troca(q^table.insert(carga.ultimas, 1, table.concat(carga.seq, " ") .. string.format(" %s@%.2f", fim, duracao));^, $ultimas, "ultimas letra");

# =================== 3. proxima carga: Tackles seguidos e teste de onde o Tackle saiu ===================
my $ctx = sem_fim(<<'FIM');
local ctx = carga.combo_ctx or "neutro";
            carga.ctx_da_carga = ctx; -- (1.08) para o teste da carga que ja comeca na 3
            -- (1.08) Tackles seguidos (Tackle -> carga -> Tackle): a acao anterior passa a ser a carga (senao o 2o Tackle
            -- ficava com o contexto do 1o)
            carga.combo_acao = atual;
FIM
troca(q^local ctx = carga.combo_ctx or "neutro";^, $ctx, "contexto da carga");
my $erro = sem_fim(<<'FIM');
-- (1.08) teste: depois do Tackle, de qual acao ele saiu e se segurou um golpe
                    local extra = "";
                    if string.find(ctx, "cTackle", 1, true) ~= nil then
                        extra = string.format(" (Tackle saiu de %s%s)", tostring(carga.tackle_de or "?"),
                            (estado.levou_dano_em or -100) >= (carga.tackle_em or 1e9) and ", segurou golpe" or "");
                    end
                    table.insert(carga.combo_erros, 1, string.format("%s: %d -> %d%s", ctx, carga.combo_prev, tipo, extra));
FIM
troca(q^table.insert(carga.combo_erros, 1, string.format("%s: %d -> %d", ctx, carga.combo_prev, tipo));^, $erro, "erro combo");
my $combo_tackle = <<'FIM';
        local acao_antes = carga.combo_acao; -- (1.08)
        carga.combo_acao = atual;
        if string.find(atual, "Tackle", 1, true) ~= nil then
            carga.combo_ctx = "cTackle@" .. tostring(carga.combo_tipo or 0);
            -- (1.08) teste: de qual acao o Tackle saiu (a carga ou outro golpe, ex.: o Strong Charged Slash) e quando
            carga.tackle_de, carga.tackle_em = tostring(acao_antes), os.clock();
FIM
troca_re(qr/\t\tcarga\.combo_acao = atual;\n\t\tif string\.find\(atual, "Tackle", 1, true\) ~= nil then\n\t\t\tcarga\.combo_ctx = "cTackle@" \.\. tostring\(carga\.combo_tipo or 0\);\n/,
	$combo_tackle, "combo tackle");

# =================== relatorio ===================
troca(q^nao saiu %d, esperou o Tackle %d",^, q^nao saiu %d, esperou o Tackle %d - saiu na 2a tentativa ou depois (1.08) %d",^, "relatorio tentativas");
troca(q^c.auto_nao_saiu or 0, c.auto_esperou or 0));^, q^c.auto_nao_saiu or 0, c.auto_esperou or 0, c.auto_de_novo or 0));^, "relatorio tentativas valor");
my $rel_c3 = <<'FIM';
        linha(string.format("Carga que ja comeca na 3 (teste 1.08: depois do Tackle que segurou um golpe?): %d vezes - como acabou (contexto da carga, fim@segundos): %s",
            c.c3_vezes or 0, #(c.c3_ultimas or {}) > 0 and table.concat(c.c3_ultimas, " | ") or "-"));
        -- (1.05) proxima carga
FIM
troca_re(qr/\t\t-- \(1\.05\) proxima carga\n/, $rel_c3, "relatorio c3");
troca(q^linha("Ultimas cargas (nivel@segundos; fim: soltou = voce, auto = soltar automatico, jogo = passou do ponto, tackle, parou): "^,
	q^linha("Ultimas cargas (C / S / T = carga do Charged / Strong / True Charged Slash; nivel@segundos; fim: soltou = voce, auto = soltar automatico (auto2 = na 2a tentativa), jogo = passou do ponto, tackle, parou): "^, "relatorio ultimas");

# =================== indentacao: 4 espacos no comeco da linha = 1 tab ===================
$s =~ s/^((?:    )+)/"\t" x (length($1) \/ 4)/gme;
print $s;
