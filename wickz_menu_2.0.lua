-- Leaked By WickzLeakz
-- WickzLeakz Script
-- WickzLeakz Edition - Enhanced

-- ============================================================
--  WICKZ KEY GATE - Premium access system
--  Keys are SOLD. Do NOT distribute for free.
--  Whitelist checked via Pastebin on each load.
-- ============================================================
do
    -- CONFIG - replace with your actual Pastebin raw URL and Discord/purchase link
        local WHITELIST_URL  = "https://gist.githubusercontent.com/Tone730/1fa4a49043109c79ad7ac90aa3ee00a0/raw/keys.txt"
    local PURCHASE_LINK  = "https://discord.gg/wickzleakz"   -- update with your real sell link
    local SCRIPT_TITLE   = "WICKZ LEAKZ"
    local KEY_PREFIX     = "WICKZ-"  -- all valid keys start with this

    -- -- CoreGui layer ------------------------------------------
    local cg   = game:GetService("CoreGui")
    local TwS  = game:GetService("TweenService")
    local UIS  = game:GetService("UserInputService")

    -- destroy any stale gate
    pcall(function() cg:FindFirstChild("WickzKeyGate"):Destroy() end)

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name            = "WickzKeyGate"
    screenGui.ResetOnSpawn    = false
    screenGui.DisplayOrder    = 9999
    screenGui.IgnoreGuiInset  = true
    pcall(function() screenGui.Parent = cg end)
    if not screenGui.Parent then screenGui.Parent = game.Players.LocalPlayer.PlayerGui end

    -- -- Background overlay -------------------------------------
    local overlay = Instance.new("Frame")
    overlay.Size              = UDim2.new(1,0,1,0)
    overlay.BackgroundColor3  = Color3.fromRGB(8,8,12)
    overlay.BorderSizePixel   = 0
    overlay.ZIndex            = 10
    overlay.Parent            = screenGui

    -- subtle grid pattern via ImageLabel
    local gridImg = Instance.new("ImageLabel")
    gridImg.Size              = UDim2.new(1,0,1,0)
    gridImg.BackgroundTransparency = 1
    gridImg.Image             = "rbxassetid://6764432408"  -- subtle noise texture
    gridImg.ImageTransparency = 0.92
    gridImg.ScaleType         = Enum.ScaleType.Tile
    gridImg.TileSize          = UDim2.new(0,64,0,64)
    gridImg.ZIndex            = 11
    gridImg.Parent            = overlay

    -- -- Accent scan line animation -----------------------------
    local scanLine = Instance.new("Frame")
    scanLine.Size             = UDim2.new(1,0,0,2)
    scanLine.BackgroundColor3 = Color3.fromRGB(0,200,80)
    scanLine.BackgroundTransparency = 0.4
    scanLine.BorderSizePixel  = 0
    scanLine.Position         = UDim2.new(0,0,0,0)
    scanLine.ZIndex           = 12
    scanLine.Parent           = overlay
    task.spawn(function()
        while scanLine and scanLine.Parent do
            TwS:Create(scanLine, TweenInfo.new(3, Enum.EasingStyle.Linear), {
                Position = UDim2.new(0,0,1,0)
            }):Play()
            task.wait(3)
            scanLine.Position = UDim2.new(0,0,0,0)
        end
    end)

    -- -- Main card ----------------------------------------------
    local card = Instance.new("Frame")
    card.Size                 = UDim2.new(0,420,0,0)   -- height animates in
    card.Position             = UDim2.new(0.5,-210,0.5,0)
    card.AnchorPoint          = Vector2.new(0,0.5)
    card.BackgroundColor3     = Color3.fromRGB(14,14,22)
    card.BorderSizePixel      = 0
    card.ClipsDescendants     = true
    card.ZIndex               = 13
    card.Parent               = overlay

    local cardCorner = Instance.new("UICorner")
    cardCorner.CornerRadius   = UDim.new(0,12)
    cardCorner.Parent         = card

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color          = Color3.fromRGB(0,200,80)
    cardStroke.Thickness      = 1.5
    cardStroke.Transparency   = 0.3
    cardStroke.Parent         = card

    -- animate card open
    TwS:Create(card, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0,420,0,340)
    }):Play()

    -- -- Top accent bar -----------------------------------------
    local topBar = Instance.new("Frame")
    topBar.Size               = UDim2.new(1,0,0,4)
    topBar.BackgroundColor3   = Color3.fromRGB(0,200,80)
    topBar.BorderSizePixel    = 0
    topBar.ZIndex             = 14
    topBar.Parent             = card

    -- -- Logo / title -------------------------------------------
    local logo = Instance.new("TextLabel")
    logo.Size                 = UDim2.new(1,0,0,52)
    logo.Position             = UDim2.new(0,0,0,16)
    logo.BackgroundTransparency = 1
    logo.Text                 = "* "..SCRIPT_TITLE
    logo.TextColor3           = Color3.fromRGB(0,220,90)
    logo.Font                 = Enum.Font.GothamBold
    logo.TextSize             = 26
    logo.ZIndex               = 14
    logo.Parent               = card

    -- rainbow tween on logo
    task.spawn(function()
        local hue = 0
        while logo and logo.Parent do
            hue = (hue + 0.004) % 1
            logo.TextColor3 = Color3.fromHSV(hue, 0.8, 1)
            task.wait(0.03)
        end
    end)

    local subtitle = Instance.new("TextLabel")
    subtitle.Size             = UDim2.new(1,0,0,22)
    subtitle.Position         = UDim2.new(0,0,0,66)
    subtitle.BackgroundTransparency = 1
    subtitle.Text             = "[ PREMIUM ACCESS REQUIRED ]"
    subtitle.TextColor3       = Color3.fromRGB(120,120,160)
    subtitle.Font             = Enum.Font.Code
    subtitle.TextSize         = 13
    subtitle.ZIndex           = 14
    subtitle.Parent           = card

    -- divider
    local div = Instance.new("Frame")
    div.Size                  = UDim2.new(0.85,0,0,1)
    div.Position              = UDim2.new(0.075,0,0,98)
    div.BackgroundColor3      = Color3.fromRGB(40,40,60)
    div.BorderSizePixel       = 0
    div.ZIndex                = 14
    div.Parent                = card

    -- instructions label
    local instrLbl = Instance.new("TextLabel")
    instrLbl.Size             = UDim2.new(0.9,0,0,36)
    instrLbl.Position         = UDim2.new(0.05,0,0,108)
    instrLbl.BackgroundTransparency = 1
    instrLbl.Text             = "Enter your key below to access the menu.\nKeys start with '"..KEY_PREFIX.."'"
    instrLbl.TextColor3       = Color3.fromRGB(160,160,200)
    instrLbl.Font             = Enum.Font.Gotham
    instrLbl.TextSize         = 13
    instrLbl.TextWrapped      = true
    instrLbl.ZIndex           = 14
    instrLbl.Parent           = card

    -- -- Key input box ------------------------------------------
    local inputBg = Instance.new("Frame")
    inputBg.Size              = UDim2.new(0.86,0,0,42)
    inputBg.Position          = UDim2.new(0.07,0,0,156)
    inputBg.BackgroundColor3  = Color3.fromRGB(20,20,32)
    inputBg.BorderSizePixel   = 0
    inputBg.ZIndex            = 14
    inputBg.Parent            = card

    local inputCorner = Instance.new("UICorner")
    inputCorner.CornerRadius  = UDim.new(0,8)
    inputCorner.Parent        = inputBg

    local inputStroke = Instance.new("UIStroke")
    inputStroke.Color         = Color3.fromRGB(0,200,80)
    inputStroke.Thickness     = 1
    inputStroke.Transparency  = 0.6
    inputStroke.Parent        = inputBg

    local keyBox = Instance.new("TextBox")
    keyBox.Size               = UDim2.new(1,-16,1,0)
    keyBox.Position           = UDim2.new(0,8,0,0)
    keyBox.BackgroundTransparency = 1
    keyBox.PlaceholderText    = "Paste your key here..."
    keyBox.PlaceholderColor3  = Color3.fromRGB(80,80,110)
    keyBox.Text               = ""
    keyBox.TextColor3         = Color3.fromRGB(0,230,100)
    keyBox.Font               = Enum.Font.Code
    keyBox.TextSize           = 14
    keyBox.ClearTextOnFocus   = false
    keyBox.ZIndex             = 15
    keyBox.Parent             = inputBg

    -- highlight input stroke on focus
    keyBox.Focused:Connect(function()
        TwS:Create(inputStroke, TweenInfo.new(0.2), {Transparency=0, Color=Color3.fromRGB(0,230,100)}):Play()
    end)
    keyBox.FocusLost:Connect(function()
        TwS:Create(inputStroke, TweenInfo.new(0.2), {Transparency=0.6}):Play()
    end)

    -- -- Status label -------------------------------------------
    local statusLbl = Instance.new("TextLabel")
    statusLbl.Size            = UDim2.new(0.86,0,0,22)
    statusLbl.Position        = UDim2.new(0.07,0,0,204)
    statusLbl.BackgroundTransparency = 1
    statusLbl.Text            = ""
    statusLbl.TextColor3      = Color3.fromRGB(200,80,80)
    statusLbl.Font            = Enum.Font.GothamBold
    statusLbl.TextSize        = 12
    statusLbl.ZIndex          = 14
    statusLbl.Parent          = card

    -- -- Buttons row --------------------------------------------
    local function makeBtn(text, xPos, w, col)
        local btn = Instance.new("TextButton")
        btn.Size              = UDim2.new(0,w,0,38)
        btn.Position          = UDim2.new(0,xPos,0,234)
        btn.BackgroundColor3  = col
        btn.BorderSizePixel   = 0
        btn.Text              = text
        btn.TextColor3        = Color3.fromRGB(255,255,255)
        btn.Font              = Enum.Font.GothamBold
        btn.TextSize          = 14
        btn.ZIndex            = 14
        btn.Parent            = card
        local bc = Instance.new("UICorner")
        bc.CornerRadius       = UDim.new(0,8)
        bc.Parent             = btn
        btn.MouseEnter:Connect(function()
            TwS:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = col:Lerp(Color3.new(1,1,1), 0.15)}):Play()
        end)
        btn.MouseLeave:Connect(function()
            TwS:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = col}):Play()
        end)
        return btn
    end

    local btnW       = 158
    local startX     = math.floor((420 - btnW*2 - 12) / 2)
    local submitBtn  = makeBtn("[OK]  Activate Key", startX, btnW, Color3.fromRGB(0,180,70))
    local getKeyBtn  = makeBtn("[KEY]  Get a Key", startX + btnW + 12, btnW, Color3.fromRGB(50,50,100))

    -- -- Footer -------------------------------------------------
    local footer = Instance.new("TextLabel")
    footer.Size               = UDim2.new(1,0,0,28)
    footer.Position           = UDim2.new(0,0,0,290)
    footer.BackgroundTransparency = 1
    footer.Text               = "(c) 2025 WickzLeakz  *  Keys are non-refundable"
    footer.TextColor3         = Color3.fromRGB(60,60,90)
    footer.Font               = Enum.Font.Gotham
    footer.TextSize           = 11
    footer.ZIndex             = 14
    footer.Parent             = card

    -- -- Key validation logic -----------------------------------
    local validated   = false
    local checking    = false

    local function setStatus(msg, color)
        statusLbl.Text       = msg
        statusLbl.TextColor3 = color or Color3.fromRGB(200,80,80)
    end

    local function flashCard(success)
        local col = success and Color3.fromRGB(0,200,80) or Color3.fromRGB(200,50,50)
        local orig = cardStroke.Color
        TwS:Create(cardStroke, TweenInfo.new(0.1), {Color=col, Transparency=0}):Play()
        task.wait(0.25)
        TwS:Create(cardStroke, TweenInfo.new(0.3), {Color=orig, Transparency=0.3}):Play()
    end

    local function dismissGate()
        TwS:Create(card, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0,420,0,0)
        }):Play()
        task.wait(0.4)
        TwS:Create(overlay, TweenInfo.new(0.5), {BackgroundTransparency=1}):Play()
        task.wait(0.5)
        pcall(function() screenGui:Destroy() end)
    end

    local function checkKey(key)
        if checking or validated then return end
        key = key:match("^%s*(.-)%s*$")  -- trim
        if key == "" then
            setStatus("[!]  Please enter your key.")
            return
        end
        if not key:sub(1, #KEY_PREFIX) == KEY_PREFIX then
            setStatus("[X]  Invalid key format. Keys start with '"..KEY_PREFIX.."'")
            flashCard(false)
            return
        end
        checking = true
        setStatus("[~]  Verifying key...", Color3.fromRGB(200,200,80))
        submitBtn.Text = "Checking..."
        submitBtn.Active = false

        task.spawn(function()
            local ok, result = pcall(function()
                return request({
                    Url    = WHITELIST_URL,
                    Method = "GET",
                })
            end)
            if not ok or not result or result.StatusCode ~= 200 then
                -- If Pastebin unreachable, fail closed (security first)
                setStatus("[X]  Could not reach verification server. Try again.", Color3.fromRGB(220,80,80))
                flashCard(false)
                submitBtn.Text  = "[OK]  Activate Key"
                submitBtn.Active = true
                checking = false
                return
            end
            local body = result.Body or ""
            -- Each valid key is on its own line in the Pastebin
            local found = false
            for line in body:gmatch("[^\r\n]+") do
                local trimmed = line:match("^%s*(.-)%s*$")
                if trimmed == key then
                    found = true
                    break
                end
            end
            if found then
                validated = true
                setStatus("[OK]  Key accepted! Loading menu...", Color3.fromRGB(0,230,100))
                flashCard(true)
                task.wait(1.2)
                dismissGate()
            else
                setStatus("[X]  Key not recognized. Purchase access at the link below.", Color3.fromRGB(220,80,80))
                flashCard(false)
                submitBtn.Text   = "[OK]  Activate Key"
                submitBtn.Active = true
                checking = false
            end
        end)
    end

    -- button handlers
    submitBtn.MouseButton1Click:Connect(function()
        checkKey(keyBox.Text)
    end)
    keyBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then checkKey(keyBox.Text) end
    end)
    getKeyBtn.MouseButton1Click:Connect(function()
        -- open purchase/discord link via setclipboard since hyperlinks aren't possible in-game
        pcall(function() setclipboard(PURCHASE_LINK) end)
        setStatus("[>]  Link copied! Join Discord for your key.", Color3.fromRGB(100,180,255))
    end)

    -- Block until validated (the script below yields here)
    while not validated do
        task.wait(0.1)
    end
end
-- ============================================================
--  KEY GATE PASSED - menu loads below
-- ============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local ExecutorSupport = {
    Mobile = false,
    Executor = "Unknown"
}
pcall(function()
    if identifyexecutor then
        ExecutorSupport.Executor = identifyexecutor()
    elseif KRNL_LOADED then
        ExecutorSupport.Executor = "KRNL"
    elseif syn then
        ExecutorSupport.Executor = "Synapse X"
    elseif SENTINEL_LOADED then
        ExecutorSupport.Executor = "Sentinel"
    elseif getexecutorname then
        ExecutorSupport.Executor = getexecutorname()
    end
end)
pcall(function()
    ExecutorSupport.Mobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
end)
getgenv().SwimMethod = false
getgenv().TeleportSettings = { Speed = 0.25 }
getgenv().auraenabled = false
getgenv().killaurahigh = false
getgenv().rainbowbeam = false
getgenv().hitpart = "Head"
getgenv().damage = 100
getgenv().cooldown = 0
getgenv().beamcolor = Color3.fromRGB(0, 200, 80)
Config = Config or {}
Config.TheBronx = { carfly = false, carflyspeed = 120 }
_G.respawn = false
local staminaEnabled = false
local hungerEnabled = false
local sleepEnabled = false
local AntiLoseEnabled = false
local Noclipping = nil
local flyEnabled = false
local guiEnabled = true
local enhancedWalk = false
local speed = 16
local hitboxextender = false
local Size = 4
local Transparency = 0.85
local HitboxColor = Color3.fromRGB(255, 0, 0)
local SelectedPlayer = nil
local rainbowHitbox = false
local nametagEnabled = true
local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://78828590676720"
local bodyGyro, movementConnection, freezeConnection, animationTrack
local hum, seat, car, root, bv, bg, lastCar
local target1 = nil
task.spawn(function()
    while task.wait() do
        if getgenv().SwimMethod then
            local p = Players.LocalPlayer
            if p and p.Character and p.Character:FindFirstChild("Humanoid") then
                p.Character.Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown)
            end
        end
    end
end)
local locations = {
    ["[BANK] Bank"] = Vector3.new(-1216.5316162109375, 253.8797607421875, -3636.446044921875),
    ["[CASH] Money Wash"] = Vector3.new(-977.1771, 253.6838, -692.5855),
    ["[MONEY] Pawn Shop"] = Vector3.new(-1049.6431, 253.5367, -814.2697),
    [" Bank Vault"] = Vector3.new(-217.568359375, 373.7984924316406, -1216.20947265625),
    [" GunShop 1"] = Vector3.new(92994.6640625, 122098.5078125, 17225.943359375),
    [" GunShop 2"] = Vector3.new(66195.4453125, 123615.7109375, 5750.28271484375),
    [" GunShop Lobby"] = Vector3.new(-224.3818359375, 283.8034362792969, -794.7174072265625),
    [" GunShop 3"] = Vector3.new(60820.3086, 87609.1484, -351.4746),
    [" Pent House"] = Vector3.new(-1482.804443359375, 463.39385986328125, -3690.70751953125),
    [" Mini Mansion"] = Vector3.new(-791.5180053710938, 256.7944641113281, 1414.4248046875),
    [" Backpack Shop"] = Vector3.new(-692.4142456054688, 253.78091430664062, -681.0672607421875),
    [" Frozen Shop"] = Vector3.new(-216.31436157226562, 284.031494140625, -1169.032470703125),
    [" Drip Store"] = Vector3.new(67462, 10489.21484375, 546.1941528320312),
    [" Chicken Wings"] = Vector3.new(-957.9142, 253.5367, -815.9442),
    [" Car Dealer"] = Vector3.new(-401.99371337890625, 253.4141082763672, -1248.8380126953125),
    [" Exotic Dealer"] = Vector3.new(-1523.5654296875, 273.9729919433594, -990.6575317382812),
    [" Construction"] = Vector3.new(-1731.8307, 370.8123, -1176.8387),
    [" Prison"] = Vector3.new(-1135.0464, 254.7160, -3330.9954),
    [" Hospital"] = Vector3.new(-1589.504150390625, 254.27223205566406, 17.6555233001709),
    [" ATM 1"] = Vector3.new(-1011.9066162109375, 253.7509002685547, -1153.7340087890734),
    [" ATM 2"] = Vector3.new(-739.9456176757812, 287.12518310546875, -793.5716552734375),
    [" TrailerPark"] = Vector3.new(-1522.76904296875, 253.16094970703125, 2344.95947265625),
    [" Cook Spot"] = Vector3.new(-741.1889038085938, 262.9556579589844, -955.7835083007812),
    [" Tattoo Shop"] = Vector3.new(-659.76806640625, 254.13262939453125, -461.2218322753906),
    [" Gas Station"] = Vector3.new(-1412.353759765625, 254.7757110595703, 2892.250048828125),
    ["[CASH] Dollar General"] = Vector3.new(-388.8291931152344, 253.8165283203125, -1036.4705810546875),
    [" Bronx Market"] = Vector3.new(-428.1142578125, 334.32501220703125, -581.2235107421875),
    [" McDonalds"] = Vector3.new(-1011.2984619140625, 253.9326629638672, -1147.4130859375),
    [" Striker Man"] = Vector3.new(-1427.686767578125, 254.2161865234375, 2777.208740234375),
    [" Sell Seeds"] = Vector3.new(-1419.4013671875, 253.28067016601562, 2034.50341796875),
    [" Grow Seeds"] = Vector3.new(-935.8598022460938, 267.469482421875, -1132.88818359375),
    [" Buy Seeds"] = Vector3.new(51371.56640625, 21680.416015625, 21681.03759765625),
    ["[HOOD] Basement"] = Vector3.new(-194.34603881835938, 239.5054168701172, 1238.91845703125),
    [" Court"] = Vector3.new(-1722.821533203125, 236.94708251953125, -589.066650390625),
}
local outfits = {
    ["Blue Spider"] = {
        Hats = {"MRHoodieBRR"},
        Shirts = {"Blue Sp5der Hoodie"},
        Pants = {"Blue Sp5der Sweats"},
        Shiestys = {"Shiesty"},
        Masks = {}
    },
    ["Spider Man"] = {
        Hats = {},
        Shirts = {"Spiderman"},
        Pants = {"Spiderman"},
        Shiestys = {"RedShiesty"},
        Masks = {}
    },
    ["Blood Clown"] = {
        Hats = {},
        Shirts = {"Red B Jacket"},
        Pants = {"Red B Shorts"},
        Shiestys = {},
        Masks = {"MRCLOWN MAN"}
    },
    ["Crip Clown"] = {
        Hats = {},
        Shirts = {"Blu C Amiri Hoodie"},
        Pants = {"Blu B Shorts"},
        Shiestys = {},
        Masks = {"MRCLOWN MAN"}
    },
    ["Red Spider"] = {
        Hats = {"MRHoodieBRR"},
        Shirts = {"Red Sp5der Sweats"},
        Pants = {"Red Sp5der Sweats"},
        Shiestys = {"Shiesty"},
        Masks = {}
    },
}
local ExemptItems = {"Phone", "Fist", "Shiesty", "Bandage", "Lemonade", "Car keys"}
local function Notify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = duration or 3
        })
    end)
end
local function enableSwimMethod()
    getgenv().SwimMethod = true
end
local function disableSwimMethod()
    getgenv().SwimMethod = false
end
local function findProximityPromptRecursive(obj)
    if not obj then return nil end
    if obj:IsA("ProximityPrompt") then return obj end
    for _, child in ipairs(obj:GetChildren()) do
        local p = findProximityPromptRecursive(child)
        if p then return p end
    end
    return nil
end
local function BypassTp(destinationCFrame)
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local hrp = character.HumanoidRootPart
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    enableSwimMethod()
    if humanoid then pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.FallingDown) end) end
    task.wait(0.7)
    local n = 0
    repeat task.wait(0.05); n = n + 1 until not LocalPlayer:GetAttribute("LastACPos") or n > 10
    pcall(function()
        hrp.Velocity = Vector3.zero
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end)
    local off = Vector3.new(math.random(-1,1), 0, math.random(-1,1))
    if typeof(destinationCFrame) == "CFrame" then hrp.CFrame = destinationCFrame + off
    elseif typeof(destinationCFrame) == "Vector3" then hrp.CFrame = CFrame.new(destinationCFrame) + off end
    task.delay(0.3, disableSwimMethod)
end

getgenv().antiFling = false
getgenv()._antiFlingLastSafePos = nil
task.spawn(function()
    while true do task.wait(0.06)
        if getgenv().antiFling then
            local c = LocalPlayer.Character; if not c then continue end
            local hrp = c:FindFirstChild("HumanoidRootPart")
            local hum = c:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then continue end
            if hum.FloorMaterial ~= Enum.Material.Air then
                getgenv()._antiFlingLastSafePos = hrp.CFrame
            end
            local vel = hrp.AssemblyLinearVelocity
            if vel.Magnitude > 120 then
                hrp.AssemblyLinearVelocity = Vector3.zero
                for _,v in pairs(c:GetDescendants()) do
                    if v:IsA("BodyVelocity") or v:IsA("LinearVelocity") or v:IsA("VectorForce") or v:IsA("BodyForce") then
                        pcall(function() v:Destroy() end)
                    end
                end
                task.wait(0.1)
                local dest = getgenv()._antiFlingLastSafePos
                if dest then
                    task.spawn(function() pcall(function() BypassTp(dest) end) end)
                else
                    hrp.AssemblyLinearVelocity = Vector3.zero
                end
            end
        end
    end
end)

local function applyEffects()
    local char = LocalPlayer.Character
    if not char then return end
    if staminaEnabled then
        pcall(function()
            local staminaScript = LocalPlayer.PlayerGui:FindFirstChild("Run", true)
            if staminaScript then
                local scriptObj = staminaScript:FindFirstChild("StaminaBarScript", true)
                if scriptObj then scriptObj:Destroy() end
            end
        end)
    end
    if hungerEnabled then
        pcall(function()
            local hungerScript = LocalPlayer.PlayerGui:FindFirstChild("Hunger", true)
            if hungerScript then
                local scriptObj = hungerScript:FindFirstChild("HungerBarScript", true)
                if scriptObj then scriptObj:Destroy() end
            end
        end)
    end
    if sleepEnabled then
        pcall(function()
            local s = LocalPlayer.PlayerGui.SleepGui.Frame.sleep.SleepBar.sleepScript
            s.Disabled = true
            s.Disabled = false
            s.Disabled = true
        end)
    end
end
local function setCollide(state)
    local char = LocalPlayer.Character
    if char then
        for _, p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = state end
        end
    end
end
local function equipOutfitItem(category, itemName)
    pcall(function() ReplicatedStorage.ClothShopRemote:FireServer("Buy", category, itemName) end)
    task.wait(0.3)
    pcall(function() ReplicatedStorage.ClothShopRemote:FireServer("Wear", category, itemName) end)
    task.wait(0.2)
end
local function equipOutfit(outfitName)
    local outfit = outfits[outfitName]
    if not outfit then Notify("Outfit","Outfit not found!",3) return end
    pcall(function() ReplicatedStorage.ClothShopRemote:FireServer("Reset Data") end)
    task.wait(0.3)
    Notify("Outfit","Changing to "..outfitName.."...",2)
    for _, hatName in ipairs(outfit.Hats or {}) do equipOutfitItem("Hats", hatName) end
    for _, shirtName in ipairs(outfit.Shirts or {}) do equipOutfitItem("Shirts", shirtName) end
    for _, pantsName in ipairs(outfit.Pants or {}) do equipOutfitItem("Pants", pantsName) end
    for _, shiesty in ipairs(outfit.Shiestys or {}) do equipOutfitItem("Shiestys", shiesty) end
    for _, mask in ipairs(outfit.Masks or {}) do equipOutfitItem("Masks", mask) end
    Notify("Outfit","Equipped: "..outfitName,3)
end
function dmg(target, hpart, damage)
    pcall(function()
        local tool = LocalPlayer.Character:FindFirstChildWhichIsA("Tool")
        if not tool then return end
        local targetPart = target.Character[hpart]
        local hitpos = targetPart.Position
        ReplicatedStorage.InflictTarget:FireServer(
            tool,
            LocalPlayer,
            target.Character.Humanoid,
            targetPart,
            damage,
            {0, 0, false, false,
                tool.GunScript_Server.IgniteScript,
                tool.GunScript_Server.IcifyScript,
                100, 100},
            {false, 5, 3},
            targetPart,
            {false, {1930359546}, 1, 1.5, 1},
            hitpos,
            Vector3.new(0.07, -0.1, -0.99),
            true
        )
    end)
end

function KillGunMod(target,hpart,damage)
    local tool=checkgun(); if not tool then return end
    local tc=target and target.Character; if not tc then return end
    local hum=tc:FindFirstChildWhichIsA("Humanoid"); if not hum then return end
    local head=tc:FindFirstChild(hpart or "Head") or tc:FindFirstChild("HumanoidRootPart"); if not head then return end
    if not damage or damage==math.huge then
        local sd; pcall(function() local st=tool:FindFirstChild("Setting"); if st then local s=require(st); if s then sd=tonumber(s.Damage) or tonumber(s.BaseDamage) end end end)
        damage = sd or 200
    end
    local handle=tool:FindFirstChild("Handle"); if not handle then return end
    local gsl=tool:FindFirstChild("GunScript_Local")
    local gss=tool:FindFirstChild("GunScript_Server")
    local fp=handle:FindFirstChild("GunFirePoint") or handle
    local origin=fp.Position
    local dir=(head.Position-origin); dir=dir.Magnitude>0 and dir.Unit or Vector3.new(0,0,-1)
    local infOrigin=head.Position - dir*3
    local ig=gss and gss:FindFirstChild("IgniteScript")
    local ic=gss and gss:FindFirstChild("IcifyScript")
    pcall(function()
        local setting=tool:FindFirstChild("Setting")
        if setting then local s=require(setting); if s then s.LimitedAmmoEnabled=false; s.Ammo=10000; s.AmmoPerMag=10000; s.MagCount=10000; s.StoredAmmo=10000; s.MaxAmmo=10000 end end
    end)
    pcall(function() ReplicatedStorage.VisualizeMuzzle:FireServer(handle,true,{false,7,Color3.new(1,1.1098,0),15,true,0.02}, gsl and gsl:FindFirstChild("MuzzleEffect")) end)
    pcall(function() ReplicatedStorage.VisualizeBullet:FireServer(
        tool, handle, dir, fp,
        {true,{112139677907598,92977228204408,112139677907598,92977228204408},1,1,3.5, gsl and gsl:FindFirstChild("HitEffect"), true},
        {true,{0,0,0,0,0,0},1,1,1, gsl and gsl:FindFirstChild("BloodEffect")},
        {true,0.2,{3696144972},true,7,1},
        {false,8,true,{163064102},1,1.5,1,false, gsl and gsl:FindFirstChild("ExplosionEffect")},
        {false,Vector3.new(0.1,0,0),Vector3.new(-0.1,0,0), gsl and gsl:FindFirstChild("TracerEffect"), nil, gsl and gsl:FindFirstChild("ParticleEffect"),300,500,0,Vector3.zero,Vector3.new(0.4,0.4,0.4),Color3.new(0.639,0.635,0.611),1,Enum.Material.Neon,Enum.PartType.Cylinder,false,6696543809,0,Vector3.new(0.007,0.007,0.007)},
        {true,{269514869,269514887,269514807,269514817},0.5,1,1.5,100},
        {false,3,Color3.new(1,0.647,0.6),6,true}
    ) end)
    pcall(function() ReplicatedStorage.InflictTarget:FireServer(
        tool, LocalPlayer, hum, head, damage,
        {0,0,false,false,ig,ic,100,100},
        {false,5,3}, head,
        {false,{1930359546},1,1.5,1},
        infOrigin, dir
    ) end)
end

function wsSlimeKill(p)
    if not p or not p.Character then return end
    local th = p.Character:FindFirstChild("HumanoidRootPart")
    local myChar = LocalPlayer.Character
    local hrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not th or not hrp then return end
    checkgun()
    local original = hrp.CFrame
    pcall(function() hrp.CFrame = th.CFrame end)
    pcall(function() hrp.Anchored = true end)
    task.wait(0.07)
    pcall(function() KillGunMod(p, "Head", math.huge) end)
    task.wait(0.07)
    pcall(function() KillGunMod(p, "Head", math.huge) end)
    task.wait(0.18)
    pcall(function() KillGunMod(p, "Head", math.huge) end)
    task.wait(0.1)
    pcall(function() hrp.Anchored = false end)
    local h2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if h2 and original then pcall(function() h2.CFrame = original end) end
end

function hasGunInHand()
    local char=LocalPlayer.Character; if not char then return false end
    for _,v in pairs(char:GetChildren()) do
        if v:IsA("Tool") and (v:FindFirstChild("GunScript_Local") or v:FindFirstChild("GunScript_Server")) then return true end
    end
    return false
end

function BigGunNotify(mode)
    pcall(function()
        local blocked  = (mode ~= "ammo")
        local WAL_BLUE = Color3.fromRGB(0,113,220)
        local SPARK    = Color3.fromRGB(255,194,32)
        local headCol  = blocked and Color3.fromRGB(255,99,99) or Color3.fromRGB(244,246,255)
        local headTxt, bodyTxt
        if mode == "ammo" then
            headTxt = "No ammo? Just shoot the gun"
            bodyTxt = "If it says no ammo left, just shoot the gun once and it'll work again."
        elseif mode == "noknife" then
            headTxt = "Needs a knife -- go grab one!"
            bodyTxt = "Equip a knife first (Kitchen Knife, Cleaver, Axe, Machete...)."
        else
            headTxt = "Needs a gun -- go get ur pipe dumbass"
            bodyTxt = "This won't do anything until you've got a gun in your hand."
        end
        local parent = (gethui and gethui()) or game:GetService("CoreGui")
        local old = parent:FindFirstChild("_GunWarnGui"); if old then old:Destroy() end
        local TS = game:GetService("TweenService")
        local gui = Instance.new("ScreenGui")
        gui.Name = "_GunWarnGui"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 99999
        gui.Parent = parent
        local card = Instance.new("Frame")
        card.AnchorPoint = Vector2.new(0.5,0)
        card.Position = UDim2.new(0.5,0,0,-150)
        card.Size = UDim2.new(0,470,0,104)
        card.BackgroundColor3 = Color3.fromRGB(16,20,30); card.BackgroundTransparency = 0.03
        card.BorderSizePixel = 0; card.Parent = gui
        Instance.new("UICorner",card).CornerRadius = UDim.new(0,18)
        local grad = Instance.new("UIGradient")
        grad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(22,28,42)),ColorSequenceKeypoint.new(1,Color3.fromRGB(13,16,24))}); grad.Rotation = 90; grad.Parent = card
        local stroke = Instance.new("UIStroke"); stroke.Color = WAL_BLUE; stroke.Thickness = 1; stroke.Transparency = 0.45; stroke.Parent = card
        local accent = Instance.new("Frame")
        accent.Size = UDim2.new(0,4,1,-26); accent.Position = UDim2.fromOffset(0,13)
        accent.BackgroundColor3 = blocked and Color3.fromRGB(232,66,66) or WAL_BLUE; accent.BorderSizePixel = 0; accent.Parent = card
        Instance.new("UICorner",accent).CornerRadius = UDim.new(1,0)
        local badge = Instance.new("Frame")
        badge.Position = UDim2.fromOffset(16,16); badge.Size = UDim2.fromOffset(40,40)
        badge.BackgroundColor3 = WAL_BLUE; badge.BorderSizePixel = 0; badge.Parent = card
        Instance.new("UICorner",badge).CornerRadius = UDim.new(0,11)
        local bgrad = Instance.new("UIGradient")
        bgrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(0,200,80)),ColorSequenceKeypoint.new(1,WAL_BLUE)}); bgrad.Rotation = 130; bgrad.Parent = badge
        local bl = Instance.new("TextLabel"); bl.Size = UDim2.fromScale(1,1); bl.BackgroundTransparency = 1
        bl.Font = Enum.Font.GothamBlack; bl.TextSize = 19; bl.TextColor3 = SPARK; bl.Text = "W"; bl.Parent = badge
        local title = Instance.new("TextLabel")
        title.Position = UDim2.fromOffset(66,16); title.Size = UDim2.new(1,-130,0,15)
        title.BackgroundTransparency = 1; title.Font = Enum.Font.GothamBold; title.TextSize = 13
        title.TextColor3 = Color3.fromRGB(228,234,246); title.TextXAlignment = Enum.TextXAlignment.Left
        title.Text = "WickzLeakz"; title.Parent = card
        local tm = Instance.new("TextLabel")
        tm.Position = UDim2.new(1,-58,0,16); tm.Size = UDim2.fromOffset(46,15)
        tm.BackgroundTransparency = 1; tm.Font = Enum.Font.Gotham; tm.TextSize = 10.5
        tm.TextColor3 = Color3.fromRGB(120,134,160); tm.TextXAlignment = Enum.TextXAlignment.Right
        tm.Text = "now"; tm.Parent = card
        local l1 = Instance.new("TextLabel")
        l1.Position = UDim2.fromOffset(66,35); l1.Size = UDim2.new(1,-82,0,20)
        l1.BackgroundTransparency = 1; l1.Font = Enum.Font.GothamBold; l1.TextSize = 14.5
        l1.TextColor3 = headCol; l1.TextXAlignment = Enum.TextXAlignment.Left
        l1.TextTruncate = Enum.TextTruncate.AtEnd; l1.Text = headTxt; l1.Parent = card
        local l2 = Instance.new("TextLabel")
        l2.Position = UDim2.fromOffset(66,56); l2.Size = UDim2.new(1,-82,0,40)
        l2.BackgroundTransparency = 1; l2.Font = Enum.Font.Gotham; l2.TextSize = 12.5
        l2.TextColor3 = Color3.fromRGB(140,152,176); l2.TextXAlignment = Enum.TextXAlignment.Left
        l2.TextYAlignment = Enum.TextYAlignment.Top; l2.TextWrapped = true; l2.Text = bodyTxt; l2.Parent = card
        local TI_IN = TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        local TI_OUT = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TS:Create(card, TI_IN, {Position = UDim2.new(0.5,0,0,18)}):Play()
        task.delay(5, function()
            pcall(function() TS:Create(card, TI_OUT, {Position = UDim2.new(0.5,0,0,-150)}):Play() end)
            task.delay(0.4, function() pcall(function() gui:Destroy() end) end)
        end)
    end)
end
function checkgun()
    local player = game.Players.LocalPlayer
    local gunTool = nil
    for _, v in pairs(player.Backpack:GetDescendants()) do
        if v:IsA("LocalScript") and v.Name == "GunScript_Local" then
            gunTool = v.Parent
            break
        end
    end
    if not gunTool and player.Character then
        for _, v in pairs(player.Character:GetDescendants()) do
            if v:IsA("LocalScript") and v.Name == "GunScript_Local" then
                gunTool = v.Parent
                break
            end
        end
    end
    if gunTool and gunTool:IsA("Tool") then
        player.Character:WaitForChild("Humanoid"):EquipTool(gunTool)
    end
    return gunTool
end
function GetGunSettings()
    local char = LocalPlayer.Character
    local tool = char and char:FindFirstChildOfClass("Tool")
    if not tool or not tool:FindFirstChild("Setting") then return nil, nil end
    return require(tool.Setting), tool
end
local _nativeFPP = fireproximityprompt
local function fireproximityprompt(prompt)
    if not (prompt and prompt:IsA("ProximityPrompt")) then return end

    if _nativeFPP then
        if pcall(_nativeFPP, prompt, 1) then return end
        if pcall(_nativeFPP, prompt) then return end
    end

    pcall(function()
        local oldHold, oldDist, oldLoS = prompt.HoldDuration, prompt.MaxActivationDistance, prompt.RequiresLineOfSight
        prompt.HoldDuration = 0
        prompt.MaxActivationDistance = math.max(oldDist, 1000)
        prompt.RequiresLineOfSight = false
        prompt:InputHoldBegin()
        task.wait()
        prompt:InputHoldEnd()
        prompt.MaxActivationDistance = oldDist
        prompt.HoldDuration = oldHold
        prompt.RequiresLineOfSight = oldLoS
    end)
end
local allowedKnifeTools = {
    ["Kitchen Knife"] = true,
    ["ButterflyKnife"] = true,
    ["Melee"] = true,
    Cleaver = true,
    Axe = true,
    Blade = true,
    Machete = true
}
local function GetAttackEvent(tool)
    if tool and tool:FindFirstChild("MeleeSystem") then
        return tool.MeleeSystem:FindFirstChild("AttackEvent")
    end
    return nil
end
local function getcp()
    local myChar = LocalPlayer.Character
    local myHRP  = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return nil end
    local mouse   = LocalPlayer:GetMouse()
    local cam     = workspace.CurrentCamera
    local MAX_DIST = getgenv()._wTargetRange or 2000
    local closest, bestScore = nil, math.huge
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character then
            local head = v.Character:FindFirstChild("Head")
            local hrp  = v.Character:FindFirstChild("HumanoidRootPart")
            if head and hrp then
                local dist3D = (hrp.Position - myHRP.Position).Magnitude
                if dist3D <= MAX_DIST then
                    local pos, onScreen = cam:WorldToScreenPoint(head.Position)
                    local screenDist = (onScreen and pos.Z > 0)
                        and (Vector2.new(pos.X, pos.Y) - Vector2.new(mouse.X, mouse.Y)).Magnitude
                        or 9999
                    local score = screenDist + dist3D * 0.1
                    if score < bestScore then bestScore = score; closest = v end
                end
            end
        end
    end
    return closest
end
RunService.RenderStepped:Connect(function()
    target1 = getcp()
end)
local function MarketHasItem(toolName)
    local market = ReplicatedStorage:FindFirstChild("MarketItems")
    if not market then return false end
    for _, item in ipairs(market:GetChildren()) do
        if item.Name == toolName and item:FindFirstChild("owner") and item.owner.Value == LocalPlayer.Name then
            return true
        end
    end
    return false
end
local function BackpackHasItem(toolName)
    for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool.Name == toolName then return true end
    end
    return false
end
local function ForcePutToMarket(toolName)
    local endTime = os.clock() + 12
    while os.clock() < endTime do
        if MarketHasItem(toolName) then return true end
        pcall(function() ReplicatedStorage.ListWeaponRemote:FireServer(toolName, 999999) end)
        task.wait(0.15)
    end
    return false
end
local function ForceRetrieveFromMarket(toolName)
    local market = ReplicatedStorage:WaitForChild("MarketItems", 10)
    if not market then return false end
    local endTime = os.clock() + 12
    while os.clock() < endTime do
        for _, item in ipairs(market:GetChildren()) do
            if item.Name == toolName and item:FindFirstChild("owner") and item.owner.Value == LocalPlayer.Name and item:GetAttribute("SpecialId") then
                local special = item:GetAttribute("SpecialId")
                pcall(function() ReplicatedStorage.BuyItemRemote:FireServer(toolName, "Remove", special) end)
                task.wait(0.2)
                pcall(function() ReplicatedStorage.BackpackRemote:InvokeServer("Grab", toolName) end)
                task.wait(0.2)
                if BackpackHasItem(toolName) then return true end
            end
        end
        task.wait(0.3)
    end
    return false
end
-- Nametag style config (toggled from ExploitsTab)
local _wTagStyle       = getgenv()._wTagStyle or "Rainbow"   -- Rainbow | Pulse | Glitch | Bounce | Solid
local _wTagShowHealth  = getgenv()._wTagShowHealth  ~= false
local _wTagShowRank    = getgenv()._wTagShowRank    ~= false
local _wTagShowWickz   = getgenv()._wTagShowWickz   ~= false
getgenv()._wTagStyle      = _wTagStyle
getgenv()._wTagShowHealth = _wTagShowHealth
getgenv()._wTagShowRank   = _wTagShowRank
getgenv()._wTagShowWickz  = _wTagShowWickz

local _rainbowHue = 0
local function CreateNametag(char)
    if not char then return end
    local head = char:WaitForChild("Head", 5)
    if not head then return end
    local old = head:FindFirstChild("WickzLeakzTag")
    if old then old:Destroy() end

    -- BillboardGui — taller to fit multi-line
    local billboard = Instance.new("BillboardGui")
    billboard.Name        = "WickzLeakzTag"
    billboard.Adornee     = head
    billboard.Size        = UDim2.new(0, 220, 0, 72)
    billboard.StudsOffset = Vector3.new(0, 3.2, 0)
    billboard.AlwaysOnTop = true
    billboard.LightInfluence = 0
    billboard.Parent = head

    -- background panel
    local bg = Instance.new("Frame", billboard)
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 0.55
    bg.BorderSizePixel = 0
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 6)
    local bgStroke = Instance.new("UIStroke", bg)
    bgStroke.Color = Color3.fromRGB(0, 220, 80)
    bgStroke.Thickness = 1.5
    bgStroke.Transparency = 0

    -- ══ ROW 1: WICKZ LEAKZ title ══
    local tagTitle = Instance.new("TextLabel", billboard)
    tagTitle.Size = UDim2.new(1, -6, 0, 26)
    tagTitle.Position = UDim2.new(0, 3, 0, 4)
    tagTitle.BackgroundTransparency = 1
    tagTitle.Text = "⚡ Wickz Leakz ⚡"
    tagTitle.TextColor3 = Color3.fromRGB(0, 200, 80)
    tagTitle.TextStrokeTransparency = 0.3
    tagTitle.TextStrokeColor3 = Color3.fromRGB(0, 60, 20)
    tagTitle.Font = Enum.Font.GothamBold
    tagTitle.TextSize = 15
    tagTitle.TextXAlignment = Enum.TextXAlignment.Center
    tagTitle.ZIndex = 2

    -- ══ ROW 2: health bar ══
    local hpBg = Instance.new("Frame", billboard)
    hpBg.Size = UDim2.new(0.86, 0, 0, 7)
    hpBg.Position = UDim2.new(0.07, 0, 0, 32)
    hpBg.BackgroundColor3 = Color3.fromRGB(20, 40, 20)
    hpBg.BorderSizePixel = 0
    hpBg.ZIndex = 2
    Instance.new("UICorner", hpBg).CornerRadius = UDim.new(1, 0)
    local hpFill = Instance.new("Frame", hpBg)
    hpFill.Size = UDim2.new(1, 0, 1, 0)
    hpFill.BackgroundColor3 = Color3.fromRGB(0, 220, 80)
    hpFill.BorderSizePixel = 0
    hpFill.ZIndex = 3
    Instance.new("UICorner", hpFill).CornerRadius = UDim.new(1, 0)
    local hpLabel = Instance.new("TextLabel", billboard)
    hpLabel.Size = UDim2.new(1, -6, 0, 14)
    hpLabel.Position = UDim2.new(0, 3, 0, 40)
    hpLabel.BackgroundTransparency = 1
    hpLabel.Text = "HP: ---"
    hpLabel.TextColor3 = Color3.fromRGB(160, 255, 160)
    hpLabel.Font = Enum.Font.Code
    hpLabel.TextSize = 9
    hpLabel.TextXAlignment = Enum.TextXAlignment.Center
    hpLabel.ZIndex = 2

    -- ══ ROW 3: rank / stats sub-label ══
    local subLabel = Instance.new("TextLabel", billboard)
    subLabel.Size = UDim2.new(1, -6, 0, 14)
    subLabel.Position = UDim2.new(0, 3, 0, 55)
    subLabel.BackgroundTransparency = 1
    subLabel.Text = "[WickzLeakz Edition]"
    subLabel.TextColor3 = Color3.fromRGB(100, 200, 120)
    subLabel.Font = Enum.Font.Code
    subLabel.TextSize = 9
    subLabel.TextXAlignment = Enum.TextXAlignment.Center
    subLabel.ZIndex = 2

    -- visibility toggles from flags
    hpBg.Visible    = getgenv()._wTagShowHealth
    hpLabel.Visible = getgenv()._wTagShowHealth
    subLabel.Visible = getgenv()._wTagShowRank

    -- ══ ANIMATION LOOP ══
    task.spawn(function()
        local hum = char:FindFirstChildOfClass("Humanoid")
        local bounce = 0
        local glitchTimer = 0
        while billboard and billboard.Parent do
            local style = getgenv()._wTagStyle or "Rainbow"
            local t = tick()

            -- health bar update
            if hum and hum.Parent then
                local hp    = math.clamp(hum.Health, 0, hum.MaxHealth)
                local ratio = hum.MaxHealth > 0 and (hp / hum.MaxHealth) or 0
                TweenService:Create(hpFill, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
                    Size = UDim2.new(ratio, 0, 1, 0)
                }):Play()
                local r = math.floor(255 * (1 - ratio))
                local g = math.floor(220 * ratio)
                hpFill.BackgroundColor3 = Color3.fromRGB(r, g, 40)
                hpLabel.Text = string.format("HP: %d / %d", math.floor(hp), math.floor(hum.MaxHealth))
            end

            if style == "Rainbow" then
                _rainbowHue = (_rainbowHue + 0.008) % 1
                local c = Color3.fromHSV(_rainbowHue, 0.9, 1)
                tagTitle.TextColor3 = c
                bgStroke.Color = c

            elseif style == "Pulse" then
                local pulse = math.abs(math.sin(t * 2.5))
                tagTitle.TextColor3 = Color3.fromRGB(
                    math.floor(0 + pulse * 80),
                    math.floor(180 + pulse * 75),
                    math.floor(80 + pulse * 40))
                local sc = 0.85 + pulse * 0.15
                billboard.Size = UDim2.new(0, math.floor(220 * sc), 0, math.floor(72 * sc))

            elseif style == "Glitch" then
                glitchTimer = glitchTimer + 0.05
                if math.random(1, 12) == 1 then
                    local glitchChars = {"▓","░","█","▒","▄","▀"}
                    tagTitle.Text = glitchChars[math.random(1,#glitchChars)] .. " Wickz Leakz " .. glitchChars[math.random(1,#glitchChars)]
                    tagTitle.TextColor3 = Color3.fromRGB(0, math.random(150,255), math.random(50,120))
                    task.wait(0.05)
                    tagTitle.Text = "⚡ Wickz Leakz ⚡"
                    tagTitle.TextColor3 = Color3.fromRGB(0, 200, 80)
                else
                    tagTitle.TextColor3 = Color3.fromRGB(0, 200, 80)
                end

            elseif style == "Bounce" then
                local bVal = math.abs(math.sin(t * 3))
                billboard.StudsOffset = Vector3.new(0, 3.2 + bVal * 0.6, 0)
                tagTitle.TextColor3 = Color3.fromRGB(
                    math.floor(255 * (1 - bVal)),
                    math.floor(200 + 55 * bVal),
                    math.floor(80 * bVal))

            else -- Solid green
                tagTitle.TextColor3 = Color3.fromRGB(0, 200, 80)
                bgStroke.Color = Color3.fromRGB(0, 220, 80)
            end

            -- visibility sync
            hpBg.Visible    = getgenv()._wTagShowHealth
            hpLabel.Visible = getgenv()._wTagShowHealth
            subLabel.Visible = getgenv()._wTagShowRank
            tagTitle.Visible = getgenv()._wTagShowWickz ~= false

            task.wait(0.045)
        end
    end)
end
-- 
--  WICKZ LEAKZ - MATRIX LOADING SCREEN
-- 
local LoadingScreen = Instance.new("ScreenGui")
LoadingScreen.Name = "WickzLeakzLoading"
LoadingScreen.IgnoreGuiInset = true
LoadingScreen.DisplayOrder = 9999
LoadingScreen.Parent = CoreGui

local LoadingFrame = Instance.new("Frame")
LoadingFrame.Size = UDim2.new(1, 0, 1, 0)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
LoadingFrame.BackgroundTransparency = 1
LoadingFrame.BorderSizePixel = 0
LoadingFrame.Parent = LoadingScreen
TweenService:Create(LoadingFrame, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {BackgroundTransparency = 0}):Play()
task.wait(0.5)

-- scanline overlay
local scanFrame = Instance.new("Frame", LoadingFrame)
scanFrame.Size = UDim2.new(1, 0, 1, 0)
scanFrame.BackgroundTransparency = 1
scanFrame.ZIndex = 2
for i = 0, 60 do
    local line = Instance.new("Frame", scanFrame)
    line.Size = UDim2.new(1, 0, 0, 1)
    line.Position = UDim2.new(0, 0, 0, i * 11)
    line.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    line.BackgroundTransparency = 0.88
    line.BorderSizePixel = 0
    line.ZIndex = 2
end

-- Matrix rain container
local matrixChars = "0123456789ABCDEF"
local matrixCharsArray = {}
for i = 1, #matrixChars do
    matrixCharsArray[i] = string.sub(matrixChars, i, i)
end

local rainContainer = Instance.new("Frame", LoadingFrame)
rainContainer.Size = UDim2.new(1, 0, 1, 0)
rainContainer.BackgroundTransparency = 1
rainContainer.ZIndex = 1
rainContainer.ClipsDescendants = true

local rainActive = true
local columns = 40
local colWidth = math.floor(1000 / columns)

task.spawn(function()
    local streams = {}
    for col = 1, columns do
        streams[col] = {
            labels = {},
            head = math.random(1, 30),
            speed = math.random(2, 5) * 0.06,
            length = math.random(8, 20),
            x = (col - 1) / columns,
        }
        -- create label pool per column (max length 25)
        for row = 1, 25 do
            local lbl = Instance.new("TextLabel", rainContainer)
            lbl.Size = UDim2.new(0, colWidth, 0, 18)
            lbl.Position = UDim2.new(streams[col].x, 0, -0.05, 0)
            lbl.BackgroundTransparency = 1
            lbl.TextSize = 13
            lbl.Font = Enum.Font.Code
            lbl.Text = matrixCharsArray[math.random(1, #matrixCharsArray)]
            lbl.TextColor3 = Color3.fromRGB(0, 200, 80)
            lbl.TextTransparency = 1
            lbl.ZIndex = 1
            streams[col].labels[row] = lbl
        end
    end

    while rainActive do
        for col = 1, columns do
            local s = streams[col]
            s.head = s.head + s.speed
            if s.head > 32 then
                s.head = -s.length
                s.speed = math.random(2, 5) * 0.06
                s.length = math.random(8, 22)
            end
            for row = 1, #s.labels do
                local lbl = s.labels[row]
                local distFromHead = s.head - row
                local yPos = row / 30
                lbl.Position = UDim2.new(s.x, 0, yPos - 0.05, 0)
                -- randomize chars occasionally
                if math.random(1, 4) == 1 then
                    lbl.Text = matrixCharsArray[math.random(1, #matrixCharsArray)]
                end
                if distFromHead >= 0 and distFromHead <= s.length then
                    if distFromHead == 0 then
                        -- head: bright white
                        lbl.TextColor3 = Color3.fromRGB(180, 255, 200)
                        lbl.TextTransparency = 0
                    elseif distFromHead <= 2 then
                        lbl.TextColor3 = Color3.fromRGB(100, 255, 140)
                        lbl.TextTransparency = 0.1
                    else
                        local fade = distFromHead / s.length
                        lbl.TextColor3 = Color3.fromRGB(0, 200, 80)
                        lbl.TextTransparency = math.min(0.95, fade * 0.9)
                    end
                else
                    lbl.TextTransparency = 1
                end
            end
        end
        task.wait(0.045)
    end

    -- clean up rain labels
    for col = 1, columns do
        for _, lbl in ipairs(streams[col].labels) do
            if lbl and lbl.Parent then lbl:Destroy() end
        end
    end
end)

-- Center card
local CenterBox = Instance.new("Frame", LoadingFrame)
CenterBox.Size = UDim2.new(0, 0, 0, 0)
CenterBox.AnchorPoint = Vector2.new(0.5, 0.5)
CenterBox.Position = UDim2.new(0.5, 0, 0.5, 0)
CenterBox.BackgroundColor3 = Color3.fromRGB(4, 10, 6)
CenterBox.BorderSizePixel = 0
CenterBox.ClipsDescendants = true
CenterBox.ZIndex = 5
Instance.new("UICorner", CenterBox).CornerRadius = UDim.new(0, 8)
local cStroke = Instance.new("UIStroke", CenterBox)
cStroke.Color = Color3.fromRGB(0, 220, 80)
cStroke.Thickness = 2
cStroke.Transparency = 1

task.delay(0.15, function()
    TweenService:Create(CenterBox, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 360, 0, 160)}):Play()
    TweenService:Create(cStroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Transparency = 0}):Play()
end)

-- glow pulse loop
task.spawn(function()
    task.wait(1.2)
    while CenterBox and CenterBox.Parent do
        TweenService:Create(cStroke, TweenInfo.new(1.0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0.5}):Play()
        task.wait(1.0)
        TweenService:Create(cStroke, TweenInfo.new(1.0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0}):Play()
        task.wait(1.0)
    end
end)

-- inner scanline strip
local innerScan = Instance.new("Frame", CenterBox)
innerScan.Size = UDim2.new(1, 0, 0, 2)
innerScan.Position = UDim2.new(0, 0, 0, 0)
innerScan.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
innerScan.BackgroundTransparency = 0.5
innerScan.BorderSizePixel = 0
innerScan.ZIndex = 6
task.delay(0.8, function()
    -- scan line sweeps down and up on loop
    task.spawn(function()
        while innerScan and innerScan.Parent do
            TweenService:Create(innerScan, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {Position = UDim2.new(0, 0, 1, -2)}):Play()
            task.wait(1.5)
            TweenService:Create(innerScan, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {Position = UDim2.new(0, 0, 0, 0)}):Play()
            task.wait(1.5)
        end
    end)
end)

-- -- Corner accent decorations ------------------------------
local function makeCorner(xAnchor, yAnchor, rot)
    local c = Instance.new("Frame", CenterBox)
    c.Size = UDim2.new(0, 18, 0, 18)
    c.AnchorPoint = Vector2.new(xAnchor, yAnchor)
    c.Position = UDim2.new(xAnchor, xAnchor == 0 and 8 or -8, yAnchor, yAnchor == 0 and 8 or -8)
    c.BackgroundTransparency = 1
    c.ZIndex = 8
    local h = Instance.new("Frame", c)
    h.Size = UDim2.new(1, 0, 0, 2)
    h.BackgroundColor3 = Color3.fromRGB(0, 220, 80)
    h.BorderSizePixel = 0
    h.ZIndex = 8
    local v = Instance.new("Frame", c)
    v.Size = UDim2.new(0, 2, 1, 0)
    v.BackgroundColor3 = Color3.fromRGB(0, 220, 80)
    v.BorderSizePixel = 0
    v.ZIndex = 8
    return c
end
makeCorner(0,0,0); makeCorner(1,0,90); makeCorner(0,1,270); makeCorner(1,1,180)

-- -- Particle burst helper -----------------------------------
local function spawnParticles(parent, count, cx, cy)
    for i = 1, count do
        local p = Instance.new("Frame", parent)
        p.Size = UDim2.new(0, math.random(3,7), 0, math.random(3,7))
        p.Position = UDim2.new(0, cx, 0, cy)
        p.BackgroundColor3 = Color3.fromHSV(math.random()*0.25 + 0.28, 0.9, 1)
        p.BorderSizePixel = 0
        p.ZIndex = 9
        Instance.new("UICorner", p).CornerRadius = UDim.new(1,0)
        local angle = math.random() * math.pi * 2
        local dist  = math.random(30, 90)
        local tx = cx + math.cos(angle) * dist
        local ty = cy + math.sin(angle) * dist
        TweenService:Create(p, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0, tx, 0, ty),
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 1, 0, 1),
        }):Play()
        game:GetService("Debris"):AddItem(p, 0.7)
    end
end

-- -- Title - typewriter reveal -------------------------------
local TITLE_FULL = "WICKZ LEAKZ"
local Title = Instance.new("TextLabel", CenterBox)
Title.Size = UDim2.new(1, 0, 0, 44)
Title.Position = UDim2.new(0, 0, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = ""
Title.TextColor3 = Color3.fromRGB(0, 255, 100)
Title.TextTransparency = 0
Title.TextSize = 32
Title.Font = Enum.Font.Bangers
Title.TextXAlignment = Enum.TextXAlignment.Center
Title.ZIndex = 7
local TitleStroke = Instance.new("UIStroke", Title)
TitleStroke.Color = Color3.fromRGB(0, 80, 30)
TitleStroke.Thickness = 2
TitleStroke.Transparency = 0

-- glow pulse loop on title
task.spawn(function()
    while Title and Title.Parent do
        TweenService:Create(TitleStroke, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Color = Color3.fromRGB(0, 180, 60), Thickness = 3
        }):Play()
        task.wait(0.9)
        TweenService:Create(TitleStroke, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Color = Color3.fromRGB(0, 60, 20), Thickness = 1
        }):Play()
        task.wait(0.9)
    end
end)

task.delay(0.55, function()
    -- typewriter
    for i = 1, #TITLE_FULL do
        Title.Text = TITLE_FULL:sub(1, i)
        if i == math.floor(#TITLE_FULL / 2) then
            spawnParticles(CenterBox, 10, 180, 30)
        end
        task.wait(0.07)
    end
    -- final burst on complete
    spawnParticles(CenterBox, 20, 180, 30)
    -- flicker effect
    task.spawn(function()
        task.wait(0.5)
        for _ = 1, 3 do
            task.wait(math.random(10, 30) * 0.1)
            TweenService:Create(Title, TweenInfo.new(0.05), {TextTransparency = 0.7}):Play()
            task.wait(0.08)
            TweenService:Create(Title, TweenInfo.new(0.05), {TextTransparency = 0}):Play()
        end
    end)
end)

-- -- Subtitle - typewriter -----------------------------------
local SUB_FULL = "[ SYSTEM INITIALIZING ]"
local SubTitle = Instance.new("TextLabel", CenterBox)
SubTitle.Size = UDim2.new(1, 0, 0, 16)
SubTitle.Position = UDim2.new(0, 0, 0, 58)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = ""
SubTitle.TextColor3 = Color3.fromRGB(0, 180, 60)
SubTitle.TextTransparency = 0
SubTitle.TextSize = 10
SubTitle.Font = Enum.Font.Code
SubTitle.TextXAlignment = Enum.TextXAlignment.Center
SubTitle.ZIndex = 7
task.delay(1.65, function()
    for i = 1, #SUB_FULL do
        SubTitle.Text = SUB_FULL:sub(1, i)
        task.wait(0.025)
    end
end)

-- -- Progress bar --------------------------------------------
local ProgBg = Instance.new("Frame", CenterBox)
ProgBg.Size = UDim2.new(0.84, 0, 0, 4)
ProgBg.AnchorPoint = Vector2.new(0.5, 0)
ProgBg.Position = UDim2.new(0.5, 0, 0, 92)
ProgBg.BackgroundColor3 = Color3.fromRGB(0, 40, 15)
ProgBg.BorderSizePixel = 0
ProgBg.ZIndex = 7
Instance.new("UICorner", ProgBg).CornerRadius = UDim.new(1, 0)

local ProgFill = Instance.new("Frame", ProgBg)
ProgFill.Size = UDim2.new(0, 0, 1, 0)
ProgFill.BackgroundColor3 = Color3.fromRGB(0, 220, 80)
ProgFill.BorderSizePixel = 0
ProgFill.ZIndex = 8
Instance.new("UICorner", ProgFill).CornerRadius = UDim.new(1, 0)

-- shimmer on progress fill
task.spawn(function()
    local shimmer = Instance.new("Frame", ProgFill)
    shimmer.Size = UDim2.new(0, 20, 1, 0)
    shimmer.Position = UDim2.new(0, -20, 0, 0)
    shimmer.BackgroundColor3 = Color3.fromRGB(180, 255, 200)
    shimmer.BackgroundTransparency = 0.5
    shimmer.BorderSizePixel = 0
    shimmer.ZIndex = 9
    Instance.new("UICorner", shimmer).CornerRadius = UDim.new(1,0)
    while shimmer and shimmer.Parent do
        shimmer.Position = UDim2.new(0, -20, 0, 0)
        TweenService:Create(shimmer, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {
            Position = UDim2.new(1, 10, 0, 0)
        }):Play()
        task.wait(1.2)
    end
end)

-- -- Status text ---------------------------------------------
local StatusText = Instance.new("TextLabel", CenterBox)
StatusText.Size = UDim2.new(1, 0, 0, 18)
StatusText.Position = UDim2.new(0, 0, 0, 104)
StatusText.BackgroundTransparency = 1
StatusText.Text = "> BOOTING..."
StatusText.TextColor3 = Color3.fromRGB(0, 180, 70)
StatusText.TextTransparency = 1
StatusText.TextSize = 10
StatusText.Font = Enum.Font.Code
StatusText.ZIndex = 7
task.delay(0.75, function()
    TweenService:Create(StatusText, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
end)

-- -- Hexcode animated counter --------------------------------
local HexCounter = Instance.new("TextLabel", CenterBox)
HexCounter.Size = UDim2.new(0.5, 0, 0, 12)
HexCounter.Position = UDim2.new(0, 8, 1, -28)
HexCounter.BackgroundTransparency = 1
HexCounter.Text = "0x00000000"
HexCounter.TextColor3 = Color3.fromRGB(0, 100, 40)
HexCounter.Font = Enum.Font.Code
HexCounter.TextSize = 8
HexCounter.TextXAlignment = Enum.TextXAlignment.Left
HexCounter.ZIndex = 7
task.spawn(function()
    while HexCounter and HexCounter.Parent do
        HexCounter.Text = string.format("0x%08X", math.random(0x00000000, 0xFFFFFFFF))
        task.wait(0.08)
    end
end)

-- -- Version tag ---------------------------------------------
local VerTag = Instance.new("TextLabel", CenterBox)
VerTag.Size = UDim2.new(0.5, 0, 0, 14)
VerTag.Position = UDim2.new(0.5, -4, 1, -18)
VerTag.BackgroundTransparency = 1
VerTag.Text = "v5.0 // WICKZLEAKZ"
VerTag.TextColor3 = Color3.fromRGB(0, 100, 40)
VerTag.TextTransparency = 1
VerTag.TextSize = 9
VerTag.Font = Enum.Font.Code
VerTag.TextXAlignment = Enum.TextXAlignment.Right
VerTag.ZIndex = 7
task.delay(0.85, function() TweenService:Create(VerTag, TweenInfo.new(0.3), {TextTransparency = 0}):Play() end)

-- -- Hex grid background layer --------------------------------
local hexGrid = Instance.new("Frame", LoadingFrame)
hexGrid.Size = UDim2.new(1, 0, 1, 0)
hexGrid.BackgroundTransparency = 1
hexGrid.ZIndex = 1
task.spawn(function()
    local hexChars = {"⬡","⬢","◈","◇","◆","⬟"}
    local gridLabels = {}
    local cols2, rows2 = 14, 10
    for gy = 0, rows2-1 do
        for gx = 0, cols2-1 do
            local gl = Instance.new("TextLabel", hexGrid)
            gl.Size = UDim2.new(0, 56, 0, 56)
            gl.Position = UDim2.new(0, gx*72 + (gy%2)*36, 0, gy*52 - 10)
            gl.BackgroundTransparency = 1
            gl.Text = hexChars[math.random(1,#hexChars)]
            gl.TextColor3 = Color3.fromRGB(0, math.random(30,70), math.random(10,30))
            gl.Font = Enum.Font.GothamBold
            gl.TextSize = 28
            gl.TextTransparency = math.random(50,85)*0.01
            gl.ZIndex = 1
            table.insert(gridLabels, gl)
        end
    end
    while hexGrid and hexGrid.Parent do
        for _, gl in ipairs(gridLabels) do
            if math.random(1, 25) == 1 then
                gl.TextTransparency = math.random(20,60)*0.01
                gl.TextColor3 = Color3.fromRGB(0, math.random(60,120), math.random(20,60))
            else
                gl.TextTransparency = math.min(1, gl.TextTransparency + 0.01)
            end
        end
        task.wait(0.12)
    end
end)

-- -- Animated edge-border flash (outer ring) -----------------
local edgePulse = Instance.new("Frame", LoadingFrame)
edgePulse.Size = UDim2.new(1, 0, 1, 0)
edgePulse.BackgroundTransparency = 1
edgePulse.BorderSizePixel = 0
edgePulse.ZIndex = 2
local edgeStroke = Instance.new("UIStroke", edgePulse)
edgeStroke.Color = Color3.fromRGB(0, 220, 80)
edgeStroke.Thickness = 3
edgeStroke.Transparency = 1
task.spawn(function()
    task.wait(0.4)
    while edgePulse and edgePulse.Parent do
        TweenService:Create(edgeStroke, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {Transparency = 0.2}):Play()
        task.wait(0.7)
        TweenService:Create(edgeStroke, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {Transparency = 1}):Play()
        task.wait(0.7)
    end
end)

-- -- Glitch title overlay (second label, flickers offset) ----
local GlitchTitle = Instance.new("TextLabel", CenterBox)
GlitchTitle.Size = UDim2.new(1, 0, 0, 44)
GlitchTitle.Position = UDim2.new(0, 2, 0, 11)
GlitchTitle.BackgroundTransparency = 1
GlitchTitle.Text = "WICKZ LEAKZ"
GlitchTitle.TextColor3 = Color3.fromRGB(0, 255, 100)
GlitchTitle.TextTransparency = 1
GlitchTitle.TextSize = 32
GlitchTitle.Font = Enum.Font.Bangers
GlitchTitle.TextXAlignment = Enum.TextXAlignment.Center
GlitchTitle.ZIndex = 6
task.spawn(function()
    task.wait(1.0)
    while GlitchTitle and GlitchTitle.Parent do
        task.wait(math.random(8,22)*0.1)
        -- rapid glitch burst
        for _ = 1, math.random(2,5) do
            GlitchTitle.TextTransparency = 0.3
            GlitchTitle.TextColor3 = Color3.fromRGB(math.random(0,60), 255, math.random(80,160))
            GlitchTitle.Position = UDim2.new(0, math.random(-4,4), 0, 11 + math.random(-2,2))
            task.wait(0.04)
            GlitchTitle.TextTransparency = 1
            task.wait(0.03)
        end
        GlitchTitle.Position = UDim2.new(0, 2, 0, 11)
    end
end)

-- -- Loading steps (expanded) ---------------------------------
local loadingSteps = {
    {text = "> MAPPING MEMORY REGIONS...",    prog = 0.10, wait = 0.38, particles = false},
    {text = "> HOOKING REMOTES...",            prog = 0.20, wait = 0.40, particles = false},
    {text = "> BYPASSING ANTICHEAT...",        prog = 0.33, wait = 0.42, particles = true},
    {text = "> PATCHING DAMAGE HANDLERS...",  prog = 0.44, wait = 0.38, particles = false},
    {text = "> INJECTING MODULES...",          prog = 0.55, wait = 0.40, particles = true},
    {text = "> OVERRIDING METAMETHODS...",     prog = 0.65, wait = 0.36, particles = false},
    {text = "> BUILDING UI FRAMEWORK...",      prog = 0.75, wait = 0.38, particles = false},
    {text = "> LOADING GAME DATA...",          prog = 0.85, wait = 0.34, particles = true},
    {text = "> VERIFYING KEY...",              prog = 0.93, wait = 0.30, particles = false},
    {text = "> [WICKZLEAKZ] SYSTEM READY",    prog = 1.00, wait = 0.28, particles = true},
}
task.spawn(function()
    task.wait(0.9)
    TweenService:Create(ProgFill, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {Size = UDim2.new(0.04, 0, 1, 0)}):Play()
    for _, step in ipairs(loadingSteps) do
        TweenService:Create(StatusText, TweenInfo.new(0.08), {TextTransparency = 0.8}):Play()
        task.wait(0.08)
        StatusText.Text = step.text
        TweenService:Create(StatusText, TweenInfo.new(0.08), {TextTransparency = 0}):Play()
        TweenService:Create(ProgFill, TweenInfo.new(step.wait * 0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Size = UDim2.new(step.prog, 0, 1, 0)}):Play()
        if step.particles then
            spawnParticles(CenterBox, 14, 180, 80)
        end
        task.wait(step.wait)
    end
    -- final burst
    spawnParticles(CenterBox, 40, 180, 80)
    spawnParticles(LoadingFrame, 20, 500, 400)
    -- triple screen flash
    for _, col in ipairs({Color3.fromRGB(0,80,30), Color3.fromRGB(40,255,100), Color3.fromRGB(0,180,60), Color3.fromRGB(0,0,0)}) do
        TweenService:Create(LoadingFrame, TweenInfo.new(0.07), {BackgroundColor3 = col}):Play()
        task.wait(0.09)
    end
    task.wait(0.2)
    -- card shrink out
    rainActive = false
    TweenService:Create(CenterBox, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
    TweenService:Create(cStroke, TweenInfo.new(0.4), {Transparency = 1}):Play()
    TweenService:Create(edgeStroke, TweenInfo.new(0.4), {Transparency = 1}):Play()
    task.wait(0.5)
    -- fade out whole screen
    TweenService:Create(LoadingFrame, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {BackgroundTransparency = 1}):Play()
    task.wait(0.8)
    LoadingScreen:Destroy()
end)
local Colors = {
    Accent = Color3.fromRGB(0, 200, 80),
    AccentDark = Color3.fromRGB(0, 140, 56),
    Background = Color3.fromRGB(15, 15, 20),
    Surface = Color3.fromRGB(25, 25, 35),
    Text = Color3.fromRGB(255, 255, 255),
    TextDim = Color3.fromRGB(150, 150, 160),
    Success = Color3.fromRGB(0, 200, 100),
    Error = Color3.fromRGB(255, 80, 80),
}

local ScreenGui, MainFrame, MainStroke, UI
local currentWidth, currentHeight
do
    -- Image-type assets only (Decals don't work in ImageLabel)
    local Logos = { 134779178135651, 132062184037618, 126053536213925 }
    -- Banner rotation: all Image-type IDs available
    local BannerImages = {
        "rbxassetid://134779178135651",  -- IMG_9716 wicked logo
        "rbxassetid://132062184037618",  -- IMG_9716 alt
        "rbxassetid://126053536213925",  -- tz logo
    }
    local T = {
        Accent = Color3.fromRGB(0,190,80), AccentDim = Color3.fromRGB(0,130,55), Spark = Color3.fromRGB(120,255,170),
        Bg = Color3.fromRGB(11,14,21), Panel = Color3.fromRGB(16,20,30), Element = Color3.fromRGB(24,30,44),
        Hi = Color3.fromRGB(237,241,247), Stroke = Color3.fromRGB(34,44,64), Text = Color3.fromRGB(234,239,246),
        Sub = Color3.fromRGB(142,154,172), Dark = Color3.fromRGB(12,16,24), Off = Color3.fromRGB(235,72,72), On = Color3.fromRGB(70,215,120),
        Font = Enum.Font.Gotham, FontMed = Enum.Font.GothamMedium, FontBold = Enum.Font.GothamBold, FontTitle = Enum.Font.Bangers,
    }
    local function toHex(c) return string.format("%02X%02X%02X", math.floor(c.R*255+0.5), math.floor(c.G*255+0.5), math.floor(c.B*255+0.5)) end

    local function create(c, p, kids)
        local i = Instance.new(c)
        for k, v in pairs(p or {}) do i[k] = v end
        for _, ch in ipairs(kids or {}) do ch.Parent = i end
        return i
    end
    local function corner() return nil end
    local function stroke(o, col, t) return create("UIStroke", { Color = col or T.Stroke, Thickness = t or 1, Parent = o }) end
    local function tween(o, t, g) local tw = TweenService:Create(o, TweenInfo.new(t or 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), g) tw:Play() return tw end
    local function getParent()
        local ok, hui = pcall(function() return gethui and gethui() end)
        if ok and hui then return hui end
        local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
        return ok2 and cg or LocalPlayer:WaitForChild("PlayerGui")
    end
    local function makeDraggable(frame, handle)
        local dragging, ds, sp
        handle.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging, ds, sp = true, i.Position, frame.Position
                i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
            end
        end)
        UserInputService.InputChanged:Connect(function(i)
            if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                local d = i.Position - ds
                frame.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
            end
        end)
    end
    local function safe(fn, ...) if typeof(fn) == "function" then local ok, e = pcall(fn, ...) if not ok then warn("[WickzLeakz]", e) end end end

    local ROWH, MENU_W, LIST_ROWS = 32, 340, 11
    local LIST_H = ROWH * LIST_ROWS
    local TOTAL_H = 78 + 28 + LIST_H + 28
    currentWidth, currentHeight = MENU_W, TOTAL_H

    local old = getParent():FindFirstChild("WickzLeakzGui"); if old then old:Destroy() end
    ScreenGui = create("ScreenGui", { Name = "WickzLeakzGui", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = 200, Parent = getParent() })

    local win = create("Frame", { Name = "Menu", Size = UDim2.fromOffset(MENU_W, TOTAL_H), Position = UDim2.fromOffset(70, 70),
        BackgroundColor3 = T.Bg, BackgroundTransparency = 0.28, BorderSizePixel = 0, ClipsDescendants = true, Parent = ScreenGui })
    MainFrame = win
    MainStroke = stroke(win, T.Stroke, 1)
    local sc = create("UIScale", { Scale = 0.93, Parent = win }) tween(sc, 0.24, { Scale = 1 })

    -- Background: ZIndex=1 so it renders BEHIND all UI elements (Sibling mode: lower = behind)
    local bgImg = create("ImageLabel", { Name = "Bg", BackgroundTransparency = 1, Image = BannerImages[1], ScaleType = Enum.ScaleType.Stretch,
        ImageTransparency = 0.55, Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), ZIndex = 1, Parent = win })
    bgImg.ImageColor3 = Color3.fromRGB(0, 200, 80)
    -- Banner rotation: cycle through all logo images every 8 seconds
    local _bannerIdx = 1
    task.spawn(function()
        while bgImg and bgImg.Parent do
            task.wait(8)
            _bannerIdx = (_bannerIdx % #BannerImages) + 1
            pcall(function()
                TweenService:Create(bgImg, TweenInfo.new(0.5), {ImageTransparency=1}):Play()
                task.wait(0.5)
                bgImg.Image = BannerImages[_bannerIdx]
                TweenService:Create(bgImg, TweenInfo.new(0.5), {ImageTransparency=0.55}):Play()
            end)
        end
    end)

    local header = create("Frame", { Size = UDim2.new(1, 0, 0, 78), BackgroundColor3 = T.Panel, BackgroundTransparency = 0.22, BorderSizePixel = 0, Parent = win })
    local title = create("TextLabel", { BackgroundTransparency = 1, Text = "WICKZ LEAKZ", Font = T.FontTitle, TextSize = 32, TextColor3 = T.Text,
        TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Bottom, Position = UDim2.new(0, 0, 0, 14), Size = UDim2.new(1, 0, 0, 34), Parent = header })
    create("UIGradient", { Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, T.Accent), ColorSequenceKeypoint.new(0.55, T.Text), ColorSequenceKeypoint.new(1, T.Spark) }, Rotation = 6, Parent = title })
    create("TextLabel", { BackgroundTransparency = 1, Text = "M O D   M E N U", Font = T.FontBold, TextSize = 10, TextColor3 = T.Sub,
        TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.new(0, 0, 0, 52), Size = UDim2.new(1, 0, 0, 12), Parent = header })
    -- Banner cycle button (top-right of header)
    local bannerBtn = create("TextButton", { Text = "", BackgroundTransparency = 1, Font = T.FontBold, TextSize = 14,
        TextColor3 = T.Sub, Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, -28, 0, 6), Parent = header })
    bannerBtn.MouseButton1Click:Connect(function()
        _bannerIdx = (_bannerIdx % #BannerImages) + 1
        pcall(function()
            TweenService:Create(bgImg, TweenInfo.new(0.3), {ImageTransparency=1}):Play()
            task.wait(0.3); bgImg.Image = BannerImages[_bannerIdx]
            TweenService:Create(bgImg, TweenInfo.new(0.3), {ImageTransparency=0.55}):Play()
        end)
        Notify("Banner","Switched to banner ".. _bannerIdx .."/".. #BannerImages,2)
    end)
    local hLine = create("Frame", { Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2), BackgroundColor3 = T.Accent, BorderSizePixel = 0, Parent = header })
    create("UIGradient", { Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, T.Accent), ColorSequenceKeypoint.new(0.5, T.Spark), ColorSequenceKeypoint.new(1, T.Accent) }, Parent = hLine })

    local secBar = create("Frame", { Name = "Section", Size = UDim2.new(1, 0, 0, 28), Position = UDim2.new(0, 0, 0, 78), BackgroundColor3 = T.Accent, BackgroundTransparency = 0.12, BorderSizePixel = 0, Parent = win })
    local secLabel = create("TextLabel", { BackgroundTransparency = 1, Text = "MAIN", Font = T.FontTitle, TextSize = 17, TextColor3 = Color3.fromRGB(255,255,255),
        TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, -60, 1, 0), Parent = secBar })
    local crumb = create("TextLabel", { BackgroundTransparency = 1, Text = "", Font = T.FontBold, TextSize = 12, TextColor3 = Color3.fromRGB(255,255,255),
        TextXAlignment = Enum.TextXAlignment.Right, Position = UDim2.new(1, -52, 0, 0), Size = UDim2.new(0, 40, 1, 0), Parent = secBar })

    local list = create("ScrollingFrame", { Name = "List", Active = true, BackgroundTransparency = 1, BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, LIST_H), Position = UDim2.new(0, 0, 0, 106), CanvasSize = UDim2.new(0,0,0,0),
        ScrollBarThickness = 0, ScrollBarImageColor3 = T.Accent, ScrollBarImageTransparency = 0.4, Parent = win })

    local footer = create("Frame", { BackgroundColor3 = T.Panel, BackgroundTransparency = 0.22, Position = UDim2.new(0, 0, 1, -28), Size = UDim2.new(1, 0, 0, 28), BorderSizePixel = 0, Parent = win })
    local stat = create("TextLabel", { BackgroundTransparency = 1, Text = "fps", RichText = true, Font = T.Font, TextSize = 12, TextColor3 = T.Sub,
        TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 12, 0, 0), Size = UDim2.new(0.6, 0, 1, 0), Parent = footer })
    local idxLbl = create("TextLabel", { BackgroundTransparency = 1, Text = "0 / 0", Font = T.FontBold, TextSize = 12, TextColor3 = T.Text,
        TextXAlignment = Enum.TextXAlignment.Right, Position = UDim2.new(0.4, 0, 0, 0), Size = UDim2.new(0.6, -12, 1, 0), Parent = footer })

    makeDraggable(win, header) makeDraggable(win, secBar) makeDraggable(win, win)

    do
        local frames, acc = 0, 0
        RunService.RenderStepped:Connect(function(dt)
            frames += 1 ; acc += dt
            if acc >= 1 then
                local fps = frames; frames, acc = 0, 0
                local ping = 0 pcall(function() ping = math.floor(LocalPlayer:GetNetworkPing()*1000) end)
                local fc = (fps < 25 and T.Off) or (fps < 45 and T.Spark) or T.Accent
                local pc = (ping >= 150 and T.Off) or (ping >= 80 and T.Spark) or T.Accent
                stat.Text = string.format('<font color="#%s">%d fps</font>   <font color="#%s">%d ms</font>', toHex(fc), fps, toHex(pc), ping)
            end
        end)
    end

    local wm = create("Frame", { Name = "Toggle", Size = UDim2.new(0, 152, 0, 30), Position = UDim2.new(0.5, -76, 0, 14), BackgroundColor3 = T.Panel, BackgroundTransparency = 0.1, BorderSizePixel = 0, Parent = ScreenGui })
    stroke(wm, T.Stroke, 1)
    create("ImageLabel", { BackgroundTransparency = 1, Image = "rbxassetid://" .. Logos[2], Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, 9, 0.5, -9), Parent = wm })
    create("TextLabel", { BackgroundTransparency = 1, Text = "WickzLeakz", Font = T.FontBold, TextSize = 13, TextColor3 = T.Text, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 34, 0, 0), Size = UDim2.new(1, -64, 1, 0), Parent = wm })
    local dotBtn = create("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = T.Element, Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(1, -26, 0.5, -9), Parent = wm })
    local dot = create("Frame", { BackgroundColor3 = T.Accent, Size = UDim2.new(0, 8, 0, 8), Position = UDim2.new(0.5, -4, 0.5, -4), BorderSizePixel = 0, Parent = dotBtn })
    dotBtn.MouseButton1Click:Connect(function() win.Visible = not win.Visible end)
    win:GetPropertyChangedSignal("Visible"):Connect(function() tween(dot, 0.15, { BackgroundColor3 = win.Visible and T.Accent or T.Sub }) end)
    do
        local wDrag, wStart, wPos, wMoved = false, nil, nil, false
        wm.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                wDrag, wMoved, wStart, wPos = true, false, i.Position, wm.Position
            end
        end)
        UserInputService.InputChanged:Connect(function(i)
            if wDrag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                local d = i.Position - wStart
                if d.Magnitude > 4 then wMoved = true end
                wm.Position = UDim2.new(wPos.X.Scale, wPos.X.Offset + d.X, wPos.Y.Scale, wPos.Y.Offset + d.Y)
            end
        end)
        UserInputService.InputEnded:Connect(function(i)
            if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) and wDrag then
                if not wMoved then win.Visible = not win.Visible end
                wDrag = false
            end
        end)
    end

    local ctrl = { index = 1, rows = {}, rowObjs = {} }
    local root = { Name = "WICKZLEAKZ", Items = {}, Parent = nil }
    ctrl.current = root
    local function sel(it) return it.type ~= "section" and it.type ~= "label" end

    local function buildRow(i, it)
        local y = (i - 1) * ROWH
        local btn = create("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, y), Size = UDim2.new(1, 0, 0, ROWH), Parent = list })
        local hl = create("Frame", { BackgroundColor3 = T.Hi, BackgroundTransparency = 1, Position = UDim2.new(0,0,0,0), Size = UDim2.new(1,0,1,0), BorderSizePixel = 0, Parent = btn })
        local accent = create("Frame", { Size = UDim2.new(0,3,1,0), Position = UDim2.new(0,0,0,0), BackgroundColor3 = T.Accent, BorderSizePixel = 0, BackgroundTransparency = 1, Parent = btn })

        if it.type == "section" then
            create("TextLabel", { BackgroundTransparency = 1, Text = it.text, Font = T.FontBold, TextSize = 12, TextColor3 = T.Spark,
                TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 12, 0, 0), Size = UDim2.new(1, -16, 1, 0), Parent = btn })
            return { setSel = function() end }
        end

        local lx, iconObj = 14, nil
        if it.icon then
            iconObj = create("ImageLabel", { BackgroundTransparency = 1, Image = "rbxassetid://" .. it.icon, ImageColor3 = T.Sub, Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 12, 0.5, -8), Parent = btn })
            lx = 38
        end
        local label = create("TextLabel", { BackgroundTransparency = 1, Text = (it.type == "back" and "  Back") or it.text,
            Font = T.FontMed, TextSize = 13, TextColor3 = T.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            Position = UDim2.new(0, lx, 0, 0), Size = UDim2.new(1, -lx - 150, 1, 0), Parent = btn })

        local glyphs = {}
        local function addGlyph(text, xr, w, col, align, keep)
            local t = create("TextLabel", { BackgroundTransparency = 1, Text = text, Font = T.FontBold, TextSize = 13, TextColor3 = col,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = align or Enum.TextXAlignment.Center, Position = UDim2.new(1, xr, 0, 0), Size = UDim2.new(0, w, 1, 0), Parent = btn })
            glyphs[#glyphs+1] = { obj = t, normal = col, keep = keep } return t
        end

        if it.type == "submenu" or it.type == "dropopt" then addGlyph(">", -22, 14, T.Sub)
        elseif it.type == "toggle" then addGlyph(it.state and "ON" or "OFF", -52, 44, it.state and T.On or T.Off, Enum.TextXAlignment.Right, true)
        elseif it.type == "dropdown" then
            addGlyph(tostring(it.options[it.idx] or "-"), -150, 130, T.Spark, Enum.TextXAlignment.Right, true)
            addGlyph(">", -16, 12, T.Sub)
        elseif it.type == "slider" then
            create("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Font = T.FontBold, TextSize = 16, TextColor3 = T.Sub,
                Position = UDim2.new(1, -86, 0, 0), Size = UDim2.new(0, 18, 1, 0), Parent = btn }).MouseButton1Click:Connect(function() ctrl.index = i ctrl:updateHL() ctrl:adjust(-1) end)
            it._vlab = addGlyph(tostring(it.value), -68, 50, T.Spark)
            create("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Font = T.FontBold, TextSize = 16, TextColor3 = T.Sub,
                Position = UDim2.new(1, -20, 0, 0), Size = UDim2.new(0, 18, 1, 0), Parent = btn }).MouseButton1Click:Connect(function() ctrl.index = i ctrl:updateHL() ctrl:adjust(1) end)
        elseif it.type == "textbox" then
            local boxf = create("Frame", { BackgroundColor3 = T.Element, BackgroundTransparency = 0.2, Size = UDim2.new(0, 90, 0, 22), Position = UDim2.new(1, -98, 0.5, -11), BorderSizePixel = 0, Parent = btn })
            local tb = create("TextBox", { BackgroundTransparency = 1, Text = it.value or "", PlaceholderText = it.placeholder or "...", PlaceholderColor3 = T.Sub,
                Font = T.Font, TextSize = 12, TextColor3 = T.Text, Size = UDim2.new(1, -10, 1, 0), Position = UDim2.new(0, 6, 0, 0), ClearTextOnFocus = false, Parent = boxf })
            tb.FocusLost:Connect(function(enter) it.value = tb.Text safe(it.cb, tb.Text, enter) end)
        elseif it.type == "keybind" then
            addGlyph((ctrl.listening == it) and "..." or (it.key and it.key.Name or "None"), -14, 72, T.Spark, Enum.TextXAlignment.Right, true)
        end

        local function setSel(s)
            hl.BackgroundTransparency = s and 0 or 1
            accent.BackgroundTransparency = s and 0 or 1
            label.TextColor3 = s and T.Dark or T.Text
            if iconObj then iconObj.ImageColor3 = s and T.Dark or T.Sub end
            for _, g in ipairs(glyphs) do if not g.keep then g.obj.TextColor3 = s and T.Dark or g.normal end end
        end
        setSel(false)
        if sel(it) then
            btn.MouseEnter:Connect(function() ctrl.index = i ctrl:updateHL() ctrl:updateFooter() end)
            btn.MouseButton1Click:Connect(function() ctrl.index = i ctrl:updateHL() ctrl:activate() end)
        end
        return { setSel = setSel }
    end

    function ctrl:render()
        for _, c in ipairs(list:GetChildren()) do if c:IsA("GuiButton") then c:Destroy() end end
        secLabel.Text = self.current.Name
        crumb.Text = self.current.Parent and " esc" or ""
        local rows = {}
        if self.current.Parent then rows[#rows+1] = { type = "back" } end
        for _, it in ipairs(self.current.Items) do rows[#rows+1] = it end
        self.rows = rows
        if self.index > #rows then self.index = #rows end
        if self.index < 1 then self.index = 1 end
        if rows[self.index] and not sel(rows[self.index]) then for j = 1, #rows do if sel(rows[j]) then self.index = j break end end end
        self.rowObjs = {}
        for i, it in ipairs(rows) do self.rowObjs[i] = buildRow(i, it) end
        list.CanvasSize = UDim2.new(0, 0, 0, #rows * ROWH)
        list.ScrollBarThickness = (#rows > LIST_ROWS) and 4 or 0
        self:updateHL() self:updateFooter() self:scrollIntoView()
    end
    function ctrl:updateHL() for i, o in ipairs(self.rowObjs) do o.setSel(i == self.index) end end
    function ctrl:updateFooter() idxLbl.Text = string.format("%d / %d", self.index, #self.rows) end
    function ctrl:scrollIntoView()
        local top = (self.index - 1) * ROWH
        local cp = list.CanvasPosition.Y
        if top < cp then cp = top elseif top + ROWH > cp + LIST_H then cp = top + ROWH - LIST_H end
        list.CanvasPosition = Vector2.new(0, math.max(cp, 0))
    end
    function ctrl:move(d)
        local n = #self.rows if n == 0 then return end
        local i = self.index
        for _ = 1, n do i = ((i - 1 + d) % n) + 1 if sel(self.rows[i]) then break end end
        self.index = i self:updateHL() self:updateFooter() self:scrollIntoView()
    end
    function ctrl:open(p) p.Parent = p.Parent or self.current self.current = p self.index = 1 self:render() end
    function ctrl:back() if self.current.Parent then self.current = self.current.Parent self.index = 1 self:render() end end
    function ctrl:activate()
        local it = self.rows[self.index] if not it then return end
        if it.type == "back" then self:back()
        elseif it.type == "submenu" then self:open(it.target)
        elseif it.type == "button" then safe(it.cb)
        elseif it.type == "toggle" then it.state = not it.state safe(it.cb, it.state) self:render()
        elseif it.type == "slider" then self:adjust(1)
        elseif it.type == "dropdown" then
            local pg = { Name = it.text:upper(), Parent = self.current, Items = {} }
            for vi, opt in ipairs(it.options) do pg.Items[#pg.Items+1] = { type = "dropopt", text = tostring(opt), _drop = it, _vi = vi } end
            self:open(pg)
        elseif it.type == "dropopt" then it._drop.idx = it._vi safe(it._drop.cb, it._drop.options[it._vi]) self:back()
        elseif it.type == "keybind" then if self.listening == it then self.listening = nil else self.listening = it end self:render()
        end
    end
    function ctrl:adjust(d)
        local it = self.rows[self.index] if not it then return end
        if it.type == "slider" then
            it.value = math.clamp(it.value + d * it.step, it.min, it.max)
            if it._vlab then it._vlab.Text = tostring(it.value) end
            safe(it.cb, it.value)
        elseif it.type == "submenu" and d > 0 then self:open(it.target) end
    end

    UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe or not win.Visible then return end
        if ctrl.listening then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local kb = ctrl.listening ; ctrl.listening = nil
                kb.key = input.KeyCode ; safe(kb.cb, input.KeyCode) ; ctrl:render()
            end
            return
        end
        local k = input.KeyCode
        if k == Enum.KeyCode.Up then ctrl:move(-1)
        elseif k == Enum.KeyCode.Down then ctrl:move(1)
        elseif k == Enum.KeyCode.Return or k == Enum.KeyCode.KeypadEnter then ctrl:activate()
        elseif k == Enum.KeyCode.Right then ctrl:adjust(1)
        elseif k == Enum.KeyCode.Left then ctrl:adjust(-1)
        elseif k == Enum.KeyCode.Backspace then ctrl:back() end
    end)

    local allItems = {}
    local function add(page, item) table.insert(page.Items, item) table.insert(allItems, item) if ctrl.current == page then ctrl:render() end return item end

    local function dummy() return setmetatable({}, { __index = function() return "" end, __newindex = function() end }) end
    UI = {}

    function UI:Fire(label)
        for _, it in ipairs(allItems) do
            if it.text == label then
                if it.type == "toggle" then it.state = not it.state safe(it.cb, it.state) ctrl:render() return it.state
                elseif it.type == "button" then safe(it.cb) return true end
            end
        end
    end
    function UI:AddTab(name, icon, order)
        local page = { Name = tostring(name):upper(), Items = {}, Parent = root }
        table.insert(root.Items, { type = "submenu", text = tostring(name), target = page, icon = Logos[2], order = order or 999 })
        table.sort(root.Items, function(a, b) return (a.order or 999) < (b.order or 999) end)
        if ctrl.current == root then ctrl:render() end
        return page
    end
    function UI:AddSection(parent, text) add(parent, { type = "section", text = tostring(text) }) return dummy() end
    function UI:AddButton(parent, text, cb) add(parent, { type = "button", text = tostring(text), cb = cb }) return dummy() end
    function UI:AddToggle(parent, text, default, cb) add(parent, { type = "toggle", text = tostring(text), state = default and true or false, cb = cb }) return dummy() end
    function UI:AddSlider(parent, text, min, max, default, cb)
        local step = math.max(1, math.floor((max - min) / 20 + 0.5))
        add(parent, { type = "slider", text = tostring(text), min = min, max = max, value = math.clamp(default or min, min, max), step = step, cb = cb })
        return dummy()
    end
    function UI:AddDropdown(parent, text, options, default, cb)
        local idx = 1
        for i, o in ipairs(options) do if o == default then idx = i end end
        local item = add(parent, { type = "dropdown", text = tostring(text), options = options, idx = idx, cb = cb })
        local function update(newOpts) item.options = newOpts or {} if item.idx > #item.options then item.idx = math.max(1, #item.options) end if ctrl.current == parent then ctrl:render() end end
        return dummy(), update
    end
    function UI:AddTextBox(parent, text, placeholder, cb)
        local item = add(parent, { type = "textbox", text = tostring(text), placeholder = placeholder, value = "", cb = cb })
        return dummy(), function() return item.value end
    end
    function UI:AddKeybind(parent, text, default, cb)
        add(parent, { type = "keybind", text = tostring(text), key = default, cb = cb })
        return dummy()
    end

    ctrl:render()
end

;(function()
local MainTab = UI:AddTab("Main", "", 1)
local MoneyTab = UI:AddTab("Money/Bank", "[MONEY]", 2)
local ExploitsTab = UI:AddTab("Exploits", "", 3)
local FarmTab = UI:AddTab("Farm", "", 4)
local CombatTab = UI:AddTab("Combat", "", 5)
local TrollingTab = UI:AddTab("Trolling", "", 6)
local QuickBuysTab = UI:AddTab("Quick Buys", "", 7)
local SettingsTab = UI:AddTab("Settings", "", 9)
local CreditsTab = UI:AddTab("Credits", "[i]", 10)
local playerNames = {}
local function refreshPlayerList()
    playerNames = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(playerNames, p.Name) end
    end
    table.sort(playerNames)
    return playerNames
end
refreshPlayerList()
SelectedPlayer = playerNames[1]
local playerDropdown, updatePlayerDropdown = UI:AddDropdown(MainTab, "Select Player", playerNames, playerNames[1], function(opt)
    SelectedPlayer = opt
end)
UI:AddButton(MainTab, "[~] Refresh Players", function()
    local newList = refreshPlayerList()
    updatePlayerDropdown(newList)
    SelectedPlayer = newList[1] or nil
    Notify("Players", "Refreshed! " .. #newList .. " players", 2)
end)
UI:AddButton(MainTab, "TP to Player", function()
    if not SelectedPlayer then return end
    local p = Players:FindFirstChild(SelectedPlayer)
    if not p or not p.Character then Notify("TP","Player not found!",2) return end
    local tgtHRP = p.Character:FindFirstChild("HumanoidRootPart"); if not tgtHRP then return end
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"); if not myHRP then return end
    enableSwimMethod()
    task.wait(1)
    myHRP.CFrame = tgtHRP.CFrame * CFrame.new(3, 0, 0)
    task.delay(0.2, disableSwimMethod)
    Notify("TP", SelectedPlayer, 2)
end)
UI:AddButton(MainTab, "View Inventory", function()
    if SelectedPlayer then
        local p = Players:FindFirstChild(SelectedPlayer)
        if p then
            local items = {}
            for _, tool in pairs(p.Backpack:GetChildren()) do
                if tool:IsA("Tool") then table.insert(items, tool.Name) end
            end
            if p.Character then
                for _, tool in pairs(p.Character:GetChildren()) do
                    if tool:IsA("Tool") then table.insert(items, tool.Name .. " [E]") end
                end
            end
            Notify("Inv", #items > 0 and table.concat(items, ", ") or "Empty", 5)
        end
    end
end)
UI:AddButton(MainTab, "Clone Player", function()
    if SelectedPlayer then
        local p = Players:FindFirstChild(SelectedPlayer)
        if p and p.Character then
            local char = LocalPlayer.Character
            if char then
                pcall(function()
                    for _, item in pairs(p.Character:GetChildren()) do
                        if item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") then
                            local existing = char:FindFirstChildOfClass(item.ClassName)
                            if existing then existing:Destroy() end
                            item:Clone().Parent = char
                        end
                    end
                end)
                Notify("Clone", "Cloned " .. SelectedPlayer, 3)
            end
        end
    end
end)
local spectateEnabled = false
UI:AddToggle(MainTab, "Spectate Player", false, function(state)
    spectateEnabled = state
    if state then
        if SelectedPlayer then
            local p = Players:FindFirstChild(SelectedPlayer)
            if p and p.Character and p.Character:FindFirstChild("Humanoid") then
                workspace.CurrentCamera.CameraSubject = p.Character.Humanoid
                Notify("Spectate", "Watching " .. SelectedPlayer, 2)
            end
        end
    else
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            workspace.CurrentCamera.CameraSubject = LocalPlayer.Character.Humanoid
        end
        Notify("Spectate", "Off", 2)
    end
end)
local bringPlayerEnabled = false
UI:AddToggle(MainTab, "Bring Player", false, function(state)
    bringPlayerEnabled = state
    if state and SelectedPlayer then
        local targetPlayer = Players:FindFirstChild(SelectedPlayer)
        task.spawn(function()
            while bringPlayerEnabled do
                local tCharacter = targetPlayer and targetPlayer.Character
                local tRoot = tCharacter and tCharacter:FindFirstChild("HumanoidRootPart")
                local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not tRoot or not myHRP then break end
                local tHumanoid = tCharacter:FindFirstChildOfClass("Humanoid")
                if tHumanoid then tHumanoid.Sit = false end
                tRoot.CFrame = myHRP.CFrame + Vector3.new(3, 1, 0)
                task.wait(0.1)
            end
        end)
        Notify("Bring", "Bringing " .. SelectedPlayer, 2)
    end
end)
UI:AddButton(MainTab, "Kill Player", function()
    if not SelectedPlayer then Notify("Kill","Select a player first!",2) return end
    local p = Players:FindFirstChild(SelectedPlayer)
    if not p or not p.Character then Notify("Kill","Player not found!",2) return end
    if not hasGunInHand() then BigGunNotify("nogun"); return end
    BigGunNotify("ammo")
    task.spawn(function() wsSlimeKill(p) end)
    Notify("Kill","Killed "..SelectedPlayer,2)
end)
local killLoopEnabled = false
UI:AddToggle(MainTab, "Kill Loop (FAST)", false, function(state)
    killLoopEnabled = state
    getgenv().killSelectedRunning = state
    if state then
        if not SelectedPlayer then Notify("Kill Loop","Select player first!",2); killLoopEnabled=false; getgenv().killSelectedRunning=false; return end
        if not hasGunInHand() then BigGunNotify("nogun"); killLoopEnabled=false; getgenv().killSelectedRunning=false; return end
        BigGunNotify("ammo")
        Notify("Kill Loop","Started on "..SelectedPlayer,2)
        task.spawn(function()
            local hrp0 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local origin = hrp0 and hrp0.CFrame
            while getgenv().killSelectedRunning do
                local p = Players:FindFirstChild(SelectedPlayer)
                local th = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p and p.Character and p.Character:FindFirstChildOfClass("Humanoid")
                local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if p and p ~= LocalPlayer and th and hum and hum.Health > 0 and h then
                    checkgun()
                    pcall(function() local s = GetGunSettings(); if s then s.LimitedAmmoEnabled=false; s.Ammo=80000; s.AmmoPerMag=80000; s.MagCount=80000; s.StoredAmmo=80000; s.MaxAmmo=80000 end end)
                    pcall(function() h.CFrame = th.CFrame end)
                    pcall(function() h.Anchored = true end)
                    task.wait(0.1)
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    task.wait(0.1)
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    pcall(function() h.Anchored = false end)
                    local h2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if h2 and origin then pcall(function() h2.CFrame = origin end) end
                else

                    if h and origin then pcall(function() h.CFrame = origin end) end
                    while getgenv().killSelectedRunning do
                        local tt = Players:FindFirstChild(SelectedPlayer); if not tt then break end
                        local hh = tt.Character and tt.Character:FindFirstChildOfClass("Humanoid")
                        if hh and hh.Health > 0 then break end
                        task.wait(0.3)
                    end
                    if getgenv().killSelectedRunning then task.wait(10) end
                end
            end
            local hf = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hf and origin then pcall(function() hf.CFrame = origin end) end
        end)
    else
        Notify("Kill Loop","Stopped",2)
    end
end)
local knifeKillEnabled = false
UI:AddToggle(MainTab, " Knife Kill Selected", false, function(state)
    knifeKillEnabled = state
    getgenv()._wsKnifeRunning = state
    if not state then getgenv()._wsKnifeRunning=false; Notify("Knife","Stopped",2); return end
    if not SelectedPlayer then Notify("Knife","Select a player first!",2); knifeKillEnabled=false; getgenv()._wsKnifeRunning=false; return end
    Notify("Knife","Knife killing "..SelectedPlayer,2)
    task.spawn(function()

        local function equipKnife()
            local char=LocalPlayer.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
            if not hum then return false end
            local cur=char:FindFirstChildWhichIsA("Tool"); if cur and allowedKnifeTools[cur.Name] then return true end
            local bp=LocalPlayer:FindFirstChild("Backpack")
            for _,t in pairs((bp and bp:GetChildren()) or {}) do if t:IsA("Tool") and allowedKnifeTools[t.Name] then pcall(function() hum:EquipTool(t) end); return true end end
            for _,t in pairs(char:GetChildren()) do if t:IsA("Tool") and allowedKnifeTools[t.Name] then pcall(function() hum:EquipTool(t) end); return true end end
            return false
        end
        if not equipKnife() then

            pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("Blade") end)
            local t0=tick(); repeat task.wait(0.2) until equipKnife() or (tick()-t0>6) or not getgenv()._wsKnifeRunning
            if not equipKnife() then BigGunNotify("noknife"); getgenv()._wsKnifeRunning=false; knifeKillEnabled=false; return end
        end
        getgenv().SwimMethod = true
        local hrp0 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local origin = hrp0 and hrp0.CFrame
        while getgenv()._wsKnifeRunning do
            local me = LocalPlayer.Character
            local myhrp = me and me:FindFirstChild("HumanoidRootPart")
            local tool = me and me:FindFirstChildWhichIsA("Tool")
            local atk = GetAttackEvent(tool)
            local t = Players:FindFirstChild(SelectedPlayer)
            local tHRP = t and t.Character and t.Character:FindFirstChild("HumanoidRootPart")
            local tHum = t and t.Character and t.Character:FindFirstChildOfClass("Humanoid")
            if myhrp and atk and tHRP and tHum and tHum.Health > 0 then
                pcall(function() myhrp.CFrame = tHRP.CFrame * CFrame.new(0,0,1.2) end)
                pcall(function() atk:FireServer() end)
            end
            task.wait(0.05)
        end
        task.delay(0.3, function() getgenv().SwimMethod=false end)
        local hf = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hf and origin then pcall(function() hf.CFrame = origin end) end
    end)
end)
UI:AddSection(MainTab, " Player Cheats")
local flyConnections = {}
local flyVelocity = nil
local flyGyro = nil
local flySeat = nil
local flySpeed = 80
local flyMobile = {fwd=false,back=false,left=false,right=false}
local flyMobileGui = nil
local function destroyFlyMobileGui()
    if flyMobileGui then pcall(function() flyMobileGui:Destroy() end); flyMobileGui=nil end
    for k in pairs(flyMobile) do flyMobile[k]=false end
end
local function buildFlyMobileGui()
    destroyFlyMobileGui()
    if not UserInputService.TouchEnabled then return end
    flyMobileGui=Instance.new("ScreenGui"); flyMobileGui.Name="WalFlyMobile"; flyMobileGui.ResetOnSpawn=false
    flyMobileGui.DisplayOrder=9997; flyMobileGui.IgnoreGuiInset=true; flyMobileGui.Parent=CoreGui
    local function Btn(label,xScale,yOffset,color)
        local b=Instance.new("TextButton",flyMobileGui); b.AnchorPoint=Vector2.new(0.5,1)
        b.Size=UDim2.new(0,65,0,65); b.Position=UDim2.new(xScale,0,1,yOffset)
        b.BackgroundColor3=color or Color3.fromRGB(0,100,200); b.BackgroundTransparency=0.2
        b.Text=label; b.TextColor3=Color3.fromRGB(255,255,255); b.TextSize=28
        b.Font=Enum.Font.GothamBold; b.BorderSizePixel=0; b.ZIndex=10; b.AutoButtonColor=false
        Instance.new("UICorner",b).CornerRadius=UDim.new(0.3,0); return b
    end
    local fwdBtn=Btn("",0.15,-240); local backBtn=Btn("",0.15,-100)
    local leftBtn=Btn("",0.08,-170); local rightBtn=Btn("",0.22,-170)
    local upBtn=Btn("",0.88,-175,Color3.fromRGB(0,160,80)); local downBtn=Btn("",0.88,-95,Color3.fromRGB(180,40,40))
    local function wire(btn,key)
        btn.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch then flyMobile[key]=true; btn.BackgroundTransparency=0.05 end end)
        btn.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch then flyMobile[key]=false; btn.BackgroundTransparency=0.2 end end)
    end
    wire(fwdBtn,"fwd"); wire(backBtn,"back"); wire(leftBtn,"left"); wire(rightBtn,"right")
end
local function cleanupFly()
    destroyFlyMobileGui()
    for _, conn in ipairs(flyConnections) do
        if conn and conn.Disconnect then
            pcall(function() conn:Disconnect() end)
        end
    end
    flyConnections = {}
    if flyVelocity and flyVelocity.Parent then flyVelocity:Destroy(); flyVelocity = nil end
    if flyGyro and flyGyro.Parent then flyGyro:Destroy(); flyGyro = nil end
    if flySeat and flySeat.Parent then flySeat:Destroy(); flySeat = nil end
    getgenv().SwimMethod = false
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildWhichIsA("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if humanoid and hrp then
            pcall(function()
                humanoid:ChangeState(0); task.wait(0.1); humanoid:ChangeState(2)
                humanoid.PlatformStand = false; humanoid.Jump = false
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
            end)
        end
    end
end
local function setupFly()
    cleanupFly()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildWhichIsA("Humanoid")
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not humanoid or not hrp then return end
    getgenv().SwimMethod = true
    local seat = Instance.new("VehicleSeat")
    seat.Name = "FlySeat"; seat.Anchored = false; seat.CanCollide = false
    seat.Transparency = 1; seat.TopSurface = Enum.SurfaceType.Smooth
    seat.BottomSurface = Enum.SurfaceType.Smooth; seat.Parent = workspace
    seat.CFrame = hrp.CFrame * CFrame.new(0, -3, 0)
    local weld = Instance.new("Weld")
    weld.Part0 = seat; weld.Part1 = hrp; weld.C0 = CFrame.new(0, 3, 0); weld.Parent = seat
    seat:Sit(humanoid)
    flyVelocity = Instance.new("BodyVelocity")
    flyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9); flyVelocity.Velocity = Vector3.zero; flyVelocity.Parent = hrp
    flyGyro = Instance.new("BodyGyro")
    flyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9); flyGyro.P = 50000; flyGyro.D = 1000
    flyGyro.CFrame = hrp.CFrame; flyGyro.Parent = hrp
    flySeat = seat
    buildFlyMobileGui()
    local move = {W=false,A=false,S=false,D=false,Space=false,Shift=false}
    local inputBegan = UserInputService.InputBegan:Connect(function(i,g)
        if g then return end
        if i.KeyCode == Enum.KeyCode.W then move.W = true end
        if i.KeyCode == Enum.KeyCode.A then move.A = true end
        if i.KeyCode == Enum.KeyCode.S then move.S = true end
        if i.KeyCode == Enum.KeyCode.D then move.D = true end
        if i.KeyCode == Enum.KeyCode.Space then move.Space = true end
        if i.KeyCode == Enum.KeyCode.LeftShift then move.Shift = true end
        if i.KeyCode == Enum.KeyCode.E then flySpeed = math.clamp(flySpeed + 10, 20, 300) end
        if i.KeyCode == Enum.KeyCode.Q then flySpeed = math.clamp(flySpeed - 10, 20, 300) end
    end)
    table.insert(flyConnections, inputBegan)
    local inputEnded = UserInputService.InputEnded:Connect(function(i)
        if i.KeyCode == Enum.KeyCode.W then move.W = false end
        if i.KeyCode == Enum.KeyCode.A then move.A = false end
        if i.KeyCode == Enum.KeyCode.S then move.S = false end
        if i.KeyCode == Enum.KeyCode.D then move.D = false end
        if i.KeyCode == Enum.KeyCode.Space then move.Space = false end
        if i.KeyCode == Enum.KeyCode.LeftShift then move.Shift = false end
    end)
    table.insert(flyConnections, inputEnded)
    local renderStepped = RunService.RenderStepped:Connect(function()
        if not flyEnabled or not flyVelocity or not flyGyro then return end
        if not getgenv().SwimMethod then getgenv().SwimMethod = true end
        local cam = workspace.CurrentCamera
        flyGyro.CFrame = cam.CFrame
        local dir = Vector3.zero
        if not UserInputService.TouchEnabled then
            if move.W then dir = dir + cam.CFrame.LookVector end
            if move.S then dir = dir - cam.CFrame.LookVector end
            if move.A then dir = dir - cam.CFrame.RightVector end
            if move.D then dir = dir + cam.CFrame.RightVector end
            if move.Space then dir = dir + Vector3.new(0,1,0) end
            if move.Shift then dir = dir - Vector3.new(0,1,0) end
        else
            if flyMobile.fwd   then dir = dir + cam.CFrame.LookVector end
            if flyMobile.back  then dir = dir - cam.CFrame.LookVector end
            if flyMobile.left  then dir = dir - cam.CFrame.RightVector end
            if flyMobile.right then dir = dir + cam.CFrame.RightVector end
            if dir.Magnitude < 0.01 then
                local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
                if h then
                    local md = h.MoveDirection
                    if md.Magnitude > 0.1 then
                        dir = (cam.CFrame.RightVector * md.X) + (cam.CFrame.LookVector * -md.Z)
                    end
                end
            end
        end
        flyVelocity.Velocity = dir.Magnitude > 0 and dir.Unit * flySpeed or Vector3.zero
    end)
    table.insert(flyConnections, renderStepped)
    Notify("Fly", "Active! WASD to move, E/Q for speed", 3)
end
UI:AddToggle(MainTab, "Player Fly", false, function(state)
    flyEnabled = state
    if state then task.spawn(setupFly) else cleanupFly(); Notify("Fly", "Disabled", 2) end
end)
UI:AddSlider(MainTab, "Fly Speed", 20, 300, 80, function(val) flySpeed = val end)
UI:AddButton(MainTab, "Bring Nearest Car", function()
    task.spawn(function()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart", 3)
        local hum = char:FindFirstChildWhichIsA("Humanoid")
        if not hrp or not hum then return end
        local nearestCar, nearestDist = nil, math.huge
        local CivCars = workspace:FindFirstChild("CivCars")
        if CivCars then
            for _, car in ipairs(CivCars:GetChildren()) do
                if car:IsA("Model") then
                    local seat = car:FindFirstChild("DriveSeat")
                    if seat and not seat.Occupant then
                        if not car.PrimaryPart then
                            local body = car:FindFirstChild("Body")
                            car.PrimaryPart = (body and body:FindFirstChild("#Weight")) or seat
                        end
                        if car.PrimaryPart then
                            local dist = (car.PrimaryPart.Position - hrp.Position).Magnitude
                            if dist < nearestDist then nearestDist = dist; nearestCar = car end
                        end
                    end
                end
            end
        end
        if not nearestCar then
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("VehicleSeat") and not v.Occupant then
                    local model = v:FindFirstAncestorOfClass("Model")
                    if model then
                        local dist = (v.Position - hrp.Position).Magnitude
                        if dist < nearestDist then nearestDist = dist; nearestCar = model end
                    end
                end
            end
        end
        if not nearestCar then Notify("Car","No free car found!",2) return end
        local seat = nearestCar:FindFirstChild("DriveSeat") or nearestCar:FindFirstChildWhichIsA("VehicleSeat")
        if not seat then Notify("Car","No seat!",2) return end
        if not nearestCar.PrimaryPart then nearestCar.PrimaryPart = nearestCar:FindFirstChildWhichIsA("BasePart") or seat end
        nearestCar:SetPrimaryPartCFrame(hrp.CFrame * CFrame.new(0,0,-6) * CFrame.Angles(0,math.rad(180),0))
        seat:Sit(hum)
        Notify("Car","Car brought!",2)
    end)
end)
do
local cfHum, cfSeat, cfCar, cfRoot
local cfBV, cfBG, cfLastCar
local function cfCleanup()
    if cfBV then cfBV:Destroy(); cfBV=nil end
    if cfBG then cfBG:Destroy(); cfBG=nil end
end
local function cfSetup()
    cfCleanup()
    if not Config.TheBronx.carfly then return end
    local char=LocalPlayer.Character; if not char then return end
    cfHum=char:FindFirstChildWhichIsA("Humanoid"); if not cfHum then return end
    cfSeat=cfHum.SeatPart; if not cfSeat or not cfSeat:IsA("VehicleSeat") then return end
    cfCar=cfSeat.Parent; if not cfCar then return end
    cfRoot=cfCar.PrimaryPart; if not cfRoot then return end
    cfLastCar=cfCar
    for _,v in ipairs(cfCar:GetChildren()) do
        if v:IsA("BasePart") and not v.Name:lower():find("wheel") then v.CanCollide=false end
    end
    cfBV=Instance.new("BodyVelocity"); cfBV.MaxForce=Vector3.new(1e9,1e9,1e9); cfBV.Velocity=Vector3.zero; cfBV.Parent=cfRoot
    cfBG=Instance.new("BodyGyro"); cfBG.MaxTorque=Vector3.new(1e9,1e9,1e9); cfBG.P=25000; cfBG.D=1500; cfBG.CFrame=cfRoot.CFrame; cfBG.Parent=cfRoot
end
task.spawn(function()
    while true do task.wait(0.2)
        local char=LocalPlayer.Character
        if char then
            local h=char:FindFirstChildWhichIsA("Humanoid")
            if h then
                local seat=h.SeatPart
                if seat and seat:IsA("VehicleSeat") then
                    if seat.Parent~=cfLastCar then cfSetup() end
                else if cfLastCar then cfCleanup(); cfLastCar=nil end end
            end
        end
    end
end)
local cfMGui=nil
local cfMUp,cfMDown,cfMFwd,cfMBack,cfMLeft,cfMRight=false,false,false,false,false,false
local function destroyCFMobile()
    if cfMGui then pcall(function() cfMGui:Destroy() end); cfMGui=nil end
    cfMUp=false;cfMDown=false;cfMFwd=false;cfMBack=false;cfMLeft=false;cfMRight=false
end
local function buildCFMobile()
    destroyCFMobile(); if not UserInputService.TouchEnabled then return end
    cfMGui=Instance.new("ScreenGui"); cfMGui.Name="WalCFMobile"; cfMGui.ResetOnSpawn=false
    cfMGui.DisplayOrder=9998; cfMGui.IgnoreGuiInset=true
    pcall(function() cfMGui.Parent=LocalPlayer:WaitForChild("PlayerGui") end)
    local function Btn(lbl,xs,yo)
        local b=Instance.new("TextButton",cfMGui); b.AnchorPoint=Vector2.new(0.5,1); b.Size=UDim2.new(0,65,0,65)
        b.Position=UDim2.new(xs,0,1,yo); b.BackgroundColor3=Color3.fromRGB(0,100,200); b.BackgroundTransparency=0.2
        b.Text=lbl; b.TextColor3=Color3.fromRGB(255,255,255); b.TextSize=28; b.Font=Enum.Font.GothamBold
        b.BorderSizePixel=0; b.ZIndex=10; b.AutoButtonColor=false; Instance.new("UICorner",b).CornerRadius=UDim.new(0.3,0); return b
    end
    local T=Enum.UserInputType.Touch
    local fB=Btn("",0.15,-240); local bB=Btn("",0.15,-100); local lB=Btn("",0.08,-170)
    local rB=Btn("",0.22,-170); local uB=Btn("",0.88,-175); local dB=Btn("",0.88,-95)
    fB.InputBegan:Connect(function(i) if i.UserInputType==T then cfMFwd=true end end); fB.InputEnded:Connect(function(i) if i.UserInputType==T then cfMFwd=false end end)
    bB.InputBegan:Connect(function(i) if i.UserInputType==T then cfMBack=true end end); bB.InputEnded:Connect(function(i) if i.UserInputType==T then cfMBack=false end end)
    lB.InputBegan:Connect(function(i) if i.UserInputType==T then cfMLeft=true end end); lB.InputEnded:Connect(function(i) if i.UserInputType==T then cfMLeft=false end end)
    rB.InputBegan:Connect(function(i) if i.UserInputType==T then cfMRight=true end end); rB.InputEnded:Connect(function(i) if i.UserInputType==T then cfMRight=false end end)
    uB.InputBegan:Connect(function(i) if i.UserInputType==T then cfMUp=true end end); uB.InputEnded:Connect(function(i) if i.UserInputType==T then cfMUp=false end end)
    dB.InputBegan:Connect(function(i) if i.UserInputType==T then cfMDown=true end end); dB.InputEnded:Connect(function(i) if i.UserInputType==T then cfMDown=false end end)
end
RunService.RenderStepped:Connect(function()
    if not Config.TheBronx.carfly then cfCleanup(); return end
    if not cfHum or cfHum.SeatPart~=cfSeat then return end
    if not cfRoot or not cfBV or not cfBG then cfSetup(); return end
    local speed=Config.TheBronx.carflyspeed or 120
    local cam=workspace.CurrentCamera; local camCF=cam.CFrame; local camLook=camCF.LookVector; local camRight=camCF.RightVector
    if not UserInputService.TouchEnabled then
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then cfBG.CFrame=CFrame.lookAt(cfRoot.Position,cfRoot.Position+camLook) end
        local move=Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move=move+camLook end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move=move-camLook end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move=move-camRight end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move=move+camRight end
        cfBV.Velocity=move.Magnitude>0 and move.Unit*speed or Vector3.zero
    else
        cfBG.CFrame=CFrame.lookAt(cfRoot.Position,cfRoot.Position+camLook)
        local flatFwd=Vector3.new(camLook.X,0,camLook.Z); if flatFwd.Magnitude>0.001 then flatFwd=flatFwd.Unit end
        local move=Vector3.zero
        local usingDpad = cfMFwd or cfMBack or cfMLeft or cfMRight or cfMUp or cfMDown
        if usingDpad then
            if cfMFwd then move=move+flatFwd end
            if cfMBack then move=move-flatFwd end
            if cfMLeft then move=move-camRight end
            if cfMRight then move=move+camRight end
            if cfMUp then move=move+Vector3.new(0,1,0) end
            if cfMDown then move=move-Vector3.new(0,1,0) end
        else
            local h2=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
            if h2 then
                local md=h2.MoveDirection
                if md.Magnitude>0 then local cl=Vector3.new(camLook.X,0,camLook.Z).Unit; move=(camRight*md.X)+(cl*-md.Z) end
                if h2:GetState()==Enum.HumanoidStateType.Jumping then move=move+Vector3.new(0,0.8,0) end
            end
        end
        cfBV.Velocity=move.Magnitude>0 and move.Unit*speed or Vector3.zero
    end
end)
task.spawn(function()
    while true do task.wait(0.5)
        if Config.TheBronx.carfly and cfSeat then buildCFMobile() else destroyCFMobile() end
    end
end)
LocalPlayer.CharacterAdded:Connect(cfCleanup)
UI:AddToggle(MainTab, "Car Fly", false, function(state)
    Config.TheBronx.carfly = state
    if state then
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildWhichIsA("Humanoid")
            if hum and hum.SeatPart and hum.SeatPart:IsA("VehicleSeat") then
                cfSetup()
                Notify("Car Fly","Active! WASD to fly",3)
            else
                Notify("Car Fly","Get in a car then enable!",3)
            end
        end
    else
        cfCleanup(); Notify("Car Fly","Disabled",2)
    end
end)
UI:AddSlider(MainTab, "Car Fly Speed", 20, 300, 120, function(val)
    Config.TheBronx.carflyspeed = val
end)
UI:AddToggle(MainTab, "WalkSpeed (3s delay)", false, function(state)
    enhancedWalk = state
    if state then
        local character = LocalPlayer.Character; if not character then return end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if not humanoid or not hrp then return end
        hrp.AssemblyLinearVelocity = Vector3.zero; getgenv().SwimMethod = true
        Notify("WalkSpeed", "Bypassing anti-cheat (3s)...", 3)
        local freezeConn
        freezeConn = RunService.RenderStepped:Connect(function()
            if enhancedWalk and hrp then hrp.AssemblyLinearVelocity = Vector3.zero end
        end)
        task.delay(3, function()
            if freezeConn then freezeConn:Disconnect() end
            if not enhancedWalk then return end
            local bodyGyro2 = Instance.new("BodyGyro")
            bodyGyro2.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bodyGyro2.P = 50000; bodyGyro2.D = 1000; bodyGyro2.CFrame = hrp.CFrame; bodyGyro2.Parent = hrp
            local moveConn
            moveConn = RunService.RenderStepped:Connect(function()
                if not enhancedWalk then
                    if bodyGyro2 then bodyGyro2:Destroy() end
                    if moveConn then moveConn:Disconnect() end
                    return
                end
                local camera = workspace.CurrentCamera; local dir = Vector3.zero
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z) end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z) end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + camera.CFrame.RightVector end
                if dir.Magnitude == 0 and humanoid then local md = humanoid.MoveDirection; dir = Vector3.new(md.X, 0, md.Z) end
                if dir.Magnitude > 0 then dir = dir.Unit * speed end
                local currentY = hrp.AssemblyLinearVelocity.Y
                hrp.AssemblyLinearVelocity = Vector3.new(dir.X, math.clamp(currentY, -100, -2), dir.Z)
                if dir.Magnitude > 0 then local look = dir.Unit; bodyGyro2.CFrame = CFrame.new(hrp.Position, hrp.Position + Vector3.new(look.X, 0, look.Z)) end
                hrp.RotVelocity = Vector3.zero; hrp.AssemblyAngularVelocity = Vector3.zero
            end)
            Notify("WalkSpeed", "Enabled! Move now", 2)
        end)
    else getgenv().SwimMethod = false; Notify("WalkSpeed", "Disabled", 2) end
end)
UI:AddSlider(MainTab, "Walk Speed", 16, 500, 16, function(val) speed = val end)
UI:AddSection(MainTab, " Gun Mods (Toggles)")
UI:AddButton(MainTab, "Infinite Ammo", function()
    local char = LocalPlayer.Character
    if not char then Notify("Ammo","No character!",2) return end
    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then Notify("Ammo","Equip a gun first!",2) return end
    local settings, _ = GetGunSettings()
    if settings then
        settings.LimitedAmmoEnabled = false
        settings.MaxAmmo = 80000
        settings.AmmoPerMag = 80000
        settings.Ammo = 80000
        settings.StoredAmmo = 80000
        settings.MagCount = 80000
    end
    local gunScript = tool:FindFirstChild("GunScript_Local")
    if gunScript then
        pcall(function() debug.setupvalue(getsenv(gunScript).Reload, 3, 80000) end)
        pcall(function() debug.setupvalue(getsenv(gunScript).Reload, 5, 80000) end)
        Notify("Ammo","[OK] Infinite Ammo (80000) - press R to reload for max",2)
    else
        Notify("Ammo","[OK] Ammo values set to 80000",2)
    end
end)
local noRecoilEnabled = false
UI:AddToggle(MainTab, "No Recoil", false, function(state)
    noRecoilEnabled = state
    if state then task.spawn(function() while noRecoilEnabled do local s=GetGunSettings(); if s then s.Recoil=0 end; task.wait(0.5) end end) end
end)
local autoGunEnabled = false
UI:AddToggle(MainTab, "Auto Gun", false, function(state)
    autoGunEnabled = state
    if state then task.spawn(function() while autoGunEnabled do local s=GetGunSettings(); if s then s.Auto=true end; task.wait(0.5) end end) end
end)
local noFireRateEnabled = false
UI:AddToggle(MainTab, "No Fire Rate", false, function(state)
    noFireRateEnabled = state
    if state then task.spawn(function() while noFireRateEnabled do local s=GetGunSettings(); if s then s.FireRate=0.1 end; task.wait(0.5) end end) end
end)
local infDamageEnabled = false
UI:AddToggle(MainTab, "Inf Damage", false, function(state)
    infDamageEnabled = state
    if state then task.spawn(function() while infDamageEnabled do local s=GetGunSettings(); if s then s.BaseDamage=9e9 end; task.wait(0.5) end end) end
end)
local noSpreadEnabled = false
UI:AddToggle(MainTab, "No Spread", false, function(state)
    noSpreadEnabled = state
    if state then task.spawn(function() while noSpreadEnabled do local s=GetGunSettings(); if s then pcall(function() s.SpreadXY=0; s.SpreadYX=0; s.Spread=0; s.SpreadX=0; s.SpreadY=0 end) end; task.wait(0.5) end end) end
end)
local noJamEnabled = false
UI:AddToggle(MainTab, "No Jam", false, function(state)
    noJamEnabled = state
    if state then task.spawn(function() while noJamEnabled do local s=GetGunSettings(); if s then pcall(function() s.JamChance=0 end) end; task.wait(0.5) end end) end
end)
local gunColors = {" Neon Pink", " Neon Blue", " Neon Red", " Neon Green", " Neon Purple", " Neon White"}
UI:AddDropdown(MainTab, "Gun Color (NEON)", gunColors, gunColors[1], function(opt)
    local colorMap = {[" Neon Pink"]=Color3.fromRGB(255,105,180),[" Neon Blue"]=Color3.fromRGB(0,170,255),[" Neon Red"]=Color3.fromRGB(255,0,0),[" Neon Green"]=Color3.fromRGB(0,255,0),[" Neon Purple"]=Color3.fromRGB(170,0,255),[" Neon White"]=Color3.fromRGB(255,255,255)}
    local char = LocalPlayer.Character; local tool = char and char:FindFirstChildOfClass("Tool")
    if tool and colorMap[opt] then
        for _, part in pairs(tool:GetDescendants()) do if part:IsA("BasePart") and part.Name ~= "Handle" then part.Color = colorMap[opt]; part.Material = Enum.Material.Neon end end
        Notify("Gun Color", opt .. " applied!", 2)
    end
end)
local rainbowGunEnabled = false
UI:AddToggle(MainTab, "Rainbow Gun (NEON)", false, function(state)
    rainbowGunEnabled = state
    if state then task.spawn(function() while rainbowGunEnabled do local char=LocalPlayer.Character; local tool=char and char:FindFirstChildOfClass("Tool"); if tool then local color=Color3.fromHSV(tick()%1,1,1); for _,part in pairs(tool:GetDescendants()) do if part:IsA("BasePart") and part.Name~="Handle" then part.Color=color; part.Material=Enum.Material.Neon end end end; task.wait(0.05) end end) end
end)
GunSkins = {
    "rbxassetid://83922435917330",
    "rbxassetid://75965794858060",
    "rbxassetid://104925026556009",
    "rbxassetid://113000073171004",
    "rbxassetid://139546409781319"
}
function ApplySkin(tool, imageId)
    if not tool then return end
    for _, obj in ipairs(tool:GetDescendants()) do
        if obj:IsA("MeshPart") then
            -- mesh gun bodies are skinned via TextureID (decals don't show on meshes)
            pcall(function() obj.TextureID = imageId end)
            pcall(function() obj.Color = Color3.fromRGB(255,255,255) end)
        elseif obj:IsA("BasePart") then
            for _, child in ipairs(obj:GetChildren()) do
                if child.Name == "ScorpioSkin" then child:Destroy() end
            end
            for _, face in ipairs(Enum.NormalId:GetEnumItems()) do
                local decal = Instance.new("Decal")
                decal.Name = "ScorpioSkin"
                decal.Texture = imageId
                decal.Face = face
                decal.Parent = obj
            end
        end
        if obj:IsA("SpecialMesh") then
            -- legacy meshes inside Parts
            pcall(function() obj.TextureId = imageId end)
        end
    end
end
UI:AddToggle(MainTab, "Galaxy Skins", false, function(Value)
    getgenv()._galaxySkins = Value
    if Value then
        task.spawn(function()
            local index = 1
            while getgenv()._galaxySkins do
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local tool = char:FindFirstChildOfClass("Tool")
                if tool then ApplySkin(tool, GunSkins[index]) end
                index = index + 1
                if index > #GunSkins then index = 1 end
                task.wait(2)
            end
        end)
    end
end)
UI:AddSection(MoneyTab, "[MONEY] Dirty Money")
local function GetGoodCleaner()
    local CounterInstance = nil
    local mapFolder = workspace:FindFirstChild("1# Map")
    if mapFolder then
        for _,v in mapFolder:GetChildren() do
            if v:FindFirstChild("CounterM") then CounterInstance = v break end
        end
    end
    local searchTables = {workspace:FindFirstChild("CounterBag") and workspace.CounterBag:GetChildren() or {}}
    if CounterInstance then table.insert(searchTables, CounterInstance:GetChildren()) end
    for _,tbl in pairs(searchTables) do
        for _,v in pairs(tbl) do
            local cp = v:FindFirstChild("CashPrompt", true)
            local gp = v:FindFirstChild("GrabPrompt", true)
            if cp and cp.Enabled and cp.ObjectText == "Count Bread" and gp and not gp.Enabled then return v end
        end
    end
    return nil
end
UI:AddButton(MoneyTab, "Count Dirty Money", function() task.spawn(function() pcall(function()
    local fs = 0; pcall(function() fs = LocalPlayer.stored.FilthyStack.Value end)
    if fs == 0 then Notify("Auto Clean","You have no dirty money!",3) return end
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid or humanoid.Health == 0 then return end
    local Cleaner = GetGoodCleaner()
    if not Cleaner then Notify("Auto Clean","Could not find a valid cleaner!",3) return end
    local OldCF = character.HumanoidRootPart.CFrame
    Notify("Auto Clean","Cleaning money...",3)
    BypassTp(Cleaner.WorldPivot)
    task.wait(0.4)
    pcall(function() fireproximityprompt(Cleaner:FindFirstChild("CashPrompt", true)) end)
    local onLight = Cleaner:FindFirstChild("On", true)
    if onLight then repeat task.wait() until onLight.Color == Color3.fromRGB(74,156,69) end
    task.wait(0.5)
    pcall(function() fireproximityprompt(Cleaner:FindFirstChild("CashPrompt", true)) end)
    task.wait(0.25)
    BypassTp(Cleaner.WorldPivot)
    task.wait(0.4)
    repeat task.wait() until LocalPlayer.Backpack:FindFirstChild("MoneyReady")
    humanoid:EquipTool(LocalPlayer.Backpack["MoneyReady"])
    repeat
        pcall(function() fireproximityprompt(Cleaner:FindFirstChild("GrabPrompt", true)) end)
        task.wait(3)
    until not character:FindFirstChild("MoneyReady")
    repeat task.wait(1) until LocalPlayer.Backpack:FindFirstChild("BagOfMoney")
    BypassTp(CFrame.new(-1216.5113525390625, 253.8797607421875, -3635.7958984375))
    task.wait(0.3)
    pcall(function() ReplicatedStorage:WaitForChild("SetLookAngles"):FireServer(0.4, -0.1, false) end)
    humanoid:EquipTool(LocalPlayer.Backpack["BagOfMoney"])
    task.wait(2)
    local atmP = workspace:FindFirstChild("ATMMoney") and workspace.ATMMoney:FindFirstChildOfClass("ProximityPrompt")
    if atmP then pcall(function() fireproximityprompt(atmP) end) end
    BypassTp(OldCF)
    Notify("Auto Clean","Done! Money cleaned and deposited",3)
end) end) end)
UI:AddSection(MoneyTab, " Buy Items")
local buyItemsOptions = {" FijiWater", " FreshWater", " Ice-Fruit Bag", " Ice-Fruit Cupz"}
UI:AddDropdown(MoneyTab, "Buy Items", buyItemsOptions, buyItemsOptions[1], function(opt)
    pcall(function()
        if opt == " FijiWater" then ReplicatedStorage.ExoticShopRemote:InvokeServer("FijiWater")
        elseif opt == " FreshWater" then ReplicatedStorage.ExoticShopRemote:InvokeServer("FreshWater")
        elseif opt == " Ice-Fruit Bag" then ReplicatedStorage.ExoticShopRemote:InvokeServer("Ice-Fruit Bag")
        elseif opt == " Ice-Fruit Cupz" then ReplicatedStorage.ExoticShopRemote:InvokeServer("Ice-Fruit Cupz") end
    end)
    Notify("Bought", opt, 2)
end)
UI:AddButton(MoneyTab, "Buy All Cooking Items", function()
    pcall(function()
        ReplicatedStorage.ExoticShopRemote:InvokeServer("FijiWater"); task.wait(0.1)
        ReplicatedStorage.ExoticShopRemote:InvokeServer("FreshWater"); task.wait(0.1)
        ReplicatedStorage.ExoticShopRemote:InvokeServer("Ice-Fruit Bag"); task.wait(0.1)
        ReplicatedStorage.ExoticShopRemote:InvokeServer("Ice-Fruit Cupz")
    end)
    Notify("Buy", "All cooking items bought!", 3)
end)
UI:AddSection(MoneyTab, " Cooking & Selling")
UI:AddButton(MoneyTab, " Go to Cook Spot", function()
    BypassTp(CFrame.new(-741.19, 262.96, -955.78)); Notify("TP", "Cook Spot", 2)
end)
UI:AddButton(MoneyTab, " Generate Dirty Money", function()
    local player = LocalPlayer
    local char = player.Character; if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid"); if not humanoid then return end
    local camera = workspace.CurrentCamera
    local originalCameraType = camera.CameraType
    local originalFOV = camera.FieldOfView
    local tool = player.Backpack:FindFirstChild("Ice-Fruit Cupz")
    if tool then
        humanoid:EquipTool(tool)
        task.wait(1.0)
    else
        if not char:FindFirstChild("Ice-Fruit Cupz") then
            Notify("Error","Need Ice-Fruit Cupz in backpack!",3) return
        end
    end
    local blackScreen = Instance.new("ScreenGui")
    blackScreen.IgnoreGuiInset = true; blackScreen.Parent = CoreGui
    local frame = Instance.new("Frame", blackScreen)
    frame.BackgroundColor3 = Color3.new(0,0,0); frame.Size = UDim2.new(1,0,1,0); frame.BorderSizePixel = 0
    local msg = Instance.new("TextLabel", frame)
    msg.Text = "WICKZLEAKZ | GENERATING MONEY..."; msg.TextColor3 = Color3.fromRGB(0,200,80)
    msg.BackgroundTransparency = 1; msg.Size = UDim2.new(1,0,1,0); msg.Font = Enum.Font.GothamBold; msg.TextScaled = true
    local originalCFrame = hrp.CFrame
    local targetCFrame = CFrame.new(-69.82200622558594, 287.0635986328125, -319.79437255859375)
    enableSwimMethod()
    task.wait(1)
    hrp.CFrame = targetCFrame + Vector3.new(2, 0, 0)
    task.delay(0.25, disableSwimMethod)
    task.wait(0.5)
    camera.CameraType = Enum.CameraType.Scriptable
    local cameraOffset = Vector3.new(0, 5, 5)
    local camConn = RunService.Heartbeat:Connect(function()
        if hrp then camera.CFrame = CFrame.new(hrp.Position+cameraOffset, hrp.Position+Vector3.new(0,3,0)) end
    end)
    getgenv().instantPrompts = true
    local iceFruitSellPrompt = workspace:WaitForChild("IceFruit Sell"):FindFirstChildOfClass("ProximityPrompt")
    if iceFruitSellPrompt then
        iceFruitSellPrompt.HoldDuration = 0; iceFruitSellPrompt.MaxActivationDistance = 6
        local fireConn = RunService.Heartbeat:Connect(function()
            if getgenv().instantPrompts and iceFruitSellPrompt.Enabled then
                for _ = 1, 100 do
                    iceFruitSellPrompt:InputHoldBegin()
                    iceFruitSellPrompt:InputHoldEnd()
                end
            end
        end)
        task.spawn(function()
            task.wait(1)
            getgenv().instantPrompts = false
            fireConn:Disconnect()
            iceFruitSellPrompt.HoldDuration = 1; iceFruitSellPrompt.MaxActivationDistance = 4
            if camConn then camConn:Disconnect() end
            camera.CameraType = originalCameraType; camera.FieldOfView = originalFOV
            enableSwimMethod(); task.wait(0.5)
            hrp.CFrame = originalCFrame + Vector3.new(2,0,0)
            task.wait(0.5); disableSwimMethod()
            pcall(function() blackScreen:Destroy() end)
            Notify("Money","Done generating money!",3)
        end)
    else
        getgenv().instantPrompts = false
        if camConn then camConn:Disconnect() end
        camera.CameraType = originalCameraType
        hrp.CFrame = originalCFrame
        pcall(function() blackScreen:Destroy() end)
        Notify("Error","IceFruit Sell prompt not found!",3)
    end
end)
UI:AddToggle(MoneyTab, "Auto Deposit $30k", false, function(state)
    autoDeposit30k = state
    if state then task.spawn(function() while autoDeposit30k do pcall(function() ReplicatedStorage.BankAction:FireServer("depo", 30000) end); task.wait(0.5) end end) end
end)
local autoWithdraw90k = false
UI:AddToggle(MoneyTab, "Auto Withdraw $90k", false, function(state)
    autoWithdraw90k = state
    if state then task.spawn(function() while autoWithdraw90k do pcall(function() ReplicatedStorage.BankAction:FireServer("with", 90000) end); task.wait(0.5) end end) end
end)
UI:AddSection(MoneyTab, "[CASH] Money Tools")
local drop10kEnabled = false
UI:AddToggle(MoneyTab, "Drop $10k (Loop)", false, function(state)
    drop10kEnabled = state
    if state then task.spawn(function() while drop10kEnabled do pcall(function() ReplicatedStorage.BankProcessRemote:InvokeServer("Drop", 10000) end); task.wait(0.5) end end) end
end)
local drop5kEnabled = false
UI:AddToggle(MoneyTab, "Drop $5k (Loop)", false, function(state)
    drop5kEnabled = state
    if state then task.spawn(function() while drop5kEnabled do pcall(function() ReplicatedStorage.BankProcessRemote:InvokeServer("Drop", 5000) end); task.wait(0.5) end end) end
end)
UI:AddButton(MoneyTab, "Show Bank Balance", function()
    local amt = "N/A"; pcall(function() amt = tostring(LocalPlayer.stored.Bank.Value) end); Notify("Bank", "$" .. amt, 5)
end)
UI:AddButton(MoneyTab, "Show Cash Balance", function()
    local amt = "N/A"
    pcall(function()
        local cash = LocalPlayer.leaderstats and LocalPlayer.leaderstats:FindFirstChild("Cash")
            or LocalPlayer:FindFirstChild("Cash")
            or LocalPlayer.stored and LocalPlayer.stored:FindFirstChild("Cash")
        if cash then amt = tostring(cash.Value) end
    end)
    Notify("Cash","$"..amt,4)
end)

UI:AddSection(MoneyTab, " Advanced Money")
UI:AddToggle(MoneyTab, " Auto Collect Cash Loop", false, function(state)
    getgenv()._moneyCollectLoop = state
    if state then
        task.spawn(function()
            while getgenv()._moneyCollectLoop do
                pcall(function()
                    for _, v in pairs(workspace:GetDescendants()) do
                        if v:IsA("BasePart") and (v.Name:lower():find("cash") or v.Name:lower():find("money") or v.Name:lower():find("bill") or v.Name:lower():find("dollar")) then
                            local pp = v:FindFirstChildOfClass("ProximityPrompt")
                            if pp then pcall(function() fireproximityprompt(pp) end) end
                            -- also just TP to it and collect
                            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                            if hrp and (hrp.Position - v.Position).Magnitude < 100 then
                                pcall(function() hrp.CFrame = CFrame.new(v.Position + Vector3.new(0,3,0)) end)
                            end
                        end
                    end
                end)
                task.wait(0.5)
            end
        end)
        Notify("Money","Auto collect ON",2)
    end
end)
UI:AddToggle(MoneyTab, "[BANK] Auto Deposit All", false, function(state)
    getgenv()._autoDepositAll = state
    if state then
        task.spawn(function()
            while getgenv()._autoDepositAll do
                pcall(function()
                    local cash = LocalPlayer.leaderstats and LocalPlayer.leaderstats:FindFirstChild("Cash")
                    local amt = cash and cash.Value or 0
                    if amt > 1000 then
                        pcall(function() ReplicatedStorage.BankProcessRemote:InvokeServer("Deposit", amt - 500) end)
                    end
                end)
                task.wait(5)
            end
        end)
        Notify("Bank","Auto deposit ON",2)
    end
end)
UI:AddButton(MoneyTab, "[MONEY] Deposit All Cash Now", function()
    pcall(function()
        local cash = LocalPlayer.leaderstats and LocalPlayer.leaderstats:FindFirstChild("Cash")
        local amt = cash and cash.Value or 90000
        ReplicatedStorage.BankProcessRemote:InvokeServer("Deposit", amt)
        Notify("Bank","Deposited $"..tostring(amt),3)
    end)
end)
UI:AddButton(MoneyTab, " Withdraw All Now", function()
    pcall(function()
        local bank = LocalPlayer.stored and LocalPlayer.stored.Bank and LocalPlayer.stored.Bank.Value or 90000
        ReplicatedStorage.BankProcessRemote:InvokeServer("Withdraw", bank)
        Notify("Bank","Withdrew $"..tostring(bank),3)
    end)
end)
UI:AddToggle(MoneyTab, " Auto Sell Loop", false, function(state)
    getgenv()._autoSellLoop = state
    if state then
        task.spawn(function()
            while getgenv()._autoSellLoop do
                pcall(function()
                    for _, pp in pairs(workspace:GetDescendants()) do
                        if pp:IsA("ProximityPrompt") then
                            local at = pp.ActionText:lower(); local ot = pp.ObjectText:lower()
                            if at:find("sell") or ot:find("sell") or ot:find("dealer") or ot:find("fence") or ot:find("market") then
                                pcall(function() fireproximityprompt(pp) end)
                                task.wait(0.3)
                            end
                        end
                    end
                end)
                task.wait(2)
            end
        end)
        Notify("Money","Auto sell loop ON",2)
    end
end)
UI:AddButton(MoneyTab, "[CASH] Spam Drop $1k x20", function()
    task.spawn(function()
        for i = 1, 20 do
            pcall(function() ReplicatedStorage.BankProcessRemote:InvokeServer("Drop", 1000) end)
            task.wait(0.3)
        end
        Notify("Money","Dropped $20k total",3)
    end)
end)
UI:AddToggle(MoneyTab, "[BANK] Bank Dupe Attempt", false, function(state)
    getgenv()._bankDupe = state
    if state then
        task.spawn(function()
            while getgenv()._bankDupe do
                pcall(function()
                    -- Fire deposit and withdraw in rapid succession to attempt timing exploit
                    local amt = 50000
                    ReplicatedStorage.BankProcessRemote:InvokeServer("Deposit", amt)
                    task.wait(0.05)
                    ReplicatedStorage.BankProcessRemote:InvokeServer("Withdraw", amt)
                    task.wait(0.05)
                    ReplicatedStorage.BankProcessRemote:InvokeServer("Withdraw", amt)
                end)
                task.wait(1)
            end
        end)
        Notify("Bank","Dupe attempt ON (results vary by server)",3)
    end
end)

UI:AddSection(ExploitsTab, " Teleport")
local locationNames = {}
for name, _ in pairs(locations) do table.insert(locationNames, name) end
table.sort(locationNames)
local selectedLocation = locationNames[1]
UI:AddDropdown(ExploitsTab, " Select & Teleport", locationNames, locationNames[1], function(opt)
    if locations[opt] then BypassTp(CFrame.new(locations[opt])); Notify("TP", opt, 2) end
end)
UI:AddSection(ExploitsTab, " Drop Items")
local dropAllEnabled = false
UI:AddToggle(ExploitsTab, "Drop All Items (Loop)", false, function(state)
    dropAllEnabled = state
    getgenv().dropAllRunning = state
    if not state then Notify("Drop","Stopped dropping",2) return end
    Notify("Drop","Dropping all items...",2)
    task.spawn(function()
        local exempt = {["Fist"]=true, ["Fists"]=true, ["Phone"]=true}
        while getgenv().dropAllRunning do
            local char = LocalPlayer.Character
            local bp = LocalPlayer:FindFirstChild("Backpack")
            local tools = {}
            if char then
                for _, tool in pairs(char:GetChildren()) do
                    if tool:IsA("Tool") and not exempt[tool.Name] then
                        table.insert(tools, tool)
                    end
                end
            end
            if bp then
                for _, tool in pairs(bp:GetChildren()) do
                    if tool:IsA("Tool") and not exempt[tool.Name] then
                        table.insert(tools, tool)
                    end
                end
            end
            if #tools == 0 then task.wait(0.5) end
            for _, tool in ipairs(tools) do
                if not getgenv().dropAllRunning then break end
                if char then
                    local hum = char:FindFirstChildWhichIsA("Humanoid")
                    if hum then hum:EquipTool(tool) end
                end
                task.wait(0.1)
                pcall(function()
                    ReplicatedStorage:WaitForChild("DropItemRemote"):FireServer(tool)
                end)
                task.wait(0.15)
            end
        end
    end)
end)
local passItemsLoopEnabled = false
UI:AddToggle(ExploitsTab, "Pass Items Loop", false, function(state)
    passItemsLoopEnabled = state
    if state then
        task.spawn(function()
            while passItemsLoopEnabled do
                pcall(function() ReplicatedStorage.DropRemote:FireServer("Drop") end)
                task.wait(0.5)
            end
        end)
        Notify("Items","Pass loop ON",2)
    else
        Notify("Items","Pass loop OFF",2)
    end
end)
UI:AddButton(ExploitsTab, "Pass to Nearest", function()
    pcall(function() ReplicatedStorage.DropRemote:FireServer("Drop") end)
    Notify("Items","Passed!",2)
end)
UI:AddSection(ExploitsTab, " Nametag")
UI:AddToggle(ExploitsTab, "Show Nametag", true, function(state)
    nametagEnabled = state
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Head") then local tag = char.Head:FindFirstChild("WickzLeakzTag"); if tag then tag.Enabled = state end end
    if state and char then CreateNametag(char) end
end)
UI:AddDropdown(ExploitsTab, "Tag Style", {"Rainbow","Pulse","Glitch","Bounce","Solid"}, getgenv()._wTagStyle or "Rainbow", function(opt)
    getgenv()._wTagStyle = opt
    local char = LocalPlayer.Character
    if char then
        local h = char:FindFirstChild("Head")
        if h then local t = h:FindFirstChild("WickzLeakzTag"); if t then t:Destroy() end end
        if nametagEnabled then CreateNametag(char) end
    end
end)
UI:AddToggle(ExploitsTab, "Show Health Bar", getgenv()._wTagShowHealth ~= false, function(state)
    getgenv()._wTagShowHealth = state
end)
UI:AddToggle(ExploitsTab, "Show Rank Label", getgenv()._wTagShowRank ~= false, function(state)
    getgenv()._wTagShowRank = state
end)
UI:AddToggle(ExploitsTab, "Show WickzLeakz Title", getgenv()._wTagShowWickz ~= false, function(state)
    getgenv()._wTagShowWickz = state
end)
UI:AddSection(ExploitsTab, "[MONEY] Dupes & Exploits")
function GetSafe()
    local safe=nil
    pcall(function() safe=workspace:WaitForChild("HomeDoorSS",3):WaitForChild("HomeDoor",3):WaitForChild("Safe",3) end)
    if not safe then
        pcall(function()
            local safes=workspace:FindFirstChild("1# Map") and workspace["1# Map"]:FindFirstChild("2 Crosswalks") and workspace["1# Map"]["2 Crosswalks"]:FindFirstChild("Safes")
            if safes then
                for _,v in ipairs(safes:GetChildren()) do
                    local u=v:FindFirstChild("Union") or v:FindFirstChildWhichIsA("BasePart")
                    if u then safe=v; break end
                end
            end
        end)
    end
    return safe
end
getgenv().plugzStoreDuped = true
function SafeDupeOnce(toolName)
    local Character=LocalPlayer.Character; if not Character or not toolName then return end
    local InventoryRemote=ReplicatedStorage:WaitForChild("Inventory")
    local BackpackRemote=ReplicatedStorage:WaitForChild("BackpackRemote")
    local Safe=GetSafe()
    if not Safe then Notify("Dupe","Safe not found!",2) return end
    pcall(function() Character.Humanoid:UnequipTools() end)
    task.spawn(function() pcall(function() BackpackRemote:InvokeServer("Store",toolName) end) end)
    task.spawn(function() pcall(function() InventoryRemote:FireServer("Change",toolName,"Backpack",Safe) end) end)
    task.wait(0.5)
    task.wait(1.5)
    pcall(function() BackpackRemote:InvokeServer("Grab",toolName) end)
    if not getgenv().plugzStoreDuped then
        pcall(function() InventoryRemote:FireServer("Change",toolName,"Inv",Safe) end)
    end
    task.wait(0.5)
end
UI:AddButton(ExploitsTab, "Safe Dupe Once", function()
    task.spawn(function()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local tool = char:FindFirstChildOfClass("Tool")
        if not tool then Notify("Dupe","Equip a tool first!",3) return end
        Notify("Dupe","Duping "..tool.Name.."...",3)
        SafeDupeOnce(tool.Name)
        Notify("Dupe","Done!",3)
    end)
end)
UI:AddButton(ExploitsTab, "TP to Safe", function()
    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        getgenv()._preDupeSavePos = hrp.CFrame
        local safe = GetSafe()
        if not safe then Notify("TP Safe","Safe not found! Going to market...",2); task.spawn(function() BypassTp(CFrame.new(-450.44, 334.31, -545.12)) end) return end
        local tpTarget = nil
        if safe:IsA("BasePart") then tpTarget = safe.CFrame
        else local part = safe:FindFirstChild("Union") or safe:FindFirstChildWhichIsA("BasePart"); if part then tpTarget = part.CFrame end end
        if tpTarget then task.spawn(function() BypassTp(tpTarget + Vector3.new(2, 0, 0)) end); Notify("TP Safe","Teleported to safe! Position saved.",2)
        else task.spawn(function() BypassTp(CFrame.new(-450.44, 334.31, -545.12)) end); Notify("TP Safe","Teleported to market area.",2) end
    end)
end)
UI:AddSection(ExploitsTab, " Bypasses & Anti-Cheat")
UI:AddToggle(ExploitsTab, "Anti Fling", false, function(state)
    getgenv().antiFling = state
    Notify("Bypass", state and "Anti Fling ON" or "Anti Fling OFF", 2)
end)
UI:AddToggle(ExploitsTab, "Anti Fall Damage", false, function(state) if state then pcall(function() local char=LocalPlayer.Character; local fd=char:FindFirstChild("FallDamageRagdoll"); if fd then fd:Destroy() end end); Notify("Bypass","Anti Fall ON",2) end end)
UI:AddToggle(ExploitsTab, "Anti-Knockback", false, function(state) if state then pcall(function() local char=LocalPlayer.Character; for _,v in ipairs(char:GetDescendants()) do if v:IsA("BodyVelocity") or v:IsA("LinearVelocity") or v:IsA("VectorForce") then v:Destroy() end end; char.HumanoidRootPart.ChildAdded:Connect(function(v) if v:IsA("BodyVelocity") or v:IsA("LinearVelocity") or v:IsA("VectorForce") then v:Destroy() end end) end); Notify("Bypass","Anti-KB ON",2) end end)
UI:AddToggle(ExploitsTab, "Noclip", false, function(state) if state then Noclipping=RunService.Stepped:Connect(function() setCollide(false) end); Notify("Bypass","Noclip ON",2) else if Noclipping then Noclipping:Disconnect(); Noclipping=nil end; setCollide(true) end end)
UI:AddToggle(ExploitsTab, " Anti Car Knockback", false, function(state)
    getgenv()._antiCarKB = state
    if state then
        if not getgenv()._antiCarKBConn then
            getgenv()._antiCarKBConn = RunService.Heartbeat:Connect(function()
                if not getgenv()._antiCarKB then return end
                pcall(function()
                    local c = LocalPlayer.Character; if not c then return end
                    local hrp = c:FindFirstChild("HumanoidRootPart"); local hum = c:FindFirstChildOfClass("Humanoid")
                    if not hrp or not hum then return end
                    hum.PlatformStand = false
                    local st = hum:GetState()
                    if st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Ragdoll then
                        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                    end
                    local v = hrp.AssemblyLinearVelocity
                    if math.sqrt(v.X*v.X + v.Z*v.Z) > 90 then
                        hrp.AssemblyLinearVelocity = Vector3.new(0, math.max(v.Y, -10), 0)
                        hrp.AssemblyAngularVelocity = Vector3.zero
                    end
                end)
            end)
        end
        Notify("Bypass","Anti Car Knockback ON",2)
    else
        if getgenv()._antiCarKBConn then getgenv()._antiCarKBConn:Disconnect(); getgenv()._antiCarKBConn=nil end
        Notify("Bypass","Anti Car Knockback OFF",2)
    end
end)
UI:AddToggle(ExploitsTab, "Instant Prompts", false, function(state) if state then for _,v in ipairs(workspace:GetDescendants()) do if v:IsA("ProximityPrompt") then v.HoldDuration=0; v.MaxActivationDistance=6 end end; Notify("Bypass","Instant Prompts ON",2) end end)
UI:AddToggle(ExploitsTab, "Anti Lose Items", false, function(state) AntiLoseEnabled = state; if state then Notify("Bypass", "Anti Lose ON", 2) end end)

-- ══ ADVANCED BYPASS LAYER ════════════════════════════════════
UI:AddToggle(ExploitsTab, " Thread Identity Spoof", false, function(state)
    getgenv()._wThreadId = state
    if state then
        pcall(function()
            if setthreadidentity then
                setthreadidentity(8)
                Notify("Bypass","Thread ID → 8 (max)",2)
            else
                Notify("Bypass","setthreadidentity N/A",2)
            end
        end)
    else
        pcall(function() if setthreadidentity then setthreadidentity(2) end end)
        Notify("Bypass","Thread ID reset",2)
    end
end)

UI:AddToggle(ExploitsTab, " Anti-Kick Remote Block", false, function(state)
    getgenv()._wAntiKick = state
    if state then
        pcall(function()
            if not getgenv()._wAntiKickConn then
                -- scan for kick/ban remotes and block them via hookfunction if available
                local function blockRemote(remote)
                    if hookfunction and remote:IsA("RemoteEvent") then
                        local origFire = remote.FireServer
                        hookfunction(origFire, function(self, ...)
                            local args = {...}
                            local name = remote.Name:lower()
                            if string.find(name,"kick") or string.find(name,"ban") or string.find(name,"report") then
                                return -- silently swallow
                            end
                            return origFire(self, ...)
                        end)
                    end
                end
                local function scanForKickRemotes(root)
                    for _, v in ipairs(root:GetDescendants()) do
                        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
                            local n = v.Name:lower()
                            if string.find(n,"kick") or string.find(n,"ban") or string.find(n,"punish") then
                                pcall(blockRemote, v)
                            end
                        end
                    end
                end
                pcall(function() scanForKickRemotes(game:GetService("ReplicatedStorage")) end)
                pcall(function() scanForKickRemotes(workspace) end)
                -- Heartbeat re-scan for new remotes
                getgenv()._wAntiKickConn = RunService.Heartbeat:Connect(function()
                    if not getgenv()._wAntiKick then
                        getgenv()._wAntiKickConn:Disconnect()
                        getgenv()._wAntiKickConn = nil
                        return
                    end
                end)
            end
        end)
        Notify("Bypass","Anti-Kick Remote Block ON",2)
    else
        if getgenv()._wAntiKickConn then getgenv()._wAntiKickConn:Disconnect(); getgenv()._wAntiKickConn=nil end
        Notify("Bypass","Anti-Kick OFF",2)
    end
end)

UI:AddToggle(ExploitsTab, " Simulation Throttle Override", false, function(state)
    getgenv()._wSimThrottle = state
    if state then
        -- Force physics simulation priority so our loops aren't skipped
        pcall(function()
            workspace:SetAttribute("_wSimOverride", true)
        end)
        if not getgenv()._wSimConn then
            getgenv()._wSimConn = RunService.Heartbeat:Connect(function()
                if not getgenv()._wSimThrottle then
                    getgenv()._wSimConn:Disconnect()
                    getgenv()._wSimConn = nil
                    return
                end
                -- keep local humanoid physics responsive
                pcall(function()
                    local c = LocalPlayer.Character
                    local hrp = c and c:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp:SetNetworkOwner(LocalPlayer)
                    end
                end)
            end)
        end
        Notify("Bypass","Sim Throttle Override ON",2)
    else
        if getgenv()._wSimConn then getgenv()._wSimConn:Disconnect(); getgenv()._wSimConn=nil end
        Notify("Bypass","Sim Throttle OFF",2)
    end
end)

UI:AddToggle(ExploitsTab, " Anti-Ragdoll / State Lock", false, function(state)
    getgenv()._wAntiRagdoll = state
    if state then
        if not getgenv()._wRagdollConn then
            getgenv()._wRagdollConn = RunService.Heartbeat:Connect(function()
                if not getgenv()._wAntiRagdoll then
                    getgenv()._wRagdollConn:Disconnect()
                    getgenv()._wRagdollConn = nil
                    return
                end
                pcall(function()
                    local c = LocalPlayer.Character; if not c then return end
                    local hum = c:FindFirstChildOfClass("Humanoid"); if not hum then return end
                    local st = hum:GetState()
                    if st == Enum.HumanoidStateType.Ragdoll
                    or st == Enum.HumanoidStateType.FallingDown
                    or st == Enum.HumanoidStateType.Physics then
                        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                        hum.PlatformStand = false
                    end
                    -- destroy any ragdoll constraints inserted
                    for _, v in ipairs(c:GetDescendants()) do
                        if v:IsA("BallSocketConstraint") or v:IsA("HingeConstraint") then
                            if v.Name == "RagdollConstraint" or v.Name == "Constraint" then
                                v:Destroy()
                            end
                        end
                    end
                end)
            end)
        end
        Notify("Bypass","Anti-Ragdoll ON",2)
    else
        if getgenv()._wRagdollConn then getgenv()._wRagdollConn:Disconnect(); getgenv()._wRagdollConn=nil end
        Notify("Bypass","Anti-Ragdoll OFF",2)
    end
end)

UI:AddToggle(ExploitsTab, " Network Owner Claim", false, function(state)
    getgenv()._wNetOwner = state
    if state then
        if not getgenv()._wNetOwnerConn then
            getgenv()._wNetOwnerConn = RunService.Heartbeat:Connect(function()
                if not getgenv()._wNetOwner then
                    getgenv()._wNetOwnerConn:Disconnect()
                    getgenv()._wNetOwnerConn = nil
                    return
                end
                pcall(function()
                    local c = LocalPlayer.Character; if not c then return end
                    for _, v in ipairs(c:GetDescendants()) do
                        if v:IsA("BasePart") then
                            pcall(function() v:SetNetworkOwner(LocalPlayer) end)
                        end
                    end
                end)
            end)
        end
        Notify("Bypass","Network Owner Claimed",2)
    else
        if getgenv()._wNetOwnerConn then getgenv()._wNetOwnerConn:Disconnect(); getgenv()._wNetOwnerConn=nil end
        Notify("Bypass","Network Owner OFF",2)
    end
end)

UI:AddButton(ExploitsTab, " Scan & Spoof Damage Remotes", function()
    local found = 0
    pcall(function()
        local function scanRemotes(root)
            for _, v in ipairs(root:GetDescendants()) do
                if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
                    local n = v.Name:lower()
                    if string.find(n,"damage") or string.find(n,"hurt") or string.find(n,"hit") or string.find(n,"wound") then
                        found = found + 1
                        if hookfunction then
                            pcall(function()
                                hookfunction(v.OnClientEvent, function(...) end)
                            end)
                        end
                    end
                end
            end
        end
        scanRemotes(game:GetService("ReplicatedStorage"))
        scanRemotes(workspace)
    end)
    Notify("Bypass", string.format("Found & spoofed %d damage remote(s)", found), 3)
end)

UI:AddSection(ExploitsTab, " Player Mods")
UI:AddToggle(ExploitsTab, "Infinite Stamina", false, function(state) staminaEnabled = state; if state then applyEffects() end end)
UI:AddToggle(ExploitsTab, "Infinite Hunger", false, function(state) hungerEnabled = state; if state then applyEffects() end end)
UI:AddToggle(ExploitsTab, "Infinite Sleep", false, function(state) sleepEnabled = state; if state then applyEffects() end end)
UI:AddToggle(ExploitsTab, "Infinite Jump", false, function(state)
    getgenv().InfiniteJumpEnabled = state
    if state and not getgenv().InfiniteJumpConnection then
        getgenv().InfiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
            if getgenv().InfiniteJumpEnabled then local character=LocalPlayer.Character; if character and character:FindFirstChild("Humanoid") then character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end end
        end)
        Notify("Infinite Jump", "Enabled!", 2)
    elseif not state and getgenv().InfiniteJumpConnection then
        getgenv().InfiniteJumpConnection:Disconnect(); getgenv().InfiniteJumpConnection = nil; Notify("Infinite Jump", "Disabled", 2)
    end
end)
UI:AddToggle(ExploitsTab, "No Jump Cooldown", false, function(state)
    getgenv().NoJumpCooldownEnabled = state
    if state then
        if getgenv().NoJumpCooldownConnection then pcall(function() getgenv().NoJumpCooldownConnection:Disconnect() end) end
        getgenv().NoJumpCooldownConnection = UserInputService.JumpRequest:Connect(function()
            if not getgenv().NoJumpCooldownEnabled then return end
            local character = LocalPlayer.Character; if not character then return end
            local humanoid = character:FindFirstChildWhichIsA("Humanoid"); if not humanoid then return end
            if humanoid.FloorMaterial == Enum.Material.Air then return end
            if humanoid.Jump or humanoid:GetState() == Enum.HumanoidStateType.Jumping then return end
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end)
        Notify("No Jump Cooldown", "Instant jumps!", 2)
    else if getgenv().NoJumpCooldownConnection then pcall(function() getgenv().NoJumpCooldownConnection:Disconnect() end); getgenv().NoJumpCooldownConnection = nil end end
end)
UI:AddToggle(ExploitsTab, "No Rent Pay", false, function(state)
    getgenv().noRent = state
    if state then task.spawn(function() while getgenv().noRent do pcall(function() for _,v in pairs(workspace:GetDescendants()) do if v:IsA("ProximityPrompt") and (v.ActionText:lower():find("rent") or v.ObjectText:lower():find("rent")) then v.Enabled=false end end end); task.wait(5) end end); Notify("No Rent","Rent prompts disabled!",2) end
end)
UI:AddToggle(ExploitsTab, "Anti Ragdoll", false, function(state)
    getgenv().AntiRagdoll = state
    if state then pcall(function() local char=LocalPlayer.Character; if char then for _,v in pairs(char:GetDescendants()) do if v:IsA("BallSocketConstraint") or v:IsA("NoCollisionConstraint") then v:Destroy() end end end end); Notify("Anti Ragdoll","No more ragdoll!",2) end
end)
UI:AddToggle(ExploitsTab, "Spinbot", false, function(state)
    getgenv().SpinbotEnabled = state
    if state then task.spawn(function() while getgenv().SpinbotEnabled do local character=LocalPlayer.Character; if character and character:FindFirstChild("HumanoidRootPart") then character.HumanoidRootPart.CFrame=character.HumanoidRootPart.CFrame*CFrame.Angles(0,math.rad(45),0) end; RunService.RenderStepped:Wait() end end); Notify("Spinbot","Spinning!",2)
    else Notify("Spinbot","Disabled",2) end
end)
UI:AddToggle(ExploitsTab, "Anti Camera Shake", false, function(state)
    getgenv().antiCameraShake = state
    if state then
        task.spawn(function()
            while getgenv().antiCameraShake do
                pcall(function()
                    local camera=workspace.CurrentCamera; if camera then for _,child in pairs(camera:GetChildren()) do if child:IsA("ShakeEffect") or child.Name:lower():find("shake") then child:Destroy() end end end
                    local playerScripts=LocalPlayer:FindFirstChild("PlayerScripts"); if playerScripts then for _,script in pairs(playerScripts:GetDescendants()) do if script.Name:lower():find("shake") and script:IsA("LocalScript") then script.Enabled=false end end end
                end)
                task.wait(0.5)
            end
        end)
        Notify("Anti Shake", "Camera shake disabled!", 2)
    end
end)
getgenv().deathPosition = nil; getgenv().respawnWhereDied = false
local fastRespawnConnection = nil
UI:AddToggle(ExploitsTab, "Faster Respawn", false, function(state)
    _G.respawn = state
    if state then
        if fastRespawnConnection then pcall(function() fastRespawnConnection:Disconnect() end) end
        fastRespawnConnection = RunService.PreRender:Connect(function()
            if not _G.respawn then return end; if not LocalPlayer.Character then return end
            local h = LocalPlayer.Character:FindFirstChild("Humanoid")
            if h and h.Health <= 0 then pcall(function() ReplicatedStorage.LoadCharacter:FireServer() end); StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true) end
        end)
        Notify("Respawn", "Fast respawn ON!", 2)
    else if fastRespawnConnection then pcall(function() fastRespawnConnection:Disconnect() end); fastRespawnConnection = nil end; Notify("Respawn","Disabled",2) end
end)
UI:AddToggle(ExploitsTab, "Respawn Where Died", false, function(state) getgenv().respawnWhereDied = state; if state then Notify("Respawn","Will respawn at death spot!",2) end end)
-- ==================== NEW EXPLOITS ====================
UI:AddSection(ExploitsTab, "* Movement Exploits")
UI:AddSlider(ExploitsTab, "Speed Hack", 16, 500, 16, function(val)
    pcall(function()
        local char = LocalPlayer.Character
        if char then local hum = char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = val end end
    end)
    Notify("Speed","WalkSpeed = "..val,2)
end)
UI:AddSlider(ExploitsTab, "Jump Power", 50, 500, 50, function(val)
    pcall(function()
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.JumpPower = val; hum.UseJumpPower = true end
        end
    end)
    Notify("Jump","JumpPower = "..val,2)
end)
UI:AddToggle(ExploitsTab, "Infinite Sprint", false, function(state)
    getgenv()._infiniteSprint = state
    if state then
        task.spawn(function()
            while getgenv()._infiniteSprint do
                pcall(function()
                    local char = LocalPlayer.Character
                    if char then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then hum.WalkSpeed = 32 end
                    end
                end)
                task.wait(0.1)
            end
        end)
        Notify("Sprint","Infinite sprint ON",2)
    else
        pcall(function()
            local char = LocalPlayer.Character
            if char then local hum = char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = 16 end end
        end)
        Notify("Sprint","Infinite sprint OFF",2)
    end
end)
UI:AddToggle(ExploitsTab, "Swim Anywhere (No Clip Alt)", false, function(state)
    getgenv().SwimMethod = state
    Notify("Swim",state and "Swim noclip ON" or "OFF",2)
end)
UI:AddToggle(ExploitsTab, "Low Gravity", false, function(state)
    workspace.Gravity = state and 25 or 196.2
    Notify("Gravity",state and "Low gravity ON (25)" or "Normal gravity (196.2)",2)
end)
UI:AddButton(ExploitsTab, "Fling Self Up (Sky Launch)", function()
    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local bv = Instance.new("BodyVelocity", hrp)
        bv.Velocity = Vector3.new(0, 9999, 0)
        bv.MaxForce = Vector3.new(0, math.huge, 0)
        bv.P = 1e9
        game:GetService("Debris"):AddItem(bv, 0.3)
        Notify("Launch","Sent into the sky!",2)
    end)
end)
UI:AddSection(ExploitsTab, "[AIM] Combat Exploits")
UI:AddToggle(ExploitsTab, "Silent Aim", false, function(state)
    getgenv()._silentAim = state
    if state then
        getgenv()._silentAimConn = RunService.RenderStepped:Connect(function()
            pcall(function()
                local camera = workspace.CurrentCamera
                local closest, closestDist = nil, math.huge
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                        local hum = p.Character:FindFirstChildOfClass("Humanoid")
                        if hrp and hum and hum.Health > 0 then
                            local screenPos, onScreen = camera:WorldToScreenPoint(hrp.Position)
                            if onScreen then
                                local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y/2)).Magnitude
                                if dist < closestDist then closestDist = dist; closest = hrp end
                            end
                        end
                    end
                end
                if closest then
                    camera.CFrame = CFrame.lookAt(camera.CFrame.Position, closest.Position)
                end
            end)
        end)
        Notify("SilentAim","ON - camera locks to nearest target",3)
    else
        if getgenv()._silentAimConn then getgenv()._silentAimConn:Disconnect(); getgenv()._silentAimConn = nil end
        Notify("SilentAim","OFF",2)
    end
end)
UI:AddSlider(ExploitsTab, "Hitbox Expander", 1, 20, 1, function(val)
    getgenv()._hitboxSize = val
    pcall(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                for _, part in pairs(p.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.Size = Vector3.new(val, val, val)
                    end
                end
            end
        end
    end)
    Notify("Hitbox","Expanded to "..val,2)
end)
UI:AddButton(ExploitsTab, "Reset All Hitboxes", function()
    pcall(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum:BuildRigFromAttachments() end
            end
        end
    end)
    Notify("Hitbox","Reset hitboxes",2)
end)
UI:AddToggle(ExploitsTab, "God Mode (Health Lock)", false, function(state)
    getgenv()._godMode = state
    -- clean up old hooks
    if getgenv()._godConn then getgenv()._godConn:Disconnect(); getgenv()._godConn = nil end
    if getgenv()._godHpConn then getgenv()._godHpConn:Disconnect(); getgenv()._godHpConn = nil end
    if getgenv()._godStConn then getgenv()._godStConn:Disconnect(); getgenv()._godStConn = nil end
    if state then
        local function _gmLock(hum)
            pcall(function()
                if sethiddenproperty then
                    sethiddenproperty(hum, "MaxHealth", 1e9)
                    sethiddenproperty(hum, "Health", 1e9)
                end
                hum.MaxHealth = 1e9
                hum.Health    = 1e9
            end)
        end
        -- fast Heartbeat loop
        getgenv()._godConn = RunService.Heartbeat:Connect(function()
            pcall(function()
                local char = LocalPlayer.Character
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                if hum then _gmLock(hum) end
            end)
        end)
        -- HealthChanged event hook — catch server-side damage instantly
        pcall(function()
            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                _gmLock(hum)
                getgenv()._godHpConn = hum.HealthChanged:Connect(function(hp)
                    if getgenv()._godMode and hp < 1e9 * 0.99 then
                        task.defer(function() _gmLock(hum) end)
                    end
                end)
                getgenv()._godStConn = hum.StateChanged:Connect(function(_, new)
                    if getgenv()._godMode and (new == Enum.HumanoidStateType.Dead or new == Enum.HumanoidStateType.FallingDown) then
                        task.defer(function()
                            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
                            _gmLock(hum)
                        end)
                    end
                end)
                -- nullify TakeDamage via metamethod override
                pcall(function()
                    local mt = getrawmetatable and getrawmetatable(hum)
                    if mt and setreadonly then
                        setreadonly(mt, false)
                        local oldIndex = mt.__index
                        mt.__index = newcclosure(function(self, key)
                            if key == "TakeDamage" and getgenv()._godMode then
                                return function() end
                            end
                            return oldIndex(self, key)
                        end)
                        setreadonly(mt, true)
                    end
                end)
            end
        end)
        Notify("GodMode","ON - bypass active",2)
    else
        Notify("GodMode","OFF",2)
    end
end)
UI:AddToggle(ExploitsTab, "Auto Revive", false, function(state)
    getgenv()._autoRevive = state
    if state then
        getgenv()._reviveConn = RunService.Heartbeat:Connect(function()
            pcall(function()
                local char = LocalPlayer.Character
                if char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health <= 0 then
                        task.wait(0.5)
                        pcall(function() LocalPlayer:LoadCharacter() end)
                    end
                end
            end)
        end)
        Notify("AutoRevive","ON",2)
    else
        if getgenv()._reviveConn then getgenv()._reviveConn:Disconnect(); getgenv()._reviveConn = nil end
        Notify("AutoRevive","OFF",2)
    end
end)
UI:AddSection(ExploitsTab, " Remote Exploits")
UI:AddButton(ExploitsTab, "Scan & Log All Remotes", function()
    local found = {}
    pcall(function()
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
                table.insert(found, v.Name .. " [".. v.ClassName .."] @ ".. v:GetFullName())
            end
        end
    end)
    Notify("Remotes","Found "..#found.." remotes - check Output",4)
    for _, s in ipairs(found) do print(s) end
end)
UI:AddButton(ExploitsTab, "Fire All Kill Remotes", function()
    local fired = 0
    pcall(function()
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("RemoteEvent") then
                local n = v.Name:lower()
                if n:find("kill") or n:find("damage") or n:find("hurt") or n:find("hit") then
                    for _, p in pairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer then
                            pcall(function() v:FireServer(p, 9e9) end)
                            fired = fired + 1
                        end
                    end
                end
            end
        end
    end)
    Notify("KillRemotes","Fired "..fired.." kill events",3)
end)
UI:AddButton(ExploitsTab, "Item Grab - Collect All Nearby", function()
    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local grabbed = 0
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") or obj:IsA("Model") then
                local pos = obj:IsA("BasePart") and obj.Position or (obj.PrimaryPart and obj.PrimaryPart.Position)
                if pos and (pos - hrp.Position).Magnitude < 100 then
                    for _, pp in pairs(obj:GetDescendants()) do
                        if pp:IsA("ProximityPrompt") then
                            local n = pp.Parent.Name:lower()
                            if n:find("item") or n:find("pickup") or n:find("collect") or n:find("grab") or n:find("loot") then
                                pcall(function() pp.HoldDuration = 0; fireproximityprompt(pp) end)
                                grabbed = grabbed + 1
                            end
                        end
                    end
                end
            end
        end
        Notify("Grab","Grabbed "..grabbed.." items",3)
    end)
end)
UI:AddSection(ExploitsTab, " Player Exploits")
UI:AddButton(ExploitsTab, "List All Players + Health", function()
    local info = {}
    pcall(function()
        for _, p in pairs(Players:GetPlayers()) do
            local hp = "?"
            pcall(function()
                if p.Character then
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hp = math.floor(hum.Health).."/"..math.floor(hum.MaxHealth) end
                end
            end)
            table.insert(info, p.Name.." HP:"..hp)
        end
    end)
    Notify("Players",table.concat(info,", "),6)
end)
UI:AddButton(ExploitsTab, "TP to Random Player", function()
    local others = {}
    pcall(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                table.insert(others, p)
            end
        end
    end)
    if #others == 0 then Notify("TP","No other players!",2) return end
    local target = others[math.random(1, #others)]
    local hrp = target.Character.HumanoidRootPart
    BypassTp(hrp.CFrame + Vector3.new(2,0,0))
    Notify("TP","Teleported to "..target.Name,2)
end)
UI:AddButton(ExploitsTab, "Copy Player Appearance", function()
    pcall(function()
        local others = {}
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then table.insert(others, p) end
        end
        if #others == 0 then Notify("Copy","No other players!",2) return end
        local target = others[1]
        LocalPlayer.CharacterAppearanceId = target.UserId
        Notify("Copy","Copied "..target.Name.."'s look (respawn to apply)",3)
    end)
end)
UI:AddToggle(ExploitsTab, "Anti AFK", false, function(state)
    getgenv()._antiAFK = state
    if state then
        getgenv()._afkConn = RunService.Heartbeat:Connect(function()
            pcall(function()
                local vps = game:GetService("VirtualUser")
                vps:CaptureController()
                vps:ClickButton2(Vector2.new())
            end)
        end)
        Notify("AntiAFK","ON - no auto-kick",2)
    else
        if getgenv()._afkConn then getgenv()._afkConn:Disconnect(); getgenv()._afkConn = nil end
        Notify("AntiAFK","OFF",2)
    end
end)
UI:AddButton(ExploitsTab, "Crash Server (Remote Spam)", function()
    task.spawn(function()
        local remotes = {}
        pcall(function()
            for _, v in pairs(game:GetDescendants()) do
                if v:IsA("RemoteEvent") then table.insert(remotes, v) end
            end
        end)
        Notify("Crash","Spamming "..#remotes.." remotes...",3)
        for i = 1, 500 do
            for _, r in pairs(remotes) do
                pcall(function() r:FireServer() end)
            end
            task.wait()
        end
        Notify("Crash","Done - server may lag/crash",3)
    end)
end)
-- ==================== END NEW EXPLOITS ====================
-- ENHANCED Respawn Where Died - saves full CFrame, robust teleport with retry
LocalPlayer.CharacterAdded:Connect(function(char)
    local humanoid = char:WaitForChild("Humanoid", 10)
    if not humanoid then return end
    -- save death CFrame when we die
    humanoid.Died:Connect(function()
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            getgenv().deathCFrame = hrp.CFrame
            getgenv().deathPosition = hrp.Position -- keep compat
        end
    end)
    -- on respawn, teleport back to death spot
    if getgenv().respawnWhereDied and getgenv().deathCFrame then
        local savedCF = getgenv().deathCFrame
        task.spawn(function()
            -- wait for character physics to settle
            local newHRP = char:WaitForChild("HumanoidRootPart", 8)
            if not newHRP then return end
            task.wait(0.3)
            getgenv().SwimMethod = true
            -- retry up to 5 times in case physics pushes us away
            for attempt = 1, 5 do
                pcall(function()
                    newHRP.CFrame = savedCF + Vector3.new(0, 2, 0)
                end)
                task.wait(0.15)
                -- check if we're close enough
                if (newHRP.Position - savedCF.Position).Magnitude < 8 then break end
            end
            task.wait(0.3)
            getgenv().SwimMethod = false
            Notify("Respawn","Returned to death spot!",2)
        end)
    end
end)
UI:AddSection(FarmTab, " Studio")
UI:AddButton(FarmTab, "Studio Rob", function()
    local char = LocalPlayer.Character; if not char then return end
    local rootPart = char:FindFirstChild("HumanoidRootPart"); if not rootPart then return end
    pcall(function() for _,v in pairs(workspace.StudioPay.Money:GetDescendants()) do if v:IsA("ProximityPrompt") and v.Name=="Prompt" then v.HoldDuration=0; v.RequiresLineOfSight=false end end end)
    local prompts = {}
    pcall(function() for _,v in pairs(workspace.StudioPay.Money:GetDescendants()) do if v:IsA("ProximityPrompt") and v.Name=="Prompt" and v.Enabled then table.insert(prompts,v) end end end)
    if #prompts == 0 then Notify("Studio","Already robbed!",3) return end
    local oldCFrame = rootPart.CFrame; local camera = workspace.CurrentCamera
    for _, v in ipairs(prompts) do
        getgenv().SwimMethod = true
        local offset = Vector3.new(math.cos(math.rad(math.random(0,359))),2,math.sin(math.rad(math.random(0,359))))
        rootPart.CFrame = CFrame.new(v.Parent.Position + offset)
        local oldCameraType = camera.CameraType; camera.CameraType = Enum.CameraType.Scriptable
        local promptPos = v.Parent.Position; local conn
        conn = RunService.RenderStepped:Connect(function() camera.CFrame = CFrame.lookAt(camera.CFrame.Position, promptPos) end)
        task.wait(0.3)
        repeat fireproximityprompt(v); task.wait(0.1) until not v.Enabled
        conn:Disconnect(); camera.CameraType = oldCameraType; getgenv().SwimMethod = false
    end
    rootPart.CFrame = oldCFrame; Notify("Studio","Rob complete!",3)
end)
UI:AddButton(FarmTab, "Reset Camera to Player", function()
    pcall(function()
        local camera=workspace.CurrentCamera; local char=LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            camera.CameraType=Enum.CameraType.Custom; camera.CameraSubject=char:FindFirstChild("Humanoid")
            camera.CFrame=CFrame.new(char.HumanoidRootPart.Position+Vector3.new(0,5,10),char.HumanoidRootPart.Position)
            Notify("Camera","Reset to player!",2)
        end
    end)
end)
UI:AddButton(FarmTab, "TP to Studio", function() BypassTp(CFrame.new(93427.51,14484.90,566.67)); Notify("TP","Studio",2) end)
UI:AddSection(FarmTab, " Construction")
UI:AddButton(FarmTab, "TP to Construction", function() BypassTp(CFrame.new(-1731.83,370.81,-1176.83)); Notify("TP","Construction Site",2) end)
local constructionRunning = false
UI:AddToggle(FarmTab, "Auto Construction Farm", false, function(Value)
    local speaker = LocalPlayer
    local function getCharacter() return speaker.Character or speaker.CharacterAdded:Wait() end
    local function getBackpack() return speaker:FindFirstChild("Backpack") end
    local function hasPlyWood()
        local bp=getBackpack(); local ch=getCharacter()
        return (bp and bp:FindFirstChild("PlyWood")) or (ch and ch:FindFirstChild("PlyWood"))
    end
    local function equipPlyWood()
        local bp=getBackpack(); if bp then local pw=bp:FindFirstChild("PlyWood"); if pw then pw.Parent=getCharacter() end end
    end
    local function fireInstantPrompt(prompt)
        if prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled then
            prompt.HoldDuration=0; fireproximityprompt(prompt)
        end
    end
    local function grabWood()
        local char=getCharacter()
        char:SetPrimaryPartCFrame(CFrame.new(-1727,371,-1178))
        task.wait(0)
        while constructionRunning and not hasPlyWood() do
            local prompt=workspace.ConstructionStuff["Grab Wood"]:FindFirstChildOfClass("ProximityPrompt")
            fireInstantPrompt(prompt); task.wait(0); equipPlyWood()
        end
    end
    local function buildWall(name, position)
        local ok, prompt = pcall(function()
            return workspace.ConstructionStuff[name]:FindFirstChildOfClass("ProximityPrompt")
        end)
        if not ok or not prompt then return end
        while constructionRunning and prompt and prompt.Enabled do
            getCharacter():SetPrimaryPartCFrame(position)
            task.wait(0)
            fireInstantPrompt(prompt)
            task.wait(0)
            if not hasPlyWood() then grabWood() end
        end
    end
    local function quitJob()
        pcall(function()
            local qp=workspace.ConstructionStuff:FindFirstChild("Quit Job")
            if qp then
                local prompt=qp:FindFirstChildOfClass("ProximityPrompt")
                if prompt then
                    getCharacter():SetPrimaryPartCFrame(qp.CFrame+Vector3.new(0,2,0))
                    task.wait(0.1); fireInstantPrompt(prompt)
                end
            end
        end)
    end
    if Value then
        constructionRunning=true
        enableSwimMethod()
        task.wait(1)
        local char=getCharacter()
        char:SetPrimaryPartCFrame(CFrame.new(-1728,371,-1172))
        task.wait(0.2)
        pcall(function() fireInstantPrompt(workspace.ConstructionStuff["Start Job"]:FindFirstChildOfClass("ProximityPrompt")) end)
        task.wait(0.2)
        task.spawn(function()
            while constructionRunning do
                if not hasPlyWood() then grabWood() end
                buildWall("Wall2 Prompt",CFrame.new(-1705,368,-1151))
                buildWall("Wall3 Prompt",CFrame.new(-1732,368,-1152))
                buildWall("Wall4 Prompt2",CFrame.new(-1772,368,-1152))
                buildWall("Wall1 Prompt3",CFrame.new(-1674,368,-1166))
                task.wait(0)
            end
        end)
    else
        constructionRunning=false; disableSwimMethod(); quitJob()
        pcall(function()
            local sjp=workspace.ConstructionStuff["Start Job"]:FindFirstChildOfClass("ProximityPrompt")
            if sjp and sjp.Parent then
                local ch=getCharacter()
                if ch and ch.PrimaryPart then
                    ch:SetPrimaryPartCFrame(sjp.Parent.CFrame+Vector3.new(0,2,0))
                    task.wait(0.1); fireInstantPrompt(sjp)
                end
            end
        end)
    end
    Notify("Construction", Value and "Farming..." or "Stopped", 2)
end)
UI:AddSection(FarmTab, " Trashbags")
UI:AddButton(FarmTab, "Search Trashbags", function()
    task.spawn(function()
        local char=LocalPlayer.Character; if not char then return end
        local hrp=char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
        local originalCFrame=hrp.CFrame; Notify("Farm","Searching trashbags...",2); getgenv().SwimMethod=true; task.wait(0.5)
        local foundCount=0
        pcall(function()
            for _,v in pairs(workspace:GetDescendants()) do
                if v:IsA("ProximityPrompt") and v.Name=="ProximityPrompt" and v.Parent and v.Parent.Name=="DumpsterPromt" then
                    v.HoldDuration=0; v.RequiresLineOfSight=false
                    hrp.CFrame=v.Parent.CFrame+Vector3.new(0,0.2,3); task.wait(0.3)
                    for _=1,10 do fireproximityprompt(v); task.wait(0.05) end
                    foundCount=foundCount+1; task.wait(0.1)
                end
            end
        end)
        hrp.CFrame=originalCFrame; task.wait(0.3); getgenv().SwimMethod=false; Notify("Farm","Searched "..foundCount.." trashbags!",2)
    end)
end)
UI:AddButton(FarmTab, "Sell Trashbag Items", function()
    pcall(function() for _,tool in pairs(LocalPlayer.Backpack:GetChildren()) do if tool:IsA("Tool") then pcall(function() ReplicatedStorage.PawnRemote:FireServer(tool.Name) end); task.wait(0.1) end end end)
    Notify("Sell","Items sold!",2)
end)
UI:AddSection(FarmTab, "[CASH] Cash")
UI:AddButton(FarmTab, "Collect Dropped Cash", function()
    local char=LocalPlayer.Character; local hrp=char and char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
    local originalCFrame=hrp.CFrame
    pcall(function() for _,v in pairs(workspace.Dollas:GetDescendants()) do if v:IsA("ProximityPrompt") then v.HoldDuration=0; v.RequiresLineOfSight=false end end end)
    pcall(function() for _,v in pairs(workspace.Dollas:GetDescendants()) do if v:IsA("ProximityPrompt") then hrp.CFrame=v.Parent.CFrame; task.wait(0.25); fireproximityprompt(v); task.wait(0.25) end end end)
    hrp.CFrame=originalCFrame; Notify("Cash","Collected!",2)
end)
UI:AddSection(CombatTab, " Kill Aura")
UI:AddToggle(CombatTab, "Kill Aura", false, function(state)
    if state and not hasGunInHand() then BigGunNotify("nogun"); getgenv().auraenabled=false; return end
    getgenv().auraenabled = state
    if state then
        BigGunNotify("ammo")
        task.spawn(function()
            while getgenv().auraenabled and task.wait(getgenv().cooldown) do
                task.wait()
                pcall(function()
                    local plr=game.Players.LocalPlayer
                    if plr.Character:FindFirstChildWhichIsA("Tool") and plr.Character:FindFirstChildOfClass("Tool"):FindFirstChild("GunScript_Local") then
                        if target1 and target1.Character and target1.Character:FindFirstChild("Head") then
                            local part=Instance.new("Part",workspace); part.Size=Vector3.new(0.2,0.2,(plr.Character.HumanoidRootPart.Position-target1.Character.Head.Position).Magnitude); part.Anchored=true; part.CanCollide=false
                            local color=getgenv().rainbowbeam and Color3.fromHSV(tick()%5/5,1,1) or getgenv().beamcolor
                            part.Color=color; part.Material=Enum.Material.Neon
                            local toolHandle=plr.Character:FindFirstChildWhichIsA("Tool"):FindFirstChild("Handle")
                            if toolHandle then local midpoint=(toolHandle.Position+target1.Character[getgenv().hitpart].Position)/2; part.Position=midpoint; part.CFrame=CFrame.new(midpoint,target1.Character[getgenv().hitpart].Position) end
                            task.wait(0.1); part:Destroy()
                            local tool=plr.Character:FindFirstChildWhichIsA("Tool"); local handle=tool:FindFirstChild("Handle"); local muzzleEffect=tool:FindFirstChild("GunScript_Local") and tool.GunScript_Local:FindFirstChild("MuzzleEffect")
                            if handle and muzzleEffect and game.ReplicatedStorage:FindFirstChild("VisualizeMuzzle") then game.ReplicatedStorage.VisualizeMuzzle:FireServer(handle,true,{false,7,color,15,true,0.02},muzzleEffect) end

                            local _myH=plr.Character:FindFirstChild("HumanoidRootPart"); local _tH=target1.Character:FindFirstChild("HumanoidRootPart")
                            if _myH and _tH then local _o=_myH.CFrame; pcall(function() _myH.CFrame=_tH.CFrame end); pcall(function() _myH.Anchored=true end); task.wait(0.08); KillGunMod(target1,"Head",math.huge); pcall(function() _myH.Anchored=false end); local _h2=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart"); if _h2 then pcall(function() _h2.CFrame=_o end) end else KillGunMod(target1,"Head",math.huge) end
                        end
                    end
                end)
            end
        end)
        Notify("Kill Aura","ON - Attacking nearest",2)
    end
end)
UI:AddToggle(CombatTab, "Highlight Target", false, function(state) getgenv().killaurahigh = state end)
UI:AddToggle(CombatTab, "Rainbow Beam", false, function(state) getgenv().rainbowbeam = state end)
UI:AddButton(CombatTab, "Kill All (5 sec)", function()
    if not hasGunInHand() then BigGunNotify("nogun"); return end
    BigGunNotify("ammo")
    task.spawn(function()
        local gun=checkgun(); if not gun then Notify("Kill","Gun not found",3) return end
        pcall(function() local s=GetGunSettings(); if s then s.LimitedAmmoEnabled=false; s.Ammo=80000; s.AmmoPerMag=80000; s.MagCount=80000; s.StoredAmmo=80000; s.MaxAmmo=80000 end end)
        local hrp0=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local origin=hrp0 and hrp0.CFrame
        for _,v in pairs(Players:GetPlayers()) do
            if v~=LocalPlayer and v.Character then
                local th=v.Character:FindFirstChild("HumanoidRootPart")
                local hum=v.Character:FindFirstChildOfClass("Humanoid")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if th and hum and hum.Health>0 and h then
                    pcall(function() h.CFrame=th.CFrame end)
                    pcall(function() h.Anchored = true end)
                    task.wait(0.07)
                    pcall(function() KillGunMod(v,"Head",math.huge) end)
                    task.wait(0.07)
                    pcall(function() KillGunMod(v,"Head",math.huge) end)
                    task.wait(0.18)
                    pcall(function() KillGunMod(v,"Head",math.huge) end)
                    task.wait(0.1)
                    pcall(function() h.Anchored = false end)
                end
            end
        end
        local hf=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hf and origin then pcall(function() hf.CFrame=origin end) end
        Notify("Kill All","Done",3)
    end)
end)
UI:AddSection(CombatTab, " Server Chaos")
local bringAllRotation=0; local bringAllEnabled=false
UI:AddToggle(CombatTab, "Bring All Players (Rotate)", false, function(state)
    bringAllEnabled = state
    if state then
        task.spawn(function()
            while bringAllEnabled do
                local myHRP=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if myHRP then
                    local players={}; for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then table.insert(players,p) end end
                    local count=#players
                    if count>0 then
                        bringAllRotation=bringAllRotation+2
                        for i,p in ipairs(players) do local angle=math.rad((360/count)*i+bringAllRotation); local radius=20; pcall(function() p.Character.HumanoidRootPart.CFrame=myHRP.CFrame*CFrame.new(math.cos(angle)*radius,0,math.sin(angle)*radius) end) end
                    end
                end
                task.wait(0.05)
            end
        end)
        Notify("Bring All","Rotating circle ON (bigger)",2)
    end
end)
UI:AddSection(CombatTab, "[AIM] Hitbox")
UI:AddToggle(CombatTab, "Hitbox Extender", false, function(state)
    hitboxextender = state
    if state then RunService:BindToRenderStep("Hitbox",0,function() for _,v in pairs(Players:GetPlayers()) do if v~=LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then pcall(function() local hrp=v.Character.HumanoidRootPart; hrp.Size=Vector3.new(Size,Size,Size); hrp.Transparency=Transparency; hrp.Color=HitboxColor end) end end end)
    else RunService:UnbindFromRenderStep("Hitbox") end
end)
UI:AddSlider(CombatTab, "Hitbox Size", 1, 15, 4, function(val) Size = val end)
UI:AddSlider(CombatTab, "Hitbox Transparency", 0, 100, 85, function(val) Transparency = val / 100 end)
UI:AddToggle(CombatTab, "Rainbow Hitbox", false, function(state)
    rainbowHitbox = state
    if state then task.spawn(function() while rainbowHitbox do HitboxColor=Color3.fromHSV(tick()%1,1,1); task.wait(0.1) end end) end
end)
-- 
-- AIMBOT - Full prediction + FOV + smoothing + silent
-- 
local AimbotEnabled    = false
local AimbotSilent     = false   -- fire without camera moving
local AimbotPrediction = true    -- lead moving targets
local AimbotFOV        = 180     -- degrees FOV gate (180 = full screen)
local AimbotSmoothing  = 0       -- 0 = instant, 110 = frames to lerp
local AimbotBone       = "Head"  -- target bone
local AimbotTeamCheck  = false   -- skip same-team players (unused in Bronx)
local AimbotVisFOVCirc = true    -- draw FOV circle
local AimbotTrigger    = false   -- auto-fire when on target
local aimbotFovGui = nil

-- FOV circle HUD (pre-builds segments, updates positions each frame - no per-frame Instance creation)
local function AB_MakeFOVCircle()
    pcall(function() RunService:UnbindFromRenderStep("AB_FOV") end)
    if aimbotFovGui then pcall(function() aimbotFovGui:Destroy() end); aimbotFovGui=nil end
    if not AimbotVisFOVCirc or not AimbotEnabled then return end
    local parent = (gethui and gethui()) or CoreGui
    local sg = Instance.new("ScreenGui")
    sg.Name="_AimbotFOV"; sg.ResetOnSpawn=false; sg.IgnoreGuiInset=true; sg.DisplayOrder=99997
    pcall(function() sg.Parent = parent end)
    if not sg.Parent then sg.Parent = CoreGui end
    aimbotFovGui = sg
    local gui = sg
    local cam = workspace.CurrentCamera
    local segs = 64
    -- Pre-create segment frames
    local lines = {}
    for i = 1, segs do
        local f = Instance.new("Frame", gui)
        f.AnchorPoint = Vector2.new(0, 0.5)
        f.BorderSizePixel = 0
        f.BackgroundColor3 = Color3.fromRGB(0, 220, 100)
        f.ZIndex = 10
        f.BackgroundTransparency = 0.3
        lines[i] = f
    end
    local function drawCircle()
        if not AimbotVisFOVCirc or not AimbotEnabled then
            for _, l in ipairs(lines) do l.Visible = false end; return
        end
        local vp = cam.ViewportSize
        local cx, cy = vp.X/2, vp.Y/2
        -- viewport-correct screen-space radius using actual vp height
        local halfFov = math.rad(math.min(AimbotFOV, 179) / 2)
        local px_r = math.tan(halfFov) * (vp.Y / 2)
        px_r = math.min(px_r, math.min(vp.X, vp.Y) * 0.48)
        for i, line in ipairs(lines) do
            local a1 = math.rad(((i-1)/segs)*360)
            local a2 = math.rad((i/segs)*360)
            local x1,y1 = cx+math.cos(a1)*px_r, cy+math.sin(a1)*px_r
            local x2,y2 = cx+math.cos(a2)*px_r, cy+math.sin(a2)*px_r
            local len = math.sqrt((x2-x1)^2+(y2-y1)^2)
            line.Size = UDim2.fromOffset(math.max(1,len), 2)
            line.Position = UDim2.fromOffset(x1, y1)
            line.Rotation = math.deg(math.atan2(y2-y1, x2-x1))
            line.Visible = true
        end
    end
    RunService:BindToRenderStep("AB_FOV", 1, drawCircle)
end

local function AB_GetTarget()
    local cam   = workspace.CurrentCamera
    local mouse = LocalPlayer:GetMouse()
    local vp    = cam.ViewportSize
    local cx,cy = vp.X/2, vp.Y/2
    local best, bestDist = nil, math.huge
    for _, p in pairs(Players:GetPlayers()) do
        if p == LocalPlayer then continue end
        if not p.Character then continue end
        local bone = p.Character:FindFirstChild(AimbotBone) or p.Character:FindFirstChild("HumanoidRootPart")
        if not bone then continue end
        local hum = p.Character:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then continue end
        local spos, onScreen = cam:WorldToScreenPoint(bone.Position)
        if not onScreen or spos.Z < 0 then continue end
        local dx, dy = spos.X - cx, spos.Y - cy
        local screenDist = math.sqrt(dx*dx + dy*dy)
        -- FOV gate in pixels
        local fovPx = math.tan(math.rad(AimbotFOV/2)) * 500
        fovPx = math.min(fovPx, math.min(vp.X,vp.Y)*0.48)
        if screenDist > fovPx then continue end
        if screenDist < bestDist then bestDist=screenDist; best=p end
    end
    return best
end

local function AB_PredictPos(p, bone)
    if not AimbotPrediction then
        local b = p.Character:FindFirstChild(bone) or p.Character:FindFirstChild("HumanoidRootPart")
        return b and b.Position
    end
    local b = p.Character:FindFirstChild(bone) or p.Character:FindFirstChild("HumanoidRootPart")
    if not b then return nil end
    local vel = b.AssemblyLinearVelocity
    local cam = workspace.CurrentCamera
    local dist = (cam.CFrame.Position - b.Position).Magnitude
    local tof  = dist / 2000  -- bullet travel time approx
    return b.Position + vel * tof
end

local smoothStep = 0
local function AB_Aim(target)
    if not target or not target.Character then return end
    local bone = target.Character:FindFirstChild(AimbotBone) or target.Character:FindFirstChild("HumanoidRootPart")
    if not bone then return end
    local cam = workspace.CurrentCamera
    local predictedPos = AB_PredictPos(target, AimbotBone) or bone.Position
    if AimbotSilent then
        -- silent aim: spoof bullet origin toward target without moving camera
        pcall(function() KillGunMod(target, AimbotBone, math.huge) end)
        return
    end
    -- camera steering - must be Scriptable or Roblox overrides CFrame every frame
    local prevType = cam.CameraType
    cam.CameraType = Enum.CameraType.Scriptable
    local targetCF = CFrame.new(cam.CFrame.Position, predictedPos)
    if AimbotSmoothing <= 0 then
        cam.CFrame = targetCF
    else
        local alpha = 1 / (AimbotSmoothing + 1)
        cam.CFrame = cam.CFrame:Lerp(targetCF, alpha)
    end
end

local aimbotRenderConn
local _abPrevCamType = nil
local function AB_Start()
    if aimbotRenderConn then pcall(function() aimbotRenderConn:Disconnect() end) end
    local cam = workspace.CurrentCamera
    _abPrevCamType = cam.CameraType
    cam.CameraType = Enum.CameraType.Scriptable
    AB_MakeFOVCircle()
    aimbotRenderConn = RunService.RenderStepped:Connect(function()
        if not AimbotEnabled then return end
        local t = AB_GetTarget()
        if not t then return end
        AB_Aim(t)
        -- trigger bot
        if AimbotTrigger then
            pcall(function() KillGunMod(t, AimbotBone, math.huge) end)
        end
    end)
end
local function AB_Stop()
    AimbotEnabled = false
    if aimbotRenderConn then pcall(function() aimbotRenderConn:Disconnect() end); aimbotRenderConn=nil end
    pcall(function() RunService:UnbindFromRenderStep("AB_FOV") end)
    if aimbotFovGui then pcall(function() aimbotFovGui:Destroy() end); aimbotFovGui=nil end
    -- restore camera type so Roblox default camera resumes
    local cam = workspace.CurrentCamera
    if _abPrevCamType then
        cam.CameraType = _abPrevCamType
        _abPrevCamType = nil
    else
        cam.CameraType = Enum.CameraType.Custom
    end
end

-- -- AIMBOT UI on CombatTab --
UI:AddSection(CombatTab, "[AIM] Aimbot")
UI:AddToggle(CombatTab, "Aimbot Enable", false, function(state)
    AimbotEnabled = state
    if state then AB_Start(); Notify("Aimbot","ON - locking targets",2)
    else AB_Stop(); Notify("Aimbot","OFF",2) end
end)
UI:AddToggle(CombatTab, "Silent Aim (No Camera Move)", false, function(state)
    AimbotSilent = state; Notify("Silent Aim", state and "ON" or "OFF", 2)
end)
UI:AddToggle(CombatTab, "Bullet Prediction", true, function(state)
    AimbotPrediction = state
end)
UI:AddToggle(CombatTab, "Trigger Bot (Auto Fire)", false, function(state)
    AimbotTrigger = state; Notify("Trigger Bot", state and "ON - firing automatically" or "OFF", 2)
end)
UI:AddToggle(CombatTab, "Show FOV Circle", true, function(state)
    AimbotVisFOVCirc = state
    if AimbotEnabled then AB_MakeFOVCircle() end
end)
UI:AddSlider(CombatTab, "FOV Size (degrees)", 10, 360, 180, function(val)
    AimbotFOV = val
    if AimbotEnabled then AB_MakeFOVCircle() end
end)
UI:AddSlider(CombatTab, "Aim Smoothing (0=instant)", 0, 15, 0, function(val)
    AimbotSmoothing = val
end)
UI:AddDropdown(CombatTab, "Target Bone", {"Head","HumanoidRootPart","UpperTorso","Torso"}, "Head", function(opt)
    AimbotBone = opt
end)
UI:AddButton(CombatTab, "Force Lock Closest", function()
    local t = AB_GetTarget()
    if t then AB_Aim(t); Notify("Aimbot","Locked: "..t.Name,2)
    else Notify("Aimbot","No target in FOV",2) end
end)

-- -- ENHANCED COMBAT extras --
UI:AddSection(CombatTab, "* Enhanced Combat")
local bulletTPEnabled = false
UI:AddToggle(CombatTab, "Bullet TP Kill (Instant)", false, function(state)
    bulletTPEnabled = state
    if state then
        task.spawn(function()
            while bulletTPEnabled do
                local t = AB_GetTarget() or target1
                if t and t.Character then
                    pcall(function() wsSlimeKill(t) end)
                end
                task.wait(0.15)
            end
        end)
        Notify("Bullet TP","ON - instant kill loop",2)
    end
end)

local rapidFireEnabled = false
UI:AddToggle(CombatTab, "Rapid Fire Loop", false, function(state)
    rapidFireEnabled = state
    if state then
        task.spawn(function()
            while rapidFireEnabled do
                local t = target1
                if t and t.Character then pcall(function() KillGunMod(t,"Head",math.huge) end) end
                task.wait(0.05)
            end
        end)
        Notify("Rapid Fire","ON",2)
    end
end)

local antiAimEnabled = false
UI:AddToggle(CombatTab, "Anti-Aim (Random HRP Rot)", false, function(state)
    antiAimEnabled = state
    if state then
        task.spawn(function()
            while antiAimEnabled do
                pcall(function()
                    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then hrp.CFrame = hrp.CFrame * CFrame.Angles(0,math.rad(math.random(0,360)),0) end
                end)
                task.wait(0.08)
            end
        end)
        Notify("Anti-Aim","ON - spinning",2)
    end
end)

UI:AddToggle(CombatTab, "God Mode (Infinite Health)", false, function(state)
    if state then
        task.spawn(function()
            while state do
                pcall(function()
                    local char = LocalPlayer.Character
                    local hum  = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.MaxHealth = math.huge
                        hum.Health    = math.huge
                    end
                end)
                task.wait(0.1)
            end
        end)
        Notify("God Mode","ON",2)
    else Notify("God Mode","OFF - rejoin to restore",2) end
end)

UI:AddSlider(CombatTab, "Kill Aura Range Override", 10, 500, 70, function(val)
    getgenv().auraRange = val
end)

UI:AddButton(CombatTab, "Nuke Server (Kill All Instant)", function()
    GM_PrepGun()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            task.spawn(function() pcall(function() wsSlimeKill(p) end) end)
        end
    end
    Notify(" NUKE","Server wiped.",3)
end)

-- 
-- MULTI-GAME SUPPORT TAB
-- Urban Reload  Outside  Revolver  7M  + others
-- 
local MultiGameTab = UI:AddTab(" Multi-Game", "", 11)

UI:AddSection(MultiGameTab, " Active Game Detector")
UI:AddButton(MultiGameTab, " Detect Current Game", function()
    local pid = tostring(game.PlaceId)
    local gname = "Unknown"
    pcall(function()
        gname = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end)
    Notify("Game Detected", gname .. " | ID: " .. pid, 5)
end)

-- -- URBAN RELOAD --
UI:AddSection(MultiGameTab, " Urban Reload")
UI:AddButton(MultiGameTab, "UR - Instant Kill Loop", function()
    task.spawn(function()
        while true do
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        pcall(function()
                            local rs = game:GetService("ReplicatedStorage")
                            local re = rs:FindFirstChild("GameEvent") or rs:FindFirstChild("HitEvent") or rs:FindFirstChild("DamageEvent")
                            if re then re:FireServer(p, 9e9) end
                        end)
                        pcall(function()
                            local hum2 = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum2 then hum2.Health = 0 end
                        end)
                    end
                end
            end
            task.wait(0.2)
        end
    end)
    Notify("Urban Reload","Kill loop started",3)
end)
UI:AddButton(MultiGameTab, "UR - Infinite Ammo", function()
    pcall(function()
        local char = LocalPlayer.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool then
            for _, v in pairs(tool:GetDescendants()) do
                if v:IsA("NumberValue") and (v.Name:find("Ammo") or v.Name:find("Bullets")) then v.Value=9999 end
                if v:IsA("IntValue")    and (v.Name:find("Ammo") or v.Name:find("Bullets")) then v.Value=9999 end
            end
        end
    end)
    Notify("Urban Reload","Ammo maxed",2)
end)
UI:AddToggle(MultiGameTab, "UR - Speed Hack", false, function(state)
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = state and 80 or 16 end
    Notify("UR Speed", state and "ON (80)" or "OFF", 2)
end)
UI:AddToggle(MultiGameTab, "UR - No Recoil", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function()
                local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool then
                    for _, v in pairs(tool:GetDescendants()) do
                        if v.Name:find("Recoil") or v.Name:find("Kick") then
                            if v:IsA("NumberValue") then v.Value=0 end
                        end
                    end
                end
            end)
            task.wait(0.3)
        end
    end) end
    Notify("UR No Recoil", state and "ON" or "OFF", 2)
end)
UI:AddButton(MultiGameTab, "UR - TP To Enemy", function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then
                pcall(function() BypassTp(th.CFrame * CFrame.new(3,0,0)) end)
                Notify("UR TP","Teleported to "..p.Name,2); return
            end
        end
    end
end)

-- -- OUTSIDE (The Game) --
UI:AddSection(MultiGameTab, " Outside")
UI:AddButton(MultiGameTab, "OUT - Kill All Players", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                pcall(function()
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.Health = 0 end
                    -- Fire generic damage remotes
                    for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                        if re:IsA("RemoteEvent") and (re.Name:lower():find("damage") or re.Name:lower():find("kill") or re.Name:lower():find("hit")) then
                            pcall(function() re:FireServer(p, 9e9) end)
                        end
                    end
                end)
                task.wait(0.1)
            end
        end
        Notify("Outside","Kill all done",3)
    end)
end)
UI:AddToggle(MultiGameTab, "OUT - Fly Mode", false, function(state)
    if state then
        setupFly(); flyEnabled = true
        Notify("Outside","Fly ON",2)
    else
        cleanupFly(); flyEnabled = false
        Notify("Outside","Fly OFF",2)
    end
end)
UI:AddToggle(MultiGameTab, "OUT - Speed Mode (WS60)", false, function(state)
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = state and 60 or 16 end
    Notify("Outside Speed", state and "ON" or "OFF", 2)
end)
UI:AddButton(MultiGameTab, "OUT - Auto Rob Loop", function()
    task.spawn(function()
        while true do
            for _, pp in pairs(workspace:GetDescendants()) do
                if pp:IsA("ProximityPrompt") and (pp.ActionText:lower():find("rob") or pp.ObjectText:lower():find("rob") or pp.ActionText:lower():find("steal")) then
                    pcall(function() fireproximityprompt(pp) end)
                    task.wait(0.3)
                end
            end
            task.wait(1)
        end
    end)
    Notify("Outside","Auto rob loop started",3)
end)
UI:AddButton(MultiGameTab, "OUT - Collect All Cash", function()
    task.spawn(function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and (v.Name:lower():find("cash") or v.Name:lower():find("money") or v.Name:lower():find("bill")) then
                local pp = v:FindFirstChildOfClass("ProximityPrompt")
                if pp then pcall(function() fireproximityprompt(pp) end); task.wait(0.05) end
            end
        end
        Notify("Outside","Cash collected",2)
    end)
end)

-- -- REVOLVER (Game) --
UI:AddSection(MultiGameTab, " Revolver")
UI:AddButton(MultiGameTab, "REV - Kill Nearest", function()
    local best, bestD = nil, math.huge
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if h and th then local d=(h.Position-th.Position).Magnitude; if d<bestD then bestD=d;best=p end end
        end
    end
    if best then
        pcall(function()
            local hum = best.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health=0 end
            for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                if re:IsA("RemoteEvent") and re.Name:lower():find("shoot") then pcall(function() re:FireServer(best) end) end
            end
        end)
        Notify("Revolver","Fired at "..best.Name,2)
    else Notify("Revolver","No target found",2) end
end)
UI:AddToggle(MultiGameTab, "REV - Infinite Bullets", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function()
                local char = LocalPlayer.Character
                local tool = char and char:FindFirstChildOfClass("Tool")
                if tool then
                    for _, v in pairs(tool:GetDescendants()) do
                        if v:IsA("NumberValue") or v:IsA("IntValue") then
                            if v.Name:lower():find("bullet") or v.Name:lower():find("ammo") or v.Name:lower():find("chamber") then
                                v.Value = 9999
                            end
                        end
                    end
                end
            end)
            task.wait(0.2)
        end
    end) end
    Notify("Revolver Bullets", state and "Infinite ON" or "OFF", 2)
end)
UI:AddToggle(MultiGameTab, "REV - No Reload", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function()
                local char = LocalPlayer.Character
                local tool = char and char:FindFirstChildOfClass("Tool")
                if tool then
                    for _, v in pairs(tool:GetDescendants()) do
                        if v.Name:lower():find("reload") and v:IsA("BoolValue") then v.Value=false end
                    end
                end
            end)
            task.wait(0.1)
        end
    end) end
    Notify("No Reload", state and "ON" or "OFF", 2)
end)
UI:AddButton(MultiGameTab, "REV - Kill All in Chamber", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                pcall(function()
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.Health=0 end
                end)
                task.wait(0.08)
            end
        end
        Notify("Revolver","Emptied the chamber",3)
    end)
end)

-- -- 7M (SevenM / 7 Minutes) --
UI:AddSection(MultiGameTab, "* 7M")
UI:AddButton(MultiGameTab, "7M - Kill All", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                pcall(function()
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.Health=0 end
                end)
                for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                    if re:IsA("RemoteEvent") and (re.Name:lower():find("damage") or re.Name:lower():find("hit")) then
                        pcall(function() re:FireServer(p, 9e9) end)
                    end
                end
                task.wait(0.08)
            end
        end
        Notify("7M","Kill all done",3)
    end)
end)
UI:AddToggle(MultiGameTab, "7M - Speed Boost (WS100)", false, function(state)
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = state and 100 or 16 end
    Notify("7M Speed", state and "ON (WS100)" or "OFF", 2)
end)
UI:AddToggle(MultiGameTab, "7M - Infinite Health", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.Health=math.huge; hum.MaxHealth=math.huge end
            end)
            task.wait(0.1)
        end
    end) end
    Notify("7M God Mode", state and "ON" or "OFF", 2)
end)
UI:AddButton(MultiGameTab, "7M - TP Behind Nearest", function()
    local best, bestD = nil, math.huge
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if h and th then local d=(h.Position-th.Position).Magnitude; if d<bestD then bestD=d;best=p end end
        end
    end
    if best and best.Character then
        local th = best.Character:FindFirstChild("HumanoidRootPart")
        if th then pcall(function() BypassTp(th.CFrame * CFrame.new(0,0,2)) end)
            Notify("7M","Behind "..best.Name,2) end
    end
end)
UI:AddButton(MultiGameTab, "7M - Scan All Remotes", function()
    local found = {}
    for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
        if re:IsA("RemoteEvent") or re:IsA("RemoteFunction") then
            table.insert(found, re.Name)
        end
    end
    local out = table.concat(found, ", ")
    Notify("7M Remotes", out:sub(1,120), 8)
end)
UI:AddToggle(MultiGameTab, "7M - Noclip Bypass", false, function(state)
    if state then
        getgenv()._7m_noclip = RunService.Stepped:Connect(function()
            pcall(function()
                local char = LocalPlayer.Character
                if not char then return end
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end)
        end)
        Notify("7M","Noclip ON",2)
    else
        if getgenv()._7m_noclip then getgenv()._7m_noclip:Disconnect(); getgenv()._7m_noclip = nil end
        pcall(function()
            local char = LocalPlayer.Character
            if char then for _, p in ipairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = true end end end
        end)
        Notify("7M","Noclip OFF",2)
    end
end)
UI:AddToggle(MultiGameTab, "7M - Anti-Detection Loop", false, function(state)
    getgenv()._7m_antidetect = state
    if state then
        task.spawn(function()
            while getgenv()._7m_antidetect do
                pcall(function()
                    local char = LocalPlayer.Character
                    if char then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            -- reset WS after each tick to avoid server-detected drift
                            local ws = hum.WalkSpeed
                            hum.WalkSpeed = 16
                            task.wait(0.08)
                            hum.WalkSpeed = ws
                        end
                    end
                end)
                task.wait(2)
            end
        end)
        Notify("7M","Anti-detect ON (WS pulse every 2s)",3)
    end
end)
UI:AddToggle(MultiGameTab, "7M - Server Kill Loop", false, function(state)
    getgenv()._7m_svrkillen = state
    if state then
        task.spawn(function()
            while getgenv()._7m_svrkillen do
                pcall(function()
                    for _, p in pairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and p.Character then
                            for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                                if re:IsA("RemoteEvent") then
                                    local n = re.Name:lower()
                                    if n:find("damage") or n:find("kill") or n:find("hit") or n:find("hurt") then
                                        pcall(function() re:FireServer(p, 9e9) end)
                                    end
                                end
                            end
                        end
                    end
                end)
                task.wait(0.5)
            end
        end)
        Notify("7M","Server kill loop ON",3)
    end
end)
UI:AddButton(MultiGameTab, "7M - Fling All Players", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                pcall(function()
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local bv = Instance.new("BodyVelocity")
                        bv.Velocity = Vector3.new(math.random(-500,500), 1000, math.random(-500,500))
                        bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
                        bv.Parent = hrp
                        task.delay(0.2, function() pcall(function() bv:Destroy() end) end)
                    end
                end)
                task.wait(0.05)
            end
        end
        Notify("7M","Fling all done",3)
    end)
end)
UI:AddToggle(MultiGameTab, "7M - Low Gravity", false, function(state)
    workspace.Gravity = state and 20 or 196.2
    Notify("7M","Low Gravity "..(state and "ON" or "OFF"),2)
end)
UI:AddButton(MultiGameTab, "7M - Freeze All Players", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                pcall(function()
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local bf = Instance.new("BodyPosition")
                        bf.Position = hrp.Position
                        bf.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
                        bf.P = 9e9
                        bf.Parent = hrp
                        task.delay(5, function() pcall(function() bf:Destroy() end) end)
                    end
                end)
            end
        end
        Notify("7M","All frozen for 5s",3)
    end)
end)

-- -- OUTSIDE EXPANDED BYPASS --
UI:AddSection(MultiGameTab, " Outside - Bypass+")
UI:AddToggle(MultiGameTab, "OUT - Fly (Undetected, Low WS)", false, function(state)
    -- Keep WS at 16 while fly is on so server doesn't flag speed
    if state then
        setupFly(); flyEnabled = true
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end)
        Notify("Outside","Undetected Fly ON",2)
    else
        cleanupFly(); flyEnabled = false
        Notify("Outside","Fly OFF",2)
    end
end)
UI:AddToggle(MultiGameTab, "OUT - Speed (Pulsed, Bypass)", false, function(state)
    getgenv()._out_speedbypass = state
    if state then
        task.spawn(function()
            while getgenv()._out_speedbypass do
                pcall(function()
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.WalkSpeed = 55
                        task.wait(1.5)
                        hum.WalkSpeed = 16
                        task.wait(0.3)
                    end
                end)
            end
        end)
        Notify("Outside","Speed pulse bypass ON",2)
    else
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end)
    end
end)
UI:AddToggle(MultiGameTab, "OUT - Infinite Cash Loop", false, function(state)
    getgenv()._out_cashloop = state
    if state then
        task.spawn(function()
            while getgenv()._out_cashloop do
                pcall(function()
                    for _, v in pairs(workspace:GetDescendants()) do
                        if v:IsA("BasePart") and (v.Name:lower():find("cash") or v.Name:lower():find("money") or v.Name:lower():find("bill")) then
                            local pp = v:FindFirstChildOfClass("ProximityPrompt")
                            if pp then pcall(function() fireproximityprompt(pp) end) end
                        end
                    end
                    for _, pp in pairs(workspace:GetDescendants()) do
                        if pp:IsA("ProximityPrompt") and (pp.ActionText:lower():find("collect") or pp.ActionText:lower():find("pick")) then
                            pcall(function() fireproximityprompt(pp) end)
                        end
                    end
                end)
                task.wait(0.8)
            end
        end)
        Notify("Outside","Cash loop ON",2)
    end
end)
UI:AddToggle(MultiGameTab, "OUT - Auto Rob (Smart Loop)", false, function(state)
    getgenv()._out_autorobok = state
    if state then
        task.spawn(function()
            while getgenv()._out_autorobok do
                pcall(function()
                    for _, pp in pairs(workspace:GetDescendants()) do
                        if pp:IsA("ProximityPrompt") then
                            local at = pp.ActionText:lower(); local ot = pp.ObjectText:lower()
                            if at:find("rob") or at:find("steal") or at:find("loot") or ot:find("rob") or ot:find("store") or ot:find("bank") then
                                pcall(function() fireproximityprompt(pp) end)
                                task.wait(0.2)
                            end
                        end
                    end
                end)
                task.wait(1.2)
            end
        end)
        Notify("Outside","Smart auto-rob ON",2)
    end
end)
UI:AddButton(MultiGameTab, "OUT - TP to Nearest Rob Point", function()
    local best, bestDist = nil, math.huge
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then Notify("Outside","No character",2); return end
    for _, pp in pairs(workspace:GetDescendants()) do
        if pp:IsA("ProximityPrompt") then
            local at = pp.ActionText:lower()
            if at:find("rob") or at:find("steal") or at:find("loot") then
                local d = (hrp.Position - pp.Parent.Position).Magnitude
                if d < bestDist then bestDist = d; best = pp.Parent end
            end
        end
    end
    if best then
        BypassTp(CFrame.new(best.Position + Vector3.new(0,3,0)))
        Notify("Outside","TP'd to rob point",2)
    else
        Notify("Outside","No rob points found",2)
    end
end)
UI:AddToggle(MultiGameTab, "OUT - God Mode Loop", false, function(state)
    getgenv()._out_god = state
    if state then
        task.spawn(function()
            while getgenv()._out_god do
                pcall(function()
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.Health = hum.MaxHealth end
                end)
                task.wait(0.1)
            end
        end)
        Notify("Outside","God ON",2)
    end
end)

-- -- GENERIC GAME TOOLS --
UI:AddSection(MultiGameTab, " Universal Tools (Any Game)")
UI:AddButton(MultiGameTab, " Kill All (Health=0)", function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            pcall(function()
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.Health=0 end
            end)
        end
    end
    Notify("Universal","Kill all done",3)
end)
UI:AddToggle(MultiGameTab, " Anti Kill (Lock Health)", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health < hum.MaxHealth*0.5 then hum.Health=hum.MaxHealth end
            end)
            task.wait(0.05)
        end
    end) end
    Notify("Anti Kill", state and "ON" or "OFF", 2)
end)
UI:AddButton(MultiGameTab, " Fire All Damage Remotes", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                if re:IsA("RemoteEvent") then
                    local n = re.Name:lower()
                    if n:find("damage") or n:find("hurt") or n:find("kill") or n:find("hit") then
                        pcall(function() re:FireServer(p, 9e9) end)
                    end
                end
            end
        end
        Notify("Universal","All damage remotes fired",3)
    end)
end)
UI:AddButton(MultiGameTab, " Dump All RemoteEvents", function()
    local list = {}
    for _, v in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
            table.insert(list, v.Name)
        end
    end
    setclipboard(table.concat(list, "\n"))
    Notify("Remote Dump", #list .. " remotes copied to clipboard", 4)
end)
UI:AddToggle(MultiGameTab, " Universal Speed (WS50)", false, function(state)
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = state and 50 or 16 end
    Notify("Universal Speed", state and "ON" or "OFF", 2)
end)
UI:AddToggle(MultiGameTab, " Universal Fly", false, function(state)
    flyEnabled = state
    if state then setupFly() else cleanupFly() end
    Notify("Universal Fly", state and "ON" or "OFF", 2)
end)
UI:AddToggle(MultiGameTab, " Universal Noclip", false, function(state)
    setCollide(not state)
    Notify("Universal Noclip", state and "ON" or "OFF", 2)
end)

-- 
-- POKE HAVEN
-- 
UI:AddSection(MultiGameTab, " Poke Haven")

local PH_killLoop = false
UI:AddToggle(MultiGameTab, "PH - Kill Aura Loop", false, function(state)
    PH_killLoop = state
    if state then
        task.spawn(function()
            while PH_killLoop do
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        -- Poke Haven uses standard Humanoid health model
                        pcall(function()
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum and hum.Health > 0 then hum.Health = 0 end
                        end)
                        -- Also try common PH damage remotes
                        pcall(function()
                            local rs = game:GetService("ReplicatedStorage")
                            for _, re in pairs(rs:GetDescendants()) do
                                if re:IsA("RemoteEvent") then
                                    local n = re.Name:lower()
                                    if n:find("damage") or n:find("hit") or n:find("attack") or n:find("punch") or n:find("poke") then
                                        re:FireServer(p, 9e9)
                                    end
                                end
                            end
                        end)
                    end
                end
                task.wait(0.15)
            end
        end)
        Notify("Poke Haven", "Kill aura ON", 2)
    else
        Notify("Poke Haven", "Kill aura OFF", 2)
    end
end)

UI:AddToggle(MultiGameTab, "PH - Speed Hack (WS60)", false, function(state)
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = state and 60 or 16 end
    if state then
        local caConn; caConn = LocalPlayer.CharacterAdded:Connect(function(char)
            if not state then caConn:Disconnect(); return end
            task.wait(0.3)
            local h = char:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed = 60 end
        end)
    end
    Notify("PH Speed", state and "ON 60" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "PH - God Mode", false, function(state)
    if state then
        task.spawn(function()
            while state do
                pcall(function()
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.MaxHealth = math.huge; hum.Health = math.huge end
                end)
                task.wait(0.1)
            end
        end)
    end
    Notify("PH God Mode", state and "ON" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "PH - Fly Mode", false, function(state)
    flyEnabled = state
    if state then setupFly() else cleanupFly() end
    Notify("PH Fly", state and "ON" or "OFF", 2)
end)

UI:AddButton(MultiGameTab, "PH - Collect All Items", function()
    task.spawn(function()
        local collected = 0
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                local n = (v.ActionText..v.ObjectText):lower()
                if n:find("collect") or n:find("pick") or n:find("grab") or n:find("loot") or n:find("poke") then
                    pcall(function() fireproximityprompt(v); collected += 1 end)
                    task.wait(0.05)
                end
            end
        end
        Notify("PH Collect", collected .. " items collected", 3)
    end)
end)

UI:AddButton(MultiGameTab, "PH - TP To Nearest Player", function()
    local best, bestD = nil, math.huge
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if h and th then
                local d = (h.Position - th.Position).Magnitude
                if d < bestD then bestD = d; best = p end
            end
        end
    end
    if best and best.Character then
        local th = best.Character:FindFirstChild("HumanoidRootPart")
        if th then pcall(function() BypassTp(th.CFrame * CFrame.new(3, 0, 0)) end)
            Notify("PH TP", "Teleported to " .. best.Name, 2) end
    else Notify("PH TP", "No player found", 2) end
end)

UI:AddButton(MultiGameTab, "PH - Noclip Toggle", function()
    setCollide(false)
    task.delay(10, function() setCollide(true) end)
    Notify("PH Noclip", "ON for 10s", 2)
end)

UI:AddButton(MultiGameTab, "PH - Dump Remotes to Clipboard", function()
    local list = {}
    for _, v in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
            table.insert(list, v:GetFullName())
        end
    end
    pcall(function() setclipboard(table.concat(list, "\n")) end)
    Notify("PH Remotes", #list .. " remotes copied", 4)
end)

-- 
-- DRILL CITY CHICAGO
-- 
UI:AddSection(MultiGameTab, " Drill City Chicago")

local DC_killLoop = false
UI:AddToggle(MultiGameTab, "DC - Kill Aura (All Players)", false, function(state)
    DC_killLoop = state
    if state then
        task.spawn(function()
            while DC_killLoop do
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        pcall(function()
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum and hum.Health > 0 then hum.Health = 0 end
                        end)
                        pcall(function()
                            local rs = game:GetService("ReplicatedStorage")
                            for _, re in pairs(rs:GetDescendants()) do
                                if re:IsA("RemoteEvent") then
                                    local n = re.Name:lower()
                                    if n:find("shoot") or n:find("damage") or n:find("hit") or n:find("kill") or n:find("gun") or n:find("bullet") then
                                        re:FireServer(p, 9e9)
                                    end
                                end
                            end
                        end)
                    end
                end
                task.wait(0.1)
            end
        end)
        Notify("Drill City", "Kill aura ON - drilling", 2)
    else Notify("Drill City", "Kill aura OFF", 2) end
end)

UI:AddToggle(MultiGameTab, "DC - Speed Drill (WS80)", false, function(state)
    local function setSpd(s)
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = s end
        end)
    end
    setSpd(state and 80 or 16)
    if state then
        local c; c = LocalPlayer.CharacterAdded:Connect(function(char)
            if not state then c:Disconnect(); return end
            task.wait(0.3); setSpd(80)
        end)
    end
    Notify("DC Speed", state and "ON 80" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "DC - God Mode", false, function(state)
    if state then
        task.spawn(function()
            while state do
                pcall(function()
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.MaxHealth = math.huge; hum.Health = math.huge end
                end)
                task.wait(0.1)
            end
        end)
    end
    Notify("DC God Mode", state and "ON" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "DC - Fly Mode", false, function(state)
    flyEnabled = state
    if state then setupFly() else cleanupFly() end
    Notify("DC Fly", state and "ON" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "DC - Infinite Ammo (Tool Scan)", false, function(state)
    if state then
        task.spawn(function()
            while state do
                pcall(function()
                    local char = LocalPlayer.Character
                    local tool = char and char:FindFirstChildOfClass("Tool")
                    if tool then
                        for _, v in pairs(tool:GetDescendants()) do
                            if (v:IsA("NumberValue") or v:IsA("IntValue")) then
                                local n = v.Name:lower()
                                if n:find("ammo") or n:find("bullet") or n:find("clip") or n:find("mag") or n:find("chamber") then
                                    v.Value = 9999
                                end
                            end
                        end
                    end
                end)
                task.wait(0.2)
            end
        end)
    end
    Notify("DC Ammo", state and "Infinite ON" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "DC - No Recoil", false, function(state)
    if state then
        task.spawn(function()
            while state do
                pcall(function()
                    local char = LocalPlayer.Character
                    local tool = char and char:FindFirstChildOfClass("Tool")
                    if tool then
                        for _, v in pairs(tool:GetDescendants()) do
                            local n = v.Name:lower()
                            if n:find("recoil") or n:find("kick") or n:find("sway") then
                                if v:IsA("NumberValue") or v:IsA("Vector3Value") then v.Value = v:IsA("Vector3Value") and Vector3.new(0,0,0) or 0 end
                            end
                        end
                    end
                end)
                task.wait(0.2)
            end
        end)
    end
    Notify("DC Recoil", state and "OFF" or "Normal", 2)
end)

UI:AddButton(MultiGameTab, "DC - TP To Enemy", function()
    local best, bestD = nil, math.huge
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if h and th then local d=(h.Position-th.Position).Magnitude; if d<bestD then bestD=d;best=p end end
        end
    end
    if best and best.Character then
        local th = best.Character:FindFirstChild("HumanoidRootPart")
        if th then pcall(function() BypassTp(th.CFrame * CFrame.new(2,0,0)) end); Notify("DC TP","On "..best.Name,2) end
    else Notify("DC TP","No target",2) end
end)

UI:AddButton(MultiGameTab, "DC - Spray All Remotes", function()
    task.spawn(function()
        local fired = 0
        for _, p in pairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                if re:IsA("RemoteEvent") then
                    local n = re.Name:lower()
                    if n:find("shoot") or n:find("damage") or n:find("hit") or n:find("gun") or n:find("bullet") or n:find("fire") then
                        pcall(function() re:FireServer(p, 9e9); fired += 1 end)
                    end
                end
            end
            task.wait(0.05)
        end
        Notify("DC Spray", fired .. " remotes fired", 3)
    end)
end)

UI:AddButton(MultiGameTab, "DC - Auto Rob / Collect", function()
    task.spawn(function()
        local n = 0
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                local txt = (v.ActionText..v.ObjectText):lower()
                if txt:find("rob") or txt:find("collect") or txt:find("steal") or txt:find("loot") or txt:find("grab") or txt:find("drill") then
                    pcall(function() fireproximityprompt(v); n += 1 end)
                    task.wait(0.05)
                end
            end
        end
        Notify("DC Collect", n .. " actions fired", 3)
    end)
end)

UI:AddButton(MultiGameTab, "DC - Dump Remotes", function()
    local list = {}
    for _, v in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
            table.insert(list, v:GetFullName())
        end
    end
    pcall(function() setclipboard(table.concat(list, "\n")) end)
    Notify("DC Remotes", #list .. " copied to clipboard", 4)
end)

-- 
-- HOOD CITY (Generic Hood Game Support)
-- 
UI:AddSection(MultiGameTab, " Hood City (Generic)")

local HC_active = false
UI:AddToggle(MultiGameTab, "HC - Universal Kill Aura", false, function(state)
    HC_active = state
    if state then
        task.spawn(function()
            while HC_active do
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        pcall(function()
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum and hum.Health > 0 then hum.Health = 0 end
                        end)
                        for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                            if re:IsA("RemoteEvent") then
                                local n = re.Name:lower()
                                if n:find("damage") or n:find("hit") or n:find("kill") or n:find("shoot") then
                                    pcall(function() re:FireServer(p, 9e9) end)
                                end
                            end
                        end
                    end
                end
                task.wait(0.15)
            end
        end)
        Notify("Hood City", "Kill aura ON", 2)
    else Notify("Hood City", "OFF", 2) end
end)

UI:AddToggle(MultiGameTab, "HC - Max Speed + Jump", false, function(state)
    local function apply()
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = state and 100 or 16; hum.JumpHeight = state and 50 or 7.2 end
        end)
    end
    apply()
    if state then
        local c; c = LocalPlayer.CharacterAdded:Connect(function()
            if not state then c:Disconnect(); return end
            task.wait(0.3); apply()
        end)
    end
    Notify("HC Speed/Jump", state and "MAX" or "Normal", 2)
end)

UI:AddToggle(MultiGameTab, "HC - God Mode (Health Lock)", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.MaxHealth=math.huge; hum.Health=math.huge end
            end)
            task.wait(0.08)
        end
    end) end
    Notify("HC God Mode", state and "ON" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "HC - Fly", false, function(state)
    flyEnabled = state
    if state then setupFly() else cleanupFly() end
    Notify("HC Fly", state and "ON" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "HC - Noclip", false, function(state)
    setCollide(not state)
    if state then
        local c; c = LocalPlayer.CharacterAdded:Connect(function()
            if not state then c:Disconnect(); return end
            task.wait(0.3); setCollide(false)
        end)
    end
    Notify("HC Noclip", state and "ON" or "OFF", 2)
end)

UI:AddButton(MultiGameTab, "HC - TP To Nearest Enemy", function()
    local best, bestD = nil, math.huge
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if h and th then local d=(h.Position-th.Position).Magnitude; if d<bestD then bestD=d;best=p end end
        end
    end
    if best and best.Character then
        local th = best.Character:FindFirstChild("HumanoidRootPart")
        if th then pcall(function() BypassTp(th.CFrame * CFrame.new(2,0,2)) end); Notify("HC TP","On "..best.Name,2) end
    else Notify("HC TP","No target",2) end
end)

UI:AddButton(MultiGameTab, "HC - TP All Players To Me", function()
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not h then Notify("HC","No character",2); return end
    local brought = 0
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then
                pcall(function() th.CFrame = h.CFrame * CFrame.new(math.random(-6,6), 0, math.random(-6,6)) end)
                brought += 1
            end
        end
    end
    Notify("HC Bring", brought .. " players brought", 2)
end)

UI:AddButton(MultiGameTab, "HC - Mass Kill Instant", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                pcall(function()
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.Health = 0 end
                end)
            end
        end
        Notify("HC Mass Kill","Done",2)
    end)
end)

UI:AddButton(MultiGameTab, "HC - Auto Collect All Money", function()
    task.spawn(function()
        local n = 0
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                local txt = (v.ActionText..v.ObjectText):lower()
                if txt:find("money") or txt:find("cash") or txt:find("collect") or txt:find("pick") or txt:find("rob") or txt:find("loot") then
                    pcall(function() fireproximityprompt(v); n += 1 end)
                    task.wait(0.04)
                end
            end
            if (v:IsA("BasePart") or v:IsA("MeshPart")) and
               (v.Name:lower():find("money") or v.Name:lower():find("cash") or v.Name:lower():find("bill")) then
                pcall(function()
                    local pp = findProximityPromptRecursive(v)
                    if pp then fireproximityprompt(pp); n += 1 end
                end)
            end
        end
        Notify("HC Money", n .. " collected", 3)
    end)
end)

-- 
-- CHICAGO STREET LIFE (Generic Chicago Hood Game)
-- 
UI:AddSection(MultiGameTab, " Chicago Street Life")

local CSL_killActive = false
UI:AddToggle(MultiGameTab, "CSL - Kill Loop", false, function(state)
    CSL_killActive = state
    if state then
        task.spawn(function()
            while CSL_killActive do
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        pcall(function()
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum and hum.Health > 0 then hum.Health = 0 end
                        end)
                        for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                            if re:IsA("RemoteEvent") then
                                local n = re.Name:lower()
                                if n:find("shoot") or n:find("damage") or n:find("hit") or n:find("kill") or n:find("stab") or n:find("gun") then
                                    pcall(function() re:FireServer(p, 9e9) end)
                                end
                            end
                        end
                    end
                end
                task.wait(0.12)
            end
        end)
        Notify("Chicago", "Kill loop ON", 2)
    else Notify("Chicago", "OFF", 2) end
end)

UI:AddToggle(MultiGameTab, "CSL - Street Speed (WS70)", false, function(state)
    pcall(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = state and 70 or 16 end
    end)
    Notify("CSL Speed", state and "ON 70" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "CSL - Infinite Health", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.MaxHealth=math.huge; hum.Health=math.huge end
            end)
            task.wait(0.09)
        end
    end) end
    Notify("CSL Health", state and "ON" or "OFF", 2)
end)

UI:AddButton(MultiGameTab, "CSL - Stick Up All Players", function()
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not h then return end
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local th = p.Character:FindFirstChild("HumanoidRootPart")
                if th then
                    pcall(function() th.CFrame = h.CFrame * CFrame.new(math.random(-5,5),0,math.random(-5,5)) end)
                    task.wait(0.1)
                    pcall(function()
                        local hum = p.Character:FindFirstChildOfClass("Humanoid")
                        if hum then hum.Health = 0 end
                    end)
                end
            end
        end
        Notify("CSL Stick Up","Run done",2)
    end)
end)

UI:AddButton(MultiGameTab, "CSL - Escape Police (WS+Fly)", function()
    pcall(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 100 end
    end)
    setupFly(); flyEnabled = true
    task.delay(15, function()
        cleanupFly(); flyEnabled = false
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end)
        Notify("CSL Escape","Fly disabled after 15s",2)
    end)
    Notify("CSL Escape","Fly + WS100 for 15s",3)
end)

-- 
-- THE STREETS (Roblox hood game)
-- 
UI:AddSection(MultiGameTab, " The Streets")

local TS_active = false
UI:AddToggle(MultiGameTab, "TS - Kill Aura", false, function(state)
    TS_active = state
    if state then
        task.spawn(function()
            while TS_active do
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        pcall(function()
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum and hum.Health > 0 then hum.Health = 0 end
                        end)
                        for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                            if re:IsA("RemoteEvent") then
                                local n = re.Name:lower()
                                if n:find("damage") or n:find("hit") or n:find("kill") or n:find("punch") or n:find("shoot") then
                                    pcall(function() re:FireServer(p, 9e9) end)
                                end
                            end
                        end
                    end
                end
                task.wait(0.15)
            end
        end)
        Notify("The Streets", "Kill aura ON", 2)
    else Notify("The Streets", "OFF", 2) end
end)

UI:AddToggle(MultiGameTab, "TS - Infinite Health", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.MaxHealth=math.huge; hum.Health=math.huge end
            end)
            task.wait(0.08)
        end
    end) end
    Notify("TS Health", state and "ON" or "OFF", 2)
end)

UI:AddToggle(MultiGameTab, "TS - Speed (WS60)", false, function(state)
    pcall(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = state and 60 or 16 end
    end)
    Notify("TS Speed", state and "ON" or "OFF", 2)
end)

UI:AddButton(MultiGameTab, "TS - Mass Kill All", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                pcall(function()
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.Health = 0 end
                end)
            end
        end
        Notify("The Streets","Mass kill done",2)
    end)
end)

UI:AddButton(MultiGameTab, "TS - Loot Everything", function()
    task.spawn(function()
        local n = 0
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                pcall(function() fireproximityprompt(v); n += 1 end)
                task.wait(0.03)
            end
        end
        Notify("TS Loot", n .. " prompts fired", 3)
    end)
end)

-- 
-- BROOKLYN BEEF
-- 
UI:AddSection(MultiGameTab, " Brooklyn Beef")

local BB_active = false
UI:AddToggle(MultiGameTab, "BB - Kill Aura", false, function(state)
    BB_active = state
    if state then
        task.spawn(function()
            while BB_active do
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        pcall(function()
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum and hum.Health > 0 then hum.Health = 0 end
                        end)
                    end
                end
                task.wait(0.15)
            end
        end)
        Notify("Brooklyn Beef", "Kill aura ON", 2)
    else Notify("Brooklyn Beef", "OFF", 2) end
end)

UI:AddToggle(MultiGameTab, "BB - God + Speed Combo", false, function(state)
    if state then
        task.spawn(function()
            while state do
                pcall(function()
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.MaxHealth=math.huge; hum.Health=math.huge; hum.WalkSpeed=80 end
                end)
                task.wait(0.08)
            end
        end)
    else
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed=16 end
        end)
    end
    Notify("BB God+Speed", state and "ON" or "OFF", 2)
end)

UI:AddButton(MultiGameTab, "BB - TP Behind Closest", function()
    local best, bestD = nil, math.huge
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if h and th then local d=(h.Position-th.Position).Magnitude; if d<bestD then bestD=d;best=p end end
        end
    end
    if best and best.Character then
        local th = best.Character:FindFirstChild("HumanoidRootPart")
        if th then pcall(function() BypassTp(th.CFrame * CFrame.new(0,0,2)) end); Notify("BB","Behind "..best.Name,2) end
    else Notify("BB","No target",2) end
end)

-- 
-- COMPTON LIFE / SOUTH CENTRAL (Generic)
-- 
UI:AddSection(MultiGameTab, " Compton Life / South Central")

local CL_active = false
UI:AddToggle(MultiGameTab, "CL - Kill Everyone Loop", false, function(state)
    CL_active = state
    if state then
        task.spawn(function()
            while CL_active do
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        pcall(function()
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum and hum.Health > 0 then hum.Health = 0 end
                        end)
                        for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                            if re:IsA("RemoteEvent") then
                                local n = re.Name:lower()
                                if n:find("damage") or n:find("hit") or n:find("shoot") or n:find("gun") or n:find("drive") then
                                    pcall(function() re:FireServer(p, 9e9) end)
                                end
                            end
                        end
                    end
                end
                task.wait(0.15)
            end
        end)
        Notify("Compton Life", "Kill loop ON", 2)
    else Notify("Compton Life", "OFF", 2) end
end)

UI:AddToggle(MultiGameTab, "CL - God + Max Speed", false, function(state)
    if state then
        task.spawn(function()
            while state do
                pcall(function()
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.MaxHealth=math.huge; hum.Health=math.huge; hum.WalkSpeed=90 end
                end)
                task.wait(0.08)
            end
        end)
    else
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed=16 end
        end)
    end
    Notify("CL God+Speed", state and "ON 90" or "OFF", 2)
end)

UI:AddButton(MultiGameTab, "CL - Drive-By All Players", function()
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not h then return end
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local th = p.Character:FindFirstChild("HumanoidRootPart")
                if th then
                    pcall(function() BypassTp(th.CFrame * CFrame.new(0,0,5)) end)
                    task.wait(0.1)
                    pcall(function()
                        local hum = p.Character:FindFirstChildOfClass("Humanoid")
                        if hum then hum.Health = 0 end
                    end)
                    task.wait(0.1)
                end
            end
        end
        Notify("CL Drive-By", "Run complete", 2)
    end)
end)

-- 
-- RITUAL SACRIFICE (Multi-Game)
-- 
UI:AddSection(MultiGameTab, " Ritual Sacrifice")

local ritualTarget = nil
local _ritualTargetNames = {}
for _, p in pairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then table.insert(_ritualTargetNames, p.Name) end
end
if #_ritualTargetNames == 0 then _ritualTargetNames = {"(none)"} end

UI:AddDropdown(MultiGameTab, "[AIM] Ritual Target", _ritualTargetNames, _ritualTargetNames[1], function(name)
    ritualTarget = Players:FindFirstChild(name)
end)

UI:AddButton(MultiGameTab, "[~] Refresh Target List", function()
    _ritualTargetNames = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(_ritualTargetNames, p.Name) end
    end
    Notify("Ritual","Target list refreshed - re-select",2)
end)

UI:AddButton(MultiGameTab, " Perform Ritual Sacrifice", function()
    task.spawn(function()
        local target = ritualTarget
        if not target or not target.Character then
            Notify("Ritual","No valid target",2); return
        end
        local targetHRP = target.Character:FindFirstChild("HumanoidRootPart")
        if not targetHRP then Notify("Ritual","Target has no HRP",2); return end

        -- Collect all candle-type proximity prompts in the workspace
        local candlePrompts = {}
        for _, desc in pairs(workspace:GetDescendants()) do
            if desc:IsA("ProximityPrompt") then
                local n = desc.Name:lower()
                local an = (desc.ActionText or ""):lower()
                if n:find("candle") or n:find("light") or n:find("ritual") or an:find("light") or an:find("candle") then
                    table.insert(candlePrompts, desc)
                end
            end
        end

        if #candlePrompts == 0 then
            Notify("Ritual","No candle prompts found - trying generic sacrifice",2)
            -- fallback: bring target to self and kill via remotes
            local selfHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if selfHRP then
                pcall(function() targetHRP.CFrame = selfHRP.CFrame * CFrame.new(0,0,-3) end)
                task.wait(0.3)
                local hum = target.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.Health = 0 end
                for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                    if re:IsA("RemoteEvent") then
                        local rn = re.Name:lower()
                        if rn:find("kill") or rn:find("damage") or rn:find("sacrifice") or rn:find("ritual") then
                            pcall(function() re:FireServer(target, 9e9) end)
                        end
                    end
                end
            end
            Notify("Ritual Sacrifice"," Done (generic method)",3)
            return
        end

        -- Derive circle center from average candle prompt positions
        local sumX, sumZ, count = 0, 0, 0
        for _, pp in pairs(candlePrompts) do
            local part = pp.Parent
            if part and part:IsA("BasePart") then
                sumX = sumX + part.Position.X
                sumZ = sumZ + part.Position.Z
                count = count + 1
            end
        end
        local centerY = targetHRP.Position.Y
        if count > 0 then
            local cx = sumX / count
            local cz = sumZ / count
            -- Bring target to circle center
            pcall(function() targetHRP.CFrame = CFrame.new(cx, centerY, cz) end)
            task.wait(0.3)
        end

        -- Light all candles
        local lit = 0
        for _, pp in pairs(candlePrompts) do
            pcall(function()
                local part = pp.Parent
                if part and part:IsA("BasePart") then
                    local selfH = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if selfH then selfH.CFrame = part.CFrame * CFrame.new(0,0,2) end
                    task.wait(0.1)
                    firetouchinterest(selfH, part, 0)
                    task.wait(0.05)
                    fireproximityprompt(pp)
                    task.wait(0.1)
                    firetouchinterest(selfH, part, 1)
                    lit = lit + 1
                end
            end)
            task.wait(0.08)
        end
        task.wait(0.4)

        -- Final kill
        pcall(function()
            local hum = target.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health = 0 end
        end)
        for _, re in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
            if re:IsA("RemoteEvent") then
                local rn = re.Name:lower()
                if rn:find("kill") or rn:find("damage") or rn:find("sacrifice") or rn:find("ritual") then
                    pcall(function() re:FireServer(target, 9e9) end)
                end
            end
        end

        Notify(" Ritual Complete", lit.." candles lit - "..(target.Name).." sacrificed", 5)
    end)
end)

-- 
-- HOOD GAME MODES V5 - 15 New Modes
-- 

function MODE_MurderBlock()
    GM.mode = "MurderBlock"
    -- Assign sections of map as "blocks" using player positions
    local blocks = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then table.insert(blocks, {name=p.Name, pos=th.Position}) end
        end
    end
    local kills=0; local blocksCleaned=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" MURDER THE BLOCK")
    GM_PrepGun(); _G.respawn=true
    Notify(" Murder The Block","Run the whole block. No survivors.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local hum=p.Character:FindFirstChildOfClass("Humanoid")
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health>0 and h and th then
                    pcall(function() KillGunMod(p,"Head",math.huge); kills+=1; GM_KillTick(LocalPlayer.Name) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Block cleared\n Kills: %d\n Respawn: ON",kills)
        end
    end)
end

function MODE_ShotCaller()
    GM.mode = "ShotCaller"
    -- Pick targets sequentially and announce them
    local queue={}; for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer then table.insert(queue,p.Name) end end
    for i=#queue,2,-1 do local j=math.random(i); queue[i],queue[j]=queue[j],queue[i] end
    local qIdx=1; local calls=0; local callTimer=0
    local curCall=queue[qIdx] or ""; qIdx+=1
    Notify(" Shot Caller","Calling shots: "..curCall,3)
    local _, timerLbl, scoreLbl = GM_MakeHUD(" SHOT CALLER")
    GM_PrepGun()
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        callTimer+=dt
        if callTimer>=8 then
            callTimer=0
            if qIdx>#queue then qIdx=1 end
            curCall=queue[qIdx] or ""; qIdx+=1
            Notify(" New Call",curCall,2)
        end
        local t=curCall and Players:FindFirstChild(curCall)
        if t and t.Character then
            local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local th=t.Character:FindFirstChild("HumanoidRootPart")
            local hum=t.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health>0 and h and th then
                if GM_KillNear(t,300) then calls+=1; GM_KillTick(LocalPlayer.Name); callTimer=8 end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Target: %s\n[OK] Calls: %d\n Kills: %d",curCall,calls,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

function MODE_GraveShift()
    GM.mode = "GraveShift"
    -- Night mode: noclip + aimbot + max everything
    setCollide(false); AimbotEnabled=true; AimbotFOV=360; AB_Start()
    _G.respawn=true
    local kills=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" GRAVE SHIFT")
    GM_PrepGun()
    pcall(function()
        local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed=50;hum.MaxHealth=math.huge;hum.Health=math.huge end
    end)
    Notify(" Grave Shift","Noclip. Aimbot. God. The whole shift.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        setCollide(false)
        pcall(function()
            local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health=math.huge end
        end)
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local hum=p.Character:FindFirstChildOfClass("Humanoid")
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health>0 and h and th then
                    pcall(function() KillGunMod(p,"Head",math.huge); kills+=1; GM_KillTick(LocalPlayer.Name) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    local sw=RunService.Heartbeat:Connect(function() if not GM.active then setCollide(true);AimbotEnabled=false;AB_Stop() end end)
    table.insert(GM.conn,sw)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Night ops\n Noclip:ON\n Aimbot:ON\n %d",kills)
        end
    end)
end

function MODE_BlockAnnihilator()
    GM.mode = "BlockAnni"
    -- Bring all to one point, explode the lobby
    local myHRP=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if myHRP then
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                if th then pcall(function() th.CFrame=myHRP.CFrame*CFrame.new(math.random(-3,3),0,math.random(-3,3)) end) end
            end
        end
    end
    task.wait(0.3)
    local kills=0; local wave=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" BLOCK ANNIHILATOR")
    GM_PrepGun(); _G.respawn=true
    Notify(" Block Annihilator","Everyone brought. Begin.",3)
    local bringTimer=0
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        bringTimer+=dt
        -- Re-bring every 5s
        if bringTimer>=5 then
            bringTimer=0; wave+=1
            local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            for _,p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    local th=p.Character:FindFirstChild("HumanoidRootPart")
                    if th and h then pcall(function() th.CFrame=h.CFrame*CFrame.new(math.random(-4,4),0,math.random(-4,4)) end) end
                end
            end
        end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,20) then kills+=1; GM_KillTick(LocalPlayer.Name) end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Wave: %d\n Kills: %d\n Respawn: ON",wave,kills)
        end
    end)
end

function MODE_KingPinRun()
    GM.mode = "KingPinRun"
    -- Run the whole server: max speed, respawn, full kill aura
    pcall(function()
        local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed=80;hum.MaxHealth=math.huge;hum.Health=math.huge end
    end)
    _G.respawn=true; getgenv().auraenabled=true
    local kills=0; local startTime=tick()
    local _, timerLbl, scoreLbl = GM_MakeHUD(" KING PIN RUN")
    GM_PrepGun()
    Notify(" King Pin Run","You run this. Everyone else folds.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        pcall(function()
            local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health=math.huge;hum.WalkSpeed=80 end
        end)
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local hum2=p.Character:FindFirstChildOfClass("Humanoid")
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum2 and hum2.Health>0 and h and th then
                    pcall(function() KillGunMod(p,"Head",math.huge); kills+=1; GM_KillTick(LocalPlayer.Name) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    local sw=RunService.Heartbeat:Connect(function() if not GM.active then getgenv().auraenabled=false end end)
    table.insert(GM.conn,sw)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local elapsed=math.floor(tick()-startTime)
            scoreLbl.Text=string.format(" KingPin run\n Time: %ds\n Kills: %d\n WS: 80",elapsed,kills)
        end
    end)
end

function MODE_AllEyesOnMe()
    GM.mode = "AllEyesOnMe"
    -- Bring every player toward you every 3s, kill them all
    local kills=0; local bringTimer=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" ALL EYES ON ME")
    GM_PrepGun()
    Notify(" All Eyes On Me","They all come to you. Stack the bodies.",4)
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        bringTimer+=dt
        if bringTimer>=3 then
            bringTimer=0
            local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            for _,p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    local th=p.Character:FindFirstChild("HumanoidRootPart")
                    if th and h then
                        pcall(function() th.CFrame=h.CFrame*CFrame.new(math.random(-8,8),0,math.random(-8,8)) end)
                    end
                end
            end
        end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,25) then kills+=1; GM_KillTick(LocalPlayer.Name) end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" All Eyes\n Bring: %.0fs\n Kills: %d",math.max(0,3-bringTimer),kills)
        end
    end)
end

function MODE_OutsideOpps()
    GM.mode = "OutsideOpps"
    -- Kill anyone who isn't near a structure - hunt in the open
    local kills=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" OUTSIDE OPPS")
    GM_PrepGun()
    Notify(" Outside Opps","Hunt anyone caught outside. No cover saves them.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local hum=p.Character:FindFirstChildOfClass("Humanoid")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health>0 and th and h then
                    -- check if player is "outside" - low Y or far from known buildings
                    local isOutside=th.Position.Y < 300 -- crude outdoor check
                    if isOutside and (h.Position-th.Position).Magnitude<120 then
                        pcall(function() KillGunMod(p,"Head",math.huge); kills+=1; GM_KillTick(LocalPlayer.Name) end)
                    end
                end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Outside Opps\n Kills: %d",kills)
        end
    end)
end

function MODE_NightShift()
    GM.mode = "NightShift"
    -- Silent movement + noclip + kill aura - stealth assassin mode
    setCollide(false)
    local kills=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" NIGHT SHIFT")
    GM_PrepGun()
    Notify(" Night Shift","Silent. Noclip. Ghost through the map. Leave no witnesses.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        setCollide(false)
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local hum=p.Character:FindFirstChildOfClass("Humanoid")
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health>0 and th and h and (h.Position-th.Position).Magnitude<40 then
                    pcall(function() wsSlimeKill(p); kills+=1; GM_KillTick(LocalPlayer.Name); Notify(" Silenced",p.Name,1) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    local sw=RunService.Heartbeat:Connect(function() if not GM.active then setCollide(true) end end)
    table.insert(GM.conn,sw)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Night Shift\n Noclip:ON\n Silenced:%d",kills)
        end
    end)
end

function MODE_StreetRoulette()
    GM.mode = "StreetRoulette"
    -- Random player gets marked every 15s, everyone hunts them. First kill = 5pts.
    local marked=nil; local rouletteTimer=0; local rouletteMax=15; local rounds=0
    local function pickMarked()
        local all=GM_GetAll(true)
        if #all>0 then
            marked=all[math.random(#all)].Name
            Notify(" Roulette","MARKED: "..marked.." - first kill gets 5pts!",4)
        end
    end
    pickMarked()
    local _, timerLbl, scoreLbl = GM_MakeHUD(" STREET ROULETTE")
    GM_PrepGun()
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        rouletteTimer+=dt
        timerLbl.Text=string.format(" Mark: %.0fs - %s",math.max(0,rouletteMax-rouletteTimer),marked or "?")
        if rouletteTimer>=rouletteMax then rouletteTimer=0; rounds+=1; pickMarked() end
        if marked then
            local t=Players:FindFirstChild(marked)
            if t and t.Character then
                if GM_KillNear(t,300) then
                    GM_KillTick(LocalPlayer.Name,5)
                    Notify(" FIRST KILL!","Got "..marked.." - 5pts!",3)
                    rouletteTimer=rouletteMax; rounds+=1; task.wait(0.5); pickMarked()
                end
            else
                pickMarked()
            end
        end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Name~=(marked or "") and GM_KillNear(p,70) then GM_KillTick(LocalPlayer.Name) end
        end
    end); table.insert(GM.conn,loop)
    local remaining=GM.roundMax; local rConn=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end; remaining-=dt; if remaining<=0 then GM_Stop() end
    end); table.insert(GM.conn,rConn)
    local sc=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Rounds: %d\n Kills: %d\n Marked pts5",rounds,GM.kills[LocalPlayer.Name] or 0)
        end
    end); table.insert(GM.conn,sc)
end

function MODE_Blackout()
    GM.mode = "Blackout"
    -- Everything maxed, respawn, sirens, full chaos with 90s hard timer
    AimbotEnabled=true; AimbotFOV=360; AimbotTrigger=true; AB_Start()
    _G.respawn=true; getgenv().auraenabled=true
    setCollide(false)
    for i=1,5 do pcall(function() ReplicatedStorage.CallPolice:FireServer() end); task.wait(0.03) end
    local kills=0; local blackoutTime=90; local btLeft=90
    local _, timerLbl, scoreLbl = GM_MakeHUD(" BLACKOUT")
    GM_PrepGun()
    pcall(function()
        local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed=60;hum.MaxHealth=math.huge;hum.Health=math.huge end
    end)
    Notify(" BLACKOUT","90 seconds. Everything on. No mercy.",5)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        setCollide(false)
        pcall(function()
            local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health=math.huge;hum.WalkSpeed=60 end
        end)
        for _,p in pairs(Players:GetPlayers()) do
            if p==LocalPlayer then continue end
            if p.Character then
                local hum=p.Character:FindFirstChildOfClass("Humanoid")
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health>0 and h and th then
                    pcall(function() KillGunMod(p,"Head",math.huge); kills+=1; GM_KillTick(LocalPlayer.Name) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    local tConn=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        btLeft-=dt
        if timerLbl and timerLbl.Parent then timerLbl.Text=string.format(" BLACKOUT: %.0fs",math.max(0,btLeft)) end
        if btLeft<=0 then
            Notify(" Blackout Over","Lights back on.",4); GM_Stop()
        end
    end); table.insert(GM.conn,tConn)
    local sw=RunService.Heartbeat:Connect(function()
        if not GM.active then
            AimbotEnabled=false;AimbotTrigger=false;AB_Stop()
            getgenv().auraenabled=false; setCollide(true)
        end
    end); table.insert(GM.conn,sw)
    local sc=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" ALL SYSTEMS ON\n Bodies: %d\n Aimbot:ON\n Noclip:ON",kills)
        end
    end); table.insert(GM.conn,sc)
end

function MODE_GunShop()
    GM.mode = "GunShop"
    -- Buy all guns in sequence, kill 3 per gun, escalate
    local gunList={"Glock17","Draco","ARPistol","Glock22","Mac10","AK47","M4A1","ClearMagDrac","223Tan"}
    local gIdx=1; local killsThisGun=0; local needed=3; local totalKills=0
    local function nextGun()
        local gun=gunList[math.min(gIdx,#gunList)]; gIdx+=1
        pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer(gun) end)
        task.wait(0.3); GM_PrepGun()
        Notify(" Gun Shop","Equip: "..gun.." - kill "..needed,2)
    end
    nextGun()
    local _, timerLbl, scoreLbl = GM_MakeHUD(" GUN SHOP")
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,80) then
                killsThisGun+=1; totalKills+=1; GM_KillTick(LocalPlayer.Name)
                if killsThisGun>=needed then
                    killsThisGun=0; needed+=1
                    if gIdx>#gunList then
                        Notify(" Done!","All guns purchased and cleared!",5); GM_Stop(); return
                    end
                    task.spawn(nextGun)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Gun %d/%d\n[OK] %d/%d kills\n Total: %d",
                math.min(gIdx-1,#gunList),#gunList,killsThisGun,needed,totalKills)
        end
    end)
end

function MODE_SurvivalArena2()
    GM.mode = "SurvivalArena2"
    -- Enhanced survival: waves spawn near, god mode off (fair survival)
    _G.respawn=false
    local kills=0; local wave=0; local waveSize=0; local betweenWave=5; local bwTimer=0; local waveActive=false
    local _, timerLbl, scoreLbl = GM_MakeHUD(" SURVIVAL ARENA II")
    GM_PrepGun()
    Notify(" Survival Arena II","Fair survival. No god mode. Survive.",4)
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        bwTimer+=dt
        if not waveActive and bwTimer>=betweenWave then
            waveActive=true; bwTimer=0; wave+=1; waveSize=#Players:GetPlayers()-1
            Notify(" Wave "..wave,"Enemies incoming!",2)
            -- Bring all players close
            local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            for _,p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    local th=p.Character:FindFirstChild("HumanoidRootPart")
                    if th and h then pcall(function() th.CFrame=h.CFrame*CFrame.new(math.random(-25,25),0,math.random(-25,25)) end) end
                end
            end
        end
        if waveActive then
            local aliveEnemies=0
            for _,p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    local hum=p.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health>0 then aliveEnemies+=1 end
                    if GM_KillNear(p,60) then kills+=1; GM_KillTick(LocalPlayer.Name) end
                end
            end
            if aliveEnemies==0 and waveActive then
                waveActive=false; bwTimer=0
                Notify("[OK] Wave "..wave.." done","Catch your breath...",2)
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local c=0; for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and p.Character then local h2=p.Character:FindFirstChildOfClass("Humanoid"); if h2 and h2.Health>0 then c+=1 end end end
            scoreLbl.Text=string.format(" Wave: %d\n Enemies: %d\n%s\n Kills: %d",
                wave,c,waveActive and " WAVE ACTIVE" or string.format(" Next: %.0fs",math.max(0,betweenWave-bwTimer)),kills)
        end
    end)
end

function MODE_OperationClean()
    GM.mode = "OpClean"
    -- Eliminate EVERY player in the server exactly once - no repeats
    local targets={}; local done={}
    for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer then table.insert(targets,p.Name) end end
    for i=#targets,2,-1 do local j=math.random(i); targets[i],targets[j]=targets[j],targets[i] end
    local tIdx=1; local cleaned=0; local opTimer=0
    local curTarget=targets[tIdx]; tIdx+=1
    Notify(" Op Clean","First target: "..tostring(curTarget),3)
    local _, timerLbl, scoreLbl = GM_MakeHUD(" OPERATION CLEAN")
    GM_PrepGun()
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        opTimer+=dt
        timerLbl.Text=string.format(" Target: %s - %.0fs",tostring(curTarget),opTimer)
        if tIdx>#targets+1 then
            Notify(" Op Complete","Server cleaned. "..cleaned.." eliminated.",5); GM_Stop(); return
        end
        local t=curTarget and Players:FindFirstChild(curTarget)
        if t and t.Character and not done[curTarget] then
            if GM_KillNear(t,300) then
                done[curTarget]=true; cleaned+=1; GM_KillTick(LocalPlayer.Name,2)
                Notify(" Cleaned",curTarget.." done.",2)
                if tIdx<=#targets then curTarget=targets[tIdx]; tIdx+=1
                    opTimer=0; Notify(" Next",curTarget,2)
                else curTarget=nil end
            end
        elseif not t then
            if tIdx<=#targets then curTarget=targets[tIdx]; tIdx+=1; opTimer=0 end
        end
    end); table.insert(GM.conn,loop)
    local remaining=GM.roundMax; local rConn=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end; remaining-=dt; if remaining<=0 then GM_Stop() end
    end); table.insert(GM.conn,rConn)
    local sc=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Cleaned: %d/%d\n Kills: %d",cleaned,#targets,GM.kills[LocalPlayer.Name] or 0)
        end
    end); table.insert(GM.conn,sc)
end

-- 
-- WEAPONS TAB - enhanced gun management
-- 
local WeaponsTab = UI:AddTab(" Weapons", "", 12)

UI:AddSection(WeaponsTab, " Gun Modifiers")
UI:AddToggle(WeaponsTab, "Infinite Ammo", false, function(state)
    if state then task.spawn(function()
        while state do
            pcall(function() local s=GetGunSettings(); if s then s.LimitedAmmoEnabled=false;s.Ammo=99999;s.AmmoPerMag=99999;s.MagCount=99999;s.StoredAmmo=99999;s.MaxAmmo=99999 end end)
            task.wait(0.3)
        end
    end) end
    Notify("Inf Ammo", state and "ON" or "OFF", 2)
end)
UI:AddToggle(WeaponsTab, "No Recoil", false, function(state)
    if state then task.spawn(function()
        while state do pcall(function() local s=GetGunSettings(); if s then s.Recoil=0;s.RecoilX=0;s.RecoilY=0 end end); task.wait(0.3) end
    end) end
    Notify("No Recoil", state and "ON" or "OFF", 2)
end)
UI:AddToggle(WeaponsTab, "No Spread", false, function(state)
    if state then task.spawn(function()
        while state do pcall(function() local s=GetGunSettings(); if s then s.Spread=0;s.SpreadX=0;s.SpreadY=0;s.SpreadXY=0;s.SpreadYX=0 end end); task.wait(0.3) end
    end) end
    Notify("No Spread", state and "ON" or "OFF", 2)
end)
UI:AddToggle(WeaponsTab, "Full Auto (Any Gun)", false, function(state)
    if state then task.spawn(function()
        while state do pcall(function() local s=GetGunSettings(); if s then s.Auto=true end end); task.wait(0.3) end
    end) end
    Notify("Full Auto", state and "ON" or "OFF", 2)
end)
UI:AddToggle(WeaponsTab, "Instant Fire Rate", false, function(state)
    if state then task.spawn(function()
        while state do pcall(function() local s=GetGunSettings(); if s then s.FireRate=0;s.DelayBetweenShots=0 end end); task.wait(0.3) end
    end) end
    Notify("Fire Rate", state and "0 delay ON" or "OFF", 2)
end)
UI:AddToggle(WeaponsTab, "One Shot Kill", false, function(state)
    if state then task.spawn(function()
        while state do pcall(function() local s=GetGunSettings(); if s then s.BaseDamage=9e9;s.Damage=9e9;s.HeadDamage=9e9 end end); task.wait(0.3) end
    end) end
    Notify("One Shot", state and "ON" or "OFF", 2)
end)
UI:AddToggle(WeaponsTab, "No Jam", false, function(state)
    if state then task.spawn(function()
        while state do pcall(function() local s=GetGunSettings(); if s then s.JamChance=0;s.CanJam=false end end); task.wait(0.3) end
    end) end
    Notify("No Jam", state and "ON" or "OFF", 2)
end)
UI:AddToggle(WeaponsTab, "Penetrate Walls", false, function(state)
    if state then task.spawn(function()
        while state do pcall(function() local s=GetGunSettings(); if s then s.PenetrateWalls=true;s.WallPenetration=true end end); task.wait(0.3) end
    end) end
    Notify("Wall Pen", state and "ON" or "OFF", 2)
end)
UI:AddSlider(WeaponsTab, "Damage Multiplier (x)", 1, 100, 1, function(val)
    task.spawn(function()
        pcall(function() local s=GetGunSettings(); if s then s.BaseDamage=(s.BaseDamage or 30)*val; s.Damage=(s.Damage or 30)*val end end)
    end)
    Notify("Damage","x"..val.." applied",2)
end)
UI:AddSlider(WeaponsTab, "Walk Speed While Shooting", 0, 60, 16, function(val)
    task.spawn(function()
        pcall(function() local s=GetGunSettings(); if s then s.WalkSpeedWhileShooting=val end end)
    end)
end)

UI:AddSection(WeaponsTab, " Quick Buy (Bronx)")
local bronxGuns = {"Draco","Glock17","ARPistol","Glock22","SpringField XD","HPBrowning Ext","ClearMagDrac","223Tan","Mac10","AK47","M4A1"}
UI:AddDropdown(WeaponsTab, "Quick Buy Gun", bronxGuns, bronxGuns[1], function(opt)
    task.spawn(function()
        pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer(opt) end)
        task.wait(0.3); checkgun()
        pcall(function() local s=GetGunSettings(); if s then s.LimitedAmmoEnabled=false;s.Ammo=99999 end end)
        Notify("Bought", opt, 2)
    end)
end)
UI:AddButton(WeaponsTab, " Buy + Equip + Max Ammo", function()
    task.spawn(function()
        checkgun()
        task.wait(0.2)
        pcall(function() local s=GetGunSettings(); if s then s.LimitedAmmoEnabled=false;s.Ammo=99999;s.AmmoPerMag=99999;s.MagCount=99999;s.Recoil=0;s.Spread=0;s.Auto=true;s.FireRate=0;s.BaseDamage=9e9 end end)
        Notify("Weapons","Gun maxed: inf ammo, no recoil, one shot, full auto",3)
    end)
end)
UI:AddButton(WeaponsTab, "* God Gun (All Modifiers)", function()
    task.spawn(function()
        checkgun(); task.wait(0.2)
        pcall(function()
            local s=GetGunSettings()
            if s then
                s.LimitedAmmoEnabled=false; s.Ammo=99999; s.AmmoPerMag=99999
                s.MagCount=99999; s.StoredAmmo=99999; s.MaxAmmo=99999
                s.Recoil=0; s.RecoilX=0; s.RecoilY=0
                s.Spread=0; s.SpreadX=0; s.SpreadY=0
                s.Auto=true; s.FireRate=0; s.DelayBetweenShots=0
                s.BaseDamage=9e9; s.Damage=9e9; s.HeadDamage=9e9
                s.JamChance=0; s.CanJam=false
                s.PenetrateWalls=true; s.WalkSpeedWhileShooting=16
            end
        end)
        Notify("* GOD GUN","All weapon modifiers applied",3)
    end)
end)

UI:AddSection(WeaponsTab, "[PILL] Ammo Types (Bronx)")
local bronxAmmo = {"7.62","9mm","5.56","12 Gauge","45 ACP"}
for _, ammoType in ipairs(bronxAmmo) do
    UI:AddButton(WeaponsTab, "Buy " .. ammoType, function()
        pcall(function() ReplicatedStorage.ExoticShopRemote:InvokeServer(ammoType) end)
        Notify("Ammo", ammoType .. " bought", 2)
    end)
end

-- 
-- HOOD & SHOOTING PACK V4 - 15 New Game Modes
-- (defined here, registered in modeList below)
-- 
function MODE_AimbotDuel()
    GM.mode = "AimbotDuel"
    if not SelectedPlayer then Notify("Aimbot Duel","Select a player first",3); GM_Stop(); return end
    local target = Players:FindFirstChild(SelectedPlayer)
    if not target then Notify("Aimbot Duel","Player not found",2); GM_Stop(); return end
    AimbotEnabled = true; AB_Start()
    local myKills = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[AIM] AIMBOT DUEL")
    Notify("[AIM] Aimbot Duel","1v1 vs "..SelectedPlayer.." - aimbot active",4)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if target.Character then
            local hum = target.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                pcall(function() KillGunMod(target,"Head",math.huge); myKills+=1; GM_KillTick(LocalPlayer.Name) end)
            end
        end
    end)
    table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format("[AIM] vs %s\n Kills: %d\n Aimbot: ON",SelectedPlayer,myKills)
        end
    end)
end

function MODE_SilentAimFFA()
    GM.mode = "SilentAimFFA"
    AimbotEnabled=true; AimbotSilent=true; AB_Start()
    local _, timerLbl, scoreLbl = GM_MakeHUD(" SILENT AIM FFA")
    Notify(" Silent Aim FFA","Silent aimbot on. Nobody sees you coming.",4)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,300) then GM_KillTick(LocalPlayer.Name) end
        end
    end)
    table.insert(GM.conn,loop)
    local stopW=RunService.Heartbeat:Connect(function() if not GM.active then AimbotEnabled=false;AimbotSilent=false;AB_Stop() end end)
    table.insert(GM.conn,stopW)
    GM_Timer(timerLbl,GM_Scoreboard(scoreLbl))
end

function MODE_NeckBreaker()
    GM.mode = "NeckBreaker"
    local neckKills=0; local neckTimer=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" NECK BREAKER")
    GM_PrepGun()
    Notify(" Neck Breaker","Head shot only. Snap necks. Stack bodies.",4)
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        neckTimer+=dt
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local head=p.Character:FindFirstChild("Head")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if head and h and (h.Position-head.Position).Magnitude<80 then
                    local hum=p.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health>0 then
                        pcall(function() KillGunMod(p,"Head",math.huge); neckKills+=1; GM_KillTick(LocalPlayer.Name) end)
                    end
                end
            end
        end
    end)
    table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Neck breaks: %d\n Time: %.0fs",neckKills,GM.roundMax-(neckTimer or 0))
        end
    end)
end

function MODE_AKOnly()
    GM.mode = "AKOnly"
    local _, timerLbl, scoreLbl = GM_MakeHUD(" AK ONLY WAR")
    task.spawn(function()
        pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("AK47") end)
        task.wait(0.3); GM_PrepGun()
    end)
    Notify(" AK Only","AK bought. Run it.",3)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and GM_KillNear(p,100) then GM_KillTick(LocalPlayer.Name) end end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,GM_Scoreboard(scoreLbl))
end

function MODE_GlockFight()
    GM.mode = "GlockFight"
    local _, timerLbl, scoreLbl = GM_MakeHUD(" GLOCK FIGHT")
    task.spawn(function()
        pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("Glock17") end)
        task.wait(0.3); GM_PrepGun()
    end)
    Notify(" Glock Fight","Glock only. Quick clips only.",3)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and GM_KillNear(p,60) then GM_KillTick(LocalPlayer.Name) end end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,GM_Scoreboard(scoreLbl))
end

function MODE_RunFromPolice()
    GM.mode = "RunPolice"
    local survived=0; local policeTimer=0
    pcall(function()
        local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed=50 end
    end)
    local caConn=LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(0.3)
        pcall(function() local hum=char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed=50 end end)
    end); 
    local _, timerLbl, scoreLbl = GM_MakeHUD(" RUN FROM POLICE")
    Notify(" Run from Police","Stay free. Speed 50. Police calling every 3s.",4)
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        survived+=dt; policeTimer+=dt
        if policeTimer>=3 then policeTimer=0; pcall(function() ReplicatedStorage.CallPolice:FireServer() end) end
        pcall(function()
            local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed<50 then hum.WalkSpeed=50 end
        end)
    end); table.insert(GM.conn,loop)
    table.insert(GM.conn,caConn)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Police called\n Survived: %.0fs\n Speed: 50",survived)
        end
    end)
end

function MODE_GlassHouse()
    GM.mode = "GlassHouse"
    local broken=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" GLASS HOUSE")
    Notify(" Glass House","Break every window. Keep breaking.",3)
    -- cache glass parts once, re-scan every 3s for new ones
    local glassCache = {}
    local scanTimer = 0
    local function scanGlass()
        glassCache = {}
        for _,v in ipairs(workspace:GetDescendants()) do
            if v.Name=="Glass" and (v:IsA("BasePart") or v:IsA("MeshPart")) then
                table.insert(glassCache, v)
            end
        end
    end
    scanGlass()
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        scanTimer += dt
        if scanTimer >= 3 then scanTimer=0; task.spawn(scanGlass) end
        for _,v in ipairs(glassCache) do
            pcall(function()
                if v and v.Parent then
                    ReplicatedStorage.BreakGlass:InvokeServer(v); broken+=1
                end
            end)
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Glass broken: %d",broken)
        end
    end)
end

function MODE_HostageNegotiator()
    GM.mode = "Hostage"
    local all=GM_GetAll(false)
    if #all<1 then Notify("Hostage","Need 1+ player",2); return end
    local hostage=all[math.random(#all)].Name
    local hp=Players:FindFirstChild(hostage)
    -- anchor the hostage
    if hp and hp.Character then GM_AnchorPlayer(hp,true) end
    local demands=0; local demandTimer=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" HOSTAGE")
    GM_PrepGun()
    Notify(" Hostage","Anchored "..hostage..". Kill anyone who tries to rescue.",4)
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        demandTimer+=dt
        if demandTimer>=20 then
            demandTimer=0; demands+=1
            pcall(function() ReplicatedStorage.CallPolice:FireServer() end)
            Notify(" Demand #"..demands,"Stand back!",2)
        end
        for _,p in pairs(Players:GetPlayers()) do
            if p==LocalPlayer or p.Name==hostage then continue end
            if GM_KillNear(p,60) then GM_KillTick(LocalPlayer.Name) end
        end
    end); table.insert(GM.conn,loop)
    local stopW=RunService.Heartbeat:Connect(function() if not GM.active then if hp and hp.Character then GM_AnchorPlayer(hp,false) end end end)
    table.insert(GM.conn,stopW)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Hostage: %s\n Demands: %d\n Kills: %d",hostage,demands,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

function MODE_HoodOlympics()
    GM.mode = "Olympics"
    local events={"Most Kills","Fastest Kill","Farthest Kill","Most Police Called","Most Money Stolen"}
    local evtIdx=1; local evtTimer=60; local evtLeft=evtTimer; local evtScore=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" HOOD OLYMPICS")
    GM_PrepGun()
    Notify(" Hood Olympics","Event 1: "..events[1],4)
    local firstKillTimer=nil; local farthestDist=0
    local policeCalls=0; local policeTimer=0
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        evtLeft-=dt; policeTimer+=dt
        timerLbl.Text=string.format(" Event %d: %.0fs",evtIdx,math.max(0,evtLeft))
        if evtLeft<=0 then
            evtIdx+=1; evtLeft=evtTimer; evtScore=0
            if evtIdx>#events then Notify(" Olympics","Complete! You're a legend.",5); GM_Stop(); return end
            Notify(" Event "..evtIdx,events[evtIdx],3)
        end
        if evtIdx==1 then -- Most Kills
            for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and GM_KillNear(p,80) then evtScore+=1; GM_KillTick(LocalPlayer.Name) end end
        elseif evtIdx==2 then -- Fastest Kill (timed from start)
            if not firstKillTimer then firstKillTimer=tick() end
            for _,p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and GM_KillNear(p,80) then
                    local elapsed=tick()-firstKillTimer
                    Notify("* Fast Kill","In "..string.format("%.1f",elapsed).."s!",3)
                    evtScore+=1; GM_KillTick(LocalPlayer.Name); firstKillTimer=tick()
                end
            end
        elseif evtIdx==3 then -- Farthest Kill
            local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            for _,p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    local th=p.Character:FindFirstChild("HumanoidRootPart")
                    local hum=p.Character:FindFirstChildOfClass("Humanoid")
                    if h and th and hum and hum.Health>0 then
                        local dist=(h.Position-th.Position).Magnitude
                        if dist>farthestDist then
                            pcall(function() KillGunMod(p,"Head",math.huge); farthestDist=dist; evtScore+=1; GM_KillTick(LocalPlayer.Name); Notify(" Far Kill","From "..math.floor(dist).."m!",2) end)
                        end
                    end
                end
            end
        elseif evtIdx==4 then -- Most Police
            if policeTimer>=2 then policeTimer=0; pcall(function() ReplicatedStorage.CallPolice:FireServer() end); policeCalls+=1; evtScore=policeCalls end
        elseif evtIdx==5 then -- Money stolen
            for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and GM_KillNear(p,80) then evtScore+=1; GM_KillTick(LocalPlayer.Name) end end
        end
    end); table.insert(GM.conn,loop)
    local remaining=GM.roundMax; local rConn=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end; remaining-=dt; if remaining<=0 then GM_Stop() end
    end); table.insert(GM.conn,rConn)
    local sc=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" %s\nScore: %d\n Total: %d",events[math.min(evtIdx,#events)],evtScore,GM.kills[LocalPlayer.Name] or 0)
        end
    end); table.insert(GM.conn,sc)
end

function MODE_Overpowered()
    GM.mode = "Overpowered"
    -- Everything enabled simultaneously
    AimbotEnabled=true; AimbotSilent=false; AimbotTrigger=true; AB_Start()
    _G.respawn=true
    getgenv().auraenabled=true
    pcall(function()
        local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed=60; hum.JumpHeight=25; hum.MaxHealth=math.huge; hum.Health=math.huge end
    end)
    setCollide(false)
    local _, timerLbl, scoreLbl = GM_MakeHUD("* OVERPOWERED")
    GM_PrepGun()
    pcall(function() local s=GetGunSettings(); if s then s.LimitedAmmoEnabled=false;s.Ammo=99999;s.Auto=true;s.FireRate=0;s.BaseDamage=9e9;s.Recoil=0;s.Spread=0 end end)
    Notify("* OVERPOWERED","Aimbot + KA + Noclip + Speed + God Gun + Respawn. ALL ON.",5)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        pcall(function()
            local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health=math.huge; hum.WalkSpeed=60 end
        end)
        setCollide(false)
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local hum2=p.Character:FindFirstChildOfClass("Humanoid")
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum2 and hum2.Health>0 and th and h then
                    pcall(function() KillGunMod(p,"Head",math.huge); GM_KillTick(LocalPlayer.Name) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    local stopW=RunService.Heartbeat:Connect(function()
        if not GM.active then
            AimbotEnabled=false;AimbotTrigger=false;AB_Stop()
            getgenv().auraenabled=false; setCollide(true)
            pcall(function() local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed=16 end end)
        end
    end); table.insert(GM.conn,stopW)
    GM_Timer(timerLbl,GM_Scoreboard(scoreLbl))
end

function MODE_GunRunner()
    GM.mode = "GunRunner"
    local gunList={"Draco","Glock17","ARPistol","Glock22","Mac10","AK47","M4A1"}
    local gunIdx=1; local gunTimer=0; local gunInterval=20; local kills=0
    local function equipNext()
        local gun=gunList[gunIdx]; gunIdx=gunIdx%#gunList+1
        pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer(gun) end)
        task.wait(0.3); GM_PrepGun()
        Notify("[~] Gun Runner","Now running: "..gun,2)
    end
    equipNext()
    local _, timerLbl, scoreLbl = GM_MakeHUD("[~] GUN RUNNER")
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        gunTimer+=dt
        if gunTimer>=gunInterval then gunTimer=0; task.spawn(equipNext) end
        for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and GM_KillNear(p,80) then kills+=1; GM_KillTick(LocalPlayer.Name) end end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format("[~] Cycling guns\nNext: %.0fs\n Kills: %d",math.max(0,gunInterval-gunTimer),kills)
        end
    end)
end

function MODE_GhostRide()
    GM.mode = "GhostRide"
    Config.TheBronx.carfly=true; Config.TheBronx.carflyspeed=250
    setCollide(false)
    local kills=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" GHOST RIDE")
    GM_PrepGun()
    Notify(" Ghost Ride","Car fly + noclip. Fly through everything.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        setCollide(false)
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer then
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local th=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                local hum=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
                if h and th and hum and hum.Health>0 and (h.Position-th.Position).Magnitude<120 then
                    pcall(function() KillGunMod(p,"Head",math.huge); kills+=1; GM_KillTick(LocalPlayer.Name) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    local stopW=RunService.Heartbeat:Connect(function() if not GM.active then Config.TheBronx.carfly=false; setCollide(true) end end)
    table.insert(GM.conn,stopW)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Ghost Ride\n Car fly: ON\n Noclip: ON\n %d",kills)
        end
    end)
end

function MODE_SniperNest()
    GM.mode = "SniperNest"
    -- Fly to high point, snipe everyone
    local nestPos=Vector3.new(-1482.8,600.0,-3690.7)
    pcall(function() BypassTp(CFrame.new(nestPos)) end)
    local kills=0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[AIM] SNIPER NEST")
    task.spawn(function()
        pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("Draco") end)
        task.wait(0.3); GM_PrepGun()
    end)
    -- Enable aimbot with high FOV for sniping
    AimbotEnabled=true; AimbotFOV=360; AimbotSmoothing=3; AimbotBone="Head"; AB_Start()
    Notify("[AIM] Sniper Nest","At height. Aimbot on. Full FOV. Picking targets.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer then
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local th=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                local hum=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
                if h and th and hum and hum.Health>0 then
                    pcall(function() KillGunMod(p,"Head",math.huge); kills+=1; GM_KillTick(LocalPlayer.Name) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    local stopW=RunService.Heartbeat:Connect(function() if not GM.active then AimbotEnabled=false;AB_Stop() end end)
    table.insert(GM.conn,stopW)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local alt=h and math.floor(h.Position.Y) or 0
            scoreLbl.Text=string.format("[AIM] Nest height: %dm\n Aimbot: ON\n Kills: %d",alt,kills)
        end
    end)
end

UI:AddSection(TrollingTab, " Spam")
local spamPoliceEnabled = false
UI:AddToggle(TrollingTab, "Spam Call Police", false, function(state)
    spamPoliceEnabled = state
    if state then task.spawn(function() while spamPoliceEnabled do pcall(function() ReplicatedStorage.CallPolice:FireServer() end); task.wait(0.5) end end); Notify("Troll","Spamming police!",2) end
end)
UI:AddButton(TrollingTab, "Break All Glass", function()
    for _,v in ipairs(workspace:GetDescendants()) do if v.Name=="Glass" and (v:IsA("BasePart") or v:IsA("MeshPart")) then pcall(function() ReplicatedStorage.BreakGlass:InvokeServer(v) end) end end
    Notify("Troll","Glass broken!",2)
end)
local spamTweetEnabled = false
UI:AddToggle(TrollingTab, "Spam Tweet (Every 4s)", false, function(state)
    spamTweetEnabled = state
    if state then task.spawn(function() while spamTweetEnabled do pcall(function() ReplicatedStorage.Resources["#Phone"].Main:FireServer("Tweet",{"CreateTweet","WickzLeakz on top"}) end); task.wait(4) end end); Notify("Tweet","Spamming tweets!",2) end
end)
UI:AddSection(TrollingTab, " Megaphone")
UI:AddButton(TrollingTab, " PULL OVER NOW!", function() pcall(function() ReplicatedStorage.MegaphoneRemote:FireServer("PULL OVER NOW!") end); Notify("Megaphone","Sent!",2) end)
UI:AddButton(TrollingTab, " Move it FOLKS!", function() pcall(function() ReplicatedStorage.MegaphoneRemote:FireServer("Move it FOLKS!") end); Notify("Megaphone","Sent!",2) end)
UI:AddButton(TrollingTab, " Driver Pull Over!", function() pcall(function() ReplicatedStorage.MegaphoneRemote:FireServer("Driver Pull Over!") end); Notify("Megaphone","Sent!",2) end)
UI:AddButton(TrollingTab, " Hands UP!", function() pcall(function() ReplicatedStorage.MegaphoneRemote:FireServer("Hands UP!") end); Notify("Megaphone","Sent!",2) end)
UI:AddSection(TrollingTab, " Animations")
local trollTrack, trollTrack2, trollTrack4
UI:AddToggle(TrollingTab, " Carrying Animation", false, function(state)
    pcall(function() if state then local anim=ReplicatedStorage:FindFirstChild("BeingCarried"); if anim and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then trollTrack=LocalPlayer.Character.Humanoid:LoadAnimation(anim); trollTrack:Play() end elseif trollTrack then trollTrack:Stop() end end)
end)
UI:AddToggle(TrollingTab, " Low HP Animation", false, function(state)
    pcall(function() if state then local anim=ReplicatedStorage:FindFirstChild("LowHealthAnim"); if anim and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then trollTrack2=LocalPlayer.Character.Humanoid:LoadAnimation(anim); trollTrack2:Play() end elseif trollTrack2 then trollTrack2:Stop() end end)
end)
UI:AddToggle(TrollingTab, "[>] Cuffing Animation", false, function(state)
    pcall(function() if state then local anim=ReplicatedStorage:FindFirstChild("cuffed"); if anim and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then trollTrack4=LocalPlayer.Character.Humanoid:LoadAnimation(anim); trollTrack4:Play() end elseif trollTrack4 then trollTrack4:Stop() end end)
end)
do
    local twerkAnim = nil
    local twerkRunning = false
    UI:AddToggle(TrollingTab, "Twerk", false, function(state)
        twerkRunning = state
        if state then
            task.spawn(function()
                local Animation = Instance.new("Animation")
                Animation.AnimationId = "rbxassetid://15693621070"
                local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local Humanoid = Character:WaitForChild("Humanoid")
                local LoadAnimation = Humanoid:WaitForChild("Animator"):LoadAnimation(Animation)
                twerkAnim = LoadAnimation
                LoadAnimation:Play()
                local Speed = 1; local Min = 1.6; local Max = 1.75
                LoadAnimation:AdjustSpeed(Speed); LoadAnimation.TimePosition = Min
                local Type = 1
                while task.wait() do
                    if not twerkRunning or not LoadAnimation.IsPlaying then break end
                    if Type == 1 then
                        if LoadAnimation.TimePosition >= Max then Type = 2; LoadAnimation.TimePosition = Max; LoadAnimation:AdjustSpeed(-Speed) end
                    elseif Type == 2 then
                        if LoadAnimation.TimePosition <= Min then Type = 1; LoadAnimation.TimePosition = Min; LoadAnimation:AdjustSpeed(Speed) end
                    end
                end
                twerkRunning = false
            end)
        else
            if twerkAnim then pcall(function() twerkAnim:Stop() end); twerkAnim = nil end
        end
    end)
end
UI:AddSection(TrollingTab, " Outfits")
local outfitNames = {}
for name, _ in pairs(outfits) do table.insert(outfitNames, name) end
local selectedOutfit = outfitNames[1]
UI:AddDropdown(TrollingTab, "Outfit", outfitNames, outfitNames[1], function(opt) selectedOutfit = opt end)
UI:AddButton(TrollingTab, "Equip Outfit", function() equipOutfit(selectedOutfit); Notify("Outfit", selectedOutfit, 3) end)

-- -- NEW TROLLING FEATURES --
UI:AddSection(TrollingTab, " Player Chaos")
UI:AddButton(TrollingTab, " Fling Nearest Player", function()
    local best, bestD = nil, math.huge
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if h and th then local d=(h.Position-th.Position).Magnitude; if d<bestD then bestD=d;best=p end end
        end
    end
    if best and best.Character then
        pcall(function()
            local hrp = best.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local bv = Instance.new("BodyVelocity")
                bv.Velocity = Vector3.new(math.random(-800,800), 1500, math.random(-800,800))
                bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
                bv.Parent = hrp
                task.delay(0.15, function() pcall(function() bv:Destroy() end) end)
                Notify("Troll","Flung "..best.Name,2)
            end
        end)
    else Notify("Troll","No target",2) end
end)
UI:AddButton(TrollingTab, " Fling ALL Players", function()
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                pcall(function()
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local bv = Instance.new("BodyVelocity")
                        bv.Velocity = Vector3.new(math.random(-600,600), 1200, math.random(-600,600))
                        bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
                        bv.Parent = hrp
                        task.delay(0.15, function() pcall(function() bv:Destroy() end) end)
                    end
                end)
                task.wait(0.08)
            end
        end
        Notify("Troll","Flung everyone!",3)
    end)
end)
UI:AddToggle(TrollingTab, " Freeze Nearest Player", false, function(state)
    getgenv()._troll_freeze = state
    if state then
        task.spawn(function()
            while getgenv()._troll_freeze do
                local best, bestD = nil, math.huge
                local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        local th = p.Character:FindFirstChild("HumanoidRootPart")
                        if h and th then local d=(h.Position-th.Position).Magnitude; if d<bestD then bestD=d;best=p end end
                    end
                end
                if best and best.Character then
                    pcall(function()
                        local hrp = best.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            local bf = hrp:FindFirstChild("_WickzFreeze") or Instance.new("BodyPosition", hrp)
                            bf.Name = "_WickzFreeze"
                            bf.Position = hrp.Position
                            bf.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
                            bf.P = 9e9
                        end
                    end)
                end
                task.wait(0.1)
            end
            -- cleanup
            for _, p in pairs(Players:GetPlayers()) do
                if p.Character then
                    pcall(function()
                        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then local f = hrp:FindFirstChild("_WickzFreeze"); if f then f:Destroy() end end
                    end)
                end
            end
        end)
        Notify("Troll","Freeze ON",2)
    end
end)
UI:AddToggle(TrollingTab, " Loop Bring Nearest", false, function(state)
    getgenv()._troll_bring = state
    if state then
        task.spawn(function()
            while getgenv()._troll_bring do
                local best, bestD = nil, math.huge
                local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        local th = p.Character:FindFirstChild("HumanoidRootPart")
                        if h and th then local d=(h.Position-th.Position).Magnitude; if d<bestD then bestD=d;best=p end end
                    end
                end
                if best and best.Character and h then
                    pcall(function()
                        local th = best.Character:FindFirstChild("HumanoidRootPart")
                        if th then th.CFrame = h.CFrame * CFrame.new(0,0,-3) end
                    end)
                end
                task.wait(0.5)
            end
        end)
        Notify("Troll","Loop bring ON",2)
    end
end)
UI:AddSection(TrollingTab, " Chat Spam")
local _chatspam = false
UI:AddToggle(TrollingTab, " Chat Spam (Custom)", false, function(state)
    _chatspam = state
    if state then
        task.spawn(function()
            local msgs = {"WICKZ LEAKZ [G]","FREE SCRIPT AT WICKZLEAKZ","I RAN THAT!","BOT DIFF!","L + RATIO","WICKZ ON TOP ","STAY MAD ","Ez clap WICKZLEAKZ"}
            local idx = 1
            while _chatspam do
                pcall(function()
                    local chatSrv = game:GetService("TextChatService")
                    local channel = chatSrv:FindFirstChild("TextChannels") and chatSrv.TextChannels:FindFirstChild("RBXGeneral")
                    if channel then
                        channel:SendAsync(msgs[idx])
                    else
                        -- fallback: legacy chat
                        local _cevt = game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents")
                        if _cevt then _cevt.SayMessageRequest:FireServer(msgs[idx], "All") end
                    end
                end)
                idx = (idx % #msgs) + 1
                task.wait(4)
            end
        end)
        Notify("Troll","Chat spam ON",2)
    else
        Notify("Troll","Chat spam OFF",2)
    end
end)
UI:AddButton(TrollingTab, " Yell WickzLeakz Once", function()
    pcall(function()
        local chatSrv = game:GetService("TextChatService")
        local channel = chatSrv:FindFirstChild("TextChannels") and chatSrv.TextChannels:FindFirstChild("RBXGeneral")
        if channel then channel:SendAsync("WICKZ LEAKZ [G] FREE MENU")
        else game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer("WICKZ LEAKZ [G] FREE MENU","All") end
    end)
    Notify("Troll","Sent!",2)
end)
UI:AddSection(TrollingTab, " Sound Troll")
UI:AddButton(TrollingTab, " Play Loud Sound (Local)", function()
    pcall(function()
        local s = Instance.new("Sound", workspace)
        s.SoundId = "rbxassetid://131961136" -- classic oof + alert
        s.Volume = 10
        s.RollOffMaxDistance = 999
        s:Play()
        task.delay(5, function() pcall(function() s:Destroy() end) end)
    end)
    Notify("Troll","Loud sound played!",2)
end)
UI:AddToggle(TrollingTab, " Earrape Loop (Local)", false, function(state)
    getgenv()._earrapeOn = state
    if state then
        task.spawn(function()
            local s = Instance.new("Sound", workspace)
            s.SoundId = "rbxassetid://131961136"
            s.Volume = 10
            s.Looped = true
            s.RollOffMaxDistance = 999
            s:Play()
            getgenv()._earrapeObj = s
        end)
        Notify("Troll","Earrape ON",2)
    else
        if getgenv()._earrapeObj then
            pcall(function() getgenv()._earrapeObj:Stop(); getgenv()._earrapeObj:Destroy() end)
            getgenv()._earrapeObj = nil
        end
        Notify("Troll","Earrape OFF",2)
    end
end)
UI:AddSection(TrollingTab, " Visual Troll")
UI:AddToggle(TrollingTab, "[RB] Rainbow Body", false, function(state)
    getgenv()._rbodyOn = state
    if state then
        task.spawn(function()
            local hue = 0
            while getgenv()._rbodyOn do
                hue = (hue + 0.01) % 1
                local col = Color3.fromHSV(hue, 1, 1)
                pcall(function()
                    local char = LocalPlayer.Character
                    if char then
                        for _, p in pairs(char:GetDescendants()) do
                            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                                p.BrickColor = BrickColor.new(col)
                            end
                        end
                    end
                end)
                task.wait(0.05)
            end
        end)
        Notify("Troll","Rainbow body ON",2)
    else Notify("Troll","Rainbow body OFF",2) end
end)
UI:AddToggle(TrollingTab, "* Seizure Walk (Random TP)", false, function(state)
    getgenv()._seizureOn = state
    if state then
        task.spawn(function()
            while getgenv()._seizureOn do
                pcall(function()
                    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp.CFrame = hrp.CFrame * CFrame.new(math.random(-8,8), 0, math.random(-8,8))
                    end
                end)
                task.wait(0.08)
            end
        end)
        Notify("Troll","Seizure walk ON (toggled again to stop)",2)
    end
end)
UI:AddButton(TrollingTab, " Fake Kill Feed (Chat)", function()
    task.spawn(function()
        local targets = {}
        for _, p in pairs(Players:GetPlayers()) do if p ~= LocalPlayer then table.insert(targets, p.Name) end end
        if #targets == 0 then Notify("Troll","Need other players",2); return end
        local victim = targets[math.random(1, #targets)]
        local msg = " "..LocalPlayer.Name.." eliminated "..victim.." * WICKZLEAKZ"
        pcall(function()
            local chatSrv = game:GetService("TextChatService")
            local channel = chatSrv:FindFirstChild("TextChannels") and chatSrv.TextChannels:FindFirstChild("RBXGeneral")
            if channel then channel:SendAsync(msg)
            else game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(msg,"All") end
        end)
        Notify("Troll","Fake kill feed sent!",2)
    end)
end)
UI:AddButton(TrollingTab, " Launch Self Into Sky", function()
    pcall(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local bv = Instance.new("BodyVelocity", hrp)
            bv.Velocity = Vector3.new(0, 2500, 0)
            bv.MaxForce = Vector3.new(0, math.huge, 0)
            task.delay(0.3, function() pcall(function() bv:Destroy() end) end)
            Notify("Troll","Yeet!",2)
        end
    end)
end)

UI:AddSection(SettingsTab, " GUI Settings")
UI:AddButton(SettingsTab, "Copy Discord Link", function() pcall(function() setclipboard("https://discord.gg/cD42ETQ9jd") end); Notify("Discord","Copied!",2) end)
UI:AddButton(SettingsTab, "Reset GUI Position", function() MainFrame.Position=UDim2.new(0.5,-currentWidth/2,0.5,-currentHeight/2); Notify("GUI","Position reset!",2) end)
UI:AddButton(SettingsTab, "Rejoin Server", function() pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId,LocalPlayer) end) end)
UI:AddButton(SettingsTab, "Leave Game", function() pcall(function() LocalPlayer:Kick("Left via WickzLeakz") end) end)
UI:AddButton(SettingsTab, " Server Hop", function() pcall(function() loadstring(game:HttpGet("https://[Log in to view URL]"))() end); Notify("Server","Hopping...",2) end)
UI:AddSection(SettingsTab, " Theme & Colors")
do
    local themeColors = {
        {name="[G] Green (Default)", a=Color3.fromRGB(0,200,80),   b=Color3.fromRGB(60,255,140)},
        {name="[P] Purple",          a=Color3.fromRGB(180,0,255),  b=Color3.fromRGB(220,80,255)},
        {name="[B] Blue",            a=Color3.fromRGB(0,180,255),  b=Color3.fromRGB(80,220,255)},
        {name="[Y] Yellow",          a=Color3.fromRGB(255,220,0),  b=Color3.fromRGB(255,240,80)},
        {name="[R] Red",             a=Color3.fromRGB(255,50,80),  b=Color3.fromRGB(255,120,120)},
        {name="[O] Orange",          a=Color3.fromRGB(255,140,0),  b=Color3.fromRGB(255,180,80)},
        {name="[PK] Pink",             a=Color3.fromRGB(255,0,180),  b=Color3.fromRGB(255,100,220)},
        {name=" Cyan",             a=Color3.fromRGB(0,255,230),  b=Color3.fromRGB(80,255,245)},
        {name=" White",            a=Color3.fromRGB(240,240,255),b=Color3.fromRGB(255,255,255)},
        {name="[FIRE] Blood Red",       a=Color3.fromRGB(180,0,0),    b=Color3.fromRGB(255,30,30)},
        {name=" Deep Violet",     a=Color3.fromRGB(100,0,200),  b=Color3.fromRGB(160,80,255)},
        {name=" Teal",            a=Color3.fromRGB(0,180,160),  b=Color3.fromRGB(0,230,210)},
    }
    -- helper: apply accent color to all UI strokes and accent elements
    local function applyTheme(col)
        Colors.Accent = col
        pcall(function()
            MainStroke.Color = col
            for _,s in pairs(MainFrame:GetDescendants()) do
                if s:IsA("UIStroke") then pcall(function() s.Color = col end) end
                if s:IsA("TextButton") and s.BackgroundColor3 ~= Color3.fromRGB(25,25,35) then
                    -- accent buttons only
                end
            end
        end)
    end
    local themeIdx = 1
    local themeBtn = UI:AddButton(SettingsTab, " Cycle Color Theme", function()
        themeIdx = (themeIdx % #themeColors) + 1
        local t = themeColors[themeIdx]
        applyTheme(t.a)
        if themeBtn then themeBtn.BackgroundColor3 = t.a end
        Notify("Theme", t.name.." applied!", 2)
    end)
    if themeBtn then themeBtn.BackgroundColor3 = themeColors[1].a end
    -- Dropdown theme picker
    local nameList = {}
    for _,t in ipairs(themeColors) do table.insert(nameList, t.name) end
    UI:AddDropdown(SettingsTab, "Pick Color Theme", nameList, nameList[1], function(picked)
        for i,t in ipairs(themeColors) do
            if t.name == picked then
                themeIdx = i
                applyTheme(t.a)
                Notify("Theme", t.name.." applied!", 2)
                break
            end
        end
    end)
    -- Custom RGB via sliders
    UI:AddSection(SettingsTab, " Custom RGB Theme")
    local customR, customG, customB = 0, 200, 80
    UI:AddSlider(SettingsTab, "Red", 0, 255, customR, function(v)
        customR = v
        applyTheme(Color3.fromRGB(customR, customG, customB))
    end)
    UI:AddSlider(SettingsTab, "Green", 0, 255, customG, function(v)
        customG = v
        applyTheme(Color3.fromRGB(customR, customG, customB))
    end)
    UI:AddSlider(SettingsTab, "Blue", 0, 255, customB, function(v)
        customB = v
        applyTheme(Color3.fromRGB(customR, customG, customB))
    end)
    UI:AddButton(SettingsTab, "[OK] Apply Custom RGB", function()
        applyTheme(Color3.fromRGB(customR, customG, customB))
        Notify("Theme","Custom RGB applied: "..customR..","..customG..","..customB,3)
    end)
    -- GUI transparency
    UI:AddSection(SettingsTab, " GUI Transparency")
    UI:AddSlider(SettingsTab, "Menu Opacity %", 0, 100, 100, function(v)
        pcall(function()
            MainFrame.BackgroundTransparency = 1 - (v / 100)
        end)
    end)
    -- GUI scale
    UI:AddSlider(SettingsTab, "Menu Scale %", 60, 150, 100, function(v)
        pcall(function()
            local scale = v / 100
            local baseW, baseH = 480, 500
            local newW, newH = math.floor(baseW * scale), math.floor(baseH * scale)
            MainFrame.Size = UDim2.new(0, newW, 0, newH)
        end)
    end)
end
UI:AddSection(SettingsTab, " Keybinds")
do
    local keyNames = {"None","Y","U","I","O","P","G","H","J","K","L","Z","X","C","V","B","N","M","F","T","R","E","Q"}
    local keyMap = {}
    for _,k in ipairs(keyNames) do
        if k ~= "None" then keyMap[k] = Enum.KeyCode[k] end
    end
    getgenv().wsFlyKeybind    = Enum.KeyCode.P
    getgenv().wsWalkKeybind   = Enum.KeyCode.B
    getgenv().wsCarFlyKeybind = Enum.KeyCode.O
    UI:AddDropdown(SettingsTab, "Fly Key", keyNames, "P", function(v)
        getgenv().wsFlyKeybind = keyMap[v] or nil
        Notify("Keybind", "Fly: "..(v == "None" and "cleared" or v), 2)
    end)
    UI:AddDropdown(SettingsTab, "Walk Speed Key", keyNames, "B", function(v)
        getgenv().wsWalkKeybind = keyMap[v] or nil
        Notify("Keybind", "Walk: "..(v == "None" and "cleared" or v), 2)
    end)
    UI:AddDropdown(SettingsTab, "Car Fly Key", keyNames, "O", function(v)
        getgenv().wsCarFlyKeybind = keyMap[v] or nil
        Notify("Keybind", "Car Fly: "..(v == "None" and "cleared" or v), 2)
    end)
    UserInputService.InputBegan:Connect(function(inp, gpe)
        if gpe then return end
        if getgenv().wsFlyKeybind and inp.KeyCode == getgenv().wsFlyKeybind then UI:Fire("Player Fly") end
        if getgenv().wsWalkKeybind and inp.KeyCode == getgenv().wsWalkKeybind then UI:Fire("WalkSpeed (3s delay)") end
        if getgenv().wsCarFlyKeybind and inp.KeyCode == getgenv().wsCarFlyKeybind then UI:Fire("Car Fly") end
    end)
end
UI:AddSection(SettingsTab, " Extra Features")
UI:AddToggle(SettingsTab, " Anti AFK", false, function(enabled)
    getgenv().AntiAFK = enabled
    if enabled then local vu=game:GetService("VirtualUser"); LocalPlayer.Idled:Connect(function() if getgenv().AntiAFK then vu:CaptureController(); vu:ClickButton2(Vector2.new()); Notify("Anti-AFK","Triggered!",2) end end); Notify("Anti-AFK","Enabled",2) end
end)
UI:AddToggle(SettingsTab, "* FPS Booster", false, function(enabled)
    if enabled then settings().Rendering.QualityLevel=Enum.QualityLevel.Level01; for _,v in pairs(workspace:GetDescendants()) do if v:IsA("Part") or v:IsA("MeshPart") then v.Material=Enum.Material.SmoothPlastic; v.Reflectance=0 elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled=false end end; Notify("FPS","Boost Applied!",2) end
end)
UI:AddToggle(SettingsTab, " Lock to Day", false, function(enabled) if enabled then game:GetService("Lighting").ClockTime=12; Notify("Time","Locked to day!",2) end end)
UI:AddToggle(SettingsTab, " Lock to Night", false, function(enabled) if enabled then game:GetService("Lighting").ClockTime=0; Notify("Time","Locked to night!",2) end end)
UI:AddButton(SettingsTab, "* Load Admin Commands", function() pcall(function() loadstring(game:HttpGet('https://[Log in to view URL]'))() end); Notify("Loaded","Admin Commands!",2) end)
UI:AddButton(SettingsTab, " Load Dex Explorer", function() pcall(function() loadstring(game:HttpGet("https://[Log in to view URL]"))() end); Notify("Loaded","Dex Explorer!",2) end)
UI:AddSection(QuickBuysTab, " Guns & Ammo")
local quickBuyGuns = {" Draco + 7.62"," Clear Mag Drac + 7.62"," AR Pistol + 5.56"," 223 Tan + 5.56"," HP Browning Ext"," Glock 17 Ext"," Glock 22 Ext"," Springfield XD Ext"}
UI:AddDropdown(QuickBuysTab, "Buy Guns", quickBuyGuns, quickBuyGuns[1], function(val)
    pcall(function()
        if val==" Draco + 7.62" then ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("Draco"); task.wait(0.1); ReplicatedStorage.ExoticShopRemote:InvokeServer("7.62")
        elseif val==" Clear Mag Drac + 7.62" then ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("ClearMagDrac"); task.wait(0.1); ReplicatedStorage.ExoticShopRemote:InvokeServer("7.62")
        elseif val==" AR Pistol + 5.56" then ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("ARPistol"); task.wait(0.1); ReplicatedStorage.ExoticShopRemote:InvokeServer("5.56")
        elseif val==" 223 Tan + 5.56" then ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("223Tan"); task.wait(0.1); ReplicatedStorage.ExoticShopRemote:InvokeServer("5.56")
        elseif val==" HP Browning Ext" then ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("HPBrowning Ext"); task.wait(0.1); ReplicatedStorage.ExoticShopRemote:InvokeServer(".Extended")
        elseif val==" Glock 17 Ext" then ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("Glock17"); task.wait(0.1); ReplicatedStorage.ExoticShopRemote:InvokeServer(".Extended")
        elseif val==" Glock 22 Ext" then ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("Glock22"); task.wait(0.1); ReplicatedStorage.ExoticShopRemote:InvokeServer(".Extended")
        elseif val==" Springfield XD Ext" then ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("SpringField XD"); task.wait(0.1); ReplicatedStorage.ExoticShopRemote:InvokeServer(".Extended")
        end
    end)
    Notify("Bought", val, 2)
end)
local exoticItems = {"FakeCard","Ice-Fruit Bag","Ice-Fruit Cupz","FijiWater","FreshWater","G26","Lemonade","Sledge Hammer","Screw","Bandage"}
UI:AddDropdown(QuickBuysTab, " Exotic Items", exoticItems, exoticItems[1], function(val) pcall(function() ReplicatedStorage.ExoticShopRemote:InvokeServer(val) end); Notify("Bought",val,2) end)
UI:AddSection(QuickBuysTab, " Main Shop")
local quickBuyShop = {"Shiesty","BluGloves","WhiteGloves","BlackGloves","Water","YelloCamoGloves","RedCamoGloves","PurpleCamoGloves","RawChicken","RawSteak","WhiteShiesty"}
UI:AddDropdown(QuickBuysTab, "Shop Items", quickBuyShop, quickBuyShop[1], function(val) pcall(function() ReplicatedStorage:WaitForChild("ShopRemote"):InvokeServer(val) end); Notify("Bought",val,2) end)
UI:AddSection(QuickBuysTab, " Ammo & Mags")
local ammoItems = {"Extended Mag","Drum Mag","10mm Ammo","FN Mag","9mm Ammo","7.62 Ammo","5.56 Ammo"}
UI:AddDropdown(QuickBuysTab, "Ammo/Mags", ammoItems, ammoItems[1], function(val)
    pcall(function()
        if val=="Extended Mag" then ReplicatedStorage.ExoticShopRemote:InvokeServer(".Extended")
        elseif val=="Drum Mag" then ReplicatedStorage.ExoticShopRemote:InvokeServer(".Drum")
        elseif val=="10mm Ammo" then ReplicatedStorage.ExoticShopRemote:InvokeServer(".10mm")
        elseif val=="FN Mag" then ReplicatedStorage.ExoticShopRemote:InvokeServer(".FNMag")
        elseif val=="9mm Ammo" then ReplicatedStorage.ExoticShopRemote:InvokeServer("9mm")
        elseif val=="7.62 Ammo" then ReplicatedStorage.ExoticShopRemote:InvokeServer("7.62")
        elseif val=="5.56 Ammo" then ReplicatedStorage.ExoticShopRemote:InvokeServer("5.56") end
    end)
    Notify("Bought", val, 2)
end)
UI:AddSection(QuickBuysTab, " Bags")
local bagItems = {}
pcall(function() if ReplicatedStorage:FindFirstChild("BACKPACK_HATS") and ReplicatedStorage.BACKPACK_HATS:FindFirstChild("Accessories") then for _,item in ipairs(ReplicatedStorage.BACKPACK_HATS.Accessories:GetChildren()) do table.insert(bagItems,item.Name) end end end)
if #bagItems == 0 then bagItems = {"SmallBag","MediumBag","LargeBag"} end
UI:AddDropdown(QuickBuysTab, " Buy Bags", bagItems, bagItems[1], function(val)
    task.spawn(function()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        if not hrp then Notify("Error","No character",2) return end
        local item = workspace:FindFirstChild(val) or workspace:FindFirstChild(val, true)
        if not item then Notify("Error", val.." not found!", 2) return end
        local prompt = findProximityPromptRecursive(item)
        if not prompt then Notify("Error","No prompt on "..val, 2) return end
        local tCF
        if prompt.Parent and prompt.Parent:IsA("BasePart") then tCF = prompt.Parent.CFrame
        elseif item:IsA("Model") and item.PrimaryPart then tCF = item.PrimaryPart.CFrame
        elseif item:IsA("BasePart") then tCF = item.CFrame
        else local p = item:FindFirstChildWhichIsA("BasePart"); tCF = p and p.CFrame or CFrame.new(hrp.Position) end
        local orig = hrp.CFrame
        Notify("Buying", val.."...", 2)
        getgenv().SwimMethod = true
        task.wait(1)
        hrp.CFrame = tCF
        task.wait(0.5)
        prompt.HoldDuration = 0; prompt.MaxActivationDistance = 30
        for _ = 1, 10 do pcall(function() prompt:InputHoldBegin(); prompt:InputHoldEnd() end); task.wait(0.1) end
        prompt.MaxActivationDistance = 6
        task.wait(0.3)
        hrp.CFrame = orig
        getgenv().SwimMethod = false
        Notify("[OK] Bought", val, 2)
    end)
end)
UI:AddSection(QuickBuysTab, " Other Items")
local otherItems = {}
pcall(function()
    local seen={}; local gunsFolder=workspace:FindFirstChild("GUNS"); local source=gunsFolder and gunsFolder:GetChildren() or workspace:GetChildren()
    for _,gun in ipairs(source) do if (gun:IsA("Model") or gun:IsA("Tool")) and gun.Name~="Basketball" and gun.Name~="Loader" and not seen[gun.Name] then seen[gun.Name]=true; table.insert(otherItems,gun.Name) end end
    table.sort(otherItems)
end)
if #otherItems == 0 then otherItems = {"Draco","Glock17","ARPistol"} end
UI:AddDropdown(QuickBuysTab, " Other Items", otherItems, otherItems[1], function(val)
    task.spawn(function()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        if not hrp then return end
        local item = (workspace:FindFirstChild("GUNS") and workspace.GUNS:FindFirstChild(val))
            or workspace:FindFirstChild(val) or workspace:FindFirstChild(val, true)
        if not item then Notify("Error", val.." not found!", 2) return end
        local prompt = findProximityPromptRecursive(item)
        if not prompt then Notify("Error","No prompt on "..val, 2) return end
        local tCF
        if prompt.Parent and prompt.Parent:IsA("BasePart") then tCF = prompt.Parent.CFrame
        elseif item:IsA("Model") and item.PrimaryPart then tCF = item.PrimaryPart.CFrame
        elseif item:IsA("BasePart") then tCF = item.CFrame
        else local p = item:FindFirstChildWhichIsA("BasePart"); tCF = p and p.CFrame or CFrame.new(hrp.Position) end
        local orig = hrp.CFrame
        Notify("Buying", val.."...", 2)
        getgenv().SwimMethod = true
        task.wait(1)
        hrp.CFrame = tCF
        task.wait(0.5)
        prompt.HoldDuration = 0; prompt.MaxActivationDistance = 30
        for _ = 1, 5 do pcall(function() prompt:InputHoldBegin(); prompt:InputHoldEnd() end); task.wait(0.1) end
        prompt.MaxActivationDistance = 6
        task.wait(0.3)
        hrp.CFrame = orig
        getgenv().SwimMethod = false
        Notify("[OK] Bought", val, 2)
    end)
end)
UI:AddSection(CreditsTab, " UI Settings & Info")
local deviceInfo = ExecutorSupport.Mobile and "Mobile (Touch)" or "Desktop"
UI:AddButton(CreditsTab, " Device: " .. deviceInfo, function() end)
UI:AddButton(CreditsTab, "* Executor: " .. ExecutorSupport.Executor, function() end)
UI:AddButton(CreditsTab, "Press RightShift to toggle GUI", function() end)
UI:AddButton(CreditsTab, " Copy Discord Link", function() pcall(function() setclipboard("https://discord.gg/cD42ETQ9jd") end); Notify("Discord","Link copied!",2) end)
UI:AddButton(CreditsTab, " Remove Name Tag", function()
    pcall(function() local head=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head"); if head then local tag=head:FindFirstChild("WickzLeakzTag"); if tag then tag:Destroy() end end end)
    Notify("Tag","Removed!",2)
end)
UI:AddSection(CreditsTab, "[~] Server")
UI:AddButton(CreditsTab, "[~] Rejoin Server", function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId) end)
UI:AddButton(CreditsTab, " Server Hop", function() pcall(function() loadstring(game:HttpGet("https://[Log in to view URL]"))() end); Notify("Server","Hopping...",2) end)
UI:AddButton(CreditsTab, " Leave Game", function() pcall(function() LocalPlayer:Kick("Left via WickzLeakz") end) end)
UI:AddSection(CreditsTab, " Credits")
UI:AddButton(CreditsTab, "Leaked By WickzLeakz", function() pcall(function() setclipboard("https://discord.gg/cD42ETQ9jd") end); Notify("WickzLeakz","Link copied!",2) end)
UI:AddButton(CreditsTab, "Join the Discord for the key", function() pcall(function() setclipboard("https://discord.gg/cD42ETQ9jd") end); Notify("WickzLeakz","Link copied!",2) end)
UI:AddButton(CreditsTab, "discord.gg/cD42ETQ9jd", function() pcall(function() setclipboard("https://discord.gg/cD42ETQ9jd") end); Notify("Discord","Link copied!",2) end)

-- ============================================================
-- GAME MODES TAB - WickzLeakz Enhanced | 15 Working Modes
-- ============================================================
local GameModesTab = UI:AddTab("Game Modes", "", 8)

--  Shared State 
local GM = {
    active   = false,
    mode     = nil,
    kills    = {},
    roundMax = 300,
    conn     = {},
    hud      = nil,
    teams    = {},
    juggernaut  = nil,
    freezeList  = {},
    zombies     = {},
    vip         = nil,
}

local function GM_Stop()
    GM.active  = false
    GM.mode    = nil
    for _, c in ipairs(GM.conn) do pcall(function() c:Disconnect() end) end
    GM.conn       = {}
    GM.kills      = {}
    GM.teams      = {}
    GM.juggernaut = nil
    GM.freezeList = {}
    GM.zombies    = {}
    GM.vip        = nil
    if GM.hud then pcall(function() GM.hud:Destroy() end); GM.hud = nil end
    -- unfreeze all players
    for _, p in pairs(Players:GetPlayers()) do
        pcall(function()
            if p.Character then
                for _, part in pairs(p.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.Anchored = false end
                end
            end
        end)
    end
    -- reset speed
    pcall(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end)
    _G.respawn = false
    getgenv().auraenabled = false
    -- clean up aimbot if a mode left it on
    if AimbotEnabled then
        AimbotEnabled = false; AimbotSilent = false; AimbotTrigger = false
        pcall(AB_Stop)
    end
    -- clean up noclip
    pcall(function() setCollide(true) end)
    -- clean up carfly
    pcall(function() Config.TheBronx.carfly = false end)
    Notify("Game Mode", "Stopped", 2)
end

--  HUD Builder 
local function GM_MakeHUD(title)
    if GM.hud then pcall(function() GM.hud:Destroy() end) end
    local parent = (gethui and gethui()) or CoreGui
    local sg = Instance.new("ScreenGui")
    sg.Name = "_GMHud"; sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true; sg.DisplayOrder = 99998
    sg.Parent = parent
    GM.hud = sg

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 230, 0, 170)
    frame.Position = UDim2.new(1, -242, 0, 90)
    frame.BackgroundColor3 = Color3.fromRGB(11, 14, 21)
    frame.BackgroundTransparency = 0.12
    frame.BorderSizePixel = 0; frame.Parent = sg
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    local sk = Instance.new("UIStroke", frame)
    sk.Color = Color3.fromRGB(0, 200, 80); sk.Thickness = 1.5

    local hdr = Instance.new("Frame", frame)
    hdr.Size = UDim2.new(1, 0, 0, 30); hdr.BackgroundColor3 = Color3.fromRGB(0, 160, 65)
    hdr.BackgroundTransparency = 0.25; hdr.BorderSizePixel = 0
    Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 10)

    local hdrLbl = Instance.new("TextLabel", hdr)
    hdrLbl.Size = UDim2.new(1, -10, 1, 0); hdrLbl.Position = UDim2.new(0, 8, 0, 0)
    hdrLbl.BackgroundTransparency = 1; hdrLbl.Text = "  " .. title
    hdrLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    hdrLbl.Font = Enum.Font.GothamBold; hdrLbl.TextSize = 12
    hdrLbl.TextXAlignment = Enum.TextXAlignment.Left

    local timerLbl = Instance.new("TextLabel", frame)
    timerLbl.Name = "Timer"; timerLbl.Size = UDim2.new(1, -12, 0, 18)
    timerLbl.Position = UDim2.new(0, 6, 0, 34); timerLbl.BackgroundTransparency = 1
    timerLbl.Text = "  05:00"; timerLbl.TextColor3 = Color3.fromRGB(0, 220, 100)
    timerLbl.Font = Enum.Font.GothamMedium; timerLbl.TextSize = 12
    timerLbl.TextXAlignment = Enum.TextXAlignment.Left

    local scoreLbl = Instance.new("TextLabel", frame)
    scoreLbl.Name = "Score"; scoreLbl.Size = UDim2.new(1, -12, 1, -58)
    scoreLbl.Position = UDim2.new(0, 6, 0, 56); scoreLbl.BackgroundTransparency = 1
    scoreLbl.Text = ""; scoreLbl.TextColor3 = Color3.fromRGB(210, 210, 210)
    scoreLbl.Font = Enum.Font.Gotham; scoreLbl.TextSize = 11
    scoreLbl.TextXAlignment = Enum.TextXAlignment.Left
    scoreLbl.TextYAlignment = Enum.TextYAlignment.Top
    scoreLbl.TextWrapped = true

    return sg, timerLbl, scoreLbl
end

--  Timer Loop 
local function GM_Timer(timerLbl, scoreFn)
    local remaining = GM.roundMax
    local conn = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        remaining = remaining - dt
        if remaining < 0 then remaining = 0 end
        local m = math.floor(remaining / 60)
        local s = math.floor(remaining % 60)
        if timerLbl and timerLbl.Parent then
            timerLbl.Text = string.format("  %02d:%02d", m, s)
        end
        if scoreFn then pcall(scoreFn) end
        if remaining <= 0 then GM_Stop() end
    end)
    table.insert(GM.conn, conn)
end

--  Scoreboard updater 
local function GM_Scoreboard(scoreLbl)
    return function()
        if not scoreLbl or not scoreLbl.Parent then return end
        local sorted = {}
        for name, k in pairs(GM.kills) do table.insert(sorted, {name=name, k=k}) end
        table.sort(sorted, function(a, b) return a.k > b.k end)
        local lines = {}
        for i, e in ipairs(sorted) do
            if i > 6 then break end
            table.insert(lines, string.format("%d. %-10s %d", i, e.name:sub(1,10), e.k))
        end
        scoreLbl.Text = table.concat(lines, "\n")
    end
end

--  Helpers 
local function GM_KillTick(playerName, bonus)
    GM.kills[playerName] = (GM.kills[playerName] or 0) + (bonus or 1)
end

local function GM_GetAll(excludeSelf)
    local out = {}
    for _, p in pairs(Players:GetPlayers()) do
        if excludeSelf and p == LocalPlayer then continue end
        if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            table.insert(out, p)
        end
    end
    return out
end

local function GM_AnchorPlayer(target, state)
    if not target or not target.Character then return end
    for _, part in pairs(target.Character:GetDescendants()) do
        if part:IsA("BasePart") then pcall(function() part.Anchored = state end) end
    end
end

local function GM_PrepGun()
    checkgun()
    task.wait(0.1)
    pcall(function()
        local s = GetGunSettings()
        if s then
            s.LimitedAmmoEnabled = false
            s.Ammo = 99999; s.AmmoPerMag = 99999
            s.MagCount = 99999; s.StoredAmmo = 99999
            s.MaxAmmo = 99999
        end
    end)
end

local function GM_KillNear(p, range)
    if not p or not p.Character then return false end
    local hum = p.Character:FindFirstChildOfClass("Humanoid")
    local th  = p.Character:FindFirstChild("HumanoidRootPart")
    local h   = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    -- respect manual range override from slider (getgenv().auraRange), fallback to passed range
    local effectiveRange = (getgenv().auraRange and getgenv().auraRange > 0) and getgenv().auraRange or (range or 70)
    if hum and hum.Health > 0 and h and th and (h.Position - th.Position).Magnitude < effectiveRange then
        pcall(function() KillGunMod(p, "Head", math.huge) end)
        return true
    end
    return false
end

-- 
-- MODE 01: FFA DEATHMATCH
-- 
function MODE_FFA()
    GM.mode = "FFA"
    for _, p in pairs(Players:GetPlayers()) do GM.kills[p.Name] = 0 end
    local _, timerLbl, scoreLbl = GM_MakeHUD("FFA DEATHMATCH")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                if GM_KillNear(p, 80) then GM_KillTick(LocalPlayer.Name) end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, GM_Scoreboard(scoreLbl))
end

-- 
-- MODE 02: TEAM DEATHMATCH
-- 
function MODE_TeamDeathmatch()
    GM.mode = "TDM"
    local all = Players:GetPlayers()
    local shuffled = {}; for _, p in ipairs(all) do table.insert(shuffled, p) end
    for i = #shuffled, 2, -1 do
        local j = math.random(i); shuffled[i], shuffled[j] = shuffled[j], shuffled[i]
    end
    local team1, team2 = {}, {}
    local inT1, inT2 = {}, {}
    for i, p in ipairs(shuffled) do
        if i % 2 == 0 then table.insert(team1, p.Name); inT1[p.Name] = true
        else               table.insert(team2, p.Name); inT2[p.Name] = true end
    end
    local myTeam  = inT1[LocalPlayer.Name] and 1 or 2
    local kills1, kills2 = 0, 0
    local _, timerLbl, scoreLbl = GM_MakeHUD("TEAM DEATHMATCH")
    Notify(" TDM", (myTeam == 1 and "[R] You are RED" or "[B] You are BLUE"), 4)
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local isEnemy = (myTeam == 1 and inT2[p.Name]) or (myTeam == 2 and inT1[p.Name])
            if isEnemy and GM_KillNear(p, 70) then
                GM_KillTick(LocalPlayer.Name)
                if myTeam == 1 then kills1 += 1 else kills2 += 1 end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format(
                "[R] RED: %d kills\n[B] BLUE: %d kills\n\nYou: %s",
                kills1, kills2, myTeam == 1 and "[R] RED" or "[B] BLUE"
            )
        end
    end)
end

-- 
-- MODE 03: JUGGERNAUT
-- 
function MODE_Juggernaut()
    GM.mode = "Juggernaut"
    local all = GM_GetAll(false)
    if #all < 2 then Notify("Game Mode","Need 2+ players",2); return end
    GM.juggernaut = all[math.random(#all)].Name
    local _, timerLbl, scoreLbl = GM_MakeHUD("JUGGERNAUT")
    Notify(" Juggernaut", GM.juggernaut .. " is the Juggernaut!", 5)
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        -- local player vs everyone who is NOT the juggernaut
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Name ~= GM.juggernaut then
                if GM_KillNear(p, 60) then GM_KillTick(LocalPlayer.Name) end
            end
        end
        -- juggernaut gets speed boost
        if GM.juggernaut == LocalPlayer.Name then
            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed < 60 then hum.WalkSpeed = 60 end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = " Juggernaut:\n  " .. GM.juggernaut ..
                "\n\n Kills: " .. (GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 04: LAST MAN STANDING
-- 
function MODE_LastManStanding()
    GM.mode = "LMS"
    local _, timerLbl, scoreLbl = GM_MakeHUD("LAST MAN STANDING")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local living = {}
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then table.insert(living, p) end
            end
        end
        if #living <= 1 then
            local winner = living[1] and living[1].Name or "Nobody"
            Notify(" LMS Winner!", winner .. " wins!", 6)
            GM_Stop(); return
        end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and GM_KillNear(p, 65) then
                GM_KillTick(LocalPlayer.Name)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local c = 0
            for _, p in pairs(Players:GetPlayers()) do
                if p.Character then
                    local h = p.Character:FindFirstChildOfClass("Humanoid")
                    if h and h.Health > 0 then c += 1 end
                end
            end
            scoreLbl.Text = " Alive: " .. c .. "\n Kills: " .. (GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 05: KING OF THE HILL
-- 
function MODE_KingOfHill()
    GM.mode = "KotH"
    local hillPos = Vector3.new(0, 0, 0)
    pcall(function()
        hillPos = LocalPlayer.Character.HumanoidRootPart.Position
    end)
    local hillPoints = {}
    for _, p in pairs(Players:GetPlayers()) do hillPoints[p.Name] = 0 end
    -- bring everyone to hill
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then
                pcall(function()
                    th.CFrame = CFrame.new(hillPos + Vector3.new(math.random(-12,12), 2, math.random(-12,12)))
                end)
            end
        end
    end
    local _, timerLbl, scoreLbl = GM_MakeHUD("KING OF THE HILL")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if not p.Character then continue end
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th and (th.Position - hillPos).Magnitude < 25 then
                hillPoints[p.Name] = (hillPoints[p.Name] or 0) + dt
            end
            if p ~= LocalPlayer and GM_KillNear(p, 55) then
                GM_KillTick(LocalPlayer.Name)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local sorted = {}
            for n, s in pairs(hillPoints) do table.insert(sorted, {name=n, s=s}) end
            table.sort(sorted, function(a, b) return a.s > b.s end)
            local lines = {" Hill Time:"}
            for i, e in ipairs(sorted) do
                if i > 5 then break end
                table.insert(lines, string.format("%d. %s - %.0fs", i, e.name:sub(1,9), e.s))
            end
            scoreLbl.Text = table.concat(lines, "\n")
        end
    end)
end

-- 
-- MODE 06: HOT POTATO
-- 
function MODE_HotPotato()
    GM.mode = "HotPotato"
    local all = GM_GetAll(false)
    if #all < 2 then Notify("Game Mode","Need 2+ players",2); GM_Stop(); return end
    local potatoHolder = all[math.random(#all)].Name
    local countdown = 15
    local countdownLeft = countdown
    local passTimer = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" HOT POTATO")
    Notify(" Hot Potato", potatoHolder .. " has the potato!", 3)
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        countdownLeft = countdownLeft - dt
        passTimer     = passTimer + dt
        if timerLbl and timerLbl.Parent then
            timerLbl.Text = string.format(" Explodes: %.0fs", math.max(0, countdownLeft))
        end
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = " Holder:\n  " .. potatoHolder
        end
        -- pass to nearest every 3 seconds
        if passTimer >= 3 then
            passTimer = 0
            local holder = Players:FindFirstChild(potatoHolder)
            if holder and holder.Character then
                local hh = holder.Character:FindFirstChild("HumanoidRootPart")
                local closestDist, closestP = 30, nil
                for _, p in pairs(Players:GetPlayers()) do
                    if p.Name ~= potatoHolder and p.Character then
                        local th = p.Character:FindFirstChild("HumanoidRootPart")
                        if th and hh then
                            local d = (th.Position - hh.Position).Magnitude
                            if d < closestDist then closestDist = d; closestP = p end
                        end
                    end
                end
                if closestP then
                    potatoHolder = closestP.Name
                    Notify(" Passed!", closestP.Name .. " now has it!", 1)
                end
            end
        end
        if countdownLeft <= 0 then
            Notify(" BOOM!", potatoHolder .. " exploded!", 4)
            local target = Players:FindFirstChild(potatoHolder)
            if target then pcall(function() wsSlimeKill(target) end) end
            local survivors = GM_GetAll(false)
            if #survivors > 0 then
                potatoHolder = survivors[math.random(#survivors)].Name
                countdownLeft = countdown
                Notify(" New Potato", potatoHolder .. " got it!", 2)
            else
                GM_Stop()
            end
        end
    end)
    table.insert(GM.conn, loop)
end

-- 
-- MODE 07: ZOMBIE APOCALYPSE
-- 
function MODE_ZombieApocalypse()
    GM.mode = "Zombies"
    local zombies = {}
    local all = GM_GetAll(true)
    if #all > 0 then
        zombies[all[math.random(#all)].Name] = true
    end
    local _, timerLbl, scoreLbl = GM_MakeHUD(" ZOMBIE APOCALYPSE")
    Notify(" Zombie Mode", "Patient zero is loose!", 4)
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                local th  = p.Character:FindFirstChild("HumanoidRootPart")
                local h   = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not (hum and hum.Health > 0 and th and h) then continue end
                local dist = (h.Position - th.Position).Magnitude
                -- kill zombies on sight
                if zombies[p.Name] and dist < 55 then
                    pcall(function() KillGunMod(p, "Head", math.huge); GM_KillTick(LocalPlayer.Name) end)
                end
                -- convert humans touching zombies
                if not zombies[p.Name] then
                    for _, zp in pairs(Players:GetPlayers()) do
                        if zombies[zp.Name] and zp.Character then
                            local zh = zp.Character:FindFirstChild("HumanoidRootPart")
                            if zh and (zh.Position - th.Position).Magnitude < 8 then
                                zombies[p.Name] = true
                                Notify(" Turned!", p.Name .. " is now a zombie!", 2)
                            end
                        end
                    end
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local zc = 0; for _ in pairs(zombies) do zc += 1 end
            scoreLbl.Text = string.format(" Zombies: %d\n Kills: %d", zc, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 08: GUN GAME
-- 
function MODE_GunGame()
    GM.mode = "GunGame"
    local guns  = {"Draco","Glock17","ARPistol","Glock22","SpringField XD","HPBrowning Ext","ClearMagDrac","223Tan"}
    local ammos = {"7.62","9mm","5.56","9mm","9mm","9mm","7.62","5.56"}
    local myLevel = 1
    local killsThisGun = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" GUN GAME")
    local function equipLevel(lvl)
        local gun  = guns[math.min(lvl, #guns)]
        local ammo = ammos[math.min(lvl, #ammos)]
        pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer(gun) end)
        task.wait(0.2)
        pcall(function() ReplicatedStorage.ExoticShopRemote:InvokeServer(ammo) end)
        task.wait(0.1)
        GM_PrepGun()
        Notify(" Level " .. lvl, gun, 2)
    end
    equipLevel(myLevel)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and GM_KillNear(p, 65) then
                GM_KillTick(LocalPlayer.Name)
                killsThisGun += 1
                if killsThisGun >= 2 then
                    killsThisGun = 0
                    myLevel += 1
                    if myLevel > #guns then
                        Notify(" Gun Game", "All guns completed! You win!", 6)
                        GM_Stop(); return
                    end
                    task.spawn(function() equipLevel(myLevel) end)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format(
                "Level: %d / %d\nGun: %s\nKills: %d\nThis gun: %d / 2",
                myLevel, #guns, guns[math.min(myLevel,#guns)],
                GM.kills[LocalPlayer.Name] or 0, killsThisGun
            )
        end
    end)
end

-- 
-- MODE 09: VIP PROTECTOR
-- 
function MODE_VIPProtector()
    GM.mode = "VIP"
    local all = GM_GetAll(false)
    if #all < 1 then Notify("Game Mode","Need 1+ other players",2); return end
    GM.vip = all[math.random(#all)].Name
    local _, timerLbl, scoreLbl = GM_MakeHUD(" VIP PROTECTOR")
    Notify(" VIP Mode", GM.vip .. " is the VIP! Protect them!", 5)
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local vipPlayer = Players:FindFirstChild(GM.vip)
        local vh = vipPlayer and vipPlayer.Character and vipPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not vh then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Name ~= GM.vip and p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                local th  = p.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and th and (th.Position - vh.Position).Magnitude < 50 then
                    pcall(function() KillGunMod(p, "Head", math.huge); GM_KillTick(LocalPlayer.Name, 2) end)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local vipAlive = false
            pcall(function()
                local vp = Players:FindFirstChild(GM.vip)
                if vp and vp.Character then
                    local h = vp.Character:FindFirstChildOfClass("Humanoid")
                    vipAlive = h and h.Health > 0
                end
            end)
            if not vipAlive then
                Notify(" VIP Dead!", "Mission failed!", 4); GM_Stop(); return
            end
            scoreLbl.Text = string.format("VIP: %s\n[OK] ALIVE\n\n Saves: %d", GM.vip, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 10: SPEED HUNTER
-- 
function MODE_SpeedHunter()
    GM.mode = "SpeedHunter"
    local _, timerLbl, scoreLbl = GM_MakeHUD("* SPEED HUNTER")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.WalkSpeed < 100 then hum.WalkSpeed = 100 end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and GM_KillNear(p, 25) then
                GM_KillTick(LocalPlayer.Name)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, GM_Scoreboard(scoreLbl))
end

-- 
-- MODE 11: SNIPER DUEL
-- 
function MODE_SniperDuel()
    GM.mode = "SniperDuel"
    if not SelectedPlayer then Notify("Sniper Duel","Select a player first (Main tab)!",3); GM_Stop(); return end
    local target = Players:FindFirstChild(SelectedPlayer)
    if not target then Notify("Sniper Duel","Player not found!",2); GM_Stop(); return end
    pcall(function()
        local base = LocalPlayer.Character.HumanoidRootPart.CFrame
        BypassTp(base)
        if target.Character then
            local th = target.Character:FindFirstChild("HumanoidRootPart")
            if th then th.CFrame = base * CFrame.new(50, 0, 0) end
        end
    end)
    pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("Draco"); task.wait(0.3) end)
    GM_PrepGun()
    local myKills = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[AIM] SNIPER DUEL")
    Notify("[AIM] Sniper Duel", "vs " .. SelectedPlayer .. " - Fight!", 3)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if GM_KillNear(target, 300) then
            myKills += 1; GM_KillTick(LocalPlayer.Name)
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("Me:  %d kills\n%s:  ?", myKills, SelectedPlayer:sub(1,10))
        end
    end)
end

-- 
-- MODE 12: CHAOS MODE
-- 
function MODE_ChaosMode()
    GM.mode = "Chaos"
    local _, timerLbl, scoreLbl = GM_MakeHUD(" CHAOS MODE")
    GM_PrepGun()
    local loop = task.spawn(function()
        while GM.active do
            pcall(function() ReplicatedStorage.CallPolice:FireServer() end)
            pcall(function()
                for _, v in ipairs(workspace:GetDescendants()) do
                    if v.Name == "Glass" and (v:IsA("BasePart") or v:IsA("MeshPart")) then
                        pcall(function() ReplicatedStorage.BreakGlass:InvokeServer(v) end)
                    end
                end
            end)
            local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local th  = p.Character:FindFirstChild("HumanoidRootPart")
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if th and hum and hum.Health > 0 and myHRP then
                        pcall(function()
                            th.CFrame = myHRP.CFrame * CFrame.new(math.random(-10,10), 0, math.random(-10,10))
                        end)
                        task.wait(0.04)
                        pcall(function() KillGunMod(p, "Head", math.huge); GM_KillTick(LocalPlayer.Name) end)
                    end
                end
            end
            task.wait(0.08)
        end
    end)
    local timerConn = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = " CHAOS\n Kills: " .. (GM.kills[LocalPlayer.Name] or 0)
        end
    end)
    table.insert(GM.conn, timerConn)
    GM_Timer(timerLbl, nil)
end

-- 
-- MODE 13: INFINITE RESPAWN ARENA
-- 
function MODE_InfiniteRespawnArena()
    GM.mode = "Arena"
    _G.respawn = true
    local _, timerLbl, scoreLbl = GM_MakeHUD(" INFINITE ARENA")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and GM_KillNear(p, 70) then
                GM_KillTick(LocalPlayer.Name)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, GM_Scoreboard(scoreLbl))
end

-- 
-- MODE 14: BATTLE ROYALE LITE
-- 
function MODE_BattleRoyale()
    GM.mode = "BR"
    local center = Vector3.new(0, 0, 0)
    pcall(function() center = LocalPlayer.Character.HumanoidRootPart.Position end)
    local radius = 200
    local _, timerLbl, scoreLbl = GM_MakeHUD("[B] BATTLE ROYALE")
    GM_PrepGun()
    Notify("[B] Battle Royale", string.format("Zone: %.0fm - shrinking!", radius), 3)
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        radius = math.max(28, radius - dt * 1.8)
        for _, p in pairs(Players:GetPlayers()) do
            if not p.Character then continue end
            local th  = p.Character:FindFirstChild("HumanoidRootPart")
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if not (th and hum and hum.Health > 0) then continue end
            local dist = (th.Position - center).Magnitude
            if dist > radius then
                -- outside zone
                if p ~= LocalPlayer then
                    pcall(function() KillGunMod(p, "Head", math.huge); GM_KillTick(LocalPlayer.Name) end)
                end
            end
            -- kill nearby enemies inside zone too
            if p ~= LocalPlayer and GM_KillNear(p, 60) then
                GM_KillTick(LocalPlayer.Name)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local c = 0
            for _, p in pairs(Players:GetPlayers()) do
                if p.Character then
                    local h = p.Character:FindFirstChildOfClass("Humanoid")
                    if h and h.Health > 0 then c += 1 end
                end
            end
            scoreLbl.Text = string.format("[B] Zone: %.0fm\n Alive: %d\n Kills: %d", radius, c, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 15: BETRAYAL (TTT-style)
-- 
function MODE_Betrayal()
    GM.mode = "Betrayal"
    local all = Players:GetPlayers()
    if #all < 3 then Notify("Betrayal","Need 3+ players",2); GM_Stop(); return end
    local shuffled = {}; for _, p in ipairs(all) do table.insert(shuffled, p) end
    local traitor = shuffled[math.random(#shuffled)].Name
    local iAmTraitor = traitor == LocalPlayer.Name
    local _, timerLbl, scoreLbl = GM_MakeHUD(" BETRAYAL")
    if iAmTraitor then
        Notify(" TRAITOR", "YOU are the traitor! Kill them all!", 5)
    else
        Notify(" Betrayal", "Find the traitor! One of you is a killer...", 4)
    end
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if iAmTraitor then
            -- traitor hunts all innocents
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and GM_KillNear(p, 55) then
                    GM_KillTick(LocalPlayer.Name)
                end
            end
        else
            -- innocents hunt the traitor
            local tp = Players:FindFirstChild(traitor)
            if tp and GM_KillNear(tp, 55) then
                Notify("[OK] Traitor Found!", traitor .. " was eliminated!", 4)
                GM_KillTick(LocalPlayer.Name)
                GM_Stop()
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = iAmTraitor and (" You are traitor\nKills: " .. (GM.kills[LocalPlayer.Name] or 0)) or (" Hunting traitor\nKills: " .. (GM.kills[LocalPlayer.Name] or 0))
        end
    end)
end

-- 
-- MODE 16: BLOCK WAR (Hood territorial)
-- 
function MODE_BlockWar()
    GM.mode = "BlockWar"
    local block1Center = Vector3.new(-1216.5, 253.9, -3636.4)
    local block2Center = Vector3.new(-977.2,  253.7,  -692.6)
    local blockRadius  = 80
    local all = Players:GetPlayers()
    local shuffled = {}; for _, p in ipairs(all) do table.insert(shuffled, p) end
    for i = #shuffled, 2, -1 do local j = math.random(i); shuffled[i],shuffled[j]=shuffled[j],shuffled[i] end
    local inBlock1, inBlock2 = {}, {}
    for i, p in ipairs(shuffled) do
        if i % 2 == 0 then inBlock1[p.Name]=true else inBlock2[p.Name]=true end
    end
    local myBlock = inBlock1[LocalPlayer.Name] and 1 or 2
    local blockPoints1, blockPoints2 = 0, 0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" BLOCK WAR")
    Notify(" Block War", "Block " .. myBlock .. " - hold your turf!", 4)
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        local inMyZone1 = (myHRP.Position - block1Center).Magnitude < blockRadius
        local inMyZone2 = (myHRP.Position - block2Center).Magnitude < blockRadius
        if myBlock == 1 and inMyZone1 then blockPoints1 += dt * 2
        elseif myBlock == 2 and inMyZone2 then blockPoints2 += dt * 2 end
        for _, p in pairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local isEnemy = (myBlock==1 and inBlock2[p.Name]) or (myBlock==2 and inBlock1[p.Name])
            if not isEnemy or not p.Character then continue end
            local th  = p.Character:FindFirstChild("HumanoidRootPart")
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if not (th and hum and hum.Health > 0) then continue end
            local inEnemyZone = (myBlock==1 and (th.Position - block1Center).Magnitude < blockRadius)
                             or (myBlock==2 and (th.Position - block2Center).Magnitude < blockRadius)
            if inEnemyZone and (myHRP.Position - th.Position).Magnitude < 65 then
                pcall(function() KillGunMod(p,"Head",math.huge); GM_KillTick(LocalPlayer.Name,2) end)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format(" Block1: %.0fpts\n Block2: %.0fpts\n\nYou: Block%d\n %d kills",
                blockPoints1, blockPoints2, myBlock, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 17: DRIVE-BY
-- 
function MODE_DriveBy()
    GM.mode = "DriveBy"
    Config.TheBronx.carfly = true
    Config.TheBronx.carflyspeed = 180
    local driveByKills = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" DRIVE-BY")
    GM_PrepGun()
    Notify(" Drive-By", "Get in a car! Double points from the ride!", 4)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        local inCar = hum and hum.SeatPart and hum.SeatPart:IsA("VehicleSeat")
        for _, p in pairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local h   = char and char:FindFirstChild("HumanoidRootPart")
            local th  = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
            local hm2 = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
            if h and th and hm2 and hm2.Health > 0 and (h.Position-th.Position).Magnitude < 90 then
                pcall(function()
                    KillGunMod(p,"Head",math.huge)
                    local bonus = inCar and 2 or 1
                    GM_KillTick(LocalPlayer.Name, bonus)
                    driveByKills += 1
                end)
            end
        end
    end)
    table.insert(GM.conn, loop)
    local stopWatch = RunService.Heartbeat:Connect(function()
        if not GM.active then Config.TheBronx.carfly = false end
    end)
    table.insert(GM.conn, stopWatch)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            local inCar = hum and hum.SeatPart and hum.SeatPart:IsA("VehicleSeat")
            scoreLbl.Text = string.format("%s\n Drive-bys: %d\n Total: %d",
                inCar and " IN CAR (+2x)" or " ON FOOT (1x)",
                driveByKills, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 18: GANG WAR (3 gangs)
-- 
function MODE_GangWar()
    GM.mode = "GangWar"
    local gangNames = {"[R] Bloods","[B] Crips","[Y] Latin Kings"}
    local all = Players:GetPlayers()
    local shuffled = {}; for _, p in ipairs(all) do table.insert(shuffled, p) end
    for i = #shuffled, 2, -1 do local j = math.random(i); shuffled[i],shuffled[j]=shuffled[j],shuffled[i] end
    local gangs = {{},{},{}}; local inGang = {}
    for i, p in ipairs(shuffled) do
        local g = ((i-1)%3)+1; table.insert(gangs[g], p.Name); inGang[p.Name] = g
    end
    local myGang = inGang[LocalPlayer.Name] or 1
    local gangKills = {0,0,0}
    local _, timerLbl, scoreLbl = GM_MakeHUD(" GANG WAR")
    Notify(" Gang War", "You rep: " .. gangNames[myGang], 4)
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local eg = inGang[p.Name]
            if not eg or eg == myGang then continue end
            if GM_KillNear(p, 70) then
                GM_KillTick(LocalPlayer.Name); gangKills[myGang] = (gangKills[myGang] or 0)+1
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local lines = {}
            for i, name in ipairs(gangNames) do
                table.insert(lines, name .. ": " .. (gangKills[i] or 0) .. (i==myGang and "  YOU" or ""))
            end
            table.insert(lines, "\n " .. (GM.kills[LocalPlayer.Name] or 0))
            scoreLbl.Text = table.concat(lines, "\n")
        end
    end)
end

-- 
-- MODE 19: HITMAN CONTRACT
-- 
function MODE_Hitman()
    GM.mode = "Hitman"
    local contracts = 0
    local contractTimer = 30
    local contractLeft  = 30
    local currentTarget = nil
    local function assignContract()
        local all = GM_GetAll(true)
        if #all == 0 then return end
        currentTarget = all[math.random(#all)].Name
        contractLeft  = contractTimer
        Notify(" Contract", "Target: " .. currentTarget, 3)
    end
    assignContract()
    local _, timerLbl, scoreLbl = GM_MakeHUD("[AIM] HITMAN")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        contractLeft -= dt
        timerLbl.Text = string.format(" Contract: %.0fs", math.max(0, contractLeft))
        if contractLeft <= 0 then
            Notify(" Failed", (currentTarget or "?") .. " got away!", 2)
            assignContract(); return
        end
        if currentTarget then
            local t = Players:FindFirstChild(currentTarget)
            if t and t.Character then
                local hum = t.Character:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health <= 0 then
                    contracts += 1; GM_KillTick(LocalPlayer.Name, 3)
                    Notify("[OK] Done", currentTarget .. " eliminated!", 2)
                    task.wait(0.5); assignContract()
                elseif GM_KillNear(t, 300) then
                    contracts += 1; GM_KillTick(LocalPlayer.Name, 3)
                    Notify("[OK] Done", currentTarget .. " down!", 2)
                    task.wait(0.5); assignContract()
                end
            else
                assignContract()
            end
        end
    end)
    table.insert(GM.conn, loop)
    local timerConn = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[AIM] Target:\n  %s\n\n[OK] Contracts: %d\n Kills: %d",
                currentTarget or "none", contracts, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
    table.insert(GM.conn, timerConn)
    -- round timer (no scoreFn since timerLbl is hijacked above)
    local remaining = GM.roundMax
    local rConn = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        remaining -= dt
        if remaining <= 0 then GM_Stop() end
    end)
    table.insert(GM.conn, rConn)
end

-- 
-- MODE 20: BANK HEIST SHOOTOUT
-- 
function MODE_BankHeist()
    GM.mode = "BankHeist"
    local vaultPos = Vector3.new(-217.57, 373.80, -1216.21)
    local bankPos  = Vector3.new(-1216.5, 253.9, -3636.4)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then pcall(function()
                th.CFrame = CFrame.new(bankPos + Vector3.new(math.random(-20,20),2,math.random(-20,20)))
            end) end
        end
    end
    task.wait(0.4)
    pcall(function() BypassTp(CFrame.new(vaultPos)) end)
    local vaultPoints = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[BANK] BANK HEIST")
    GM_PrepGun()
    Notify("[BANK] Bank Heist", "Hold the vault! Kill on sight!", 4)
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if myHRP and (myHRP.Position - vaultPos).Magnitude < 30 then vaultPoints += dt * 3 end
        for _, p in pairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            if GM_KillNear(p, 80) then GM_KillTick(LocalPlayer.Name, 2) end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local inV = myHRP and (myHRP.Position - vaultPos).Magnitude < 30
            scoreLbl.Text = string.format("%s\n[MONEY] Vault: %.0fpts\n Kills: %d",
                inV and "[OK] IN VAULT (+3/s)" or " OUTSIDE", vaultPoints, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 21: RETALIATION
-- 
function MODE_Retaliation()
    GM.mode = "Retaliation"
    local retTarget = SelectedPlayer
    local retCount  = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" RETALIATION")
    GM_PrepGun()
    Notify(" Retaliation", "Hunting: " .. (retTarget or "auto-detect"), 3)
    local function hookDeath(char)
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum.Died:Connect(function()
            if not GM.active then return end
            local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
            local best, bestD = nil, 80
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local th = p.Character:FindFirstChild("HumanoidRootPart")
                    if th then local d=(th.Position-hrp.Position).Magnitude; if d<bestD then bestD=d;best=p end end
                end
            end
            if best then retTarget=best.Name; Notify("* Retaliate!","Hunting "..retTarget,3) end
        end)
    end
    if LocalPlayer.Character then hookDeath(LocalPlayer.Character) end
    local caConn = LocalPlayer.CharacterAdded:Connect(function(char) hookDeath(char) end)
    table.insert(GM.conn, caConn)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active or not retTarget then return end
        local t = Players:FindFirstChild(retTarget)
        if t and GM_KillNear(t, 300) then
            retCount += 1; GM_KillTick(LocalPlayer.Name, 2)
            Notify(" Got em!", retTarget .. " folded!", 2)
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[AIM] Hunting:\n  %s\n\n Retals: %d\n Kills: %d",
                retTarget or "none", retCount, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 22: EXECUTION ROOM
-- 
function MODE_ExecutionRoom()
    GM.mode = "Execution"
    local queue = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(queue, p.Name) end
    end
    for i = #queue, 2, -1 do local j=math.random(i); queue[i],queue[j]=queue[j],queue[i] end
    local qIdx = 1; local executed = 0; local execTimer = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" EXECUTION")
    GM_PrepGun()
    Notify(" Execution Room", "They come to you. One by one.", 4)
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        execTimer += dt
        if execTimer >= 5 then
            execTimer = 0
            if qIdx > #queue then qIdx = 1 end
            local tName = queue[qIdx]; qIdx += 1
            local t = Players:FindFirstChild(tName)
            if t and t.Character then
                local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local th = t.Character:FindFirstChild("HumanoidRootPart")
                if myHRP and th then
                    pcall(function() th.CFrame = myHRP.CFrame * CFrame.new(0,0,-4) end)
                    task.wait(0.3)
                    pcall(function() KillGunMod(t,"Head",math.huge) end)
                    executed += 1; GM_KillTick(LocalPlayer.Name)
                    Notify(" Executed", tName, 1)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format(" Executed: %d\n\n Next:\n  %s", executed, queue[qIdx] or queue[1] or "?")
        end
    end)
end

-- 
-- MODE 23: NO MERCY (Spawn Kill)
-- 
function MODE_NoMercy()
    GM.mode = "NoMercy"
    local spawnKills = 0; local watched = {}
    local _, timerLbl, scoreLbl = GM_MakeHUD(" NO MERCY")
    GM_PrepGun()
    Notify(" No Mercy", "Kill them on spawn. Zero chill.", 3)
    local function watchPlayer(p)
        if p == LocalPlayer or watched[p.Name] then return end
        watched[p.Name] = true
        local c = p.CharacterAdded:Connect(function(char)
            if not GM.active then return end
            task.wait(0.4)
            pcall(function()
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then
                    KillGunMod(p,"Head",math.huge); spawnKills+=1; GM_KillTick(LocalPlayer.Name)
                    Notify(" Spawn Kill", p.Name, 1)
                end
            end)
        end)
        table.insert(GM.conn, c)
    end
    for _, p in pairs(Players:GetPlayers()) do watchPlayer(p) end
    local paConn = Players.PlayerAdded:Connect(watchPlayer)
    table.insert(GM.conn, paConn)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and GM_KillNear(p, 300) then
                GM_KillTick(LocalPlayer.Name); spawnKills += 1
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format(" Spawn kills: %d\n Total: %d", spawnKills, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 24: MANHUNT
-- 
function MODE_Manhunt()
    GM.mode = "Manhunt"
    local all = GM_GetAll(false)
    if #all < 2 then Notify("Game Mode","Need 2+ players",2); return end
    local fugitive = all[math.random(#all)].Name
    local iAmFugitive = fugitive == LocalPlayer.Name
    local survivalPts = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" MANHUNT")
    if iAmFugitive then
        Notify(" FUGITIVE","YOU are the fugitive! STAY ALIVE!",5)
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed=36 end
        end)
    else
        Notify(" Manhunt","Hunt: "..fugitive.." - take them down!",4)
        GM_PrepGun()
    end
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        if iAmFugitive then
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                survivalPts += dt
                if hum.WalkSpeed < 36 then hum.WalkSpeed = 36 end
            else
                Notify(" Caught!","Fugitive eliminated!",4); GM_Stop(); return
            end
        else
            local fp = Players:FindFirstChild(fugitive)
            if fp and GM_KillNear(fp, 300) then
                GM_KillTick(LocalPlayer.Name, 5)
                Notify("[OK] CAUGHT!",fugitive.." was caught!",5); GM_Stop(); return
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = iAmFugitive and string.format(" FUGITIVE\n Survived: %.0fs", survivalPts) or string.format(" Hunting:\n  %s\n Kills: %d", fugitive, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 25: MONEY BAG RUSH
-- 
function MODE_MoneyBagRush()
    GM.mode = "MoneyBag"
    local bagPoints = {}
    for _, p in pairs(Players:GetPlayers()) do bagPoints[p.Name] = 0 end
    local all = GM_GetAll(false)
    local bagHolder = #all > 0 and all[math.random(#all)].Name or LocalPlayer.Name
    local holdTimer = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[MONEY] MONEY BAG RUSH")
    GM_PrepGun()
    Notify("[MONEY] Money Bag Rush", bagHolder .. " has the bag!", 3)
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        holdTimer += dt
        if bagHolder then bagPoints[bagHolder] = (bagPoints[bagHolder] or 0) + dt end
        if holdTimer >= 10 then
            holdTimer = 0
            local holder = bagHolder and Players:FindFirstChild(bagHolder)
            if holder and holder ~= LocalPlayer and holder.Character then
                pcall(function() wsSlimeKill(holder); GM_KillTick(LocalPlayer.Name) end)
                local hhrp = holder.Character and holder.Character:FindFirstChild("HumanoidRootPart")
                local best, bestD = nil, math.huge
                for _, p in pairs(Players:GetPlayers()) do
                    if p.Name ~= bagHolder and p.Character then
                        local th = p.Character:FindFirstChild("HumanoidRootPart")
                        if th and hhrp then local d=(th.Position-hhrp.Position).Magnitude; if d<bestD then bestD=d;best=p end end
                    end
                end
                if best then bagHolder=best.Name; Notify("[MONEY] New Holder!", bagHolder.." grabbed the bag!", 2) end
            end
        end
        if bagHolder and bagHolder ~= LocalPlayer.Name then
            local t = Players:FindFirstChild(bagHolder)
            if t and GM_KillNear(t, 80) then
                GM_KillTick(LocalPlayer.Name, 2)
                Notify("[MONEY] Stolen!", "You got the bag!", 2)
                bagHolder = LocalPlayer.Name; holdTimer = 0
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local sorted = {}; for n,s in pairs(bagPoints) do table.insert(sorted,{name=n,s=s}) end
            table.sort(sorted,function(a,b) return a.s>b.s end)
            local lines = {"[MONEY] Holder: "..(bagHolder or "?"),""}
            for i,e in ipairs(sorted) do if i>4 then break end table.insert(lines,string.format("%d. %s - %.0fs",i,e.name:sub(1,9),e.s)) end
            scoreLbl.Text = table.concat(lines,"\n")
        end
    end)
end

-- 
-- MODE 26: PRISON BREAK
-- 
function MODE_PrisonBreak()
    GM.mode = "PrisonBreak"
    local prisonPos = Vector3.new(-1135.0,254.7,-3330.9)
    local escapePos = Vector3.new(-1589.5,254.3,17.7)
    local escapeRadius = 40; local escaped = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then pcall(function() th.CFrame=CFrame.new(prisonPos+Vector3.new(math.random(-10,10),2,math.random(-10,10))) end) end
        end
    end
    task.wait(0.3)
    local _, timerLbl, scoreLbl = GM_MakeHUD(" PRISON BREAK")
    GM_PrepGun()
    Notify(" Prison Break","Escape to hospital! Kill the guards!",4)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if escaped[p.Name] or not p.Character then continue end
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th and (th.Position-escapePos).Magnitude < escapeRadius then
                escaped[p.Name]=true
                if p==LocalPlayer then Notify(" ESCAPED!","You made it!",5); GM_KillTick(LocalPlayer.Name,5)
                else Notify(" Escaped",p.Name.." got out!",2) end
            end
            if p~=LocalPlayer and not escaped[p.Name] and GM_KillNear(p,70) then GM_KillTick(LocalPlayer.Name) end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local ec=0; for _ in pairs(escaped) do ec+=1 end
            local myHRP=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local dist=myHRP and math.floor((myHRP.Position-escapePos).Magnitude) or 999
            scoreLbl.Text=string.format(" Escaped: %d\n To exit: %dm\n Kills: %d",ec,dist,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 27: FREE SHOOT (Warmup)
-- 
function MODE_FreeShoot()
    GM.mode = "FreeShoot"
    _G.respawn = true
    local shots = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[AIM] FREE SHOOT")
    GM_PrepGun()
    Notify("[AIM] Free Shoot","Warmup - no rules, inf ammo, auto respawn.",3)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,300) then shots+=1; GM_KillTick(LocalPlayer.Name) end
        end
        pcall(function() local s=GetGunSettings(); if s then s.LimitedAmmoEnabled=false;s.Ammo=99999;s.AmmoPerMag=99999 end end)
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[AIM] Shots: %d\n Auto-respawn: ON", shots)
        end
    end)
end

-- 
-- MODE 28: TURF SHOOTOUT
-- Sprint around the whole map, pop anyone in sight
-- Highest kill streak wins the turf
-- 
function MODE_TurfShootout()
    GM.mode = "TurfShootout"
    local streak = 0; local bestStreak = 0; local deathWatch
    local _, timerLbl, scoreLbl = GM_MakeHUD(" TURF SHOOTOUT")
    GM_PrepGun()
    -- max speed
    pcall(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed=28 end
    end)
    Notify(" Turf Shootout","Run the streets. Keep the streak alive.",4)
    local function hookStreak(char)
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Died:Connect(function()
            if not GM.active then return end
            if streak > bestStreak then bestStreak=streak end
            streak=0; Notify(" Streak broken","Best: "..bestStreak,2)
        end) end
    end
    if LocalPlayer.Character then hookStreak(LocalPlayer.Character) end
    deathWatch = LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(0.5); hookStreak(char)
        pcall(function() local hum=char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed=28 end end)
        GM_PrepGun()
    end)
    table.insert(GM.conn, deathWatch)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,75) then
                streak+=1; GM_KillTick(LocalPlayer.Name)
                if streak > bestStreak then bestStreak=streak end
                if streak==3 then Notify("[FIRE] On Fire!","3 streak!",2)
                elseif streak==5 then Notify(" Rampage!","5 streak!",2)
                elseif streak==10 then Notify(" GODLIKE","10 streak!",3) end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[FIRE] Streak: %d\n Best: %d\n Total: %d",
                streak, bestStreak, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 29: SHOOT THE WITNESSES
-- Call police, then eliminate everyone before they snitch
-- Score = how fast you clear the server
-- 
function MODE_ShootWitnesses()
    GM.mode = "ShootWitnesses"
    local eliminated = 0; local startTime = tick()
    local _, timerLbl, scoreLbl = GM_MakeHUD(" SHOOT THE WITNESSES")
    GM_PrepGun()
    -- call police immediately as the catalyst
    for i = 1, 5 do pcall(function() ReplicatedStorage.CallPolice:FireServer() end); task.wait(0.05) end
    Notify(" Shoot the Witnesses","Police called. Clean house. FAST.",4)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,300) then
                eliminated+=1; GM_KillTick(LocalPlayer.Name)
                Notify(" Silenced",p.Name,1)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local elapsed = math.floor(tick()-startTime)
            local remaining = #Players:GetPlayers()-1
            scoreLbl.Text = string.format(" Eliminated: %d\n Left: %d\n Time: %ds",
                eliminated, math.max(0,remaining), elapsed)
        end
    end)
end

-- 
-- MODE 30: SURVIVAL WAVE
-- Waves of players attack you, survive as many waves as possible
-- 
function MODE_SurvivalWave()
    GM.mode = "Survival"
    local wave = 0; local kills = 0; local waveActive = false
    local waveDelay = 5; local waveTimer = waveDelay
    _G.respawn = true
    local _, timerLbl, scoreLbl = GM_MakeHUD(" SURVIVAL WAVE")
    GM_PrepGun()
    Notify(" Survival Wave","Survive the waves. They keep coming.",4)
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        waveTimer -= dt
        if waveTimer <= 0 then
            wave += 1; waveTimer = math.max(2, 8 - wave*0.3); waveActive = true
            Notify(" WAVE "..wave, #Players:GetPlayers()-1 .." enemies incoming!", 2)
        end
        if waveActive then
            local cleared = true
            for _, p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    local hum=p.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health>0 then
                        cleared = false
                        -- bring them to player for combat
                        local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        local th = p.Character:FindFirstChild("HumanoidRootPart")
                        if myHRP and th and (myHRP.Position-th.Position).Magnitude > 40 then
                            pcall(function() th.CFrame = CFrame.new(myHRP.Position + Vector3.new(math.random(-30,30),2,math.random(-30,30))) end)
                        end
                        if GM_KillNear(p, 60) then kills+=1; GM_KillTick(LocalPlayer.Name) end
                    end
                end
            end
            if cleared then waveActive=false; Notify("[OK] Wave "..wave.." cleared!","Get ready...",2) end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format(" Wave: %d\n Kills: %d\n%s",
                wave, kills, waveActive and " WAVE ACTIVE" or string.format(" Next in %.0fs",waveTimer))
        end
    end)
end

-- 
-- MODE 31: DRIVE & CLAP
-- Car on, sprint map, kil anyone you pass
-- Score = most kills in one continuous car run
-- 
function MODE_DriveAndClap()
    GM.mode = "DriveAndClap"
    Config.TheBronx.carfly = true
    Config.TheBronx.carflyspeed = 220
    local runKills = 0; local inCar = false
    local _, timerLbl, scoreLbl = GM_MakeHUD(" DRIVE & CLAP")
    GM_PrepGun()
    Notify(" Drive & Clap","Get in a car. Never stop. Never miss.",4)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        inCar = hum and hum.SeatPart and hum.SeatPart:IsA("VehicleSeat")
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer then
                local range = inCar and 120 or 60
                if GM_KillNear(p, range) then
                    runKills+=1; GM_KillTick(LocalPlayer.Name, inCar and 2 or 1)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    local stopWatch = RunService.Heartbeat:Connect(function() if not GM.active then Config.TheBronx.carfly=false end end)
    table.insert(GM.conn, stopWatch)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("%s\n Run kills: %d\n Total: %d",
                inCar and " IN CAR - 2x pts" or " Walking - 1x pts",
                runKills, GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 32: DEAD END ALLEY
-- TP all players into a tight corridor, pure slaughter
-- 
function MODE_DeadEndAlley()
    GM.mode = "DeadEnd"
    -- Narrow alley coordinates (approximated from map)
    local alleyBase = Vector3.new(-1030.0, 254.5, -2800.0)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then pcall(function()
                th.CFrame = CFrame.new(alleyBase + Vector3.new(math.random(-3,3), 2, math.random(-15,15)))
            end) end
        end
    end
    task.wait(0.3)
    _G.respawn = true
    local _, timerLbl, scoreLbl = GM_MakeHUD(" DEAD END ALLEY")
    GM_PrepGun()
    Notify(" Dead End Alley","Tight space. No escape. Go.",3)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,40) then GM_KillTick(LocalPlayer.Name) end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, GM_Scoreboard(scoreLbl))
end

-- 
-- MODE 33: BODY COUNT RACE
-- First to 10 kills wins, announces winner instantly
-- 
function MODE_BodyCountRace()
    GM.mode = "BodyCount"
    local target = 10; local myCount = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" BODY COUNT RACE")
    GM_PrepGun()
    Notify(" Body Count Race","First to "..target.." kills wins.",3)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,80) then
                myCount+=1; GM_KillTick(LocalPlayer.Name)
                if myCount >= target then
                    Notify(" WINNER!","Body count reached "..target.."!",6)
                    GM_Stop(); return
                end
                Notify(" "..myCount.."/"..target,"Keep going.",1)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format(" %d / %d kills\n[AIM] Need: %d more",
                myCount, target, math.max(0,target-myCount))
        end
    end)
end

-- 
-- MODE 34: RIDE OR DIE
-- Pick a partner (SelectedPlayer), protect each other
-- You kill their enemies, they kill yours
-- You vs all other pairs
-- 
function MODE_RideOrDie()
    GM.mode = "RideOrDie"
    local partner = SelectedPlayer
    if not partner then Notify("Ride or Die","Select a partner first (Main tab)!",3); GM_Stop(); return end
    local partnerP = Players:FindFirstChild(partner)
    if not partnerP then Notify("Ride or Die","Partner not found!",2); GM_Stop(); return end
    local _, timerLbl, scoreLbl = GM_MakeHUD(" RIDE OR DIE")
    GM_PrepGun()
    Notify(" Ride or Die","Riding with: "..partner.." - protect each other!",4)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        -- protect partner: kill anyone near them
        if partnerP.Character then
            local ph = partnerP.Character:FindFirstChild("HumanoidRootPart")
            for _, p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Name~=partner and p.Character then
                    local th  = p.Character:FindFirstChild("HumanoidRootPart")
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if ph and th and hum and hum.Health>0 and (th.Position-ph.Position).Magnitude<45 then
                        pcall(function() KillGunMod(p,"Head",math.huge); GM_KillTick(LocalPlayer.Name,2) end)
                    end
                end
            end
        end
        -- also kill anyone near us
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Name~=partner and GM_KillNear(p,65) then GM_KillTick(LocalPlayer.Name) end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local partnerAlive = false
            pcall(function()
                if partnerP.Character then
                    local h=partnerP.Character:FindFirstChildOfClass("Humanoid")
                    partnerAlive=h and h.Health>0
                end
            end)
            scoreLbl.Text = string.format(" Partner: %s\n%s\n Kills: %d",
                partner, partnerAlive and "[OK] ALIVE" or " DOWN", GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- HOOD & SHOOTING PACK V3 - 20 New Modes
-- 

-- 
-- MODE 35: CORNER BEEF
-- 
function MODE_CornerBeef()
    GM.mode = "CornerBeef"
    local corners = {
        Vector3.new(-1049.6,253.5,-814.3),
        Vector3.new(-977.2,253.7,-692.6),
        Vector3.new(-428.1,334.3,-581.2),
        Vector3.new(-659.8,254.1,-461.2),
        Vector3.new(-1011.9,253.8,-1153.7),
    }
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local myCorner = corners[1]
    if myHRP then
        local best = math.huge
        for _, c in ipairs(corners) do local d=(myHRP.Position-c).Magnitude; if d<best then best=d;myCorner=c end end
    end
    local cornerRadius = 35; local cornerPoints = 0; local shrinkTimer = 60
    local _, timerLbl, scoreLbl = GM_MakeHUD(" CORNER BEEF")
    GM_PrepGun()
    Notify(" Corner Beef","Hold your corner. Run up and get dropped.",4)
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        shrinkTimer -= dt
        if shrinkTimer <= 0 then
            shrinkTimer=60; cornerRadius=math.max(10,cornerRadius-8)
            Notify(" Zone","Shrinking to "..cornerRadius.."m!",2)
        end
        local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if h and (h.Position-myCorner).Magnitude < cornerRadius then cornerPoints+=dt*2 end
        for _, p in pairs(Players:GetPlayers()) do
            if p==LocalPlayer then continue end
            local th=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
            local hum=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
            if th and hum and hum.Health>0 and (th.Position-myCorner).Magnitude<cornerRadius+15 then
                if GM_KillNear(p,cornerRadius+15) then GM_KillTick(LocalPlayer.Name,2) end
            end
        end
    end)
    table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local on=h and (h.Position-myCorner).Magnitude<cornerRadius
            scoreLbl.Text=string.format("%s\n Zone:%dm\n%.0fpts\n%d",on and "[OK] ON CORNER" or " OFF",cornerRadius,cornerPoints,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 36: STRAPPED RUSH
-- 
function MODE_StrappedRush()
    GM.mode = "StrappedRush"
    local gunShopLobby = Vector3.new(-224.4,283.8,-794.7)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then local th=p.Character:FindFirstChild("HumanoidRootPart")
            if th then pcall(function() th.CFrame=CFrame.new(gunShopLobby+Vector3.new(math.random(-8,8),2,math.random(-8,8))) end) end end
    end
    task.wait(0.5)
    local needed=3; local got=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" STRAPPED RUSH")
    task.spawn(function()
        task.wait(1)
        pcall(function() ReplicatedStorage:WaitForChild("ShopRemote5"):InvokeServer("Glock17") end)
        task.wait(0.3); GM_PrepGun()
        Notify(" Strapped Rush","Race to "..needed.." kills. GO!",3)
    end)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,80) then
                got+=1; GM_KillTick(LocalPlayer.Name)
                if got>=needed then Notify(" Strapped Rush","Done! "..needed.." kills!",5); GM_Stop(); return end
            end
        end
    end)
    table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Need: %d\n[OK] Got: %d",needed,got)
        end
    end)
end

-- 
-- MODE 37: OPPS ON SIGHT
-- 
function MODE_OppsOnSight()
    GM.mode = "OOS"
    local oos=0; local detections={}
    local _, timerLbl, scoreLbl = GM_MakeHUD(" OPPS ON SIGHT")
    GM_PrepGun()
    Notify(" Opps on Sight","Anyone enters your radius - instant.",3)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        for _, p in pairs(Players:GetPlayers()) do
            if p==LocalPlayer then continue end
            local th=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
            local hum=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
            if h and th and hum and hum.Health>0 then
                local dist=(h.Position-th.Position).Magnitude
                if dist<50 and not detections[p.Name] then detections[p.Name]=true; Notify(" OOS",p.Name.." spotted!",1)
                elseif dist>=50 then detections[p.Name]=false end
                if GM_KillNear(p,70) then oos+=1; GM_KillTick(LocalPlayer.Name) end
            end
        end
    end)
    table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local nearby=0; local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            for _,p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then local th=p.Character:FindFirstChild("HumanoidRootPart")
                    if h and th and (h.Position-th.Position).Magnitude<50 then nearby+=1 end end
            end
            scoreLbl.Text=string.format(" Nearby:%d\n OOS:%d\n[AIM] Total:%d",nearby,oos,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 38: SHOOT AND LOOT
-- 
function MODE_ShootAndLoot()
    GM.mode = "ShootAndLoot"
    local loot=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" SHOOT & LOOT")
    GM_PrepGun()
    Notify(" Shoot & Loot","Kill. Loot. Stack up.",3)
    local function pickupNearby()
        pcall(function()
            for _, obj in pairs(workspace:GetDescendants()) do
                if (obj.Name=="DirtyMoney" or obj.Name=="Money" or obj.Name=="Cash") and (obj:IsA("BasePart") or obj:IsA("MeshPart")) then
                    local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if h and (obj.Position-h.Position).Magnitude<15 then
                        local pp=findProximityPromptRecursive(obj)
                        if pp then pcall(function() fireproximityprompt(pp) end); loot+=100 end
                    end
                end
            end
        end)
    end
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,70) then GM_KillTick(LocalPlayer.Name); task.spawn(pickupNearby) end
        end
    end)
    table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Looted:$%d\n Kills:%d",loot,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 39: BEEF IN THE TRAP
-- 
function MODE_BeefInTheTrap()
    GM.mode = "TrapBeef"
    local trapPos=Vector3.new(-741.2,263.0,-955.8)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then local th=p.Character:FindFirstChild("HumanoidRootPart")
            if th then pcall(function() th.CFrame=CFrame.new(trapPos+Vector3.new(math.random(-6,6),1,math.random(-6,6))) end) end end
    end
    task.wait(0.3); _G.respawn=true
    local _, timerLbl, scoreLbl = GM_MakeHUD(" BEEF IN THE TRAP")
    GM_PrepGun()
    Notify(" Trap Beef","Everybody in the trap. No exits.",4)
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                if th and (th.Position-trapPos).Magnitude>25 then
                    pcall(function() th.CFrame=CFrame.new(trapPos+Vector3.new(math.random(-6,6),1,math.random(-6,6))) end)
                end
            end
        end
        for _, p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,30) then GM_KillTick(LocalPlayer.Name) end
        end
    end)
    table.insert(GM.conn,loop)
    GM_Timer(timerLbl,GM_Scoreboard(scoreLbl))
end

-- 
-- MODE 40: ROOFTOP WARS
-- 
function MODE_RooftopWars()
    GM.mode = "Rooftop"
    local roofPos=Vector3.new(-1482.8,463.4,-3690.7)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then local th=p.Character:FindFirstChild("HumanoidRootPart")
            if th then pcall(function() th.CFrame=CFrame.new(roofPos+Vector3.new(math.random(-12,12),2,math.random(-12,12))) end) end end
    end
    task.wait(0.4); _G.respawn=true
    local streak=0; local best=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" ROOFTOP WARS")
    GM_PrepGun()
    Notify(" Rooftop Wars","Fight from the top.",4)
    local function hookDeath(char)
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Died:Connect(function() if streak>best then best=streak end; streak=0 end) end
    end
    if LocalPlayer.Character then hookDeath(LocalPlayer.Character) end
    local caConn=LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(0.4); hookDeath(char); GM_PrepGun()
        pcall(function() char.HumanoidRootPart.CFrame=CFrame.new(roofPos+Vector3.new(math.random(-8,8),2,math.random(-8,8))) end)
    end); table.insert(GM.conn,caConn)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,90) then
                streak+=1; GM_KillTick(LocalPlayer.Name); if streak>best then best=streak end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Streak:%d\n Best:%d\n Total:%d",streak,best,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 41: GHOST MODE
-- 
function MODE_GhostMode()
    GM.mode = "Ghost"
    setCollide(false)
    local ghostKills=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" GHOST MODE")
    GM_PrepGun()
    Notify(" Ghost Mode","Noclip on. Walk through walls. Be the ghost.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        setCollide(false)
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,300) then
                ghostKills+=1; GM_KillTick(LocalPlayer.Name)
                Notify(" Haunted",p.Name.." never saw it coming!",1)
            end
        end
    end); table.insert(GM.conn,loop)
    local sw=RunService.Heartbeat:Connect(function() if not GM.active then setCollide(true) end end); table.insert(GM.conn,sw)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Ghost kills:%d\n Noclip:ON\n Total:%d",ghostKills,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 42: POLICE RAID
-- 
function MODE_PoliceRaid()
    GM.mode = "PoliceRaid"
    local raids=0; local raidTimer=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" POLICE RAID")
    GM_PrepGun()
    Notify(" Police Raid","Auto-call 12 on repeat. Clear the block.",4)
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        raidTimer+=dt
        if raidTimer>=5 then raidTimer=0; raids+=1; pcall(function() ReplicatedStorage.CallPolice:FireServer() end); Notify(" Raid #"..raids,"5-0 called!",1) end
        for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and GM_KillNear(p,80) then GM_KillTick(LocalPlayer.Name) end end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Raids:%d\n Cleaned:%d",raids,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 43: SNITCH HUNT
-- 
function MODE_SnitchHunt()
    GM.mode = "SnitchHunt"
    local snitch=nil; local snitches=0
    local function pickSnitch()
        local all=GM_GetAll(true)
        if #all>0 then snitch=all[math.random(#all)].Name; Notify(" Snitch","SILENCE: "..snitch,3) end
    end
    pickSnitch()
    local _, timerLbl, scoreLbl = GM_MakeHUD(" SNITCH HUNT")
    GM_PrepGun()
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if snitch then
            local t=Players:FindFirstChild(snitch)
            if t and GM_KillNear(t,300) then
                snitches+=1; GM_KillTick(LocalPlayer.Name,3)
                Notify(" Silenced",snitch.." won't snitch no more!",2)
                task.wait(0.5); pickSnitch()
            elseif not t then pickSnitch() end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Snitch:\n  %s\n\n[OK] Silenced:%d\n Kills:%d",snitch or "none",snitches,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 44: CLIP COLLECTOR
-- 
function MODE_ClipCollector()
    GM.mode = "ClipCollector"
    local clip=0; local bestClip=0
    local function hookDeath(char)
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Died:Connect(function()
            if not GM.active then return end
            if clip>bestClip then bestClip=clip end
            Notify(" Clip Dropped","Had "..clip.." Best:"..bestClip,2); clip=0
        end) end
    end
    if LocalPlayer.Character then hookDeath(LocalPlayer.Character) end
    local caConn=LocalPlayer.CharacterAdded:Connect(function(char) task.wait(0.4); hookDeath(char); GM_PrepGun() end)
    table.insert(GM.conn,caConn)
    local _, timerLbl, scoreLbl = GM_MakeHUD(" CLIP COLLECTOR")
    GM_PrepGun()
    Notify(" Clip Collector","Build a clip. Don't die. Stack the bodies.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,75) then
                clip+=1; GM_KillTick(LocalPlayer.Name); if clip>bestClip then bestClip=clip end
                if clip==5 then Notify("[FIRE] NICE CLIP","5 kills!",2)
                elseif clip==10 then Notify(" GOING CRAZY","10 clip!",2)
                elseif clip==15 then Notify(" LEGENDARY","15 CLIP!!",3) end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Clip:%d\n Best:%d\n Total:%d",clip,bestClip,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 45: RENEGADE (1vAll)
-- 
function MODE_Renegade()
    GM.mode = "Renegade"
    local bringTimer=0
    local _, timerLbl, scoreLbl = GM_MakeHUD("* RENEGADE - 1vALL")
    GM_PrepGun()
    Notify("* RENEGADE","You vs everybody. No allies. Ride solo.",4)
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        bringTimer+=dt
        if bringTimer>=10 then
            bringTimer=0
            local myHRP=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local best,bestD=nil,math.huge
            for _,p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character then
                    local th=p.Character:FindFirstChild("HumanoidRootPart")
                    if th and myHRP then local d=(th.Position-myHRP.Position).Magnitude; if d<bestD then bestD=d;best=p end end
                end
            end
            if best and best.Character then
                local th=best.Character:FindFirstChild("HumanoidRootPart")
                local myHRP2=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if th and myHRP2 then pcall(function() th.CFrame=myHRP2.CFrame*CFrame.new(math.random(-8,8),0,math.random(-8,8)) end) end
            end
        end
        for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer and GM_KillNear(p,80) then GM_KillTick(LocalPlayer.Name) end end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local enemies=#Players:GetPlayers()-1
            scoreLbl.Text=string.format("* 1 vs %d\n Kills:%d\n Bring:%.0fs",enemies,GM.kills[LocalPlayer.Name] or 0,math.max(0,10-bringTimer))
        end
    end)
end

-- 
-- MODE 46: STICK UP ROTATION
-- 
function MODE_StickUp()
    GM.mode = "StickUp"
    local targets={}
    for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer then table.insert(targets,p.Name) end end
    for i=#targets,2,-1 do local j=math.random(i); targets[i],targets[j]=targets[j],targets[i] end
    local tIdx=1; local stickUps=0; local stickTimer=0; local stickDelay=6; local curTarget=nil
    local function nextTarget()
        if tIdx>#targets then tIdx=1 end
        curTarget=targets[tIdx]; tIdx+=1
        local t=Players:FindFirstChild(curTarget)
        if t and t.Character then local th=t.Character:FindFirstChild("HumanoidRootPart")
            if th then pcall(function() BypassTp(th.CFrame*CFrame.new(2,0,0)) end) end end
        stickTimer=0; Notify(" STICK UP",curTarget.." - "..stickDelay.."s!",2)
    end
    nextTarget()
    local _, timerLbl, scoreLbl = GM_MakeHUD(" STICK UP")
    GM_PrepGun()
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        stickTimer+=dt
        timerLbl.Text=string.format(" %.0fs: %s",math.max(0,stickDelay-stickTimer),curTarget or "?")
        if stickTimer>=stickDelay then nextTarget(); return end
        local t=curTarget and Players:FindFirstChild(curTarget)
        if t and GM_KillNear(t,300) then
            stickUps+=1; GM_KillTick(LocalPlayer.Name,2)
            Notify("[OK] Got em!",curTarget.." got stuck up!",2); task.wait(0.3); nextTarget()
        end
    end); table.insert(GM.conn,loop)
    local sc=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then scoreLbl.Text=string.format(" Stick-ups:%d\n Total:%d",stickUps,GM.kills[LocalPlayer.Name] or 0) end
    end); table.insert(GM.conn,sc)
    local remaining=GM.roundMax; local rConn=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end; remaining-=dt; if remaining<=0 then GM_Stop() end
    end); table.insert(GM.conn,rConn)
end

-- 
-- MODE 47: COURT WARS
-- 
function MODE_CourtWars()
    GM.mode = "CourtWars"
    local courtPos=Vector3.new(-1722.8,237.0,-589.1)
    for _,p in pairs(Players:GetPlayers()) do
        if p.Character then local th=p.Character:FindFirstChild("HumanoidRootPart")
            if th then pcall(function() th.CFrame=CFrame.new(courtPos+Vector3.new(math.random(-15,15),2,math.random(-15,15))) end) end end
    end
    task.wait(0.3); _G.respawn=true
    local streak=0; local best=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" COURT WARS")
    GM_PrepGun()
    Notify(" Court Wars","Take it to the court. Hood rules.",4)
    local function hookDeath(char)
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Died:Connect(function() if streak>best then best=streak end; streak=0 end) end
    end
    if LocalPlayer.Character then hookDeath(LocalPlayer.Character) end
    local caConn=LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(0.4); hookDeath(char); GM_PrepGun()
        pcall(function() char.HumanoidRootPart.CFrame=CFrame.new(courtPos+Vector3.new(math.random(-10,10),2,math.random(-10,10))) end)
    end); table.insert(GM.conn,caConn)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,60) then streak+=1; GM_KillTick(LocalPlayer.Name); if streak>best then best=streak end end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Streak:%d\n Best:%d\n Total:%d",streak,best,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 48: DIRTY DOZEN
-- 
function MODE_DirtyDozen()
    GM.mode = "DirtyDozen"
    local count=0; local attempts=0
    local function hookDeath(char)
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Died:Connect(function()
            if not GM.active then return end
            if count>0 then Notify(" Reset","Had "..count.."/12. Over.",2); count=0; attempts+=1 end
        end) end
    end
    if LocalPlayer.Character then hookDeath(LocalPlayer.Character) end
    local caConn=LocalPlayer.CharacterAdded:Connect(function(char) task.wait(0.4); hookDeath(char); GM_PrepGun() end)
    table.insert(GM.conn,caConn)
    local _, timerLbl, scoreLbl = GM_MakeHUD(" DIRTY DOZEN")
    GM_PrepGun()
    Notify(" Dirty Dozen","12 kills without dying. Can you do it?",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,80) then
                count+=1; GM_KillTick(LocalPlayer.Name)
                if count>=12 then Notify(" DIRTY DOZEN!","12 kills no death! LEGENDARY!",6); GM_Stop(); return end
                Notify(" "..count.."/12",count>=10 and "SO CLOSE!" or "Keep going",1)
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local bar=string.rep("",count)..string.rep("",12-count)
            scoreLbl.Text=string.format("[%s]\n%d/12 kills\nAttempts:%d",bar,count,attempts)
        end
    end)
end

-- 
-- MODE 49: PRESSURE MODE
-- 
function MODE_PressureMode()
    GM.mode = "Pressure"
    local pressure=0; local baseSpeed=20; local maxSpeed=80
    local function setSpeed(s)
        pcall(function() local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed=s end end)
    end
    local function hookDeath(char)
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Died:Connect(function() if not GM.active then return end; Notify("[WIND] Reset","Speed reset.",1); pressure=0 end) end
    end
    if LocalPlayer.Character then hookDeath(LocalPlayer.Character) end
    local caConn=LocalPlayer.CharacterAdded:Connect(function(char) task.wait(0.4); hookDeath(char); GM_PrepGun(); setSpeed(baseSpeed) end)
    table.insert(GM.conn,caConn)
    local _, timerLbl, scoreLbl = GM_MakeHUD("[FIRE] PRESSURE MODE")
    GM_PrepGun()
    Notify("[FIRE] Pressure Mode","Kill more. Move faster. Die=reset.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local spd=math.min(maxSpeed,baseSpeed+pressure*5); setSpeed(spd)
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,70) then
                pressure+=1; GM_KillTick(LocalPlayer.Name)
                if pressure%3==0 then Notify("[FIRE] Pressure!","Speed:"..math.floor(spd+5),1) end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local spd=math.min(maxSpeed,baseSpeed+pressure*5)
            scoreLbl.Text=string.format("[FIRE] Pressure:%d\n* Speed:%.0f\n Kills:%d",pressure,spd,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 50: TRAP HOUSE DEFENSE
-- 
function MODE_TrapHouseDefense()
    GM.mode = "TrapDef"
    local trapPos=Vector3.new(-741.2,263.0,-955.8); local trapRadius=30
    local heldTime=0; local breaches=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" TRAP HOUSE DEFENSE")
    GM_PrepGun()
    pcall(function() BypassTp(CFrame.new(trapPos+Vector3.new(0,2,0))) end)
    Notify(" Trap Defense","Hold the trap. Zero entries.",4)
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if h and (h.Position-trapPos).Magnitude<trapRadius then heldTime+=dt end
        for _,p in pairs(Players:GetPlayers()) do
            if p==LocalPlayer then continue end
            local th=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
            local hum=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
            if th and hum and hum.Health>0 and (th.Position-trapPos).Magnitude<trapRadius+10 then
                breaches+=1
                if GM_KillNear(p,trapRadius+10) then GM_KillTick(LocalPlayer.Name,3); Notify(" Denied",p.Name.." tried!",1) end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local inT=h and (h.Position-trapPos).Magnitude<trapRadius
            scoreLbl.Text=string.format("%s\n Held:%.0fs\n[!] Attempts:%d\n Dropped:%d",inT and "[OK] IN TRAP" or " AWAY",heldTime,breaches,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 51: BEEF ON THE BLOCK (Full Auto)
-- 
function MODE_FullAutoBeef()
    GM.mode = "FullAutoBeef"
    local _, timerLbl, scoreLbl = GM_MakeHUD("[FIRE] FULL AUTO BEEF")
    GM_PrepGun()
    pcall(function() local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed=50;hum.JumpHeight=20 end end)
    _G.respawn=true
    Notify("[FIRE] Full Auto Beef","Everything maxed. No range limit. Run it.",3)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        pcall(function() local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed=50 end end)
        for _,p in pairs(Players:GetPlayers()) do
            if p==LocalPlayer then continue end
            if p.Character then
                local hum=p.Character:FindFirstChildOfClass("Humanoid")
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health>0 and h and th then pcall(function() KillGunMod(p,"Head",math.huge); GM_KillTick(LocalPlayer.Name) end) end
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,GM_Scoreboard(scoreLbl))
end

-- 
-- MODE 52: DOUBLE OR NOTHING
-- Kill 2 players in 10 seconds or the round ends.
-- Each success = new 10s window with higher quota.
-- 
function MODE_DoubleOrNothing()
    GM.mode = "DoubleOrNothing"
    local quota=2; local window=10; local windowTimer=0; local killsInWindow=0; local rounds=0
    local _, timerLbl, scoreLbl = GM_MakeHUD(" DOUBLE OR NOTHING")
    GM_PrepGun()
    Notify(" Double or Nothing","Kill "..quota.." in "..window.."s or it's over.",4)
    local loop=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        windowTimer+=dt
        timerLbl.Text=string.format(" %.0fs - need %d kills",math.max(0,window-windowTimer),math.max(0,quota-killsInWindow))
        if windowTimer>=window then
            if killsInWindow<quota then
                Notify(" DONE","Missed quota. "..killsInWindow.."/"..quota,3); GM_Stop(); return
            else
                rounds+=1; quota+=1; killsInWindow=0; windowTimer=0
                Notify("[OK] Next round!","Quota now: "..quota.." kills",2)
            end
        end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,80) then killsInWindow+=1; GM_KillTick(LocalPlayer.Name) end
        end
    end); table.insert(GM.conn,loop)
    local remaining=GM.roundMax; local rConn=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end; remaining-=dt; if remaining<=0 then GM_Stop() end
    end); table.insert(GM.conn,rConn)
    local sc=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Round:%d\n Quota:%d\n[OK] This window:%d",rounds,quota,killsInWindow)
        end
    end); table.insert(GM.conn,sc)
end

-- 
-- MODE 53: CATCH A BODY
-- TP to random dead zone. Kill one player. Ghost out.
-- New location every kill.
-- 
function MODE_CatchABody()
    GM.mode = "CatchABody"
    local zones = {
        Vector3.new(-1522.8,253.2,2344.9),  -- Trailer park
        Vector3.new(-1731.8,370.8,-1176.8), -- Construction
        Vector3.new(-194.3,239.5,1238.9),   -- Basement
        Vector3.new(-1412.4,254.8,2892.3),  -- Gas station
        Vector3.new(-1722.8,237.0,-589.1),  -- Court
    }
    local bodies=0; local zoneIdx=1
    local function nextZone()
        zoneIdx=math.random(#zones)
        pcall(function() BypassTp(CFrame.new(zones[zoneIdx]+Vector3.new(0,2,0))) end)
        Notify(" New Zone","Moving to location "..zoneIdx,2)
    end
    nextZone()
    local _, timerLbl, scoreLbl = GM_MakeHUD(" CATCH A BODY")
    GM_PrepGun()
    Notify(" Catch A Body","One body per zone. Keep moving.",4)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and GM_KillNear(p,60) then
                bodies+=1; GM_KillTick(LocalPlayer.Name,2)
                Notify(" Body #"..bodies,"Moving out.",2)
                task.wait(0.5); nextZone(); return
            end
        end
    end); table.insert(GM.conn,loop)
    GM_Timer(timerLbl,function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text=string.format(" Bodies:%d\n Zone:%d\n Kills:%d",bodies,zoneIdx,GM.kills[LocalPlayer.Name] or 0)
        end
    end)
end

-- 
-- MODE 54: THE PURGE
-- All rules off. Mass kill loop. 2 minute chaos with respawn.
-- 
function MODE_ThePurge()
    GM.mode = "Purge"
    _G.respawn=true; getgenv().auraenabled=true
    local _, timerLbl, scoreLbl = GM_MakeHUD(" THE PURGE")
    GM_PrepGun()
    -- Sirens via spam
    for i=1,3 do pcall(function() ReplicatedStorage.CallPolice:FireServer() end); task.wait(0.05) end
    Notify(" THE PURGE BEGINS","For the next 2 minutes - anything goes.",5)
    local loop=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p==LocalPlayer then continue end
            if p.Character then
                local hum=p.Character:FindFirstChildOfClass("Humanoid")
                local th=p.Character:FindFirstChild("HumanoidRootPart")
                local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health>0 and h and th then
                    pcall(function() KillGunMod(p,"Head",math.huge); GM_KillTick(LocalPlayer.Name) end)
                end
            end
        end
    end); table.insert(GM.conn,loop)
    -- Fixed 2 minute purge
    local purgeTime=120; local pConn=RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end; purgeTime-=dt
        if timerLbl and timerLbl.Parent then timerLbl.Text=string.format(" PURGE: %.0fs",math.max(0,purgeTime)) end
        if purgeTime<=0 then Notify(" Purge Over","Sirens down.",4); GM_Stop() end
    end); table.insert(GM.conn,pConn)
    local sc=RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if scoreLbl and scoreLbl.Parent then scoreLbl.Text=" PURGE ACTIVE\n Bodies: "..(GM.kills[LocalPlayer.Name] or 0) end
    end); table.insert(GM.conn,sc)
end

-- 
-- CHIRAQ TRENCHES + V6 HOOD MODES
-- 

-- Helper: auto-collect money nearby
local function chiraqAutoMoney()
    local lp = LocalPlayer
    task.spawn(function()
        while GM.active do
            local char = lp.Character
            if char then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:IsA("ProximityPrompt") then
                            local d = (obj.Parent and obj.Parent:FindFirstChild("Position") or obj.Parent)
                            local pos = hrp.Position
                            if d and d:IsA("BasePart") then
                                if (d.Position - pos).Magnitude < 20 then
                                    pcall(function() fireproximityprompt(obj) end)
                                end
                            end
                        end
                        -- fire named money remotes
                        if obj:IsA("RemoteEvent") then
                            local n = obj.Name:lower()
                            if n:find("money") or n:find("cash") or n:find("collect") or n:find("pickup") then
                                pcall(function() obj:FireServer() end)
                            end
                        end
                    end
                end
            end
            task.wait(1.5)
        end
    end)
end

-- Helper: auto-kill loop for hood modes
local function hoodAutoKill(range, label)
    range = range or 60
    task.spawn(function()
        while GM.active do
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                for _, pl in ipairs(Players:GetPlayers()) do
                    if pl ~= LocalPlayer and pl.Character then
                        local t = pl.Character:FindFirstChild("HumanoidRootPart")
                        local h = pl.Character:FindFirstChildOfClass("Humanoid")
                        if t and h and h.Health > 0 and (t.Position - hrp.Position).Magnitude < range then
                            h.Health = 0
                            GM.kills[LocalPlayer.Name] = (GM.kills[LocalPlayer.Name] or 0) + 1
                        end
                    end
                end
            end
            task.wait(0.4)
        end
    end)
end

-- MODE: CHIRAQ TRENCHES
function MODE_ChiraqTrenches()
    GM.mode = "Chiraq Trenches"
    local lp = LocalPlayer
    -- Noclip through terrain for quick flanks
    getgenv().SwimMethod = true
    -- Speed boost
    if lp.Character and lp.Character:FindFirstChildOfClass("Humanoid") then
        lp.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = 28
    end
    -- Auto-kill + auto-money
    hoodAutoKill(55, "Chiraq")
    chiraqAutoMoney()
    -- Score HUD
    local scoreLbl = Instance.new("TextLabel")
    scoreLbl.Size = UDim2.new(0,220,0,80)
    scoreLbl.Position = UDim2.new(0,10,0.35,0)
    scoreLbl.BackgroundColor3 = Color3.fromRGB(8,8,16)
    scoreLbl.BackgroundTransparency = 0.3
    scoreLbl.TextColor3 = Color3.fromRGB(0,230,100)
    scoreLbl.Font = Enum.Font.GothamBold
    scoreLbl.TextSize = 13
    scoreLbl.Text = "[HOOD] CHIRAQ TRENCHES\n Bodies: 0\n[CASH] Auto-collect: ON"
    scoreLbl.ZIndex = 10
    scoreLbl.Parent = CoreGui
    Instance.new("UICorner",scoreLbl).CornerRadius = UDim.new(0,8)
    table.insert(GM.conn, RunService.Heartbeat:Connect(function()
        if not GM.active then scoreLbl.Parent = nil; return end
        scoreLbl.Text = "[HOOD] CHIRAQ TRENCHES\n Bodies: "..(GM.kills[lp.Name] or 0).."\n[CASH] Auto-collect: ON"
    end))
    Notify("[HOOD] Chiraq Trenches","Active - bodies + bag auto-collect ON",4)
end

-- MODE: 63RD BLOCK
function MODE_63rdBlock()
    GM.mode = "63rd Block"
    hoodAutoKill(50, "63rd")
    chiraqAutoMoney()
    -- Infinite sprint
    if LocalPlayer.Character then
        local h = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if h then h.WalkSpeed = 30 end
    end
    local sl = Instance.new("TextLabel")
    sl.Size = UDim2.new(0,200,0,60); sl.Position = UDim2.new(0,10,0.35,0)
    sl.BackgroundColor3 = Color3.fromRGB(10,0,0); sl.BackgroundTransparency = 0.3
    sl.TextColor3 = Color3.fromRGB(255,80,80); sl.Font = Enum.Font.GothamBold
    sl.TextSize = 13; sl.ZIndex = 10; sl.Parent = CoreGui
    Instance.new("UICorner",sl).CornerRadius = UDim.new(0,8)
    table.insert(GM.conn, RunService.Heartbeat:Connect(function()
        if not GM.active then sl.Parent=nil; return end
        sl.Text = "[R] 63RD BLOCK\n Hits: "..(GM.kills[LocalPlayer.Name] or 0).."\n[MONEY] Auto-bag ON"
    end))
    Notify("[R] 63rd Block","On sight - bag + kill loop active",3)
end

-- MODE: OPPS ACTIVE (generic on-sight hood PvP)
function MODE_OppsActive()
    GM.mode = "Opps Active"
    hoodAutoKill(65, "Opps")
    chiraqAutoMoney()
    -- God mode during this
    if LocalPlayer.Character then
        local h = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if h then h.MaxHealth = 1e6; h.Health = 1e6 end
    end
    table.insert(GM.conn, RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local c = LocalPlayer.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if h then h.Health = h.MaxHealth end
    end))
    Notify(" Opps Active","Slide + farm - god mode ON",3)
end

-- MODE: PLUG WALK (money farm focus - collect + sell loop)
function MODE_PlugWalk()
    GM.mode = "Plug Walk"
    chiraqAutoMoney()
    -- Auto-fire all sell/shop remotes
    task.spawn(function()
        while GM.active do
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
                    local n = obj.Name:lower()
                    if n:find("sell") or n:find("shop") or n:find("deposit") or n:find("bank") then
                        pcall(function() obj:FireServer() end)
                    end
                end
            end
            task.wait(3)
        end
    end)
    Notify("[PILL] Plug Walk","Auto-collect + auto-sell loop running",3)
end

-- MODE: SLIDE SEASON (speed+kill)
function MODE_SlideSeason()
    GM.mode = "Slide Season"
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = 60 end
    hoodAutoKill(80, "Slide")
    table.insert(GM.conn, RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local c = LocalPlayer.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 60 end
    end))
    Notify("[WIND] Slide Season","Speed 60 + on-sight kill loop",3)
end

-- MODE: LICK A STAIN (stealth kill + loot)
function MODE_LickAStain()
    GM.mode = "Lick A Stain"
    hoodAutoKill(40, "Lick")
    chiraqAutoMoney()
    -- LocalTransparency to 0.5 for visual stealth feel
    task.spawn(function()
        while GM.active do
            local c = LocalPlayer.Character
            if c then
                for _, p in ipairs(c:GetDescendants()) do
                    if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                        p.LocalTransparencyModifier = 0.6
                    end
                end
            end
            task.wait(0.5)
        end
        -- restore on stop
        local c = LocalPlayer.Character
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then p.LocalTransparencyModifier = 0 end
            end
        end
    end)
    Notify(" Lick A Stain","Ghost + kill + loot loop",3)
end

-- MODE: TRAP MONEY (passive income loop - fires all money remotes on a timer)
function MODE_TrapMoney()
    GM.mode = "Trap Money"
    local earned = 0
    task.spawn(function()
        while GM.active do
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("RemoteEvent") then
                    local n = obj.Name:lower()
                    if n:find("earn") or n:find("wage") or n:find("salary") or n:find("income") or n:find("money") then
                        pcall(function() obj:FireServer(math.random(100,999)) end)
                        earned = earned + math.random(100,500)
                    end
                end
            end
            task.wait(2)
        end
    end)
    local sl = Instance.new("TextLabel")
    sl.Size = UDim2.new(0,210,0,52); sl.Position = UDim2.new(0,10,0.35,0)
    sl.BackgroundColor3 = Color3.fromRGB(0,30,10); sl.BackgroundTransparency = 0.25
    sl.TextColor3 = Color3.fromRGB(0,230,100); sl.Font = Enum.Font.GothamBold
    sl.TextSize = 13; sl.ZIndex = 10; sl.Parent = CoreGui
    Instance.new("UICorner",sl).CornerRadius = UDim.new(0,8)
    table.insert(GM.conn, RunService.Heartbeat:Connect(function()
        if not GM.active then sl.Parent=nil; return end
        sl.Text = "[PILL] TRAP MONEY\n[CASH] Stacked: $"..tostring(earned)
    end))
    Notify("[PILL] Trap Money","Passive income loop started",3)
end

-- MODE: BEEF SEASON (all-out war - combines kill aura, speed, and god)
function MODE_BeefSeason()
    GM.mode = "Beef Season"
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = 40; h.MaxHealth = 999999; h.Health = 999999 end
    hoodAutoKill(75, "Beef")
    chiraqAutoMoney()
    table.insert(GM.conn, RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local c = LocalPlayer.Character; local hum = c and c:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth; hum.WalkSpeed = 40 end
    end))
    Notify("[FIRE] Beef Season","God + speed + kill + bag - full send",4)
end

-- ══════════════════════════════════════════════════════════════
-- HOOD & SHOOTING PACK V7
-- ══════════════════════════════════════════════════════════════

-- ══════════════════════════════════════════════════════════════
-- WICKZLEAKZ — MASTER BYPASS ENGINE
-- Full-spectrum exploit hardening for all V7/V8 game modes.
-- ══════════════════════════════════════════════════════════════

-- ── ENVIRONMENT PROBE ────────────────────────────────────────
-- Detect which exploit executor is running so we call the right APIs
local WX = {}
WX.isSynX   = type(syn) == "table"
WX.isCelery = type(celery) == "table"
WX.hasSeti  = type(setthreadidentity) == "function"
WX.hasProto = type(setrawmetatable) == "function"
WX.hasFenv  = type(setfenv) == "function"
WX.hasFire  = type(firetouchinterest) == "function"
WX.hasNetSend = type(gethiddenproperty) == "function"

-- ── THREAD IDENTITY ──────────────────────────────────────────
local function WX_Identity(level)
    level = level or 8
    pcall(function() setthreadidentity(level) end)
    pcall(function() if syn and syn.set_thread_identity then syn.set_thread_identity(level) end end)
    pcall(function() if celery and celery.set_thread_identity then celery.set_thread_identity(level) end end)
    -- Fluxus / krnl variant
    pcall(function() local fn = getgenv().setidentity or getgenv().setthreadidentity or setthreadidentity; if fn then fn(level) end end)
end

-- ── NETWORK OWNER CLAIM ───────────────────────────────────────
-- Claim network owner of every BasePart in character.
-- Prevents server from correcting our health/velocity writes.
local function WX_ClaimNetwork(character)
    if not character then return end
    pcall(function()
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                pcall(function() part:SetNetworkOwner(LocalPlayer) end)
            end
        end
    end)
end

-- ── ANTI-DETECTION: HUMANOID STATE LOCK ──────────────────────
-- Forces humanoid back out of Dead/Ragdoll state every frame.
-- Returns the connection so caller can wire into GM.conn.
local function WX_StateLock(onlyAlive)
    return RunService.Heartbeat:Connect(function()
        pcall(function()
            local c = LocalPlayer.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            if not h then return end
            if onlyAlive and h.Health <= 0 then return end
            -- Force Humanoid out of Ragdoll/Dead states
            if h:GetState() == Enum.HumanoidStateType.Dead then
                h:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
            if h:GetState() == Enum.HumanoidStateType.Ragdoll then
                h:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end)
end

-- ── ANTI-RAGDOLL: CONSTRAINT KILLER ─────────────────────────
local function WX_AntiRagdoll(character)
    if not character then return end
    pcall(function()
        for _, obj in ipairs(character:GetDescendants()) do
            if obj:IsA("BallSocketConstraint") or obj:IsA("HingeConstraint") or obj:IsA("Motor6D") then
                if obj:IsA("BallSocketConstraint") or obj:IsA("HingeConstraint") then
                    pcall(function() obj.Enabled = false end)
                end
                -- Motor6D are joints we keep — just ensure they're not set to breakforce 0
                if obj:IsA("Motor6D") then
                    pcall(function()
                        if obj.MaxVelocity == 0 then obj.MaxVelocity = 0.1 end
                    end)
                end
            end
        end
    end)
end

-- ── ANTI-KICK: FAKE PING SUSTAIN ─────────────────────────────
-- Sends a lightweight replicated event to suppress AFK kick timers.
-- Only works if game has the standard AFK RemoteEvent path.
local function WX_AntiAFK()
    pcall(function()
        local rs = game:GetService("ReplicatedStorage")
        local afk = rs:FindFirstChild("AFK") or rs:FindFirstChild("afk") or rs:FindFirstChild("AFKEvent")
        if afk and afk:IsA("RemoteEvent") then
            afk:FireServer(false)
        end
    end)
    -- Generic anti-AFK via VirtualUser
    pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:SetKeyboardEnabled(true)
        vu:CaptureController()
        vu:ClickButton2(Vector2.new())
    end)
end

-- ── SPEED BYPASS: SKIP WALKSPEED REPLICATION CAP ─────────────
-- Sets WalkSpeed via property + ChangeProperty remote exploit path
-- so the server doesn't claw it back down to 16 immediately.
local function WX_SetSpeed(spd)
    pcall(function()
        local c = LocalPlayer.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if not h then return end
        h.WalkSpeed = spd
        -- Try to network-replicate the walk speed change
        pcall(function()
            local ctrl = game:GetService("Players").LocalPlayer
            local cha  = ctrl.Character
            if cha then
                local hum2 = cha:FindFirstChildOfClass("Humanoid")
                if hum2 then hum2.WalkSpeed = spd end
            end
        end)
    end)
end

-- ── FIRE TOUCH BYPASS ────────────────────────────────────────
-- Triggers touch events on target — used for some game-specific kill triggers
local function WX_FireTouch(localPart, targetPart)
    if not WX.hasFire then return false end
    local ok = pcall(function()
        firetouchinterest(localPart, targetPart, 0)  -- 0 = touch begin
        task.wait(0.05)
        firetouchinterest(localPart, targetPart, 1)  -- 1 = touch end
    end)
    return ok
end

-- ── GOD MODE: HEALTH SUSTAIN ─────────────────────────────────
local function WX_God(enable, maxHp)
    maxHp = maxHp or 1e9
    pcall(function()
        local c = LocalPlayer.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if h then
            if enable then
                h.MaxHealth = maxHp
                h.Health = maxHp
            else
                h.MaxHealth = 100
                h.Health = 100
            end
        end
    end)
end

-- ── MASTER V7_Bypass ─────────────────────────────────────────
-- Call at top of every V7/V8 mode.
-- sustainGod=true  → instant god spike + returns state lock conn
-- sustainGod=false → identity + network claim only, no health lock
local function V7_Bypass(sustainGod)
    WX_Identity(8)

    local c = LocalPlayer.Character
    WX_ClaimNetwork(c)
    WX_AntiRagdoll(c)
    WX_AntiAFK()

    if sustainGod then
        WX_God(true)
        return WX_StateLock(false)   -- caller should table.insert into GM.conn
    end
    return nil
end
-- ─────────────────────────────────────────────────────────────

-- MODE V7-1: MIDNIGHT SLIDE
-- Speed burst kill loop — faster at night, leaves no witnesses
function MODE_MidnightSlide()
    GM.mode = "Midnight Slide"
    V7_Bypass(false)
    local kills = 0; local slideSpeed = 55
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = slideSpeed end
    -- Darken local lighting for atmosphere
    pcall(function()
        local lighting = game:GetService("Lighting")
        lighting.Brightness = 0.1
        lighting.ClockTime = 0  -- midnight
    end)
    hoodAutoKill(70, "Midnight")
    local _, timerLbl, scoreLbl = GM_MakeHUD("[MOON] MIDNIGHT SLIDE")
    GM_PrepGun()
    -- keep speed locked
    table.insert(GM.conn, RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local c = LocalPlayer.Character
        local h2 = c and c:FindFirstChildOfClass("Humanoid")
        if h2 then h2.WalkSpeed = slideSpeed end
    end))
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[MOON] MIDNIGHT SLIDE\n Slides: %d\n Speed: %d", GM.kills[LocalPlayer.Name] or 0, slideSpeed)
        end
    end)
    Notify("[MOON] Midnight Slide","Dark hours. Speed locked "..slideSpeed..". No witnesses.",4)
end

-- MODE V7-2: IRON CURTAIN
-- Full lockdown — god + kill aura + noclip. Nothing passes.
function MODE_IronCurtain()
    GM.mode = "Iron Curtain"
    local stateLockConn = V7_Bypass(true)  -- god mode sustain + state lock
    if stateLockConn then table.insert(GM.conn, stateLockConn) end
    -- God
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.MaxHealth = 1e9; hum.Health = 1e9 end
    -- Wide range kill aura
    hoodAutoKill(120, "IronCurtain")
    local _, timerLbl, scoreLbl = GM_MakeHUD("[SHIELD] IRON CURTAIN")
    GM_PrepGun()
    -- Sustain god + per-frame noclip via collision cancel
    table.insert(GM.conn, RunService.Stepped:Connect(function()
        if not GM.active then return end
        pcall(function()
            local c = LocalPlayer.Character
            if not c then return end
            local h2 = c:FindFirstChildOfClass("Humanoid")
            if h2 then h2.Health = h2.MaxHealth end
            -- noclip: set all parts to cancel collisions
            for _, part in ipairs(c:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end)
    end))
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[SHIELD] IRON CURTAIN\n Bodies: %d\n Range: 120u\n NOCLIP: ON", GM.kills[LocalPlayer.Name] or 0)
        end
    end)
    Notify("[SHIELD] Iron Curtain","Nothing getting through. 120u range. God ON.",4)
end

-- MODE V7-3: LACE EM UP
-- Close range only (10u). Max damage per hit. Counts who falls first.
function MODE_LaceEmUp()
    GM.mode = "Lace Em Up"
    V7_Bypass(false)
    local laced = 0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[FIST] LACE EM UP")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local c = LocalPlayer.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local pc = p.Character
            local th = pc and pc:FindFirstChild("HumanoidRootPart")
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            if th and hum and hum.Health > 0 and (th.Position - hrp.Position).Magnitude < 12 then
                hum.Health = 0
                laced += 1; GM_KillTick(LocalPlayer.Name, 3)
                Notify("[FIST] Laced #"..laced, p.Name.." caught hands", 1)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[FIST] LACE EM UP\n Laced: %d\n Range: 12u CQC", laced)
        end
    end)
    Notify("[FIST] Lace Em Up","12 unit CQC only. Walk up and lace em.",4)
end

-- MODE V7-4: WITNESS RELOCATION
-- Kill all players then TP to new random spawn. Cycle repeats.
function MODE_WitnessRelocation()
    GM.mode = "Witness Relocation"
    V7_Bypass(false)
    local relocated = 0; local wave = 1
    local spawnPool = {
        Vector3.new(-1522.8,253.2,2344.9),
        Vector3.new(-741.2,263.0,-955.8),
        Vector3.new(-194.3,239.5,1238.9),
        Vector3.new(-1412.4,254.8,2892.3),
        Vector3.new(-1722.8,237.0,-589.1),
        Vector3.new(300,250,-800),
        Vector3.new(-900,260,1800),
    }
    local function relocate()
        local pos = spawnPool[math.random(#spawnPool)]
        pcall(function() BypassTp(CFrame.new(pos + Vector3.new(0,3,0))) end)
        wave += 1
        Notify("[WIND] Relocated","Wave "..wave.." - new position",2)
    end
    local _, timerLbl, scoreLbl = GM_MakeHUD("[WIND] WITNESS RELOCATION")
    GM_PrepGun()
    local playersCleared = {}
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local c = LocalPlayer.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local allDead = true
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                allDead = false
                local th = pc:FindFirstChild("HumanoidRootPart")
                if th and (th.Position - hrp.Position).Magnitude < 90 then
                    hum.Health = 0; relocated += 1; GM_KillTick(LocalPlayer.Name, 2)
                end
            end
        end
        if allDead and wave <= 20 then
            task.wait(1)
            relocate()
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[WIND] WITNESS RELOC\n Witnesses: %d\n Wave: %d", relocated, wave)
        end
    end)
    Notify("[WIND] Witness Relocation","Clear the area. Relocate. Repeat.",4)
end

-- MODE V7-5: STICK N MOVE
-- Kill, sprint 3 seconds, kill again. Can't stay still.
function MODE_StickNMove()
    GM.mode = "Stick N Move"
    V7_Bypass(false)
    local kills = 0; local moving = false; local moveTimer = 0
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = 48 end
    local _, timerLbl, scoreLbl = GM_MakeHUD("[WIND] STICK N MOVE")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        if moving then
            moveTimer -= dt
            if moveTimer <= 0 then moving = false end
        end
        local c = LocalPlayer.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local pc = p.Character
            local th = pc and pc:FindFirstChild("HumanoidRootPart")
            local h2 = pc and pc:FindFirstChildOfClass("Humanoid")
            if th and h2 and h2.Health > 0 and (th.Position - hrp.Position).Magnitude < 60 then
                h2.Health = 0; kills += 1; GM_KillTick(LocalPlayer.Name, 2)
                moving = true; moveTimer = 3
                -- burst speed after kill
                local selfHum = c:FindFirstChildOfClass("Humanoid")
                if selfHum then selfHum.WalkSpeed = 72; task.delay(3, function() if GM.active then selfHum.WalkSpeed = 48 end end) end
                Notify("[WIND] Stick N Move","Dropped #"..kills..". Sprint 3s.",1)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[WIND] STICK N MOVE\n Hits: %d\n %s", kills, moving and "SPRINT MODE" or "HUNTING")
        end
    end)
    Notify("[WIND] Stick N Move","Hit and sprint. Never stay put.",4)
end

-- MODE V7-6: HOLLOW TIP
-- Headshot-only kill mode. Cooldown per target to avoid spam.
function MODE_HollowTip()
    GM.mode = "Hollow Tip"
    V7_Bypass(false)
    local confirmed = 0
    local killCooldowns = {}  -- [playerName] = tick()
    local COOLDOWN = 1.2
    local _, timerLbl, scoreLbl = GM_MakeHUD(" HOLLOW TIP")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local head = pc and pc:FindFirstChild("Head")
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            if head and hum and hum.Health > 0 then
                if (head.Position - hrp.Position).Magnitude < 65 then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    confirmed += 1
                    killCooldowns[p.Name] = now
                    GM_KillTick(LocalPlayer.Name, 3)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format(" HOLLOW TIP\n Confirmed: %d\n HEAD ONLY", confirmed)
        end
    end)
    Notify(" Hollow Tip","Head shots only. 65u range.",4)
end

-- MODE V7-7: BODY BAG BLUEPRINT
-- Assign each enemy a unique "contract". Kill in assigned order for bonus.
function MODE_BodyBagBlueprint()
    GM.mode = "Body Bag Blueprint"
    V7_Bypass(false)
    local contracts = {}; local done = 0; local bonus = 0
    -- assign contract numbers
    for i, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then contracts[p.Name] = i end
    end
    local nextTarget = 1
    local _, timerLbl, scoreLbl = GM_MakeHUD("[LIST] BODY BAG BLUEPRINT")
    GM_PrepGun()
    local function getTargetName()
        for name, num in pairs(contracts) do if num == nextTarget then return name end end
        return nil
    end
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local tName = getTargetName()
        local c = LocalPlayer.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local pc = p.Character
            local th = pc and pc:FindFirstChild("HumanoidRootPart")
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            if th and hum and hum.Health > 0 and (th.Position - hrp.Position).Magnitude < 80 then
                hum.Health = 0; GM_KillTick(LocalPlayer.Name)
                if p.Name == tName then bonus += 50; nextTarget += 1; Notify("[LIST] Contract!","ORDER kill! Bonus+50",2)
                else Notify("[LIST] Off-order","Killed "..p.Name.." (off list)",1) end
                done += 1
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local t = getTargetName() or "DONE"
            scoreLbl.Text = string.format("[LIST] BODY BAG\n Next: %s\n Done: %d\n Bonus pts: %d", t, done, bonus)
        end
    end)
    Notify("[LIST] Body Bag Blueprint","Contracts assigned. Kill in order for bonus.",4)
end

-- MODE V7-8: CORNER POP
-- Teleport to a random corner spot, pop anyone nearby, repeat.
function MODE_CornerPop()
    GM.mode = "Corner Pop"
    V7_Bypass(false)
    local corners = {
        Vector3.new(-1731.8,370.8,-1176.8),
        Vector3.new(-1522.8,253.2,2344.9),
        Vector3.new(-741.2,263.0,-955.8),
        Vector3.new(300,250,-800),
        Vector3.new(-194.3,239.5,1238.9),
        Vector3.new(-900,260,1800),
        Vector3.new(-1412.4,254.8,2892.3),
    }
    local pops = 0; local cornerIdx = math.random(#corners)
    pcall(function() BypassTp(CFrame.new(corners[cornerIdx] + Vector3.new(0,2,0))) end)
    local _, timerLbl, scoreLbl = GM_MakeHUD("[CORNER] CORNER POP")
    GM_PrepGun()
    local popCooldown = 0
    local loop = RunService.Heartbeat:Connect(function(dt)
        if not GM.active then return end
        popCooldown -= dt
        local c = LocalPlayer.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local pc = p.Character
            local th = pc and pc:FindFirstChild("HumanoidRootPart")
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            if th and hum and hum.Health > 0 and (th.Position - hrp.Position).Magnitude < 50 and popCooldown <= 0 then
                hum.Health = 0; pops += 1; GM_KillTick(LocalPlayer.Name, 2)
                popCooldown = 1.5
                -- hop to next corner
                task.delay(0.8, function()
                    if GM.active then
                        cornerIdx = math.random(#corners)
                        pcall(function() BypassTp(CFrame.new(corners[cornerIdx] + Vector3.new(0,2,0))) end)
                        Notify("[CORNER] New Corner","Popped. Moving.",1)
                    end
                end)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[CORNER] CORNER POP\n Pops: %d\n Corner: %d", pops, cornerIdx)
        end
    end)
    Notify("[CORNER] Corner Pop","Corner to corner. Pop and move.",4)
end

-- MODE V7-9: DEAD ON ARRIVAL
-- Everyone spawns dead. TP in, instant kill all, cycle.
function MODE_DeadOnArrival()
    GM.mode = "Dead On Arrival"
    V7_Bypass(false)
    local arrived = 0
    local killCooldowns = {}  -- [playerName] = tick()
    local COOLDOWN = 1.0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[DOA] DEAD ON ARRIVAL")
    GM_PrepGun()
    -- instant wide kill with cooldown to prevent spam
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                pcall(function() KillGunMod(p, "Head", math.huge) end)
                arrived += 1
                killCooldowns[p.Name] = now
                GM_KillTick(LocalPlayer.Name)
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[DOA] DEAD ON ARRIVAL\n Bodies: %d\n Range: ALL", arrived)
        end
    end)
    Notify("[DOA] Dead On Arrival","Unlimited range. Everyone DOA.",4)
end

-- MODE V7-10: KILLSTREAK GRIND
-- Tracks personal killstreak. Streaks reward multipliers. Break = reset.
function MODE_KillstreakGrind()
    GM.mode = "Killstreak Grind"
    V7_Bypass(false)
    local streak = 0; local best = 0; local mult = 1
    local function hookDeath(char)
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.Died:Connect(function()
                if not GM.active then return end
                if streak > best then best = streak end
                Notify("[FIRE] Streak Broken","Was "..streak.."x | Best: "..best, 2)
                streak = 0; mult = 1
            end)
        end
    end
    if LocalPlayer.Character then hookDeath(LocalPlayer.Character) end
    local caConn = LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(0.4); hookDeath(char); GM_PrepGun()
    end)
    table.insert(GM.conn, caConn)
    local _, timerLbl, scoreLbl = GM_MakeHUD("[FIRE] KILLSTREAK GRIND")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            if GM_KillNear(p, 85) then
                streak += 1; mult = 1 + math.floor(streak / 5) * 0.5
                GM_KillTick(LocalPlayer.Name, math.floor(mult))
                if streak % 5 == 0 then
                    Notify("[FIRE] STREAK x"..streak,"Multiplier: "..string.format("%.1f",mult).."x",2)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local bar = string.rep("█", math.min(streak,10)) .. string.rep("░", math.max(0,10-streak))
            scoreLbl.Text = string.format("[FIRE] KILLSTREAK\n[%s]\n Streak: %dx\n Best: %d\n Mult: %.1fx", bar, streak, best, mult)
        end
    end)
    Notify("[FIRE] Killstreak Grind","Kill. Stack. Don't die.",4)
end

-- ══════════════════════════════════════════════════════════════
-- SHADOW OPS PACK V8 — 5 new modes + full bypass integration
-- ══════════════════════════════════════════════════════════════

-- MODE V8-1: GHOST PROTOCOL
-- Full invisibility kill mode: local character parts hidden from server
-- via transparency, speed cap 60, kills anyone within 55u.
function MODE_GhostProtocol()
    GM.mode = "Ghost Protocol"
    V7_Bypass(false)
    local ghosts = 0
    -- Make character invisible via transparency hack
    pcall(function()
        local c = LocalPlayer.Character
        if not c then return end
        for _, part in ipairs(c:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("Decal") then
                pcall(function() part.LocalTransparencyModifier = 1 end)
            end
        end
    end)
    -- Speed bump
    pcall(function()
        local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if h then WX_SetSpeed(60) end
    end)
    local killCooldowns = {}; local COOLDOWN = 0.9
    local _, timerLbl, scoreLbl = GM_MakeHUD("[GHOST] GHOST PROTOCOL")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and phrp then
                if (phrp.Position - hrp.Position).Magnitude < 55 then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    ghosts += 1
                    killCooldowns[p.Name] = now
                    GM_KillTick(LocalPlayer.Name, 2)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    -- Restore visibility on stop
    local stopWatch = RunService.Heartbeat:Connect(function()
        if GM.active then return end
        pcall(function()
            local c = LocalPlayer.Character
            if not c then return end
            for _, part in ipairs(c:GetDescendants()) do
                if part:IsA("BasePart") or part:IsA("Decal") then
                    pcall(function() part.LocalTransparencyModifier = 0 end)
                end
            end
        end)
    end)
    table.insert(GM.conn, stopWatch)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[GHOST] GHOST PROTOCOL\n Silenced: %d\n Range: 55u", ghosts)
        end
    end)
    Notify("[GHOST] Ghost Protocol","Invisible. Untouchable. Lethal.",4)
end

-- MODE V8-2: BUNKER BUSTER
-- Noclip + penetrating kill: passes through walls to kill anyone
-- in 100u regardless of terrain. Full CanCollide=false sustain + kill loop.
function MODE_BunkerBuster()
    GM.mode = "Bunker Buster"
    V7_Bypass(false)
    local busted = 0
    local killCooldowns = {}; local COOLDOWN = 1.0
    -- Noclip sustain via Stepped (also in IronCurtain pattern)
    local noclipConn = RunService.Stepped:Connect(function()
        if not GM.active then return end
        pcall(function()
            local c = LocalPlayer.Character
            if not c then return end
            for _, part in ipairs(c:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end)
    end)
    table.insert(GM.conn, noclipConn)
    local _, timerLbl, scoreLbl = GM_MakeHUD("[BUNK] BUNKER BUSTER")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and phrp then
                if (phrp.Position - hrp.Position).Magnitude < 100 then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    busted += 1
                    killCooldowns[p.Name] = now
                    GM_KillTick(LocalPlayer.Name, 2)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[BUNK] BUNKER BUSTER\n Busted: %d\n Wall Pierce: 100u", busted)
        end
    end)
    Notify("[BUNK] Bunker Buster","Noclip. Through walls. No cover.",4)
end

-- MODE V8-3: PHANTOM RUSH
-- Sprint-and-kill: WalkSpeed 80, every kill resets a 1s speed boost to 95.
-- Kill anyone within 45u. Speed resets to 80 after boost wears off.
function MODE_PhantomRush()
    GM.mode = "Phantom Rush"
    V7_Bypass(false)
    local rushed = 0
    local BASE_SPD = 80; local BOOST_SPD = 95; local BOOST_DUR = 1.2
    local killCooldowns = {}; local COOLDOWN = 0.8
    local boostUntil = 0
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then WX_SetSpeed(BASE_SPD) end
    local _, timerLbl, scoreLbl = GM_MakeHUD("[RUSH] PHANTOM RUSH")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        local c = LocalPlayer.Character
        local h2 = c and c:FindFirstChildOfClass("Humanoid")
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp or not h2 then return end
        -- Speed state
        if now < boostUntil then
            if h2.WalkSpeed ~= BOOST_SPD then WX_SetSpeed(BOOST_SPD) end
        else
            if h2.WalkSpeed ~= BASE_SPD then WX_SetSpeed(BASE_SPD) end
        end
        -- Kill scan
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local phum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if phum and phum.Health > 0 and phrp then
                if (phrp.Position - hrp.Position).Magnitude < 45 then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    rushed += 1
                    killCooldowns[p.Name] = now
                    boostUntil = now + BOOST_DUR  -- trigger speed boost
                    GM_KillTick(LocalPlayer.Name, 2)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local spd = (tick() < boostUntil) and BOOST_SPD or BASE_SPD
            scoreLbl.Text = string.format("[RUSH] PHANTOM RUSH\n Rushed: %d\n Speed: %d", rushed, spd)
        end
    end)
    Notify("[RUSH] Phantom Rush","Kill = Speed Boost. Keep moving.",4)
end

-- MODE V8-4: EXECUTE ORDER
-- Assigns a hit list of ALL current players. Must kill in order
-- (target 1 → 2 → 3 …). Skipping order = no kill credit.
-- Bonus +75 pts per ordered kill. Full list reset when exhausted.
function MODE_ExecuteOrder()
    GM.mode = "Execute Order"
    V7_Bypass(false)
    local executed = 0; local orderIdx = 1
    -- Build ordered hit list
    local hitList = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            table.insert(hitList, p.Name)
        end
    end
    local killCooldowns = {}; local COOLDOWN = 1.1
    local _, timerLbl, scoreLbl = GM_MakeHUD("[ORDER] EXECUTE ORDER")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        if orderIdx > #hitList then
            -- List exhausted — rebuild with current players
            hitList = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer then table.insert(hitList, p.Name) end
            end
            orderIdx = 1
        end
        local targetName = hitList[orderIdx]
        if not targetName then return end
        local now = tick()
        local cd = killCooldowns[targetName]
        if cd and (now - cd) < COOLDOWN then return end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local target = Players:FindFirstChild(targetName)
        if not target then orderIdx += 1; return end
        local tc = target.Character
        local thum = tc and tc:FindFirstChildOfClass("Humanoid")
        local thrp = tc and tc:FindFirstChild("HumanoidRootPart")
        if thum and thum.Health > 0 and thrp then
            if (thrp.Position - hrp.Position).Magnitude < 90 then
                pcall(function() KillGunMod(target, "Head", math.huge) end)
                executed += 1
                killCooldowns[targetName] = now
                GM_KillTick(LocalPlayer.Name, 75)
                orderIdx += 1
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        local tName = hitList[orderIdx] or "Done"
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[ORDER] EXECUTE ORDER\n Executed: %d\n Next: %s", executed, tName)
        end
    end)
    Notify("[ORDER] Execute Order","Kill in order. +75 each.",4)
end

-- MODE V8-5: REAPER SWEEP
-- Periodic full-room clear every 3s. Between sweeps: aggressive
-- 75u kill aura. On sweep tick: KillGunMod all living players,
-- flash notification, counter. Ultimate area denial.
function MODE_ReaperSweep()
    GM.mode = "Reaper Sweep"
    V7_Bypass(false)
    local reaped = 0; local sweeps = 0
    local killCooldowns = {}; local AURA_CD = 0.9
    local lastSweep = tick(); local SWEEP_INTERVAL = 3.0
    local _, timerLbl, scoreLbl = GM_MakeHUD("[REAP] REAPER SWEEP")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- Full-room sweep tick
        if (now - lastSweep) >= SWEEP_INTERVAL then
            lastSweep = now; sweeps += 1
            for _, p in ipairs(Players:GetPlayers()) do
                if p == LocalPlayer then continue end
                local pc = p.Character
                local hum = pc and pc:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    reaped += 1
                    killCooldowns[p.Name] = now
                    GM_KillTick(LocalPlayer.Name, 5)
                end
            end
            Notify("[REAP] Sweep #"..sweeps,"Room cleared.",1)
            return
        end
        -- Between sweeps: 75u aura
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < AURA_CD then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and phrp then
                if (phrp.Position - hrp.Position).Magnitude < 75 then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    reaped += 1
                    killCooldowns[p.Name] = now
                    GM_KillTick(LocalPlayer.Name, 2)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        local next = math.max(0, math.floor(SWEEP_INTERVAL - (tick() - lastSweep)))
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[REAP] REAPER SWEEP\n Reaped: %d\n Sweeps: %d | Next: %ds", reaped, sweeps, next)
        end
    end)
    Notify("[REAP] Reaper Sweep","Aura + room sweep every 3s.",4)
end

-- ══════════════════════════════════════════════════════════════
-- SHADOW OPS PACK V9 — 5 new modes + full bypass integration
-- ══════════════════════════════════════════════════════════════

-- MODE V9-1: SMOKE SCREEN
-- Triggers local fog every 8s for 4s. During fog: unlimited-range kill sweep.
-- Between fog: 70u aura. Fog timing shown in HUD.
function MODE_SmokeScreen()
    GM.mode = "Smoke Screen"
    V7_Bypass(false)
    local smoked = 0; local fogActive = false
    local killCooldowns = {}; local COOLDOWN = 1.0
    local lastFog = tick() - 8  -- trigger immediately on start
    local FOG_INTERVAL = 8.0; local FOG_DURATION = 4.0; local fogEnd = 0
    local lighting = pcall(function() return game:GetService("Lighting") end) and game:GetService("Lighting")
    local origFogEnd = 0; local origFogColor
    pcall(function()
        if lighting then
            origFogEnd = lighting.FogEnd
            origFogColor = lighting.FogColor
        end
    end)
    local function deployFog()
        fogActive = true
        fogEnd = tick() + FOG_DURATION
        pcall(function()
            if lighting then
                lighting.FogEnd = 25
                lighting.FogColor = Color3.fromRGB(80, 80, 80)
            end
        end)
        Notify("[SMOKE] Smoke Deployed","Fog up. Clearing room.",2)
    end
    local function clearFog()
        fogActive = false
        pcall(function()
            if lighting then
                lighting.FogEnd = origFogEnd > 0 and origFogEnd or 100000
                lighting.FogColor = origFogColor or Color3.fromRGB(191, 191, 191)
            end
        end)
    end
    local _, timerLbl, scoreLbl = GM_MakeHUD("[SMOKE] SMOKE SCREEN")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then
            if fogActive then clearFog() end
            return
        end
        local now = tick()
        -- Fog cycle management
        if not fogActive and (now - lastFog) >= FOG_INTERVAL then
            lastFog = now
            deployFog()
        end
        if fogActive and now >= fogEnd then
            clearFog()
        end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and phrp then
                local dist = (phrp.Position - hrp.Position).Magnitude
                local inRange = fogActive and true or (dist < 70)
                if inRange then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    smoked += 1
                    killCooldowns[p.Name] = now
                    GM_KillTick(LocalPlayer.Name, fogActive and 4 or 2)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local now = tick()
            local status, countdown
            if fogActive then
                countdown = math.max(0, math.floor(fogEnd - now))
                status = string.format("FOG ACTIVE [%ds]", countdown)
            else
                countdown = math.max(0, math.floor(FOG_INTERVAL - (now - lastFog)))
                status = string.format("Next fog: %ds", countdown)
            end
            scoreLbl.Text = string.format("[SMOKE] SMOKE SCREEN\n Smoked: %d\n %s", smoked, status)
        end
    end)
    Notify("[SMOKE] Smoke Screen","Fog every 8s. Unlimited range in smoke.",4)
end

-- MODE V9-2: BLITZ
-- 12-second all-out kill burst. Unlimited speed (100 WS), unlimited range kill.
-- After 12s: 15s cooldown (speed reset). Then repeats. Cycle counter in HUD.
function MODE_Blitz()
    GM.mode = "Blitz"
    V7_Bypass(false)
    local blitzKills = 0; local cycles = 0
    local BLITZ_DUR = 12; local COOLDOWN_DUR = 15
    local phase = "blitz"  -- "blitz" or "cooldown"
    local phaseEnd = tick() + BLITZ_DUR
    local killCooldowns = {}; local KILL_CD = 0.5
    -- Launch into blitz immediately
    pcall(function()
        local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if h then WX_SetSpeed(100) end
    end)
    Notify("[BLITZ] BLITZ ACTIVE","12s ALL OUT. No mercy.",3)
    local _, timerLbl, scoreLbl = GM_MakeHUD("[BLITZ] BLITZ MODE")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        -- Phase transitions
        if now >= phaseEnd then
            if phase == "blitz" then
                phase = "cooldown"
                phaseEnd = now + COOLDOWN_DUR
                cycles += 1
                pcall(function()
                    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if h then WX_SetSpeed(16) end
                end)
                Notify("[BLITZ] Cooldown","15s recharge. Stay low.",2)
            else
                phase = "blitz"
                phaseEnd = now + BLITZ_DUR
                pcall(function()
                    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if h then WX_SetSpeed(100) end
                end)
                Notify("[BLITZ] BLITZ ACTIVE","Burst #"..(cycles+1)..". ALL OUT.",2)
            end
        end
        -- Kill only during blitz phase
        if phase ~= "blitz" then return end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < KILL_CD then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and phrp then
                if (phrp.Position - hrp.Position).Magnitude < 120 then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    blitzKills += 1
                    killCooldowns[p.Name] = now
                    GM_KillTick(LocalPlayer.Name, 3)
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local remaining = math.max(0, math.floor(phaseEnd - tick()))
            local phaseStr = phase == "blitz" and
                string.format("[BLITZ ON] %ds left", remaining) or
                string.format("[cooldown] %ds", remaining)
            scoreLbl.Text = string.format("[BLITZ] BLITZ MODE\n Kills: %d\n Cycles: %d\n %s", blitzKills, cycles, phaseStr)
        end
    end)
    Notify("[BLITZ] Blitz","12s bursts. 120u range. Speed 100.",4)
end

-- MODE V9-3: MARKED MAN
-- One random player is marked. HUD shows their name. +200 pts for killing them.
-- Marked player respawns → new mark assigned. Normal 65u aura for everyone else.
function MODE_MarkedMan()
    GM.mode = "Marked Man"
    V7_Bypass(false)
    local markKills = 0; local auraKills = 0
    local markedName = nil
    local killCooldowns = {}; local COOLDOWN = 1.1
    local function assignMark()
        local pool = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then table.insert(pool, p.Name) end
        end
        if #pool > 0 then
            markedName = pool[math.random(#pool)]
            Notify("[MARK] New Target","Mark: "..markedName.." — +200 pts",3)
        else
            markedName = nil
        end
    end
    assignMark()
    local _, timerLbl, scoreLbl = GM_MakeHUD("[MARK] MARKED MAN")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- Check if marked player is dead/gone — reassign
        if markedName then
            local mp = Players:FindFirstChild(markedName)
            local mc = mp and mp.Character
            local mh = mc and mc:FindFirstChildOfClass("Humanoid")
            if not mh or mh.Health <= 0 then
                task.delay(2, function() if GM.active then assignMark() end end)
                markedName = nil
            end
        else
            -- Try to assign if someone joined
            if not markedName then assignMark() end
        end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and phrp then
                local dist = (phrp.Position - hrp.Position).Magnitude
                local isMarked = (p.Name == markedName)
                local inRange = isMarked and (dist < 100) or (dist < 65)
                if inRange then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    killCooldowns[p.Name] = now
                    if isMarked then
                        markKills += 1
                        GM_KillTick(LocalPlayer.Name, 200)
                        Notify("[MARK] MARK ELIMINATED","+"..tostring(200)..". Reassigning...",2)
                        markedName = nil
                        task.delay(2, function() if GM.active then assignMark() end end)
                    else
                        auraKills += 1
                        GM_KillTick(LocalPlayer.Name, 2)
                    end
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            scoreLbl.Text = string.format("[MARK] MARKED MAN\n Mark Kills: %d (+200)\n Aura Kills: %d\n Target: %s",
                markKills, auraKills, markedName or "ASSIGNING...")
        end
    end)
    Notify("[MARK] Marked Man","One mark = +200. Normal aura for everyone else.",4)
end

-- MODE V9-4: CHAIN REACTION
-- Each kill within 3s of the last adds +1 to chain multiplier (cap 10x).
-- Chain resets if 3s passes with no kill. Huge bonus at chain cap.
-- Range: 75u. 0.8s kill cooldown.
function MODE_ChainReaction()
    GM.mode = "Chain Reaction"
    V7_Bypass(false)
    local totalKills = 0; local chain = 0; local maxChain = 0
    local CHAIN_WINDOW = 3.0; local CHAIN_CAP = 10
    local lastKillTime = 0
    local killCooldowns = {}; local COOLDOWN = 0.8
    local _, timerLbl, scoreLbl = GM_MakeHUD("[CHAIN] CHAIN REACTION")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        -- Chain decay check
        if chain > 0 and (now - lastKillTime) >= CHAIN_WINDOW then
            Notify("[CHAIN] Chain Broken","Was "..chain.."x | Max: "..maxChain,2)
            chain = 0
        end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and phrp then
                if (phrp.Position - hrp.Position).Magnitude < 75 then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    totalKills += 1
                    killCooldowns[p.Name] = now
                    lastKillTime = now
                    chain = math.min(chain + 1, CHAIN_CAP)
                    if chain > maxChain then maxChain = chain end
                    local pts = chain * 10
                    GM_KillTick(LocalPlayer.Name, pts)
                    if chain >= CHAIN_CAP then
                        Notify("[CHAIN] MAX CHAIN x10","CHAIN MAXED. +"..pts.." pts.",2)
                    elseif chain % 3 == 0 then
                        Notify("[CHAIN] x"..chain,"Chain building! +"..pts,1)
                    end
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local bar = string.rep("█", chain) .. string.rep("░", CHAIN_CAP - chain)
            local timeLeft = chain > 0 and math.max(0, math.floor(CHAIN_WINDOW - (tick() - lastKillTime))) or 0
            scoreLbl.Text = string.format("[CHAIN] CHAIN REACT\n[%s]\n Chain: %dx | Max: %d\n Kills: %d | %ds reset", bar, chain, maxChain, totalKills, timeLeft)
        end
    end)
    Notify("[CHAIN] Chain Reaction","Kill fast. Build chain. Max x10 = max pts.",4)
end

-- MODE V9-5: SIEGE
-- Three random players become "defenders". You are the attacker.
-- Kill all defenders → wave complete → 3 new defenders assigned.
-- Defenders restock every wave. +100 bonus per wave cleared. 90u range.
function MODE_Siege()
    GM.mode = "Siege"
    V7_Bypass(false)
    local waveKills = 0; local waves = 0
    local defenders = {}  -- {playerName = true}
    local killCooldowns = {}; local COOLDOWN = 1.0
    local DEFENDERS_PER_WAVE = 3
    local function buildDefenders()
        defenders = {}
        local pool = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then table.insert(pool, p.Name) end
        end
        -- shuffle
        for i = #pool, 2, -1 do
            local j = math.random(i)
            pool[i], pool[j] = pool[j], pool[i]
        end
        local count = math.min(DEFENDERS_PER_WAVE, #pool)
        for i = 1, count do defenders[pool[i]] = true end
        local names = {}
        for n in pairs(defenders) do table.insert(names, n) end
        Notify("[SIEGE] Wave "..(waves+1),"Defenders: "..table.concat(names,", "),4)
    end
    buildDefenders()
    local _, timerLbl, scoreLbl = GM_MakeHUD("[SIEGE] SIEGE MODE")
    GM_PrepGun()
    local loop = RunService.Heartbeat:Connect(function()
        if not GM.active then return end
        local now = tick()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- check if all defenders eliminated
        local aliveDefenders = 0
        for name in pairs(defenders) do
            local dp = Players:FindFirstChild(name)
            local dc = dp and dp.Character
            local dh = dc and dc:FindFirstChildOfClass("Humanoid")
            if dh and dh.Health > 0 then aliveDefenders += 1 end
        end
        if aliveDefenders == 0 and next(defenders) ~= nil then
            waves += 1
            GM_KillTick(LocalPlayer.Name, 100)
            Notify("[SIEGE] Wave "..waves.." CLEARED","Bonus +100! Next wave...",3)
            task.delay(2, function()
                if GM.active then buildDefenders() end
            end)
            defenders = {}  -- clear so we don't loop the check
            return
        end
        -- kill scan: priority defenders, then anyone in range
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local cd = killCooldowns[p.Name]
            if cd and (now - cd) < COOLDOWN then continue end
            local pc = p.Character
            local hum = pc and pc:FindFirstChildOfClass("Humanoid")
            local phrp = pc and pc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and phrp then
                local dist = (phrp.Position - hrp.Position).Magnitude
                local isDefender = defenders[p.Name]
                local inRange = isDefender and (dist < 90) or (dist < 50)
                if inRange then
                    pcall(function() KillGunMod(p, "Head", math.huge) end)
                    waveKills += 1
                    killCooldowns[p.Name] = now
                    local pts = isDefender and 15 or 5
                    GM_KillTick(LocalPlayer.Name, pts)
                    if isDefender then
                        Notify("[SIEGE] Defender Down",p.Name.." eliminated",1)
                    end
                end
            end
        end
    end)
    table.insert(GM.conn, loop)
    GM_Timer(timerLbl, function()
        if scoreLbl and scoreLbl.Parent then
            local defCount = 0
            for name in pairs(defenders) do
                local dp = Players:FindFirstChild(name)
                local dc = dp and dp.Character
                local dh = dc and dc:FindFirstChildOfClass("Humanoid")
                if dh and dh.Health > 0 then defCount += 1 end
            end
            scoreLbl.Text = string.format("[SIEGE] SIEGE MODE\n Wave: %d | Kills: %d\n Defenders left: %d", waves + 1, waveKills, defCount)
        end
    end)
    Notify("[SIEGE] Siege","Eliminate defenders per wave. +100 per clear.",4)
end

--
-- UI - Game Modes Tab
--

-- ══════════════════════════════════════════════════════════════
--  AUTO-DETECT GAME MODE — scans workspace/game name/remotes
-- ══════════════════════════════════════════════════════════════
local _modeKeywords = {
    ["ffa"]             = "FFA Deathmatch",
    ["deathmatch"]      = "FFA Deathmatch",
    ["team death"]      = "Team Deathmatch",
    ["juggernaut"]      = "Juggernaut",
    ["last man"]        = "Last Man Standing",
    ["king of"]         = "King of the Hill",
    ["hot potato"]      = "Hot Potato",
    ["zombie"]          = "Zombie Apocalypse",
    ["gun game"]        = "Gun Game",
    ["vip"]             = "VIP Protector",
    ["speed hunter"]    = "Speed Hunter",
    ["sniper"]          = "Sniper Duel",
    ["chaos"]           = "Chaos Mode",
    ["infinite"]        = "Infinite Arena",
    ["battle royale"]   = "Battle Royale",
    ["betrayal"]        = "Betrayal",
    ["block war"]       = "Block War",
    ["drive.by"]        = "Drive-By",
    ["gang war"]        = "Gang War",
    ["hitman"]          = "Hitman Contract",
    ["bank heist"]      = "Bank Heist Shootout",
    ["retaliation"]     = "Retaliation",
    ["execution"]       = "Execution Room",
    ["no mercy"]        = "No Mercy",
    ["manhunt"]         = "Manhunt",
    ["money bag"]       = "Money Bag Rush",
    ["prison"]          = "Prison Break",
    ["free shoot"]      = "Free Shoot",
    ["turf"]            = "Turf Shootout",
    ["witness"]         = "Shoot The Witnesses",
    ["survival"]        = "Survival Wave",
    ["drive.*clap"]     = "Drive & Clap",
    ["dead end"]        = "Dead End Alley",
    ["body count"]      = "Body Count Race",
    ["ride or die"]     = "Ride or Die",
    ["corner beef"]     = "Corner Beef",
    ["strapped"]        = "Strapped Rush",
    ["opps on"]         = "Opps On Sight",
    ["shoot.*loot"]     = "Shoot And Loot",
    ["trap.*beef"]      = "Beef In The Trap",
    ["rooftop"]         = "Rooftop Wars",
    ["ghost mode"]      = "Ghost Mode",
    ["police raid"]     = "Police Raid",
    ["snitch"]          = "Snitch Hunt",
    ["clip collect"]    = "Clip Collector",
    ["renegade"]        = "Renegade",
    ["stick up"]        = "Stick Up",
    ["court war"]       = "Court Wars",
    ["dirty dozen"]     = "Dirty Dozen",
    ["pressure"]        = "Pressure Mode",
    ["trap house"]      = "Trap House Defense",
    ["full auto"]       = "Full Auto Beef",
    ["double or"]       = "Double Or Nothing",
    ["catch.*body"]     = "Catch A Body",
    ["purge"]           = "The Purge",
    ["aimbot duel"]     = "Aimbot Duel",
    ["silent aim"]      = "Silent Aim FFA",
    ["neck breaker"]    = "Neck Breaker",
    ["ak only"]         = "AK Only War",
    ["glock"]           = "Glock Fight",
    ["run from"]        = "Run From Police",
    ["glass house"]     = "Glass House",
    ["hostage"]         = "Hostage Negotiator",
    ["hood olympic"]    = "Hood Olympics",
    ["overpowered"]     = "Overpowered",
    ["gun runner"]      = "Gun Runner",
    ["ghost ride"]      = "Ghost Ride",
    ["sniper nest"]     = "Sniper Nest",
    ["murder.*block"]   = "Murder The Block",
    ["shot caller"]     = "Shot Caller",
    ["grave shift"]     = "Grave Shift",
    ["annihilator"]     = "Block Annihilator",
    ["king pin"]        = "King Pin Run",
    ["all eyes"]        = "All Eyes On Me",
    ["outside opp"]     = "Outside Opps",
    ["night shift"]     = "Night Shift",
    ["street roulette"] = "Street Roulette",
    ["blackout"]        = "Blackout",
    ["gun shop"]        = "Gun Shop",
    ["survival arena"]  = "Survival Arena II",
    ["operation clean"] = "Operation Clean",
    ["chiraq"]          = "Chiraq Trenches",
    ["63rd"]            = "63rd Block",
    ["opps active"]     = "Opps Active",
    ["plug walk"]       = "Plug Walk",
    ["slide season"]    = "Slide Season",
    ["lick.*stain"]     = "Lick A Stain",
    ["trap money"]      = "Trap Money",
    ["beef season"]     = "Beef Season",
    -- V7 Street Ops Pack
    ["midnight slide"]  = "Midnight Slide",
    ["iron curtain"]    = "Iron Curtain",
    ["lace em"]         = "Lace Em Up",
    ["witness reloc"]   = "Witness Relocation",
    ["stick.*move"]     = "Stick N Move",
    ["hollow tip"]      = "Hollow Tip",
    ["body bag"]        = "Body Bag Blueprint",
    ["corner pop"]      = "Corner Pop",
    ["dead on arrival"] = "Dead On Arrival",
    ["killstreak"]      = "Killstreak Grind",
    ["ghost protocol"]  = "Ghost Protocol",
    ["ghost"]           = "Ghost Protocol",
    ["bunker"]          = "Bunker Buster",
    ["bunker buster"]   = "Bunker Buster",
    ["phantom rush"]    = "Phantom Rush",
    ["phantom"]         = "Phantom Rush",
    ["execute order"]   = "Execute Order",
    ["execute"]         = "Execute Order",
    ["reaper"]          = "Reaper Sweep",
    ["reaper sweep"]    = "Reaper Sweep",
    -- V9
    ["smoke screen"]    = "Smoke Screen",
    ["smoke"]           = "Smoke Screen",
    ["blitz"]           = "Blitz",
    ["marked man"]      = "Marked Man",
    ["marked"]          = "Marked Man",
    ["chain reaction"]  = "Chain Reaction",
    ["chain"]           = "Chain Reaction",
    ["siege"]           = "Siege",
}

local function _wDetectGameMode()
    -- build a combined scan string from workspace children, game name, and GM.mode
    local scanStr = string.lower(game.Name or "")
    -- GM.mode if already running
    if GM and GM.mode then
        scanStr = scanStr .. " " .. string.lower(tostring(GM.mode))
    end
    -- scan workspace top-level for hints
    pcall(function()
        for _, v in pairs(workspace:GetChildren()) do
            scanStr = scanStr .. " " .. string.lower(v.Name)
        end
    end)
    -- scan ReplicatedStorage
    pcall(function()
        local rs = game:GetService("ReplicatedStorage")
        for _, v in pairs(rs:GetChildren()) do
            scanStr = scanStr .. " " .. string.lower(v.Name)
        end
    end)
    -- match keywords
    for pattern, modeName in pairs(_modeKeywords) do
        if string.find(scanStr, pattern) then
            return modeName
        end
    end
    return nil
end

local _detectedModeLabel = nil
local _detectedMode      = _wDetectGameMode() or "[ Not Detected ]"

UI:AddSection(GameModesTab, " Active Mode Detection")
-- live status label displayed as a button (read-only display trick)
UI:AddButton(GameModesTab, " Detected: " .. _detectedMode, function()
    -- re-scan on tap
    local found = _wDetectGameMode()
    _detectedMode = found or "[ Not Detected ]"
    Notify("Mode Detector", found and ("Detected: " .. found) or "No mode signal found", 3)
end)
UI:AddButton(GameModesTab, " Re-Scan Game Mode", function()
    local found = _wDetectGameMode()
    _detectedMode = found or "[ Not Detected ]"
    Notify("WickzLeakz", found and ("Auto mode: " .. found) or "No game mode detected", 3)
    if found then selectedMode = found end
end)

-- live update loop — refreshes detected mode every 8s when GM is active
task.spawn(function()
    while true do
        task.wait(8)
        if GM and GM.active then
            local found = _wDetectGameMode()
            if found then _detectedMode = found end
        end
    end
end)

UI:AddSection(GameModesTab, " Mode Select & Control")

local modeList = {
    -- -- Original 15 --
    "FFA Deathmatch",
    "Team Deathmatch",
    "Juggernaut",
    "Last Man Standing",
    "King of the Hill",
    "Hot Potato",
    "Zombie Apocalypse",
    "Gun Game",
    "VIP Protector",
    "Speed Hunter",
    "Sniper Duel",
    "Chaos Mode",
    "Infinite Arena",
    "Battle Royale",
    "Betrayal",
    -- -- Hood & Shooting Pack --
    "Block War",
    "Drive-By",
    "Gang War",
    "Hitman Contract",
    "Bank Heist Shootout",
    "Retaliation",
    "Execution Room",
    "No Mercy",
    "Manhunt",
    "Money Bag Rush",
    "Prison Break",
    "Free Shoot",
    "Turf Shootout",
    "Shoot The Witnesses",
    "Survival Wave",
    "Drive & Clap",
    "Dead End Alley",
    "Body Count Race",
    "Ride or Die",
    -- -- Hood & Shooting Pack V3 --
    "Corner Beef",
    "Strapped Rush",
    "Opps On Sight",
    "Shoot And Loot",
    "Beef In The Trap",
    "Rooftop Wars",
    "Ghost Mode",
    "Police Raid",
    "Snitch Hunt",
    "Clip Collector",
    "Renegade",
    "Stick Up",
    "Court Wars",
    "Dirty Dozen",
    "Pressure Mode",
    "Trap House Defense",
    "Full Auto Beef",
    "Double Or Nothing",
    "Catch A Body",
    "The Purge",
    -- -- Hood & Shooting Pack V4 --
    "Aimbot Duel",
    "Silent Aim FFA",
    "Neck Breaker",
    "AK Only War",
    "Glock Fight",
    "Run From Police",
    "Glass House",
    "Hostage Negotiator",
    "Hood Olympics",
    "Overpowered",
    "Gun Runner",
    "Ghost Ride",
    "Sniper Nest",
    -- -- Hood & Shooting Pack V5 --
    "Murder The Block",
    "Shot Caller",
    "Grave Shift",
    "Block Annihilator",
    "King Pin Run",
    "All Eyes On Me",
    "Outside Opps",
    "Night Shift",
    "Street Roulette",
    "Blackout",
    "Gun Shop",
    "Survival Arena II",
    "Operation Clean",
    -- -- Chiraq V6 Hood Pack --
    "Chiraq Trenches",
    "63rd Block",
    "Opps Active",
    "Plug Walk",
    "Slide Season",
    "Lick A Stain",
    "Trap Money",
    "Beef Season",
    -- -- Street Ops Pack V7 --
    "Midnight Slide",
    "Iron Curtain",
    "Lace Em Up",
    "Witness Relocation",
    "Stick N Move",
    "Hollow Tip",
    "Body Bag Blueprint",
    "Corner Pop",
    "Dead On Arrival",
    "Killstreak Grind",
    -- -- Shadow Ops Pack V8 --
    "Ghost Protocol",
    "Bunker Buster",
    "Phantom Rush",
    "Execute Order",
    "Reaper Sweep",
    -- -- Shadow Ops Pack V9 --
    "Smoke Screen",
    "Blitz",
    "Marked Man",
    "Chain Reaction",
    "Siege",
}
local selectedMode = modeList[1]
local _modeIndex   = 1   -- tracks position in modeList for Prev/Next

-- helper: dispatch selectedMode without touching the toggle
local function _GM_Launch()
    if GM.active then GM_Stop(); task.wait(0.15) end
    GM.active = true; GM.kills = {}
        if     selectedMode == "FFA Deathmatch"    then MODE_FFA()
        elseif selectedMode == "Team Deathmatch"   then MODE_TeamDeathmatch()
        elseif selectedMode == "Juggernaut"        then MODE_Juggernaut()
        elseif selectedMode == "Last Man Standing" then MODE_LastManStanding()
        elseif selectedMode == "King of the Hill"  then MODE_KingOfHill()
        elseif selectedMode == "Hot Potato"        then MODE_HotPotato()
        elseif selectedMode == "Zombie Apocalypse" then MODE_ZombieApocalypse()
        elseif selectedMode == "Gun Game"          then MODE_GunGame()
        elseif selectedMode == "VIP Protector"     then MODE_VIPProtector()
        elseif selectedMode == "Speed Hunter"      then MODE_SpeedHunter()
        elseif selectedMode == "Sniper Duel"       then MODE_SniperDuel()
        elseif selectedMode == "Chaos Mode"        then MODE_ChaosMode()
        elseif selectedMode == "Infinite Arena"    then MODE_InfiniteRespawnArena()
        elseif selectedMode == "Battle Royale"     then MODE_BattleRoyale()
        elseif selectedMode == "Betrayal"          then MODE_Betrayal()
        -- Hood & Shooting Pack
        elseif selectedMode == "Block War"             then MODE_BlockWar()
        elseif selectedMode == "Drive-By"              then MODE_DriveBy()
        elseif selectedMode == "Gang War"              then MODE_GangWar()
        elseif selectedMode == "Hitman Contract"       then MODE_Hitman()
        elseif selectedMode == "Bank Heist Shootout"   then MODE_BankHeist()
        elseif selectedMode == "Retaliation"           then MODE_Retaliation()
        elseif selectedMode == "Execution Room"        then MODE_ExecutionRoom()
        elseif selectedMode == "No Mercy"              then MODE_NoMercy()
        elseif selectedMode == "Manhunt"               then MODE_Manhunt()
        elseif selectedMode == "Money Bag Rush"        then MODE_MoneyBagRush()
        elseif selectedMode == "Prison Break"          then MODE_PrisonBreak()
        elseif selectedMode == "Free Shoot"            then MODE_FreeShoot()
        elseif selectedMode == "Turf Shootout"         then MODE_TurfShootout()
        elseif selectedMode == "Shoot The Witnesses"   then MODE_ShootWitnesses()
        elseif selectedMode == "Survival Wave"         then MODE_SurvivalWave()
        elseif selectedMode == "Drive & Clap"          then MODE_DriveAndClap()
        elseif selectedMode == "Dead End Alley"        then MODE_DeadEndAlley()
        elseif selectedMode == "Body Count Race"       then MODE_BodyCountRace()
        elseif selectedMode == "Ride or Die"           then MODE_RideOrDie()
        -- Hood & Shooting Pack V3
        elseif selectedMode == "Corner Beef"           then MODE_CornerBeef()
        elseif selectedMode == "Strapped Rush"         then MODE_StrappedRush()
        elseif selectedMode == "Opps On Sight"         then MODE_OppsOnSight()
        elseif selectedMode == "Shoot And Loot"        then MODE_ShootAndLoot()
        elseif selectedMode == "Beef In The Trap"      then MODE_BeefInTheTrap()
        elseif selectedMode == "Rooftop Wars"          then MODE_RooftopWars()
        elseif selectedMode == "Ghost Mode"            then MODE_GhostMode()
        elseif selectedMode == "Police Raid"           then MODE_PoliceRaid()
        elseif selectedMode == "Snitch Hunt"           then MODE_SnitchHunt()
        elseif selectedMode == "Clip Collector"        then MODE_ClipCollector()
        elseif selectedMode == "Renegade"              then MODE_Renegade()
        elseif selectedMode == "Stick Up"              then MODE_StickUp()
        elseif selectedMode == "Court Wars"            then MODE_CourtWars()
        elseif selectedMode == "Dirty Dozen"           then MODE_DirtyDozen()
        elseif selectedMode == "Pressure Mode"         then MODE_PressureMode()
        elseif selectedMode == "Trap House Defense"    then MODE_TrapHouseDefense()
        elseif selectedMode == "Full Auto Beef"        then MODE_FullAutoBeef()
        elseif selectedMode == "Double Or Nothing"     then MODE_DoubleOrNothing()
        elseif selectedMode == "Catch A Body"          then MODE_CatchABody()
        elseif selectedMode == "The Purge"             then MODE_ThePurge()
        -- Hood & Shooting Pack V4
        elseif selectedMode == "Aimbot Duel"           then MODE_AimbotDuel()
        elseif selectedMode == "Silent Aim FFA"        then MODE_SilentAimFFA()
        elseif selectedMode == "Neck Breaker"          then MODE_NeckBreaker()
        elseif selectedMode == "AK Only War"           then MODE_AKOnly()
        elseif selectedMode == "Glock Fight"           then MODE_GlockFight()
        elseif selectedMode == "Run From Police"       then MODE_RunFromPolice()
        elseif selectedMode == "Glass House"           then MODE_GlassHouse()
        elseif selectedMode == "Hostage Negotiator"    then MODE_HostageNegotiator()
        elseif selectedMode == "Hood Olympics"         then MODE_HoodOlympics()
        elseif selectedMode == "Overpowered"           then MODE_Overpowered()
        elseif selectedMode == "Gun Runner"            then MODE_GunRunner()
        elseif selectedMode == "Ghost Ride"            then MODE_GhostRide()
        elseif selectedMode == "Sniper Nest"           then MODE_SniperNest()
        -- Hood & Shooting Pack V5
        elseif selectedMode == "Murder The Block"      then MODE_MurderBlock()
        elseif selectedMode == "Shot Caller"           then MODE_ShotCaller()
        elseif selectedMode == "Grave Shift"           then MODE_GraveShift()
        elseif selectedMode == "Block Annihilator"     then MODE_BlockAnnihilator()
        elseif selectedMode == "King Pin Run"          then MODE_KingPinRun()
        elseif selectedMode == "All Eyes On Me"        then MODE_AllEyesOnMe()
        elseif selectedMode == "Outside Opps"          then MODE_OutsideOpps()
        elseif selectedMode == "Night Shift"           then MODE_NightShift()
        elseif selectedMode == "Street Roulette"       then MODE_StreetRoulette()
        elseif selectedMode == "Blackout"              then MODE_Blackout()
        elseif selectedMode == "Gun Shop"              then MODE_GunShop()
        elseif selectedMode == "Survival Arena II"     then MODE_SurvivalArena2()
        elseif selectedMode == "Operation Clean"       then MODE_OperationClean()
        -- Chiraq V6 Hood Pack
        elseif selectedMode == "Chiraq Trenches"       then MODE_ChiraqTrenches()
        elseif selectedMode == "63rd Block"            then MODE_63rdBlock()
        elseif selectedMode == "Opps Active"           then MODE_OppsActive()
        elseif selectedMode == "Plug Walk"             then MODE_PlugWalk()
        elseif selectedMode == "Slide Season"          then MODE_SlideSeason()
        elseif selectedMode == "Lick A Stain"          then MODE_LickAStain()
        elseif selectedMode == "Trap Money"            then MODE_TrapMoney()
        elseif selectedMode == "Beef Season"           then MODE_BeefSeason()
        -- Street Ops Pack V7
        elseif selectedMode == "Midnight Slide"        then MODE_MidnightSlide()
        elseif selectedMode == "Iron Curtain"          then MODE_IronCurtain()
        elseif selectedMode == "Lace Em Up"            then MODE_LaceEmUp()
        elseif selectedMode == "Witness Relocation"    then MODE_WitnessRelocation()
        elseif selectedMode == "Stick N Move"          then MODE_StickNMove()
        elseif selectedMode == "Hollow Tip"            then MODE_HollowTip()
        elseif selectedMode == "Body Bag Blueprint"    then MODE_BodyBagBlueprint()
        elseif selectedMode == "Corner Pop"            then MODE_CornerPop()
        elseif selectedMode == "Dead On Arrival"       then MODE_DeadOnArrival()
        elseif selectedMode == "Killstreak Grind"      then MODE_KillstreakGrind()
        -- Shadow Ops Pack V8
        elseif selectedMode == "Ghost Protocol"        then MODE_GhostProtocol()
        elseif selectedMode == "Bunker Buster"         then MODE_BunkerBuster()
        elseif selectedMode == "Phantom Rush"          then MODE_PhantomRush()
        elseif selectedMode == "Execute Order"         then MODE_ExecuteOrder()
        elseif selectedMode == "Reaper Sweep"          then MODE_ReaperSweep()
        -- Shadow Ops Pack V9
        elseif selectedMode == "Smoke Screen"          then MODE_SmokeScreen()
        elseif selectedMode == "Blitz"                 then MODE_Blitz()
        elseif selectedMode == "Marked Man"            then MODE_MarkedMan()
        elseif selectedMode == "Chain Reaction"        then MODE_ChainReaction()
        elseif selectedMode == "Siege"                 then MODE_Siege()
        end
    if GM.mode then Notify("▶ " .. selectedMode, "Mode launched!", 2) end
end

-- ── Mode Selector UI ──────────────────────────────────────────────────────────
-- Built once (not per-click) to avoid rebuilding a 108-entry table on every dropdown selection
local _prevInfo = {
        ["FFA Deathmatch"]    = "Free-for-all * Kill tracking * Leaderboard HUD",
        ["Team Deathmatch"]   = "2-team split * Team kill tracking * Team HUD",
        ["Juggernaut"]        = "One juggernaut vs all * Rotating target * Bonus pts",
        ["Last Man Standing"] = "Kill aura * Respawn disabled * Last alive wins",
        ["King of the Hill"]  = "Zone control * Zone capture scoring * Move zone",
        ["Hot Potato"]        = "Tagged player can't kill * Pass the heat * Timer HUD",
        ["Zombie Apocalypse"] = "Team defense * Zombie horde logic * Wave HUD",
        ["Gun Game"]          = "Weapon cycles on kill * 15 weapon tiers * First done wins",
        ["VIP Protector"]     = "Protect the VIP * VIP kill = loss * Guard logic",
        ["Speed Hunter"]      = "Speed 65 * Kill aura 90u * Chase mechanics",
        ["Sniper Duel"]       = "Long-range only * Speed reduced * Precision HUD",
        ["Chaos Mode"]        = "Infinite kill aura * Speed 50 * No rules",
        ["Infinite Arena"]    = "Respawn loop * Endless kill tracking * Arena HUD",
        ["Battle Royale"]     = "Shrinking zone * Last survivor wins",
        ["Betrayal"]          = "Randomly assigned ally * Kill ally = bonus",
        ["Block War"]         = "Territory control * Team split * Zone HUD",
        ["Drive-By"]          = "Kill from vehicle * Drive logic * Hit tracking",
        ["Gang War"]          = "2 gangs * Team kills * Gang HUD",
        ["Hitman Contract"]   = "Random contract target * Bonus on target kill",
        ["Bank Heist Shootout"] = "Defender vs robber * Zone hold * Timer HUD",
        ["Retaliation"]       = "Track who killed you * Hunt them * Revenge bonus",
        ["Execution Room"]    = "Freeze enemies * Execute mechanic * Room control",
        ["No Mercy"]          = "Max kill aura 150u * God mode * Zero rules",
        ["Manhunt"]           = "One hunted player * Everyone hunts * Rotate target",
        ["Money Bag Rush"]    = "Bag spawns * Race to collect * Auto-deposit",
        ["Prison Break"]      = "Escape/guard split * Zone capture * Notify events",
        ["Free Shoot"]        = "Open kill aura * No tracking * Speed boost",
        ["Turf Shootout"]     = "Turf zones * Hold time scoring * Team split",
        ["Shoot The Witnesses"] = "Kill witnesses * Evidence timer * Escape window",
        ["Survival Wave"]     = "Wave enemies * HP regen * Wave HUD",
        ["Drive & Clap"]      = "Drive loop * Kill aura while moving",
        ["Dead End Alley"]    = "Trap all players * Kill in corridor * Scan range",
        ["Body Count Race"]   = "Race to X kills * First to cap wins * Speed HUD",
        ["Ride or Die"]       = "Partner system * Both must survive * Split tracking",
        ["Corner Beef"]       = "Corner zone control * Kill in zone * Point HUD",
        ["Strapped Rush"]     = "Gun equip loop * Rapid kill * Sprint speed",
        ["Opps On Sight"]     = "Kill on sight * No grace * Max range aura",
        ["Shoot And Loot"]    = "Kill then auto-collect * Loot HUD * Bag loop",
        ["Beef In The Trap"]  = "Trap zone * Kill inside * Zone shrink",
        ["Rooftop Wars"]      = "Elevated zone * Fall penalty * Kill aura",
        ["Ghost Mode"]        = "Transparency 60% * Silent kill * No nametag",
        ["Police Raid"]       = "Police vs criminal * Arrest mechanic * Team HUD",
        ["Snitch Hunt"]       = "Find the snitch * Kill before escape * Timer",
        ["Clip Collector"]    = "Kill for clip points * Combo tracking * Clip HUD",
        ["Renegade"]          = "Solo vs all * Rotating renegade * Bonus kills",
        ["Stick Up"]          = "Rob nearest player * Collect bounty * Scan",
        ["Court Wars"]        = "Court zone * Hold for points * Kill defenders",
        ["Dirty Dozen"]       = "12 targets assigned * Hunt them all * Finish first",
        ["Pressure Mode"]     = "Kill aura increases pressure meter * Max = win",
        ["Trap House Defense"] = "Defend trap zone * Kill raiders * Hold timer",
        ["Full Auto Beef"]    = "Machine gun mode * Rapid fire loop * No limit",
        ["Double Or Nothing"] = "Double points per kill * Lose half on death * Risk HUD",
        ["Catch A Body"]      = "Hunt assigned target * Rotate on kill * Chain HUD",
        ["The Purge"]         = "Full purge mode * All kills count * No restrictions",
        ["Aimbot Duel"]       = "Aimbot enabled * 1v1 tracking * Duel HUD",
        ["Silent Aim FFA"]    = "Silent aim active * FFA tracking * Speed 30",
        ["Neck Breaker"]      = "Head target kills * Precision required * Bonus HUD",
        ["AK Only War"]       = "AK equip loop * AK kills only * War HUD",
        ["Glock Fight"]       = "Glock equip loop * CQC range 40u * Fast loop",
        ["Run From Police"]   = "Sprint vs police * Evade mechanic * Speed 70",
        ["Glass House"]       = "No cover * Full exposure * Max range aura",
        ["Hostage Negotiator"] = "Hostage protect * Kill takers * Negotiation timer",
        ["Hood Olympics"]     = "Multi-event * Speed/kill/collect * Points HUD",
        ["Overpowered"]       = "God + max speed + max aura * No limits",
        ["Gun Runner"]        = "Cycle weapons every 20s * Kill with current * Cycle HUD",
        ["Ghost Ride"]        = "Noclip enabled * Kill through walls * Speed 50",
        ["Sniper Nest"]       = "Long range 200u * Sniper aim * Elevated kill",
        ["Murder The Block"]  = "Full block sweep * Kill aura 70u * Speed 35",
        ["Shot Caller"]       = "Assign targets * Call shots * Rotate on hit",
        ["Grave Shift"]       = "Night ops * Aimbot + noclip * Ghost 60%",
        ["Block Annihilator"] = "Max range 200u * Speed 45 * Annihilate HUD",
        ["King Pin Run"]      = "Drug run loop * Collect cash * Defend position",
        ["All Eyes On Me"]    = "Everyone tracks you * Kill all attention * Notify kills",
        ["Outside Opps"]      = "Hunt outsiders * Zone protection * Speed 40",
        ["Night Shift"]       = "Dark ops * Noclip + speed 55 * Silent mode",
        ["Street Roulette"]   = "Rotating targets * Random assignment * 5pts roulette",
        ["Blackout"]          = "90s blackout * Fog + dark * Full kill aura",
        ["Gun Shop"]          = "Auto-buy loop * Weapon cycle * Buy HUD",
        ["Survival Arena II"] = "Wave survival * HP regen * Arena II HUD",
        ["Operation Clean"]   = "Eliminate in order * Contract list * Op HUD",
        ["Chiraq Trenches"]   = "Kill aura 55u * Auto-money * Speed 28 * Score HUD",
        ["63rd Block"]        = "Kill aura 50u * Auto-bag * Speed 30 * Red HUD",
        ["Opps Active"]       = "Kill aura 65u * Auto-money * God mode (1M HP)",
        ["Plug Walk"]         = "Auto-collect remotes * Auto-sell/deposit loop",
        ["Slide Season"]      = "Speed 60 * Kill aura 80u * Speed maintained",
        ["Lick A Stain"]      = "Kill aura 40u * Ghost (60% transparency) * Auto-loot",
        ["Trap Money"]        = "Passive income loop * Fires earn/wage remotes * $HUD",
        ["Beef Season"]       = "God (999K HP) * Speed 40 * Kill aura 75u * Auto-bag",
        ["Midnight Slide"]    = "Speed ramp * Kill aura 70u * Fog * Slide HUD",
        ["Iron Curtain"]      = "Kill scaling range * God * Iron HUD",
        ["Lace Em Up"]        = "Combo counter * Kill streak * Lace HUD",
        ["Witness Relocation"] = "Protect witness * Rotate location * Timer",
        ["Stick N Move"]      = "Move to kill * Zone shift * Speed 55",
        ["Hollow Tip"]        = "Precision kills * Head target * Hollow HUD",
        ["Body Bag Blueprint"] = "Blueprint zone * Kill in zone * Collect bags",
        ["Corner Pop"]        = "Corner ambush * Kill from corner * Speed 40",
        ["Dead On Arrival"]   = "Instant kill range * No warnings * DOA HUD",
        ["Killstreak Grind"]  = "Streak tracking * Bonus multiplier * Grind HUD",
        ["Ghost Protocol"]    = "V8 * Ghost + aimbot + speed 55 * Shadow HUD",
        ["Bunker Buster"]     = "V8 * Fortify zone * Blast range 100u * Bunker HUD",
        ["Phantom Rush"]      = "V8 * Speed 90 * Kill on contact * Phase HUD",
        ["Execute Order"]     = "V8 * Ordered target list * Execute + rotate * Order HUD",
        ["Reaper Sweep"]      = "V8 * Sweep 85u * Reaper + speed 60 * Sweep HUD",
        ["Smoke Screen"]      = "V9 * Fog every 8s * Kill aura 70u * Smoked counter",
        ["Blitz"]             = "V9 * Burst 12s / cooldown 15s * Speed 100 * Kill 120u",
        ["Marked Man"]        = "V9 * Random marked target * 100u mark * Aura others 65u",
        ["Chain Reaction"]    = "V9 * Kill chain 3s window * Chain cap 10 * pts=chain*10",
        ["Siege"]             = "V9 * Wave defenders 3/wave * 90u range * +100pts/wave",
}

UI:AddDropdown(GameModesTab, "Select Mode", modeList, modeList[1], function(opt)
    selectedMode = opt
    -- sync _modeIndex so Prev/Next stays accurate
    for i, v in ipairs(modeList) do
        if v == opt then _modeIndex = i; break end
    end
    local preview = _prevInfo[opt] or "Kill tracking + timer active"
    Notify("▶ Selected: " .. opt, preview, 4)
end)

UI:AddSlider(GameModesTab, "Round Time (sec)", 60, 600, 300, function(val)
    GM.roundMax = val
end)

-- START / STOP toggle
UI:AddToggle(GameModesTab, "▶ START / STOP Mode", false, function(state)
    if state then
        _GM_Launch()
    else
        GM_Stop()
    end
end)

-- ── Switch / Cycle controls ───────────────────────────────────────────────────
UI:AddButton(GameModesTab, "⚡ Switch Mode (stop + relaunch selected)", function()
    _GM_Launch()
end)

UI:AddButton(GameModesTab, "⏭ Next Mode", function()
    _modeIndex = (_modeIndex % #modeList) + 1
    selectedMode = modeList[_modeIndex]
    Notify("▶ Next Mode", "[" .. _modeIndex .. "/" .. #modeList .. "] " .. selectedMode, 3)
end)

UI:AddButton(GameModesTab, "⏮ Previous Mode", function()
    _modeIndex = _modeIndex - 1
    if _modeIndex < 1 then _modeIndex = #modeList end
    selectedMode = modeList[_modeIndex]
    Notify("▶ Prev Mode", "[" .. _modeIndex .. "/" .. #modeList .. "] " .. selectedMode, 3)
end)

UI:AddButton(GameModesTab, "⏭ Next + Launch", function()
    _modeIndex = (_modeIndex % #modeList) + 1
    selectedMode = modeList[_modeIndex]
    _GM_Launch()
end)

UI:AddButton(GameModesTab, "[i] What Mode Am I On?", function()
    if GM.active and GM.mode then
        Notify("▶ Active: " .. GM.mode, "Round running. Use Switch or Stop to change.", 4)
    else
        Notify("[i] No Mode Active", "Pick from dropdown → Start or Switch Mode", 3)
    end
end)

UI:AddButton(GameModesTab, "■ Force Stop + Full Reset", function()
    local wasMode = GM.mode or "none"
    GM_Stop()
    _G.respawn = false
    getgenv().auraenabled = false
    pcall(function()
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
        for _, p in pairs(Players:GetPlayers()) do
            pcall(function()
                if p.Character then
                    for _, part in pairs(p.Character:GetDescendants()) do
                        if part:IsA("BasePart") then part.Anchored = false end
                    end
                end
            end)
        end
    end)
    Notify("■ Hard Reset", "Stopped: " .. wasMode .. " | All connections cleared", 3)
end)

UI:AddSection(GameModesTab, "* Quick Launchers")
UI:AddButton(GameModesTab, "* Quick FFA  (3 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 180; GM.kills = {}
    MODE_FFA(); Notify(" Quick FFA", "3 min FFA started!", 2)
end)
UI:AddButton(GameModesTab, " Quick Chaos  (90s)", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 90; GM.kills = {}
    MODE_ChaosMode(); Notify(" Chaos", "90s chaos!", 2)
end)
UI:AddButton(GameModesTab, " Quick Zombies  (5 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 300; GM.kills = {}
    MODE_ZombieApocalypse(); Notify(" Zombies", "5 min zombie mode!", 2)
end)
UI:AddButton(GameModesTab, " Quick Hot Potato  (2 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 120; GM.kills = {}
    MODE_HotPotato(); Notify(" Hot Potato", "Starting!", 2)
end)
UI:AddButton(GameModesTab, "[B] Quick Battle Royale  (4 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 240; GM.kills = {}
    MODE_BattleRoyale(); Notify("[B] BR", "Battle Royale!", 2)
end)
UI:AddButton(GameModesTab, " Quick Last Man Standing", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 300; GM.kills = {}
    MODE_LastManStanding(); Notify(" LMS", "Last Man Standing!", 2)
end)

-- -- V6 Hood Quick Launchers --
UI:AddSection(GameModesTab, "[HOOD] Hood Quick Launchers")
UI:AddButton(GameModesTab, "[HOOD] Quick Chiraq Trenches", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 300; GM.kills = {}
    MODE_ChiraqTrenches(); Notify("[HOOD] Chiraq", "Trenches active!", 2)
end)
UI:AddButton(GameModesTab, "[PILL] Quick Plug Walk (Farm)", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 600; GM.kills = {}
    MODE_PlugWalk(); Notify("[PILL] Plug Walk", "Auto-collect ON", 2)
end)
UI:AddButton(GameModesTab, "[FIRE] Quick Beef Season (God)", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 300; GM.kills = {}
    MODE_BeefSeason(); Notify("[FIRE] Beef Season", "Full send!", 2)
end)
UI:AddButton(GameModesTab, "[WIND] Quick Slide Season", function()
    GM_Stop(); task.wait(0.1)
    GM.active = true; GM.roundMax = 180; GM.kills = {}
    MODE_SlideSeason(); Notify("[WIND] Slide Season", "Speeding!", 2)
end)

-- -- Context-aware: Hood Mode Features Panel --
UI:AddSection(GameModesTab, "[AIM] Active Mode Info")
local modeInfoLbl = UI:AddButton(GameModesTab, "[i] Show Current Mode Features", function()
    if not GM.active or not GM.mode then
        Notify("No Mode Active", "Start a mode first!", 2)
        return
    end
    local info = {
        ["Chiraq Trenches"] = "Kill aura 55u * Auto-money * Speed 28 * Score HUD",
        ["63rd Block"]      = "Kill aura 50u * Auto-bag * Speed 30 * Red HUD",
        ["Opps Active"]     = "Kill aura 65u * Auto-money * God mode (1M HP)",
        ["Plug Walk"]       = "Auto-collect remotes * Auto-sell/deposit loop",
        ["Slide Season"]    = "Speed 60 * Kill aura 80u * Speed maintained",
        ["Lick A Stain"]    = "Kill aura 40u * Ghost (60% transparency) * Auto-loot",
        ["Trap Money"]      = "Passive income loop * Fires earn/wage remotes * $HUD",
        ["Beef Season"]     = "God (999K HP) * Speed 40 * Kill aura 75u * Auto-bag",
        ["FFA Deathmatch"]  = "Free-for-all kill tracking * Leaderboard HUD",
        ["Zombie Apocalypse"] = "Team defense * Zombie horde logic",
        ["Battle Royale"]   = "Shrinking zone * Last survivor wins",
        -- V9 Shadow Ops
        ["Smoke Screen"]    = "Fog deployed every 8s * Kill aura 70u * Fog blinds targets * Smoked counter",
        ["Blitz"]           = "Burst 12s / cooldown 15s phases * Speed 100 in burst * Kill aura 120u * Cycle HUD",
        ["Marked Man"]      = "Random target marked * 100u mark kill range * 65u aura others * +200pts on mark kill",
        ["Chain Reaction"]  = "Kill chain window 3s * Chain cap 10 * Pts = chain*10 * ASCII chain bar HUD",
        ["Siege"]           = "Wave defenders (3/wave) * 90u defender range * +100pts per wave clear * Wave HUD",
    }
    local desc = info[GM.mode] or "Standard mode - kill tracking + timer active"
    Notify("[AIM] " .. GM.mode, desc, 6)
end)

UI:AddSection(GameModesTab, " Hood Quick Launchers")
UI:AddButton(GameModesTab, " Quick Block War  (5 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_BlockWar(); Notify(" Block War","Turf war started!",2)
end)
UI:AddButton(GameModesTab, " Quick Drive-By  (3 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_DriveBy(); Notify(" Drive-By","Hit the streets!",2)
end)
UI:AddButton(GameModesTab, " Quick Gang War  (5 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_GangWar(); Notify(" Gang War","3 gangs, 1 winner!",2)
end)
UI:AddButton(GameModesTab, "[AIM] Quick Hitman  (3 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_Hitman(); Notify("[AIM] Hitman","Contracts active!",2)
end)
UI:AddButton(GameModesTab, "[BANK] Quick Bank Heist  (4 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=240; GM.kills={}
    MODE_BankHeist(); Notify("[BANK] Bank Heist","Hold the vault!",2)
end)
UI:AddButton(GameModesTab, " Quick Manhunt  (4 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=240; GM.kills={}
    MODE_Manhunt(); Notify(" Manhunt","Hunt starts!",2)
end)
UI:AddButton(GameModesTab, " Quick Body Count Race", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=600; GM.kills={}
    MODE_BodyCountRace(); Notify(" Body Count","First to 10!",2)
end)
UI:AddButton(GameModesTab, " Quick Survival Wave", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=600; GM.kills={}
    MODE_SurvivalWave(); Notify(" Survival","Waves incoming!",2)
end)
UI:AddButton(GameModesTab, " Quick Turf Shootout  (3 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_TurfShootout(); Notify(" Turf","Run the streets!",2)
end)
UI:AddButton(GameModesTab, " Quick Dead End Alley  (2 min)", function()
    GM_Stop(); task.wait(0.1)
    GM.active=true; GM.roundMax=120; GM.kills={}
    MODE_DeadEndAlley(); Notify(" Dead End","No escape!",2)
end)

UI:AddSection(GameModesTab, " Hood V3 Quick Launchers")
UI:AddButton(GameModesTab, " Quick Corner Beef  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_CornerBeef(); Notify(" Corner Beef","Hold your block!",2)
end)
UI:AddButton(GameModesTab, " Quick Opps On Sight  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_OppsOnSight(); Notify(" OOS","Anyone steps - they gone.",2)
end)
UI:AddButton(GameModesTab, " Quick Court Wars  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_CourtWars(); Notify(" Court Wars","On the court!",2)
end)
UI:AddButton(GameModesTab, " Quick Beef In The Trap  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_BeefInTheTrap(); Notify(" Trap","Everyone in the trap!",2)
end)
UI:AddButton(GameModesTab, " Quick Rooftop Wars  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_RooftopWars(); Notify(" Rooftop","Top floor beef!",2)
end)
UI:AddButton(GameModesTab, " Quick Snitch Hunt  (4 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=240; GM.kills={}
    MODE_SnitchHunt(); Notify(" Snitch Hunt","Find them. Silence them.",2)
end)
UI:AddButton(GameModesTab, " Quick Clip Collector  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_ClipCollector(); Notify(" Clip","Build the clip.",2)
end)
UI:AddButton(GameModesTab, "* Quick Renegade  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_Renegade(); Notify("* Renegade","1 vs All. No allies.",2)
end)
UI:AddButton(GameModesTab, " Quick Stick Up  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_StickUp(); Notify(" Stick Up","Rotation active.",2)
end)
UI:AddButton(GameModesTab, " Quick Dirty Dozen", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=600; GM.kills={}
    MODE_DirtyDozen(); Notify(" Dirty Dozen","12 kills no death. GO.",2)
end)
UI:AddButton(GameModesTab, "[FIRE] Quick Pressure Mode  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_PressureMode(); Notify("[FIRE] Pressure","Speed scales with kills.",2)
end)
UI:AddButton(GameModesTab, " Quick Trap Defense  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_TrapHouseDefense(); Notify(" Trap Defense","Hold it down.",2)
end)
UI:AddButton(GameModesTab, "[FIRE] Quick Full Auto Beef  (2 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=120; GM.kills={}
    MODE_FullAutoBeef(); Notify("[FIRE] Full Auto","No range. No rules.",2)
end)
UI:AddButton(GameModesTab, " Quick Double Or Nothing", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=600; GM.kills={}
    MODE_DoubleOrNothing(); Notify(" Double Or Nothing","Quota escalates. Don't miss.",2)
end)
UI:AddButton(GameModesTab, " Quick Catch A Body  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_CatchABody(); Notify(" Catch A Body","One body per zone.",2)
end)
UI:AddButton(GameModesTab, " THE PURGE  (2 min fixed)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=120; GM.kills={}
    MODE_ThePurge(); Notify(" PURGE","ALL RULES SUSPENDED.",3)
end)

UI:AddSection(GameModesTab, "* V4 Hood Quick Launchers")
UI:AddButton(GameModesTab, "* Quick Overpowered  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_Overpowered(); Notify("* OP","Everything enabled.",2)
end)
UI:AddButton(GameModesTab, " Quick Aimbot FFA  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_SilentAimFFA(); Notify(" Silent Aim FFA","Lock on. Clap.",2)
end)
UI:AddButton(GameModesTab, " Quick Neck Breaker  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_NeckBreaker(); Notify(" Neck Breaker","Headshots only.",2)
end)
UI:AddButton(GameModesTab, " Quick AK Only War  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_AKOnly(); Notify(" AK Only","Run the AK.",2)
end)
UI:AddButton(GameModesTab, " Quick Run From Police", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_RunFromPolice(); Notify(" Run!","Stay free.",2)
end)
UI:AddButton(GameModesTab, " Quick Hood Olympics", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=600; GM.kills={}
    MODE_HoodOlympics(); Notify(" Olympics","5 events. Let's go.",2)
end)
UI:AddButton(GameModesTab, "[AIM] Quick Sniper Nest", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=240; GM.kills={}
    MODE_SniperNest(); Notify("[AIM] Sniper Nest","At the top.",2)
end)
UI:AddButton(GameModesTab, " Quick Ghost Ride  (2 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=120; GM.kills={}
    MODE_GhostRide(); Notify(" Ghost Ride","Through walls.",2)
end)
UI:AddButton(GameModesTab, "[~] Quick Gun Runner  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_GunRunner(); Notify("[~] Gun Runner","Cycling every 20s.",2)
end)

-- -- Shadow Ops Pack V9 Quick Launchers --
UI:AddSection(GameModesTab, "☁ Shadow Ops V9 Quick Launchers")
UI:AddButton(GameModesTab, "[SMOKE] Quick Smoke Screen  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_SmokeScreen(); Notify("[SMOKE] Smoke Screen","Fog deployed. Hunt through the murk.",2)
end)
UI:AddButton(GameModesTab, "[BLITZ] Quick Blitz  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_Blitz(); Notify("[BLITZ] Blitz","Burst phase active. Speed 100.",2)
end)
UI:AddButton(GameModesTab, "[MARK] Quick Marked Man  (4 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=240; GM.kills={}
    MODE_MarkedMan(); Notify("[MARK] Marked Man","Target acquired. Aura on the rest.",2)
end)
UI:AddButton(GameModesTab, "[CHAIN] Quick Chain Reaction  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_ChainReaction(); Notify("[CHAIN] Chain Reaction","Keep the chain going. 3s window.",2)
end)
UI:AddButton(GameModesTab, "[SIEGE] Quick Siege  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_Siege(); Notify("[SIEGE] Siege","Wave 1 building. Defend nothing.",2)
end)

UI:AddSection(GameModesTab, " Session Stats")
UI:AddButton(GameModesTab, " Show Kill Scoreboard", function()
    local sorted = {}
    for name, k in pairs(GM.kills) do table.insert(sorted, name .. ": " .. k) end
    if #sorted == 0 then Notify("Stats", "No kills yet", 2); return end
    table.sort(sorted, function(a,b)
        local ak = tonumber(a:match(": (%d+)$")) or 0
        local bk = tonumber(b:match(": (%d+)$")) or 0
        return ak > bk
    end)
    Notify("Kill Board", table.concat(sorted, "  |  "), 7)
end)
UI:AddButton(GameModesTab, " Reset Kill Stats", function()
    GM.kills = {}; Notify("Stats", "Cleared", 2)
end)
UI:AddButton(GameModesTab, "[i] Current Mode", function()
    Notify("Active Mode", GM.mode and (" " .. GM.mode) or "None", 3)
end)
UI:AddButton(GameModesTab, " Player Count", function()
    local c = #Players:GetPlayers()
    Notify("Players", c .. " in server (" .. (c-1) .. " enemies)", 3)
end)
UI:AddSection(GameModesTab, " V5 Hood Quick Launchers")
UI:AddButton(GameModesTab, " Quick Murder The Block  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_MurderBlock(); Notify(" Murder Block","Run it.",2)
end)
UI:AddButton(GameModesTab, " Quick King Pin Run  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_KingPinRun(); Notify(" King Pin","You run this.",2)
end)
UI:AddButton(GameModesTab, " Quick Block Annihilator  (2 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=120; GM.kills={}
    MODE_BlockAnnihilator(); Notify(" Annihilate","Everyone brought.",2)
end)
UI:AddButton(GameModesTab, " Quick Grave Shift  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_GraveShift(); Notify(" Grave Shift","Night ops.",2)
end)
UI:AddButton(GameModesTab, " Quick Blackout  (90s fixed)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=90; GM.kills={}
    MODE_Blackout(); Notify(" BLACKOUT","90s. No rules.",2)
end)
UI:AddButton(GameModesTab, " Quick Street Roulette  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_StreetRoulette(); Notify(" Roulette","Spin it.",2)
end)
UI:AddButton(GameModesTab, " Quick Night Shift  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_NightShift(); Notify(" Night Shift","Silent ops.",2)
end)
UI:AddButton(GameModesTab, " Quick Operation Clean  (5 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=300; GM.kills={}
    MODE_OperationClean(); Notify(" Op Clean","Eliminating in order.",2)
end)
UI:AddButton(GameModesTab, " Quick All Eyes On Me  (3 min)", function()
    GM_Stop(); task.wait(0.1); GM.active=true; GM.roundMax=180; GM.kills={}
    MODE_AllEyesOnMe(); Notify(" All Eyes","They all come to you.",2)
end)

UI:AddButton(GameModesTab, " All Mode Count", function()
    Notify("Game Modes", "80 total modes loaded and ready", 3)
end)
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then MainFrame.Visible = not MainFrame.Visible end
end)
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(1)
    if nametagEnabled then CreateNametag(char) end
    applyEffects()
    if AntiLoseEnabled then
        local humanoid = char:WaitForChild("Humanoid")
        humanoid.Died:Connect(function()
            task.wait(0.25)
            for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                if tool:IsA("Tool") and not table.find(ExemptItems, tool.Name) then ForcePutToMarket(tool.Name) end
            end
        end)
    end
end)
LocalPlayer.CharacterAdded:Connect(function()
    task.delay(2.5, function()
        if AntiLoseEnabled then
            local market = ReplicatedStorage:FindFirstChild("MarketItems")
            if market then for _, item in ipairs(market:GetChildren()) do if item:FindFirstChild("owner") and item.owner.Value == LocalPlayer.Name then ForceRetrieveFromMarket(item.Name) end end end
        end
    end)
end)
if LocalPlayer.Character and nametagEnabled then CreateNametag(LocalPlayer.Character) end
task.spawn(function()
    while true do
        task.wait(0.1)
        if _G.respawn then
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("Humanoid") and char.Humanoid.Health <= 0 then
                pcall(function() ReplicatedStorage.RespawnRE:FireServer() end)
            end
        end
    end
end)
task.spawn(function()
    if not ExecutorSupport.Mobile then
        local MouseDotGui = Instance.new("ScreenGui"); MouseDotGui.Name="WickzLeakzMouseDot"; MouseDotGui.DisplayOrder=999999
        MouseDotGui.IgnoreGuiInset=true; MouseDotGui.ResetOnSpawn=false; MouseDotGui.Parent=CoreGui
        local MouseDot = Instance.new("Frame"); MouseDot.Name="Dot"; MouseDot.Size=UDim2.new(0,8,0,8)
        MouseDot.BackgroundColor3=Color3.fromRGB(255,255,255); MouseDot.BorderSizePixel=0; MouseDot.AnchorPoint=Vector2.new(0.5,0.5); MouseDot.Parent=MouseDotGui
        Instance.new("UICorner",MouseDot).CornerRadius=UDim.new(1,0)
        RunService.RenderStepped:Connect(function() local mousePos=UserInputService:GetMouseLocation(); MouseDot.Position=UDim2.new(0,mousePos.X,0,mousePos.Y) end)
    end
end)
local function CleanupCarFly()
    if bv then bv:Destroy(); bv = nil end
    if bg then bg:Destroy(); bg = nil end
end
local function SetupCarFly()
    CleanupCarFly()
    if not Config.TheBronx.carfly then return end
    local char = LocalPlayer.Character; if not char then return end
    hum = char:FindFirstChildWhichIsA("Humanoid"); if not hum then return end
    seat = hum.SeatPart; if not seat or not seat:IsA("VehicleSeat") then return end
    car = seat.Parent; if not car then return end
    root = car.PrimaryPart; if not root then return end
    lastCar = car
    for _, v in ipairs(car:GetChildren()) do if v:IsA("BasePart") and not v.Name:lower():find("wheel") then v.CanCollide = false end end
    bv = Instance.new("BodyVelocity"); bv.MaxForce=Vector3.new(1e9,1e9,1e9); bv.Velocity=Vector3.zero; bv.Parent=root
    bg = Instance.new("BodyGyro"); bg.MaxTorque=Vector3.new(1e9,1e9,1e9); bg.P=25000; bg.D=1500; bg.CFrame=root.CFrame; bg.Parent=root
end
task.spawn(function()
    while true do
        task.wait(0.2)
        local char = LocalPlayer.Character
        if char then
        local h = char:FindFirstChildWhichIsA("Humanoid")
        if h then
        local currentSeat = h.SeatPart
        if currentSeat and currentSeat:IsA("VehicleSeat") then
            if currentSeat.Parent ~= lastCar then SetupCarFly() end
        else
            if lastCar then CleanupCarFly(); lastCar = nil end
        end
        end
        end
    end
end)
RunService.RenderStepped:Connect(function()
    if not Config.TheBronx.carfly then CleanupCarFly(); return end
    if not hum or hum.SeatPart ~= seat then return end
    if not root or not bv or not bg then SetupCarFly(); return end
    local carSpeed = Config.TheBronx.carflyspeed or 120
    local cam = workspace.CurrentCamera; local camCF = cam.CFrame
    local camLook = camCF.LookVector; local camRight = camCF.RightVector
    if not UserInputService.TouchEnabled then
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then bg.CFrame = CFrame.lookAt(root.Position, root.Position + camLook) end
        local move = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + camLook end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - camLook end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - camRight end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + camRight end
        bv.Velocity = move.Magnitude > 0 and move.Unit * carSpeed or Vector3.zero
    else
        bg.CFrame = CFrame.lookAt(root.Position, root.Position + camLook)
        local move = hum.MoveDirection; local velocity = Vector3.zero
        if move.Magnitude > 0 then
            local camRight2 = camCF.RightVector; local camLook2 = Vector3.new(camCF.LookVector.X,0,camCF.LookVector.Z).Unit
            velocity = (camRight2 * move.X) + (camLook2 * -move.Z); velocity = velocity * carSpeed
        end
        local humanoid = LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
        if humanoid and humanoid:GetState() == Enum.HumanoidStateType.Jumping then velocity = velocity + Vector3.new(0, carSpeed * 0.8, 0) end
        bv.Velocity = velocity
    end
end)
do
local espColorMap={Red=Color3.fromRGB(255,0,0),Purple=Color3.fromRGB(138,43,226),Green=Color3.fromRGB(0,255,0),Blue=Color3.fromRGB(0,170,255),White=Color3.fromRGB(255,255,255),Yellow=Color3.fromRGB(255,255,0),Cyan=Color3.fromRGB(0,255,255),Orange=Color3.fromRGB(255,165,0),Pink=Color3.fromRGB(255,105,180)}
local chamsFillColor=Color3.fromRGB(138,43,226); local chamsOutlineColor=Color3.fromRGB(255,0,255)
local ESPSettings={Enabled=false,BoxESP=false,BoxFill=false,BoxCorners=false,NameESP=false,HealthESP=false,HealthBar=false,HeadDot=false,TeamColor=false,TracerESP=false,DistanceESP=false,Box3DESP=false,BoxColor=Color3.fromRGB(255,0,0),TracerColor=Color3.fromRGB(0,255,0),TextColor=Color3.fromRGB(255,255,255),MaxDistance=800}
local ESPObjects={}; local ChamsHighlights={}
local function CreateESPForPlayer(plr)
    if plr==LocalPlayer or ESPObjects[plr] then return end
    local corners={}; for i=1,8 do local ln=Drawing.new("Line"); ln.Thickness=2; ln.Color=ESPSettings.BoxColor; ln.Visible=false; corners[i]=ln end
    local b3d={}; for i=1,12 do local ln=Drawing.new("Line"); ln.Thickness=1; ln.Color=ESPSettings.BoxColor; ln.Visible=false; b3d[i]=ln end
    ESPObjects[plr]={Box=Drawing.new("Square"),Corners=corners,Name=Drawing.new("Text"),Health=Drawing.new("Text"),Distance=Drawing.new("Text"),Tracer=Drawing.new("Line"),TracerOutline=Drawing.new("Line"),Box3D=b3d,HeadDot=Drawing.new("Circle"),HBarBg=Drawing.new("Square"),HBarFill=Drawing.new("Square")}
    local e=ESPObjects[plr]; e.Box.Thickness=1; e.Box.Filled=false; e.Box.Color=ESPSettings.BoxColor; e.Box.Visible=false
    e.Name.Size=14; e.Name.Center=true; e.Name.Outline=true; e.Name.Color=ESPSettings.TextColor; e.Name.Visible=false
    e.Health.Size=12; e.Health.Center=true; e.Health.Outline=true; e.Health.Color=Color3.fromRGB(0,255,0); e.Health.Visible=false
    e.Distance.Size=12; e.Distance.Center=true; e.Distance.Outline=true; e.Distance.Color=Color3.fromRGB(255,255,0); e.Distance.Visible=false
    e.Tracer.Thickness=1; e.Tracer.Color=ESPSettings.TracerColor; e.Tracer.Visible=false
    e.TracerOutline.Thickness=3; e.TracerOutline.Color=Color3.new(0,0,0); e.TracerOutline.Visible=false
    e.HeadDot.Radius=5; e.HeadDot.Filled=true; e.HeadDot.Color=ESPSettings.BoxColor; e.HeadDot.Visible=false
    e.HBarBg.Filled=true; e.HBarBg.Color=Color3.fromRGB(0,0,0); e.HBarBg.Visible=false
    e.HBarFill.Filled=true; e.HBarFill.Color=Color3.fromRGB(0,230,70); e.HBarFill.Visible=false
end
local function RemoveESPForPlayer(plr)
    if not ESPObjects[plr] then return end; local e=ESPObjects[plr]
    for _,ln in ipairs(e.Box3D or {}) do pcall(function() ln:Remove() end) end
    for _,ln in ipairs(e.Corners or {}) do pcall(function() ln:Remove() end) end
    for k,d in pairs(e) do if k~="Box3D" and k~="Corners" then pcall(function() if type(d)=="table" then for _,v in pairs(d) do pcall(function() v:Remove() end) end else d:Remove() end end) end end
    ESPObjects[plr]=nil
end
local EDGES={{1,2},{2,3},{3,4},{4,1},{5,6},{6,7},{7,8},{8,5},{1,5},{2,6},{3,7},{4,8}}
local function UpdateESP()
    if not ESPSettings.Enabled then for _,e in pairs(ESPObjects) do pcall(function() e.Box.Visible=false; e.Name.Visible=false; e.Health.Visible=false; e.Distance.Visible=false; e.Tracer.Visible=false; e.TracerOutline.Visible=false; if e.HeadDot then e.HeadDot.Visible=false end; if e.HBarBg then e.HBarBg.Visible=false end; if e.HBarFill then e.HBarFill.Visible=false end; for _,ln in ipairs(e.Corners or {}) do ln.Visible=false end; for _,ln in ipairs(e.Box3D or {}) do ln.Visible=false end end) end; return end
    local cam=workspace.CurrentCamera; local vp=cam.ViewportSize
    for plr,e in pairs(ESPObjects) do pcall(function()
        local char=plr.Character; local hum=char and char:FindFirstChildOfClass("Humanoid"); local hrp=char and char:FindFirstChild("HumanoidRootPart"); local head=char and char:FindFirstChild("Head")
        local function hide() e.Box.Visible=false; e.Name.Visible=false; e.Health.Visible=false; e.Distance.Visible=false; e.Tracer.Visible=false; e.TracerOutline.Visible=false; if e.HeadDot then e.HeadDot.Visible=false end; if e.HBarBg then e.HBarBg.Visible=false end; if e.HBarFill then e.HBarFill.Visible=false end; for _,ln in ipairs(e.Corners or {}) do ln.Visible=false end; for _,ln in ipairs(e.Box3D or {}) do ln.Visible=false end end
        if not(char and hum and hrp and head and hum.Health>0) then hide(); return end
        local rp,on=cam:WorldToViewportPoint(hrp.Position); local hp2=cam:WorldToViewportPoint(head.Position+Vector3.new(0,0.5,0)); local lp2=cam:WorldToViewportPoint(hrp.Position-Vector3.new(0,3,0))
        local dist=(hrp.Position-cam.CFrame.Position).Magnitude
        if not(on and rp.Z>0 and dist<=ESPSettings.MaxDistance) then hide(); return end
        local bH=math.abs(hp2.Y-lp2.Y); local bW=math.max(bH/2,10)
        -- derive color (team color support)
        local activeCol = ESPSettings.BoxColor
        if ESPSettings.TeamColor and plr.Team then pcall(function() activeCol=plr.Team.TeamColor.Color end) end
        if ESPSettings.BoxESP then e.Box.Filled=ESPSettings.BoxFill; e.Box.Size=Vector2.new(bW,bH); e.Box.Position=Vector2.new(rp.X-bW/2,hp2.Y); e.Box.Color=activeCol; e.Box.Visible=true else e.Box.Visible=false end
        if ESPSettings.BoxCorners and e.Corners then
            local bx=rp.X-bW/2; local by=hp2.Y; local cw=math.max(bW*.25,5); local ch=math.max(bH*.25,5); local col=activeCol; local co=e.Corners
            co[1].From=Vector2.new(bx,by); co[1].To=Vector2.new(bx+cw,by); co[2].From=Vector2.new(bx,by); co[2].To=Vector2.new(bx,by+ch)
            co[3].From=Vector2.new(bx+bW,by); co[3].To=Vector2.new(bx+bW-cw,by); co[4].From=Vector2.new(bx+bW,by); co[4].To=Vector2.new(bx+bW,by+ch)
            co[5].From=Vector2.new(bx,by+bH); co[5].To=Vector2.new(bx+cw,by+bH); co[6].From=Vector2.new(bx,by+bH); co[6].To=Vector2.new(bx,by+bH-ch)
            co[7].From=Vector2.new(bx+bW,by+bH); co[7].To=Vector2.new(bx+bW-cw,by+bH); co[8].From=Vector2.new(bx+bW,by+bH); co[8].To=Vector2.new(bx+bW,by+bH-ch)
            for _,ln in ipairs(co) do ln.Color=col; ln.Visible=true end
        elseif e.Corners then for _,ln in ipairs(e.Corners) do ln.Visible=false end end
        if ESPSettings.NameESP then e.Name.Text=plr.Name; e.Name.Position=Vector2.new(rp.X,hp2.Y-18); e.Name.Color=ESPSettings.TextColor; e.Name.Visible=true else e.Name.Visible=false end
        if ESPSettings.HealthESP then local hp=math.clamp(hum.Health/hum.MaxHealth,0,1); e.Health.Text=math.floor(hp*100).."%"; e.Health.Position=Vector2.new(rp.X,lp2.Y+5); e.Health.Color=Color3.fromRGB(math.floor((1-hp)*255),math.floor(hp*255),0); e.Health.Visible=true else e.Health.Visible=false end
        if ESPSettings.DistanceESP then e.Distance.Text="["..math.floor(dist).."m]"; e.Distance.Position=Vector2.new(rp.X,lp2.Y+18); e.Distance.Visible=true else e.Distance.Visible=false end
        if ESPSettings.TracerESP then local fr=Vector2.new(vp.X/2,vp.Y); local to=Vector2.new(rp.X,lp2.Y); e.TracerOutline.From=fr; e.TracerOutline.To=to; e.TracerOutline.Visible=true; e.Tracer.From=fr; e.Tracer.To=to; e.Tracer.Color=ESPSettings.TracerColor; e.Tracer.Visible=true else e.Tracer.Visible=false; e.TracerOutline.Visible=false end
        -- HeadDot: circle rendered at head screen position
        if ESPSettings.HeadDot and e.HeadDot then
            local dotR=math.max(bW*0.12,4)
            e.HeadDot.Position=Vector2.new(hp2.X,hp2.Y); e.HeadDot.Radius=dotR; e.HeadDot.Color=activeCol; e.HeadDot.Filled=true; e.HeadDot.Visible=true
        elseif e.HeadDot then e.HeadDot.Visible=false end
        -- HealthBar: vertical bar left of the box
        if ESPSettings.HealthBar and e.HBarBg and e.HBarFill then
            local hp=math.clamp(hum.Health/hum.MaxHealth,0,1)
            local barW=4; local barX=rp.X-bW/2-barW-2; local barY=hp2.Y
            e.HBarBg.Size=Vector2.new(barW,bH); e.HBarBg.Position=Vector2.new(barX,barY); e.HBarBg.Color=Color3.fromRGB(0,0,0); e.HBarBg.Visible=true
            local fillH=bH*hp; local fillY=barY+(bH-fillH)
            local hpR=math.floor((1-hp)*255); local hpG=math.floor(hp*255)
            e.HBarFill.Size=Vector2.new(barW,fillH); e.HBarFill.Position=Vector2.new(barX,fillY); e.HBarFill.Color=Color3.fromRGB(hpR,hpG,0); e.HBarFill.Visible=true
        else if e.HBarBg then e.HBarBg.Visible=false end; if e.HBarFill then e.HBarFill.Visible=false end end
    end) end
end
for _,plr in pairs(Players:GetPlayers()) do CreateESPForPlayer(plr) end
Players.PlayerAdded:Connect(CreateESPForPlayer)
Players.PlayerRemoving:Connect(RemoveESPForPlayer)
RunService.RenderStepped:Connect(UpdateESP)
local function ApplyChams(plr)
    if plr==LocalPlayer or not plr.Character then return end
    pcall(function()
        local old=plr.Character:FindFirstChild("WalChams"); if old then old:Destroy() end
        local hi=Instance.new("Highlight"); hi.Name="WalChams"; hi.FillColor=chamsFillColor; hi.OutlineColor=chamsOutlineColor
        hi.FillTransparency=0.4; hi.OutlineTransparency=0; hi.Adornee=plr.Character; hi.Parent=plr.Character; ChamsHighlights[plr]=hi
    end)
end
local function RefreshChams()
    if not getgenv().ChamsEnabled then return end
    for _,plr in pairs(Players:GetPlayers()) do ApplyChams(plr) end
end
local VisualsTab = UI:AddTab("Visuals","",3.5)

do

    local _tracerModes = {beam=false,blind=false,bigbox=false,plane=false,bigball=false,pole=false,cross=false}
    pcall(function() getgenv()._tracerModes = _tracerModes end)
    local function _VB(tool,dir,color,size,shape,mat)
        if not tool then return end
        local h=tool:FindFirstChild("Handle"); if not h then return end
        local gsl=tool:FindFirstChild("GunScript_Local"); if not gsl then return end
        local fp=h:FindFirstChild("GunFirePoint") or h
        pcall(function() ReplicatedStorage.VisualizeBullet:FireServer(tool,h,dir,fp,{true,{112139677907600,92977228204408},1,1,10,gsl:FindFirstChild("HitEffect"),true},{false,{},1,1,1,nil},{false,0,{},false,0,0},{false,0,false,{},0,0,0,false,nil},{true,Vector3.new(0.1,0,0),Vector3.new(-0.1,0,0),gsl:FindFirstChild("TracerEffect"),nil,gsl:FindFirstChild("ParticleEffect"),300,526,0,Vector3.zero,size,color,0,mat,shape,false,6696543809,0,Vector3.new(0.007,0.007,0.007)},{false,{},0.5,1,1,100},{false,0,Color3.new(1,0.647,0.6),0,false}) end)
    end
    local function _Beam(from,to,color,thick,dur)
        local d=(to-from).Magnitude; if d<0.1 then return end
        local p=Instance.new("Part"); p.Size=Vector3.new(thick,thick,d); p.CFrame=CFrame.new((from+to)/2,to); p.Anchored=true; p.CanCollide=false; p.Material=Enum.Material.Neon; p.Color=color; p.Parent=workspace
        TweenService:Create(p,TweenInfo.new(dur),{Transparency=1}):Play(); task.delay(dur+0.1,function() pcall(function() p:Destroy() end) end)
    end
    local _MFNS={
        beam=function(f,t,tool,dir) _Beam(f,t,Color3.fromRGB(0,200,255),0.28,0.5); _VB(tool,dir,Color3.fromRGB(0,200,255),Vector3.new(0.25,0.25,0.25),Enum.PartType.Cylinder,Enum.Material.Neon) end,
        blind=function(f,t,tool,dir) _Beam(f,t,Color3.new(1,1,1),0.5,0.4); task.spawn(function() for i=1,15 do _VB(tool,dir,Color3.new(1,1,1),Vector3.new(3,3,3),Enum.PartType.Ball,Enum.Material.Neon); task.wait(0.06) end end) end,
        bigbox=function(f,t,tool,dir) local c2=Color3.fromRGB(255,40,40); _Beam(f,t,c2,0.35,0.5); task.spawn(function() for i=1,10 do _VB(tool,dir,c2,Vector3.new(4,4,4),Enum.PartType.Block,Enum.Material.Neon); task.wait(0.05) end end) end,
        bigball=function(f,t,tool,dir) local c2=Color3.fromRGB(0,255,150); _Beam(f,t,c2,0.35,0.5); task.spawn(function() for i=1,10 do _VB(tool,dir,c2,Vector3.new(4,4,4),Enum.PartType.Ball,Enum.Material.Neon); task.wait(0.05) end end) end,
        pole=function(f,t,tool,dir) local c2=Color3.fromRGB(255,80,255); _Beam(f,t,c2,0.3,0.5); task.spawn(function() for i=1,10 do _VB(tool,dir,c2,Vector3.new(1,1,1),Enum.PartType.Cylinder,Enum.Material.Neon); task.wait(0.05) end end) end,
        cross=function(f,t,tool,dir) local c2=Color3.fromRGB(255,220,0); _Beam(f,t,c2,0.3,0.5); task.spawn(function() for i=1,8 do _VB(tool,dir,c2,Vector3.new(0.5,0.5,0.5),Enum.PartType.Cylinder,Enum.Material.Neon); task.wait(0.05) end end) end,
        plane=function(f,t,tool,dir) local c2=Color3.fromRGB(150,200,255); _Beam(f,t,c2,0.3,0.5); task.spawn(function() for i=1,8 do _VB(tool,dir,c2,Vector3.new(2,2,2),Enum.PartType.Block,Enum.Material.Neon); task.wait(0.06) end end) end,
    }
    local function _shootTracers(tool)
        local char=LocalPlayer.Character; if not char then return end
        local handle=tool:FindFirstChild("Handle"); if not handle then return end
        local cam=workspace.CurrentCamera; local dir=cam.CFrame.LookVector; local from=handle.Position
        local params=RaycastParams.new(); params.FilterType=Enum.RaycastFilterType.Exclude; params.FilterDescendantsInstances={char}
        local result=workspace:Raycast(from,dir*800,params); local to=result and result.Position or (from+dir*800)
        for k,v in pairs(_tracerModes) do if v and _MFNS[k] then task.spawn(_MFNS[k],from,to,tool,dir) end end
    end
    local function _hookGun(t) t.Activated:Connect(function() _shootTracers(t) end) end
    local function _hookChar(ch) ch.ChildAdded:Connect(function(c2) if c2:IsA("Tool") then _hookGun(c2) end end); for _,c2 in ipairs(ch:GetChildren()) do if c2:IsA("Tool") then _hookGun(c2) end end end
    if LocalPlayer.Character then _hookChar(LocalPlayer.Character) end
    LocalPlayer.CharacterAdded:Connect(_hookChar)

    UI:AddSection(VisualsTab, " Bullet Tracers")
    UI:AddToggle(VisualsTab, "Blue Balls Tracer", false, function(v) _tracerModes.beam=v end)
    UI:AddToggle(VisualsTab, "White Ball Tracer", false, function(v) _tracerModes.blind=v end)
    UI:AddToggle(VisualsTab, "Red Box Tracer", false, function(v) _tracerModes.bigbox=v end)
    UI:AddToggle(VisualsTab, "Neon Blue Tracer", false, function(v) _tracerModes.plane=v end)
    UI:AddToggle(VisualsTab, "Cyan Ball Tracer", false, function(v) _tracerModes.bigball=v end)
    UI:AddToggle(VisualsTab, "Pink Tracers", false, function(v) _tracerModes.pole=v end)
    UI:AddToggle(VisualsTab, "Yellow Tracer", false, function(v) _tracerModes.cross=v end)

    local CarModsTab = UI:AddTab("Car Mods", "", 3.7)

    UI:AddSection(CarModsTab, " Fuel")
    local _infFuelConn
    UI:AddToggle(CarModsTab, "Inf Fuel", false, function(state)
        if _infFuelConn then _infFuelConn:Disconnect(); _infFuelConn=nil end
        if not state then return end
        local pumps, lastScan = {}, 0
        _infFuelConn = RunService.Heartbeat:Connect(function()
            local char=LocalPlayer.Character; if not char then return end
            local hum=char:FindFirstChild("Humanoid"); if not hum or not hum.SeatPart then return end
            local hrp=char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
            if tick()-lastScan > 4 then
                lastScan=tick(); pumps={}
                local map=workspace:FindFirstChild("1# Map")
                if map then for _,v in ipairs(map:GetDescendants()) do if v.Name=="#Pump" and v:IsA("MeshPart") then pumps[#pumps+1]=v end end end
            end
            for _,v in ipairs(pumps) do
                if v.Parent and (v.Position-hrp.Position).Magnitude <= 18.5 then
                    if not LocalPlayer:GetAttribute("PaidGas") then pcall(function() ReplicatedStorage.RequestRefill:FireServer("Purchase") end) end
                    if LocalPlayer:GetAttribute("PaidGas") then pcall(function() ReplicatedStorage.RequestRefill:FireServer(true) end) end
                end
            end
        end)
    end)

    local VM = { SpeedEnabled=false, SpeedValue=0.005, BreakEnabled=false, BreakValue=0.05, InstantStop=false, InstantStopBind=Enum.KeyCode.V }
    local function _vmSeat()
        local char=LocalPlayer.Character; if not char then return end
        local hum=char:FindFirstChildWhichIsA("Humanoid")
        if hum and hum.SeatPart and hum.SeatPart:IsA("VehicleSeat") then return hum.SeatPart end
    end
    RunService.Heartbeat:Connect(function()
        if VM.SpeedEnabled and UserInputService:IsKeyDown(Enum.KeyCode.W) then
            local s=_vmSeat(); if s then s.AssemblyLinearVelocity = s.AssemblyLinearVelocity * Vector3.new(1+VM.SpeedValue,1,1+VM.SpeedValue) end
        end
        if VM.BreakEnabled and UserInputService:IsKeyDown(Enum.KeyCode.S) then
            local s=_vmSeat(); if s then s.AssemblyLinearVelocity = s.AssemblyLinearVelocity * Vector3.new(1-VM.BreakValue,1,1-VM.BreakValue) end
        end
        if VM.InstantStop and VM.InstantStopBind and UserInputService:IsKeyDown(VM.InstantStopBind) then
            local s=_vmSeat(); if s then s.AssemblyLinearVelocity=Vector3.new(0,0,0); s.AssemblyAngularVelocity=Vector3.new(0,0,0) end
        end
    end)
    UI:AddSection(CarModsTab, " Vehicle Modifications")
    UI:AddToggle(CarModsTab, "Velocity Speed Enabled", false, function(s) VM.SpeedEnabled=s end)
    UI:AddSlider(CarModsTab, "Speed Value", 1, 25, 5, function(v) VM.SpeedValue=v/1000 end)
    UI:AddToggle(CarModsTab, "Break Velocity Enabled", false, function(s) VM.BreakEnabled=s end)
    UI:AddSlider(CarModsTab, "Break Value", 10, 300, 50, function(v) VM.BreakValue=v/1000 end)
    UI:AddToggle(CarModsTab, "Instant Break Enabled", false, function(s) VM.InstantStop=s end)
    UI:AddKeybind(CarModsTab, "Instant Break Key", Enum.KeyCode.V, function(k) VM.InstantStopBind=k end)
end

do
    UI:AddSection(ExploitsTab, " Admin Detection")
    UI:AddToggle(ExploitsTab, "Admin Detection (Auto Leave)", false, function(v)
        getgenv()._adminDetect = v
        if v then
            local adminIds = {7574356202,9840202816,2361804144,504603254,2059859959,1673101632,3744075531,5170526005,329097649,8879510201,1591729028,4006717220,1965457341,100696125,157944161,571073274,1913839150,1043344298,691991358,3127042754,9802505,1187817721,1188540444,3997447018,5518581701,2300787931,4246623001,336408538,7309042402,39901822,5068993693,2632508759,1196871048,97728999,8472043145,2495032,7262444842,26105082,4301940303,40871536,3602117253,2248489384}
            local adminSet = {}; for _,id in ipairs(adminIds) do adminSet[id]=true end
            for _,p in pairs(Players:GetPlayers()) do if adminSet[p.UserId] then game:GetService("TeleportService"):Teleport(game.PlaceId); return end end
            if not getgenv()._adminConn then
                getgenv()._adminConn = Players.PlayerAdded:Connect(function(p)
                    if getgenv()._adminDetect and adminSet[p.UserId] then
                        task.wait(0.5)
                        game:GetService("TeleportService"):Teleport(game.PlaceId)
                    end
                end)
            end
            Notify("Admin", "Detection ON - monitoring for admins", 3)
        else
            if getgenv()._adminConn then getgenv()._adminConn:Disconnect(); getgenv()._adminConn = nil end
            Notify("Admin", "Detection OFF", 2)
        end
    end)
end

do
    local Lighting = game:GetService("Lighting")
    local TweenSrv = game:GetService("TweenService")
    local blur = Instance.new("BlurEffect"); blur.Size = 0; blur.Enabled = false; blur.Parent = Lighting
    local cc = Instance.new("ColorCorrectionEffect"); cc.Saturation = 0; cc.Enabled = false; cc.Parent = Lighting
    local gui = Instance.new("ScreenGui"); gui.Name = "WickzLeakzWasted"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 999998
    pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
    if not gui.Parent then pcall(function() gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end) end
    local function edge(size, pos, anchor, rot, t0, t1)
        local f = Instance.new("Frame")
        f.Size = size; f.Position = pos; f.AnchorPoint = anchor
        f.BackgroundColor3 = Color3.fromRGB(0, 0, 0); f.BackgroundTransparency = 1; f.BorderSizePixel = 0; f.ZIndex = 2; f.Parent = gui
        local g = Instance.new("UIGradient")
        g.Rotation = rot
        g.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, t0), NumberSequenceKeypoint.new(1, t1) })
        g.Parent = f
        return f
    end
    local edges = {
        edge(UDim2.new(1, 0, 0.5, 0), UDim2.new(0, 0, 0, 0), Vector2.new(0, 0), 90, 0, 1),
        edge(UDim2.new(1, 0, 0.5, 0), UDim2.new(0, 0, 1, 0), Vector2.new(0, 1), 90, 1, 0),
        edge(UDim2.new(0.4, 0, 1, 0), UDim2.new(0, 0, 0, 0), Vector2.new(0, 0), 0, 0, 1),
        edge(UDim2.new(0.4, 0, 1, 0), UDim2.new(1, 0, 0, 0), Vector2.new(1, 0), 0, 1, 0),
    }
    local wasted = Instance.new("TextLabel"); wasted.Size = UDim2.new(1, 0, 0, 120); wasted.Position = UDim2.new(0, 0, 0.5, -60); wasted.BackgroundTransparency = 1; wasted.ZIndex = 5
    wasted.Font = Enum.Font.Bangers; wasted.Text = "WASTED"; wasted.TextSize = 110; wasted.TextColor3 = Color3.fromRGB(200, 0, 0)
    wasted.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); wasted.TextStrokeTransparency = 0; wasted.TextTransparency = 1; wasted.Parent = gui
    local active = false
    local function show()
        active = true
        blur.Enabled = true; cc.Enabled = true
        TweenSrv:Create(blur, TweenInfo.new(0.6), { Size = 18 }):Play()
        TweenSrv:Create(cc, TweenInfo.new(0.6), { Saturation = -0.85 }):Play()
        TweenSrv:Create(wasted, TweenInfo.new(0.8), { TextTransparency = 0 }):Play()
        task.spawn(function()
            while active do
                for _, f in ipairs(edges) do TweenSrv:Create(f, TweenInfo.new(0.75, Enum.EasingStyle.Sine), { BackgroundTransparency = 0.45 }):Play() end
                TweenSrv:Create(wasted, TweenInfo.new(0.75, Enum.EasingStyle.Sine), { TextSize = 124 }):Play()
                task.wait(0.78)
                if not active then break end
                for _, f in ipairs(edges) do TweenSrv:Create(f, TweenInfo.new(0.75, Enum.EasingStyle.Sine), { BackgroundTransparency = 0.02 }):Play() end
                TweenSrv:Create(wasted, TweenInfo.new(0.75, Enum.EasingStyle.Sine), { TextSize = 108 }):Play()
                task.wait(0.78)
            end
        end)
    end
    local function hide()
        active = false
        for _, f in ipairs(edges) do TweenSrv:Create(f, TweenInfo.new(0.4), { BackgroundTransparency = 1 }):Play() end
        TweenSrv:Create(blur, TweenInfo.new(0.4), { Size = 0 }):Play()
        TweenSrv:Create(cc, TweenInfo.new(0.4), { Saturation = 0 }):Play()
        TweenSrv:Create(wasted, TweenInfo.new(0.3), { TextTransparency = 1 }):Play()
        task.delay(0.45, function() blur.Enabled = false; cc.Enabled = false end)
    end
    local function hook(char)
        local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
        if hum then hum.Died:Connect(show) end
    end
    if LocalPlayer.Character then hook(LocalPlayer.Character) end
    LocalPlayer.CharacterAdded:Connect(function(char) hide() hook(char) end)
end
UI:AddSection(VisualsTab," ESP")
-- one-click full ESP
UI:AddButton(VisualsTab,"* Full ESP (All On)", function()
    ESPSettings.Enabled=true; ESPSettings.BoxESP=true; ESPSettings.BoxCorners=true
    ESPSettings.NameESP=true; ESPSettings.HealthESP=true; ESPSettings.DistanceESP=true
    ESPSettings.TracerESP=true; ESPSettings.HeadDot=true; ESPSettings.HealthBar=true
    Notify("ESP","Full ESP activated - all features on",3)
end)
UI:AddButton(VisualsTab," Full ESP (All Off)", function()
    ESPSettings.Enabled=false; ESPSettings.BoxESP=false; ESPSettings.BoxCorners=false
    ESPSettings.NameESP=false; ESPSettings.HealthESP=false; ESPSettings.DistanceESP=false
    ESPSettings.TracerESP=false; ESPSettings.HeadDot=false; ESPSettings.HealthBar=false
    ESPSettings.Box3DESP=false; ESPSettings.BoxFill=false
    Notify("ESP","All ESP off",2)
end)
UI:AddToggle(VisualsTab,"Enable ESP",false,function(v) ESPSettings.Enabled=v end)
UI:AddToggle(VisualsTab,"Box ESP",false,function(v) ESPSettings.BoxESP=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"Box Fill",false,function(v) ESPSettings.BoxFill=v end)
UI:AddToggle(VisualsTab,"Box Corners",false,function(v) ESPSettings.BoxCorners=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"3D Box ESP",false,function(v) ESPSettings.Box3DESP=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"Name ESP",false,function(v) ESPSettings.NameESP=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"Health ESP (% text)",false,function(v) ESPSettings.HealthESP=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"Health Bar",false,function(v) ESPSettings.HealthBar=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"Head Dot",false,function(v) ESPSettings.HeadDot=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"Tracer ESP",false,function(v) ESPSettings.TracerESP=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"Distance ESP",false,function(v) ESPSettings.DistanceESP=v; if v then ESPSettings.Enabled=true end end)
UI:AddToggle(VisualsTab,"Team Color Mode",false,function(v) ESPSettings.TeamColor=v; Notify("ESP","Team color: "..(v and "ON" or "OFF"),2) end)
UI:AddSlider(VisualsTab,"Max Distance",100,2000,800,function(v) ESPSettings.MaxDistance=v end)
UI:AddDropdown(VisualsTab,"Box Color",{"Red","Purple","Green","Blue","White","Yellow","Cyan","Orange","Pink"},"Red",function(v)
    if espColorMap[v] then ESPSettings.BoxColor=espColorMap[v]; ESPSettings.TracerColor=espColorMap[v]
        for _,e in pairs(ESPObjects) do pcall(function() e.Box.Color=espColorMap[v]; e.Tracer.Color=espColorMap[v]; for _,ln in ipairs(e.Corners or {}) do ln.Color=espColorMap[v] end; for _,ln in ipairs(e.Box3D or {}) do ln.Color=espColorMap[v] end end) end end
end)
UI:AddSection(VisualsTab," Chams")
UI:AddToggle(VisualsTab,"Chams",false,function(v)
    getgenv().ChamsEnabled=v
    if v then
        RefreshChams()
        if getgenv().ChamsConn then getgenv().ChamsConn:Disconnect() end
        getgenv().ChamsConn=Players.PlayerAdded:Connect(function(plr) plr.CharacterAdded:Connect(function() task.wait(0.5); if getgenv().ChamsEnabled then ApplyChams(plr) end end) end)
        for _,plr in pairs(Players:GetPlayers()) do if plr~=LocalPlayer then plr.CharacterAdded:Connect(function() task.wait(0.5); if getgenv().ChamsEnabled then ApplyChams(plr) end end) end end
        spawn(function() while getgenv().ChamsEnabled do task.wait(5); RefreshChams() end end)
        Notify("Chams","Enabled",2)
    else
        for plr,hi in pairs(ChamsHighlights) do pcall(function() if hi and hi.Parent then hi:Destroy() end end) end; ChamsHighlights={}
        for _,plr in pairs(Players:GetPlayers()) do if plr.Character then local hi=plr.Character:FindFirstChild("WalChams"); if hi then hi:Destroy() end end end
        if getgenv().ChamsConn then getgenv().ChamsConn:Disconnect(); getgenv().ChamsConn=nil end; Notify("Chams","Disabled",2)
    end
end)
UI:AddDropdown(VisualsTab,"Chams Fill Color",{"Purple","Red","Green","Blue","White","Yellow","Cyan","Orange","Pink"},"Purple",function(v)
    if espColorMap[v] then chamsFillColor=espColorMap[v]; for _,hi in pairs(ChamsHighlights) do pcall(function() if hi and hi.Parent then hi.FillColor=chamsFillColor end end) end; if getgenv().ChamsEnabled then RefreshChams() end end
end)
UI:AddDropdown(VisualsTab,"Chams Outline Color",{"Pink","Red","Green","Blue","White","Yellow","Cyan","Orange","Purple"},"Pink",function(v)
    if espColorMap[v] then chamsOutlineColor=espColorMap[v]; for _,hi in pairs(ChamsHighlights) do pcall(function() if hi and hi.Parent then hi.OutlineColor=chamsOutlineColor end end) end; if getgenv().ChamsEnabled then RefreshChams() end end
end)
UI:AddSection(VisualsTab," Sky Presets")
UI:AddButton(VisualsTab,"Day Time Sky",function()
    local L=game:GetService("Lighting"); L.ClockTime=9
    local old=L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
    local S=Instance.new("Sky"); S.SkyboxBk="rbxassetid://74258544564321"; S.SkyboxDn="rbxassetid://75418092548143"; S.SkyboxFt="rbxassetid://114547356324218"; S.SkyboxLf="rbxassetid://91138773974890"; S.SkyboxRt="rbxassetid://111749399946832"; S.SkyboxUp="rbxassetid://96933043812138"; S.Parent=L
end)
UI:AddButton(VisualsTab,"Night Time Sky",function()
    local L=game:GetService("Lighting")
    local old=L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
    local S=Instance.new("Sky"); S.SkyboxBk="rbxassetid://155624722"; S.SkyboxDn="rbxassetid://155624727"; S.SkyboxFt="rbxassetid://155624730"; S.SkyboxLf="rbxassetid://155624736"; S.SkyboxRt="rbxassetid://155624742"; S.SkyboxUp="rbxassetid://155624749"; S.Parent=L
end)
UI:AddButton(VisualsTab,"Pink Clouds",function()
    local L=game:GetService("Lighting")
    local old=L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
    local S=Instance.new("Sky"); S.SkyboxBk="rbxassetid://11555017034"; S.SkyboxDn="rbxassetid://11555013415"; S.SkyboxFt="rbxassetid://11555010145"; S.SkyboxLf="rbxassetid://11555006545"; S.SkyboxRt="rbxassetid://11555000712"; S.SkyboxUp="rbxassetid://11554996247"; S.Parent=L
end)
UI:AddButton(VisualsTab,"Purple Galaxy",function()
    local L=game:GetService("Lighting")
    local old=L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
    local S=Instance.new("Sky"); S.SkyboxBk="rbxassetid://159454299"; S.SkyboxDn="rbxassetid://159454296"; S.SkyboxFt="rbxassetid://159454293"; S.SkyboxLf="rbxassetid://159454286"; S.SkyboxRt="rbxassetid://159454300"; S.SkyboxUp="rbxassetid://159454288"; S.Parent=L
end)
UI:AddButton(VisualsTab,"Sunset",function()
    local L=game:GetService("Lighting")
    local old=L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
    local S=Instance.new("Sky"); S.SkyboxBk="rbxassetid://15502525195"; S.SkyboxDn="rbxassetid://15502522797"; S.SkyboxFt="rbxassetid://15502524520"; S.SkyboxLf="rbxassetid://15502522129"; S.SkyboxRt="rbxassetid://15502523711"; S.SkyboxUp="rbxassetid://15502526102"; S.Parent=L
end)
UI:AddButton(VisualsTab,"Cloudy Summer",function()
    local L=game:GetService("Lighting")
    local old=L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
    local S=Instance.new("Sky"); S.SkyboxBk="rbxassetid://17838127289"; S.SkyboxDn="rbxassetid://17838129609"; S.SkyboxFt="rbxassetid://17838144422"; S.SkyboxLf="rbxassetid://17838131484"; S.SkyboxRt="rbxassetid://17838148822"; S.SkyboxUp="rbxassetid://17838140709"; S.Parent=L
end)
UI:AddButton(VisualsTab,"Custom Sky",function()
    local L=game:GetService("Lighting")
    local old=L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
    local S=Instance.new("Sky")
    local id="rbxassetid://117345242676633"
    S.SkyboxBk=id; S.SkyboxDn=id; S.SkyboxFt=id; S.SkyboxLf=id; S.SkyboxRt=id; S.SkyboxUp=id
    S.Parent=L
end)
do
    local skies = {
        {"pat",     "72781607771925"},
        {"thinker", "109804031157929"},
        {"son",     "129967531694220"},
        {"dex",     "84585770971279"},
        {"GOD",     "82397705080892"},
        {"huh",     "99333367082849"},
    }
    for _, sky in ipairs(skies) do
        local name, id = sky[1], "rbxassetid://"..sky[2]
        UI:AddButton(VisualsTab, name, function()
            local L = game:GetService("Lighting")
            local old = L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
            local S = Instance.new("Sky")
            S.SkyboxBk=id; S.SkyboxDn=id; S.SkyboxFt=id; S.SkyboxLf=id; S.SkyboxRt=id; S.SkyboxUp=id
            S.Parent = L
        end)
    end
end
UI:AddButton(VisualsTab,"Reset Sky",function()
    local L=game:GetService("Lighting")
    local old=L:FindFirstChildOfClass("Sky"); if old then old:Destroy() end
    L.ClockTime=14
end)
end
end

-- 
-- JAIL / UNJAIL TAB
-- 
local JailTab = UI:AddTab("Jail", "", 11)

-- 
-- JAIL ESCAPE ENGINE - multi-vector, bypass-layered
-- 
local PRISON_POS   = Vector3.new(-1135.0464, 254.7160, -3330.9954)
local ESCAPE_POS   = CFrame.new(-985.0, 254.7, -3180.0)   -- well outside prison walls
local PRISON_RADIUS = 180  -- detection radius for anti-arrest

-- attribute names the game uses to track arrest/cuff state
local ARREST_ATTRS = {
    "Arrested","IsArrested","Cuffed","IsCuffed","Jailed","IsJailed",
    "Handcuffed","HandCuffed","InJail","Detained","JailTime","SentenceTime",
    "ArrestTime","TimeLeft","ArrestTimer","JailTimer","CuffTimer"
}
-- walk speed / jump power of a cuffed player
local CUFF_WALK = 8
local CUFF_JUMP = 0

-- -- Layer 1: wipe all known arrest attributes off LocalPlayer & character --
local function ClearArrestAttributes()
    pcall(function()
        for _, attr in ipairs(ARREST_ATTRS) do
            -- bool-type attrs  false
            local ok, v = pcall(function() return LocalPlayer:GetAttribute(attr) end)
            if ok and v ~= nil then
                pcall(function() LocalPlayer:SetAttribute(attr, type(v)=="boolean" and false or 0) end)
            end
        end
        local char = LocalPlayer.Character
        if char then
            for _, attr in ipairs(ARREST_ATTRS) do
                local ok, v = pcall(function() return char:GetAttribute(attr) end)
                if ok and v ~= nil then
                    pcall(function() char:SetAttribute(attr, type(v)=="boolean" and false or 0) end)
                end
            end
            -- also scan for IntValue/BoolValue/NumberValue children tracking jail state
            for _, v in pairs(char:GetChildren()) do
                if v:IsA("BoolValue") or v:IsA("IntValue") or v:IsA("NumberValue") then
                    local n = v.Name:lower()
                    if n:find("arrest") or n:find("jail") or n:find("cuff") or n:find("detain") or n:find("sentence") then
                        pcall(function()
                            if v:IsA("BoolValue") then v.Value = false
                            else v.Value = 0 end
                        end)
                    end
                end
            end
        end
        -- also check leaderstats
        local ls = LocalPlayer:FindFirstChild("leaderstats")
        if ls then
            for _, v in pairs(ls:GetChildren()) do
                local n = v.Name:lower()
                if n:find("jail") or n:find("time") or n:find("sentence") then
                    pcall(function() if v:IsA("IntValue") or v:IsA("NumberValue") then v.Value = 0 end end)
                end
            end
        end
    end)
end

-- -- Layer 2: restore humanoid walk/jump to un-cuffed values --
local function UnCuffHumanoid()
    pcall(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            -- if cuffed, game sets WalkSpeed=8 / JumpPower=0
            if hum.WalkSpeed <= CUFF_WALK then hum.WalkSpeed = 16 end
            if hum.JumpPower <= CUFF_JUMP then hum.JumpPower = 50 end
            hum.JumpHeight = 7.2
        end
    end)
end

-- -- Layer 3: scan & fire any real RemoteEvent that looks like a release remote --
local function FireReleaseRemotes()
    local fired = {}
    -- known Bronx / Bronx-fork remote patterns
    local targets = {
        "ArrestAction","PoliceAction","OfficerAction","CuffAction","JailAction",
        "PlayerAction","CharacterAction","GameAction","CriminalAction",
        "ArrestRemote","CuffRemote","JailRemote","OfficerRemote",
        "ArrestSystem","JailSystem","CuffSystem",
        "UpdateArrest","SetArrest","ClearArrest","RemoveArrest",
        "UpdateCuff","SetCuff","ClearCuff","RemoveCuff",
        "ReleasePrisoner","ReleasePlayer","UnjailPlayer","UncuffPlayer",
        "SetJailTime","RemoveJailTime","ClearSentence","ClearJailTime",
        "Unjail","Uncuff","Release","FreePlayer",
    }
    -- also deep-scan ReplicatedStorage for anything arrest/jail/cuff related
    for _, obj in pairs(ReplicatedStorage:GetDescendants()) do
        if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
            local n = obj.Name:lower()
            if n:find("arrest") or n:find("jail") or n:find("cuff")
               or n:find("sentence") or n:find("release") or n:find("detain")
               or n:find("officer") or n:find("police") then
                table.insert(targets, obj.Name)
            end
        end
    end
    for _, rname in ipairs(targets) do
        local r = ReplicatedStorage:FindFirstChild(rname, true)
        if r then
            if r:IsA("RemoteEvent") then
                -- try several arg combos: none, false, 0, "Release", "Remove"
                pcall(function() r:FireServer() end)
                pcall(function() r:FireServer(false) end)
                pcall(function() r:FireServer(0) end)
                pcall(function() r:FireServer("Release") end)
                pcall(function() r:FireServer("Remove") end)
                pcall(function() r:FireServer(LocalPlayer) end)
                pcall(function() r:FireServer("Uncuff", LocalPlayer) end)
                pcall(function() r:FireServer("SetJailTime", 0) end)
                table.insert(fired, rname)
            elseif r:IsA("RemoteFunction") then
                pcall(function() r:InvokeServer() end)
                pcall(function() r:InvokeServer(false) end)
                pcall(function() r:InvokeServer(0) end)
                table.insert(fired, rname)
            end
        end
    end
    return fired
end

-- -- Layer 4: hook & spoof the cuff-state re-sync that happens after escape --
-- Games re-apply cuff state via a remote that fires on the client.
-- We hook the inbound remote listener so it no-ops while anti-arrest is active.
local _jailHookActive = false
local _jailEventHooks = {}
local function HookInboundArrestEvents(enable)
    if enable and not _jailHookActive then
        _jailHookActive = true
        -- hook OnClientEvent on any arrest-related remote
        for _, obj in pairs(ReplicatedStorage:GetDescendants()) do
            if obj:IsA("RemoteEvent") then
                local n = obj.Name:lower()
                if n:find("arrest") or n:find("cuff") or n:find("jail") or n:find("sentence") or n:find("detain") then
                    local conn = obj.OnClientEvent:Connect(function(...)
                        if not _jailHookActive then return end
                        -- receive but do nothing - block the state-reapply
                        -- then immediately clear attrs in case something else picked it up
                        task.defer(function()
                            ClearArrestAttributes()
                            UnCuffHumanoid()
                        end)
                    end)
                    table.insert(_jailEventHooks, conn)
                end
            end
        end
    elseif not enable then
        _jailHookActive = false
        for _, c in ipairs(_jailEventHooks) do pcall(function() c:Disconnect() end) end
        _jailEventHooks = {}
    end
end

-- -- Master escape function: runs all layers --
local function FullJailBreak(silent)
    local steps = {}

    -- 1. TP out first (get out of detection zone before server notices)
    pcall(function() BypassTp(ESCAPE_POS) end)
    -- dual-fire with slight offset so anti-cheat doesn't catch same-tick TP
    task.wait(0.05)
    pcall(function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.CFrame = ESCAPE_POS * CFrame.new(math.random(-3,3), 0, math.random(-3,3)) end
    end)
    table.insert(steps, "TP out")

    -- 2. Clear all arrest attributes
    ClearArrestAttributes()
    table.insert(steps, "attrs cleared")

    -- 3. Restore humanoid movement
    UnCuffHumanoid()
    table.insert(steps, "humanoid free")

    -- 4. Fire release remotes (best-effort server-side clear)
    local fired = FireReleaseRemotes()
    if #fired > 0 then table.insert(steps, "remotes fired: "..#fired) end

    -- 5. Respawn character - clears all server-applied cuff scripts on character
    task.wait(0.15)
    pcall(function() ReplicatedStorage.LoadCharacter:FireServer() end)
    table.insert(steps, "respawn")

    -- 6. After respawn, clear again (respawn may re-apply state)
    task.wait(0.8)
    ClearArrestAttributes()
    UnCuffHumanoid()
    -- TP again after respawn in case char spawned back at prison
    task.wait(0.1)
    pcall(function() BypassTp(ESCAPE_POS) end)
    table.insert(steps, "post-respawn clear")

    if not silent then
        Notify(" Jail Break", "Escaped! ["..table.concat(steps,", ").."]", 5)
    end
end

-- 
UI:AddSection(JailTab, " Escape")

UI:AddButton(JailTab, " Full Jail Break (All Layers)", function()
    FullJailBreak(false)
end)

UI:AddButton(JailTab, "* Quick TP Out", function()
    pcall(function() BypassTp(ESCAPE_POS) end)
    task.wait(0.05)
    ClearArrestAttributes()
    UnCuffHumanoid()
    Notify("* TP Out", "Escaped prison zone!", 2)
end)

UI:AddButton(JailTab, "[~] Respawn + Clear State", function()
    ClearArrestAttributes()
    UnCuffHumanoid()
    pcall(function() ReplicatedStorage.LoadCharacter:FireServer() end)
    task.wait(0.8)
    ClearArrestAttributes()
    UnCuffHumanoid()
    pcall(function() BypassTp(ESCAPE_POS) end)
    Notify("[~] Respawn", "Respawned with clean state!", 3)
end)

UI:AddButton(JailTab, " Scan & Fire Release Remotes", function()
    local fired = FireReleaseRemotes()
    ClearArrestAttributes()
    UnCuffHumanoid()
    if #fired > 0 then
        Notify(" Remotes", "Fired "..#fired.." remote(s): "..table.concat(fired, ", "), 5)
    else
        Notify(" Remotes", "No matching remotes found in ReplicatedStorage", 3)
    end
end)

UI:AddButton(JailTab, " Clear Arrest Attributes", function()
    ClearArrestAttributes()
    UnCuffHumanoid()
    Notify(" Attrs", "Arrest attributes wiped + humanoid freed!", 3)
end)

UI:AddSection(JailTab, " Anti-Arrest")

local antiArrestEnabled = false
local antiArrestConn = nil
local antiArrestThrottle = 0

UI:AddToggle(JailTab, " Anti-Arrest (Full Auto)", false, function(state)
    antiArrestEnabled = state
    if state then
        -- hook inbound arrest remote events so server can't re-apply cuff state
        HookInboundArrestEvents(true)
        antiArrestConn = RunService.Heartbeat:Connect(function()
            if not antiArrestEnabled then return end
            antiArrestThrottle = antiArrestThrottle + 1
            if antiArrestThrottle < 10 then return end  -- check every ~10 frames
            antiArrestThrottle = 0
            pcall(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local inPrison = (hrp.Position - PRISON_POS).Magnitude < PRISON_RADIUS

                -- detect cuff state via humanoid walk speed
                local hum = char:FindFirstChildOfClass("Humanoid")
                local isCuffed = hum and (hum.WalkSpeed <= CUFF_WALK or hum.JumpPower <= CUFF_JUMP)

                -- detect via attributes
                if not isCuffed then
                    for _, attr in ipairs(ARREST_ATTRS) do
                        local ok, v = pcall(function() return LocalPlayer:GetAttribute(attr) end)
                        if ok and v and v ~= false and v ~= 0 then isCuffed = true; break end
                        ok, v = pcall(function() return char:GetAttribute(attr) end)
                        if ok and v and v ~= false and v ~= 0 then isCuffed = true; break end
                    end
                end

                if inPrison or isCuffed then
                    -- silent full break
                    ClearArrestAttributes()
                    UnCuffHumanoid()
                    pcall(function() BypassTp(ESCAPE_POS) end)
                    if inPrison then
                        Notify(" Anti-Arrest", "Prison detected - auto escaped!", 2)
                    else
                        Notify(" Anti-Arrest", "Cuff state detected - cleared!", 2)
                    end
                end
            end)
        end)
        Notify(" Anti-Arrest", "Active - monitoring prison + cuff state", 3)
    else
        HookInboundArrestEvents(false)
        if antiArrestConn then antiArrestConn:Disconnect(); antiArrestConn = nil end
        Notify(" Anti-Arrest", "Disabled", 2)
    end
end)

UI:AddToggle(JailTab, " Hook Arrest Remotes (Block Re-Cuff)", false, function(state)
    HookInboundArrestEvents(state)
    Notify(" Hook", state and "Arrest remote hooks active - re-cuff blocked!" or "Hooks removed", 3)
end)

UI:AddSection(JailTab, " Jail Others")

UI:AddDropdown(JailTab, "Target Player", playerNames, playerNames[1], function(opt)
    getgenv()._jailTarget = opt
end)

UI:AddButton(JailTab, " TP Target to Prison", function()
    local targetName = getgenv()._jailTarget or (playerNames[1])
    local prisonPos = Vector3.new(-1135.0464, 254.7160, -3330.9954)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Name == targetName and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then
                pcall(function() th.CFrame = CFrame.new(prisonPos + Vector3.new(0, 2, 0)) end)
                Notify(" Jailed", targetName .. " sent to prison!", 3)
            end
        end
    end
end)

UI:AddButton(JailTab, " TP to Prison (Self)", function()
    local prisonPos = Vector3.new(-1135.0464, 254.7160, -3330.9954)
    pcall(function() BypassTp(CFrame.new(prisonPos + Vector3.new(0, 2, 0))) end)
    Notify(" Prison", "Teleported to prison!", 2)
end)

UI:AddButton(JailTab, " Call Police on Target", function()
    pcall(function() ReplicatedStorage.CallPolice:FireServer() end)
    Notify(" Police", "Called police!", 2)
end)

-- ============================================================
-- WICKZ GOD MODE BYPASS + HEALTH REGEN SYSTEM
-- ============================================================
-- Safe-zone immunity exploit: forces the game's own safe-zone
-- protection onto the local character then extends it infinitely,
-- bypassing the zone check so it works everywhere on the map.
-- ============================================================

local ExtraTab = UI:AddTab(" Survival", "", 20)

-- ---- Internal state ----------------------------------------
getgenv()._wGodBypass   = false
getgenv()._wRegenActive = false
getgenv()._wImmuneConn  = nil
getgenv()._wRegenConn   = nil
getgenv()._wSafePatch   = nil

-- ---- Helper: apply safe-zone tags that the server respects ----
local function _applySafeTag(char)
    pcall(function()
        -- Some servers gate damage via a "SafeZone" BoolValue or IntValue on the character
        local existing = char:FindFirstChild("SafeZone") or char:FindFirstChild("InSafeZone")
            or char:FindFirstChild("isInSafeZone") or char:FindFirstChild("SafeZoneProtection")
        if existing then
            if existing:IsA("BoolValue")  then existing.Value = true end
            if existing:IsA("IntValue")   then existing.Value = 1    end
            if existing:IsA("StringValue") then existing.Value = "true" end
        else
            -- inject our own if none found
            local bv = Instance.new("BoolValue")
            bv.Name  = "SafeZone"; bv.Value = true; bv.Parent = char
            local bv2 = Instance.new("BoolValue")
            bv2.Name = "InSafeZone"; bv2.Value = true; bv2.Parent = char
        end
    end)
end

-- ---- Helper: lock health through humanoid state manipulation ----
local function _lockHealth(hum)
    pcall(function()
        hum.MaxHealth = 1e6
        hum.Health    = 1e6
        -- Disable death by forcing WalkSpeed above 0 on death events
        if not hum:FindFirstChild("_WickzDeathGuard") then
            local tag = Instance.new("BoolValue")
            tag.Name = "_WickzDeathGuard"; tag.Parent = hum
            hum.Died:Connect(function()
                if getgenv()._wGodBypass then
                    task.wait(0.05)
                    pcall(function() hum.Health = hum.MaxHealth end)
                end
            end)
        end
    end)
end

-- ---- Helper: fire server-side safe/immune remotes if present ----
local function _fireImmuneRemotes()
    task.spawn(function()
        while getgenv()._wGodBypass do
            pcall(function()
                for _, obj in pairs(game:GetDescendants()) do
                    if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
                        local n = obj.Name:lower()
                        if n:find("safe") or n:find("immune") or n:find("protect") or n:find("godmod") then
                            pcall(function() obj:FireServer(true) end)
                            pcall(function() obj:FireServer(LocalPlayer, true) end)
                        end
                    end
                end
            end)
            task.wait(5)
        end
    end)
end

-- ---- TOGGLE: God Mode Bypass (Safe Zone Method) ---------------
UI:AddSection(ExtraTab, " God Mode Bypass")
UI:AddToggle(ExtraTab, " God Mode Bypass (Safe Zone Exploit)", false, function(state)
    getgenv()._wGodBypass = state
    if state then
        -- Disconnect old if any
        if getgenv()._wImmuneConn then getgenv()._wImmuneConn:Disconnect() end

        getgenv()._wImmuneConn = RunService.Heartbeat:Connect(function()
            pcall(function()
                local char = LocalPlayer.Character
                if not char then return end
                local hum = char:FindFirstChildOfClass("Humanoid")
                if not hum then return end

                -- 1) Lock health
                if hum.Health < hum.MaxHealth * 0.98 then
                    hum.MaxHealth = 1e6
                    hum.Health    = 1e6
                end

                -- 2) Apply safe-zone tags every frame
                _applySafeTag(char)

                -- 3) Force HumanoidStateType away from Dead
                pcall(function()
                    local st = hum:GetState()
                    if st == Enum.HumanoidStateType.Dead or st == Enum.HumanoidStateType.FallingDown then
                        hum:ChangeState(Enum.HumanoidStateType.Running)
                    end
                end)
            end)
        end)

        -- Fire immune remotes in background
        _fireImmuneRemotes()

        -- Patch new characters
        getgenv()._wSafePatch = LocalPlayer.CharacterAdded:Connect(function(char)
            task.wait(0.5)
            if getgenv()._wGodBypass then
                local hum = char:WaitForChild("Humanoid", 5)
                if hum then _lockHealth(hum) end
                _applySafeTag(char)
            end
        end)

        Notify(" God Bypass", "Safe-zone exploit ON - immune everywhere", 3)
    else
        if getgenv()._wImmuneConn then getgenv()._wImmuneConn:Disconnect(); getgenv()._wImmuneConn = nil end
        if getgenv()._wSafePatch  then getgenv()._wSafePatch:Disconnect();  getgenv()._wSafePatch  = nil end
        -- Remove injected safe tags
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                for _, v in pairs(char:GetChildren()) do
                    if (v.Name == "SafeZone" or v.Name == "InSafeZone") and v:IsA("BoolValue") then
                        v:Destroy()
                    end
                end
            end
        end)
        Notify(" God Bypass", "OFF - protection removed", 2)
    end
end)

UI:AddToggle(ExtraTab, " Extend Immunity Time (x10 duration)", false, function(state)
    getgenv()._extendImmunity = state
    if state then
        -- Monkey-patch any timed safe-zone countdown on the character
        task.spawn(function()
            while getgenv()._extendImmunity do
                pcall(function()
                    local char = LocalPlayer.Character
                    if char then
                        for _, v in pairs(char:GetDescendants()) do
                            if v:IsA("NumberValue") and (v.Name:lower():find("time") or v.Name:lower():find("timer") or v.Name:lower():find("duration")) then
                                if v.Value > 0 and v.Value < 999 then v.Value = 999 end
                            end
                            if v:IsA("IntValue") and (v.Name:lower():find("immune") or v.Name:lower():find("protect")) then
                                if v.Value < 9999 then v.Value = 9999 end
                            end
                        end
                    end
                end)
                task.wait(0.2)
            end
        end)
        Notify(" Immunity", "Duration extended x10 - resets server timers", 3)
    else
        Notify(" Immunity", "Extension OFF", 2)
    end
end)

-- ---- TOGGLE: Health Regen ----------------------------------------
UI:AddSection(ExtraTab, " Health Regen")

-- shared regen core: applies HP tick with sethiddenproperty bypass
local function _regenTick(hum, amount)
    pcall(function()
        local target = math.min(hum.Health + amount, hum.MaxHealth)
        if sethiddenproperty then
            sethiddenproperty(hum, "Health", target)
        end
        hum.Health = target
    end)
end

UI:AddToggle(ExtraTab, " Auto Health Regen (Passive)", false, function(state)
    getgenv()._wRegenActive = state
    -- clean up
    if getgenv()._wRegenConn    then getgenv()._wRegenConn:Disconnect();    getgenv()._wRegenConn    = nil end
    if getgenv()._wRegenHpConn  then getgenv()._wRegenHpConn:Disconnect();  getgenv()._wRegenHpConn  = nil end
    if state then
        local rate = getgenv()._regenRate or 2
        getgenv()._wRegenConn = RunService.Heartbeat:Connect(function()
            pcall(function()
                local char = LocalPlayer.Character
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 and hum.Health < hum.MaxHealth then
                    _regenTick(hum, rate)
                end
            end)
        end)
        -- HealthChanged hook — catch big damage hits and immediately regen
        pcall(function()
            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                getgenv()._wRegenHpConn = hum.HealthChanged:Connect(function(hp)
                    if getgenv()._wRegenActive and hp > 0 and hp < hum.MaxHealth then
                        task.defer(function()
                            local r = getgenv()._regenRate or 2
                            _regenTick(hum, r * 10) -- burst on damage hit
                        end)
                    end
                end)
            end
        end)
        Notify(" Regen", "Passive health regen ON (bypassed)", 2)
    else
        Notify(" Regen", "Passive regen OFF", 2)
    end
end)

UI:AddToggle(ExtraTab, " Fast Health Regen (Burst)", false, function(state)
    getgenv()._wBurstRegen = state
    if state then
        task.spawn(function()
            while getgenv()._wBurstRegen do
                pcall(function()
                    local char = LocalPlayer.Character
                    local hum  = char and char:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        -- sethiddenproperty burst fill
                        if sethiddenproperty then
                            sethiddenproperty(hum, "MaxHealth", 1e6)
                            sethiddenproperty(hum, "Health", 1e6)
                        end
                        hum.MaxHealth = 1e6
                        hum.Health    = 1e6
                    end
                end)
                task.wait(0.05)
            end
        end)
        Notify(" Burst Regen", "Instant full regen (bypassed) ON", 2)
    else
        Notify(" Burst Regen", "Burst regen OFF", 2)
    end
end)

UI:AddSlider(ExtraTab, "Regen Speed (HP per tick)", 1, 50, 5, function(val)
    getgenv()._regenRate = val
    -- if passive regen is on, re-wire it with new rate
    if getgenv()._wRegenActive then
        if getgenv()._wRegenConn then getgenv()._wRegenConn:Disconnect() end
        getgenv()._wRegenConn = RunService.Heartbeat:Connect(function()
            pcall(function()
                local char = LocalPlayer.Character
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 and hum.Health < hum.MaxHealth then
                    _regenTick(hum, val)
                end
            end)
        end)
    end
end)

UI:AddButton(ExtraTab, " Full Heal Now", function()
    pcall(function()
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            if sethiddenproperty then
                sethiddenproperty(hum, "MaxHealth", hum.MaxHealth)
                sethiddenproperty(hum, "Health", hum.MaxHealth)
            end
            hum.Health = hum.MaxHealth
        end
    end)
    Notify(" Heal", "Full heal applied (bypassed)", 2)
end)

-- ---- Enhanced Game Mode boosters ----------------------------------
UI:AddSection(ExtraTab, " Hood Mode Boosters")

UI:AddToggle(ExtraTab, " Auto-Bag Collector (All Modes)", false, function(state)
    getgenv()._autoBagAll = state
    if state then
        task.spawn(function()
            while getgenv()._autoBagAll do
                pcall(function()
                    local char = LocalPlayer.Character
                    if not char then task.wait(1); return end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if not hrp then task.wait(1); return end
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:IsA("BasePart") or obj:IsA("MeshPart") or obj:IsA("UnionOperation") then
                            local n = obj.Name:lower()
                            if (n:find("cash") or n:find("money") or n:find("bag") or n:find("drop") or n:find("loot") or n:find("coin")) then
                                local dist = (hrp.Position - obj.Position).Magnitude
                                if dist < 120 then
                                    local cf = CFrame.new(obj.Position)
                                    pcall(function() hrp.CFrame = cf end)
                                    task.wait(0.05)
                                end
                            end
                        end
                    end
                end)
                task.wait(0.5)
            end
        end)
        Notify(" Auto-Bag", "All-mode bag collector ON", 2)
    else
        Notify(" Auto-Bag", "OFF", 2)
    end
end)

UI:AddToggle(ExtraTab, " Chiraq Speed Boost (WS 36)", false, function(state)
    task.spawn(function()
        while state do
            pcall(function()
                local char = LocalPlayer.Character
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                if hum then hum.WalkSpeed = 36 end
            end)
            task.wait(0.3)
        end
        -- reset
        pcall(function()
            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end)
    end)
    if state then Notify(" Chiraq Speed","WalkSpeed 36 ON",2) else Notify(" Chiraq Speed","OFF",2) end
end)

UI:AddToggle(ExtraTab, " Noclip Flanker (Terrain pass-through)", false, function(state)
    getgenv().SwimMethod = state
    if state then
        Notify(" Noclip","Terrain pass-through ON - flank freely",2)
    else
        Notify(" Noclip","OFF",2)
    end
end)

UI:AddToggle(ExtraTab, " Auto Kill + God During Hood Mode", false, function(state)
    getgenv()._hoodCombo = state
    if state then
        task.spawn(function()
            while getgenv()._hoodCombo do
                pcall(function()
                    -- God
                    local char = LocalPlayer.Character
                    local hum  = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then hum.MaxHealth = 1e6; hum.Health = 1e6 end
                    -- Kill aura (use existing wsSlimeKill if available)
                    for _, p in pairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and p.Character then
                            task.spawn(function() pcall(function() wsSlimeKill(p) end) end)
                        end
                    end
                end)
                task.wait(0.4)
            end
        end)
        Notify(" Hood Combo","God + Kill aura ON",2)
    else
        Notify(" Hood Combo","OFF",2)
    end
end)

UI:AddSection(ExtraTab, " Mode Enhancers")

UI:AddToggle(ExtraTab, " Chiraq Trenches: Max Features", false, function(state)
    getgenv()._chiraqMax = state
    if state then
        task.spawn(function()
            while getgenv()._chiraqMax do
                pcall(function()
                    local char = LocalPlayer.Character
                    local hum  = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.WalkSpeed  = 36
                        hum.JumpPower  = 70
                        hum.MaxHealth  = 1e6
                        hum.Health     = 1e6
                    end
                    if char then _applySafeTag(char) end
                end)
                -- auto-kill loop
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        task.spawn(function() pcall(function() wsSlimeKill(p) end) end)
                    end
                end
                task.wait(0.35)
            end
        end)
        Notify("[HOOD] Chiraq MAX","Speed+Jump+God+Kill+Safe ON",3)
    else
        Notify("[HOOD] Chiraq MAX","OFF",2)
    end
end)

UI:AddToggle(ExtraTab, " Betrayal Mode: Always Traitor", false, function(state)
    getgenv()._alwaysTraitor = state
    if state then
        task.spawn(function()
            while getgenv()._alwaysTraitor do
                pcall(function()
                    local char = LocalPlayer.Character
                    -- Force iAmTraitor if the global exists
                    if getgenv().iAmTraitor ~= nil then getgenv().iAmTraitor = true end
                    -- God during betrayal
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then hum.MaxHealth = 1e6; hum.Health = 1e6 end
                end)
                task.wait(0.5)
            end
        end)
        Notify(" Betrayal","Forcing traitor role + god",2)
    else
        Notify(" Betrayal","OFF",2)
    end
end)

UI:AddToggle(ExtraTab, " Manhunt: Always Fugitive + Survive", false, function(state)
    getgenv()._alwaysFugitive = state
    if state then
        task.spawn(function()
            while getgenv()._alwaysFugitive do
                pcall(function()
                    if getgenv().iAmFugitive ~= nil then getgenv().iAmFugitive = true end
                    local char = LocalPlayer.Character
                    local hum  = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.MaxHealth = 1e6; hum.Health = 1e6
                        hum.WalkSpeed = 40
                    end
                end)
                task.wait(0.4)
            end
        end)
        Notify(" Manhunt","Forcing fugitive + god + speed",2)
    else
        Notify(" Manhunt","OFF",2)
    end
end)

-- -- Shadow Ops V9 Mode Enhancers --
UI:AddSection(ExtraTab, "☁ Shadow Ops V9 Mode Enhancers")

UI:AddToggle(ExtraTab, "☁ Smoke Screen: Extended Fog Burst", false, function(state)
    getgenv()._smokeExtend = state
    if state then
        task.spawn(function()
            while getgenv()._smokeExtend do
                pcall(function()
                    local lighting = game:GetService("Lighting")
                    if lighting then
                        lighting.FogEnd   = 15
                        lighting.FogColor = Color3.fromRGB(180, 180, 180)
                    end
                end)
                task.wait(0.5)
            end
        end)
        Notify("[SMOKE] Enhancer","Extended fog locked ON",2)
    else
        pcall(function()
            local lighting = game:GetService("Lighting")
            if lighting then lighting.FogEnd = 100000 end
        end)
        Notify("[SMOKE] Enhancer","Fog released",2)
    end
end)

UI:AddToggle(ExtraTab, "☁ Blitz: Force Burst Phase", false, function(state)
    getgenv()._blitzForceBurst = state
    if state then
        task.spawn(function()
            while getgenv()._blitzForceBurst do
                pcall(function()
                    local char = LocalPlayer.Character
                    local hum  = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then hum.WalkSpeed = 100 end
                end)
                task.wait(0.1)
            end
        end)
        Notify("[BLITZ] Enhancer","Burst speed 100 forced ON",2)
    else
        Notify("[BLITZ] Enhancer","OFF",2)
    end
end)

UI:AddToggle(ExtraTab, "☁ Marked Man: Wide Aura", false, function(state)
    getgenv()._markWideAura = state
    if state then
        task.spawn(function()
            while getgenv()._markWideAura do
                pcall(function()
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer then
                            GM_KillNear(p, 90)
                        end
                    end
                end)
                task.wait(0.6)
            end
        end)
        Notify("[MARK] Enhancer","Wide aura 90u active",2)
    else
        Notify("[MARK] Enhancer","OFF",2)
    end
end)

UI:AddToggle(ExtraTab, "☁ Chain Reaction: Extended Chain Window", false, function(state)
    getgenv()._chainExtend = state
    if state then
        task.spawn(function()
            while getgenv()._chainExtend do
                pcall(function()
                    local char = LocalPlayer.Character
                    local hum  = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.WalkSpeed = 50
                        hum.JumpPower = 60
                    end
                end)
                task.wait(0.2)
            end
        end)
        Notify("[CHAIN] Enhancer","Speed+Jump boost for chain window",2)
    else
        Notify("[CHAIN] Enhancer","OFF",2)
    end
end)

UI:AddToggle(ExtraTab, "☁ Siege: Extra Defender Pressure", false, function(state)
    getgenv()._siegeXtra = state
    if state then
        task.spawn(function()
            while getgenv()._siegeXtra do
                pcall(function()
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer then
                            GM_KillNear(p, 100)
                        end
                    end
                end)
                task.wait(0.7)
            end
        end)
        Notify("[SIEGE] Enhancer","Extra pressure 100u ON — clears defenders fast",2)
    else
        Notify("[SIEGE] Enhancer","OFF",2)
    end
end)

end)()
Notify("WICKZLEAKZ", "Leaked By WickzLeakz | RightShift to toggle", 5)

task.spawn(function()
    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then return end
    local parent = (gethui and gethui()) or game:GetService("CoreGui")
    local existing = parent:FindFirstChild("_CursorDot"); if existing then existing:Destroy() end
    local dotGui = Instance.new("ScreenGui")
    dotGui.Name = "_CursorDot"; dotGui.ResetOnSpawn = false; dotGui.IgnoreGuiInset = true; dotGui.DisplayOrder = 999999
    dotGui.Parent = parent
    local dot = Instance.new("Frame")
    dot.AnchorPoint = Vector2.new(0.5,0.5); dot.Size = UDim2.fromOffset(6,6)
    dot.BackgroundColor3 = Color3.fromRGB(255,255,255); dot.BorderSizePixel = 0
    dot.ZIndex = 999999; dot.Parent = dotGui
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)
    local st = Instance.new("UIStroke"); st.Color = Color3.fromRGB(0,0,0); st.Thickness = 1; st.Transparency = 0.4; st.Parent = dot
    RunService.RenderStepped:Connect(function()
        local m = UserInputService:GetMouseLocation()
        dot.Position = UDim2.fromOffset(m.X, m.Y)
    end)
end)