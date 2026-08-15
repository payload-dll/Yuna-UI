-- // Remade by NG/Cooler

local Library = {
    Version = "2.1.0",
    Flags = {},
    Windows = {},
    Connections = {},
}

-- // Services

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

-- // Variables
local LocalPlayer = Players.LocalPlayer

-- // Theme

Library.Theme = {
    Background = Color3.new(0.074510, 0.074510, 0.098039),
    Panel = Color3.new(0.090196, 0.090196, 0.117647),
    PanelDark = Color3.new(0.070588, 0.070588, 0.094118),
    Control = Color3.new(0.101961, 0.098039, 0.141176),
    ControlAlt = Color3.new(0.129412, 0.125490, 0.152941),
    ConfigBG = Color3.new(0.094118, 0.094118, 0.121569),
    DropSelected = Color3.new(0.133333, 0.125490, 0.184314),
    InputBG = Color3.new(0.058824, 0.058824, 0.078431),
    PickerBG = Color3.new(0.141176, 0.137255, 0.164706),
    Overlay = Color3.new(0.043137, 0.043137, 0.058824),
    SwitchBG = Color3.new(0.098039, 0.101961, 0.160784),
    Accent = Color3.new(0.325490, 0.329412, 0.756863),
    Title = Color3.new(0.756863, 0.756863, 0.756863),
    TextBright = Color3.new(0.854902, 0.850980, 0.878431),
    TextSoft = Color3.new(0.800000, 0.800000, 0.800000),
    ValueText = Color3.new(0.819608, 0.819608, 0.823529),
    Inactive = Color3.new(0.317647, 0.317647, 0.400000),
    Ghost = Color3.new(0.168627, 0.168627, 0.247059),
    DimIcon = Color3.new(0.223529, 0.223529, 0.298039),
    GrayIcon = Color3.new(0.478431, 0.478431, 0.490196),
    Warning = Color3.new(0.835294, 0.458824, 0.447059),
    HexText = Color3.new(0.972549, 0.992157, 1.000000),
    HexTitle = Color3.new(0.537255, 0.549020, 0.552941),
    RGBName = Color3.new(0.301961, 0.305882, 0.309804),
    RGBValue = Color3.new(0.650980, 0.666667, 0.670588),
    SearchText = Color3.new(0.776471, 0.776471, 0.776471),
    InputText = Color3.new(0.756863, 0.756863, 0.756863),
    ArrowWhite = Color3.new(0.996078, 0.996078, 0.996078),
    DotWhite = Color3.new(0.972549, 0.972549, 0.972549),
}

Library.Icons = {
    Circle = "rbxassetid://15662114094",
    Warning = "rbxassetid://18576886056",
    Plus = "rbxassetid://11729452038",
    Minus = "rbxassetid://15396333997",
    Arrow = "rbxassetid://127928339372741",
    Lock = "rbxassetid://17783082088",
    Gear = "rbxassetid://17824369869",
    BarSlice = "rbxassetid://16027083525",
    Wheel = "rbxassetid://2849458409",
    PickerDot = "rbxassetid://82426141252162",
    Swap = "rbxassetid://71863446045703",
    Search = "rbxassetid://6031154871",
    Resize = "rbxassetid://92806672720917",
    InputPen = "rbxassetid://6034941708",
    Logo = "rbxassetid://70511431731090",
    TabIcon = "rbxassetid://13884146948",
    Save = "rbxassetid://6034457087",
    Home = "rbxassetid://6026568227",
}

local Theme = Library.Theme
local Icons = Library.Icons

-- // Fonts

local function MakeFont(Weight)
    local Success, Result = pcall(function()
        return Font.new("rbxassetid://12187364147", Weight, Enum.FontStyle.Normal)
    end)
    if Success and Result then
        return Result
    end
    return Font.new("rbxasset://fonts/families/GothamSSm.json", Weight, Enum.FontStyle.Normal)
end

local RegularFont = MakeFont(Enum.FontWeight.Regular)
local MediumFont = MakeFont(Enum.FontWeight.Medium)
local SemiBoldFont = MakeFont(Enum.FontWeight.SemiBold)
local BoldFont = MakeFont(Enum.FontWeight.Bold)

-- // Utilities

local function Create(ClassName, Properties, Children)
    local Object = Instance.new(ClassName)
    if Properties then
        for PropertyName, PropertyValue in pairs(Properties) do
            if PropertyName ~= "Parent" then
                local Success, Message = pcall(function()
                    Object[PropertyName] = PropertyValue
                end)
                if not Success then
                    warn("[Yuna] " .. ClassName .. "." .. tostring(PropertyName) .. ": " .. tostring(Message))
                end
            end
        end
    end
    if Children then
        for Index = 1, #Children do
            Children[Index].Parent = Object
        end
    end
    if Properties and Properties.Parent then
        Object.Parent = Properties.Parent
    end
    return Object
end

local function Corner(Parent, Scale, Offset)
    return Create("UICorner", { CornerRadius = UDim.new(Scale, Offset), Parent = Parent })
end

local function Aspect(Parent, Ratio)
    return Create("UIAspectRatioConstraint", { AspectRatio = Ratio, Parent = Parent })
end

local function Stroke(Parent, Color, Thickness, Transparency)
    return Create("UIStroke", {
        Color = Color,
        Thickness = Thickness or 1,
        Transparency = Transparency or 0,
        Parent = Parent,
    })
end

local function Tween(Object, Length, Goal, Style)
    local Animation = TweenService:Create(
        Object,
        TweenInfo.new(Length or 0.18, Style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        Goal
    )
    Animation:Play()
    return Animation
end

local function Hook(Signal, Callback)
    local Connection = Signal:Connect(Callback)
    table.insert(Library.Connections, Connection)
    return Connection
end

local function Snap(Value, Step)
    if Step and Step > 0 then
        Value = math.floor(Value / Step + 0.5) * Step
        local Decimals = math.max(0, math.ceil(-math.log10(Step) - 1e-9))
        local Factor = 10 ^ Decimals
        Value = math.floor(Value * Factor + 0.5) / Factor
    end
    return Value
end

local KeyAliases = {
    LeftControl = "LCtrl", RightControl = "RCtrl",
    LeftShift = "LShift", RightShift = "RShift",
    LeftAlt = "LAlt", RightAlt = "RAlt",
}

local function GetKeyName(KeyCode)
    if not KeyCode then
        return "None"
    end
    return KeyAliases[KeyCode.Name] or KeyCode.Name
end

local function ColorToHex(Color)
    return string.format("#%02X%02X%02X",
        math.floor(Color.R * 255 + 0.5),
        math.floor(Color.G * 255 + 0.5),
        math.floor(Color.B * 255 + 0.5))
end

local function HexToColor(Hex)
    Hex = tostring(Hex):gsub("#", ""):gsub("%s", "")
    if #Hex ~= 6 then
        return nil
    end
    local Red = tonumber(Hex:sub(1, 2), 16)
    local Green = tonumber(Hex:sub(3, 4), 16)
    local Blue = tonumber(Hex:sub(5, 6), 16)
    if Red and Green and Blue then
        return Color3.fromRGB(Red, Green, Blue)
    end
    return nil
end

local function CallSafe(Callback, ...)
    if type(Callback) == "function" then
        local Success, Message = pcall(Callback, ...)
        if not Success then
            warn("[Yuna] callback error: " .. tostring(Message))
        end
    end
end

-- // Root

local function GetGuiParent()
    local Success, Hidden = pcall(function()
        if type(gethui) == "function" then
            return gethui()
        end
        return nil
    end)
    if Success and typeof(Hidden) == "Instance" then
        return Hidden
    end

    local CoreSuccess, CoreGui = pcall(function()
        local Service = game:GetService("CoreGui")
        local Probe = Instance.new("Folder")
        Probe.Parent = Service
        Probe:Destroy()
        return Service
    end)
    if CoreSuccess and CoreGui then
        return CoreGui
    end

    return LocalPlayer:WaitForChild("PlayerGui")
end

local ScreenGui = Create("ScreenGui", {
    Name = "yunauiiiii",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    SafeAreaCompatibility = Enum.SafeAreaCompatibility.FullscreenExtension,
    ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
})
ScreenGui.Parent = GetGuiParent()
Library.Root = ScreenGui

-- // Notifications

local NotificationHolder = Create("Frame", {
    Name = "Notifications",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -16, 0, 16),
    Size = UDim2.new(0, 280, 1, -32),
    BackgroundTransparency = 1,
    ZIndex = 900,
    Parent = ScreenGui,
}, {
    Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8),
    }),
})

function Library:Notify(Options)
    Options = Options or {}
    local Title = Options.Title or "Notification"
    local Content = Options.Content or ""
    local Duration = Options.Duration or 4

    local Note = Create("Frame", {
        BackgroundColor3 = Theme.Panel,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        ZIndex = 901,
        Parent = NotificationHolder,
    })
    Corner(Note, 0, 6)
    local NoteStroke = Stroke(Note, Theme.ControlAlt, 1, 1)

    local AccentBar = Create("Frame", {
        BackgroundColor3 = Theme.Accent,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 3, 1, -12),
        Position = UDim2.new(0, 6, 0, 6),
        ZIndex = 902,
        Parent = Note,
    })
    Corner(AccentBar, 1, 0)

    local TextHolder = Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 18, 0, 0),
        Size = UDim2.new(1, -26, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = 902,
        Parent = Note,
    })
    Create("UIPadding", {
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 10),
        Parent = TextHolder,
    })
    Create("UIListLayout", {
        Padding = UDim.new(0, 3),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = TextHolder,
    })

    local TitleLabel = Create("TextLabel", {
        BackgroundTransparency = 1,
        FontFace = SemiBoldFont,
        Text = Title,
        TextColor3 = Theme.TextBright,
        TextTransparency = 1,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 0, 16),
        ZIndex = 903,
        Parent = TextHolder,
    })

    local ContentLabel
    if Content ~= "" then
        ContentLabel = Create("TextLabel", {
            BackgroundTransparency = 1,
            FontFace = MediumFont,
            Text = Content,
            TextColor3 = Theme.TextSoft,
            TextTransparency = 1,
            TextSize = 13,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = 903,
            Parent = TextHolder,
        })
    end

    Tween(Note, 0.25, { BackgroundTransparency = 0 })
    Tween(NoteStroke, 0.25, { Transparency = 0.4 })
    Tween(AccentBar, 0.25, { BackgroundTransparency = 0 })
    Tween(TitleLabel, 0.25, { TextTransparency = 0 })
    if ContentLabel then
        Tween(ContentLabel, 0.25, { TextTransparency = 0 })
    end

    task.spawn(function()
        task.wait(Duration)
        if Note.Parent then
            Tween(Note, 0.25, { BackgroundTransparency = 1 })
            Tween(NoteStroke, 0.25, { Transparency = 1 })
            Tween(AccentBar, 0.25, { BackgroundTransparency = 1 })
            Tween(TitleLabel, 0.25, { TextTransparency = 1 })
            if ContentLabel then
                Tween(ContentLabel, 0.25, { TextTransparency = 1 })
            end
            task.wait(0.3)
            Note:Destroy()
        end
    end)
    return Note
end

-- // File System

local FileSupport = {
    CanWrite = (type(writefile) == "function") and (type(readfile) == "function"),
    HasFolders = (type(isfolder) == "function") and (type(makefolder) == "function"),
    HasList = (type(listfiles) == "function"),
}

local function EnsureFolder(Path)
    if FileSupport.HasFolders then
        local Success, Exists = pcall(isfolder, Path)
        if Success and not Exists then
            pcall(makefolder, Path)
        end
    end
end

-- // Window

local Window = {}
Window.__index = Window

local Category = {}
Category.__index = Category

local Tab = {}
Tab.__index = Tab

local Section = {}
Section.__index = Section

