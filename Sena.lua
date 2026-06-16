-- Sena Hub - Orion UI & Anti-Glitch Safe Harvest
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

local Window = OrionLib:MakeWindow({
    Name = "Sena Hub", 
    HidePremium = true, 
    SaveConfig = false, 
    ConfigFolder = "SenaConfig",
    IntroText = "Sena Premium Loading..."
})

local MainTab = Window:MakeTab({
    Name = "Farming",
    Icon = "rbxassetid://4483345998",
    Premium = false
})

_G.AutoHarvest = false

MainTab:AddToggle({
    Name = "Auto Harvest My Garden",
    Default = false,
    Callback = function(Value)
        _G.AutoHarvest = Value
    end    
})

-- لۆجیکی پێشکەوتوو بۆ ڕێگریکردن لە کردنەوەی بەشی سکین و تێکچوونی یارییەکە
task.spawn(function()
    while true do
        task.wait(0.25)
        if _G.AutoHarvest then
            local player = game.Players.LocalPlayer
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                for _, obj in pairs(workspace:GetDescendants()) do
                    if _G.AutoHarvest == false then break end
                    
                    -- تەنها پشکنین بۆ ئەو بەشانە دەکات کە کاری دروێنەکردن دەکەن
                    if obj:IsA("ProximityPrompt") then
                        -- دڵنیابوونەوە لەوەی تەنها بەشی Harvest داگیرساوە نەک Skin یان شتی تر
                        local objectName = obj.ObjectText:lower()
                        local actionName = obj.ActionText:lower()
                        
                        if objectName:find("harvest") or actionName:find("harvest") or objectName == "" then
                            local parentPart = obj.Parent
                            if parentPart and parentPart:IsA("BasePart") then
                                local distance = (char.HumanoidRootPart.Position - parentPart.Position).Magnitude
                                -- تەنها مەودای نزیک لە خۆت (ناو گاردنی خۆت)
                                if distance <= 30 then
                                    fireproximityprompt(obj)
                                end
                            end
                        end
                    elseif obj:IsA("ClickDetector") then
                        -- ئەگەر کلیک دیتێکتەر بوو، دڵنیادەبێتەوە کە ناوی مۆدێلەکە هی گۆڕینی سکین نییە
                        local parentPart = obj.Parent
                        if parentPart and parentPart:IsA("BasePart") and not parentPart.Name:lower():find("skin") then
                            local distance = (char.HumanoidRootPart.Position - parentPart.Position).Magnitude
                            if distance <= 30 then
                                fireclickdetector(obj)
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- دروستکردنی دوگمەی سەر شاشە بۆ کردنەوە و داخستن بە دیزاینێکی زۆر جوان
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("SenaOrionGui") then
    CoreGui.SenaOrionGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "SenaOrionGui"

local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 110, 0, 45)
ToggleBtn.Position = UDim2.new(0, 15, 0.3, 0)
ToggleBtn.Text = "Sena Menu"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ToggleBtn.TextColor3 = Color3.fromRGB(0, 150, 255) -- ڕەنگی نووسینی شین بۆ جوانی
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 14
ToggleBtn.BorderSizePixel = 0
ToggleBtn.ClipsDescendants = true

-- دروستکردنی لێواری خڕ بۆ دوگمەکە
local UICorner = Instance.new("UICorner", ToggleBtn)
UICorner.CornerRadius = UDim.new(0, 8)

ToggleBtn.Active = true
ToggleBtn.Draggable = true

-- باشترین سیستم بۆ کردنەوە و داخستن بێ هیچ کێشەیەک
ToggleBtn.MouseButton1Click:Connect(function()
    local cGui = game:GetService("CoreGui")
    local orionFrame = cGui:FindFirstChild("Orion")
    if orionFrame then
        for _, v in pairs(orionFrame:GetChildren()) do
            if v:IsA("Frame") then
                v.Visible = not v.Visible
            end
        end
    end
end)

OrionLib:Init()
