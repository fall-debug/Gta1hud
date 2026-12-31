-- GTA 1 WEAPON HUD // #CASPERLAB
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Bersihkan HUD lama jika skrip dijalankan ulang
local existing = LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("GTA1_WeaponHUD")
if existing then existing:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GTA1_WeaponHUD"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Frame Utama (Style senada dengan HUD SPD & #CASPERLAB)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "WeaponBox"
MainFrame.Size = UDim2.new(0, 210, 0, 56)
MainFrame.Position = UDim2.new(0, 16, 0, 62) -- Pojok kiri atas, di bawah topbar
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 4)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(235, 180, 40) -- Aksen kuning-emas ala GTA klasik
UIStroke.Thickness = 1.5
UIStroke.Parent = MainFrame

-- Kotak Ikon Senjata
local IconBox = Instance.new("Frame")
IconBox.Size = UDim2.new(0, 42, 0, 42)
IconBox.Position = UDim2.new(0, 7, 0.5, -21)
IconBox.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
IconBox.BorderSizePixel = 0
IconBox.Parent = MainFrame

local IconCorner = Instance.new("UICorner")
IconCorner.CornerRadius = UDim.new(0, 3)
IconCorner.Parent = IconBox

local WeaponIcon = Instance.new("ImageLabel")
WeaponIcon.Size = UDim2.new(0.85, 0, 0.85, 0)
WeaponIcon.Position = UDim2.new(0.075, 0, 0.075, 0)
WeaponIcon.BackgroundTransparency = 1
WeaponIcon.Image = ""
WeaponIcon.ScaleType = Enum.ScaleType.Fit
WeaponIcon.Parent = IconBox

-- Teks Fallback jika Tool tidak punya TextureId (Mode Fists / Tanpa Ikon)
local FistLabel = Instance.new("TextLabel")
FistLabel.Size = UDim2.new(1, 0, 1, 0)
FistLabel.BackgroundTransparency = 1
FistLabel.Font = Enum.Font.Code
FistLabel.Text = "FIST"
FistLabel.TextColor3 = Color3.fromRGB(235, 180, 40)
FistLabel.TextSize = 13
FistLabel.Parent = IconBox

-- Nama Senjata
local WeaponName = Instance.new("TextLabel")
WeaponName.Size = UDim2.new(1, -62, 0, 20)
WeaponName.Position = UDim2.new(0, 56, 0, 7)
WeaponName.BackgroundTransparency = 1
WeaponName.Font = Enum.Font.Code
WeaponName.Text = "UNARMED"
WeaponName.TextColor3 = Color3.fromRGB(255, 255, 255)
WeaponName.TextSize = 14
WeaponName.TextXAlignment = Enum.TextXAlignment.Left
WeaponName.TextTruncate = Enum.TextTruncate.AtEnd
WeaponName.Parent = MainFrame

-- Info Ammo & Tag
local AmmoLabel = Instance.new("TextLabel")
AmmoLabel.Size = UDim2.new(1, -62, 0, 18)
AmmoLabel.Position = UDim2.new(0, 56, 0, 28)
AmmoLabel.BackgroundTransparency = 1
AmmoLabel.Font = Enum.Font.Code
AmmoLabel.Text = "AMMO: INF // #CASPERLAB"
AmmoLabel.TextColor3 = Color3.fromRGB(235, 180, 40)
AmmoLabel.TextSize = 11
AmmoLabel.TextXAlignment = Enum.TextXAlignment.Left
AmmoLabel.Parent = MainFrame

-- Fungsi bantu untuk mencari nilai Ammo di dalam Tool (mendukung berbagai sistem senjata)
local function getAmmoText(tool)
    local ammoVal = tool:FindFirstChild("Ammo", true) 
        or tool:FindFirstChild("CurrentAmmo", true) 
        or tool:FindFirstChild("Clip", true)
        or tool:FindFirstChild("Mag", true)
    local maxVal = tool:FindFirstChild("MaxAmmo", true) 
        or tool:FindFirstChild("ReserveAmmo", true)
        or tool:FindFirstChild("StoredAmmo", true)

    if ammoVal and (ammoVal:IsA("IntValue") or ammoVal:IsA("NumberValue")) then
        if maxVal and (maxVal:IsA("IntValue") or maxVal:IsA("NumberValue")) then
            return string.format("AMMO: %03d / %03d", ammoVal.Value, maxVal.Value)
        end
        return string.format("AMMO: %03d", ammoVal.Value)
    end

    -- Cek Attribute jika game memakai sistem Attribute modern
    local attrAmmo = tool:GetAttribute("Ammo") or tool:GetAttribute("CurrentAmmo")
    if attrAmmo then
        return string.format("AMMO: %03d", tonumber(attrAmmo) or 0)
    end

    return "AMMO: INF"
end

-- Update Loop Real-Time
RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    local equippedTool = char and char:FindFirstChildOfClass("Tool")

    if equippedTool then
        WeaponName.Text = string.upper(equippedTool.Name)
        AmmoLabel.Text = getAmmoText(equippedTool)

        if equippedTool.TextureId and equippedTool.TextureId ~= "" then
            WeaponIcon.Image = equippedTool.TextureId
            WeaponIcon.Visible = true
            FistLabel.Visible = false
        else
            WeaponIcon.Visible = false
            FistLabel.Text = "WPN"
            FistLabel.Visible = true
        end
    else
        WeaponName.Text = "UNARMED"
        AmmoLabel.Text = "MELEE // READY"
        WeaponIcon.Visible = false
        FistLabel.Text = "FIST"
        FistLabel.Visible = true
    end
end)