function Library:CreateWindow(Options)
    Options = Options or {}
    local NewWindow = setmetatable({}, Window)

    NewWindow.Title = Options.Title or "yuna"
    NewWindow.ToggleKey = Options.ToggleKey or Enum.KeyCode.RightShift
    NewWindow.Categories = {}
    NewWindow.ActiveCategory = nil
    NewWindow.ActiveTab = nil
    NewWindow.SearchIndex = {}
    NewWindow.Open = true
    NewWindow.RowOrder = 999

    if Options.Accent then
        Theme.Accent = Options.Accent
    end

    -- // Scale + Main Frame
    NewWindow.Scale = Create("UIScale", { Scale = Options.Scale or 1, Parent = ScreenGui })

    local MainFrame = Create("Frame", {
        Name = "UI",
        BackgroundColor3 = Theme.Background,
        Position = UDim2.new(0.05, 10, 0.208, 2),
        Size = UDim2.new(0, 844, 0, 460),
        Active = true,
        Parent = ScreenGui,
    })
    Aspect(MainFrame, 1.624)
    Corner(MainFrame, 0.02, 0)
    NewWindow.Frame = MainFrame

    -- // Resize Grip
    local GripHolder = Create("Frame", {
        Name = "Frame",
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 0, 1, 0),
        Size = UDim2.new(0, 22, 0, 22),
        BackgroundTransparency = 1,
        ZIndex = 100,
        Parent = MainFrame,
    })
    local ResizeGrip = Create("ImageButton", {
        Name = "ResizeHandle",
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 0, 1, 0),
        Size = UDim2.new(0, 22, 0, 22),
        BackgroundTransparency = 1,
        Image = Icons.Resize,
        ImageColor3 = Theme.Ghost,
        ImageTransparency = 0.1,
        ZIndex = 200,
        Parent = GripHolder,
    })
    Corner(ResizeGrip, 0, 4)

    -- // Drag + Scale Resize
    do
        local Dragging = false
        local DragStart, StartPosition
        local Resizing = false
        local ResizeStart, StartScale

        Hook(MainFrame.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1
            or Input.UserInputType == Enum.UserInputType.Touch then
                Dragging = true
                DragStart = Input.Position
                StartPosition = MainFrame.Position
            end
        end)
        Hook(ResizeGrip.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1
            or Input.UserInputType == Enum.UserInputType.Touch then
                Resizing = true
                Dragging = false
                ResizeStart = Input.Position
                StartScale = NewWindow.Scale.Scale
            end
        end)
        Hook(UserInputService.InputChanged, function(Input)
            if Input.UserInputType ~= Enum.UserInputType.MouseMovement
            and Input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
            if Resizing then
                local Delta = Input.Position - ResizeStart
                local Factor = 1 + (Delta.X + Delta.Y) / 900
                NewWindow.Scale.Scale = math.clamp(StartScale * Factor, 0.6, 1.6)
            elseif Dragging then
                local Delta = Input.Position - DragStart
                MainFrame.Position = UDim2.new(
                    StartPosition.X.Scale, StartPosition.X.Offset + Delta.X / NewWindow.Scale.Scale,
                    StartPosition.Y.Scale, StartPosition.Y.Offset + Delta.Y / NewWindow.Scale.Scale)
            end
        end)
        Hook(UserInputService.InputEnded, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1
            or Input.UserInputType == Enum.UserInputType.Touch then
                Dragging = false
                Resizing = false
            end
        end)
    end

    -- // Icon Rail
    local Rail = Create("Frame", {
        Name = "Tabs",
        BackgroundTransparency = 1,
        Size = UDim2.new(0.08, 0, 1, 0),
        Parent = MainFrame,
    })

    local Logo = Create("Frame", {
        Name = "Logo",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0.018, 0),
        Size = UDim2.new(0.75, 0, 0.098, 0),
        BackgroundTransparency = 1,
        Parent = Rail,
    })
    Aspect(Logo, 1)
    Corner(Logo, 0.2, 0)
    Stroke(Logo, Theme.ControlAlt, 1)
    local LogoInner = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0.8, 0, 0.8, 0),
        BackgroundColor3 = Theme.Accent,
        BackgroundTransparency = 0.7,
        Image = "",
        Parent = Logo,
    })
    Aspect(LogoInner, 1)
    Corner(LogoInner, 0.15, 0)
    local LogoImage = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0.9, 0, 0.9, 0),
        BackgroundTransparency = 1,
        Image = Options.Logo or Icons.Logo,
        Parent = LogoInner,
    })
    Aspect(LogoImage, 1)
    Corner(LogoImage, 0.15, 0)

    local function BuildRailPill(PillAnchor, PillPosition, PillAlign)
        local Pill = Create("Frame", {
            Name = "Tabs",
            AnchorPoint = PillAnchor,
            Position = PillPosition,
            Size = UDim2.new(0, 44, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Parent = Rail,
        })
        Corner(Pill, 0.2, 0)
        Stroke(Pill, Theme.ControlAlt, 1)
        Create("UIPadding", {
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 5),
            Parent = Pill,
        })
        Create("UIListLayout", {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5),
            VerticalAlignment = PillAlign,
            Parent = Pill,
        })
        return Pill
    end

    NewWindow.RailPill = BuildRailPill(Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0.135, 0))
    local BottomPill = BuildRailPill(Vector2.new(0.5, 1), UDim2.new(0.5, 0, 0.983, 0), Enum.VerticalAlignment.Bottom)

    local function BuildRailButton(Parent, IconId, Order)
        local Button = Create("ImageButton", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Theme.Accent,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 34, 0, 34),
            AutoButtonColor = false,
            Image = "",
            LayoutOrder = Order or 0,
            Parent = Parent,
        })
        Aspect(Button, 1)
        Corner(Button, 0.15, 0)
        local ButtonIcon = Create("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0.6, 0, 0.6, 0),
            BackgroundTransparency = 1,
            Image = IconId,
            ImageColor3 = Theme.Inactive,
            Parent = Button,
        })
        Aspect(ButtonIcon, 1)
        Corner(ButtonIcon, 0.15, 0)
        return Button, ButtonIcon
    end
    NewWindow.BuildRailButton = BuildRailButton

    local SearchButton, SearchButtonIcon = BuildRailButton(BottomPill, Icons.Search, 0)
    local GearButton, GearButtonIcon = BuildRailButton(BottomPill, Icons.Gear, 1)

    -- // Inner Tab Panel
    local InnerTabs = Create("Frame", {
        Name = "InnerTabs",
        BackgroundTransparency = 1,
        Position = UDim2.new(0.083, 0, 0, 0),
        Size = UDim2.new(0.236, 0, 1, 0),
        Parent = MainFrame,
    })

    local TabsBG = Create("Frame", {
        Name = "TabsBG",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0.02, 0),
        Size = UDim2.new(0.99, 0, 0.717, 0),
        BackgroundColor3 = Theme.Panel,
        ClipsDescendants = true,
        Parent = InnerTabs,
    })
    Corner(TabsBG, 0.04, 0)
    NewWindow.TabsBG = TabsBG

    local CollapseArrow = Create("ImageButton", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.95, 0),
        Size = UDim2.new(0.102, 0, 0.054, 0),
        BackgroundTransparency = 1,
        Image = Icons.Arrow,
        ImageColor3 = Theme.Inactive,
        ZIndex = 5,
        Parent = TabsBG,
    })
    Aspect(CollapseArrow, 1)

    local Collapsed = false
    Hook(CollapseArrow.MouseButton1Click, function()
        Collapsed = not Collapsed
        Tween(CollapseArrow, 0.2, {
            Rotation = Collapsed and 180 or 0,
            ImageColor3 = Collapsed and Theme.Accent or Theme.Inactive,
        })
        Tween(TabsBG, 0.25, {
            Size = Collapsed and UDim2.new(0.99, 0, 0.14, 0) or UDim2.new(0.99, 0, 0.717, 0),
        })
        -- // Keep the arrow reachable while collapsed
        Tween(CollapseArrow, 0.2, {
            Position = Collapsed and UDim2.new(0.5, 0, 0.78, 0) or UDim2.new(0.5, 0, 0.95, 0),
            Size = Collapsed and UDim2.new(0.102, 0, 0.28, 0) or UDim2.new(0.102, 0, 0.054, 0),
        })
    end)

    -- // Bottom Button Grid
    local BottomButtons = Create("Frame", {
        Name = "BottomButtons",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 0.987, 0),
        Size = UDim2.new(0, 174, 0, 106),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Parent = InnerTabs,
    })
    local GridContainer = Create("Frame", {
        Name = "Container",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(0, 174, 0, 106),
        BackgroundColor3 = Theme.Panel,
        Parent = BottomButtons,
    })
    Corner(GridContainer, 0, 8)
    Create("UIGridLayout", {
        CellPadding = UDim2.new(0.05, 0, 0.05, 0),
        CellSize = UDim2.new(0.436, 0, 0.413, 0),
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = GridContainer,
    })

    local function BuildGridButton(IconId, Order, Callback)
        local Button = Create("ImageButton", {
            BackgroundColor3 = Theme.PanelDark,
            AutoButtonColor = false,
            Image = "",
            LayoutOrder = Order,
            Parent = GridContainer,
        })
        Corner(Button, 0.15, 0)
        local ButtonIcon = Create("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0.4, 0, 0.4, 0),
            BackgroundTransparency = 1,
            Image = IconId,
            ImageColor3 = Theme.Inactive,
            ScaleType = Enum.ScaleType.Slice,
            SliceScale = 0.6,
            Parent = Button,
        })
        Aspect(ButtonIcon, 1)
        Hook(Button.MouseEnter, function()
            Tween(ButtonIcon, 0.15, { ImageColor3 = Theme.Accent })
        end)
        Hook(Button.MouseLeave, function()
            Tween(ButtonIcon, 0.15, { ImageColor3 = Theme.Inactive })
        end)
        Hook(Button.MouseButton1Click, function()
            CallSafe(Callback)
        end)
        return Button
    end
    BuildGridButton(Icons.Save, 0, function()
        Library:SaveConfig(NewWindow.ConfigName or "default")
    end)
    BuildGridButton(Icons.Home, 1, function()
        Library:LoadConfig(NewWindow.ConfigName or "default")
    end)
    BuildGridButton(Icons.Warning, 2, function()
        Library:Destroy()
    end)
    BuildGridButton(Icons.Gear, 3, function()
        if NewWindow.SettingsCategory then
            NewWindow:SelectCategory(NewWindow.SettingsCategory)
        end
    end)

    -- // Content Column
    local Content = Create("Frame", {
        Name = "Main",
        BackgroundTransparency = 1,
        Position = UDim2.new(0.319, 0, 0, 0),
        Size = UDim2.new(0.681, 0, 1, 0),
        Parent = MainFrame,
    })
    NewWindow.Content = Content

    -- // Search Overlay
    local SearchUI = Create("Frame", {
        Name = "SearchUI",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Theme.Overlay,
        BackgroundTransparency = 0.25,
        Visible = false,
        ZIndex = 800,
        Parent = MainFrame,
    })
    Corner(SearchUI, 0, 6)
    local SearchDismiss = Create("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "",
        ZIndex = 800,
        Parent = SearchUI,
    })

    local SearchContainer = Create("Frame", {
        Name = "SearchContainer",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0.685, 0, 0.685, 0),
        BackgroundColor3 = Theme.Panel,
        Active = true,
        ZIndex = 801,
        Parent = SearchUI,
    })
    Corner(SearchContainer, 0, 6)

    local InputBar = Create("Frame", {
        Name = "InputBar",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.086, 0),
        Size = UDim2.new(0.97, 0, 0.132, 0),
        BackgroundColor3 = Color3.new(0.078431, 0.074510, 0.101961),
        ZIndex = 802,
        Parent = SearchContainer,
    })
    Corner(InputBar, 0, 6)

    local SearchInput = Create("TextBox", {
        Name = "SearchInputBox",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.425, 0, 0.5, 0),
        Size = UDim2.new(0.85, 0, 0.45, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = "",
        TextColor3 = Theme.SearchText,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = 803,
        Parent = InputBar,
    }, { Create("UIPadding", { PaddingLeft = UDim.new(0.05, 0) }) })

    local SearchPlaceholder = Create("TextLabel", {
        Name = "PlaceholderLabel",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.425, 0, 0.5, 0),
        Size = UDim2.new(0.85, 0, 0.45, 0),
        BackgroundTransparency = 1,
        FontFace = RegularFont,
        Text = "Search",
        TextColor3 = Theme.Ghost,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 802,
        Parent = InputBar,
    }, { Create("UIPadding", { PaddingLeft = UDim.new(0.05, 0) }) })

    local SearchIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.96, 0, 0.45, 0),
        Size = UDim2.new(0.035, 0, 0.46, 0),
        BackgroundTransparency = 1,
        Image = Icons.Search,
        ImageColor3 = Theme.Accent,
        ScaleType = Enum.ScaleType.Slice,
        SliceScale = 0.6,
        ZIndex = 803,
        Parent = InputBar,
    })
    Aspect(SearchIcon, 1)

    local ResultsHolder = Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.573, 0),
        Size = UDim2.new(0.97, 0, 0.814, 0),
        BackgroundColor3 = Color3.new(0.078431, 0.074510, 0.101961),
        ZIndex = 802,
        Parent = SearchContainer,
    })
    Corner(ResultsHolder, 0, 6)

    local ResultsList = Create("ScrollingFrame", {
        Name = "ListContainer",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 10,
        ScrollBarImageColor3 = Theme.Accent,
        ZIndex = 803,
        Parent = ResultsHolder,
    })
    Create("UIListLayout", {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
        Parent = ResultsList,
    })
    Create("UIPadding", {
        PaddingTop = UDim.new(0, 6),
        PaddingBottom = UDim.new(0, 6),
        Parent = ResultsList,
    })

    NewWindow.SearchUI = SearchUI
    NewWindow.SearchInput = SearchInput
    NewWindow.ResultsList = ResultsList

    local function SetSearchOpen(State)
        SearchUI.Visible = State
        Tween(SearchButtonIcon, 0.15, { ImageColor3 = State and Theme.Accent or Theme.Inactive })
        if State then
            SearchInput.Text = ""
            NewWindow:RefreshSearch("")
            SearchInput:CaptureFocus()
        end
    end
    NewWindow.SetSearchOpen = SetSearchOpen

    Hook(SearchButton.MouseButton1Click, function()
        SetSearchOpen(not SearchUI.Visible)
    end)
    Hook(SearchDismiss.MouseButton1Click, function()
        SetSearchOpen(false)
    end)
    Hook(SearchInput:GetPropertyChangedSignal("Text"), function()
        SearchPlaceholder.Visible = (SearchInput.Text == "")
        NewWindow:RefreshSearch(SearchInput.Text)
    end)

    Hook(GearButton.MouseButton1Click, function()
        if NewWindow.SettingsCategory then
            NewWindow:SelectCategory(NewWindow.SettingsCategory)
            Tween(GearButtonIcon, 0.15, { ImageColor3 = Theme.Accent })
            task.delay(0.4, function()
                Tween(GearButtonIcon, 0.3, { ImageColor3 = Theme.Inactive })
            end)
        end
    end)

    -- // Toggle Keybind
    Hook(UserInputService.InputBegan, function(Input, Processed)
        if Processed then
            return
        end
        if Input.KeyCode == NewWindow.ToggleKey then
            NewWindow:Toggle()
        end
    end)

    table.insert(Library.Windows, NewWindow)
    return NewWindow
