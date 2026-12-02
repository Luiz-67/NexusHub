--[[ CHANGELOG
v25.0 - (base v23.0) (1) botao MINIMIZAR (-) cinza ao lado do X; (2) abas: AUTO FARM / MAIN / LOOT / SETTINGS; (3) INSTANT PROMPT e TP EXIT agora na aba MAIN; (4) botao AUTO FARM agora na aba AUTO FARM; (5) aba SETTINGS com teclas configuraveis (teclado ou mouse) pra abrir/minimizar o hub e pro TP EXIT.
v23.0 - ENERGETICO INFINITO (stamina a qualquer momento, sem beber o energetico): (1) ligado ao botao INFINITE STAMINA: mantem ligado o efeito do energetico (flags de efeito/buff = true e contadores de tempo/duracao do energetico travados no cheio, ou num valor padrao se voce nunca bebeu); (2) CORRIDA LIVRE: segurando CORRIDA/Shift a velocidade vai pra "Vel. maxima" mesmo sem energetico (nao age durante o Auto Farm); (3) botao SCAN (na linha da Vel. maxima): lista no console F9 / area de transferencia os valores, itens e remotes de stamina/energetico e o que MUDOU desde o ultimo SCAN (aperte antes e depois de beber um energetico). Tudo da v22.1 continua igual.
v22.1 - OTIMIZACAO (menos travadas): (1) varredura getgc mais leve (sem closure por tabela, cache de nomes, a cada 4s/6s em vez de 0.5s/2s); (2) INFINITE STAMINA corrige valores a cada 0.1s (antes 2x por frame) - a reacao instantanea continua pelos eventos de mudanca; lista de raizes em cache; (3) ESP de entidade guarda a checagem pesada (GetDescendants) por 4s e reescaneia a cada 2s; (4) leitura do HUD no maximo 1x/s (antes forcava varredura a cada chamada); (5) monitor do Auto Evade a 0.15s; (6) NO WEIGHT com intervalos maiores.
v22.0 - FUGA/EVADE REFEITOS: (1) Vel. de recuo e Vel. de fuga viraram UMA só ("Vel. de fuga"); (2) AUTO EVADE agora continua indo pro item e faz DESVIO (rota alternativa contornando a zona do monstro, mantendo a distância configurada) em vez de largar o item; só troca de item se não achar desvio; (3) FUGA INTELIGENTE: destino precisa ter saída (teste de beco sem saída por raios em leque), você tem que chegar antes do monstro (teste de corrida), prefere o lado oposto de prateleiras/blocos (monstro tem que dar a volta), evita repetir destinos recentes (faz curvas/voltas) e mantém o destino até ele ficar inseguro (sem vai-e-volta). O status mostra o motivo das decisões.
v21.0 - INFINITE STAMINA com LIMITE = barra cheia: (1) ao segurar CORRIDA/Shift a resistência vai até o máximo REAL e para (volta o encher na hora, mas sem passar do máximo); (2) o máximo real é descoberto pelo atributo Max* do jogo, pela própria barra da tela (valor / % da barra) ou pelo maior valor que o jogo já colocou - nunca mais "100" por palpite (passar do máximo acelerava demais); (3) a barra da UI não é mais forçada (fica cheia sozinha porque o valor está no máximo); (4) a Vel. máxima continua valendo como teto de velocidade.
v20.0 (correção velocidade) - NO WEIGHT SLOW: (1) com mochila leve não escreve mais nada na velocidade; (2) não aprende mais o valor que ele mesmo escreveu (a velocidade ia travando alta); (3) "correr" só vale enquanto o toque no CORRIDA ainda está ativo (antes podia ficar preso e forçar velocidade de corrida andando); (4) só aprende velocidades <= Vel. máxima e nunca por palpite; (5) só compensa quando a velocidade está reduzida pelo peso. INFINITE STAMINA não toca mais em valores chamados Sprinting/Running. O status mostra o que foi aprendido.
v20.0 - INFINITE STAMINA: removido o "encher ao apertar CORRIDA/Shift" (aumentava demais a velocidade). Fica só a stamina infinita contínua (valores sempre no máximo, sem dreno, barra azul sempre cheia), o suficiente pra barra nunca descer.
v19.0 - Botão flutuante MENOR (44px, antes 56px/84px). Inclui tudo da v17.0 (tema preto e vermelho, logo, peso colado no valor).
v17.0 (ajuste) - Botão flutuante menor (56px, antes 84px).
v17.0 (ajuste) - Tema PRETO e VERMELHO (no lugar do roxo) e botão flutuante QUADRADO de cantos arredondados, um pouco maior (84px), com a logo preenchendo o botão todo pra aparecer melhor.
v17.0 (ajuste) - ESP de loot: peso colado embaixo do valor, sem espaço entre os dois (valor alinhado embaixo e peso alinhado em cima, caixa menor).
v17.0 - Logo do Nexus (N de rede vermelho) no botão flutuante, no lugar do "Q": PNG embutido no script, gravado com writefile e carregado com getcustomasset (ou use LOGO_ASSET_ID = "rbxassetid://..." se subir a imagem no Roblox). Se o executor não suportar, ou a imagem não carregar em 3s, volta o "Q" antigo. Inclui tudo da v16.0 (velocidade máxima configurável, stamina reforçada, ESP etc.).
v16.0 (ajuste) - VELOCIDADE MÁXIMA configurável na aba VISUALS (botões - / +, padrão 34, de 16 a 100, salva nas configurações): com INFINITE STAMINA ou NO WEIGHT SLOW ligados a velocidade nunca passa desse teto (a stamina continua enchendo na hora, sem aumentar a velocidade). Não age durante o Auto Farm.
v16.0 - Versão renomeada para 16.0 (inclui tudo da v15.0: stamina reforçada, ESP atualizando sozinho, monstro corpo até 100 studs + ponto, sem ESP em portas).
v15.0 - INFINITE STAMINA reforçado: (1) valores de resistência são corrigidos todo frame (antes da física) e NA HORA que o jogo tenta baixar (AttributeChanged/Changed); (2) taxas de gasto/dreno de resistência (drain/cost/consumo) são zeradas; (3) ao COMEÇAR A CORRER (botão CORRIDA / Shift) a resistência é enchida instantaneamente; (4) a barra azul clara da UI (Resistência) é forçada a 100% todo frame; (5) varredura das tabelas internas (getgc) a cada 0.5s, mais nomes reconhecidos. (6) ESP reescaneia a cada ~1s: jogadores que entram no servidor (e respawns) aparecem sozinhos. (7) Monstro: corpo vermelho até 100 studs, acima disso só o ponto. (8) Portas/spawns/objetos com prompt nunca recebem ESP de monstro (checa cache de portas, ProximityPrompt, ExitPoint e exige corpo ou peça solta).
v14.0 - (1) Preço do ESP de loot com METADE do tamanho (fonte 16 -> 8, caixa 100x30 -> 50x15), ocupa bem menos tela. (2) ENTITY ESP: quando o monstro está longe (> ENTITY_DOT_DISTANCE studs, padrão 80) o contorno some e aparece só um PONTO VERMELHO onde ele está (sem mostrar o corpo); perto, volta o contorno normal. (3) NO WEIGHT SLOW (aba VISUALS): tira a lentidão causada pelo peso da mochila e a demora pra acelerar ao correr (velocidade volta na hora pro valor de mochila leve; zera valores de penalidade de peso quando existirem). (4) INFINITE STAMINA reconhece mais nomes (vigor, breath, fôlego). (5) ESP de monstro só marca o monstro de verdade (portas/spawns não ficam mais vermelhos). (6) ESP de loot mostra o PESO embaixo do valor, na cor da raridade.
v13.0 - (1) INFINITE STAMINA (aba VISUALS): mantém a Resistência sempre cheia (atributos/valores do player, personagem e humanoid + tabelas internas do jogo via getgc quando disponível). (2) ESP de entidade agora pega o bicho novo (KRAMPUS do evento de Natal e outros): detecta por nome (krampus, entity, The ...), pelo atributo IsEntity e procura também dentro de pastas do Workspace; novos bichos aparecem na hora.
v12.0 - (1) TP EXIT agora teleporta até a porta de saída, fica ENCARANDO a porta (personagem + câmera, mirando no ponto de interação dela) e interage, igual aos botões GET fazem com os itens; sem andar, sem cooldown depois. (2) Aba LOOT mostra TODOS os itens: itens dentro de subpastas de MyLoot agora entram na lista/ESP/Auto Farm, a lista atualiza quando algo muda dentro de subpastas, um item com erro não derruba mais o resto da lista, e a janela se ajusta (escala) para caber na tela do celular, sem cortar o fim da lista.
v11.1 - Botões GET da aba LOOT agora TELEPORTAM direto pro item, ficam encarando ele (personagem + câmera) e pegam; sem andar/pathfinding e sem voltar andando depois. Auto Farm continua igual.
v11.0 - (1) Distância do monstro 100% pela ROTA NAVEGÁVEL: pathfinding com portas abertas e paredes bloqueando, com 2ª tentativa por passagens mais estreitas quando a rota principal falha (rota alternativa); monstro em outro andar só conta se existir rota até ele; cache adaptativo (recalcula só quando você ou o monstro andam o bastante ou o cache vence, mais espaçado quando está longe). (2) \"Dist. do monstro\" (aba MAIN, a mesma opção de sempre) é o MÍNIMO OBRIGATÓRIO: o destino de fuga só é aceito se a rota do monstro até ele for >= a distância configurada (+4), e os itens a menos que isso do monstro (também por rota) são ignorados; rotas do farm evitam chegar a menos que a distância configurada. (3) Rastreio contínuo: monstros novos/aninhados em pastas são re-escaneados a cada 2s, sem depender de linha de visão. (4) Fuga automática: com o limite de dinheiro atingido e a porta FECHADA continua farmando; no instante em que a porta abre a coleta é interrompida na hora (inclusive no meio do caminho), teleporta até a saída e interage; nunca teleporta nem interage com a porta fechada (checagem extra antes do teleporte). Valor de saída e velocidades continuam configuráveis.
v10.1 - (1) Velocidades padrão 35 para coleta (aba LOOT), recuo e fuga (aba MAIN), todas continuam ajustáveis; configurações salvas por versões antigas deixam de sobrescrever esse padrão. (2) Fuga longa: o recuo agora voa para destinos bem mais distantes (35-150 studs), prefere esconderijos fora da visão do monstro e só termina quando estiver seguro por 1,5s seguidos: fora da visão do monstro (checagem com 5 raios no corpo, não mais 1 raio só) e a distância escolhida + 12 studs por rota, OU o monstro não está te detectando e você está bem longe. Tempo máximo da fuga 15s -> 45s; status mostra se o monstro te vê ou se você está escondido.
v10.0 - (1) Auto Exit só vai pra porta quando ela está DESTRANCADA: ao atingir o dinheiro/mochila/tempo com a porta ainda fechada, o farm continua coletando (e sai da espera assim que a porta abre); com a porta aberta teleporta direto na saída e interage (sem checagem de linha de visão após o teleporte). (2) Distância do monstro medida pela ROTA (pathfinding com portas tratadas como abertas e paredes bloqueando, em vez de linha reta através de paredes); nova configuração "Dist. do monstro" na aba MAIN (15-120 studs, salva no arquivo) controla o gatilho do recuo, o fim do recuo e a folga das rotas.
v9.9 - Auto Exit agora TELEPORTA até a saída em vez de deslizar (spamInteract ganhou o parâmetro forceTeleport; só o Auto Exit usa). Depois do teleporte mantém a checagem de linha de visão e a interação normal. Auto Farm, coleta de itens e o botão TP EXIT da aba LOOT continuam em glide.
v9.8 - Configurações de fuga na aba MAIN: velocidade de recuo, velocidade de fuga (aplicada só quando o monstro persegue, independente da velocidade do Auto Farm), limite de dinheiro para iniciar a saída (padrão 20.000; 0 = desligado), duração das pausas do percurso e liga/desliga da fuga inteligente. Tudo salvo no arquivo de configurações. Velocidade de fuga limitada a um teto e passo por frame menor no recuo.
v9.7 - Anda SÓ pela rota do pathfinding, nunca "seco" em linha reta até o item: parede invisível (sem textura mas com colisão) agora BLOQUEIA a linha de visão (antes contava como livre e ele tentava pegar o item atrás da parede); o tween confere parede a cada frame e, se a rota encostar numa parede, para e replaneja seguindo os waypoints reais (sem cortar quinas); atalhos de rota mais curtos e com folga das paredes, e os 2 últimos waypoints nunca são encurtados; item atrás de parede com rota enorme (> 3.5 x a distância reta) é pulado; se 4 replanejamentos seguidos não chegam mais perto, desiste do item e marca como inalcançável (acaba o ficar parado encarando a parede); tempo máximo por item 40s -> 30s
v9.6 - Auto Evade reescrito: em vez de FUGIR, agora EVITA. O script lembra onde cada monstro está (zona de perigo); monstro parado >6s vira 'guarda' e o farm ignora os itens perto dele (item secreto guardado) por 150s e vai atrás dos outros; monstro andando cria zona menor que o acompanha. Rotas que passam a menos de 34 studs do monstro são recusadas (também no meio da caminhada) e o item é pulado por 40s. Só recua (curto, direto pra longe, preferindo voltar por onde você veio) se o monstro chegar a <38 studs (mesmo atrás de parede), estiver te perseguindo ou vindo rápido. Sem esconderijos/portas como destino (causavam o vai-e-volta).
v9.5 - Item atrás de parede: o farm só considera "chegou" se tiver linha de visão pro item (antes bastava estar a 5 studs em linha reta, mesmo com parede no meio); pontos de coleta ao redor do item sem linha de visão são descartados; antes de coletar confere se não há parede entre você e o item; item sem caminho/atrás de parede fica ignorado por 45s (antes era tentado de novo sem parar). Auto Evade: rota de fuga não começa indo na direção do monstro nem faz desvio enorme; prefere esconderijos fora da visão do monstro; fuga termina cedo quando ele perde você; escolhe a direção livre quando não há rota; lembra onde o monstro estava e o farm evita itens perto desse ponto por 15s; cooldown maior pra não ficar indo e voltando
v9.4 - Corrige vai-e-volta: o Auto Evade agora só foge de monstro no MESMO andar (diferença de altura > EVADE.FloorTolerance é ignorada) e que possa te ver (raycast: parede/porta fechada bloqueia; perto demais ou monstro em perseguição ainda conta); o mesmo vale para a regra de pular item com monstro perto e para o desvio de rota; pausas de 2,5s acontecem só uma vez por item (não repetem a cada replanejamento da rota)
v9.3 - Câmera fica olhando pro item o tempo todo durante o Auto Farm (inclusive no intervalo entre itens, sem soltar a câmera); se houver monstro perto do item, o farm escolhe outro item e, se o monstro chegar perto do item durante a caminhada, cancela e troca de alvo (FARM_CONFIG.SkipItemsNearEntity / ItemDangerRadius)
v9.2 - Removidos: TP TO NEAREST EXIT, HIDE IN CLOSET e OPEN VENT / SCREWS (aba MAIN), EXIT ESP e CLOSET ESP (aba VISUALS) e todo o código/variáveis ligados a eles (ventilação, cachedVents, ESP de saída/armário); botões reposicionados; versão atualizada. Mantidos TP EXIT da aba LOOT, Auto Exit e cache de armários (usado pelo Auto Evade)
v9.1 - Removido o sistema de votação (aba VOTE e auto vote); removido texto solto no final do arquivo (erro de sintaxe); corrigido estouro do limite de 200 variáveis locais (sons em SND, cores em NX, Auto Evade em função própria) que impedia o script de carregar
v9.0 - Atualização para Nexus Hub v9.0: consolidação da prioridade por raridade/valor e desempate por proximidade com alvo fixo durante a coleta; pausas obrigatórias de 2,5s em ~1/3 e ~2/3 do percurso sem reiniciar rota ou trocar alvo; sistema Auto Exit com verificação periódica de liberação da porta sem tentativas repetidas em porta fechada; retomada automática do farm após saída/reinício de ciclo com verificação de personagem e limpeza de estado
v8.9 - Prioridade de loot refinada, alvo fixo durante coleta e pausas proporcionais em 1/3 e 2/3 do trajeto
v8.8 - Rota mais inteligente (corta quinas com linha livre, mais curta) e abre portas no caminho (tween pausa, aperta, espera abrir); pausa de 5s depois de cada item (anti-kick); sai sozinho quando a porta de saída abre; rota não passa perto da entidade (Auto Evade)
v8.7 - Movimento TWEEN (como o "Autofarm tween version"): uma Tween linear percorre a rota inteira, velocidade constante, sem paradas; padrão WALK.Mode = "glide"
v8.6 - Andar contínuo só pelo Humanoid (sem mini teleportes/CFrame); porta não prende mais (colisão da porta desligada só no seu cliente enquanto passa); se o servidor segurar a velocidade alta, limita sozinho; corpo anda normal e só a câmera (1ª pessoa) encara o item (WALK.FaceBody)
v8.5 - AUTO EVADE novo: não teleporta mais pro armário; fica sempre longe da entidade e, quando ela percebe, voa bem mais rápido. Corrige mini passos / não andar em mapas com 2+ andares (voar 3D, bloqueio só dos próximos waypoints, checagem de altura, agentes mais finos p/ escadas)
v8.3 - Velocidade sem limite (botão INF); personagem e câmera encaram o item; abre portas no caminho (PathfindingModifier + prompt)
v8.2 - Corrige mini passos: se o item não tem caminho, tenta pontos ao redor dele e, se nada der, PULA o item sem andar; escolha do item: mesma raridade e mesmo valor -> o mais perto (FARM_CONFIG.NearestWhenSame)
v8.1 - Padrão volta a ANDAR até os itens (WALK.Mode = "walk"); botões - / + ajustam a velocidade do modo atual; sem cooldown entre itens
v8.0 - Botões - / + da aba LOOT agora controlam a velocidade de voar (no lugar do cooldown); velocidade é salva
v7.9 - Sem cooldown no modo GLIDE (WALK.GlideCooldown = 0); cooldown só vale no modo walk/teleporte
v7.8 - Modo GLIDE: desliza rápido rente ao chão pelo caminho do pathfinding, sem atravessar paredes (WALK.Mode)
v7.7 - Andar com pathfinding no lugar do teleporte (config WALK)
v7.6 - Versão otimizada (base)
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

-- ================= VERIFICAÇÃO DE JOGO =================
local TARGET_PLACE_ID = 119925538689885

if game.PlaceId ~= TARGET_PLACE_ID then
    local errGui = Instance.new("ScreenGui")
    errGui.Name = "WrongGameError"
    errGui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or Players.LocalPlayer:WaitForChild("PlayerGui")
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(300, 100)
    frame.Position = UDim2.new(0.5, -150, 0.5, -50)
    frame.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    frame.Parent = errGui
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, -20, 1, -20)
    text.Position = UDim2.new(0, 10, 0, 10)
    text.BackgroundTransparency = 1
    text.Text = "ERROR: This script is ONLY for 'Steal or Die'!"
    text.TextColor3 = Color3.new(1, 1, 1)
    text.Font = Enum.Font.GothamBlack
    text.TextScaled = true
    text.Parent = frame
    return
end

-- ================= CONFIG (v9.7) =================
local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local LOOT_FOLDER_NAME = "MyLoot"

local PERF = {
    MaxLootHighlights = 30,   -- Roblox só renderiza ~31 Highlights; mais que isso só gasta CPU
    MaxViewports = 8,         -- ViewportFrame é pesado; só os primeiros cards ganham preview 3D
    StateCacheTTL = 2,        -- segundos de cache para leitura de estado/HUD
    EspLoopInterval = 3,      -- intervalo do loop de segurança dos ESPs
    ScanChunk = 600,          -- descendentes processados por frame no scan inicial
}

local FARM_CONFIG = {
    RarityNames = {"Rarity", "Raridade", "Tier", "Grade"},
    WeightNames = {"Weight", "Peso", "Mass", "Kg", "KG"},
    SkipItemsNearEntity = true, -- v9.3: pula item que tem monstro perto e vai pra outro
    ItemDangerRadius = 60,      -- v9.3: distância (studs) monstro-item considerada perigosa
    MoneyNames = {"Money", "Cash", "Dinheiro", "Coins", "Gold"}, -- v9.8: nomes de valor de dinheiro
    Escape = {                  -- v9.8: configurações do usuário (aba MAIN)
        Smart = true,           -- fuga inteligente (rota planejada + velocidade de fuga)
        FleeSpeed = 35,         -- v22.0: velocidade ÚNICA de fuga/recuo (studs/s), padrão 35 (ajustável)
        MinSpeed = 20,          -- mínimo aceito
        SpeedCap = 150,         -- teto de segurança (acima disso o servidor tende a rejeitar)
        MoneyLimit = 20000,     -- dinheiro para iniciar a saída (0 = desligado)
        KeepDistance = 38,      -- v10.0: distância (studs, POR ROTA) que o script mantém do monstro
        MinKeep = 15,           -- v10.0: mínimo aceito na configuração
        MaxKeep = 120,          -- v10.0: máximo aceito na configuração
    },
    NearestWhenSame = true,  -- raridade igual + valor igual -> vai no item mais perto (false = ordem antiga)
    TeleportCooldown = 12.5, -- v7.2: aumentado (ajustável na aba LOOT com - / +)
    LowRarityMaxWeightKg = 5,
    MinValuePerKg = 0,
    MaxWeightNames = {"MaxWeight", "WeightCapacity", "MaxCarryWeight", "BackpackCapacity"},
    CurrentWeightNames = {"CurrentWeight", "CarryWeight", "BackpackWeight", "TotalWeight"},
    RarityAliases = {
        secreto = "secret", secret = "secret",
        mitico = "mythic", mythic = "mythic", mythical = "mythic",
        lendario = "legendary", legendary = "legendary",
        epico = "epic", epic = "epic",
        raro = "rare", rare = "rare",
        incomum = "uncommon", uncommon = "uncommon",
        comum = "common", common = "common",
    },
    RarityColors = {
        secret = Color3.fromRGB(0, 0, 0), mythic = Color3.fromRGB(255, 40, 40),
        legendary = Color3.fromRGB(255, 215, 0), epic = Color3.fromRGB(60, 130, 255),
        rare = Color3.fromRGB(170, 60, 255), uncommon = Color3.fromRGB(60, 220, 60),
        common = Color3.fromRGB(170, 170, 170),
    },
    RarityLabels = {
        secret = "SECRETO", mythic = "MÍTICO", legendary = "LENDÁRIO", epic = "ÉPICO",
        rare = "RARO", uncommon = "INCOMUM", common = "COMUM",
    },
    RarityPriority = {secret = 1, legendary = 2, mythic = 3, rare = 4, epic = 5, uncommon = 7, common = 8},
    Exit = {
        Enabled = true,
        FullFlagNames = {"BackpackFull", "BagFull", "InventoryFull", "IsFull"},
        CountNames = {"ItemCount", "BackpackCount", "Carrying"},
        CapacityNames = {"MaxItems", "BackpackSize", "MaxCapacity", "MaxCarry"},
        OpenNames = {"ExitOpen", "ExitsOpen", "CanExit"},
        TimeNames = {"TimeLeft", "TimeRemaining", "RoundTime"},
        TimeThreshold = 15,
        PostExitCooldown = 30,
        PollInterval = 0.5,
    },
}

local function buildPriorityMap(list)
    local map = {}
    for i, name in ipairs(list) do
        local l = string.lower(name)
        map[l] = map[l] or i
    end
    return map
end

local PRI = {}
PRI.RARITY = buildPriorityMap(FARM_CONFIG.RarityNames)
PRI.WEIGHT = buildPriorityMap(FARM_CONFIG.WeightNames)
PRI.MAX_WEIGHT = buildPriorityMap(FARM_CONFIG.MaxWeightNames)
PRI.CUR_WEIGHT = buildPriorityMap(FARM_CONFIG.CurrentWeightNames)
PRI.FULL_FLAG = buildPriorityMap(FARM_CONFIG.Exit.FullFlagNames)
PRI.COUNT = buildPriorityMap(FARM_CONFIG.Exit.CountNames)
PRI.CAPACITY = buildPriorityMap(FARM_CONFIG.Exit.CapacityNames)
PRI.OPEN = buildPriorityMap(FARM_CONFIG.Exit.OpenNames)
PRI.TIME = buildPriorityMap(FARM_CONFIG.Exit.TimeNames)
PRI.MONEY = buildPriorityMap(FARM_CONFIG.MoneyNames)

local SND = {}
SND.CLICK = "rbxassetid://6895079853"
SND.SUCCESS = "rbxassetid://10765253708"
SND.ERROR = "rbxassetid://10765253654"
SND.TOGGLE = "rbxassetid://12221967"

-- Estado
local connections = {}
local hubAlive = true
local autoFarmSession = 0
local EvadeState = {enabled = false, active = false, count = 0, nextAllowed = 0}

local currentSortMode = "none"
local isSettingsOpen = false
local shadowsEnabled = true
local targetLootItem = nil
local isCollecting = false
local isAutoFarmEnabled = false

local isPlayerEspEnabled = false
local isLootEspEnabled = false
local isInstantPromptEnabled = false
local isEntityEspEnabled = false

-- Caches (chaves fracas: objetos destruídos somem sozinhos)
local weak = {__mode = "k"}
local cachedExits = setmetatable({}, weak)
local cachedClosets = setmetatable({}, weak)
local cachedPrompts = setmetatable({}, weak)
local cachedDoors = setmetatable({}, weak)
local itemMetaCache = setmetatable({}, weak)
local stateCache = {}
local hudCache, hudCacheTime = nil, -10

local espCache = { players = {}, entities = {}, loot = {} }

-- Declarações antecipadas (corrige bug: playSound era global nil)
local playSound
local updateLootESP, updateLootList, updatePlayerESP, updateEntityESP
local saveSettings
-- v23.1: teclas de atalho configuraveis (hub = abrir/minimizar, exit = TP EXIT). K = teclado, M = mouse
local HubKeys = {binds = {hub = {kind = "K", name = "RightShift"}}, capturing = nil}
function HubKeys.encode(b) return b and (b.kind .. ":" .. b.name) or "" end
function HubKeys.decode(str)
    if type(str) ~= "string" then return nil end
    local kind, name = str:match("^(%a):(%w+)$")
    if kind == "K" then
        local ok, kc = pcall(function() return Enum.KeyCode[name] end)
        if ok and kc then return {kind = "K", name = name} end
    elseif kind == "M" and (name == "MouseButton2" or name == "MouseButton3") then
        return {kind = "M", name = name}
    end
    return nil
end
function HubKeys.matches(b, input)
    if not b then return false end
    if b.kind == "K" then
        return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == b.name
    end
    return input.UserInputType.Name == b.name
end
function HubKeys.label(b)
    if not b then return "Nenhuma" end
    if b.kind == "M" then return b.name == "MouseButton2" and "Mouse direito" or "Mouse meio" end
    return b.name
end
local NEXUS_VERSION = "25.0"

local function trackConn(conn)
    table.insert(connections, conn)
    return conn
end

-- ================= UTILITÁRIOS =================
local function getChar()
    local char = LocalPlayer.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hrp and hum and hum.Health > 0 then
            return char, hrp, hum
        end
    end
    return nil
end

local function getObjPos(obj)
    if not obj or not obj.Parent then return nil end
    if obj:IsA("Model") then
        return obj.PrimaryPart and obj.PrimaryPart.Position or obj:GetPivot().Position
    elseif obj:IsA("BasePart") then
        return obj.Position
    elseif obj:IsA("Attachment") then
        return obj.WorldPosition
    else
        local part = obj:FindFirstChildWhichIsA("BasePart", true)
        if part then return part.Position end
    end
    return nil
end

local function makeLookAtCFrame(pos, lookTarget)
    if not lookTarget then return CFrame.new(pos) end
    local flatTarget = Vector3.new(lookTarget.X, pos.Y, lookTarget.Z)
    if (flatTarget - pos).Magnitude < 0.01 then return CFrame.new(pos) end
    return CFrame.lookAt(pos, flatTarget)
end


-- v7.3: teleporta ao lado do alvo (não por cima) e olha pra ele; câmera também mira no alvo
local AimTools = {prevCamType = nil}

function AimTools.cframe(targetPos, fromPos)
    local dir = Vector3.new(fromPos.X - targetPos.X, 0, fromPos.Z - targetPos.Z)
    if dir.Magnitude < 0.5 then dir = Vector3.new(0, 0, 1) else dir = dir.Unit end
    local pos = targetPos + dir * 3.5 + Vector3.new(0, 3, 0)
    return makeLookAtCFrame(pos, targetPos)
end

-- v7.5: câmera grudada no alvo, perto e olhando de cima (travada a cada frame, por cima da câmera do jogo)
AimTools.camBack = 3   -- studs de distância horizontal do alvo (do lado do personagem)
AimTools.camUp = 4     -- studs de altura acima do alvo
AimTools.active = false
AimTools.getPos = nil

function AimTools.lock(getPos)
    local cam = Workspace.CurrentCamera
    if not cam then return end
    AimTools.getPos = getPos
    if AimTools.active then return end
    if AimTools.prevCamType == nil and cam.CameraType ~= Enum.CameraType.Scriptable then
        AimTools.prevCamType = cam.CameraType
    end
    AimTools.active = true
    game:GetService("RunService"):BindToRenderStep("NexusCamLock", Enum.RenderPriority.Camera.Value + 1, function()
        local c = Workspace.CurrentCamera
        local tp = AimTools.getPos and AimTools.getPos()
        local _, hrp = getChar()
        if not (c and tp and hrp) then return end
        if c.CameraType ~= Enum.CameraType.Scriptable then c.CameraType = Enum.CameraType.Scriptable end
        local dir = Vector3.new(hrp.Position.X - tp.X, 0, hrp.Position.Z - tp.Z)
        dir = dir.Magnitude > 0.1 and dir.Unit or Vector3.new(0, 0, 1)
        c.CFrame = CFrame.lookAt(tp + dir * AimTools.camBack + Vector3.new(0, AimTools.camUp, 0), tp)
    end)
end

function AimTools.restore()
    if AimTools.active then
        pcall(function() game:GetService("RunService"):UnbindFromRenderStep("NexusCamLock") end)
    end
    AimTools.active = false
    AimTools.getPos = nil
    local cam = Workspace.CurrentCamera
    if cam and AimTools.prevCamType ~= nil then
        cam.CameraType = AimTools.prevCamType
    end
    AimTools.prevCamType = nil
end

local function unstuckCharacter()
    local _, _, hum = getChar()
    if hum then
        hum.PlatformStand = false
        hum:ChangeState(Enum.HumanoidStateType.Running)
        hum.WalkSpeed = 16
        hum.JumpPower = 50
    end
end

-- Pasta de loot em cache (evita FindFirstChild recursivo a cada chamada)
local lootFolderCache, lootFolderCheck = nil, -10
local function getLootFolder()
    if lootFolderCache and lootFolderCache.Parent then return lootFolderCache end
    if os.clock() - lootFolderCheck < 1 then return nil end
    lootFolderCheck = os.clock()
    lootFolderCache = Workspace:FindFirstChild(LOOT_FOLDER_NAME) or Workspace:FindFirstChild(LOOT_FOLDER_NAME, true)
    return lootFolderCache
end

-- v12.0: itens do loot, incluindo os que estão dentro de subpastas de MyLoot
local function getLootItems(folder)
    local out = {}
    if not folder then return out end
    local function walk(container, depth)
        for _, ch in ipairs(container:GetChildren()) do
            if ch:IsA("Folder") and depth < 4 then
                walk(ch, depth + 1)
            else
                out[#out + 1] = ch
            end
        end
    end
    walk(folder, 0)
    return out
end

-- ================= TEXTO & EXTRAÇÃO =================
local ACCENT_MAP = {
    ["á"] = "a", ["à"] = "a", ["â"] = "a", ["ã"] = "a", ["Á"] = "a", ["À"] = "a", ["Â"] = "a", ["Ã"] = "a",
    ["é"] = "e", ["ê"] = "e", ["É"] = "e", ["Ê"] = "e",
    ["í"] = "i", ["Í"] = "i",
    ["ó"] = "o", ["ô"] = "o", ["õ"] = "o", ["Ó"] = "o", ["Ô"] = "o", ["Õ"] = "o",
    ["ú"] = "u", ["Ú"] = "u", ["ç"] = "c", ["Ç"] = "c",
}

local function foldText(s)
    s = string.lower(tostring(s))
    return (string.gsub(s, "[%z\1-\127\194-\244][\128-\191]*", ACCENT_MAP))
end

local function normalizeText(s)
    return (string.gsub(foldText(s), "[^%w]", ""))
end

local function toNumber(str)
    if not str then return nil end
    return tonumber((string.gsub(str, ",", ".")))
end

local function getDataByPriority(inst, priorityMap, shallow)
    if not inst then return nil end

    local function pickAttr(target)
        local ok, attrs = pcall(target.GetAttributes, target)
        if not ok or not attrs then return nil end
        local bestIdx, bestVal, bestName
        for name, value in pairs(attrs) do
            local idx = priorityMap[string.lower(name)]
            if idx and value ~= nil and value ~= "" and (not bestIdx or idx < bestIdx) then
                bestIdx, bestVal, bestName = idx, value, name
            end
        end
        if bestIdx then return bestVal, "Attribute " .. target:GetFullName() .. "." .. bestName end
        return nil
    end

    local val, src = pickAttr(inst)
    if val ~= nil then return val, src end

    local ok, objs = pcall(shallow and inst.GetChildren or inst.GetDescendants, inst)
    if not ok or not objs then return nil end

    local bestIdx, bestVal, bestSrc
    for _, obj in ipairs(objs) do
        local idx = priorityMap[string.lower(obj.Name)]
        if idx and obj:IsA("ValueBase") and (not bestIdx or idx < bestIdx) then
            local v = obj.Value
            if v ~= nil and v ~= "" then
                bestIdx, bestVal, bestSrc = idx, v, "Value " .. obj:GetFullName()
            end
        end
    end
    if bestIdx then return bestVal, bestSrc end

    -- Atributos em descendentes só no modo profundo (no raso era custo inútil)
    if not shallow then
        for _, obj in ipairs(objs) do
            val, src = pickAttr(obj)
            if val ~= nil then return val, src end
        end
    end
    return nil
end

local function getItemMeta(item)
    if not item or not item.Parent then return nil end
    local cached = itemMetaCache[item]
    if cached then return cached end

    local meta = { priceStr = "?", price = 0, rarityRaw = nil, raritySrc = nil, rarityKey = nil, weight = nil, weightSrc = nil, perKg = nil }

    local texts = {}
    local function addText(t)
        if type(t) == "string" and t ~= "" then texts[#texts + 1] = t end
    end

    local okA, attrs = pcall(item.GetAttributes, item)
    if okA and attrs then
        local p = attrs.Price or attrs.Value or attrs.Worth
        if p then meta.priceStr = tostring(p) end
        for _, v in pairs(attrs) do addText(v) end
    end

    local okD, desc = pcall(item.GetDescendants, item)
    desc = (okD and desc) or {}
    for i, d in ipairs(desc) do
        if i % 400 == 0 then task.wait() end
        if d:IsA("ValueBase") then
            if (d.Name == "Price" or d.Name == "Value" or d.Name == "Cost") and meta.priceStr == "?" then
                meta.priceStr = tostring(d.Value)
            end
            if d:IsA("StringValue") then addText(d.Value) end
        elseif d:IsA("TextLabel") or d:IsA("TextButton") then
            addText(d.Text)
        elseif d:IsA("ProximityPrompt") then
            addText(d.ObjectText)
            addText(d.ActionText)
        end
    end

    local rVal, rSrc = getDataByPriority(item, PRI.RARITY, false)
    if rVal ~= nil then
        meta.rarityRaw, meta.raritySrc = tostring(rVal), rSrc
    else
        for _, t in ipairs(texts) do
            if FARM_CONFIG.RarityAliases[normalizeText(t)] then
                meta.rarityRaw, meta.raritySrc = t, "texto"
                break
            end
        end
        if not meta.rarityRaw then
            for _, t in ipairs(texts) do
                local f = foldText(t)
                for word in pairs(FARM_CONFIG.RarityAliases) do
                    if string.find(f, "%f[%a]" .. word .. "%f[%A]") then
                        meta.rarityRaw, meta.raritySrc = word, "texto '" .. t .. "'"
                        break
                    end
                end
                if meta.rarityRaw then break end
            end
        end
    end
    if meta.rarityRaw then
        meta.rarityKey = FARM_CONFIG.RarityAliases[normalizeText(meta.rarityRaw)]
    end

    local wVal, wSrc = getDataByPriority(item, PRI.WEIGHT, false)
    if wVal ~= nil then
        meta.weight = type(wVal) == "number" and wVal or toNumber(string.match(tostring(wVal), "%-?%d+[%.,]?%d*"))
        meta.weightSrc = wSrc
    else
        for _, t in ipairs(texts) do
            local w = toNumber(string.match(foldText(t), "(%d+[%.,]?%d*)%s*kg"))
            if w then
                meta.weight, meta.weightSrc = w, "texto '" .. t .. "'"
                break
            end
        end
    end

    local numPrice = tonumber(string.match(meta.priceStr, "%d+%.?%d*"))
    if not numPrice or numPrice <= 0 then
        for _, t in ipairs(texts) do
            local v = string.match(t, "%$%s*([%d%.,]+)")
            if v then
                numPrice = tonumber((string.gsub(v, ",", "")))
                if numPrice then
                    meta.priceStr = tostring(numPrice)
                    break
                end
            end
        end
    end
    meta.price = numPrice or 0

    if meta.weight and meta.weight > 0 and meta.price > 0 then
        meta.perKg = meta.price / meta.weight
    end

    itemMetaCache[item] = meta
    return meta
end

local function buildFarmList(items, attempted, remainingWeight)
    local list, belowMin, tooHeavy = {}, 0, 0
    local unrankedRank = #FARM_CONFIG.RarityNames + 10
    local _, myHrp = getChar()
    local myPos = myHrp and myHrp.Position

    for _, item in ipairs(items) do
        if item and item.Parent and not (attempted and attempted[item]) then
            local meta = getItemMeta(item)
            local rarityKey = meta and meta.rarityKey
            local rank = (rarityKey and FARM_CONFIG.RarityPriority[rarityKey]) or unrankedRank
            local weight = meta and meta.weight
            local isLight = (weight ~= nil and weight < 5)
            -- Ordem explícita: Secreto, Lendário, Mítico, Raro, leves (<5kg),
            -- Épico (compatibilidade), Incomum e Comum.
            local bucket = rank <= 4 and rank or (isLight and 5 or (rank == 5 and 6 or rank))
            local perKg = meta and meta.perKg
            local price = (meta and meta.price) or 0

            if FARM_CONFIG.MinValuePerKg > 0 and perKg and math.floor(perKg + 0.5) < FARM_CONFIG.MinValuePerKg then
                belowMin += 1
            elseif remainingWeight and weight and weight > remainingWeight then
                tooHeavy += 1
            else
                local ipos = getObjPos(item)
                list[#list + 1] = {
                    item = item,
                    tier = bucket,
                    rank = rank,
                    isLightUpTo3Kg = isLight,
                    weight = weight or math.huge,
                    perKg = perKg or 0,
                    price = price,
                    name = item.Name,
                    dist = (ipos and myPos) and (ipos - myPos).Magnitude or math.huge,
                }
            end
        end
    end

    local nearestMode = FARM_CONFIG.NearestWhenSame
    table.sort(list, function(a, b)
        if a.tier ~= b.tier then return a.tier < b.tier end
        if a.rank ~= b.rank then return a.rank < b.rank end
        if a.price ~= b.price then return a.price > b.price end
        if a.perKg ~= b.perKg then return a.perKg > b.perKg end
        if nearestMode and a.dist ~= b.dist then return a.dist < b.dist end
        if a.weight ~= b.weight then return a.weight < b.weight end
        return a.name < b.name
    end)

    return list, belowMin, tooHeavy
end

-- ================= CLASSIFICAÇÃO POR EVENTOS (substitui varreduras do Workspace) =================
local VENT_KEYWORDS = {"vent", "ventil", "screw", "bolt", "parafuso", "grate", "hatch", "duct"}
local CLOSET_KEYWORDS = {"closet", "wardrobe", "locker", "armario", "guardaroupa", "hidingspot", "hideout"}

local function matchesAny(text, list)
    if not text or text == "" then return false end
    local folded = foldText(text)
    for _, kw in ipairs(list) do
        if string.find(folded, kw, 1, true) then return true end
    end
    return false
end

local function setPromptInstant(prompt)
    if not prompt:GetAttribute("OrigHold") then
        prompt:SetAttribute("OrigHold", prompt.HoldDuration)
    end
    prompt.HoldDuration = 0
end

local function isDoorNamed(obj)
    return (obj:IsA("Model") or obj:IsA("BasePart")) and (obj.Name == "Door" or CollectionService:HasTag(obj, "Door"))
end

local function isDoorLikeName(name)
    local f = foldText(name)
    f = string.gsub(f, "portal", "")
    f = string.gsub(f, "portable", "")
    return string.find(f, "door", 1, true) ~= nil
        or string.find(f, "porta", 1, true) ~= nil
        or string.find(f, "gate", 1, true) ~= nil
end

local function registerDoorFromInteractable(d)
    local a = d.Parent
    for _ = 1, 4 do
        if not a or a == Workspace then return end
        if (a:IsA("Model") or a:IsA("BasePart")) and isDoorLikeName(a.Name)
            and not matchesAny(a.Name, CLOSET_KEYWORDS) and not matchesAny(a.Name, VENT_KEYWORDS) then
            cachedDoors[a] = true
            return
        end
        a = a.Parent
    end
end

local function classify(d)
    if d:IsA("ProximityPrompt") then
        cachedPrompts[d] = true
        if isInstantPromptEnabled then setPromptInstant(d) end
        registerDoorFromInteractable(d)
    elseif d:IsA("ClickDetector") then
        registerDoorFromInteractable(d)
    elseif d.Name == "ExitPoint" then
        local a = d.Parent
        while a and a ~= Workspace do
            if isDoorNamed(a) then cachedExits[a] = true break end
            a = a.Parent
        end
    elseif d:IsA("Model") or d:IsA("BasePart") then
        if matchesAny(d.Name, CLOSET_KEYWORDS) then cachedClosets[d] = true end
    end
end

local function unclassify(d)
    cachedPrompts[d] = nil
    cachedDoors[d] = nil
    cachedExits[d] = nil
    cachedClosets[d] = nil
end

local function initialScan()
    local desc = Workspace:GetDescendants()
    for i, d in ipairs(desc) do
        if not hubAlive then return end
        if i % PERF.ScanChunk == 0 then task.wait() end
        if d.Parent then pcall(classify, d) end
    end
end

-- ================= SAÍDA & HUD (com cache) =================
local function findNearestExit()
    local _, hrp = getChar()
    if not hrp then return nil end
    local closestExit, minDist = nil, math.huge
    for obj in pairs(cachedExits) do
        if obj.Parent then
            local pos = getObjPos(obj:FindFirstChild("ExitPoint", true) or obj)
            if pos then
                local dist = (pos - hrp.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    closestExit = obj
                end
            end
        else
            cachedExits[obj] = nil
        end
    end
    return closestExit
end

local function findStateValue(priorityMap)
    local c = stateCache[priorityMap]
    local now = os.clock()
    if c and now - c.t < PERF.StateCacheTTL then return c.v end

    local value
    local roots = {LocalPlayer, LocalPlayer.Character, ReplicatedStorage, Workspace}
    for _, root in ipairs(roots) do
        if root then
            local v = getDataByPriority(root, priorityMap, true)
            if v ~= nil then value = v break end
        end
    end
    stateCache[priorityMap] = {v = value, t = now}
    return value
end

local function isTruthy(v)
    return v == true or v == 1 or (type(v) == "string" and string.lower(v) == "true")
end

local function parseSeconds(v)
    if type(v) == "number" then return v end
    local s = tostring(v)
    local m, sec = string.match(s, "(%d+):(%d+)")
    if m then return tonumber(m) * 60 + tonumber(sec) end
    return tonumber(string.match(s, "%d+%.?%d*"))
end

local gui -- declarado aqui para scanHud ignorar a própria GUI
local function scanHud()
    if hudCache and os.clock() - hudCacheTime < PERF.StateCacheTTL then return hudCache end
    local info = {}
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Visible and obj.Text ~= "" and not (gui and obj:IsDescendantOf(gui)) then
            local text = string.lower(obj.Text)
            if not info.weightMax then
                local cur, max = string.match(text, "^%s*([%d%.,]+)%s*/%s*([%d%.,]+)%s*kg%s*$")
                if cur then
                    info.weightCur = toNumber(cur)
                    info.weightMax = toNumber(max)
                end
            end
            if not info.lockSecs and string.find(text, "trancad", 1, true) then
                info.lockSecs = parseSeconds(obj.Text)
            end
            if not info.money then
                local m = string.match(text, "^%s*%$%s*([%d%.,]+)%s*$")
                if m then info.money = toNumber(m) end
            end
            if info.weightMax and info.lockSecs and info.money then break end
        end
    end
    hudCache, hudCacheTime = info, os.clock()
    return info
end

local function getExitLockSeconds()
    if hudCache and os.clock() - hudCacheTime > 1 then hudCacheTime = -10 end -- v22.1: leitura fresca no máx. 1x/s
    return scanHud().lockSecs
end

local function getBackpackWeightState()
    local cap = tonumber(findStateValue(PRI.MAX_WEIGHT))
    local cur = tonumber(findStateValue(PRI.CUR_WEIGHT))
    if not cap or not cur then
        local hud = scanHud()
        cap = cap or hud.weightMax
        cur = cur or hud.weightCur
    end
    return cap, cur
end

local exitLockSeen = false
local exitPromptWasOff = setmetatable({}, weak)
local function resetExitWatch()
    exitLockSeen = false
    for k in pairs(exitPromptWasOff) do exitPromptWasOff[k] = nil end
end

local function isExitDoorUnlocked(exitObj)
    local lock = getExitLockSeconds()
    if lock and lock > 0 then
        exitLockSeen = true
        return false
    end
    local openFlag = findStateValue(PRI.OPEN)
    if openFlag ~= nil and isTruthy(openFlag) then
        return true
    end
    if exitObj and exitObj.Parent then
        local pr = exitObj:FindFirstChildWhichIsA("ProximityPrompt", true)
        if pr then
            if pr.Enabled == false then
                exitPromptWasOff[exitObj] = true
                return false
            end
            return true
        end
    end
    if exitLockSeen then
        return true
    end
    for obj in pairs(cachedExits) do
        if obj.Parent then
            local pr = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
            if pr then
                if pr.Enabled == false then
                    exitPromptWasOff[obj] = true
                elseif pr.Enabled then
                    return true
                end
            end
        end
    end
    return lock == nil
end

local function exitDoorOpened()
    local lock = getExitLockSeconds()
    if lock and lock > 0 then
        exitLockSeen = true
        return false
    end
    if exitLockSeen then return true end
    for obj in pairs(cachedExits) do
        local pr = obj.Parent and obj:FindFirstChildWhichIsA("ProximityPrompt", true)
        if pr then
            if pr.Enabled == false then
                exitPromptWasOff[obj] = true
            elseif exitPromptWasOff[obj] then
                return true
            end
        end
    end
    return false
end

local function shouldAutoExit()
    local E = FARM_CONFIG.Exit
    if not E.Enabled then return false end

    if exitDoorOpened() then return true, "exit door opened" end

    local full = findStateValue(PRI.FULL_FLAG)
    if full ~= nil and isTruthy(full) then return true, "backpack full" end

    local wCap, wCur = getBackpackWeightState()
    if wCap and wCur and wCap > 0 and wCur >= wCap - 0.05 then return true, "backpack full" end

    local cap = tonumber(findStateValue(PRI.CAPACITY))
    local count = tonumber(findStateValue(PRI.COUNT))
    if cap and count and cap > 0 and count >= cap then return true, "backpack full" end

    local moneyLimit = FARM_CONFIG.Escape.MoneyLimit
    if moneyLimit and moneyLimit > 0 then
        local money = tonumber(findStateValue(PRI.MONEY)) or scanHud().money
        if money and money >= moneyLimit then return true, "money limit" end
    end

    local open = findStateValue(PRI.OPEN)
    if open ~= nil and isTruthy(open) then return true, "exit time" end

    local t = findStateValue(PRI.TIME)
    local secs = t ~= nil and parseSeconds(t) or nil
    if secs and secs <= E.TimeThreshold then return true, "exit time" end

    local lock = getExitLockSeconds()
    if lock and lock <= E.TimeThreshold then return true, "exit time" end

    return false
end

-- ================= ESP INCREMENTAL =================
local function destroyEntry(data)
    if data.hl then pcall(data.hl.Destroy, data.hl) end
    if data.bb then pcall(data.bb.Destroy, data.bb) end
end

local function clearEspGroup(group)
    for obj, data in pairs(group) do
        destroyEntry(data)
        group[obj] = nil
    end
end

local function pruneGroup(group, valid)
    for obj, data in pairs(group) do
        if not valid[obj] or not obj.Parent then
            destroyEntry(data)
            group[obj] = nil
        end
    end
end

local function ensureHighlight(group, target, fillColor, outlineColor, alwaysOnTop)
    local entry = group[target]
    if not entry then
        local hl = Instance.new("Highlight")
        hl.FillColor = fillColor
        hl.OutlineColor = outlineColor or Color3.fromRGB(255, 255, 255)
        if alwaysOnTop then hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end
        hl.Parent = target
        entry = {hl = hl, color = fillColor}
        group[target] = entry
    elseif entry.color ~= fillColor then
        entry.hl.FillColor = fillColor
        entry.color = fillColor
    end
    return entry
end

local function isEntityPlayer(p)
    return p:GetAttribute("IsEntity") == true or (p.Character and p.Character:GetAttribute("IsEntity") == true)
end

function updatePlayerESP()
    if not isPlayerEspEnabled then clearEspGroup(espCache.players) return end
    local valid = {}
    for _, p in ipairs(Players:GetPlayers()) do
        local ch = p.Character
        if p ~= LocalPlayer and ch and ch.Parent and not isEntityPlayer(p) then
            valid[ch] = true
            ensureHighlight(espCache.players, ch, Color3.fromRGB(0, 255, 255))
        end
    end
    pruneGroup(espCache.players, valid)
end

local function isEntityName(name)
    if string.sub(name, 1, 4) == "The " or name == "EntityEyes" then return true end
    local l = string.lower(name)
    for _, k in ipairs({"krampus", "entity", "monster", "xmas"}) do
        if string.find(l, k, 1, true) then return true end
    end
    return false
end

-- v13.0: modelo é uma entidade? (nome conhecido ou atributo IsEntity, fora jogadores)
function PRI.isEntityModel(obj)
    if not obj:IsA("Model") or Players:GetPlayerFromCharacter(obj) then return false end
    return isEntityName(obj.Name) or obj:GetAttribute("IsEntity") == true
end

-- v14.0: ponto vermelho para monstro distante
PRI.ENTITY_DOT_DISTANCE = 100 -- studs; até 100 mostra o corpo em vermelho, acima disso só o ponto

function PRI.entityRoot(obj)
    if obj:IsA("BasePart") then return obj end
    return obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
end

function PRI.ensureEntity(obj)
    local entry = ensureHighlight(espCache.entities, obj, Color3.fromRGB(255, 0, 0), nil, true)
    local root = PRI.entityRoot(obj)
    if root and (not entry.bb or not entry.bb.Parent or entry.bb.Parent ~= root) then
        if entry.bb then pcall(entry.bb.Destroy, entry.bb) end
        local bb = Instance.new("BillboardGui")
        bb.Name = "NexusEntityDot"
        bb.Size = UDim2.fromOffset(10, 10)
        bb.AlwaysOnTop = true
        bb.MaxDistance = math.huge
        bb.Enabled = false
        bb.Adornee = root
        bb.Parent = root
        local dot = Instance.new("Frame")
        dot.Size = UDim2.fromScale(1, 1)
        dot.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        dot.BorderSizePixel = 0
        dot.Parent = bb
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
        local st = Instance.new("UIStroke", dot)
        st.Color = Color3.new(1, 1, 1)
        st.Thickness = 1
        entry.bb = bb
        entry.root = root
    end
    return entry
end

function PRI.updateEntityDots()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local camPos = cam.CFrame.Position
    for obj, data in pairs(espCache.entities) do
        local root = data.root
        if obj.Parent and data.bb and root and root.Parent then
            local far = (root.Position - camPos).Magnitude > PRI.ENTITY_DOT_DISTANCE
            data.bb.Enabled = far
            if data.hl then data.hl.Enabled = not far end
        end
    end
end

-- v14.0: só conta como monstro um modelo com "corpo" (Humanoid/AnimationController/Motor6D) ou atributo IsEntity;
-- portas, spawns e peças soltas com nome de entidade ficam de fora
function PRI.isNotSpawnOrDoor(name)
    local l = string.lower(name)
    for _, k in ipairs({"spawn", "door", "porta", "portal", "gate", "exit", "saida", "saída", "nest", "ninho", "vent"}) do
        if string.find(l, k, 1, true) then return false end
    end
    return true
end

function PRI.inDoorCache(obj)
    local a = obj
    while a and a ~= Workspace do
        if cachedDoors[a] or cachedExits[a] or cachedClosets[a] then return true end
        a = a.Parent
    end
    return false
end

function PRI.hasBody(obj)
    return obj:FindFirstChildWhichIsA("Humanoid", true) ~= nil
        or obj:FindFirstChildWhichIsA("AnimationController", true) ~= nil
        or obj:FindFirstChildWhichIsA("Motor6D", true) ~= nil
end

function PRI.hasLoosePart(obj)
    for _, d in ipairs(obj:GetDescendants()) do
        if d:IsA("BasePart") and not d.Anchored then return true end
    end
    return false
end

-- v15.0: portas / spawns / objetos interativos NUNCA entram (nem com atributo IsEntity)
function PRI.isRealEntityRaw(obj)
    if not obj:IsA("Model") or Players:GetPlayerFromCharacter(obj) then return false end
    if not PRI.isNotSpawnOrDoor(obj.Name) then return false end
    if PRI.inDoorCache(obj) then return false end
    if obj:FindFirstChildWhichIsA("ProximityPrompt", true) or obj:FindFirstChild("ExitPoint", true) then return false end
    local flagged = obj:GetAttribute("IsEntity") == true
    if not flagged and not isEntityName(obj.Name) then return false end
    if PRI.hasBody(obj) then return true end
    return flagged and PRI.hasLoosePart(obj)
end

PRI.entCache = setmetatable({}, weak)
function PRI.isRealEntity(obj)
    local now = os.clock()
    local c = PRI.entCache[obj]
    if c and now - c.t < 4 then return c.v end
    local v = PRI.isRealEntityRaw(obj)
    PRI.entCache[obj] = {t = now, v = v}
    return v
end

function updateEntityESP()
    if not isEntityEspEnabled then clearEspGroup(espCache.entities) return end
    local valid = {}
    for _, obj in ipairs(Workspace:GetChildren()) do
        if PRI.isRealEntity(obj) then
            valid[obj] = true
            PRI.ensureEntity(obj)
        elseif obj:IsA("Folder") or (obj:IsA("Model") and not Players:GetPlayerFromCharacter(obj)) then
            -- v13.0: bichos novos podem nascer dentro de pastas (ex.: evento)
            for _, sub in ipairs(obj:GetChildren()) do
                if PRI.isRealEntity(sub) then
                    valid[sub] = true
                    PRI.ensureEntity(sub)
                end
            end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        local ch = p.Character
        if p ~= LocalPlayer and ch and ch.Parent and isEntityPlayer(p) then
            valid[ch] = true
            PRI.ensureEntity(ch)
        end
    end
    pruneGroup(espCache.entities, valid)
    PRI.updateEntityDots()
end

local function getPriceColor(price)
    return Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(255, 255, 0), math.clamp(price / 2000, 0, 1))
end

function updateLootESP()
    if not isLootEspEnabled and not targetLootItem then clearEspGroup(espCache.loot) return end
    local folder = getLootFolder()
    if not folder then clearEspGroup(espCache.loot) return end

    local valid = {}
    local count = 0
    for _, item in ipairs(getLootItems(folder)) do
        local isTarget = (item == targetLootItem)
        if (isLootEspEnabled or isTarget) and (isTarget or count < PERF.MaxLootHighlights) then
            count += 1
            valid[item] = true
            local color = isTarget and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 215, 0)
            local entry = ensureHighlight(espCache.loot, item, color)

            if not entry.bb then
                local meta = getItemMeta(item)
                if meta and meta.price > 0 then
                    local part = item:IsA("Model") and item.PrimaryPart or item:FindFirstChildWhichIsA("BasePart")
                    if part then
                        local bb = Instance.new("BillboardGui")
                        bb.Size = UDim2.fromOffset(50, 18)
                        bb.StudsOffset = Vector3.new(0, 2, 0)
                        bb.AlwaysOnTop = true
                        bb.MaxDistance = 250
                        bb.Parent = part

                        local c = FARM_CONFIG.RarityColors[meta.rarityKey or ""] or getPriceColor(meta.price)
                        local strokeC = ((c.R + c.G + c.B) / 3 < 0.2) and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
                        local hasW = meta.weight and meta.weight > 0
                        -- v17.0: valor e peso colados (sem espaço): valor alinhado embaixo, peso alinhado em cima
                        local function mkLabel(text, yOffset, yAlign)
                            local l = Instance.new("TextLabel", bb)
                            l.Size = UDim2.new(1, 0, 0, hasW and 9 or 18)
                            l.Position = UDim2.new(0, 0, 0, yOffset)
                            l.BackgroundTransparency = 1
                            l.Text = text
                            l.Font = Enum.Font.GothamBlack
                            l.TextSize = 8
                            l.TextYAlignment = yAlign
                            l.TextColor3 = c
                            l.TextStrokeTransparency = 0
                            l.TextStrokeColor3 = strokeC
                            return l
                        end
                        mkLabel("$" .. meta.price, 0, hasW and Enum.TextYAlignment.Bottom or Enum.TextYAlignment.Center)
                        -- v14.0: peso embaixo do valor, na mesma cor da raridade
                        if hasW then mkLabel(("%.1fkg"):format(meta.weight), 9, Enum.TextYAlignment.Top) end
                        entry.bb = bb
                    end
                end
            end
        end
    end
    pruneGroup(espCache.loot, valid)
end

local function toggleInstantPrompt(state)
    isInstantPromptEnabled = state
    for obj in pairs(cachedPrompts) do
        if obj.Parent then
            if state then
                setPromptInstant(obj)
            else
                local orig = obj:GetAttribute("OrigHold")
                if orig then obj.HoldDuration = orig end
            end
        else
            cachedPrompts[obj] = nil
        end
    end
end

-- ================= INTERFACE =================
local NX = {}
NX.PurpleDark = Color3.fromRGB(95, 0, 15)
NX.PurpleMain = Color3.fromRGB(200, 20, 45)
NX.PurpleLight = Color3.fromRGB(255, 80, 90)
NX.BlackBg = Color3.fromRGB(12, 12, 12)
NX.DarkGrey = Color3.fromRGB(30, 27, 27)
NX.White = Color3.fromRGB(255, 255, 255)
NX.Red = Color3.fromRGB(255, 60, 60)
NX.Green = Color3.fromRGB(50, 255, 50)

local GREEN_SEQ = ColorSequence.new{ColorSequenceKeypoint.new(0, NX.Green), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 150, 0))}
local PURPLE_SEQ = ColorSequence.new{ColorSequenceKeypoint.new(0, NX.PurpleMain), ColorSequenceKeypoint.new(1, NX.PurpleDark)}

