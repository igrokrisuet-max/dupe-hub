local LINK = "https://roblox.com.sy/communities/8430734661/"

local gui = Instance.new("ScreenGui")
gui.Name = "DupeHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = game:GetService("CoreGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 240, 0, 280)
main.Position = UDim2.new(0.5, -120, 0.5, -140)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(80, 80, 90)
stroke.Thickness = 1
stroke.Parent = main

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 50)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 18, 22))
})
gradient.Rotation = 90
gradient.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBlack
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Text = "DUPE HUB"
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 16)
subtitle.Position = UDim2.new(0, 0, 0, 32)
subtitle.BackgroundTransparency = 1
subtitle.Font = Enum.Font.GothamMedium
subtitle.TextSize = 10
subtitle.TextColor3 = Color3.fromRGB(160, 160, 170)
subtitle.Text = "DUPE FOR ALL GEMS"
subtitle.Parent = main

local divider = Instance.new("Frame")
divider.Size = UDim2.new(0.9, 0, 0, 1)
divider.Position = UDim2.new(0.05, 0, 0, 52)
divider.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
divider.BorderSizePixel = 0
divider.Parent = main

local reqText = Instance.new("TextLabel")
reqText.Size = UDim2.new(0.85, 0, 0, 40)
reqText.Position = UDim2.new(0.075, 0, 0, 62)
reqText.BackgroundTransparency = 1
reqText.Font = Enum.Font.GothamMedium
reqText.TextSize = 11
reqText.TextColor3 = Color3.fromRGB(200, 200, 210)
reqText.TextWrapped = true
reqText.TextYAlignment = Enum.TextYAlignment.Top
reqText.Text = "Чтобы использовать скрипт, нужно вступить в группу по ссылке ниже."
reqText.Parent = main

local copyBtn = Instance.new("TextButton")
copyBtn.Size = UDim2.new(0.85, 0, 0, 30)
copyBtn.Position = UDim2.new(0.075, 0, 0, 110)
copyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
copyBtn.Font = Enum.Font.GothamBold
copyBtn.TextSize = 11
copyBtn.Text = "Копировать ссылку"
copyBtn.AutoButtonColor = false
copyBtn.Parent = main

local copyCorner = Instance.new("UICorner")
copyCorner.CornerRadius = UDim.new(0, 6)
copyCorner.Parent = copyBtn

copyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(LINK)
        copyBtn.Text = "Скопировано!"
        task.wait(1.5)
        copyBtn.Text = "Копировать ссылку"
    end
end)

local checkBtn = Instance.new("TextButton")
checkBtn.Size = UDim2.new(0.85, 0, 0, 40)
checkBtn.Position = UDim2.new(0.075, 0, 0, 150)
checkBtn.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
checkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
checkBtn.Font = Enum.Font.GothamBold
checkBtn.TextSize = 13
checkBtn.Text = "Проверить"
checkBtn.AutoButtonColor = false
checkBtn.Parent = main

local checkCorner = Instance.new("UICorner")
checkCorner.CornerRadius = UDim.new(0, 8)
checkCorner.Parent = checkBtn

local checkGradient = Instance.new("UIGradient")
checkGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 90, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 50, 220))
})
checkGradient.Rotation = 45
checkGradient.Parent = checkBtn

local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.85, 0, 0, 20)
status.Position = UDim2.new(0.075, 0, 0, 198)
status.BackgroundTransparency = 1
status.Font = Enum.Font.GothamMedium
status.TextSize = 11
status.TextColor3 = Color3.fromRGB(255, 80, 80)
status.Text = ""
status.Parent = main

checkBtn.MouseButton1Click:Connect(function()
    status.Text = "Вы не вступили в группу"
end)