end

function Window:Toggle(State)
    if State == nil then
        State = not self.Open
    end
    self.Open = State
    self.Frame.Visible = State
end

function Window:SetToggleKey(KeyCode)
    self.ToggleKey = KeyCode
end

function Window:Destroy()
    self.Frame:Destroy()
    for Index = 1, #Library.Windows do
        if Library.Windows[Index] == self then
            table.remove(Library.Windows, Index)
            break
        end
    end
end

-- // Search Results

function Window:RefreshSearch(Query)
    Query = string.lower(Query or "")
    local OldResults = self.ResultsList:GetChildren()
    for Index = 1, #OldResults do
        if OldResults[Index]:IsA("ImageButton") then
            OldResults[Index]:Destroy()
        end
    end

    local Shown = 0
    for Index = 1, #self.SearchIndex do
        local Entry = self.SearchIndex[Index]
        if Shown >= 40 then
            break
        end
        if Query == "" or string.find(string.lower(Entry.Title), Query, 1, true) then
            Shown = Shown + 1
            local EntryTab = Entry.Section.Tab
            local ResultButton = Create("ImageButton", {
                BackgroundColor3 = Color3.new(0.113725, 0.109804, 0.149020),
                BackgroundTransparency = 1,
                Size = UDim2.new(0.97, 0, 0, 34),
                AutoButtonColor = false,
                Image = "",
                LayoutOrder = Shown,
                ZIndex = 804,
                Parent = self.ResultsList,
            })
            Corner(ResultButton, 0.15, 0)
            Create("TextLabel", {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0.03, 0, 0.5, 0),
                Size = UDim2.new(0.6, 0, 0.5, 0),
                BackgroundTransparency = 1,
                FontFace = MediumFont,
                Text = Entry.Title,
                TextColor3 = Theme.Title,
                TextScaled = true,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 805,
                Parent = ResultButton,
            })
            Create("TextLabel", {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(0.97, 0, 0.5, 0),
                Size = UDim2.new(0.33, 0, 0.42, 0),
                BackgroundTransparency = 1,
                FontFace = MediumFont,
                Text = EntryTab.Category.Name .. " / " .. EntryTab.Name,
                TextColor3 = Theme.Inactive,
                TextScaled = true,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Right,
                ZIndex = 805,
                Parent = ResultButton,
            })
            Hook(ResultButton.MouseEnter, function()
                Tween(ResultButton, 0.12, { BackgroundTransparency = 0 })
            end)
            Hook(ResultButton.MouseLeave, function()
                Tween(ResultButton, 0.12, { BackgroundTransparency = 1 })
            end)
            Hook(ResultButton.MouseButton1Click, function()
                self.SetSearchOpen(false)
                self:SelectCategory(EntryTab.Category)
                self:SelectTab(EntryTab)
            end)
        end
    end
end

function Window:RegisterSearch(Title, Row, ParentSection)
    table.insert(self.SearchIndex, { Title = Title or "", Row = Row, Section = ParentSection })
end

-- // Categories

function Window:CreateCategory(Options)
    Options = Options or {}
    local NewCategory = setmetatable({}, Category)
    NewCategory.Window = self
    NewCategory.Name = Options.Name or "Category"
    NewCategory.Tabs = {}
    NewCategory.ActiveTab = nil

    if not Options.NoButton then
        local Button, ButtonIcon = self.BuildRailButton(self.RailPill, Options.Icon or Icons.TabIcon, #self.Categories)
        NewCategory.Button = Button
        NewCategory.IconLabel = ButtonIcon
        Hook(Button.MouseButton1Click, function()
            self:SelectCategory(NewCategory)
        end)
        Hook(Button.MouseEnter, function()
            if self.ActiveCategory ~= NewCategory then
                Tween(Button, 0.15, { BackgroundTransparency = 0.9 })
            end
        end)
        Hook(Button.MouseLeave, function()
            if self.ActiveCategory ~= NewCategory then
                Tween(Button, 0.15, { BackgroundTransparency = 1 })
            end
        end)
    end

    local Container = Create("ScrollingFrame", {
        Name = "Container",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Theme.Accent,
        Visible = false,
        Parent = self.TabsBG,
    })
    Create("UIListLayout", {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 6),
        Parent = Container,
    })
    Create("UIPadding", { PaddingTop = UDim.new(0, 15), Parent = Container })

    local HeadingRow = Create("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 174, 0, 21),
        LayoutOrder = 0,
        Parent = Container,
    })
    Create("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.41, 0),
        Size = UDim2.new(0.999, 0, 0.821, 0),
        BackgroundTransparency = 1,
        FontFace = SemiBoldFont,
        Text = NewCategory.Name,
        TextColor3 = Theme.Inactive,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = HeadingRow,
    }, { Create("UIPadding", { PaddingLeft = UDim.new(0.07, 0) }) })

    NewCategory.TabList = Container

    table.insert(self.Categories, NewCategory)
    if not self.ActiveCategory and not Options.NoSelect then
        self:SelectCategory(NewCategory)
    end
    return NewCategory
end

function Window:SelectCategory(TargetCategory)
    if self.ActiveCategory == TargetCategory then
        return
    end
    if self.ActiveCategory then
        local Previous = self.ActiveCategory
        if Previous.Button then
            Tween(Previous.Button, 0.18, { BackgroundTransparency = 1 })
            Tween(Previous.IconLabel, 0.18, { ImageColor3 = Theme.Inactive })
        end
        Previous.TabList.Visible = false
        if Previous.ActiveTab then
            Previous.ActiveTab.Page.Visible = false
        end
    end
    self.ActiveCategory = TargetCategory
    if TargetCategory.Button then
        Tween(TargetCategory.Button, 0.18, { BackgroundTransparency = 0.8 })
        Tween(TargetCategory.IconLabel, 0.18, { ImageColor3 = Theme.Accent })
    end
    TargetCategory.TabList.Visible = true
    self.ActiveTab = nil
    if TargetCategory.ActiveTab then
        self:SelectTab(TargetCategory.ActiveTab)
    elseif TargetCategory.Tabs[1] then
        self:SelectTab(TargetCategory.Tabs[1])
    end
end

-- // Tabs

function Category:CreateTab(TabName, TabIcon)
    local ParentWindow = self.Window
    local NewTab = setmetatable({}, Tab)
    NewTab.Window = ParentWindow
    NewTab.Category = self
    NewTab.Name = TabName or "Tab"
    NewTab.Sections = {}

    local Button = Create("ImageButton", {
        Name = NewTab.Name,
        BackgroundColor3 = Color3.new(0.113725, 0.109804, 0.149020),
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 151, 0, 34),
        AutoButtonColor = false,
        Image = "",
        LayoutOrder = #self.Tabs + 1,
        Parent = self.TabList,
    })
    Corner(Button, 0.15, 0)
    local Label = Create("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.618, 0, 0.5, 0),
        Size = UDim2.new(0.763, 0, 0.5, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = NewTab.Name,
        TextColor3 = Theme.Inactive,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Button,
    }, { Create("UIPadding", { PaddingLeft = UDim.new(0.07, 0) }) })
    local IconLabel = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.118, 0, 0.5, 0),
        Size = UDim2.new(0.6, 0, 0.6, 0),
        BackgroundTransparency = 1,
        Image = TabIcon or Icons.TabIcon,
        ImageColor3 = Theme.Inactive,
        Parent = Button,
    })
    Aspect(IconLabel, 1)

    NewTab.Button = Button
    NewTab.Label = Label
    NewTab.IconLabel = IconLabel

    local Page = Create("ScrollingFrame", {
        Name = "ScrollingFrame",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0.988, 0, 1, 0),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 10,
        ScrollBarImageColor3 = Theme.Accent,
        Visible = false,
        Parent = ParentWindow.Content,
    })
    Create("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = Page,
    })
    Create("UIPadding", {
        PaddingTop = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 10),
        PaddingLeft = UDim.new(0, 10),
        Parent = Page,
    })
    NewTab.Page = Page

    Hook(Button.MouseButton1Click, function()
        ParentWindow:SelectTab(NewTab)
    end)
    Hook(Button.MouseEnter, function()
        if ParentWindow.ActiveTab ~= NewTab then
            Tween(Button, 0.15, { BackgroundTransparency = 0.6 })
        end
    end)
    Hook(Button.MouseLeave, function()
        if ParentWindow.ActiveTab ~= NewTab then
            Tween(Button, 0.15, { BackgroundTransparency = 1 })
        end
    end)

    table.insert(self.Tabs, NewTab)
    if ParentWindow.ActiveCategory == self and not ParentWindow.ActiveTab then
        ParentWindow:SelectTab(NewTab)
    end
    return NewTab
end

function Window:SelectTab(TargetTab)
    if self.ActiveTab == TargetTab then
        TargetTab.Page.Visible = true
        return
    end
    if self.ActiveTab then
        local Previous = self.ActiveTab
        Tween(Previous.Button, 0.18, { BackgroundTransparency = 1 })
        Tween(Previous.Label, 0.18, { TextColor3 = Theme.Inactive })
        Tween(Previous.IconLabel, 0.18, { ImageColor3 = Theme.Inactive })
        Previous.Page.Visible = false
    end
    self.ActiveTab = TargetTab
    TargetTab.Category.ActiveTab = TargetTab
    Tween(TargetTab.Button, 0.18, { BackgroundTransparency = 0 })
    Tween(TargetTab.Label, 0.18, { TextColor3 = Theme.Title })
    Tween(TargetTab.IconLabel, 0.18, { ImageColor3 = Theme.Accent })
    TargetTab.Page.Visible = true
end

-- // Sections