local parentGui = (gethui and gethui()) or playerGui
for _, v in ipairs(parentGui:GetChildren()) do
    if v.Name == "NexusSteal" then v:Destroy() end
end

gui = Instance.new("ScreenGui", parentGui)
gui.Name = "NexusSteal"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999

local soundPlayer = Instance.new("Sound", gui)
soundPlayer.Volume = 0.5
playSound = function(id)
    soundPlayer.SoundId = id
    pcall(soundPlayer.Play, soundPlayer)
end

local useBtnCache, useBtnTime = nil, -10
local function findUseButton()
    if useBtnCache and useBtnCache.Parent and os.clock() - useBtnTime < 3 then return useBtnCache end
    useBtnCache, useBtnTime = nil, os.clock()
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if (obj:IsA("TextButton") or obj:IsA("ImageButton")) and obj.Visible and not obj:IsDescendantOf(gui) then
            local lowName = string.lower(obj.Name)
            local lowText = obj:IsA("TextButton") and string.lower(obj.Text) or ""
            if string.find(lowName, "use", 1, true) or string.find(lowName, "hide", 1, true) or string.find(lowText, "использовать", 1, true) then
                useBtnCache = obj
                break
            end
        end
    end
    return useBtnCache
end

local GuiTools = {}

function GuiTools.isVisible(obj)
    local a = obj
    while a and a ~= playerGui do
        if a:IsA("GuiObject") and not a.Visible then return false end
        if a:IsA("ScreenGui") and not a.Enabled then return false end
        a = a.Parent
    end
    return a == playerGui
