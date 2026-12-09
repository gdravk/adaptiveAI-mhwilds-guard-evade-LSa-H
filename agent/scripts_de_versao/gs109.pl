local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_re { my ($re, $novo, $nome) = @_; my @m = ($s =~ /$re/g); die "$nome nao achado" if @m == 0; die "$nome repetido" if @m > 1; $s =~ s/$re/$novo/; }
sub sem_fim { my $t = shift; $t =~ s/\n\z//; return $t; }

# =================== cabecalho e versoes ===================
my $cab = sem_fim(<<'FIM');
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
FIM
troca_re(qr/Esta: aviso_gs_v1\.08 = aviso_OnlyGreatsword_v1\.50\.\n\tVersao 1\.08 \(aviso_OnlyGreatsword_v1\.50\) - \(lutas 1\.07: Rey Dau, Ajarakan, Blangonga, Congalala, Uth Duna, Gore Magala e/, $cab, "cabecalho");

troca(q^linha("== Defesa Automatica GS v1.08 (aviso_OnlyGreatsword v1.50) ==");^, q^linha("== Defesa Automatica GS v1.09 (aviso_OnlyGreatsword v1.51) ==");^, "relatorio titulo");
troca(q^imgui.tree_node("Defesa Automatica GS v1.08 (OnlyGreatsword v1.50)")^, q^imgui.tree_node("Defesa Automatica GS v1.09 (OnlyGreatsword v1.51)")^, "menu titulo");
troca(q^versao_mod = "1.08", versao_onlygreatsword = "1.50"^, q^versao_mod = "1.09", versao_onlygreatsword = "1.51"^, "versao");

# =================== 1. aprendizado so com a defesa que saiu ===================
troca(q^if v.troca_carga and v.defesa == "tackle" then^, q^if v.troca_carga and v.defesa == "tackle" and v.diag ~= nil then -- (1.09) so o Tackle que saiu^, "teste so com defesa");
my $sem_defesa = sem_fim(<<'FIM');
if v.diag == nil and not v.sem_combo then
                -- (1.09) a defesa nem saiu (o golpe chegou antes da hora dela, ou o mod estava parado: M4, arma guardada):
                -- nao e falha nem acerto da defesa - o aprendizado nao muda
                estado.sem_defesa_feita = (estado.sem_defesa_feita or 0) + 1;
                estado.ultimo_resultado = "golpe chegou sem a defesa ter saido (" .. v.chave .. ") - aprendizado nao muda";
            elseif deu_certo then
FIM
troca(q^if deu_certo then^, $sem_defesa, "sem defesa");
troca(q^.. " - golpes que a sua invencibilidade ja cobria (nada por cima): " .. tostring(estado.cobertos_pela_esquiva or 0));^,
	q^.. " - golpes que a sua invencibilidade ja cobria (nada por cima): " .. tostring(estado.cobertos_pela_esquiva or 0)^ . "\n"
	. "\t\t\t" . q^.. " - golpes que chegaram sem a defesa ter saido (antes da hora dela / mod parado; nao mudam o aprendizado - 1.09): " .. tostring(estado.sem_defesa_feita or 0));^, "relatorio sem defesa");

# =================== 2. soltar automatico: so golpe solto conta; trava sai no Tackle ===================
my $fim_auto = sem_fim(<<'FIM');
elseif string.find(atual, "Tackle", 1, true) ~= nil then fim = "tackle"; end
        -- (1.09) o soltar automatico pediu, mas a carga acabou em outra coisa (Tackle, dano): nao conta como "saiu"
        if carga.soltou_auto and not carga.auto_falhou and fim ~= "soltou" then carga.auto_outro = (carga.auto_outro or 0) + 1; end
FIM
troca(q^elseif string.find(atual, "Tackle", 1, true) ~= nil then fim = "tackle"; end^, $fim_auto, "fim auto outro");
troca(q^if carga.soltou_auto and not carga.auto_falhou and momento - (carga.soltou_auto_em or 0) <= 0.4 then^,
	q^if fim == "soltou" and carga.soltou_auto and not carga.auto_falhou and momento - (carga.soltou_auto_em or 0) <= 0.4 then -- (1.09) so golpe solto^, "fim auto so golpe");
my $trava_tackle = sem_fim(<<'FIM');
-- (1.09) o Tackle saiu com a trava ligada (o golpe ainda nao tinha saido): a trava sai na hora - senao o jogo nao ve o
    -- seu botao apertado e voce nao volta para a carga depois do Tackle
    if soltura.ativa and string.find(estado.acao_nome_ultimo or "", "Tackle", 1, true) ~= nil then n78.soltura_parar(); end
    if not carga.carregando then return; end
FIM
troca(q^if not carga.carregando then return; end^, $trava_tackle, "trava no tackle");
my $espera = sem_fim(<<'FIM');
-- (1.09) esperando o Tackle tambem entre as tentativas (na tela: "ESPERA O TACKLE")
        carga.esperando_golpe = n78.esperar_tackle(momento);
        if carga.esperando_golpe then return; end
FIM
troca(q^if n78.esperar_tackle(momento) then return; end^, $espera, "espera entre tentativas");
troca(q^saiu na 2a tentativa ou depois (1.08) %d",^, q^saiu na 2a tentativa ou depois (1.08) %d - pediu e a carga acabou em Tackle / dano (1.09) %d",^, "relatorio auto outro");
troca(q^c.auto_nao_saiu or 0, c.auto_esperou or 0, c.auto_de_novo or 0));^, q^c.auto_nao_saiu or 0, c.auto_esperou or 0, c.auto_de_novo or 0, c.auto_outro or 0));^, "relatorio auto outro valor");

# =================== indentacao: 4 espacos no comeco da linha = 1 tab ===================
$s =~ s/^((?:    )+)/"\t" x (length($1) \/ 4)/gme;
print $s;