function Tab:CreateSection(SectionName)
    local NewSection = setmetatable({}, Section)
    NewSection.Window = self.Window
    NewSection.Tab = self
    NewSection.Name = SectionName

    local Outer = Create("Frame", {
        Name = "Frame",
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.new(0, 473, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.Panel,
        ZIndex = self.Window.RowOrder,
        Parent = self.Page,
    })
    self.Window.RowOrder = math.max(self.Window.RowOrder - 1, 2)
    Corner(Outer, 0, 6)
    Create("UIListLayout", {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 10),
        Parent = Outer,
    })
    Create("UIPadding", {
        PaddingTop = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 10),
        Parent = Outer,
    })

    local Inner = Create("Frame", {
        Name = "Frame",
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.new(0, 453, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.Background,
        Parent = Outer,
    })
    Corner(Inner, 0, 6)
    Create("UIListLayout", {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = Inner,
    })

    NewSection.Frame = Outer
    NewSection.Container = Inner

    table.insert(self.Sections, NewSection)
    return NewSection
end

local function GetDefaultSection(TargetTab)
    if not TargetTab.DefaultSection then
        TargetTab.DefaultSection = TargetTab:CreateSection(TargetTab.Name)
    end
    return TargetTab.DefaultSection
end

-- // Element Rows

local function BuildElementRow(ParentSection, Title, Tall, WarningText)
    local ParentWindow = ParentSection.Window
    local Height = Tall and 81 or 53
    local TitleY = Tall and 0.317 or 0.5

    local Row = Create("ImageButton", {
        Name = Title,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 452, 0, Height),
        AutoButtonColor = false,
        Image = "",
        ZIndex = ParentWindow.RowOrder,
        Parent = ParentSection.Container,
    })
    Aspect(Row, Tall and 5.524 or 8.407)
    ParentWindow.RowOrder = math.max(ParentWindow.RowOrder - 1, 2)

    Create("Frame", {
        Name = "Border",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = Theme.Panel,
        ZIndex = Row.ZIndex,
        Parent = Row,
    })

    local WarningContainer = Create("Frame", {
        Name = "WarningContainer",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 13, TitleY, 0),
        Size = UDim2.new(0, 0, 0, 17),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = Row.ZIndex,
        Parent = Row,
    })
    local WarningIcon = Create("ImageLabel", {
        BackgroundTransparency = 1,
        Image = Icons.Warning,
        ImageColor3 = Theme.Warning,
        Size = UDim2.new(0, 17, 0, 17),
        ZIndex = Row.ZIndex + 1,
        Parent = WarningContainer,
    })

    local TitleHolder = Create("Frame", {
        Name = "TitleHolder",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.031, 0, TitleY, 0),
        Size = UDim2.new(0, 1, 0, 18),
        BackgroundTransparency = 1,
        ZIndex = Row.ZIndex,
        Parent = Row,
    })
    Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 10),
        Parent = TitleHolder,
    })
    local TitleLabel = Create("TextLabel", {
        Name = "Title",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 0, 18),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = Title,
        TextColor3 = Theme.Title,
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = Row.ZIndex,
        Parent = TitleHolder,
    })
    local LockedIcon = Create("ImageLabel", {
        Name = "LockedIcon",
        BackgroundTransparency = 1,
        Image = Icons.Lock,
        ImageColor3 = Theme.Accent,
        LayoutOrder = 1,
        Size = UDim2.new(0, 20, 0, 20),
        Visible = false,
        ZIndex = Row.ZIndex,
        Parent = TitleHolder,
    })

    if WarningText then
        WarningContainer.Size = UDim2.new(0, 17, 0, 17)
        TitleHolder.Position = UDim2.new(0.031, 24, TitleY, 0)
        local Tooltip = Create("TextLabel", {
            Name = "Tooltip",
            BackgroundColor3 = Theme.PickerBG,
            FontFace = MediumFont,
            Text = " " .. WarningText .. " ",
            TextColor3 = Theme.TextBright,
            TextSize = 13,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, -4, 0, -6),
            AutomaticSize = Enum.AutomaticSize.XY,
            Visible = false,
            ZIndex = 850,
            Parent = WarningContainer,
        })
        Corner(Tooltip, 0, 4)
        Stroke(Tooltip, Theme.Warning, 1, 0.5)
        Hook(WarningIcon.MouseEnter, function()
            WarningContainer.ClipsDescendants = false
            Tooltip.Visible = true
        end)
        Hook(WarningIcon.MouseLeave, function()
            Tooltip.Visible = false
            WarningContainer.ClipsDescendants = true
        end)
    end

    ParentWindow:RegisterSearch(Title, Row, ParentSection)
    return Row, TitleLabel, LockedIcon
end

local function AttachLock(Element, Row, TitleLabel, LockedIcon)
    Element.Locked = false
    function Element:SetLocked(Locked)
        Element.Locked = Locked == true
        LockedIcon.Visible = Element.Locked
        Tween(TitleLabel, 0.18, { TextColor3 = Element.Locked and Theme.Ghost or Theme.Title })
    end
    function Element:SetVisible(Visible)
        Row.Visible = Visible
    end
end

local function RegisterFlag(FlagName, Element)
    if FlagName then
        Library.Flags[FlagName] = Element
    end
end

-- // Keybind Chip

local function BuildKeybindButton(Parent, Settings)
    local Button = Create("ImageButton", {
        Name = "SetKeybindBtn",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = Settings.Position,
        Size = Settings.Size,
        BackgroundColor3 = Settings.Background,
        AutoButtonColor = false,
        Image = "",
        ZIndex = Settings.ZIndex,
        Parent = Parent,
    })
    Corner(Button, 0, 5)
    local Label = Create("TextLabel", {
        Name = "SetKeybindText",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.087, 0, 0.5, 0),
        Size = UDim2.new(0.653, 0, 0.55, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = "Set Keybind",
        TextColor3 = Theme.TextBright,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = Settings.ZIndex + 1,
        Parent = Button,
    })
    local PlusIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.85, 0, 0.5, 0),
        Size = UDim2.new(0.191, 0, 0.486, 0),
        BackgroundTransparency = 1,
        Image = Icons.Plus,
        ImageColor3 = Theme.TextBright,
        ZIndex = Settings.ZIndex + 1,
        Parent = Button,
    })
    Aspect(PlusIcon, 1)
    return Button, Label, PlusIcon
end

local function AttachKeybindLogic(ChipButton, ChipLabel, InitialKey, OnRebound)
    local State = { Key = InitialKey, Listening = false }

    local function Refresh()
        if State.Listening then
            ChipLabel.Text = "..."
            ChipLabel.TextColor3 = Theme.Accent
        else
            ChipLabel.Text = State.Key and GetKeyName(State.Key) or "Set Keybind"
            ChipLabel.TextColor3 = Theme.TextBright
        end
    end
    Refresh()
    State.Refresh = Refresh

    Hook(ChipButton.MouseButton1Click, function()
        State.Listening = true
        Refresh()
    end)

    Hook(UserInputService.InputBegan, function(Input)
        if not State.Listening then
            return
        end
        if Input.UserInputType == Enum.UserInputType.Keyboard then
            if Input.KeyCode == Enum.KeyCode.Escape then
                State.Key = nil
            else
                State.Key = Input.KeyCode
            end
            State.Listening = false
            Refresh()
            CallSafe(OnRebound, State.Key)
        end
    end)

    return State
end

-- // Toggle

function Section:CreateToggle(Options)
    Options = Options or {}
    local Title = Options.Name or "Toggle"
    local Row, TitleLabel, LockedIcon = BuildElementRow(self, Title, false, Options.Warning)
    local BaseZ = Row.ZIndex

    local Value = Options.Default == true
    local Mode = Options.KeybindMode or "Toggle"

    local SwitchBG = Create("Frame", {
        Name = "SwitchBG",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0.969, 0, 0.5, 0),
        Size = UDim2.new(0.088, 0, 0.34, 0),
        BackgroundColor3 = Theme.SwitchBG,
        ZIndex = BaseZ,
        Parent = Row,
    })
    Aspect(SwitchBG, 1.929)
    Corner(SwitchBG, 2, 0)
    local SwitchDot = Create("ImageLabel", {
        Name = "SwitchDot",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = Value and UDim2.new(0.75, 0, 0.5, 0) or UDim2.new(0.25, 0, 0.5, 0),
        Size = UDim2.new(0, 14, 0, 14),
        BackgroundTransparency = 1,
        Image = Icons.Circle,
        ImageColor3 = Value and Theme.Accent or Theme.GrayIcon,
        ZIndex = BaseZ + 1,
        Parent = SwitchBG,
    })
    Corner(SwitchDot, 2, 0)

    local Element = { Row = Row, Value = Value }
    local KeyState = nil

    local function Apply(NewValue, Silent)
        Element.Value = NewValue == true
        Tween(SwitchDot, 0.18, {
            Position = Element.Value and UDim2.new(0.75, 0, 0.5, 0) or UDim2.new(0.25, 0, 0.5, 0),
            ImageColor3 = Element.Value and Theme.Accent or Theme.GrayIcon,
        })
        if not Silent then
            CallSafe(Options.Callback, Element.Value)
        end
    end

    Hook(Row.MouseButton1Click, function()
        if Element.Locked then
            return
        end
        Apply(not Element.Value)
    end)

    -- // Gear Config Popup
    if Options.Keybind ~= nil or Options.ShowKeybind then
        local ConfigButton = Create("ImageButton", {
            Name = "ConfigBtn",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.831, 0, 0.5, 0),
            Size = UDim2.new(0, 21, 0, 21),
            BackgroundTransparency = 1,
            Image = Icons.Gear,
            ImageColor3 = Theme.DimIcon,
            ZIndex = BaseZ,
            Parent = Row,
        })

        local ConfigContainer = Create("Frame", {
            Name = "ConfigContainer",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(0.963, 0, 0.5, 0),
            Size = UDim2.new(0.48, 0, 0.717, 0),
            BackgroundColor3 = Theme.ConfigBG,
            Active = true,
            Visible = false,
            ZIndex = BaseZ + 2,
            Parent = Row,
        })
        Corner(ConfigContainer, 0, 5)

        local ChipButton, ChipLabel = BuildKeybindButton(ConfigContainer, {
            Position = UDim2.new(0.48, 0, 0.5, 0),
            Size = UDim2.new(0.462, 0, 0.811, 0),
            Background = Theme.ControlAlt,
            ZIndex = BaseZ + 2,
        })

        local DropdownButton = Create("ImageButton", {
            Name = "DropdownBtn",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(0.98, 0, 0.5, 0),
            Size = UDim2.new(0.462, 0, 0.811, 0),
            BackgroundColor3 = Theme.ControlAlt,
            AutoButtonColor = false,
            Image = "",
            ZIndex = BaseZ + 2,
            Parent = ConfigContainer,
        })
        Corner(DropdownButton, 0, 5)
        local TypeLabel = Create("TextLabel", {
            Name = "SetTypeText",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0.087, 0, 0.5, 0),
            Size = UDim2.new(0.653, 0, 0.55, 0),
            BackgroundTransparency = 1,
            FontFace = MediumFont,
            Text = Mode,
            TextColor3 = Theme.TextBright,
            TextScaled = true,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = BaseZ + 3,
            Parent = DropdownButton,
        })
        local DropdownArrow = Create("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.85, 0, 0.5, 0),
            Size = UDim2.new(0.119, 0, 0.382, 0),
            BackgroundTransparency = 1,
            Image = Icons.Arrow,
            ImageColor3 = Theme.TextBright,
            ZIndex = BaseZ + 3,
            Parent = DropdownButton,
        })
        Aspect(DropdownArrow, 1)

        local ModeContainer = Create("Frame", {
            Name = "DropdownContainer",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(0.98, 0, 1.1, 0),
            Size = UDim2.new(0.445, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.ConfigBG,
            Active = true,
            Visible = false,
            ZIndex = BaseZ + 14,
            Parent = ConfigContainer,
        })
        Corner(ModeContainer, 0, 5)
        Create("UIListLayout", {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = ModeContainer,
        })

        local ModeOptions = {}
        local function BuildModeOption(ModeName, Order)
            local OptionButton = Create("ImageButton", {
                Name = "Drop_" .. ModeName .. "Btn",
                BackgroundColor3 = (Mode == ModeName) and Theme.DropSelected or Theme.Control,
                AutoButtonColor = false,
                Image = "",
                LayoutOrder = Order,
                Size = UDim2.new(0, 97, 0, 25),
                ZIndex = BaseZ + 14,
                Parent = ModeContainer,
            })
            Corner(OptionButton, 0, 5)
            Create("TextLabel", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0.863, 0, 0.6, 0),
                BackgroundTransparency = 1,
                FontFace = MediumFont,
                Text = ModeName,
                TextColor3 = Theme.TextSoft,
                TextScaled = true,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = BaseZ + 15,
                Parent = OptionButton,
            })
            local DotHolder = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.89, 0, 0.5, 0),
                Size = UDim2.new(0, 5, 0, 5),
                BackgroundTransparency = 1,
                ZIndex = BaseZ + 15,
                Parent = OptionButton,
            })
            local Dot = Create("ImageLabel", {
                Name = ModeName .. "_SelectedDot",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 6, 0, 6),
                BackgroundTransparency = 1,
                Image = Icons.Circle,
                ImageColor3 = Theme.Accent,
                ImageTransparency = (Mode == ModeName) and 0 or 1,
                ZIndex = BaseZ + 16,
                Parent = DotHolder,
            })
            Aspect(Dot, 1)
            Corner(Dot, 0, 9999)
            ModeOptions[ModeName] = { Button = OptionButton, Dot = Dot }
            Hook(OptionButton.MouseButton1Click, function()
                Mode = ModeName
                TypeLabel.Text = ModeName
                for OptionName, Option in pairs(ModeOptions) do
                    Tween(Option.Dot, 0.15, { ImageTransparency = (OptionName == ModeName) and 0 or 1 })
                    Tween(Option.Button, 0.15, {
                        BackgroundColor3 = (OptionName == ModeName) and Theme.DropSelected or Theme.Control,
                    })
                end
                ModeContainer.Visible = false
            end)
        end
        BuildModeOption("Toggle", 1)
        BuildModeOption("Hold", 2)

        Hook(DropdownButton.MouseButton1Click, function()
            ModeContainer.Visible = not ModeContainer.Visible
        end)
        Hook(ConfigButton.MouseButton1Click, function()
            ConfigContainer.Visible = not ConfigContainer.Visible
            if not ConfigContainer.Visible then
                ModeContainer.Visible = false
            end
            Tween(ConfigButton, 0.15, {
                ImageColor3 = ConfigContainer.Visible and Theme.Accent or Theme.DimIcon,
            })
        end)

        KeyState = AttachKeybindLogic(ChipButton, ChipLabel, Options.Keybind, nil)

        Hook(UserInputService.InputBegan, function(Input, Processed)
            if Processed or KeyState.Listening or Element.Locked then
                return
            end
            if KeyState.Key and Input.KeyCode == KeyState.Key then
                if Mode == "Hold" then
                    Apply(true)
                else
                    Apply(not Element.Value)
                end
            end
        end)
        Hook(UserInputService.InputEnded, function(Input)
            if Mode == "Hold" and KeyState and KeyState.Key
            and Input.KeyCode == KeyState.Key and not KeyState.Listening and Element.Value then
                Apply(false)
            end
        end)
    end

    function Element:Set(NewValue, Silent)
        Apply(NewValue == true, Silent)
    end
    function Element:Get()
        return Element.Value
    end
    function Element:SetKeybind(KeyCode)
        if KeyState then
            KeyState.Key = KeyCode
            KeyState.Refresh()
        end
    end
    AttachLock(Element, Row, TitleLabel, LockedIcon)

    RegisterFlag(Options.Flag, Element)
    if Value and not Options.SkipInitialCallback then
        CallSafe(Options.Callback, true)
    end
    return Element
