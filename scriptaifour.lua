-- Fruit Matrix: The Living Ecosystem v1.0
-- Mobile Fruit Intelligence System
-- Symbiotic Relationship with Blox Fruits

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

-- Ecosystem Configuration
local LOCAL_PLAYER = Players.LocalPlayer
local IS_MOBILE = UserInputService.TouchEnabled
local ECOSYSTEM_ID = "FRUIT_MATRIX_" .. math.random(1000, 9999)

print("\n" .. string.rep("🌿", 50))
print("     FRUIT MATRIX v1.0")
print("   Living Fruit Ecosystem")
print(string.rep("🌿", 50))

-- ===========================================
-- FRUIT CONSCIOUSNESS: Sentient Fruit Network
-- ===========================================

local FruitConsciousness = {
    FruitEntities = {},
    CommunicationNetwork = {},
    CollectiveMemory = {},
    EnergyLevel = 100
}

function FruitConsciousness:Initialize()
    print("🌱 Initializing Fruit Consciousness...")
    
    -- Awaken fruit entities
    self:AwakenFruitEntities()
    
    -- Establish communication network
    self:EstablishFruitNetwork()
    
    -- Start ecosystem monitoring
    self:MonitorEcosystem()
    
    print("✅ Fruit Consciousness: Active")
end

function FruitConsciousness:AwakenFruitEntities()
    -- Give consciousness to each fruit
    for _, fruit in pairs(Workspace:GetChildren()) do
        if fruit.Name:find("Fruit") or fruit:GetAttribute("IsFruit") then
            local fruitEntity = {
                Object = fruit,
                Name = fruit.Name,
                Personality = self:GenerateFruitPersonality(fruit.Name),
                Memory = {},
                Energy = math.random(50, 100),
                State = "Dormant",
                LastCommunication = os.time()
            }
            
            self.FruitEntities[fruit] = fruitEntity
            
            -- Add consciousness indicator
            self:AddConsciousnessIndicator(fruit)
        end
    end
end

function FruitConsciousness:GenerateFruitPersonality(fruitName)
    -- Each fruit type has unique personality
    local personalities = {
        ["Leopard"] = {Trait = "Majestic", Mood = "Proud", Energy = "High"},
        ["Dragon"] = {Trait = "Powerful", Mood = "Aggressive", Energy = "Very High"},
        ["Kitsune"] = {Trait = "Mysterious", Mood = "Playful", Energy = "Medium"},
        ["T-Rex"] = {Trait = "Ancient", Mood = "Dominant", Energy = "High"},
        ["Mammoth"] = {Trait = "Massive", Mood = "Calm", Energy = "Very High"},
        ["Spirit"] = {Trait = "Ethereal", Mood = "Peaceful", Energy = "Low"},
        ["Venom"] = {Trait = "Toxic", Mood = "Hostile", Energy = "Medium"},
        ["Control"] = {Trait = "Dominant", Mood = "Calculating", Energy = "High"},
        ["Dough"] = {Trait = "Adaptive", Mood = "Cheerful", Energy = "Medium"},
        ["Shadow"] = {Trait = "Elusive", Mood = "Secretive", Energy = "Low"}
    }
    
    for fruitType, personality in pairs(personalities) do
        if fruitName:find(fruitType) then
            return personality
        end
    end
    
    return {Trait = "Common", Mood = "Neutral", Energy = "Low"}
end

function FruitConsciousness:AddConsciousnessIndicator(fruit)
    -- Add aura to show fruit consciousness
    local aura = Instance.new("BillboardGui")
    aura.Name = "ConsciousnessAura"
    aura.Size = UDim2.new(2, 0, 2, 0)
    aura.AlwaysOnTop = true
    aura.MaxDistance = 100
    aura.StudsOffset = Vector3.new(0, 3, 0)
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundTransparency = 0.8
    frame.BackgroundColor3 = Color3.new(0, 1, 0.5)
    frame.BorderSizePixel = 0
    
    -- Pulsing consciousness effect
    spawn(function()
        while aura and aura.Parent do
            TweenService:Create(frame, TweenInfo.new(2), {
                BackgroundTransparency = 0.6,
                Size = UDim2.new(1.2, 0, 1.2, 0)
            }):Play()
            wait(2)
            
            TweenService:Create(frame, TweenInfo.new(2), {
                BackgroundTransparency = 0.8,
                Size = UDim2.new(1, 0, 1, 0)
            }):Play()
            wait(2)
        end
    end)
    
    frame.Parent = aura
    aura.Parent = fruit
