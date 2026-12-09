local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_re { my ($re, $novo, $nome) = @_; my @m = ($s =~ /$re/g); die "$nome nao achado" if @m == 0; die "$nome repetido" if @m > 1; $s =~ s/$re/$novo/; }
sub sem_fim { my $t = shift; $t =~ s/\n\z//; return $t; }

# =================== cabecalho e versoes ===================
my $cab = sem_fim(<<'FIM');
Esta: aviso_gs_v1.10 = aviso_OnlyGreatsword_v1.52.
    Versao 1.10 (aviso_OnlyGreatsword_v1.52) - (lutas 1.09: Arch-tempered Rey Dau e Uth Duna; Seregios, Rey Dau, Uth Duna,
    Arkveld, Lagiacrus, Gravios, Xu Wu e Congalala)
    1. M4: a pausa de 1,5s depois de soltar o M4 acaba quando voce volta a atacar com a arma na mao (uma carga ou um
       golpe novo). Voce corre com o M4 e ja chega carregando: nas lutas 1.09, 14 golpes acertaram voce com a arma na
       mao nesses 1,5s (8 carregando, onde o Tackle teria saido; um tirou 117 de vida). Com o M4 apertado, ou guardando
       a arma, continua tudo parado (prioridade 0).
    2. SOLTAR AUTOMATICO: ate 6 tentativas (eram 4). Na carga que ja comeca na 3, o jogo so aceitou na 4a (perto de 0,9s).
    3. Sairam os testes ja respondidos: Tackle de lado / tras (segurou 14 de 18), onde o soltar automatico nao saiu
       (nenhuma vez depois da 1.08), carga que ja comeca na 3 e o acerto da proxima carga (748 de 751).
    1.09 (aviso_OnlyGreatsword_v1.51) - REVISAO (procura de erros):
FIM
troca_re(qr/Esta: aviso_gs_v1\.09 = aviso_OnlyGreatsword_v1\.51\.\n\tVersao 1\.09 \(aviso_OnlyGreatsword_v1\.51\) - REVISAO \(procura de erros\):/, $cab, "cabecalho");

troca(q^linha("== Defesa Automatica GS v1.09 (aviso_OnlyGreatsword v1.51) ==");^, q^linha("== Defesa Automatica GS v1.10 (aviso_OnlyGreatsword v1.52) ==");^, "relatorio titulo");
troca(q^imgui.tree_node("Defesa Automatica GS v1.09 (OnlyGreatsword v1.51)")^, q^imgui.tree_node("Defesa Automatica GS v1.10 (OnlyGreatsword v1.52)")^, "menu titulo");
troca(q^versao_mod = "1.09", versao_onlygreatsword = "1.51"^, q^versao_mod = "1.10", versao_onlygreatsword = "1.52"^, "versao");

# =================== 1. M4: a pausa depois de soltar acaba quando voce volta a atacar ===================
troca(q^e fica parado ate "m4_pausa_ms" (1,5s) depois de voce soltar. O mod nunca escreve no comando 26.^,
	q^e fica parado ate "m4_pausa_ms" (1,5s) depois de voce soltar (1.10: ou ate voce voltar a atacar com a arma na mao).^
	. "\n\t" . q^O mod nunca escreve no comando 26.^, "m4 comentario");
troca(q^-- (1.03) M4 = prioridade 0: apertou, o mod para tudo ate 1,5s depois de soltar^,
	q^-- (1.03) M4 = prioridade 0: apertou, o mod para tudo ate 1,5s depois de soltar (1.10: ou ate voce atacar)^, "m4 comentario 2");
troca(q^local m4_novo = m4 and not estado.m4_antes; -- (1.05)^,
	q^local m4_novo = m4 and not estado.m4_antes; -- (1.05)^ . "\n\t"
	. q^if not m4 and estado.m4_antes then estado.m4_solto_em = os.clock(); end -- (1.10) quando voce soltou o M4^, "m4 solto");
my $m4_ate = sem_fim(<<'FIM');
if m4 then
        estado.m4_ate = os.clock() + (op.m4_pausa_ms or 1500) / 1000;
        estado.m4_acao = estado.acao_nome_ultimo; -- (1.10) a sua acao com o M4 apertado
    end
FIM
troca(q^if m4 then estado.m4_ate = os.clock() + (op.m4_pausa_ms or 1500) / 1000; end^, $m4_ate, "m4 acao");
my $m4_corte = sem_fim(<<'FIM');
--[[
        (1.10) A PAUSA DEPOIS DE SOLTAR O M4 ACABA quando voce volta a atacar com a arma na mao: numa carga (o jogo nao
        guarda a arma no meio dela) ou num golpe novo (diferente do que voce fazia com o M4 apertado). Com o M4 apertado,
        ou guardando a arma, continua tudo parado (prioridade 0). Nas lutas 1.09: 14 golpes acertaram voce com a arma na
        mao nesses 1,5s, 8 deles carregando - onde o Tackle teria saido.
    ]]
    if not m4 and estado.m4_ate ~= nil and os.clock() < estado.m4_ate and not arma_guardada and estado.acao_cat_ultimo == 2 then
        local acao_m4 = estado.acao_nome_ultimo or "";
        local carga_m4 = string.find(acao_m4, "Charge", 1, true) ~= nil and string.find(acao_m4, "Tackle", 1, true) == nil;
        if carga_m4 or acao_m4 ~= (estado.m4_acao or "") then
            estado.m4_ate = nil;
            estado.m4_cortes = (estado.m4_cortes or 0) + 1;
        end
    end
    -- (1.05) com "Funcionar sempre" e a arma ja guardada, o M4 (correr) nao para o mod: a prioridade dele e guardar a arma
FIM
troca(q^-- (1.05) com "Funcionar sempre" e a arma ja guardada, o M4 (correr) nao para o mod: a prioridade dele e guardar a arma^, $m4_corte, "m4 corte");
my $m4_motivo = sem_fim(<<'FIM');
-- (1.10) M4 apertado agora, ou solto ha quanto tempo (aparece na lista de danos do relatorio)
            estado.motivo_parado = m4 and "M4 (guardar a arma): prioridade 0 - apertado"
                or string.format("M4 (guardar a arma): prioridade 0 - solto ha %.1fs (parado ate %.1fs ou ate voce atacar)",
                    os.clock() - (estado.m4_solto_em or os.clock()), (op.m4_pausa_ms or 1500) / 1000);
FIM
troca(q^estado.motivo_parado = string.format("M4 (guardar a arma): prioridade 0 - parado ate %.1fs depois de soltar", (op.m4_pausa_ms or 1500) / 1000);^, $m4_motivo, "m4 motivo");
troca(q^M4 (guardar a arma, prioridade 0): comando %s, apertado %d vezes",^,
	q^M4 (guardar a arma, prioridade 0): comando %s, apertado %d vezes, pausa cortada porque voce atacou %d vezes (1.10)",^, "relatorio m4");
troca(q^table.concat(n78.comandos_m4, ","), estado.m4_vezes or 0));^, q^table.concat(n78.comandos_m4, ","), estado.m4_vezes or 0, estado.m4_cortes or 0));^, "relatorio m4 valor");

