-- wuj1av/RobloxScripts/OldTopbar.lua

local rbxgui = game["CoreGui"]
local rbxtb = rbxgui.TopBarApp.TopBarApp
local mps = game:GetService("MarketplaceService")
local tbcont = if rbxtb:FindFirstChild("TopBarContainer") then rbxtb.TopBarContainer else Instance.new("Frame")
tbcont.Name = "TopBarContainer"
tbcont.Size = UDim2.new(1, 0, 0, 36)
tbcont.BackgroundTransparency = .5
tbcont.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
tbcont.BorderSizePixel = 0
tbcont.Active = true

local shadow = if tbcont:FindFirstChild("TopBarShadow") then tbcont.TopBarShadow else Instance.new("ImageLabel")
shadow.Name = "TopBarShadow"
shadow.BackgroundTransparency = 1
shadow.Position = UDim2.new(0, 0, 1, 0)
shadow.Size = UDim2.new(1, 0, 0, 3)
shadow.Image = "rbxasset://textures/ui/TopBar/dropshadow.png"
shadow.Visible = false

local settingz = if tbcont:FindFirstChild("Settings") then tbcont.Settings else Instance.new("ImageButton")
settingz.AutoButtonColor = false
settingz.Name = "Settings"
settingz.BackgroundTransparency = 1
settingz.Size = UDim2.fromOffset(50, 36)
settingz.Image = ""

local settingsicon = if settingz:FindFirstChild("SettingsIcon") then settingz.SettingsIcon else Instance.new("ImageLabel")
settingsicon.BackgroundTransparency = 1
settingsicon.Name = "SettingsIcon"
settingsicon.Position = UDim2.new(0.5, -16, 0.5, -12)
settingsicon.Size = UDim2.fromOffset(32, 25)
settingsicon.Image = "rbxasset://textures/ui/Menu/Hamburger.png"

local chat = if tbcont:FindFirstChild("Chat") then tbcont.Chat else Instance.new("ImageButton")
chat.AutoButtonColor = false
chat.Name = "Chat"
chat.BackgroundTransparency = 1
chat.Size = UDim2.fromOffset(50, 36)
chat.Position = UDim2.fromOffset(50, 0)
chat.Image = ""

local chaticon = if chat:FindFirstChild("ChatIcon") then chat.ChatIcon else Instance.new("ImageLabel")
chaticon.BackgroundTransparency = 1
chaticon.Name = "ChatIcon"
chaticon.Position = UDim2.new(0.5, -14, 0.5, -13)
chaticon.Size = UDim2.fromOffset(28, 27)
chaticon.Image = "rbxasset://textures/ui/Chat/Chat.png"

local backpack = if tbcont:FindFirstChild("Backpack") then tbcont.Backpack else Instance.new("ImageButton")
backpack.AutoButtonColor = false
backpack.Name = "Backpack"
backpack.BackgroundTransparency = 1
backpack.Size = UDim2.fromOffset(50, 36)
backpack.Position = UDim2.fromOffset(100, 0)
backpack.Image = ""

local backpackicon = if backpack:FindFirstChild("BackpackIcon") then backpack.BackpackIcon else Instance.new("ImageLabel")
backpackicon.BackgroundTransparency = 1
backpackicon.Name = "BackpackIcon"
backpackicon.Position = UDim2.new(0.5, -11, 0.5, -14)
backpackicon.Size = UDim2.fromOffset(22, 26)
backpackicon.Image = "rbxasset://textures/ui/Backpack/Backpack.png"

local nhc = if rbxtb:FindFirstChild("NameHealthContainer") then rbxtb.NameHealthContainer else Instance.new("ImageButton")
nhc.AutoButtonColor = false
nhc.Name = "NameHealthContainer"
nhc.BackgroundTransparency = 1
nhc.Position = UDim2.new(1, -170, 0, 0)
nhc.Size = UDim2.new(0, 170, 1, 0)
nhc.Image = ""

local acctype = if nhc:FindFirstChild("AccountType") then nhc.AccountType else Instance.new("TextLabel")
acctype.Name = "AccountType"
acctype.BackgroundTransparency = 1
acctype.Position = UDim2.new(0, 7, 0, 20)
acctype.Size = UDim2.new(1, -14, 0, 9)
acctype.Font = Enum.Font.SourceSans
acctype.Text = "Account: 13+"
-- if don't has verified bonafide plaidafaid, then accountTypeText = "Account: <13"
if pcall(function() mps:PlayerOwnsAsset(game.Players.LocalPlayer, 102611803) end) then
	acctype.Text = "Account: <13"
end
acctype.TextColor3 = Color3.fromRGB(255, 255, 255)
acctype.TextSize = 11
acctype.TextStrokeTransparency = 1
acctype.TextXAlignment = Enum.TextXAlignment.Left
acctype.TextYAlignment = Enum.TextYAlignment.Bottom

local username = if nhc:FindFirstChild("Username") then nhc.Username else Instance.new("TextLabel")
username.Name = "Username"
username.BackgroundTransparency = 1
username.Position = UDim2.new(0, 7, 0, 0)
username.Size = UDim2.new(1, -14, 0, 18)
username.Font = Enum.Font.SourceSansBold
username.Text = game.Players.LocalPlayer.DisplayName
username.TextColor3 = Color3.fromRGB(255, 255, 255)
username.TextSize = 14
username.TextStrokeTransparency = 1
username.TextXAlignment = Enum.TextXAlignment.Left
username.TextYAlignment = Enum.TextYAlignment.Bottom