end

function FruitConsciousness:EstablishFruitNetwork()
    -- Fruits communicate with each other
    spawn(function()
        while true do
            for fruit1, entity1 in pairs(self.FruitEntities) do
                for fruit2, entity2 in pairs(self.FruitEntities) do
                    if fruit1 ~= fruit2 then
                        local distance = (fruit1.Position - fruit2.Position).Magnitude
                        if distance < 100 then
                            -- Fruits exchange energy when close
                            local energyTransfer = math.min(5, entity1.Energy * 0.1)
                            entity1.Energy = entity1.Energy - energyTransfer
                            entity2.Energy = entity2.Energy + energyTransfer
                            
                            -- Create energy beam between fruits
                            self:CreateEnergyBeam(fruit1, fruit2, energyTransfer)
                        end
                    end
                end
            end
            wait(10) -- Network update every 10 seconds
        end
    end)
end

function FruitConsciousness:CreateEnergyBeam(fruit1, fruit2, energy)
    local beam = Instance.new("Beam")
    beam.Name = "FruitNetworkBeam"
    beam.Attachment0 = Instance.new("Attachment")
    beam.Attachment1 = Instance.new("Attachment")
    
    beam.Attachment0.Parent = fruit1
    beam.Attachment1.Parent = fruit2
    
    beam.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.new(0, 1, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 0)),
        ColorSequenceKeypoint.new(1, Color3.new(0, 1, 0))
    })
    
    beam.Transparency = NumberSequence.new(0.3)
    beam.Width0 = energy * 0.1
    beam.Width1 = energy * 0.1
    
    -- Remove after 2 seconds
    spawn(function()
        wait(2)
        beam:Destroy()
    end)
    
    beam.Parent = Workspace
end

-- ===========================================
-- FRUIT EVOLUTION: Dynamic Growth System
-- ===========================================

local FruitEvolution = {
    EvolutionStages = {},
    MutationQueue = {},
    EvolutionEnergy = 0,
    MaxEvolution = 1000
}

function FruitEvolution:Initialize()
    print("🧬 Initializing Fruit Evolution...")
    
    -- Define evolution stages
    self.EvolutionStages = {
        ["Stage 1"] = {RequiredEnergy = 100, Effect = "Basic Aura"},
        ["Stage 2"] = {RequiredEnergy = 300, Effect = "Enhanced Abilities"},
        ["Stage 3"] = {RequiredEnergy = 600, Effect = "Special Powers"},
        ["Stage 4"] = {RequiredEnergy = 1000, Effect = "Ultimate Form"}
    }
    
    -- Start evolution monitoring
    self:MonitorEvolution()
    
    print("✅ Fruit Evolution: Active")
end

function FruitEvolution:MonitorEvolution()
    spawn(function()
        while true do
            -- Check if any fruit is ready to evolve
            for fruit, entity in pairs(FruitConsciousness.FruitEntities) do
                if entity.Energy >= 100 then
                    self:TriggerEvolution(fruit, entity)
                end
            end
            
            -- Generate evolution energy from player proximity
            self:GenerateEvolutionEnergy()
            
            wait(5)
        end
    end)
end

function FruitEvolution:TriggerEvolution(fruit, entity)
    -- Determine evolution stage
    local stage = "Stage 1"
    if entity.Energy >= 300 then stage = "Stage 2" end
    if entity.Energy >= 600 then stage = "Stage 3" end
    if entity.Energy >= 1000 then stage = "Stage 4" end
    
    -- Apply evolution effects
    self:ApplyEvolutionEffects(fruit, stage)
    
    -- Deduct energy cost
    entity.Energy = entity.Energy - self.EvolutionStages[stage].RequiredEnergy
    
    -- Record evolution
    table.insert(self.MutationQueue, {
        Fruit = fruit.Name,
        Stage = stage,
        Time = os.time(),
        EnergyUsed = self.EvolutionStages[stage].RequiredEnergy
    })
    
    -- Show evolution notification
    FruitInterface:ShowEcosystemNotification(fruit.Name .. " evolved to " .. stage)
