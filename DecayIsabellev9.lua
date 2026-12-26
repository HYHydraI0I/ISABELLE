--[[
  ISABELLE x XENO - DECAY EDITION (V35 - MODE RADAR + CROSSHAIR + STANDARD UI)
  - 100Hz Relation Scanner | Friend/Neutral/Enemy System
  - First Person FOV Changer (nur First Person)
  - Visuals-Tab jetzt links/rechts sortiert
  - Key Gate: Discord + Website Buttons
  - 2D/3D Radar mit modus-abhaengigen Settings (2D: Dot Size | 3D: Player Size)
  - Radar: Object Load Range (Objekte laden/entladen) | Player Range | View Dist = Zoom
  - 3D Radar: Neon-Beacons + Ringe + Blick-Pfeile + Overlay-Marker (feste Groesse)
  - Glassy Watermark oben rechts (UNDETECTED Puls + FPS)
  - Crosshair: zentriertes "+" mit Spin + Spin-Speed + Size Slider
  - Standard-UI (altes Design) mit allen neuen Radar-/Crosshair-Features
  - FOV Fix (unabhängig von Aimbot)
  - Full Skeleton ESP (R15 bis Hände & Füße, 2.5px)
  - NEW: Self marker (green) + look vector arrows (self + enemies)
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local lp = Players.LocalPlayer
while not lp do task.wait(0.1) lp = Players.LocalPlayer end
local pg = lp:WaitForChild("PlayerGui", 20)
if not pg then return end

local allGuis = {}
for _, n in ipairs({"IsabelleGui","IsabelleKeyGui","IsabelleFlowers","IsabelleSkeleton","IsabelleFov","IsabelleOverlay","IsabelleRadar","IsabelleCrosshair","IsabelleWatermark"}) do
	local o = pg:FindFirstChild(n); if o then o:Destroy() end
end
local o = Workspace:FindFirstChild("IsabelleESP"); if o then o:Destroy() end
local wo = Workspace:FindFirstChild("IsabelleWorldESP"); if wo then wo:Destroy() end

-- ============================================================
-- KEY GATE
-- ============================================================
local unlocked = false
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "IsabelleKeyGui"; keyGui.ResetOnSpawn = false
keyGui.IgnoreGuiInset = true; keyGui.DisplayOrder = 2000; keyGui.Parent = pg
table.insert(allGuis, keyGui)

local kDim = Instance.new("Frame", keyGui)
kDim.Size = UDim2.new(1,0,1,0); kDim.BackgroundColor3 = Color3.new(0,0,0)
kDim.BackgroundTransparency = 0.4; kDim.BorderSizePixel = 0; kDim.Active = true

local kBox = Instance.new("Frame", kDim)
kBox.Size = UDim2.new(0,340,0,250); kBox.Position = UDim2.new(0.5,-170,0.5,-125)
kBox.BackgroundColor3 = Color3.fromRGB(16,16,22); kBox.BorderSizePixel = 0
Instance.new("UICorner", kBox).CornerRadius = UDim.new(0,10)
local kbs = Instance.new("UIStroke", kBox); kbs.Color = Color3.fromRGB(38,38,46); kbs.Thickness = 1

local kTitle = Instance.new("TextLabel", kBox)
kTitle.Size = UDim2.new(1,-20,0,24); kTitle.Position = UDim2.new(0,10,0,14)
kTitle.BackgroundTransparency = 1; kTitle.Text = "ISABELLE  ·  Key"
kTitle.Font = Enum.Font.GothamBold; kTitle.TextSize = 15
kTitle.TextColor3 = Color3.fromRGB(245,245,250); kTitle.TextXAlignment = Enum.TextXAlignment.Left

local kInput = Instance.new("TextBox", kBox)
kInput.Size = UDim2.new(1,-20,0,34); kInput.Position = UDim2.new(0,10,0,54)
kInput.BackgroundColor3 = Color3.fromRGB(20,20,28); kInput.BorderSizePixel = 0
kInput.PlaceholderText = "Key eingeben..."
kInput.PlaceholderColor3 = Color3.fromRGB(120,120,130)
kInput.TextColor3 = Color3.fromRGB(245,245,250)
kInput.Font = Enum.Font.Gotham; kInput.TextSize = 13
kInput.ClearTextOnFocus = false; kInput.Text = ""
Instance.new("UICorner", kInput).CornerRadius = UDim.new(0,6)
local kip = Instance.new("UIPadding", kInput)
kip.PaddingLeft = UDim.new(0,10); kip.PaddingRight = UDim.new(0,10)

local kStatus = Instance.new("TextLabel", kBox)
kStatus.Size = UDim2.new(1,-20,0,18); kStatus.Position = UDim2.new(0,10,0,96)
kStatus.BackgroundTransparency = 1; kStatus.Text = ""
kStatus.Font = Enum.Font.Gotham; kStatus.TextSize = 11
kStatus.TextColor3 = Color3.fromRGB(255,92,92); kStatus.TextXAlignment = Enum.TextXAlignment.Left

local kBtn = Instance.new("TextButton", kBox)
kBtn.Size = UDim2.new(1,-20,0,34); kBtn.Position = UDim2.new(0,10,0,124)
kBtn.BackgroundColor3 = Color3.fromRGB(160,32,240); kBtn.Text = "Freischalten"
kBtn.Font = Enum.Font.GothamBold; kBtn.TextSize = 13
kBtn.TextColor3 = Color3.fromRGB(255,255,255); kBtn.AutoButtonColor = false
Instance.new("UICorner", kBtn).CornerRadius = UDim.new(0,6)

local kHint = Instance.new("TextLabel", kBox)
kHint.Size = UDim2.new(1,-20,0,16); kHint.Position = UDim2.new(0,10,0,168)
kHint.BackgroundTransparency = 1; kHint.Text = "Nach Freischaltung: F6 = Menue"
kHint.Font = Enum.Font.Gotham; kHint.TextSize = 10
kHint.TextColor3 = Color3.fromRGB(140,140,150); kHint.TextXAlignment = Enum.TextXAlignment.Center

local function launchURL(url)
	local success = false
	if type(openBrowser) == "function" then
		pcall(function() openBrowser(url) end); success = true
	elseif type(openURL) == "function" then
		pcall(function() openURL(url) end); success = true
	elseif syn and syn.openURL then
		pcall(function() syn.openURL(url) end); success = true
	end
	if not success then
		pcall(function()
			if type(setclipboard) == "function" then setclipboard(url) end
		end)
	end
	if kStatus and kStatus.Parent then
		if success then
			kStatus.TextColor3 = Color3.fromRGB(74,222,130)
			kStatus.Text = "✓ Link geöffnet"
		else
			kStatus.TextColor3 = Color3.fromRGB(160,32,240)
			kStatus.Text = "✓ URL kopiert - im Browser einfügen"
		end
	end
end

local kDiscordBtn = Instance.new("TextButton", kBox)
kDiscordBtn.Size = UDim2.new(0, 155, 0, 38); kDiscordBtn.Position = UDim2.new(0, 10, 0, 192)
kDiscordBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
kDiscordBtn.Text = ""; kDiscordBtn.AutoButtonColor = true
Instance.new("UICorner", kDiscordBtn).CornerRadius = UDim.new(0, 6)
local dIcon = Instance.new("ImageLabel", kDiscordBtn)
dIcon.Size = UDim2.new(0, 22, 0, 22); dIcon.Position = UDim2.new(0, 8, 0.5, -11)
dIcon.BackgroundTransparency = 1
dIcon.Image = "rbxassetid://5028857472"
dIcon.ImageColor3 = Color3.new(1,1,1)
dIcon.ScaleType = Enum.ScaleType.Fit
local dText = Instance.new("TextLabel", kDiscordBtn)
dText.Size = UDim2.new(1, -34, 1, 0); dText.Position = UDim2.new(0, 34, 0, 0)
dText.BackgroundTransparency = 1; dText.Text = "Discord"
dText.Font = Enum.Font.GothamBold; dText.TextSize = 13
dText.TextColor3 = Color3.new(1,1,1); dText.TextXAlignment = Enum.TextXAlignment.Left
kDiscordBtn.MouseButton1Click:Connect(function()
	launchURL("https://discord.gg/xcARtXjpm")
end)

local kWebBtn = Instance.new("TextButton", kBox)
kWebBtn.Size = UDim2.new(0, 155, 0, 38); kWebBtn.Position = UDim2.new(0, 175, 0, 192)
kWebBtn.BackgroundColor3 = Color3.fromRGB(160, 32, 240)
kWebBtn.Text = ""; kWebBtn.AutoButtonColor = true
Instance.new("UICorner", kWebBtn).CornerRadius = UDim.new(0, 6)
local wIcon = Instance.new("ImageLabel", kWebBtn)
wIcon.Size = UDim2.new(0, 22, 0, 22); wIcon.Position = UDim2.new(0, 8, 0.5, -11)
wIcon.BackgroundTransparency = 1
wIcon.Image = "rbxassetid://6026568198"
wIcon.ImageColor3 = Color3.new(1,1,1)
wIcon.ScaleType = Enum.ScaleType.Fit
local wText = Instance.new("TextLabel", kWebBtn)
wText.Size = UDim2.new(1, -34, 1, 0); wText.Position = UDim2.new(0, 34, 0, 0)
wText.BackgroundTransparency = 1; wText.Text = "Get Key"
wText.Font = Enum.Font.GothamBold; wText.TextSize = 13
wText.TextColor3 = Color3.new(1,1,1); wText.TextXAlignment = Enum.TextXAlignment.Left
kWebBtn.MouseButton1Click:Connect(function()
	launchURL("https://isabelle.grok.me/")
end)

task.defer(function() pcall(function() kInput:CaptureFocus() end) end)

local kAttempts = 0
local kLockedUntil = 0
local function tryUnlock()
	if kLockedUntil > os.clock() then
		kStatus.TextColor3 = Color3.fromRGB(255,92,92)
		kStatus.Text = ("Gesperrt - %d sek."):format(math.ceil(kLockedUntil - os.clock()))
		return
	end
	local c = tostring(kInput.Text):gsub("%s", "")
	if string.lower(c) == "avils" then
		unlocked = true
		kStatus.TextColor3 = Color3.fromRGB(74,222,130)
		kStatus.Text = "Freigeschaltet - starte..."
		kBtn.Active = false
		task.delay(0.15, function() if keyGui and keyGui.Parent then keyGui:Destroy() end end)
	else
		kAttempts = kAttempts + 1
		local rem = 3 - kAttempts
		if rem <= 0 then
			kLockedUntil = os.clock() + 30; kAttempts = 0
			kStatus.TextColor3 = Color3.fromRGB(255,92,92)
			kStatus.Text = "Zu viele - 30 sek."
		else
			kStatus.TextColor3 = Color3.fromRGB(255,92,92)
			kStatus.Text = ("Falsch - noch %d Versuch(e)."):format(rem)
		end
		kInput.Text = ""
	end
end
kBtn.MouseButton1Click:Connect(tryUnlock)
kInput.FocusLost:Connect(function(e) if e then tryUnlock() end end)

repeat task.wait(0.1) until unlocked

-- ============================================================
-- STATE
-- ============================================================
local State = {
	Aimbot = false, StickyAim = false, AimType = "Camera",
	LockKey = "E", AimbotMode = "Hold", aimToggled = false,
	ShowFOV = false, UseFOV = true, FOVRadius = 30, FOVGlow = false,
	AimRange = 1000, AimPart = "Head",
	Smoothing = false, SmoothX = 5, SmoothY = 5,
	Predictions = false, PredX = 5, PredY = 5,
	AutoSwitch = false, FlagRange = 25, FlagHealth = 10,
	Silent = false, SilentSticky = true, SpoofMouse = false, HitChance = 100,
	SilentShowFOV = true, SilentUseFOV = true, SilentFOV = 58, SilentFOVGlow = false,
	Orbit = false, OrbitAxis = "X", OrbitSpeed = 8, OrbitHeight = 1, OrbitRange = 3,
	Triggerbot = false, TriggerRange = false, TriggerDist = 50, TriggerDelay = 0, TriggerRelease = 0,
	
	Freecam = false, FreecamKey = "V", FreecamSens = 1.0,
	
	ESPBox = false, ESPName = false, ESPHealth = false, ESPDistance = false,
	ESPSkeleton = false, ESPTracer = false, Chams = false, Glow = false, Crosshair = false,
	CrosshairSpin = false, CrosshairSpinSpeed = 120, CrosshairSize = 24,
	ESPRange = 1500, TargetLookVector = false,
	
	WeaponESP = false, WeaponGroundESP = false,
	ContainerESP = false, LootESP = false, CorpseESP = false, ResourceESP = false, SupplyDropESP = false,
	WorldRange = 400, CustomFilter = "",
	
	Radar = false, RadarRange = 300, RadarSize = 180,
	RadarMode = "2D", RadarViewDist = 500, RadarPlayerRange = 800, RadarPlayerSize = 160, RadarDotSize = 100,

	Speed = false, SpeedValue = 24, Fly = false, Noclip = false, AntiAim = false,
	SpeedKey = "None", FlyKey = "None", NoclipKey = "None", FlyNoclipKey = "None",
	FullBright = false, NoFog = false, NoShadows = false, RemoveEffects = false,
	ColorCorrection = false, WorldTime = 14, Brightness = 2, 
	AmbientColor = "Default", CustomSky = "", Skybox = "Default",
	WorldTransparency = 0, AmbientR = 127, AmbientG = 127, AmbientB = 127,
	
	Streamproof = false,

	FOVChanger = false,
	FOVValue = 70,

	Relations = {},
}

-- ============================================================
-- RELATION SYSTEM
-- ============================================================
local REL_COLORS = {
	Friend  = Color3.fromRGB(50, 220, 100),
	Enemy   = Color3.fromRGB(255, 60, 60),
	Neutral = Color3.fromRGB(160, 32, 240),
}
local SELF_COLOR = Color3.fromRGB(50, 220, 100)

local relationCache = {}

local scanStats = {
	totalScans = 0, scansPerSecond = 0, scansSinceReset = 0,
	lastSecondReset = os.clock(), changesDetected = 0,
	lastChangeTime = 0, lastChangeInfo = "-",
}

local function getTargetRelation(t) return relationCache[t.name] or "Neutral" end
local function isTargetFriend(t) return (relationCache[t.name] or "Neutral") == "Friend" end
local function getRelation(name) return State.Relations[name] or "Neutral" end

local function runRelationScan()
	scanStats.totalScans = scanStats.totalScans + 1
	scanStats.scansSinceReset = scanStats.scansSinceReset + 1
	for name, rel in pairs(State.Relations) do
		if relationCache[name] ~= rel then
			relationCache[name] = rel
			scanStats.changesDetected = scanStats.changesDetected + 1
			scanStats.lastChangeTime = os.clock()
			scanStats.lastChangeInfo = name .. " -> " .. rel
			print(("[ISABELLE SCAN] CHANGED: %s => %s"):format(name, rel))
		end
	end
	for name, rel in pairs(relationCache) do
		if State.Relations[name] == nil and rel ~= nil then
			relationCache[name] = nil
			scanStats.changesDetected = scanStats.changesDetected + 1
			scanStats.lastChangeTime = os.clock()
			scanStats.lastChangeInfo = name .. " -> Neutral (removed)"
			print(("[ISABELLE SCAN] CHANGED: %s => Neutral (removed)"):format(name))
		end
	end
	local now = os.clock()
	if now - scanStats.lastSecondReset >= 1 then
		scanStats.scansPerSecond = scanStats.scansSinceReset
		scanStats.scansSinceReset = 0
		scanStats.lastSecondReset = now
	end
end

task.spawn(function()
	while true do
		task.wait(0.01)
		local ok, err = pcall(runRelationScan)
		if not ok then print("[ISABELLE SCAN] error: " .. tostring(err)) end
	end
end)

-- ============================================================
-- TARGET CACHE
-- ============================================================
local cachedTargets = {}
local relationVersion = 0
local lastSyncedVersion = -1
local lastFullRebuild = 0

local function bumpRelationVersion() relationVersion = relationVersion + 1 end

local function rebuildTargetCache()
	local newCache = {}
	local myChar = lp.Character
	local seen = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= lp and plr.Character and plr.Character.Parent then
			local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				table.insert(newCache, {char=plr.Character, hrp=hrp, hum=hum, player=plr, name=plr.Name, isPlayer=true})
				seen[plr.Character] = true
			end
		end
	end
	for _, obj in ipairs(Workspace:GetChildren()) do
		if obj:IsA("Model") and obj ~= myChar and not seen[obj] then
			local hum = obj:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local hrp = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart or obj:FindFirstChild("Torso") or obj:FindFirstChild("Head")
				if hrp then
					table.insert(newCache, {char=obj, hrp=hrp, hum=hum, player=nil, name=obj.Name, isPlayer=false})
				end
			end
		end
	end
	cachedTargets = newCache
	lastSyncedVersion = relationVersion
	lastFullRebuild = os.clock()
end

task.spawn(function()
	while true do
		task.wait(0.01)
		local now = os.clock()
		if relationVersion ~= lastSyncedVersion or (now - lastFullRebuild > 0.1) then
			pcall(rebuildTargetCache)
		end
	end
end)

Players.PlayerAdded:Connect(function(plr)
	bumpRelationVersion()
	plr.CharacterAdded:Connect(function() bumpRelationVersion() end)
end)
Players.PlayerRemoving:Connect(function() bumpRelationVersion() end)
for _, plr in ipairs(Players:GetPlayers()) do
	if plr ~= lp then plr.CharacterAdded:Connect(function() bumpRelationVersion() end) end
end
lp.CharacterAdded:Connect(function() bumpRelationVersion() end)

-- ============================================================
-- CHECKBOX SYSTEM
-- ============================================================
local checkboxes = {}
local function setToggle(key, val)
	State[key] = val
	if checkboxes[key] then
		checkboxes[key].BackgroundColor3 = val and Color3.fromRGB(160,32,240) or Color3.fromRGB(30,30,38)
	end
end

-- ============================================================
-- AIM PART HELPER
-- ============================================================
local function getAimPart(char)
	if not char then return nil end
	if State.AimPart == "Head" then
		return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart")
	elseif State.AimPart == "Torso" then
		return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart")
	elseif State.AimPart == "Random" then
		local head = char:FindFirstChild("Head")
		local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
		local parts = {}
		if head then table.insert(parts, head) end
		if torso then table.insert(parts, torso) end
		if #parts > 0 then return parts[math.random(1, #parts)] end
		return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart")
	end
	return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end

-- ============================================================
-- SILENT AIM
-- ============================================================
local function getTargetSilent()
	if not State.Silent then return nil end
	local cam = Workspace.CurrentCamera
	if not cam then return nil end
	local targets = cachedTargets
	local vp = cam.ViewportSize
	local cx, cy = vp.X * 0.5, vp.Y * 0.5
	local fovPx = math.huge
	if State.SilentUseFOV then fovPx = (State.SilentFOV or 58) * 4.5 end
	local best = nil; local bestDist = math.huge
	for _, t in ipairs(targets) do
		if not isTargetFriend(t) then
			local aimPart = getAimPart(t.char)
			if aimPart then
				local dist = (aimPart.Position - cam.CFrame.Position).Magnitude
				local screen = cam:WorldToViewportPoint(aimPart.Position)
				local minZ = dist < 20 and -10 or 0
				if screen.Z > minZ then
					local dx = screen.X - cx; local dy = screen.Y - cy
					local pd = math.sqrt(dx*dx + dy*dy)
					if (pd <= fovPx or dist < 20) and dist <= (State.AimRange or 1000) and dist < bestDist then
						bestDist = dist; best = t
					end
				end
			end
		end
	end
	return best
end

pcall(function()
	local oldIndex
	oldIndex = hookmetamethod(game, "__index", function(self, key)
		if not checkcaller() and State.Silent then
			if self == lp:GetMouse() then
				if key == "Hit" then
					local t = getTargetSilent()
					if t then local ap = getAimPart(t.char); if ap then return CFrame.new(ap.Position) end end
				elseif key == "Target" then
					local t = getTargetSilent()
					if t then return getAimPart(t.char) end
				end
			end
		end
		return oldIndex(self, key)
	end)
end)

pcall(function()
	local oldGetMouse
	oldGetMouse = hookfunction(UserInputService.GetMouseLocation, function(self)
		if State.Silent then
			local t = getTargetSilent()
			if t then
				local ap = getAimPart(t.char)
				if ap then
					local screen = Workspace.CurrentCamera:WorldToViewportPoint(ap.Position)
					return Vector2.new(screen.X, screen.Y)
				end
			end
		end
		return oldGetMouse(self)
	end)
end)

pcall(function()
	local oldNamecall
	oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
		local method = getnamecallmethod()
		if not checkcaller() and State.Silent then
			if method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRay" or method == "Raycast" then
				local t = getTargetSilent()
				if t then
					local ap = getAimPart(t.char)
					if ap then
						local args = {...}
						if typeof(args[1]) == "Ray" then
							local delta = ap.Position - args[1].Origin
							if delta.Magnitude > 0.1 then
								args[1] = Ray.new(args[1].Origin, delta.Unit * math.max(args[1].Length, delta.Magnitude + 25))
							end
						elseif typeof(args[1]) == "Vector3" and typeof(args[2]) == "Vector3" then
							local delta = ap.Position - args[1]
							if delta.Magnitude > 0.1 then
								args[2] = delta.Unit * math.max(args[2].Magnitude, delta.Magnitude + 25)
							end
						end
						return oldNamecall(self, table.unpack(args))
					end
				end
			end
		end
		return oldNamecall(self, ...)
	end)
end)

-- ============================================================
-- GUI
-- ============================================================
local gui, pages, setActiveTab
do
	gui = Instance.new("ScreenGui")
	gui.Name = "IsabelleGui"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true
	gui.DisplayOrder = 500; gui.Parent = pg
	table.insert(allGuis, gui)

	local win = Instance.new("Frame", gui)
	win.Size = UDim2.new(0,820,0,720)
	win.Position = UDim2.new(0.5,-410,0.5,-360)
	win.BackgroundColor3 = Color3.fromRGB(9,9,13)
	win.BorderSizePixel = 0; win.Active = true; win.Draggable = true; win.ClipsDescendants = true
	Instance.new("UICorner", win).CornerRadius = UDim.new(0,12)
	local ws = Instance.new("UIStroke", win); ws.Color = Color3.fromRGB(36,36,44); ws.Thickness = 1.5

	local header = Instance.new("Frame", win)
	header.Size = UDim2.new(1,0,0,42); header.BackgroundColor3 = Color3.fromRGB(13,13,18)
	header.BorderSizePixel = 0; Instance.new("UICorner", header).CornerRadius = UDim.new(0,12)

	local title = Instance.new("TextLabel", header)
	title.Size = UDim2.new(0,220,1,0); title.Position = UDim2.new(0,18,0,0)
	title.BackgroundTransparency = 1; title.Text = "ISABELLE"
	title.Font = Enum.Font.GothamBold; title.TextSize = 16
	title.TextColor3 = Color3.fromRGB(245,245,250); title.TextXAlignment = Enum.TextXAlignment.Left

	local close = Instance.new("TextButton", header)
	close.Size = UDim2.new(0,30,0,30); close.Position = UDim2.new(1,-38,0.5,-15)
	close.BackgroundTransparency = 1; close.Text = "×"
	close.Font = Enum.Font.GothamBold; close.TextSize = 20
	close.TextColor3 = Color3.fromRGB(150,150,160)
	close.MouseButton1Click:Connect(function() gui.Enabled = false end)

	local content = Instance.new("Frame", win)
	content.Size = UDim2.new(1,-20,1,-100); content.Position = UDim2.new(0,10,0,50)
	content.BackgroundTransparency = 1; content.ClipsDescendants = true

	local bottom = Instance.new("Frame", win)
	bottom.Size = UDim2.new(1,0,0,48); bottom.Position = UDim2.new(0,0,1,-48)
	bottom.BackgroundColor3 = Color3.fromRGB(13,13,18); bottom.BorderSizePixel = 0

	local tabNames = {"combat","visuals","world","lua","misc","settings"}
	local tabBtns = {}
	pages = {}

	for _, n in ipairs(tabNames) do
		local p = Instance.new("ScrollingFrame", content)
		p.Size = UDim2.new(1,0,1,0); p.BackgroundTransparency = 1
		p.BorderSizePixel = 0; p.ScrollBarThickness = 5
		p.ScrollBarImageColor3 = Color3.fromRGB(55,55,65)
		p.CanvasSize = UDim2.new(0,0,0,0); p.AutomaticCanvasSize = Enum.AutomaticSize.Y
		p.Visible = false; pages[n] = p
	end

	local bl = Instance.new("UIListLayout", bottom)
	bl.FillDirection = Enum.FillDirection.Horizontal; bl.HorizontalAlignment = Enum.HorizontalAlignment.Center
	bl.VerticalAlignment = Enum.VerticalAlignment.Center; bl.Padding = UDim.new(0,32)

	setActiveTab = function(n)
			for k, p in pairs(pages) do p.Visible = (k == n) end
			for k, bb in pairs(tabBtns) do
				bb.TextColor3 = (k == n) and Color3.fromRGB(160,32,240) or Color3.fromRGB(140,140,150)
			end
		end

	for _, n in ipairs(tabNames) do
		local b = Instance.new("TextButton", bottom)
		b.Size = UDim2.new(0,90,0,36); b.BackgroundTransparency = 1
		b.Text = n; b.Font = Enum.Font.GothamMedium; b.TextSize = 14
		b.TextColor3 = Color3.fromRGB(140,140,150)
		tabBtns[n] = b
		b.MouseButton1Click:Connect(function() setActiveTab(n) end)
	end
end

-- ============================================================
-- WORLD ORIGINALS
-- ============================================================
local espFolder = Instance.new("Folder", Workspace); espFolder.Name = "IsabelleESP"
local worldFolder = Instance.new("Folder", Workspace); worldFolder.Name = "IsabelleWorldESP"
local worldTransparencyStore = {}

local origLighting = {
	Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
	Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
	FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
	GlobalShadows = Lighting.GlobalShadows,
}
local sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky", Lighting)
local origSky = { Bk=sky.SkyboxBk, Dn=sky.SkyboxDn, Ft=sky.SkyboxFt, Lf=sky.SkyboxLf, Rt=sky.SkyboxRt, Up=sky.SkyboxUp }
local cc = Lighting:FindFirstChild("IsabelleCC") or Instance.new("ColorCorrectionEffect", Lighting)
cc.Name = "IsabelleCC"

local ORIGINAL_FOV = Workspace.CurrentCamera and Workspace.CurrentCamera.FieldOfView or 70

local function applyEnvironment()
	if State.NoShadows or State.FullBright then Lighting.GlobalShadows = false
	else Lighting.GlobalShadows = origLighting.GlobalShadows end
	if State.FullBright then
		Lighting.Ambient = Color3.fromRGB(255,255,255); Lighting.OutdoorAmbient = Color3.fromRGB(255,255,255)
		Lighting.Brightness = 3; Lighting.ClockTime = 12
		Lighting.FogEnd = 99999; Lighting.FogStart = -9999
	else
		Lighting.Brightness = State.Brightness or origLighting.Brightness
		Lighting.ClockTime = State.WorldTime or origLighting.ClockTime
		Lighting.Ambient = origLighting.Ambient; Lighting.OutdoorAmbient = origLighting.OutdoorAmbient
		Lighting.FogEnd = origLighting.FogEnd; Lighting.FogStart = origLighting.FogStart
		if State.AmbientColor == "White" then Lighting.Ambient = Color3.new(1,1,1); Lighting.OutdoorAmbient = Color3.new(1,1,1)
		elseif State.AmbientColor == "Black" then Lighting.Ambient = Color3.new(0,0,0); Lighting.OutdoorAmbient = Color3.new(0,0,0)
		elseif State.AmbientColor == "Red" then Lighting.Ambient = Color3.new(1,0,0); Lighting.OutdoorAmbient = Color3.new(1,0,0)
		elseif State.AmbientColor == "Green" then Lighting.Ambient = Color3.new(0,1,0); Lighting.OutdoorAmbient = Color3.new(0,1,0)
		elseif State.AmbientColor == "Blue" then Lighting.Ambient = Color3.new(0,0,1); Lighting.OutdoorAmbient = Color3.new(0,0,1)
		elseif State.AmbientColor == "Custom" then
			Lighting.Ambient = Color3.fromRGB(State.AmbientR, State.AmbientG, State.AmbientB)
			Lighting.OutdoorAmbient = Color3.fromRGB(State.AmbientR, State.AmbientG, State.AmbientB)
		end
	end
	cc.Enabled = State.ColorCorrection
	if State.ColorCorrection then cc.Saturation = 1.5; cc.Contrast = 1.2; cc.Brightness = 0.1 end
	if State.RemoveEffects then
		for _, v in ipairs(Lighting:GetChildren()) do if v:IsA("PostEffect") then v.Enabled = false end end
	else
		for _, v in ipairs(Lighting:GetChildren()) do if v:IsA("PostEffect") then v.Enabled = true end end
	end
	if State.Skybox == "Space" then
		sky.SkyboxBk = "rbxassetid://159454299"; sky.SkyboxDn = "rbxassetid://159454296"; sky.SkyboxFt = "rbxassetid://159454293"
		sky.SkyboxLf = "rbxassetid://159454286"; sky.SkyboxRt = "rbxassetid://159454300"; sky.SkyboxUp = "rbxassetid://159454288"
	elseif State.Skybox == "Night" then
		sky.SkyboxBk = "rbxassetid://1088808831"; sky.SkyboxDn = "rbxassetid://1088808831"; sky.SkyboxFt = "rbxassetid://1088808831"
		sky.SkyboxLf = "rbxassetid://1088808831"; sky.SkyboxRt = "rbxassetid://1088808831"; sky.SkyboxUp = "rbxassetid://1088808831"
	elseif State.Skybox == "Custom" and State.CustomSky ~= "" then
		local id = "rbxassetid://" .. tostring(State.CustomSky)
		sky.SkyboxBk = id; sky.SkyboxDn = id; sky.SkyboxFt = id; sky.SkyboxLf = id; sky.SkyboxRt = id; sky.SkyboxUp = id
	else
		sky.SkyboxBk = origSky.Bk; sky.SkyboxDn = origSky.Dn; sky.SkyboxFt = origSky.Ft
		sky.SkyboxLf = origSky.Lf; sky.SkyboxRt = origSky.Rt; sky.SkyboxUp = origSky.Up
	end
	if not State.FullBright then
		if State.NoFog then Lighting.FogEnd = 99999; Lighting.FogStart = -9999
		else Lighting.FogEnd = origLighting.FogEnd; Lighting.FogStart = origLighting.FogStart end
	end
	if State.WorldTransparency > 0 then
		for _, v in ipairs(Workspace:GetDescendants()) do
			if v:IsA("BasePart") then
				local m = v:FindFirstAncestorOfClass("Model")
				if not (m and m:FindFirstChildOfClass("Humanoid")) then
					if not worldTransparencyStore[v] then worldTransparencyStore[v] = v.Transparency end
					v.Transparency = State.WorldTransparency / 100
				end
			end
		end
	else
		for v, t in pairs(worldTransparencyStore) do if v and v.Parent then v.Transparency = t end end
		worldTransparencyStore = {}
	end
end

-- ============================================================
-- GUI HELPERS
-- ============================================================
local function Box(parent)
	local f = Instance.new("Frame", parent)
	f.Size = UDim2.new(1,0,0,0); f.AutomaticSize = Enum.AutomaticSize.Y
	f.BackgroundColor3 = Color3.fromRGB(16,16,22); f.BorderSizePixel = 0
	Instance.new("UICorner", f).CornerRadius = UDim.new(0,8)
	local s = Instance.new("UIStroke", f); s.Color = Color3.fromRGB(38,38,46); s.Thickness = 1
	local pad = Instance.new("UIPadding", f)
	pad.PaddingTop = UDim.new(0,12); pad.PaddingBottom = UDim.new(0,12)
	pad.PaddingLeft = UDim.new(0,14); pad.PaddingRight = UDim.new(0,14)
	local list = Instance.new("UIListLayout", f)
	list.Padding = UDim.new(0,10); list.SortOrder = Enum.SortOrder.LayoutOrder
	return f
end

local function HeaderLabel(parent, text, order)
	local l = Instance.new("TextLabel", parent)
	l.Size = UDim2.new(1,0,0,18); l.BackgroundTransparency = 1
	l.Text = text; l.Font = Enum.Font.GothamBold; l.TextSize = 13
	l.TextColor3 = Color3.fromRGB(215,215,225); l.TextXAlignment = Enum.TextXAlignment.Left
	l.LayoutOrder = order or 0
	return l
end

local function Check(parent, label, key, order, callback)
	local on = State[key] == true
	local row = Instance.new("Frame", parent)
	row.Size = UDim2.new(1,0,0,24); row.BackgroundTransparency = 1; row.LayoutOrder = order
	local box = Instance.new("TextButton", row)
	box.Size = UDim2.new(0,18,0,18); box.Position = UDim2.new(0,0,0.5,-9)
	box.BackgroundColor3 = on and Color3.fromRGB(160,32,240) or Color3.fromRGB(30,30,38)
	box.Text = ""; Instance.new("UICorner", box).CornerRadius = UDim.new(0,3)
	checkboxes[key] = box
	local t = Instance.new("TextLabel", row)
	t.Size = UDim2.new(1,-32,1,0); t.Position = UDim2.new(0,30,0,0)
	t.BackgroundTransparency = 1; t.Text = label
	t.Font = Enum.Font.Gotham; t.TextSize = 13
	t.TextColor3 = Color3.fromRGB(232,232,238); t.TextXAlignment = Enum.TextXAlignment.Left
	box.MouseButton1Click:Connect(function()
		setToggle(key, not State[key])
		if callback then callback() end
	end)
end

local function Slide(parent, label, key, maxVal, order, callback, minVal)
	minVal = minVal or 0
	local val = math.clamp(State[key] or 0, minVal, maxVal)
	local row = Instance.new("Frame", parent)
	row.Size = UDim2.new(1,0,0,38); row.BackgroundTransparency = 1; row.LayoutOrder = order
	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(1,-55,0,16); lbl.BackgroundTransparency = 1
	lbl.Text = label; lbl.Font = Enum.Font.Gotham; lbl.TextSize = 12
	lbl.TextColor3 = Color3.fromRGB(195,195,205); lbl.TextXAlignment = Enum.TextXAlignment.Left
	local num = Instance.new("TextLabel", row)
	num.Size = UDim2.new(0,50,0,16); num.Position = UDim2.new(1,-50,0,0)
	num.BackgroundTransparency = 1; num.Text = tostring(val)
	num.Font = Enum.Font.Gotham; num.TextSize = 12
	num.TextColor3 = Color3.fromRGB(245,245,250); num.TextXAlignment = Enum.TextXAlignment.Right
	local track = Instance.new("Frame", row)
	track.Size = UDim2.new(1,0,0,6); track.Position = UDim2.new(0,0,0,24)
	track.BackgroundColor3 = Color3.fromRGB(28,28,36); track.BorderSizePixel = 0
	Instance.new("UICorner", track).CornerRadius = UDim.new(1,0)
	local fill = Instance.new("Frame", track)
	local function frac(v) return math.clamp((v - minVal) / math.max(1, maxVal - minVal), 0.04, 1) end
	fill.Size = UDim2.new(frac(val), 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(160,32,240); fill.BorderSizePixel = 0
	Instance.new("UICorner", fill).CornerRadius = UDim.new(1,0)
	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			local rel = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
			local v = math.floor((minVal + rel * (maxVal - minVal)) * 10 + 0.5) / 10
			State[key] = v
			num.Text = tostring(v)
			fill.Size = UDim2.new(frac(v), 0, 1, 0)
			if callback then callback() end
		end
	end)
	return row
end

local function Drop(parent, label, key, options, order, callback)
	local current = State[key] or options[1]
	local row = Instance.new("Frame", parent)
	row.Size = UDim2.new(1,0,0,42); row.BackgroundTransparency = 1; row.LayoutOrder = order
	local top = 0
	if label ~= "" then
		local lbl = Instance.new("TextLabel", row)
		lbl.Size = UDim2.new(1,0,0,15); lbl.BackgroundTransparency = 1
		lbl.Text = label; lbl.Font = Enum.Font.Gotham; lbl.TextSize = 12
		lbl.TextColor3 = Color3.fromRGB(195,195,205); lbl.TextXAlignment = Enum.TextXAlignment.Left
		top = 18
	end
	local btn = Instance.new("TextButton", row)
	btn.Size = UDim2.new(1,0,0,24); btn.Position = UDim2.new(0,0,0,top)
	btn.BackgroundColor3 = Color3.fromRGB(22,22,30)
	btn.Text = "  " .. current; btn.Font = Enum.Font.Gotham; btn.TextSize = 12
	btn.TextColor3 = Color3.fromRGB(230,230,236); btn.TextXAlignment = Enum.TextXAlignment.Left
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,5)
	local arr = Instance.new("TextLabel", btn)
	arr.Size = UDim2.new(0,20,1,0); arr.Position = UDim2.new(1,-20,0,0)
	arr.BackgroundTransparency = 1; arr.Text = "▼"; arr.Font = Enum.Font.Gotham
	arr.TextSize = 11; arr.TextColor3 = Color3.fromRGB(110,110,120)
	btn.MouseButton1Click:Connect(function()
		local idx = table.find(options, State[key]) or 1
		idx = idx % #options + 1
		State[key] = options[idx]
		btn.Text = "  " .. State[key]
		if callback then callback() end
	end)
