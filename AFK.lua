local SCRIPT_CODE = [=[
task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	task.wait(2)

	local Players = game:GetService("Players")
	while not Players.LocalPlayer do
		task.wait(0.1)
	end

	local LocalPlayer = Players.LocalPlayer
	local VirtualUser = game:GetService("VirtualUser")
	local UserInputService = game:GetService("UserInputService")
	local TeleportService = game:GetService("TeleportService")
	local HttpService = game:GetService("HttpService")
	local TweenService = game:GetService("TweenService")

	local function getParentGui()
		local ok, hui = pcall(function() return gethui and gethui() end)
		if ok and typeof(hui) == "Instance" then
			return hui
		end
		local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
		if ok2 and typeof(cg) == "Instance" then
			return cg
		end
		return LocalPlayer:WaitForChild("PlayerGui", 10)
	end

	local parentGui = getParentGui()
	if not parentGui then
		return
	end

	local queueTeleport = queue_on_teleport
		or queueonteleport
		or (syn and syn.queue_on_teleport)
		or (fluxus and fluxus.queue_on_teleport)
		or (getgenv and (getgenv().queue_on_teleport or getgenv().queueonteleport))

	local queued = false
	local function queueSelf()
		if queued or not queueTeleport then
			return
		end
		queued = true
		task.delay(5, function()
			queued = false
		end)

		if isfile and readfile and isfile("AntiAFK_ManhMai.lua") then
			pcall(queueTeleport, 'task.spawn(function() if not game:IsLoaded() then game.Loaded:Wait() end; task.wait(2); loadstring(readfile("AntiAFK_ManhMai.lua"))() end)')
		elseif getgenv and getgenv()._AntiAFK_Source then
			local src = getgenv()._AntiAFK_Source
			local payload = "getgenv()._AntiAFK_Source = [==[\n" .. src .. "\n]==]\n" .. src
			pcall(queueTeleport, payload)
		end
	end

	LocalPlayer.OnTeleport:Connect(function(state)
		if state == Enum.TeleportState.Started then
			queueSelf()
		end
	end)

	local existing = parentGui:FindFirstChild("AntiAFK_ManhMai")
	if existing then
		existing:Destroy()
	end

	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "AntiAFK_ManhMai"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.Parent = parentGui

	local MainFrame = Instance.new("Frame")
	MainFrame.Name = "MainFrame"
	MainFrame.Size = UDim2.new(0, 252, 0, 154)
	MainFrame.Position = UDim2.new(0.5, -126, 0.15, 0)
	MainFrame.BackgroundColor3 = Color3.fromRGB(16, 18, 26)
	MainFrame.BorderSizePixel = 0
	MainFrame.ClipsDescendants = true
	MainFrame.Active = true
	MainFrame.Parent = ScreenGui

	local MainCorner = Instance.new("UICorner")
	MainCorner.CornerRadius = UDim.new(0, 14)
	MainCorner.Parent = MainFrame

	local MainGradient = Instance.new("UIGradient")
	MainGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 25, 36)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 15, 22)),
	})
	MainGradient.Rotation = 135
	MainGradient.Parent = MainFrame

	local MainStroke = Instance.new("UIStroke")
	MainStroke.Color = Color3.fromRGB(255, 255, 255)
	MainStroke.Thickness = 1.2
	MainStroke.Transparency = 0.72
	MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	MainStroke.Parent = MainFrame

	local StrokeGradient = Instance.new("UIGradient")
	StrokeGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(99, 102, 241)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(56, 189, 248)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 185, 129)),
	})
	StrokeGradient.Rotation = 45
	StrokeGradient.Parent = MainStroke

	local FloatingBtn = Instance.new("TextButton")
	FloatingBtn.Name = "FloatingBtn"
	FloatingBtn.Size = UDim2.new(0, 68, 0, 34)
	FloatingBtn.Position = UDim2.new(0, 20, 0.25, 0)
	FloatingBtn.BackgroundColor3 = Color3.fromRGB(16, 18, 26)
	FloatingBtn.BorderSizePixel = 0
	FloatingBtn.Text = ""
	FloatingBtn.AutoButtonColor = false
	FloatingBtn.Visible = false
	FloatingBtn.Active = true
	FloatingBtn.Parent = ScreenGui

	local FloatCorner = Instance.new("UICorner")
	FloatCorner.CornerRadius = UDim.new(1, 0)
	FloatCorner.Parent = FloatingBtn

	local FloatStroke = Instance.new("UIStroke")
	FloatStroke.Color = Color3.fromRGB(16, 185, 129)
	FloatStroke.Thickness = 1.4
	FloatStroke.Transparency = 0.25
	FloatStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	FloatStroke.Parent = FloatingBtn

	local FloatDot = Instance.new("Frame")
	FloatDot.Size = UDim2.new(0, 8, 0, 8)
	FloatDot.Position = UDim2.new(0, 12, 0.5, -4)
	FloatDot.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
	FloatDot.BorderSizePixel = 0
	FloatDot.Parent = FloatingBtn

	local FloatDotCorner = Instance.new("UICorner")
	FloatDotCorner.CornerRadius = UDim.new(1, 0)
	FloatDotCorner.Parent = FloatDot

	local FloatText = Instance.new("TextLabel")
	FloatText.Size = UDim2.new(1, -26, 1, 0)
	FloatText.Position = UDim2.new(0, 24, 0, 0)
	FloatText.BackgroundTransparency = 1
	FloatText.Text = "AFK"
	FloatText.TextColor3 = Color3.fromRGB(241, 245, 249)
	FloatText.Font = Enum.Font.GothamBold
	FloatText.TextSize = 12
	FloatText.TextXAlignment = Enum.TextXAlignment.Left
	FloatText.Parent = FloatingBtn

	local Header = Instance.new("Frame")
	Header.Size = UDim2.new(1, 0, 0, 38)
	Header.BackgroundTransparency = 1
	Header.Parent = MainFrame

	local HeaderLine = Instance.new("Frame")
	HeaderLine.Size = UDim2.new(1, -24, 0, 1)
	HeaderLine.Position = UDim2.new(0, 12, 1, -1)
	HeaderLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	HeaderLine.BackgroundTransparency = 0.92
	HeaderLine.BorderSizePixel = 0
	HeaderLine.Parent = Header

	local StatusDot = Instance.new("Frame")
	StatusDot.Size = UDim2.new(0, 8, 0, 8)
	StatusDot.Position = UDim2.new(0, 14, 0.5, -4)
	StatusDot.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
	StatusDot.BorderSizePixel = 0
	StatusDot.Parent = Header

	local DotCorner = Instance.new("UICorner")
	DotCorner.CornerRadius = UDim.new(1, 0)
	DotCorner.Parent = StatusDot

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.Size = UDim2.new(0, 110, 1, 0)
	TitleLabel.Position = UDim2.new(0, 28, 0, 0)
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Text = "Anti-AFK"
	TitleLabel.TextColor3 = Color3.fromRGB(248, 250, 252)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.TextSize = 13
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = Header

	local StatusBadge = Instance.new("Frame")
	StatusBadge.Size = UDim2.new(0, 48, 0, 18)
	StatusBadge.Position = UDim2.new(0, 95, 0.5, -9)
	StatusBadge.BackgroundColor3 = Color3.fromRGB(16, 185, 129)
	StatusBadge.BackgroundTransparency = 0.82
	StatusBadge.BorderSizePixel = 0
	StatusBadge.Parent = Header

	local BadgeCorner = Instance.new("UICorner")
	BadgeCorner.CornerRadius = UDim.new(1, 0)
	BadgeCorner.Parent = StatusBadge

	local BadgeText = Instance.new("TextLabel")
	BadgeText.Size = UDim2.new(1, 0, 1, 0)
	BadgeText.BackgroundTransparency = 1
	BadgeText.Text = "ON"
	BadgeText.TextColor3 = Color3.fromRGB(52, 211, 153)
	BadgeText.Font = Enum.Font.GothamBold
	BadgeText.TextSize = 10
	BadgeText.Parent = StatusBadge

	local function makeHeaderBtn(text, offsetX)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0, 22, 0, 22)
		btn.Position = UDim2.new(1, offsetX, 0.5, -11)
		btn.BackgroundColor3 = Color3.fromRGB(30, 34, 48)
		btn.BackgroundTransparency = 0.2
		btn.BorderSizePixel = 0
		btn.Text = text
		btn.TextColor3 = Color3.fromRGB(148, 163, 184)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 13
		btn.AutoButtonColor = false
		btn.Parent = Header

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(1, 0)
		c.Parent = btn

		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.15), {
				BackgroundColor3 = Color3.fromRGB(51, 57, 79),
				TextColor3 = Color3.fromRGB(255, 255, 255),
			}):Play()
		end)
		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.15), {
				BackgroundColor3 = Color3.fromRGB(30, 34, 48),
				TextColor3 = Color3.fromRGB(148, 163, 184),
			}):Play()
		end)
		return btn
	end

	local MinBtn = makeHeaderBtn("-", -56)
	local CloseBtn = makeHeaderBtn("×", -30)

	local Body = Instance.new("Frame")
	Body.Size = UDim2.new(1, 0, 1, -38)
	Body.Position = UDim2.new(0, 0, 0, 38)
	Body.BackgroundTransparency = 1
	Body.Parent = MainFrame

	local function makeStatCard(posX, title, defaultVal, valColor)
		local card = Instance.new("Frame")
		card.Size = UDim2.new(0.5, -17, 0, 42)
		card.Position = posX
		card.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
		card.BorderSizePixel = 0
		card.Parent = Body

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 10)
		c.Parent = card

		local s = Instance.new("UIStroke")
		s.Color = Color3.fromRGB(255, 255, 255)
		s.Thickness = 1
		s.Transparency = 0.92
		s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		s.Parent = card

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -16, 0, 14)
		lbl.Position = UDim2.new(0, 8, 0, 5)
		lbl.BackgroundTransparency = 1
		lbl.Text = title
		lbl.TextColor3 = Color3.fromRGB(100, 116, 139)
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 9
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = card

		local val = Instance.new("TextLabel")
		val.Size = UDim2.new(1, -16, 0, 18)
		val.Position = UDim2.new(0, 8, 0, 19)
		val.BackgroundTransparency = 1
		val.Text = defaultVal
		val.TextColor3 = valColor
		val.Font = Enum.Font.GothamBold
		val.TextSize = 13
		val.TextXAlignment = Enum.TextXAlignment.Left
		val.Parent = card

		return val
	end

	local ResetsLabel = makeStatCard(UDim2.new(0, 12, 0, 8), "IDLE RESETS", "0", Color3.fromRGB(241, 245, 249))
	local TimerLabel = makeStatCard(UDim2.new(0.5, 5, 0, 8), "UPTIME", "00:00", Color3.fromRGB(52, 211, 153))

	local function makeActionBtn(posX, text, c1, c2)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0.5, -17, 0, 34)
		btn.Position = posX
		btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.Parent = Body

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 10)
		c.Parent = btn

		local g = Instance.new("UIGradient")
		g.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, c1),
			ColorSequenceKeypoint.new(1, c2),
		})
		g.Rotation = 90
		g.Parent = btn

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 1, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = text
		lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 12
		lbl.Parent = btn

		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundTransparency = 0.12 }):Play()
		end)
		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundTransparency = 0 }):Play()
		end)
		return btn, lbl
	end

	local RejoinBtn, RejoinLbl = makeActionBtn(
		UDim2.new(0, 12, 0, 58),
		"Rejoin",
		Color3.fromRGB(79, 70, 229),
		Color3.fromRGB(37, 99, 235)
	)
	local HopBtn, HopLbl = makeActionBtn(
		UDim2.new(0.5, 5, 0, 58),
		"Server Hop",
		Color3.fromRGB(16, 185, 129),
		Color3.fromRGB(5, 150, 105)
	)

	local FooterLabel = Instance.new("TextLabel")
	FooterLabel.Size = UDim2.new(1, -24, 0, 14)
	FooterLabel.Position = UDim2.new(0, 12, 1, -18)
	FooterLabel.BackgroundTransparency = 1
	FooterLabel.Text = "made by Manh Mai"
	FooterLabel.TextColor3 = Color3.fromRGB(100, 116, 139)
	FooterLabel.Font = Enum.Font.GothamMedium
	FooterLabel.TextSize = 10
	FooterLabel.Parent = Body

	local minimized = false
	local idleResets = 0
	local elapsedSeconds = 0

	LocalPlayer.Idled:Connect(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
		idleResets += 1
		ResetsLabel.Text = tostring(idleResets)
	end)

	MinBtn.MouseButton1Click:Connect(function()
		minimized = not minimized
		if minimized then
			Body.Visible = false
			MinBtn.Text = "+"
			TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(0, 252, 0, 38),
			}):Play()
		else
			MinBtn.Text = "-"
			local t = TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(0, 252, 0, 154),
			})
			t:Play()
			t.Completed:Connect(function()
				if not minimized then
					Body.Visible = true
				end
			end)
		end
	end)

	CloseBtn.MouseButton1Click:Connect(function()
		MainFrame.Visible = false
		FloatingBtn.Visible = true
	end)

	RejoinBtn.MouseButton1Click:Connect(function()
		RejoinLbl.Text = "Rejoining..."
		queueSelf()
		task.wait(0.2)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
		end)
	end)

	HopBtn.MouseButton1Click:Connect(function()
		HopLbl.Text = "Hopping..."
		queueSelf()
		task.wait(0.2)
		local ok, result = pcall(function()
			local url = string.format(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
				game.PlaceId
			)
			return HttpService:JSONDecode(game:HttpGet(url))
		end)

		local servers = {}
		if ok and result and result.data then
			for _, srv in ipairs(result.data) do
				if srv.id ~= game.JobId and tonumber(srv.playing) < tonumber(srv.maxPlayers) then
					table.insert(servers, srv.id)
				end
			end
		end

		if #servers > 0 then
			local targetId = servers[math.random(1, #servers)]
			TeleportService:TeleportToPlaceInstance(game.PlaceId, targetId, LocalPlayer)
		else
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end
	end)

	local draggingMain = false
	local dragStartMain, startPosMain

	Header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingMain = true
			dragStartMain = input.Position
			startPosMain = MainFrame.Position
		end
	end)

	local draggingFloat = false
	local dragStartFloat, startPosFloat

	FloatingBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingFloat = true
			dragStartFloat = input.Position
			startPosFloat = FloatingBtn.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if draggingMain then
				local delta = input.Position - dragStartMain
				MainFrame.Position = UDim2.new(
					startPosMain.X.Scale,
					startPosMain.X.Offset + delta.X,
					startPosMain.Y.Scale,
					startPosMain.Y.Offset + delta.Y
				)
			elseif draggingFloat then
				local delta = input.Position - dragStartFloat
				FloatingBtn.Position = UDim2.new(
					startPosFloat.X.Scale,
					startPosFloat.X.Offset + delta.X,
					startPosFloat.Y.Scale,
					startPosFloat.Y.Offset + delta.Y
				)
			end
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if draggingMain then
				draggingMain = false
			end
			if draggingFloat then
				draggingFloat = false
				if (input.Position - dragStartFloat).Magnitude < 6 then
					FloatingBtn.Visible = false
					MainFrame.Visible = true
				end
			end
		end
	end)

	task.spawn(function()
		while ScreenGui.Parent do
			TweenService:Create(StatusDot, TweenInfo.new(0.8), { BackgroundTransparency = 0.55 }):Play()
			TweenService:Create(FloatDot, TweenInfo.new(0.8), { BackgroundTransparency = 0.55 }):Play()
			task.wait(0.8)
			if not ScreenGui.Parent then
				break
			end
			TweenService:Create(StatusDot, TweenInfo.new(0.8), { BackgroundTransparency = 0 }):Play()
			TweenService:Create(FloatDot, TweenInfo.new(0.8), { BackgroundTransparency = 0 }):Play()
			task.wait(0.8)
		end
	end)

	task.spawn(function()
		while ScreenGui.Parent do
			task.wait(1)
			elapsedSeconds += 1
			local mins = math.floor(elapsedSeconds / 60)
			local secs = elapsedSeconds % 60
			TimerLabel.Text = string.format("%02d:%02d", mins, secs)
		end
	end)
end)
]=]

if writefile then
	pcall(writefile, "AntiAFK_ManhMai.lua", SCRIPT_CODE)
end
if getgenv then
	getgenv()._AntiAFK_Source = SCRIPT_CODE
end

loadstring(SCRIPT_CODE)()
