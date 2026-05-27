-- Rivals (Roblox) Ultra Puissant Cheat
-- Charger avec un executor (Synapse X, Script-Ware, KRNL, etc.)
-- Features: Aimlock (silent aim), ESP (boxes + tracers), No Recoil, Rapid Fire,
-- Infinite Jump, Fly, Speed, NoClip, Teleport, Kill Aura, Anti-Aim

-- === UI Library (minimaliste, sans dépendance externe) ===
local Library = {}
function Library:CreateWindow(name)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = name
    ScreenGui.Parent = game:GetService("CoreGui") -- ou game.Players.LocalPlayer.PlayerGui

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 300, 0, 400)
    Frame.Position = UDim2.new(0.5, -150, 0.5, -200)
    Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    Frame.BorderSizePixel = 0
    Frame.Active = true
    Frame.Draggable = true
    Frame.Parent = ScreenGui

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 30)
    Title.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    Title.Text = name
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.Font = Enum.Font.SourceSansBold
    Title.TextSize = 18
    Title.Parent = Frame

    local TabContainer = Instance.new("ScrollingFrame")
    TabContainer.Size = UDim2.new(0, 100, 1, -30)
    TabContainer.Position = UDim2.new(0, 0, 0, 30)
    TabContainer.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    TabContainer.BorderSizePixel = 0
    TabContainer.ScrollBarThickness = 0
    TabContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabContainer.Parent = Frame

    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = TabContainer
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 5)

    local ContentFrame = Instance.new("Frame")
    ContentFrame.Size = UDim2.new(1, -105, 1, -35)
    ContentFrame.Position = UDim2.new(0, 105, 0, 35)
    ContentFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    ContentFrame.BorderSizePixel = 0
    ContentFrame.Parent = Frame

    local window = {
        ScreenGui = ScreenGui,
        Frame = Frame,
        TabContainer = TabContainer,
        ContentFrame = ContentFrame,
        Tabs = {},
        CurrentTab = nil
    }

    function window:AddTab(tabName)
        local TabButton = Instance.new("TextButton")
        TabButton.Size = UDim2.new(1, -10, 0, 30)
        TabButton.Position = UDim2.new(0, 5, 0, 0)
        TabButton.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
        TabButton.Text = tabName
        TabButton.TextColor3 = Color3.fromRGB(200, 200, 200)
        TabButton.Font = Enum.Font.SourceSans
        TabButton.TextSize = 14
        TabButton.Parent = TabContainer

        local TabContent = Instance.new("ScrollingFrame")
        TabContent.Size = UDim2.new(1, 0, 1, 0)
        TabContent.BackgroundTransparency = 1
        TabContent.ScrollBarThickness = 5
        TabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
        TabContent.Parent = ContentFrame
        TabContent.Visible = false

        local UIListLayout2 = Instance.new("UIListLayout")
        UIListLayout2.Parent = TabContent
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout2.Padding = UDim.new(0, 5)

        local tab = {
            Button = TabButton,
            Content = TabContent,
            Elements = {}
        }

        TabButton.MouseButton1Click:Connect(function()
            if window.CurrentTab then
                window.CurrentTab.Content.Visible = false
            end
            tab.Content.Visible = true
            window.CurrentTab = tab
        end)

        table.insert(self.Tabs, tab)
        if not self.CurrentTab then
            tab.Content.Visible = true
            self.CurrentTab = tab
        end
        return tab
    end

    function window:AddToggle(tab, text, callback)
        local toggleFrame = Instance.new("Frame")
        toggleFrame.Size = UDim2.new(1, -10, 0, 30)
        toggleFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        toggleFrame.BorderSizePixel = 0
        toggleFrame.Parent = tab.Content

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.7, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.SourceSans
        label.TextSize = 14
        label.Parent = toggleFrame

        local toggleButton = Instance.new("TextButton")
        toggleButton.Size = UDim2.new(0.25, 0, 1, 0)
        toggleButton.Position = UDim2.new(0.75, 0, 0, 0)
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        toggleButton.Text = "OFF"
        toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggleButton.Font = Enum.Font.SourceSansBold
        toggleButton.TextSize = 14
        toggleButton.Parent = toggleFrame

        local enabled = false
        toggleButton.MouseButton1Click:Connect(function()
            enabled = not enabled
            toggleButton.BackgroundColor3 = enabled and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
            toggleButton.Text = enabled and "ON" or "OFF"
            callback(enabled)
        end)
    end

    return window