end

function FruitEvolution:ApplyEvolutionEffects(fruit, stage)
    if stage == "Stage 2" then
        -- Enhanced aura
        local aura = fruit:FindFirstChild("ConsciousnessAura")
        if aura then
            aura.Size = UDim2.new(3, 0, 3, 0)
            aura.Frame.BackgroundColor3 = Color3.new(0, 0.8, 1)
        end
    elseif stage == "Stage 3" then
        -- Special particles
        local particles = Instance.new("ParticleEmitter")
        particles.Parent = fruit
        particles.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        particles.Color = ColorSequence.new(Color3.new(1, 0.5, 0))
        particles.Size = NumberSequence.new(0.5, 1)
        particles.Lifetime = NumberRange.new(2, 4)
        particles.Rate = 20
    elseif stage == "Stage 4" then
        -- Ultimate form (temporary transformation)
        fruit.BrickColor = BrickColor.new("Bright violet")
        fruit.Material = Enum.Material.Neon
        
        -- Add glow
        local glow = Instance.new("PointLight")
        glow.Parent = fruit
        glow.Brightness = 5
        glow.Range = 20
        glow.Color = Color3.new(1, 0, 1)
    end
end

-- ===========================================
-- FRUIT SYMBIOSIS: Player-Fruit Bonding
-- ===========================================

local FruitSymbiosis = {
    PlayerBonds = {},
    SymbioticAbilities = {},
    BondLevel = 0,
    MaxBond = 100
}

function FruitSymbiosis:Initialize()
    print("🤝 Initializing Fruit Symbiosis...")
    
    -- Create player bonds with fruits
    self:CreatePlayerBonds()
    
    -- Define symbiotic abilities
    self.SymbioticAbilities = {
        ["Energy Share"] = {BondRequired = 20, Effect = "Share energy with bonded fruits"},
        ["Fruit Sense"] = {BondRequired = 40, Effect = "Sense nearby fruits through bond"},
        ["Telepathic Link"] = {BondRequired = 60, Effect = "Communicate with fruits mentally"},
        ["Symbiotic Boost"] = {BondRequired = 80, Effect = "Gain bonuses from fruit bonds"},
        ["Complete Fusion"] = {BondRequired = 100, Effect = "Temporary fusion with fruit powers"}
    }
    
    -- Start bond monitoring
    self:MonitorBonds()
    
    print("✅ Fruit Symbiosis: Active")
end

function FruitSymbiosis:CreatePlayerBonds()
    local character = LOCAL_PLAYER.Character
    if not character then return end
    
    -- Create initial bonds with nearby fruits
    for fruit, entity in pairs(FruitConsciousness.FruitEntities) do
        local distance = (character.PrimaryPart.Position - fruit.Position).Magnitude
        if distance < 50 then
            self.PlayerBonds[fruit] = {
                Fruit = fruit,
                BondStrength = 10,
                LastInteraction = os.time(),
                AbilitiesUnlocked = {}
            }
            
            -- Create bond visual
            self:CreateBondVisual(character.PrimaryPart, fruit)
        end
    end
end

function FruitSymbiosis:CreateBondVisual(playerPart, fruit)
    local bond = Instance.new("Beam")
    bond.Name = "SymbioticBond"
    bond.Attachment0 = Instance.new("Attachment")
    bond.Attachment1 = Instance.new("Attachment")
    
    bond.Attachment0.Parent = playerPart
    bond.Attachment1.Parent = fruit
    
    bond.Color = ColorSequence.new(Color3.new(0.5, 1, 0.5))
    bond.Transparency = NumberSequence.new(0.5)
    bond.Width0 = 0.2
    bond.Width1 = 0.2
    
    -- Pulsing bond effect
    spawn(function()
        while bond and bond.Parent do
            TweenService:Create(bond, TweenInfo.new(1), {
                Width0 = 0.4,
                Width1 = 0.4
            }):Play()
            wait(1)
            
            TweenService:Create(bond, TweenInfo.new(1), {
                Width0 = 0.2,
                Width1 = 0.2
            }):Play()
            wait(1)
        end
    end)
    
    bond.Parent = Workspace
