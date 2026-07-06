-- CLOUD HUB MM2 - PERFECT FARM
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 220, 0, 220)
Main.Position = UDim2.new(0.5, -110, 0.4, -110)
Main.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Grad = Instance.new("UIGradient", Main)
Grad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 58, 237)), ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 185, 129))})

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "CloudHub"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18

local function createBtn(text, pos)
    local btn = Instance.new("TextButton", Main)
    btn.Size = UDim2.new(0, 190, 0, 35)
    btn.Position = pos
    btn.BackgroundColor3 = Color3.fromRGB(15, 45, 25)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Text = text
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    return btn
end

local FarmBtn = createBtn("Auto-Farm: OFF", UDim2.new(0, 15, 0, 50))
local lp = game.Players.LocalPlayer

-- Speed & Anti-AFK
lp.CharacterAdded:Connect(function(c) c:WaitForChild("Humanoid").WalkSpeed = 25 end)
if lp.Character then lp.Character.Humanoid.WalkSpeed = 25 end
lp.Idled:Connect(function() game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame) end)

-- Anti-Fling
task.spawn(function()
    while true do
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                p.Character.HumanoidRootPart.CanCollide = false
            end
        end
        task.wait(1)
    end
end)

-- Farm Logic
_G.Farm = false
FarmBtn.MouseButton1Click:Connect(function()
    _G.Farm = not _G.Farm
    FarmBtn.Text = _G.Farm and "Auto-Farm: ON" or "Auto-Farm: OFF"
    while _G.Farm do
        task.wait(0.2)
        local coins = workspace:FindFirstChild("CoinContainer", true) or workspace:FindFirstChild("GoldCoin", true)
        local stats = lp:FindFirstChild("leaderstats")
        if stats and stats.Coins.Value >= 40 then lp.Character:BreakJoints() end
        if coins then
            for _, c in pairs(coins:GetChildren()) do
                if c:IsA("BasePart") then
                    c.Size = Vector3.new(12, 12, 12)
                    c.CanCollide = false
                    if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
                        lp.Character.HumanoidRootPart.CFrame = c.CFrame - Vector3.new(0, 10, 0)
                    end
                end
            end
        end
    end
end)
