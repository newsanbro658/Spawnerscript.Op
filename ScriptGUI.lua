local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/library", true))()

-- Main Window
local tab = library:CreateWindow("🔥 Newsan Scripts 🔥")

-- ========================
-- 🌱 Seed Spawner Folder
-- ========================
local seedFolder = tab:AddFolder("🌱 Seed Spawner")

local seedName = "Carrot"
local seedAmount = 1

seedFolder:AddBox({
    text = "Enter Seed Name",
    flag = "seed_name",
    callback = function(value)
        seedName = value
    end
})

seedFolder:AddBox({
    text = "Enter Amount",
    flag = "seed_amount",
    callback = function(value)
        seedAmount = tonumber(value) or 1
    end
})

seedFolder:AddButton({
    text = "Spawn Seed",
    flag = "spawn_seed",
    callback = function()
        local rs = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("AdminSeedGive")
        for i = 1, seedAmount do
            local args = {seedName}
            pcall(function() rs:FireServer(unpack(args)) end)
        end
    end
})

-- ========================
-- 🐾 Pet Spawner Folder
-- ========================
local petFolder = tab:AddFolder("🐾 Pet Spawner")

local petName = "Triceratops"
local petWeight = 1

petFolder:AddBox({
    text = "Enter Pet Name",
    flag = "pet_name",
    callback = function(value)
        petName = value
    end
})

petFolder:AddBox({
    text = "Enter Weight (Scale)",
    flag = "pet_weight",
    callback = function(value)
        petWeight = tonumber(value) or 1
    end
})

petFolder:AddButton({
    text = "Spawn Pet",
    flag = "spawn_pet",
    callback = function()
        local rs = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("AdminGivePet")
        local args = {
            petName,
            {scale = petWeight, level = 1, age = 1}
        }
        pcall(function() rs:FireServer(unpack(args)) end)
    end
})

-- ========================
-- 💦 Sprinkler Spawner Folder
-- ========================
local sprinklerFolder = tab:AddFolder("💦 Sprinkler Spawner")

local sprinklers = {"Grandmaster Sprinkler", "Godly Sprinkler", "Master Sprinkler", "Basic Sprinkler", "Advanced Sprinkler"}
local selectedSprinkler = sprinklers[1]
local sprinklerAmount = 1

sprinklerFolder:AddList({
    text = "Select Sprinkler",
    values = sprinklers,
    callback = function(value)
        selectedSprinkler = value
    end
})

sprinklerFolder:AddBox({
    text = "Enter Amount",
    flag = "sprinkler_amount",
    callback = function(value)
        sprinklerAmount = tonumber(value) or 1
    end
})

sprinklerFolder:AddButton({
    text = "Get Sprinkler",
    flag = "get_sprinkler",
    callback = function()
        local rs = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("GearShopController")
        for i = 1, sprinklerAmount do
            local args = {selectedSprinkler}
            pcall(function() rs:FireServer(unpack(args)) end)
        end
    end
})

-- ========================
-- Initialize GUI
-- ========================
library:Close()
library:Init()
