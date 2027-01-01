--[[
╔══════════════════════════════════════════════════════════════╗
║ Lala666 • Steal a Brainrot (Delta Executor) ║
╚══════════════════════════════════════════════════════════════╝
]]
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RS = game:GetService("RunService")
local LP = Players.LocalPlayer
local cam = workspace.CurrentCamera

--═══════════ Lala666 doodle core (white + pastel rainbow) ═══════════
local FONT, INK = Enum.Font.FredokaOne, Color3.fromRGB(58, 52, 74)
local SOFT, OFF, PINK = Color3.fromRGB(244, 240, 251), Color3.fromRGB(226, 224, 238), Color3.fromRGB(255, 214, 226)
local function mk(c, p, par) local i = Instance.new(c) for k, v in pairs(p or {}) do i[k] = v end if par then i.Parent = par end return i end
local function round(p, r) return mk("UICorner", {CornerRadius = UDim.new(0, r or 12)}, p) end
local function outline(p, c, t) return mk("UIStroke", {Color = c or INK, Thickness = t or 2}, p) end
local function rainbow(p)
local g = mk("UIGradient", {}, p)
g.Color = ColorSequence.new{
ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 120)),
ColorSequenceKeypoint.new(0.18, Color3.fromRGB(255, 180, 90)),
ColorSequenceKeypoint.new(0.36, Color3.fromRGB(255, 235, 120)),
ColorSequenceKeypoint.new(0.54, Color3.fromRGB(130, 220, 150)),
ColorSequenceKeypoint.new(0.72, Color3.fromRGB(110, 195, 240)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(175, 145, 240))}
return g
end
local function drag(g)
local on, sp, p0
g.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
on, sp, p0 = true, i.Position, g.Position
i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then on = false end end)
end
end)
g.InputChanged:Connect(function(i)
if on and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - sp
g.Position = UDim2.new(p0.X.Scale, p0.X.Offset + d.X, p0.Y.Scale, p0.Y.Offset + d.Y)
end
end)
end

local function buildUI(subtitle, tabs)
local ui = {floats = {}, tabs = {}}
local gui = mk("ScreenGui", {Name = "Lala666", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 9999})
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
if not pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end) then
gui.Parent = LP:WaitForChild("PlayerGui")
end
ui.gui, ui.mk = gui, mk

local panel = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 336, 0, 404), BackgroundTransparency = 1}, gui)
ui.panel = panel
local card = mk("Frame", {Size = UDim2.new(1, -10, 1, -10), Position = UDim2.new(0, 5, 0, 7), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, panel)
round(card, 22); rainbow(outline(card, INK, 3))

local head = mk("Frame", {Size = UDim2.new(1, 0, 0, 64), BackgroundTransparency = 1, Active = true}, card)
drag(head)
mk("TextLabel", {Size = UDim2.new(1, -90, 0, 34), Position = UDim2.new(0, 16, 0, 8), BackgroundTransparency = 1, Font = FONT, TextSize = 26, TextColor3 = INK, Text = "Lala666", TextXAlignment = Enum.TextXAlignment.Left}, head)
mk("TextLabel", {Size = UDim2.new(1, -90, 0, 16), Position = UDim2.new(0, 17, 0, 41), BackgroundTransparency = 1, Font = FONT, TextSize = 12, TextColor3 = Color3.fromRGB(160, 150, 180), Text = subtitle, TextXAlignment = Enum.TextXAlignment.Left}, head)
local arc = mk("Frame", {Size = UDim2.new(0, 44, 0, 13), Position = UDim2.new(1, -58, 0, 27), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, head)
round(arc, 7); rainbow(arc)
local cloud = mk("Frame", {Size = UDim2.new(0, 44, 0, 20), Position = UDim2.new(1, -116, 0, 8), BackgroundTransparency = 1}, head)
for _, c in ipairs({{0, 5, 15}, {9, 0, 21}, {24, 4, 17}}) do
local f = mk("Frame", {Size = UDim2.new(0, c[3], 0, c[3]), Position = UDim2.new(0, c[1], 0, c[2]), BackgroundColor3 = Color3.fromRGB(166, 228, 238), BorderSizePixel = 0}, cloud)
round(f, c[3]); outline(f, Color3.fromRGB(120, 196, 210), 2)
end
local close = mk("TextButton", {Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(1, -38, 0, 10), BackgroundColor3 = SOFT, Font = FONT, TextSize = 22, TextColor3 = INK, Text = "–", AutoButtonColor = false}, head)
round(close, 15); outline(close, INK, 2)

local tabbar = mk("Frame", {Size = UDim2.new(1, -24, 0, 28), Position = UDim2.new(0, 12, 0, 76), BackgroundTransparency = 1}, card)
mk("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, tabbar)
local content = mk("ScrollingFrame", {Size = UDim2.new(1, -24, 1, -136), Position = UDim2.new(0, 12, 0, 110), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = Color3.fromRGB(255, 150, 170), CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y}, card)
local pages, pbtns = {}, {}
for i, name in ipairs(tabs) do
local tb = mk("TextButton", {Size = UDim2.new(0, 56, 0, 26), BackgroundColor3 = SOFT, Font = FONT, TextSize = 14, TextColor3 = INK, Text = name, AutoButtonColor = false, LayoutOrder = i}, tabbar)
round(tb, 13); outline(tb, INK, 2)
local page = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Visible = i == 1}, content)
mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, page)
pages[i], pbtns[i] = page, tb; ui.tabs[name] = page
tb.MouseButton1Click:Connect(function()
for j, pg in ipairs(pages) do pg.Visible = j == i end
for j, b in ipairs(pbtns) do b.BackgroundColor3 = (j == i) and PINK or SOFT end
end)
end