end

function GuiTools.vimClick(obj)
    local ok, vim = pcall(game.GetService, game, "VirtualInputManager")
    if not ok or not vim then return false end
    local pos = obj.AbsolutePosition + obj.AbsoluteSize / 2
    local sg = obj:FindFirstAncestorOfClass("ScreenGui")
    if sg and not sg.IgnoreGuiInset then
        pos += game:GetService("GuiService"):GetGuiInset()
    end
    pcall(vim.SendMouseButtonEvent, vim, pos.X, pos.Y, 0, true, game, 1)
    task.wait(0.05)
    pcall(vim.SendMouseButtonEvent, vim, pos.X, pos.Y, 0, false, game, 1)
    return true
end

function GuiTools.activate(btn)
    if not btn or not btn.Parent or not btn:IsA("GuiButton") then return false end
    if firesignal then
        if pcall(firesignal, btn.MouseButton1Click) then return true end
        if pcall(firesignal, btn.Activated) then return true end
    end
    if getconnections then
        for _, sigName in ipairs({"MouseButton1Click", "Activated"}) do
            local ok, conns = pcall(getconnections, btn[sigName])
            if ok and conns and #conns > 0 then
                for _, c in ipairs(conns) do pcall(function() c:Fire() end) end
                return true
            end
        end
    end
    return GuiTools.vimClick(btn)
end

function GuiTools.findButtonFor(label)
    local a = label
    for _ = 1, 6 do
        if not a or a == playerGui then break end
        if a:IsA("GuiButton") then return a end
        local parent = a.Parent
        if parent and parent ~= playerGui then
            for _, c in ipairs(parent:GetChildren()) do
                if c:IsA("GuiButton") and c ~= a then return c end
            end
        end
        a = parent
    end
    return nil
end

function GuiTools.clickFor(label)
    local btn = GuiTools.findButtonFor(label)
    if btn then return GuiTools.activate(btn) end
    return GuiTools.vimClick(label)
end

-- ================= ANDAR COM PATHFINDING (v9.0) =================
local PathfindingService = game:GetService("PathfindingService")

local WALK = {
    Enabled = true,
    StopDistance = 5,         -- chega a até 5 studs do alvo
    Timeout = 30,             -- desiste depois de 30s
    StepTimeout = 2,          -- se ficar preso 2s num waypoint, pula e recalcula
    FallbackTeleport = false, -- true = se não achar caminho, usa o teleporte antigo
    ReturnBack = false,       -- true = volta andando para onde estava
    Mode = "glide",           -- "glide" = TWEEN contínuo pela rota (padrão) | "walk" = anda pelo Humanoid
    GlideSpeed = 35,          -- studs/s no modo glide (velocidade de coleta) - v10.1: padrão 35 (ajustável na aba LOOT)
    WallCheck = 2.5,          -- distância de checagem de parede à frente
    WalkSpeed = 16,           -- velocidade ao andar (16 = normal do Roblox)
    Cooldown = 5,             -- pausa de 5s depois de pegar cada item (anti-kick); 0 = sem pausa
    Face = true,              -- personagem fica virado pro item
    FaceCamera = true,        -- câmera trava olhando pro item
    FaceBody = false,         -- true = trava o corpo virado pro item; false = corpo anda normal
    FirstPerson = true,       -- câmera trava em PRIMEIRA PESSOA encarando o item
    OpenDoors = true,         -- abre portas que estiverem no caminho
    DoorRange = 9,            -- distância (studs) pra considerar a porta "perto"
    FaceAlways = true,        -- v9.3: câmera continua no item durante o Auto Farm (não solta entre itens)
    RoutePauseDuration = 2.5, -- pausas obrigatórias de 2,5s em ~1/3 e ~2/3 do trajeto
    WallGuard = true,         -- v9.7: confere parede a cada frame durante o tween (nunca atravessa)
    MaxDetourRatio = 3.5,     -- v9.7: item sem visão cuja rota é > 3.5x a distância reta (+30 studs) é pulado
    SmoothMaxSeg = 14,        -- v9.7: atalho máximo (studs) ao suavizar a rota; nunca corta direto até o item
    SmoothClearance = 2.6,    -- v9.7: folga lateral das paredes ao encurtar a rota
    NoProgressReplans = 4,    -- v9.7: replanejamentos sem chegar mais perto = desiste do item
}

local function getCooldown()
    if WALK.Enabled then return WALK.Cooldown end
    return FARM_CONFIG.TeleportCooldown
end

local function fmtSpeed(n)
    if n >= 1e9 then return "INF" end
    if n >= 1e6 then return ("%.1fM"):format(n / 1e6) end
    if n >= 1e3 then return ("%.1fk"):format(n / 1e3) end
    return tostring(math.floor(n))
end

local function speedLabelText()
    if WALK.Mode == "glide" then return "Vel. tween: " .. fmtSpeed(WALK.GlideSpeed) end
    return "Vel. andar: " .. fmtSpeed(WALK.WalkSpeed)
end

local WalkTools = {}

local function flatDistance(a, b)
    return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude
end

local RunService = game:GetService("RunService")

-- ================= ENCARAR O ITEM =================
local FaceTools = {conn = false, ao = nil, att = nil, prevAuto = nil, prevCam = nil, getPos = nil, lastDir = Vector3.new(0, 0, 1)}

function FaceTools.stop()
    if FaceTools.conn then
        pcall(function() RunService:UnbindFromRenderStep("NexusFace") end)
        FaceTools.conn = false
    end
    if FaceTools.ao then pcall(FaceTools.ao.Destroy, FaceTools.ao) FaceTools.ao = nil end
    if FaceTools.att then pcall(FaceTools.att.Destroy, FaceTools.att) FaceTools.att = nil end
    local _, _, hum = getChar()
    if hum and FaceTools.prevAuto ~= nil then hum.AutoRotate = FaceTools.prevAuto end
    FaceTools.prevAuto = nil
    local cam = Workspace.CurrentCamera
    if cam and FaceTools.prevCam ~= nil then cam.CameraType = FaceTools.prevCam end
    FaceTools.prevCam = nil
    FaceTools.getPos = nil
    if FaceTools.hidden then
        for _, e in ipairs(FaceTools.hidden) do pcall(function() e[1].LocalTransparencyModifier = e[2] end) end
        FaceTools.hidden = nil
    end
end

