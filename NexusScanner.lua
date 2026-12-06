--[[ Nexus Scanner v1.0 (script SEPARADO do Nexus Hub)
Mostra o que acontece no jogo quando você faz uma ação:
  - qual botão você clicou (e quantas vezes, se clicar em sequência)
  - qual SCRIPT do jogo trata esse clique (getconnections)
  - quais REMOTES (FireServer/InvokeServer) o clique disparou, com os argumentos
  - o que o SERVIDOR respondeu (OnClientEvent dos remotes)
  - quais TEXTOS apareceram/mudaram na tela depois (cooldown, mensagem de erro...)
    e quanto tempo ficaram
Como usar: ligue o SCANNER, clique no botão do jogo (várias vezes, até dar o erro)
e leia o log. COPIAR LOG copia tudo; SALVAR CODIGO tenta decompilar os scripts achados.
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local PPS = game:GetService("ProximityPromptService")
local GuiService = game:GetService("GuiService")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local playerGui = LP:WaitForChild("PlayerGui")
local parentGui = (gethui and gethui()) or playerGui

if getgenv and getgenv().NexusScannerStop then pcall(getgenv().NexusScannerStop) end
for _, v in ipairs(parentGui:GetChildren()) do
    if v.Name == "NexusScanner" then v:Destroy() end
end

local S = {
    on = false, alive = true, winUntil = 0, cur = nil,
    lines = {}, buf = {}, conns = {}, scripts = {}, scriptList = {},
    remoteHooked = {}, hooked = false, dirty = true,
}

-- ================= UTIL =================
local function stamp() return os.date("%H:%M:%S") end

local function short(inst)
    local ok, n = pcall(inst.GetFullName, inst)
    if not ok then return tostring(inst) end
    local prefix = "Players." .. LP.Name .. ".PlayerGui."
    if n:sub(1, #prefix) == prefix then n = n:sub(#prefix + 1) end
    return n
end

local function fmt(v, d)
    d = d or 0
    local t = typeof(v)
    if t == "string" then
        local s = v:gsub("[\r\n]", " ")
        if #s > 40 then s = s:sub(1, 40) .. "..." end
        return '"' .. s .. '"'
    elseif t == "Instance" then
        return short(v)
    elseif t == "table" then
        if d >= 1 then return "{...}" end
        local parts, n = {}, 0
        for k, x in pairs(v) do
            n = n + 1
            if n > 5 then parts[#parts + 1] = "..."; break end
            local key = (type(k) == "number") and "" or (tostring(k) .. "=")
            parts[#parts + 1] = key .. fmt(x, d + 1)
        end
        return "{" .. table.concat(parts, ", ") .. "}"
    end
    return tostring(v)
end

local function fmtPack(p)
    local parts = {}
    for i = 1, math.min(p.n or #p, 6) do parts[i] = fmt(p[i]) end
    if (p.n or #p) > 6 then parts[#parts + 1] = "..." end
    return table.concat(parts, ", ")
end

local function addLine(text)
    local l = {s = text}
    S.lines[#S.lines + 1] = l
    if #S.lines > 220 then table.remove(S.lines, 1) end
    S.dirty = true
    return l
end

local function fullText()
    local out = {}
    for i, l in ipairs(S.lines) do out[i] = l.s end
    return table.concat(out, "\n")
end

-- ================= SNAPSHOT DE TEXTOS =================
local ui -- ScreenGui do scanner (definido abaixo)

local function isVisible(o)
    local a = o
    while a and a ~= playerGui do
        if a == ui then return false end
        if a:IsA("GuiObject") and not a.Visible then return false end
        if a:IsA("ScreenGui") and not a.Enabled then return false end
        a = a.Parent
    end
    return a == playerGui
end

local function snapshot()
    local snap = {}
    for _, o in ipairs(playerGui:GetDescendants()) do
        if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then
            local t = o.Text
            if t ~= "" and isVisible(o) then snap[o] = t end
        end
    end
    return snap
end

-- ================= ENTRADAS (ações) =================
local function headText(c)
    return string.format("[%s] > %s%s", c.stamp, c.label, c.clicks > 1 and (" x" .. c.clicks) or "")
end

local function textLineStr(tl)
    local s = string.format('  [TEXTO +%.1fs] "%s" (%s)', tl.first, tl.text:gsub("[\r\n]", " "), tl.path)
    if tl.n > 1 then s = s .. " [mudou " .. tl.n .. "x]" end
    if tl.gone then s = s .. string.format(" -> sumiu +%.1fs", tl.gone) end
    return s
end

local SIGNALS_BTN = {"MouseButton1Click", "Activated", "MouseButton1Down", "MouseButton1Up", "TouchTap", "InputBegan"}
local SIGNALS_GUI = {"InputBegan", "InputEnded"}

local function findHandlers(c, target)
    if not getconnections then return end
    local chain, o = {}, target
    for _ = 1, 4 do
        if o and o:IsA("GuiObject") then chain[#chain + 1] = o end
        o = o and o.Parent
    end
    local seen = {}
    for _, obj in ipairs(chain) do
        local sigs = obj:IsA("GuiButton") and SIGNALS_BTN or SIGNALS_GUI
        for _, sig in ipairs(sigs) do
            local ok, conns = pcall(getconnections, obj[sig])
            if ok and conns then
                for _, cn in ipairs(conns) do
                    local fn = cn.Function
                    if type(fn) == "function" and not (iscclosure and iscclosure(fn)) then
                        local scr
                        pcall(function()
                            local env = getfenv(fn)
                            if env and typeof(env.script) == "Instance" then scr = env.script end
                        end)
                        local fname, fline
                        pcall(function() fname = debug.info(fn, "n"); fline = debug.info(fn, "l") end)
                        local where = scr and short(scr) or "(script desconhecido)"
                        local key = where .. sig .. tostring(fline)
                        if not seen[key] then
                            seen[key] = true
                            local extra = ""
                            if fname and fname ~= "" then extra = extra .. " funcao " .. fname end
                            if fline then extra = extra .. " linha " .. fline end
                            local on = (obj == target) and "" or (" (em " .. obj.Name .. ")")
                            addLine("  [CODIGO] " .. sig .. on .. " -> " .. where .. extra)
                            if scr and not S.scripts[scr] then
                                S.scripts[scr] = true
                                S.scriptList[#S.scriptList + 1] = scr
                            end
                        end
                    end
                end
            end
        end
    end
end

local function startEntry(key, label, target)
    local now = os.clock()
    local c = S.cur
    if c and c.key == key and now < c.endAt then
        c.clicks = c.clicks + 1
        c.endAt = now + 4
        S.winUntil = c.endAt
        c.head.s = headText(c)
        S.dirty = true
        return
    end
    c = {
        key = key, label = label, t0 = now, stamp = stamp(), clicks = 1,
        endAt = now + 4, remotes = {}, texts = {},
    }
    c.last = snapshot()
    c.head = addLine("")
    c.head.s = headText(c)
    S.cur = c
    S.winUntil = c.endAt
    if target then findHandlers(c, target) end
end

-- ================= CLIQUE EM GUI =================
local function hasInputHandler(o)
    if not getconnections then return false end
    for _, sig in ipairs({"InputBegan", "TouchTap"}) do
        local ok, conns = pcall(getconnections, o[sig])
        if ok and conns and #conns > 0 then return true end
    end
    return false
end

local function onInput(input)
    if not (S.on and S.alive) then return end
    local ut = input.UserInputType
    if ut ~= Enum.UserInputType.MouseButton1 and ut ~= Enum.UserInputType.Touch then return end
    local p = input.Position
    local hits = playerGui:GetGuiObjectsAtPosition(p.X, p.Y)
    if #hits == 0 and ut == Enum.UserInputType.MouseButton1 then
        local inset = GuiService:GetGuiInset()
        hits = playerGui:GetGuiObjectsAtPosition(p.X, p.Y - inset.Y)
    end
    local target
    for _, o in ipairs(hits) do
        if not o:IsDescendantOf(ui) and o:IsA("GuiButton") then target = o; break end
    end
    if not target then
        for i = 1, math.min(3, #hits) do
            local o = hits[i]
            if not o:IsDescendantOf(ui) and hasInputHandler(o) then target = o; break end
        end
    end
    if not target then return end
    local txt = ""
    if target:IsA("TextButton") and target.Text ~= "" then txt = ' "' .. target.Text:gsub("[\r\n]", " ") .. '"' end
    startEntry(target, "CLIQUE: " .. short(target) .. " (" .. target.ClassName .. txt .. ")", target)
end

-- ================= REMOTES =================
local function installHook()
    if S.hooked or not hookmetamethod or not getnamecallmethod then return end
    local getm = getnamecallmethod
    local chk = checkcaller or function() return false end
    local old
    local function handler(self, ...)
        local m = getm()
        if S.on and S.alive and (m == "FireServer" or m == "InvokeServer")
            and os.clock() < S.winUntil and not chk() then
            if m == "InvokeServer" then
                local ret = table.pack(old(self, ...))
                S.buf[#S.buf + 1] = {kind = "out", remote = self, method = m, args = table.pack(...), ret = ret}
                return table.unpack(ret, 1, ret.n)
            end
            S.buf[#S.buf + 1] = {kind = "out", remote = self, method = m, args = table.pack(...)}
        end
        return old(self, ...)
    end
    local ok = pcall(function()
        old = hookmetamethod(game, "__namecall", (newcclosure or function(f) return f end)(handler))
    end)
    S.hooked = ok
end

local function hookRemote(r)
    if S.remoteHooked[r] then return end
    if not (r:IsA("RemoteEvent") or r:IsA("UnreliableRemoteEvent")) then return end
    S.remoteHooked[r] = true
    local cn = r.OnClientEvent:Connect(function(...)
        if S.on and S.alive and os.clock() < S.winUntil then
            S.buf[#S.buf + 1] = {kind = "in", remote = r, args = table.pack(...)}
        end
    end)
    S.conns[#S.conns + 1] = cn
end

local function hookAllRemotes()
    for _, d in ipairs(RS:GetDescendants()) do pcall(hookRemote, d) end
    S.conns[#S.conns + 1] = RS.DescendantAdded:Connect(function(d) pcall(hookRemote, d) end)
end

local function flushBuffer()
    local buf = S.buf
    if #buf == 0 then return end
    S.buf = {}
    local c = S.cur
    if not c then return end
    for _, it in ipairs(buf) do
        local rname = short(it.remote):gsub("^ReplicatedStorage%.", "")
        local key = it.kind .. rname .. (it.method or "")
        local r = c.remotes[key]
        local args = fmtPack(it.args)
        local ret = it.ret and (" -> " .. fmtPack(it.ret)) or ""
        local dt = os.clock() - c.t0
        local function build(rr)
            local base
            if it.kind == "out" then
                base = string.format("  [REMOTE +%.1fs] %s:%s(%s)%s", rr.first, rname, it.method, rr.args, rr.ret)
            else
                base = string.format("  [SERVIDOR +%.1fs] %s.OnClientEvent(%s)", rr.first, rname, rr.args)
            end
            if rr.n > 1 then base = base .. " x" .. rr.n end
            return base
        end
        if r then
            r.n = r.n + 1; r.args = args; r.ret = ret
            r.line.s = build(r)
        else
            r = {n = 1, first = dt, args = args, ret = ret}
            r.line = addLine("")
            r.line.s = build(r)
            c.remotes[key] = r
        end
    end
end

-- ================= DIFF DE TEXTOS =================
local function diffTexts(c, now)
    local snap = snapshot()
    local rel = now - c.t0
    for o, t in pairs(snap) do
        if c.last[o] ~= t then
            local tl = c.texts[o]
            if tl then
                tl.n = tl.n + 1; tl.text = t; tl.gone = nil
                tl.line.s = textLineStr(tl)
            else
                tl = {n = 1, first = rel, text = t, path = short(o)}
                tl.line = addLine("")
                tl.line.s = textLineStr(tl)
                c.texts[o] = tl
            end
            S.dirty = true
        end
    end
    for o, tl in pairs(c.texts) do
        if snap[o] == nil and c.last[o] ~= nil and not tl.gone then
            tl.gone = rel
            tl.line.s = textLineStr(tl)
            S.dirty = true
        end
    end
    c.last = snap
end

-- ================= PROXIMITY PROMPT =================
S.conns[#S.conns + 1] = PPS.PromptTriggered:Connect(function(prompt, plr)
    if not (S.on and S.alive) or plr ~= LP then return end
    local label = "PROMPT: " .. short(prompt.Parent or prompt) .. ' ("' .. prompt.ActionText .. '" / "' .. prompt.ObjectText .. '")'
    startEntry(prompt, label, nil)
end)

S.conns[#S.conns + 1] = UIS.InputBegan:Connect(function(input) pcall(onInput, input) end)

-- ================= INTERFACE =================
local RED, DARK, BLACK, GREY = Color3.fromRGB(200, 20, 45), Color3.fromRGB(30, 27, 27), Color3.fromRGB(12, 12, 12), Color3.fromRGB(150, 150, 150)
local GREEN = Color3.fromRGB(40, 190, 70)

ui = Instance.new("ScreenGui")
ui.Name = "NexusScanner"
ui.ResetOnSpawn = false
ui.DisplayOrder = 1000
ui.Parent = parentGui

local win = Instance.new("Frame", ui)
win.Size = UDim2.fromOffset(340, 400)
win.Position = UDim2.new(1, -350, 0, 60)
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
    scale.Scale = math.clamp(math.min((vp.Y - 24) / 400, (vp.X - 24) / 340), 0.5, 1)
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
title.Text = "Nexus Scanner v1.0"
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

local function mkBtn(text, x, y, w)
    local b = Instance.new("TextButton", body)
    b.Size = UDim2.new(w, -8, 0, 30)
    b.Position = UDim2.new(x, 8, 0, y)
    b.BackgroundColor3 = RED
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.AutoButtonColor = true
    b.BorderSizePixel = 0
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    return b
end

local btnScan = mkBtn("SCANNER: OFF", 0, 8, 1)
btnScan.Size = UDim2.new(1, -16, 0, 30)
local btnCopy = mkBtn("COPIAR LOG", 0, 44, 0.5)
local btnClear = mkBtn("LIMPAR", 0.5, 44, 0.5)
btnClear.Size = UDim2.new(0.5, -16, 0, 30)
btnClear.Position = UDim2.new(0.5, 8, 0, 44)
local btnSave = mkBtn("SALVAR CODIGO (decompile)", 0, 80, 1)
btnSave.Size = UDim2.new(1, -16, 0, 30)

local sf = Instance.new("ScrollingFrame", body)
sf.Size = UDim2.new(1, -16, 1, -124)
sf.Position = UDim2.new(0, 8, 0, 116)
sf.BackgroundColor3 = Color3.fromRGB(20, 18, 18)
sf.BorderSizePixel = 0
sf.ScrollBarThickness = 5
sf.CanvasSize = UDim2.new()
sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
sf.ScrollingDirection = Enum.ScrollingDirection.Y
Instance.new("UICorner", sf).CornerRadius = UDim.new(0, 7)

local logLbl = Instance.new("TextLabel", sf)
logLbl.Size = UDim2.new(1, -8, 0, 0)
logLbl.AutomaticSize = Enum.AutomaticSize.Y
logLbl.Position = UDim2.new(0, 4, 0, 2)
logLbl.BackgroundTransparency = 1
logLbl.TextColor3 = Color3.fromRGB(225, 225, 225)
logLbl.Font = Enum.Font.Code
logLbl.TextSize = 11
logLbl.TextWrapped = true
logLbl.TextXAlignment = Enum.TextXAlignment.Left
logLbl.TextYAlignment = Enum.TextYAlignment.Top
logLbl.RichText = false
logLbl.Text = ""

local function notify(msg)
    addLine("[" .. stamp() .. "] " .. msg)
end

local function render()
    S.dirty = false
    local nearBottom = (sf.AbsoluteCanvasSize.Y - sf.CanvasPosition.Y - sf.AbsoluteWindowSize.Y) < 40
    local parts, total = {}, 0
    for i = #S.lines, 1, -1 do
        local s = S.lines[i].s
        total = total + #s + 1
        if total > 14000 then break end
        parts[#parts + 1] = s
    end
    local rev = {}
    for i = #parts, 1, -1 do rev[#rev + 1] = parts[i] end
    logLbl.Text = table.concat(rev, "\n")
    if nearBottom then
        task.defer(function()
            sf.CanvasPosition = Vector2.new(0, math.max(0, sf.AbsoluteCanvasSize.Y))
        end)
    end
end

-- botões
btnScan.MouseButton1Click:Connect(function()
    S.on = not S.on
    btnScan.Text = S.on and "SCANNER: ON" or "SCANNER: OFF"
    btnScan.BackgroundColor3 = S.on and GREEN or RED
    if S.on then
        installHook()
        hookAllRemotes()
        notify("Scanner LIGADO. Clique no botao do jogo (varias vezes se quiser ver o erro).")
    else
        notify("Scanner desligado.")
    end
end)

btnClear.MouseButton1Click:Connect(function()
    S.lines = {}
    S.cur = nil
    S.dirty = true
end)

btnCopy.MouseButton1Click:Connect(function()
    local text = fullText()
    if setclipboard then
        pcall(setclipboard, text)
        notify("Log copiado para a area de transferencia.")
    elseif writefile then
        pcall(function()
            if makefolder then pcall(makefolder, "NexusScanner") end
            writefile("NexusScanner/log.txt", text)
        end)
        notify("Sem setclipboard: log salvo em NexusScanner/log.txt (pasta workspace do executor).")
    else
        notify("O executor nao tem setclipboard nem writefile.")
    end
end)

btnSave.MouseButton1Click:Connect(function()
    if not (decompile and writefile) then
        notify("Seu executor nao tem decompile/writefile.")
        return
    end
    if #S.scriptList == 0 then
        notify("Nenhum script achado ainda. Ligue o scanner e clique em um botao do jogo antes.")
        return
    end
    task.spawn(function()
        pcall(function() if makefolder then makefolder("NexusScanner") end end)
        for i, scr in ipairs(S.scriptList) do
            if not S.alive then return end
            local ok, src = pcall(decompile, scr)
            if ok and type(src) == "string" and #src > 0 then
                local name = ("NexusScanner/%d_%s.lua"):format(i, (scr.Name:gsub("[^%w_%-]", "_")))
                local w = pcall(writefile, name, "-- " .. short(scr) .. "\n" .. src)
                notify(w and ("Codigo salvo: " .. name) or ("Falha ao gravar " .. name))
            else
                notify("Nao consegui decompilar " .. short(scr))
            end
            task.wait(0.1)
        end
    end)
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    win.Size = minimized and UDim2.fromOffset(340, 36) or UDim2.fromOffset(340, 400)
end)

-- arrastar pela barra de cima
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
    S.conns = {}
    if ui then ui:Destroy() end
    if getgenv then getgenv().NexusScannerStop = nil end
end
closeBtn.MouseButton1Click:Connect(stop)
if getgenv then getgenv().NexusScannerStop = stop end

-- ================= LOOP =================
task.spawn(function()
    while S.alive do
        task.wait(0.2)
        if S.on then
            pcall(flushBuffer)
            local c = S.cur
            local now = os.clock()
            if c and now <= c.endAt + 0.25 then pcall(diffTexts, c, now) end
        end
        if S.dirty then pcall(render) end
    end
end)

-- ================= MENSAGEM INICIAL =================
local function yn(v) return v and "sim" or "NAO" end
addLine("Nexus Scanner v1.0 pronto.")
addLine("Executor: hookmetamethod=" .. yn(hookmetamethod) .. " getconnections=" .. yn(getconnections)
    .. " decompile=" .. yn(decompile) .. " setclipboard=" .. yn(setclipboard))
addLine("Sem hookmetamethod nao aparecem os REMOTES enviados; sem getconnections nao aparece o CODIGO do clique.")
addLine("1) Ligue o SCANNER  2) Clique no botao do jogo (repita ate o erro aparecer)  3) Leia aqui / COPIAR LOG.")
addLine("")
S.dirty = true
print(">>> Nexus Scanner v1.0 Loaded!")
