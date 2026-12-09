# Defesa Automática para Monster Hunter Wilds

Mod em Lua para o [REFramework](https://github.com/praydog/REFramework). Enquanto você luta, ele aprende os golpes dos monstros grandes. Quando reconhece um golpe chegando, mostra uma barra de previsão na tela (o marcador encosta na linha na hora do impacto) e faz a defesa da sua arma no tempo certo: guarda, Power Guard, Foresight Slash, Special Sheathe + Iai Spirit Slash, Tackle, esquiva e as outras.

O projeto tem dois mods:

| Arquivo | Armas |
|---|---|
| `aviso_lanca_vX.YY.lua` | as 14 armas, sozinho ou no SOS |
| `aviso_OnlyGreatsword_vX.YY.lua` | só a Great Sword, com Tackle, aviso de carga e soltar automático |

O "IA" do nome é aprendizado por medição: o mod mede o tempo e o alcance de cada golpe e guarda o que funcionou. Não há rede neural.

## Versões na raiz

Todas as versões, da 0.3 à 1.52, estão em `All versions/`. Na raiz ficam só as estáveis:

| Arquivo | Qual é |
|---|---|
| `aviso_OnlyGreatsword_v1.52.lua` | versão atual da Great Sword |
| `aviso_lanca_v1.41 ultima versao estavel.lua` | última versão estável das 14 armas |
| `aviso_lanca_v1.04 - primeira versao LS estavel.lua` | primeira versão estável da Long Sword |
| `aviso_lanca_v0.42-versao estavel.lua` | primeira versão estável, com Foresight Slash e esquiva pela memória de apertos do jogo |

## O que o mod não faz

O mod não anula golpe do monstro e não dá invencibilidade. A defesa é uma ação que já existe no jogo: o mod pede essa ação ao jogo ou aperta os botões. Nenhum valor do jogo muda (dano, vida, duração da invencibilidade). Com a arma guardada ele não faz nada, a não ser que você ligue "Funcionar sempre" na versão da Great Sword; aí ele só esquiva.

## Requisitos

- Monster Hunter Wilds no PC (Steam). O REFramework só existe no PC, então o mod não roda no PlayStation nem no Xbox. Dá para jogar com controle no PC normalmente.
- [REFramework](https://github.com/praydog/REFramework)

## Instalação

1. Instale o REFramework na pasta do jogo.
2. Copie uma das versões da raiz para `MonsterHunterWilds/reframework/autorun/`. Deixe só um arquivo do mod nessa pasta.
3. Abra o jogo. O menu do mod fica no REFramework (tecla Insert): "Defesa Automatica" na versão das 14 armas e "Defesa Automatica GS" na da Great Sword.

## Botões

Botões padrão do jogo:

| Ação | Controle PlayStation | Controle Xbox | Teclado e mouse |
|---|---|---|---|
| Ataque especial / guarda | R2 | RT | botão direito |
| Ataque normal | △ | Y | botão esquerdo |
| Segundo ataque | ○ | B | veja Opções > Controles |
| Esquiva | X | A | Espaço |
| Guardar a arma | □ | X | Shift ou E |

Na maior parte das defesas o mod pede a ação direto ao jogo, e aí os seus botões não importam. Algumas defesas usam toques gravados. Se você mudou os botões do jogo, grave esses toques de novo em Avancado > Testar / reaprender botoes.

## Menu da versão das 14 armas

- "Defesa automatica" liga e desliga a defesa, e "Mostrar aviso na tela" liga e desliga o aviso.
- "Configurar Barra de previsao" muda o tamanho, a opacidade e a posição da barra. Ela pode ficar sempre visível ou desligada.
- "Ajustes da arma" mostra só as opções da arma que está na mão, como usar Power Guard, usar SS+ISS ou Somente SS+ISS.
- "Avancado" tem o relatório, o tempo de cada defesa, o teste e a gravação dos botões.

## Versão da Great Sword

A versão só da Great Sword saiu da 1.42 das 14 armas. Ela defende com o Tackle e com a esquiva, e no menu cada um pode ser legítimo ou forçado. O Tackle legítimo só sai durante a carga do Charged, Strong ou True Charged Slash, onde o jogo aceita o Tackle a qualquer momento; fora da carga vai a esquiva. A esquiva legítima aperta o botão de esquiva e o jogo decide quando ela sai, como se fosse você. Durante a carga ela não sai, então golpe de lado ou de trás também vai para o Tackle. No modo forçado, o mod pede a ação ao jogo na hora, por cima de qualquer animação.

Outras opções do menu:

- "Avisar carga" mostra três quadrados, um por nível. O nível 3 é a hora de soltar e fica vermelho; se passar do ponto, fica azul.
- "Soltar automatico" solta o ataque por você no nível 3. Se um golpe que o mod vai segurar com o Tackle chega em menos de 450 ms, ele espera o Tackle.
- "Mostrar proxima carga" mostra qual Charged Slash sai se você segurar o ataque agora: 1 Charged Slash (azul-bebê), 2 Strong Charged Slash (roxo) ou 3 True Charged Slash (rosa).
- "Tenho earplugs" faz o mod ignorar os rugidos, para quem tem earplugs no máximo.
- "Guardar arma forcado" guarda a arma na hora em que você aperta o botão de guardar, por cima de qualquer animação.
- "Funcionar sempre" faz o mod esquivar também com a arma guardada. Começa desligado.
- "Desligar ajudas visuais" tira tudo do mod da tela; ele continua funcionando.

Enquanto você segura o botão de guardar a arma, o mod não faz nada. Depois que você solta, ele espera 1,5 s ou até você voltar a atacar com a arma na mão.

## Arquivos que o mod cria (em `reframework/data/`)

| Arquivo | O que guarda |
|---|---|
| `aviso_lanca_aprendizado.json` | golpes aprendidos de cada monstro. Normal, Tempered, Arch-tempered e Guardian ficam separados. |
| `aviso_lanca_ativacoes.json` | áreas de ataque vistas, com tempo e alcance de cada golpe |
| `aviso_lanca_defesas.json` | qual defesa funciona em cada golpe |
| `aviso_lanca_opcoes.json` | opções do menu |
| `aviso_lanca_prints/` | relatório de cada sessão, com defesas, danos e o quanto o mod conhece de cada monstro |

A versão da Great Sword grava os mesmos arquivos com `aviso_gs_` no lugar de `aviso_lanca_`. Na primeira vez, ela começa do aprendizado e das áreas de ataque da versão das 14 armas.

## Como ele aprende

Todo golpe de monstro é uma sequência de animações. O mod mede quanto tempo passa entre o começo da animação e o impacto. Essa medida vem de golpes que acertam você, de golpes que você defende ou esquiva, da área de ataque que o monstro liga (mesmo quando ela não pega ninguém) e da área de ataque chegando perto do seu corpo.

Depois de ver o mesmo golpe 2 vezes, o mod já avisa e defende. No SOS, golpes em outros jogadores não ensinam nada, porque chegam ao seu jogo atrasados pela rede. A versão da Great Sword também guarda de onde cada golpe chegou em você (a distância e para onde o monstro olhava) e não defende um golpe que vem de bem mais longe.

## Prioridades da versão das 14 armas

| Arma | Ordem das defesas |
|---|---|
| Lance | guarda (perfeita ou normal), depois Power Guard, depois esquiva |
| Long Sword | barra de espírito abaixo do vermelho: SS+ISS, depois Foresight Slash, depois esquiva. Barra vermelha: Foresight Slash e esquiva, e o SS+ISS só nos golpes em que o FS falha. |
| Gunlance, Sword and Shield, Great Sword, Charge Blade (forma espada) | guarda, depois esquiva |
| Switch Axe | Counter Rising Slash (forma espada), depois esquiva |
| Hammer | Charged Step, depois esquiva |
| Heavy Bowgun | Perfect Block, depois esquiva |
| Outras armas | esquiva |

Em todas as armas, guardar a arma e correr vem antes de tudo: o mod nunca interrompe esse comando. Ele precisa estar gravado no menu Avancado. Na versão só da Great Sword a ordem é Tackle, depois esquiva.

## Pastas do repositório

| Pasta | O que tem |
|---|---|
| raiz | as versões estáveis do mod, a lista de monstros com a porcentagem de conhecimento e o script que atualiza essa lista |
| `All versions/` | todas as versões do mod. Em `All versions/greatsword/` ficam as versões da Great Sword com a numeração própria delas (`aviso_gs_v1.00` é a `aviso_OnlyGreatsword_v1.42`). |
| `core/` | a versão das 14 armas que estava no jogo (1.41) e a configuração do menu |
| `brain/` | o que o mod aprendeu: golpes, áreas de ataque e defesas |
| `models/` | os toques de botão gravados |
| `cognition/` | relatórios das lutas, leituras do SS+ISS e rascunhos de análise |
| `agent/` | ferramentas de verificação, scripts que montaram cada versão e as regras do projeto |
| `imagens/` | as imagens deste README |

<br>

<p align="center">
  <img src="imagens/historico-de-versoes.svg" alt="Histórico de versões" width="100%">
</p>

## Great Sword: 1.42 a 1.52 (`aviso_OnlyGreatsword`)

A numeração própria da Great Sword vai entre parênteses.

- **1.52 (1.10)** A pausa depois de soltar o botão de guardar a arma acaba quando você volta a atacar com a arma na mão. O soltar automático tenta até 6 vezes.
- **1.51 (1.09)** Golpe que chega antes da hora da defesa, ou com o mod parado, não muda mais o aprendizado. Se o Tackle sai enquanto o mod tenta soltar a carga, o botão volta na hora e você continua carregando depois do Tackle.
- **1.50 (1.08)** Depois de um Tackle que segura um golpe, a carga volta já no nível 3, e o soltar automático tenta de novo até o jogo aceitar. Durante o Tackle, golpe de lado ou de trás fica com o próprio Tackle.
- **1.49 (1.07)** Revisão: a ação do personagem não fica parada no fim da quest, a barra não mostra golpe que o mod não vai defender e o mod salva menos durante a luta.
- **1.48 (1.06)** Fim da travada no fim da luta com o "Guardar arma forcado". O mod aprende de onde cada golpe chegou em você e não defende golpe vindo de bem mais longe. Caído ou montado no monstro, ele não faz nada.
- **1.47 (1.05)** Opções "Tenho earplugs", "Desligar ajudas visuais", "Mostrar proxima carga", "Guardar arma forcado" e "Funcionar sempre".
- **1.46 (1.04)** Na carga, golpe de lado ou de trás vai para o Tackle, porque a esquiva legítima não sai ali.
- **1.45 (1.03)** Soltar automático. O aviso do nível 3 fica maior. O botão de guardar a arma passa na frente de tudo.
- **1.44 (1.02)** Aviso de carga vermelho na hora de soltar e azul quando passa do ponto.
- **1.43 (1.01)** Tackle e esquiva em pares no menu, legítimo e forçado.
- **1.42 (1.00)** Primeira versão só da Great Sword, feita a partir da 1.42 das 14 armas: Tackle, esquiva e aviso de carga.

## 1.4x: Lance e Great Sword

- **1.42** Great Sword com Tackle: Tackle, depois guarda, depois esquiva. A versão só da Great Sword começou daqui.
- **1.41** Dano que passa pela guarda ou pelo Power Guard não conta mais como golpe levado. Última versão estável das 14 armas.
- **1.40** A Lance fica sem contra-ataque: guarda, Power Guard e esquiva.

## 1.3x: Lance, limpeza e SOS

- **1.39** Lance: quando você leva o golpe, a defesa conta como falha mesmo que o jogo tenha avisado guarda. Golpe previsto pela geometria não muda o aprendizado. A defesa de um golpe só sobe de nível depois de 2 falhas seguidas.
- **1.38** Lance: ordem nova (guarda, Power Guard, contra-ataque, esquiva). A defesa é pedida de novo a cada 0,12s até sair, por cima de qualquer animação, inclusive durante a corrida da Lance. O contra-ataque passa a ser pedido direto ao jogo.
- **1.37** Omega Planetes e Savage zerados, uma vez só. Defesa que começou tarde não muda o aprendizado. Power Guard e esquiva em cima da hora corrigidos.
- **1.36** O Savage Omega Planetes aparece com o nome certo (antes saía "Tempered").
- **1.35** Lance: o mod conferia a defesa por um efeito que o jogo repete a cada quadro e achava que tinha defendido quando você apanhava. Guarda e Power Guard são pedidos de novo se o jogo não aceitar. O botão de ataque do contra-ataque só é apertado com a guarda na tela.
- **1.34** Revisão da 1.28 à 1.33: a defesa pela geometria passa a valer no SOS. Limpeza do código e do menu.
- **1.33** Volta a regra de SS+ISS da 1.29 com a barra vermelha. Sai a medição quadro a quadro da invencibilidade, porque o valor que o jogo informa já inclui o Evade Window.
- **1.32** Teste com mais SS+ISS na barra vermelha (desfeito na 1.33).
- **1.31** Revisão da medição de invencibilidade: usa a mediana e a esquiva sai no máximo 200 ms mais cedo.
- **1.30** "FS já em andamento" só espera se esse FS ainda cobre o golpe.

## 1.2x: skills, dano e alcance

- **1.29** O alcance do golpe também vem da área de ataque. Corrige golpes que chegavam mais longe do que já tinham acertado.
- **1.28** Acertos do FS feitos com mais invencibilidade (Evade Window) não enganam o aprendizado quando você joga sem a skill.
- **1.27** A invencibilidade é lida do jogo a cada momento (Evade Window, Bubbly Dance, mantos). Esquiva e FS saem mais cedo quando ela é maior.
- **1.26** Quem diz se o golpe acertou é o próprio jogo (antes era a perda de vida). Assim funciona com Divine Blessing, escudo do Gogmazios, Rocksteady, veneno e fogo. Fogo amigo não conta.
- **1.25** Perda de vida sem golpe (veneno, efeitos) é ignorada para qualquer monstro.
- **1.24** Revisão da regra dos 3 FS.
- **1.23** No máximo 3 FS seguidos; o 4º vira esquiva.
- **1.22** Limpeza de ajustes do ISS causados por dano de efeito.
- **1.21** O dano pequeno de efeito (o tique do Gore Magala) não conta como golpe.
- **1.20** Aprende pela área de ataque sozinha, mesmo quando o golpe não acerta ninguém.

## 1.0x e 1.1x: Long Sword

- **1.19** Preparação para o SOS: só contam os avisos da sua arma.
- **1.18** O ISS não tem invencibilidade, só o contra de 0,3s. Os golpes seguintes ficam com o FS.
- **1.17** Dano na postura só conta contra o golpe certo.
- **1.16** Fim do teste do FS sem barra: FS sem barra não protege.
- **1.15** Correção do relatório. O SS+ISS é aprendido por golpe.
- **1.14** O teste do FS sem barra fica sempre automático.
- **1.13** Teste automático do FS sem barra.
- **1.12** O ISS só fica protegido de interrupções enquanto protege você.
- **1.11** Medição do FS corrigida.
- **1.10** Correção: golpes sem dano (rugido, vento) davam erro.
- **1.09** Correção urgente da 1.08, que dava erro a cada quadro.
- **1.08** Medição da barra de espírito em cada FS.
- **1.07** FS sem barra de espírito nunca é usado.
- **1.06** O relatório lista todos os danos levados.
- **1.05** O SS não corta o começo do FS. O tempo do ISS é aprendido por golpe.
- **1.04** Primeira versão estável da Long Sword: SS+ISS primeiro, depois FS, depois esquiva. O FS só sai dentro do combo.
- **1.03** Nada interrompe o SS+ISS até o fim da animação.
- **1.02** FS e esquiva forçados por cima de qualquer animação.
- **1.01** O SS não é pedido durante esquiva ou dano.
- **1.00** SS+ISS que dá certo sobe um nível. O FS sai quando não dá tempo de SS+ISS.

## 0.9x: as 14 armas e ações forçadas

- **0.99** Luta com as 14 armas. Guarda, contra-ataque e Power Guard forçados.
- **0.98** Charge Blade: a esquiva da forma machado não desfaz a forma.

  Luta contra o Chatacabra com as 14 armas, uma de cada vez (resultado na 0.99).

  ![Luta contra o Chatacabra com as 14 armas, uma de cada vez (resultado na 0.99).](imagens/v0.98-chat-1.png)

- **0.97** Charge Blade: forma espada usa guarda, forma machado usa esquiva.
- **0.96** Ações das 14 armas medidas em testes (Charged Step, Counter da Switch Axe e outras).
- **0.95** Switch Axe: Counter Rising Slash.
- **0.94** O relatório lista as ações do jogo de cada arma.
- **0.93** Hammer: o Charged Step respeita a carga.
- **0.92** Heavy Bowgun: Perfect Block.
- **0.91** Perfil para as 14 armas. Guard Up passa a ser sempre considerado.
- **0.90** Limpeza do menu e do código.

## 0.8x: aprendizado novo e ações forçadas

- **0.89** FS, SS, ISS e esquiva pedidos direto ao jogo na hora da defesa.
- **0.88** Correção do travamento no "Saving..." e da trava de botões que vazava.
- **0.87** FS e ISS pedidos direto ao jogo, mas só quando o jogo aceitaria.
- **0.86** Os seus ataques ficam travados antes do SS+ISS.
- **0.85** A trava dos seus golpes fica mais segura.
- **0.84** O relatório mostra a causa de cada falha.
- **0.83** Long Sword parada: o mod aperta uma estocada (○ / B) para abrir o combo e soltar o SS+ISS.
- **0.82** Projéteis, alcance e geometria das áreas de ataque.
- **0.81** Com a arma guardada, o mod não faz nada. Valores de mods já testados têm preferência.
- **0.80** O mod só lê o jogo e aperta botões reais.
- **0.79** Ajustes no aprendizado novo.
- **0.78** Aprende pelo contato do golpe e pela área de ataque.

## 0.7x: barra de previsão e golpes múltiplos

- **0.77** Opção "Desligar a barra".
- **0.76** Opção "Sempre visível".

  A barra configurável ainda não aparecia na tela; a opção "Desligar a barra" entrou na 0.77.

  ![A barra configurável ainda não aparecia na tela; a opção "Desligar a barra" entrou na 0.77.](imagens/v0.76-chat-1.png)

- **0.75** Aba "Configurar Barra de previsão" (tamanho, opacidade, posição).
- **0.74** Barra fixa de 4s.
- **0.73** Ajustes da barra de previsão.
- **0.72** A trava também mede o FS e o ISS.
- **0.71** A trava descobre botões de ataque que escapavam.
- **0.70** Golpes múltiplos, em sequência rápida.

## 0.6x: trava dos seus golpes (Long Sword)

- **0.69** Golpes em sequência usam SS+ISS na barra vermelha.
- **0.68** Correção de travamento no fim da luta, quando o monstro já tinha sumido.
- **0.67** Escrita mais segura nos botões do jogo.
- **0.66** Botões travados também somem da memória de apertos do jogo.

  O jogo travou no fim da luta contra o Chatacabra (corrigido na 0.67 e na 0.68).

  ![O jogo travou no fim da luta contra o Chatacabra (corrigido na 0.67 e na 0.68).](imagens/v0.66-chat-1.png)

- **0.65** Trava corrigida: FS, SS e ISS não contam como golpe seu.
- **0.64** A trava usa o tempo que cada golpe seu prende o personagem.
- **0.63** Ataques travados antes do SS.
- **0.62** Correção da duração máxima da postura do SS+ISS.
- **0.61** A postura do SS fica travada quando vem golpe.
- **0.60** O mod aprende até quando o combo deixa sair FS e SS.

## 0.5x: SS+ISS e online

- **0.59** SS+ISS: os seus botões ficam livres até o SS sair.
- **0.58** Aprende também quando o FS ou o ISS defendem.

  Botões novos no menu, antes de uma luta contra o Chatacabra.

  ![Botões novos no menu, antes de uma luta contra o Chatacabra.](imagens/v0.58-chat-1.png)

- **0.57** A prioridade segue a barra de espírito.
- **0.56** SS+ISS automático.
- **0.55** Leitura dos SS+ISS que você faz na mão.

  Relatório do mod e o esquema de como usar o SS+ISS: o SS (vermelho) sai antes, e o ISS (azul) sai na hora do golpe.

  ![Relatório do mod e o esquema de como usar o SS+ISS: o SS (vermelho) sai antes, e o ISS (azul) sai na hora do golpe.](imagens/v0.55-chat-1.png)

  ![Relatório do mod e o esquema de como usar o SS+ISS: o SS (vermelho) sai antes, e o ISS (azul) sai na hora do golpe.](imagens/v0.55-chat-2.png)

- **0.54** Além dos golpes em você, só aprende com golpes no Palico.
- **0.53** Limpeza dos monstros aprendidos no SOS.
- **0.52** Online: não aprende com golpes em outros jogadores.
- **0.51** A trava dos botões é aprendida por animação.
- **0.50** Revisão da 0.45 à 0.49.

## 0.4x: Foresight, relatório e variantes

- **0.49** Cada variante de monstro tem o seu aprendizado. Guardar a arma e correr vira a prioridade máxima.
- **0.48** O Foresight tem prioridade sobre todos os seus botões.

  Print usado para separar o aprendizado por variante (normal, Tempered e Arch-tempered), feito na 0.49.

  ![Print usado para separar o aprendizado por variante (normal, Tempered e Arch-tempered), feito na 0.49.](imagens/v0.48-chat-1.png)

- **0.47** O nome de cada monstro fica salvo (lista com porcentagem).
- **0.46** O combo conta os botões de ataque. Menu mais simples.
- **0.45** Aprende com golpes no Palico. Mostra quanto conhece de cada monstro.
- **0.44** Relatório automático.
- **0.43** Limpeza do código.

  Testes com Dual Blades e Hunting Horn, os dois com ótimo resultado, e com a Light Bowgun.

  ![Testes com Dual Blades e Hunting Horn, os dois com ótimo resultado, e com a Light Bowgun.](imagens/v0.43-chat-1.png)

  ![Testes com Dual Blades e Hunting Horn, os dois com ótimo resultado, e com a Light Bowgun.](imagens/v0.43-chat-2.png)

  ![Testes com Dual Blades e Hunting Horn, os dois com ótimo resultado, e com a Light Bowgun.](imagens/v0.43-chat-3.png)

- **0.42** Foresight e esquiva usam a memória de apertos do jogo (versão estável).

  O FS saiu em quase todos os golpes do Chatacabra. O primeiro print é de depois que ele morreu.

  ![O FS saiu em quase todos os golpes do Chatacabra. O primeiro print é de depois que ele morreu.](imagens/v0.42-chat-1.png)

  ![O FS saiu em quase todos os golpes do Chatacabra. O primeiro print é de depois que ele morreu.](imagens/v0.42-chat-2.png)

- **0.41** Long Sword só com Foresight e esquiva.

  Luta em que o mod não fez nenhuma esquiva nem FS; alguns FS foram feitos na mão.

  ![Luta em que o mod não fez nenhuma esquiva nem FS; alguns FS foram feitos na mão.](imagens/v0.41-chat-1.png)

- **0.40** Ataque automático da Long Sword (removido na 0.41).

  Toques gravados e relatório. O ataque automático saiu na versão seguinte.

  ![Toques gravados e relatório. O ataque automático saiu na versão seguinte.](imagens/v0.40-chat-1.png)

## 0.3x: Long Sword e Hammer

- **0.39** Iai: o mod segura o botão especial (R2 / RT) até o Iai sair.

  O Iai ainda não saía. Na luta, só saíram alguns Special Sheathe.

  ![O Iai ainda não saía. Na luta, só saíram alguns Special Sheathe.](imagens/v0.39-chat-1.png)

  ![O Iai ainda não saía. Na luta, só saíram alguns Special Sheathe.](imagens/v0.39-chat-2.png)

- **0.38** Foresight e Iai no mesmo tempo da guarda.
- **0.37** Apertos de 1 quadro.
- **0.36** Iai usa a memória de apertos do jogo. O Foresight é repetido até sair.

  Esquiva, FS e Iai ainda sem funcionar.

  ![Esquiva, FS e Iai ainda sem funcionar.](imagens/v0.36-chat-1.png)

  ![Esquiva, FS e Iai ainda sem funcionar.](imagens/v0.36-chat-2.png)

- **0.35** Hammer removido. Histórico das defesas.

  O Iai não saía depois do Special Sheathe. Na luta contra o Chatacabra, esquiva, FS e Iai não saíam.

  ![O Iai não saía depois do Special Sheathe. Na luta contra o Chatacabra, esquiva, FS e Iai não saíam.](imagens/v0.35-chat-1.png)

  ![O Iai não saía depois do Special Sheathe. Na luta contra o Chatacabra, esquiva, FS e Iai não saíam.](imagens/v0.35-chat-2.png)

- **0.34** Toque gravado do botão especial (R2 / RT). Dano medido pela vida.

  Teste do toque gravado do botão especial (R2 / RT), que funcionou.

  ![Teste do toque gravado do botão especial (R2 / RT), que funcionou.](imagens/v0.34-chat-1.png)

- **0.33** O combo da Long Sword dura 2,5s.

  O FS saiu bem no teste; o Iai ficava parado com a arma na bainha.

  ![O FS saiu bem no teste; o Iai ficava parado com a arma na bainha.](imagens/v0.33-chat-1.png)

- **0.32** A guarda fica segurada em golpes seguidos.

  Relatório depois de matar 2 Chatacabra com a Lance, teste da Sword and Shield (guarda e esquiva funcionando) e o primeiro teste do FS da Long Sword.

  ![Relatório depois de matar 2 Chatacabra com a Lance, teste da Sword and Shield (guarda e esquiva funcionando) e o primeiro teste do FS da Long Sword.](imagens/v0.32-chat-1.png)

  ![Relatório depois de matar 2 Chatacabra com a Lance, teste da Sword and Shield (guarda e esquiva funcionando) e o primeiro teste do FS da Long Sword.](imagens/v0.32-chat-2.png)

  ![Relatório depois de matar 2 Chatacabra com a Lance, teste da Sword and Shield (guarda e esquiva funcionando) e o primeiro teste do FS da Long Sword.](imagens/v0.32-chat-3.png)

  ![Relatório depois de matar 2 Chatacabra com a Lance, teste da Sword and Shield (guarda e esquiva funcionando) e o primeiro teste do FS da Long Sword.](imagens/v0.32-chat-4.png)

- **0.31** Guard Up: golpes "impossíveis de guardar" passam a ser guardados.
- **0.30** Revisão da Long Sword e do Hammer.

## 0.2x: prioridade, direção e 7 armas

- **0.29** Long Sword (Foresight, SS + Iai) e Hammer (Charged Step). Os comandos da Long Sword foram estudados a partir da lista de ações do jogo, parado e depois de um golpe:

  ![Comandos da Long Sword parado e depois de um golpe](imagens/v0.29-comandos-long-sword.png)

- **0.28** Menu simples.

  Prioridades do Hammer (Charged Step, depois esquiva) e da Sword and Shield.

  ![Prioridades do Hammer (Charged Step, depois esquiva) e da Sword and Shield.](imagens/v0.28-chat-1.png)

  ![Prioridades do Hammer (Charged Step, depois esquiva) e da Sword and Shield.](imagens/v0.28-chat-2.png)

- **0.27** 7 armas.
- **0.26** Exportação por arma.

  O botão "Começar gravação" e a exportação da estrutura de cada arma e dos controles do jogo.

  ![O botão "Começar gravação" e a exportação da estrutura de cada arma e dos controles do jogo.](imagens/v0.26-chat-1.png)

  ![O botão "Começar gravação" e a exportação da estrutura de cada arma e dos controles do jogo.](imagens/v0.26-chat-2.png)

- **0.25** Menu simples e multiplayer.
- **0.24** Perfis de arma.
- **0.23** Todos os monstros grandes.
- **0.22** Power Guard nas sequências de golpes.
- **0.21** Power Guard com os três botões segurados.

  O Power Guard funcionando no teste, e o relatório da luta contra o Arkveld: 18 guardas perfeitas e 7 Power Guards.

  ![O Power Guard funcionando no teste, e o relatório da luta contra o Arkveld: 18 guardas perfeitas e 7 Power Guards.](imagens/v0.21-chat-1.png)

  ![O Power Guard funcionando no teste, e o relatório da luta contra o Arkveld: 18 guardas perfeitas e 7 Power Guards.](imagens/v0.21-chat-2.png)

- **0.20** Power Guard na ordem certa.

## 0.1x: defesa automática

- **0.19** Defesa com prioridade e direção do golpe.

  O Power Guard saía na ordem errada: 2 esquivas e 1 guarda.

  ![O Power Guard saía na ordem errada: 2 esquivas e 1 guarda.](imagens/v0.19-chat-1.png)

- **0.18** Botão de esquiva em modo seguro.

  Teste do Power Guard (saía só um contra-ataque longo, faltava a parte da esquiva) e da esquiva, que deu certo.

  ![Teste do Power Guard (saía só um contra-ataque longo, faltava a parte da esquiva) e da esquiva, que deu certo.](imagens/v0.18-chat-1.png)

- **0.17** Toque gravado da esquiva.
- **0.16** Escrita nos botões depois da leitura do mouse.

  A guarda funcionando; o contra-ataque saiu certo uma vez e depois ficou guardando e soltando.

  ![A guarda funcionando; o contra-ataque saiu certo uma vez e depois ficou guardando e soltando.](imagens/v0.16-chat-1.png)

- **0.15** Escrita segura.

  O jogo parou de travar, mas os testes de guarda e contra-ataque não faziam nenhuma ação.

  ![O jogo parou de travar, mas os testes de guarda e contra-ataque não faziam nenhuma ação.](imagens/v0.15-chat-1.png)

- **0.14** Aba "Prints".
- **0.13** Contra-ataque.
- **0.11 e 0.12** Guarda, Power Guard e esquiva.

  A guarda funcionando no teste; a esquiva ainda não, e o contra-ataque só guardava e soltava.

  ![A guarda funcionando no teste; a esquiva ainda não, e o contra-ataque só guardava e soltava.](imagens/v0.11-chat-1.png)

  ![A guarda funcionando no teste; a esquiva ainda não, e o contra-ataque só guardava e soltava.](imagens/v0.11-chat-2.png)

- **0.9 e 0.10** Primeira defesa automática: guarda, contra-ataque e esquiva.

## 0.3 a 0.8: primeiras versões

- **0.8** Guarda automática.

  Primeiros testes da guarda e da esquiva automáticas.

  ![Primeiros testes da guarda e da esquiva automáticas.](imagens/v0.8-chat-1.png)

  ![Primeiros testes da guarda e da esquiva automáticas.](imagens/v0.8-chat-2.png)

- **0.6 e 0.7** Teste da guarda automática.
- **0.4 e 0.5** Pesquisa dos controles. O menu dessa época tinha botões para exportar a estrutura da arma e os controles do jogo e para gravar os apertos:

  ![Menu da pesquisa dos controles (0.4 e 0.5)](imagens/v0.4-pesquisa-dos-controles.png)

- **0.3** Primeiro aviso e aprendizado dos golpes.