function FaceTools.start(getPos)
    if FaceTools.conn then
        FaceTools.getPos = getPos
        return
    end
    FaceTools.stop()
    local _, hrp, hum = getChar()
    if not hrp then return end
    FaceTools.getPos = getPos
    if WALK.FaceBody then
        FaceTools.prevAuto = hum.AutoRotate
        hum.AutoRotate = false

        local att = Instance.new("Attachment")
        att.Parent = hrp
        local ao = Instance.new("AlignOrientation")
        ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
        ao.Attachment0 = att
        ao.RigidityEnabled = true
        ao.CFrame = hrp.CFrame
        ao.Parent = hrp
        FaceTools.att, FaceTools.ao = att, ao
    end

    local cam = Workspace.CurrentCamera
    if WALK.FaceCamera and cam and cam.CameraType ~= Enum.CameraType.Scriptable then
        FaceTools.prevCam = cam.CameraType
    end

    if WALK.FirstPerson and WALK.FaceCamera and hrp.Parent then
        FaceTools.hidden = {}
        for _, p in ipairs(hrp.Parent:GetDescendants()) do
            if p:IsA("BasePart") then
                FaceTools.hidden[#FaceTools.hidden + 1] = {p, p.LocalTransparencyModifier}
                p.LocalTransparencyModifier = 1
            end
        end
    end

    FaceTools.conn = true
    RunService:BindToRenderStep("NexusFace", Enum.RenderPriority.Camera.Value + 1, function()
        local _, h = getChar()
        local tp = FaceTools.getPos and FaceTools.getPos()
        if not (h and tp) then return end
        local away = Vector3.new(h.Position.X - tp.X, 0, h.Position.Z - tp.Z)
        if away.Magnitude > 0.5 then
            FaceTools.lastDir = away.Unit
            if FaceTools.ao then FaceTools.ao.CFrame = CFrame.lookAt(Vector3.zero, -away.Unit) end
        end
        local c = Workspace.CurrentCamera
        if WALK.FaceCamera and c then
            if c.CameraType ~= Enum.CameraType.Scriptable then c.CameraType = Enum.CameraType.Scriptable end
            if WALK.FirstPerson then
                local ch = h.Parent
                local head = ch and ch:FindFirstChild("Head")
                local eye = (head and head.Position or (h.Position + Vector3.new(0, 1.5, 0)))
                local look = tp - eye
                local fwd = look.Magnitude > 0.1 and look.Unit or FaceTools.lastDir
                c.CFrame = CFrame.lookAt(eye + fwd * 0.6, tp)
            else
                c.CFrame = CFrame.lookAt(h.Position + FaceTools.lastDir * 9 + Vector3.new(0, 4, 0), tp)
            end
        end
    end)
end

-- ================= PORTAS =================
WalkTools.currentTarget = nil
WalkTools.doorFires = {}
WalkTools.doorLast = {}
WalkTools.doorMods = {}
WalkTools.lastDoorTick = 0
local doorPrepared = setmetatable({}, weak)

local function isDoorClosed(door)
    if not door or not door.Parent then return false end
    if door:IsA("BasePart") then return door.CanCollide end
    for _, p in ipairs(door:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide and p.Transparency < 0.95 then return true end
    end
    return false
end

function WalkTools.prepareDoors()
    if not WALK.OpenDoors then return end
    for door in pairs(cachedDoors) do
        if door.Parent and not doorPrepared[door] and not door:FindFirstChild("ExitPoint", true) then
            doorPrepared[door] = true
            local parts = {}
            if door:IsA("BasePart") then parts[1] = door end
            for _, p in ipairs(door:GetDescendants()) do
                if p:IsA("BasePart") then parts[#parts + 1] = p end
            end
            for _, p in ipairs(parts) do
                local m = Instance.new("PathfindingModifier")
                pcall(function() m.PassThrough = true end)
                m.Parent = p
                WalkTools.doorMods[#WalkTools.doorMods + 1] = m
            end
        end
    end
end

function WalkTools.openDoorsNear(pos, ignoreObj, force)
    if not WALK.OpenDoors then return false end
    local fired = false
    for door in pairs(cachedDoors) do
        if not door.Parent then
            cachedDoors[door] = nil
        elseif not (ignoreObj and (door == ignoreObj or door:IsDescendantOf(ignoreObj) or ignoreObj:IsDescendantOf(door))) then
            local dp = getObjPos(door)
            if dp and (dp - pos).Magnitude <= WALK.DoorRange and math.abs(dp.Y - pos.Y) < 8
                and not door:FindFirstChild("ExitPoint", true) then
                local n = WalkTools.doorFires[door] or 0
                local limit = force and 3 or 1
                if n < limit and os.clock() - (WalkTools.doorLast[door] or 0) > 1.2
                    and (force or isDoorClosed(door)) then
                    local prompt = door:FindFirstChildWhichIsA("ProximityPrompt", true)
                    local click = (not prompt) and door:FindFirstChildWhichIsA("ClickDetector", true) or nil
                    local did = false
                    if prompt and fireproximityprompt then
                        pcall(function() prompt.HoldDuration = 0 end)
                        did = pcall(fireproximityprompt, prompt)
                    elseif click and fireclickdetector then
                        did = pcall(fireclickdetector, click)
                    end
                    if did then
                        WalkTools.doorFires[door] = n + 1
                        WalkTools.doorLast[door] = os.clock()
                        fired = true
                    end
                end
            end
        end
    end
    return fired
end

WalkTools.ghosted = {}
function WalkTools.ghostDoorsNear(pos, range, onlyFired)
    if not WALK.OpenDoors then return end
    for door in pairs(cachedDoors) do
        if door.Parent and (not onlyFired or WalkTools.doorFires[door]) and not door:FindFirstChild("ExitPoint", true) then
            local dp = getObjPos(door)
            if dp and (dp - pos).Magnitude <= range and math.abs(dp.Y - pos.Y) < 10 then
                local list = door:IsA("BasePart") and {door} or door:GetDescendants()
                for _, p in ipairs(list) do
                    if p:IsA("BasePart") and p.CanCollide and WalkTools.ghosted[p] == nil then
                        WalkTools.ghosted[p] = true
                        p.CanCollide = false
                    end
                end
            end
        end
    end
end

function WalkTools.restoreDoors()
    for p in pairs(WalkTools.ghosted) do
        if p.Parent then pcall(function() p.CanCollide = true end) end
        WalkTools.ghosted[p] = nil
    end
end

function WalkTools.tickDoors(pos)
    if os.clock() - WalkTools.lastDoorTick < 0.15 then return end
    WalkTools.lastDoorTick = os.clock()
    WalkTools.openDoorsNear(pos, WalkTools.currentTarget, false)
    WalkTools.ghostDoorsNear(pos, WALK.DoorRange + 4, true)
end

function WalkTools.glideMove(hrp, hum, goal, speed, dt, rp)
    local pos = hrp.Position
    local offset = hum.HipHeight + hrp.Size.Y / 2
    local target = Vector3.new(goal.X, goal.Y + offset, goal.Z)
    local delta = target - pos
    local dist = delta.Magnitude
    if dist < 1.5 then return "ok" end

    local flatVec = Vector3.new(delta.X, 0, delta.Z)
    local flat = flatVec.Magnitude
    local step = math.min(dist, speed * dt)
    local isFlat = math.abs(delta.Y) < 2.5

    if isFlat and flat > 0.3 then
        local fdir = flatVec.Unit
        local len = math.min(flat, step + WALK.WallCheck)
        local hit = Workspace:Raycast(pos, fdir * len, rp)
        if hit and hit.Instance.CanCollide and math.abs(hit.Normal.Y) < 0.6
            and not (hit.Instance.Parent and hit.Instance.Parent:FindFirstChildOfClass("Humanoid")) then
            return "blocked"
        end
    end

    local npos = pos + delta.Unit * step
    if isFlat then
        local ground = Workspace:Raycast(Vector3.new(npos.X, pos.Y + 2, npos.Z), Vector3.new(0, -12, 0), rp)
        if ground then
            local gy = ground.Position.Y + offset
            if math.abs(gy - npos.Y) < 3 then npos = Vector3.new(npos.X, gy, npos.Z) end
        end
    end

    if flat > 0.05 then
        hrp.CFrame = CFrame.lookAt(npos, Vector3.new(goal.X, npos.Y, goal.Z))
    else
        hrp.CFrame = CFrame.new(npos) * hrp.CFrame.Rotation
    end
    hrp.AssemblyLinearVelocity = Vector3.zero
    return "moving"
end

function WalkTools.fireDoor(door)
    local prompt = door:FindFirstChildWhichIsA("ProximityPrompt", true)
    local click = (not prompt) and door:FindFirstChildWhichIsA("ClickDetector", true) or nil
    if prompt and fireproximityprompt then
        pcall(function() prompt.HoldDuration = 0 end)
        return (pcall(fireproximityprompt, prompt))
    elseif click and fireclickdetector then
        return (pcall(fireclickdetector, click))
    end
    return false
end

function WalkTools.smoothPath(wps, ignore)
    if #wps < 3 then return wps end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = {LocalPlayer.Character, ignore}
    rp.RespectCanCollide = true

    local function clear(a, b)
        if math.abs(a.Y - b.Y) > 1.2 then return false end
        local v = b - a
        local dist = v.Magnitude
        if dist > (WALK.SmoothMaxSeg or 14) then return false end
        if dist < 0.5 then return true end
        local side = Vector3.new(-v.Z, 0, v.X)
        side = side.Magnitude > 0 and side.Unit * (WALK.SmoothClearance or 2.6) or Vector3.zero
        for _, h in ipairs({0.8, 2.5, 4.2}) do
            for _, so in ipairs({Vector3.zero, side, -side}) do
                local hit = Workspace:Raycast(a + Vector3.new(0, h, 0) + so, v, rp)
                if hit and hit.Instance.CanCollide then return false end
            end
        end
        local n = math.max(2, math.floor(dist / 3))
        for k = 1, n - 1 do
            local p = a:Lerp(b, k / n)
            local g = Workspace:Raycast(p + Vector3.new(0, 3, 0), Vector3.new(0, -8, 0), rp)
            if not g or math.abs(g.Position.Y - a.Y) > 1.2 then return false end
        end
        return true
    end

    local out = {wps[1]}
    local i = 1
    while i < #wps do
        local j = i + 1
        -- v9.7: os 2 últimos waypoints (aproximação do item) ficam crus, sem atalho
        while j < #wps - 2 and wps[j].Action ~= Enum.PathWaypointAction.Jump
            and wps[j + 1].Action ~= Enum.PathWaypointAction.Jump
            and clear(wps[i].Position, wps[j + 1].Position) do
            j += 1
        end
        out[#out + 1] = wps[j]
        i = j
    end
    return out
end

-- Pausa obrigatória de 2,5s sem alterar rota, cancelar tween ou reiniciar o alvo
local function runRoutePause(duration, abortCheck, onTick)
    local pauseStart = os.clock()
    while os.clock() - pauseStart < duration do
        local _, hrp = getChar()
        if not hrp then return false end
        if not hubAlive or EvadeState.active or (abortCheck and abortCheck()) then
            return false
        end
        hrp.AssemblyLinearVelocity = Vector3.zero
        if onTick then onTick(duration - (os.clock() - pauseStart)) end
        RunService.Heartbeat:Wait()
    end
    return true
end

function WalkTools.tweenRoute(waypoints, abortCheck, blockedAt, targetPos)
    local _, hrp0, hum0 = getChar()
    if not hrp0 then return "abort" end
    local offset = hum0.HipHeight + hrp0.Size.Y / 2
    local pts = {hrp0.Position}
    for i = 2, #waypoints do
        pts[#pts + 1] = waypoints[i].Position + Vector3.new(0, offset, 0)
    end
    if #pts < 2 then return "ok" end
    local cum = {0}
    for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end
    local total = cum[#pts]
    if total < 0.5 then return "ok" end

    if EvadeState.enabled and EvadeState.routeBlocked and EvadeState.routeBlocked(pts) then
        return "danger"
    end

    local gates = {}
    if WALK.OpenDoors then
        local cur = WalkTools.currentTarget
        for door in pairs(cachedDoors) do
            if door.Parent and not door:FindFirstChild("ExitPoint", true)
                and not (cur and (door == cur or door:IsDescendantOf(cur) or cur:IsDescendantOf(door))) then
                local dp = getObjPos(door)
                if dp then
                    local bestD, bestS = math.huge, 0
                    for i = 1, #pts - 1 do
                        local a, b = pts[i], pts[i + 1]
                        local ab = b - a
                        local l2 = ab:Dot(ab)
                        local t = l2 > 0 and math.clamp((dp - a):Dot(ab) / l2, 0, 1) or 0
                        local q = a + ab * t
                        local dd = Vector3.new(dp.X - q.X, 0, dp.Z - q.Z).Magnitude
                        if dd < bestD and math.abs(dp.Y - q.Y) < 8 then
                            bestD, bestS = dd, cum[i] + (b - a).Magnitude * t
                        end
                    end
                    if bestD < 6 then gates[#gates + 1] = {door = door, s = bestS} end
                end
            end
        end
        table.sort(gates, function(x, y) return x.s < y.s end)
    end
    local gi = 1

    local speed = math.max(WALK.GlideSpeed, 1)
    local alpha = Instance.new("NumberValue")
    local tween = TweenService:Create(alpha, TweenInfo.new(total / speed, Enum.EasingStyle.Linear), {Value = total})
    tween:Play()

    local seg, result = 1, nil
    local zoneChk = 0
    -- v9.7: guarda de parede (ignora você, o item, portas e monstros/players)
    local guardRP = RaycastParams.new()
    guardRP.FilterType = Enum.RaycastFilterType.Exclude
    guardRP.RespectCanCollide = true
    do
        local ig = {}
        if LocalPlayer.Character then ig[#ig + 1] = LocalPlayer.Character end
        if WalkTools.currentTarget then ig[#ig + 1] = WalkTools.currentTarget end
        for door in pairs(cachedDoors) do
            if door.Parent then ig[#ig + 1] = door end
        end
        guardRP.FilterDescendantsInstances = ig
    end
    local pauseMarks = {total / 3, total * 2 / 3}
    local pauseDone = WalkTools.pauseDone or {false, false}
    local pauseDur = WALK.RoutePauseDuration or 2.5
    local t0 = os.clock()
    local limit = total / speed * 2 + 12

    while not result do
        RunService.Heartbeat:Wait()
        local _, hrp = getChar()
        if not hrp then result = "abort" break end
        if not hubAlive or EvadeState.active or (abortCheck and abortCheck()) then result = "abort" break end
        if os.clock() - t0 > limit then result = "timeout" break end

        local d = alpha.Value
        -- v9.6: monstro entrou na rota à frente? cancela e o farm escolhe outro item
        if EvadeState.enabled and EvadeState.routeBlocked and os.clock() - zoneChk > 0.3 then
            zoneChk = os.clock()
            local ahead = {hrp.Position}
            for i = 1, #pts do
                if cum[i] >= d and cum[i] <= d + 70 then ahead[#ahead + 1] = pts[i] end
            end
            if #ahead > 1 and EvadeState.routeBlocked(ahead) then result = "danger" break end
        end
        local paused = false
        for pauseIndex = 1, 2 do
            if not pauseDone[pauseIndex] and d >= pauseMarks[pauseIndex] then
                pauseDone[pauseIndex] = true
                tween:Pause()
                local pauseWallStart = os.clock()
                if WalkTools.statusLbl then
                    WalkTools.statusLbl.Text = ("Status: Pausa %d/2 (%.1fs)..."):format(pauseIndex, pauseDur)
                end
                local okPause = runRoutePause(pauseDur, abortCheck, function(rem)
                    if WalkTools.statusLbl then
                        WalkTools.statusLbl.Text = ("Status: Pausa %d/2 (%.1fs)..."):format(pauseIndex, math.max(0, rem))
                    end
                end)
                t0 += os.clock() - pauseWallStart
                if not okPause then
                    result = "abort"
                    break
                end
                tween:Play()
                paused = true
                break
            end
        end
        if result then break end
        if paused then continue end

        while seg < #pts - 1 and cum[seg + 1] <= d do seg += 1 end
        if blockedAt and blockedAt(seg + 1) then result = "blocked" break end

        local gate = gates[gi]
        if gate and d >= gate.s - 5 then
            gi += 1
            if gate.door.Parent and isDoorClosed(gate.door) then
                tween:Pause()
                local tp0 = os.clock()
                if WalkTools.statusLbl then WalkTools.statusLbl.Text = "Status: Abrindo porta..." end
                WalkTools.fireDoor(gate.door)
                WalkTools.doorFires[gate.door] = (WalkTools.doorFires[gate.door] or 0) + 1
                local retried = false
                while os.clock() - tp0 < 1.5 and isDoorClosed(gate.door) and hubAlive do
                    task.wait(0.05)
                    if not retried and os.clock() - tp0 > 0.7 then
                        retried = true
                        WalkTools.fireDoor(gate.door)
                    end
                end
                tween:Play()
                t0 += os.clock() - tp0
            end
        end

        local a, b = pts[seg], pts[seg + 1]
        local segLen = cum[seg + 1] - cum[seg]
        local t = segLen > 0 and math.clamp((d - cum[seg]) / segLen, 0, 1) or 1
        local p = a:Lerp(b, t)
        if WALK.WallGuard and math.abs(b.Y - a.Y) < 1.5 then
            local from = hrp.Position
            local mv = Vector3.new(p.X - from.X, 0, p.Z - from.Z)
            if mv.Magnitude > 0.05 then
                local gh = Workspace:Raycast(from, mv.Unit * (mv.Magnitude + 1.2), guardRP)
                if gh and math.abs(gh.Normal.Y) < 0.5
                    and not (gh.Instance.Parent and gh.Instance.Parent:FindFirstChildOfClass("Humanoid")) then
                    if WalkTools.statusLbl then WalkTools.statusLbl.Text = "Status: Parede na rota - replanejando..." end
                    result = "wall"
                    break
                end
            end
        end
        if (b.X - p.X) ^ 2 + (b.Z - p.Z) ^ 2 > 0.01 then
            hrp.CFrame = CFrame.lookAt(p, Vector3.new(b.X, p.Y, b.Z))
        else
            hrp.CFrame = CFrame.new(p) * hrp.CFrame.Rotation
        end
        hrp.AssemblyLinearVelocity = Vector3.zero
        WalkTools.tickDoors(p)

        if targetPos and WalkTools.reached(p, targetPos, WalkTools.currentTarget) then
            result = "ok"
        elseif d >= total - 0.01 then
            result = "ok"
        end
    end
    pcall(function() tween:Cancel() end)
    alpha:Destroy()
    return result
end

function WalkTools.glideStep(goal, abortCheck, isBlocked, speed)
    speed = speed or WALK.GlideSpeed
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local t0 = os.clock()
    local _, hrp0 = getChar()
    local startDist = hrp0 and (hrp0.Position - goal).Magnitude or 0
    local limit = math.max(WALK.StepTimeout * 3, startDist / math.max(speed, 1) * 2 + 2)

    while true do
        local dt = RunService.Heartbeat:Wait()
        if dt > 0.1 then dt = 0.1 end
        local char, hrp, hum = getChar()
        if not hrp then return "abort" end
        if not hubAlive or EvadeState.active or (abortCheck and abortCheck()) then return "abort" end
        if isBlocked and isBlocked() then return "blocked" end
        if os.clock() - t0 > limit then return "timeout" end

        rp.FilterDescendantsInstances = {char, WalkTools.currentTarget}
        WalkTools.tickDoors(hrp.Position)
        local r = WalkTools.glideMove(hrp, hum, goal, speed, dt, rp)
        if r ~= "moving" then return r end
    end
end

local function groundPoint(pos, ignore)
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = {LocalPlayer.Character, ignore}
    local hit = Workspace:Raycast(pos + Vector3.new(0, 4, 0), Vector3.new(0, -30, 0), rp)
    return hit and hit.Position or pos
end

WalkTools.unreachable = setmetatable({}, weak)
function WalkTools.markUnreachable(item, secs)
    if item then WalkTools.unreachable[item] = os.clock() + (secs or 45) end
end

-- true se não há parede entre as duas posições (portas fechadas não contam: a rota abre elas)
-- v9.7: parte INVISÍVEL com colisão (parede invisível) bloqueia; só ignora o que não tem colisão
function WalkTools.hasSight(fromPos, toPos, ignoreObj)
    local from = fromPos + Vector3.new(0, 1.5, 0)
    local dir = (toPos + Vector3.new(0, 1, 0)) - from
    if dir.Magnitude <= 2 then return true end
    local ignore = {}
    if LocalPlayer.Character then ignore[#ignore + 1] = LocalPlayer.Character end
    if ignoreObj then ignore[#ignore + 1] = ignoreObj end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.RespectCanCollide = true
    for _ = 1, 8 do
        rp.FilterDescendantsInstances = ignore
        local hit = Workspace:Raycast(from, dir, rp)
        if not hit then return true end
        local inst = hit.Instance
        local passable = (inst.Parent and inst.Parent:FindFirstChildOfClass("Humanoid") ~= nil)
        if not passable then
            for door in pairs(cachedDoors) do
                if inst == door or inst:IsDescendantOf(door) then passable = true break end
            end
        end
        if not passable then return false end
        ignore[#ignore + 1] = inst
    end
    return true
end

function WalkTools.reached(pos, targetPos, targetObj)
    if flatDistance(pos, targetPos) > WALK.StopDistance or math.abs(pos.Y - targetPos.Y) >= 8 then
        return false
    end
    return WalkTools.hasSight(pos, targetPos, targetObj)
end

function WalkTools.plan(path, startPos, targetPos, ignore)
    local function try(p, goal)
        local ok = pcall(p.ComputeAsync, p, startPos, goal)
        if ok and p.Status == Enum.PathStatus.Success then
            return p:GetWaypoints()
        end
        return nil
    end

    local direct = groundPoint(targetPos, ignore)
    local wps = try(path, direct)
    if wps then return direct, wps, path end
    local budget = os.clock() + 4

    local cands = {}
    for _, r in ipairs({3, 5, 7.5}) do
        for k = 0, 7 do
            local a = k * math.pi / 4
            cands[#cands + 1] = groundPoint(targetPos + Vector3.new(math.cos(a) * r, 0, math.sin(a) * r), ignore)
        end
    end
    do
        local seen = {}
        for _, g in ipairs(cands) do
            if WalkTools.hasSight(g, targetPos, ignore) then seen[#seen + 1] = g end
        end
        cands = seen
    end
    table.sort(cands, function(a, b) return (a - startPos).Magnitude < (b - startPos).Magnitude end)

    for _, g in ipairs(cands) do
        if not hubAlive or os.clock() > budget then return nil end
        wps = try(path, g)
        if wps then return g, wps, path end
    end

    for _, radius in ipairs({1.5, 0.8}) do
        local thin = PathfindingService:CreatePath({
            AgentRadius = radius, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 4,
        })
        wps = try(thin, direct)
        if wps then return direct, wps, thin end
        for i = 1, math.min(8, #cands) do
            if not hubAlive or os.clock() > budget then return nil end
            wps = try(thin, cands[i])
            if wps then return cands[i], wps, thin end
        end
    end
    return nil
end

local function say(msg)
    if WalkTools.statusLbl then WalkTools.statusLbl.Text = "Status: " .. msg end
end

function WalkTools._walkTo(targetPos, abortCheck, targetObj)
    local deadline = os.clock() + WALK.Timeout
    local failures, stuck = 0, 0
    local goal, waypoints = nil, nil
    local rawNext = false          -- v9.7: depois de bater numa parede, segue os waypoints crus (sem atalho)
    local bestDist, noImprove = math.huge, 0
    local detours = 0              -- v22.0: desvios já tentados pra este item
    local path = PathfindingService:CreatePath({
        AgentRadius = 2.5,
        AgentHeight = 5,
        AgentCanJump = true,
        WaypointSpacing = 4,
    })

    while os.clock() < deadline do
        local _, hrp, hum = getChar()
        if not hrp then return false end
        if not hubAlive or EvadeState.active or (abortCheck and abortCheck()) then return false end
        if WALK.Mode ~= "glide" then
            local want = math.min(WALK.WalkSpeed, WalkTools.speedCap or math.huge)
            if hum.WalkSpeed ~= want then hum.WalkSpeed = want end
        end

        if WalkTools.reached(hrp.Position, targetPos, targetObj) then
            return true
        end
        if goal and flatDistance(hrp.Position, goal) < 3 and math.abs(hrp.Position.Y - goal.Y) < 8 then return true end

        if not waypoints then
            if not goal then
                say("Calculating path...")
                goal, waypoints, path = WalkTools.plan(path, hrp.Position, targetPos, targetObj)
                if not goal then say("No path to item - skipped") return false end
                -- v9.7: item sem visão e rota gigante = está atrás de parede, pula
                do
                    local total = 0
                    for k = 2, #waypoints do total += (waypoints[k].Position - waypoints[k - 1].Position).Magnitude end
                    local straight = (hrp.Position - targetPos).Magnitude
                    if WALK.MaxDetourRatio and straight > 12
                        and total > straight * WALK.MaxDetourRatio + 30
                        and not WalkTools.hasSight(hrp.Position, targetPos, targetObj) then
                        say("Item behind wall (route too long) - skipped")
                        return false
                    end
                end
            else
                -- v9.7: replanejou várias vezes sem chegar mais perto do item = desiste
                local dnow = (hrp.Position - targetPos).Magnitude
                if dnow < bestDist - 2 then bestDist, noImprove = dnow, 0 else noImprove += 1 end
                if noImprove >= (WALK.NoProgressReplans or 4) then
                    say("No progress to item - skipped")
                    return false
                end
                local ok = pcall(path.ComputeAsync, path, hrp.Position, goal)
                if ok and path.Status == Enum.PathStatus.Success then
                    waypoints = path:GetWaypoints()
                else
                    failures += 1
                    if failures >= 3 then return false end
                    task.wait(0.3)
                end
            end
        end

        if waypoints and WALK.Mode == "glide" and not waypoints.smoothed then
            if not rawNext then waypoints = WalkTools.smoothPath(waypoints, targetObj) end
            waypoints.smoothed = true
        end

        if waypoints then
            local blockedIdx = nil
            local conn = path.Blocked:Connect(function(idx) blockedIdx = idx end)

            if WALK.Mode == "glide" then
                local res = WalkTools.tweenRoute(waypoints, abortCheck, function(idx)
                    return blockedIdx ~= nil and blockedIdx >= idx and blockedIdx <= idx + 2
                end, targetPos)
                conn:Disconnect()
                if res == "ok" then
                    return true
                elseif res == "abort" then
                    return false
                elseif res == "danger" then
                    -- v22.0: AUTO EVADE com DESVIO: tenta contornar a zona do monstro mantendo a distância;
                    -- só desiste do item se não houver rota alternativa
                    local detour = nil
                    detours += 1
                    if detours <= 3 and EvadeState.planDetour then
                        say(("Monster near the route - looking for a detour (%d/3)..."):format(detours))
                        local _, dh = getChar()
                        if dh then
                            local okD, dRes = pcall(EvadeState.planDetour, dh.Position, targetPos, targetObj)
                            if okD then detour = dRes end
                        end
                    end
                    if detour then
                        say("Detour found - going around the monster")
                        waypoints = detour
                        goal = goal or targetPos
                    else
                        say("Monster near the route - no detour, skipping this item")
                        EvadeState.count += 1
                        if targetObj then WalkTools.markUnreachable(targetObj, 40) end
                        task.wait(0.3)
                        return false
                    end
                else
                    local _, ph = getChar()
                    if ph and WalkTools.openDoorsNear(ph.Position, targetObj, true) then
                        task.wait(0.4)
                        stuck = math.max(0, stuck - 1)
                    end
                    if res == "wall" then rawNext = true end
                    stuck += (res == "timeout") and 1 or 0.5
                    waypoints = nil
                    if stuck >= 4 then return false end
                end
            else
                local totalWalkDist = 0
                local walkPts = {hrp.Position}
                for idx = 2, #waypoints do walkPts[#walkPts + 1] = waypoints[idx].Position end
                for idx = 2, #walkPts do totalWalkDist += (walkPts[idx] - walkPts[idx - 1]).Magnitude end
                local walkPauseMarks = {totalWalkDist / 3, totalWalkDist * 2 / 3}
                local walkPauseDone = {false, false}
                local walkDistSoFar = 0
                local walkPauseDur = WALK.RoutePauseDuration or 2.5

                for i, wp in ipairs(waypoints) do
                    local function isBlockedNow()
                        return blockedIdx ~= nil and blockedIdx >= i and blockedIdx <= i + 2
                    end
                    if i > 1 then
                        local prevPt = walkPts[i - 1]
                        local curPt = walkPts[i]
                        walkDistSoFar += (curPt - prevPt).Magnitude

                        for pIdx = 1, 2 do
                            if not walkPauseDone[pIdx] and walkDistSoFar >= walkPauseMarks[pIdx] then
                                walkPauseDone[pIdx] = true
                                local _, stopH, stopHum = getChar()
                                if stopH and stopHum then stopHum:MoveTo(stopH.Position) end
                                local okP = runRoutePause(walkPauseDur, abortCheck, function(rem)
                                    say(("Pausa %d/2 (%.1fs)..."):format(pIdx, math.max(0, rem)))
                                end)
                                if not okP then conn:Disconnect() return false end
                                local _, rH, rHum = getChar()
                                if rH and rHum then
                                    local want = math.min(WALK.WalkSpeed, WalkTools.speedCap or math.huge)
                                    rHum.WalkSpeed = want
                                    rHum:MoveTo(wp.Position)
                                end
                            end
                        end

                        if wp.Action == Enum.PathWaypointAction.Jump then hum.Jump = true end
                        hum:MoveTo(wp.Position)
                        local t0 = os.clock()
                        local res = "timeout"
                        local lastPos, lastCheck, noProg = hrp.Position, os.clock(), 0
                        while os.clock() - t0 < WALK.StepTimeout do
                            local _, h = getChar()
                            if not h then res = "abort" break end
                            if not hubAlive or EvadeState.active or (abortCheck and abortCheck()) then res = "abort" break end
                            if isBlockedNow() then res = "blocked" break end
                            WalkTools.tickDoors(h.Position)
                            if flatDistance(h.Position, wp.Position) < 3 and math.abs(h.Position.Y - wp.Position.Y) < 7 then
                                res = "ok"
                                break
                            end
                            if os.clock() - lastCheck >= 0.5 then
                                if (h.Position - lastPos).Magnitude < 1 then noProg += 1 else noProg = 0 end
                                lastPos, lastCheck = h.Position, os.clock()
                                if noProg >= 1 then
                                    WalkTools.ghostDoorsNear(h.Position, WALK.DoorRange + 6)
                                    WalkTools.openDoorsNear(h.Position, targetObj, true)
                                    hum.Jump = true
                                end
                                if noProg >= 2 then
                                    local cur = math.min(WALK.WalkSpeed, WalkTools.speedCap or math.huge)
                                    if cur > 20 then
                                        WalkTools.speedCap = math.max(16, cur * 0.6)
                                        say(("Servidor segurando a velocidade - limitando pra %d"):format(WalkTools.speedCap))
                                    end
                                    res = "timeout"
                                    break
                                end
                            end
                            task.wait(0.03)
                        end
                        if res == "ok" then
                            local _, h = getChar()
                            if h then say(("Walking %d/%d | faltam %d studs"):format(i, #waypoints, (h.Position - targetPos).Magnitude)) end
                        end

                        if res == "abort" then conn:Disconnect() return false end
                        if res ~= "ok" then
                            local _, ph = getChar()
                            if ph and WalkTools.openDoorsNear(ph.Position, targetObj, true) then
                                task.wait(0.4)
                                stuck = math.max(0, stuck - 1)
                            end
                            if res == "timeout" then
                                stuck += 1
                                local _, _, hm = getChar()
                                if hm then hm.Jump = true end
                            elseif res == "blocked" then
                                stuck += 0.5
                            end
                            break
                        end

                        local _, h = getChar()
                        if h and WalkTools.reached(h.Position, targetPos, targetObj) then break end
                    end
                end
                conn:Disconnect()
                waypoints = nil
                if stuck >= 4 then return false end
            end
        end
    end
    return false
end

function WalkTools.walkTo(targetPos, abortCheck, targetObj)
    WalkTools.currentTarget = targetObj
    WalkTools.pauseDone = {false, false}
    WalkTools.doorFires = {}
    WalkTools.doorLast = {}
    WalkTools.prepareDoors()
    local ok, res = pcall(WalkTools._walkTo, targetPos, abortCheck, targetObj)
    WalkTools.currentTarget = nil
    WalkTools.restoreDoors()
    if not ok then
        warn("[NexusHub] walkTo error: " .. tostring(res))
        return false
    end
    return res
end

local function spamInteract(targetObj, statusLbl, actionName, abortCheck, skipPostCooldown, forceTeleport, readyCheck, manualGet, aimAtPrompt)
    if EvadeState.active then
        statusLbl.Text = "Status: Blocked - evading entity"
        return false
    end
    if isCollecting then
        statusLbl.Text = "Status: Busy / Cooldown..."
        return false
    end
    if not targetObj or not targetObj.Parent then
        playSound(SND.ERROR)
        return false
    end

    isCollecting = true
    targetLootItem = targetObj
    WalkTools.currentTarget = targetObj
    local collectionConfirmed = false
    task.spawn(function()
        local _, hrp = getChar()
        if not hrp then
            targetLootItem = nil
            WalkTools.currentTarget = nil
            isCollecting = false
            return
        end

        local originalCFrame = hrp.CFrame
        local basePos = getObjPos(targetObj)
        if not basePos then
            targetLootItem = nil
            WalkTools.currentTarget = nil
            isCollecting = false
            playSound(SND.ERROR)
            return
        end

        local useBtn = findUseButton()
        local prompt = targetObj:FindFirstChildWhichIsA("ProximityPrompt", true)
        if prompt then
            pcall(function() prompt.HoldDuration = 0 end)
        end

        -- v12.0: ponto onde olhar/teleportar (TP EXIT mira no prompt da porta; itens continuam no centro do item)
        local function targetAimPos()
            if aimAtPrompt and prompt and prompt.Parent then
                local pp = prompt.Parent
                if pp:IsA("BasePart") then return pp.Position end
                if pp:IsA("Attachment") then return pp.WorldPosition end
            end
            return getObjPos(targetObj) or basePos
        end

        WalkTools.statusLbl = statusLbl
        if WALK.Face or manualGet then -- v11.1: GET manual sempre encara o item
            local faceParent, lastFace = targetObj.Parent, targetAimPos()
            FaceTools.start(function()
                if targetObj.Parent == faceParent then lastFace = targetAimPos() or lastFace end
                return lastFace
            end)
        end

        local arrived = false
        if forceTeleport then
            statusLbl.Text = "Status: Teleporting to " .. targetObj.Name .. "..."
        else
            statusLbl.Text = "Status: Walking to " .. targetObj.Name .. "..."
        end
        if WALK.Enabled and not forceTeleport then
            arrived = WalkTools.walkTo(getObjPos(targetObj) or basePos, abortCheck, targetObj)
            if not arrived and not EvadeState.active and not (abortCheck and abortCheck()) then
                WalkTools.markUnreachable(targetObj)
            end
        end
        if not arrived and (forceTeleport or not WALK.Enabled or WALK.FallbackTeleport) and not EvadeState.active then
            -- v11.0: Auto Exit nunca teleporta pra porta se ela não estiver aberta (checa de novo na hora)
            if forceTeleport and readyCheck and not readyCheck() then
                WalkTools.exitSkipped = true
            else
                local _, h = getChar()
                if h then
                    h.CFrame = AimTools.cframe(targetAimPos(), h.Position)
                    task.wait(0.2)
                    arrived = true
                end
            end
        end

        if arrived and not forceTeleport then -- v10.0: após teleporte direto na saída, vai direto pra interação
            local _, ch = getChar()
            if ch and not WalkTools.hasSight(ch.Position, getObjPos(targetObj) or basePos, targetObj) then
                arrived = false
                WalkTools.markUnreachable(targetObj)
            end
        end

        if arrived then
            statusLbl.Text = "Status: " .. actionName .. "..."
            local origParent = targetObj.Parent
            for _ = 1, 12 do
                if EvadeState.active then break end
                if abortCheck and abortCheck() then break end
                local _, curHrp = getChar()
                if not curHrp then break end
                if prompt and prompt.Parent and fireproximityprompt then
                    pcall(function() prompt.HoldDuration = 0 end)
                    pcall(fireproximityprompt, prompt)
                elseif useBtn and useBtn.Parent then
                    GuiTools.activate(useBtn)
                end
                task.wait()
                if not targetObj.Parent or targetObj.Parent ~= origParent then
                    collectionConfirmed = true
                    break
                end
            end
            if not targetObj.Parent or targetObj.Parent ~= origParent then collectionConfirmed = true end
        elseif WalkTools.exitSkipped then
            statusLbl.Text = "Status: Exit door still closed - not teleporting"
        else
            statusLbl.Text = "Status: No path to " .. targetObj.Name .. " - skipped"
        end

        if not (WALK.FaceAlways and isAutoFarmEnabled) then FaceTools.stop() end

        if WALK.ReturnBack and WALK.Enabled and not manualGet and not EvadeState.active then -- v11.1: GET manual não volta andando
            statusLbl.Text = "Status: Walking back..."
            WalkTools.walkTo(originalCFrame.Position, abortCheck)
        end

        if not EvadeState.active then unstuckCharacter() end

        if collectionConfirmed then playSound(SND.SUCCESS) end
        targetLootItem = nil
        WalkTools.currentTarget = nil
        if skipPostCooldown then
            isCollecting = false
            statusLbl.Text = collectionConfirmed and "Status: Collected - ready" or "Status: Collection not confirmed"
        else
            local cd = getCooldown()
            if cd > 0 then
                statusLbl.Text = "Status: Cooldown " .. cd .. "s..."
                task.wait(cd)
            end
            isCollecting = false
            statusLbl.Text = collectionConfirmed and "Status: Collected - ready" or "Status: Collection not confirmed"
        end
    end)
    return true
end

-- Botão flutuante (Q)
local toggleBtn = Instance.new("TextButton", gui)
toggleBtn.Size = UDim2.fromOffset(44, 44)
toggleBtn.Position = UDim2.fromOffset(20, 120)
toggleBtn.BackgroundColor3 = NX.BlackBg
toggleBtn.Text = ""
toggleBtn.BorderSizePixel = 0
toggleBtn.AutoButtonColor = false
toggleBtn.Visible = false
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 12)

local outerStroke = Instance.new("UIStroke", toggleBtn)
outerStroke.Color = NX.PurpleMain
outerStroke.Thickness = 2.5

local innerRing = Instance.new("Frame", toggleBtn)
innerRing.Size = UDim2.new(0.75, 0, 0.75, 0)
innerRing.Position = UDim2.new(0.125, 0, 0.125, 0)
innerRing.BackgroundTransparency = 1
innerRing.Active = false
Instance.new("UICorner", innerRing).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", innerRing).Color = NX.PurpleLight

local dotContainer = Instance.new("Frame", toggleBtn)
dotContainer.Size = UDim2.fromOffset(53, 53)
dotContainer.BackgroundTransparency = 1
dotContainer.AnchorPoint = Vector2.new(0.5, 0.5)
dotContainer.Position = UDim2.fromScale(0.5, 0.5)
dotContainer.Active = false

for _, pos in ipairs({
    UDim2.new(0.5, -2, 0, 0), UDim2.new(0.5, -2, 1, -4),
    UDim2.new(0, 0, 0.5, -2), UDim2.new(1, -4, 0.5, -2),
}) do
    local dot = Instance.new("Frame", dotContainer)
    dot.Size = UDim2.fromOffset(4, 4)
    dot.Position = pos
    dot.BackgroundColor3 = NX.PurpleMain
    dot.Active = false
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
end
local dotTween = TweenService:Create(dotContainer, TweenInfo.new(10, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})
dotTween:Play()

local qText = Instance.new("TextLabel", toggleBtn)
qText.Size = UDim2.fromScale(1, 1)
qText.BackgroundTransparency = 1
qText.Text = "Q"
qText.TextColor3 = NX.White
qText.Font = Enum.Font.GothamBlack
qText.TextSize = 34
qText.ZIndex = 2
qText.Active = false
qText.TextStrokeTransparency = 0.5

-- v17.0: LOGO do Nexus no botão flutuante (PNG embutido; precisa de writefile + getcustomasset no executor, senão fica o "Q")
do
    local LOGO_ASSET_ID = "" -- opcional: coloque "rbxassetid://SEU_ID" se subir a logo no Roblox (tem prioridade)
    local LOGO_B64 = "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"

    local B = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local map = {}
    for i = 1, #B do map[string.byte(B, i)] = i - 1 end
    local function b64decode(data)
        local out, n, buf, bits = {}, 0, 0, 0
        for i = 1, #data do
            local v = map[string.byte(data, i)]
            if v then
                buf = buf * 64 + v
                bits += 6
                if bits >= 8 then
                    bits -= 8
                    local div = 2 ^ bits
                    local byte = math.floor(buf / div)
                    buf = buf % div
                    n += 1
                    out[n] = string.char(byte)
                end
            end
        end
        return table.concat(out)
    end

    local function getLogoAsset()
        if LOGO_ASSET_ID ~= "" then return LOGO_ASSET_ID end
        local fn = getcustomasset or getsynasset
        if not (writefile and fn) then return nil end
        local ok, res = pcall(function()
            local name = "NexusHub_logo_v17b.png"
            if not (isfile and isfile(name)) then writefile(name, b64decode(LOGO_B64)) end
            return fn(name)
        end)
        if ok and res and res ~= "" then return res end
        return nil
    end

    local asset = getLogoAsset()
    if asset then
        local img = Instance.new("ImageLabel", toggleBtn)
        img.Name = "NexusLogo"
        img.AnchorPoint = Vector2.new(0.5, 0.5)
        img.Position = UDim2.fromScale(0.5, 0.5)
        img.Size = UDim2.fromScale(1, 1)
        img.BackgroundTransparency = 1
        img.Image = asset
        img.ScaleType = Enum.ScaleType.Fit
        img.ZIndex = 2
        img.Active = false
        Instance.new("UICorner", img).CornerRadius = UDim.new(0, 12)

        innerRing.Visible = false
        dotContainer.Visible = false
        qText.Visible = false
        pcall(function() dotTween:Cancel() end)
        outerStroke.Color = Color3.fromRGB(220, 30, 55)
        outerStroke.Thickness = 2

        -- se a imagem não carregar, volta o "Q"
        task.delay(3, function()
            if img.Parent and not img.IsLoaded then
                img:Destroy()
                innerRing.Visible = true
                dotContainer.Visible = true
                qText.Visible = true
                outerStroke.Color = NX.PurpleMain
                pcall(function() dotTween:Play() end)
            end
        end)
    end
end

-- Janela principal
local main = Instance.new("Frame", gui)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Size = UDim2.fromOffset(320, 400)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.BackgroundColor3 = NX.BlackBg
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Visible = false
main.ClipsDescendants = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", main).Color = NX.PurpleMain

-- v12.0: a janela encolhe para caber na tela (celular em paisagem cortava o fim da lista)
local mainScale = Instance.new("UIScale", main)
do
    local function fitMain()
        local cam = Workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        mainScale.Scale = math.clamp(math.min((vp.Y - 24) / 400, (vp.X - 24) / 320), 0.5, 1)
    end
    fitMain()
    local cam0 = Workspace.CurrentCamera
    if cam0 then trackConn(cam0:GetPropertyChangedSignal("ViewportSize"):Connect(fitMain)) end
end

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundColor3 = NX.White
header.BorderSizePixel = 0
Instance.new("UIGradient", header).Color = PURPLE_SEQ

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -85, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Nexus Hub v25.0"
title.TextColor3 = NX.White
title.Font = Enum.Font.GothamBlack
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 2

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.fromOffset(30, 30)
closeBtn.Position = UDim2.new(1, -38, 0.5, -15)
closeBtn.BackgroundColor3 = NX.Red
closeBtn.Text = "X"
closeBtn.TextColor3 = NX.White
closeBtn.Font = Enum.Font.GothamBold
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 3
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

-- v23.1: botao MINIMIZAR (cinza) ao lado esquerdo do X
do
    local mb = Instance.new("TextButton", header)
    mb.Name = "MinimizeBtn"
    mb.Size = UDim2.fromOffset(30, 30)
    mb.Position = UDim2.new(1, -74, 0.5, -15)
    mb.BackgroundColor3 = Color3.fromRGB(110, 110, 115)
    mb.Text = "-"
    mb.TextColor3 = NX.White
    mb.Font = Enum.Font.GothamBold
    mb.TextSize = 20
    mb.AutoButtonColor = false
    mb.ZIndex = 3
    Instance.new("UICorner", mb).CornerRadius = UDim.new(0, 8)
    mb.MouseButton1Click:Connect(function()
        playSound(SND.CLICK)
        local FULL_H, MIN_H = 400, 40
        local shift = (FULL_H - MIN_H) / 2
        local minimized = not main:GetAttribute("Minimized")
        main:SetAttribute("Minimized", minimized)
        mb.Text = minimized and "+" or "-"
        TweenService:Create(main, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(320, minimized and MIN_H or FULL_H),
            Position = UDim2.new(main.Position.X.Scale, main.Position.X.Offset, main.Position.Y.Scale, main.Position.Y.Offset + (minimized and -shift or shift)),
        }):Play()
    end)
end

local tabFrame = Instance.new("Frame", main)
tabFrame.Size = UDim2.new(1, -20, 0, 30)
tabFrame.Position = UDim2.new(0, 10, 0, 45)
tabFrame.BackgroundTransparency = 1

local function createTab(name, posX, sizeX)
    local btn = Instance.new("TextButton", tabFrame)
    btn.Size = UDim2.new(sizeX, -4, 1, 0)
    btn.Position = UDim2.new(posX, 0, 0, 0)
    btn.BackgroundColor3 = NX.DarkGrey
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(150, 150, 150)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

-- v23.1: btnMainTab/contentMain = aba AUTO FARM; btnVisualsTab/contentVisuals = aba MAIN (antiga VISUALS)
local btnMainTab = createTab("AUTO FARM", 0, 0.25)
local btnVisualsTab = createTab("MAIN", 0.25, 0.25)
local btnLootTab = createTab("LOOT", 0.5, 0.25)
local btnConfigTab = createTab("SETTINGS", 0.75, 0.25)

local function createContentFrame(scrolling)
    local f
    if scrolling then
        f = Instance.new("ScrollingFrame", main)
        f.BorderSizePixel = 0
        f.ScrollBarThickness = 4
        f.ScrollBarImageColor3 = NX.PurpleMain
        f.ScrollingDirection = Enum.ScrollingDirection.Y
        f.CanvasSize = UDim2.new(0, 0, 0, 440)
    else
        f = Instance.new("Frame", main)
    end
    f.Size = UDim2.new(1, 0, 1, -85)
    f.Position = UDim2.new(0, 0, 0, 85)
    f.BackgroundTransparency = 1
    f.Visible = false
    return f
end

local contentMain = createContentFrame()
local contentVisuals = createContentFrame(true)
local contentLoot = createContentFrame()
local contentConfig = createContentFrame()

local function createActionBtn(parent, text, yPos, callback)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(1, -30, 0, 35)
    frame.Position = UDim2.new(0, 15, 0, yPos)
    frame.BackgroundColor3 = NX.White
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local grad = Instance.new("UIGradient", frame)
    grad.Color = PURPLE_SEQ
    grad.Rotation = 45

    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.fromScale(1, 1)
    btn.BackgroundTransparency = 1
    btn.Text = text
    btn.TextColor3 = NX.White
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.AutoButtonColor = false

    local orig = frame.Size
    local small = UDim2.new(orig.X.Scale, orig.X.Offset - 4, orig.Y.Scale, orig.Y.Offset - 4)
    btn.MouseButton1Click:Connect(function()
        playSound(SND.CLICK)
        local t1 = TweenService:Create(frame, TweenInfo.new(0.1), {Size = small})
        t1:Play()
        t1.Completed:Once(function() TweenService:Create(frame, TweenInfo.new(0.1), {Size = orig}):Play() end)
        task.spawn(callback, btn, grad)
    end)
    return btn
end

local statusLbl = Instance.new("TextLabel", main)
statusLbl.Size = UDim2.new(1, -30, 0, 20)
statusLbl.Position = UDim2.new(0, 15, 1, -25)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "Status: Ready"
statusLbl.TextColor3 = Color3.fromRGB(150, 150, 150)
statusLbl.Font = Enum.Font.GothamMedium
statusLbl.TextSize = 11
statusLbl.TextXAlignment = Enum.TextXAlignment.Left

-- ABA MAIN
local function flashText(btn, tempText, secs, finalText)
    btn.Text = tempText
    task.wait(secs)
    btn.Text = finalText
end

createActionBtn(contentVisuals, "INSTANT PROMPT: OFF", 10, function(btn, grad)
    playSound(SND.TOGGLE)
    local state = not isInstantPromptEnabled
    btn.Text = state and "INSTANT PROMPT: ON" or "INSTANT PROMPT: OFF"
    grad.Color = state and GREEN_SEQ or PURPLE_SEQ
    toggleInstantPrompt(state)
end)

createActionBtn(contentMain, "AUTO EVADE: OFF", 55, function(btn, grad)
    playSound(SND.TOGGLE)
    EvadeState.enabled = not EvadeState.enabled
    btn.Text = EvadeState.enabled and "AUTO EVADE: ON" or "AUTO EVADE: OFF"
    grad.Color = EvadeState.enabled and GREEN_SEQ or PURPLE_SEQ
    statusLbl.Text = EvadeState.enabled and "Status: Auto Evade ON" or "Status: Auto Evade OFF"
end)

-- CONFIGURAÇÕES DE FUGA (v9.8)
do
    local E = FARM_CONFIG.Escape
    local rows, refreshers = {}, {}

    local hdr = Instance.new("TextLabel", contentMain)
    hdr.Size = UDim2.new(1, -30, 0, 14)
    hdr.Position = UDim2.new(0, 15, 0, 98)
    hdr.BackgroundTransparency = 1
    hdr.Text = "CONFIGURAÇÕES DE FUGA"
    hdr.TextColor3 = Color3.fromRGB(150, 150, 150)
    hdr.Font = Enum.Font.GothamBold
    hdr.TextSize = 10
    hdr.TextXAlignment = Enum.TextXAlignment.Left

    local smartBtn = createActionBtn(contentMain, "FUGA INTELIGENTE: ON", 114, function(btn, grad)
        playSound(SND.TOGGLE)
        E.Smart = not E.Smart
        saveSettings()
        if E.refreshUI then E.refreshUI() end
    end)
    local smartGrad = smartBtn.Parent:FindFirstChildOfClass("UIGradient")

    local function rowLabel(text, y)
        local l = Instance.new("TextLabel", contentMain)
        l.Size = UDim2.fromOffset(165, 22)
        l.Position = UDim2.new(0, 15, 0, y)
        l.BackgroundTransparency = 1
        l.Text = text
        l.TextColor3 = NX.White
        l.Font = Enum.Font.GothamBold
        l.TextSize = 11
        l.TextXAlignment = Enum.TextXAlignment.Left
        return l
    end

    local function smallBtn(text, x, y, onClick)
        local b = Instance.new("TextButton", contentMain)
        b.Size = UDim2.fromOffset(26, 20)
        b.Position = UDim2.new(0, x, 0, y + 1)
        b.BackgroundColor3 = NX.PurpleMain
        b.Text = text
        b.TextColor3 = NX.White
        b.Font = Enum.Font.GothamBold
        b.TextSize = 14
        b.AutoButtonColor = false
        b.BorderSizePixel = 0
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
        b.MouseButton1Click:Connect(function()
            playSound(SND.CLICK)
            onClick()
        end)
    end

    -- linha com - valor +
    local function stepRow(label, y, get, set, step, minV, maxV, fmt)
        rowLabel(label, y)
        local val = Instance.new("TextLabel", contentMain)
        val.Size = UDim2.fromOffset(48, 22)
        val.Position = UDim2.new(0, 213, 0, y)
        val.BackgroundTransparency = 1
        val.TextColor3 = Color3.fromRGB(255, 200, 50)
        val.Font = Enum.Font.GothamBold
        val.TextSize = 11
        local function refresh() val.Text = fmt(get()) end
        refreshers[#refreshers + 1] = refresh
        smallBtn("-", 185, y, function() set(math.clamp(get() - step, minV(), maxV())); refresh(); saveSettings() end)
        smallBtn("+", 265, y, function() set(math.clamp(get() + step, minV(), maxV())); refresh(); saveSettings() end)
        refresh()
    end

    local fmtSpeed2 = function(v) return ("%d"):format(v) end
    stepRow("Vel. de fuga", 156, function() return E.FleeSpeed end,
        function(v) E.FleeSpeed = v end, 5, function() return E.MinSpeed end, function() return E.SpeedCap end, fmtSpeed2)

    -- limite de dinheiro (campo numérico)
    rowLabel("Dinheiro p/ sair", 184)
    local box = Instance.new("TextBox", contentMain)
    box.Size = UDim2.fromOffset(106, 22)
    box.Position = UDim2.new(0, 185, 0, 184)
    box.BackgroundColor3 = NX.DarkGrey
    box.TextColor3 = NX.White
    box.PlaceholderText = "0 = desligado"
    box.Font = Enum.Font.GothamBold
    box.TextSize = 11
    box.ClearTextOnFocus = false
    box.BorderSizePixel = 0
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 5)
    local function fmtMoney(n)
        local str = tostring(math.floor(n))
        return (str:reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", ""))
    end
    refreshers[#refreshers + 1] = function() box.Text = fmtMoney(E.MoneyLimit) end
    box.FocusLost:Connect(function()
        local n = tonumber((box.Text:gsub("[^%d]", ""))) or E.MoneyLimit
        E.MoneyLimit = math.clamp(n, 0, 10000000)
        box.Text = fmtMoney(E.MoneyLimit)
        saveSettings()
    end)

    stepRow("Pausa no percurso", 212, function() return WALK.RoutePauseDuration end,
        function(v) WALK.RoutePauseDuration = v end, 0.5, function() return 0 end, function() return 10 end,
        function(v) return ("%.1fs"):format(v) end)

    -- v10.0: distância mantida do monstro (medida pela ROTA, portas = abertas, paredes bloqueiam)
    stepRow("Dist. do monstro", 240, function() return E.KeepDistance end,
        function(v)
            E.KeepDistance = v
            if EvadeState.applyKeep then EvadeState.applyKeep() end
        end, 5, function() return E.MinKeep end, function() return E.MaxKeep end, fmtSpeed2)

    E.refreshUI = function()
        smartBtn.Text = "FUGA INTELIGENTE: " .. (E.Smart and "ON" or "OFF")
        if smartGrad then smartGrad.Color = E.Smart and GREEN_SEQ or PURPLE_SEQ end
        for _, f in ipairs(refreshers) do f() end
    end
    E.refreshUI()
end

-- ABA VISUALS
local function bindEspToggle(parent, label, yPos, getter, setter, updater)
    createActionBtn(parent, label .. ": OFF", yPos, function(btn, grad)
        playSound(SND.TOGGLE)
        local state = not getter()
        setter(state)
        btn.Text = label .. (state and ": ON" or ": OFF")
        grad.Color = state and GREEN_SEQ or PURPLE_SEQ
        updater()
    end)
end

bindEspToggle(contentVisuals, "PLAYER ESP", 100, function() return isPlayerEspEnabled end, function(v) isPlayerEspEnabled = v end, updatePlayerESP)
bindEspToggle(contentVisuals, "ENTITY ESP", 145, function() return isEntityEspEnabled end, function(v) isEntityEspEnabled = v end, updateEntityESP)
bindEspToggle(contentVisuals, "LOOT ESP", 190, function() return isLootEspEnabled end, function(v) isLootEspEnabled = v; if not v then targetLootItem = nil end end, updateLootESP)

local savedLighting = nil
local function setAllCastShadow(value)
    local desc = Workspace:GetDescendants()
    for i, obj in ipairs(desc) do
        if i % 1500 == 0 then task.wait() end
        if obj:IsA("BasePart") then obj.CastShadow = value end
    end
end

createActionBtn(contentVisuals, "DISABLE SHADOWS", 235, function(btn, grad)
    playSound(SND.TOGGLE)
    shadowsEnabled = not shadowsEnabled
    if not shadowsEnabled then
        btn.Text = "ENABLE SHADOWS"
        grad.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 200, 50)), ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 150, 0))}
        savedLighting = {GlobalShadows = Lighting.GlobalShadows, FogEnd = Lighting.FogEnd, ClockTime = Lighting.ClockTime}
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
        Lighting.ClockTime = 14
        for _, obj in ipairs(Lighting:GetDescendants()) do
            if obj:IsA("Atmosphere") or obj:IsA("Sky") or obj:IsA("BloomEffect") or obj:IsA("ColorCorrectionEffect") or obj:IsA("SunRaysEffect") or obj:IsA("DepthOfFieldEffect") then
                pcall(obj.Destroy, obj)
            elseif obj:IsA("Light") then
                obj.Shadows = false
            end
        end
        setAllCastShadow(false)
    else
        btn.Text = "DISABLE SHADOWS"
        grad.Color = PURPLE_SEQ
        Lighting.GlobalShadows = (savedLighting and savedLighting.GlobalShadows) ~= false
        setAllCastShadow(true)
    end
end)

-- v21.0: INFINITE STAMINA com LIMITE = barra cheia (nunca passa do máximo real)
do
    local RunService = game:GetService("RunService")
    local staminaOn = false

    local MAXNAMES = {"MaxStamina", "StaminaMax", "MaxEnergy", "MaxSprint", "MaxEndurance", "MaxResistance", "Max"}
    local STAM_WORDS = {"stamina", "stam", "resist", "endur", "energy", "folego", "fôlego", "vigor", "breath"}
    local DRAIN_WORDS = {"drain", "cost", "consum", "usage", "deplet", "decay", "loss", "tire"}
    local SKIP_WORDS = {"max", "min", "regen", "recover", "delay", "cooldown", "speed", "mult", "time", "threshold", "required", "need"}

    local function has(n, list)
        for _, k in ipairs(list) do
            if string.find(n, k, 1, true) then return true end
        end
        return false
    end

    -- "fill": valor de stamina (vai até o máximo REAL) | "drain": taxa de gasto (vai pra 0) | nil
    local kindCache = {}
    local kindOfRaw
    local function kindOf(name)
        local c = kindCache[name]
        if c == nil then
            c = kindOfRaw(name) or false
            kindCache[name] = c
        end
        return c or nil
    end
    kindOfRaw = function(name)
        local n = string.lower(name)
        if n == "sprint" or n == "run" then return "fill" end -- exatos; "Sprinting"/"Running" (flags) ficam de fora
        if not has(n, STAM_WORDS) then return nil end
        if has(n, DRAIN_WORDS) then return "drain" end
        if has(n, SKIP_WORDS) then return nil end
        return "fill"
    end

    -- máximo REAL de cada valor: (1) atributo/valor Max* no mesmo lugar, (2) calculado pela barra da tela
    -- (valor / % da barra), (3) maior valor que o JOGO já colocou. Nunca usa "100" por palpite:
    -- passar do máximo real faz o jogo acelerar mais do que deveria.
    local maxMap = setmetatable({}, weak)   -- [instância] = {nome = máximo}
    local function mmOf(inst)
        local m = maxMap[inst]
        if not m then m = {}; maxMap[inst] = m end
        return m
    end

    local function explicitMax(inst)
        for _, mn in ipairs(MAXNAMES) do
            local v = inst:GetAttribute(mn)
            if type(v) == "number" and v > 0 then return v end
            local o = inst:FindFirstChild(mn)
            if o and (o:IsA("NumberValue") or o:IsA("IntValue")) and o.Value > 0 then return o.Value end
        end
        return nil
    end

    local function fixInstance(inst)
        local mm = mmOf(inst)
        local exp = explicitMax(inst)
        for name, val in pairs(inst:GetAttributes()) do
            if type(val) == "number" then
                local k = kindOf(name)
                if k == "fill" then
                    if val > (mm[name] or 0) then mm[name] = val end
                    local mx = exp or mm[name]
                    if mx and val < mx then pcall(inst.SetAttribute, inst, name, mx) end
                elseif k == "drain" and val ~= 0 then
                    pcall(inst.SetAttribute, inst, name, 0)
                end
            end
        end
        for _, c in ipairs(inst:GetChildren()) do
            if c:IsA("NumberValue") or c:IsA("IntValue") then
                local k = kindOf(c.Name)
                if k == "fill" then
                    if c.Value > (mm[c.Name] or 0) then mm[c.Name] = c.Value end
                    local mx = exp or mm[c.Name]
                    if mx and c.Value < mx then pcall(function() c.Value = mx end) end
                elseif k == "drain" and c.Value ~= 0 then
                    pcall(function() c.Value = 0 end)
                end
            end
        end
    end

    local rootsCache, rootsT = nil, 0
    local rootsRaw
    local function roots()
        local now = os.clock()
        if rootsCache and now - rootsT < 1 then return rootsCache end
        rootsCache, rootsT = rootsRaw(), now
        return rootsCache
    end
    rootsRaw = function()
        local list = {LocalPlayer}
        local char = LocalPlayer.Character
        if char then
            table.insert(list, char)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then table.insert(list, hum) end
        end
        for _, n in ipairs({"leaderstats", "Data", "Stats", "PlayerData"}) do
            local f = LocalPlayer:FindFirstChild(n)
            if f then table.insert(list, f) end
        end
        return list
    end

    local function fixAll()
        for _, inst in ipairs(roots()) do fixInstance(inst) end
    end

    -- ===== barra azul clara da UI: só LEITURA, pra descobrir o máximo real (valor / % da barra) =====
    local barFills = {}
    local barScanAt = 0
    local function isLightBlue(c)
        return c.B >= 0.6 and c.B >= c.R and c.R > 0.45 and c.G > 0.5
    end
    local function scanBar()
        barFills = {}
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if obj:IsA("TextLabel") and not obj:IsDescendantOf(gui) then
                local t = string.lower(obj.Text)
                if t == "resistência" or t == "resistencia" or t == "stamina" or t == "energy" then
                    local container = obj.Parent
                    for _ = 1, 2 do
                        if not container then break end
                        for _, f in ipairs(container:GetDescendants()) do
                            if f:IsA("Frame") and f.Size.X.Scale > 0 and f.Size.X.Scale <= 1
                                and isLightBlue(f.BackgroundColor3) and f.Parent and f.Parent:IsA("GuiObject")
                                and f.Parent.AbsoluteSize.X > 80 then
                                table.insert(barFills, f)
                            end
                        end
                        if #barFills > 0 then break end
                        container = container.Parent
                    end
                    if #barFills > 0 then return end
                end
            end
        end
    end
    local function deriveMaxFromUi()
        if os.clock() - barScanAt > 4 then
            barScanAt = os.clock()
            local alive = #barFills > 0
            for _, f in ipairs(barFills) do if not f.Parent then alive = false end end
            if not alive then pcall(scanBar) end
        end
        local f = barFills[1]
        if not (f and f.Parent) then return end
        local r = f.Size.X.Scale
        if r < 0.05 or r >= 0.97 then return end -- barra cheia: o valor atual JÁ é o máximo (aprendido normalmente)
        for _, inst in ipairs(roots()) do
            local mm = mmOf(inst)
            for name, val in pairs(inst:GetAttributes()) do
                if type(val) == "number" and val > 0 and kindOf(name) == "fill" then
                    local est = val / r
                    if est > (mm[name] or 0) then mm[name] = est end
                end
            end
            for _, c in ipairs(inst:GetChildren()) do
                if (c:IsA("NumberValue") or c:IsA("IntValue")) and c.Value > 0 and kindOf(c.Name) == "fill" then
                    local est = c.Value / r
                    if est > (mm[c.Name] or 0) then mm[c.Name] = est end
                end
            end
        end
    end

    -- ===== v21.1: TRAVA A BARRA DA TELA ("Resistência") SEMPRE CHEIA =====
    -- Pega as barras (branca e azul) que ficam junto do texto "Resistência" e força o tamanho
    -- em 100% depois que o jogo atualiza (BindToRenderStep com prioridade alta).
    local lockFills = {}
    local lockScanAt = 0
    local function isBarColor(c)
        -- branco / azul claro (preenchimento); a parte escura do fundo fica de fora
        return c.R > 0.45 and c.G > 0.5 and c.B > 0.6
    end
    local function scanLockBars()
        lockFills = {}
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if obj:IsA("TextLabel") and not obj:IsDescendantOf(gui) then
                local t = string.lower(obj.Text)
                if t == "resistência" or t == "resistencia" or t == "stamina" or t == "energy" then
                    local container = obj.Parent
                    for _ = 1, 3 do
                        if not container then break end
                        for _, f in ipairs(container:GetDescendants()) do
                            if f:IsA("Frame") and f.Parent and f.Parent:IsA("GuiObject")
                                and f.Size.X.Scale > 0 and f.Size.X.Scale <= 1
                                and f.Parent.AbsoluteSize.X > 80 and f.AbsoluteSize.Y >= 2
                                and isBarColor(f.BackgroundColor3) and f.BackgroundTransparency < 0.9 then
                                table.insert(lockFills, f)
                            end
                        end
                        if #lockFills > 0 then break end
                        container = container.Parent
                    end
                    if #lockFills > 0 then return end
                end
            end
        end
    end
    local function lockBarsFull()
        if os.clock() - lockScanAt > 3 then
            lockScanAt = os.clock()
            local alive = #lockFills > 0
            for _, f in ipairs(lockFills) do if not f.Parent then alive = false end end
            if not alive then pcall(scanLockBars) end
        end
        for _, f in ipairs(lockFills) do
            if f.Parent then
                local s = f.Size
                if s.X.Scale < 1 then
                    f.Size = UDim2.new(1, s.X.Offset, s.Y.Scale, s.Y.Offset)
                end
            end
        end
    end
    pcall(function()
        RunService:BindToRenderStep("NexusStaminaBarLock", Enum.RenderPriority.Last.Value + 1, function()
            if hubAlive and staminaOn then pcall(lockBarsFull) end
        end)
    end)
    trackConn({Disconnect = function() pcall(function() RunService:UnbindFromRenderStep("NexusStaminaBarLock") end) end})

    -- reage NA HORA a qualquer queda
    local watched = setmetatable({}, weak)
    local function watch(inst)
        if watched[inst] then return end
        watched[inst] = true
        trackConn(inst.AttributeChanged:Connect(function(name)
            if staminaOn and kindOf(name) then pcall(fixInstance, inst) end
        end))
        local function hookValue(c)
            if c:IsA("NumberValue") or c:IsA("IntValue") then
                trackConn(c.Changed:Connect(function()
                    if staminaOn and kindOf(c.Name) then pcall(fixInstance, inst) end
                end))
            end
        end
        for _, c in ipairs(inst:GetChildren()) do hookValue(c) end
        trackConn(inst.ChildAdded:Connect(hookValue))
    end
    local function watchAll()
        for _, inst in ipairs(roots()) do pcall(watch, inst) end
    end

    -- tabelas internas do jogo (só se o executor tiver getgc): v22.1 função única, sem closure por tabela
    local seenGc = setmetatable({}, weak)
    local gcBusy = false
    local function fixTable(t)
        local seen = seenGc[t]
        for k, v in pairs(t) do
            if type(k) == "string" and type(v) == "number" then
                local kind = kindOf(k)
                if kind == "fill" then
                    if not seen then seen = {}; seenGc[t] = seen end
                    if v > (seen[k] or 0) then seen[k] = v end
                    local mx = rawget(t, "MaxStamina") or rawget(t, "maxStamina") or rawget(t, "StaminaMax")
                        or rawget(t, "MaxEnergy") or rawget(t, "Max") or rawget(t, "max")
                    if type(mx) ~= "number" or mx <= 0 then mx = seen[k] end
                    if mx and v < mx and v >= 0 then rawset(t, k, mx) end
                elseif kind == "drain" and v ~= 0 then
                    rawset(t, k, 0)
                end
            end
        end
    end
    local function fixGc()
        if gcBusy or type(getgc) ~= "function" then return end
        gcBusy = true
        local ok, list = pcall(getgc, true)
        if ok and type(list) == "table" then
            for i = 1, #list do
                local t = list[i]
                if type(t) == "table" then pcall(fixTable, t) end
                if i % 2000 == 0 then task.wait() end
            end
        end
        gcBusy = false
    end

    -- ===== segurar CORRIDA / Shift: a resistência vai até a barra CHEIA (o máximo real) e para aí =====
    local function onSprintStart()
        if not staminaOn then return end
        pcall(deriveMaxFromUi)
        pcall(fixAll)
        task.spawn(pcall, fixGc)
    end
    local sprintHooked = false
    local function hookSprintBtn()
        if sprintHooked then return end
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and not obj:IsDescendantOf(gui) then
                local t = string.lower(obj.Text)
                if t == "corrida" or t == "sprint" or t == "run" then
                    local target, a = obj, obj
                    for _ = 1, 4 do
                        if a and a:IsA("GuiButton") then target = a break end
                        a = a and a.Parent
                    end
                    trackConn(target.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
                            onSprintStart()
                        end
                    end))
                    sprintHooked = true
                    return
                end
            end
        end
    end
    trackConn(UserInputService.InputBegan:Connect(function(inp)
        if inp.KeyCode == Enum.KeyCode.LeftShift or inp.KeyCode == Enum.KeyCode.RightShift then onSprintStart() end
    end))

    trackConn(LocalPlayer.CharacterAdded:Connect(function()
        task.wait(0.5)
        rootsT = 0
        if staminaOn then pcall(watchAll) end
    end))

    local gcAcc, uiAcc, hookAcc, fixAcc = 0, 0, 0, 0 -- v22.1: sem o Stepped duplicado
    trackConn(RunService.Heartbeat:Connect(function(dt)
        if not hubAlive or not staminaOn then return end
        fixAcc += dt; gcAcc += dt; uiAcc += dt; hookAcc += dt
        if fixAcc >= 0.1 then fixAcc = 0; pcall(fixAll) end
        if gcAcc >= 4 then gcAcc = 0; task.spawn(pcall, fixGc) end
        if uiAcc >= 2 then uiAcc = 0; pcall(deriveMaxFromUi) end
        if not sprintHooked and hookAcc >= 2 then hookAcc = 0; pcall(hookSprintBtn) end
    end))

    createActionBtn(contentVisuals, "INFINITE STAMINA: OFF", 280, function(btn, grad)
        playSound(SND.TOGGLE)
        staminaOn = not staminaOn
        PRI.staminaOn = staminaOn
        btn.Text = staminaOn and "INFINITE STAMINA: ON" or "INFINITE STAMINA: OFF"
        grad.Color = staminaOn and GREEN_SEQ or PURPLE_SEQ
        statusLbl.Text = staminaOn and "Status: Infinite Stamina ON (limite = barra cheia)" or "Status: Infinite Stamina OFF"
        if staminaOn then
            pcall(watchAll)
            pcall(hookSprintBtn)
            pcall(deriveMaxFromUi) -- ANTES de encher: descobre o máximo real pela barra
            pcall(fixAll)
            task.spawn(pcall, fixGc)
        end
    end)
end

-- v14.0: NO WEIGHT SLOW
do
    local RunService = game:GetService("RunService")
    local noWeightOn = false
    local refs = {walk = nil, run = nil} -- velocidades aprendidas com a mochila leve
    local sprintInput = nil -- input (toque/clique) que começou no botão CORRIDA
    local sprintBtnConn

    local function isPenaltyName(n)
        n = string.lower(n)
        if string.find(n, "max", 1, true) then return false end
        local weighty = string.find(n, "weight", 1, true) or string.find(n, "peso", 1, true)
        if string.find(n, "encumb", 1, true) or string.find(n, "burden", 1, true) then return true end
        if not weighty then return false end
        for _, k in ipairs({"slow", "penalty", "reduc", "debuff", "drag"}) do
            if string.find(n, k, 1, true) then return true end
        end
        return false
    end

    local function fixPenalty(inst)
        for name, val in pairs(inst:GetAttributes()) do
            if type(val) == "number" and val ~= 0 and isPenaltyName(name) then
                pcall(inst.SetAttribute, inst, name, 0)
            end
        end
        for _, c in ipairs(inst:GetChildren()) do
            if (c:IsA("NumberValue") or c:IsA("IntValue")) and c.Value ~= 0 and isPenaltyName(c.Name) then
                pcall(function() c.Value = 0 end)
            end
        end
    end

    local function fixPenaltyAll()
        local char = LocalPlayer.Character
        fixPenalty(LocalPlayer)
        if char then
            fixPenalty(char)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then fixPenalty(hum) end
        end
    end

    local function fixPenaltyTable(t)
        for k, v in pairs(t) do
            if type(k) == "string" and type(v) == "number" and v ~= 0 and isPenaltyName(k) then
                rawset(t, k, 0)
            end
        end
    end
    local function fixPenaltyGc()
        if type(getgc) ~= "function" then return end
        local ok, list = pcall(getgc, true)
        if not ok or type(list) ~= "table" then return end
        for i = 1, #list do
            local t = list[i]
            if type(t) == "table" then pcall(fixPenaltyTable, t) end
            if i % 2000 == 0 then task.wait() end
        end
    end

    -- detecta o botão CORRIDA (celular) / Shift (PC) segurado
    local function hookSprintButton()
        if sprintBtnConn then return end
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and not obj:IsDescendantOf(gui) then
                local t = string.lower(obj.Text)
                if t == "corrida" or t == "sprint" or t == "run" then
                    local target = obj
                    local a = obj
                    for _ = 1, 4 do
                        if a and a:IsA("GuiButton") then target = a break end
                        a = a and a.Parent
                    end
                    local c1 = target.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
                            sprintInput = inp
                        end
                    end)
                    local c2 = target.InputEnded:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
                            if sprintInput == inp then sprintInput = nil end
                        end
                    end)
                    trackConn(c1); trackConn(c2)
                    sprintBtnConn = c1
                    return
                end
            end
        end
    end

    local acc, gcAcc, btnAcc = 0, 0, 0
    trackConn(RunService.Heartbeat:Connect(function(dt)
        if not hubAlive or not noWeightOn then return end
        acc += dt; gcAcc += dt; btnAcc += dt
        if acc >= 0.5 then acc = 0; pcall(fixPenaltyAll) end
        if gcAcc >= 6 then gcAcc = 0; task.spawn(pcall, fixPenaltyGc) end
        if not sprintBtnConn and btnAcc >= 2 then btnAcc = 0; pcall(hookSprintButton) end
    end))

    -- v20.0 (correção): só mexe na velocidade com a mochila PESADA, para compensar a lentidão do peso.
    -- Com a mochila leve NÃO escreve nada (a velocidade é a do próprio jogo).
    local lastWritten, statAcc = nil, 0
    trackConn(RunService.Stepped:Connect(function(_, dt)
        if not hubAlive or not noWeightOn or isAutoFarmEnabled then return end
        local _, _, hum = getChar()
        if not hum or hum.Health <= 0 or hum.MoveDirection.Magnitude < 0.1 then return end
        local ws = hum.WalkSpeed
        local cap, cur = getBackpackWeightState()
        local weightKnown = cap and cur and cap > 0
        local frac = weightKnown and (cur / cap) or 0
        local light = (not weightKnown) or frac < 0.3
        local sprint = (sprintInput ~= nil and sprintInput.UserInputState ~= Enum.UserInputState.End)
            or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        if sprintInput ~= nil and sprintInput.UserInputState == Enum.UserInputState.End then sprintInput = nil end

        -- valor escrito por MIM no frame anterior não conta como "velocidade do jogo"
        local mine = lastWritten ~= nil and math.abs(ws - lastWritten) < 0.01
        lastWritten = nil

        -- aprende SÓ com mochila leve, valor do jogo, andando de verdade
        if light and not mine and ws >= 8 and ws <= (PRI.speedCap or 34) then
            if sprint then
                refs.run = refs.run and math.max(refs.run, ws) or ws
            else
                refs.walk = refs.walk and math.min(refs.walk, ws) or ws
            end
        end

        -- compensa o peso só quando pesado e só se a velocidade estiver REDUZIDA (não mexe em agachar etc.)
        if not light then
            local target = (sprint and refs.run) or (not sprint and refs.walk) or nil
            if target and ws < target and ws >= target * 0.55 then
                target = math.min(target, PRI.speedCap or 34)
                if ws < target then
                    hum.WalkSpeed = target
                    lastWritten = target
                end
            end
        end

        -- mostra no status o que ele aprendeu (ajuda a achar problema de velocidade)
        statAcc += (dt or 0)
        if statAcc >= 0.5 then
            statAcc = 0
            statusLbl.Text = ("NoWeight | andar %s | correr %s | agora %.0f | mochila %d%%")
                :format(refs.walk and ("%.0f"):format(refs.walk) or "?", refs.run and ("%.0f"):format(refs.run) or "?", ws, math.floor(frac * 100))
        end
    end))

    createActionBtn(contentVisuals, "NO WEIGHT SLOW: OFF", 325, function(btn, grad)
        playSound(SND.TOGGLE)
        noWeightOn = not noWeightOn
        PRI.noWeightOn = noWeightOn
        btn.Text = noWeightOn and "NO WEIGHT SLOW: ON" or "NO WEIGHT SLOW: OFF"
        grad.Color = noWeightOn and GREEN_SEQ or PURPLE_SEQ
        if noWeightOn then
            pcall(fixPenaltyAll)
            pcall(hookSprintButton)
            statusLbl.Text = (refs.walk and refs.run) and "Status: No Weight Slow ON"
                or "Status: No Weight Slow ON - ande/corra um pouco com a mochila leve p/ aprender a velocidade"
        else
            statusLbl.Text = "Status: No Weight Slow OFF"
        end
    end)
end

-- v16.0: VELOCIDADE MÁXIMA configurável (padrão 34) - teto de WalkSpeed enquanto STAMINA / NO WEIGHT estão ligados
do
    PRI.speedCap = PRI.speedCap or 34
    local function mk(class, x, w, text)
        local o = Instance.new(class, contentVisuals)
        o.Position = UDim2.new(0, x, 0, 374)
        o.Size = UDim2.fromOffset(w, 24)
        o.Text = text
        o.Font = Enum.Font.GothamBold
        o.TextSize = 11
        o.TextColor3 = NX.White
        o.BackgroundTransparency = 1
        return o
    end
    local lbl = mk("TextLabel", 15, 120, "Vel. máxima")
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local val = mk("TextLabel", 175, 56, tostring(PRI.speedCap))
    local function btn(text, x, delta)
        local b = mk("TextButton", x, 28, text)
        b.BackgroundTransparency = 0
        b.BackgroundColor3 = NX.PurpleMain
        b.AutoButtonColor = true
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
        b.MouseButton1Click:Connect(function()
            playSound(SND.CLICK)
            PRI.speedCap = math.clamp(PRI.speedCap + delta, 16, 100)
            val.Text = tostring(PRI.speedCap)
            saveSettings()
        end)
    end
    btn("-", 143, -1)
    btn("+", 236, 1)
    PRI.refreshSpeedCap = function() val.Text = tostring(PRI.speedCap) end

    trackConn(game:GetService("RunService").Stepped:Connect(function()
        if not hubAlive or isAutoFarmEnabled or not (PRI.staminaOn or PRI.noWeightOn) then return end
        local _, _, hum = getChar()
        if hum and hum.WalkSpeed > PRI.speedCap then hum.WalkSpeed = PRI.speedCap end
    end))
end

-- v23.0: ENERGÉTICO INFINITO - stamina a qualquer momento, SEM precisar beber o energético
-- Liga junto com o botão INFINITE STAMINA. Duas frentes:
--  (1) mantém "ligado" o efeito do energético: flags de efeito/buff = true e contadores de tempo/duração
--      do energético travados no valor cheio (ou num valor padrão se você nunca bebeu);
--  (2) CORRIDA livre: segurando CORRIDA/Shift a velocidade vai pra "Vel. máxima" (aba VISUALS), mesmo sem
--      energético. Não age durante o Auto Farm (ele controla o movimento).
-- Botão SCAN (ao lado da Vel. máxima): lista no console (F9) / área de transferência os valores, itens e
-- remotes ligados a stamina/energético e o que MUDOU desde o último SCAN (aperte antes e depois de beber).
do
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    local DRINK_WORDS = {"energetic", "energetico", "energético", "energydrink", "drink", "boost", "buff", "adrenal", "caffein", "cafeina"}
    local FLAG_WORDS  = {"active", "enabled", "effect", "buffed", "boosted", "has", "can", "allow", "unlock", "ativo"}
    local TIMER_WORDS = {"time", "timer", "left", "remain", "duration", "durac"}
    local BAD_WORDS   = {"drinking", "drank", "consum", "cooldown", "count", "amount", "price", "cost", "owned", "stock", "max", "min"}
    local SCAN_WORDS  = {"stamina", "stam", "resist", "endur", "energy", "energet", "folego", "fôlego", "vigor", "breath",
                         "sprint", "run", "drink", "boost", "buff", "adrenal", "caffein"}
    local DEFAULT_TIMER = 60

    local function has(n, list)
        for _, k in ipairs(list) do
            if string.find(n, k, 1, true) then return true end
        end
        return false
    end

    local kindCache = {}
    -- "flag": liga (true) | "timer": trava no cheio | false: ignora
    local function drinkKind(name)
        local c = kindCache[name]
        if c ~= nil then return c end
        local n = string.lower(name)
        c = false
        if has(n, DRINK_WORDS) and not has(n, BAD_WORDS) then
            if has(n, TIMER_WORDS) then c = "timer"
            elseif has(n, FLAG_WORDS) then c = "flag" end
        end
        kindCache[name] = c
        return c
    end

    local seenTimer = setmetatable({}, weak) -- [instância] = {nome = maior valor visto}
    local function seenOf(inst)
        local m = seenTimer[inst]
        if not m then m = {}; seenTimer[inst] = m end
        return m
    end

    local function fixDrinkInstance(inst)
        local seen = seenOf(inst)
        for name, val in pairs(inst:GetAttributes()) do
            local k = drinkKind(name)
            if k == "flag" and val == false then
                pcall(inst.SetAttribute, inst, name, true)
            elseif k == "timer" and type(val) == "number" then
                if val > (seen[name] or 0) then seen[name] = val end
                local want = seen[name] > 0 and seen[name] or DEFAULT_TIMER
                if val < want then pcall(inst.SetAttribute, inst, name, want) end
            end
        end
        for _, c in ipairs(inst:GetChildren()) do
            local k = drinkKind(c.Name)
            if k == "flag" and c:IsA("BoolValue") and c.Value == false then
                pcall(function() c.Value = true end)
            elseif k == "timer" and (c:IsA("NumberValue") or c:IsA("IntValue")) then
                if c.Value > (seen[c.Name] or 0) then seen[c.Name] = c.Value end
                local want = seen[c.Name] > 0 and seen[c.Name] or DEFAULT_TIMER
                if c.Value < want then pcall(function() c.Value = want end) end
            end
        end
    end

    local rootsCache, rootsT = nil, 0
    local function roots()
        local now = os.clock()
        if rootsCache and now - rootsT < 1 then return rootsCache end
        local list = {LocalPlayer}
        local char = LocalPlayer.Character
        if char then
            table.insert(list, char)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then table.insert(list, hum) end
        end
        for _, parent in ipairs({LocalPlayer, char}) do
            if parent then
                for _, c in ipairs(parent:GetChildren()) do
                    if c:IsA("Folder") or c:IsA("Configuration") then table.insert(list, c) end
                end
            end
        end
        rootsCache, rootsT = list, now
        return list
    end

    local function fixDrinkAll()
        for _, inst in ipairs(roots()) do pcall(fixDrinkInstance, inst) end
    end

    -- ===== CORRIDA livre =====
    local sprintHeld = false
    local sprintInput = nil
    local hooked = false
    trackConn(UserInputService.InputBegan:Connect(function(inp, gp)
        if inp.KeyCode == Enum.KeyCode.LeftShift or inp.KeyCode == Enum.KeyCode.RightShift then sprintHeld = true end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(inp)
        if inp.KeyCode == Enum.KeyCode.LeftShift or inp.KeyCode == Enum.KeyCode.RightShift then sprintHeld = false end
    end))
    local function hookSprintButton()
        if hooked then return end
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and not obj:IsDescendantOf(gui) then
                local t = string.lower(obj.Text)
                if t == "corrida" or t == "sprint" or t == "run" then
                    local target, a = obj, obj
                    for _ = 1, 4 do
                        if a and a:IsA("GuiButton") then target = a break end
                        a = a and a.Parent
                    end
                    trackConn(target.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
                            sprintInput = inp
                            sprintHeld = true
                            inp.Changed:Connect(function()
                                if inp.UserInputState == Enum.UserInputState.End and sprintInput == inp then
                                    sprintInput = nil
                                    sprintHeld = false
                                end
                            end)
                        end
                    end))
                    hooked = true
                    return
                end
            end
        end
    end

    pcall(function()
        RunService:BindToRenderStep("NexusSprintAnytime", Enum.RenderPriority.Last.Value + 2, function()
            if not hubAlive or not PRI.staminaOn or isAutoFarmEnabled or not sprintHeld then return end
            local _, _, hum = getChar()
            if not hum or hum.MoveDirection.Magnitude < 0.1 then return end
            local target = PRI.speedCap or 34
            if hum.WalkSpeed < target then hum.WalkSpeed = target end
        end)
    end)
    trackConn({Disconnect = function() pcall(function() RunService:UnbindFromRenderStep("NexusSprintAnytime") end) end})

    local fixAcc, hookAcc = 0, 0
    trackConn(RunService.Heartbeat:Connect(function(dt)
        if not hubAlive or not PRI.staminaOn then return end
        fixAcc += dt; hookAcc += dt
        if fixAcc >= 0.1 then fixAcc = 0; pcall(fixDrinkAll) end
        if not hooked and hookAcc >= 2 then hookAcc = 0; pcall(hookSprintButton) end
    end))
    -- liga na hora quando o INFINITE STAMINA é ativado (o botão altera PRI.staminaOn)
    task.spawn(function()
        local was = false
        while hubAlive do
            local on = PRI.staminaOn == true
            if on and not was then pcall(hookSprintButton); pcall(fixDrinkAll) end
            was = on
            task.wait(0.25)
        end
    end)

    -- ===== SCAN: mostra o que o jogo tem de stamina / energético e o que mudou =====
    local lastSnap = nil
    local function snapshot()
        local snap = {}
        local function add(key, v) snap[key] = tostring(v) end
        local function scanInst(inst, label)
            for n, v in pairs(inst:GetAttributes()) do
                if has(string.lower(n), SCAN_WORDS) then add(label .. " @" .. n, v) end
            end
            for _, c in ipairs(inst:GetChildren()) do
                if c:IsA("ValueBase") and has(string.lower(c.Name), SCAN_WORDS) then
                    local ok, v = pcall(function() return c.Value end)
                    add(label .. "/" .. c.Name .. " (" .. c.ClassName .. ")", ok and v or "?")
                end
            end
        end
        for _, inst in ipairs(roots()) do pcall(scanInst, inst, inst:GetFullName()) end
        pcall(function()
            local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
            for _, t in ipairs(bp and bp:GetChildren() or {}) do
                if t:IsA("Tool") then add("TOOL (mochila) " .. t.Name, "presente") end
            end
            local char = LocalPlayer.Character
            for _, t in ipairs(char and char:GetChildren() or {}) do
                if t:IsA("Tool") then add("TOOL (equipado) " .. t.Name, "presente") end
            end
        end)
        pcall(function()
            for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
                if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and has(string.lower(d.Name), SCAN_WORDS) then
                    add("REMOTE " .. d:GetFullName(), d.ClassName)
                end
            end
        end)
        return snap
    end

    local function runScan()
        local snap = snapshot()
        local keys = {}
        for k in pairs(snap) do table.insert(keys, k) end
        table.sort(keys)
        local out = {"===== NEXUS SCAN v25.0 (" .. #keys .. " itens) ====="}
        local changed = 0
        for i, k in ipairs(keys) do
            if i > 300 then table.insert(out, "... (cortado em 300)"); break end
            local mark = ""
            if lastSnap and lastSnap[k] ~= snap[k] then
                mark = lastSnap[k] == nil and "   <-- NOVO" or ("   <-- MUDOU (antes: " .. lastSnap[k] .. ")")
                changed += 1
            end
            table.insert(out, k .. " = " .. snap[k] .. mark)
        end
        if lastSnap then
            for k, v in pairs(lastSnap) do
                if snap[k] == nil then table.insert(out, k .. "   <-- SUMIU (antes: " .. v .. ")"); changed += 1 end
            end
        end
        lastSnap = snap
        local text = table.concat(out, "\n")
        print(text)
        local copied = false
        if type(setclipboard) == "function" then copied = pcall(setclipboard, text) end
        statusLbl.Text = "SCAN: " .. #keys .. " itens, " .. changed .. " mudancas" .. (copied and " (copiado)" or " (veja o console F9)")
    end

    local scanBtn = Instance.new("TextButton", contentVisuals)
    scanBtn.Position = UDim2.new(0, 272, 0, 374)
    scanBtn.Size = UDim2.fromOffset(36, 24)
    scanBtn.Text = "SCAN"
    scanBtn.TextColor3 = NX.White
    scanBtn.Font = Enum.Font.GothamBold
    scanBtn.TextSize = 10
    scanBtn.BackgroundColor3 = NX.PurpleMain
    scanBtn.AutoButtonColor = true
    Instance.new("UICorner", scanBtn).CornerRadius = UDim.new(0, 5)
    scanBtn.MouseButton1Click:Connect(function()
        playSound(SND.CLICK)
        task.spawn(pcall, runScan)
    end)
end

-- ABA SETTINGS (v23.1): teclas de atalho
do
    local function mkLabel(text, x, y, w, h, size, color)
        local l = Instance.new("TextLabel", contentConfig)
        l.Position = UDim2.new(0, x, 0, y)
        l.Size = UDim2.fromOffset(w, h)
        l.BackgroundTransparency = 1
        l.Text = text
        l.TextColor3 = color or NX.White
        l.Font = Enum.Font.GothamBold
        l.TextSize = size
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextYAlignment = Enum.TextYAlignment.Top
        l.TextWrapped = true
        return l
    end
    mkLabel("TECLAS DE ATALHO", 15, 8, 290, 14, 10, Color3.fromRGB(150, 150, 150))

    local rows = {}
    local function refreshAll()
        for key, r in pairs(rows) do
            if HubKeys.capturing == key then
                r.Text = "Pressione..."
                r.BackgroundColor3 = Color3.fromRGB(200, 150, 0)
            else
                r.Text = HubKeys.label(HubKeys.binds[key])
                r.BackgroundColor3 = NX.PurpleMain
            end
        end
    end
    HubKeys.refresh = refreshAll

    local function addRow(key, text, y)
        mkLabel(text, 15, y + 7, 150, 16, 11)
        local b = Instance.new("TextButton", contentConfig)
        b.Position = UDim2.new(0, 170, 0, y)
        b.Size = UDim2.fromOffset(135, 28)
        b.BackgroundColor3 = NX.PurpleMain
        b.TextColor3 = NX.White
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11
        b.AutoButtonColor = false
        b.BorderSizePixel = 0
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
        b.MouseButton1Click:Connect(function()
            playSound(SND.CLICK)
            HubKeys.capturing = (HubKeys.capturing ~= key) and key or nil
            refreshAll()
        end)
        rows[key] = b
    end
    addRow("hub", "Abrir / minimizar hub", 30)
    addRow("exit", "TP EXIT", 66)

    mkLabel("Clique no botao e aperte uma tecla do teclado, ou o botao direito/meio do mouse. Esc cancela, Backspace limpa a tecla.", 15, 106, 290, 40, 10, Color3.fromRGB(150, 150, 150))

    local reset = Instance.new("TextButton", contentConfig)
    reset.Position = UDim2.new(0, 15, 0, 154)
    reset.Size = UDim2.new(1, -30, 0, 28)
    reset.BackgroundColor3 = NX.DarkGrey
    reset.Text = "RESETAR TECLAS"
    reset.TextColor3 = NX.White
    reset.Font = Enum.Font.GothamBold
    reset.TextSize = 11
    reset.AutoButtonColor = false
    reset.BorderSizePixel = 0
    Instance.new("UICorner", reset).CornerRadius = UDim.new(0, 6)
    reset.MouseButton1Click:Connect(function()
        playSound(SND.CLICK)
        HubKeys.capturing = nil
        HubKeys.binds.hub = {kind = "K", name = "RightShift"}
        HubKeys.binds.exit = nil
        refreshAll()
        saveSettings()
    end)

    function HubKeys.capture(input)
        local key = HubKeys.capturing
        local t = input.UserInputType
        local newBind
        if t == Enum.UserInputType.Keyboard then
            local kc = input.KeyCode
            if kc == Enum.KeyCode.Escape then
                -- cancela sem mudar nada
            elseif kc == Enum.KeyCode.Backspace or kc == Enum.KeyCode.Delete then
                HubKeys.binds[key] = nil
            elseif kc ~= Enum.KeyCode.Unknown then
                newBind = {kind = "K", name = kc.Name}
            end
        elseif t == Enum.UserInputType.MouseButton2 or t == Enum.UserInputType.MouseButton3 then
            newBind = {kind = "M", name = t.Name}
        else
            return -- ignora o resto (ex.: clique esquerdo) e continua esperando
        end
        if newBind then
            for other, b in pairs(HubKeys.binds) do
                if other ~= key and b.kind == newBind.kind and b.name == newBind.name then
                    HubKeys.binds[other] = nil -- mesma tecla nao pode servir pras duas acoes
                end
            end
            HubKeys.binds[key] = newBind
        end
        HubKeys.capturing = nil
        refreshAll()
        saveSettings()
    end

    refreshAll()
end

-- ABA LOOT
local gearBtn = Instance.new("TextButton", contentLoot)
gearBtn.Size = UDim2.fromOffset(30, 30)
gearBtn.Position = UDim2.new(1, -45, 0, 5)
gearBtn.BackgroundTransparency = 1
gearBtn.Text = ""
gearBtn.AutoButtonColor = false

local gearContainer = Instance.new("Frame", gearBtn)
gearContainer.Size = UDim2.fromOffset(24, 24)
gearContainer.Position = UDim2.new(0.5, -12, 0.5, -12)
gearContainer.BackgroundTransparency = 1
gearContainer.Active = false

for i = 1, 8 do
    local angle = math.rad(i * 45)
    local tooth = Instance.new("Frame", gearContainer)
    tooth.Size = UDim2.fromOffset(6, 6)
    tooth.AnchorPoint = Vector2.new(0.5, 0.5)
    tooth.Position = UDim2.new(0.5 + (0.38 * math.cos(angle)), 0, 0.5 + (0.38 * math.sin(angle)), 0)
    tooth.BackgroundColor3 = NX.PurpleMain
    tooth.Active = false
    Instance.new("UICorner", tooth).CornerRadius = UDim.new(0, 2)
end

local gearBase = Instance.new("Frame", gearContainer)
gearBase.Size = UDim2.fromOffset(16, 16)
gearBase.Position = UDim2.new(0.5, -8, 0.5, -8)
gearBase.BackgroundColor3 = NX.PurpleMain
gearBase.Active = false
Instance.new("UICorner", gearBase).CornerRadius = UDim.new(1, 0)

local gearHole = Instance.new("Frame", gearContainer)
gearHole.Size = UDim2.fromOffset(6, 6)
gearHole.Position = UDim2.new(0.5, -3, 0.5, -3)
gearHole.BackgroundColor3 = NX.DarkGrey
gearHole.Active = false
Instance.new("UICorner", gearHole).CornerRadius = UDim.new(1, 0)

local gearTween = TweenService:Create(gearContainer, TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})

local settingsMenu = Instance.new("Frame", contentLoot)
settingsMenu.Size = UDim2.fromOffset(120, 100)
settingsMenu.Position = UDim2.new(1, -135, 0, 40)
settingsMenu.BackgroundColor3 = NX.DarkGrey
settingsMenu.Visible = false
settingsMenu.ZIndex = 5
Instance.new("UICorner", settingsMenu).CornerRadius = UDim.new(0, 8)

local lootCardCache = {}
local viewportCount = 0

local function createSettingsBtn(text, yPos, mode)
    local btn = Instance.new("TextButton", settingsMenu)
    btn.Size = UDim2.new(1, -10, 0, 25)
    btn.Position = UDim2.new(0, 5, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    btn.Text = text
    btn.TextColor3 = NX.White
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.AutoButtonColor = false
    btn.ZIndex = 6
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    btn.MouseButton1Click:Connect(function()
        playSound(SND.CLICK)
        settingsMenu.Visible = false
        isSettingsOpen = false
        currentSortMode = mode
        updateLootList()
        saveSettings()
    end)
end

createSettingsBtn("REFRESH", 5, "none")
createSettingsBtn("LOW -> HIGH", 35, "asc")
createSettingsBtn("HIGH -> LOW", 65, "desc")

gearBtn.MouseButton1Click:Connect(function()
    playSound(SND.CLICK)
    isSettingsOpen = not isSettingsOpen
    settingsMenu.Visible = isSettingsOpen
end)

-- AUTO FARM + AUTO EXIT + RETOMADA AUTOMÁTICA (v9.0)
local autoFarmBtn = Instance.new("TextButton", contentMain)
autoFarmBtn.Size = UDim2.new(1, -30, 0, 35)
autoFarmBtn.Position = UDim2.new(0, 15, 0, 10)
autoFarmBtn.BackgroundColor3 = Color3.fromRGB(150, 35, 35)
autoFarmBtn.Text = "AUTO FARM: OFF"
autoFarmBtn.TextColor3 = NX.White
autoFarmBtn.Font = Enum.Font.GothamBold
autoFarmBtn.TextSize = 12
autoFarmBtn.AutoButtonColor = false
autoFarmBtn.BorderSizePixel = 0
Instance.new("UICorner", autoFarmBtn).CornerRadius = UDim.new(0, 6)

local function resetFarmCycleState(clearAttempted, attemptedTbl)
    isCollecting = false
    targetLootItem = nil
    WalkTools.currentTarget = nil
    resetExitWatch()
    pcall(FaceTools.stop)
    table.clear(stateCache)
    hudCache = nil
    hudCacheTime = -10
    if clearAttempted and attemptedTbl then
        table.clear(attemptedTbl)
    end
    pcall(unstuckCharacter)
end

autoFarmBtn.MouseButton1Click:Connect(function()
    isAutoFarmEnabled = not isAutoFarmEnabled
    playSound(SND.TOGGLE)
    autoFarmSession += 1
    local session = autoFarmSession

    local function stillRunning()
        return hubAlive and isAutoFarmEnabled and session == autoFarmSession
    end
    local function canPlayCharacter()
        local char, hrp, hum = getChar()
        return char ~= nil and hrp ~= nil and hum ~= nil
    end
    local function waitCurrentAction()
        while (isCollecting or EvadeState.active) and stillRunning() do task.wait(0.2) end
    end
    -- v10.0: Auto Exit só vai pra porta quando ela estiver DESTRANCADA; antes disso o farm continua
    local exitPending = false
    local function exitDoorReady(exitObj)
        local lockSecs = getExitLockSeconds()
        return (not lockSecs or lockSecs <= 0) and isExitDoorUnlocked(exitObj)
    end
    -- v11.0: a porta de saída abriu E o motivo de sair já foi atingido? (consulta no máx. a cada 0,5s)
    local lastExitPoll, lastExitResult = 0, false
    local function exitOpenNow()
        local now = os.clock()
        if now - lastExitPoll < 0.5 then return lastExitResult end
        lastExitPoll = now
        lastExitResult = false
        if shouldAutoExit() then
            local ex = findNearestExit()
            lastExitResult = ex ~= nil and exitDoorReady(ex)
        end
        return lastExitResult
    end
    local function waitInterval(seconds)
        local elapsed, nextCheck = 0, 0.5
        while stillRunning() and elapsed < seconds do
            task.wait(0.25)
            elapsed += 0.25
            -- com a saída pendente, interrompe a espera assim que a porta abrir
            if exitPending and elapsed >= nextCheck then
                nextCheck = elapsed + 0.5
                if shouldAutoExit() then
                    local ex = findNearestExit()
                    if ex and exitDoorReady(ex) then return end
                end
            end
        end
    end

    if isAutoFarmEnabled then
        autoFarmBtn.Text = "AUTO FARM: ON"
        autoFarmBtn.BackgroundColor3 = Color3.fromRGB(35, 145, 65)
        statusLbl.Text = "Status: Auto Farm v25.0 starting..."

        task.spawn(function()
            local attemptedItems = {}
            local collectedWeight = 0

            while stillRunning() do
                if not canPlayCharacter() then
                    resetFarmCycleState(false, attemptedItems)
                    statusLbl.Text = "Status: Waiting character respawn..."
                    task.wait(0.5)
                    continue
                end

                waitCurrentAction()
                if not stillRunning() then break end
                if not canPlayCharacter() then continue end

                local folder = getLootFolder()
                if not folder then
                    statusLbl.Text = "Status: Auto Farm waiting for MyLoot"
                    waitInterval(math.max(getCooldown(), 2))
                else
                    local doExit, reason = shouldAutoExit()
                    local exitObj = doExit and findNearestExit() or nil
                    exitPending = false
                    if doExit and exitObj and not exitDoorReady(exitObj) then
                        -- v10.0: motivo de sair atingido (dinheiro/mochila/tempo), mas a porta ainda está
                        -- fechada: NÃO vai pra porta, continua coletando e sai quando ela abrir
                        doExit, exitPending = false, true
                    end
                    if doExit then
                        if exitObj then
                            local pollInterval = FARM_CONFIG.Exit.PollInterval or 0.5
                            local triedClosedDoor = false
                            while stillRunning() and canPlayCharacter() and not EvadeState.active do
                                local lockSecs = getExitLockSeconds()
                                local unlocked = isExitDoorUnlocked(exitObj)
                                if (not lockSecs or lockSecs <= 0) and unlocked then
                                    break
                                end
                                if lockSecs and lockSecs > 0 then
                                    statusLbl.Text = ("Status: Auto Exit waiting door (%ds)..."):format(lockSecs)
                                else
                                    statusLbl.Text = "Status: Auto Exit waiting door unlock..."
                                end
                                if not triedClosedDoor and not isDoorClosed(exitObj) then
                                    triedClosedDoor = true
                                end
                                waitInterval(pollInterval)
                            end

                            if stillRunning() and canPlayCharacter() and exitDoorReady(exitObj) then
                                WalkTools.exitSkipped = false
                                local exitStarted = spamInteract(
                                    exitObj,
                                    statusLbl,
                                    "Auto Exit (" .. reason .. ")",
                                    function() return not stillRunning() or not canPlayCharacter() end,
                                    true,
                                    true, -- forceTeleport: Auto Exit teleporta em vez de deslizar
                                    function() return exitDoorReady(exitObj) end -- v11.0: porta fechada = não teleporta
                                )
                                waitCurrentAction()

                                if exitStarted ~= false and not WalkTools.exitSkipped and canPlayCharacter() then
                                    local waited = 0
                                    while stillRunning() and waited < FARM_CONFIG.Exit.PostExitCooldown do
                                        task.wait(0.5)
                                        waited += 0.5
                                    end
                                    collectedWeight = 0
                                    resetFarmCycleState(true, attemptedItems)
                                    if stillRunning() then
                                        statusLbl.Text = "Status: Auto Exit complete - resuming farm..."
                                    end
                                end
                            end
                        else
                            statusLbl.Text = "Status: Auto Exit - no exit found"
                            waitInterval(math.max(getCooldown(), 2))
                        end
                    else
                        local cap, cur = getBackpackWeightState()
                        local remaining = cap and (cap - (cur or collectedWeight)) or nil
                        local list, belowMin, tooHeavy = buildFarmList(getLootItems(folder), attemptedItems, remaining)
                        local function itemInDanger(item)
                            if not FARM_CONFIG.SkipItemsNearEntity then return false end
                            local p = item.Parent and getObjPos(item)
                            if not p then return false end
                            if EvadeState.isDangerPos then
                                -- v9.6: zona de monstro (guarda parado = ignora o item por bastante tempo)
                                return (EvadeState.isDangerPos(p))
                            end
                            if not EvadeState.nearest then return false end
                            local d = EvadeState.nearest(p)
                            return d ~= nil and d <= FARM_CONFIG.ItemDangerRadius
                        end

                        local nextEntry, skippedDanger = nil, 0
                        for _, e in ipairs(list) do
                            local ub = WalkTools.unreachable[e.item]
                            if ub and ub > os.clock() then
                                -- sem caminho / atrás de parede: ignora por um tempo
                            elseif itemInDanger(e.item) then
                                skippedDanger += 1
                            else
                                nextEntry = e
                                break
                            end
                        end

                        if not nextEntry and skippedDanger > 0 then
                            statusLbl.Text = ("Status: Entity near all items (%d) - waiting..."):format(skippedDanger)
                            waitInterval(0.6)
                        elseif nextEntry and nextEntry.item.Parent then
                            attemptedItems[nextEntry.item] = true
                            local evadeBefore = EvadeState.count
                            local wText = (nextEntry.weight < math.huge) and ("%.1fkg"):format(nextEntry.weight) or "?kg"
                            local dangerAborted, lastDangerCheck = false, 0
                            local exitAborted = false -- v11.0: porta abriu -> larga o item e vai embora
                            local started = spamInteract(
                                nextEntry.item,
                                statusLbl,
                                ("Auto Farm: %s (%s)"):format(nextEntry.item.Name, wText),
                                function()
                                    if not stillRunning() or not canPlayCharacter() then return true end
                                    if os.clock() - lastDangerCheck >= 0.25 then
                                        lastDangerCheck = os.clock()
                                        if nextEntry.item.Parent == folder and itemInDanger(nextEntry.item) then
                                            dangerAborted = true
                                        end
                                    end
                                    if not exitAborted and exitOpenNow() then exitAborted = true end
                                    return dangerAborted or exitAborted
                                end,
                                true
                            )
                            waitCurrentAction()
                            if not canPlayCharacter() then
                                resetFarmCycleState(false, attemptedItems)
                                continue
                            end
                            if started == false or EvadeState.count ~= evadeBefore or nextEntry.item.Parent == folder then
                                attemptedItems[nextEntry.item] = nil
                            end
                            if nextEntry.item.Parent ~= folder and nextEntry.weight < math.huge then
                                collectedWeight += nextEntry.weight
                            end
                            if dangerAborted then
                                statusLbl.Text = "Status: Entity near the item - switching item"
                            elseif exitAborted then
                                statusLbl.Text = "Status: Exit door opened - leaving now!"
                            elseif stillRunning() and started ~= false then
                                local cd = getCooldown()
                                if cd > 0 then
                                    statusLbl.Text = ("Status: Next item in %.1fs..."):format(cd)
                                    waitInterval(cd)
                                end
                            end
                        elseif exitPending then
                            statusLbl.Text = ("Status: Auto Exit (%s) - nothing to collect, waiting door..."):format(reason)
                            waitInterval(FARM_CONFIG.Exit.PollInterval or 0.5)
                        else
                            statusLbl.Text = ("Status: Waiting loot (<= %.0fkg low | %d low, %d heavy)")
                                :format(FARM_CONFIG.LowRarityMaxWeightKg, belowMin, tooHeavy)
                            waitInterval(math.max(getCooldown(), 2))
                        end
                    end
                end
            end
        end)
    else
        autoFarmSession += 1
        resetFarmCycleState(false, nil)
        pcall(FaceTools.stop)
        autoFarmBtn.Text = "AUTO FARM: OFF"
        autoFarmBtn.BackgroundColor3 = Color3.fromRGB(150, 35, 35)
        statusLbl.Text = "Status: Auto Farm OFF"
    end
end)

-- v23.1: TP EXIT agora fica na aba MAIN e pode ter tecla (aba SETTINGS)
local exitLootBtn
local function doTpExit()
    local closestExit = findNearestExit()
    if closestExit then
        -- v12.0: teleporta até a porta, encara ela (aim no ponto de interação) e interage, igual ao GET dos itens
        spamInteract(closestExit, statusLbl, "Hacking Exit", nil, true, true, nil, true, true)
        flashText(exitLootBtn, "TPING...", 1, "TP EXIT")
    else
        playSound(SND.ERROR)
        flashText(exitLootBtn, "NO EXIT!", 1.5, "TP EXIT")
    end
end
exitLootBtn = createActionBtn(contentVisuals, "TP EXIT", 55, function() doTpExit() end)
HubKeys.tpExit = doTpExit

local noteLbl = Instance.new("TextLabel", contentLoot)
noteLbl.Size = UDim2.fromOffset(152, 20)
noteLbl.Position = UDim2.new(0, 15, 0, 32)
noteLbl.BackgroundTransparency = 1
noteLbl.Text = speedLabelText()
noteLbl.TextColor3 = Color3.fromRGB(255, 200, 50)
noteLbl.Font = Enum.Font.GothamBold
noteLbl.TextSize = 11
noteLbl.TextXAlignment = Enum.TextXAlignment.Left

do
    local INF = 1e9
    local isGlide = function() return WALK.Mode == "glide" end
    local function curSpeed() return isGlide() and WALK.GlideSpeed or WALK.WalkSpeed end
    local function setSpeed(v)
        if isGlide() then WALK.GlideSpeed = v else WALK.WalkSpeed = v end
        noteLbl.Text = speedLabelText()
        saveSettings()
    end
    local function stepOf(v) return math.max(isGlide() and 5 or 2, math.floor(v * 0.25)) end

    local function makeSpeedBtn(text, x, w, onClick)
        local b = Instance.new("TextButton", contentLoot)
        b.Size = UDim2.fromOffset(w, 20)
        b.Position = UDim2.new(0, x, 0, 32)
        b.BackgroundColor3 = NX.PurpleMain
        b.Text = text
        b.TextColor3 = NX.White
        b.Font = Enum.Font.GothamBold
        b.TextSize = (#text > 1) and 10 or 14
        b.AutoButtonColor = false
        b.BorderSizePixel = 0
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
        b.MouseButton1Click:Connect(function()
            playSound(SND.CLICK)
            onClick()
        end)
    end

    makeSpeedBtn("-", 172, 26, function()
        local v = curSpeed()
        if v >= INF then
            setSpeed(isGlide() and 100 or 50)
        else
            setSpeed(math.max(isGlide() and 15 or 16, v - stepOf(v)))
        end
    end)
    makeSpeedBtn("+", 202, 26, function()
        local v = curSpeed()
        if v < INF then setSpeed(math.min(INF, v + stepOf(v))) end
    end)
    makeSpeedBtn("INF", 232, 34, function() setSpeed(INF) end)
end

local listFrame = Instance.new("ScrollingFrame", contentLoot)
listFrame.Size = UDim2.new(1, -30, 0, 230)
listFrame.Position = UDim2.new(0, 15, 0, 55)
listFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
listFrame.ScrollBarThickness = 4
listFrame.ScrollBarImageColor3 = NX.PurpleMain
listFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
listFrame.CanvasSize = UDim2.new()
Instance.new("UICorner", listFrame).CornerRadius = UDim.new(0, 8)
local listLayout = Instance.new("UIListLayout", listFrame)
listLayout.Padding = UDim.new(0, 5)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function createViewport(parent, item)
    local vp = Instance.new("ViewportFrame", parent)
    vp.Size = UDim2.new(0, 45, 1, -6)
    vp.Position = UDim2.new(0, 3, 0, 3)
    vp.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    vp.BackgroundTransparency = 0.2
    vp.Ambient = Color3.fromRGB(150, 150, 150)
    Instance.new("UICorner", vp).CornerRadius = UDim.new(0, 6)

    local clone = item:Clone()
    for _, desc in ipairs(clone:GetDescendants()) do
        if desc:IsA("Script") or desc:IsA("ProximityPrompt") or desc:IsA("ClickDetector") or desc:IsA("Highlight") or desc:IsA("BillboardGui") or desc:IsA("Sound") then
            desc:Destroy()
        end
    end
    local model = clone
    if not clone:IsA("Model") then
        model = Instance.new("Model")
        clone.Parent = model
        model.PrimaryPart = clone
    end
    model.Parent = vp
    local cam = Instance.new("Camera", vp)
    vp.CurrentCamera = cam

    local cframe, size = model:GetBoundingBox()
    local dist = size.Magnitude * 0.55
    cam.CFrame = CFrame.new(cframe.Position + Vector3.new(dist, dist, dist), cframe.Position)
end

local function createLootCard(item)
    local okMeta, meta = pcall(getItemMeta, item)
    if not okMeta then meta = nil end
    local card = Instance.new("Frame", listFrame)
    card.Size = UDim2.new(1, -5, 0, 50)
    card.BackgroundColor3 = NX.DarkGrey
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)

    if viewportCount < PERF.MaxViewports then
        viewportCount += 1
        pcall(createViewport, card, item)
        card.Destroying:Once(function() viewportCount = math.max(0, viewportCount - 1) end)
    end

    local nameLbl = Instance.new("TextLabel", card)
    nameLbl.Size = UDim2.new(1, -100, 0, 17)
    nameLbl.Position = UDim2.new(0, 55, 0, 3)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = item.Name
    nameLbl.TextColor3 = NX.White
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 13
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left

    local priceLbl = Instance.new("TextLabel", card)
    priceLbl.Size = UDim2.new(1, -100, 0, 15)
    priceLbl.Position = UDim2.new(0, 55, 0, 20)
    priceLbl.BackgroundTransparency = 1
    priceLbl.Text = "Price: $" .. ((meta and meta.priceStr) or "?")
    priceLbl.TextColor3 = Color3.fromRGB(50, 255, 50)
    priceLbl.Font = Enum.Font.GothamMedium
    priceLbl.TextSize = 12
    priceLbl.TextXAlignment = Enum.TextXAlignment.Left

    local rarityLbl = Instance.new("TextLabel", card)
    rarityLbl.Size = UDim2.new(1, -100, 0, 14)
    rarityLbl.Position = UDim2.new(0, 55, 0, 35)
    rarityLbl.BackgroundTransparency = 1
    rarityLbl.Font = Enum.Font.GothamBlack
    rarityLbl.TextSize = 11
    rarityLbl.TextXAlignment = Enum.TextXAlignment.Left
    local rarityColor = meta and meta.rarityKey and FARM_CONFIG.RarityColors[meta.rarityKey]
    rarityLbl.Text = (meta and meta.rarityKey and FARM_CONFIG.RarityLabels[meta.rarityKey]) or (meta and meta.rarityRaw and string.upper(meta.rarityRaw)) or "RARIDADE ?"
    rarityLbl.TextColor3 = rarityColor or Color3.fromRGB(170, 170, 170)
    rarityLbl.TextStrokeTransparency = 0.3
    rarityLbl.TextStrokeColor3 = (rarityColor and (rarityColor.R + rarityColor.G + rarityColor.B) / 3 < 0.2)
        and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)

    local getBtn = Instance.new("TextButton", card)
    getBtn.Size = UDim2.new(0, 70, 0, 30)
    getBtn.Position = UDim2.new(1, -75, 0.5, -15)
    getBtn.BackgroundColor3 = NX.Green
    getBtn.Text = "GET"
    getBtn.TextColor3 = NX.White
    getBtn.Font = Enum.Font.GothamBold
    getBtn.TextSize = 12
    getBtn.AutoButtonColor = false
    Instance.new("UICorner", getBtn).CornerRadius = UDim.new(0, 6)

    getBtn.MouseButton1Click:Connect(function()
        playSound(SND.CLICK)
        targetLootItem = item
        updateLootESP()
        -- v11.1: GET = teleporta até o item, fica encarando e pega (sem andar, sem pathfinding)
        spamInteract(item, statusLbl, "Looting " .. item.Name, nil, false, true, nil, true)
    end)

    return card
end

local lastListSig = ""
updateLootList = function(silent)
    local folder = getLootFolder()
    if not folder then
        for item, card in pairs(lootCardCache) do
            card:Destroy()
            lootCardCache[item] = nil
        end
        lastListSig = ""
        if not silent then statusLbl.Text = "Status: No Loot Found (Lobby?)" end
        return
    end

    local items = getLootItems(folder)
    if currentSortMode ~= "none" then
        local asc = currentSortMode == "asc"
        local priceOf = {}
        for _, it in ipairs(items) do
            local okM, m = pcall(getItemMeta, it)
            priceOf[it] = (okM and m and m.price) or 0
        end
        table.sort(items, function(a, b)
            if asc then return priceOf[a] < priceOf[b] end
            return priceOf[a] > priceOf[b]
        end)
    end

    local activeSet = {}
    for index, item in ipairs(items) do
        activeSet[item] = true
        local card = lootCardCache[item]
        if not card then
            local okC, newCard = pcall(createLootCard, item)
            if okC and newCard then
                card = newCard
                lootCardCache[item] = card
            end
        end
        if card and card.LayoutOrder ~= index then card.LayoutOrder = index end
    end

    for item, card in pairs(lootCardCache) do
        if not activeSet[item] or not item.Parent then
            card:Destroy()
            lootCardCache[item] = nil
        end
    end

    if not silent then statusLbl.Text = "Status: Found " .. #items .. " items" end
end

-- ================= AUTO EVADE (v9.6: EVITAR o monstro, não fugir dele) =================
-- Ideia: o monstro vira uma "zona de perigo" lembrada pelo script.
--  * Monstro parado num lugar (guardando item) = zona de guarda: o farm IGNORA os itens ali por bastante tempo.
--  * Monstro andando = zona curta que acompanha ele.
--  * Rotas que passam perto de uma zona são recusadas (e o farm vai pro próximo item).
--  * Só recua (poucos passos, direto pra longe) se o monstro chegar realmente perto / te perseguir.
;(function()
    local EVADE = {
        BackoffDistance = 38,  -- monstro mais perto que isso (mesmo atrás de parede) = recua
        AlertDistance = 85,    -- monstro te perseguindo (atributo) dentro disso = recua
        ApproachDistance = 65, -- monstro vindo rápido na sua direção (com visão) dentro disso = recua
        ApproachSpeed = 10,    -- studs/s de aproximação considerada "vindo pra cima"
        SafeDistance = 75,     -- recuo termina quando estiver a essa distância
        MinSpeed = 40,
        MaxSpeed = 150,
        PanicMultiplier = 2.2,
        PanicMinSpeed = 90,
        PanicMaxSpeed = 330,
        MaxBackoffTime = 45,   -- v10.1: fuga longa (antes 15s): só para quando estiver seguro ou passar disso
        UnseenMargin = 12,     -- v10.1: fora da visão do monstro, precisa estar a (distância escolhida + isso)
        SafeHold = 1.5,        -- v10.1: segundos seguidos "seguro" (sem visão / sem detecção) antes de parar a fuga
        Cooldown = 0.8,
        PathAvoid = 16,        -- rota de recuo não pode passar a menos que isso do monstro
        ReplanEvery = 1.0,
        FloorTolerance = 10,   -- monstro em outro andar (altura maior que isso) é ignorado
        SightCheck = true,
        HearDistance = 22,
        ZoneRadius = 55,       -- itens a menos que isso de um monstro andando são pulados
        GuardRadius = 70,      -- itens a menos que isso de um monstro parado (guarda) são pulados
        RouteAvoid = 34,       -- rota não pode chegar a menos que isso do monstro
        GuardTime = 6,         -- segundos parado até virar "guarda"
        GuardMove = 18,        -- se andar mais que isso, deixa de ser guarda
        RoamMemory = 14,       -- segundos lembrando de um monstro andando que sumiu de vista
        GuardMemory = 150,     -- segundos lembrando de um monstro guarda
        RouteTTLNear = 0.35,   -- v11.0: validade (s) da distância por rota quando o monstro está perto
        RouteTTLFar = 1.2,     -- v11.0: validade (s) quando ele está longe (recalcula bem menos)
        FleeMargin = 4,        -- v11.0: destino de fuga precisa estar a (distância configurada + isso) por rota
    }
    EvadeState.cfg = EVADE

    local entityModels = setmetatable({}, weak)
    local function trackEntity(obj)
        if isEntityName(obj.Name) or PRI.isEntityModel(obj) then
            entityModels[obj] = true
        end
    end
    for _, obj in ipairs(Workspace:GetChildren()) do trackEntity(obj) end
    -- v11.0: re-escaneia (Workspace + 1 nível de pastas) pra pegar monstros que nascem fora do Workspace raiz
    local function rescanEntities()
        for _, obj in ipairs(Workspace:GetChildren()) do
            trackEntity(obj)
            if obj:IsA("Folder") then
                for _, c in ipairs(obj:GetChildren()) do trackEntity(c) end
            end
        end
    end
    trackConn(Workspace.ChildAdded:Connect(trackEntity))
    trackConn(Workspace.ChildRemoved:Connect(function(o) entityModels[o] = nil end))

    local entityAlerted
    local sightRP = RaycastParams.new()
    sightRP.FilterType = Enum.RaycastFilterType.Exclude

    -- monstro só conta se estiver no mesmo andar e (opcional) puder te ver
    local function relevant(obj, ePos, pos, d, needSight, ignoreFloor)
        if not ignoreFloor and math.abs(ePos.Y - pos.Y) > EVADE.FloorTolerance and not entityAlerted(obj) then return false end
        if needSight and EVADE.SightCheck and d > EVADE.HearDistance and not entityAlerted(obj) then
            sightRP.FilterDescendantsInstances = {LocalPlayer.Character, obj}
            local from = ePos + Vector3.new(0, 2.5, 0)
            local hit = Workspace:Raycast(from, (pos + Vector3.new(0, 2, 0)) - from, sightRP)
            if hit and hit.Instance.CanCollide and hit.Instance.Transparency < 0.95 then return false end
        end
        return true
    end

    local function nearestEntity(pos, needSight)
        local best, bestPos, bestObj = math.huge, nil, nil
        for obj in pairs(entityModels) do
            if obj.Parent then
                local p = getObjPos(obj)
                if p then
                    local d = (p - pos).Magnitude
                    if d < best and relevant(obj, p, pos, d, needSight) then best, bestPos, bestObj = d, p, obj end
                end
            end
        end
        for _, pl in ipairs(Players:GetPlayers()) do
            local ch = pl.Character
            if pl ~= LocalPlayer and ch and ch.Parent and isEntityPlayer(pl) then
                local root = ch:FindFirstChild("HumanoidRootPart")
                if root then
                    local d = (root.Position - pos).Magnitude
                    if d < best and relevant(ch, root.Position, pos, d, needSight) then best, bestPos, bestObj = d, root.Position, ch end
                end
            end
        end
        if bestPos then return best, bestPos, bestObj end
        return nil
    end

    EvadeState.nearest = nearestEntity

    -- ---------- v10.0: distância POR ROTA até o monstro ----------
    -- Usa o pathfinding com as portas tratadas como ABERTAS (PassThrough) e paredes bloqueando,
    -- então monstro "do outro lado da parede" conta pelo caminho real, não em linha reta.
    -- A linha reta é sempre <= a rota; se ela já passa do raio que importa, nem calcula a rota.
    -- v11.0: cada thread (monitor/fuga e farm) usa o SEU objeto de pathfinding (ComputeAsync cede a execução).
    -- 1ª tentativa com agente normal; se não houver rota, 2ª com agente mais fino (passagens estreitas =
    -- caminho alternativo). Devolve o comprimento da menor rota navegável ou nil se não existir rota.
    local function makeNav()
        local paths = {
            PathfindingService:CreatePath({AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 8}),
            PathfindingService:CreatePath({AgentRadius = 1, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 8}),
        }
        return function(a, b)
            WalkTools.prepareDoors() -- portas viram "abertas" pro cálculo (o monstro passa por elas)
            for _, pth in ipairs(paths) do
                local ok = pcall(pth.ComputeAsync, pth, a, b)
                if ok and pth.Status == Enum.PathStatus.Success then
                    local wps = pth:GetWaypoints()
                    local len = 0
                    for i = 2, #wps do len += (wps[i].Position - wps[i - 1].Position).Magnitude end
                    return math.max(len, (b - a).Magnitude) -- a rota nunca é menor que a reta
                end
            end
            return nil
        end
    end
    local navMonitor = makeNav() -- usado pelo monitor e pela fuga
    local navFarm = makeNav()    -- usado pelo farm (itens perto do monstro)

    local function posKey(v)
        return math.floor(v.X / 4) .. ":" .. math.floor(v.Y / 4) .. ":" .. math.floor(v.Z / 4)
    end

    local routeCache = setmetatable({}, weak) -- [obj] = {t, from, to, dist}

    -- distância do monstro até você pela rota. Beyond o raio que importa, a reta já basta (rota >= reta).
    -- Cache adaptativo: perto recalcula mais, longe bem menos; só refaz se alguém andou o bastante ou venceu.
    local function routeDistance(eObj, ePos, myPos, straight)
        if straight > math.max(EVADE.AlertDistance, EVADE.SafeDistance) then return straight end
        local now = os.clock()
        local c = routeCache[eObj]
        if c then
            local far = c.dist > EVADE.BackoffDistance * 1.8
            local ttl = far and EVADE.RouteTTLFar or EVADE.RouteTTLNear
            local moved = far and 10 or 6
            if now - c.t < ttl and (c.from - myPos).Magnitude < moved and (c.to - ePos).Magnitude < moved then
                return c.dist
            end
        end
        local len = navMonitor(myPos, ePos)
        local dist
        if len then
            dist = len
        elseif math.abs(ePos.Y - myPos.Y) > EVADE.FloorTolerance then
            dist = math.huge -- outro andar sem nenhuma rota: o monstro não alcança você
        else
            dist = straight -- sem rota calculável no mesmo andar: usa a reta (lado seguro)
        end
        routeCache[eObj] = {t = now, from = myPos, to = ePos, dist = dist}
        return dist
    end

    -- monstro mais perto POR ROTA (retorna distância de rota, posição, objeto). Não depende de linha de visão
    -- e enxerga monstros em outros andares (só contam se existir rota até eles).
    local function nearestEntityRoute(pos, needSight)
        local list = {}
        local function consider(obj, p)
            local d = (p - pos).Magnitude
            if relevant(obj, p, pos, d, needSight, true) then list[#list + 1] = {d = d, p = p, obj = obj} end
        end
        for obj in pairs(entityModels) do
            if obj.Parent then
                local p = getObjPos(obj)
                if p then consider(obj, p) end
            end
        end
        for _, pl in ipairs(Players:GetPlayers()) do
            local ch = pl.Character
            if pl ~= LocalPlayer and ch and ch.Parent and isEntityPlayer(pl) then
                local root = ch:FindFirstChild("HumanoidRootPart")
                if root then consider(ch, root.Position) end
            end
        end
        if #list == 0 then return nil end
        table.sort(list, function(a, b) return a.d < b.d end)
        local best
        for i = 1, math.min(#list, 3) do
            local e = list[i]
            local rd = routeDistance(e.obj, e.p, pos, e.d)
            if rd < math.huge and (not best or rd < best.rd) then best = {rd = rd, p = e.p, obj = e.obj} end
            local nxt = list[i + 1]
            if best and (not nxt or nxt.d >= best.rd) then break end -- reta do próximo já é maior que a melhor rota
        end
        if not best then return nil end
        return best.rd, best.p, best.obj
    end

    -- v10.1: o monstro te VÊ? Testa vários pontos do corpo (cabeça, peito, pés e os dois lados), porque
    -- uma lápide/árvore na frente de um único raio dava "fora da visão" e a fuga parava cedo demais.
    -- Parede, porta fechada e objeto sólido bloqueiam; vidro/parte transparente não.
    local function monsterSees(eObj, ePos, pos)
        sightRP.FilterDescendantsInstances = {LocalPlayer.Character, eObj}
        local eye = ePos + Vector3.new(0, 2.5, 0)
        local flat = Vector3.new(pos.X - ePos.X, 0, pos.Z - ePos.Z)
        local side = flat.Magnitude > 0.1 and Vector3.new(-flat.Z, 0, flat.X).Unit * 1.6 or Vector3.new(1.6, 0, 0)
        local targets = {
            pos + Vector3.new(0, 2, 0),      -- cabeça
            pos,                             -- peito
            pos + Vector3.new(0, -2, 0),     -- pés
            pos + side + Vector3.new(0, 1, 0),
            pos - side + Vector3.new(0, 1, 0),
        }
        for _, tp in ipairs(targets) do
            local hit = Workspace:Raycast(eye, tp - eye, sightRP)
            if not hit or not (hit.Instance.CanCollide and hit.Instance.Transparency < 0.95) then
                return true
            end
        end
        return false
    end

    -- distância escolhida pelo usuário (aba MAIN) manda no recuo, no fim do recuo e na rota
    local function applyKeep()
        local k = FARM_CONFIG.Escape.KeepDistance
        EVADE.BackoffDistance = k
        EVADE.SafeDistance = k + 45
        EVADE.RouteAvoid = math.max(16, k) -- v11.0: a distância configurada é o mínimo (antes k - 4)
    end
    EvadeState.applyKeep = applyKeep
    applyKeep()

    local ALERT_KEYS = {"chase", "target", "hunt", "alert", "aggro", "detect", "spotted", "attack", "seen"}
    local function alertKey(name)
        local l = string.lower(name)
        for _, k in ipairs(ALERT_KEYS) do
            if string.find(l, k, 1, true) then return true end
        end
        return false
    end
    local function isMine(v)
        return v == true or v == LocalPlayer or v == LocalPlayer.Name or v == LocalPlayer.UserId
            or (LocalPlayer.Character ~= nil and v == LocalPlayer.Character)
    end
    function entityAlerted(obj)
        if not obj or not obj.Parent then return false end
        local ok, attrs = pcall(obj.GetAttributes, obj)
        if ok and attrs then
            for k, v in pairs(attrs) do
                if alertKey(k) and isMine(v) then return true end
            end
        end
        for _, c in ipairs(obj:GetChildren()) do
            if c:IsA("ValueBase") and alertKey(c.Name) and isMine(c.Value) then return true end
        end
        return false
    end

    -- ---------- zonas de perigo (memória dos monstros) ----------
    local zones = {} -- [obj] = {pos, seen, anchor, anchorT, guard}

    local function zoneActive(z, now)
        local ttl = z.guard and EVADE.GuardMemory or EVADE.RoamMemory
        return now - z.seen <= ttl
    end

    local function touchZone(obj, p, now)
        local z = zones[obj]
        if not z then
            z = {anchor = p, anchorT = now, guard = false}
            zones[obj] = z
        end
        z.pos, z.seen = p, now
        if (p - z.anchor).Magnitude > EVADE.GuardMove then
            z.anchor, z.anchorT, z.guard = p, now, false
        elseif not z.guard and now - z.anchorT >= EVADE.GuardTime then
            z.guard = true
        end
    end

    local function updateZones()
        local now = os.clock()
        for obj in pairs(entityModels) do
            if obj.Parent then
                local p = getObjPos(obj)
                if p then touchZone(obj, p, now) end
            end
        end
        for _, pl in ipairs(Players:GetPlayers()) do
            local ch = pl.Character
            if pl ~= LocalPlayer and ch and ch.Parent and isEntityPlayer(pl) then
                local root = ch:FindFirstChild("HumanoidRootPart")
                if root then touchZone(ch, root.Position, now) end
            end
        end
        for obj, z in pairs(zones) do
            if not zoneActive(z, now) then zones[obj] = nil end
        end
    end

    -- v11.0: distância navegável da última posição do monstro (zona) até um ponto, com cache por ponto
    local zoneNav = setmetatable({}, weak) -- [obj] = {n = qtd, [chave] = {t, zp, d}}
    local function navDistToZone(zobj, z, pos, straight)
        local per = zoneNav[zobj]
        if not per then per = {n = 0}; zoneNav[zobj] = per end
        local k = posKey(pos)
        local c = per[k]
        local now = os.clock()
        if c and now - c.t < 1.5 and (c.zp - z.pos).Magnitude < 6 then return c.d end
        local len = navFarm(z.pos, pos)
        local d
        if len then
            d = len
        elseif math.abs(z.pos.Y - pos.Y) > EVADE.FloorTolerance then
            d = math.huge -- outro andar sem rota: não alcança
        else
            d = straight
        end
        if per.n > 60 then table.clear(per); per.n = 0 end
        if not c then per.n += 1 end
        per[k] = {t = now, zp = z.pos, d = d}
        return d
    end

    -- posição (item) dentro de uma zona de perigo? Raio = o maior entre o da zona e a distância configurada,
    -- medido pela ROTA do monstro até o ponto (a reta só serve de filtro barato: rota >= reta)
    local function isDangerPos(pos)
        local now = os.clock()
        local keep = FARM_CONFIG.Escape.KeepDistance
        for zobj, z in pairs(zones) do
            if zoneActive(z, now) then
                local r = math.max(z.guard and EVADE.GuardRadius or EVADE.ZoneRadius, keep)
                local straight = (z.pos - pos).Magnitude
                if straight <= r and navDistToZone(zobj, z, pos, straight) <= r then
                    return true, z.pos
                end
            end
        end
        return false
    end

    -- rota (lista de Vector3) chega perto demais de algum monstro?
    -- se você já está perto, só recusa a rota se ela se aproximar ainda mais
    local function routeBlocked(pts)
        if not pts or #pts == 0 then return false end
        local now = os.clock()
        for _, z in pairs(zones) do
            if zoneActive(z, now) then
                local avoid = z.guard and (EVADE.RouteAvoid + 6) or EVADE.RouteAvoid
                local lim = math.min(avoid, (pts[1] - z.pos).Magnitude - 3)
                if lim > 0 then
                    for i = 1, #pts do
                        local a = pts[i]
                        local b = pts[i + 1] or a
                        local steps = math.max(1, math.ceil((b - a).Magnitude / 6))
                        for s = 0, steps do
                            local p = a:Lerp(b, s / steps)
                            if math.abs(p.Y - z.pos.Y) <= EVADE.FloorTolerance and (p - z.pos).Magnitude < lim then
                                return true
                            end
                        end
                    end
                end
            end
        end
        return false
    end

    EvadeState.isDangerPos = isDangerPos
    EvadeState.routeBlocked = routeBlocked
    EvadeState.dangerAt = isDangerPos

    -- ---------- rastreio de aproximação ----------
    local track = {obj = nil, pos = nil, t = 0, approach = 0, speed = 0}
    local function updateTrack(eObj, ePos, myPos)
        local now = os.clock()
        if track.obj ~= eObj then
            track.obj, track.pos, track.t, track.approach, track.speed = eObj, ePos, now, 0, 0
            return
        end
        local dt = now - track.t
        if dt >= 0.25 then
            local v = (ePos - track.pos) / dt
            local toMe = myPos - ePos
            track.approach = toMe.Magnitude > 0.1 and v:Dot(toMe.Unit) or 0
            track.speed = track.speed * 0.5 + v.Magnitude * 0.5 -- v22.0: velocidade estimada do monstro
            track.pos, track.t = ePos, now
        end
    end

    local function isAlerted(d, eObj)
        return d <= EVADE.BackoffDistance
            or (track.approach > EVADE.ApproachSpeed and d <= EVADE.ApproachDistance)
            or entityAlerted(eObj)
    end

    local function fleeSpeed()
        local E = FARM_CONFIG.Escape
        return math.clamp(E.FleeSpeed, E.MinSpeed, E.SpeedCap) -- v22.0: velocidade única; nunca passa do teto aceito
    end

    local blacklist = {}
    local function keyOf(v)
        return math.floor(v.X / 4) .. ":" .. math.floor(v.Y / 4) .. ":" .. math.floor(v.Z / 4)
    end

    local function groundAt(pos, ignore)
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        rp.FilterDescendantsInstances = {LocalPlayer.Character, ignore}
        local hit = Workspace:Raycast(pos + Vector3.new(0, 4, 0), Vector3.new(0, -30, 0), rp)
        return hit and hit.Position or nil
    end

    -- trilha de lugares seguros por onde você passou (sempre alcançáveis): melhor destino de recuo
    local trail = {}
    local function pushTrail(pos)
        local last = trail[#trail]
        if last and (pos - last).Magnitude < 12 then return end
        trail[#trail + 1] = pos
        if #trail > 12 then table.remove(trail, 1) end
    end

    -- =====================================================================================
    -- v22.0: FUGA INTELIGENTE
    --  * teste de BECO SEM SAÍDA: raios em leque no destino; precisa ter uma saída que NÃO aponte pro monstro
    --  * teste de CORRIDA: o monstro (pela rota dele) não pode chegar ao destino antes de você
    --  * VOLTAS: prefere destinos do lado oposto de prateleiras/blocos (monstro precisa dar a volta)
    --    e penaliza destinos repetidos recentemente (faz curvas em vez de ir e voltar)
    --  * DESTINO PERSISTENTE: mantém o destino enquanto ele continuar seguro (sem vai-e-volta)
    -- =====================================================================================
    local OPEN_RAYS = 16
    local OPEN_LEN = 24
    local openRP = RaycastParams.new()
    openRP.FilterType = Enum.RaycastFilterType.Exclude

    -- saídas (arcos livres) de um ponto. away = saídas que não apontam na direção do monstro
    local function exitsAt(p, ePos)
        openRP.FilterDescendantsInstances = {LocalPlayer.Character}
        local origin = p + Vector3.new(0, 2.5, 0)
        local free = {}
        for k = 0, OPEN_RAYS - 1 do
            local a = k * (2 * math.pi / OPEN_RAYS)
            local dir = Vector3.new(math.cos(a), 0, math.sin(a))
            local hit = Workspace:Raycast(origin, dir * OPEN_LEN, openRP)
            local blocked = hit ~= nil and hit.Instance.CanCollide and hit.Instance.Transparency < 0.95
                and not (hit.Instance.Parent and hit.Instance.Parent:FindFirstChildOfClass("Humanoid"))
            free[k] = not blocked
        end
        local toE = Vector3.new(ePos.X - p.X, 0, ePos.Z - p.Z)
        toE = toE.Magnitude > 0.1 and toE.Unit or Vector3.new(1, 0, 0)
        local arcs, away = 0, 0
        for k = 0, OPEN_RAYS - 1 do
            if free[k] and not free[(k - 1) % OPEN_RAYS] then
                local len = 0
                while len < OPEN_RAYS and free[(k + len) % OPEN_RAYS] do len += 1 end
                arcs += 1
                local mid = (k + (len - 1) / 2) * (2 * math.pi / OPEN_RAYS)
                local dv = Vector3.new(math.cos(mid), 0, math.sin(mid))
                if dv:Dot(toE) < 0.35 then away += 1 end
                if len >= OPEN_RAYS then break end
            end
        end
        if arcs == 0 and free[0] then arcs, away = 1, 1 end -- tudo livre (área aberta)
        return arcs, away
    end

    local lastDeadEnds = 0
    local recentGoals = {}
    local function recentPenalty(p)
        local now, pen = os.clock(), 0
        for i = #recentGoals, 1, -1 do
            local g = recentGoals[i]
            if now - g.t > 25 then
                table.remove(recentGoals, i)
            elseif (g.pos - p).Magnitude < 22 then
                pen += 25
            end
        end
        return pen
    end

    -- velocidade estimada do monstro (pelo rastreio), com piso e margem
    local function monsterSpeed()
        return math.clamp(math.max(track.speed or 0, 22) * 1.1, 22, 80)
    end

    local function candidates(myPos, ePos, strict)
        local list = {}
        local toE = ePos - myPos
        local curD = toE.Magnitude
        local function add(p, bonus)
            if not p then return end
            local toP = p - myPos
            local dMe, dE = toP.Magnitude, (p - ePos).Magnitude
            if dMe < 10 or dE < curD + 12 then return end -- tem que realmente aumentar a distância
            local bl = blacklist[keyOf(p)]
            if bl and bl > os.clock() then return end
            if curD > 0.1 and toE.Unit:Dot(toP.Unit) > 0.2 then return end
            local hideBonus = 0
            sightRP.FilterDescendantsInstances = {LocalPlayer.Character}
            local eye = ePos + Vector3.new(0, 2.5, 0)
            local hh = Workspace:Raycast(eye, (p + Vector3.new(0, 2, 0)) - eye, sightRP)
            if hh and hh.Instance.CanCollide and hh.Instance.Transparency < 0.95 then hideBonus = 45 end -- esconder pesa mais
            list[#list + 1] = {pos = p, score = math.min(dE, 200) - dMe * 0.2 + (bonus or 0) + hideBonus}
        end
        for i = #trail, 1, -1 do
            add(groundAt(trail[i]), 10)
        end
        for _, r in ipairs({35, 55, 80, 110, 150}) do
            for k = 0, 15 do
                local a = k * math.pi / 8
                local g = groundAt(myPos + Vector3.new(math.cos(a) * r, 0, math.sin(a) * r))
                if g then add(g, 0) end
            end
        end
        table.sort(list, function(a, b) return a.score > b.score end)

        -- v22.0: teste de beco sem saída só nos melhores (raios custam)
        lastDeadEnds = 0
        local out = {}
        for i = 1, math.min(#list, 16) do
            local c = list[i]
            local arcs, away = exitsAt(c.pos, ePos)
            c.arcs = arcs
            if strict and away == 0 then
                lastDeadEnds += 1
            else
                c.score += math.min(arcs, 4) * 6 + (away > 0 and 10 or -20)
                out[#out + 1] = c
            end
        end
        table.sort(out, function(a, b) return a.score > b.score end)
        return out
    end

    -- devolve destino, waypoints e um texto curto com o motivo. strict=true aplica beco + corrida
    local function planBackoff(myPos, ePos, strict, urgent)
        local path = PathfindingService:CreatePath({
            AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 5,
        })
        local keep = FARM_CONFIG.Escape.KeepDistance
        local mS, mySpeed = monsterSpeed(), fleeSpeed()
        local maxTry, want = urgent and 7 or 10, urgent and 2 or 4
        local tried, found = 0, 0
        local best, bestScore = nil, -math.huge
        local rejRace, rejNear, rejPath = 0, 0, 0
        local list = candidates(myPos, ePos, strict)
        local deadEnds = lastDeadEnds
        for _, c in ipairs(list) do
            if tried >= maxTry or found >= want or not hubAlive then break end
            tried += 1
            local straightE = (c.pos - ePos).Magnitude
            -- destino só vale se a ROTA do monstro até ele for >= distância configurada (+ margem)
            local navE = navMonitor(ePos, c.pos) or straightE
            if navE < keep + EVADE.FleeMargin then
                blacklist[keyOf(c.pos)] = os.clock() + 4
                rejNear += 1
                continue
            end
            local ok = pcall(path.ComputeAsync, path, myPos, c.pos)
            local valid, lead, plen = false, 0, 0
            if ok and path.Status == Enum.PathStatus.Success then
                local wps = path:GetWaypoints()
                local safe = true
                for _, wp in ipairs(wps) do
                    if (wp.Position - ePos).Magnitude < EVADE.PathAvoid then safe = false break end
                end
                if safe then
                    -- rota não pode começar indo na direção do monstro nem fazer desvio gigante
                    local toE = ePos - myPos
                    local first = wps[2] and (wps[2].Position - myPos) or nil
                    if first and first.Magnitude > 0.5 and toE.Magnitude > 0.1 and first.Unit:Dot(toE.Unit) > 0.5 then
                        safe = false
                    end
                    for i = 2, #wps do plen += (wps[i].Position - wps[i - 1].Position).Magnitude end
                    if plen > math.max((c.pos - myPos).Magnitude * 3, 40) then safe = false end
                end
                if safe then
                    -- v22.0: teste de corrida (você precisa chegar antes do monstro)
                    lead = navE / mS - plen / mySpeed
                    if strict and lead < 0.5 then
                        rejRace += 1
                        blacklist[keyOf(c.pos)] = os.clock() + 3
                    else
                        valid = true
                        -- v22.0: monstro precisa dar a volta (prateleira/bloco no meio) = bom pra despistar
                        local ratio = navE / math.max(straightE, 1)
                        local final = c.score + math.clamp(ratio - 1, 0, 1.5) * 30
                            + math.clamp(lead, -3, 6) * 6 - recentPenalty(c.pos) - plen * 0.05
                        found += 1
                        if final > bestScore then
                            bestScore = final
                            best = {pos = c.pos, wps = wps,
                                info = ("saídas %d | folga %.1fs | volta x%.1f"):format(c.arcs or 0, lead, ratio)}
                        end
                    end
                end
                if not safe then rejPath += 1 end -- rota ruim (perto do monstro / começa indo nele / desvio gigante)
            else
                rejPath += 1
                blacklist[keyOf(c.pos)] = os.clock() + 8
            end
        end
        if best then
            recentGoals[#recentGoals + 1] = {pos = best.pos, t = os.clock()}
            if #recentGoals > 6 then table.remove(recentGoals, 1) end
            return best.pos, best.wps, best.info
        end
        return nil, nil, ("sem destino: beco %d, corrida %d, perto %d, rota %d"):format(deadEnds, rejRace, rejNear, rejPath)
    end

    -- o destino atual continua bom? (barato: 1 consulta de rota do monstro)
    local function goalStillSafe(goal, wps, wpi, myPos, ePos, speed)
        if not goal or not wps then return false end
        local keep = FARM_CONFIG.Escape.KeepDistance
        local straightE = (goal - ePos).Magnitude
        local navE = navMonitor(ePos, goal) or straightE
        if navE < keep + EVADE.FleeMargin - 6 then return false end
        local rem, prev = 0, myPos
        for i = wpi, #wps do
            local p = wps[i].Position
            rem += (p - prev).Magnitude
            prev = p
            if (p - ePos).Magnitude < EVADE.PathAvoid then return false end
        end
        return navE / monsterSpeed() - rem / speed >= -0.3
    end

    -- rota (lista de Vector3) mantém margem extra de TODAS as zonas de monstro?
    local function routeClear(pts, extra)
        local now = os.clock()
        for _, z in pairs(zones) do
            if zoneActive(z, now) then
                local avoid = (z.guard and (EVADE.RouteAvoid + 6) or EVADE.RouteAvoid) + (extra or 0)
                local lim = math.min(avoid, (pts[1] - z.pos).Magnitude - 3)
                if lim > 0 then
                    for i = 1, #pts do
                        local a = pts[i]
                        local b = pts[i + 1] or a
                        local steps = math.max(1, math.ceil((b - a).Magnitude / 6))
                        for s = 0, steps do
                            local p = a:Lerp(b, s / steps)
                            if math.abs(p.Y - z.pos.Y) <= EVADE.FloorTolerance and (p - z.pos).Magnitude < lim then
                                return false
                            end
                        end
                    end
                end
            end
        end
        return true
    end

    -- =====================================================================================
    -- v22.0: AUTO EVADE indo pro item com DESVIO
    -- Quando a rota até o item passa perto do monstro, em vez de largar o item tenta uma rota
    -- alternativa: passa por um ponto no anel em volta da zona do monstro (fora da distância
    -- configurada) e segue daí até o item. Devolve a lista de waypoints ou nil.
    -- =====================================================================================
    function EvadeState.planDetour(myPos, targetPos, targetObj)
        local now = os.clock()
        local zone, zd = nil, math.huge
        local ab = targetPos - myPos
        local l2 = ab:Dot(ab)
        for _, z in pairs(zones) do
            if zoneActive(z, now) and math.abs(z.pos.Y - myPos.Y) <= EVADE.FloorTolerance then
                local t = l2 > 0 and math.clamp((z.pos - myPos):Dot(ab) / l2, 0, 1) or 0
                local d = (myPos + ab * t - z.pos).Magnitude
                if d < zd then zone, zd = z, d end
            end
        end
        if not zone then return nil end
        local avoid = zone.guard and (EVADE.RouteAvoid + 6) or EVADE.RouteAvoid
        local floorY = myPos.Y - 3
        local vias = {}
        for _, R in ipairs({avoid + 12, avoid + 28}) do
            for k = 0, 23 do
                local a = k * math.pi / 12
                local g = groundAt(zone.pos + Vector3.new(math.cos(a) * R, 0, math.sin(a) * R))
                if g and math.abs(g.Y - floorY) < 3.5 then
                    vias[#vias + 1] = {p = g, cost = (g - myPos).Magnitude + (g - targetPos).Magnitude}
                end
            end
        end
        table.sort(vias, function(a, b) return a.cost < b.cost end)

        local path = PathfindingService:CreatePath({
            AgentRadius = 2.5, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 4,
        })
        local straight = (myPos - targetPos).Magnitude
        local tries, tried = 0, {}
        for _, v in ipairs(vias) do
            if tries >= 6 or not hubAlive then break end
            local near = false
            for _, q in ipairs(tried) do
                if (q - v.p).Magnitude < 14 then near = true break end
            end
            if not near then
                tried[#tried + 1] = v.p
                tries += 1
                local ok = pcall(path.ComputeAsync, path, myPos, v.p)
                if ok and path.Status == Enum.PathStatus.Success then
                    local w1 = path:GetWaypoints()
                    local goal2, w2 = WalkTools.plan(path, v.p, targetPos, targetObj)
                    if goal2 and w2 then
                        local pts, list = {myPos}, {}
                        for i, w in ipairs(w1) do
                            list[#list + 1] = w
                            if i > 1 then pts[#pts + 1] = w.Position end
                        end
                        for i = 2, #w2 do
                            list[#list + 1] = w2[i]
                            pts[#pts + 1] = w2[i].Position
                        end
                        local len = 0
                        for i = 2, #pts do len += (pts[i] - pts[i - 1]).Magnitude end
                        if len <= straight * 3.5 + 80 and routeClear(pts, 4) then
                            list.smoothed = true -- sem atalho: o atalho cortaria a quina do desvio
                            return list, len
                        end
                    end
                end
            end
        end
        return nil
    end

    local function evLog(msg)
        statusLbl.Text = "Status: Evade - " .. msg
    end

    -- recuo curto: só quando o monstro chegou realmente perto / te persegue
    local function backoff(startPanic)
        EvadeState.active = true
        EvadeState.count += 1
        isCollecting = true
        pcall(FaceTools.stop)
        task.wait(0.05)

        local panic = startPanic
        local t0 = os.clock()
        local goal, wps, wpi, planT = nil, nil, 2, 0
        local nextPlanAt, planInfo, relaxed = 0, "", false
        local fallbackAngle, fbT, calmT = 0, 0, nil
        local seenNow = true
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        evLog(panic and "monster close! backing off fast" or "monster near, backing off")
        if panic then playSound(SND.ERROR) end

        local ok, err = pcall(function()
            while hubAlive and EvadeState.enabled do
                local dt = RunService.Heartbeat:Wait()
                if dt > 0.05 then dt = 0.05 end -- v9.8: passo máximo por frame menor (servidor aceita melhor)
                local char, hrp, hum = getChar()
                if not hrp then return end
                local d, ePos, eObj = nearestEntityRoute(hrp.Position)
                if not d then return end -- nenhum monstro relevante (outro andar etc.)
                if os.clock() - t0 > EVADE.MaxBackoffTime then return end

                updateTrack(eObj, ePos, hrp.Position)
                if isAlerted(d, eObj) then
                    if not panic then playSound(SND.ERROR) end
                    panic = true
                elseif panic and d > EVADE.BackoffDistance + 20 and track.approach < 5 then
                    panic = false
                end
                local speed = fleeSpeed()

                EvadeState.lastThreat = {pos = ePos, t = os.clock()}
                -- v10.1: a fuga só termina quando está SEGURO por SafeHold segundos seguidos:
                --  * fora da visão do monstro (multi-raio) e a (distância escolhida + margem) por rota; OU
                --  * monstro não está te detectando e você está bem longe (distância de segurança)
                seenNow = monsterSees(eObj, ePos, hrp.Position)
                local detecting = entityAlerted(eObj)
                local safeNow = (not seenNow and d >= EVADE.BackoffDistance + EVADE.UnseenMargin)
                    or (not detecting and d >= EVADE.SafeDistance)
                if safeNow then
                    calmT = calmT or os.clock()
                    if os.clock() - calmT >= EVADE.SafeHold then return end
                else
                    calmT = nil
                end

                -- v22.0: destino PERSISTENTE. Só planeja de novo quando acabou o caminho, o caminho foi bloqueado
                -- ou o destino ficou inseguro (monstro chegando nele / vai chegar antes de você).
                local smart = FARM_CONFIG.Escape.Smart
                local needPlan = false
                if smart then
                    if not wps or wpi > #wps then
                        needPlan = true
                    elseif os.clock() - planT > 0.5 then
                        planT = os.clock()
                        if not goalStillSafe(goal, wps, wpi, hrp.Position, ePos, speed) then
                            needPlan = true
                            planInfo = "destino ficou inseguro - replanejando"
                        end
                    end
                end
                if needPlan and os.clock() >= nextPlanAt then
                    local why
                    goal, wps, why = planBackoff(hrp.Position, ePos, true, panic)
                    relaxed = false
                    if not goal then
                        -- nenhum destino passou nos testes: relaxa (sem beco/corrida) pra não ficar parado
                        goal, wps, why = planBackoff(hrp.Position, ePos, false, panic)
                        relaxed = goal ~= nil
                        if not goal then nextPlanAt = os.clock() + 0.5 end
                    end
                    planInfo = (relaxed and "RELAXADO | " or "") .. tostring(why)
                    wpi, planT = 2, os.clock()
                    char, hrp, hum = getChar()
                    if not hrp then return end
                end

                rp.FilterDescendantsInstances = {char}
                local res
                if wps and wps[wpi] then
                    res = WalkTools.glideMove(hrp, hum, wps[wpi].Position, speed, dt, rp)
                    if res == "ok" then
                        wpi += 1
                    elseif res == "blocked" then
                        WalkTools.openDoorsNear(hrp.Position, nil, true)
                        if goal then blacklist[keyOf(goal)] = os.clock() + 8 end
                        wps = nil
                    end
                else
                    local away = Vector3.new(hrp.Position.X - ePos.X, 0, hrp.Position.Z - ePos.Z)
                    if away.Magnitude < 0.1 then away = Vector3.new(1, 0, 0) end
                    if os.clock() - fbT > 0.4 then
                        fbT = os.clock()
                        local bestA, bestL = 0, -1
                        for _, a in ipairs({0, 0.6, -0.6, 1.2, -1.2, 1.8, -1.8, 2.4, -2.4, math.pi}) do
                            local dv = CFrame.Angles(0, a, 0) * away.Unit
                            local hit = Workspace:Raycast(hrp.Position, dv * 20, rp)
                            local len = hit and hit.Distance or 20
                            if len > bestL + 0.5 then bestA, bestL = a, len end
                        end
                        fallbackAngle = bestA
                    end
                    local dir = CFrame.Angles(0, fallbackAngle, 0) * away.Unit
                    local offset = hum.HipHeight + hrp.Size.Y / 2
                    local g = hrp.Position + dir * 8
                    res = WalkTools.glideMove(hrp, hum, Vector3.new(g.X, hrp.Position.Y - offset, g.Z), speed, dt, rp)
                    if res == "blocked" then
                        fbT = 0
                    end
                end

                statusLbl.Text = ("Status: Evade - %s | monster %d studs (%s) | speed %d | %s")
                    :format(panic and "FLYING AWAY FAST" or "flying away", d, seenNow and "sees you" or "hidden", speed,
                        smart and planInfo or "fuga simples")
            end
        end)
        if not ok then warn("[NexusHub] Auto Evade error: " .. tostring(err)) end

        EvadeState.active = false
        EvadeState.nextAllowed = os.clock() + EVADE.Cooldown
        isCollecting = false
        pcall(unstuckCharacter)
        evLog("safe - picking another item")
    end

    task.spawn(function()
        local trailT, rescanT = 0, 0
        while hubAlive do
            task.wait(0.15)
            if os.clock() - rescanT > 4 then
                rescanT = os.clock()
                pcall(rescanEntities) -- v11.0: rastreio contínuo (pega monstros novos/aninhados)
            end
            pcall(updateZones) -- memória dos monstros roda sempre (o farm usa pra pular itens)
            if EvadeState.enabled and not EvadeState.active then
                local _, hrp = getChar()
                if hrp then
                    local now = os.clock()
                    if now >= EvadeState.nextAllowed then
                        local d, ePos, eObj = nearestEntityRoute(hrp.Position)
                        if d then
                            updateTrack(eObj, ePos, hrp.Position)
                            local trigger = d <= EVADE.BackoffDistance
                                or (d <= EVADE.AlertDistance and entityAlerted(eObj))
                                or (d <= EVADE.ApproachDistance and track.approach > EVADE.ApproachSpeed
                                    and nearestEntity(hrp.Position, true) ~= nil)
                            if trigger then backoff(isAlerted(d, eObj)) end
                        end
                    end
                    if now - trailT > 1 then
                        trailT = now
                        if not isDangerPos(hrp.Position) then pushTrail(hrp.Position) end
                    end
                end
            end
        end
    end)
end)()

-- ================= CONFIGURAÇÕES SALVAS =================
local SETTINGS_FILE = "NexusHub_settings.json"
local settingsSaveQueued = false

saveSettings = function()
    if not (writefile and hubAlive) or settingsSaveQueued then return end
    settingsSaveQueued = true
    task.delay(0.5, function()
        settingsSaveQueued = false
        local p = toggleBtn.Position
        pcall(function()
            writefile(SETTINGS_FILE, HttpService:JSONEncode({
                sortMode = currentSortMode,
                tpCooldown = FARM_CONFIG.TeleportCooldown,
                flySpeed = WALK.GlideSpeed,
                walkSpeed = WALK.WalkSpeed,
                escSmart = FARM_CONFIG.Escape.Smart,
                escFlee = FARM_CONFIG.Escape.FleeSpeed,
                moneyLimit = FARM_CONFIG.Escape.MoneyLimit,
                escKeep = FARM_CONFIG.Escape.KeepDistance,
                speedsV = 2, -- v10.1: velocidades salvas já são as novas (padrão 35)
                pauseDur = WALK.RoutePauseDuration,
                maxSpeed = PRI.speedCap,
                keyHub = HubKeys.encode(HubKeys.binds.hub),
                keyExit = HubKeys.encode(HubKeys.binds.exit),
                btnX = p.X.Offset,
                btnY = p.Y.Offset,
                version = NEXUS_VERSION,
            }))
        end)
    end)
end

local function loadSettings()
    if not (isfile and readfile) then return end
    local ok, data = pcall(function()
        if isfile(SETTINGS_FILE) then return HttpService:JSONDecode(readfile(SETTINGS_FILE)) end
    end)
    if not ok or type(data) ~= "table" then return end
    if data.sortMode == "asc" or data.sortMode == "desc" or data.sortMode == "none" then
        currentSortMode = data.sortMode
    end
    if type(data.tpCooldown) == "number" then
        FARM_CONFIG.TeleportCooldown = math.clamp(data.tpCooldown, 5, 60)
    end
    -- v10.1: arquivo antigo (sem speedsV) tinha as velocidades antigas (45/45/90): ignora e usa o novo padrão 35
    local newSpeeds = data.speedsV == 2
    if newSpeeds and type(data.flySpeed) == "number" then
        WALK.GlideSpeed = math.max(15, data.flySpeed)
    end
    if type(data.walkSpeed) == "number" then
        WALK.WalkSpeed = math.max(16, data.walkSpeed)
    end
    noteLbl.Text = speedLabelText()
    local E = FARM_CONFIG.Escape
    if type(data.escSmart) == "boolean" then E.Smart = data.escSmart end
    -- v22.0: velocidade única (arquivos antigos tinham recuo + fuga: usa a maior das duas)
    if newSpeeds and (type(data.escFlee) == "number" or type(data.escRetreat) == "number") then
        local v = math.max(tonumber(data.escFlee) or 0, tonumber(data.escRetreat) or 0)
        E.FleeSpeed = math.clamp(v, E.MinSpeed, E.SpeedCap)
    end
    if type(data.moneyLimit) == "number" then E.MoneyLimit = math.clamp(data.moneyLimit, 0, 10000000) end
    if type(data.escKeep) == "number" then
        E.KeepDistance = math.clamp(data.escKeep, E.MinKeep, E.MaxKeep)
        if EvadeState.applyKeep then EvadeState.applyKeep() end
    end
    if type(data.pauseDur) == "number" then WALK.RoutePauseDuration = math.clamp(data.pauseDur, 0, 10) end
    if type(data.maxSpeed) == "number" then
        PRI.speedCap = math.clamp(data.maxSpeed, 16, 100)
        if PRI.refreshSpeedCap then PRI.refreshSpeedCap() end
    end
    if E.refreshUI then E.refreshUI() end
    if data.keyHub ~= nil then HubKeys.binds.hub = HubKeys.decode(data.keyHub) end
    if data.keyExit ~= nil then HubKeys.binds.exit = HubKeys.decode(data.keyExit) end
    if HubKeys.refresh then HubKeys.refresh() end
    if type(data.btnX) == "number" and type(data.btnY) == "number" then
        local vp = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
        toggleBtn.Position = UDim2.fromOffset(math.clamp(data.btnX, 0, vp.X - 80), math.clamp(data.btnY, 0, vp.Y - 80))
    end
end
loadSettings()

-- ================= NAVEGAÇÃO =================
local function togglePanel()
    playSound(SND.CLICK)
    if HubKeys.capturing then HubKeys.capturing = nil; if HubKeys.refresh then HubKeys.refresh() end end
    if not main.Visible then
        main.Visible = true
        main:SetAttribute("Minimized", false)
        local mbtn = header:FindFirstChild("MinimizeBtn")
        if mbtn then mbtn.Text = "-" end
        main.Size = UDim2.fromOffset(0, 0)
        main.Position = UDim2.new(0.5, 0, 0.5, 0)
        TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(320, 400), Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
    else
        local tween = TweenService:Create(main, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.fromOffset(0, 0), Position = UDim2.new(0.5, 0, 0.5, 0)})
        tween:Play()
        tween.Completed:Once(function() main.Visible = false end)
    end
end

local function setTab(activeTab, activeContent)
    if HubKeys.capturing then HubKeys.capturing = nil; if HubKeys.refresh then HubKeys.refresh() end end
    for _, tab in ipairs({btnMainTab, btnVisualsTab, btnLootTab, btnConfigTab}) do
        local isAct = (tab == activeTab)
        TweenService:Create(tab, TweenInfo.new(0.2), {
            BackgroundColor3 = isAct and NX.PurpleMain or NX.DarkGrey,
            TextColor3 = isAct and NX.White or Color3.fromRGB(150, 150, 150),
        }):Play()
    end
    for _, content in ipairs({contentMain, contentVisuals, contentLoot, contentConfig}) do
        if content == activeContent then
            content.Visible = true
            content.Position = UDim2.new(0, 30, 0, 85)
            TweenService:Create(content, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 85)}):Play()
        else
            content.Visible = false
        end
    end
    if activeContent == contentLoot then gearTween:Play() else gearTween:Pause() end
end

local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
toggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = toggleBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false; saveSettings() end
        end)
    end
end)

toggleBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

trackConn(UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        toggleBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end))

toggleBtn.MouseButton1Click:Connect(function()
    if not dragging then togglePanel() end
end)

trackConn(UserInputService.InputBegan:Connect(function(input, processed)
    if HubKeys.capturing then
        if HubKeys.capture then HubKeys.capture(input) end
        return
    end
    if processed then return end
    if HubKeys.matches(HubKeys.binds.hub, input) then
        togglePanel()
    elseif HubKeys.matches(HubKeys.binds.exit, input) and HubKeys.tpExit then
        task.spawn(HubKeys.tpExit)
    end
end))

local function shutdownHub()
    hubAlive = false
    isAutoFarmEnabled = false
    EvadeState.enabled = false
    autoFarmSession += 1

    isPlayerEspEnabled, isEntityEspEnabled, isLootEspEnabled = false, false, false
    targetLootItem = nil
    for _, group in pairs(espCache) do clearEspGroup(group) end

    if isInstantPromptEnabled then pcall(toggleInstantPrompt, false) end

    if not shadowsEnabled then
        shadowsEnabled = true
        pcall(function()
            Lighting.GlobalShadows = (savedLighting and savedLighting.GlobalShadows) ~= false
            setAllCastShadow(true)
        end)
    end

    for _, conn in ipairs(connections) do pcall(conn.Disconnect, conn) end
    table.clear(connections)

    pcall(AimTools.restore)
    pcall(FaceTools.stop)
    for _, m in ipairs(WalkTools.doorMods) do pcall(m.Destroy, m) end
    table.clear(WalkTools.doorMods)
    pcall(unstuckCharacter)
    gui:Destroy()
end

closeBtn.MouseButton1Click:Connect(shutdownHub)
btnMainTab.MouseButton1Click:Connect(function() setTab(btnMainTab, contentMain) end)
btnVisualsTab.MouseButton1Click:Connect(function() setTab(btnVisualsTab, contentVisuals) end)
btnLootTab.MouseButton1Click:Connect(function() setTab(btnLootTab, contentLoot); updateLootList() end)
btnConfigTab.MouseButton1Click:Connect(function() setTab(btnConfigTab, contentConfig) end)

setTab(btnMainTab, contentMain)
toggleBtn.Visible = true
statusLbl.Text = "Status: v25.0 Ready"

-- ================= EVENTOS (substituem os loops de varredura) =================
task.spawn(function()
    local tick = 0
    while hubAlive do
        tick += 1
        if isEntityEspEnabled and tick % 2 == 0 then pcall(PRI.updateEntityDots) end
        if tick >= 20 then -- v15.0: a cada ~1s reescaneia (jogador novo, respawn, monstro novo)
            tick = 0
            if isPlayerEspEnabled then pcall(updatePlayerESP) end
            if isEntityEspEnabled then pcall(updateEntityESP) end
        end
        task.wait(0.1)
    end
end)

local function refreshAllEsp()
    if isPlayerEspEnabled then pcall(updatePlayerESP) end
    if isEntityEspEnabled then pcall(updateEntityESP) end
end

local function debounced(delay, fn)
    local queued = false
    return function()
        if queued then return end
        queued = true
        task.delay(delay, function()
            queued = false
            if hubAlive then fn() end
        end)
    end
end

local requestPlayerEsp = debounced(0.3, function()
    if isPlayerEspEnabled then pcall(updatePlayerESP) end
    if isEntityEspEnabled then pcall(updateEntityESP) end
end)

local requestLootRefresh = debounced(0.3, function()
    if isLootEspEnabled or targetLootItem then pcall(updateLootESP) end
    if main.Visible and contentLoot.Visible then pcall(updateLootList, true) end
end)

trackConn(Workspace.DescendantAdded:Connect(function(d)
    pcall(classify, d)
end))
trackConn(Workspace.DescendantRemoving:Connect(unclassify))

trackConn(Workspace.ChildAdded:Connect(function(child)
    if isEntityEspEnabled then task.delay(0.2, requestPlayerEsp) end
end))
trackConn(Workspace.DescendantAdded:Connect(function(d)
    if isEntityEspEnabled and d:IsA("Model") and (isEntityName(d.Name) or d:GetAttribute("IsEntity") == true) then
        requestPlayerEsp()
    end
end))

local function watchPlayer(p)
    trackConn(p:GetAttributeChangedSignal("IsEntity"):Connect(requestPlayerEsp))
    local function onChar(char)
        trackConn(char:GetAttributeChangedSignal("IsEntity"):Connect(requestPlayerEsp))
        requestPlayerEsp()
    end
    if p.Character then task.spawn(onChar, p.Character) end
    trackConn(p.CharacterAdded:Connect(onChar))
end

for _, p in ipairs(Players:GetPlayers()) do watchPlayer(p) end
trackConn(Players.PlayerAdded:Connect(watchPlayer))
trackConn(Players.PlayerRemoving:Connect(requestPlayerEsp))

trackConn(LocalPlayer.CharacterAdded:Connect(function()
    if not hubAlive then return end
    isCollecting = false
    targetLootItem = nil
    WalkTools.currentTarget = nil
    pcall(FaceTools.stop)
    pcall(WalkTools.restoreDoors)
    table.clear(stateCache)
    hudCache = nil
    hudCacheTime = -10
    task.wait(0.3)
    pcall(unstuckCharacter)
end))

local lootConns = {}
local function bindLootFolder(folder)
    for _, c in ipairs(lootConns) do c:Disconnect() end
    table.clear(lootConns)
    local function bindContainer(container, depth)
        table.insert(lootConns, container.ChildAdded:Connect(function(ch)
            if ch:IsA("Folder") and depth < 4 then bindContainer(ch, depth + 1) end
            requestLootRefresh()
        end))
        table.insert(lootConns, container.ChildRemoved:Connect(requestLootRefresh))
        for _, ch in ipairs(container:GetChildren()) do
            if ch:IsA("Folder") and depth < 4 then bindContainer(ch, depth + 1) end
        end
    end
    if folder then bindContainer(folder, 0) end
end

task.spawn(function()
    initialScan()
    refreshAllEsp()

    local lastFolder = nil
    local sinceEsp = 0
    while hubAlive do
        local folder = getLootFolder()
        if folder ~= lastFolder then
            lastFolder = folder
            table.clear(itemMetaCache)
            table.clear(stateCache)
            hudCache = nil
            for item, card in pairs(lootCardCache) do
                pcall(card.Destroy, card)
                lootCardCache[item] = nil
            end
            bindLootFolder(folder)
            if folder then
                task.wait(0.5)
                for i, item in ipairs(getLootItems(folder)) do
                    if not hubAlive then break end
                    if i % 40 == 0 then task.wait() end
                    if item.Parent then getItemMeta(item) end
                end
                requestLootRefresh()
                refreshAllEsp()
            elseif main.Visible and contentLoot.Visible then
                pcall(updateLootList, true)
            end
        end
        task.wait(2)

        sinceEsp += 2
        if sinceEsp >= PERF.EspLoopInterval then
            sinceEsp = 0
            refreshAllEsp()
        end
    end
    for _, c in ipairs(lootConns) do c:Disconnect() end
end)

print(">>> Nexus Hub v25.0 Loaded!")
