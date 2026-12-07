--==================================================
-- AETHRA | SPECTRAL CONTROL
-- Roblox LocalScript
-- UI DEMO / VISUAL CONTROLS
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PG = Player:WaitForChild("PlayerGui")

local Old = PG:FindFirstChild("AETHRA")
if Old then Old:Destroy() end

local Theme = {
    Background = Color3.fromRGB(9, 12, 23),
    Panel = Color3.fromRGB(17, 22, 38),
    Card = Color3.fromRGB(19, 27, 44),
    Accent = Color3.fromRGB(75, 215, 255),
    Purple = Color3.fromRGB(145, 90, 255),
    White = Color3.fromRGB(230, 240, 255),
    Muted = Color3.fromRGB(115, 132, 160),
    Green = Color3.fromRGB(70, 220, 190)
}

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 10)
    }, obj)
end

local function Stroke(obj, color, thickness)
    Create("UIStroke", {
        Color = color or Theme.Accent,
        Thickness = thickness or 1,
        Transparency = 0.35
    }, obj)
end

local function Label(parent, text, size, pos, font, color)
    return Create("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextSize = size,
        Position = pos,
        Size = UDim2.new(1, 0, 0, 28),
        Font = font or Enum.Font.GothamMedium,
        TextColor3 = color or Theme.White,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local Gui = Create("ScreenGui", {
    Name = "AETHRA",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PG)

local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.new(0.92, 0, 0.80, 0),
    Position = UDim2.new(0.04, 0, 0.10, 0),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, Gui)

Corner(Main, 16)
Stroke(Main, Theme.Purple, 1.5)

local UIScale = Create("UIScale", {Scale = 1}, Main)

local Camera = workspace.CurrentCamera
local function Resize()
    local size = Camera.ViewportSize
    UIScale.Scale = math.clamp(size.X / 1050, 0.62, 1)
end

Resize()
Camera:GetPropertyChangedSignal("ViewportSize"):Connect(Resize)

-- DRAG WINDOW
local dragging = false
local dragStart, startPosition

local Top = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 55),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

local DragArea = Create("TextButton", {
    Size = UDim2.new(0.8, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false
}, Top)

DragArea.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- HEADER
Label(Top, "◆  AETHRA", 22, UDim2.fromOffset(18, 5),
    Enum.Font.GothamBold, Theme.White)

Label(Top, "S P E C T R A L   C O N T R O L",
    9, UDim2.fromOffset(22, 31),
    Enum.Font.GothamBold, Theme.Accent)

local Close = Create("TextButton", {
    Size = UDim2.fromOffset(35, 32),
    Position = UDim2.new(1, -45, 0, 11),
    BackgroundColor3 = Theme.Card,
    Text = "×",
    TextSize = 22,
    TextColor3 = Theme.White,
    Font = Enum.Font.GothamBold
}, Top)
Corner(Close, 8)

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- SIDEBAR
local Side = Create("Frame", {
    Size = UDim2.new(0, 155, 1, -55),
    Position = UDim2.fromOffset(0, 55),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

Label(Side, "MAIN MENU", 10, UDim2.fromOffset(15, 12),
    Enum.Font.GothamBold, Theme.Muted)

local Menu = Create("Frame", {
    Size = UDim2.new(1, -16, 0, 300),
    Position = UDim2.fromOffset(8, 38),
    BackgroundTransparency = 1
}, Side)

Create("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Menu)

-- CONTENT
local Content = Create("Frame", {
    Size = UDim2.new(1, -340, 1, -70),
    Position = UDim2.fromOffset(165, 65),
    BackgroundTransparency = 1
}, Main)

local PageTitle = Label(Content, "Dashboard", 19,
    UDim2.fromOffset(8, 0),
    Enum.Font.GothamBold, Theme.White)

local PageSubtitle = Label(Content, "Spectral control interface",
    10, UDim2.fromOffset(8, 27),
    Enum.Font.Gotham, Theme.Muted)

local Page = Create("Frame", {
    Size = UDim2.new(1, 0, 1, -65),
    Position = UDim2.fromOffset(0, 58),
    BackgroundTransparency = 1
}, Content)

-- CARD CREATOR
local function Card(parent, title, position, size)
    local card = Create("Frame", {
        Size = size or UDim2.new(1, -12, 0, 180),
        Position = position or UDim2.fromOffset(5, 0),
        BackgroundColor3 = Theme.Card,
        BorderSizePixel = 0
    }, parent)

    Corner(card, 12)
    Stroke(card, Color3.fromRGB(43, 61, 90), 1)

    Create("Frame", {
        Size = UDim2.fromOffset(4, 18),
        Position = UDim2.fromOffset(12, 13),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0
    }, card)

    Label(card, title, 13, UDim2.fromOffset(25, 8),
        Enum.Font.GothamBold, Theme.White)

    return card
end

-- TOGGLE
local function Toggle(parent, title, y, default)
    local row = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 38),
        Position = UDim2.fromOffset(10, y),
        BackgroundColor3 = Color3.fromRGB(24, 33, 52),
        BorderSizePixel = 0
    }, parent)
    Corner(row, 8)

    Label(row, title, 11, UDim2.fromOffset(10, 5),
        Enum.Font.Gotham, Theme.White)

    local state = default or false

    local button = Create("TextButton", {
        Size = UDim2.fromOffset(38, 19),
        Position = UDim2.new(1, -48, 0.5, -9),
        BackgroundColor3 = state and Theme.Accent or Theme.Muted,
        Text = "",
        AutoButtonColor = false
    }, row)
    Corner(button, 20)

    local dot = Create("Frame", {
        Size = UDim2.fromOffset(13, 13),
        Position = UDim2.new(0, state and 22 or 3, 0.5, -6),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0
    }, button)
    Corner(dot, 20)

    button.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(button, TweenInfo.new(0.18), {
            BackgroundColor3 = state and Theme.Accent or Theme.Muted
        }):Play()
        TweenService:Create(dot, TweenInfo.new(0.18), {
            Position = UDim2.new(0, state and 22 or 3, 0.5, -6)
        }):Play()
    end)

    return function()
        return state
    end
