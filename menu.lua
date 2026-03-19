-- Fly Only (Fixed)

local player = game.Players.LocalPlayer

-- GUI
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local ButtonFly = Instance.new("TextButton")

ScreenGui.Parent = game.CoreGui
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 200, 0, 100)
Frame.Position = UDim2.new(0.1, 0, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(255,255,255)
Frame.Active = true
Frame.Draggable = true

-- Button
ButtonFly.Parent = Frame
ButtonFly.Size = UDim2.new(1, 0, 1, 0)
ButtonFly.Text = "Fly 🚀"
ButtonFly.TextColor3 = Color3.fromRGB(0,0,0)

local flying = false
local bodyVel = nil
local conn = nil

ButtonFly.MouseButton1Click:Connect(function()
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    flying = not flying

    if flying then
        if bodyVel then bodyVel:Destroy() end

        bodyVel = Instance.new("BodyVelocity")
        bodyVel.MaxForce = Vector3.new(1,1,1) * 100000
        bodyVel.Velocity = Vector3.new(0,0,0)
        bodyVel.Parent = hrp

        conn = game:GetService("RunService").RenderStepped:Connect(function()
            if flying and bodyVel and bodyVel.Parent then
                bodyVel.Velocity = workspace.CurrentCamera.CFrame.LookVector * 50
            end
        end)
    else
        if bodyVel then
            bodyVel:Destroy()
            bodyVel = nil
        end
        if conn then
            conn:Disconnect()
            conn = nil
        end
    end
end)
