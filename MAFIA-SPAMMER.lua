-- MAFIA SPAMMER [V5 PRO SECURE]
-- ACCESS KEY SYSTEM + PS5 INTERFACE

local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Clean previous instances
if PlayerGui:FindFirstChild("MafiaSecure") then PlayerGui.MafiaSecure:Destroy() end

local gui = Instance.new("ScreenGui", PlayerGui); gui.Name = "MafiaSecure"
local CLICK_SFX = "rbxassetid://6895079853"

local function PlaySound()
    local s = Instance.new("Sound", SoundService)
    s.SoundId = CLICK_SFX
    s.Volume = 2
    s:Play()
    Debris:AddItem(s,2)
end

------------------------------------------------
-- 1. SECURITY ACCESS GUI
------------------------------------------------
local SecFrame = Instance.new("Frame", gui)
SecFrame.Size = UDim2.new(0, 350, 0, 280)
SecFrame.Position = UDim2.new(0.5, -175, 0.5, -140)
SecFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
SecFrame.BorderSizePixel = 0
SecFrame.Active = true
SecFrame.Draggable = true
Instance.new("UICorner", SecFrame)

local sStroke = Instance.new("UIStroke", SecFrame)
sStroke.Color = Color3.fromRGB(200, 0, 0)
sStroke.Thickness = 2

local SecTitle = Instance.new("TextLabel", SecFrame)
SecTitle.Size = UDim2.new(1, 0, 0, 40)
SecTitle.Text = "MAFIA SPAMMER ACCESS"
SecTitle.TextColor3 = Color3.fromRGB(255, 0, 0)
SecTitle.Font = Enum.Font.GothamBlack
SecTitle.TextSize = 18
SecTitle.BackgroundTransparency = 1

local SecDesc = Instance.new("TextLabel", SecFrame)
SecDesc.Size = UDim2.new(0.9, 0, 0, 120)
SecDesc.Position = UDim2.new(0.05, 0, 0, 40)
SecDesc.Text = "THIS IS A FULLY SECURED SCRIPT BECAUSE THIS SCRIPT IS VERY OVER POWERED THATS WHY THIS SCRIPT IS ONLY FOR MAFIA EMPIRE CLAN ENTER THE RIGHT CODE TO ACCESS THE SCRIPT OR ASK THE CODE TO THE OWNER OF THIS SCRIPT\nROBLOX ID: VIRAATI0\nTO ACCESS THIS SCRIPT KINDLY ASK THE CODE TO THE OWNER A SCRIPT BY S1R V1RAAT AND ARNAV"
SecDesc.TextColor3 = Color3.new(1,1,1)
SecDesc.Font = Enum.Font.GothamBold
SecDesc.TextSize = 10
SecDesc.TextWrapped = true
SecDesc.BackgroundTransparency = 1

-- FIXED HERE
local CodeInput = Instance.new("TextBox", SecFrame)
CodeInput.Size = UDim2.new(0.8, 0, 0, 35)
CodeInput.Position = UDim2.new(0.1, 0, 0, 170)
CodeInput.PlaceholderText = "ENTER ACCESS CODE HERE"
CodeInput.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
CodeInput.TextColor3 = Color3.new(1,1,1)
CodeInput.Font = Enum.Font.GothamBold
CodeInput.TextSize = 14
Instance.new("UICorner", CodeInput)

local SubmitBtn = Instance.new("TextButton", SecFrame)
SubmitBtn.Size = UDim2.new(0.8, 0, 0, 40)
SubmitBtn.Position = UDim2.new(0.1, 0, 0, 215)
SubmitBtn.Text = "SUBMIT CODE"
SubmitBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
SubmitBtn.TextColor3 = Color3.new(1,1,1)
SubmitBtn.Font = Enum.Font.GothamBlack
SubmitBtn.TextSize = 16
Instance.new("UICorner", SubmitBtn)

------------------------------------------------
-- 2. MAIN PS5 INTERFACE
------------------------------------------------
local MainBody = Instance.new("ImageLabel", gui)
MainBody.Size = UDim2.new(0, 500, 0, 350)
MainBody.Position = UDim2.new(0.5, -250, 0.5, -175)
MainBody.BackgroundTransparency = 1
MainBody.Image = "rbxassetid://1000750067"
MainBody.Active = true
MainBody.Draggable = true
MainBody.Visible = false

local OpenBtn = Instance.new("TextButton", gui)
OpenBtn.Size = UDim2.new(0, 45, 0, 45)
OpenBtn.Position = UDim2.new(0, 10, 0.5, -22)
OpenBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
OpenBtn.Text = "M"
OpenBtn.Visible = false
OpenBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1,0)

local MinBtn = Instance.new("TextButton", MainBody)
MinBtn.Size = UDim2.new(0, 35, 0, 30)
MinBtn.Position = UDim2.new(0.72, 0, 0.18, 0)
MinBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.new(1,1,1)
MinBtn.Font = Enum.Font.GothamBlack
MinBtn.TextSize = 20
Instance.new("UICorner", MinBtn)

MinBtn.MouseButton1Click:Connect(function()
PlaySound()
MainBody.Visible = false
OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
PlaySound()
MainBody.Visible = true
OpenBtn.Visible = false
end)

local Screen = Instance.new("Frame", MainBody)
Screen.Size = UDim2.new(0, 240, 0, 115)
Screen.Position = UDim2.new(0.5, -120, 0.25, -57)
Screen.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
Instance.new("UICorner", Screen)
Instance.new("UIStroke", Screen).Color = Color3.fromRGB(200, 0, 0)

