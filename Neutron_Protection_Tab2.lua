local StarterGui = game:GetService("StarterGui")

local function notify(title, message)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = tostring(title),
            Text = tostring(message),
            Duration = 3
        })
    end)
end


local success, Library = pcall(function()
    return loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/jsjdjsjdjdkdjdjdjsjdjd-tech/fantastic-barnacle/refs/heads/main/eakaa.txt"
    ))()
end)

if not success or not Library then
    warn(" failed to load")
    return
end

local Window = Library:MakeWindow({
    Title = "Neutron جزء ثاني",
    SubTitle = ""
})

pcall(function()
    Window:AddMinimizeButton({
        Button = {
            Image = "rbxassetid://97034166252900",
            BackgroundTransparency = 0,
            Size = UDim2.fromOffset(30, 30)
        },
        Corner = {
            CornerRadius = UDim.new(1, 0)
        }
    })
end)

local Tab = Window:MakeTab({
    Title = "تشفير",
    Icon = "rbxassetid://4483362458"
})

Tab:AddSection("ترميز قابل للعكس")

local inputText = ""
local outputText = ""

local function trim(value)
    return tostring(value or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function toHex(value)
    local result = table.create(#value * 2)
    for i = 1, #value do
        result[#result + 1] = string.format("%02x", string.byte(value, i))
    end
    return table.concat(result)
end

local function encode(source)
    local sourceText = trim(source)
    if sourceText == "" then
        return nil
    end

    if sourceText:match("^https?://") then
        sourceText = string.format(
            "loadstring(game:HttpGet(%q))()",
            sourceText
        )
    end

    local key = math.random(7, 61)
    local encrypted = table.create(#sourceText)

    for i = 1, #sourceText do
        local byteValue = string.byte(sourceText, i)
        encrypted[i] = string.char((byteValue + key + i) % 256)
    end

    local data = toHex(table.concat(encrypted))

    return string.format([[
local _K,_D=%d,%q
local _O={}
for _I=1,#_D,2 do
    local _V=tonumber(_D:sub(_I,_I+1),16)
    if not _V then return end
    _O[#_O+1]=string.char((_V-_K-((_I+1)/2))%%256)
end
local _F=loadstring(table.concat(_O))
if _F then
    _F()
end
]], key, data)
end

local function copyToClipboard(text)
    local clipboard = setclipboard or toclipboard
    if type(clipboard) ~= "function" then
        return false
    end

    return pcall(function()
        clipboard(text)
    end)
end

Tab:AddTextBox({
    Name = "الكود أو الرابط",
    Description = "ضع السكربت أو الرابط هنا",
    PlaceholderText = "الصق الكود هنا",
    ClearText = false,
    Callback = function(value)
        inputText = value or ""
    end
})

local OutputBox = Tab:AddParagraph({
    Title = "الناتج المشفر",
    Text = "لم يتم إنشاء ناتج بعد."
})

Tab:AddButton({
    Name = "تشفير",
    Description = "إنشاء سكربت قابل للتنفيذ بعد الترميز",
    Callback = function()
        local result = encode(inputText)
        if not result then
            notify("تنبيه", "أدخل كوداً أو رابطاً أولاً.")
            return
        end

        outputText = result
        OutputBox:Set("تم إنشاء الناتج. افتح قسم النص وانسخه من زر النسخ.", result)
        notify("تم الترميز", "تم إنشاء الناتج بنجاح.")
    end
})

Tab:AddButton({
    Name = "نسخ السكربت الناتج",
    Description = "نسخ الناتج إلى الحافظة",
    Callback = function()
        if outputText == "" then
            notify("ترميز", "نفّذ الترميز أولاً.")
            return
        end

        local copied = copyToClipboard(outputText)
        notify(
            copied and "تم النسخ" or "تنبيه",
            copied and "تم نسخ الناتج إلى الحافظة." or "بيئتك لا تدعم النسخ التلقائي."
        )
    end
})

Tab:AddButton({
    Name = "حفظ السكربت الناتج",
    Description = "حفظ الناتج في ملف Lua",
    Callback = function()
        if outputText == "" then
            notify("حفظ", "نفّذ الترميز أولاً.")
            return
        end

        local fileName = "Neutron_" .. tostring(os.time()) .. ".lua"
        if type(writefile) == "function" then
            local saved = pcall(function()
                writefile(fileName, outputText)
            end)

            if saved then
                notify("تم الحفظ", "حُفظ باسم: " .. fileName)
                return
            end
        end

        if copyToClipboard(outputText) then
            notify("نسخ بديل", "لم يدعم الحفظ؛ تم نسخ الناتج إلى الحافظة.")
        else
            notify("تعذر الحفظ", "بيئتك لا تدعم writefile أو النسخ.")
        end
    end
})

local Tab1 = Window:MakeTab({
    Title = "الحقوق",
    Icon = "rbxassetid://74495119875093"
})

Tab1:AddSection({
    "حقوق"
})


Tab1:AddButton({
    Name = "اضغط هنا لنسخ",
    Desc = "",
    Icon = "rbxassetid://74495119875093",
    IconTransparency = 0.2,

    Callback = function()
        setclipboard("yytggyygfgggtt")
        print("تم نسخ الحساب")
    end
})



Tab1:AddButton({
    Name = "اضغط هنا لنسخ",
    Desc = "",
    Icon = "rbxassetid://74495119875093",
    IconTransparency = 0.2,

    Callback = function()
        setclipboard("Ahmed 333")
        print("تم نسخ الحساب")
    end
})

local TabAnti = Window:MakeTab({"مضاد", "rbxassetid://77109194214659"})
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = nil
local humanoid = nil
local root = nil

local invisible = false
local savedParts = {}

local function cacheParts()
	savedParts = {}
	for _,v in ipairs(character:GetDescendants()) do
		if v:IsA("BasePart") and v.Transparency < 1 then
			table.insert(savedParts, v)
		end
	end
end

local function setInvisible(state)
	invisible = state
	for _,p in ipairs(savedParts) do
		if invisible then
			p.Transparency = 0.5
		else
			p.Transparency = 0
		end
	end
end

local function onCharacter(char)
	character = char
	humanoid = char:WaitForChild("Humanoid")
	root = char:WaitForChild("HumanoidRootPart")
	cacheParts()
	setInvisible(false)
end

player.CharacterAdded:Connect(onCharacter)
if player.Character then
	onCharacter(player.Character)
end

RunService.Heartbeat:Connect(function()
	if invisible and root and humanoid then
		local oldCF = root.CFrame
		local oldOffset = humanoid.CameraOffset
		local newCF = oldCF * CFrame.new(0, -200000, 0)
		local rel = newCF:ToObjectSpace(CFrame.new(oldCF.Position)).Position
		root.CFrame = newCF
		humanoid.CameraOffset = rel
		RunService.RenderStepped:Wait()
		root.CFrame = oldCF
		humanoid.CameraOffset = oldOffset
	end
end)

TabAnti:AddToggle({
	Name = "مضاد للانفجار",
	Default = false,
	Callback = function(v)
		setInvisible(v)
	end
})
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local RS=game:GetService("ReplicatedStorage")
local LocalPlayer=Players.LocalPlayer

local Remotes = RS:FindFirstChild("Remotes")
local resetRemote = Remotes and Remotes:FindFirstChild("ResetCharacterAppearance")
local enabled = false

local function getAccSet(desc)
    local t={}
    for _,a in ipairs(desc:GetAccessories(true)) do
        if a.AssetId then t[a.AssetId]=true end
    end
    return t
end

local function countMatch(a,b)
    local c=0
    for id in pairs(a) do
        if b[id] then c+=1 end
    end
    return c
end
local function tweenTo(plr)
    if not (plr.Character and LocalPlayer.Character) then return end
    local hrp=LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local thrp=plr.Character:FindFirstChild("HumanoidRootPart")
    if not (hrp and thrp) then return end
    TweenService:Create(hrp,TweenInfo.new(0.2,Enum.EasingStyle.Linear),{CFrame=thrp.CFrame}):Play()
end
local function watch(plr)
    if plr==LocalPlayer then return end
    task.spawn(function()
        while enabled and plr.Parent do
            if plr.Character and LocalPlayer.Character then
                local lhum=LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                local thum=plr.Character:FindFirstChildOfClass("Humanoid")
                if lhum and thum then
                    local lset=getAccSet(lhum:GetAppliedDescription())
                    local tset=getAccSet(thum:GetAppliedDescription())
                    if countMatch(lset,tset)>=3 then
                        if resetRemote then
                            resetRemote:FireServer()
                        end
                        task.wait(0.1)
                        tweenTo(plr)
                        task.wait(1)
                    end
                end
            end
            task.wait(0.2)
        end
    end)
end
TabAnti:AddToggle({
    Name="مضاد نسخ",
    Default=false,
    Callback=function(v)
        enabled=v
        if v then
            for _,p in ipairs(Players:GetPlayers()) do watch(p) end
            Players.PlayerAdded:Connect(watch)
        end
    end
})
--[[
TabAnti:AddToggle({
    Name = "",
    Description = "",
    Default = false,
    Callback = function(Value)
        getgenv().ED_AntiKick = getgenv().ED_AntiKick or {}
        getgenv().ED_AntiKick.Enabled = Value

        if Value then
        
            local getgenv, getnamecallmethod, hookmetamethod, hookfunction, newcclosure, checkcaller, lower, gsub = getgenv, getnamecallmethod, hookmetamethod, hookfunction, newcclosure, checkcaller, string.lower, string.gsub

            if getgenv().ED_AntiKick.__loaded then return end
            getgenv().ED_AntiKick.__loaded = true

            local cloneref = cloneref or function(...) return ... end
            local clonefunction = clonefunction or function(...) return ... end

            local Players = cloneref(game:GetService("Players"))
            local LocalPlayer = cloneref(Players.LocalPlayer)
            local StarterGui = cloneref(game:GetService("StarterGui"))
            local SetCore = clonefunction(StarterGui.SetCore)
            local FindFirstChild = clonefunction(game.FindFirstChild)

            local CompareInstances = function(a, b)
                return typeof(a) == "Instance" and typeof(b) == "Instance"
            end

            local CanCastToSTDString = function(...)
                return pcall(FindFirstChild, game, ...)
            end

            getgenv().ED_AntiKick.SendNotifications = true
            getgenv().ED_AntiKick.CheckCaller = true

            local OldNamecall; OldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(...)
                local self, msg = ...
                local method = getnamecallmethod()

                if ((getgenv().ED_AntiKick.CheckCaller and not checkcaller()) or true)
                    and CompareInstances(self, LocalPlayer)
                    and gsub(method, "^%l", string.upper) == "Kick"
                    and getgenv().ED_AntiKick.Enabled then
                    
                    if CanCastToSTDString(msg) and getgenv().ED_AntiKick.SendNotifications then
                        SetCore(StarterGui, "SendNotification", {
                            Title = "Neutron",
                            Text = "انت محمي من الطرد",
                            Icon = "rbxassetid://132309954224617",
                            Duration = 2
                        })
                    end
                    return
                end

                return OldNamecall(...)
            end))

            local OldKick; OldKick = hookfunction(LocalPlayer.Kick, newcclosure(function(...)
                local self, msg = ...
                if ((getgenv().ED_AntiKick.CheckCaller and not checkcaller()) or true)
                    and CompareInstances(self, LocalPlayer)
                    and getgenv().ED_AntiKick.Enabled then

                    if CanCastToSTDString(msg) and getgenv().ED_AntiKick.SendNotifications then
                        SetCore(StarterGui, "SendNotification", {
                            Title = "Neutron",
                            Text = "طرد تم منعه",
                            Icon = "rbxassetid://132309954224617",
                            Duration = 2
                        })
                    end
                    return
                end
            end))

            pcall(function()
                StarterGui:SetCore("SendNotification", {
                    Title = "Neutron",
                    Text = "مضاد الطرد مفعل",
                    Icon = "rbxassetid://132309954224617",
                    Duration = 3
                })
            end)
        else
            pcall(function()
                StarterGui:SetCore("SendNotification", {
                    Title = "Neutron",
                    Text = "مضاد طرد معطل",
                    Icon = "rbxassetid://132309954224617",
                    Duration = 3
                })
            end)
        end
    end
})
]]
local conexaoAutoRemocao
local alvo = "1Gu1nSound1s"
local objetosRestaurados = {} 

local function removerAlvo()
    for _, obj in ipairs(game:GetDescendants()) do
        if obj.Name == alvo then
            pcall(function()
                local clone = obj:Clone()
                local parentOriginal = obj.Parent
                table.insert(objetosRestaurados, {Clone = clone, Parent = parentOriginal})
                obj:Destroy()
            end)
        end
    end
end

local function restaurarAlvo()
    for _, dados in ipairs(objetosRestaurados) do
        pcall(function()
            dados.Clone.Parent = dados.Parent
        end)
    end
    objetosRestaurados = {}
end

TabAnti:AddToggle({
    Name = "أداة الحماية من المتصيدين",
    Description = "",
    Default = false,
    Callback = function(v)
        if v then
            removerAlvo()
            conexaoAutoRemocao = game.DescendantAdded:Connect(function(obj)
                if obj.Name == alvo then
                    task.wait(0.1)
                    pcall(function()
                        local clone = obj:Clone()
                        local parentOriginal = obj.Parent
                        table.insert(objetosRestaurados, {Clone = clone, Parent = parentOriginal})
                        obj:Destroy()
                    end)
                end
            end)
        else
            if conexaoAutoRemocao then
                conexaoAutoRemocao:Disconnect()
                conexaoAutoRemocao = nil
            end
            restaurarAlvo()
        end
    end
})
--[[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local lastSafePos = Vector3.new(-26.09, 2.79, 6.11)
local avoidConn

TabAnti:AddToggle({
    Name = "مضاد فويد",
    Description = "",
    Default = false,
    Callback = function(Value)
        if avoidConn then
            avoidConn:Disconnect()
            avoidConn = nil
        end

        if Value then
            avoidConn = RunService.Stepped:Connect(function()
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local pos = hrp.Position

                if pos.Y > -20 and pos.Y < 1000 and math.abs(pos.X) < 2000 and math.abs(pos.Z) < 2000 then
                    lastSafePos = pos
                end

                if pos.Y < -50 or pos.Y > 1500 or math.abs(pos.X) > 3000 or math.abs(pos.Z) > 3000 then
                    hrp.CFrame = CFrame.new(lastSafePos)

                    pcall(function()
                        game.StarterGui:SetCore("SendNotification", {
                            Title = "Neutron",
                            Text = "انت محمي",
                            Duration = 2
                        })
                    end)
                end
            end)
        end
    end
})
]]
local LocalPlayer = game:GetService("Players").LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local backupTables = {
    Vehicles = {},
    Canoes = {},
    Jets = {},
    Helis = {},
    Balls = {}
}

local TeleportCarro = {}
function TeleportCarro:MostrarNotificacao(msg)
    print("Neutron "..msg)
end

local function AntiFlingLoop(name, getFolderFunc)
    local active = false
    task.spawn(function()
        while true do
            if active and LocalPlayer.Character then
                local folder = getFolderFunc()
                if folder then
                    for _, item in ipairs(folder:GetChildren()) do
                        local isMine = false
                        if name == "Vehicles" then
                            for _, seat in ipairs(item:GetDescendants()) do
                                if (seat:IsA("VehicleSeat") or seat:IsA("Seat")) and seat.Occupant and seat.Occupant.Parent == LocalPlayer.Character then
                                    isMine = true
                                    break
                                end
                            end
                        elseif name == "Canoes" then
                            local owner = item:FindFirstChild("Owner")
                            isMine = owner and owner.Value == LocalPlayer
                        elseif name == "Jets" or name == "Helis" then
                            isMine = item.Name == LocalPlayer.Name
                        end
                        if not isMine then
                            table.insert(backupTables[name], item:Clone())
                            item:Destroy()
                        end
                    end
                end
            end
            task.wait(0.03)
        end
    end)
    return function(state)
        active = state
        TeleportCarro:MostrarNotificacao(name.." "..(state and "ativado!" or "desativado!"))
        if not state then
            for _, item in ipairs(backupTables[name]) do
                local parentFolder = getFolderFunc()
                if parentFolder then item.Parent = parentFolder end
            end
            backupTables[name] = {}
        end
    end
end
TabAnti:AddToggle({
    Name = "مضاد",
    Description = "",
    Default = false,
    Callback = AntiFlingLoop("Vehicles", function()
        return Workspace:FindFirstChild("Vehicles")
    end)
})
TabAnti:AddToggle({
    Name = "مضاد قارب",
    Description = "",
    Default = false,
    Callback = AntiFlingLoop("Canoes", function()
        local workspaceCom = Workspace:FindFirstChild("WorkspaceCom")
        return workspaceCom and workspaceCom:FindFirstChild("001_CanoeStorage")
    end)
})

TabAnti:AddToggle({
    Name = "مدري",
    Description = "",
    Default = false,
    Callback = AntiFlingLoop("Jets", function()
        local folder = Workspace:FindFirstChild("WorkspaceCom")
        if folder and folder:FindFirstChild("001_Airport") then
            local storage = folder["001_Airport"]:FindFirstChild("AirportHanger")
            if storage then return storage:FindFirstChild("001_JetStorage") and storage["001_JetStorage"]:FindFirstChild("JetAirport") end
        end
    end)
})
TabAnti:AddToggle({
    Name = "طائرة هليكوبتر",
    Description = "",
    Default = false,
    Callback = AntiFlingLoop("Helis", function()
        local folder = Workspace:FindFirstChild("WorkspaceCom")
        return folder and folder:FindFirstChild("001_HeliStorage") and folder["001_HeliStorage"]:FindFirstChild("PoliceStationHeli")
    end)
})
TabAnti:AddToggle({
    Name = "كرة مانعة للرمي",
    Description = "",
    Default = false,
    Callback = AntiFlingLoop("Balls", function()
        local folder = Workspace:FindFirstChild("WorkspaceCom")
        return folder and folder:FindFirstChild("001_SoccerBalls")
    end)
})
local antiSitActive = false
TabAnti:AddToggle({
    Name = "مضاد جلوس",
    Description = "",
    Default = false,
    Callback = function(state)
        antiSitActive = state
        TeleportCarro:MostrarNotificacao("Anti Sit "..(state and "ativado!" or "desativado!"))
        task.spawn(function()
            while antiSitActive and LocalPlayer.Character do
                local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                    if humanoid:GetState() == Enum.HumanoidStateType.Seated then
                        humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                    end
                end
                task.wait(0.05)
            end
            if not antiSitActive then
                local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                end
            end
        end)
    end
})
TabAnti:AddToggle({
    Name = "مضاد للتأخير",
    Description = "",
    Default = false,
    Callback = function(state)
        local Players = game:GetService("Players")
        local dedupLock = {}
        local IGNORED_PLAYER

        if not state then return end

        local function marcarIgnorado(player)
            IGNORED_PLAYER = player
        end

        local function isTargetTool(inst)
            return inst:IsA("Tool")
        end

        local function gatherTools(player)
            local found = {}
            local containers = {}
            if player.Character then table.insert(containers, player.Character) end
            local backpack = player:FindFirstChildOfClass("Backpack")
            if backpack then table.insert(containers, backpack) end
            local sg = player:FindFirstChild("StarterGear")
            if sg then table.insert(containers, sg) end
            for _, container in ipairs(containers) do
                for _, child in ipairs(container:GetChildren()) do
                    if isTargetTool(child) then table.insert(found, child) end
                end
            end
            return found
        end

        local function dedupePlayer(player)
            if player == IGNORED_PLAYER then return end
            if dedupLock[player] then return end
            dedupLock[player] = true
            local tools = gatherTools(player)
            if #tools > 1 then
                for i = 2, #tools do pcall(function() tools[i]:Destroy() end) end
            end
            dedupLock[player] = false
        end

        local function hookPlayer(player)
            if not IGNORED_PLAYER then marcarIgnorado(player) end
            task.defer(dedupePlayer, player)
            local function setupChar(char)
                task.delay(0.5, function() dedupePlayer(player) end)
                char.ChildAdded:Connect(function(child)
                    if isTargetTool(child) then task.delay(0.1, function() dedupePlayer(player) end) end
                end)
            end
            if player.Character then setupChar(player.Character) end
            player.CharacterAdded:Connect(setupChar)
            local backpack = player:WaitForChild("Backpack", 10)
            if backpack then
                backpack.ChildAdded:Connect(function(child)
                    if isTargetTool(child) then task.delay(0.1, function() dedupePlayer(player) end) end
                end)
            end
            local sg = player:FindFirstChild("StarterGear") or player:WaitForChild("StarterGear", 10)
            if sg then
                sg.ChildAdded:Connect(function(child)
                    if isTargetTool(child) then task.delay(0.1, function() dedupePlayer(player) end) end
                end)
            end
        end

        Players.PlayerAdded:Connect(hookPlayer)
        for _, plr in ipairs(Players:GetPlayers()) do hookPlayer(plr) end

        task.spawn(function()
            while state do
                for _, plr in ipairs(Players:GetPlayers()) do dedupePlayer(plr) end
                task.wait(2)
            end
        end)
    end
})

local TabXO = Window:MakeTab({
    Title = "لعب",
    Icon = "rbxassetid://74495119875093"
})

local Container = TabXO.Cont

assert(Container, "XO tab container  found")



local Status = Instance.new("TextLabel")

Status.Size = UDim2.new(1, -20, 0, 35)
Status.BackgroundTransparency = 1
Status.Text = ""
Status.TextColor3 = Color3.new(1, 1, 1)
Status.TextSize = 18
Status.Font = Enum.Font.GothamBold
Status.LayoutOrder = -1
Status.Parent = Container



local Board = Instance.new("Frame")

Board.Name = "NeutronXOBoard"
Board.Size = UDim2.fromOffset(294, 294)
Board.BackgroundTransparency = 1
Board.BorderSizePixel = 0
Board.Parent = Container

local Grid = Instance.new("UIGridLayout")

Grid.CellSize = UDim2.fromOffset(94, 94)
Grid.CellPadding = UDim2.fromOffset(6, 6)
Grid.Parent = Board

local Cells = {}
local Buttons = {}

local GameOver = false
local Busy = false
local RoundId = 0



local Lines = {
    {1,2,3},
    {4,5,6},
    {7,8,9},
    {1,4,7},
    {2,5,8},
    {3,6,9},
    {1,5,9},
    {3,5,7}
}

local function CheckWinner(B)

    for _, L in ipairs(Lines) do

        if B[L[1]] ~= "" and
        B[L[1]] == B[L[2]] and
        B[L[2]] == B[L[3]] then

            return B[L[1]]
        end
    end

    for i = 1, 9 do
        if B[i] == "" then
            return nil
        end
    end

    return "DRAW"
end



local function Minimax(B, IsMax, Depth)

    local Result = CheckWinner(B)

    if Result == "O" then
        return 10 - Depth
    elseif Result == "X" then
        return Depth - 10
    elseif Result == "DRAW" then
        return 0
    end

    local Best = IsMax and -math.huge or math.huge

    for i = 1, 9 do

        if B[i] == "" then

            B[i] = IsMax and "O" or "X"

            local Score = Minimax(B, not IsMax, Depth + 1)

            B[i] = ""

            if IsMax then
                Best = math.max(Best, Score)
            else
                Best = math.min(Best, Score)
            end
        end
    end

    return Best
end



local function UpdateGame()

    local Result = CheckWinner(Cells)

    if Result then

        GameOver = true

        if Result == "X" then
            Status.Text = "فزت! X"
        elseif Result == "O" then
            Status.Text = ""
        else
            Status.Text = "تعادل!"
        end
    end

    return Result
end



local function AIMove(CurrentRound)

    if GameOver or CurrentRound ~= RoundId then
        Busy = false
        return
    end

    local BestScore = -math.huge
    local BestMove

    for i = 1, 9 do

        if Cells[i] == "" then

            Cells[i] = "O"

            local Score = Minimax(Cells, false, 0)

            Cells[i] = ""

            if Score > BestScore then
                BestScore = Score
                BestMove = i
            end
        end
    end

    if BestMove and CurrentRound == RoundId then

        Cells[BestMove] = "O"

        Buttons[BestMove].Text = "O"
        Buttons[BestMove].TextColor3 =
            Color3.fromRGB(255, 55, 55)

        UpdateGame()
    end

    Busy = false
end



local function PlayerMove(Index)

    if GameOver or Busy or Cells[Index] ~= "" then
        return
    end

    Cells[Index] = "X"

    Buttons[Index].Text = "X"
    Buttons[Index].TextColor3 =
        Color3.fromRGB(255, 255, 255)

    local Result = UpdateGame()

    if Result then
        return
    end

    Busy = true
    Status.Text = ""

    local CurrentRound = RoundId

    task.delay(0.35, function()
        AIMove(CurrentRound)
    end)
end



for i = 1, 9 do

    Cells[i] = ""

    local Button = Instance.new("TextButton")

    Button.Name = "Cell_" .. i
    Button.Text = ""

    Button.BackgroundColor3 =
        Color3.fromRGB(32, 32, 35)

    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 55
    Button.Font = Enum.Font.GothamBold
    Button.AutoButtonColor = true
    Button.Parent = Board

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 12)

    local Stroke = Instance.new("UIStroke")

    Stroke.Color = Color3.fromRGB(120, 0, 0)
    Stroke.Thickness = 2
    Stroke.Parent = Button

    Buttons[i] = Button

    Button.Activated:Connect(function()
        PlayerMove(i)
    end)
end



local Reset = Instance.new("TextButton")

Reset.Name = "ResetGame"
Reset.Size = UDim2.fromOffset(190, 40)

Reset.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
Reset.Text = "إعادة اللعب"

Reset.TextColor3 = Color3.new(1, 1, 1)
Reset.TextSize = 17
Reset.Font = Enum.Font.GothamBold

Reset.LayoutOrder = 101
Reset.Parent = Container

Instance.new("UICorner", Reset).CornerRadius =
    UDim.new(0, 9)

Reset.Activated:Connect(function()

    RoundId = RoundId + 1

    for i = 1, 9 do
        Cells[i] = ""
        Buttons[i].Text = ""
    end

    GameOver = false
    Busy = false

    Status.Text = ""
end)


local Music = Window:MakeTab({
    "أغاني",
    "music"
})

Music:AddSection({"قائمة الأغاني"})

local audios = {
    {Name="ويلي عليك جيسوس",ID=78275845721592},
    {Name="مع حضورك",ID=131507511127909},
    {Name="شيعي",ID=98224127892587},
    {Name="حب مصري",ID=93620598835551},
    {Name="أغنية عراقية حلوة",ID=131004009162099},
    {Name="كول كيت",ID=140669499902711},
    {Name="كول كيت 2",ID=139367771068406},
    {Name="كول كيت 3",ID=123143562570662},
    {Name="جيسوس",ID=133067829899505},
    {Name="زيج",ID=104478883440821},
    {Name="زيج 2",ID=133962296796228},
    {Name="زيج 3",ID=105442118832453},
    {Name="زيج 4",ID=71821187152692},
    {Name="زيج 5",ID=93282565562047},
    {Name="صوت بدون اسم 1",ID=123143562570662},
    {Name="صوت بدون اسم 2",ID=9125054220},
    {Name="سونك",ID=2496367477},
    {Name="توبيرز 1",ID=270145703},
    {Name="توبيرز 2",ID=18131809532},
    {Name="ضحكة جون",ID=130759239},
    {Name="صوت غريب",ID=6549021381},
    {Name="صرخة",ID=80156405968805},
    {Name="صوت غريب 2",ID=7705506391},
    {Name="آآآه",ID=7772283448},
    {Name="ضربة",ID=7129073354},
    {Name="صفارة إنذار",ID=675587093},
    {Name="صوت بدون اسم 3",ID=7520729342},
    {Name="صرخة 2",ID=91412024101709},
    {Name="توم وجاك",ID=132603645477541},
    {Name="اطلب آيفود",ID=133843750864059},
    {Name="اشتري أونلاين",ID=8747441609},
    {Name="يا للقرف",ID=103440368630269},
    {Name="ابتعد من هنا",ID=101232400175829},
    {Name="لا يستحق",ID=78442476709262},
    {Name="قرد الموز",ID=137148228908678},
    {Name="كاندي لاند",ID=118939739460633},
    {Name="ميم وات ذا هيل",ID=100656590080703},
    {Name="ميم جديد",ID=7962533987},
}

local selectedAudioID
local currentSound
local loopEnabled = false
local loopVersion = 0

local Names = {}

for _, A in ipairs(audios) do
    table.insert(Names, A.Name)
end

Music:AddDropdown({
    Name = "اختر الأغنية",
    Description = "حدد الصوت",
    Options = Names,
    Default = Names[1],

    Callback = function(Value)
        for _, A in ipairs(audios) do
            if A.Name == Value then
                selectedAudioID = A.ID
                break
            end
        end
    end
})

Music:AddTextBox({
    Name = "إدخال معرف صوت",
    Description = "اكتب رقم الصوت",
    PlaceholderText = "معرف الأغنية",

    Callback = function(Value)
        local ID = tonumber(Value)

        if ID and ID > 0 then
            selectedAudioID = ID
        end
    end
})

local function StopMusic()
    loopEnabled = false
    loopVersion = loopVersion + 1

    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
        currentSound = nil
    end
end

local function PlayMusic()
    if not selectedAudioID then
        warn("اختر أغنية أولاً")
        return
    end

    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
    end

    local Sound = Instance.new("Sound")
    Sound.SoundId = "rbxassetid://" .. selectedAudioID
    Sound.Volume = 1
    Sound.Parent = SoundService

    currentSound = Sound
    Sound:Play()

    return Sound
end

Music:AddSection({"التحكم بالأغاني"})

Music:AddButton({
    Name = "تشغيل الأغنية",
    Callback = function()
        PlayMusic()
    end
})

Music:AddButton({
    Name = "إيقاف الأغنية",
    Callback = function()
        StopMusic()
    end
})

Music:AddButton({
    Name = "إعادة تشغيل الأغنية",
    Callback = function()
        PlayMusic()
    end
})

Music:AddToggle({
    Name = "تكرار الأغنية",
    Description = "إعادة التشغيل تلقائياً",
    Default = false,

    Callback = function(Value)
        loopEnabled = Value
        loopVersion = loopVersion + 1

        local Version = loopVersion

        if Value then
            task.spawn(function()
                while loopEnabled and Version == loopVersion do
                    local Sound = PlayMusic()

                    if not Sound then break end

                    Sound.Ended:Wait()

                    if Version ~= loopVersion then
                        break
                    end
                end
            end)
        else
            StopMusic()
        end
    end
})

local MainTab = safeAddTab("التحكم", "rbxassetid://97034166252900")
safeAddSection(MainTab, "لاق متكرر وبث داخل الماب")

local repeatingLagActive = false
local lagThread = nil
local sharePayloadText = "Neutron Hub - Active"

local function getRepeatLagFolder()
	local f = Workspace:FindFirstChild("Neutron_RepeatLag")
	if f and f:IsA("Folder") then
		return f
	end
	local created = Instance.new("Folder")
	created.Name = "Neutron_RepeatLag"
	created.Parent = Workspace
	return created
end

local function broadcastInCurrentMap(msg)
	local clean = tostring(msg or "")
	if clean == "" then
		return
	end

	pcall(function()
		local channels = TextChatService:FindFirstChild("TextChannels")
		local general = channels and channels:FindFirstChild("RBXGeneral")
		if general and typeof(general.SendAsync) == "function" then
			general:SendAsync(clean)
		end
	end)

	pcall(function()
		local events = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
		local sayReq = events and events:FindFirstChild("SayMessageRequest")
		if sayReq and typeof(sayReq.FireServer) == "function" then
			sayReq:FireServer(clean, "All")
		end
	end)

	pcall(function()
		for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
			if obj:IsA("RemoteEvent") then
				local n = string.lower(obj.Name)
				if string.find(n, "chat") or string.find(n, "broadcast") or string.find(n, "share") or string.find(n, "sync") then
					pcall(function()
						obj:FireServer(clean)
					end)
				end
			end
		end
	end)
end

local function startRepeatingLag()
	if repeatingLagActive then
		notify("Neutron", "اللاق المتكرر شغال بالفعل.")
		return
	end
	repeatingLagActive = true
	notify("Neutron جزء ثاني", "بدأ اللاق المتكرر.")

	lagThread = task.spawn(function()
		local folder = getRepeatLagFolder()
		local cycle = 0

		while repeatingLagActive do
			cycle = cycle + 1
			local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local center = root and (root.Position + Vector3.new(0, 45, 0)) or Vector3.new(0, 200, 0)

			for i = 1, 95 do
				if not repeatingLagActive then
					break
				end
				local part = Instance.new("Part")
				part.Size = Vector3.new(2.5, 2.5, 2.5)
				part.Position = center + Vector3.new(math.random(-25, 25), math.random(0, 30), math.random(-25, 25))
				part.Anchored = false
				part.CanCollide = true
				part.TopSurface = Enum.SurfaceType.Smooth
				part.BottomSurface = Enum.SurfaceType.Smooth
				part.Parent = folder
			end

			if #folder:GetChildren() > 650 then
				local kids = folder:GetChildren()
				for i = 1, 200 do
					if kids[i] then
						kids[i]:Destroy()
					end
				end
			end

			if cycle % 12 == 0 then
				broadcastInCurrentMap(sharePayloadText)
			end

			task.wait(0.25)
		end
	end)
end

local function stopRepeatingLag()
	repeatingLagActive = false
	if lagThread then
		pcall(function()
			task.cancel(lagThread)
		end)
		lagThread = nil
	end
	pcall(function()
		local f = Workspace:FindFirstChild("Neutron_RepeatLag")
		if f then
			f:Destroy()
		end
	end)
	notify("Neutron جزء ثاني", "تم إيقاف وتنظيف اللاق المتكرر.")
end

safeAddButton(MainTab, {
	Name = "تشغيل الكل (لاق يتكرر)",
	Desc = "يشغّل لاقاً يتكرر تلقائياً ويبث في القنوات المتاحة بالماب",
	Icon = "rbxassetid://97034166252900",
	Callback = function()
		startRepeatingLag()
	end
})

safeAddButton(MainTab, {
	Name = "إيقاف وتنظيف اللاق",
	Desc = "يوقف اللاق المتكرر ويمسح الأجزاء المؤقتة",
	Icon = "rbxassetid://97034166252900",
	Callback = function()
		stopRepeatingLag()
	end
})