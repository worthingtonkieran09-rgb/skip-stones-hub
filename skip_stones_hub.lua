-- SKIP STONES FOR ANIMALS HUB
-- Game ID: 112913796254125
-- Experimental client-side input demo. Game-specific automation is not verified.

local Players = game:GetService("Players")
local VIM = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local running = false

local gui = Instance.new("ScreenGui")
gui.Name = "SkipStonesHub"
gui.ResetOnSpawn = false

local parent = (gethui and gethui()) or game:GetService("CoreGui")
gui.Parent = parent

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(270, 230)
main.Position = UDim2.new(0.5, -135, 0.5, -115)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 42)
title.BackgroundColor3 = Color3.fromRGB(145, 25, 190)
title.Text = "SKIP STONES HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = main

local function makeButton(text, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -24, 0, 38)
    button.Position = UDim2.fromOffset(12, y)
    button.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
    button.Text = text
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = main

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = button
    return button
end

local throwButton = makeButton("AUTO THROW: OFF", 57)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.fromOffset(10, 105)
status.BackgroundTransparency = 1
status.Text = "Status: Ready"
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.TextSize = 13
status.Font = Enum.Font.Gotham
status.Parent = main

local closeButton = makeButton("CLOSE HUB", 155)
local minimizeButton = makeButton("MINIMIZE", 200)

throwButton.MouseButton1Click:Connect(function()
    running = not running

    if running then
        throwButton.Text = "AUTO THROW: ON"
        throwButton.BackgroundColor3 = Color3.fromRGB(30, 150, 65)
        status.Text = "Status: Experimental input active"

        task.spawn(function()
            while running and gui.Parent do
                local camera = workspace.CurrentCamera
                if camera then
                    local size = camera.ViewportSize
                    local x, y = size.X / 2, size.Y / 2

                    pcall(function()
                        VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
                        task.wait(0.05)
                        VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
                    end)
                end
                task.wait(1.2)
            end
        end)
    else
        throwButton.Text = "AUTO THROW: OFF"
        throwButton.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
        status.Text = "Status: Stopped"
    end
end)

closeButton.MouseButton1Click:Connect(function()
    running = false
    gui:Destroy()
end)

minimizeButton.MouseButton1Click:Connect(function()
    for _, child in ipairs(main:GetChildren()) do
        if child ~= title and child ~= minimizeButton then
            child.Visible = not child.Visible
        end
    end
end)