end

-- // Slider

function Section:CreateSlider(Options)
    Options = Options or {}
    local Title = Options.Name or "Slider"
    local Minimum = Options.Min or 0
    local Maximum = Options.Max or 100
    local Step = Options.Step or 1
    local Suffix = Options.Suffix or ""
    local Value = math.clamp(Options.Default or Minimum, Minimum, Maximum)

    local Row, TitleLabel, LockedIcon = BuildElementRow(self, Title, true, Options.Warning)
    local BaseZ = Row.ZIndex

    local ValueBox = Create("TextBox", {
        Name = "ValueLabel",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0.969, 0, 0.317, 0),
        Size = UDim2.new(0.282, 0, 0.22, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = "",
        TextColor3 = Theme.ValueText,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Right,
        ClearTextOnFocus = false,
        ZIndex = BaseZ,
        Parent = Row,
    })

    local SliderContainer = Create("Frame", {
        Name = "SliderContainer",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(1, 0, 0.59, 0),
        BackgroundTransparency = 1,
        ZIndex = BaseZ,
        Parent = Row,
    })
    Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 17),
        Parent = SliderContainer,
    })

    local function BuildStepper(StepperName, IconId, IconColor, Order)
        local Button = Create("TextButton", {
            Name = StepperName,
            BackgroundColor3 = Theme.Control,
            Size = UDim2.new(0.044, 0, 0.563, 0),
            AutoButtonColor = false,
            Text = "",
            LayoutOrder = Order,
            ZIndex = BaseZ,
            Parent = SliderContainer,
        })
        Aspect(Button, 1)
        Corner(Button, 0, 4)
        Create("ImageLabel", {
            Name = "Icon",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0.7, 0, 0.7, 0),
            BackgroundTransparency = 1,
            Image = IconId,
            ImageColor3 = IconColor,
            ZIndex = BaseZ + 1,
            Parent = Button,
        }, { Create("UIAspectRatioConstraint", { AspectRatio = 1 }) })
        return Button
    end

    local MinusButton = BuildStepper("MinusBtn", Icons.Minus, Color3.new(1, 1, 1), 1)

    local Track = Create("TextButton", {
        Name = "SliderBG",
        BackgroundColor3 = Theme.Control,
        Size = UDim2.new(0.779, 0, 0.2, 0),
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = 2,
        ZIndex = BaseZ,
        Parent = SliderContainer,
    })
    Corner(Track, 15, 0)
    local ColoredBar = Create("ImageLabel", {
        Name = "ColoredBar",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0, 0, 1.7, 0),
        BackgroundTransparency = 1,
        Image = Icons.BarSlice,
        ImageColor3 = Theme.Accent,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(233, 293, 667, 293),
        ZIndex = BaseZ + 1,
        Parent = Track,
    })
    local SliderDot = Create("ImageLabel", {
        Name = "SliderDot",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 1.6, 0),
        BackgroundTransparency = 1,
        Image = Icons.Circle,
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = BaseZ + 2,
        Parent = Track,
    })
    Aspect(SliderDot, 1)
    Corner(SliderDot, 0, 9999)

    local PlusButton = BuildStepper("PlusBtn", Icons.Plus, Theme.GrayIcon, 3)

    local Element = { Row = Row, Value = Value }

    local function Apply(NewValue, Silent, Instant)
        NewValue = Snap(math.clamp(NewValue, Minimum, Maximum), Step)
        Element.Value = NewValue
        local Alpha = (Maximum > Minimum) and ((NewValue - Minimum) / (Maximum - Minimum)) or 0
        local Length = Instant and 0.03 or 0.12
        Tween(ColoredBar, Length, { Size = UDim2.new(Alpha, 0, 1.7, 0) })
        Tween(SliderDot, Length, { Position = UDim2.new(Alpha, 0, 0.5, 0) })
        ValueBox.Text = tostring(NewValue) .. Suffix
        if not Silent then
            CallSafe(Options.Callback, NewValue)
        end
    end

    local DraggingSlider = false
    local function UpdateFromX(PositionX)
        local Alpha = math.clamp((PositionX - Track.AbsolutePosition.X) / math.max(Track.AbsoluteSize.X, 1), 0, 1)
        Apply(Minimum + (Maximum - Minimum) * Alpha, false, true)
    end
    Hook(Track.InputBegan, function(Input)
        if Element.Locked then
            return
        end
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            DraggingSlider = true
            UpdateFromX(Input.Position.X)
        end
    end)
    Hook(UserInputService.InputChanged, function(Input)
        if DraggingSlider and (Input.UserInputType == Enum.UserInputType.MouseMovement
        or Input.UserInputType == Enum.UserInputType.Touch) then
            UpdateFromX(Input.Position.X)
        end
    end)
    Hook(UserInputService.InputEnded, function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            DraggingSlider = false
        end
    end)

    Hook(MinusButton.MouseButton1Click, function()
        if not Element.Locked then
            Apply(Element.Value - Step)
        end
    end)
    Hook(PlusButton.MouseButton1Click, function()
        if not Element.Locked then
            Apply(Element.Value + Step)
        end
    end)
    Hook(ValueBox.FocusLost, function()
        local Parsed = tonumber(ValueBox.Text:match("%-?%d+%.?%d*"))
        if Parsed then
            Apply(Parsed)
        else
            ValueBox.Text = tostring(Element.Value) .. Suffix
        end
    end)

    function Element:Set(NewValue, Silent)
        Apply(NewValue, Silent)
    end
    function Element:Get()
        return Element.Value
    end
    AttachLock(Element, Row, TitleLabel, LockedIcon)

    RegisterFlag(Options.Flag, Element)
    Apply(Value, true, true)
    return Element
end

-- // Keybind

function Section:CreateKeybind(Options)
    Options = Options or {}
    local Title = Options.Name or "Keybind"
    local Row, TitleLabel, LockedIcon = BuildElementRow(self, Title, false, Options.Warning)
    local BaseZ = Row.ZIndex
    local Mode = Options.Mode or "Toggle"

    local ChipButton, ChipLabel = BuildKeybindButton(Row, {
        Position = UDim2.new(0.969, 0, 0.5, 0),
        Size = UDim2.new(0.212, 0, 0.595, 0),
        Background = Theme.Control,
        ZIndex = BaseZ,
    })

    local Element = { Row = Row, Held = false }
    local KeyState = AttachKeybindLogic(ChipButton, ChipLabel, Options.Default, function(NewKey)
        CallSafe(Options.OnChanged, NewKey)
    end)

    Hook(UserInputService.InputBegan, function(Input, Processed)
        if Processed or KeyState.Listening or Element.Locked then
            return
        end
        if KeyState.Key and Input.KeyCode == KeyState.Key then
            Element.Held = true
            CallSafe(Options.Callback, true)
        end
    end)
    Hook(UserInputService.InputEnded, function(Input)
        if KeyState.Key and Input.KeyCode == KeyState.Key and Element.Held then
            Element.Held = false
            if Mode == "Hold" then
                CallSafe(Options.Callback, false)
            end
        end
    end)

    function Element:Set(KeyCode)
        KeyState.Key = KeyCode
        KeyState.Refresh()
    end
    function Element:Get()
        return KeyState.Key
    end
    AttachLock(Element, Row, TitleLabel, LockedIcon)

    RegisterFlag(Options.Flag, Element)
    return Element
end

-- // Input

function Section:CreateInput(Options)
    Options = Options or {}
    local Title = Options.Name or "Input"
    local Row, TitleLabel, LockedIcon = BuildElementRow(self, Title, false, Options.Warning)
    local BaseZ = Row.ZIndex

    local InputContainer = Create("Frame", {
        Name = "InputContainer",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0.975, 0, 0.5, 0),
        Size = UDim2.new(0.395, 0, 0.65, 0),
        BackgroundColor3 = Theme.InputBG,
        ZIndex = BaseZ,
        Parent = Row,
    })
    Aspect(InputContainer, 5.109)
    Corner(InputContainer, 0, 5)

    local Placeholder = Create("TextLabel", {
        Name = "PlaceholderLabel",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 0.4, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = Options.Placeholder or "Input...",
        TextColor3 = Theme.Ghost,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = BaseZ + 1,
        Parent = InputContainer,
    }, { Create("UIPadding", { PaddingLeft = UDim.new(0.05, 0) }) })

    local InputBox = Create("TextBox", {
        Name = "InputBox",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.433, 0, 0.5, 0),
        Size = UDim2.new(0.865, 0, 0.4, 0),
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        FontFace = MediumFont,
        Text = Options.Default or "",
        TextColor3 = Theme.InputText,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = BaseZ + 2,
        Parent = InputContainer,
    }, { Create("UIPadding", { PaddingLeft = UDim.new(0.05, 0) }) })

    local PenIcon = Create("ImageLabel", {
        Name = "Icon",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.915, 0, 0.473, 0),
        Size = UDim2.new(0.075, 0, 0.383, 0),
        BackgroundTransparency = 1,
        Image = Icons.InputPen,
        ImageColor3 = Theme.Accent,
        ZIndex = BaseZ + 1,
        Parent = InputContainer,
    })
    Aspect(PenIcon, 1)

    local Element = { Row = Row, Value = InputBox.Text }

    local function RefreshPlaceholder()
        Placeholder.Visible = (InputBox.Text == "")
    end
    RefreshPlaceholder()
    Hook(InputBox:GetPropertyChangedSignal("Text"), RefreshPlaceholder)

    Hook(InputBox.FocusLost, function(EnterPressed)
        local Text = InputBox.Text
        if Options.Numeric then
            local Parsed = tonumber(Text)
            if not Parsed then
                InputBox.Text = tostring(Element.Value)
                return
            end
            Text = Parsed
        end
        Element.Value = Text
        CallSafe(Options.Callback, Text, EnterPressed)
    end)

    function Element:Set(Text, Silent)
        InputBox.Text = tostring(Text)
        Element.Value = Options.Numeric and (tonumber(Text) or 0) or tostring(Text)
        if not Silent then
            CallSafe(Options.Callback, Element.Value, false)
        end
    end
    function Element:Get()
        return Element.Value
    end
    AttachLock(Element, Row, TitleLabel, LockedIcon)

    RegisterFlag(Options.Flag, Element)
    return Element
end

-- // Button

function Section:CreateButton(Options)
    Options = Options or {}
    local Title = Options.Name or "Button"
    local Row, TitleLabel, LockedIcon = BuildElementRow(self, Title, false, Options.Warning)
    local BaseZ = Row.ZIndex

    local Chip = Create("ImageButton", {
        Name = "ExecuteBtn",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0.969, 0, 0.5, 0),
        Size = UDim2.new(0.212, 0, 0.595, 0),
        BackgroundColor3 = Theme.Control,
        AutoButtonColor = false,
        Image = "",
        ZIndex = BaseZ,
        Parent = Row,
    })
    Corner(Chip, 0, 5)
    local ChipLabel = Create("TextLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.087, 0, 0.5, 0),
        Size = UDim2.new(0.653, 0, 0.55, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = Options.ButtonText or "Execute",
        TextColor3 = Theme.TextBright,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = BaseZ + 1,
        Parent = Chip,
    })
    local ChipArrow = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.85, 0, 0.5, 0),
        Size = UDim2.new(0.119, 0, 0.382, 0),
        BackgroundTransparency = 1,
        Image = Icons.Arrow,
        ImageColor3 = Theme.TextBright,
        Rotation = -90,
        ZIndex = BaseZ + 1,
        Parent = Chip,
    })
    Aspect(ChipArrow, 1)

    local Element = { Row = Row }
    local function Fire()
        if Element.Locked then
            return
        end
        Tween(Chip, 0.08, { BackgroundColor3 = Theme.Accent })
        task.delay(0.12, function()
            Tween(Chip, 0.2, { BackgroundColor3 = Theme.Control })
        end)
        CallSafe(Options.Callback)
    end
    Hook(Chip.MouseButton1Click, Fire)
    Hook(Row.MouseButton1Click, Fire)

    function Element:SetText(Text)
        ChipLabel.Text = Text
    end
    AttachLock(Element, Row, TitleLabel, LockedIcon)
    return Element