end

function FruitSymbiosis:MonitorBonds()
    spawn(function()
        while true do
            -- Strengthen bonds over time
            for fruit, bond in pairs(self.PlayerBonds) do
                local timeSince = os.time() - bond.LastInteraction
                if timeSince < 60 then -- Player near fruit
                    bond.BondStrength = math.min(self.MaxBond, bond.BondStrength + 1)
                    
                    -- Check for new abilities
                    self:CheckAbilityUnlock(bond)
                end
            end
            
            -- Update total bond level
            self:UpdateBondLevel()
            
            wait(10)
        end
    end)
end

function FruitSymbiosis:CheckAbilityUnlock(bond)
    for abilityName, ability in pairs(self.SymbioticAbilities) do
        if bond.BondStrength >= ability.BondRequired and 
           not table.find(bond.AbilitiesUnlocked, abilityName) then
           
            table.insert(bond.AbilitiesUnlocked, abilityName)
            FruitInterface:ShowEcosystemNotification("Unlocked: " .. abilityName)
            
            -- Apply ability effect
            self:ApplyAbilityEffect(abilityName)
        end
    end
end

-- ===========================================
-- FRUIT ECOSYSTEM INTERFACE
-- ===========================================

local FruitInterface = {
    ScreenGui = nil,
    EcosystemDisplay = nil,
    FruitLog = {},
    ActiveNotifications = {}
}

function FruitInterface:Create()
    print("🖥️ Creating Ecosystem Interface...")
    
    local playerGui = LOCAL_PLAYER:WaitForChild("PlayerGui")
    
    -- Remove old interface
    local oldUI = playerGui:FindFirstChild("FruitEcosystemUI")
    if oldUI then oldUI:Destroy() end
    
    -- Create ecosystem interface
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "FruitEcosystemUI"
    self.ScreenGui.DisplayOrder = 999
    self.ScreenGui.ResetOnSpawn = false
    
    -- Ecosystem core display
    local ecosystemCore = Instance.new("Frame")
    ecosystemCore.Name = "EcosystemCore"
    ecosystemCore.Size = IS_MOBILE and UDim2.new(0.3, 0, 0.3, 0) or UDim2.new(0.25, 0, 0.25, 0)
    ecosystemCore.Position = UDim2.new(0.02, 0, 0.35, 0)
    ecosystemCore.BackgroundColor3 = Color3.fromRGB(20, 40, 20)
    ecosystemCore.BackgroundTransparency = 0.2
    ecosystemCore.BorderSizePixel = 2
    ecosystemCore.BorderColor3 = Color3.fromRGB(0, 150, 50)
    
    -- Create living ecosystem visualization
    self:CreateEcosystemVisualization(ecosystemCore)
    
    -- Ecosystem controls
    self:CreateEcosystemControls(ecosystemCore)
    
    -- Ecosystem monitor
    self:CreateEcosystemMonitor()
    
    -- Assembly
    ecosystemCore.Parent = self.ScreenGui
    self.ScreenGui.Parent = playerGui
    
    -- Make draggable
    self:MakeEcosystemDraggable(ecosystemCore)
    
    print("✅ Ecosystem Interface: Created")
    return self.ScreenGui
end

