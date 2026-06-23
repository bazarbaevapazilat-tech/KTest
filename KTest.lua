-- === NAGI-HUB: UNIVERSAL ESP (FIND EVERYTHING) ===
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

_G.NagiESP = {Enabled = false, Rainbow = false}

-- Функция для радужного цвета
local function getRainbow(speed)
    return Color3.fromHSV(tick() * speed % 1, 1, 1)
end

RunService.RenderStepped:Connect(function()
    if not _G.NagiESP.Enabled then return end

    for _, v in pairs(workspace:GetDescendants()) do
        -- Ищем любой объект, который является RootPart, кроме твоего собственного
        if v:IsA("BasePart") and (v.Name == "HumanoidRootPart" or v.Name == "Torso") then
            if v.Parent == LocalPlayer.Character then continue end

            -- ESP Box
            if not v:FindFirstChild("NagiESP_Box") then
                local box = Instance.new("BoxHandleAdornment", v)
                box.Name = "NagiESP_Box"
                box.Size = Vector3.new(4, 6, 4)
                box.AlwaysOnTop = true
                box.ZIndex = 1
            end
            
            -- Радужный цвет или красный
            v.NagiESP_Box.Color3 = _G.NagiESP.Rainbow and getRainbow(0.5) or Color3.fromRGB(255, 0, 0)
        end
    end
end)