end

-- // Label

function Section:CreateLabel(Text)
    local ParentWindow = self.Window
    local Row = Create("Frame", {
        Name = "Label",
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 452, 0, 34),
        ZIndex = ParentWindow.RowOrder,
        Parent = self.Container,
    })
    local Label = Create("TextLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.031, 0, 0.5, 0),
        Size = UDim2.new(0.94, 0, 0, 18),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = Text,
        TextColor3 = Theme.Title,
        TextSize = 18,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = Row.ZIndex,
        Parent = Row,
    })
    ParentWindow:RegisterSearch(Text, Row, { Tab = self.Tab, Window = ParentWindow })

    local Element = { Row = Row }
    function Element:Set(NewText)
        Label.Text = NewText
    end
    function Element:SetVisible(Visible)
        Row.Visible = Visible
    end
    return Element
end

-- // Paragraph

function Section:CreateParagraph(Options)
    Options = Options or {}
    local ParentWindow = self.Window
    local Row = Create("Frame", {
        Name = "Paragraph",
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 452, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = ParentWindow.RowOrder,
        Parent = self.Container,
    })
    local Holder = Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0.031, 0, 0, 0),
        Size = UDim2.new(0.94, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = Row.ZIndex,
        Parent = Row,
    })
    Create("UIPadding", {
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 10),
        Parent = Holder,
    })
    Create("UIListLayout", {
        Padding = UDim.new(0, 4),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = Holder,
    })
    local TitleLabel = Create("TextLabel", {
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = Options.Title or "Paragraph",
        TextColor3 = Theme.Title,
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 0, 18),
        ZIndex = Row.ZIndex,
        Parent = Holder,
    })
    local ContentLabel = Create("TextLabel", {
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = Options.Content or "",
        TextColor3 = Theme.Inactive,
        TextSize = 14,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = Row.ZIndex,
        Parent = Holder,
    })
    ParentWindow:RegisterSearch((Options.Title or "") .. " " .. (Options.Content or ""), Row, { Tab = self.Tab, Window = ParentWindow })

    local Element = { Row = Row }
    function Element:Set(NewOptions)
        if NewOptions.Title then
            TitleLabel.Text = NewOptions.Title
        end
        if NewOptions.Content then
            ContentLabel.Text = NewOptions.Content
        end
    end
    function Element:SetVisible(Visible)
        Row.Visible = Visible
    end
    return Element
end

-- // Dropdown

function Section:CreateDropdown(Options)
    Options = Options or {}
    local Title = Options.Name or "Dropdown"
    local Multi = Options.Multi == true
    local OptionList = Options.Options or {}

    local Row, TitleLabel, LockedIcon = BuildElementRow(self, Title, false, Options.Warning)
    local BaseZ = Row.ZIndex

    local SelectedContainer = Create("Frame", {
        Name = "SelectedContainer",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0.969, 0, 0.5, 0),
        Size = UDim2.new(0.3, 0, 0.534, 0),
        BackgroundColor3 = Theme.Control,
        ZIndex = BaseZ,
        Parent = Row,
    })
    Corner(SelectedContainer, 0, 5)
    local Arrow = Create("ImageLabel", {
        Name = "ArrowIcon",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.87, 0, 0.5, 0),
        Size = UDim2.new(0.133, 0, 0.518, 0),
        BackgroundTransparency = 1,
        Image = Icons.Arrow,
        ImageColor3 = Theme.ArrowWhite,
        ZIndex = BaseZ + 1,
        Parent = SelectedContainer,
    })
    Aspect(Arrow, 1)
    local SelectedLabel = Create("TextLabel", {
        Name = "SelectedLabel",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.074, 0, 0.5, 0),
        Size = UDim2.new(0.666, 0, 0.8, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = "None",
        TextColor3 = Theme.TextSoft,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = BaseZ + 1,
        Parent = SelectedContainer,
    }, { Create("UITextSizeConstraint", { MaxTextSize = 14 }) })

    local OptionHolder = Create("ScrollingFrame", {
        Name = "DropdownContainer",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(0.98, 0, 0.9, 0),
        Size = UDim2.new(0, 156, 0, 0),
        BackgroundColor3 = Theme.Control,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        CanvasSize = UDim2.new(1, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = 5,
        ScrollBarImageColor3 = Theme.Accent,
        TopImage = "",
        BottomImage = "",
        Active = true,
        Visible = false,
        ZIndex = 700,
        Parent = Row,
    })
    Corner(OptionHolder, 0, 5)
    Create("UIPadding", { PaddingRight = UDim.new(0.04, 0), Parent = OptionHolder })
    Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Parent = OptionHolder })

    local Element = { Row = Row }
    local IsOpen = false
    local Selected = {}
    local OptionButtons = {}

    local function GetListHeight()
        return math.min(#OptionList * 25, 125)
    end

    local function GetLabelText()
        local Parts = {}
        for Index = 1, #OptionList do
            local Option = OptionList[Index]
            if Selected[Option] then
                table.insert(Parts, tostring(Option))
            end
        end
        if #Parts == 0 then
            return "None"
        end
        return table.concat(Parts, ", ")
    end

    local function GetValue()
        if Multi then
            local Values = {}
            for Index = 1, #OptionList do
                local Option = OptionList[Index]
                if Selected[Option] then
                    table.insert(Values, Option)
                end
            end
            return Values
        end
        for Index = 1, #OptionList do
            local Option = OptionList[Index]
            if Selected[Option] then
                return Option
            end
        end
        return nil
    end

    local function RefreshVisual()
        SelectedLabel.Text = GetLabelText()
        for OptionName, Entry in pairs(OptionButtons) do
            local IsSelected = Selected[OptionName] == true
            Tween(Entry.Dot, 0.15, { ImageTransparency = IsSelected and 0 or 1 })
            Tween(Entry.Button, 0.15, {
                BackgroundColor3 = IsSelected and Theme.DropSelected or Theme.Control,
            })
        end
    end

    local function SetOpen(State)
        IsOpen = State
        Tween(Arrow, 0.18, { Rotation = IsOpen and 180 or 0 })
        OptionHolder.Visible = true
        Tween(OptionHolder, 0.2, { Size = UDim2.new(0, 156, 0, IsOpen and GetListHeight() or 0) })
        if not IsOpen then
            task.delay(0.22, function()
                if not IsOpen then
                    OptionHolder.Visible = false
                end
            end)
        end
    end

    local function Choose(Option, Silent)
        if Multi then
            Selected[Option] = not Selected[Option] or nil
        else
            for SelectedName in pairs(Selected) do
                Selected[SelectedName] = nil
            end
            Selected[Option] = true
            SetOpen(false)
        end
        RefreshVisual()
        if not Silent then
            CallSafe(Options.Callback, GetValue())
        end
    end

    local function BuildOptions()
        for OptionName, Entry in pairs(OptionButtons) do
            Entry.Button:Destroy()
        end
        OptionButtons = {}
        for Index = 1, #OptionList do
            local Option = OptionList[Index]
            local OptionButton = Create("ImageButton", {
                Name = tostring(Option),
                BackgroundColor3 = Theme.Control,
                AutoButtonColor = false,
                Image = "",
                LayoutOrder = Index,
                Size = UDim2.new(1, 0, 0, 25),
                ZIndex = 701,
                Parent = OptionHolder,
            })
            Corner(OptionButton, 0, 5)
            local OptionLabel = Create("TextLabel", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0.863, 0, 0.6, 0),
                BackgroundTransparency = 1,
                FontFace = MediumFont,
                Text = tostring(Option),
                TextColor3 = Theme.TextSoft,
                TextScaled = true,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 702,
                Parent = OptionButton,
            })
            local DotHolder = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.89, 0, 0.5, 0),
                Size = UDim2.new(0, 5, 0, 5),
                BackgroundTransparency = 1,
                ZIndex = 702,
                Parent = OptionButton,
            })
            local Dot = Create("ImageLabel", {
                Name = "SelectedDot",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 6, 0, 6),
                BackgroundTransparency = 1,
                Image = Icons.Circle,
                ImageColor3 = Theme.Accent,
                ImageTransparency = 1,
                ZIndex = 703,
                Parent = DotHolder,
            })
            Aspect(Dot, 1)
            Corner(Dot, 0, 9999)
            Hook(OptionButton.MouseButton1Click, function()
                Choose(Option)
            end)
            OptionButtons[Option] = { Button = OptionButton, Label = OptionLabel, Dot = Dot }
        end
    end
    BuildOptions()

    Hook(Row.MouseButton1Click, function()
        if not Element.Locked then
            SetOpen(not IsOpen)
        end
    end)

    if Options.Default ~= nil then
        if Multi and type(Options.Default) == "table" then
            for Index = 1, #Options.Default do
                Selected[Options.Default[Index]] = true
            end
        elseif not Multi then
            Selected[Options.Default] = true
        end
    end
    RefreshVisual()

    function Element:Set(Value, Silent)
        for SelectedName in pairs(Selected) do
            Selected[SelectedName] = nil
        end
        if Multi and type(Value) == "table" then
            for Index = 1, #Value do
                Selected[Value[Index]] = true
            end
        elseif Value ~= nil then
            Selected[Value] = true
        end
        RefreshVisual()
        if not Silent then
            CallSafe(Options.Callback, GetValue())
        end
    end
    function Element:Get()
        return GetValue()
    end
    function Element:Refresh(NewOptions, KeepSelection)
        OptionList = NewOptions or {}
        if not KeepSelection then
            for SelectedName in pairs(Selected) do
                Selected[SelectedName] = nil
            end
        end
        BuildOptions()
        RefreshVisual()
        if IsOpen then
            SetOpen(true)
        end
    end
    AttachLock(Element, Row, TitleLabel, LockedIcon)

    RegisterFlag(Options.Flag, Element)
    return Element
end

-- // Color Picker

local RainbowSequence = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.new(1, 0, 0)),
    ColorSequenceKeypoint.new(0.25, Color3.new(0, 1, 0)),
    ColorSequenceKeypoint.new(0.50, Color3.new(0, 0, 1)),
    ColorSequenceKeypoint.new(0.75, Color3.new(1, 0, 1)),
    ColorSequenceKeypoint.new(1.00, Color3.new(1, 0, 0)),
})
local HueSequence = ColorSequence.new({
    ColorSequenceKeypoint.new(0.000, Color3.new(1, 0, 0)),
    ColorSequenceKeypoint.new(0.167, Color3.new(1, 1, 0)),
    ColorSequenceKeypoint.new(0.333, Color3.new(0, 1, 0)),
    ColorSequenceKeypoint.new(0.500, Color3.new(0, 1, 1)),
    ColorSequenceKeypoint.new(0.667, Color3.new(0, 0, 1)),
    ColorSequenceKeypoint.new(0.833, Color3.new(1, 0, 1)),
    ColorSequenceKeypoint.new(1.000, Color3.new(1, 0, 0)),
})