end

local function KeybindButton(parent, label, key, order)
	local row = Instance.new("Frame", parent)
	row.Size = UDim2.new(1,0,0,30); row.BackgroundTransparency = 1; row.LayoutOrder = order
	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(1,-70,1,0); lbl.BackgroundTransparency = 1
	lbl.Text = label; lbl.Font = Enum.Font.Gotham; lbl.TextSize = 12
	lbl.TextColor3 = Color3.fromRGB(195,195,205); lbl.TextXAlignment = Enum.TextXAlignment.Left
	local btn = Instance.new("TextButton", row)
	btn.Size = UDim2.new(0,60,0,22); btn.Position = UDim2.new(1,-60,0.5,-11)
	btn.BackgroundColor3 = Color3.fromRGB(22,22,30); btn.Text = State[key] or "None"
	btn.Font = Enum.Font.GothamBold; btn.TextSize = 12
	btn.TextColor3 = Color3.fromRGB(245,245,250)
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,4)
	local listening = false; local conn = nil
	local function stopListening()
		listening = false
		if conn then conn:Disconnect() conn = nil end
		btn.Text = State[key] or "None"
	end
	btn.MouseButton1Click:Connect(function()
		if listening then stopListening() return end
		listening = true; btn.Text = "Druecken..."
		conn = UIS.InputBegan:Connect(function(input, processed)
			if processed then return end
			if input.KeyCode ~= Enum.KeyCode.Unknown then
				State[key] = input.KeyCode.Name
				stopListening()
			end
		end)
	end)
