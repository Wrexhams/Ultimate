--[[ Protected by Lua Wrexhams ]]

(function(...) 
--"\091\032\010\032\032\032\085\076\084\073\077\065\084\069\032\067\072\073\084\032\077\069\078\085\032\040\067\072\073\073\080\032\069\100\105\116\105\111\110\041\010\032\032\032\1060\1091\1085\1082\1094\1080\1080\058\032\071\111\111\100\077\111\100\032\040\071\111\100\077\111\100\101\041\044\032\070\108\121\044\032\083\112\101\101\100\072\097\099\107\044\032\073\110\102\105\110\105\116\101\032\074\117\109\112\044\032\070\108\105\110\103\044\032\065\110\116\105\070\108\105\110\103\044\032\078\111\099\108\105\112\044\032\010\032\032\032\065\110\116\105\074\117\109\112\044\032\065\110\116\105\076\097\103\044\032\069\083\080\044\032\076\097\103\083\101\114\118\101\114\032\040\1074\1080\1079\1091\1072\1083\1100\1085\1099\1081\032\1072\1076\041\010\093"

-- Сервисы
local Players = game:GetService("\080\108\097\121\101\114\115")
local RunService = game:GetService("\082\117\110\083\101\114\118\105\099\101")
local UserInputService = game:GetService("\085\115\101\114\073\110\112\117\116\083\101\114\118\105\099\101")
local TweenService = game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101")
local Lighting = game:GetService("\076\105\103\104\116\105\110\103")
local _IlIllIlllI = Players.LocalPlayer
local _IlIlIIIIlI = _IlIllIlllI:GetMouse()
local _IIllIlIllI = workspace.CurrentCamera

-- Состояния функций
local _IllIlIlIIl = {
    godMode = false,
    fly = false,
    speed = false,
    speedValue = 0x32,
    infiniteJump = false,
    jumpPowerValue = 0x64,
    fling = false,
    flingPower = 0x3E8,
    antiFling = false,
    noclip = false,
    antiJump = false,
    antiLag = false,
    esp = false,
    lagServer = false
}

-- Переменные для физики полёта
local _llllIIlllI, flyBodyVelocity, flyConnection
local _lIIllIlIII
local _IIIlllIIlI = {}
local _IlllIIIlIl = {}
local _IIlIlIlIII = {}

-- Создание GUI
local _lIlIlIllII = Instance.new("\083\099\114\101\101\110\071\117\105")
_lIlIlIllII.Name = "\085\108\116\105\109\097\116\101\067\104\105\116\077\101\110\117"
_lIlIlIllII.ResetOnSpawn = false
_lIlIlIllII.Parent = _IlIllIlllI:WaitForChild("\080\108\097\121\101\114\071\117\105")

-- Основное окно
local _IIllIIIIIl = Instance.new("\070\114\097\109\101")
_IIllIIIIIl.Size = UDim2.new(0x0, 0x190, 0x0, 0x1F4)
_IIllIIIIIl.Position = UDim2.new(0.5, -0xC8, 0.5, -0xFA)
_IIllIIIIIl.BackgroundColor3 = Color3.fromRGB(0x14, 0x14, 0x14)
_IIllIIIIIl.BackgroundTransparency = 0.1
_IIllIIIIIl.Active = true
_IIllIIIIIl.Draggable = true
_IIllIIIIIl.Parent = _lIlIlIllII

local _IlllllIIll = Instance.new("\085\073\067\111\114\110\101\114")
_IlllllIIll.CornerRadius = UDim.new(0x0, 0x8)
_IlllllIIll.Parent = _IIllIIIIIl

-- Заголовок
local _IlIllIlIII = Instance.new("\084\101\120\116\076\097\098\101\108")
_IlIllIlIII.Size = UDim2.new(0x1, 0x0, 0x0, 0x28)
_IlIllIlIII.BackgroundTransparency = 0x1
_IlIllIlIII.Text = "\55357\56448\032\085\076\084\073\077\065\084\069\032\067\072\073\084\032\55357\56448"
_IlIllIlIII.TextColor3 = Color3.fromRGB(0xFF, 0x32, 0x32)
_IlIllIlIII.Font = Enum.Font.GothamBold
_IlIllIlIII.TextSize = 0x18
_IlIllIlIII.Parent = _IIllIIIIIl

-- Контейнер для кнопок (ScrollingFrame)
local _IlIlIIIlII = Instance.new("\083\099\114\111\108\108\105\110\103\070\114\097\109\101")
_IlIlIIIlII.Size = UDim2.new(0x1, -0x14, 0x1, -0x50)
_IlIlIIIlII.Position = UDim2.new(0x0, 0xA, 0x0, 0x32)
_IlIlIIIlII.BackgroundTransparency = 0x1
_IlIlIIIlII.ScrollBarThickness = 0x8
_IlIlIIIlII.CanvasSize = UDim2.new(0x0, 0x0, 0x0, 0x0)
_IlIlIIIlII.Parent = _IIllIIIIIl

local _lIllIIlllI = Instance.new("\085\073\076\105\115\116\076\097\121\111\117\116")
_lIllIIlllI.Padding = UDim.new(0x0, 0x5)
_lIllIIlllI.HorizontalAlignment = Enum.HorizontalAlignment.Center
_lIllIIlllI.Parent = _IlIlIIIlII

-- Функция создания кнопки-переключателя
local function _IlIIlIIlIl(text, settingKey, callback)
    local _IIIIlIllII = Instance.new("\084\101\120\116\066\117\116\116\111\110")
    _IIIIlIllII.Size = UDim2.new(0x1, -0xA, 0x0, 0x23)
    _IIIIlIllII.BackgroundColor3 = Color3.fromRGB(0x28, 0x28, 0x28)
    _IIIIlIllII.Text = text .. "\058\032\079\070\070"
    _IIIIlIllII.TextColor3 = Color3.fromRGB(0xFF, 0xFF, 0xFF)
    _IIIIlIllII.Font = Enum.Font.Gotham
    _IIIIlIllII.TextSize = 0x10
    _IIIIlIllII.Parent = _IlIlIIIlII
    
    local _IIIIIlIlII = Instance.new("\085\073\067\111\114\110\101\114")
    _IIIIIlIlII.CornerRadius = UDim.new(0x0, 0x5)
    _IIIIIlIlII.Parent = _IIIIlIllII
    
    _IIIIlIllII.MouseButton1Click:Connect(function()
        _IllIlIlIIl[settingKey] = not _IllIlIlIIl[settingKey]
        _IIIIlIllII.Text = text .. "\058\032" .. (_IllIlIlIIl[settingKey] and "\079\078" or "\079\070\070")
        _IIIIlIllII.BackgroundColor3 = _IllIlIlIIl[settingKey] and Color3.fromRGB(0x0, 0x78, 0xFF) or Color3.fromRGB(0x28, 0x28, 0x28)
        if callback then callback(_IllIlIlIIl[settingKey]) end
    end)
    
    return _IIIIlIllII
end

-- Функция создания ползунка
local function _lllllIIlII(text, settingKey, min, max, suffix)
    local _lIIllllIlI = Instance.new("\070\114\097\109\101")
    _lIIllllIlI.Size = UDim2.new(0x1, -0xA, 0x0, 0x32)
    _lIIllllIlI.BackgroundTransparency = 0x1
    _lIIllllIlI.Parent = _IlIlIIIlII
    
    local _IlIlIlIllI = Instance.new("\084\101\120\116\076\097\098\101\108")
    _IlIlIlIllI.Size = UDim2.new(0x1, 0x0, 0x0, 0x14)
    _IlIlIlIllI.BackgroundTransparency = 0x1
    _IlIlIlIllI.Text = text .. "\058\032" .. tostring(_IllIlIlIIl[settingKey]) .. (suffix or "")
    _IlIlIlIllI.TextColor3 = Color3.fromRGB(0xC8, 0xC8, 0xC8)
    _IlIlIlIllI.Font = Enum.Font.Gotham
    _IlIlIlIllI.TextSize = 0xE
    _IlIlIlIllI.Parent = _lIIllllIlI
    
    local _lIIlIlIlll = Instance.new("\070\114\097\109\101")
    _lIIlIlIlll.Size = UDim2.new(0x1, 0x0, 0x0, 0xA)
    _lIIlIlIlll.Position = UDim2.new(0x0, 0x0, 0x0, 0x19)
    _lIIlIlIlll.BackgroundColor3 = Color3.fromRGB(0x50, 0x50, 0x50)
    _lIIlIlIlll.Parent = _lIIllllIlI
    
    local _lIIlIIllll = Instance.new("\070\114\097\109\101")
    _lIIlIIllll.Size = UDim2.new((_IllIlIlIIl[settingKey] - min) / (max - min), 0x0, 0x1, 0x0)
    _lIIlIIllll.BackgroundColor3 = Color3.fromRGB(0x0, 0xC8, 0xFF)
    _lIIlIIllll.BorderSizePixel = 0x0
    _lIIlIIllll.Parent = _lIIlIlIlll
    
    local _lllIIlIlIl = Instance.new("\084\101\120\116\066\117\116\116\111\110")
    _lllIIlIlIl.Size = UDim2.new(0x1, 0x0, 0x1, 0x0)
    _lllIIlIlIl.BackgroundTransparency = 0x1
    _lllIIlIlIl.Text = ""
    _lllIIlIlIl.Parent = _lIIlIlIlll
    
    local _IlIllIIIll = false
    _lllIIlIlIl.MouseButton1Down:Connect(function()
        _IlIllIIIll = true
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            _IlIllIIIll = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if _IlIllIIIll and input.UserInputType == Enum.UserInputType.MouseMovement then
            local _lIIIIIlllI = _lIIlIlIlll.AbsolutePosition
            local _llIIlIIIll = _lIIlIlIlll.AbsoluteSize.X
            local _IIIlIIllII = UserInputService:GetMouseLocation()
            local _lIIlIIIlII = math.clamp((_IIIlIIllII.X - _lIIIIIlllI.X) / _llIIlIIIll, 0x0, 0x1)
            local _llIllIllII = min + _lIIlIIIlII * (max - min)
            _IllIlIlIIl[settingKey] = _llIllIllII
            _IlIlIlIllI.Text = text .. "\058\032" .. math.floor(_llIllIllII * 0xA) / 0xA .. (suffix or "")
            _lIIlIIllll.Size = UDim2.new(_lIIlIIIlII, 0x0, 0x1, 0x0)
        end
    end)
end

-- Функция создания обычной кнопки
local function _lIIIlIIIlI(text, callback)
    local _IIIIlIllII = Instance.new("\084\101\120\116\066\117\116\116\111\110")
    _IIIIlIllII.Size = UDim2.new(0x1, -0xA, 0x0, 0x23)
    _IIIIlIllII.BackgroundColor3 = Color3.fromRGB(0x50, 0x0, 0x0)
    _IIIIlIllII.Text = text
    _IIIIlIllII.TextColor3 = Color3.fromRGB(0xFF, 0xFF, 0xFF)
    _IIIIlIllII.Font = Enum.Font.GothamBold
    _IIIIlIllII.TextSize = 0x10
    _IIIIlIllII.Parent = _IlIlIIIlII
    
    local _IIIIIlIlII = Instance.new("\085\073\067\111\114\110\101\114")
    _IIIIIlIlII.CornerRadius = UDim.new(0x0, 0x5)
    _IIIIIlIlII.Parent = _IIIIlIllII
    
    _IIIIlIllII.MouseButton1Click:Connect(callback)
end

-- ============================================
-- РЕАЛИЗАЦИЯ ФУНКЦИЙ
-- ============================================

-- God Mode (GoodMod) - бесконечное здоровье
local function _lIIIIIlIll(enabled)
    if enabled then
        local _llllIlIllI = _IlIllIlllI.Character
        if _llllIlIllI then
            local _IllIlIIlIl = _llllIlIllI:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
            if _IllIlIIlIl then
                _IllIlIIlIl.MaxHealth = math.huge
                _IllIlIIlIl.Health = _IllIlIIlIl.MaxHealth
            end
        end
        -- Постоянно восстанавливаем здоровье
        game:GetService("\082\117\110\083\101\114\118\105\099\101").Heartbeat:Connect(function()
            if _IllIlIlIIl.godMode and _IlIllIlllI.Character then
                local _llllllllIl = _IlIllIlllI.Character:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
                if _llllllllIl then
                    _llllllllIl.Health = _llllllllIl.MaxHealth
                end
            end
        end)
    end
end

-- Fly
local function _llIlllllll(enabled)
    if enabled then
        local _llllIlIllI = _IlIllIlllI.Character
        if not _llllIlIllI then return end
        local _IlIIIIIIll = _llllIlIllI:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
        local _IllIlIIlIl = _llllIlIllI:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
        if not _IlIIIIIIll or not _IllIlIIlIl then return end
        
        _IllIlIIlIl.PlatformStand = true
        
        _llllIIlllI = Instance.new("\066\111\100\121\071\121\114\111")
        _llllIIlllI.P = 9e4
        _llllIIlllI.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
        _llllIIlllI.CFrame = _IlIIIIIIll.CFrame
        _llllIIlllI.Parent = _IlIIIIIIll
        
        flyBodyVelocity = Instance.new("\066\111\100\121\086\101\108\111\099\105\116\121")
        flyBodyVelocity.Velocity = Vector3.new(0x0, 0x0, 0x0)
        flyBodyVelocity.MaxForce = Vector3.new(9e4, 9e4, 9e4)
        flyBodyVelocity.Parent = _IlIIIIIIll
        
        flyConnection = RunService.Heartbeat:Connect(function()
            if not _IllIlIlIIl.fly or not _llllIlIllI or not _IlIIIIIIll then
                _llIlllllll(false)
                return
            end
            local _lIlIlllIll = Vector3.new(
                (UserInputService:IsKeyDown(Enum.KeyCode.D) and 0x1 or 0x0) - (UserInputService:IsKeyDown(Enum.KeyCode.A) and 0x1 or 0x0),
                (UserInputService:IsKeyDown(Enum.KeyCode.E) and 0x1 or 0x0) - (UserInputService:IsKeyDown(Enum.KeyCode.Q) and 0x1 or 0x0),
                (UserInputService:IsKeyDown(Enum.KeyCode.W) and 0x1 or 0x0) - (UserInputService:IsKeyDown(Enum.KeyCode.S) and 0x1 or 0x0)
            )
            if _lIlIlllIll.Magnitude > 0x0 then
                _lIlIlllIll = _lIlIlllIll.Unit
            end
            local _lIlllllllI = _IIllIlIllI.CFrame
            local _lIllllIIll = (_lIlllllllI.LookVector * _lIlIlllIll.Z + _lIlllllllI.RightVector * _lIlIlllIll.X + _lIlllllllI.UpVector * _lIlIlllIll.Y) * _IllIlIlIIl.speedValue
            flyBodyVelocity.Velocity = _lIllllIIll
            _llllIIlllI.CFrame = _lIlllllllI
        end)
    else
        if _llllIIlllI then _llllIIlllI:Destroy() _llllIIlllI = nil end
        if flyBodyVelocity then flyBodyVelocity:Destroy() flyBodyVelocity = nil end
        if flyConnection then flyConnection:Disconnect() flyConnection = nil end
        local _llllIlIllI = _IlIllIlllI.Character
        if _llllIlIllI then
            local _llllllllIl = _llllIlIllI:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
            if _llllllllIl then _llllllllIl.PlatformStand = false end
        end
    end
end

-- Speed Hack (уже используется в fly и отдельно можно задать скорость бега)
local function _llIIIlIlIl()
    local _llllIlIllI = _IlIllIlllI.Character
    if _llllIlIllI then
        local _llllllllIl = _llllIlIllI:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
        if _llllllllIl then
            _llllllllIl.WalkSpeed = _IllIlIlIIl.speed and _IllIlIlIIl.speedValue or 0x10
        end
    end
end

-- Infinite Jump
local function _llllIlIIIl(enabled)
    if enabled then
        local _IIIlIIlllI
        _IIIlIIlllI = UserInputService.JumpRequest:Connect(function()
            if _IllIlIlIIl.infiniteJump and _IlIllIlllI.Character then
                local _llllllllIl = _IlIllIlllI.Character:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
                if _llllllllIl then
                    _llllllllIl:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end
        end)
        -- сохраняем соединение для отключения
        if not _IllIlIlIIl._jumpConn then _IllIlIlIIl._jumpConn = _IIIlIIlllI end
    else
        if _IllIlIlIIl._jumpConn then
            _IllIlIlIIl._jumpConn:Disconnect()
            _IllIlIlIIl._jumpConn = nil
        end
    end
end

-- Fling (бросает игроков)
local function _lIlllIIIlI(enabled)
    if enabled then
        -- Включаем флинг на каждого игрока
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= _IlIllIlllI and plr.Character then
                local _lIIIlllIIl = plr.Character:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
                if _lIIIlllIIl then
                    local _IIIlllIlll = Instance.new("\066\111\100\121\086\101\108\111\099\105\116\121")
                    _IIIlllIlll.Velocity = (_lIIIlllIIl.Position - _IlIllIlllI.Character.HumanoidRootPart.Position).Unit * _IllIlIlIIl.flingPower
                    _IIIlllIlll.MaxForce = Vector3.new(9e4, 9e4, 9e4)
                    _IIIlllIlll.Parent = _lIIIlllIIl
                    -- Сохраняем для отключения
                    if not _IllIlIlIIl._flingVels then _IllIlIlIIl._flingVels = {} end
                    table.insert(_IllIlIlIIl._flingVels, _IIIlllIlll)
                end
            end
        end
    else
        if _IllIlIlIIl._flingVels then
            for _, vel in ipairs(_IllIlIlIIl._flingVels) do
                vel:Destroy()
            end
            _IllIlIlIIl._flingVels = nil
        end
    end
end

-- AntiFling (защита от флинга)
local function _llllllllll(enabled)
    -- Заанкериваем части персонажа
    local _llllIlIllI = _IlIllIlllI.Character
    if _llllIlIllI then
        for _, part in ipairs(_llllIlIllI:GetDescendants()) do
            if part:IsA("\066\097\115\101\080\097\114\116") then
                part.Anchored = enabled
            end
        end
    end
end

-- Noclip
local function _lIlIlIlllI(enabled)
    if enabled then
        _lIIllIlIII = RunService.Stepped:Connect(function()
            if _IllIlIlIIl.noclip and _IlIllIlllI.Character then
                for _, part in ipairs(_IlIllIlllI.Character:GetDescendants()) do
                    if part:IsA("\066\097\115\101\080\097\114\116") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if _lIIllIlIII then
            _lIIllIlIII:Disconnect()
            _lIIllIlIII = nil
        end
        -- Возвращаем коллизию
        if _IlIllIlllI.Character then
            for _, part in ipairs(_IlIllIlllI.Character:GetDescendants()) do
                if part:IsA("\066\097\115\101\080\097\114\116") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- AntiJump (блокировка прыжка у себя)
local function _IIlllIIlll(enabled)
    local _llllIlIllI = _IlIllIlllI.Character
    if _llllIlIllI then
        local _llllllllIl = _llllIlIllI:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
        if _llllllllIl then
            _llllllllIl.JumpPower = enabled and 0x0 or _IllIlIlIIl.jumpPowerValue
            _llllllllIl.JumpHeight = enabled and 0x0 or (_IllIlIlIIl.jumpPowerValue / 0x5)
        end
    end
end

-- AntiLag (отключение визуальных эффектов, тумана и т.п.)
local function _IllIllllIl(enabled)
    if enabled then
        Lighting.FogEnd = 1e10
        Lighting.Brightness = 0x2
        Lighting.GlobalShadows = false
        workspace.CurrentCamera.FieldOfView = 0x78
    else
        Lighting:Reset()
        workspace.CurrentCamera.FieldOfView = 0x46
    end
end

-- ESP (подсветка игроков)
local function _IIIIIIIIII(enabled)
    if enabled then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= _IlIllIlllI and plr.Character then
                local _llIlIIIlll = Instance.new("\072\105\103\104\108\105\103\104\116")
                _llIlIIIlll.Name = "\069\083\080\095\072\105\103\104\108\105\103\104\116"
                _llIlIIIlll.Adornee = plr.Character
                _llIlIIIlll.FillColor = Color3.fromRGB(0xFF, 0x0, 0x0)
                _llIlIIIlll.OutlineColor = Color3.fromRGB(0xFF, 0xFF, 0xFF)
                _llIlIIIlll.Parent = plr.Character
                table.insert(_IIIlllIIlI, _llIlIIIlll)
            end
        end
        -- Добавляем для новых игроков
        local _IlIIllllII = Players.PlayerAdded:Connect(function(newPlr)
            newPlr.CharacterAdded:Connect(function(_llllIlIllI)
                if _IllIlIlIIl.esp then
                    local _llIlIIIlll = Instance.new("\072\105\103\104\108\105\103\104\116")
                    _llIlIIIlll.Name = "\069\083\080\095\072\105\103\104\108\105\103\104\116"
                    _llIlIIIlll.Adornee = _llllIlIllI
                    _llIlIIIlll.FillColor = Color3.fromRGB(0xFF, 0x0, 0x0)
                    _llIlIIIlll.OutlineColor = Color3.fromRGB(0xFF, 0xFF, 0xFF)
                    _llIlIIIlll.Parent = _llllIlIllI
                    table.insert(_IIIlllIIlI, _llIlIIIlll)
                end
            end)
        end)
        table.insert(_IIIlllIIlI, _IlIIllllII)
    else
        for _, obj in ipairs(_IIIlllIIlI) do
            pcall(function() obj:Destroy() end)
        end
        _IIIlllIIlI = {}
        -- Удаляем все хайлайты
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr.Character then
                local _llIlIIIlll = plr.Character:FindFirstChild("\069\083\080\095\072\105\103\104\108\105\103\104\116")
                if _llIlIIIlll then _llIlIIIlll:Destroy() end
            end
        end
    end
end

-- LagServer (визуальный ад)
local function _lIlIIllIII(enabled)
    if enabled then
        -- Поджигаем всех игроков
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= _IlIllIlllI and plr.Character then
                local _lIIIlllIIl = plr.Character:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
                if _lIIIlllIIl then
                    local _lIIIIllIlI = Instance.new("\080\097\114\116")
                    _lIIIIllIlI.Name = "\076\097\103\083\101\114\118\101\114\070\105\114\101\080\097\114\116"
                    _lIIIIllIlI.Size = Vector3.new(0x2, 0x2, 0x2)
                    _lIIIIllIlI.Position = _lIIIlllIIl.Position
                    _lIIIIllIlI.Anchored = true
                    _lIIIIllIlI.CanCollide = false
                    _lIIIIllIlI.Transparency = 0x1
                    _lIIIIllIlI.Parent = workspace
                    
                    local _lIlIIIIlll = Instance.new("\070\105\114\101")
                    _lIlIIIIlll.Parent = _lIIIIllIlI
                    _lIlIIIIlll.Size = 0xA
                    _lIlIIIIlll.Heat = 0x14
                    
                    -- Двигаем за игроком
                    local _llIllIIIIl = RunService.Heartbeat:Connect(function()
                        if plr.Character and plr.Character:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116") then
                            _lIIIIllIlI.Position = plr.Character.HumanoidRootPart.Position
                        else
                            _lIIIIllIlI:Destroy()
                            _llIllIIIIl:Disconnect()
                        end
                    end)
                    table.insert(_IlllIIIlIl, _llIllIIIIl)
                    table.insert(_IIlIlIlIII, _lIIIIllIlI)
                end
            end
        end
        
        -- Меняем цвета всех частей на красный/черный
        local _lllIIlllll = RunService.Heartbeat:Connect(function()
            for _, part in ipairs(workspace:GetDescendants()) do
                pcall(function()
                    if part:IsA("\066\097\115\101\080\097\114\116") and not part:IsA("\084\101\114\114\097\105\110") and part.Name ~= "\076\097\103\083\101\114\118\101\114\070\105\114\101\080\097\114\116" then
                        if math.random() > 0.5 then
                            part.Color = Color3.fromRGB(0xFF, 0x0, 0x0)
                        else
                            part.Color = Color3.fromRGB(0x0, 0x0, 0x0)
                        end
                        part.Material = Enum.Material.Neon
                    end
                end)
            end
        end)
        table.insert(_IlllIIIlIl, _lllIIlllll)
    else
        for _, con in ipairs(_IlllIIIlIl) do
            con:Disconnect()
        end
        _IlllIIIlIl = {}
        for _, _lIIIIllIlI in ipairs(_IIlIlIlIII) do
            _lIIIIllIlI:Destroy()
        end
        _IIlIlIlIII = {}
    end
end

-- Создание элементов меню
_IlIIlIIlIl("\55357\56490\032\071\111\100\032\077\111\100\101", "\103\111\100\077\111\100\101", _lIIIIIlIll)
_IlIIlIIlIl("\55357\56650\65039\032\070\108\121", "\102\108\121", _llIlllllll)
_IlIIlIIlIl("\9889\032\083\112\101\101\100\032\072\097\099\107", "\115\112\101\101\100", function() _llIIIlIlIl() end)
_IlIIlIIlIl("\55358\56728\032\073\110\102\105\110\105\116\101\032\074\117\109\112", "\105\110\102\105\110\105\116\101\074\117\109\112", _llllIlIIIl)
_IlIIlIIlIl("\55356\57088\032\070\108\105\110\103", "\102\108\105\110\103", _lIlllIIIlI)
_IlIIlIIlIl("\55357\57057\65039\032\065\110\116\105\070\108\105\110\103", "\097\110\116\105\070\108\105\110\103", _llllllllll)
_IlIIlIIlIl("\55357\56443\032\078\111\099\108\105\112", "\110\111\099\108\105\112", _lIlIlIlllI)
_IlIIlIIlIl("\55357\57003\032\065\110\116\105\074\117\109\112", "\097\110\116\105\074\117\109\112", _IIlllIIlll)
_IlIIlIIlIl("\55358\56825\032\065\110\116\105\076\097\103", "\097\110\116\105\076\097\103", _IllIllllIl)
_IlIIlIIlIl("\55357\56385\65039\032\069\083\080", "\101\115\112", _IIIIIIIIII)

-- Ползунки
_lllllIIlII("\083\112\101\101\100", "\115\112\101\101\100\086\097\108\117\101", 0x10, 0x1F4, "")
_lllllIIlII("\074\117\109\112\032\080\111\119\101\114", "\106\117\109\112\080\111\119\101\114\086\097\108\117\101", 0x32, 0x1F4, "")
_lllllIIlII("\070\108\105\110\103\032\080\111\119\101\114", "\102\108\105\110\103\080\111\119\101\114", 0x1F4, 0x2710, "")

-- Кнопка LagServer
_lIIIlIIIlI("\55357\56613\032\076\065\071\032\083\069\082\086\069\082\032\55357\56613", function()
    _IllIlIlIIl.lagServer = not _IllIlIlIIl.lagServer
    _lIlIIllIII(_IllIlIlIIl.lagServer)
    -- Меняем текст кнопки (динамически)
    -- Для этого нужно получить саму кнопку, но для простоты оставим как есть
end)

-- Кнопка Jump (большой прыжок)
_lIIIlIIIlI("\55358\56757\032\083\085\080\069\082\032\074\085\077\080", function()
    local _llllIlIllI = _IlIllIlllI.Character
    if _llllIlIllI then
        local _llllllllIl = _llllIlIllI:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
        if _llllllllIl then
            _llllllllIl.JumpPower = _IllIlIlIIl.jumpPowerValue
            _llllllllIl:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Обновление CanvasSize
_lIllIIlllI:GetPropertyChangedSignal("\065\098\115\111\108\117\116\101\067\111\110\116\101\110\116\083\105\122\101"):Connect(function()
    _IlIlIIIlII.CanvasSize = UDim2.new(0x0, 0x0, 0x0, _lIllIIlllI.AbsoluteContentSize.Y + 0xA)
end)

-- Инициализация
print("\9989\032\085\108\116\105\109\097\116\101\032\067\104\105\116\032\077\101\110\117\032\108\111\097\100\101\100\033\032\069\110\106\111\121\046")
 end)(...)