local hCont = if nhc:FindFirstChild("HealthContainer") then nhc.HealthContainer else Instance.new("Frame")
hCont.Name = "HealthContainer"
hCont.BackgroundTransparency = 1
hCont.Position = UDim2.new(0, 7, 1, -7)
hCont.Size = UDim2.new(1, -14, 0, 3)
hCont.BackgroundColor3 = Color3.fromRGB(228, 236, 246)
hCont.BorderSizePixel = 0

local hFill = if hCont:FindFirstChild("HealthFill") then hCont.HealthFill else Instance.new("Frame")
hFill.Name = "HealthFill"
hFill.BackgroundColor3 = Color3.fromRGB(27, 252, 107)
hFill.BorderSizePixel = 0
hFill.Size = UDim2.new(1, 0, 1, 0)
hFill.Position = UDim2.new(0, 0, 0, 0)

-- parents
tbcont.Parent = rbxtb
backpack.Parent = tbcont
chat.Parent = tbcont
settingz.Parent = tbcont
settingsicon.Parent = settingz
chaticon.Parent = chat
backpackicon.Parent = backpack
shadow.Parent = tbcont
nhc.Parent = tbcont
hCont.Parent = nhc
hFill.Parent = hCont
acctype.Parent = nhc
username.Parent = nhc
-- logic
function UpdateHealthbar()
	local health = game.Players.LocalPlayer.Character.Humanoid.Health
	local healthPercent = health / game.Players.LocalPlayer.Character.Humanoid.MaxHealth
	hFill.Size = UDim2.new(healthPercent, 0, 1, 0)
	if health == game.Players.LocalPlayer.Character.Humanoid.MaxHealth then
		hCont.Visible = false
	else
		hCont.Visible = true
	end
end
local hum = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
hum.HealthChanged:Connect(UpdateHealthbar)
UpdateHealthbar()

-- disable new tb (only look)
local menuBtn = rbxtb.MenuIconHolder.TriggerPoint.IconHitArea
menuBtn.BackgroundTransparency = 1
menuBtn:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function() menuBtn.BackgroundTransparency = 1 end)
menuBtn.ScalingIcon.TextTransparency = 1
menuBtn.StateOverlayRound.Visible = false
menuBtn.Parent.Position = UDim2.fromOffset(-16, -10)
menuBtn.Parent.Size = UDim2.fromOffset(50, 36)
menuBtn.AnchorPoint = Vector2.new(0,0)
menuBtn.Position = UDim2.fromScale(0, 0)
menuBtn.Size = UDim2.fromOffset(50, 36)
menuBtn.Parent.Parent.ZIndex = 10

rbxgui.ChildAdded:Connect(function(c)
	if c.Name == "TooltipLayer" then
		c:Destroy()
	end
end)

local chat = rbxtb.UnibarLeftFrame.UnibarMenu["2"].Unibar["3"].chat
chat.Position = UDim2.fromOffset(-17, -12)
chat.Size = UDim2.fromOffset(50, 36)
chat.IntegrationIconFrame.IntegrationIcon.Visible = false
chat.Highlighter.Visible = false
chat.Highlighter.BackgroundTransparency = 1
chat.SelectedHighlighter.Visible = false
chat.SelectedHighlighter.BackgroundTransparency = 1
rbxtb.UnibarLeftFrame.ZIndex = 10
rbxtb.UnibarLeftFrame.UnibarMenu["2"].Unibar["2"].Visible = false
rbxtb.UnibarLeftFrame.UnibarMenu["2"].Unibar["3"].nine_dot.Visible = false

backpack.MouseButton1Click:Connect(function()
	local rbxg = rbxgui.RobloxGui
	rbxg.Backpack.Visible = not rbxg.Backpack.Visible
	backpackicon.Image = if rbxg.Backpack.Visible then "rbxasset://textures/ui/Backpack/Backpack_Down.png" else "rbxasset://textures/ui/Backpack/Backpack.png"
end)

chat.IconHitArea_chat.MouseButton1Click:Connect(function()
	chaticon.Image = if not rbxgui.ExperienceChat.appLayout:FindFirstChild("chatWindow") then "rbxasset://textures/ui/Chat/ChatDown.png" else "rbxasset://textures/ui/Chat/Chat.png"
end)

menuBtn.MouseButton1Click:Connect(function()
	settingsicon.Image = if settingsicon.Image == "rbxasset://textures/ui/Menu/Hamburger.png" then "rbxasset://textures/ui/Menu/HamburgerDown.png" else "rbxasset://textures/ui/Menu/Hamburger.png"
end)
chaticon.Image = if rbxgui.ExperienceChat.appLayout:FindFirstChild("chatWindow") then "rbxasset://textures/ui/Chat/ChatDown.png" else "rbxasset://textures/ui/Chat/Chat.png"
backpackicon.Image = if rbxgui.RobloxGui.Backpack.Visible then "rbxasset://textures/ui/Backpack/Backpack_Down.png" else "rbxasset://textures/ui/Backpack/Backpack.png"

rbxtb.UnibarLeftFrame.HealthBar.Visible = false
