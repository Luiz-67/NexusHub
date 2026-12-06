--[[ Nexus Racer Bot v1.0 (script SEPARADO) - jogo de corrida vista de cima (SCORE / BEST, A/D, SPACE, Q)
O bot joga sozinho: acha o jogo pela palavra SCORE, descobre as faixas da pista pelas linhas
brancas, acha o seu carro (vermelho/mais embaixo) e os carros inimigos (mesmo tamanho) e,
quando algum inimigo vem na sua faixa, troca de faixa apertando A / D.
Botoes: BOT ON/OFF, AUTO REINICIAR (aperta SPACE quando o score para), ANTECIPAR -/+ (quanto
antes ele desvia) e DIAGNOSTICO (copia o que o script esta vendo, para ajustar ao seu jogo).
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local playerGui = LP:WaitForChild("PlayerGui")
local parentGui = (gethui and gethui()) or playerGui

if getgenv and getgenv().NexusRacerStop then pcall(getgenv().NexusRacerStop) end
for _, v in ipairs(parentGui:GetChildren()) do
    if v.Name == "NexusRacer" then v:Destroy() end
end

local vim
pcall(function() vim = game:GetService("VirtualInputManager") end)

local S = {
    alive = true, on = false, restart = false, look = 2.5,
    root = nil, objs = {}, rootConns = {}, conns = {},
    carW = nil, carH = nil, lanes = nil, lines = nil,
    player = nil, prev = setmetatable({}, {__mode = "k"}),
    lastTap = 0, lastSpace = 0, score = nil, scoreAt = os.clock(), scoreLbl = nil,
    status = "procurando o jogo...", info = {}, lastGeo = 0, lastFind = 0, lastScore = 0,
    plX = nil, plT = 0, plVx = 0,
}

-- ================= TECLAS =================
local VK = {[Enum.KeyCode.A] = 0x41, [Enum.KeyCode.D] = 0x44, [Enum.KeyCode.Space] = 0x20}
local function key(code, down)
    if vim then
        pcall(vim.SendKeyEvent, vim, down, code, false, game)
    elseif down and keypress then
        pcall(keypress, VK[code])
    elseif (not down) and keyrelease then
        pcall(keyrelease, VK[code])
    end
end
local function tap(code)
    key(code, true)
    task.delay(0.045, function() key(code, false) end)
end

-- ================= INTERFACE =================
local RED = Color3.fromRGB(200, 20, 45)
local GREEN = Color3.fromRGB(40, 190, 70)
local BLACK = Color3.fromRGB(12, 12, 12)
local DARK = Color3.fromRGB(30, 27, 27)

local ui = Instance.new("ScreenGui")
ui.Name = "NexusRacer"
ui.ResetOnSpawn = false
ui.DisplayOrder = 1000
ui.Parent = parentGui

local win = Instance.new("Frame", ui)
win.Size = UDim2.fromOffset(300, 270)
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
    scale.Scale = math.clamp(math.min((vp.Y - 24) / 270, (vp.X - 24) / 300), 0.5, 1)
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
title.Text = "Nexus Racer Bot v1.0"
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

local function mkBtn(text, xs, y, ws)
    local b = Instance.new("TextButton", body)
    b.Size = UDim2.new(ws, -12, 0, 30)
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

local btnBot = mkBtn("BOT: OFF", 0, 8, 1)
local btnRestart = mkBtn("AUTO REINICIAR: OFF", 0, 44, 1)
local btnLess = mkBtn("ANTECIPAR -", 0, 80, 0.5)
local btnMore = mkBtn("ANTECIPAR +", 0.5, 80, 0.5)
local btnDump = mkBtn("DIAGNOSTICO (copiar)", 0, 116, 1)

local statusLbl = Instance.new("TextLabel", body)
statusLbl.Size = UDim2.new(1, -16, 1, -158)
statusLbl.Position = UDim2.new(0, 8, 0, 152)
statusLbl.BackgroundColor3 = Color3.fromRGB(20, 18, 18)
statusLbl.BorderSizePixel = 0
statusLbl.TextColor3 = Color3.fromRGB(225, 225, 225)
statusLbl.Font = Enum.Font.Code
statusLbl.TextSize = 11
statusLbl.TextWrapped = true
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextYAlignment = Enum.TextYAlignment.Top
statusLbl.Text = ""
Instance.new("UICorner", statusLbl).CornerRadius = UDim.new(0, 7)

local function setToggle(btn, label, on)
    btn.Text = label .. (on and ": ON" or ": OFF")
    btn.BackgroundColor3 = on and GREEN or RED
end

-- ================= ACHAR O JOGO =================
local function isVis(o)
    local a = o
    while a and a ~= S.root do
        if a:IsA("GuiObject") and not a.Visible then return false end
        a = a.Parent
    end
    return S.root ~= nil and S.root.Parent ~= nil and S.root.Enabled
end

local function attach(root)
    for _, c in ipairs(S.rootConns) do pcall(c.Disconnect, c) end
    S.rootConns = {}
    S.root = root
    S.objs = {}
    S.player, S.carW, S.carH, S.lanes, S.lines = nil, nil, nil, nil, nil
    for _, o in ipairs(root:GetDescendants()) do
        if o:IsA("GuiObject") then S.objs[o] = true end
    end
    S.rootConns[1] = root.DescendantAdded:Connect(function(d)
        if d:IsA("GuiObject") then S.objs[d] = true end
    end)
    S.rootConns[2] = root.DescendantRemoving:Connect(function(d) S.objs[d] = nil end)
end

local function findRoot()
    for _, o in ipairs(playerGui:GetDescendants()) do
        if o:IsA("TextLabel") and o.Visible and o.Text:lower():find("score", 1, true) then
            local sg = o:FindFirstAncestorOfClass("ScreenGui")
            if sg and sg ~= ui and sg.Enabled then
                S.scoreLbl = o
                return sg
            end
        end
    end
    return nil
end

local function readScore()
    local lbl = S.scoreLbl
    if not (lbl and lbl.Parent) then
        S.scoreLbl = nil
        for o in pairs(S.objs) do
            if o:IsA("TextLabel") and o.Text:lower():find("score", 1, true) and o.Text:match("%d") then
                S.scoreLbl = o
                break
            end
        end
        lbl = S.scoreLbl
    end
    if lbl then
        local n = tonumber(lbl.Text:lower():match("score%D*(%d+)"))
        if n then return n end
    end
    return nil
end

-- ================= GEOMETRIA (tamanho do carro e faixas) =================
local function refreshGeometry()
    local root = S.root
    if not root then return end
    local vp = root.AbsoluteSize
    -- tamanho do carro = tamanho mais comum entre objetos "em pe" (largura/altura 0.45-0.8)
    local buckets = {}
    for o in pairs(S.objs) do
        if o:IsA("Frame") or o:IsA("ImageLabel") then
            local sz = o.AbsoluteSize
            if sz.Y > 0 and sz.Y >= vp.Y * 0.06 and sz.Y <= vp.Y * 0.3 then
                local r = sz.X / sz.Y
                if r >= 0.45 and r <= 0.8 and isVis(o) then
                    local k = math.floor(sz.X / 4 + 0.5) .. "x" .. math.floor(sz.Y / 4 + 0.5)
                    local b = buckets[k]
                    if not b then b = {n = 0, w = sz.X, h = sz.Y}; buckets[k] = b end
                    b.n = b.n + 1
                end
            end
        end
    end
    local best
    for _, b in pairs(buckets) do
        if not best or b.n > best.n or (b.n == best.n and b.w * b.h > best.w * best.h) then best = b end
    end
    if best then S.carW, S.carH = best.w, best.h end

    -- linhas verticais finas (bordas e tracejado da pista)
    local thin, maxH = {}, 0
    local maxThinW = math.max(14, vp.X * 0.015)
    for o in pairs(S.objs) do
        if o:IsA("Frame") or o:IsA("ImageLabel") then
            local sz = o.AbsoluteSize
            if sz.X > 0 and sz.X <= maxThinW and sz.Y >= 20 and sz.Y / sz.X >= 3 and isVis(o) then
                thin[#thin + 1] = {x = o.AbsolutePosition.X + sz.X / 2, h = sz.Y}
                if sz.Y > maxH then maxH = sz.Y end
            end
        end
    end
    table.sort(thin, function(a, b) return a.x < b.x end)
    local clusters = {}
    for _, t in ipairs(thin) do
        local c = clusters[#clusters]
        if c and t.x - c.last <= 6 then
            c.sum = c.sum + t.x; c.n = c.n + 1; c.last = t.x
            if t.h > c.maxH then c.maxH = t.h end
        else
            clusters[#clusters + 1] = {sum = t.x, n = 1, last = t.x, maxH = t.h}
        end
    end
    local lines = {}
    for _, c in ipairs(clusters) do
        if c.n >= 3 or c.maxH >= maxH * 0.5 then lines[#lines + 1] = c.sum / c.n end
    end
    S.lines = lines
    if #lines >= 3 then
        local lanes = {}
        for i = 1, #lines - 1 do lanes[i] = (lines[i] + lines[i + 1]) / 2 end
        S.lanes = lanes
    else
        S.lanes = nil
    end
end

-- ================= LOGICA DO BOT =================
local function carCandidates()
    local list = {}
    local cw, ch = S.carW, S.carH
    for o in pairs(S.objs) do
        if o:IsA("Frame") or o:IsA("ImageLabel") then
            local sz = o.AbsoluteSize
            if math.abs(sz.X - cw) <= cw * 0.08 and math.abs(sz.Y - ch) <= ch * 0.08 and isVis(o) then
                local p = o.AbsolutePosition
                list[#list + 1] = {o = o, x = p.X, y = p.Y, cx = p.X + sz.X / 2, cy = p.Y + sz.Y / 2}
            end
        end
    end
    -- tira duplicados (brilho/contorno na mesma posicao)
    local out = {}
    for _, c in ipairs(list) do
        local dup = false
        for _, k in ipairs(out) do
            if math.abs(c.cx - k.cx) < cw * 0.3 and math.abs(c.cy - k.cy) < ch * 0.3 then dup = true; break end
        end
        if not dup then out[#out + 1] = c end
    end
    return out
end

local function colorOf(o)
    local ok, c = pcall(function() return o.BackgroundColor3 end)
    return ok and c or nil
end

local function pickPlayer(cars)
    local best, bestScore
    local vpH = S.root.AbsoluteSize.Y
    for _, c in ipairs(cars) do
        local sc = 0
        local n = c.o.Name:lower()
        if n:find("player", 1, true) or n:find("you", 1, true) then sc = sc + 100 end
        local col = colorOf(c.o)
        if col then
            local r, g, b = col.R * 255, col.G * 255, col.B * 255
            if r > 150 and g < 110 and b < 130 then sc = sc + 10 end
        end
        if c.cy > vpH * 0.55 then sc = sc + 5 end
        sc = sc + c.cy / 10000
        if not bestScore or sc > bestScore then best, bestScore = c, sc end
    end
    return best
end

local function nearestLane(x)
    local bi, bd = 1, math.huge
    for i, lx in ipairs(S.lanes) do
        local d = math.abs(lx - x)
        if d < bd then bi, bd = i, d end
    end
    return bi
end

local function step()
    local now = os.clock()
    local root = S.root
    if not (root and root.Parent) then
        if now - S.lastFind > 1 then
            S.lastFind = now
            local r = findRoot()
            if r then attach(r); S.status = "jogo encontrado: " .. r.Name end
        end
        if not S.root or not S.root.Parent then S.status = "procurando o jogo (palavra SCORE)..."; return end
    end

    if now - S.lastGeo > 0.5 then S.lastGeo = now; pcall(refreshGeometry) end
    if now - S.lastScore > 0.25 then
        S.lastScore = now
        local sc = readScore()
        if sc ~= nil and sc ~= S.score then S.scoreAt = now end
        S.score = sc
    end

    -- reiniciar sozinho quando o score para
    if S.restart and S.on and S.score ~= nil and now - S.scoreAt > 2.5 and now - S.lastSpace > 1.2 then
        S.lastSpace = now
        tap(Enum.KeyCode.Space)
    end

    if not (S.carW and S.lanes) then
        S.status = ("faixas: %d linhas achadas (preciso de 3+) | carro: %s\nUse DIAGNOSTICO e me mande o texto."):format(
            S.lines and #S.lines or 0, S.carW and "ok" or "nao achei")
        return
    end

    local cars = carCandidates()
    local pl
    if S.player and S.player.Parent and isVis(S.player) then
        for _, c in ipairs(cars) do if c.o == S.player then pl = c; break end end
    end
    if not pl then
        pl = pickPlayer(cars)
        S.player = pl and pl.o or nil
    end
    if not pl then S.status = "nao achei o seu carro"; return end

    -- velocidade horizontal do seu carro
    local dtp = now - S.plT
    if S.plX and dtp > 0 then S.plVx = (pl.cx - S.plX) / dtp end
    S.plX, S.plT = pl.cx, now

    local cw, ch = S.carW, S.carH
    local ptop, pbottom = pl.y, pl.y + ch
    local plane = nearestLane(pl.cx)
    local blocked, nEnemy = {}, 0
    for _, e in ipairs(cars) do
        if e.o ~= pl.o then
            nEnemy = nEnemy + 1
            local vy = 0
            local pv = S.prev[e.o]
            if pv and now > pv.t then vy = math.max(0, (e.y - pv.y) / (now - pv.t)) end
            S.prev[e.o] = {y = e.y, t = now}
            local look = ch * S.look + vy * 0.25
            local ebottom = e.y + ch
            if ebottom >= ptop - look and e.y <= pbottom then
                for k, lx in ipairs(S.lanes) do
                    local pL, pR = lx - cw / 2 - 2, lx + cw / 2 + 2
                    local eL, eR = e.cx - cw / 2, e.cx + cw / 2
                    if eL < pR and eR > pL then
                        if not blocked[k] or ebottom > blocked[k] then blocked[k] = ebottom end
                    end
                end
            end
        end
    end

    local target = plane
    if blocked[plane] then
        local bestK, bestCost
        for k = 1, #S.lanes do
            local cost = math.abs(k - plane)
            local lo, hi = math.min(k, plane), math.max(k, plane)
            for m = lo, hi do
                if m ~= plane and m ~= k and blocked[m] then cost = cost + 1.5 end
            end
            if blocked[k] then cost = cost + 100 + blocked[k] / 10 end
            if not bestCost or cost < bestCost then bestK, bestCost = k, cost end
        end
        target = bestK or plane
    end

    S.info = {lanes = #S.lanes, lane = plane, target = target, enemies = nEnemy}
    S.status = ("faixas: %d | sua faixa: %d -> alvo: %d\ninimigos: %d | score: %s | carro: %dx%d\n%s"):format(
        #S.lanes, plane, target, nEnemy, tostring(S.score), math.floor(cw), math.floor(ch), S.on and "BOT jogando" or "BOT desligado")

    if not S.on then return end
    local dx = S.lanes[target] - pl.cx
    if math.abs(dx) > cw * 0.12 then
        local dir = dx < 0 and Enum.KeyCode.A or Enum.KeyCode.D
        local movingToward = (S.plVx * dx > 0) and math.abs(S.plVx) > 30
        if not (movingToward and math.abs(dx) > cw * 0.5) and now - S.lastTap >= 0.1 then
            S.lastTap = now
            tap(dir)
        end
    end
end

S.conns[#S.conns + 1] = RunService.Heartbeat:Connect(function()
    if S.alive then
        local ok, err = pcall(step)
        if not ok then S.status = "erro: " .. tostring(err) end
    end
end)

-- ================= BOTOES =================
btnBot.MouseButton1Click:Connect(function()
    S.on = not S.on
    setToggle(btnBot, "BOT", S.on)
    if S.on and not vim and not keypress then
        S.status = "Seu executor nao consegue apertar teclas (sem VirtualInputManager/keypress)."
    end
end)
btnRestart.MouseButton1Click:Connect(function()
    S.restart = not S.restart
    setToggle(btnRestart, "AUTO REINICIAR", S.restart)
end)
btnLess.MouseButton1Click:Connect(function() S.look = math.max(1, S.look - 0.5) end)
btnMore.MouseButton1Click:Connect(function() S.look = math.min(6, S.look + 0.5) end)

btnDump.MouseButton1Click:Connect(function()
    local out = {}
    local function add(s) out[#out + 1] = s end
    add("root=" .. (S.root and S.root:GetFullName() or "nil") .. " vp=" .. (S.root and tostring(S.root.AbsoluteSize) or "?"))
    add("score=" .. tostring(S.score) .. " label=" .. (S.scoreLbl and S.scoreLbl:GetFullName() or "nil"))
    add("carro=" .. tostring(S.carW) .. "x" .. tostring(S.carH) .. " look=" .. S.look)
    add("linhas(x)=" .. table.concat((function() local t = {} for i, x in ipairs(S.lines or {}) do t[i] = math.floor(x) end return t end)(), ","))
    add("faixas(x)=" .. table.concat((function() local t = {} for i, x in ipairs(S.lanes or {}) do t[i] = math.floor(x) end return t end)(), ","))
    add("teclas: vim=" .. tostring(vim ~= nil) .. " keypress=" .. tostring(keypress ~= nil))
    if S.carW then
        for _, c in ipairs(carCandidates()) do
            local col = colorOf(c.o)
            add(("carro-candidato %s [%s] x=%d y=%d cor=%s%s"):format(c.o.Name, c.o.ClassName, math.floor(c.cx), math.floor(c.cy),
                col and ("%d,%d,%d"):format(math.floor(col.R * 255), math.floor(col.G * 255), math.floor(col.B * 255)) or "?",
                (S.player == c.o) and " <== VOCE" or ""))
        end
    end
    local text = table.concat(out, "\n")
    if setclipboard then
        pcall(setclipboard, text)
        S.status = "Diagnostico copiado. Cole e me mande."
    elseif writefile then
        pcall(writefile, "NexusRacer_diag.txt", text)
        S.status = "Diagnostico salvo em NexusRacer_diag.txt"
    else
        S.status = text
    end
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    win.Size = minimized and UDim2.fromOffset(300, 36) or UDim2.fromOffset(300, 270)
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

local cam = Workspace.CurrentCamera
if cam then S.conns[#S.conns + 1] = cam:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end

local function stop()
    S.alive = false
    S.on = false
    for _, c in ipairs(S.conns) do pcall(c.Disconnect, c) end
    for _, c in ipairs(S.rootConns) do pcall(c.Disconnect, c) end
    key(Enum.KeyCode.A, false); key(Enum.KeyCode.D, false)
    if ui then ui:Destroy() end
    if getgenv then getgenv().NexusRacerStop = nil end
end
closeBtn.MouseButton1Click:Connect(stop)
if getgenv then getgenv().NexusRacerStop = stop end

task.spawn(function()
    while S.alive do
        task.wait(0.25)
        statusLbl.Text = ("%s\nanteciparia: %.1f"):format(S.status, S.look)
    end
end)

print(">>> Nexus Racer Bot v1.0 Loaded!")
