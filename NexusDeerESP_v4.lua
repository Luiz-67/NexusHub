--[[ Nexus Deer v4 (script SEPARADO) - jogo de caca
v4:
- PLANAR em vez de TELEPORTAR: o personagem desliza rapido rente ao chao ate o animal (igual ao Nexus Hub v37),
  sem teleporte, entao o servidor nao puxa de volta. Velocidade ajustavel (- / +).
- MUNICAO INFINITA (botao): mantem cheios os valores/atributos de municao das armas (Ammo, Mag, Clip, Bullets...).
  Se o jogo nao guardar a municao num valor que o cliente enxerga, volta sozinho pro R de recarga.
- AIMBOT SEM DISTANCIA: sem circulo/FOV, mira sempre no animal vivo mais perto, em qualquer distancia.
- ESP SEM DISTANCIA: contorno + nome + metros em todos os animais, de qualquer distancia
  (o Roblox so desenha ~31 contornos ao mesmo tempo: os 30 mais perto ganham contorno, todos ganham nome).
- AUTO CACA: sempre vai, mira e atira no animal MAIS PERTO; se ele morrer ou aparecer outro mais perto, reavalia.
v3: removido o log/DETECTAR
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
    alive = true, esp = true, aim = false, ray = false,
    smooth = 3, keys = {"deer", "doe", "buck", "fawn", "stag", "elk", "moose", "cervo", "veado", "viado"},
    tracked = {}, conns = {}, count = 0,
    hunt = false, busy = false, kills = 0, shots = 0, reloadEvery = 5, tpDist = 25,
    glideSpeed = 60,           -- studs/s ao planar (ajustavel na janela)
    ammoInf = true, ammoHits = 0,
    target = nil, skip = {}, status = "parado",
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
            local hum = m:FindFirstChildOfClass("Humanoid")
            local dead = hum and hum.Health <= 0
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

-- ================= UTILIDADES =================
local function isDead(m)
    if not m or not m.Parent or not m:IsDescendantOf(Workspace) then return true end
    local hum = m:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health <= 0
end

local function myRoot()
    local c = LP.Character
    return c and c:FindFirstChild("HumanoidRootPart")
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

-- ================= AIMBOT (sem distancia) =================
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

local function visible(camPos, pos, m)
    if not S.ray then return true end
    local f = {m}
    if LP.Character then f[2] = LP.Character end
    rayParams.FilterDescendantsInstances = f
    return Workspace:Raycast(camPos, pos - camPos, rayParams) == nil
end

local function aimStep()
    if not S.alive then return end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    -- durante IR/AUTO CACA a camera trava direto no animal escolhido
    if S.target then
        local tt = S.tracked[S.target]
        if tt and tt.part and tt.part.Parent then
            cam.CFrame = CFrame.lookAt(cam.CFrame.Position, tt.part.Position)
        end
        return
    end
    if not S.aim then return end
    -- v4: sem FOV nem distancia: mira no animal vivo mais perto de voce, onde estiver
    local root = myRoot()
    local origin = root and root.Position or cam.CFrame.Position
    local best, bestD, bestPos
    for m, t in pairs(S.tracked) do
        local p = t.part
        if p and p.Parent and not isDead(m) then
            local d = (p.Position - origin).Magnitude
            if (not bestD or d < bestD) and visible(cam.CFrame.Position, p.Position, m) then
                best, bestD, bestPos = m, d, p.Position
            end
        end
    end
    if best then
        local goal = CFrame.lookAt(cam.CFrame.Position, bestPos)
        cam.CFrame = cam.CFrame:Lerp(goal, 1 / math.max(1, S.smooth))
    end
end
RunService:BindToRenderStep("NexusDeerAim", Enum.RenderPriority.Camera.Value + 1, function()
    pcall(aimStep)
end)

-- ================= MUNICAO INFINITA =================
-- Mantem cheios os valores/atributos de municao das armas (Tool no personagem e na mochila).
local AMMO_WORDS = {"ammo", "mag", "clip", "bullet", "round", "municao", "munição", "bala", "cartridge", "shell", "arrow", "flecha"}
local AMMO_SKIP = {"max", "capacity", "damage", "dano", "reload", "recarga", "speed", "delay", "cooldown", "rate", "range"}
local ammoMax = setmetatable({}, {__mode = "k"})  -- [objeto] = maior valor ja visto
local attrMax = setmetatable({}, {__mode = "k"})  -- [objeto] = {[atributo] = maior}

local function nameHas(name, list)
    local l = name:lower()
    for _, w in ipairs(list) do
        if l:find(w, 1, true) then return true end
    end
    return false
end

local function isAmmoName(name)
    return nameHas(name, AMMO_WORDS) and not nameHas(name, AMMO_SKIP)
end

local function ammoOn(obj)
    local hits = 0
    -- atributos do proprio objeto
    local ok, attrs = pcall(obj.GetAttributes, obj)
    if ok and attrs then
        for k, v in pairs(attrs) do
            if type(v) == "number" and isAmmoName(k) then
                hits += 1
                attrMax[obj] = attrMax[obj] or {}
                local mx = math.max(attrMax[obj][k] or 0, v)
                attrMax[obj][k] = mx
                -- procura um limite declarado (MaxAmmo etc.) quando esta zerado
                if v < mx then pcall(obj.SetAttribute, obj, k, mx) end
            end
        end
    end
    -- valores filhos (NumberValue/IntValue)
    if (obj:IsA("NumberValue") or obj:IsA("IntValue")) and isAmmoName(obj.Name) then
        hits += 1
        local mx = math.max(ammoMax[obj] or 0, obj.Value)
        ammoMax[obj] = mx
        if obj.Value < mx then pcall(function() obj.Value = mx end) end
    end
    return hits
end

local function ammoStep()
    local hits = 0
    local roots = {LP.Character, LP:FindFirstChildOfClass("Backpack")}
    for _, r in ipairs(roots) do
        if r then
            for _, tool in ipairs(r:GetChildren()) do
                if tool:IsA("Tool") then
                    hits += ammoOn(tool)
                    for _, d in ipairs(tool:GetDescendants()) do hits += ammoOn(d) end
                end
            end
        end
    end
    -- atributos no proprio jogador/personagem
    hits += ammoOn(LP)
    if LP.Character then hits += ammoOn(LP.Character) end
    S.ammoHits = hits
end

task.spawn(function()
    while S.alive do
        task.wait(0.1)
        if S.ammoInf then pcall(ammoStep) end
    end
end)

-- ================= CACA (planar + tiro + recarga) =================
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

local function reload()
    S.status = "recarregando (R)..."
    pressR()
    task.wait(3)
    S.shots = 0
end

-- precisa recarregar no R? (so quando a municao infinita nao achou nenhum valor pra segurar)
local function needsReload()
    if S.ammoInf and S.ammoHits > 0 then return false end
    return S.shots >= S.reloadEvery
end

-- PLANAR: desliza rente ao chao ate ficar a S.tpDist do animal (sem teleporte).
-- Retorna true se chegou.
local function glideTo(m)
    local rayP = RaycastParams.new()
    rayP.FilterType = Enum.RaycastFilterType.Exclude
    local t0 = os.clock()
    while S.alive and (S.hunt or S.busy) do
        local t = S.tracked[m]
        local root = myRoot()
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if not (t and t.part and t.part.Parent and root and hum) or isDead(m) then return false end
        local dp = t.part.Position
        local flat = Vector3.new(dp.X - root.Position.X, 0, dp.Z - root.Position.Z)
        if flat.Magnitude <= S.tpDist then return true end   -- ja esta no alcance
        if os.clock() - t0 > 40 then return false end
        local dt = RunService.Heartbeat:Wait()
        local step = math.min(S.glideSpeed * dt, flat.Magnitude - S.tpDist + 1)
        local npos = root.Position + flat.Unit * step
        -- cola no chao (so a altura muda; nunca sobe no ar)
        local ig = {LP.Character}
        for mm in pairs(S.tracked) do ig[#ig + 1] = mm end
        rayP.FilterDescendantsInstances = ig
        local hit = Workspace:Raycast(Vector3.new(npos.X, root.Position.Y + 25, npos.Z), Vector3.new(0, -120, 0), rayP)
        local offset = hum.HipHeight + root.Size.Y / 2
        local y = hit and (hit.Position.Y + offset) or root.Position.Y
        npos = Vector3.new(npos.X, y, npos.Z)
        root.CFrame = CFrame.lookAt(npos, Vector3.new(dp.X, npos.Y, dp.Z))
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        S.status = ("planando ate %s (%dm)"):format(m.Name, math.floor(flat.Magnitude))
    end
    return false
end

-- caca 1 animal: planar, mirar e atirar ate abater
local function huntOne()
    local m = nearest()
    if not m then S.status = "nenhum animal achado" return false end
    local t = S.tracked[m]
    S.target = m
    S.status = "indo ate " .. m.Name
    glideTo(m)
    local tries = 0
    while S.alive and not isDead(m) and tries < 6 do
        if not (t.part and t.part.Parent) then break end
        local root = myRoot()
        if root and (t.part.Position - root.Position).Magnitude > S.tpDist + 20 then
            glideTo(m)   -- o animal andou: desliza de novo
        end
        if needsReload() then reload() end
        S.status = "atirando em " .. m.Name
        task.wait(0.15)
        click()
        S.shots = S.shots + 1
        tries = tries + 1
        task.wait(0.7)
    end
    local killed = isDead(m)
    if killed then
        S.kills = S.kills + 1
        S.status = "abatido! (" .. S.kills .. ")"
    else
        S.skip[m] = os.clock() + 10   -- nao abateu: pula esse por 10s
        S.status = "nao abateu, proximo"
    end
    S.target = nil
    return killed
end

local function runOnce()
    if S.busy then return end
    S.busy = true
    pcall(huntOne)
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
            task.wait((ok and got) and 0.3 or 1)
        end
        S.target = nil
        S.busy = false
        S.status = "parado"
    end)
end

-- ================= INTERFACE =================
local RED = Color3.fromRGB(200, 20, 45)
local GREEN = Color3.fromRGB(40, 190, 70)
local BLACK = Color3.fromRGB(12, 12, 12)
local DARK = Color3.fromRGB(30, 27, 27)
local WIN_H = 338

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
title.Text = "Nexus Deer v4"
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
local btnRay = mkBtn("SO VISIVEL: OFF", 0, 44, 0.5)
local btnScan = mkBtn("PROCURAR DE NOVO", 0.5, 44, 0.5)
local btnAmmo = mkBtn("MUNICAO INFINITA: ON", 0, 80, 1)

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
local spMinus = mkBtn("-", 0, 116, 0.25, 28)
local spLbl = mkLabel(116)
local spPlus = mkBtn("+", 0.75, 116, 0.25, 28)
local smMinus = mkBtn("-", 0, 148, 0.25, 28)
local smLbl = mkLabel(148)
local smPlus = mkBtn("+", 0.75, 148, 0.25, 28)

local keysBox = Instance.new("TextBox", body)
keysBox.Size = UDim2.new(1, -16, 0, 28)
keysBox.Position = UDim2.new(0, 8, 0, 182)
keysBox.BackgroundColor3 = Color3.fromRGB(35, 30, 30)
keysBox.BorderSizePixel = 0
keysBox.TextColor3 = Color3.new(1, 1, 1)
keysBox.PlaceholderText = "palavras do nome do animal, separadas por virgula"
keysBox.Font = Enum.Font.Code
keysBox.TextSize = 11
keysBox.ClearTextOnFocus = false
keysBox.Text = table.concat(S.keys, ",")
Instance.new("UICorner", keysBox).CornerRadius = UDim.new(0, 7)

local btnTp = mkBtn("IR + ATIRAR", 0, 218, 0.5)
local btnHunt = mkBtn("AUTO CACA: OFF", 0.5, 218, 0.5)

local statusLbl = Instance.new("TextLabel", body)
statusLbl.Size = UDim2.new(1, -16, 0, 44)
statusLbl.Position = UDim2.new(0, 8, 0, 254)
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
    btnRay.Text = "SO VISIVEL: " .. (S.ray and "ON" or "OFF")
    btnRay.BackgroundColor3 = S.ray and GREEN or RED
    btnAmmo.Text = "MUNICAO INFINITA: " .. (S.ammoInf and "ON" or "OFF")
    btnAmmo.BackgroundColor3 = S.ammoInf and GREEN or RED
    spLbl.Text = "planar: " .. S.glideSpeed
    smLbl.Text = "suave: " .. S.smooth
    btnHunt.Text = "AUTO CACA: " .. (S.hunt and "ON" or "OFF")
    btnHunt.BackgroundColor3 = S.hunt and GREEN or RED
end
refresh()

btnEsp.MouseButton1Click:Connect(function() S.esp = not S.esp refresh() end)
btnAim.MouseButton1Click:Connect(function() S.aim = not S.aim refresh() end)
btnRay.MouseButton1Click:Connect(function() S.ray = not S.ray refresh() end)
btnAmmo.MouseButton1Click:Connect(function() S.ammoInf = not S.ammoInf refresh() end)
spMinus.MouseButton1Click:Connect(function() S.glideSpeed = math.max(20, S.glideSpeed - 10) refresh() end)
spPlus.MouseButton1Click:Connect(function() S.glideSpeed = math.min(150, S.glideSpeed + 10) refresh() end)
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
        local ammoTxt = S.ammoInf and (S.ammoHits > 0 and ("municao: travada (" .. S.ammoHits .. ")") or "municao: nao achei valor (usa R)") or "municao: normal"
        statusLbl.Text = ("Abatidos: %d  |  %s\nStatus: %s"):format(S.kills, ammoTxt, S.status)
    end
end)

task.spawn(rescan)
print(">>> Nexus Deer v4 Loaded!")
