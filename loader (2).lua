-- ============================================
-- CLACK'S PRIVATE VERSION - KEY PROTECTED
-- Original: Steal-A-Brainrot by platinww
-- Modified by: cook45
-- ============================================

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- ============================================
-- KEY SYSTEM
-- ============================================

local VALID_KEYS = {
    ["CLACK-PREMIUM-2024"] = true,
    ["PREMIUM-SKIDS-001"] = true,
    ["COOK45-TESTKEY"] = true,
    -- Add more keys here
}

local function validateKey(key)
    return VALID_KEYS[key] == true
end

local function createKeyUI()
    local ScreenGui = Instance.new("ScreenGui")
    local Frame = Instance.new("Frame")
    local UICorner = Instance.new("UICorner")
    local TextBox = Instance.new("TextBox")
    local TextBoxCorner = Instance.new("UICorner")
    local SubmitButton = Instance.new("TextButton")
    local ButtonCorner = Instance.new("UICorner")
    local Title = Instance.new("TextLabel")
    local Subtitle = Instance.new("TextLabel")
    
    ScreenGui.Name = "ClackKeySystem"
    ScreenGui.Parent = game.CoreGui
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    Frame.Parent = ScreenGui
    Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.new(0.5, -175, 0.5, -125)
    Frame.Size = UDim2.new(0, 350, 0, 250)
    
    UICorner.CornerRadius = UDim.new(0, 12)
    UICorner.Parent = Frame
    
    Title.Parent = Frame
    Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0, 0, 0, 15)
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.Font = Enum.Font.GothamBold
    Title.Text = "🔐 CLACK'S KEY SYSTEM"
    Title.TextColor3 = Color3.fromRGB(255, 85, 85)
    Title.TextSize = 22
    
    Subtitle.Parent = Frame
    Subtitle.BackgroundTransparency = 1
    Subtitle.Position = UDim2.new(0, 0, 0, 50)
    Subtitle.Size = UDim2.new(1, 0, 0, 25)
    Subtitle.Font = Enum.Font.Gotham
    Subtitle.Text = "Steal-A-Brainrot Premium"
    Subtitle.TextColor3 = Color3.fromRGB(180, 180, 180)
    Subtitle.TextSize = 14
    
    TextBox.Parent = Frame
    TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    TextBox.BorderSizePixel = 0
    TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
    TextBox.Size = UDim2.new(0.8, 0, 0, 45)
    TextBox.Font = Enum.Font.Gotham
    TextBox.PlaceholderText = "Enter your key..."
    TextBox.Text = ""
    TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextBox.TextSize = 15
    TextBox.ClearTextOnFocus = false
    
    TextBoxCorner.CornerRadius = UDim.new(0, 8)
    TextBoxCorner.Parent = TextBox
    
    SubmitButton.Parent = Frame
    SubmitButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
    SubmitButton.BorderSizePixel = 0
    SubmitButton.Position = UDim2.new(0.1, 0, 0.7, 0)
    SubmitButton.Size = UDim2.new(0.8, 0, 0, 45)
    SubmitButton.Font = Enum.Font.GothamBold
    SubmitButton.Text = "VERIFY KEY"
    SubmitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    SubmitButton.TextSize = 16
    SubmitButton.AutoButtonColor = false
    
    ButtonCorner.CornerRadius = UDim.new(0, 8)
    ButtonCorner.Parent = SubmitButton
    
    local validated = false
    
    -- Hover effect
    SubmitButton.MouseEnter:Connect(function()
        SubmitButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
    end)
    
    SubmitButton.MouseLeave:Connect(function()
        SubmitButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
    end)
    
    SubmitButton.MouseButton1Click:Connect(function()
        local key = TextBox.Text
        
        if validateKey(key) then
            validated = true
            Title.Text = "✓ ACCESS GRANTED"
            Title.TextColor3 = Color3.fromRGB(85, 255, 85)
            Subtitle.Text = "Loading script..."
            SubmitButton.BackgroundColor3 = Color3.fromRGB(85, 255, 85)
            SubmitButton.Text = "✓ VERIFIED"
            wait(1.5)
            ScreenGui:Destroy()
        else
            Title.Text = "✗ INVALID KEY"
            Title.TextColor3 = Color3.fromRGB(255, 85, 85)
            Subtitle.Text = "Contact clack for a key"
            SubmitButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            TextBox.Text = ""
            wait(2)
            Title.Text = "🔐 CLACK'S KEY SYSTEM"
            Subtitle.Text = "Steal-A-Brainrot Premium"
            SubmitButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
        end
    end)
    
    -- Wait for validation
    repeat task.wait(0.1) until validated
    return true
end

-- Show key UI and wait for validation
if not createKeyUI() then
    LocalPlayer:Kick("Key validation failed")
    return
end

-- ============================================
-- ORIGINAL SCRIPT BELOW
-- ============================================

-- Set the global variable
getgenv().HIDEMUTATIONBAR = true

-- Load the original script
loadstring(game:HttpGet("https://raw.githubusercontent.com/platinww/CrustyMain/refs/heads/main/Steal-A-Brainrot/OGBlock.lua"))()
