local $/; my $s = <STDIN>;
sub troca { my ($velho, $novo, $nome) = @_; my $i = index($s, $velho); die "$nome nao achado" if $i < 0; substr($s, $i, length($velho)) = $novo; die "$nome repetido" if index($s, $velho, $i + length($novo)) >= 0; }
sub troca_re { my ($re, $novo, $nome) = @_; my @m = ($s =~ /$re/g); die "$nome nao achado" if @m == 0; die "$nome repetido" if @m > 1; $s =~ s/$re/$novo/; }
sub sem_fim { my $t = shift; $t =~ s/\n\z//; return $t; }

# =================== cabecalho e versoes ===================
my $cab = sem_fim(<<'FIM');
Esta: aviso_gs_v1.07 = aviso_OnlyGreatsword_v1.49.
    Versao 1.07 (aviso_OnlyGreatsword_v1.49) - REVISAO (procura de erros):
    1. ACAO PARADA NO FIM DA QUEST: no fim da quest e na troca de cena o mod para de ler a acao do personagem (de
       proposito, para o jogo nao travar) e ela ficava parada na ultima lida. O aviso de carga e o quadro da proxima
       carga podiam ficar na tela, e foi por isso que o guardar arma forcado da 1.47 repetia o pedido sem fim (ele
       nunca via a arma sendo guardada). Agora a acao so vale se foi lida agora.
    2. A barra de previsao nao mostra mais golpe que o mod decidiu nao defender por nao ser para voce (longe, monstro
       virado para outro lado, multiplayer).
    3. MENOS PESO NA LUTA: o aprendizado (1,6 MB), as areas de ataque e o relatorio eram salvos a cada 10 a 20s
       durante a luta (cada um pesa um pouco na tela). Com monstro por perto agora e a cada 60s; sem monstro (depois
       da luta), como antes.
    1.06 (aviso_OnlyGreatsword_v1.48) - (lutas 1.05: Seregios, Arkveld e Lagiacrus)
FIM
troca_re(qr/Esta: aviso_gs_v1\.06 = aviso_OnlyGreatsword_v1\.48\.\n\tVersao 1\.06 \(aviso_OnlyGreatsword_v1\.48\) - \(lutas 1\.05: Seregios, Arkveld e Lagiacrus\)/, $cab, "cabecalho");

troca(q^linha("== Defesa Automatica GS v1.06 (aviso_OnlyGreatsword v1.48) ==");^, q^linha("== Defesa Automatica GS v1.07 (aviso_OnlyGreatsword v1.49) ==");^, "relatorio titulo");
troca(q^imgui.tree_node("Defesa Automatica GS v1.06 (OnlyGreatsword v1.48)")^, q^imgui.tree_node("Defesa Automatica GS v1.07 (OnlyGreatsword v1.49)")^, "menu titulo");
troca(q^versao_mod = "1.06", versao_onlygreatsword = "1.48"^, q^versao_mod = "1.07", versao_onlygreatsword = "1.49"^, "versao");

# =================== 1. acao parada no fim da quest ===================
my $valida = <<'FIM';
local atual = estado.acao_nome_ultimo or "";
    -- (1.07) a acao do cacador so vale se foi lida agora (no fim da quest / troca de cena o mod nao le: ela fica parada)
    local acao_valida = estado.foto_cacador ~= nil and os.clock() - (estado.foto_cacador.em or -100) < 0.5;
    local carregando = acao_valida and eh_gs and estado.acao_cat_ultimo == 2 and string.find(atual, "Charge", 1, true) ~= nil
FIM
troca_re(qr/local atual = estado\.acao_nome_ultimo or "";\n\tlocal carregando = eh_gs and estado\.acao_cat_ultimo == 2 and string\.find\(atual, "Charge", 1, true\) ~= nil\n/,
	$valida, "acao valida");
troca(q^carga.gs_na_mao = eh_gs;^, q^carga.gs_na_mao = eh_gs and acao_valida;^, "gs na mao");

# =================== 2. barra: so golpe para voce ===================
troca(q^-- a defesa e escolhida quando o golpe entra na janela e fica fixa ate o impacto^,
	"-- (1.07) a barra de previsao nao mostra golpe que nao e para voce (o ja decidido continua: ele vai ser defendido)\n"
	. "            p.longe = longe and p.nivel == nil;\n\n"
	. "            -- a defesa e escolhida quando o golpe entra na janela e fica fixa ate o impacto", "p longe");
troca(q^and not (op.tenho_earplugs and p.rugido) then visiveis[#visiveis + 1]^,
	q^and not (op.tenho_earplugs and p.rugido) and not p.longe then visiveis[#visiveis + 1]^, "barra longe");

# =================== 3. menos peso na luta: salvar a cada 60s com monstro por perto ===================
my $salvar = <<'FIM';
-- salva o aprendizado de vez em quando (nao a cada golpe, para nao pesar)
    -- (1.07) com monstro por perto, a cada 60s (o arquivo tem 1,6 MB e salvar pesa um pouco na tela); sem monstro, 10s
    local intervalo_salvar = next(monstros) ~= nil and 60 or 10;
    if precisa_salvar and momento - salvo_em > intervalo_salvar then
FIM
troca_re(qr/-- salva o aprendizado de vez em quando \(nao a cada golpe, para nao pesar\)\n\tif precisa_salvar and momento - salvo_em > 10 then\n/,
	$salvar, "salvar aprendizado");
troca(q^if ativacoes_mudou and os.clock() - ativacoes_salvo_em > 20 then^,
	q^if ativacoes_mudou and os.clock() - ativacoes_salvo_em > (next(monstros) ~= nil and 60 or 20) then -- (1.07) 60s na luta^, "salvar ativacoes");
troca(q^or (r.nova_desde ~= nil and agora_lua - r.nova_desde >= 10)^,
	q^or (r.nova_desde ~= nil and agora_lua - r.nova_desde >= (tem_monstro and 60 or 10)) -- (1.07) 60s na luta^, "salvar relatorio");
troca(q^momento em que foi salvo) e TODAS as defesas da sessao. Salva 10s depois de cada defesa nova e a cada^,
	q^momento em que foi salvo) e TODAS as defesas da sessao. Salva 10s depois de cada defesa nova (1.07: na luta, 60s) e a cada^, "relatorio comentario");

# =================== indentacao: 4 espacos no comeco da linha = 1 tab ===================
$s =~ s/^((?:    )+)/"\t" x (length($1) \/ 4)/gme;
print $s;