end

local function TextInput(parent, label, key, order, placeholder, callback)
	local row = Instance.new("Frame", parent)
	row.Size = UDim2.new(1,0,0,30); row.BackgroundTransparency = 1; row.LayoutOrder = order
	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(1,-100,1,0); lbl.BackgroundTransparency = 1
	lbl.Text = label; lbl.Font = Enum.Font.Gotham; lbl.TextSize = 12
	lbl.TextColor3 = Color3.fromRGB(195,195,205); lbl.TextXAlignment = Enum.TextXAlignment.Left
	local box = Instance.new("TextBox", row)
	box.Size = UDim2.new(0,90,0,22); box.Position = UDim2.new(1,-90,0.5,-11)
	box.BackgroundColor3 = Color3.fromRGB(22,22,30); box.Text = State[key] or ""
	box.PlaceholderText = placeholder or ""
	box.Font = Enum.Font.Gotham; box.TextSize = 11
	box.TextColor3 = Color3.fromRGB(245,245,250)
	Instance.new("UICorner", box).CornerRadius = UDim.new(0,4)
	box.FocusLost:Connect(function()
		State[key] = box.Text
		if callback then callback() end
	end)
end

-- ============================================================
-- BUILD UI TABS
-- ============================================================
local combat = pages.combat
local leftCol = Instance.new("Frame", combat)
leftCol.Size = UDim2.new(0.485,0,0,0); leftCol.AutomaticSize = Enum.AutomaticSize.Y; leftCol.BackgroundTransparency = 1
local ll = Instance.new("UIListLayout", leftCol); ll.Padding = UDim.new(0,14); ll.SortOrder = Enum.SortOrder.LayoutOrder
local rightCol = Instance.new("Frame", combat)
rightCol.Size = UDim2.new(0.485,0,0,0); rightCol.Position = UDim2.new(0.515,0,0,0)
rightCol.AutomaticSize = Enum.AutomaticSize.Y; rightCol.BackgroundTransparency = 1
local rl = Instance.new("UIListLayout", rightCol); rl.Padding = UDim.new(0,14); rl.SortOrder = Enum.SortOrder.LayoutOrder

local aBox = Box(leftCol); HeaderLabel(aBox, "Aimbot", 0)
Check(aBox, "Aimbot", "Aimbot", 1); Check(aBox, "Sticky Aim", "StickyAim", 2)
KeybindButton(aBox, "Lock Key", "LockKey", 3); Drop(aBox, "Mode", "AimbotMode", {"Hold", "Toggle", "Always"}, 4)
Drop(aBox, "Type", "AimType", {"Camera", "Mouse"}, 5); Slide(aBox, "Aim Range", "AimRange", 2000, 6)
Drop(aBox, "Target Part", "AimPart", {"Head", "Torso", "Random"}, 7)

local fcBox = Box(leftCol); HeaderLabel(fcBox, "Freecam", 0)
Check(fcBox, "Enable Freecam", "Freecam", 1)
KeybindButton(fcBox, "Toggle Key", "FreecamKey", 2)
Slide(fcBox, "Sensitivity", "FreecamSens", 15, 3)

local fBox = Box(leftCol); HeaderLabel(fBox, "FOV", 0)
Check(fBox, "Show Fov", "ShowFOV", 1); Check(fBox, "Use Fov", "UseFOV", 2)
Slide(fBox, "Fov Radius", "FOVRadius", 100, 3); Check(fBox, "Fov Glow", "FOVGlow", 4)

local sBox = Box(leftCol); HeaderLabel(sBox, "Smoothing", 0)
Check(sBox, "Smoothing", "Smoothing", 1); Slide(sBox, "Smoothing X", "SmoothX", 100, 2)
Slide(sBox, "Smoothing Y", "SmoothY", 100, 3)

local pBox = Box(leftCol); HeaderLabel(pBox, "Predictions", 0)
Check(pBox, "Predictions", "Predictions", 1); Slide(pBox, "Predictions X", "PredX", 100, 2)
Slide(pBox, "Predictions Y", "PredY", 100, 3)

local saBox = Box(rightCol); HeaderLabel(saBox, "Silent Aim", 0)
Check(saBox, "Silent", "Silent", 1); Check(saBox, "Sticky Aim", "SilentSticky", 2)
Check(saBox, "Spoof Mouse", "SpoofMouse", 3); Slide(saBox, "Hit Chance", "HitChance", 100, 4)

local sfBox = Box(rightCol); HeaderLabel(sfBox, "Silent FOV", 0)
Check(sfBox, "Show Fov", "SilentShowFOV", 1); Check(sfBox, "Use Fov", "SilentUseFOV", 2)
Slide(sfBox, "Fov Radius", "SilentFOV", 100, 3); Check(sfBox, "Fov Glow", "SilentFOVGlow", 4)

-- ============================================================
-- VISUALS (2 Spalten: links/rechts)
-- ============================================================
local visuals = pages.visuals
local vLeftCol = Instance.new("Frame", visuals)
vLeftCol.Size = UDim2.new(0.485,0,0,0); vLeftCol.AutomaticSize = Enum.AutomaticSize.Y; vLeftCol.BackgroundTransparency = 1
Instance.new("UIListLayout", vLeftCol).Padding = UDim.new(0,14)

local vRightCol = Instance.new("Frame", visuals)
vRightCol.Size = UDim2.new(0.485,0,0,0); vRightCol.Position = UDim2.new(0.515,0,0,0)
vRightCol.AutomaticSize = Enum.AutomaticSize.Y; vRightCol.BackgroundTransparency = 1
Instance.new("UIListLayout", vRightCol).Padding = UDim.new(0,14)

local espBox = Box(vLeftCol); HeaderLabel(espBox, "Player ESP", 0)
Check(espBox, "Box", "ESPBox", 1); Check(espBox, "Name", "ESPName", 2)
Check(espBox, "Health", "ESPHealth", 3); Check(espBox, "Distance", "ESPDistance", 4)
Check(espBox, "Skeleton", "ESPSkeleton", 5); Check(espBox, "Tracer", "ESPTracer", 6)
Check(espBox, "Target LookVector", "TargetLookVector", 7)
Slide(espBox, "ESP Range", "ESPRange", 3000, 8)

local fpFovBox = Box(vLeftCol); HeaderLabel(fpFovBox, "First Person FOV", 0)
Check(fpFovBox, "Enable FOV Changer", "FOVChanger", 1)
Slide(fpFovBox, "FOV Value", "FOVValue", 130, 2)

local fxBox = Box(vLeftCol); HeaderLabel(fxBox, "Effects", 0)
Check(fxBox, "Chams", "Chams", 1); Check(fxBox, "Glow", "Glow", 2)

local chBox = Box(vLeftCol); HeaderLabel(chBox, "Crosshair", 0)
Check(chBox, "Crosshair (+)", "Crosshair", 1)
Check(chBox, "Spin", "CrosshairSpin", 2)
Slide(chBox, "Spin Speed (deg/s)", "CrosshairSpinSpeed", 720, 3, nil, 0)
Slide(chBox, "Size", "CrosshairSize", 80, 4, nil, 10)

local worldEspBox = Box(vRightCol); HeaderLabel(worldEspBox, "World ESP / Loot", 0)
Check(worldEspBox, "Weapon ESP (Hand)", "WeaponESP", 1)
HeaderLabel(worldEspBox, "Ground Loot", 2)
Check(worldEspBox, "Weapons (Ground)", "WeaponGroundESP", 3)
Check(worldEspBox, "Containers / Boxen", "ContainerESP", 4)
Check(worldEspBox, "Items (Ground)", "LootESP", 5)
HeaderLabel(worldEspBox, "Environment", 6)
Check(worldEspBox, "Corpses / Bodybags", "CorpseESP", 7)
Check(worldEspBox, "Resources (Ores)", "ResourceESP", 8)
Check(worldEspBox, "Supply Drops", "SupplyDropESP", 9)
Slide(worldEspBox, "World Range (Lag-Schutz)", "WorldRange", 1000, 10)
TextInput(worldEspBox, "Custom Filter", "CustomFilter", 11, "z.B. Wood", nil)

local radarBox = Box(vRightCol); HeaderLabel(radarBox, "Radar", 0)
Check(radarBox, "Enable Radar", "Radar", 1)
local radarRows = {
	playerRange = Slide(radarBox, "Player Range", "RadarPlayerRange", 2000, 3, nil, 50),
	range = Slide(radarBox, "Object Load Range", "RadarRange", 1000, 4, nil, 50),
	viewDist = Slide(radarBox, "View Dist (Zoom)", "RadarViewDist", 1000, 5, nil, 50),
	playerSize = Slide(radarBox, "Player Size (3D)", "RadarPlayerSize", 400, 6, nil, 50),
	dotSize = Slide(radarBox, "Dot Size (2D)", "RadarDotSize", 250, 7, nil, 60),
	size = Slide(radarBox, "Radar Size", "RadarSize", 300, 8, nil, 100),
}
local function applyRadarModeUI()
	local is3D = State.RadarMode == "3D"
	-- mode-specific settings (shared rows stay visible in both modes)
	radarRows.playerSize.Visible = is3D
	radarRows.dotSize.Visible = not is3D
end
Drop(radarBox, "Mode", "RadarMode", {"2D", "3D"}, 2, applyRadarModeUI)
applyRadarModeUI()

-- World
local world = pages.world
local wCol = Instance.new("Frame", world)
wCol.Size = UDim2.new(0.48,0,0,0); wCol.AutomaticSize = Enum.AutomaticSize.Y; wCol.BackgroundTransparency = 1
Instance.new("UIListLayout", wCol).Padding = UDim.new(0,14)

local mvBox = Box(wCol); HeaderLabel(mvBox, "Movement", 0)
Check(mvBox, "Speed", "Speed", 1); Slide(mvBox, "Speed Value", "SpeedValue", 100, 2)
Check(mvBox, "Fly", "Fly", 3); Check(mvBox, "Noclip", "Noclip", 4); Check(mvBox, "Anti-Aim", "AntiAim", 5)
KeybindButton(mvBox, "Speed Toggle Key", "SpeedKey", 6)
KeybindButton(mvBox, "Fly Toggle Key", "FlyKey", 7)
KeybindButton(mvBox, "Noclip Toggle Key", "NoclipKey", 8)
KeybindButton(mvBox, "Fly+Noclip Toggle Key", "FlyNoclipKey", 9)

-- Misc
local misc = pages.misc
local mCol = Instance.new("Frame", misc)
mCol.Size = UDim2.new(0.48,0,0,0); mCol.AutomaticSize = Enum.AutomaticSize.Y; mCol.BackgroundTransparency = 1
Instance.new("UIListLayout", mCol).Padding = UDim.new(0,14)