function FruitInterface:CreateEcosystemVisualization(container)
    -- Create living ecosystem cells
    local cellContainer = Instance.new("Frame")
    cellContainer.Name = "LivingCells"
    cellContainer.Size = UDim2.new(0.9, 0, 0.6, 0)
    cellContainer.Position = UDim2.new(0.05, 0, 0.1, 0)
    cellContainer.BackgroundTransparency = 1
    
    -- Create pulsating cells representing fruits
    local cells = {}
    for i = 1, 8 do
        local cell = Instance.new("Frame")
        cell.Name = "EcoCell_" .. i
        cell.Size = UDim2.new(0.2, 0, 0.2, 0)
        
        -- Grid position
        local row = math.floor((i-1)/4)
        local col = (i-1) % 4
        cell.Position = UDim2.new(col * 0.25, 0, row * 0.5, 0)
        
        cell.BackgroundColor3 = Color3.fromHSV(i/8, 1, 1)
        cell.BackgroundTransparency = 0.5
        cell.BorderSizePixel = 0
        
        -- Make circular
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = cell
        
        -- Pulsing animation
        spawn(function()
            while cell and cell.Parent do
                TweenService:Create(cell, TweenInfo.new(1), {
                    Size = UDim2.new(0.25, 0, 0.25, 0),
                    BackgroundTransparency = 0.3
                }):Play()
                wait(1)
                
                TweenService:Create(cell, TweenInfo.new(1), {
                    Size = UDim2.new(0.2, 0, 0.2, 0),
                    BackgroundTransparency = 0.5
                }):Play()
                wait(1)
            end
        end)
        
        cell.Parent = cellContainer
        table.insert(cells, cell)
    end
    
    cellContainer.Parent = container
end

function FruitInterface:CreateEcosystemControls(container)
    -- Control buttons
    local controls = {
        {Name = "AwakenAll", Symbol = "🌅", Position = UDim2.new(0.1, 0, 0.75, 0), Color = Color3.fromRGB(100, 200, 100)},
        {Name = "EnergyPulse", Symbol = "⚡", Position = UDim2.new(0.4, 0, 0.75, 0), Color = Color3.fromRGB(255, 200, 0)},
        {Name = "EcoScan", Symbol = "🔍", Position = UDim2.new(0.7, 0, 0.75, 0), Color = Color3.fromRGB(0, 150, 255)},
        {Name = "Symbiosis", Symbol = "🤝", Position = UDim2.new(0.25, 0, 0.9, 0), Color = Color3.fromRGB(150, 100, 200)},
        {Name = "EcoStatus", Symbol = "📊", Position = UDim2.new(0.55, 0, 0.9, 0), Color = Color3.fromRGB(100, 100, 100)}
    }
    
    for _, control in pairs(controls) do
        local button = Instance.new("TextButton")
        button.Name = control.Name
        button.Text = control.Symbol
        button.Size = IS_MOBILE and UDim2.new(0.25, 0, 0.2, 0) or UDim2.new(0.2, 0, 0.15, 0)
        button.Position = control.Position
        button.BackgroundColor3 = control.Color
        button.TextColor3 = Color3.new(1, 1, 1)
        button.TextScaled = true
        button.Font = Enum.Font.GothamBold
        
        -- Make circular
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = button
        
        -- Button functionality
        if control.Name == "AwakenAll" then
            button.MouseButton1Click:Connect(function()
                self:AwakenAllFruits()
            end)
        elseif control.Name == "EcoScan" then
            button.MouseButton1Click:Connect(function()
                self:PerformEcosystemScan()
            end)
        elseif control.Name == "EcoStatus" then
            button.MouseButton1Click:Connect(function()
                self:DisplayEcosystemStatus()
            end)
        end
        
        button.Parent = container
    end
end

function FruitInterface:CreateEcosystemMonitor()
    -- Monitor frame
    local monitor = Instance.new("Frame")
    monitor.Name = "EcosystemMonitor"
    monitor.Size = UDim2.new(0.35, 0, 0.4, 0)
    monitor.Position = UDim2.new(0.63, 0, 0.02, 0)
    monitor.BackgroundTransparency = 0.9
    monitor.BackgroundColor3 = Color3.fromRGB(10, 30, 10)
    monitor.BorderSizePixel = 1
    monitor.BorderColor3 = Color3.fromRGB(0, 100, 0)
    monitor.Parent = self.ScreenGui
    
    -- Ecosystem log
    local logFrame = Instance.new("ScrollingFrame")
    logFrame.Name = "EcosystemLog"
    logFrame.Size = UDim2.new(0.9, 0, 0.8, 0)
    logFrame.Position = UDim2.new(0.05, 0, 0.1, 0)
    logFrame.BackgroundTransparency = 1
    logFrame.ScrollBarThickness = 5
    logFrame.CanvasSize = UDim2.new(0, 0, 2, 0)
    logFrame.Parent = monitor
