--[[
╔══════════════════════════════════════════════════════════════╗
║ Lala666 • MM2 + Knife vs Gun (Delta Executor) ║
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

function ui.textbox(parent, placeholder, cb)
local row = mk("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = ord(parent)}, parent)
local box = mk("TextBox", {Size = UDim2.new(1, -62, 1, 0), BackgroundColor3 = Color3.fromRGB(250, 248, 254), Font = FONT, TextSize = 14, TextColor3 = INK, PlaceholderText = placeholder, PlaceholderColor3 = Color3.fromRGB(160, 152, 180), Text = "", ClearTextOnFocus = false}, row)
round(box, 10); outline(box, INK, 2)
local go = mk("TextButton", {Size = UDim2.new(0, 56, 1, 0), Position = UDim2.new(1, -56, 0, 0), BackgroundColor3 = PINK, Font = FONT, TextSize = 14, TextColor3 = INK, Text = "Set", AutoButtonColor = false}, row)
round(go, 10); outline(go, INK, 2)
go.MouseButton1Click:Connect(function() pcall(cb, box.Text) end)
return box
end

-- draggable floating buttons (show when panel is closed & toggle is active)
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
function ui.isOpen() return panel.Visible end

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

local ui = buildUI("mm2 • knife vs gun", {"Move", "Fight", "Look", "Sky", "Scan"})
local state = {speed = 40, aura = 50, crossId = ""}
local function char() return LP.Character end
local function hum() local c = char() return c and c:FindFirstChildOfClass("Humanoid") end
local function root() local c = char() return c and c:FindFirstChild("HumanoidRootPart") end
local function tp(pos) local r = root() if r and pos then r.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0)) end end
local flyT, noclipT

-- FLY
local fly = {on = false, bv = nil, bg = nil, btn = nil}
local function stopFly()
fly.on = false
if fly.bv then fly.bv:Destroy() fly.bv = nil end
if fly.bg then fly.bg:Destroy() fly.bg = nil end
local h = hum() if h then h.PlatformStand = false end
if flyT then flyT.set(false) end
ui.setActive(fly.btn, false)
end
local function startFly()
local r, h = root(), hum()
if not (r and h) then return end
fly.on = true; h.PlatformStand = true
fly.bv = mk("BodyVelocity", {MaxForce = Vector3.new(1e5, 1e5, 1e5), P = 1e4, Parent = r})
fly.bg = mk("BodyGyro", {MaxTorque = Vector3.new(1e5, 1e5, 1e5), P = 1e4, Parent = r})
if flyT then flyT.set(true) end
ui.setActive(fly.btn, true)
end
RS.RenderStepped:Connect(function()
if not fly.on or not fly.bv or not fly.bg then return end
local r = root() if not r then return end
if fly.bv.Parent ~= r then fly.bv.Parent = r end
if fly.bg.Parent ~= r then fly.bg.Parent = r end
local d = Vector3.zero
if UIS:IsKeyDown(Enum.KeyCode.W) then d += cam.CFrame.LookVector end
if UIS:IsKeyDown(Enum.KeyCode.S) then d -= cam.CFrame.LookVector end
if UIS:IsKeyDown(Enum.KeyCode.D) then d += cam.CFrame.RightVector end
if UIS:IsKeyDown(Enum.KeyCode.A) then d -= cam.CFrame.RightVector end
if UIS:IsKeyDown(Enum.KeyCode.Space) then d += Vector3.new(0, 1, 0) end
if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then d -= Vector3.new(0, 1, 0) end
if d.Magnitude > 0 then d = d.Unit end
fly.bv.Velocity = d * (16 + state.speed / 100 * 120)
fly.bg.CFrame = CFrame.lookAt(r.Position, r.Position + cam.CFrame.LookVector)
end)

-- NOCLIP / RECLIP
local noclip = {on = false, saved = {}, btn = nil}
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
if noclipT then noclipT.set(on) end
ui.setActive(noclip.btn, on)
end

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

-- INFINITE JUMP
local infJump = false
RS.Heartbeat:Connect(function()
if not infJump then return end
local h = hum()
if h and h:GetState() == Enum.HumanoidStateType.Freefall then h:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

-- SPEED / INVIS / NOCLIP persistence
task.spawn(function()
while true do
task.wait(0.2)
local h = hum()
if h and not fly.on then h.WalkSpeed = 16 + (state.speed / 100) * 120 end
if invis.on then applyInvis() end
if noclip.on then applyNoclip(false) end
end
end)
LP.CharacterAdded:Connect(function()
task.wait(0.4)
if invis.on then applyInvis() end
if fly.on then startFly() end
end)

-- SILENT AIM
local aim = {on = false}
local function aimPart()
local best, bd = nil, math.huge
local vp = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
for _, p in ipairs(Players:GetPlayers()) do
if p ~= LP and p.Character then
local h = p.Character:FindFirstChildOfClass("Humanoid")
local hrp = p.Character:FindFirstChild("HumanoidRootPart")
if h and hrp and h.Health > 0 then
local part = p.Character:FindFirstChild("Head") or hrp
local sp, vis = cam:WorldToViewportPoint(part.Position)
if vis then
local dist = (Vector2.new(sp.X, sp.Y) - vp).Magnitude
if dist < bd and dist < cam.ViewportSize.Y * 0.6 then bd, best = dist, part end
end
end
end
end
return best
end
local mouse = LP:GetMouse()
pcall(function()
local oldIndex = hookmetamethod(game, "__index", function(self, k)
if aim.on and self == mouse and (k == "Hit" or k == "Target") then
local tp2 = aimPart()
if tp2 then
if k == "Hit" then return CFrame.lookAt(cam.CFrame.Position, tp2.Position) end
return tp2
end
end
return oldIndex(self, k)
end)
end)
pcall(function()
local oldNC
oldNC = hookmetamethod(game, "__namecall", function(self, ...)
if aim.on then
local tp2 = aimPart()
if tp2 then
local a, changed = {...}, false
for i = 1, select("#", ...) do
local v = a[i]
if typeof(v) == "CFrame" then a[i] = CFrame.lookAt(v.Position, tp2.Position); changed = true
elseif typeof(v) == "Ray" then a[i] = Ray.new(v.Origin, (tp2.Position - v.Origin).Unit * 500); changed = true end
end
if changed then return oldNC(self, table.unpack(a, 1, select("#", ...))) end
end
end
return oldNC(self, ...)
end)
end)

-- SHOOT / KILL AURA
local function fireTool(targetPart)
local c = char() if not c then return end
local tool = c:FindFirstChildOfClass("Tool")
if tool then pcall(function() tool:Activate() end) end
for _, d in ipairs(c:GetDescendants()) do
if d:IsA("RemoteEvent") then
local n = d.Name:lower()
pcall(function()
if n:find("shoot") or n:find("gun") or n:find("fire") then
d:FireServer("Shoot", targetPart or "Shoot")
elseif n == "knife" or n:find("stab") or n:find("swing") or n:find("hit") then
if targetPart then d:FireServer(targetPart) else d:FireServer() end
end
end)
end
end
end
local autoClick, auraOn = false, false
task.spawn(function()
while true do
task.wait(0.12)
if autoClick then local t = aimPart() if t then fireTool(t) end end
if auraOn then
local r = root()
if r then
local radius = 6 + (state.aura / 100) * 44
for _, p in ipairs(Players:GetPlayers()) do
if p ~= LP and p.Character then
local h = p.Character:FindFirstChildOfClass("Humanoid")
local hrp = p.Character:FindFirstChild("HumanoidRootPart")
if h and hrp and h.Health > 0 and (hrp.Position - r.Position).Magnitude <= radius then fireTool(hrp) end
end
end
end
end
end
end)

-- ESP (red murderer / blue sheriff / green innocent / yellow hero)
local espOn = false
local ROLE = {Murderer = Color3.fromRGB(255, 70, 70), Sheriff = Color3.fromRGB(70, 145, 255), Innocent = Color3.fromRGB(80, 215, 120), Hero = Color3.fromRGB(255, 220, 70)}
local espObj = {}
local function roleOf(p)
local c = p.Character
if c then
for _, d in ipairs(c:GetDescendants()) do
local n = d.Name:lower()
if n == "knife" or n:find("knife") then return "Murderer" end
if n == "gun" or n:find("pistol") or n:find("revolver") or n:find("sheriff") then return "Sheriff" end
end
local attr = tostring(c:GetAttribute("Role") or c:GetAttribute("MM2Role") or "")
for k in pairs(ROLE) do if attr:lower():find(k:lower()) then return k end end
end
local t = tostring(p.Team and p.Team.Name or "")
local a2 = tostring(p:GetAttribute("Role") or "")
for _, s in ipairs({t, a2}) do
local l = s:lower()
if l:find("murder") then return "Murderer" end
if l:find("sheriff") then return "Sheriff" end
if l:find("hero") then return "Hero" end
if l:find("innocent") then return "Innocent" end
end
return "Innocent"
end
local function clearESP()
for p, o in pairs(espObj) do
for _, i in ipairs(o) do i:Destroy() end
espObj[p] = nil
end
end
local function buildESP(p)
local c = p.Character
local hrp = c and c:FindFirstChild("HumanoidRootPart")
if not hrp then return end
local hl = mk("Highlight", {Adornee = c, FillTransparency = 0.75, OutlineSize = 2, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, Parent = c})
local bg = mk("BillboardGui", {Adornee = hrp, Size = UDim2.new(0, 150, 0, 40), StudsOffset = Vector3.new(0, 3.2, 0), AlwaysOnTop = true, Parent = c})
mk("TextLabel", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Font = FONT, TextSize = 14, TextStrokeTransparency = 0, TextStrokeColor3 = Color3.new(0, 0, 0), Parent = bg})
espObj[p] = {hl, bg}
end
local function refreshESP()
for _, p in ipairs(Players:GetPlayers()) do
if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
local o = espObj[p]
if not o or o[1].Parent ~= p.Character then
if o then for _, i in ipairs(o) do i:Destroy() end end
buildESP(p); o = espObj[p]
end
if o then
local rn = roleOf(p); local col = ROLE[rn]
o[1].OutlineColor, o[1].FillColor = col, col
local lbl = o[2]:FindFirstChildOfClass("TextLabel")
if lbl then lbl.Text = p.Name .. "\n" .. rn; lbl.TextColor3 = col end
end
elseif espObj[p] then
for _, i in ipairs(espObj[p]) do i:Destroy() end
espObj[p] = nil
end
end
end

-- AUTO PICK UP GUN
local autoPick = false
local PICKS = {"gun", "knife", "revolver", "pistol", "rifle", "sheriff"}
local function findPickup()
local r = root() if not r then return end
local best, bd = nil, 400
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("Tool") then
local n = d.Name:lower()
for _, k in ipairs(PICKS) do
if n:find(k) then
local h = d:FindFirstChild("Handle")
if h then
local dist = (h.Position - r.Position).Magnitude
if dist < bd then bd, best = dist, h end
end
break
end
end
end
end
return best
end
task.spawn(function()
while true do
task.wait(0.35)
if autoPick then
local h, r = findPickup(), root()
if h and r then r.CFrame = CFrame.new(h.Position + Vector3.new(0, 1, 0)) end
end
end
end)

-- FLING / ANTI FLING
local flingOn, antiFling = false, false
task.spawn(function()
while true do
task.wait(0.6)
if flingOn then
local r = root()
if r then
for _, p in ipairs(Players:GetPlayers()) do
if p ~= LP and p.Character then
local th = p.Character:FindFirstChild("HumanoidRootPart")
if th and (th.Position - r.Position).Magnitude < 30 then
r.CFrame = th.CFrame * CFrame.new(0, 2.4, 0)
local bav = mk("BodyAngularVelocity", {AngularVelocity = Vector3.new(9999, 9999, 9999), MaxTorque = Vector3.new(1e6, 1e6, 1e6), P = 1e5, Parent = r})
local bv = mk("BodyVelocity", {MaxForce = Vector3.new(1e6, 1e6, 1e6), Velocity = Vector3.new(0, 70, 0) - th.CFrame.LookVector * 60, P = 1e5, Parent = r})
task.delay(0.35, function() if bav then bav:Destroy() end if bv then bv:Destroy() end end)
break
end
end
end
end
end
end
end)
RS.Heartbeat:Connect(function()
if not antiFling then return end
local r = root() if not r then return end
for _, d in ipairs(r:GetChildren()) do
if d:IsA("BodyMover") and d ~= fly.bv then d:Destroy() end
end
r.AssemblyAngularVelocity = Vector3.zero
if r.AssemblyLinearVelocity.Magnitude > 400 then r.AssemblyLinearVelocity = r.AssemblyLinearVelocity.Unit * 400 end
end)

-- TELEPORTS
local function findPart(keys)
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("BasePart") then
local n = d.Name:lower()
for _, k in ipairs(keys) do if n:find(k, 1, true) then return d end end
end
end
end
local function tpLobby() local p = findPart({"lobbyspawn", "lobby"}) or workspace:FindFirstChildOfClass("SpawnLocation") if p then tp(p.Position) end end
local function tpMap() local p = findPart({"mapspawn", "arenaspawn", "roundspawn", "arena", "map"}) or workspace:FindFirstChildOfClass("SpawnLocation") if p then tp(p.Position) end end

-- CROSSHAIR
local crossOn = false
local crossImg = mk("ImageLabel", {Size = UDim2.new(0, 46, 0, 46), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 1, Visible = false, ZIndex = 80, Image = ""}, ui.gui)
local function setCross()
crossImg.Image = state.crossId
crossImg.Visible = crossOn and state.crossId ~= ""
end

-- BIGGER HITBOX
local hb = {on = false, pct = 50}
local hitSaved = {}
local function applyHitbox()
local pct = hb.on and hb.pct or 0
for _, p in ipairs(Players:GetPlayers()) do
if p ~= LP and p.Character then
for _, d in ipairs(p.Character:GetDescendants()) do
if d:IsA("BasePart") then
if pct <= 0 then
local o = hitSaved[d]
if o then d.Size = o; hitSaved[d] = nil end
else
if not hitSaved[d] then hitSaved[d] = d.Size end
d.Size = hitSaved[d] * (1 + (pct / 100) * 3)
end
end
end
end
end
end

-- SKY THEMES
local Lighting = game:GetService("Lighting")
local THEMES = {
{"Day", {tint = Color3.fromRGB(255,255,255), atmo = Color3.fromRGB(135,190,255), amb = Color3.fromRGB(145,175,215), clock = 14, dens = 0.25, sat = 0.20}},
{"Night", {tint = Color3.fromRGB(150,160,215), atmo = Color3.fromRGB(18,22,52), amb = Color3.fromRGB(45,50,90), clock = 0, dens = 0.45, sat = -0.10, sun = false, star = 3000}},
{"Pink", {tint = Color3.fromRGB(255,205,225), atmo = Color3.fromRGB(255,150,200), amb = Color3.fromRGB(235,175,205), clock = 15, dens = 0.35, sat = 0.25}},
{"Purple", {tint = Color3.fromRGB(215,195,255), atmo = Color3.fromRGB(150,90,225), amb = Color3.fromRGB(155,125,225), clock = 18, dens = 0.35, sat = 0.25}},
{"White", {tint = Color3.fromRGB(255,255,255), atmo = Color3.fromRGB(235,240,255), amb = Color3.fromRGB(205,210,225), clock = 12, dens = 0.60, sat = -0.30}},
{"Aurora", {tint = Color3.fromRGB(190,255,235), atmo = Color3.fromRGB(40,255,190), amb = Color3.fromRGB(95,205,195), clock = 21, dens = 0.40, sat = 0.50, sun = false, star = 2500, bloom = 0.9}},
{"Green", {tint = Color3.fromRGB(200,255,205), atmo = Color3.fromRGB(90,220,130), amb = Color3.fromRGB(145,225,165), clock = 13, dens = 0.35, sat = 0.20}},
{"Yellow", {tint = Color3.fromRGB(255,250,190), atmo = Color3.fromRGB(255,225,110), amb = Color3.fromRGB(240,225,160), clock = 13, dens = 0.30, sat = 0.20}},
{"Orange", {tint = Color3.fromRGB(255,215,170), atmo = Color3.fromRGB(255,150,70), amb = Color3.fromRGB(240,185,135), clock = 17.5, dens = 0.35, sat = 0.25}},
{"Brown", {tint = Color3.fromRGB(205,170,130), atmo = Color3.fromRGB(140,100,60), amb = Color3.fromRGB(155,125,95), clock = 16, dens = 0.50, sat = -0.20}},
}
local function applySky(name)
for _, t in ipairs(THEMES) do
if t[1] == name then
local d = t[2]
local cc = Lighting:FindFirstChild("LalaCC") or mk("ColorCorrectionEffect", {Name = "LalaCC"}, Lighting)
cc.TintColor, cc.Saturation, cc.Contrast, cc.Brightness = d.tint, d.sat or 0, 0.08, 0
local at = Lighting:FindFirstChild("LalaAtmo") or mk("Atmosphere", {Name = "LalaAtmo", Offset = 0.25, Decay = 0.3, Glare = 0.2, Haze = 2}, Lighting)
at.Color, at.Density = d.atmo, d.dens
local sky = Lighting:FindFirstChildOfClass("Sky") or mk("Sky", {}, Lighting)
sky.StarCount = d.star or 0
sky.CelestialBodiesShown = d.sun ~= false
Lighting.ClockTime = d.clock
Lighting.Ambient, Lighting.OutdoorAmbient = d.amb, d.amb
Lighting.FogColor, Lighting.FogEnd = d.atmo, 1e5
local bl = Lighting:FindFirstChild("LalaBloom") or mk("BloomEffect", {Name = "LalaBloom", Size = 24, Threshold = 1.1}, Lighting)
bl.Enabled = d.bloom ~= nil
bl.Intensity = d.bloom or 0.4
return
end
end
end

-- SCANNER (script-usage heuristics)
local function scan(p)
local f = {}
local c = p.Character
if not c then return f end
local h = c:FindFirstChildOfClass("Humanoid")
local hrp = c:FindFirstChild("HumanoidRootPart")
if h then
if h.WalkSpeed > 20 then f[#f + 1] = "speed " .. math.floor(h.WalkSpeed) end
if h.JumpPower > 60 then f[#f + 1] = "jump " .. math.floor(h.JumpPower) end
end
if hrp then
for _, d in ipairs(hrp:GetChildren()) do
if d:IsA("BodyMover") then f[#f + 1] = "mover:" .. d.ClassName end
end
if hrp.AssemblyLinearVelocity.Magnitude > 250 then f[#f + 1] = "boosted" end
if hrp.Position.Y > 80 then f[#f + 1] = "air" end
end
local ghost = 0
for _, d in ipairs(c:GetDescendants()) do
local n = d.Name:lower()
if d:IsA("BasePart") and (n == "hitbox" or n == "esp" or n == "aimbot") then f[#f + 1] = "part:" .. d.Name end
if d:IsA("BasePart") and d.Transparency >= 1 and d.Name ~= "HumanoidRootPart" then ghost += 1 end
end
if ghost >= 4 then f[#f + 1] = "ghost" end
if p ~= LP then
local pg = p:FindFirstChildOfClass("PlayerGui")
if pg then
for _, g in ipairs(pg:GetChildren()) do
local n = g.Name:lower()
if n:find("esp") or n:find("lala") or n:find("aimbot") or n:find("hub") or n:find("script") or n:find("cheat") then f[#f + 1] = "gui:" .. g.Name end
end
end
end
return f
end

-- small refresh loop
task.spawn(function()
while true do
task.wait(0.5)
if hb.on then applyHitbox() end
if espOn then refreshESP() end
end
end)

--═══════════════════════════ TABS ═══════════════════════════
-- MOVE
local move = ui.tabs["Move"]
ui.slider(move, "Speed", 40, function(v) state.speed = v end)
flyT = ui.toggle(move, "Fly", false, function(on) if on then startFly() else stopFly() end end)
noclipT = ui.toggle(move, "Noclip", false, function(on) setNoclip(on) end)
ui.toggle(move, "Infinite Jump", false, function(on) infJump = on end)
ui.toggle(move, "Invisible", false, function(on) invis.on = on; applyInvis() end)
ui.button(move, "Teleport → Lobby", tpLobby)
ui.button(move, "Teleport → Map (in round)", tpMap)

fly.btn = ui.float("STOP FLY", function() stopFly() end)
noclip.btn = ui.float("RECLIP", function() setNoclip(false) end)

-- FIGHT
local fight = ui.tabs["Fight"]
ui.toggle(fight, "Silent Aim", false, function(on) aim.on = on end)
ui.toggle(fight, "Auto Shoot", false, function(on) autoClick = on end)
ui.toggle(fight, "Kill Aura", false, function(on) auraOn = on end)
ui.slider(fight, "Kill Aura Range", 50, function(v) state.aura = v end)
ui.toggle(fight, "Bigger Hitbox", false, function(on) hb.on = on; applyHitbox() end)
ui.slider(fight, "Hitbox Size", 50, function(v) hb.pct = v; applyHitbox() end)
ui.toggle(fight, "Fling Players", false, function(on) flingOn = on end)
ui.toggle(fight, "Anti Fling", false, function(on) antiFling = on end)
ui.toggle(fight, "Auto Pick Up Gun", false, function(on) autoPick = on end)

-- LOOK
local look = ui.tabs["Look"]
ui.toggle(look, "Player ESP (role colours)", false, function(on) espOn = on; if not on then clearESP() else refreshESP() end end)
local crossT = ui.toggle(look, "Custom Crosshair", false, function(on) crossOn = on; setCross() end)
ui.textbox(look, "crosshair photo id…", function(txt)
local id = tostring(txt or ""):gsub("%s", "")
if id ~= "" then
if not id:lower():find("rbxassetid") then id = "rbxassetid://" .. id:gsub("%D", "") end
state.crossId = id
crossOn = true; crossT.set(true); setCross()
end
end)

-- SKY
local skyPage = ui.tabs["Sky"]
local grid = mk("Frame", {Size = UDim2.new(1, 0, 0, 150), BackgroundTransparency = 1, LayoutOrder = (skyPage:GetAttribute("ord") or 0) + 1}, skyPage)
skyPage:SetAttribute("ord", (skyPage:GetAttribute("ord") or 0) + 1)
mk("UIGridLayout", {CellSize = UDim2.new(0, 92, 0, 30), CellPadding = UDim2.new(0, 6, 0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, grid)
local skyBtns = {}
for i, t in ipairs(THEMES) do
local b = mk("TextButton", {Size = UDim2.new(0, 92, 0, 30), BackgroundColor3 = SOFT, Font = FONT, TextSize = 14, TextColor3 = INK, Text = t[1], AutoButtonColor = false, LayoutOrder = i}, grid)
round(b, 10); outline(b, INK, 2)
skyBtns[i] = b
b.MouseButton1Click:Connect(function()
applySky(t[1])
for j, sb in ipairs(skyBtns) do sb.BackgroundColor3 = (j == i) and PINK or SOFT end
end)
end
ui.button(skyPage, "Reset Sky", function()
for _, n in ipairs({"LalaCC", "LalaAtmo", "LalaBloom"}) do local o = Lighting:FindFirstChild(n) if o then o:Destroy() end end
local s = Lighting:FindFirstChildOfClass("Sky") if s then s:Destroy() end
for _, b in ipairs(skyBtns) do b.BackgroundColor3 = SOFT end
end)

-- SCAN
local scanPage = ui.tabs["Scan"]
local scanBox = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1}, scanPage)
mk("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, scanBox)
local rows = {}
task.spawn(function()
while true do
task.wait(1.2)
local list = {}
for _, p in ipairs(Players:GetPlayers()) do if p ~= LP then list[#list + 1] = {p, scan(p)} end end
table.sort(list, function(a, b) return #a[2] > #b[2] end)
for i, e in ipairs(list) do
local row = rows[i]
if not row then
row = mk("TextLabel", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Font = FONT, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left}, scanBox)
rows[i] = row
end
local f = e[2]
row.Text = (f[1] and "! " or "· ") .. e[1].Name .. (f[1] and (" – " .. table.concat(f, ", ")) or " – clean")
row.TextColor3 = f[1] and Color3.fromRGB(240, 120, 60) or Color3.fromRGB(120, 155, 125)
row.Visible = true
end
for i = #list + 1, #rows do rows[i].Visible = false end
end
end)
