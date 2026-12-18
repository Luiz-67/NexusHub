--[[ Nexus Deer v13 - ESP + Aim + Tiro automatico + Recarga automatica
- Sem log
- Botao ATIRAR AUTO: atira sozinho quando um viado esta exatamente na mira
- Botao RECARREGAR AUTO: aperta R depois de cada tiro
- FOV (tamanho do aimbot): digite o numero na caixa ou use - / +
- Nao detecta mais jogadores como viado
]]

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
    if v.Name == "NexusDeer" then v:Destroy() end
end

local S = {
    alive = true, esp = true, aim = false, ray = true,
    shoot = false, reload = false,
    fov = 250, smooth = 3,
    keys = {"deer", "doe", "buck", "fawn", "stag", "elk", "moose", "cervo", "veado", "viado"},
    tracked = {}, conns = {}, count = 0,
    maxTracked = 60, maxVisual = 15, scanning = false,
    shootDelay = 0.4, lastShot = 0, reloadDelay = 0.6,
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

-- true se o modelo for personagem de algum jogador (inclusive o seu)
local function isPlayerModel(m)
    if Players:GetPlayerFromCharacter(m) then return true end
    if m == LP.Character then return true end
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character == m or p.Name == m.Name or p.DisplayName == m.Name then
            return true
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
    if isPlayerModel(m) then return end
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
            if o:IsA("Model") then pcall(track, o) end
            n = n + 1
            if n % 1500 == 0 then task.wait() end
        end
    end
    all = nil
    S.scanning = false
end

S.conns[#S.conns + 1] = Workspace.DescendantAdded:Connect(function(o)
    if o.ClassName == "Model" and S.count < S.maxTracked and matches(o.Name) then
        -- espera um pouco: o personagem do jogador so e ligado ao Player depois de entrar
        task.delay(1, function() pcall(track, o) end)
    end
end)

-- ================= ESP =================
local function makeGui(m, t)
    local g = Instance.new("BillboardGui")
    g.Name = "NexusDeerTag"
    g.Size = UDim2.fromOffset(140, 30)
    g.StudsOffset = Vector3.new(0, 3, 0)
    g.AlwaysOnTop = true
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
        if not m:IsDescendantOf(Workspace) or not t.part or not t.part.Parent or isPlayerModel(m) then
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
        if i <= S.maxVisual then
            if not e.t.gui then makeGui(e.m, e.t) end
            e.t.lbl.Text = ("%s [%dm]"):format(e.m.Name, math.floor(e.t.dist))
            if not e.t.hl then
                local h = Instance.new("Highlight")
                h.FillColor = Color3.fromRGB(255, 40, 40)
                h.FillTransparency = 0.6
                h.OutlineColor = Color3.new(1, 1, 1)
                h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                h.Parent = e.m
                e.t.hl = h
            end
        else
            if e.t.gui then e.t.gui:Destroy() e.t.gui = nil end
            if e.t.hl then e.t.hl:Destroy() e.t.hl = nil end
        end
    end
end

task.spawn(function()
    while S.alive do
        task.wait(0.5)
        pcall(espStep)
    end
end)

-- ================= AIMBOT =================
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
    if not (S.aim and S.alive) then return end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local center = Vector2.new(vp.X / 2, vp.Y / 2)
    local best, bestD, bestPos
    for m, t in pairs(S.tracked) do
        local p = t.part
        if p and p.Parent then
            local hum = m:FindFirstChildOfClass("Humanoid")
            if not (hum and hum.Health <= 0) then
                local sp, on = cam:WorldToViewportPoint(p.Position)
                if on then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < S.fov and (not bestD or d < bestD) and visible(cam.CFrame.Position, p.Position, m) then
                        best, bestD, bestPos = m, d, p.Position
                    end
                end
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

-- ================= TIRO + RECARGA AUTOMATICOS =================
local function pressKey(keyCode, vkCode)
    local ok = pcall(function()
        local vim = game:GetService("VirtualInputManager")
        vim:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.05)
        vim:SendKeyEvent(false, keyCode, false, game)
    end)
    if not ok and keypress and keyrelease then
        pcall(function()
            keypress(vkCode)
            task.wait(0.05)
            keyrelease(vkCode)
        end)
    end