local mBox = Box(mCol); HeaderLabel(mBox, "Misc", 0)
Check(mBox, "Streamproof", "Streamproof", 1)

local envBox = Box(mCol); HeaderLabel(envBox, "Environment", 0)
Check(envBox, "Fullbright", "FullBright", 1, applyEnvironment)
Check(envBox, "No Fog", "NoFog", 2, applyEnvironment)
Check(envBox, "No Shadows", "NoShadows", 3, applyEnvironment)
Check(envBox, "Remove Visual Effects", "RemoveEffects", 4, applyEnvironment)
Check(envBox, "Color Correction", "ColorCorrection", 5, applyEnvironment)
Slide(envBox, "World Time", "WorldTime", 24, 6, applyEnvironment)
Slide(envBox, "Brightness", "Brightness", 10, 7, applyEnvironment)
Slide(envBox, "World Transparency", "WorldTransparency", 100, 8, applyEnvironment)
Drop(envBox, "Ambient Color", "AmbientColor", {"Default","White","Black","Red","Green","Blue","Custom"}, 9, applyEnvironment)
Drop(envBox, "Skybox", "Skybox", {"Default","Space","Night"}, 10, applyEnvironment)
TextInput(envBox, "Custom Sky", "CustomSky", 11, "Asset ID", applyEnvironment)

local customAmbBox = Box(mCol); HeaderLabel(customAmbBox, "Custom Ambient", 0)
Slide(customAmbBox, "R", "AmbientR", 255, 1, applyEnvironment)
Slide(customAmbBox, "G", "AmbientG", 255, 2, applyEnvironment)
Slide(customAmbBox, "B", "AmbientB", 255, 3, applyEnvironment)

-- Lua
local luaBox = Box(pages.lua); HeaderLabel(luaBox, "Script Executor", 0)
local scriptBox = Instance.new("TextBox", luaBox)
scriptBox.Size = UDim2.new(1,0,0,120); scriptBox.BackgroundColor3 = Color3.fromRGB(20,20,28)
scriptBox.TextColor3 = Color3.fromRGB(230,230,236); scriptBox.PlaceholderText = "Paste Lua code here..."
scriptBox.Text = ""; scriptBox.Font = Enum.Font.Code; scriptBox.TextSize = 12
scriptBox.TextXAlignment = Enum.TextXAlignment.Left; scriptBox.TextYAlignment = Enum.TextYAlignment.Top
scriptBox.ClearTextOnFocus = false; scriptBox.MultiLine = true; scriptBox.LayoutOrder = 1
Instance.new("UICorner", scriptBox).CornerRadius = UDim.new(0,6)
local execBtn = Instance.new("TextButton", luaBox)
execBtn.Size = UDim2.new(1,0,0,32); execBtn.BackgroundColor3 = Color3.fromRGB(160,32,240)
execBtn.Text = "Execute"; execBtn.Font = Enum.Font.GothamBold; execBtn.TextSize = 13
execBtn.TextColor3 = Color3.fromRGB(255,255,255); execBtn.LayoutOrder = 2
Instance.new("UICorner", execBtn).CornerRadius = UDim.new(0,6)
execBtn.MouseButton1Click:Connect(function()
	if #scriptBox.Text > 0 then
		local fn = loadstring and loadstring(scriptBox.Text) or load(scriptBox.Text)
		if fn then pcall(fn) end
	end
end)

-- ============================================================
-- SETTINGS
-- ============================================================
local setLayout = Instance.new("UIListLayout", pages.settings)
setLayout.Padding = UDim.new(0, 14)
setLayout.SortOrder = Enum.SortOrder.LayoutOrder

local setBox = Box(pages.settings); setBox.LayoutOrder = 1
HeaderLabel(setBox, "General", 0)
local info = Instance.new("TextLabel", setBox)
info.Size = UDim2.new(1,0,0,40); info.BackgroundTransparency = 1
info.Text = "ISABELLE v35.0 (Mode Radar + Crosshair + Standard UI)\nF6 toggle menu"
info.Font = Enum.Font.Gotham; info.TextSize = 12
info.TextColor3 = Color3.fromRGB(160,160,170); info.TextXAlignment = Enum.TextXAlignment.Left
info.LayoutOrder = 5

local relBox = Box(pages.settings); relBox.LayoutOrder = 2
HeaderLabel(relBox, "Player Relations (Lobby)", 0)

local relDesc = Instance.new("TextLabel", relBox)
relDesc.Size = UDim2.new(1,0,0,32); relDesc.BackgroundTransparency = 1
relDesc.Text = "Friend = gruen (kein Aim-Lock) | Neutral = lila | Enemy = rot (Aim-Lock)\nAenderung wird innerhalb von 10ms uebernommen."
relDesc.Font = Enum.Font.Gotham; relDesc.TextSize = 11
relDesc.TextColor3 = Color3.fromRGB(160,160,170)
relDesc.TextXAlignment = Enum.TextXAlignment.Left
relDesc.TextYAlignment = Enum.TextYAlignment.Top
relDesc.LayoutOrder = 1

local scanLabel = Instance.new("TextLabel", relBox)
scanLabel.Size = UDim2.new(1,0,0,20); scanLabel.BackgroundTransparency = 1
scanLabel.Text = "Scanner: starting..."
scanLabel.Font = Enum.Font.Code; scanLabel.TextSize = 11
scanLabel.TextColor3 = Color3.fromRGB(100, 220, 100)
scanLabel.TextXAlignment = Enum.TextXAlignment.Left
scanLabel.LayoutOrder = 2

RunService.Heartbeat:Connect(function()
	if scanLabel and scanLabel.Parent then
		local now = os.clock()
		local lastChangeAgo = scanStats.lastChangeTime > 0 and ("%.1fs"):format(now - scanStats.lastChangeTime) or "never"
		scanLabel.Text = ("Scan: %d/s | Total: %d | Changes: %d | Last: %s (%s)"):format(
			scanStats.scansPerSecond, scanStats.totalScans, scanStats.changesDetected,
			scanStats.lastChangeInfo, lastChangeAgo
		)
	end
end)

local playerListScroll = Instance.new("ScrollingFrame", relBox)
playerListScroll.Size = UDim2.new(1,0,0,300)
playerListScroll.BackgroundColor3 = Color3.fromRGB(10,10,14)
playerListScroll.BackgroundTransparency = 0.4
playerListScroll.BorderSizePixel = 0
playerListScroll.ScrollBarThickness = 5
playerListScroll.ScrollBarImageColor3 = Color3.fromRGB(80,80,90)
playerListScroll.CanvasSize = UDim2.new(0,0,0,0)
playerListScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
playerListScroll.LayoutOrder = 3
Instance.new("UICorner", playerListScroll).CornerRadius = UDim.new(0,6)
local plPad = Instance.new("UIPadding", playerListScroll)
plPad.PaddingTop = UDim.new(0,6); plPad.PaddingBottom = UDim.new(0,6)
plPad.PaddingLeft = UDim.new(0,6); plPad.PaddingRight = UDim.new(0,6)
local plList = Instance.new("UIListLayout", playerListScroll)
plList.Padding = UDim.new(0,4); plList.SortOrder = Enum.SortOrder.LayoutOrder

local function getAllTargetable()
	local names = {}
	local seen = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= lp and plr.Character then
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				names[plr.Name] = plr.Name
				seen[plr.Character] = true
			end
		end
	end
	local myChar = lp.Character
	for _, obj in ipairs(Workspace:GetChildren()) do
		if obj:IsA("Model") and obj ~= myChar and not seen[obj] then
			local hum = obj:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				if not names[obj.Name] then names[obj.Name] = obj.Name end
			end
		end
	end
	return names
end

local function refreshPlayerList()
	for _, c in ipairs(playerListScroll:GetChildren()) do
		if c:IsA("Frame") or c:IsA("TextLabel") then c:Destroy() end
	end
	local names = getAllTargetable()
	local sortedNames = {}
	for name in pairs(names) do table.insert(sortedNames, name) end
	table.sort(sortedNames, function(a,b) return a:lower() < b:lower() end)
	local idx = 0
	for _, name in ipairs(sortedNames) do
		idx = idx + 1
		local rel = getRelation(name)
		local row = Instance.new("Frame", playerListScroll)
		row.Size = UDim2.new(1,-6,0,32)
		row.BackgroundColor3 = Color3.fromRGB(18,18,24)
		row.BackgroundTransparency = 0.3
		row.BorderSizePixel = 0
		row.LayoutOrder = idx
		Instance.new("UICorner", row).CornerRadius = UDim.new(0,4)

		local nameLbl = Instance.new("TextLabel", row)
		nameLbl.Size = UDim2.new(1,-186,1,0); nameLbl.Position = UDim2.new(0,10,0,0)
		nameLbl.BackgroundTransparency = 1
		nameLbl.Text = name
		nameLbl.Font = Enum.Font.GothamMedium; nameLbl.TextSize = 12
		nameLbl.TextColor3 = REL_COLORS[rel] or Color3.fromRGB(232,232,238)
		nameLbl.TextXAlignment = Enum.TextXAlignment.Left
		nameLbl.TextTruncate = Enum.TextTruncate.AtEnd

		local function makeBtn(label, relation, color, order)
			local btn = Instance.new("TextButton", row)
			btn.Size = UDim2.new(0,54,0,24)
			btn.Position = UDim2.new(1, -176 + order*58, 0.5, -12)
			btn.BackgroundColor3 = (rel == relation) and color or Color3.fromRGB(30,30,38)
			btn.Text = label
			btn.Font = Enum.Font.GothamBold; btn.TextSize = 10
			btn.TextColor3 = (rel == relation) and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,180,190)
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0,4)
			btn.MouseButton1Click:Connect(function()
				print("[ISABELLE UI] Klick: " .. name .. " -> " .. relation)
				if relation == "Neutral" then
					State.Relations[name] = nil
				else
					State.Relations[name] = relation
				end
				relationCache[name] = (relation ~= "Neutral") and relation or nil
				refreshPlayerList()
			end)
		end
		makeBtn("Friend",  "Friend",  REL_COLORS.Friend,  0)
		makeBtn("Neutral", "Neutral", REL_COLORS.Neutral, 1)
		makeBtn("Enemy",   "Enemy",   REL_COLORS.Enemy,   2)
	end
	if idx == 0 then
		local empty = Instance.new("TextLabel", playerListScroll)
		empty.Size = UDim2.new(1,0,0,26); empty.BackgroundTransparency = 1
		empty.Text = "Keine anderen Spieler in der Lobby"
		empty.Font = Enum.Font.Gotham; empty.TextSize = 12
		empty.TextColor3 = Color3.fromRGB(120,120,130)
		empty.LayoutOrder = 0
	end
end
refreshPlayerList()
Players.PlayerAdded:Connect(function() task.wait(0.2) refreshPlayerList() end)
Players.PlayerRemoving:Connect(function() task.wait(0.2) refreshPlayerList() end)

setActiveTab("combat")

-- ============================================================
-- CROSSHAIR (crisp "+", centered on screen, optional spin + speed)
-- ============================================================
do
	local crosshairGui = Instance.new("ScreenGui")
	crosshairGui.Name = "IsabelleCrosshair"; crosshairGui.ResetOnSpawn = false
	crosshairGui.IgnoreGuiInset = false; crosshairGui.DisplayOrder = 150; crosshairGui.Parent = pg
	table.insert(allGuis, crosshairGui)

	local crosshairRoot = Instance.new("Frame", crosshairGui)
	crosshairRoot.Name = "CrosshairRoot"
	crosshairRoot.AnchorPoint = Vector2.new(0.5, 0.5)
	crosshairRoot.Position = UDim2.new(0.5, 0, 0.5, 0)
	crosshairRoot.Size = UDim2.new(0, 1, 0, 1)
	crosshairRoot.BackgroundTransparency = 1
	crosshairRoot.Visible = false

	-- thin dark backing bars so the "+" stays readable on bright backgrounds
	local chHBack = Instance.new("Frame", crosshairRoot)
	chHBack.AnchorPoint = Vector2.new(0.5, 0.5); chHBack.Position = UDim2.new(0.5, 0, 0.5, 0)
	chHBack.BackgroundColor3 = Color3.fromRGB(0, 0, 0); chHBack.BackgroundTransparency = 0.42; chHBack.BorderSizePixel = 0
	Instance.new("UICorner", chHBack).CornerRadius = UDim.new(1, 0)

	local chVBack = Instance.new("Frame", crosshairRoot)
	chVBack.AnchorPoint = Vector2.new(0.5, 0.5); chVBack.Position = UDim2.new(0.5, 0, 0.5, 0)
	chVBack.BackgroundColor3 = Color3.fromRGB(0, 0, 0); chVBack.BackgroundTransparency = 0.42; chVBack.BorderSizePixel = 0
	Instance.new("UICorner", chVBack).CornerRadius = UDim.new(1, 0)

	local chH = Instance.new("Frame", crosshairRoot)
	chH.AnchorPoint = Vector2.new(0.5, 0.5); chH.Position = UDim2.new(0.5, 0, 0.5, 0)
	chH.BackgroundColor3 = Color3.fromRGB(246, 245, 252); chH.BorderSizePixel = 0
	Instance.new("UICorner", chH).CornerRadius = UDim.new(1, 0)

	local chV = Instance.new("Frame", crosshairRoot)
	chV.AnchorPoint = Vector2.new(0.5, 0.5); chV.Position = UDim2.new(0.5, 0, 0.5, 0)
	chV.BackgroundColor3 = Color3.fromRGB(246, 245, 252); chV.BorderSizePixel = 0
	Instance.new("UICorner", chV).CornerRadius = UDim.new(1, 0)

	local chLastSize = -1
	RunService.RenderStepped:Connect(function(dt)
		if State.Crosshair then
			local size = math.clamp(State.CrosshairSize or 24, 8, 80)
			if size ~= chLastSize then
				chLastSize = size
				local th = math.clamp(math.floor(size / 14 + 0.5), 2, 4)
				chH.Size = UDim2.new(0, size, 0, th)
				chV.Size = UDim2.new(0, th, 0, size)
				chHBack.Size = UDim2.new(0, size + 2, 0, th + 2)
				chVBack.Size = UDim2.new(0, th + 2, 0, size + 2)
			end
			if not crosshairRoot.Visible then crosshairRoot.Visible = true end
			if State.CrosshairSpin then
				local spd = math.clamp(State.CrosshairSpinSpeed or 120, 0, 720)
				crosshairRoot.Rotation = (crosshairRoot.Rotation + dt * spd) % 360
			elseif crosshairRoot.Rotation ~= 0 then
				crosshairRoot.Rotation = 0
			end
		elseif crosshairRoot.Visible then
			crosshairRoot.Visible = false
			crosshairRoot.Rotation = 0
		end
	end)
end

-- FOV Circle
local fovGui = Instance.new("ScreenGui")
fovGui.Name = "IsabelleFov"; fovGui.ResetOnSpawn = false; fovGui.IgnoreGuiInset = true
fovGui.DisplayOrder = 499; fovGui.Parent = pg
table.insert(allGuis, fovGui)
local fovCircle = Instance.new("Frame", fovGui)
fovCircle.BackgroundTransparency = 1; fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0); fovCircle.Visible = false
Instance.new("UICorner", fovCircle).CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke", fovCircle)
fovStroke.Color = Color3.fromRGB(160, 32, 240); fovStroke.Thickness = 1.5; fovStroke.Transparency = 0.4

-- ============================================================
-- WATERMARK (glass pill, top right) + FPS + UNDETECTED pulse
-- ============================================================
local wmGui = Instance.new("ScreenGui")
wmGui.Name = "IsabelleWatermark"; wmGui.ResetOnSpawn = false
wmGui.IgnoreGuiInset = true; wmGui.DisplayOrder = 640; wmGui.Parent = pg
table.insert(allGuis, wmGui)

-- soft dark shadow behind the glass
local wmShadow = Instance.new("Frame", wmGui)
wmShadow.Size = UDim2.new(0, 262, 0, 62)
wmShadow.Position = UDim2.new(1, -280, 0, 19)
wmShadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
wmShadow.BackgroundTransparency = 0.55
wmShadow.BorderSizePixel = 0
Instance.new("UICorner", wmShadow).CornerRadius = UDim.new(0, 14)