local function CreateBox(placeholder, pos)
local b = Instance.new("TextBox", Screen)
b.Size = UDim2.new(0.9, 0, 0, 28)
b.Position = UDim2.new(0.05, 0, 0, pos)
b.PlaceholderText = placeholder
b.Text = ""
b.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
b.TextColor3 = Color3.new(1, 1, 1)
b.Font = Enum.Font.GothamBold
b.TextSize = 12
Instance.new("UICorner", b)
return b
end

local TargetInput = CreateBox("TARGET USERNAME", 8)
local PatternInput = CreateBox("PATTERN (e.g. X)", 43)
local DelayInput = CreateBox("DELAY SECONDS (2.9)", 78)

local RedBtn = Instance.new("TextButton", MainBody)
RedBtn.Size = UDim2.new(0, 65, 0, 65)
RedBtn.Position = UDim2.new(0.75, -5, 0.45, 0)
RedBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
RedBtn.Text = "START"
RedBtn.TextColor3 = Color3.new(1,1,1)
RedBtn.Font = Enum.Font.GothamBlack
Instance.new("UICorner", RedBtn).CornerRadius = UDim.new(1, 0)

------------------------------------------------
-- ACCESS LOGIC
------------------------------------------------
SubmitBtn.MouseButton1Click:Connect(function()
if CodeInput.Text == "MAFIAEMPIRE@123" then
PlaySound()
SecFrame:Destroy()
MainBody.Visible = true
else
CodeInput.Text = ""
CodeInput.PlaceholderText = "WRONG CODE - TRY AGAIN"
wait(1.5)
CodeInput.PlaceholderText = "ENTER ACCESS CODE HERE"
end
end)

------------------------------------------------
-- SPAM VARIABLES (FIXED POSITION)
------------------------------------------------
local isSpamming = false
local roasts = {"GRAVITY","QUANTUM","ENTROPY","DNA","NEURON","BLACK HOLE","RELATIVITY","PROTON","ELECTRON","DARK MATTER","SUPERNOVA","HYPERSONIC","THERMODYNAMICS"}

------------------------------------------------
-- ADMIN CHAT CONTROL SYSTEM
------------------------------------------------
local Admins = {
"VIRAATI0",
"Ma5iabaap2"
}

local function IsAdmin(name)
for _,admin in pairs(Admins) do
if admin:lower() == name:lower() then
return true
end
end
return false
end

local function HandleCommand(player,msg)

if not IsAdmin(player.Name) then return end

msg = msg:lower()

if msg == "!stop" then
isSpamming = false
RedBtn.Text = "START"
RedBtn.BackgroundColor3 = Color3.fromRGB(200,0,0)
end

if string.sub(msg,1,5) == "!spam" then

local text = string.sub(msg,7)

if text ~= "" then
TargetInput.Text = text
end

isSpamming = true
RedBtn.Text = "STOP"
RedBtn.BackgroundColor3 = Color3.fromRGB(80,0,0)

task.spawn(function()

local rIdx = 1

while isSpamming do

local target = TargetInput.Text ~= "" and TargetInput.Text:upper() or "USER"
local pattern = PatternInput.Text ~= "" and PatternInput.Text or "_"
local waitTime = tonumber(DelayInput.Text) or 2.9

local word = roasts[rIdx]

local suffix = "<"..target.." DISBAND> TMKX MEH "..word.." "..target

local maxSafeLength = 190
local spaceForPattern = maxSafeLength - #suffix
local repeatCount = math.floor(spaceForPattern / #pattern)

if repeatCount < 1 then repeatCount = 1 end

local finalMsg = string.rep(pattern, repeatCount)..suffix

local channel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")

if channel then
channel:SendAsync(finalMsg)
end

rIdx = (rIdx % #roasts) + 1

task.wait(waitTime)

end
end)

end
end

for _,plr in pairs(Players:GetPlayers()) do
plr.Chatted:Connect(function(msg)
HandleCommand(plr,msg)
end)
end

Players.PlayerAdded:Connect(function(plr)
plr.Chatted:Connect(function(msg)
HandleCommand(plr,msg)
end)
end)

RedBtn.MouseButton1Click:Connect(function()

PlaySound()

isSpamming = not isSpamming

RedBtn.Text = isSpamming and "STOP" or "START"

RedBtn.BackgroundColor3 = isSpamming and Color3.fromRGB(80,0,0) or Color3.fromRGB(200,0,0)

if isSpamming then

task.spawn(function()

local rIdx = 1

while isSpamming do

local target = TargetInput.Text ~= "" and TargetInput.Text:upper() or "USER"
local pattern = PatternInput.Text ~= "" and PatternInput.Text or "_"
local waitTime = tonumber(DelayInput.Text) or 2.9

local word = roasts[rIdx]

local suffix = "<"..target.." DISBAND> TMKX MEH "..word.." "..target

local maxSafeLength = 190
local spaceForPattern = maxSafeLength - #suffix
local repeatCount = math.floor(spaceForPattern / #pattern)

if repeatCount < 1 then repeatCount = 1 end

local finalMsg = string.rep(pattern, repeatCount)..suffix

local channel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")

if channel then
channel:SendAsync(finalMsg)
end

rIdx = (rIdx % #roasts) + 1

task.wait(waitTime)

end
end)

end
end)