local function ord(p) local n = (p:GetAttribute("ord") or 0) + 1; p:SetAttribute("ord", n); return n end

function ui.toggle(parent, label, def, cb)
local row = mk("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = ord(parent)}, parent)
mk("TextLabel", {Size = UDim2.new(1, -70, 1, 0), BackgroundTransparency = 1, Font = FONT, TextSize = 16, TextColor3 = INK, Text = label, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, row)
local sw = mk("TextButton", {Size = UDim2.new(0, 54, 0, 28), Position = UDim2.new(1, -54, 0.5, -14), BackgroundColor3 = OFF, Text = "", AutoButtonColor = false}, row)
round(sw, 14); outline(sw, INK, 2)
local knob = mk("Frame", {Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(0, 4, 0.5, -10), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, sw)
round(knob, 10); outline(knob, INK, 2)
local st = def and true or false
local h = {}
local function paint()
TS:Create(knob, TweenInfo.new(0.15), {Position = st and UDim2.new(1, -24, 0.5, -10) or UDim2.new(0, 4, 0.5, -10)}):Play()
TS:Create(sw, TweenInfo.new(0.15), {BackgroundColor3 = st and PINK or OFF}):Play()
knob.BackgroundColor3 = st and Color3.fromRGB(255, 130, 160) or Color3.new(1, 1, 1)
end
paint()
function h.set(v) st = v and true or false; paint() end
function h.get() return st end
sw.MouseButton1Click:Connect(function() st = not st; paint(); cb(st) end)
return h
end

function ui.slider(parent, label, def, cb)
local box = mk("Frame", {Size = UDim2.new(1, 0, 0, 54), BackgroundTransparency = 1, LayoutOrder = ord(parent)}, parent)
mk("TextLabel", {Size = UDim2.new(1, -70, 0, 22), BackgroundTransparency = 1, Font = FONT, TextSize = 15, TextColor3 = INK, Text = label, TextXAlignment = Enum.TextXAlignment.Left}, box)
local val = mk("TextLabel", {Size = UDim2.new(0, 60, 0, 22), Position = UDim2.new(1, -60, 0, 0), BackgroundTransparency = 1, Font = FONT, TextSize = 15, TextColor3 = Color3.fromRGB(240, 110, 140), Text = "", TextXAlignment = Enum.TextXAlignment.Right}, box)
local track = mk("Frame", {Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 30), BackgroundColor3 = SOFT, Active = true}, box)
round(track, 8); outline(track, INK, 2)
local fill = mk("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, track)
round(fill, 8); rainbow(fill)
local v = math.clamp(def or 50, 1, 100)
local function set(n)
v = math.clamp(math.round(n), 1, 100)
fill.Size = UDim2.new(v / 100, 0, 1, 0)
val.Text = v .. "%"
cb(v)
end
local held = false
local function from(x) set((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1) * 100) end
track.InputBegan:Connect(function(ip)
if ip.UserInputType == Enum.UserInputType.MouseButton1 or ip.UserInputType == Enum.UserInputType.Touch then held = true; from(ip.Position.X) end
end)
UIS.InputChanged:Connect(function(m)
if held and (m.UserInputType == Enum.UserInputType.MouseMovement or m.UserInputType == Enum.UserInputType.Touch) then from(m.Position.X) end
end)
UIS.InputEnded:Connect(function(m)
if m.UserInputType == Enum.UserInputType.MouseButton1 or m.UserInputType == Enum.UserInputType.Touch then held = false end
end)
set(v)
return {set = set, get = function() return v end}
end

function ui.button(parent, label, cb)
local b = mk("TextButton", {Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = Color3.fromRGB(255, 247, 250), Font = FONT, TextSize = 15, TextColor3 = INK, Text = label, AutoButtonColor = false, LayoutOrder = ord(parent)}, parent)
round(b, 12); rainbow(outline(b, INK, 2))
b.MouseButton1Click:Connect(function() pcall(cb) end)
return b
end

function ui.float(text, cb)
local b = mk("TextButton", {Size = UDim2.new(0, 0, 0, 36), Position = UDim2.new(0, 12, 0, 130 + #ui.floats * 46), BackgroundColor3 = Color3.new(1, 1, 1), Font = FONT, TextSize = 15, TextColor3 = INK, Text = text, AutoButtonColor = false, Visible = false, AutomaticSize = Enum.AutomaticSize.X, ZIndex = 60}, gui)
round(b, 18); rainbow(outline(b, INK, 2))
mk("UIPadding", {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}, b)
drag(b)
b:SetAttribute("active", false)
b.MouseButton1Click:Connect(function() pcall(cb) end)
ui.floats[#ui.floats + 1] = b
return b
end
function ui.sync()
for _, b in ipairs(ui.floats) do b.Visible = (not panel.Visible) and b:GetAttribute("active") == true end
end
function ui.setActive(b, on) if b then b:SetAttribute("active", on and true or false); ui.sync() end end

local bubble = mk("TextButton", {Size = UDim2.new(0, 92, 0, 34), Position = UDim2.new(0, 12, 0, 12), BackgroundColor3 = Color3.new(1, 1, 1), Font = FONT, TextSize = 15, TextColor3 = INK, Text = "Lala666", AutoButtonColor = false, Visible = false, ZIndex = 60}, gui)
round(bubble, 17); rainbow(outline(bubble, INK, 2)); drag(bubble)
local function show(v) panel.Visible = v; bubble.Visible = not v; ui.sync() end
close.MouseButton1Click:Connect(function() show(false) end)
bubble.MouseButton1Click:Connect(function() show(true) end)
UIS.InputBegan:Connect(function(i, gp) if not gp and i.KeyCode == Enum.KeyCode.RightControl then show(not panel.Visible) end end)
ui.show = show
return ui
end
--═══════════════════════════ UI ready ═══════════════════════════════

local ui = buildUI("steal a brainrot", {"Main"})
local state = {speed = 40}
local function char() return LP.Character end
local function hum() local c = char() return c and c:FindFirstChildOfClass("Humanoid") end
local function root() local c = char() return c and c:FindFirstChild("HumanoidRootPart") end

-- SPEED (1–100 %)
-- INVISIBILITY (local)
local invis = {on = false}
local function applyInvis()
local c = char() if not c then return end
for _, p in ipairs(c:GetDescendants()) do
if p:IsA("BasePart") or p:IsA("Decal") or p:IsA("Texture") then
pcall(function() p.LocalTransparencyModifier = invis.on and 1 or 0 end)
end
end
end

-- NOCLIP (walk through base walls, steal the brainrot, walk back out)
local noclip = {on = false, saved = {}}
local function applyNoclip(force)
local c = char() if not c then return end
for _, p in ipairs(c:GetDescendants()) do
if p:IsA("BasePart") then
if noclip.on then
if noclip.saved[p] == nil then noclip.saved[p] = p.CanCollide end
p.CanCollide = false
elseif force and noclip.saved[p] ~= nil then
p.CanCollide = noclip.saved[p]; noclip.saved[p] = nil
end
end
end
end
local function setNoclip(on)
noclip.on = on
applyNoclip(true)
if not on then table.clear(noclip.saved) end
end

task.spawn(function()
while true do
task.wait(0.2)
local h = hum()
if h then h.WalkSpeed = 16 + (state.speed / 100) * 120 end
if invis.on then applyInvis() end
if noclip.on then applyNoclip(false) end
end
end)

-- INFINITE JUMP (+ floating on/off button)
local infJump = false
RS.Heartbeat:Connect(function()
if not infJump then return end
local h = hum()
if h and h:GetState() == Enum.HumanoidStateType.Freefall then h:ChangeState(Enum.HumanoidStateType.Jumping) end
end)
local infT, infBtn
local function setInfJump(on)
infJump = on
if infT then infT.set(on) end
if infBtn then infBtn.Text = "Inf Jump: " .. (on and "ON" or "OFF") end
ui.setActive(infBtn, on)
end

-- BASE FINDER / AUTO TELEPORT HOME
local STD = {Head = 1, Torso = 1, HumanoidRootPart = 1, ["Left Arm"] = 1, ["Right Arm"] = 1, ["Left Leg"] = 1, ["Right Leg"] = 1, Handle = 1, UpperTorso = 1, LowerTorso = 1, LeftUpperArm = 1, LeftLowerArm = 1, LeftHand = 1, RightUpperArm = 1, RightLowerArm = 1, RightHand = 1, LeftUpperLeg = 1, LeftLowerLeg = 1, LeftFoot = 1, RightUpperLeg = 1, RightLowerLeg = 1, RightFoot = 1}
local savedBase = nil
local function carrying()
local c = char() if not c then return false end
for _, k in ipairs({"Carrying", "Brainrot", "Holding"}) do
local v = LP:GetAttribute(k)
if v ~= nil and v ~= false and v ~= 0 and v ~= "" then return true end
local cv = c:GetAttribute(k)
if cv ~= nil and cv ~= false and cv ~= 0 and cv ~= "" then return true end
end
for _, d in ipairs(c:GetChildren()) do
if d:IsA("Model") and d:FindFirstChildWhichIsA("BasePart") then return true end
end
for _, d in ipairs(c:GetDescendants()) do
if d:IsA("BasePart") and not STD[d.Name] then
local p = d.Parent
if not (p and p:IsA("Accessory")) then return true end
end
if d:IsA("BillboardGui") and tostring(d.Name):lower():find("brainrot") then return true end
end
return false
end
local function findMyBase()
if savedBase then return savedBase end
local name = LP.Name
local keys = {"Owner", "owner", "Player", "UserId", "OwnerId"}
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("Model") or d:IsA("BasePart") then
for _, k in ipairs(keys) do
local a = d:GetAttribute(k)
if a == LP.UserId or a == name then
return d:IsA("BasePart") and d.Position or d:GetPivot().Position
end
end
end
end
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("TextLabel") and d.Text and d.Text ~= "" and string.find(string.lower(d.Text), string.lower(name), 1, true) then
local m = d:FindAncestorOfClass("Model") or d:FindFirstAncestorOfClass("Model")
if m then return m:GetPivot().Position end
end
end
return nil
end
local autoBase = false
local autoT, autoBtn
local function setAutoBase(on)
autoBase = on
if autoT then autoT.set(on) end
if autoBtn then autoBtn.Text = "Auto Base: " .. (on and "ON" or "OFF") end
ui.setActive(autoBtn, on)
end
task.spawn(function()
while true do
task.wait(0.4)
if autoBase then
local pos, r = findMyBase(), root()
if pos and r and carrying() then
if (r.Position - pos).Magnitude > 8 then r.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0)) end
end
end
end
end)
LP.CharacterAdded:Connect(function()
task.wait(0.4)
if invis.on then applyInvis() end
if noclip.on then applyNoclip(true) end
end)

--═══════════════════════════ UI ═══════════════════════════
local main = ui.tabs["Main"]
ui.slider(main, "Speed", 40, function(v) state.speed = v end)
ui.toggle(main, "Invisible", false, function(on) invis.on = on; applyInvis() end)
ui.toggle(main, "Noclip (walk through bases)", false, function(on) setNoclip(on) end)
infT = ui.toggle(main, "Infinite Jump", false, function(on) setInfJump(on) end)
autoT = ui.toggle(main, "Auto Teleport Home (when carrying)", false, function(on) setAutoBase(on) end)
ui.button(main, "Teleport → My Base", function()
local pos, r = findMyBase(), root()
if pos and r then r.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0)) end
end)
ui.button(main, "Save My Base Here", function()
local r = root()
if r then savedBase = r.Position end
end)

infBtn = ui.float("Inf Jump: OFF", function() setInfJump(not infJump) end)
autoBtn = ui.float("Auto Base: OFF", function() setAutoBase(not autoBase) end)