local function GetColorOverlay(ParentWindow)
    if ParentWindow.ColorOverlay then
        return ParentWindow.ColorOverlay
    end

    local Overlay = { Channels = {} }

    local Backdrop = Create("TextButton", {
        Name = "ColorWheelContainer",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Theme.Overlay,
        BackgroundTransparency = 0.25,
        AutoButtonColor = false,
        Text = "",
        Visible = false,
        ZIndex = 820,
        Parent = ParentWindow.Frame,
    })
    Corner(Backdrop, 0, 6)
    Overlay.Backdrop = Backdrop

    local Inner = Create("Frame", {
        Name = "InnerContainer",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.473, 0),
        Size = UDim2.new(0.394, 0, 0.522, 0),
        BackgroundColor3 = Theme.Panel,
        Active = true,
        ZIndex = 821,
        Parent = Backdrop,
    })
    Corner(Inner, 0, 6)

    local PickerContainer = Create("Frame", {
        Name = "PickerContainer",
        Position = UDim2.new(0.05, 0, 0.071, 0),
        Size = UDim2.new(0.441, 0, 0.541, 0),
        BackgroundTransparency = 1,
        ZIndex = 822,
        Parent = Inner,
    })
    Corner(PickerContainer, 0, 6)
    Create("Frame", {
        Name = "PickerBG",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1.1, 0, 1.1, 0),
        BackgroundColor3 = Theme.PickerBG,
        ZIndex = 822,
        Parent = PickerContainer,
    }, { Create("UICorner", { CornerRadius = UDim.new(0, 5) }) })
    local WheelImage = Create("ImageLabel", {
        Name = "PickerImage",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Image = Icons.Wheel,
        ZIndex = 823,
        Parent = PickerContainer,
    })
    local WheelButton = Create("TextButton", {
        Name = "PickerButton",
        Position = UDim2.new(-0.028, 0, -0.028, 0),
        Size = UDim2.new(1.056, 0, 1.056, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 824,
        Parent = PickerContainer,
    })
    local WheelDot = Create("ImageLabel", {
        Name = "PickerSelectDot",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0.113, 0, 0.113, 0),
        BackgroundTransparency = 1,
        Image = Icons.PickerDot,
        ZIndex = 825,
        Parent = PickerContainer,
    })
    Aspect(WheelDot, 1)
    Overlay.WheelDot = WheelDot

    local HexContainer = Create("Frame", {
        Name = "HexContainer",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0.964, 0, 0.467, 0),
        Size = UDim2.new(0.43, 0, 0.096, 0),
        BackgroundColor3 = Theme.PickerBG,
        ZIndex = 822,
        Parent = Inner,
    })
    Corner(HexContainer, 0, 3)
    Create("TextLabel", {
        Name = "HexTitle",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.205, 0, 0.5, 0),
        Size = UDim2.new(0.411, 0, 0.7, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = "HEX",
        TextColor3 = Theme.HexTitle,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 823,
        Parent = HexContainer,
    }, { Create("UIPadding", { PaddingLeft = UDim.new(0.15, 0) }) })
    local HexInput = Create("TextBox", {
        Name = "HexInput",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.711, 0, 0.5, 0),
        Size = UDim2.new(0.498, 0, 0.7, 0),
        BackgroundTransparency = 1,
        FontFace = SemiBoldFont,
        Text = "#FFFFFF",
        TextColor3 = Theme.HexText,
        TextScaled = true,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Right,
        ClearTextOnFocus = false,
        ZIndex = 823,
        Parent = HexContainer,
    }, { Create("UIPadding", { PaddingRight = UDim.new(0.1, 0) }) })
    Overlay.HexInput = HexInput

    local ModeRow = Create("Frame", {
        Name = "RGBHSVContainer",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0.964, 0, 0.588, 0),
        Size = UDim2.new(0.43, 0, 0.096, 0),
        BackgroundColor3 = Theme.PickerBG,
        ZIndex = 822,
        Parent = Inner,
    })
    Corner(ModeRow, 0, 3)
    local ColorDisplay = Create("Frame", {
        Name = "ColorDisplay",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.041, 0, 0.5, 0),
        Size = UDim2.new(0.324, 0, 0.7, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        ZIndex = 823,
        Parent = ModeRow,
    })
    Corner(ColorDisplay, 0, 3)
    Overlay.ColorDisplay = ColorDisplay

    local Switcher = Create("ImageButton", {
        Name = "SwitcherContainer",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(0.979, 0, 0.084, 0),
        Size = UDim2.new(0.515, 0, 0.832, 0),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Image = "",
        ZIndex = 823,
        Parent = ModeRow,
    })
    local SwitcherLabel = Create("TextLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.25, 0, 0.5, 0),
        Size = UDim2.new(0.55, 0, 0.8, 0),
        BackgroundTransparency = 1,
        FontFace = MediumFont,
        Text = "RGB",
        TextColor3 = Color3.new(1, 1, 1),
        TextScaled = true,
        TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        ZIndex = 824,
        Parent = Switcher,
    })
    local SwapIcon = Create("ImageLabel", {
        Name = "SwapIcon",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0.94, 0, 0.5, 0),
        Size = UDim2.new(0.24, 0, 0.604, 0),
        BackgroundTransparency = 1,
        Image = Icons.Swap,
        ZIndex = 824,
        Parent = Switcher,
    })
    Aspect(SwapIcon, 1)

    local SlidersContainer = Create("Frame", {
        Name = "SlidersContainer",
        Position = UDim2.new(0.027, 0, 0.671, 0),
        Size = UDim2.new(0.93, 0, 0.283, 0),
        BackgroundTransparency = 1,
        ZIndex = 822,
        Parent = Inner,
    })
    Create("UIListLayout", {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8),
        Parent = SlidersContainer,
    })

    local function BuildChannel(ChannelName, Order, StartVisible)
        local ChannelFrame = Create("Frame", {
            Name = ChannelName,
            Size = UDim2.new(1, 0, 0.265, 0),
            BackgroundColor3 = Theme.PickerBG,
            LayoutOrder = Order,
            Visible = StartVisible,
            ZIndex = 823,
            Parent = SlidersContainer,
        })
        Corner(ChannelFrame, 0, 4)
        Create("TextLabel", {
            Name = "NameLabel",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.87, 0, 0.5, 0),
            Size = UDim2.new(0.085, 0, 0.9, 0),
            BackgroundTransparency = 1,
            FontFace = BoldFont,
            Text = ChannelName,
            TextColor3 = Theme.RGBName,
            TextScaled = true,
            TextWrapped = true,
            ZIndex = 824,
            Parent = ChannelFrame,
        })
        local ValueInput = Create("TextBox", {
            Name = "ValueInput",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(0.98, 0, 0.5, 0),
            Size = UDim2.new(0.075, 0, 0.8, 0),
            BackgroundTransparency = 1,
            FontFace = SemiBoldFont,
            Text = "0",
            TextColor3 = Theme.RGBValue,
            TextScaled = true,
            TextWrapped = true,
            ClearTextOnFocus = false,
            ZIndex = 824,
            Parent = ChannelFrame,
        })
        local Bar = Create("TextButton", {
            Name = "SliderBG",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0.018, 0, 0.5, 0),
            Size = UDim2.new(0.793, 0, 0.4, 0),
            BackgroundColor3 = Color3.new(1, 1, 1),
            AutoButtonColor = false,
            Text = "",
            ZIndex = 824,
            Parent = ChannelFrame,
        })
        Corner(Bar, 15, 0)
        local Gradient = Create("UIGradient", {
            Name = "ColorGradient",
            Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.new(1, 1, 1)),
            Parent = Bar,
        })
        local Dot = Create("Frame", {
            Name = "SliderDot",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.new(1.7, 0, 1.7, 0),
            BackgroundColor3 = Theme.DotWhite,
            ZIndex = 825,
            Parent = Bar,
        })
        Corner(Dot, 0, 9999)
        Aspect(Dot, 1)
        Stroke(Dot, Theme.Panel, 2)
        Overlay.Channels[ChannelName] = {
            Frame = ChannelFrame,
            Bar = Bar,
            Dot = Dot,
            Gradient = Gradient,
            Input = ValueInput,
        }
        return Overlay.Channels[ChannelName]
    end
    BuildChannel("R", 1, true)
    BuildChannel("G", 2, true)
    BuildChannel("B", 3, true)
    BuildChannel("H", 4, false)
    BuildChannel("S", 5, false)
    BuildChannel("V", 6, false)

    Overlay.Hue, Overlay.Saturation, Overlay.Brightness = 0, 1, 1
    Overlay.Mode = "RGB"
    Overlay.OnChanged = nil

    local function GetCurrentColor()
        return Color3.fromHSV(Overlay.Hue, Overlay.Saturation, Overlay.Brightness)
    end

    local function Refresh(SkipHex)
        local Color = GetCurrentColor()
        local Red = math.floor(Color.R * 255 + 0.5)
        local Green = math.floor(Color.G * 255 + 0.5)
        local Blue = math.floor(Color.B * 255 + 0.5)

        ColorDisplay.BackgroundColor3 = Color
        if not SkipHex then
            HexInput.Text = ColorToHex(Color)
        end

        local Angle = math.pi - Overlay.Hue * math.pi * 2
        local Radius = Overlay.Saturation * 0.5
        WheelDot.Position = UDim2.new(
            0.5 + math.cos(Angle) * Radius, 0,
            0.5 + math.sin(Angle) * Radius, 0)

        local Channels = Overlay.Channels
        Channels.R.Gradient.Color = ColorSequence.new(Color3.new(0, Color.G, Color.B), Color3.new(1, Color.G, Color.B))
        Channels.G.Gradient.Color = ColorSequence.new(Color3.new(Color.R, 0, Color.B), Color3.new(Color.R, 1, Color.B))
        Channels.B.Gradient.Color = ColorSequence.new(Color3.new(Color.R, Color.G, 0), Color3.new(Color.R, Color.G, 1))
        Channels.H.Gradient.Color = HueSequence
        Channels.S.Gradient.Color = ColorSequence.new(
            Color3.fromHSV(Overlay.Hue, 0, Overlay.Brightness),
            Color3.fromHSV(Overlay.Hue, 1, Overlay.Brightness))
        Channels.V.Gradient.Color = ColorSequence.new(
            Color3.fromHSV(Overlay.Hue, Overlay.Saturation, 0),
            Color3.fromHSV(Overlay.Hue, Overlay.Saturation, 1))

        Channels.R.Dot.Position = UDim2.new(Color.R, 0, 0.5, 0)
        Channels.G.Dot.Position = UDim2.new(Color.G, 0, 0.5, 0)
        Channels.B.Dot.Position = UDim2.new(Color.B, 0, 0.5, 0)
        Channels.H.Dot.Position = UDim2.new(Overlay.Hue, 0, 0.5, 0)
        Channels.S.Dot.Position = UDim2.new(Overlay.Saturation, 0, 0.5, 0)
        Channels.V.Dot.Position = UDim2.new(Overlay.Brightness, 0, 0.5, 0)

        Channels.R.Input.Text = tostring(Red)
        Channels.G.Input.Text = tostring(Green)
        Channels.B.Input.Text = tostring(Blue)
        Channels.H.Input.Text = tostring(math.floor(Overlay.Hue * 360 + 0.5))
        Channels.S.Input.Text = tostring(math.floor(Overlay.Saturation * 100 + 0.5))
        Channels.V.Input.Text = tostring(math.floor(Overlay.Brightness * 100 + 0.5))

        CallSafe(Overlay.OnChanged, Color)
    end
    Overlay.Refresh = Refresh

    function Overlay.SetChannel(ChannelName, Alpha)
        local Color = GetCurrentColor()
        if ChannelName == "R" or ChannelName == "G" or ChannelName == "B" then
            local Red, Green, Blue = Color.R, Color.G, Color.B
            if ChannelName == "R" then
                Red = Alpha
            elseif ChannelName == "G" then
                Green = Alpha
            else
                Blue = Alpha
            end
            Overlay.Hue, Overlay.Saturation, Overlay.Brightness = Color3.new(Red, Green, Blue):ToHSV()
        elseif ChannelName == "H" then
            Overlay.Hue = Alpha
        elseif ChannelName == "S" then
            Overlay.Saturation = Alpha
        else
            Overlay.Brightness = Alpha
        end
        Refresh()
    end

    local WheelDragging = false
    local function UpdateWheel(PositionX, PositionY)
        local CenterX = WheelImage.AbsolutePosition.X + WheelImage.AbsoluteSize.X / 2
        local CenterY = WheelImage.AbsolutePosition.Y + WheelImage.AbsoluteSize.Y / 2
        local DeltaX = (PositionX - CenterX) / math.max(WheelImage.AbsoluteSize.X, 1)
        local DeltaY = (PositionY - CenterY) / math.max(WheelImage.AbsoluteSize.Y, 1)
        local Distance = math.sqrt(DeltaX * DeltaX + DeltaY * DeltaY)
        Overlay.Saturation = math.clamp(Distance / 0.5, 0, 1)
        local Angle = math.atan2(DeltaY, DeltaX)
        Overlay.Hue = ((math.pi - Angle) / (math.pi * 2)) % 1
        Refresh()
    end
    Hook(WheelButton.InputBegan, function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            WheelDragging = true
            UpdateWheel(Input.Position.X, Input.Position.Y)
        end
    end)

    local ChannelDragging = nil
    for ChannelName, Entry in pairs(Overlay.Channels) do
        Hook(Entry.Bar.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1
            or Input.UserInputType == Enum.UserInputType.Touch then
                ChannelDragging = ChannelName
                local Alpha = math.clamp(
                    (Input.Position.X - Entry.Bar.AbsolutePosition.X) / math.max(Entry.Bar.AbsoluteSize.X, 1), 0, 1)
                Overlay.SetChannel(ChannelName, Alpha)
            end
        end)
        Hook(Entry.Input.FocusLost, function()
            local Parsed = tonumber(Entry.Input.Text)
            if Parsed then
                local Divisor = (ChannelName == "H") and 360
                    or ((ChannelName == "S" or ChannelName == "V") and 100 or 255)
                Overlay.SetChannel(ChannelName, math.clamp(Parsed / Divisor, 0, 1))
            else
                Refresh()
            end
        end)
    end

    Hook(UserInputService.InputChanged, function(Input)
        if Input.UserInputType ~= Enum.UserInputType.MouseMovement
        and Input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        if WheelDragging then
            UpdateWheel(Input.Position.X, Input.Position.Y)
        elseif ChannelDragging then
            local Entry = Overlay.Channels[ChannelDragging]
            local Alpha = math.clamp(
                (Input.Position.X - Entry.Bar.AbsolutePosition.X) / math.max(Entry.Bar.AbsoluteSize.X, 1), 0, 1)
            Overlay.SetChannel(ChannelDragging, Alpha)
        end
    end)
    Hook(UserInputService.InputEnded, function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            WheelDragging = false
            ChannelDragging = nil
        end
    end)

    Hook(HexInput.FocusLost, function()
        local Parsed = HexToColor(HexInput.Text)
        if Parsed then
            Overlay.Hue, Overlay.Saturation, Overlay.Brightness = Parsed:ToHSV()
            Refresh(true)
            HexInput.Text = ColorToHex(Parsed)
        else
            Refresh()
        end
    end)

    Hook(Switcher.MouseButton1Click, function()
        Overlay.Mode = (Overlay.Mode == "RGB") and "HSV" or "RGB"
        SwitcherLabel.Text = Overlay.Mode
        local ShowRGB = Overlay.Mode == "RGB"
        Overlay.Channels.R.Frame.Visible = ShowRGB
        Overlay.Channels.G.Frame.Visible = ShowRGB
        Overlay.Channels.B.Frame.Visible = ShowRGB
        Overlay.Channels.H.Frame.Visible = not ShowRGB
        Overlay.Channels.S.Frame.Visible = not ShowRGB
        Overlay.Channels.V.Frame.Visible = not ShowRGB
    end)

    Hook(Backdrop.MouseButton1Click, function()
        Backdrop.Visible = false
        Overlay.OnChanged = nil
    end)

    function Overlay.Show(Hue, Saturation, Brightness, OnChanged)
        Overlay.Hue, Overlay.Saturation, Overlay.Brightness = Hue, Saturation, Brightness
        Overlay.OnChanged = OnChanged
        Backdrop.Visible = true
        Refresh()
    end

    ParentWindow.ColorOverlay = Overlay
    return Overlay
