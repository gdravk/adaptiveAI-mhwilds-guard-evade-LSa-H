local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_re { my ($re, $novo, $nome) = @_; my @m = ($s =~ /$re/g); die "$nome nao achado" if @m == 0; die "$nome repetido" if @m > 1; $s =~ s/$re/$novo/; }
sub sem_fim { my $t = shift; $t =~ s/\n\z//; return $t; }

# ---------- cabecalho e versoes ----------
my $cab = sem_fim(<<'FIM');
Esta: aviso_gs_v1.04 = aviso_OnlyGreatsword_v1.46.
    Versao 1.04 (aviso_OnlyGreatsword_v1.46) - (pedido do usuario) TACKLE NO LUGAR DA ESQUIVA LEGITIMA, NA CARGA: a
    esquiva legitima nao sai durante a carga (o jogo nao deixa; nas lutas 1.02 ela falhou todas as vezes ali, ex.:
    Seregios 140 -> 57 na Strong Charge, golpe de lado). Agora, com voce carregando, o golpe que iria para a esquiva
    (de lado / tras, ou aprendido como esquiva) vai para o Tackle - so neste golpe e so enquanto voce carrega (se a
    carga acabar antes de a defesa sair, volta para a esquiva). O aprendizado nao muda. Com o soltar automatico, a
    carga 3 tambem espera esse Tackle. Fora da carga nada muda. Teste (automatico, sai quando responder): o Tackle de
    lado / tras segura? (segurou / caiu, com o angulo) - se segurar, a regra "Tackle so de frente" pode mudar.
    1.03 (aviso_OnlyGreatsword_v1.45) - (lutas 1.02:
FIM
troca_re(qr/Esta: aviso_gs_v1\.03 = aviso_OnlyGreatsword_v1\.45\.\n\tVersao 1\.03 \(aviso_OnlyGreatsword_v1\.45\) - \(lutas 1\.02:/, $cab, "cabecalho");

troca(q^linha("== Defesa Automatica GS v1.03 (aviso_OnlyGreatsword v1.45) ==");^, q^linha("== Defesa Automatica GS v1.04 (aviso_OnlyGreatsword v1.46) ==");^, "relatorio titulo");
troca(q^imgui.tree_node("Defesa Automatica GS v1.03 (OnlyGreatsword v1.45)")^, q^imgui.tree_node("Defesa Automatica GS v1.04 (OnlyGreatsword v1.46)")^, "menu titulo");
troca(q^versao_mod = "1.03", versao_onlygreatsword = "1.45"^, q^versao_mod = "1.04", versao_onlygreatsword = "1.46"^, "versao");

# ---------- perfil (comentario) ----------
troca(q^golpe de lado / tras comeca na esquiva;^, q^golpe de lado / tras comeca na esquiva (1.04: na carga, com a esquiva legitima, Tackle);^, "perfil");

# ---------- decisao: esquiva legitima na carga -> Tackle ----------
my $carregando = sem_fim(<<'FIM');
local perfil, chave_perfil = estado.perfil, estado.chave_perfil;
    -- (1.04) voce esta carregando (Charged / Strong / True Charged Slash)? Ali a esquiva legitima nao sai
    local atual_c = estado.acao_nome_ultimo or "";
    local carregando_agora = estado.acao_cat_ultimo == 2 and string.find(atual_c, "Charge", 1, true) ~= nil
        and string.find(atual_c, "Tackle", 1, true) == nil;
FIM
troca(q^local perfil, chave_perfil = estado.perfil, estado.chave_perfil;^, $carregando, "carregando agora");

my $troca_txt = <<'FIM';
--[[
                (1.04) A ESQUIVA LEGITIMA NAO SAI NA CARGA (o jogo nao deixa; nas lutas 1.02 falhou todas as vezes ali).
                Com voce carregando, o golpe que iria para a esquiva (de lado / tras, ou aprendido como esquiva) vai para
                o Tackle - so neste golpe e so enquanto voce carrega: se a carga acabar antes de a defesa sair, volta
                para a esquiva. O aprendizado nao muda (o Tackle aqui e reserva).
            ]]
            if p.diag == nil and not p.coberto and p.perfil == chave_perfil then
                if p.defesa == "esquiva" and op.esquiva_modo == "legitima" and carregando_agora then
                    p.defesa, p.troca_carga, p.sem_combo_antes, p.sem_combo = "tackle", true, p.sem_combo, true;
                    p.angulo_troca = m.angulo;
                    estado.ultima_decisao = string.format("esquiva legitima nao sai na carga -> Tackle em %s (angulo %s)",
                        tostring(p.origem), m.angulo and string.format("%.0f", m.angulo) or "?");
                elseif p.troca_carga and not carregando_agora then
                    p.defesa, p.troca_carga, p.sem_combo = "esquiva", false, p.sem_combo_antes;
                end
            end

            local defesa = p.defesa;
FIM
$troca_txt = sem_fim($troca_txt);
troca(q^local defesa = p.defesa;^, $troca_txt, "troca na carga");

# ---------- historico: o modo mostra a troca ----------
troca(q^d.modo = (defesa == "tackle" and op.tackle_modo) or (defesa == "esquiva" and op.esquiva_modo) or nil;^,
	q^d.modo = (defesa == "tackle" and op.tackle_modo) or (defesa == "esquiva" and op.esquiva_modo) or nil;^
	. "\n    if defesa == \"tackle\" and p.troca_carga then d.modo = tostring(d.modo) .. \" no lugar da esquiva (carga)\"; end -- (1.04)", "modo troca");

# ---------- conferencia: leva a troca e o angulo; teste "o Tackle de lado segura?" ----------
troca(q^sem_combo = casado.sem_combo, diag = casado.diag, geometria = casado.geometria -- (1.39)^,
	"sem_combo = casado.sem_combo, diag = casado.diag, geometria = casado.geometria, -- (1.39)\n"
	. "                troca_carga = casado.troca_carga, angulo = casado.angulo_troca -- (1.04) Tackle no lugar da esquiva, na carga", "verificacao troca");

my $medida = <<'FIM';
local falha_txt = (v.defesa == "tackle") and "CAIU (o Tackle nao segurou)" or "LEVOU DANO";
            -- (1.04) TESTE (sai quando responder): o Tackle no lugar da esquiva, na carga - de lado / tras ele segura?
            if v.troca_carga and v.defesa == "tackle" then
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
FIM
$medida = sem_fim($medida);
troca(q^local falha_txt = (v.defesa == "tackle") and "CAIU (o Tackle nao segurou)" or "LEVOU DANO";^, $medida, "medida troca");

troca(q^estado.ultimo_resultado = "FALHOU com a esquiva de reserva (" .. v.chave .. ") - aprendizado nao muda";^,
	q^estado.ultimo_resultado = "FALHOU com " .. (v.troca_carga and "o Tackle no lugar da esquiva (carga)" or "a esquiva de reserva")^
	. "\n                .. \" (\" .. v.chave .. \") - aprendizado nao muda\";", "mensagem reserva");

# ---------- relatorio ----------
my $rel = <<'FIM';
-- (1.04) teste: o Tackle no lugar da esquiva legitima, na carga (de lado / tras ele segura?)
    do
        local tc = estado.tackle_carga or { lado_ok = 0, lado_caiu = 0, frente_ok = 0, frente_caiu = 0, angulos = {} };
        linha(string.format("Tackle no lugar da esquiva legitima, na carga (teste 1.04): de lado / tras - segurou %d, caiu %d (angulos, x = caiu: %s) - de frente - segurou %d, caiu %d",
            tc.lado_ok, tc.lado_caiu, #tc.angulos > 0 and table.concat(tc.angulos, ", ") or "-", tc.frente_ok, tc.frente_caiu));
    end

    -- historico das defesas
FIM
$rel = sem_fim($rel);
troca(q^-- historico das defesas^, $rel, "relatorio teste");

# ---------- indentacao: 4 espacos no comeco da linha = 1 tab ----------
$s =~ s/^((?:    )+)/"\t" x (length($1) \/ 4)/gme;
print $s;