end

-- SLIDER
local function Slider(parent, title, y, min, max, default)
    Label(parent, title, 11, UDim2.fromOffset(12, y),
        Enum.Font.Gotham, Theme.White)

    local valueLabel = Label(parent, tostring(default),
        10, UDim2.new(1, -55, 0, y), Enum.Font.GothamBold, Theme.Accent)
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local bar = Create("TextButton", {
        Size = UDim2.new(1, -24, 0, 7),
        Position = UDim2.fromOffset(12, y + 27),
        BackgroundColor3 = Color3.fromRGB(42, 54, 76),
        Text = "",
        AutoButtonColor = false
    }, parent)
    Corner(bar, 10)

    local fill = Create("Frame", {
        Size = UDim2.new((default-min)/(max-min), 0, 1, 0),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0
    }, bar)
    Corner(fill, 10)

    local function Update(input)
        local percent = math.clamp(
            (input.Position.X - bar.AbsolutePosition.X) /
            bar.AbsoluteSize.X, 0, 1
        )
        local value = math.floor(min + (max-min)*percent)
        valueLabel.Text = tostring(value)
        TweenService:Create(fill, TweenInfo.new(0.1), {
            Size = UDim2.new(percent, 0, 1, 0)
        }):Play()
    end

    bar.MouseButton1Down:Connect(Update)
    bar.TouchTap:Connect(function(touchPositions)
        local p = touchPositions[1]
        if p then
            local percent = math.clamp(
                (p.X - bar.AbsolutePosition.X) /
                bar.AbsoluteSize.X, 0, 1
            )
            local value = math.floor(min + (max-min)*percent)
            valueLabel.Text = tostring(value)
            fill.Size = UDim2.new(percent, 0, 1, 0)
        end
    end)
end

-- DROPDOWN
local function Dropdown(parent, title, y, options)
    local current = 1
    local button = Create("TextButton", {
        Size = UDim2.new(1, -24, 0, 32),
        Position = UDim2.fromOffset(12, y),
        BackgroundColor3 = Color3.fromRGB(25, 36, 56),
        Text = title .. " : " .. options[current] .. "  ▼",
        TextSize = 10,
        TextColor3 = Theme.White,
        Font = Enum.Font.Gotham,
        AutoButtonColor = false
    }, parent)
    Corner(button, 8)

    button.MouseButton1Click:Connect(function()
        current = current % #options + 1
        button.Text = title .. " : " .. options[current] .. "  ▼"
    end)
end

-- PAGES
local Pages = {}

local function MakePage(name)
    local frame = Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Visible = false
    }, Page)
    Pages[name] = frame
    return frame
end

local Legit = MakePage("Legit")
local Visuals = MakePage("Visuals")
local Misc = MakePage("Misc")
local Settings = MakePage("Settings")

-- LEGIT PAGE (VISUAL DEMO)
local A = Card(Legit, "Aim Assistance", UDim2.fromOffset(5, 5),
    UDim2.new(1, -10, 0, 205))
