local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_re { my ($re, $novo, $nome) = @_; my @m = ($s =~ /$re/g); die "$nome nao achado" if @m == 0; die "$nome repetido" if @m > 1; $s =~ s/$re/$novo/; }
sub troca_bloco { my ($ini_txt, $fim_txt, $novo, $nome) = @_; my $i = index($s, $ini_txt); die "$nome ini" if $i < 0; my $f = index($s, $fim_txt, $i); die "$nome fim" if $f < 0; substr($s, $i, $f - $i) = $novo; }
sub sem_fim { my $t = shift; $t =~ s/\n\z//; return $t; }

# =================== cabecalho e versoes ===================
my $cab = sem_fim(<<'FIM');
Esta: aviso_gs_v1.06 = aviso_OnlyGreatsword_v1.48.
    Versao 1.06 (aviso_OnlyGreatsword_v1.48) - (lutas 1.05: Seregios, Arkveld e Lagiacrus)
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
FIM
troca_re(qr/Esta: aviso_gs_v1\.05 = aviso_OnlyGreatsword_v1\.47\.\n\tVersao 1\.05 \(aviso_OnlyGreatsword_v1\.47\) - \(lutas 1\.04; pedidos do usuario\)/, $cab, "cabecalho");

troca(q^linha("== Defesa Automatica GS v1.05 (aviso_OnlyGreatsword v1.47) ==");^, q^linha("== Defesa Automatica GS v1.06 (aviso_OnlyGreatsword v1.48) ==");^, "relatorio titulo");
troca(q^imgui.tree_node("Defesa Automatica GS v1.05 (OnlyGreatsword v1.47)")^, q^imgui.tree_node("Defesa Automatica GS v1.06 (OnlyGreatsword v1.48)")^, "menu titulo");
troca(q^versao_mod = "1.05", versao_onlygreatsword = "1.47"^, q^versao_mod = "1.06", versao_onlygreatsword = "1.48"^, "versao");

# =================== aprendizado: de onde o golpe veio (distancia e direcao no comeco da animacao) ===================
troca(q^local function aprender(id, animacao, segundos, guarda, dist, marca)^, q^local function aprender(id, animacao, segundos, guarda, dist, marca, dist_ini, virado_ini)^, "aprender def");
my $aprender = <<'FIM';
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
FIM
troca(q^lista[#lista + 1] = { arredondar(segundos, 3), guarda or 0, arredondar(dist or 0, 1), marca };^, sem_fim($aprender), "aprender amostra");
troca(q^if md[4] == nil then de_contato = true; break; end^, q^if md[4] == nil or md[4] == 0 then de_contato = true; break; end -- (1.06) 0 = contato com o comeco da animacao^, "de contato");

troca(q^m.historico[#m.historico + 1] = { chave = animacao, inicio = momento };^,
	q^m.historico[#m.historico + 1] = { chave = animacao, inicio = momento, dist = m.distancia, virado = m.virado }; -- (1.06) de onde^, "historico");
troca(q^aprender(m.variante, h.chave, passou, guarda, m.distancia);^, q^aprender(m.variante, h.chave, passou, guarda, m.distancia, nil, h.dist, h.virado); -- (1.06)^, "aprender em mim");
my $golpe_em = <<'FIM';
local function aprender_golpe_em(m, momento, guarda, contador)
    local com_inicio = contador == "aprendidos_contato"; -- (1.06) so o golpe que encostou em voce ensina de onde veio
FIM
troca(q^local function aprender_golpe_em(m, momento, guarda, contador)^, sem_fim($golpe_em), "aprender golpe em 1");
troca(q^aprender(m.variante, h.chave, passou, guarda or 0, m.distancia or 0);^,
	q^aprender(m.variante, h.chave, passou, guarda or 0, m.distancia or 0, nil, com_inicio and h.dist or nil, com_inicio and h.virado or nil);^, "aprender golpe em 2");

# =================== previsao: guarda de onde o golpe ja veio e de onde ele vem agora ===================
my $inicio_grupo = <<'FIM';
if (medicao[3] or 0) > dist_max then dist_max = medicao[3]; end
                    -- (1.06) de onde este golpe ja acertou voce (comeco da animacao)
                    if type(medicao[5]) == "number" and type(medicao[6]) == "number" then
                        ini_n = ini_n + 1;
                        if medicao[5] > dist_ini_max then dist_ini_max = medicao[5]; end
                        vir_min = math.min(vir_min or medicao[6], medicao[6]);
                        vir_max = math.max(vir_max or medicao[6], medicao[6]);
                    end
FIM
troca(q^if (medicao[3] or 0) > dist_max then dist_max = medicao[3]; end^, sem_fim($inicio_grupo), "inicio grupo");
troca_re(qr/local dist_max = 0;\n(\t+)for _, medicao in ipairs\(g\.lista\) do\n/,
	"local dist_max = 0;\n\t\t\t\tlocal ini_n, dist_ini_max, vir_min, vir_max = 0, 0, nil, nil; -- (1.06)\n\t\t\t\tfor _, medicao in ipairs(g.lista) do\n", "inicio grupo vars");
troca(q^dist_max = dist_max, correcao = correcao, criado_em = momento, rugido = rugido_g };^,
	"dist_max = dist_max, correcao = correcao, criado_em = momento, rugido = rugido_g,\n"
	. "                    ini_n = ini_n, dist_ini_max = dist_ini_max, vir_min = vir_min, vir_max = vir_max, -- (1.06)\n"
	. "                    dist_ini_agora = m.distancia, vir_agora = m.virado };", "previsto inicio");

# =================== defesa: filtro de distancia / mira e arma guardada longe ===================
my $filtro = <<'FIM';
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
FIM
troca(q^if (estado.jogadores or 1) > 1 and (p.dist_max or 0) <= 0 and not p.geometria then longe = true; end^, sem_fim($filtro), "filtro");

troca(q^local defesa = p.defesa;^, "local defesa = p.defesa;\n            p.dist_d, p.vir_d = m.distancia, m.virado; -- (1.06) para o historico", "dist historico");
troca(q^d.modo = (defesa == "tackle" and op.tackle_modo)^,
	"d.dist = p.dist_d and arredondar(p.dist_d, 1) or nil; -- (1.06) distancia do monstro e para onde ele olhava\n"
	. "    d.virado = p.vir_d and math.floor(p.vir_d + 0.5) or nil;\n"
	. "    d.modo = (defesa == \"tackle\" and op.tackle_modo)", "anotar dist");

# =================== fora da luta: lista unica (caido, montado no monstro...) ===================
my $fora = <<'FIM';
-- (1.05 / 1.06) caido, montado no monstro ou no Seikret, viagem, acampamento, conversa: nada
    if n78.fora_da_luta(estado.acao_nome_ultimo) then
        return false, "caido / montado / fora da luta: o mod nao faz nada";
    end

FIM
# o bloco antigo vai do comentario ate o "return true" (exclusive); o novo termina com a indentacao do "return true"
troca_bloco("-- (1.05) montado no Seikret, viagem, acampamento, conversa: nada", "return true, \"\";", $fora . "    ", "fora da luta");
my $fora_fn = <<'FIM';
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
FIM
troca(q^local function pode_defender()^, sem_fim($fora_fn), "fora da luta fn");

# =================== guardar arma forcado: no maximo 2 pedidos, nada no fim da quest ===================
my $guardar = <<'FIM';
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
        estado.guardar_antes = atual;
    end
    if estado.guardar_ate == nil then return; end
    local guardando = string.sub(atual, 1, 3) == "cWp" and string.find(atual, "Off", 1, true) ~= nil;
    if arma_guardada or guardando or especial or momento > estado.guardar_ate then
        local saiu = arma_guardada or guardando;
        if saiu then estado.guardar_feitos = (estado.guardar_feitos or 0) + 1; end
        -- (1.06) relatorio: os ultimos pedidos (de qual acao, para qual, quantos pedidos, se guardou)
        if (estado.guardar_tentativas or 0) > 0 then
            estado.guardar_diag = estado.guardar_diag or {};
            table.insert(estado.guardar_diag, 1, string.format("%s -> %s (%d pedido(s))%s", tostring(estado.guardar_antes),
                atual, estado.guardar_tentativas, saiu and "" or " NAO GUARDOU"));
            if #estado.guardar_diag > 8 then table.remove(estado.guardar_diag); end
        end
        estado.guardar_ate = nil;
        return;
    end
    if (estado.guardar_tentativas or 0) < 2 and momento - (estado.guardar_tentou_em or -100) >= 0.15 then
        estado.guardar_tentou_em = momento;
        estado.guardar_tentativas = (estado.guardar_tentativas or 0) + 1;
        if n78.forcar("guardar", "guardar arma") then estado.guardar_forcados = (estado.guardar_forcados or 0) + 1; end
    end
end;

FIM
troca_bloco("--[[\n\t(1.05) GUARDAR ARMA FORCADO (opcao no menu)", "local function planejar_defesa()", $guardar, "guardar fn");

# =================== planejar: fim da quest / troca de cena = nada ===================
my $fim_quest = <<'FIM';
-- (1.06) fim da quest / troca de cena: nada (nao ha monstro; o jogo pode estar numa animacao dele)
    local fim_quest = (estado.parar_monstros_ate or 0) > os.clock();
    if parar_guardada or not op.ligado or pausa_m4 or fim_quest then
FIM
troca(q^if parar_guardada or not op.ligado or pausa_m4 then^, sem_fim($fim_quest), "fim quest");
troca(q^estado.motivo_parado = parar_guardada and "arma guardada: o mod nao faz nada" or "desligado";^,
	q^estado.motivo_parado = (parar_guardada and "arma guardada: o mod nao faz nada") or (fim_quest and "fim da quest / troca de cena") or "desligado";^, "motivo fim quest");

# =================== proxima carga: padrao corrigido pelo que o jogo mostrou nas lutas 1.05 ===================
troca(q^Padrao (wiki: Charged -> Strong -> True; o Tackle leva para a proxima): depois do Charged / Overhead Slash, 2;^,
	q^Padrao (wiki: Charged -> Strong -> True; corrigido pelas suas lutas 1.05): depois do Charged / Overhead Slash, 2;^, "combo comentario 1");
troca(q^depois do Strong, 3; depois do True, 1; Tackle da carga 1, 2; da 2 ou 3, 3; Perforate (modo foco), 3; resto, 1.^,
	q^depois do Strong, 3; depois do True, 1; Tackle de qualquer carga, 2 (68 de 68); Perforate e pulo, 2; resto, 1.^, "combo comentario 2");
troca(q^cSpiritVerticalSlash2 = 1, ["cTackle@1"] = 2, ["cTackle@2"] = 3, ["cTackle@3"] = 3, cPenetrateSlashHigh = 3,^,
	q^cSpiritVerticalSlash2 = 1, ["cTackle@0"] = 2, ["cTackle@1"] = 2, ["cTackle@2"] = 2, ["cTackle@3"] = 2, cPenetrateSlashHigh = 2,^, "combo padrao 1");
troca(q^cPenetrateSlashHighHit = 3, cPenetrateSlashHighHitWeakGround = 3 };^,
	q^cPenetrateSlashHighHit = 2, cPenetrateSlashHighHitWeakGround = 3, cVerticalFlyLand = 2 };^, "combo padrao 2");

# =================== relatorio ===================
troca_re(qr/linha\(string\.format\("   %s \(%s\) - %d ms - %s -> %s - %s", NOME_ACAO\[d\.defesa\] or tostring\(d\.defesa\), tostring\(d\.modo or "-"\),\n\t\t\td\.ms, tostring\(d\.antes\), tostring\(d\.depois or "\.\.\."\), tostring\(d\.resultado\)\)\);/,
	"linha(string.format(\"   %s (%s) - %d ms - %s -> %s - %s - %s m, monstro virado %s\", NOME_ACAO[d.defesa] or tostring(d.defesa), tostring(d.modo or \"-\"),\n"
	. "            d.ms, tostring(d.antes), tostring(d.depois or \"...\"), tostring(d.resultado), tostring(d.dist or \"?\"), tostring(d.virado or \"?\"))); -- (1.06)", "historico linha");
troca(q^aviso_ms = d.aviso_ms, modo = d.modo -- (1.00)^, q^aviso_ms = d.aviso_ms, modo = d.modo, dist = d.dist, virado = d.virado -- (1.00 / 1.06)^, "relatorio defesas");

my $rel = <<'FIM';
-- (1.06) filtro de distancia / mira e os ultimos pedidos de guardar a arma
    do
        local filt = {};
        for motivo_f, n_f in pairs(estado.filtrados or {}) do filt[#filt + 1] = motivo_f .. " " .. tostring(n_f); end
        table.sort(filt);
        linha(string.format("De onde o golpe veio (1.06): golpes nao defendidos - %s - golpes aprendidos com o comeco da animacao nesta sessao: %d",
            #filt > 0 and table.concat(filt, ", ") or "nenhum", estado.amostras_inicio or 0));
        linha("Guardar arma forcado (1.06): ultimos pedidos (acao antes -> depois): "
            .. (#(estado.guardar_diag or {}) > 0 and table.concat(estado.guardar_diag, " | ") or "-"));
    end
    linha(string.format("Opcoes (1.05):
FIM
troca(q^linha(string.format("Opcoes (1.05):^, sem_fim($rel), "relatorio novo");

# =================== indentacao: 4 espacos no comeco da linha = 1 tab ===================
$s =~ s/^((?:    )+)/"\t" x (length($1) \/ 4)/gme;
print $s;
