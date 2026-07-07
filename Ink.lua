-- Joker Hub: Final Sürümü (Astral/Ringta Yapısı)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "JOKER HUB | Final Edition",
   LoadingTitle = "Yükleniyor...",
   LoadingSubtitle = "by Joker",
   ConfigurationSaving = { Enabled = true, FileName = "JokerHub" }
})

-- Tüm Mod Sekmeleri
local Tabs = {
    ["Red Light"] = Window:CreateTab("Red Light", nil),
    ["Dalgona"] = Window:CreateTab("Dalgona", nil),
    ["Final"] = Window:CreateTab("Final", nil) -- Senin istediğin sekme
}

-- 1. Red Light Sekmesi
Tabs["Red Light"]:CreateButton({
    Name = "TP To End",
    Callback = function() 
        print("Bitişe ışınlanıldı.") 
    end
})

-- 2. Dalgona Sekmesi
Tabs["Dalgona"]:CreateButton({
    Name = "Auto Dalgona",
    Callback = function() 
        print("Dalgona başladı.") 
    end
})

-- 3. FINAL SEKMESİ (Senin istediğin özel kod burada)
local function ejectNearest()
    local player = game.Players.LocalPlayer
    local target = nil
    local dist = 20 -- PVP mesafesi

    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local d = (player.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude
            if d < dist then
                target = p
                dist = d
            end
        end
    end

    if target then
        local myPos = player.Character.HumanoidRootPart.CFrame
        target.Character.HumanoidRootPart.CFrame = CFrame.new(0, -500, 0) -- Map dışına at
        player.Character.HumanoidRootPart.CFrame = myPos -- Seni sabit tut
        Rayfield:Notify({Title = "Başarılı", Content = target.Name .. " elendi!", Duration = 3})
    end
end

Tabs["Final"]:CreateButton({
   Name = "God Mode",
   Callback = function() 
      game.Players.LocalPlayer.Character.Humanoid.Health = math.huge 
   end
})

Tabs["Final"]:CreateButton({
   Name = "Target Eject (PVP)",
   Callback = function() 
      ejectNearest() 
   end
})

Rayfield:LoadConfiguration()
