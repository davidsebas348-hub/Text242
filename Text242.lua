-- ===== TOGGLE =====
if _G.ANTI_STUN then
    _G.ANTI_STUN = false
    print("ANTI STUN: OFF")
    return
end

_G.ANTI_STUN = true
print("ANTI STUN: ON")

-- ===============================
-- TU SCRIPT ORIGINAL (NO TOCADO)
-- ===============================

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- CONFIG
local MOVE_SPEED = 18     -- studs/segundo cuando estás stuneado
local SMOOTH = 0.35       -- suavizado (0.25 - 0.45 recomendado)

local function getChar()
    local char = player.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    return char, hum, root
end

RunService.RenderStepped:Connect(function(dt)
    if not _G.ANTI_STUN then return end

    local char, hum, root = getChar()
    if not char or not hum or not root then return end

    -- 🔴 SOLO cuando el juego te pone speed = 0 (stun)
    if hum.WalkSpeed ~= 0 then return end

    -- mover hacia adelante aunque estés stuneado
    local dir = root.CFrame.LookVector
    local targetPos = root.Position + dir * MOVE_SPEED * dt
    local targetCF = CFrame.new(targetPos, targetPos + dir)

    -- movimiento suave (anti-teleport)
    root.CFrame = root.CFrame:Lerp(targetCF, SMOOTH)
end)