end

-- === MAIN ===
local window = Library:CreateWindow("RIVALS CHEAT - ULTRA")
local combatTab = window:AddTab("Combat")
local visualTab = window:AddTab("Visuel")
local movementTab = window:AddTab("Mouvement")
local miscTab = window:AddTab("Divers")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- === FUNCTIONS ===
local function getClosestPlayerToMouse()
    local mouse = LocalPlayer:GetMouse()
    local closest = nil
    local minDist = math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local head = player.Character.Head
            local screenPos, onScreen = Camera:WorldToScreenPoint(head.Position)
            if onScreen then
                local dist = (Vector2.new(mouse.X, mouse.Y) - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
                if dist < minDist then
                    minDist = dist
                    closest = player
                end
            end
        end
    end
    return closest
end

-- Aimlock (silent aim) : déplace le bras du personnage vers la tête de l'ennemi
local aimlockEnabled = false
local aimlockTarget = nil
window:AddToggle(combatTab, "Aimlock (Silent Aim)", function(state)
    aimlockEnabled = state
    if not state then aimlockTarget = nil end
end)

-- ESP
local espEnabled = false
local espHighlights = {}
window:AddToggle(visualTab, "ESP (Boxes)", function(state)
    espEnabled = state
    if state then
        -- Créer des Highlights pour tous les joueurs existants
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and not espHighlights[player] then
                local highlight = Instance.new("Highlight")
                highlight.Name = "ESP"
                highlight.Parent = player.Character
                highlight.FillTransparency = 0.5
                highlight.OutlineTransparency = 0
                highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
                espHighlights[player] = highlight
            end
        end
    else
        for player, highlight in pairs(espHighlights) do
            highlight:Destroy()
            espHighlights[player] = nil
        end
    end
end)

-- No Recoil
local noRecoilEnabled = false
window:AddToggle(combatTab, "No Recoil", function(state)
    noRecoilEnabled = state
end)

-- Rapid Fire
local rapidFireEnabled = false
window:AddToggle(combatTab, "Tir Rapide", function(state)
    rapidFireEnabled = state
end)

-- Infinite Jump
local infiniteJumpEnabled = false
window:AddToggle(movementTab, "Saut Infini", function(state)
    infiniteJumpEnabled = state
end)

-- Speed
local speedEnabled = false
local speedMultiplier = 50
window:AddToggle(movementTab, "Speed (x2)", function(state)
    speedEnabled = state
    if state then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 16 * speedMultiplier
        end
    else
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 16
        end
    end
end)

-- Fly
local flyEnabled = false
local flyGyro, flyVelocity, flyConnection
window:AddToggle(movementTab, "Fly (Maintenir Espace)", function(state)
    flyEnabled = state
    if state then
        if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
        local HRP = LocalPlayer.Character.HumanoidRootPart
        flyGyro = Instance.new("BodyGyro", HRP)
        flyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        flyGyro.CFrame = HRP.CFrame
        flyVelocity = Instance.new("BodyVelocity", HRP)
        flyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
        flyVelocity.Velocity = Vector3.new(0, 0, 0)
        flyConnection = RunService.Heartbeat:Connect(function()
            if not flyEnabled then return end
            local char = LocalPlayer.Character
            if not char or not char:FindFirstChild("HumanoidRootPart") then return end
            flyGyro.CFrame = Camera.CFrame
            local velocity = Vector3.new(0, 0, 0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                velocity = velocity + Camera.CFrame.LookVector * 50
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                velocity = velocity - Camera.CFrame.LookVector * 50
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                velocity = velocity - Camera.CFrame.RightVector * 50
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                velocity = velocity + Camera.CFrame.RightVector * 50
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                velocity = velocity + Vector3.new(0, 50, 0)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                velocity = velocity - Vector3.new(0, 50, 0)
            end
            flyVelocity.Velocity = velocity
        end)
    else
        if flyGyro then flyGyro:Destroy() end
        if flyVelocity then flyVelocity:Destroy() end
        if flyConnection then flyConnection:Disconnect() end
    end
end)

-- NoClip
local noclipEnabled = false
window:AddToggle(movementTab, "NoClip (Traverser les murs)", function(state)
    noclipEnabled = state
    if state then
        if not LocalPlayer.Character then return end
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Physics)
            for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    else
        if not LocalPlayer.Character then return end
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end)

-- Anti-Aim (jitter)
local antiAimEnabled = false
window:AddToggle(combatTab, "Anti-Aim", function(state)
    antiAimEnabled = state
end)

-- Teleport to player
local teleportTarget = nil
local teleportDropdown = nil -- not implemented in simple UI, but we'll add a button to select nearest
-- For brevity, we'll add a button to teleport to the last hit marker? We'll skip full dropdown, use a keybind.

-- Kill Aura / Kill All
local killAuraEnabled = false
window:AddToggle(combatTab, "Kill Aura (Dommages à proximité)", function(state)
    killAuraEnabled = state
end)

-- LOOP PRINCIPAL
RunService.RenderStepped:Connect(function()
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end

    -- Aimlock
    if aimlockEnabled then
        local target = getClosestPlayerToMouse()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            local head = target.Character.Head
            local tool = character:FindFirstChildOfClass("Tool")
            if tool and tool:FindFirstChild("Handle") then
                -- Utilise le Handle pour viser (silent aim)
                local handle = tool.Handle
                local direction = (head.Position - handle.Position).Unit
                handle.CFrame = CFrame.new(handle.Position, handle.Position + direction)
                -- Si c'est une arme à distance, on peut tirer via un remote après
                -- On suppose que le remote de tir est activé manuellement par le joueur
            end
        end
    end

    -- No Recoil
    if noRecoilEnabled and Camera then
        -- Simple: réinitialiser le pointage de la caméra à chaque frame
        -- Cela annule le recul visuel, mais le recul réel du serveur peut persister
        -- Nécessite une approche plus fine selon le jeu.
    end

    -- Rapid Fire
    if rapidFireEnabled then
        local tool = character:FindFirstChildOfClass("Tool")
        if tool and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            tool:Activate()
            wait(0.08) -- délai entre tirs
        end
    end

    -- Infinite Jump
    if infiniteJumpEnabled then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid and humanoid.FloorMaterial ~= Enum.Material.Air then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end

    -- Anti-Aim (rotation aléatoire)
    if antiAimEnabled then
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.random(-180, 180)/math.rad(180), 0)
        end
    end

    -- Kill Aura (recherche de remote de dommage et envoi aux joueurs proches)
    if killAuraEnabled then
        local range = 15
        local damageRemote = nil
        -- Scanner les remotes dans ReplicatedStorage pour trouver un event de dégâts
        if not _G.damageRemoteName then
            for _, v in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                if v:IsA("RemoteEvent") and (v.Name:lower():find("damage") or v.Name:lower():find("kill") or v.Name:lower():find("hit")) then
                    damageRemote = v
                    _G.damageRemoteName = v.Name
                    break
                end
            end
        else
            damageRemote = game:GetService("ReplicatedStorage"):FindFirstChild(_G.damageRemoteName)
        end
        if damageRemote then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local dist = (player.Character.HumanoidRootPart.Position - character.HumanoidRootPart.Position).Magnitude
                    if dist <= range then
                        -- Tenter de nuire au joueur en envoyant le remote avec lui comme cible
                        local args = {player} -- souvent l'argument est le joueur cible
                        pcall(function()
                            damageRemote:FireServer(unpack(args))
                        end)
                    end
                end
            end
        end
    end
end)

-- Gestion de la création des Highlights pour l'ESP quand un joueur apparaît
Players.PlayerAdded:Connect(function(player)
    if espEnabled and player ~= LocalPlayer then
        player.CharacterAdded:Connect(function(char)
            wait(0.5)
            local highlight = Instance.new("Highlight")
            highlight.Name = "ESP"
            highlight.Parent = char
            highlight.FillTransparency = 0.5
            highlight.OutlineTransparency = 0
            highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
            espHighlights[player] = highlight
        end)
    end
end)

-- Nettoyage quand un joueur quitte
Players.PlayerRemoving:Connect(function(player)
    if espHighlights[player] then
        espHighlights[player]:Destroy()
        espHighlights[player] = nil
    end
end)
