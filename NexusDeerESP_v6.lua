--[[ Nexus Deer ESP v6 (script SEPARADO) - jogo de caca
v6:
- MIRA CORRIGIDA: mira no CENTRO do corpo do animal (caixa do modelo / maior parte visivel), nao mais na
  parte "raiz" que ficava no chao. Cone de tiro se ajusta com a distancia (longe = mais preciso).
- TIRO DE QUALQUER DISTANCIA: se o animal esta visivel (nada na frente) atira de onde esta, sem chegar perto.
  So anda quando NAO tem visao, e para assim que passar a ver o animal.
- AUTO RELOAD: le a municao da tela/valores quando consegue; recarrega sozinho quando zera, a cada N tiros
  quando nao acha o valor, e logo depois de cada abate (enquanto anda pro proximo).
- RECARGA: municao travada no maximo (infinita) + animacao de recarga acelerada + tempo de recarga zerado
  (quando o jogo guarda isso em valores do cliente). Tudo sempre ligado.
- INTERFACE: ESP, AIMBOT, DESLOCAR, AUTO CACA, AUTO RELOAD.
- Teleporte: nao mexido nesta versao.
]]

-- espera 5 segundos antes de iniciar (evita crash ao executar)
if not game:IsLoaded() then game.Loaded:Wait() end
task.wait(5)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local playerGui = LP:WaitForChild("PlayerGui")
local parentGui = (gethui and gethui()) or playerGui

if getgenv and getgenv().NexusDeerStop then pcall(getgenv().NexusDeerStop) end
for _, v in ipairs(parentGui:GetChildren()) do
    if v.Name == "NexusDeer" or v.Name == "NexusDeerTag" then v:Destroy() end
end

local S = {
    alive = true, esp = true, aim = false,
    smooth = 3, keys = {"deer", "doe", "buck", "fawn", "stag", "elk", "moose", "cervo", "veado", "viado"},
    tracked = {}, conns = {}, count = 0,
    hunt = false, busy = false, kills = 0, shots = 0,
    autoReload = true,
    reloadEvery = 3,           -- recarrega a cada N tiros quando nao acha o valor de municao
    reloadWait = 3,            -- tempo maximo de espera da recarga (s)
    reloading = false,
    tpDist = 25,               -- distancia usada ao se aproximar (so quando nao tem visao)
    minDist = 8,               -- mais perto que isso nao chega
    moveMode = "planar",       -- "planar" ou "tp"
    glideSpeed = 20,           -- studs/s ao planar
    fireDelay = 0.6,           -- intervalo minimo entre tiros (s)
    aimCone = 4,               -- tolerancia MAXIMA da mira (graus); diminui sozinha com a distancia
    ammoHits = 0, ammoCur = nil, ammoMax = nil, ammoGui = false, lastShot = 0,
    target = nil, status = "parado",
    aimM = nil, aimPt = nil, aimAny = nil,
    skip = setmetatable({}, {__mode = "k"}),
    dead = setmetatable({}, {__mode = "k"}),
    up0 = setmetatable({}, {__mode = "k"}),
    parts = setmetatable({}, {__mode = "k"}),
    maxTracked = 200, maxTags = 200, maxHighlights = 30, scanning = false,
}

-- ================= DETECCAO =================
local function matches(name)
    local words = " " .. name:gsub("(%l)(%u)", "%1 %2"):gsub("[^%a]", " "):lower() .. " "
    local lname = name:lower()
    for _, k in ipairs(S.keys) do
        if k ~= "" then
            if #k >= 5 or k == "deer" then
                if lname:find(k, 1, true) then return true end
            elseif words:find(" " .. k .. " ", 1, true) or words:find(" " .. k .. "s ", 1, true) then
                return true
            end
        end
    end
    return false
end

local function pickPart(m)
    return m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
        or m:FindFirstChildWhichIsA("BasePart", true)
end

local function untrack(m)
    local t = S.tracked[m]
    if not t then return end
    S.tracked[m] = nil
    S.count = S.count - 1
    if t.gui then t.gui:Destroy() end
    if t.hl then t.hl:Destroy() end
end

local function track(m)
    if S.tracked[m] or not m:IsA("Model") then return end
    if S.count >= S.maxTracked then return end
    if not matches(m.Name) then return end
    if Players:GetPlayerFromCharacter(m) then return end
    local anc = m.Parent
    while anc and anc ~= Workspace do
        if S.tracked[anc] then return end
        anc = anc.Parent
    end
    local part = pickPart(m)
    if not part then return end
    S.tracked[m] = {part = part}
    S.count = S.count + 1
end

local function rescan()
    if S.scanning then return end
    S.scanning = true
    for m in pairs(S.tracked) do untrack(m) end
    local n = 0
    local ok, all = pcall(function() return Workspace:GetDescendants() end)
    if ok then
        for _, o in ipairs(all) do
            if not S.alive then break end
            if o.ClassName == "Model" or o:IsA("Model") then pcall(track, o) end
            n = n + 1
            if n % 1500 == 0 then task.wait() end
        end
    end
    all = nil
    S.scanning = false