Toggle(A, "Interface Assist Indicator", 38, true)
Toggle(A, "Show Status Indicator", 82, true)
Slider(A, "Display FOV", 150, 1, 100, 50)

local B = Card(Legit, "Behavior", UDim2.fromOffset(5, 220),
    UDim2.new(1, -10, 0, 155))
Toggle(B, "Show Notifications", 38, true)
Toggle(B, "Smooth Animations", 82, true)

-- VISUALS PAGE
local C = Card(Visuals, "Visual Settings", UDim2.fromOffset(5, 5),
    UDim2.new(1, -10, 0, 200))
Toggle(C, "Glow Effect", 38, true)
Toggle(C, "Interface Particles", 82, false)
Dropdown(C, "Theme", 135, {"AETHRA", "Cyber Blue", "Purple"})

-- MISC PAGE
local D = Card(Misc, "General Tools", UDim2.fromOffset(5, 5),
    UDim2.new(1, -10, 0, 180))
Toggle(D, "Show FPS Display", 38, true)
Toggle(D, "Show Clock", 82, true)
Toggle(D, "Compact Mode", 126, false)

-- SETTINGS PAGE
local E = Card(Settings, "Configuration", UDim2.fromOffset(5, 5),
    UDim2.new(1, -10, 0, 180))
Toggle(E, "Save UI State", 38, true)
Toggle(E, "Sound Effects", 82, false)

local reset = Create("TextButton", {
    Size = UDim2.new(1, -24, 0, 32),
    Position = UDim2.fromOffset(12, 128),
    BackgroundColor3 = Theme.Purple,
    Text = "RESET INTERFACE",
    TextColor3 = Theme.White,
    TextSize = 10,
    Font = Enum.Font.GothamBold
}, E)
Corner(reset, 8)

reset.MouseButton1Click:Connect(function()
    Main.Position = UDim2.new(0.04, 0, 0.10, 0)
end)

-- SIDEBAR BUTTONS
local function AddMenu(name, icon, page)
    local btn = Create("TextButton", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = Theme.Card,
        Text = "  " .. icon .. "   " .. name,
        TextColor3 = Theme.Muted,
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    }, Menu)
    Corner(btn, 8)

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do
            p.Visible = false
        end
        for _, v in ipairs(Menu:GetChildren()) do
            if v:IsA("TextButton") then
                v.BackgroundColor3 = Theme.Card
                v.TextColor3 = Theme.Muted
            end
        end
        page.Visible = true
        btn.BackgroundColor3 = Color3.fromRGB(32, 58, 83)
        btn.TextColor3 = Theme.Accent
        PageTitle.Text = name
        PageSubtitle.Text = "AETHRA / " .. string.upper(name)
    end)
end

AddMenu("Legit", "◈", Legit)
AddMenu("Visuals", "◉", Visuals)
AddMenu("Misc", "⚙", Misc)
AddMenu("Settings", "⌘", Settings)
Legit.Visible = true

-- LIVE PREVIEW
local Preview = Create("Frame", {
    Size = UDim2.new(0, 165, 1, -70),
    Position = UDim2.new(1, -175, 0, 65),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)
Corner(Preview, 12)
Stroke(Preview, Theme.Purple, 1)

Label(Preview, "● LIVE PREVIEW", 10,
    UDim2.fromOffset(12, 12),
    Enum.Font.GothamBold, Theme.Accent)

local Avatar = Create("ViewportFrame", {
    Size = UDim2.new(1, -16, 1, -60),
    Position = UDim2.fromOffset(8, 45),
    BackgroundColor3 = Color3.fromRGB(12, 22, 40),
    BorderSizePixel = 0
}, Preview)
Corner(Avatar, 10)

Label(Preview, "AETHRA SYSTEM", 9,
    UDim2.new(0, 12, 1, -27),
    Enum.Font.GothamBold, Theme.Muted)

-- FOOTER
Label(Side, "●  ONLINE  |  FREE",
    9, UDim2.new(0, 13, 1, -35),
    Enum.Font.GothamBold, Theme.Green)

-- OPEN ANIMATION
Main.Size = UDim2.new(0, 0, 0.80, 0)
TweenService:Create(Main, TweenInfo.new(
    0.55,
    Enum.EasingStyle.Quint,
    Enum.EasingDirection.Out
), {
    Size = UDim2.new(0.92, 0, 0.80, 0)
}):Play()

print("AETHRA SPECTRAL CONTROL LOADED")