end

local function doReload()
    pressKey(Enum.KeyCode.R, 0x52)
end

local function doShoot()
    local fired = false
    if mouse1click then
        fired = pcall(mouse1click)
    elseif mouse1press and mouse1release then
        fired = pcall(function()
            mouse1press()
            task.wait(0.05)
            mouse1release()
        end)
    end
    if not fired then
        local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
        if tool then pcall(function() tool:Activate() end) end
    end
end

-- acha o viado exatamente no centro da tela (mira)
local function deerOnCrosshair()
    local cam = Workspace.CurrentCamera
    if not cam then return nil end
    local vp = cam.ViewportSize
    local ray = cam:ViewportPointToRay(vp.X / 2, vp.Y / 2)
    local filter = {}
    if LP.Character then filter[1] = LP.Character end
    rayParams.FilterDescendantsInstances = filter
    local res = Workspace:Raycast(ray.Origin, ray.Direction * 1500, rayParams)
    if not res then return nil end
    local inst = res.Instance
    while inst and inst ~= Workspace do
        if S.tracked[inst] then
            local hum = inst:FindFirstChildOfClass("Humanoid")
            if not (hum and hum.Health <= 0) then return inst end
            return nil
        end
        inst = inst.Parent
    end
    return nil
end

task.spawn(function()
    while S.alive do
        task.wait(0.05)
        if S.shoot and tick() - S.lastShot >= S.shootDelay then
            local ok, target = pcall(deerOnCrosshair)
            if ok and target then
                S.lastShot = tick()
                doShoot()
                if S.reload then
                    task.delay(S.reloadDelay, function()
                        if S.alive and S.reload then doReload() end
                    end)
                    S.lastShot = tick() + S.reloadDelay + 0.6
                end
            end
        end
    end
end)

-- ================= INTERFACE =================
local RED = Color3.fromRGB(200, 20, 45)
local GREEN = Color3.fromRGB(40, 190, 70)
local BLACK = Color3.fromRGB(12, 12, 12)
local DARK = Color3.fromRGB(30, 27, 27)
local FIELD = Color3.fromRGB(35, 30, 30)
local WIN_H = 236

local ui = Instance.new("ScreenGui")
ui.Name = "NexusDeer"
ui.ResetOnSpawn = false
ui.DisplayOrder = 1000
ui.IgnoreGuiInset = true
ui.Parent = parentGui

local ring = Instance.new("Frame", ui)
ring.AnchorPoint = Vector2.new(0.5, 0.5)
ring.Position = UDim2.fromScale(0.5, 0.5)
ring.BackgroundTransparency = 1
ring.Visible = false
Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
local ringStroke = Instance.new("UIStroke", ring)
ringStroke.Color = Color3.fromRGB(255, 255, 255)
ringStroke.Transparency = 0.5
ringStroke.Thickness = 1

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
title.Text = "Nexus Deer v13"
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

local function mkInput(y)
    local l = Instance.new("TextBox", body)
    l.Size = UDim2.new(0.5, -12, 0, 28)
    l.Position = UDim2.new(0.25, 4, 0, y)
    l.BackgroundColor3 = FIELD
    l.BorderSizePixel = 0
    l.TextColor3 = Color3.fromRGB(255, 220, 120)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.ClearTextOnFocus = false
    Instance.new("UICorner", l).CornerRadius = UDim.new(0, 7)
    return l
end

local btnEsp = mkBtn("ESP: ON", 0, 8, 0.5)
local btnAim = mkBtn("AIMBOT: OFF", 0.5, 8, 0.5)
local btnRay = mkBtn("SO VISIVEL: ON", 0, 44, 0.5)
local btnScan = mkBtn("PROCURAR DE NOVO", 0.5, 44, 0.5)
local btnShoot = mkBtn("ATIRAR AUTO: OFF", 0, 80, 0.5)
local btnReload = mkBtn("RECARREGAR AUTO: OFF", 0.5, 80, 0.5)