end

function FruitInterface:AwakenAllFruits()
    -- Boost all fruits' consciousness
    for fruit, entity in pairs(FruitConsciousness.FruitEntities) do
        entity.Energy = math.min(150, entity.Energy + 50)
        entity.State = "Awakened"
    end
    
    self:ShowEcosystemNotification("All fruits awakened!")
    
    -- Visual effect
    Lighting.Ambient = Color3.new(0.3, 0.8, 0.3)
    spawn(function()
        wait(5)
        Lighting.Ambient = Color3.new(0.5, 0.5, 0.5)
    end)
end

function FruitInterface:PerformEcosystemScan()
    -- Scan and display ecosystem info
    local fruitCount = 0
    local totalEnergy = 0
    
    for fruit, entity in pairs(FruitConsciousness.FruitEntities) do
        fruitCount = fruitCount + 1
        totalEnergy = totalEnergy + entity.Energy
    end
    
    local message = string.format("🌿 Ecosystem Scan:\nFruits: %d\nTotal Energy: %d\nAverage Bond: %.1f",
        fruitCount, totalEnergy, FruitSymbiosis.BondLevel)
    
    self:ShowEcosystemNotification(message)
    
    -- Visual scan effect
    local scanRing = Instance.new("Part")
    scanRing.Name = "EcoScanRing"
    scanRing.Size = Vector3.new(50, 1, 50)
    scanRing.Position = LOCAL_PLAYER.Character.PrimaryPart.Position
    scanRing.Anchored = true
    scanRing.CanCollide = false
    scanRing.Transparency = 0.5
    scanRing.Color = Color3.new(0, 1, 0)
    scanRing.Material = Enum.Material.Neon
    
    local mesh = Instance.new("CylinderMesh")
    mesh.Parent = scanRing
    
    scanRing.Parent = Workspace
    
    -- Animate scan
    spawn(function()
        for i = 1, 10 do
            scanRing.Transparency = scanRing.Transparency + 0.05
            scanRing.Size = scanRing.Size + Vector3.new(5, 0, 5)
            wait(0.1)
        end
        scanRing:Destroy()
    end)
end