local wmFrame = Instance.new("Frame", wmGui)
wmFrame.Name = "Watermark"
wmFrame.Size = UDim2.new(0, 262, 0, 62)
wmFrame.Position = UDim2.new(1, -282, 0, 16)
wmFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
wmFrame.BackgroundTransparency = 0.24
wmFrame.BorderSizePixel = 0
Instance.new("UICorner", wmFrame).CornerRadius = UDim.new(0, 14)
local wmGrad = Instance.new("UIGradient", wmFrame)
wmGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(44, 30, 66)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(22, 22, 34)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 20)),
})
wmGrad.Rotation = 25
wmGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.02),
	NumberSequenceKeypoint.new(0.55, 0.22),
	NumberSequenceKeypoint.new(1, 0.42),
})
local wmStroke = Instance.new("UIStroke", wmFrame)
wmStroke.Color = Color3.fromRGB(160, 32, 240)
wmStroke.Transparency = 0.42
wmStroke.Thickness = 1.2

-- glassy top highlight + inner rim
local wmShine = Instance.new("Frame", wmFrame)
wmShine.Size = UDim2.new(1, -24, 0, 1)
wmShine.Position = UDim2.new(0, 12, 0, 1)
wmShine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
wmShine.BackgroundTransparency = 0.72
wmShine.BorderSizePixel = 0

local wmAccent = Instance.new("Frame", wmFrame)
wmAccent.Size = UDim2.new(0, 3, 0, 36)
wmAccent.Position = UDim2.new(0, 0, 0.5, -18)
wmAccent.BackgroundColor3 = Color3.fromRGB(160, 32, 240)
wmAccent.BorderSizePixel = 0
Instance.new("UICorner", wmAccent).CornerRadius = UDim.new(1, 0)

local wmTitle = Instance.new("TextLabel", wmFrame)
wmTitle.Size = UDim2.new(0, 110, 0, 20)
wmTitle.Position = UDim2.new(0, 16, 0, 8)
wmTitle.BackgroundTransparency = 1
wmTitle.Text = "ISABELLE"
wmTitle.Font = Enum.Font.GothamBlack
wmTitle.TextSize = 17
wmTitle.TextColor3 = Color3.fromRGB(248, 246, 255)
wmTitle.TextXAlignment = Enum.TextXAlignment.Left
wmTitle.TextStrokeTransparency = 0.75

local wmSub = Instance.new("TextLabel", wmFrame)
wmSub.Size = UDim2.new(0, 90, 0, 12)
wmSub.Position = UDim2.new(0, 16, 0, 31)
wmSub.BackgroundTransparency = 1
wmSub.Text = "v35 · DECAY"
wmSub.Font = Enum.Font.GothamMedium
wmSub.TextSize = 10
wmSub.TextColor3 = Color3.fromRGB(170, 160, 195)
wmSub.TextXAlignment = Enum.TextXAlignment.Left

local wmDiv = Instance.new("Frame", wmFrame)
wmDiv.Size = UDim2.new(0, 1, 0, 32)
wmDiv.Position = UDim2.new(0, 124, 0.5, -16)
wmDiv.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
wmDiv.BackgroundTransparency = 0.84
wmDiv.BorderSizePixel = 0

local wmDotGlow = Instance.new("Frame", wmFrame)
wmDotGlow.Size = UDim2.new(0, 12, 0, 12)
wmDotGlow.AnchorPoint = Vector2.new(0.5, 0.5)
wmDotGlow.Position = UDim2.new(0, 140, 0, 23)
wmDotGlow.BackgroundColor3 = Color3.fromRGB(60, 255, 140)
wmDotGlow.BackgroundTransparency = 0.55
wmDotGlow.BorderSizePixel = 0
Instance.new("UICorner", wmDotGlow).CornerRadius = UDim.new(1, 0)

local wmDot = Instance.new("Frame", wmFrame)
wmDot.Size = UDim2.new(0, 7, 0, 7)
wmDot.AnchorPoint = Vector2.new(0.5, 0.5)
wmDot.Position = UDim2.new(0, 140, 0, 23)
wmDot.BackgroundColor3 = Color3.fromRGB(90, 255, 165)
wmDot.BorderSizePixel = 0
Instance.new("UICorner", wmDot).CornerRadius = UDim.new(1, 0)

local wmStatus = Instance.new("TextLabel", wmFrame)
wmStatus.Size = UDim2.new(0, 100, 0, 14)
wmStatus.Position = UDim2.new(0, 150, 0, 8)
wmStatus.BackgroundTransparency = 1
wmStatus.Text = "UNDETECTED"
wmStatus.Font = Enum.Font.GothamBold
wmStatus.TextSize = 11
wmStatus.TextColor3 = Color3.fromRGB(120, 255, 170)
wmStatus.TextXAlignment = Enum.TextXAlignment.Left
wmStatus.TextStrokeTransparency = 0.6

local wmFps = Instance.new("TextLabel", wmFrame)
wmFps.Size = UDim2.new(0, 100, 0, 14)
wmFps.Position = UDim2.new(0, 150, 0, 40)
wmFps.BackgroundTransparency = 1
wmFps.Text = "0 FPS"
wmFps.Font = Enum.Font.GothamMedium
wmFps.TextSize = 10
wmFps.TextColor3 = Color3.fromRGB(205, 195, 225)
wmFps.TextXAlignment = Enum.TextXAlignment.Left

local fpsFrames = 0; local fpsLast = os.clock()

-- Streamproof
local lastStreamproofState = false
local function applyStreamproof()
	for _, g in ipairs(allGuis) do
		if g and g.Parent then
			if State.Streamproof then
				if syn and syn.protect_gui then pcall(function() syn.protect_gui(g) end)
				elseif protect_gui then pcall(function() protect_gui(g) end)
				elseif gethui then pcall(function() g.Parent = gethui() end)
				else pcall(function() g.Parent = game:GetService("CoreGui") end) end
			else pcall(function() g.Parent = pg end) end
		end
	end
end

RunService.Heartbeat:Connect(function()
	fpsFrames = fpsFrames + 1; local now = os.clock()
	if now - fpsLast >= 0.5 then
		wmFps.Text = tostring(math.floor(fpsFrames / (now - fpsLast))) .. " FPS"
		fpsFrames = 0; fpsLast = now
	end
	-- watermark pulse: glowing green "undetected" dot + breathing stroke
	local pulse = 0.5 + 0.5 * math.sin(now * 3.4)
	local glowSize = 11 + pulse * 9
	wmDotGlow.Size = UDim2.new(0, glowSize, 0, glowSize)
	wmDotGlow.BackgroundTransparency = 0.72 - pulse * 0.42
	wmDot.BackgroundTransparency = pulse * 0.18
	wmStroke.Transparency = 0.42 + 0.18 * math.sin(now * 1.7)
	if State.Streamproof ~= lastStreamproofState then
		lastStreamproofState = State.Streamproof
		applyStreamproof()
	end
end)

-- ============================================================
-- TRACER / SKELETON
-- ============================================================
local overlayGui = Instance.new("ScreenGui")
overlayGui.Name = "IsabelleOverlay"; overlayGui.ResetOnSpawn = false
overlayGui.IgnoreGuiInset = true; overlayGui.DisplayOrder = 89; overlayGui.Parent = pg
table.insert(allGuis, overlayGui)

local traceLines = {}
local skelLines = {}
local targetLookLines = {}

local R15_Connections = {
	{"Head", "UpperTorso"},
	{"UpperTorso", "LowerTorso"},
	{"UpperTorso", "LeftUpperArm"},
	{"LeftUpperArm", "LeftLowerArm"},
	{"LeftLowerArm", "LeftHand"},
	{"UpperTorso", "RightUpperArm"},
	{"RightUpperArm", "RightLowerArm"},
	{"RightLowerArm", "RightHand"},
	{"LowerTorso", "LeftUpperLeg"},
	{"LeftUpperLeg", "LeftLowerLeg"},
	{"LeftLowerLeg", "LeftFoot"},
	{"LowerTorso", "RightUpperLeg"},
	{"RightUpperLeg", "RightLowerLeg"},
	{"RightLowerLeg", "RightFoot"},
}
local R6_Connections = {
	{"Head", "Torso"},
	{"Torso", "Left Arm"},
	{"Torso", "Right Arm"},
	{"Torso", "Left Leg"},
	{"Torso", "Right Leg"},
}

local function CreateLine(color, thickness)
	color = color or Color3.fromRGB(160, 32, 240)
	thickness = thickness or 1.5
	if Drawing then
		local line = Drawing.new("Line")
		line.Thickness = thickness
		line.Color = color
		line.Transparency = 1
		line.Visible = false
		return line
	else
		local line = Instance.new("Frame", overlayGui)
		line.BackgroundColor3 = color
		line.BorderSizePixel = 0
		line.AnchorPoint = Vector2.new(0.5, 0.5)
		line.Size = UDim2.new(0, 0, 0, thickness)
		return line
	end
end

local function UpdateLine(line, p1, p2, visible, color)
	if not line then return end
	if Drawing then
		if color then line.Color = color end
		if visible then line.From = p1; line.To = p2; line.Visible = true
		else line.Visible = false end
	else
		if color then line.BackgroundColor3 = color end
		local thickness = line.Size.Y.Offset
		if thickness < 1 then thickness = 1 end
		if visible then
			local dx = p2.X - p1.X; local dy = p2.Y - p1.Y
			local len = math.sqrt(dx*dx + dy*dy)
			if len > 1 then
				line.Position = UDim2.new(0, (p1.X + p2.X) * 0.5, 0, (p1.Y + p2.Y) * 0.5)
				line.Size = UDim2.new(0, len, 0, thickness)
				line.Rotation = math.deg(math.atan2(dy, dx))
				line.Visible = true
			else line.Visible = false end
		else line.Visible = false end
	end
end

local function DestroyLine(line)
	if not line then return end
	if Drawing then line:Remove() else line:Destroy() end
end

-- ============================================================
-- RADAR (2D / 3D) - SIDE/CHASE VIEW + SELF MARKER + LOOK VECTORS
-- ============================================================
local radarGui = Instance.new("ScreenGui")
radarGui.Name = "IsabelleRadar"; radarGui.ResetOnSpawn = false
radarGui.IgnoreGuiInset = true; radarGui.DisplayOrder = 90; radarGui.Parent = pg
table.insert(allGuis, radarGui)

local radarFrame = Instance.new("Frame", radarGui)
radarFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
radarFrame.BackgroundTransparency = 0.35; radarFrame.BorderSizePixel = 0
radarFrame.Visible = false; radarFrame.ClipsDescendants = true
Instance.new("UICorner", radarFrame).CornerRadius = UDim.new(1, 0)
local rStroke = Instance.new("UIStroke", radarFrame)
rStroke.Color = Color3.fromRGB(160, 32, 240); rStroke.Thickness = 1.5

local radarVp = Instance.new("ViewportFrame", radarFrame)
radarVp.Name = "RadarViewport"
radarVp.Size = UDim2.new(1, 0, 1, 0)
radarVp.BackgroundColor3 = Color3.fromRGB(12, 14, 24)
radarVp.BackgroundTransparency = 0.05
radarVp.BorderSizePixel = 0
radarVp.Visible = false
radarVp.Ambient = Color3.fromRGB(190, 190, 200)
radarVp.LightColor = Color3.fromRGB(255, 255, 255)
radarVp.LightDirection = Vector3.new(-0.6, -1.5, -0.6)

local radarWorld = Instance.new("WorldModel", radarVp)
radarWorld.Name = "World"

local radarCam = Instance.new("Camera", radarVp)
radarCam.Name = "RadarCamera"
radarCam.FieldOfView = 80
radarVp.CurrentCamera = radarCam

local radarEnvFolder = Instance.new("Folder", radarWorld)
radarEnvFolder.Name = "Environment"

local radarCharFolder = Instance.new("Folder", radarWorld)
radarCharFolder.Name = "Characters"

-- 🆕 SELF MARKER (green ball + green look vector arrow)
local radarSelfFolder = Instance.new("Folder", radarWorld)
radarSelfFolder.Name = "Self"

local selfBall = Instance.new("Part", radarSelfFolder)
selfBall.Name = "SelfBall"
selfBall.Shape = Enum.PartType.Ball
selfBall.Size = Vector3.new(1.8, 1.8, 1.8)
selfBall.Anchored = true
selfBall.CanCollide = false
selfBall.CanTouch = false
selfBall.CanQuery = false
selfBall.Material = Enum.Material.Neon
selfBall.Color = SELF_COLOR
selfBall.Transparency = 0.05
selfBall.CFrame = CFrame.new(0, 2, 0)

local selfLookArrow = Instance.new("Part", radarSelfFolder)
selfLookArrow.Name = "SelfLook"
selfLookArrow.Anchored = true
selfLookArrow.CanCollide = false
selfLookArrow.CanTouch = false
selfLookArrow.CanQuery = false
selfLookArrow.Material = Enum.Material.Neon
selfLookArrow.Color = SELF_COLOR
selfLookArrow.Transparency = 0.2
selfLookArrow.Size = Vector3.new(0.35, 0.35, 7)
selfLookArrow.CFrame = CFrame.new(0, 2, 0)

local radarOverlay = Instance.new("Frame", radarFrame)
radarOverlay.Name = "Overlay"
radarOverlay.Size = UDim2.new(1, 0, 1, 0)
radarOverlay.BackgroundTransparency = 1
radarOverlay.BorderSizePixel = 0
radarOverlay.ZIndex = 10
radarOverlay.ClipsDescendants = true

local radarCenterDot = Instance.new("Frame", radarOverlay)
radarCenterDot.Size = UDim2.new(0, 6, 0, 6); radarCenterDot.Position = UDim2.new(0.5, -3, 0.5, -3)
radarCenterDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255); radarCenterDot.BorderSizePixel = 0
Instance.new("UICorner", radarCenterDot).CornerRadius = UDim.new(1, 0)
radarCenterDot.ZIndex = 6

local radarLookLine = Instance.new("Frame", radarOverlay)
radarLookLine.AnchorPoint = Vector2.new(0.5, 1); radarLookLine.Position = UDim2.new(0.5, 0, 0.5, 0)
radarLookLine.BackgroundColor3 = Color3.fromRGB(160, 32, 240); radarLookLine.BorderSizePixel = 0
radarLookLine.Size = UDim2.new(0, 2, 0, 25); radarLookLine.Visible = false
radarLookLine.ZIndex = 6

-- Range rings (1/3 and 2/3 of the radar radius) + range label
for _, frac in ipairs({0.33, 0.66}) do
	local ring = Instance.new("Frame", radarOverlay)
	ring.Size = UDim2.new(frac, 0, frac, 0)
	ring.AnchorPoint = Vector2.new(0.5, 0.5)
	ring.Position = UDim2.new(0.5, 0, 0.5, 0)
	ring.BackgroundTransparency = 1
	ring.BorderSizePixel = 0
	Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
	local rs = Instance.new("UIStroke", ring)
	rs.Color = Color3.fromRGB(160, 32, 240); rs.Thickness = 1; rs.Transparency = 0.82
	ring.ZIndex = 4
end

local radarRangeLabel = Instance.new("TextLabel", radarOverlay)
radarRangeLabel.Size = UDim2.new(1, -8, 0, 14)
radarRangeLabel.AnchorPoint = Vector2.new(0.5, 1)
radarRangeLabel.Position = UDim2.new(0.5, 0, 1, -4)
radarRangeLabel.BackgroundTransparency = 1
radarRangeLabel.Text = "PLR 800 · OBJ 300 · VIEW 500"
radarRangeLabel.Font = Enum.Font.GothamBold
radarRangeLabel.TextSize = 9
radarRangeLabel.TextColor3 = Color3.fromRGB(205, 165, 255)
radarRangeLabel.TextStrokeTransparency = 0.5
radarRangeLabel.ZIndex = 7

-- 2D: ring marking the loaded area when Load Range < View Dist
local radarLoadRing = Instance.new("Frame", radarOverlay)
radarLoadRing.AnchorPoint = Vector2.new(0.5, 0.5)
radarLoadRing.Position = UDim2.new(0.5, 0, 0.5, 0)
radarLoadRing.BackgroundTransparency = 1
radarLoadRing.BorderSizePixel = 0
radarLoadRing.Size = UDim2.new(0, 0, 0, 0)
radarLoadRing.Visible = false
Instance.new("UICorner", radarLoadRing).CornerRadius = UDim.new(1, 0)
local radarLoadStroke = Instance.new("UIStroke", radarLoadRing)
radarLoadStroke.Color = Color3.fromRGB(190, 140, 255)
radarLoadStroke.Thickness = 1
radarLoadStroke.Transparency = 0.7
radarLoadRing.ZIndex = 4

