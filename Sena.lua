-- Rayfield UI - Sena Hub Official Anti-Glitch
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Sena Hub",
   LoadingTitle = "Premium Farming System",
   LoadingSubtitle = "by AI Collaborator",
   ConfigurationSaving = {
      Enabled = false
   },
   KeySystem = false
})

local MainTab = Window:CreateTab("Main Farming", 4483345998) -- Title and Icon

_G.AutoHarvest = false

local Toggle = MainTab:CreateToggle({
   Name = "Auto Harvest My Garden",
   CurrentValue = false,
   Flag = "HarvestFlag", 
   Callback = function(Value)
      _G.AutoHarvest = Value
   end,
})

-- لۆجیکی دروێنەکردنی ١٠٠٪ پارێزراو بۆ ئەوەی بەشی سکین نەکاتەوە
task.spawn(function()
    while true do
        task.wait(0.3)
        if _G.AutoHarvest then
            local player = game.Players.LocalPlayer
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                for _, obj in pairs(workspace:GetDescendants()) do
                    if _G.AutoHarvest == false then break end
                    
                    -- تەنها کار لەسەر ئەو بەشانە دەکات کە لە نزیکت پاشکۆی دروێنەیان هەیە
                    if obj:IsA("ProximityPrompt") then
                        local objText = obj.ObjectText:lower()
                        local actText = obj.ActionText:lower()
                        
                        -- لێرەدا ڕێگری تەواو دەکات لە کلیککردن لەسەر Skin یان گۆڕینی ڕووەک
                        if (objText:find("harvest") or actText:find("harvest") or objText == "") and not objText:find("skin") then
                            local parentPart = obj.Parent
                            if parentPart and parentPart:IsA("BasePart") then
                                local distance = (char.HumanoidRootPart.Position - parentPart.Position).Magnitude
                                -- تەنها مەودای نزیک (گاردنی خۆت)
                                if distance <= 28 then
                                    fireproximityprompt(obj)
                                end
                            end
                        end
                    elseif obj:IsA("ClickDetector") then
                        local parentPart = obj.Parent
                        if parentPart and parentPart:IsA("BasePart") and not parentPart.Name:lower():find("skin") then
                            local distance = (char.HumanoidRootPart.Position - parentPart.Position).Magnitude
                            if distance <= 28 then
                                fireclickdetector(obj)
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- دروستکردنی دوگمەی سەر شاشە بۆ کردنەوە و داخستن بە سیستمێکی جیاواز
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("SenaMobileBtn") then
    CoreGui.SenaMobileBtn:Destroy()
end

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "SenaMobileBtn"

local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 95, 0, 40)
ToggleBtn.Position = UDim2.new(0, 20, 0.25, 0)
ToggleBtn.Text = "Sena Menu"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
ToggleBtn.TextColor3 = Color3.fromRGB(0, 160, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 13
ToggleBtn.Active = true
ToggleBtn.Draggable = true

local UICorner = Instance.new("UICorner", ToggleBtn)
UICorner.CornerRadius = UDim.new(0, 6)

-- سیستمێکی جێگیر بۆ دڵنیابوونەوە لە کردنەوە و داخستن بە دوگمەکە
ToggleBtn.MouseButton1Click:Connect(function()
    local rGui = game:GetService("CoreGui")
    local rayfieldFrame = rGui:FindFirstChild("Rayfield") or rGui:FindFirstChild("Sena Hub")
    if rayfieldFrame then
        for _, frame in pairs(rayfieldFrame:GetChildren()) do
            if frame:IsA("Frame") or frame.Name == "Main" then
               frame.Visible = not frame.Visible
            end
        end
    end
end)