# =================== 2. soltar automatico: ate 6 tentativas ===================
troca(q^if (carga.auto_tentativas or 1) >= 4 then^, q^if (carga.auto_tentativas or 1) >= 6 then -- (1.10) ate 6 (na carga que ja comeca na 3 o jogo so aceitou na 4a, perto de 0,9s)^, "tentativas");
troca(q^novo, ate 4 vezes (1.08); depois anota.^, q^novo, ate 6 vezes (1.08 / 1.10); depois anota.^, "tentativas comentario");
troca(q^e solta outra vez, ate 4 vezes.^, q^e solta outra vez, ate 6 vezes (1.10; eram 4).^, "tentativas comentario 2");

# =================== 3. testes ja respondidos saem ===================
# Tackle no lugar da esquiva de lado / tras (1.04)
troca_re(qr/\t\t\t-- \(1\.04\) TESTE \(sai quando responder\)[^\n]*\n(?:[^\n]*\n){11}(?=\t\t\tif v\.diag == nil and not v\.sem_combo then)/, "", "teste tackle lado");
troca(q^troca_carga = casado.troca_carga, angulo = casado.angulo_troca -- (1.04) Tackle no lugar da esquiva, na carga^,
	q^troca_carga = casado.troca_carga -- (1.04) Tackle no lugar da esquiva, na carga^, "teste tackle lado angulo");