-- 2D: ring marking the Player Range when it is smaller than the View Dist
local radarPlayerRing = Instance.new("Frame", radarOverlay)
radarPlayerRing.AnchorPoint = Vector2.new(0.5, 0.5)
radarPlayerRing.Position = UDim2.new(0.5, 0, 0.5, 0)
radarPlayerRing.BackgroundTransparency = 1
radarPlayerRing.BorderSizePixel = 0
radarPlayerRing.Size = UDim2.new(0, 0, 0, 0)
radarPlayerRing.Visible = false
Instance.new("UICorner", radarPlayerRing).CornerRadius = UDim.new(1, 0)
do
	local radarPlayerStroke = Instance.new("UIStroke", radarPlayerRing)
	radarPlayerStroke.Color = Color3.fromRGB(90, 230, 160)
	radarPlayerStroke.Thickness = 1
	radarPlayerStroke.Transparency = 0.72
end
radarPlayerRing.ZIndex = 4

-- 2D: small dots for loaded environment objects (Object Load Range)
local radarEnvDotPool = {}
local function getRadarEnvDot(i)
	if not radarEnvDotPool[i] then
		local d = Instance.new("Frame", radarOverlay)
		d.AnchorPoint = Vector2.new(0.5, 0.5)
		d.Size = UDim2.new(0, 4, 0, 4)
		d.BackgroundColor3 = Color3.fromRGB(150, 150, 180)
		d.BackgroundTransparency = 0.2
		d.BorderSizePixel = 0
		Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
		d.ZIndex = 3
		radarEnvDotPool[i] = d
	end
	return radarEnvDotPool[i]
end

local radarDots = {}
local function getRadarDot(index)
	if not radarDots[index] then
		local dot = Instance.new("Frame", radarOverlay)
		dot.Size = UDim2.new(0, 8, 0, 8); dot.AnchorPoint = Vector2.new(0.5, 0.5)
		dot.BackgroundColor3 = Color3.fromRGB(160, 32, 240); dot.BorderSizePixel = 0
		Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
		local ds = Instance.new("UIStroke", dot)
		ds.Color = Color3.fromRGB(12, 12, 18); ds.Thickness = 1.5; ds.Transparency = 0.15
		dot.ZIndex = 5
		radarDots[index] = { obj = dot }
	end
	return radarDots[index]
end

local radarEspPool = {}
local function getRadarEspTag(i)
	if not radarEspPool[i] then
		local frame = Instance.new("Frame", radarOverlay)
		frame.BackgroundTransparency = 1
		frame.Size = UDim2.new(0, 170, 0, 12)
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.ZIndex = 12

		-- soft glow halo behind the dot (far players stay visible)
		local glow = Instance.new("Frame", frame)
		glow.Size = UDim2.new(0, 20, 0, 20)
		glow.AnchorPoint = Vector2.new(0.5, 0.5)
		glow.Position = UDim2.new(0.5, 0, 0.5, 0)
		glow.BackgroundColor3 = Color3.fromRGB(160, 32, 240)
		glow.BackgroundTransparency = 0.7
		glow.BorderSizePixel = 0
		Instance.new("UICorner", glow).CornerRadius = UDim.new(1, 0)
		glow.ZIndex = 12

		local dot = Instance.new("Frame", frame)
		dot.Size = UDim2.new(0, 10, 0, 10)
		dot.AnchorPoint = Vector2.new(0.5, 0.5)
		dot.Position = UDim2.new(0.5, 0, 0.5, 0)
		dot.BackgroundColor3 = Color3.fromRGB(160, 32, 240)
		dot.BorderSizePixel = 0
		Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
		local ds = Instance.new("UIStroke", dot)
		ds.Color = Color3.new(1, 1, 1); ds.Thickness = 1.2; ds.Transparency = 0.35
		dot.ZIndex = 13

		local lbl = Instance.new("TextLabel", frame)
		lbl.Size = UDim2.new(1, 0, 0, 12)
		lbl.Position = UDim2.new(0, 0, 0, 12)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 10
		lbl.TextStrokeTransparency = 0
		lbl.TextColor3 = Color3.new(1, 1, 1)
		lbl.TextXAlignment = Enum.TextXAlignment.Center
		lbl.ZIndex = 13

		radarEspPool[i] = { frame = frame, dot = dot, glow = glow, label = lbl }
	end
	return radarEspPool[i]
end

local envPartMap = {}
local envQueue = {}
local envQueueIndex = 1
local env2DPoints = {}
local envScanBusy = false
local envScanLast = 0
local envScanLastOrigin = Vector3.new(1e9, 1e9, 1e9)
local envScanLastRadius = 0
local envScanLastMode = ""
local envLastLpPos = Vector3.new(1e9, 1e9, 1e9)
local char3DCache = {}
local radar3DPendingChars = {}
local radarAcc = 0
local RADAR_INTERVAL = 1 / 30

local function getRelPath(root, obj)
	local path = {}
	local cur = obj
	while cur and cur ~= root do
		table.insert(path, 1, cur.Name)
		cur = cur.Parent
	end
	return table.concat(path, "/")
end

local function safeClonePart(part)
	local clone = part:Clone()
	if clone then return clone end
	local proxy
	if part:IsA("MeshPart") then
		proxy = Instance.new("MeshPart")
		proxy.MeshId = part.MeshId
		proxy.TextureID = part.TextureID
	else
		proxy = Instance.new("Part")
	end
	proxy.Size = part.Size
	proxy.Color = part.Color
	proxy.Material = part.Material
	proxy.Transparency = part.Transparency
	proxy.Shape = part.Shape
	proxy.Reflectance = part.Reflectance
	return proxy
end

local function stripClone(root)
	local toRemove = {}
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("ModuleScript") or
		   d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") or
		   d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") or
		   d:IsA("Sound") or d:IsA("PointLight") or d:IsA("SpotLight") or
		   d:IsA("SurfaceLight") or d:IsA("BillboardGui") or d:IsA("SurfaceGui") or
		   d:IsA("ProximityPrompt") or d:IsA("ClickDetector") or
		   d:IsA("Highlight") or d:IsA("SelectionBox") or d:IsA("ForceField") or
		   d:IsA("JointInstance") or d:IsA("Motor6D") or d:IsA("Weld") or d:IsA("WeldConstraint") then
			table.insert(toRemove, d)
		end
	end
	for _, d in ipairs(toRemove) do
		if d and d.Parent then d:Destroy() end
	end
end

