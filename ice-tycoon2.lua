-- // Load INSui UI Library
local Lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/neaxusxgod-png/INS-ui/main/uilib.min.lua"))() or INSui

-- // Create main window
local win = Lib:CreateWindow({
    title = "Revo Ice Tycoon 2",
    subtitle = "teleport hub",
    size = Vector2.new(600, 500),
    menuKey = "p",
    configName = "revo_icetycoon2",
    startOpen = true,
    theme = { accentA = Color3.fromRGB(0, 180, 255) }
})

-- // Main tab
local mainTab = win:Tab("Teleports", "compass")

-- // Teleport function
local function TeleportTo(pos)
    local char = game.Players.LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = CFrame.new(pos.X, pos.Y, pos.Z)
        task.wait(0.2)
    end
end

-- // Section: Locations
local locSec = mainTab:Section("Locations", "Left")

locSec:Button("Castle", function()
    TeleportTo(Vector3.new(-399.3999, 158.4000, 293.4225))
end)

locSec:Button("Spawn", function()
    TeleportTo(Vector3.new(-75.4810, 3.0000, -113.6003))
end)

locSec:Button("Bank", function()
    TeleportTo(Vector3.new(-282.8109, 12.8000, -666.5409))
end)

locSec:Button("Tower", function()
    TeleportTo(Vector3.new(38.3497, 47.6000, -275.7242))
end)

-- // Section: Crystals
local crySec = mainTab:Section("Crystals", "Right")

crySec:Button("Crystal 1", function()
    TeleportTo(Vector3.new(-657.5496, 106.8718, 322.0051))
end)

crySec:Button("Crystal 2", function()
    TeleportTo(Vector3.new(-361.1014, 41.7573, -549.5432))
end)

crySec:Button("Crystal 3", function()
    TeleportTo(Vector3.new(30.1389, -98.8484, -33.6061))
end)

crySec:Button("Crystal 4", function()
    TeleportTo(Vector3.new(-1.4993, -41.8386, 153.1414))
end)

-- // Section: Trophies
local troSec = mainTab:Section("Trophies", "Left")

troSec:Button("Trophy 1", function()
    TeleportTo(Vector3.new(97.2824, 182.4000, -298.1010))
end)

troSec:Button("Trophy 2", function()
    TeleportTo(Vector3.new(-606.5652, 158.4000, 293.2829))
end)

troSec:Button("Trophy 3", function()
    TeleportTo(Vector3.new(-347.3564, 7.0400, -79.8491))
end)

-- // Settings tab with current position display
local settingsTab = win:Tab("Settings", "cog")
local infoSec = settingsTab:Section("Info", "Left")

infoSec:Label("Current Position:")
local posLabel = infoSec:Label("0, 0, 0")

task.spawn(function()
    while true do
        local char = game.Players.LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            posLabel:SetText(string.format("%.1f, %.1f, %.1f", hrp.Position.X, hrp.Position.Y, hrp.Position.Z))
        end
        task.wait(0.3)
    end
end)

-- // Auto-save config
Lib:SetAutoSave(true)

print("Revo Ice Tycoon 2 Teleport Hub loaded! Press P to open menu.")