end

function Section:CreateColorPicker(Options)
    Options = Options or {}
    local Title = Options.Name or "Color"
    local ParentWindow = self.Window

    local Row, TitleLabel, LockedIcon = BuildElementRow(self, Title, true, Options.Warning)
    local BaseZ = Row.ZIndex

    local Hue, Saturation, Brightness = (Options.Default or Theme.Accent):ToHSV()

    local ConfigButton = Create("ImageButton", {
        Name = "ConfigBtn",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.97, 0, 0.317, 0),
        Size = UDim2.new(0, 21, 0, 21),
        BackgroundTransparency = 1,
        Image = Icons.Gear,
        ImageColor3 = Theme.DimIcon,
        ZIndex = BaseZ,
        Parent = Row,
    })

    local SliderContainer = Create("Frame", {
        Name = "SliderContainer",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(1, 0, 0.59, 0),
        BackgroundTransparency = 1,
        ZIndex = BaseZ,
        Parent = Row,
    })
    Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 17),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = SliderContainer,
    })

    local HueBar = Create("TextButton", {
        Name = "SliderBG",
        BackgroundColor3 = Theme.Control,
        Size = UDim2.new(0.933, 0, 0.15, 0),
        AutoButtonColor = false,
        Text = "",
        ZIndex = BaseZ,
        Parent = SliderContainer,
    })
    Corner(HueBar, 15, 0)
    Create("UIGradient", { Color = RainbowSequence, Parent = HueBar })

    local SizedBar = Create("ImageLabel", {
        Name = "SizedBar",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0.5, 0, 1, 0),
        BackgroundColor3 = Color3.new(0, 1, 0),
        Image = "",
        ZIndex = BaseZ + 1,
        Parent = HueBar,
    })
    Corner(SizedBar, 15, 0)
    local SizedStroke = Stroke(SizedBar, Color3.new(0, 1, 0), 1)

    local HueDot = Create("ImageLabel", {
        Name = "SliderDot",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 1.6, 0),
        BackgroundTransparency = 1,
        Image = Icons.Circle,
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = BaseZ + 2,
        Parent = HueBar,
    })
    Aspect(HueDot, 1)
    Corner(HueDot, 0, 9999)

    local Element = { Row = Row }

    local function RefreshRow()
        local HueColor = Color3.fromHSV(Hue, 1, 1)
        SizedBar.BackgroundColor3 = HueColor
        SizedStroke.Color = HueColor
        SizedBar.Size = UDim2.new(math.max(Hue, 0.02), 0, 1, 0)
        HueDot.Position = UDim2.new(Hue, 0, 0.5, 0)
    end

    local function Push(Silent)
        RefreshRow()
        if not Silent then
            CallSafe(Options.Callback, Color3.fromHSV(Hue, Saturation, Brightness))
        end
    end

    local HueDragging = false
    local function UpdateHue(PositionX)
        Hue = math.clamp((PositionX - HueBar.AbsolutePosition.X) / math.max(HueBar.AbsoluteSize.X, 1), 0, 1)
        Push()
    end
    Hook(HueBar.InputBegan, function(Input)
        if Element.Locked then
            return
        end
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            HueDragging = true
            UpdateHue(Input.Position.X)
        end
    end)
    Hook(UserInputService.InputChanged, function(Input)
        if HueDragging and (Input.UserInputType == Enum.UserInputType.MouseMovement
        or Input.UserInputType == Enum.UserInputType.Touch) then
            UpdateHue(Input.Position.X)
        end
    end)
    Hook(UserInputService.InputEnded, function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            HueDragging = false
        end
    end)

    Hook(ConfigButton.MouseButton1Click, function()
        if Element.Locked then
            return
        end
        local Overlay = GetColorOverlay(ParentWindow)
        Overlay.Show(Hue, Saturation, Brightness, function(Color)
            Hue, Saturation, Brightness = Color:ToHSV()
            RefreshRow()
            CallSafe(Options.Callback, Color)
        end)
    end)

    function Element:Set(Color, Silent)
        Hue, Saturation, Brightness = Color:ToHSV()
        Push(Silent)
    end
    function Element:Get()
        return Color3.fromHSV(Hue, Saturation, Brightness)
    end
    AttachLock(Element, Row, TitleLabel, LockedIcon)

    RegisterFlag(Options.Flag, Element)
    Push(true)
    return Element
end

-- // Tab Shortcuts

local TabMethods = {
    "CreateButton", "CreateToggle", "CreateSlider", "CreateInput",
    "CreateKeybind", "CreateDropdown", "CreateColorPicker",
    "CreateLabel", "CreateParagraph",
}
for Index = 1, #TabMethods do
    local MethodName = TabMethods[Index]
    Tab[MethodName] = function(TabObject, ...)
        local TargetSection = GetDefaultSection(TabObject)
        return Section[MethodName](TargetSection, ...)
    end
end

-- // Config System

local ConfigFolder = "Yuna"

local function EncodeValue(Value)
    local ValueType = typeof(Value)
    if ValueType == "boolean" or ValueType == "number" or ValueType == "string" then
        return { Type = "Raw", Value = Value }
    elseif ValueType == "Color3" then
        return { Type = "Color", Value = ColorToHex(Value) }
    elseif ValueType == "EnumItem" then
        return { Type = "Key", Value = Value.Name }
    elseif ValueType == "table" then
        return { Type = "List", Value = Value }
    end
    return nil
end

local function DecodeValue(Entry)
    if type(Entry) ~= "table" then
        return nil
    end
    if Entry.Type == "Raw" then
        return Entry.Value
    elseif Entry.Type == "Color" then
        return HexToColor(Entry.Value)
    elseif Entry.Type == "Key" then
        local Success, KeyCode = pcall(function()
            return Enum.KeyCode[Entry.Value]
        end)
        if Success then
            return KeyCode
        end
        return nil
    elseif Entry.Type == "List" then
        return Entry.Value
    end
    return nil
end

function Library:SaveConfig(ConfigName)
    if not FileSupport.CanWrite then
        Library:Notify({ Title = "Config", Content = "Config saving is unavailable in this environment.", Duration = 5 })
        return false
    end
    ConfigName = (ConfigName and ConfigName ~= "") and ConfigName or "default"
    EnsureFolder(ConfigFolder)

    local Data = {}
    for FlagName, Element in pairs(Library.Flags) do
        if type(Element.Get) == "function" then
            local Encoded = EncodeValue(Element:Get())
            if Encoded then
                Data[FlagName] = Encoded
            end
        end
    end

    local Success, Message = pcall(function()
        writefile(ConfigFolder .. "/" .. ConfigName .. ".json", HttpService:JSONEncode(Data))
    end)
    if Success then
        Library:Notify({ Title = "Config Saved", Content = "Saved as \"" .. ConfigName .. "\".", Duration = 3 })
    else
        Library:Notify({ Title = "Config Error", Content = tostring(Message), Duration = 5 })
    end
    return Success
end

function Library:LoadConfig(ConfigName)
    if not FileSupport.CanWrite then
        Library:Notify({ Title = "Config", Content = "Config loading is unavailable in this environment.", Duration = 5 })
        return false
    end
    ConfigName = (ConfigName and ConfigName ~= "") and ConfigName or "default"
    local Path = ConfigFolder .. "/" .. ConfigName .. ".json"

    local ReadSuccess, RawData = pcall(readfile, Path)
    if not ReadSuccess or not RawData then
        Library:Notify({ Title = "Config", Content = "No config named \"" .. ConfigName .. "\" found.", Duration = 4 })
        return false
    end

    local DecodeSuccess, Data = pcall(function()
        return HttpService:JSONDecode(RawData)
    end)
    if not DecodeSuccess or type(Data) ~= "table" then
        Library:Notify({ Title = "Config Error", Content = "Config file is corrupted.", Duration = 4 })
        return false
    end

    for FlagName, Entry in pairs(Data) do
        local Element = Library.Flags[FlagName]
        if Element and type(Element.Set) == "function" then
            local Value = DecodeValue(Entry)
            if Value ~= nil then
                pcall(function()
                    Element:Set(Value)
                end)
            end
        end
    end
    Library:Notify({ Title = "Config Loaded", Content = "Loaded \"" .. ConfigName .. "\".", Duration = 3 })
    return true
end

function Library:ListConfigs()
    local Names = {}
    if FileSupport.HasList then
        local Success, Files = pcall(listfiles, ConfigFolder)
        if Success and type(Files) == "table" then
            for Index = 1, #Files do
                local ConfigName = tostring(Files[Index]):match("([^/\\]+)%.json$")
                if ConfigName then
                    table.insert(Names, ConfigName)
                end
            end
        end
    end
    table.sort(Names)
    return Names
end

-- // Settings Category

function Window:InitSettings()
    local ParentWindow = self
    local SettingsCategory = self:CreateCategory({
        Name = "Settings",
        NoButton = true,
        NoSelect = true,
    })
    local SettingsTab = SettingsCategory:CreateTab("Settings", Icons.Gear)

    local Interface = SettingsTab:CreateSection("Interface")
    Interface:CreateKeybind({
        Name = "Menu Toggle Key",
        Default = self.ToggleKey,
        OnChanged = function(NewKey)
            if NewKey then
                ParentWindow:SetToggleKey(NewKey)
            end
        end,
    })
    Interface:CreateSlider({
        Name = "UI Scale",
        Min = 0.6, Max = 1.4, Step = 0.05,
        Default = self.Scale.Scale,
        Callback = function(Value)
            ParentWindow.Scale.Scale = Value
        end,
    })

    local Configs = SettingsTab:CreateSection("Configuration")
    local NameInput = Configs:CreateInput({
        Name = "Config Name",
        Placeholder = "default",
        Callback = function(Text)
            ParentWindow.ConfigName = Text
        end,
    })
    local ConfigList = Configs:CreateDropdown({
        Name = "Saved Configs",
        Options = Library:ListConfigs(),
        Callback = function(Choice)
            if Choice then
                ParentWindow.ConfigName = Choice
            end
        end,
    })
    Configs:CreateButton({
        Name = "Save Config",
        ButtonText = "Save",
        Callback = function()
            local ConfigName = NameInput:Get()
            if ConfigName == "" or ConfigName == nil then
                ConfigName = "default"
            end
            if Library:SaveConfig(ConfigName) then
                ConfigList:Refresh(Library:ListConfigs(), true)
            end
        end,
    })
    Configs:CreateButton({
        Name = "Load Selected Config",
        ButtonText = "Load",
        Callback = function()
            Library:LoadConfig(ConfigList:Get() or NameInput:Get())
        end,
    })
    Configs:CreateButton({
        Name = "Refresh Config List",
        ButtonText = "Refresh",
        Callback = function()
            ConfigList:Refresh(Library:ListConfigs(), true)
        end,
    })

    local Session = SettingsTab:CreateSection("Session")
    Session:CreateButton({
        Name = "Destroy UI",
        ButtonText = "Destroy",
        Callback = function()
            Library:Destroy()
        end,
    })

    self.SettingsCategory = SettingsCategory
    return SettingsCategory
end

local BaseCreateWindow = Library.CreateWindow
function Library:CreateWindow(Options)
    local NewWindow = BaseCreateWindow(self, Options)
    NewWindow:InitSettings()
    return NewWindow
end

-- // Teardown

function Library:Destroy()
    for Index = 1, #Library.Connections do
        pcall(function()
            Library.Connections[Index]:Disconnect()
        end)
    end
    Library.Connections = {}
    Library.Flags = {}
    Library.Windows = {}
    if ScreenGui then
        ScreenGui:Destroy()
    end
end

return Library
