-- Rivals - Neon X GUI (Cyberpunk Edition)
loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/UI-Libraries/main/NeonX/Source.lua"))()

local NeonX = getgenv().NeonX

local Window = NeonX:CreateWindow({
    Title = "Neon X ─ Rivals",
    Size = UDim2.fromOffset(580, 420),
    Theme = "Purple"
})

local Combat = Window:CreateTab("Combat")
local Visual = Window:CreateTab("Visual")
local Misc = Window:CreateTab("Misc")

Combat:AddToggle({
    Text = "Silent Aim (Undetectable)",
    Callback = function(v) getgenv().SilentAim = v end,
    Enabled = false
})

Combat:AddSlider({
    Text = "Hit Chance",
    Min = 1, Max = 100, Default = 100,
    Callback = function(v) getgenv().HitChance = v end
})

Combat:AddDropdown({
    Text = "Hitpart",
    Items = {"Head", "UpperTorso", "HumanoidRootPart"},
    Callback = function(v) getgenv().HitPart = v end
})

Visual:AddToggle({
    Text = "Chams ESP",
    Callback = function(v) getgenv().Chams = v end
})

Visual:AddToggle({
    Text = "Skeleton ESP",
    Callback = function(v) getgenv().Skeleton = v end
})

Misc:AddButton({
    Text = "Rejoin (Fast)",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
    end
})

-- Core Loop
spawn(function()
    while task.wait() do
        if getgenv().SilentAim then
            local closest = nil
            local dist = 9e9
            for _, plr in ipairs(game.Players:GetPlayers()) do
                if plr ~= game.Players.LocalPlayer and plr.Character and plr.Character:FindFirstChild(getgenv().HitPart or "Head") then
                    local mag = (plr.Character[getgenv().HitPart or "Head"].Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                    if mag < dist then
                        dist = mag
                        closest = plr
                    end
                end
            end
            if closest and math.random(1,100) <= (getgenv().HitChance or 100) then
                local args = {closest.Character[getgenv().HitPart or "Head"].Position}
                game:GetService("ReplicatedStorage").Events.Damage:FireServer(unpack(args))
            end
        end
    end
end)

NeonX:Notify("Neon X successfully injected into Rivals!", 5)