end

S.conns[#S.conns + 1] = Workspace.DescendantAdded:Connect(function(o)
    if o.ClassName == "Model" and S.count < S.maxTracked and matches(o.Name) then
        task.defer(function() pcall(track, o) end)
    end
end)

-- ================= UTILIDADES =================
local function nameHas(name, list)
    local l = name:lower()
    for _, w in ipairs(list) do
        if l:find(w, 1, true) then return true end
    end
    return false
end

local function myRoot()
    local c = LP.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

-- morte detectada por varios sinais (nem todo animal tem Humanoid)
local DEAD_PARENT_WORDS = {"dead", "corpse", "carcass", "ragdoll", "killed", "morto"}
local function isDead(m)
    if not m or not m.Parent or not m:IsDescendantOf(Workspace) then return true end
    if S.dead[m] then return true end
    local hum = m:FindFirstChildOfClass("Humanoid")
    if hum and (hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead) then return true end
    local ok, attrs = pcall(m.GetAttributes, m)
    if ok and attrs then
        for k, v in pairs(attrs) do
            local lk = k:lower()
            if type(v) == "boolean" then
                if v and (lk == "dead" or lk == "isdead" or lk == "died" or lk == "killed") then return true end
                if (not v) and (lk == "alive" or lk == "isalive") then return true end
            elseif type(v) == "number" and v <= 0 and (lk == "health" or lk == "hp") then
                return true
            end
        end
    end
    local hv = m:FindFirstChild("Health") or m:FindFirstChild("HP")
    if hv and (hv:IsA("NumberValue") or hv:IsA("IntValue")) and hv.Value <= 0 then return true end
    local par = m.Parent
    if par and par ~= Workspace and nameHas(par.Name, DEAD_PARENT_WORDS) then return true end
    -- caido de lado/ragdoll (quase deitado)
    local rp = m.PrimaryPart or m:FindFirstChild("HumanoidRootPart")
    if rp and rp:IsA("BasePart") then
        local up = rp.CFrame.UpVector
        local up0 = S.up0[m]
        if not up0 then
            S.up0[m] = up
        elseif up0:Dot(up) < 0.3 then
            return true   -- tombou (mudou muito em relacao a posicao inicial)
        end
    end
    return false
end