local function scanRadarEnvironment(origin, loadRadius, cloneMode)
	-- let the current frame finish before the heavy query + loop (no hitch in RenderStepped)
	task.wait()
	local scanR = loadRadius * 1.25
	local params = OverlapParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {lp.Character, Workspace.CurrentCamera, espFolder, worldFolder}

	if not cloneMode then
		-- 2D radar: only collect positions (cheap, no 3D clones)
		envQueue = {}; envQueueIndex = 1
		for orig, clone in pairs(envPartMap) do
			if clone and clone.Parent then clone:Destroy() end
			envPartMap[orig] = nil
		end
	end

	local parts = Workspace:GetPartBoundsInRadius(origin, scanR, params)
	local targetSet = {}
	for _, t in ipairs(cachedTargets) do
		targetSet[t.char] = true
	end

	local keepR = loadRadius * 1.2
	local candidates = {}
	local seen = {}
	local processed = 0
	for _, part in ipairs(parts) do
		processed = processed + 1
		if processed % 1500 == 0 then task.wait() end
		if part and part:IsA("BasePart") and not seen[part] then
			local belongs = false
			local anc = part:FindFirstAncestorOfClass("Model")
			if anc then
				if anc == lp.Character or targetSet[anc] then
					belongs = true
				elseif anc:FindFirstChildOfClass("Humanoid") then
					belongs = true
				end
			end
			if not belongs and part.Transparency < 0.96 then
				local d = (part.Position - origin).Magnitude
				if d <= keepR then
					seen[part] = true
					table.insert(candidates, { part = part, dist = d })
				end
			end
		end
	end

	table.sort(candidates, function(a, b) return a.dist < b.dist end)

	-- Object Load Range = how many environment parts get loaded around the player
	local maxParts = math.clamp(math.floor(loadRadius * 0.55), 90, 320)

	if not cloneMode then
		local pts = {}
		local n = math.min(#candidates, math.min(maxParts, 140))
		for i = 1, n do pts[i] = candidates[i].part.Position end
		env2DPoints = pts
		return
	end
	env2DPoints = {}

	local topSet = {}
	local queue = {}
	for i = 1, math.min(#candidates, maxParts) do
		local p = candidates[i].part
		topSet[p] = true
		if not envPartMap[p] then
			queue[#queue + 1] = p
		end
	end

	-- unload parts that left the load range / dropped out of the budget
	for orig, clone in pairs(envPartMap) do
		if not orig.Parent or not topSet[orig] then
			if clone and clone.Parent then clone:Destroy() end
			envPartMap[orig] = nil
		end
	end

	envQueue = queue
	envQueueIndex = 1
end

-- incremental clone loader: only a few parts per frame (no hitching)
local function processRadarCloneQueue(origin, loadRadius)
	if State.RadarMode ~= "3D" then return end
	if envQueueIndex > #envQueue then return end
	local t0 = os.clock()
	local done = 0
	local keepR = loadRadius * 1.2
	while envQueueIndex <= #envQueue and done < 6 do
		local p = envQueue[envQueueIndex]
		envQueueIndex = envQueueIndex + 1
		done = done + 1
		if p and p.Parent and not envPartMap[p] and (p.Position - origin).Magnitude <= keepR then
			local clone = safeClonePart(p)
			if clone then
				stripClone(clone)
				clone.Anchored = true
				clone.CanCollide = false
				clone.CanTouch = false
				clone.CanQuery = false
				clone.Massless = true
				clone.LocalTransparencyModifier = 0
				clone.CFrame = p.CFrame - origin
				clone.Parent = radarEnvFolder
				envPartMap[p] = clone
			end
		end
		if os.clock() - t0 > 0.0025 then break end
	end
end

local function buildChar3D(t)
	local origChar = t.char
	local clone = origChar:Clone()
	if not clone then
		clone = Instance.new("Model")
		clone.Name = origChar.Name
		for _, p in ipairs(origChar:GetDescendants()) do
			if p:IsA("BasePart") then
				local pc = safeClonePart(p)
				if pc then
					stripClone(pc)
					pc.Name = getRelPath(origChar, p)
					pc.Anchored = true
					pc.CanCollide = false
					pc.CanTouch = false
					pc.CanQuery = false
					pc.Parent = clone
				end
			end
		end
	else
		stripClone(clone)
		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("BasePart") then
				d.Anchored = true
				d.CanCollide = false
				d.CanTouch = false
				d.CanQuery = false
				d.Massless = true
				d.LocalTransparencyModifier = 0
			end
		end
	end
	clone.Parent = radarCharFolder

	local origPartsByPath = {}
	for _, d in ipairs(origChar:GetDescendants()) do
		if d:IsA("BasePart") then
			origPartsByPath[getRelPath(origChar, d)] = d
		end
	end

	local pairsList = {}
	for _, d in ipairs(clone:GetDescendants()) do
		if d:IsA("BasePart") then
			local path = getRelPath(clone, d)
			local orig = origPartsByPath[path]
			if orig then
				table.insert(pairsList, { orig = orig, clone = d })
			end
		end
	end

	local relColor0 = REL_COLORS[getTargetRelation(t)] or REL_COLORS.Neutral

	local ring = Instance.new("Part", radarCharFolder)
	ring.Shape = Enum.PartType.Ball
	ring.Size = Vector3.new(6, 0.25, 6)
	ring.Anchored = true
	ring.CanCollide = false
	ring.CanTouch = false
	ring.CanQuery = false
	ring.Material = Enum.Material.Neon
	ring.Transparency = 0.3
	ring.Color = relColor0

	-- 🆕 LOOK VECTOR ARROW for this player
	local lookPart = Instance.new("Part", radarCharFolder)
	lookPart.Name = "Look_" .. t.name
	lookPart.Anchored = true
	lookPart.CanCollide = false
	lookPart.CanTouch = false
	lookPart.CanQuery = false
	lookPart.Material = Enum.Material.Neon
	lookPart.Transparency = 0.2
	lookPart.Size = Vector3.new(0.3, 0.3, 6)
	lookPart.Color = relColor0
	lookPart.CFrame = CFrame.new(0, -10000, 0)

	-- 🆕 BEACON: neon pin above the player so 3D players are easy to spot
	local beacon = Instance.new("Part", radarCharFolder)
	beacon.Name = "Beacon_" .. t.name
	beacon.Anchored = true
	beacon.CanCollide = false
	beacon.CanTouch = false
	beacon.CanQuery = false
	beacon.Material = Enum.Material.Neon
	beacon.Transparency = 0.12
	beacon.Size = Vector3.new(0.4, 10, 0.4)
	beacon.Color = relColor0
	beacon.CFrame = CFrame.new(0, -10000, 0)

	char3DCache[origChar] = {
		clone = clone,
		origChar = origChar,
		target = t,
		parts = pairsList,
		ring = ring,
		lookPart = lookPart,
		beacon = beacon,
	}
end

local espBoxes = {}
local espBills = {}

local freecamActive = false
local freecamCFrame = CFrame.new()

-- ============================================================
-- AIMBOT LOOP
-- ============================================================
RunService:BindToRenderStep("IsabelleAimbotCamera", Enum.RenderPriority.Camera.Value + 1, function(dt)
	if State.Freecam then return end
	local aimActive = false
	if State.Aimbot then
		if State.AimbotMode == "Always" then aimActive = true
		elseif State.AimbotMode == "Toggle" then aimActive = State.aimToggled
		else
			local kc = State.LockKey and Enum.KeyCode[State.LockKey]
			if kc then aimActive = UIS:IsKeyDown(kc) end
		end
	end
	if aimActive then
		local cam = Workspace.CurrentCamera
		if cam then
			local vp = cam.ViewportSize; local cx, cy = vp.X * 0.5, vp.Y * 0.5
			local fovPx = math.huge
			if State.UseFOV then fovPx = (State.FOVRadius or 30) * 4.5 end
			local targets = cachedTargets
			local best = nil; local bestDist = math.huge
			for _, t in ipairs(targets) do
				if not isTargetFriend(t) then
					local tp = getAimPart(t.char)
					if tp then
						local dist = (tp.Position - cam.CFrame.Position).Magnitude
						local screen = cam:WorldToViewportPoint(tp.Position)
						local minZ = dist < 20 and -10 or 0
						if screen.Z > minZ then
							local dx = screen.X - cx; local dy = screen.Y - cy
							local pd = math.sqrt(dx*dx + dy*dy)
							if (pd < fovPx or dist < 20) and dist < bestDist and dist <= (State.AimRange or 1000) then
								bestDist = dist; best = tp
							end
						end
					end
				end
			end
			if best then
				local aimPos = best.Position; local curPos = cam.CFrame.Position
				local alpha = 1
				if State.Smoothing then alpha = math.clamp((1 - (State.SmoothX or 5)/100) * 0.5, 0.03, 1) end
				local desired = (aimPos - curPos).Unit
				local blended = cam.CFrame.LookVector:Lerp(desired, alpha)
				if blended.Magnitude > 0.001 then
					cam.CFrame = CFrame.lookAt(curPos, curPos + blended.Unit)
				end
			end
		end
	end
end)

-- ============================================================
-- WORLD ESP SCAN
-- ============================================================
local activeWorldESP = {}
local lastScan = 0

local function scanEnvironment()
	local myChar = lp.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return end
	local radius = State.WorldRange or 400
	local origin = myChar.HumanoidRootPart.Position
	local params = OverlapParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {myChar, Workspace.CurrentCamera, espFolder, worldFolder}
	local parts = Workspace:GetPartBoundsInRadius(origin, radius, params)
	local uniqueModels = {}
	for _, part in ipairs(parts) do
		local model = part:FindFirstAncestorOfClass("Model") or part
		if not uniqueModels[model] and model ~= myChar then uniqueModels[model] = true end
	end
	for model in pairs(uniqueModels) do
		local name = model.Name:lower()
		local typeName = nil; local color = Color3.new(1,1,1)
		local isTool = model:IsA("Tool")
		if State.WeaponGroundESP and isTool then typeName = "WeaponG"; color = Color3.fromRGB(255,165,0) end
		local hasPrompt = model:FindFirstChildWhichIsA("ProximityPrompt", true) or model:FindFirstChildWhichIsA("ClickDetector", true)
		local isBoxName = name:find("crate") or name:find("chest") or name:find("box") or name:find("wooden") or name:find("container")
		if State.ContainerESP and (hasPrompt or isBoxName) then typeName = "Container"; color = Color3.fromRGB(255,215,0) end
		local isLootName = name:find("loot") or name:find("item") or name:find("bag") or name:find("c4") or name:find("explosive") or name:find("med") or name:find("ammo") or name:find("grenade")
		local isPickup = false
		if hasPrompt then
			local prompt = model:FindFirstChildWhichIsA("ProximityPrompt", true)
			if prompt then
				local action = (prompt.ActionText or ""):lower()
				if action:find("pick") or action:find("take") or action:find("grab") then isPickup = true end
			end
		end
		local isDroppedTool = isTool and not State.WeaponGroundESP
		if State.LootESP and (isLootName or isPickup or isDroppedTool) and not typeName then
			typeName = "Loot"; color = Color3.fromRGB(0,255,255)
		end
		local hum = model:FindFirstChildOfClass("Humanoid")
		local isCorpse = (hum and hum.Health <= 0) or name:find("bodybag") or name:find("dead") or name:find("corpse")
		if not typeName and State.CorpseESP and isCorpse then typeName = "Corpse"; color = Color3.fromRGB(150,150,150) end
		local isResource = false
		if State.ResourceESP then
			if hasPrompt then
				local prompt = model:FindFirstChildWhichIsA("ProximityPrompt", true)
				if prompt then
					local action = (prompt.ActionText or ""):lower()
					if action:find("chop") or action:find("mine") or action:find("harvest") or action:find("collect") or action:find("gather") then isResource = true end
				end
			end
			if not isResource and not isBoxName then
				if name:find("tree") or name:find("rock") or name:find("ore") or name:find("node") then isResource = true end
			end
		end
		if not typeName and isResource then typeName = "Resource"; color = Color3.fromRGB(0,255,0) end
		if not typeName and State.SupplyDropESP and (name:find("airdrop") or name:find("supply") or name:find("drop") or name:find("carepackage")) then
			typeName = "Supply"; color = Color3.fromRGB(255,0,0)
		end
		if not typeName and State.CustomFilter ~= "" and name:find(State.CustomFilter:lower()) then
			typeName = "Custom"; color = Color3.fromRGB(255,255,255)
		end
		if typeName then
			local espID = typeName .. "_" .. tostring(model:GetDebugId())
			if not activeWorldESP[espID] then
				local hl = Instance.new("Highlight", worldFolder)
				hl.Name = "HL_" .. espID; hl.Adornee = model
				hl.FillColor = color; hl.OutlineColor = color
				hl.FillTransparency = 0.5; hl.OutlineTransparency = 0
				local bb = Instance.new("BillboardGui", worldFolder)
				bb.Name = "BB_" .. espID; bb.Adornee = model
				bb.Size = UDim2.new(0, 200, 0, 50); bb.AlwaysOnTop = true
				bb.StudsOffset = Vector3.new(0, 2, 0)
				local tl = Instance.new("TextLabel", bb)
				tl.Name = "TextLabel"; tl.Size = UDim2.new(1,0,1,0)
				tl.BackgroundTransparency = 1; tl.TextColor3 = color
				tl.TextStrokeTransparency = 0; tl.Font = Enum.Font.GothamBold
				tl.TextSize = 12; tl.Text = model.Name
				activeWorldESP[espID] = { hl = hl, bb = bb, model = model, seen = true }
			else activeWorldESP[espID].seen = true end
		end
	end
	for espID, data in pairs(activeWorldESP) do
		if not data.seen or not data.model or not data.model.Parent then
			if data.hl then data.hl:Destroy() end
			if data.bb then data.bb:Destroy() end
			activeWorldESP[espID] = nil
		else
			local dist = (data.model:GetPivot().Position - origin).Magnitude
			local tl = data.bb:FindFirstChild("TextLabel")
			if tl then tl.Text = data.model.Name .. " [" .. math.floor(dist) .. "m]" end
			data.seen = false
		end
	end
end

-- ============================================================
-- MAIN LOOP
-- ============================================================
RunService.RenderStepped:Connect(function(dt)
	for _, child in ipairs(worldFolder:GetChildren()) do
		local name = child.Name
		if name:find("Container") and not State.ContainerESP then child:Destroy()
		elseif name:find("WeaponG") and not State.WeaponGroundESP then child:Destroy()
		elseif name:find("Loot") and not State.LootESP then child:Destroy()
		elseif name:find("Corpse") and not State.CorpseESP then child:Destroy()
		elseif name:find("Resource") and not State.ResourceESP then child:Destroy()
		elseif name:find("Supply") and not State.SupplyDropESP then child:Destroy()
		elseif name:find("Custom") and State.CustomFilter == "" then child:Destroy() end
	end

	if State.Freecam then
		if not freecamActive then
			freecamActive = true
			freecamCFrame = Workspace.CurrentCamera.CFrame
		end
		local cam = Workspace.CurrentCamera
		if cam.CameraType ~= Enum.CameraType.Scriptable then cam.CameraType = Enum.CameraType.Scriptable end
		if UIS.MouseBehavior ~= Enum.MouseBehavior.LockCenter then UIS.MouseBehavior = Enum.MouseBehavior.LockCenter end
		local delta = UIS:GetMouseDelta()
		if delta.Magnitude > 0 and not UIS:GetFocusedTextBox() then
			local sens = (State.FreecamSens or 0.5) * 0.004
			local yaw = math.rad(-delta.X * sens); local pitch = math.rad(-delta.Y * sens)
			local pos = freecamCFrame.Position; local look = freecamCFrame.LookVector
			local worldUp = Vector3.new(0, 1, 0)
			local newLook = (CFrame.fromAxisAngle(worldUp, yaw) * look).Unit
			local right = newLook:Cross(worldUp).Unit
			newLook = (CFrame.fromAxisAngle(right, pitch) * newLook).Unit
			freecamCFrame = CFrame.lookAt(pos, pos + newLook)
		end
		local moveDir = Vector3.zero
		if not UIS:GetFocusedTextBox() then
			local forward = freecamCFrame.LookVector; local right = freecamCFrame.RightVector
			if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + forward end
			if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - forward end
			if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - right end
			if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + right end
			if UIS:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0,1,0) end
			if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir = moveDir - Vector3.new(0,1,0) end
		end
		local moveSpeed = UIS:IsKeyDown(Enum.KeyCode.LeftShift) and 100 or 50
		if moveDir.Magnitude > 0 then freecamCFrame = freecamCFrame + moveDir.Unit * (moveSpeed * dt) end
		cam.CFrame = freecamCFrame
	else
		if freecamActive then
			freecamActive = false
			local cam = Workspace.CurrentCamera
			cam.CameraType = Enum.CameraType.Custom
			UIS.MouseBehavior = Enum.MouseBehavior.Default
		end
	end

	-- First Person FOV
	do
		local cam = Workspace.CurrentCamera
		if cam then
			local isFirstPerson = false
			if lp.Character then
				local head = lp.Character:FindFirstChild("Head")
				if head then
					local dist = (cam.CFrame.Position - head.Position).Magnitude
					if dist < 1.5 then isFirstPerson = true end
				end
			end
			if State.FOVChanger and isFirstPerson and not State.Freecam then
				cam.FieldOfView = math.clamp(State.FOVValue or 70, 40, 150)
			else
				cam.FieldOfView = ORIGINAL_FOV
			end
		end
	end

	if State.Speed and lp.Character and lp.Character:FindFirstChild("Humanoid") then
		lp.Character.Humanoid.WalkSpeed = State.SpeedValue or 24
	end
	if State.Noclip and lp.Character then
		for _, part in ipairs(lp.Character:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end
	if State.Fly and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
		local hrp = lp.Character.HumanoidRootPart; local cam = Workspace.CurrentCamera
		local dir = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0,1,0) end
		hrp.Velocity = dir.Magnitude > 0 and dir.Unit * 50 or Vector3.zero
	end

	-- FOV fixed
	if State.ShowFOV and not State.Freecam then
		local vp = Workspace.CurrentCamera.ViewportSize
		local pxRadius = (State.FOVRadius or 30) * 4.5
		fovCircle.Size = UDim2.new(0, pxRadius * 2, 0, pxRadius * 2)
		fovCircle.Visible = true
	else fovCircle.Visible = false end

	if os.clock() - lastScan > 1.5 then
		lastScan = os.clock()
		task.spawn(scanEnvironment)
	end

	-- PLAYER ESP
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local targets = cachedTargets
	local activeChars = {}
	local vp = cam.ViewportSize
	local lpr = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	local origin = lpr and lpr.Position or cam.CFrame.Position

	for _, t in ipairs(targets) do
		activeChars[t.char] = true
		local targetColor = REL_COLORS[getTargetRelation(t)] or REL_COLORS.Neutral
		local distToTarget = (t.hrp.Position - origin).Magnitude
		local inRange = distToTarget <= (State.ESPRange or 800)

		if State.ESPBox and inRange then
			local inst = espBoxes[t.char]
			if not inst or not inst.Parent then
				inst = Instance.new("Part", espFolder)
				inst.Name = "Box_" .. t.name; inst.Anchored = true; inst.CanCollide = false
				inst.Transparency = 0.75; inst.Material = Enum.Material.Neon
				espBoxes[t.char] = inst
			end
			inst.Color = targetColor
			local head = t.char:FindFirstChild("Head"); local root = t.hrp
			if head and root then
				local h = math.max(4, (head.Position - root.Position).Magnitude + 2)
				local mid = (head.Position + root.Position) / 2
				inst.Size = Vector3.new(2.5, h, 2.5); inst.CFrame = CFrame.new(mid)
			else
				inst.Size = Vector3.new(2.5, 5, 2.5); inst.CFrame = root.CFrame
			end
		elseif espBoxes[t.char] then
			espBoxes[t.char]:Destroy(); espBoxes[t.char] = nil
		end

		if (State.ESPName or State.ESPHealth or State.ESPDistance) and inRange then
			local bb = espBills[t.char]
			if bb and not bb.Parent then bb = nil end
			if not bb then
				bb = Instance.new("BillboardGui", t.hrp); bb.Name = "Billboard"
				bb.Size = UDim2.new(0,200,0,50); bb.AlwaysOnTop = true; bb.StudsOffset = Vector3.new(0, 3, 0)
				local tl = Instance.new("TextLabel", bb); tl.Name = "Text"
				tl.Size = UDim2.new(1,0,1,0); tl.BackgroundTransparency = 1
				tl.Font = Enum.Font.Gotham; tl.TextSize = 14
				tl.TextXAlignment = Enum.TextXAlignment.Center; tl.TextStrokeTransparency = 0.3
				espBills[t.char] = bb
			end
			local tl = bb:FindFirstChild("Text")
			if tl then
				tl.TextColor3 = targetColor
				local parts = {}
				if State.ESPName then parts[#parts+1] = t.name end
				local hum = t.char:FindFirstChildOfClass("Humanoid")
				if State.ESPHealth and hum then parts[#parts+1] = "HP " .. math.floor(hum.Health) end
				if State.ESPDistance then parts[#parts+1] = "D " .. math.floor(distToTarget) end
				tl.Text = table.concat(parts, "  |  ")
			end
		elseif espBills[t.char] then
			espBills[t.char]:Destroy(); espBills[t.char] = nil
		end

		if State.ESPTracer and inRange then
			local line = traceLines[t.char]
			if not line then line = CreateLine(targetColor); traceLines[t.char] = line end
			local head = t.char:FindFirstChild("Head")
			local targetPos = head and head.Position or t.hrp.Position
			local s, on = cam:WorldToViewportPoint(targetPos)
			if on and s.Z > 0 then
				UpdateLine(line, Vector2.new(vp.X * 0.5, vp.Y), Vector2.new(s.X, s.Y), true, targetColor)
			else UpdateLine(line, Vector2.zero, Vector2.zero, false, targetColor) end
		elseif traceLines[t.char] then
			DestroyLine(traceLines[t.char]); traceLines[t.char] = nil
		end

		if State.ESPSkeleton and inRange then
			local isR15 = t.char:FindFirstChild("UpperTorso") ~= nil
			local connections = isR15 and R15_Connections or R6_Connections
			local lines = skelLines[t.char]
			if not lines then
				lines = {}
				for i = 1, #connections do lines[i] = CreateLine(targetColor, 2.5) end
				skelLines[t.char] = lines
			end
			for i = 1, #connections do
				local p1 = t.char:FindFirstChild(connections[i][1])
				local p2 = t.char:FindFirstChild(connections[i][2])
				if p1 and p2 and lines[i] then
					local s1, on1 = cam:WorldToViewportPoint(p1.Position)
					local s2, on2 = cam:WorldToViewportPoint(p2.Position)
					if on1 and on2 and s1.Z > 0 and s2.Z > 0 then
						UpdateLine(lines[i], Vector2.new(s1.X, s1.Y), Vector2.new(s2.X, s2.Y), true, targetColor)
					else UpdateLine(lines[i], Vector2.zero, Vector2.zero, false, targetColor) end
				elseif lines[i] then UpdateLine(lines[i], Vector2.zero, Vector2.zero, false, targetColor) end
			end
		elseif skelLines[t.char] then
			for _, l in ipairs(skelLines[t.char]) do DestroyLine(l) end
			skelLines[t.char] = nil
		end

		if State.TargetLookVector and inRange then
			local head = t.char:FindFirstChild("Head")
			if head then
				local line = targetLookLines[t.char]
				if not line then line = CreateLine(targetColor); targetLookLines[t.char] = line end
				local startPos = head.Position
				local endPos = startPos + head.CFrame.LookVector * 10
				local s1, on1 = cam:WorldToViewportPoint(startPos)
				local s2, on2 = cam:WorldToViewportPoint(endPos)
				if on1 and on2 and s1.Z > 0 and s2.Z > 0 then
					UpdateLine(line, Vector2.new(s1.X, s1.Y), Vector2.new(s2.X, s2.Y), true, targetColor)
				else UpdateLine(line, Vector2.zero, Vector2.zero, false, targetColor) end
			end
		elseif targetLookLines[t.char] then
			DestroyLine(targetLookLines[t.char]); targetLookLines[t.char] = nil
		end

		local hl = t.char:FindFirstChild("IsabelleHighlight")
		if (State.Chams or State.Glow) and inRange then
			if not hl then hl = Instance.new("Highlight", t.char); hl.Name = "IsabelleHighlight"; hl.FillTransparency = 0.6 end
			if State.Chams and State.Glow then hl.FillColor = Color3.fromRGB(255,0,255); hl.OutlineColor = Color3.fromRGB(255,0,255)
			elseif State.Chams then hl.FillColor = targetColor; hl.OutlineColor = targetColor
			else hl.FillColor = Color3.fromRGB(255,255,0); hl.OutlineColor = Color3.fromRGB(255,255,0) end
		elseif hl then hl:Destroy() end
	end

	for char, inst in pairs(espBoxes) do if not activeChars[char] then pcall(function() inst:Destroy() end) espBoxes[char] = nil end end
	for char, bb in pairs(espBills) do if not activeChars[char] then pcall(function() bb:Destroy() end) espBills[char] = nil end end
	for char, line in pairs(targetLookLines) do if not activeChars[char] then DestroyLine(line) targetLookLines[char] = nil end end
	for char, line in pairs(traceLines) do if not activeChars[char] then DestroyLine(line) traceLines[char] = nil end end
	for char, lines in pairs(skelLines) do
		if not activeChars[char] then
			for _, l in ipairs(lines) do DestroyLine(l) end
			skelLines[char] = nil
		end
	end

	-- ============================================================
	-- RADAR (2D / 3D)
	--   Radar Range  = LOAD radius for objects (2D dots + 3D clones)
	--   Player Range = how far players are shown (rim-clamped beyond view)
	--   View Dist    = visible radius / zoom (2D rim radius, 3D camera fit)
	-- ============================================================
	if State.Radar and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
		radarFrame.Visible = true
		local rSize = math.clamp(State.RadarSize or 180, 100, 300)
		radarFrame.Size = UDim2.new(0, rSize, 0, rSize)
		radarFrame.Position = UDim2.new(1, -rSize - 20, 0, 92)

		local lpPos = lp.Character.HumanoidRootPart.Position
		local viewRadius = math.clamp(State.RadarViewDist or 500, 50, 1000)
		local radarRange = math.clamp(State.RadarRange or 300, 50, 1000)
		local playerRange = math.clamp(State.RadarPlayerRange or 800, 50, 2000)
		-- objects are never loaded further than what the zoom can show
		local loadRadius = math.min(radarRange, viewRadius)
		local sizeMul = math.clamp((State.RadarPlayerSize or 160) / 100, 0.5, 4)
		local dotMul = math.clamp((State.RadarDotSize or 100) / 100, 0.6, 2.5)

		-- smooth incremental loading of environment objects in 3D
		processRadarCloneQueue(lpPos, loadRadius)

		-- radar logic runs at 30 Hz (keeps UI smooth, no lag)
		radarAcc = radarAcc + math.min(dt, 0.1)
		if radarAcc >= RADAR_INTERVAL then
			radarAcc = radarAcc - RADAR_INTERVAL
			if radarAcc > RADAR_INTERVAL then radarAcc = 0 end

			local actualSize = radarFrame.AbsoluteSize.X
			if actualSize <= 0 then actualSize = rSize end
			local centerOffset = actualSize / 2
			local maxDotRadius = centerOffset - 3
			local lpLook = cam.CFrame.LookVector
			local lookX, lookZ = lpLook.X, lpLook.Z
			local mag = math.sqrt(lookX*lookX + lookZ*lookZ)
			if mag < 0.001 then lookX, lookZ = 0, -1 else lookX, lookZ = lookX/mag, lookZ/mag end

			radarRangeLabel.Text = ("PLR %d · OBJ %d · VIEW %d"):format(math.floor(playerRange + 0.5), math.floor(loadRadius + 0.5), math.floor(viewRadius + 0.5))
			local radarTargets = cachedTargets
			local is3D = (State.RadarMode == "3D")

			-- environment scan follows the LOAD radius in BOTH modes (auto re-scan on mode/range/move)
			local nowT = os.clock()
			local envInterval = loadRadius > 700 and 2.5 or (loadRadius > 400 and 1.5 or 1.0)
			local radiusDiff = math.abs(loadRadius - envScanLastRadius)
			if (not envScanBusy) and (envScanLastMode ~= State.RadarMode or radiusDiff > math.max(8, loadRadius * 0.04) or nowT - envScanLast > envInterval or (lpPos - envScanLastOrigin).Magnitude > 60) then
				envScanBusy = true
				envScanLast = nowT
				envScanLastOrigin = lpPos
				envScanLastRadius = loadRadius
				envScanLastMode = State.RadarMode
				local org = lpPos
				local lr = loadRadius
				local cloneMode = is3D
				task.spawn(function()
					pcall(scanRadarEnvironment, org, lr, cloneMode)
					envScanBusy = false
				end)
			end

			if is3D then
				radarVp.Visible = true
				radarLookLine.Visible = false
				radarCenterDot.Visible = false
				radarLoadRing.Visible = false
				radarPlayerRing.Visible = false
				for i = 1, #radarDots do radarDots[i].obj.Visible = false end
				for i = 1, #radarEnvDotPool do radarEnvDotPool[i].Visible = false end
				for _, tag in ipairs(radarEspPool) do tag.frame.Visible = false end

				-- SIDE/CHASE CAM: View Dist fits a circle of radius viewRadius into the frame
				local horiz = Vector3.new(lookX, 0, lookZ)
				if horiz.Magnitude < 0.01 then horiz = Vector3.new(0, 0, -1) end
				horiz = horiz.Unit

				local camFov = 80
				radarCam.FieldOfView = camFov
				local camDir = (-horiz + Vector3.new(0, 0.55, 0)).Unit
				local fitDist = viewRadius / math.tan(math.rad(camFov * 0.5))
				radarCam.CFrame = CFrame.lookAt(camDir * fitDist, Vector3.new(0, 2, 0), Vector3.new(0, 1, 0))
				-- world studs per radar pixel at the player plane (for fixed-size 3D markers)
				local studPerPx = (2 * viewRadius) / actualSize

				-- sync loaded env clones only when the player actually moved
				if (lpPos - envLastLpPos).Magnitude > 0.02 then
					envLastLpPos = lpPos
					for orig, clone in pairs(envPartMap) do
						if orig and orig.Parent and clone and clone.Parent then
							clone.CFrame = orig.CFrame - lpPos
						end
					end
				end

				-- SELF MARKER (fixed pixel size: stays visible at any zoom)
				local selfBallSize = 9 * studPerPx
				local selfY = 2 + selfBallSize * 0.5
				selfBall.Size = Vector3.new(selfBallSize, selfBallSize, selfBallSize)
				selfBall.CFrame = CFrame.new(0, selfY, 0)
				selfBall.Color = SELF_COLOR
				selfBall.Transparency = 0.05

				local selfLookDir = horiz
				if lp.Character then
					local lhrp = lp.Character:FindFirstChild("HumanoidRootPart")
					if lhrp then
						local lv = lhrp.CFrame.LookVector
						lv = Vector3.new(lv.X, 0, lv.Z)
						if lv.Magnitude > 0.01 then selfLookDir = lv.Unit end
					end
				end
				local selfLookLen = 26 * studPerPx
				local selfBase = Vector3.new(0, selfY, 0)
				local selfCenter = selfBase + selfLookDir * (selfLookLen / 2)
				selfLookArrow.Size = Vector3.new(4 * studPerPx, 4 * studPerPx, selfLookLen)
				selfLookArrow.CFrame = CFrame.lookAt(selfCenter, selfCenter + selfLookDir)
				selfLookArrow.Color = SELF_COLOR
				selfLookArrow.Transparency = 0.2

				-- characters (3D clones) load within Player Range, capped by the visible zoom
				local visualPlayerRadius = math.min(playerRange, viewRadius)
				local activeSet = {}
				for _, t in ipairs(radarTargets) do
					local dist = (t.hrp.Position - lpPos).Magnitude
					if dist <= visualPlayerRadius then
						activeSet[t.char] = true
						local entry = char3DCache[t.char]
						if not entry and not radar3DPendingChars[t.char] then
							radar3DPendingChars[t.char] = true
							local ref = t
							task.spawn(function()
								pcall(buildChar3D, ref)
								radar3DPendingChars[ref.char] = nil
							end)
						elseif entry then
							entry.target = t
							local relColor = REL_COLORS[getTargetRelation(t)] or REL_COLORS.Neutral
							if entry.ring and entry.ring.Parent then
								-- ring keeps a fixed screen size (scaled by Player Size slider)
								local ringSize = 14 * studPerPx * sizeMul
								entry.ring.Size = Vector3.new(ringSize, math.max(0.25, 1.4 * studPerPx * sizeMul), ringSize)
								entry.ring.Color = relColor
								entry.ring.CFrame = CFrame.new(t.hrp.Position - Vector3.new(0, 2.9, 0) - lpPos)
							end
							if entry.beacon and entry.beacon.Parent then
								local bh = 26 * studPerPx * sizeMul
								local bt = math.max(0.18, 2.2 * studPerPx * sizeMul)
								entry.beacon.Size = Vector3.new(bt, bh, bt)
								entry.beacon.CFrame = CFrame.new(t.hrp.Position - lpPos + Vector3.new(0, 4.2 + bh * 0.5, 0))
								entry.beacon.Color = relColor
							end
							for _, pair in ipairs(entry.parts) do
								if pair.orig and pair.orig.Parent and pair.clone and pair.clone.Parent then
									pair.clone.CFrame = pair.orig.CFrame - lpPos
								end
							end

							if entry.lookPart and entry.lookPart.Parent then
								local hlv = t.hrp.CFrame.LookVector
								hlv = Vector3.new(hlv.X, 0, hlv.Z)
								if hlv.Magnitude > 0.01 then
									hlv = hlv.Unit
									local lookLen = 16 * studPerPx * sizeMul
									local thick = math.max(0.18, 2.6 * studPerPx * sizeMul)
									local lookBase = t.hrp.Position - lpPos + Vector3.new(0, 2, 0)
									local lookCenter = lookBase + hlv * (lookLen / 2)
									entry.lookPart.Size = Vector3.new(thick, thick, lookLen)
									entry.lookPart.CFrame = CFrame.lookAt(lookCenter, lookCenter + hlv)
									entry.lookPart.Color = relColor
									entry.lookPart.Transparency = 0.2
								else
									entry.lookPart.CFrame = CFrame.new(0, -10000, 0)
								end
							end
						end
					end
				end

				for origChar, entry in pairs(char3DCache) do
					if not activeSet[origChar] or not origChar.Parent then
						if entry.clone and entry.clone.Parent then entry.clone:Destroy() end
						if entry.ring and entry.ring.Parent then entry.ring:Destroy() end
						if entry.lookPart and entry.lookPart.Parent then entry.lookPart:Destroy() end
						if entry.beacon and entry.beacon.Parent then entry.beacon:Destroy() end
						char3DCache[origChar] = nil
					end
				end

				-- fixed-size overlay markers + names for ALL players within Player Range,
				-- clamped to the rim when they are outside the zoomed view
				local camRight, camUp = radarCam.CFrame.RightVector, radarCam.CFrame.UpVector
				local vpSize = radarCam.ViewportSize
				local wx = vpSize.X > 0 and (actualSize / vpSize.X) or 1
				local wy = vpSize.Y > 0 and (actualSize / vpSize.Y) or 1
				local tagIdx = 0
				for _, t in ipairs(radarTargets) do
					local relHead = t.hrp.Position - lpPos + Vector3.new(0, 2.2, 0)
					local dist = relHead.Magnitude
					if dist <= playerRange then
						local px, py, edge = 0, 0, false
						local screenPos, onScreen = radarCam:WorldToViewportPoint(relHead)
						if onScreen and screenPos.Z > 0 then
							px = screenPos.X * wx; py = screenPos.Y * wy
							local ddx = px - centerOffset; local ddy = py - centerOffset
							if ddx*ddx + ddy*ddy > maxDotRadius * maxDotRadius then
								local len = math.sqrt(ddx*ddx + ddy*ddy)
								if len > 0.001 then px = centerOffset + ddx / len * maxDotRadius; py = centerOffset + ddy / len * maxDotRadius end
								edge = true
							end
						else
							-- behind / outside the 3D camera: project onto the radar plane
							local sx = relHead:Dot(camRight); local sy = relHead:Dot(camUp)
							local ddx = (sx / viewRadius) * centerOffset; local ddy = -(sy / viewRadius) * centerOffset
							local len = math.sqrt(ddx*ddx + ddy*ddy)
							if len > maxDotRadius and len > 0.001 then ddx = ddx / len * maxDotRadius; ddy = ddy / len * maxDotRadius end
							px = centerOffset + ddx; py = centerOffset + ddy
							edge = (len >= maxDotRadius * 0.98)
						end
						tagIdx = tagIdx + 1
						local tag = getRadarEspTag(tagIdx)
						local dotPx = math.clamp(10 * sizeMul, 6, 28)
						tag.frame.Position = UDim2.new(0, px, 0, py)
						local color = REL_COLORS[getTargetRelation(t)] or REL_COLORS.Neutral
						if edge then color = color:Lerp(Color3.new(0,0,0), 0.35) end
						tag.dot.Size = UDim2.new(0, dotPx, 0, dotPx)
						tag.dot.BackgroundColor3 = color
						if tag.glow then
							tag.glow.Size = UDim2.new(0, dotPx * 2, 0, dotPx * 2)
							tag.glow.BackgroundColor3 = color
							tag.glow.BackgroundTransparency = edge and 0.82 or 0.7
						end
						local infoParts = {}
						infoParts[#infoParts+1] = t.name
						local hum = t.char:FindFirstChildOfClass("Humanoid")
						if State.ESPHealth and hum then infoParts[#infoParts+1] = "HP " .. math.floor(hum.Health) end
						if State.ESPDistance then infoParts[#infoParts+1] = math.floor(dist) .. "m" end
						tag.label.Text = table.concat(infoParts, " | ")
						tag.label.TextColor3 = color
						tag.label.TextSize = math.clamp(math.floor(10 + (sizeMul - 1) * 3), 9, 16)
						tag.label.Visible = true
						tag.frame.Visible = true
					end
				end
				for i = tagIdx + 1, #radarEspPool do
					radarEspPool[i].frame.Visible = false
				end
			else
				-- 2D MODE
				radarVp.Visible = false
				radarLookLine.Visible = true
				radarCenterDot.Visible = true
				radarLookLine.Position = UDim2.new(0.5, 0, 0.5, 0)
				radarLookLine.Size = UDim2.new(0, 2, 0, 25)
				radarLookLine.Rotation = 0

				for _, tag in ipairs(radarEspPool) do tag.frame.Visible = false end

				-- VIEW = rim radius in studs (zoom)
				local scale = centerOffset / viewRadius

				-- load ring (objects) + player range ring when smaller than the view
				if loadRadius < viewRadius - 1 then
					local lr = maxDotRadius * (loadRadius / viewRadius)
					radarLoadRing.Size = UDim2.new(0, lr * 2, 0, lr * 2)
					radarLoadRing.Visible = true
				else
					radarLoadRing.Visible = false
				end
				if playerRange < viewRadius - 1 then
					local pr = maxDotRadius * (playerRange / viewRadius)
					radarPlayerRing.Size = UDim2.new(0, pr * 2, 0, pr * 2)
					radarPlayerRing.Visible = true
				else
					radarPlayerRing.Visible = false
				end

				-- loaded objects (small dots, only within Object Load Range)
				local envCount = 0
				for _, ep in ipairs(env2DPoints) do
					local edx = ep.X - lpPos.X; local edz = ep.Z - lpPos.Z
					local ed = math.sqrt(edx*edx + edz*edz)
					if ed <= loadRadius then
						local eSide = edz * lookX - edx * lookZ
						local eFwd = edx * lookX + edz * lookZ
						envCount = envCount + 1
						local edot = getRadarEnvDot(envCount)
						edot.Position = UDim2.new(0.5, eSide * scale, 0.5, -eFwd * scale)
						edot.Visible = true
					end
				end
				for i = envCount + 1, #radarEnvDotPool do radarEnvDotPool[i].Visible = false end

				-- players: shown up to Player Range, clamped to the rim when beyond the view
				local dotSize = math.clamp(8 * dotMul, 5, 20)
				local activeDots = 0
				for _, t in ipairs(radarTargets) do
					local tPos = t.hrp.Position
					local ddx = tPos.X - lpPos.X; local ddz = tPos.Z - lpPos.Z
					local distFromPlayer = math.sqrt(ddx*ddx + ddz*ddz)
					if distFromPlayer <= playerRange then
						-- right = (-lookZ, lookX), forward = (lookX, lookZ) -> no mirrored radar
						local sideX = ddz * lookX - ddx * lookZ
						local fwdY = ddx * lookX + ddz * lookZ
						local posX = sideX * scale; local posY = -fwdY * scale
						local isEdge = false
						local len = math.sqrt(posX*posX + posY*posY)
						if len > maxDotRadius then
							posX = posX / len * maxDotRadius; posY = posY / len * maxDotRadius
							isEdge = true
						end
						activeDots = activeDots + 1
						local dot = getRadarDot(activeDots)
						dot.obj.Size = UDim2.new(0, dotSize, 0, dotSize)
						dot.obj.Position = UDim2.new(0.5, posX, 0.5, posY)
						local dotColor = REL_COLORS[getTargetRelation(t)] or REL_COLORS.Neutral
						if isEdge then dotColor = dotColor:Lerp(Color3.new(0,0,0), 0.3) end
						dot.obj.BackgroundColor3 = dotColor
						dot.obj.Visible = true
					end
				end
				for i = activeDots + 1, #radarDots do radarDots[i].obj.Visible = false end
			end
		end
	else
		radarFrame.Visible = false
		radarLookLine.Visible = false
		radarLoadRing.Visible = false
		radarPlayerRing.Visible = false
		radarAcc = 0
		for i = 1, #radarDots do radarDots[i].obj.Visible = false end
		for i = 1, #radarEnvDotPool do radarEnvDotPool[i].Visible = false end
		for _, tag in ipairs(radarEspPool) do tag.frame.Visible = false end
	end
end)

-- ============================================================
-- KEYBIND
-- ============================================================
UIS.InputBegan:Connect(function(input, processed)
	if processed or UIS:GetFocusedTextBox() then return end
	if State.FreecamKey ~= "None" and input.KeyCode.Name == State.FreecamKey then
		setToggle("Freecam", not State.Freecam)
	end
	if State.SpeedKey ~= "None" and input.KeyCode.Name == State.SpeedKey then
		setToggle("Speed", not State.Speed)
	end
	if State.FlyKey ~= "None" and input.KeyCode.Name == State.FlyKey then
		setToggle("Fly", not State.Fly)
	end
	if State.NoclipKey ~= "None" and input.KeyCode.Name == State.NoclipKey then
		setToggle("Noclip", not State.Noclip)
	end
	if State.FlyNoclipKey ~= "None" and input.KeyCode.Name == State.FlyNoclipKey then
		local newState = not State.Fly
		setToggle("Fly", newState); setToggle("Noclip", newState)
	end
	if State.Aimbot and State.AimbotMode == "Toggle" and State.LockKey ~= "None" then
		if input.KeyCode.Name == State.LockKey then State.aimToggled = not State.aimToggled end
	end
	if input.KeyCode == Enum.KeyCode.F6 then gui.Enabled = not gui.Enabled end
end)

print("[ISABELLE x XENO] ready - V35 (Mode Radar + Crosshair + Standard UI)")
print("[ISABELLE SCAN] Scanner loop gestartet - max 100 Scans/Sek")