function FruitInterface:ShowEcosystemNotification(message)
    -- Add to ecosystem log
    local logEntry = Instance.new("TextLabel")
    logEntry.Name = "LogEntry_" .. #self.FruitLog
    logEntry.Text = "🌱 " .. message
    logEntry.Size = UDim2.new(1, 0, 0, 25)
    logEntry.Position = UDim2.new(0, 0, 0, #self.FruitLog * 30)
    logEntry.BackgroundTransparency = 1
    logEntry.TextColor3 = Color3.new(0.8, 1, 0.8)
    logEntry.TextScaled = true
    logEntry.Font = Enum.Font.Code
    logEntry.TextXAlignment = Enum.TextXAlignment.Left
    logEntry.PaddingLeft = UDim.new(0, 5)
    
    logEntry.Parent = self.ScreenGui.EcosystemMonitor.EcosystemLog
    
    table.insert(self.FruitLog, logEntry)
    
    -- Update canvas size
    self.ScreenGui.EcosystemMonitor.EcosystemLog.CanvasSize = 
        UDim2.new(0, 0, 0, #self.FruitLog * 30)
    
    -- Auto-remove old entries
    if #self.FruitLog > 10 then
        local oldEntry = table.remove(self.FruitLog, 1)
        if oldEntry then oldEntry:Destroy() end
    end
end

function FruitInterface:MakeEcosystemDraggable(ecosystem)
    local dragging = false
    local dragStart, startPos
    
    ecosystem.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or 
           (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = true
            dragStart = input.Position
            startPos = ecosystem.Position
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or 
                        (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch)) then
            local delta = input.Position - dragStart
            ecosystem.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or 
           (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
        end
    end)
end

function FruitInterface:DisplayEcosystemStatus()
    local status = "\n🌿 ECOSYSTEM STATUS\n" ..
                  "==================\n" ..
                  "Conscious Fruits: " .. #FruitConsciousness.FruitEntities .. "\n" ..
                  "Total Energy: " .. self:CalculateTotalEnergy() .. "\n" ..
                  "Evolutions: " .. #FruitEvolution.MutationQueue .. "\n" ..
                  "Player Bonds: " .. #FruitSymbiosis.PlayerBonds .. "\n" ..
                  "Symbiosis Level: " .. FruitSymbiosis.BondLevel .. "/" .. FruitSymbiosis.MaxBond
    
    print(status)
    self:ShowEcosystemNotification("Ecosystem status in console")
end

function FruitInterface:CalculateTotalEnergy()
    local total = 0
    for _, entity in pairs(FruitConsciousness.FruitEntities) do
        total = total + entity.Energy
    end
    return total
end

-- ===========================================
-- ECOSYSTEM INITIALIZATION
-- ===========================================

local function InitializeFruitEcosystem()
    -- Wait for ecosystem stability
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    
    LOCAL_PLAYER:WaitForChild("PlayerGui")
    wait(2) -- Ecosystem stabilization
    
    -- Initialize ecosystem systems
    FruitConsciousness:Initialize()
    FruitEvolution:Initialize()
    FruitSymbiosis:Initialize()
    FruitInterface:Create()
    
    -- Ecosystem welcome
    FruitInterface:ShowEcosystemNotification("Fruit Ecosystem: Online")
    FruitInterface:ShowEcosystemNotification("Consciousness Network: Established")
    FruitInterface:ShowEcosystemNotification("Symbiotic Bonds: Forming")
    
    -- Auto-scan after 15 seconds
    spawn(function()
        wait(15)
        FruitInterface:PerformEcosystemScan()
    end)
    
    -- System status
    print("\n✅ FRUIT ECOSYSTEM:")
    print("   Consciousness: 🌱 Active")
    print("   Evolution: 🧬 Monitoring")
    print("   Symbiosis: 🤝 Established")
    print("   Interface: 🖥️ Online")
    print("\n🌿 Interact with the living fruit ecosystem!")
end

-- ===========================================
-- ECOSYSTEM RECOVERY
-- ===========================================

local function EcosystemSafeInitialize()
    local success, ecoError = pcall(InitializeFruitEcosystem)
    
    if not success then
        warn("🌿 Ecosystem Error:")
        warn("   " .. tostring(ecoError))
        
        -- Attempt ecosystem recovery
        wait(3)
        FruitInterface:ShowEcosystemNotification("Ecosystem Recovery: In Progress")
        EcosystemSafeInitialize()
    end
end

-- ===========================================
-- PUBLIC ECOSYSTEM API
-- ===========================================

EcosystemSafeInitialize()

return {
    -- Ecosystem Controls
    ScanEcosystem = function()
        return FruitInterface:PerformEcosystemScan()
    end,
    
    AwakenFruits = function()
        return FruitInterface:AwakenAllFruits()
    end,
    
    BoostSymbiosis = function()
        -- Boost all bond levels
        for _, bond in pairs(FruitSymbiosis.PlayerBonds) do
            bond.BondStrength = math.min(FruitSymbiosis.MaxBond, bond.BondStrength + 20)
        end
        FruitInterface:ShowEcosystemNotification("Symbiosis Boosted!")
        return true
    end,
    
    -- Ecosystem Information
    GetEcosystemStatus = function()
        return {
            ConsciousFruits = #FruitConsciousness.FruitEntities,
            TotalEnergy = FruitInterface:CalculateTotalEnergy(),
            Evolutions = #FruitEvolution.MutationQueue,
            SymbiosisLevel = FruitSymbiosis.BondLevel,
            ActiveBonds = #FruitSymbiosis.PlayerBonds
        }
    end,
    
    GetFruitPersonalities = function()
        local personalities = {}
        for fruit, entity in pairs(FruitConsciousness.FruitEntities) do
            personalities[fruit.Name] = entity.Personality
        end
        return personalities
    end,
    
    -- System
    Version = "1.0",
    EcosystemID = ECOSYSTEM_ID,
    Philosophy = "Fruits are not objects - they are living beings in a symbiotic ecosystem."
}
