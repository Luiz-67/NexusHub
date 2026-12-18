--[[ Nexus Deer ESP v5 (script SEPARADO) - jogo de caca
v5:
- DESLOCAMENTO ESCOLHIVEL: PLANAR (desliza rente ao chao, padrao 20 studs/s, ajustavel) ou TELEPORTE.
- TIRO SO COM ALVO VISIVEL: o script so atira quando a mira esta no animal E nao tem nada na frente
  (raycast ate o corpo do animal). Se nao tiver visao, chega mais perto e tenta de novo; se nao conseguir, pula.
- TIRO AUTO (aimbot): com o AIMBOT ligado, atira sozinho quando mira num animal visivel.
- CORRECAO DO BUG "olhando pro chao girando": a camera e solta no instante em que o animal morre, a mira usa
  o tronco (nao a cabeca que despenca), a inclinacao e limitada e a morte e detectada por varios sinais.
  Depois do abate vai direto pro proximo animal.
- MUNICAO: botao com 3 modos -> INFINITA (trava os valores), RAPIDA (recarrega no R e acelera a animacao de
  recarga), NORMAL. Recarrega no R quando o valor de municao chega a 0 (ou a cada N tiros se nao achar o valor).
v4: planar, municao infinita, aimbot/ESP sem distancia, auto caca.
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
    alive = true, esp = true, aim = false, ray = true,
    smooth = 3, keys = {"deer", "doe", "buck", "fawn", "stag", "elk", "moose", "cervo", "veado", "viado"},
    tracked = {}, conns = {}, count = 0,
    hunt = false, busy = false, once = false, kills = 0, shots = 0,
    reloadEvery = 5,           -- recarrega a cada N tiros quando nao acha o valor de municao
    reloadWait = 3,            -- tempo maximo de espera da recarga (s)
    tpDist = 25,               -- distancia do animal ao atirar
    minDist = 8,               -- mais perto que isso nao chega
    moveMode = "planar",       -- "planar" ou "tp"
    glideSpeed = 20,           -- studs/s ao planar (ajustavel na janela)
    autoFire = true,           -- TIRO AUTO junto do aimbot
    fireDelay = 0.6,           -- intervalo minimo entre tiros (s)
    aimCone = 4,               -- tolerancia da mira (graus) para atirar
    ammoMode = "inf",          -- "inf" | "fast" | "off"
    ammoHits = 0, ammoLow = nil, lastShot = 0,
    target = nil, status = "parado",
    aimM = nil, aimPart = nil, aimAny = nil,
    skip = setmetatable({}, {__mode = "k"}),
    dead = setmetatable({}, {__mode = "k"}),
    up0 = setmetatable({}, {__mode = "k"}),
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

-- v5: morte detectada por varios sinais (nem todo animal tem Humanoid)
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

-- animal vivo MAIS PERTO do personagem (qualquer distancia)
local function nearest()
    local root = myRoot()
    if not root then return nil end
    local best, bd
    local now = os.clock()
    for m, t in pairs(S.tracked) do
        if t.part and t.part.Parent and not isDead(m) and not (S.skip[m] and S.skip[m] > now) then
            local d = (t.part.Position - root.Position).Magnitude
            if not bd or d < bd then best, bd = m, d end
        end
    end
    return best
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

-- partes do animal para mirar (tronco primeiro: a cabeca despenca quando ele morre)
local function bodyParts(m)
    local list = {}
    local function add(p)
        if p and p:IsA("BasePart") then list[#list + 1] = p end
    end
    add(m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso"))
    add(m:FindFirstChild("HumanoidRootPart"))
    add(m:FindFirstChild("Head"))
    add(m.PrimaryPart)
    local t = S.tracked[m]
    if t then add(t.part) end
    return list
end

-- nada na frente entre a camera e a parte?
local function clearShot(camPos, p, m)
    local f = {m}
    if LP.Character then f[2] = LP.Character end
    rayParams.FilterDescendantsInstances = f
    return Workspace:Raycast(camPos, p.Position - camPos, rayParams) == nil
end

-- primeira parte do animal que da pra acertar (ou nil se esta atras de algo)
local function bestVisible(m)
    local cam = Workspace.CurrentCamera
    if not cam then return nil end
    for _, p in ipairs(bodyParts(m)) do
        if p.Parent and clearShot(cam.CFrame.Position, p, m) then return p end
    end
    return nil
end

local function aimed(part)
    local cam = Workspace.CurrentCamera
    if not cam or not part then return false end
    local d = part.Position - cam.CFrame.Position
    if d.Magnitude < 1 then return true end
    return cam.CFrame.LookVector:Dot(d.Unit) >= math.cos(math.rad(S.aimCone))
end

-- escolhe o alvo da camera (10x por segundo)
local function pickAim()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local m = S.target
    if m and isDead(m) then m = nil end   -- morreu: solta a camera na hora

    if not m and not S.target and S.aim then
        local root = myRoot()
        local origin = root and root.Position or cam.CFrame.Position
        local list, now = {}, os.clock()
        for mm, t in pairs(S.tracked) do
            if t.part and t.part.Parent and not isDead(mm) and not (S.skip[mm] and S.skip[mm] > now) then
                list[#list + 1] = {mm, (t.part.Position - origin).Magnitude}
            end
        end
        table.sort(list, function(a, b) return a[2] < b[2] end)
        for i = 1, math.min(#list, 6) do
            local p = bestVisible(list[i][1])
            if p then
                S.aimM, S.aimPart, S.aimAny = list[i][1], p, p
                return
            end
        end
        if not S.ray and list[1] then
            S.aimM, S.aimPart, S.aimAny = list[1][1], nil, bodyParts(list[1][1])[1]
            return
        end
        S.aimM, S.aimPart, S.aimAny = nil, nil, nil
        return
    end

    if m then
        local vis = bestVisible(m)
        S.aimM, S.aimPart, S.aimAny = m, vis, vis or bodyParts(m)[1]
    else
        S.aimM, S.aimPart, S.aimAny = nil, nil, nil
    end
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
    local p, m = S.aimAny, S.aimM
    if not cam or not p or not m or not p.Parent then return end
    if S.target and m ~= S.target then return end
    if not S.target and not S.aim then return end
    if isDead(m) then return end   -- animal morto: nao mexe mais na camera

    local from = cam.CFrame.Position
    local dir = p.Position - from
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

-- ================= MUNICAO =================
local AMMO_WORDS = {"ammo", "mag", "clip", "bullet", "round", "municao", "munição", "bala", "cartridge", "shell", "arrow", "flecha"}
local AMMO_SKIP = {"max", "capacity", "damage", "dano", "reload", "recarga", "speed", "delay", "cooldown", "rate", "range"}
local ammoMax = setmetatable({}, {__mode = "k"})
local attrMax = setmetatable({}, {__mode = "k"})

local function isAmmoName(name)
    return nameHas(name, AMMO_WORDS) and not nameHas(name, AMMO_SKIP)
end

-- write=true: trava no maximo; write=false: so le. Retorna (achados, menor valor)
local function ammoOn(obj, write)
    local hits, low = 0, nil
    local ok, attrs = pcall(obj.GetAttributes, obj)
    if ok and attrs then
        for k, v in pairs(attrs) do
            if type(v) == "number" and isAmmoName(k) then
                hits += 1
                low = low and math.min(low, v) or v
                attrMax[obj] = attrMax[obj] or {}
                local mx = math.max(attrMax[obj][k] or 0, v)
                attrMax[obj][k] = mx
                if write and v < mx then pcall(obj.SetAttribute, obj, k, mx) end
            end
        end
    end
    if (obj:IsA("NumberValue") or obj:IsA("IntValue")) and isAmmoName(obj.Name) then
        hits += 1
        low = low and math.min(low, obj.Value) or obj.Value
        local mx = math.max(ammoMax[obj] or 0, obj.Value)
        ammoMax[obj] = mx
        if write and obj.Value < mx then pcall(function() obj.Value = mx end) end
    end
    return hits, low
end

local function ammoStep(write)
    local hits, equippedLow = 0, nil
    local roots = {LP.Character, LP:FindFirstChildOfClass("Backpack")}
    for _, r in ipairs(roots) do
        if r then
            for _, tool in ipairs(r:GetChildren()) do
                if tool:IsA("Tool") then
                    local lows = {}
                    local h, l = ammoOn(tool, write)
                    hits += h
                    if l then lows[#lows + 1] = l end
                    for _, d in ipairs(tool:GetDescendants()) do
                        local h2, l2 = ammoOn(d, write)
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
    local h4 = ammoOn(LP, write)
    hits += h4
    if LP.Character then hits += ammoOn(LP.Character, write) end
    S.ammoHits = hits
    S.ammoLow = equippedLow
end

task.spawn(function()
    while S.alive do
        local inf = S.ammoMode == "inf"
        task.wait(inf and 0.1 or 0.4)
        pcall(ammoStep, inf)
    end
end)

-- ================= TIRO / RECARGA =================
local VIM = game:GetService("VirtualInputManager")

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

-- modo RAPIDA: acelera a animacao de recarga e sai assim que ela termina
-- (o tempo real de recarga continua sendo decidido pelo jogo/servidor)
local function fastReloadWait()
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local animator = hum and hum:FindFirstChildOfClass("Animator")
    local t0 = os.clock()
    local sped, seen = {}, false
    while os.clock() - t0 < S.reloadWait do
        if animator then
            for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
                local n = (tr.Name .. " " .. (tr.Animation and tr.Animation.Name or "")):lower()
                if n:find("reload", 1, true) or n:find("recarreg", 1, true) then
                    seen = true
                    if not sped[tr] then
                        sped[tr] = true
                        pcall(tr.AdjustSpeed, tr, 8)
                    end
                end
            end
        end
        if seen then
            local still = false
            for tr in pairs(sped) do
                if tr.IsPlaying then still = true end
            end
            if not still then return end
        elseif os.clock() - t0 > 0.5 then
            task.wait(1.0)   -- nao achei a animacao: espera um tempo curto fixo
            return
        end
        task.wait(0.03)
    end
end

local function reload()
    S.status = "recarregando (R)..."
    pressR()
    if S.ammoMode == "fast" then
        fastReloadWait()
    else
        task.wait(S.reloadWait)
    end
    S.shots = 0
end

local function needsReload()
    if S.ammoMode == "inf" and S.ammoHits > 0 then return false end   -- municao travada
    if S.ammoHits > 0 and S.ammoLow ~= nil then return S.ammoLow <= 0 end -- sabe o valor real
    return S.shots >= S.reloadEvery
end

local function fire()
    if needsReload() then reload() end
    click()
    S.shots = S.shots + 1
    S.lastShot = os.clock()
end

-- TIRO AUTO: aimbot ligado + animal visivel + mira em cima = atira
task.spawn(function()
    while S.alive do
        task.wait(0.05)
        if S.autoFire and S.aim and not S.target and not S.busy and S.aimM and S.aimPart
            and not isDead(S.aimM) and aimed(S.aimPart)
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
    return S.alive and (S.hunt or S.once)
end

-- PLANAR: desliza rente ao chao ate ficar a `dist` do animal. Retorna true se chegou.
local function glideTo(m, dist)
    local t0 = os.clock()
    local ig, igT = igList(), os.clock()
    local limit
    while running() do
        local t = S.tracked[m]
        local root = myRoot()
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if not (t and t.part and t.part.Parent and root and hum) or isDead(m) then return false end
        local dp = t.part.Position
        local flat = Vector3.new(dp.X - root.Position.X, 0, dp.Z - root.Position.Z)
        if flat.Magnitude <= dist + 1 then return true end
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

-- TELEPORTE: vai direto pra `dist` do animal, no chao, do lado de onde voce vem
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

local function approach(m, dist)
    if S.moveMode == "tp" then return teleportNear(m, dist) end
    return glideTo(m, dist)
end

-- ================= CACA =================
-- caca 1 animal: chega, mira, atira SO com visao livre, e vai pro proximo assim que morrer
local function huntOne()
    local m = nearest()
    if not m then S.status = "nenhum animal achado" return false end
    S.target = m
    pcall(pickAim)
    S.status = "indo ate " .. m.Name
    approach(m, S.tpDist)

    local killed, shotsAt, noSight = false, 0, 0
    local closer = S.tpDist
    local lastShot = 0
    local t0 = os.clock()
    while running() do
        if isDead(m) then killed = true break end
        local t = S.tracked[m]
        local root = myRoot()
        if not (t and t.part and t.part.Parent and root) then break end
        if os.clock() - t0 > 30 then break end

        local dp = t.part.Position
        local flatD = Vector3.new(dp.X - root.Position.X, 0, dp.Z - root.Position.Z).Magnitude
        if flatD > closer + 20 then
            approach(m, closer)   -- o animal andou
        end

        local part = bestVisible(m)
        if part and aimed(part) then
            noSight = 0
            if os.clock() - lastShot >= S.fireDelay then
                S.status = "atirando em " .. m.Name
                pcall(fire)
                lastShot = os.clock()
                shotsAt += 1
                if shotsAt >= 8 then break end
            end
        else
            noSight += 0.05
            S.status = "sem visao livre de " .. m.Name
            if noSight > 1.2 then
                if closer > S.minDist then
                    closer = math.max(S.minDist, closer - 8)
                    S.status = "chegando mais perto de " .. m.Name
                    approach(m, closer)
                    noSight = 0
                else
                    break   -- nao consegue ver de jeito nenhum: pula
                end
            end
        end
        task.wait(0.05)
    end

    S.target = nil
    if killed then
        S.dead[m] = true
        S.kills += 1
        S.status = "abatido! (" .. S.kills .. ") - proximo"
    else
        S.skip[m] = os.clock() + 10
        S.status = "sem tiro limpo, proximo"
    end
    return killed
end

local function runOnce()
    if S.busy then return end
    S.busy = true
    S.once = true
    pcall(huntOne)
    S.once = false
    S.target = nil
    S.busy = false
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
local AMBER = Color3.fromRGB(215, 140, 20)
local BLACK = Color3.fromRGB(12, 12, 12)
local DARK = Color3.fromRGB(30, 27, 27)
local WIN_H = 380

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
title.Text = "Nexus Deer ESP v5"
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
local btnRay = mkBtn("SO VISIVEL: ON", 0, 44, 0.5)
local btnFire = mkBtn("TIRO AUTO: ON", 0.5, 44, 0.5)
local btnAmmo = mkBtn("MUNICAO: INFINITA", 0, 80, 1)
local btnMove = mkBtn("DESLOCAR: PLANAR", 0, 116, 0.5)
local btnScan = mkBtn("PROCURAR DE NOVO", 0.5, 116, 0.5)

local function mkLabel(y)
    local l = Instance.new("TextLabel", body)
    l.Size = UDim2.new(0.5, -12, 0, 28)
    l.Position = UDim2.new(0.25, 4, 0, y)
    l.BackgroundColor3 = Color3.fromRGB(35, 30, 30)
    l.BorderSizePixel = 0
    l.TextColor3 = Color3.fromRGB(255, 220, 120)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    Instance.new("UICorner", l).CornerRadius = UDim.new(0, 7)
    return l
end
local spMinus = mkBtn("-", 0, 152, 0.25, 28)
local spLbl = mkLabel(152)
local spPlus = mkBtn("+", 0.75, 152, 0.25, 28)
local smMinus = mkBtn("-", 0, 184, 0.25, 28)
local smLbl = mkLabel(184)
local smPlus = mkBtn("+", 0.75, 184, 0.25, 28)

local keysBox = Instance.new("TextBox", body)
keysBox.Size = UDim2.new(1, -16, 0, 28)
keysBox.Position = UDim2.new(0, 8, 0, 218)
keysBox.BackgroundColor3 = Color3.fromRGB(35, 30, 30)
keysBox.BorderSizePixel = 0
keysBox.TextColor3 = Color3.new(1, 1, 1)
keysBox.PlaceholderText = "palavras do nome do animal, separadas por virgula"
keysBox.Font = Enum.Font.Code
keysBox.TextSize = 11
keysBox.ClearTextOnFocus = false
keysBox.Text = table.concat(S.keys, ",")
Instance.new("UICorner", keysBox).CornerRadius = UDim.new(0, 7)

local btnTp = mkBtn("IR + ATIRAR", 0, 254, 0.5)
local btnHunt = mkBtn("AUTO CACA: OFF", 0.5, 254, 0.5)

local statusLbl = Instance.new("TextLabel", body)
statusLbl.Size = UDim2.new(1, -16, 0, 44)
statusLbl.Position = UDim2.new(0, 8, 0, 290)
statusLbl.BackgroundColor3 = Color3.fromRGB(20, 18, 18)
statusLbl.BorderSizePixel = 0
statusLbl.TextColor3 = Color3.fromRGB(235, 235, 235)
statusLbl.Font = Enum.Font.GothamBold
statusLbl.TextSize = 11
statusLbl.TextWrapped = true
statusLbl.Text = ""
Instance.new("UICorner", statusLbl).CornerRadius = UDim.new(0, 7)

local AMMO_LABEL = {inf = "INFINITA", fast = "RAPIDA", off = "NORMAL"}
local AMMO_COLOR = {inf = GREEN, fast = AMBER, off = RED}

local function refresh()
    btnEsp.Text = "ESP: " .. (S.esp and "ON" or "OFF")
    btnEsp.BackgroundColor3 = S.esp and GREEN or RED
    btnAim.Text = "AIMBOT: " .. (S.aim and "ON" or "OFF")
    btnAim.BackgroundColor3 = S.aim and GREEN or RED
    btnRay.Text = "SO VISIVEL: " .. (S.ray and "ON" or "OFF")
    btnRay.BackgroundColor3 = S.ray and GREEN or RED
    btnFire.Text = "TIRO AUTO: " .. (S.autoFire and "ON" or "OFF")
    btnFire.BackgroundColor3 = S.autoFire and GREEN or RED
    btnAmmo.Text = "MUNICAO: " .. AMMO_LABEL[S.ammoMode]
    btnAmmo.BackgroundColor3 = AMMO_COLOR[S.ammoMode]
    btnMove.Text = "DESLOCAR: " .. (S.moveMode == "tp" and "TELEPORTE" or "PLANAR")
    btnMove.BackgroundColor3 = BLUE
    spLbl.Text = "planar: " .. S.glideSpeed
    smLbl.Text = "suave: " .. S.smooth
    btnHunt.Text = "AUTO CACA: " .. (S.hunt and "ON" or "OFF")
    btnHunt.BackgroundColor3 = S.hunt and GREEN or RED
end
refresh()

btnEsp.MouseButton1Click:Connect(function() S.esp = not S.esp refresh() end)
btnAim.MouseButton1Click:Connect(function() S.aim = not S.aim refresh() end)
btnRay.MouseButton1Click:Connect(function() S.ray = not S.ray refresh() end)
btnFire.MouseButton1Click:Connect(function() S.autoFire = not S.autoFire refresh() end)
btnAmmo.MouseButton1Click:Connect(function()
    S.ammoMode = (S.ammoMode == "inf" and "fast") or (S.ammoMode == "fast" and "off") or "inf"
    refresh()
end)
btnMove.MouseButton1Click:Connect(function()
    S.moveMode = (S.moveMode == "planar") and "tp" or "planar"
    refresh()
end)
spMinus.MouseButton1Click:Connect(function() S.glideSpeed = math.max(10, S.glideSpeed - 5) refresh() end)
spPlus.MouseButton1Click:Connect(function() S.glideSpeed = math.min(150, S.glideSpeed + 5) refresh() end)
smMinus.MouseButton1Click:Connect(function() S.smooth = math.max(1, S.smooth - 1) refresh() end)
smPlus.MouseButton1Click:Connect(function() S.smooth = math.min(15, S.smooth + 1) refresh() end)

local function applyKeys()
    local ks = {}
    for k in keysBox.Text:gmatch("[^,]+") do
        k = k:lower():gsub("^%s+", ""):gsub("%s+$", "")
        if k ~= "" then ks[#ks + 1] = k end
    end
    if #ks > 0 then S.keys = ks end
end
btnScan.MouseButton1Click:Connect(function()
    applyKeys()
    task.spawn(rescan)
end)
keysBox.FocusLost:Connect(function()
    applyKeys()
    task.spawn(rescan)
end)
btnTp.MouseButton1Click:Connect(function() task.spawn(runOnce) end)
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
    S.once = false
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
        if S.ammoMode == "inf" then
            ammoTxt = S.ammoHits > 0 and ("municao: travada (" .. S.ammoHits .. ")") or "municao: nao achei valor (usa R)"
        elseif S.ammoMode == "fast" then
            ammoTxt = "municao: recarga rapida" .. (S.ammoLow and (" (" .. S.ammoLow .. ")") or "")
        else
            ammoTxt = "municao: normal"
        end
        statusLbl.Text = ("Abatidos: %d  |  %s\nStatus: %s"):format(S.kills, ammoTxt, S.status)
    end
end)

task.spawn(rescan)
print(">>> Nexus Deer ESP v5 Loaded!")