local fovMinus = mkBtn("-", 0, 116, 0.25, 28)
local fovBox = mkInput(116)
local fovPlus = mkBtn("+", 0.75, 116, 0.25, 28)
local smMinus = mkBtn("-", 0, 148, 0.25, 28)
local smBox = mkInput(148)
local smPlus = mkBtn("+", 0.75, 148, 0.25, 28)

local keysBox = Instance.new("TextBox", body)
keysBox.Size = UDim2.new(1, -16, 0, 28)
keysBox.Position = UDim2.new(0, 8, 0, 180)
keysBox.BackgroundColor3 = FIELD
keysBox.BorderSizePixel = 0
keysBox.TextColor3 = Color3.new(1, 1, 1)
keysBox.PlaceholderText = "palavras do nome do animal, separadas por virgula"
keysBox.Font = Enum.Font.Code
keysBox.TextSize = 11
keysBox.ClearTextOnFocus = false
keysBox.Text = table.concat(S.keys, ",")
Instance.new("UICorner", keysBox).CornerRadius = UDim.new(0, 7)

local function refresh()
    btnEsp.Text = "ESP: " .. (S.esp and "ON" or "OFF")
    btnEsp.BackgroundColor3 = S.esp and GREEN or RED
    btnAim.Text = "AIMBOT: " .. (S.aim and "ON" or "OFF")
    btnAim.BackgroundColor3 = S.aim and GREEN or RED
    btnRay.Text = "SO VISIVEL: " .. (S.ray and "ON" or "OFF")
    btnRay.BackgroundColor3 = S.ray and GREEN or RED
    btnShoot.Text = "ATIRAR AUTO: " .. (S.shoot and "ON" or "OFF")
    btnShoot.BackgroundColor3 = S.shoot and GREEN or RED
    btnReload.Text = "RECARREGAR AUTO: " .. (S.reload and "ON" or "OFF")
    btnReload.BackgroundColor3 = S.reload and GREEN or RED
    fovBox.Text = "FOV: " .. S.fov
    smBox.Text = "suave: " .. S.smooth
    ring.Size = UDim2.fromOffset(S.fov * 2, S.fov * 2)
    ring.Visible = S.aim
end
refresh()

btnEsp.MouseButton1Click:Connect(function() S.esp = not S.esp refresh() end)
btnAim.MouseButton1Click:Connect(function() S.aim = not S.aim refresh() end)
btnRay.MouseButton1Click:Connect(function() S.ray = not S.ray refresh() end)
btnShoot.MouseButton1Click:Connect(function() S.shoot = not S.shoot refresh() end)
btnReload.MouseButton1Click:Connect(function() S.reload = not S.reload refresh() end)
fovMinus.MouseButton1Click:Connect(function() S.fov = math.max(20, S.fov - 25) refresh() end)
fovPlus.MouseButton1Click:Connect(function() S.fov = math.min(1000, S.fov + 25) refresh() end)
smMinus.MouseButton1Click:Connect(function() S.smooth = math.max(1, S.smooth - 1) refresh() end)
smPlus.MouseButton1Click:Connect(function() S.smooth = math.min(30, S.smooth + 1) refresh() end)

-- digitar o tamanho do FOV / suavidade direto na caixa
fovBox.FocusLost:Connect(function()
    local n = tonumber(fovBox.Text:match("%d+"))
    if n then S.fov = math.clamp(n, 20, 1000) end
    refresh()
end)
smBox.FocusLost:Connect(function()
    local n = tonumber(smBox.Text:match("%d+"))
    if n then S.smooth = math.clamp(n, 1, 30) end
    refresh()
end)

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
    pcall(function() RunService:UnbindFromRenderStep("NexusDeerAim") end)
    for _, c in ipairs(S.conns) do pcall(c.Disconnect, c) end
    S.conns = {}
    for m in pairs(S.tracked) do untrack(m) end
    if ui then ui:Destroy() end
    if getgenv then getgenv().NexusDeerStop = nil end
end
closeBtn.MouseButton1Click:Connect(stop)
if getgenv then getgenv().NexusDeerStop = stop end

task.spawn(rescan)
print(">>> Nexus Deer v13 Loaded!")