-- animais vivos ordenados do mais perto pro mais longe (qualquer distancia)
local function aliveSorted()
    local root = myRoot()
    if not root then return {} end
    local list, now = {}, os.clock()
    for m, t in pairs(S.tracked) do
        if t.part and t.part.Parent and not isDead(m) and not (S.skip[m] and S.skip[m] > now) then
            list[#list + 1] = {m, (t.part.Position - root.Position).Magnitude}
        end
    end
    table.sort(list, function(a, b) return a[2] < b[2] end)
    return list
end

-- ================= ESP (sem limite de distancia) =================
local function makeGui(m, t)
    local g = Instance.new("BillboardGui")
    g.Name = "NexusDeerTag"
    g.Size = UDim2.fromOffset(140, 30)
    g.StudsOffset = Vector3.new(0, 3, 0)
    g.AlwaysOnTop = true
    g.MaxDistance = math.huge
    g.Adornee = t.part
    local l = Instance.new("TextLabel", g)
    l.Size = UDim2.fromScale(1, 1)
    l.BackgroundTransparency = 1
    l.TextColor3 = Color3.fromRGB(255, 70, 70)
    l.TextStrokeTransparency = 0
    l.Font = Enum.Font.GothamBold
    l.TextSize = 13
    l.Text = m.Name
    g.Parent = parentGui
    t.gui, t.lbl = g, l
end

local function espStep()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local list = {}
    for m, t in pairs(S.tracked) do
        if not m:IsDescendantOf(Workspace) or not t.part or not t.part.Parent then
            untrack(m)
        else
            local dead = isDead(m)
            t.dist = (t.part.Position - cam.CFrame.Position).Magnitude
            if dead or not S.esp then
                if t.gui then t.gui:Destroy() t.gui = nil end
                if t.hl then t.hl:Destroy() t.hl = nil end
            else
                list[#list + 1] = {m = m, t = t}
            end
        end
    end
    table.sort(list, function(a, b) return a.t.dist < b.t.dist end)
    for i, e in ipairs(list) do
        if i <= S.maxTags then
            if not e.t.gui then makeGui(e.m, e.t) end
            e.t.lbl.Text = ("%s [%dm]"):format(e.m.Name, math.floor(e.t.dist))
        elseif e.t.gui then
            e.t.gui:Destroy() e.t.gui = nil
        end
        if i <= S.maxHighlights then
            if not e.t.hl then
                local h = Instance.new("Highlight")
                h.FillColor = Color3.fromRGB(255, 40, 40)
                h.FillTransparency = 0.6
                h.OutlineColor = Color3.new(1, 1, 1)
                h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                h.Parent = e.m
                e.t.hl = h
            end
        elseif e.t.hl then
            e.t.hl:Destroy() e.t.hl = nil
        end
    end
end

task.spawn(function()
    while S.alive do
        task.wait(0.5)
        pcall(espStep)
    end
end)

-- ================= VISAO / MIRA =================
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.RespectCanCollide = true   -- ignora mato/folhas sem colisao

-- maior parte VISIVEL do animal (o corpo). Guardada em cache por 2s.
local function mainPart(m)
    local c = S.parts[m]
    local now = os.clock()
    if c and c.p.Parent and now - c.t < 2 then return c.p end
    local best, bv
    for _, d in ipairs(m:GetDescendants()) do
        if d:IsA("BasePart") and d.Transparency < 0.9 then
            local s = d.Size
            local v = s.X * s.Y * s.Z
            if not bv or v > bv then best, bv = d, v end
        end
    end
    if best then S.parts[m] = {p = best, t = now} end
    return best
end

-- pontos de mira (cada um e uma funcao que devolve a posicao ATUAL; ordem = preferencia)
-- 1) centro da caixa do modelo (corpo, nunca o chao)  2) corpo um pouco acima do centro
-- 3) cabeca  4) raiz levantada
local function bodyPoints(m)
    local list = {}
    list[#list + 1] = function()
        local ok, cf = pcall(m.GetBoundingBox, m)
        if ok and cf then return cf.Position end
        return nil
    end
    local b = mainPart(m)
    if b then
        list[#list + 1] = function()
            if not b.Parent then return nil end
            return b.Position + Vector3.new(0, b.Size.Y * 0.2, 0)
        end
    end
    local head = m:FindFirstChild("Head")
    if head and head:IsA("BasePart") then
        list[#list + 1] = function()
            if not head.Parent then return nil end
            return head.Position
        end
    end
    local rp = m.PrimaryPart or m:FindFirstChild("HumanoidRootPart")
    if rp and rp:IsA("BasePart") then
        list[#list + 1] = function()
            if not rp.Parent then return nil end
            return rp.Position + Vector3.new(0, 1.5, 0)
        end
    end
    return list
end

-- nada na frente entre a camera e o ponto?
local function clearShot(camPos, pos, m)
    local f = {m}
    if LP.Character then f[2] = LP.Character end
    rayParams.FilterDescendantsInstances = f
    return Workspace:Raycast(camPos, pos - camPos, rayParams) == nil
end

-- primeiro ponto do animal que da pra acertar (ou nil se esta atras de algo) - QUALQUER distancia
local function bestVisible(m)
    local cam = Workspace.CurrentCamera
    if not cam then return nil end
    local cp = cam.CFrame.Position
    for _, f in ipairs(bodyPoints(m)) do
        local pos = f()
        if pos and clearShot(cp, pos, m) then return f end
    end
    return nil
end

-- mira em cima? o cone encolhe com a distancia (alvo longe = menor margem de erro)
local function aimed(f)
    local cam = Workspace.CurrentCamera
    if not cam or not f then return false end
    local pos = f()
    if not pos then return false end
    local d = pos - cam.CFrame.Position
    if d.Magnitude < 1 then return true end
    local cone = math.clamp(math.deg(math.atan(1.5 / d.Magnitude)), 0.4, S.aimCone)
    return cam.CFrame.LookVector:Dot(d.Unit) >= math.cos(math.rad(cone))
end

-- escolhe o alvo da camera (10x por segundo)
local function pickAim()
    local cam = Workspace.CurrentCamera
    if not cam then return end

    if not S.target then
        if not S.aim then
            S.aimM, S.aimPt, S.aimAny = nil, nil, nil
            return
        end
        local list = aliveSorted()
        for i = 1, math.min(#list, 10) do
            local f = bestVisible(list[i][1])
            if f then
                S.aimM, S.aimPt, S.aimAny = list[i][1], f, f
                return
            end
        end
        S.aimM, S.aimPt, S.aimAny = nil, nil, nil
        return
    end

    local m = S.target
    if isDead(m) then   -- morreu: solta a camera na hora
        S.aimM, S.aimPt, S.aimAny = nil, nil, nil
        return
    end
    local vis = bestVisible(m)
    S.aimM, S.aimPt, S.aimAny = m, vis, vis or bodyPoints(m)[1]
end

task.spawn(function()
    while S.alive do
        task.wait(0.1)
        pcall(pickAim)
    end
end)

local function aimStep()
    if not S.alive then return end
    local cam = Workspace.CurrentCamera
    local f, m = S.aimAny, S.aimM
    if not cam or not f or not m then return end
    if S.target and m ~= S.target then return end
    if not S.target and not S.aim then return end
    if isDead(m) then return end   -- animal morto: nao mexe mais na camera

    local pos = f()
    if not pos then return end
    local from = cam.CFrame.Position
    local dir = pos - from
    local flat = Vector3.new(dir.X, 0, dir.Z)
    if flat.Magnitude < 2 then return end
    -- limita a inclinacao (evita girar quando o alvo fica quase na vertical)
    local maxY = math.tan(math.rad(60)) * flat.Magnitude
    if math.abs(dir.Y) > maxY then
        dir = Vector3.new(dir.X, math.sign(dir.Y) * maxY, dir.Z)
    end
    local goal = CFrame.lookAt(from, from + dir)
    if S.target then
        cam.CFrame = goal
    else
        cam.CFrame = cam.CFrame:Lerp(goal, 1 / math.max(1, S.smooth))
    end
end
RunService:BindToRenderStep("NexusDeerAim", Enum.RenderPriority.Camera.Value + 1, function()
    pcall(aimStep)
end)

-- ================= MUNICAO (sempre travada) + TEMPO DE RECARGA ZERADO =================
local AMMO_WORDS = {"ammo", "mag", "clip", "bullet", "rounds", "municao", "munição", "bala", "cartridge", "shell", "arrow", "flecha"}
local AMMO_SKIP = {"max", "capacity", "damage", "dano", "reload", "recarga", "speed", "delay", "cooldown", "rate", "range"}
local GUI_AMMO_WORDS = {"ammo", "municao", "munição", "bullet", "magazine", "clip", "cartridge", "bala"}
local RELOAD_TIME_WORDS = {"time", "delay", "duration", "cooldown", "tempo"}
local ammoMax = setmetatable({}, {__mode = "k"})
local attrMax = setmetatable({}, {__mode = "k"})

local function isAmmoName(name)
    return nameHas(name, AMMO_WORDS) and not nameHas(name, AMMO_SKIP)
end

local function isReloadTime(name)
    local l = name:lower()
    if not (l:find("reload", 1, true) or l:find("recarreg", 1, true)) then return false end
    if l:find("speed", 1, true) then return false end
    return nameHas(l, RELOAD_TIME_WORDS)
end

-- trava no maximo (write) e zera tempo de recarga. Retorna (achados, menor valor)
local function ammoOn(obj, write)
    local hits, low = 0, nil
    local ok, attrs = pcall(obj.GetAttributes, obj)
    if ok and attrs then
        for k, v in pairs(attrs) do
            if type(v) == "number" then
                if isAmmoName(k) then
                    hits += 1
                    low = low and math.min(low, v) or v
                    attrMax[obj] = attrMax[obj] or {}
                    local mx = math.max(attrMax[obj][k] or 0, v)
                    attrMax[obj][k] = mx
                    if write and v < mx then pcall(obj.SetAttribute, obj, k, mx) end
                elseif write and v > 0 and isReloadTime(k) then
                    pcall(obj.SetAttribute, obj, k, 0)
                end
            end
        end
    end
    if obj:IsA("NumberValue") or obj:IsA("IntValue") then
        if isAmmoName(obj.Name) then
            hits += 1
            low = low and math.min(low, obj.Value) or obj.Value
            local mx = math.max(ammoMax[obj] or 0, obj.Value)
            ammoMax[obj] = mx
            if write and obj.Value < mx then pcall(function() obj.Value = mx end) end
        elseif write and obj.Value > 0 and isReloadTime(obj.Name) then
            pcall(function() obj.Value = 0 end)
        end
    end
    return hits, low
end

-- le a municao mostrada na tela (ex.: "5/5", "Ammo: 3")
local guiLabels, guiT = {}, -100
local function refreshGuiLabels()
    local named, pat = {}, {}
    local ok, all = pcall(function() return playerGui:GetDescendants() end)
    if not ok then return end
    for _, d in ipairs(all) do
        if d:IsA("TextLabel") or d:IsA("TextButton") then
            local mine, isNamed = false, nameHas(d.Name, GUI_AMMO_WORDS)
            local a = d
            for _ = 1, 4 do
                a = a and a.Parent
                if not a then break end
                if a.Name == "NexusDeer" or a.Name == "NexusDeerTag" then mine = true break end
                if nameHas(a.Name, GUI_AMMO_WORDS) then isNamed = true end
            end
            if not mine then
                if isNamed then
                    named[#named + 1] = d
                elseif d.Text:match("^%s*%d+%s*/%s*%d+%s*$") then
                    pat[#pat + 1] = d
                end
            end
        end
    end
    -- sem nome de municao: so confia se existir UM unico texto "n/m" na tela inteira
    guiLabels = (#named > 0 and named) or (#pat == 1 and pat) or {}
end

local function readGuiAmmo()
    if os.clock() - guiT > 4 then
        guiT = os.clock()
        refreshGuiLabels()
    end
    for _, l in ipairs(guiLabels) do
        if l.Parent and l.Visible then
            local txt = l.Text:gsub("<[^>]+>", "")
            local a, b = txt:match("(%d+)%s*/%s*(%d+)")
            if not a then a = txt:match("(%d+)") end
            if a then return tonumber(a), b and tonumber(b) or nil end
        end
    end
    return nil
end

local function ammoStep()
    local hits, equippedLow = 0, nil
    local roots = {LP.Character, LP:FindFirstChildOfClass("Backpack")}
    for _, r in ipairs(roots) do
        if r then
            for _, tool in ipairs(r:GetChildren()) do
                if tool:IsA("Tool") then
                    local lows = {}
                    local h, l = ammoOn(tool, true)
                    hits += h
                    if l then lows[#lows + 1] = l end
                    for _, d in ipairs(tool:GetDescendants()) do
                        local h2, l2 = ammoOn(d, true)
                        hits += h2
                        if l2 then lows[#lows + 1] = l2 end
                    end
                    if r == LP.Character then
                        for _, l3 in ipairs(lows) do
                            equippedLow = equippedLow and math.min(equippedLow, l3) or l3
                        end
                    end
                end
            end
        end
    end
    hits += ammoOn(LP, true)
    if LP.Character then hits += ammoOn(LP.Character, true) end
    S.ammoHits = hits

    local cur, mx = readGuiAmmo()
    if cur then
        S.ammoCur, S.ammoMax, S.ammoGui = cur, mx, true
    else
        S.ammoCur, S.ammoMax, S.ammoGui = equippedLow, nil, false
    end
end

task.spawn(function()
    while S.alive do
        task.wait(0.15)
        pcall(ammoStep)
    end
end)

-- ================= TIRO / RECARGA =================
local VIM = game:GetService("VirtualInputManager")
local GUN_WORDS = {"rifle", "gun", "shotgun", "bow", "arco", "arma", "fuzil", "carabina", "revolver", "pistol", "winchester", "musket"}

local function click()
    if mouse1click then pcall(mouse1click) return end
    pcall(function()
        local c = Workspace.CurrentCamera.ViewportSize / 2
        VIM:SendMouseButtonEvent(c.X, c.Y, 0, true, game, 0)
        task.wait(0.03)
        VIM:SendMouseButtonEvent(c.X, c.Y, 0, false, game, 0)
    end)
end

local function pressR()
    if keypress and keyrelease then
        pcall(keypress, 0x52)
        task.wait(0.06)
        pcall(keyrelease, 0x52)
    else
        pcall(function()
            VIM:SendKeyEvent(true, Enum.KeyCode.R, false, game)
            task.wait(0.06)
            VIM:SendKeyEvent(false, Enum.KeyCode.R, false, game)
        end)
    end
end

-- garante que a arma esta na mao (se tiver uma ferramenta de arma na mochila)
local function ensureEquipped()
    local char = LP.Character
    if not char or char:FindFirstChildOfClass("Tool") then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local bp = LP:FindFirstChildOfClass("Backpack")
    if not hum or not bp then return end
    for _, tool in ipairs(bp:GetChildren()) do
        if tool:IsA("Tool") and nameHas(tool.Name, GUN_WORDS) then
            pcall(function() hum:EquipTool(tool) end)
            task.wait(0.4)
            return
        end
    end
end

-- animacoes de recarga que estao tocando agora
local function reloadTracks()
    local out = {}
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local animator = hum and hum:FindFirstChildOfClass("Animator")
    if animator then
        for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
            local n = (tr.Name .. " " .. (tr.Animation and tr.Animation.Name or "")):lower()
            if n:find("reload", 1, true) or n:find("recarreg", 1, true) then
                out[#out + 1] = tr
            end
        end
    end
    return out
end

-- acelera SEMPRE a animacao de recarga (tambem quando voce aperta R na mao)
task.spawn(function()
    while S.alive do
        task.wait(0.1)
        pcall(function()
            for _, tr in ipairs(reloadTracks()) do
                if tr.Speed < 8 then tr:AdjustSpeed(8) end
            end
        end)
    end
end)

-- aperta R e espera terminar (o tempo real ainda e decidido pelo jogo/servidor)
local function reload()
    if S.reloading then return end
    S.reloading = true
    S.status = "recarregando (R)..."
    pressR()
    local t0, seen = os.clock(), false
    pcall(function()
        while os.clock() - t0 < S.reloadWait do
            task.wait(0.05)
            local n = #reloadTracks()
            if n > 0 then seen = true end
            if seen and n == 0 then break end
            if S.ammoCur and S.ammoCur > 0 and os.clock() - t0 > 0.3 then break end
            if not seen and not S.ammoCur and os.clock() - t0 > 0.8 then break end
        end
    end)
    S.shots = 0
    S.reloading = false
end

local function needsReload()
    if S.ammoGui and S.ammoCur then return S.ammoCur <= 0 end   -- valor real da tela
    if S.ammoCur and S.ammoCur <= 0 then return true end
    return S.shots >= S.reloadEvery
end

-- depois do abate: recarrega enquanto anda ate o proximo animal
local function reloadSoon()
    if not S.autoReload or S.reloading then return end
    if S.ammoGui and S.ammoCur and S.ammoMax and S.ammoCur >= S.ammoMax then return end
    if S.shots > 0 or (S.ammoGui and S.ammoCur and S.ammoCur <= 0) then
        task.spawn(reload)
    end
end

local function fire()
    ensureEquipped()
    if S.autoReload then
        if S.reloading then
            local t0 = os.clock()
            while S.reloading and os.clock() - t0 < S.reloadWait + 1 do task.wait(0.05) end
        end
        if needsReload() then reload() end
    end
    click()
    S.shots = S.shots + 1
    S.lastShot = os.clock()
end

-- AUTO RELOAD de fundo: se a tela mostra municao 0, recarrega (mesmo atirando na mao)
task.spawn(function()
    while S.alive do
        task.wait(0.25)
        if S.autoReload and not S.reloading and S.ammoGui and S.ammoCur and S.ammoCur <= 0 then
            pcall(reload)
        end
    end
end)

-- AIMBOT ligado: animal visivel (qualquer distancia) + mira em cima = atira sozinho
task.spawn(function()
    while S.alive do
        task.wait(0.05)
        if S.aim and not S.target and not S.busy and S.aimM and S.aimPt
            and not isDead(S.aimM) and aimed(S.aimPt)
            and os.clock() - S.lastShot >= S.fireDelay then
            pcall(fire)
        end
    end
end)

-- ================= DESLOCAMENTO (planar ou teleporte) =================
local groundParams = RaycastParams.new()
groundParams.FilterType = Enum.RaycastFilterType.Exclude

local function igList()
    local ig = {}
    if LP.Character then ig[1] = LP.Character end
    for mm in pairs(S.tracked) do ig[#ig + 1] = mm end
    return ig
end

local function groundY(x, z, refY, ig)
    groundParams.FilterDescendantsInstances = ig
    local hit = Workspace:Raycast(Vector3.new(x, refY + 25, z), Vector3.new(0, -120, 0), groundParams)
    return hit and hit.Position.Y or nil
end

local function running()
    return S.alive and S.hunt
end

-- PLANAR: desliza rente ao chao ate ficar a `dist` do animal OU (untilVisible) ate ver o animal.
local function glideTo(m, dist, untilVisible)
    local t0 = os.clock()
    local ig, igT = igList(), os.clock()
    local limit
    local visT = 0
    while running() do
        local t = S.tracked[m]
        local root = myRoot()
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if not (t and t.part and t.part.Parent and root and hum) or isDead(m) then return false end
        local dp = t.part.Position
        local flat = Vector3.new(dp.X - root.Position.X, 0, dp.Z - root.Position.Z)
        if flat.Magnitude <= dist + 1 then return true end
        if untilVisible and os.clock() - visT > 0.15 then
            visT = os.clock()
            if bestVisible(m) then return true end   -- ja da pra ver: para e atira
        end
        limit = limit or math.max(40, flat.Magnitude / math.max(1, S.glideSpeed) * 1.6)
        if os.clock() - t0 > limit then return false end
        local dt = math.min(RunService.Heartbeat:Wait(), 0.1)
        if os.clock() - igT > 1 then ig, igT = igList(), os.clock() end
        local step = math.max(0, math.min(S.glideSpeed * dt, flat.Magnitude - dist + 1))
        local npos = root.Position + flat.Unit * step
        local gy = groundY(npos.X, npos.Z, root.Position.Y, ig)
        local offset = hum.HipHeight + root.Size.Y / 2
        local y = gy and (gy + offset) or root.Position.Y
        npos = Vector3.new(npos.X, y, npos.Z)
        root.CFrame = CFrame.lookAt(npos, Vector3.new(dp.X, npos.Y, dp.Z))
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        S.status = ("planando ate %s (%dm)"):format(m.Name, math.floor(flat.Magnitude))
    end
    return false
end

-- TELEPORTE: (sem alteracoes nesta versao)
local function teleportNear(m, dist)
    local t = S.tracked[m]
    local root = myRoot()
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if not (t and t.part and t.part.Parent and root and hum) or isDead(m) then return false end
    local dp = t.part.Position
    local flat = Vector3.new(root.Position.X - dp.X, 0, root.Position.Z - dp.Z)
    if flat.Magnitude <= dist + 1 then return true end
    local p = dp + flat.Unit * dist
    local gy = groundY(p.X, p.Z, dp.Y, igList())
    local offset = hum.HipHeight + root.Size.Y / 2
    local y = gy and (gy + offset) or root.Position.Y
    local npos = Vector3.new(p.X, y, p.Z)
    S.status = "teleportando ate " .. m.Name
    root.CFrame = CFrame.lookAt(npos, Vector3.new(dp.X, npos.Y, dp.Z))
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    task.wait(0.15)
    return true
end

local function approach(m, dist, untilVisible)
    if S.moveMode == "tp" then return teleportNear(m, dist) end
    return glideTo(m, dist, untilVisible)
end

-- ================= CACA =================
-- 1 animal: se ja da pra ver, atira DE ONDE ESTA. Se nao, chega perto so ate passar a ver.
local function huntOne()
    ensureEquipped()
    local list = aliveSorted()
    if #list == 0 then S.status = "nenhum animal achado" return false end

    local m, needMove = nil, false
    for i = 1, math.min(#list, 10) do
        if bestVisible(list[i][1]) then m = list[i][1] break end
    end
    if not m then m, needMove = list[1][1], true end

    S.target = m
    pcall(pickAim)
    if needMove then
        S.status = "sem visao, indo ate " .. m.Name
        approach(m, S.tpDist, true)
    end

    local killed, shotsAt, noSight = false, 0, 0
    local lastShot = 0
    local t0 = os.clock()
    while running() do
        if isDead(m) then killed = true break end
        local t = S.tracked[m]
        local root = myRoot()
        if not (t and t.part and t.part.Parent and root) then break end
        if os.clock() - t0 > 40 then break end

        local pt = bestVisible(m)
        if pt then
            noSight = 0
            if aimed(pt) then
                if os.clock() - lastShot >= S.fireDelay then
                    S.status = "atirando em " .. m.Name
                    pcall(fire)
                    lastShot = os.clock()
                    shotsAt += 1
                    if shotsAt >= 10 then break end
                end
            else
                S.status = "mirando em " .. m.Name
            end
        else
            noSight += 0.05
            S.status = "sem visao livre de " .. m.Name
            if noSight > 1.0 then
                local dp = t.part.Position
                local flatD = Vector3.new(dp.X - root.Position.X, 0, dp.Z - root.Position.Z).Magnitude
                if flatD <= S.minDist + 2 then
                    break   -- ja esta colado e nao ve: pula
                end
                S.status = "chegando mais perto de " .. m.Name
                approach(m, math.max(S.minDist, flatD - 15), true)
                noSight = 0
            end
        end
        task.wait(0.05)
    end

    S.target = nil
    if killed then
        S.dead[m] = true
        S.kills += 1
        S.status = "abatido! (" .. S.kills .. ") - proximo"
        reloadSoon()
    else
        S.skip[m] = os.clock() + 10
        S.status = "sem tiro limpo, proximo"
    end
    return killed
end

local function runAuto()
    if S.busy then return end
    S.busy = true
    task.spawn(function()
        while S.alive and S.hunt do
            local ok, got = pcall(huntOne)
            S.target = nil
            task.wait((ok and got) and 0.05 or 0.5)
        end
        S.target = nil
        S.busy = false
        S.status = "parado"
    end)
end

-- ================= INTERFACE =================
local RED = Color3.fromRGB(200, 20, 45)
local GREEN = Color3.fromRGB(40, 190, 70)
local BLUE = Color3.fromRGB(60, 110, 200)
local BLACK = Color3.fromRGB(12, 12, 12)
local DARK = Color3.fromRGB(30, 27, 27)
local WIN_H = 206

local ui = Instance.new("ScreenGui")
ui.Name = "NexusDeer"
ui.ResetOnSpawn = false
ui.DisplayOrder = 1000
ui.IgnoreGuiInset = true
ui.Parent = parentGui

local win = Instance.new("Frame", ui)
win.Size = UDim2.fromOffset(300, WIN_H)
win.Position = UDim2.new(1, -310, 0, 60)
win.BackgroundColor3 = BLACK
win.BorderSizePixel = 0
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", win)
stroke.Color = RED
stroke.Thickness = 1.5

local scale = Instance.new("UIScale", win)
local function fit()
    local cam = Workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    scale.Scale = math.clamp(math.min((vp.Y - 24) / WIN_H, (vp.X - 24) / 300), 0.5, 1)
end
fit()

local header = Instance.new("Frame", win)
header.Size = UDim2.new(1, 0, 0, 36)
header.BackgroundColor3 = RED
header.BorderSizePixel = 0
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -80, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Nexus Deer ESP v6"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBlack
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left

local function headBtn(text, xOff, color)
    local b = Instance.new("TextButton", header)
    b.Size = UDim2.fromOffset(26, 26)
    b.Position = UDim2.new(1, xOff, 0.5, -13)
    b.BackgroundColor3 = color
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.AutoButtonColor = false
    b.BorderSizePixel = 0
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    return b
end
local minBtn = headBtn("-", -64, DARK)
local closeBtn = headBtn("X", -34, Color3.fromRGB(120, 10, 25))

local body = Instance.new("Frame", win)
body.Size = UDim2.new(1, 0, 1, -36)
body.Position = UDim2.new(0, 0, 0, 36)
body.BackgroundTransparency = 1

local function mkBtn(text, xs, y, ws, h)
    local b = Instance.new("TextButton", body)
    b.Size = UDim2.new(ws, -12, 0, h or 30)
    b.Position = UDim2.new(xs, 8 + (xs > 0 and 4 or 0), 0, y)
    b.BackgroundColor3 = RED
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.BorderSizePixel = 0
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    return b
end

local btnEsp = mkBtn("ESP: ON", 0, 8, 0.5)
local btnAim = mkBtn("AIMBOT: OFF", 0.5, 8, 0.5)
local btnMove = mkBtn("DESLOCAR: PLANAR", 0, 44, 1)
local btnHunt = mkBtn("AUTO CACA: OFF", 0, 80, 0.5)
local btnReload = mkBtn("AUTO RELOAD: ON", 0.5, 80, 0.5)

local statusLbl = Instance.new("TextLabel", body)
statusLbl.Size = UDim2.new(1, -16, 0, 46)
statusLbl.Position = UDim2.new(0, 8, 0, 118)
statusLbl.BackgroundColor3 = Color3.fromRGB(20, 18, 18)
statusLbl.BorderSizePixel = 0
statusLbl.TextColor3 = Color3.fromRGB(235, 235, 235)
statusLbl.Font = Enum.Font.GothamBold
statusLbl.TextSize = 11
statusLbl.TextWrapped = true
statusLbl.Text = ""
Instance.new("UICorner", statusLbl).CornerRadius = UDim.new(0, 7)

local function refresh()
    btnEsp.Text = "ESP: " .. (S.esp and "ON" or "OFF")
    btnEsp.BackgroundColor3 = S.esp and GREEN or RED
    btnAim.Text = "AIMBOT: " .. (S.aim and "ON" or "OFF")
    btnAim.BackgroundColor3 = S.aim and GREEN or RED
    btnMove.Text = "DESLOCAR: " .. (S.moveMode == "tp" and "TELEPORTE" or "PLANAR")
    btnMove.BackgroundColor3 = BLUE
    btnHunt.Text = "AUTO CACA: " .. (S.hunt and "ON" or "OFF")
    btnHunt.BackgroundColor3 = S.hunt and GREEN or RED
    btnReload.Text = "AUTO RELOAD: " .. (S.autoReload and "ON" or "OFF")
    btnReload.BackgroundColor3 = S.autoReload and GREEN or RED
end
refresh()

btnEsp.MouseButton1Click:Connect(function() S.esp = not S.esp refresh() end)
btnAim.MouseButton1Click:Connect(function() S.aim = not S.aim refresh() end)
btnMove.MouseButton1Click:Connect(function()
    S.moveMode = (S.moveMode == "planar") and "tp" or "planar"
    refresh()
end)
btnReload.MouseButton1Click:Connect(function() S.autoReload = not S.autoReload refresh() end)
btnHunt.MouseButton1Click:Connect(function()
    S.hunt = not S.hunt
    refresh()
    if S.hunt then runAuto() end
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    win.Size = minimized and UDim2.fromOffset(300, 36) or UDim2.fromOffset(300, WIN_H)
end)

do
    local dragging, dragStart, startPos, dragInput
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart, startPos = true, input.Position, win.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    S.conns[#S.conns + 1] = UIS.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local d = input.Position - dragStart
            win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

local cam0 = Workspace.CurrentCamera
if cam0 then S.conns[#S.conns + 1] = cam0:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end

local function stop()
    S.alive = false
    S.hunt = false
    S.busy = false
    S.target = nil
    pcall(function() RunService:UnbindFromRenderStep("NexusDeerAim") end)
    for _, c in ipairs(S.conns) do pcall(c.Disconnect, c) end
    S.conns = {}
    for m in pairs(S.tracked) do untrack(m) end
    if ui then ui:Destroy() end
    if getgenv then getgenv().NexusDeerStop = nil end
end
closeBtn.MouseButton1Click:Connect(stop)
if getgenv then getgenv().NexusDeerStop = stop end

task.spawn(function()
    while S.alive do
        task.wait(0.3)
        local ammoTxt
        if S.ammoGui and S.ammoCur then
            ammoTxt = "municao (tela): " .. S.ammoCur .. (S.ammoMax and ("/" .. S.ammoMax) or "")
        elseif S.ammoHits > 0 then
            ammoTxt = "municao: travada (" .. S.ammoHits .. ")"
        else
            ammoTxt = "municao: contando (R a cada " .. S.reloadEvery .. ")"
        end
        statusLbl.Text = ("Abatidos: %d  |  %s\nStatus: %s"):format(S.kills, ammoTxt, S.status)
    end
end)

task.spawn(rescan)
print(">>> Nexus Deer ESP v6 Loaded!")