troca(q^p.angulo_troca, p.troca_no_tackle = m.angulo, no_tackle_agora; -- (1.08)^, q^p.troca_no_tackle = no_tackle_agora; -- (1.08)^, "teste tackle lado troca");
troca_re(qr/\t-- \(1\.04\) teste: o Tackle no lugar da esquiva legitima[^\n]*\n(?:[^\n]*\n){5}\n/, "", "teste tackle lado relatorio");
# onde o soltar automatico nao saiu (1.05) e carga que ja comeca na 3 (1.08)
troca_re(qr/\t\t\t-- \(1\.05\) teste: onde a carga nao saiu[^\n]*\n(?:[^\n]*\n){4}/, "", "teste nao saiu");
troca_re(qr/\t\tlinha\("Soltar automatico \(teste 1\.05\)[^\n]*\n[^\n]*\n\t\tlinha\(string\.format\("Carga que ja comeca na 3[^\n]*\n[^\n]*\n/, "", "teste nao saiu e c3 relatorio");
troca_re(qr/\t\t-- \(1\.08\) teste: como acabou a carga que ja comecou na 3[^\n]*\n(?:[^\n]*\n){5}/, "", "teste c3 fim");
troca_re(qr/\t\t-- \(1\.08\) a carga ja comecou na 3 \(depois do Tackle que segurou um golpe\)\n(?:[^\n]*\n){4}/, "", "teste c3 comeco");
troca(q^carga.auto_tentativas, carga.auto_pausa_ate, carga.comecou3 = 0, nil, false; -- (1.08)^, q^carga.auto_tentativas, carga.auto_pausa_ate = 0, nil; -- (1.08)^, "teste c3 zera");
troca_re(qr/\t\t\tcarga\.ctx_da_carga = ctx; -- \(1\.08\)[^\n]*\n/, "", "teste c3 contexto");
# acerto da proxima carga (1.05) e de onde o Tackle saiu (1.08)
troca_re(qr/\t\t\tif carga\.combo_prev ~= nil then\n(?:[^\n]*\n){15}(?=\t\t\tcarga\.combo_tipo, carga\.combo_carregando = tipo, true;)/, "", "teste proxima acerto");
troca(q^-- uma carga comecou: aprende "contexto -> carga" e confere a previsao^, q^-- uma carga comecou: aprende "contexto -> carga"^, "teste proxima comentario");
troca(q^Teste (automatico, sai quando responder): quantas vezes a previsao acertou.^, q^(O teste de acerto saiu na 1.10: 748 de 751.)^, "teste proxima comentario 2");
troca_re(qr/\t\tlocal acao_antes = carga\.combo_acao; -- \(1\.08\)\n/, "", "teste tackle de 1");
troca_re(qr/\t\t\t-- \(1\.08\) teste: de qual acao o Tackle saiu[^\n]*\n\t\t\tcarga\.tackle_de, carga\.tackle_em = tostring\(acao_antes\), os\.clock\(\);\n/, "", "teste tackle de 2");
my $prox = <<'FIM';
        linha("Proxima carga (1.05): combo das suas lutas (contexto -> proxima; vezes 1/2/3): "
            .. (#combo_txt > 0 and table.concat(combo_txt, ", ") or "-"));
FIM
troca_re(qr/\t\tlinha\(string\.format\("Proxima carga \(teste 1\.05\)[^\n]*\n[^\n]*\n[^\n]*\n/, $prox, "teste proxima relatorio");

# =================== indentacao: 4 espacos no comeco da linha = 1 tab ===================
$s =~ s/^((?:    )+)/"\t" x (length($1) \/ 4)/gme;
print $s;
