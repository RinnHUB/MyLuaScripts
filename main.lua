if game.GameId ~= 9979684281 then return endif not game:IsLoaded() then game.Loaded:Wait() end
local _0x38D7 = getgenv()
if _0x38D7.MLH and _0x38D7.MLH.Unload then pcall(_0x38D7.MLH.Unload) end
local _0x0328 = {conns = {}, insts = {}, alive = true}
_0x38D7.MLH = _0x0328
function _0x0328.Unload() _0x0328.alive = false for _0xA3FE, _0x661D in ipairs(_0x0328.conns) do pcall(_0x661D.Disconnect, _0x661D) end for _0xA3FE, _0xB7AA in ipairs(_0x0328.insts) do pcall(_0xB7AA.Destroy, _0xB7AA) end endlocal _0x24D5 = game:GetService("Players")
local _0x326A = game:GetService("UserInputService")
local _0xD068 = game:GetService("TweenService")
local _0x8827 = game:GetService("HttpService")
local _0x8FD5 = game:GetService("ReplicatedStorage")
local _0x9D74 = game:GetService("RunService")
local _0x6906 = game:GetService("Lighting")
while not _0x24D5.LocalPlayer do task.wait() end
local _0xD0D4 = _0x24D5.LocalPlayer
local _0x0B99, _0x229A = pcall(function() return gethui and gethui() end)
if not (_0x0B99 and _0x229A) then _0x229A = game:GetService("CoreGui") end
local function _0x8B5E(sig, _0xEC25) local _0x661D = sig:Connect(function(...) pcall(_0xEC25, ...) end) _0x0328.conns[#_0x0328.conns + 1] = _0x661D return _0x661D end
local function _0xBA6B(cls, _0x69BF, parent) local _0xB7AA = Instance.new(cls) for k, _0xBF86 in pairs(_0x69BF or {}) do _0xB7AA[k] = _0xBF86 end if parent then _0xB7AA.Parent = parent end return _0xB7AA end
local function _0xA5F0(dt, _0xEC25) task.spawn(function() while _0x0328.alive do local _0x78E5, _0xECF3 = xpcall(_0xEC25, debug.traceback) if not _0x78E5 then _0x0328.lastErr = _0xECF3 end task.wait(dt) end end) end
local _0xFC3C = {
JobPick ="Highest pay", JobMinPay = 0, AutoAccept = false, AutoOrder = false, AutoCollect = false, AutoComplete = false, AutoWork = false, JobPace = 3, TrashScrapped = false,
JunkESP = true, JunkMinProfit = 0, JunkAffordable = false, Snipe = false, SnipeMinProfit = 1000, SnipeMinPrice = 0, SnipeMaxPrice = 30000, SnipeReserve = 0, SnipeHop = false, AutoFlip = false, FlipMinProfit = 1500, FlipReserve = 0,
NoDamage = false, InfFuel = false, ModsOn = false, Power = 1, TopSpeed = 1, Grip = 1, Brakes = 1, Steer = 1,
PlayerESP = false, DriversOnly = false, ESPSelf = false, Sky ="Game", FPSBoost ="Off",
AutoCodes = true, AntiAFK = true, Notify = true, FPSCap = 0, No3D = false, ReloadTP = true,
}
local _0x8397 ="MLHub.json"pcall(function() local _0x61E5 = _0x8827:JSONDecode(readfile(_0x8397)) for k, _0xBF86 in pairs(_0x61E5) do if _0xFC3C[k] ~= nil and type(_0xBF86) == type(_0xFC3C[k]) then _0xFC3C[k] = _0xBF86 end end end)
_0x0328.S = _0xFC3C
local function _0x9A84() pcall(function() writefile(_0x8397, _0x8827:JSONEncode(_0xFC3C)) end) enddo
local _0x78E5 = (function()
local _0x182E ="mechanic-legends"local _0x45CC ="https://rinnhub.web.id/api/validate.php"local _0xC7ED ="https://rinnhub.web.id/rinnhubgetkey/getkey.php?s=".. _0x182E
local _0xB21F ="https://discord.gg/ISI_INVITE_KAMU"local _0x039B ="RinnHUB_key_".. _0x182E ..".txt"local _0xF65E, _0x0A11 = Color3.fromRGB(45, 110, 255), Color3.fromRGB(10, 108, 255)
local _0x5753, _0xC379, _0xBC73 = Color3.fromHex("05070D"), Color3.fromHex("0D1322"), Color3.fromHex("233358")
local _0xF903, _0x882C = Color3.fromHex("EAF0FF"), Color3.fromHex("8794B5")
local _0xD9A3, _0x15EA = Color3.fromRGB(74, 222, 128), Color3.fromRGB(255, 122, 122)
local function _0x7629(w) return Font.new("rbxasset://fonts/families/Montserrat.json", w or Enum.FontWeight.Regular) end
local function _0x6087()
local _0x78E5, _0x2D74 = pcall(function() return game:GetService("RbxAnalyticsService"):GetClientId() end)
return _0x78E5 and _0x2D74 or"unknown"end
local function _0x20EE(_0x7AA4)
local _0x78E5, _0x8E61 = pcall(game.HttpGet, game, _0x45CC .."?key=".. _0x8827:UrlEncode(_0x7AA4) .."&hwid=".. _0x8827:UrlEncode(_0x6087()) .."&s=".. _0x8827:UrlEncode(_0x182E))
if not _0x78E5 then return nil,"Can't reach the key server"end
local _0x801B, _0x61E5 = pcall(_0x8827.JSONDecode, _0x8827, _0x8E61)
if not (_0x801B and type(_0x61E5) =="table") then return nil,"Bad reply from the key server"end
if _0x61E5.valid == true then return true end
return false, tostring(_0x61E5.reason or"Invalid key")
end
local _0xBC35 =""pcall(function() if isfile and isfile(_0x039B) then _0xBC35 = readfile(_0x039B):gsub("%s","") end end)
if _0xBC35 ~=""and _0x20EE(_0xBC35) == true then return true endlocal _0x8150 = _0xBA6B("ScreenGui", {Name ="RH".. math.random(1e5, 1e6), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100, IgnoreGuiInset = true}, _0x229A)
_0x0328.insts[#_0x0328.insts + 1] = _0x8150
local _0x7CA7 = _0xBA6B("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0}, _0x8150)
_0xD068:Create(_0x7CA7, TweenInfo.new(0.3), {BackgroundTransparency = 0.45}):Play()
local _0xF059 = _0xBA6B("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 14), Size = UDim2.fromOffset(460, 360), BackgroundColor3 = _0x5753, BorderSizePixel = 0}, _0x7CA7)
_0xBA6B("UICorner", {CornerRadius = UDim.new(0, 18)}, _0xF059)
_0xBA6B("UIStroke", {Color = _0xF65E, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, _0xF059)
local _0xF792 = _0xBA6B("UIScale", {}, _0xF059)
local function _0x41C2()
local _0xBF86 = workspace.CurrentCamera.ViewportSize
_0xF792.Scale = math.clamp(math.min((_0xBF86.Y - 40) / 360, (_0xBF86.X - 20) / 460), 0.5, 1)
end
_0x41C2() _0x8B5E(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), _0x41C2)
_0xD068:Create(_0xF059, TweenInfo.new(0.35, Enum.EasingStyle.Quint), {Position = UDim2.fromScale(0.5, 0.5)}):Play()
local function _0x3811(_0x69BF, props)
props.BackgroundTransparency = 1
props.FontFace = props.FontFace or _0x7629(Enum.FontWeight.Medium)
props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
return _0xBA6B("TextLabel", props, _0x69BF)
end
_0x3811(_0xF059, {Text ="RinnHUB", FontFace = _0x7629(Enum.FontWeight.Bold), TextSize = 36, TextColor3 = _0xF65E, Position = UDim2.fromOffset(28, 20), Size = UDim2.fromOffset(300, 44)})
_0x3811(_0xF059, {Text ="SECURE PROTOCOL  //  KEY SYSTEM", FontFace = _0x7629(Enum.FontWeight.SemiBold), TextSize = 11, TextColor3 = _0x882C, Position = UDim2.fromOffset(28, 66), Size = UDim2.fromOffset(300, 16)})
_0xBA6B("Frame", {BackgroundColor3 = _0xBC73, BorderSizePixel = 0, Position = UDim2.fromOffset(28, 94), Size = UDim2.fromOffset(404, 1)}, _0xF059)
local _0xF079 = _0xBA6B("TextButton", {Text ="×", FontFace = _0x7629(Enum.FontWeight.Bold), TextSize = 20, TextColor3 = _0xF903, AutoButtonColor = false, BackgroundColor3 = _0xC379,
Position = UDim2.fromOffset(398, 24), Size = UDim2.fromOffset(34, 34)}, _0xF059)
_0xBA6B("UICorner", {CornerRadius = UDim.new(0, 10)}, _0xF079)
_0xBA6B("UIStroke", {Color = _0xBC73, Thickness = 1}, _0xF079)
_0x3811(_0xF059, {Text ="AUTHENTICATION KEY", FontFace = _0x7629(Enum.FontWeight.SemiBold), TextSize = 12, TextColor3 = _0xF903, Position = UDim2.fromOffset(28, 108), Size = UDim2.fromOffset(300, 16)})
local _0x9528 = _0xBA6B("TextBox", {Text = _0xBC35, PlaceholderText ="Paste your key here", PlaceholderColor3 = _0x882C, ClearTextOnFocus = false, TextColor3 = _0xF903,
FontFace = _0x7629(Enum.FontWeight.Medium), TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, BackgroundColor3 = _0xC379, BorderSizePixel = 0,
Position = UDim2.fromOffset(28, 130), Size = UDim2.fromOffset(404, 48)}, _0xF059)
_0xBA6B("UICorner", {CornerRadius = UDim.new(0, 12)}, _0x9528)
_0xBA6B("UIPadding", {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16)}, _0x9528)
local _0x76C3 = _0xBA6B("UIStroke", {Color = _0xBC73, Thickness = 1}, _0x9528)
_0x9528.Focused:Connect(function() _0x76C3.Color = _0xF65E end)
_0x9528.FocusLost:Connect(function() _0x76C3.Color = _0xBC73 end)
local _0x437E = _0xBA6B("Frame", {BackgroundColor3 = _0x882C, BorderSizePixel = 0, Position = UDim2.fromOffset(30, 195), Size = UDim2.fromOffset(7, 7)}, _0xF059)
_0xBA6B("UICorner", {CornerRadius = UDim.new(1, 0)}, _0x437E)
local _0x3F13 = _0x3811(_0xF059, {Text ="", FontFace = _0x7629(), TextSize = 12, TextColor3 = _0x882C, Position = UDim2.fromOffset(44, 188), Size = UDim2.fromOffset(388, 20)})
local function _0xB37A(_0xEF83, _0x7698) _0x3F13.Text, _0x3F13.TextColor3, _0x437E.BackgroundColor3 = _0xEF83, _0x7698, _0x7698 end
_0xB37A(_0xBC35 ~=""and"Saved key expired or invalid, get a new one"or"Get a key on the website, then paste it above", _0xBC35 ~=""and _0x15EA or _0x882C)
local function _0x0E06(_0x61E7, x, w, y, _0xE9B8, bg, strokeCol)
local _0xA677 = _0xBA6B("TextButton", {Text = _0x61E7, FontFace = _0x7629(Enum.FontWeight.Bold), TextSize = 13, TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false,
BackgroundColor3 = bg, BorderSizePixel = 0, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, _0xE9B8)}, _0xF059)
_0xBA6B("UICorner", {CornerRadius = UDim.new(0, 12)}, _0xA677)
if strokeCol then _0xBA6B("UIStroke", {Color = strokeCol, Thickness = 1}, _0xA677) end
local _0x288D = _0xBA6B("UIScale", {}, _0xA677)
_0xA677.MouseButton1Down:Connect(function() _0xD068:Create(_0x288D, TweenInfo.new(0.08), {Scale = 0.97}):Play() end)
_0xA677.MouseButton1Up:Connect(function() _0xD068:Create(_0x288D, TweenInfo.new(0.2, Enum.EasingStyle.Back), {Scale = 1}):Play() end)
_0xA677.MouseLeave:Connect(function() _0xD068:Create(_0x288D, TweenInfo.new(0.15), {Scale = 1}):Play() end)
return _0xA677
end
local _0xF11F = _0x0E06("GET KEY", 28, 197, 218, 44, Color3.fromRGB(14, 62, 140), Color3.fromRGB(30, 90, 190))
local _0x0EB3 = _0x0E06("DISCORD", 235, 197, 218, 44, _0xC379, _0xBC73)
local _0xAB2F = _0x0E06("VERIFY ACCESS", 28, 404, 272, 46, _0x0A11)
_0x3811(_0xF059, {Text ="RINNHUB  //  ENCRYPTED GATEWAY", FontFace = _0x7629(Enum.FontWeight.SemiBold), TextSize = 10, TextColor3 = Color3.fromHex("4B587A"),
TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(28, 332), Size = UDim2.fromOffset(404, 14)})
local function _0x301F(url, what)
if setclipboard then
pcall(setclipboard, url)
_0xB37A(what .." link copied, paste it in your browser", _0xD9A3)
else
_0xB37A("Open this in your browser: ".. url, _0xF65E)
end
end
_0xF11F.MouseButton1Click:Connect(function() _0x301F(_0xC7ED,"Key page") end)
_0x0EB3.MouseButton1Click:Connect(function() _0x301F(_0xB21F,"Discord") end)
local _0x9978, _0x7A74, _0xD747 = false, false, false
_0xF079.MouseButton1Click:Connect(function() _0x9978, _0x7A74 = true, false end)
_0xAB2F.MouseButton1Click:Connect(function()
if _0xD747 then return end
local _0x7AA4 = _0x9528.Text:gsub("%s",""):upper()
if _0x7AA4 ==""then _0xB37A("Paste your key first", _0x15EA) return end
_0xD747 = true
_0xB37A("Checking key…", _0xF65E)
task.spawn(function()
local _0xDF3D, _0xC294 = _0x20EE(_0x7AA4)
if _0xDF3D then
pcall(function() writefile(_0x039B, _0x7AA4) end)
_0xB37A("Access granted, loading RinnHUB…", _0xD9A3)
task.wait(0.7)
_0x9978, _0x7A74 = true, true
else
_0xB37A(_0xDF3D == nil and _0xC294 or ("Denied: ".. tostring(_0xC294)), _0x15EA)
_0xD747 = false
end
end)
end)
while not _0x9978 and _0x0328.alive do task.wait(0.1) end
local _0x78E5 = _0x7A74 and _0x0328.alive
_0xD068:Create(_0x7CA7, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
pcall(function() _0xF059:Destroy() end)
task.delay(0.25, function() pcall(function() _0x8150:Destroy() end) end)
return _0x78E5
end)()
if not _0x78E5 then _0x0328.Unload() return end
endlocal _0xC1E3 = {}
local _0x31E9 = {
{name ="RinnHUB", bg ="05070D", _0xC9FD ="090D17", _0x5665 ="0D1322", _0xCA63 ="233358", _0x3811 ="EAF0FF", muted ="8794B5", primary ="2D6EFF", secondary ="5B9BFF"},
{name ="Claude Glass", bg ="141311", _0xC9FD ="1E1C1A", _0x5665 ="2A2724", _0xCA63 ="4A453F", _0x3811 ="F2EEE6", muted ="9A948A", primary ="D97757", secondary ="F2B880"},
{name ="ChatGPT / Codex", bg ="0D0D0D", _0xC9FD ="171717", _0x5665 ="212121", _0xCA63 ="3A3A3A", _0x3811 ="ECECEC", muted ="8E8EA0", primary ="10A37F", secondary ="74AA9C"},
{name ="Solara", bg ="0E0B16", _0xC9FD ="161224", _0x5665 ="201A33", _0xCA63 ="3B3157", _0x3811 ="F1EEFA", muted ="A39BBF", primary ="9D5CFF", secondary ="5B8CFF"},
{name ="Discord", bg ="1E1F22", _0xC9FD ="2B2D31", _0x5665 ="313338", _0xCA63 ="45474E", _0x3811 ="F2F3F5", muted ="B5BAC1", primary ="5865F2", secondary ="EB459E"},
{name ="Netflix", bg ="0B0B0B", _0xC9FD ="141414", _0x5665 ="1F1F1F", _0xCA63 ="363636", _0x3811 ="FFFFFF", muted ="B3B3B3", primary ="E50914", secondary ="B81D24"},
{name ="Grok", bg ="000000", _0xC9FD ="0A0A0A", _0x5665 ="151515", _0xCA63 ="2F2F2F", _0x3811 ="FFFFFF", muted ="8B8B8B", primary ="E7E9EA", secondary ="6E6E6E"},
}
local _0xA750 ="RinnHUBUI.json"local _0x0C44 = {preset ="RinnHUB", glass = 10}
pcall(function() local _0x61E5 = _0x8827:JSONDecode(readfile(_0xA750)) for k, _0xBF86 in pairs(_0x61E5) do _0x0C44[k] = _0xBF86 end end)
_0x0C44.glass = math.clamp(tonumber(_0x0C44.glass) or 10, 5, 45)local function _0xFCFC(_0xCAD9) for _0xA3FE, _0x69BF in ipairs(_0x31E9) do if _0x69BF.name == _0xCAD9 then return _0x69BF end end return _0x31E9[1] end
local function _0x6C67(_0xE9B8) local _0x78E5, _0x661D = pcall(Color3.fromHex, tostring(_0xE9B8 or"")) return _0x78E5 and _0x661D or nil end
local function _0x3686()
local _0x69BF = _0xFCFC(_0x0C44.preset)
for _0xA3FE, k in ipairs({"bg","side","card","stroke","text","muted"}) do _0xC1E3[k] = _0x6C67(_0x69BF[k]) end
_0xC1E3.clay = _0x6C67(_0x0C44.primary) or _0x6C67(_0x69BF.primary)
_0xC1E3.accent2 = _0x6C67(_0x0C44.secondary) or _0x6C67(_0x69BF.secondary)
_0xC1E3.primary, _0xC1E3.secondary = _0xC1E3.clay, _0xC1E3.accent2
end
_0x3686()
local _0x96FA = Color3.new(1, 1, 1)
local function _0x9D06(w) return Font.new("rbxasset://fonts/families/Montserrat.json", w or Enum.FontWeight.Regular) end
local _0x2A9F, _0x7678, _0x8759 = Enum.FontWeight.Medium, Enum.FontWeight.SemiBold, Enum.FontWeight.Bold
local _0x1BCC, _0xDEE9 = {}, {}
local function _0x1BB3(_0xB7AA, prop, role) _0x1BCC[#_0x1BCC + 1] = {_0xB7AA, prop, role} _0xB7AA[prop] = _0xC1E3[role] return _0xB7AA end
local function _0x9FA5(_0xEC25) _0xDEE9[#_0xDEE9 + 1] = _0xEC25 _0xEC25() return _0xEC25 end
local _0xA65A = {}
local function _0x8B23(parent, rot)
local _0xACCF = _0xBA6B("UIGradient", {Rotation = rot or 0, Color = ColorSequence.new(_0xC1E3.clay, _0xC1E3.accent2)}, parent)
_0xA65A[#_0xA65A + 1] = _0xACCF
return _0xACCF
end
local _0x26B3 = {}local function _0x096B(_0xB7AA, extra) _0x26B3[#_0x26B3 + 1] = {_0xB7AA, extra or 0} _0xB7AA.BackgroundTransparency = math.clamp(_0x0C44.glass / 100 + (extra or 0), 0, 0.95) return _0xB7AA end
local _0x8150 = _0xBA6B("ScreenGui", {Name ="MLHub".. math.random(1e5, 1e6), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 50}, _0x229A)
_0x0328.insts[#_0x0328.insts + 1] = _0x8150
local function _0x4157(_0x69BF, _0x2224) _0xBA6B("UICorner", {CornerRadius = _0x2224 =="pill"and UDim.new(1, 0) or UDim.new(0, _0x2224 or 8)}, _0x69BF) end
local function _0xCA63(_0x69BF, _0x661D)
local _0xA0F9 = _0xBA6B("UIStroke", {Color = _0x661D or _0xC1E3.stroke, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.25}, _0x69BF)
if not _0x661D then _0x1BCC[#_0x1BCC + 1] = {_0xA0F9,"Color","stroke"} end
return _0xA0F9
end
local function _0x0909(_0x69BF, _0x61E5)
return _0xBA6B("UIStroke", {Color = _0x96FA, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = _0x61E5 or 0.8}, _0x69BF)
end
local function _0xD6D3(_0x69BF, strong)
_0x69BF.BackgroundColor3 = _0x96FA
_0x096B(_0x69BF, strong and 0.74 or 0.82)
local _0xA0F9 = _0xBA6B("UIStroke", {Color = _0x96FA, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0}, _0x69BF)
_0xBA6B("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.2, 0.72), NumberSequenceKeypoint.new(0.5, 0.86),
NumberSequenceKeypoint.new(0.8, 0.72), NumberSequenceKeypoint.new(1, 0.3)})}, _0xA0F9)
local _0x1A85 = _0xBA6B("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.45)})}, _0x69BF)
local _0xEEF8 = _0xBA6B("Frame", {BackgroundColor3 = _0x96FA, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -18, 0, 1), BackgroundTransparency = 0.45, ZIndex = _0x69BF.ZIndex}, _0x69BF)
_0xBA6B("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.3), NumberSequenceKeypoint.new(0.7, 0.3), NumberSequenceKeypoint.new(1, 1)})}, _0xEEF8)
return _0xA0F9, _0xEEF8, _0x1A85
end
local function _0x04A1(_0xB7AA, _0x61E5, props, style, dir) local _0xBE20 = _0xD068:Create(_0xB7AA, TweenInfo.new(_0x61E5, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props) _0xBE20:Play() return _0xBE20 end
local function _0xF9DE(_0xA677)
local _0x288D = _0xBA6B("UIScale", {}, _0xA677)
_0xA677.MouseButton1Down:Connect(function() _0x04A1(_0x288D, 0.08, {Scale = 0.96}) end)
_0xA677.MouseButton1Up:Connect(function() _0x04A1(_0x288D, 0.25, {Scale = 1}, Enum.EasingStyle.Back) end)
_0xA677.MouseLeave:Connect(function() _0x04A1(_0x288D, 0.2, {Scale = 1}) end)
end
local function _0xE7D2(parent, _0x88B7, _0xC306, vertical)
local _0x79E1 = _0xBA6B("Frame", {BackgroundColor3 = _0x96FA, BorderSizePixel = 0, Position = _0x88B7, Size = _0xC306, BackgroundTransparency = 0.55}, parent)
_0xBA6B("UIGradient", {Rotation = vertical and 90 or 0, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 1)})}, _0x79E1)
return _0x79E1
end
local function _0xCCE4(handle, frame)
local _0xF353, _0xFF39, _0x88B7
handle.InputBegan:Connect(function(_0xB7AA)
if _0xB7AA.UserInputType == Enum.UserInputType.MouseButton1 or _0xB7AA.UserInputType == Enum.UserInputType.Touch then _0xF353, _0xFF39, _0x88B7 = true, _0xB7AA.Position, frame.Position end
end)
_0x8B5E(_0x326A.InputChanged, function(_0xB7AA)
if _0xF353 and (_0xB7AA.UserInputType == Enum.UserInputType.MouseMovement or _0xB7AA.UserInputType == Enum.UserInputType.Touch) then
local _0x79E1 = _0xB7AA.Position - _0xFF39
frame.Position = UDim2.new(_0x88B7.X.Scale, _0x88B7.X.Offset + _0x79E1.X, _0x88B7.Y.Scale, _0x88B7.Y.Offset + _0x79E1.Y)
end
end)
_0x8B5E(_0x326A.InputEnded, function(_0xB7AA) if _0xB7AA.UserInputType == Enum.UserInputType.MouseButton1 or _0xB7AA.UserInputType == Enum.UserInputType.Touch then _0xF353 = false end end)
end
local _0xF059 = _0xBA6B("Frame", {Size = UDim2.fromOffset(620, 430), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BorderSizePixel = 0, Active = true, BackgroundColor3 = _0x96FA}, _0x8150)
_0x096B(_0xF059)
_0x4157(_0xF059, 10) _0x0909(_0xF059, 0.8)
local _0xDA3E = _0xBA6B("UIGradient", {Rotation = 90}, _0xF059)
_0x9FA5(function() _0xDA3E.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, _0xC1E3.bg:Lerp(_0x96FA, 0.08)), ColorSequenceKeypoint.new(0.45, _0xC1E3.bg:Lerp(_0x96FA, 0.03)), ColorSequenceKeypoint.new(1, _0xC1E3.bg)}) end)
local _0xF342 = _0xBA6B("ImageLabel", {Image ="rbxassetid://6015897843", ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = 0.78, BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Slice,
SliceCenter = Rect.new(49, 49, 450, 450), ZIndex = 0}, _0x8150)
do
local function _0xBC07()
_0xF342.Visible = _0xF059.Visible
_0xF342.Position = UDim2.fromOffset(_0xF059.AbsolutePosition.X - 22, _0xF059.AbsolutePosition.Y - 14)
_0xF342.Size = UDim2.fromOffset(_0xF059.AbsoluteSize.X + 44, _0xF059.AbsoluteSize.Y + 44)
end
for _0xA3FE, _0x69BF in ipairs({"AbsolutePosition","AbsoluteSize","Visible"}) do _0x8B5E(_0xF059:GetPropertyChangedSignal(_0x69BF), _0xBC07) end
task.defer(_0xBC07)
end
local _0x6446 = _0xBA6B("Frame", {Size = UDim2.new(1, 0, 0, 70), BackgroundTransparency = 1}, _0xF059)
_0xBA6B("TextLabel", {Text ="RinnHUB", FontFace = _0x9D06(_0x8759), TextSize = 22, TextColor3 = Color3.fromRGB(45, 110, 255), BackgroundTransparency = 1,
Position = UDim2.fromOffset(20, 10), Size = UDim2.new(0, 300, 0, 28), TextXAlignment = Enum.TextXAlignment.Left}, _0x6446)
_0x1BB3(_0xBA6B("TextLabel", {Text ="Mechanic Legends", FontFace = _0x9D06(_0x2A9F), TextSize = 13, BackgroundTransparency = 1,
Position = UDim2.fromOffset(20, 38), Size = UDim2.new(0, 300, 0, 18), TextXAlignment = Enum.TextXAlignment.Left}, _0x6446),"TextColor3","muted")
local _0x15E3 = {parts = {}, sizes = {normal = Vector2.new(620, 430), big = Vector2.new(780, 540)}, mode ="normal", min = false, _0xF792 = 1, anim = false}
_0x15E3.parts[1] = _0xE7D2(_0xF059, UDim2.fromOffset(20, 66), UDim2.new(1, -40, 0, 1))
local _0xF792 = _0xBA6B("UIScale", {}, _0xF059)
local function _0x41C2()
local _0xBF86 = workspace.CurrentCamera.ViewportSize
local _0x235C = _0x15E3.sizes[_0x15E3.mode]
_0x15E3.fit = math.clamp(math.min((_0xBF86.Y - 80) / _0x235C.Y, (_0xBF86.X - 20) / _0x235C.X), 0.45, 1)
if not _0x15E3.anim then _0xF792.Scale = _0x15E3.fit end
end
_0x41C2() _0x8B5E(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), _0x41C2)
_0xCCE4(_0x6446, _0xF059)
do
local _0xF65E = Color3.fromRGB(45, 110, 255)local _0x6E5D = _0xBA6B("Frame", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 14),
Size = UDim2.new(0, 0, 0, 28), AutomaticSize = Enum.AutomaticSize.X}, _0x6446)
_0xBA6B("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right,
VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, _0x6E5D)
local function _0x01B0(order, glyph, hoverCol)
local _0xA677 = _0xBA6B("TextButton", {Text = glyph, FontFace = _0x9D06(_0x8759), TextSize = 16, AutoButtonColor = false,
BackgroundColor3 = _0x96FA, BackgroundTransparency = 0.9, BorderSizePixel = 0, Size = UDim2.fromOffset(30, 26), LayoutOrder = order}, _0x6E5D)
_0x4157(_0xA677, 8) _0xF9DE(_0xA677)
_0x1BB3(_0xA677,"TextColor3","text")
_0xA677.MouseEnter:Connect(function() _0x04A1(_0xA677, 0.15, {BackgroundColor3 = hoverCol or _0x96FA, BackgroundTransparency = hoverCol and 0.15 or 0.78}) end)
_0xA677.MouseLeave:Connect(function() _0x04A1(_0xA677, 0.2, {BackgroundColor3 = _0x96FA, BackgroundTransparency = 0.9}) end)
return _0xA677
end
local _0x7B68 = _0x01B0(1,"+")
local _0x9473 = _0x01B0(2,"–")
local _0xF079 = _0x01B0(3,"×", Color3.fromRGB(232, 65, 65))
local function _0x95C5(_0x1A00) for _0xA3FE, _0xB9CE in ipairs(_0x15E3.parts) do _0xB9CE.Visible = _0x1A00 end end
local function _0xF3E3(_0xC306, keepTop)
local _0xD1D3 = _0xF059.AbsoluteSize / math.max(_0xF792.Scale, 0.01)
local _0xD447 = keepTop and (_0xC306.Y - _0xD1D3.Y) / 2 * _0xF792.Scale or 0
_0x04A1(_0xF059, 0.35, {Size = UDim2.fromOffset(_0xC306.X, _0xC306.Y), Position = _0xF059.Position + UDim2.fromOffset(0, _0xD447)})
end
_0xF079.Activated:Connect(function() _0xF059.Visible = false end)
_0x9473.Activated:Connect(function()
_0x15E3.min = not _0x15E3.min
local _0x5FF9 = _0x15E3.sizes[_0x15E3.mode]
if _0x15E3.min then
_0x95C5(false)
_0xF3E3(Vector2.new(_0x5FF9.X, 64), true)
else
_0xF3E3(_0x5FF9, true)
task.delay(0.22, function() if not _0x15E3.min then _0x95C5(true) end end)
end
end)
_0x7B68.Activated:Connect(function()
_0x15E3.mode = _0x15E3.mode =="normal"and"big"or"normal"_0x41C2()
if _0x15E3.min then _0x15E3.min = false task.delay(0.22, function() if not _0x15E3.min then _0x95C5(true) end end) end
_0xF3E3(_0x15E3.sizes[_0x15E3.mode], false)
_0x04A1(_0xF792, 0.35, {Scale = _0x15E3.fit})
end)
end
do
local function _0x1285()
local _0x88B7 = _0xF059.Position
_0x15E3.anim = true
_0xF792.Scale = _0x15E3.fit * 0.92
_0xF059.Position = _0x88B7 + UDim2.fromOffset(0, 14)
_0x04A1(_0xF792, 0.32, {Scale = _0x15E3.fit}, Enum.EasingStyle.Back)
_0x04A1(_0xF059, 0.32, {Position = _0x88B7}).Completed:Connect(function() _0x15E3.anim = false end)
end
local _0x7F2E = 0
local function _0xE974(_0xBF86) if _0xF059.Visible ~= _0xBF86 then _0x7F2E += 1 _0xF059.Visible = _0xBF86 end end
_0x8B5E(_0xF059:GetPropertyChangedSignal("Visible"), function()
if _0x7F2E > 0 then _0x7F2E -= 1 return end
if _0x15E3.anim then return end
if _0xF059.Visible then _0x1285() return end
_0x15E3.anim = true
_0xE974(true)
local _0x88B7 = _0xF059.Position
_0x04A1(_0xF792, 0.16, {Scale = _0x15E3.fit * 0.92}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
_0x04A1(_0xF059, 0.16, {Position = _0x88B7 + UDim2.fromOffset(0, 14)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Connect(function()
_0xE974(false)
_0xF059.Position, _0xF792.Scale = _0x88B7, _0x15E3.fit
_0x15E3.anim = false
end)
end)
task.defer(_0x1285)end
local _0x5ED9 = _0x1BB3(_0xBA6B("TextButton", {Text ="≡", FontFace = _0x9D06(_0x7678), TextSize = 28, AutoButtonColor = false,
Position = UDim2.new(0, 14, 0.5, -26), Size = UDim2.fromOffset(52, 52), Visible = _0x326A.TouchEnabled and not _0x326A.KeyboardEnabled}, _0x8150),"TextColor3","text")
_0x4157(_0x5ED9,"pill") _0xD6D3(_0x5ED9, true) _0xF9DE(_0x5ED9)
local _0x9A2E = _0xBA6B("UIStroke", {Color = _0xC1E3.clay, Thickness = 2, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, _0x5ED9)
_0x1BCC[#_0x1BCC + 1] = {_0x9A2E,"Color","clay"}
_0x8B5E(_0xF059:GetPropertyChangedSignal("Visible"), function() _0x04A1(_0x9A2E, 0.3, {Transparency = _0xF059.Visible and 1 or 0.3}) end)
_0xCCE4(_0x5ED9, _0x5ED9)
local _0x5ACF
_0x5ED9.InputBegan:Connect(function() _0x5ACF = _0x5ED9.AbsolutePosition end)
_0x5ED9.Activated:Connect(function() if _0x5ACF and (_0x5ED9.AbsolutePosition - _0x5ACF).Magnitude > 6 then return end _0xF059.Visible = not _0xF059.Visible end)
_0x0328.Tog = _0x5ED9
local _0xA4F6 = _0xBA6B("ScrollingFrame", {Position = UDim2.fromOffset(0, 76), Size = UDim2.new(0, 164, 1, -150), BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y}, _0xF059)
_0x1BB3(_0xA4F6,"ScrollBarImageColor3","stroke")
_0xBA6B("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}, _0xA4F6)
_0xBA6B("UIPadding", {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)}, _0xA4F6)
_0x1BB3(_0xBA6B("TextLabel", {Text ="MENU", FontFace = _0x9D06(_0x2A9F), TextSize = 11, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = -1,
TextXAlignment = Enum.TextXAlignment.Left}, _0xA4F6),"TextColor3","muted").TextTransparency = 0.1
_0x15E3.parts[#_0x15E3.parts + 1] = _0xA4F6
_0x15E3.parts[#_0x15E3.parts + 1] = _0xE7D2(_0xF059, UDim2.fromOffset(170, 80), UDim2.new(0, 1, 1, -96), true)
_0x15E3.parts[#_0x15E3.parts + 1] = _0xE7D2(_0xF059, UDim2.new(0, 20, 1, -70), UDim2.fromOffset(130, 1))
do
local _0xEE70 = _0xBA6B("Frame", {Position = UDim2.new(0, 16, 1, -62), Size = UDim2.fromOffset(150, 48), BackgroundTransparency = 1}, _0xF059)
_0x15E3.parts[#_0x15E3.parts + 1] = _0xEE70
local _0x5EA1 = _0xBA6B("ImageLabel", {BackgroundColor3 = _0x96FA, BackgroundTransparency = 0.92, Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(0, 5),
Image ="rbxthumb://type=AvatarHeadShot&id=".. tostring(game:GetService("Players").LocalPlayer.UserId) .."&w=48&h=48"}, _0xEE70)
_0x4157(_0x5EA1,"pill") _0x0909(_0x5EA1, 0.35)
_0x1BB3(_0xBA6B("TextLabel", {Text = game:GetService("Players").LocalPlayer.DisplayName, FontFace = _0x9D06(_0x7678), TextSize = 13, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
Position = UDim2.fromOffset(48, 7), Size = UDim2.new(1, -50, 0, 18), TextXAlignment = Enum.TextXAlignment.Left}, _0xEE70),"TextColor3","text")
_0x1BB3(_0xBA6B("TextLabel", {Text ="@".. game:GetService("Players").LocalPlayer.Name, FontFace = _0x9D06(), TextSize = 10, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
Position = UDim2.fromOffset(48, 25), Size = UDim2.new(1, -50, 0, 14), TextXAlignment = Enum.TextXAlignment.Left}, _0xEE70),"TextColor3","muted")
end
local _0x8EAE = _0xBA6B("Frame", {Position = UDim2.fromOffset(184, 80), Size = UDim2.new(1, -198, 1, -94), BackgroundTransparency = 1}, _0xF059)
_0x15E3.parts[#_0x15E3.parts + 1] = _0x8EAE
local _0xBD20 = {refresh = {}, el = {}, _0x042F = {}}
local _0x8CA2 = {}
local function _0xF744()
for _0xA3FE, _0xB9CE in ipairs(_0x8CA2) do
local _0x1A00 = _0xB9CE.page.Visible
_0xB9CE.btn.TextColor3 = _0x1A00 and _0xC1E3.text or _0xC1E3.muted
_0xB9CE.btn.FontFace = _0x9D06(_0x1A00 and _0x7678 or _0x2A9F)
_0xB9CE.bar.Visible = _0x1A00
_0xB9CE.chev.Visible = _0x1A00
end
end
function _0xBD20.tab(name, order)
local _0x9886 = _0xBA6B("TextButton", {Text = name, FontFace = _0x9D06(_0x2A9F), TextSize = 13, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34),
AutoButtonColor = false, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = order or #_0x8CA2 + 1}, _0xA4F6)
_0xBA6B("UIPadding", {PaddingLeft = UDim.new(0, 8)}, _0x9886)
local _0x0F35 = _0xBA6B("Frame", {BackgroundColor3 = _0x96FA, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -14, 0.5, 0), Size = UDim2.fromOffset(3, 22), Visible = false}, _0x9886)
_0x8B23(_0x0F35, 90)
local _0xAE41 = _0x1BB3(_0xBA6B("TextLabel", {Text ="›", FontFace = _0x9D06(_0x7678), TextSize = 18, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, -1),
Size = UDim2.fromOffset(16, 20), Visible = false}, _0x9886),"TextColor3","text")
local _0x7973 = _0xBA6B("ScrollingFrame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false}, _0x8EAE)
_0x1BB3(_0x7973,"ScrollBarImageColor3","stroke")
_0xBA6B("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, _0x7973)
_0xBA6B("UIPadding", {PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 9), PaddingBottom = UDim.new(0, 8), PaddingTop = UDim.new(0, 3)}, _0x7973)
local _0x61E5 = setmetatable({_0x7973 = _0x7973, _0x9886 = _0x9886, _0x0F35 = _0x0F35, _0xAE41 = _0xAE41, _0xCAD9 = 0}, {__index = _0xBD20.el})
local function _0x77F8()
if _0x7973.Visible then return end
for _0xA3FE, _0xB9CE in ipairs(_0x8CA2) do _0xB9CE.page.Visible = false end
_0x7973.Visible = true
_0xF744()
_0x7973.Position = UDim2.fromOffset(0, 12)
_0x04A1(_0x7973, 0.35, {Position = UDim2.new()})
_0x0F35.Size = UDim2.fromOffset(3, 0)
_0x04A1(_0x0F35, 0.3, {Size = UDim2.fromOffset(3, 22)}, Enum.EasingStyle.Back)
_0xAE41.Position = UDim2.new(1, -8, 0.5, -1)
_0x04A1(_0xAE41, 0.3, {Position = UDim2.new(1, 0, 0.5, -1)})
end
_0x9886.MouseButton1Click:Connect(_0x77F8)
_0x9886.MouseEnter:Connect(function() if not _0x7973.Visible then _0x04A1(_0x9886, 0.15, {TextColor3 = _0xC1E3.text}) end end)
_0x9886.MouseLeave:Connect(function() if not _0x7973.Visible then _0x04A1(_0x9886, 0.2, {TextColor3 = _0xC1E3.muted}) end end)
_0x8CA2[#_0x8CA2 + 1] = _0x61E5
if #_0x8CA2 == 1 then _0x77F8() else _0xF744() end
return _0x61E5
end
local function _0x5665(_0xEC25)
_0xEC25.BackgroundColor3 = _0x96FA
_0x096B(_0xEC25, 0.08)
_0x4157(_0xEC25, 10)
_0x0909(_0xEC25, 0.88)
local _0xACCF = _0xBA6B("UIGradient", {Rotation = 0}, _0xEC25)
_0x9FA5(function() _0xACCF.Color = ColorSequence.new(_0xC1E3.card:Lerp(_0xC1E3.clay, 0.1), _0xC1E3.card) end)
_0xEC25.MouseEnter:Connect(function() _0x04A1(_0xEC25, 0.18, {BackgroundTransparency = math.clamp(_0x0C44.glass / 100 + 0.02, 0, 0.95)}) end)
_0xEC25.MouseLeave:Connect(function() _0x04A1(_0xEC25, 0.25, {BackgroundTransparency = math.clamp(_0x0C44.glass / 100 + 0.08, 0, 0.95)}) end)
return _0xEC25
end
local function _0x8C6E(_0x61E5, _0xE9B8)
_0x61E5.n += 1
return _0x5665(_0xBA6B("Frame", {Size = UDim2.new(1, 0, 0, _0xE9B8 or 40), BorderSizePixel = 0, LayoutOrder = _0x61E5.n}, _0x61E5.page))
end
local function _0x4E19(parent, _0x3811)
return _0x1BB3(_0xBA6B("TextLabel", {Text = _0x3811, FontFace = _0x9D06(_0x2A9F), TextSize = 13, BackgroundTransparency = 1,
Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -32, 1, 0), TextXAlignment = Enum.TextXAlignment.Left}, parent),"TextColor3","text")
end
function _0xBD20.el:section(_0x3811)
self.n += 1
local _0xB8D8 = _0x1BB3(_0xBA6B("TextLabel", {Text = string.upper(_0x3811), FontFace = _0x9D06(_0x2A9F), TextSize = 11, BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 24), TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = self.n}, self.page),"TextColor3","muted")
_0xBA6B("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 8)}, _0xB8D8)
end
local function _0x76F2(_0xEC25, _0xB8D8, _0x3811, rightPad)
if not _0x3811 then return end
_0xB8D8.Position, _0xB8D8.Size = UDim2.fromOffset(16, 7), UDim2.new(1, -rightPad, 0, 18)
_0x1BB3(_0xBA6B("TextLabel", {Text = _0x3811, FontFace = _0x9D06(), TextSize = 11, BackgroundTransparency = 1, TextWrapped = true,
Position = UDim2.fromOffset(16, 26), Size = UDim2.new(1, -rightPad, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top}, _0xEC25),"TextColor3","muted")
_0xEC25.AutomaticSize = Enum.AutomaticSize.Y
_0xBA6B("UIPadding", {PaddingBottom = UDim.new(0, 10)}, _0xEC25)
end
function _0xBD20.el:toggle(_0x3811, _0x7AA4, cb, _0x79E1)
local _0xEC25 = _0x8C6E(self, _0x79E1 and 58) _0x76F2(_0xEC25, _0x4E19(_0xEC25, _0x3811), _0x79E1, 78)
local _0xF2E2 = _0xBA6B("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(42, 24), BorderSizePixel = 0}, _0xEC25)
if _0x79E1 then _0xF2E2.AnchorPoint, _0xF2E2.Position = Vector2.new(1, 0), UDim2.new(1, -16, 0, 9) end
_0x4157(_0xF2E2,"pill")
local _0x329B, _0xEEF8, _0x1A85 = _0xD6D3(_0xF2E2)
local _0xACCF = _0x8B23(_0xF2E2, 0)
local _0xA223 = _0xBA6B("UIStroke", {Color = _0xC1E3.clay, Thickness = 3, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, _0xF2E2)
_0x1BCC[#_0x1BCC + 1] = {_0xA223,"Color","clay"}
local _0x46AC = _0xBA6B("Frame", {AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(18, 18), Position = UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = _0x96FA, BorderSizePixel = 0, ZIndex = 2}, _0xF2E2)
_0x4157(_0x46AC,"pill")
local _0xD503 = true
local function _0xEB63()
local _0x1A00 = _0xFC3C[_0x7AA4]
_0x1A85.Enabled, _0xACCF.Enabled, _0x329B.Enabled, _0xEEF8.Visible = not _0x1A00, _0x1A00, not _0x1A00, not _0x1A00
local _0x61E5 = _0xD503 and 0 or 0.22
_0x04A1(_0xF2E2, _0x61E5, {BackgroundTransparency = _0x1A00 and 0 or math.clamp(_0x0C44.glass / 100 + 0.82, 0, 0.95)})
_0x04A1(_0xA223, _0x61E5 + 0.1, {Transparency = _0x1A00 and 0.6 or 1})
if not _0xD503 then
_0x04A1(_0x46AC, 0.1, {Size = UDim2.fromOffset(24, 18)}).Completed:Connect(function() _0x04A1(_0x46AC, 0.18, {Size = UDim2.fromOffset(18, 18)}) end)
end
_0x04A1(_0x46AC, _0x61E5 + 0.06, {Position = _0x1A00 and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)})
_0xD503 = false
end
_0xBA6B("TextButton", {Text ="", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}, _0xEC25).MouseButton1Click:Connect(function()
_0xFC3C[_0x7AA4] = not _0xFC3C[_0x7AA4] _0xEB63() if cb then cb(_0xFC3C[_0x7AA4]) end
end)
_0xEB63()
_0xBD20.refresh[#_0xBD20.refresh + 1] = function() _0xEB63() if cb then cb(_0xFC3C[_0x7AA4]) end end
_0xBD20.repaint[#_0xBD20.repaint + 1] = _0xEB63
end
function _0xBD20.el:slider(_0x3811, _0x7AA4, min, _0x042A, step, cb, _0x79E1, store)
store = store or _0xFC3C
local _0x85B1 = _0x79E1 and 26 or 0
local _0xEC25 = _0x8C6E(self, 56 + _0x85B1)
local _0xB8D8 = _0x4E19(_0xEC25, _0x3811) _0xB8D8.Size = UDim2.new(1, -32, 0, 32)
_0x76F2(_0xEC25, _0xB8D8, _0x79E1, 100)
local _0xAFBE = _0x1BB3(_0xBA6B("TextLabel", {FontFace = _0x9D06(_0x7678), TextSize = 13, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -16, 0, 0), Size = UDim2.fromOffset(80, 32), TextXAlignment = Enum.TextXAlignment.Right}, _0xEC25),"TextColor3","text")
local _0x0F35 = _0xBA6B("Frame", {Position = UDim2.new(0, 16, 0, 38 + _0x85B1), Size = UDim2.new(1, -32, 0, 4), BackgroundColor3 = _0x96FA, BackgroundTransparency = 0.86, BorderSizePixel = 0}, _0xEC25)
_0x4157(_0x0F35,"pill")
local _0xC069 = _0xBA6B("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = _0x96FA, BorderSizePixel = 0}, _0x0F35)
_0x4157(_0xC069,"pill") _0x8B23(_0xC069, 0)
local _0x46AC = _0xBA6B("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = _0x96FA, BorderSizePixel = 0}, _0xC069)
_0x4157(_0x46AC,"pill")
_0x1BCC[#_0x1BCC + 1] = {_0xBA6B("UIStroke", {Color = _0xC1E3.clay, Thickness = 3, Transparency = 0.55}, _0x46AC),"Color","clay"}
local _0xDD8B = _0xBA6B("TextButton", {Text ="", BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 28 + _0x85B1), Size = UDim2.new(1, -16, 0, 22)}, _0xEC25)
local function _0xEB63() _0xC069.Size = UDim2.fromScale(math.clamp((store[_0x7AA4] - min) / (_0x042A - min), 0, 1), 1) _0xAFBE.Text = tostring(store[_0x7AA4]) end
local _0xB9BD = false
local function _0xBE3C(x)
local _0x20A3 = math.clamp((x - _0x0F35.AbsolutePosition.X) / _0x0F35.AbsoluteSize.X, 0, 1)
local _0xBF86 = math.floor((min + (_0x042A - min) * _0x20A3) / step + 0.5) * step
if step < 1 then _0xBF86 = tonumber(string.format("%.2f", _0xBF86)) end
store[_0x7AA4] = _0xBF86 _0xEB63() if cb then cb(_0xBF86) end
end
_0xDD8B.MouseButton1Down:Connect(function(x) _0xB9BD = true _0xBE3C(x) end)
_0x8B5E(_0x326A.InputChanged, function(_0xB7AA) if _0xB9BD and (_0xB7AA.UserInputType == Enum.UserInputType.MouseMovement or _0xB7AA.UserInputType == Enum.UserInputType.Touch) then _0xBE3C(_0xB7AA.Position.X) end end)
_0x8B5E(_0x326A.InputEnded, function(_0xB7AA) if _0xB7AA.UserInputType == Enum.UserInputType.MouseButton1 or _0xB7AA.UserInputType == Enum.UserInputType.Touch then _0xB9BD = false end end)
_0xEB63()
_0xBD20.refresh[#_0xBD20.refresh + 1] = _0xEB63
return _0xEB63
end
function _0xBD20.el:choice(_0x3811, _0x7AA4, opts, cb, _0x79E1, store)
store = store or _0xFC3C
local _0xEC25 = _0x8C6E(self, _0x79E1 and 58) _0x76F2(_0xEC25, _0x4E19(_0xEC25, _0x3811), _0x79E1, 156)
local _0xA677 = _0x1BB3(_0xBA6B("TextButton", {FontFace = _0x9D06(_0x2A9F), TextSize = 12, AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(132, 26), AutoButtonColor = false}, _0xEC25),"TextColor3","text")
if _0x79E1 then _0xA677.AnchorPoint, _0xA677.Position = Vector2.new(1, 0), UDim2.new(1, -14, 0, 8) end
_0x4157(_0xA677,"pill") _0xD6D3(_0xA677) _0xF9DE(_0xA677)
local function _0xEB63() _0xA677.Text = tostring(store[_0x7AA4]) .."  ›"end
_0xA677.MouseButton1Click:Connect(function()
local _0xB7AA = table.find(opts, store[_0x7AA4]) or 0
store[_0x7AA4] = opts[_0xB7AA % #opts + 1] _0xEB63() if cb then cb(store[_0x7AA4]) end
end)
_0xEB63()
_0xBD20.refresh[#_0xBD20.refresh + 1] = _0xEB63
return _0xEB63
end
function _0xBD20.el:button(_0x3811, _0xAF34, _0x79E1)
self.n += 1
local _0xA677 = _0x1BB3(_0xBA6B("TextButton", {Text = _0x79E1 and (_0x3811 .."\n<font size=\"11\" transparency=\"0.4\">".. _0x79E1 .."</font>") or _0x3811, RichText = true, FontFace = _0x9D06(_0x7678),
TextSize = 13, Size = UDim2.new(1, 0, 0, _0x79E1 and 50 or 38), AutoButtonColor = false, LayoutOrder = self.n}, self.page),"TextColor3","text")
_0x4157(_0xA677,"pill")
_0xD6D3(_0xA677, true) _0xF9DE(_0xA677)
_0xA677.MouseEnter:Connect(function() _0x04A1(_0xA677, 0.18, {BackgroundTransparency = math.clamp(_0x0C44.glass / 100 + 0.62, 0, 0.95)}) end)
_0xA677.MouseLeave:Connect(function() _0x04A1(_0xA677, 0.25, {BackgroundTransparency = math.clamp(_0x0C44.glass / 100 + 0.74, 0, 0.95)}) end)
_0xA677.MouseButton1Click:Connect(function() task.spawn(_0xAF34) end)
return _0xA677
end
function _0xBD20.el:input(_0x3811, placeholder, cb)
local _0xEC25 = _0x8C6E(self) _0x4E19(_0xEC25, _0x3811)
local _0x9528 = _0x1BB3(_0x1BB3(_0xBA6B("TextBox", {PlaceholderText = placeholder, Text ="", FontFace = _0x9D06(_0x2A9F), TextSize = 12,
AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(170, 26), ClearTextOnFocus = false}, _0xEC25),"TextColor3","text"),"PlaceholderColor3","muted")
_0x4157(_0x9528,"pill") _0xD6D3(_0x9528)
_0x9528.FocusLost:Connect(function(enter) if cb then cb(_0x9528.Text, enter) end end)
return _0x9528
end
function _0xBD20.el:label(_0x3811)
self.n += 1
local _0xEC25 = _0x5665(_0xBA6B("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, LayoutOrder = self.n}, self.page))
_0xBA6B("UIPadding", {PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 11), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16)}, _0xEC25)
local _0xB8D8 = _0x1BB3(_0xBA6B("TextLabel", {Text = _0x3811, RichText = true, FontFace = _0x9D06(), TextSize = 13, BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LineHeight = 1.2}, _0xEC25),"TextColor3","text")
return function(_0xA0F9) _0xB8D8.Text = _0xA0F9 end
end
function _0xBD20.el:list(_0xE9B8)
local _0xEC25 = _0x8C6E(self, _0xE9B8)
local _0x288D = _0x1BB3(_0xBA6B("ScrollingFrame", {Size = UDim2.new(1, -10, 1, -10), Position = UDim2.fromOffset(5, 5), BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, _0xEC25),"ScrollBarImageColor3","stroke")
_0xBA6B("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, _0x288D)
return _0x288D
end
local function _0x901F(_0x288D, _0x3811, btnText, _0xAF34, order)
local _0xEC25 = _0xBA6B("Frame", {Size = UDim2.new(1, -6, 0, 32), BorderSizePixel = 0, LayoutOrder = order or 0, BackgroundColor3 = _0x96FA, BackgroundTransparency = 0.94}, _0x288D)
_0x4157(_0xEC25, 8)
_0x1BB3(_0xBA6B("TextLabel", {Text = _0x3811, FontFace = _0x9D06(), TextSize = 12, BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 0),
Size = UDim2.new(1, -100, 1, 0), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, _0xEC25),"TextColor3","text")
if btnText then
local _0xA677 = _0x1BB3(_0xBA6B("TextButton", {Text = btnText, FontFace = _0x9D06(_0x7678), TextSize = 12, BackgroundColor3 = _0x96FA, AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(80, 24), AutoButtonColor = true}, _0xEC25),"TextColor3","bg")
_0x4157(_0xA677,"pill") _0x8B23(_0xA677, 0)
_0xA677.MouseButton1Click:Connect(function() task.spawn(_0xAF34) end)
end
return _0xEC25
end
local _0x8F15 = _0xBA6B("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 70), Size = UDim2.fromOffset(420, 500), BackgroundTransparency = 1}, _0x8150)
_0xBA6B("UIListLayout", {Padding = UDim.new(0, 10), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, _0x8F15)
local _0x0325 = 0
local function _0xD51C(title, _0x3811, _0x7698)
_0x0325 += 1
local _0x68FF = _0xBA6B("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = -_0x0325}, _0x8F15)
local _0xEC25 = _0xBA6B("Frame", {Size = UDim2.new(1, 0, 0, 0), Position = UDim2.fromOffset(0, -20), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = _0x96FA, BackgroundTransparency = 1, BorderSizePixel = 0}, _0x68FF)
_0x4157(_0xEC25, 12) local _0xA8ED = _0x0909(_0xEC25, 0.82)
_0xBA6B("UIGradient", {Rotation = 90, Color = ColorSequence.new(_0xC1E3.bg:Lerp(_0x96FA, 0.14), _0xC1E3.bg)}, _0xEC25)
_0xBA6B("UIPadding", {PaddingTop = UDim.new(0, 13), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 44), PaddingRight = UDim.new(0, 18)}, _0xEC25)
local _0x437E = _0xBA6B("Frame", {Size = UDim2.fromOffset(10, 10), Position = UDim2.fromOffset(-26, 5), BackgroundColor3 = _0x7698 or _0xC1E3.clay, BorderSizePixel = 0}, _0xEC25)
_0x4157(_0x437E,"pill")
_0xBA6B("UIStroke", {Color = _0x7698 or _0xC1E3.clay, Thickness = 3, Transparency = 0.6}, _0x437E)
local _0x4E19 = _0xBA6B("TextLabel", {Text ="<b>".. title .."</b>\n".. _0x3811, RichText = true, FontFace = _0x9D06(), TextSize = 17, LineHeight = 1.1, TextColor3 = _0xC1E3.text, BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left}, _0xEC25)
_0x04A1(_0xEC25, 0.4, {Position = UDim2.new(), BackgroundTransparency = math.clamp(_0x0C44.glass / 100, 0, 0.6)}, Enum.EasingStyle.Back)
local _0x4E6C = false
local function _0xAF43()
if _0x4E6C then return end _0x4E6C = true
_0x04A1(_0xEC25, 0.3, {Position = UDim2.fromOffset(0, -20), BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
for _0xA3FE, x in ipairs(_0xEC25:GetDescendants()) do
if x:IsA("TextLabel") then _0x04A1(x, 0.25, {TextTransparency = 1}) elseif x:IsA("UIStroke") then _0x04A1(x, 0.25, {Transparency = 1}) elseif x:IsA("Frame") then _0x04A1(x, 0.25, {BackgroundTransparency = 1}) end
end
task.delay(0.35, function() if _0x68FF.Parent then _0x68FF:Destroy() end end)
end
return _0x4E19, _0xAF43, _0xA8ED
end
local function _0x183D(title, _0x3811, _0x7698)
if not _0xFC3C.Notify then return end
local _0xA3FE, _0xAF43 = _0xD51C(title, _0x3811, _0x7698)
task.delay(5, _0xAF43)
end
do
local _0x942C = {[_0xF059] = true, [_0xF342] = true, [_0x5ED9] = true, [_0x8F15] = true}
local _0xF77D ="rbxasset://fonts/families/Montserrat.json"local function _0xD2AD(_0xB9CE)
if _0x942C[_0xB9CE] or not _0xB9CE:IsA("GuiObject") or _0xB9CE:GetAttribute("NoGlass") or _0xB9CE:GetAttribute("Glassed") then return end
_0xB9CE:SetAttribute("Glassed", true)
local function _0x2E13(_0x79E1)
if _0x79E1:IsA("TextLabel") or _0x79E1:IsA("TextButton") or _0x79E1:IsA("TextBox") then pcall(function() _0x79E1.FontFace = Font.new(_0xF77D, _0x79E1.FontFace.Weight, _0x79E1.FontFace.Style) end) end
end
_0x2E13(_0xB9CE)
for _0xA3FE, _0x79E1 in ipairs(_0xB9CE:GetDescendants()) do _0x2E13(_0x79E1) end
_0xB9CE.DescendantAdded:Connect(function(_0x79E1) task.defer(_0x2E13, _0x79E1) end)
if _0xB9CE.BackgroundTransparency >= 0.95 then return end
_0xB9CE.BackgroundColor3 = _0x96FA
_0x096B(_0xB9CE, 0.04)
if _0xB9CE:IsA("Frame") then
local _0xACCF = _0xBA6B("UIGradient", {Rotation = 90}, _0xB9CE)
_0x9FA5(function() _0xACCF.Color = ColorSequence.new(_0xC1E3.bg:Lerp(_0x96FA, 0.16), _0xC1E3.bg) end)
else
_0x9FA5(function() _0xB9CE.BackgroundColor3 = _0xC1E3.bg:Lerp(_0x96FA, 0.1) end)
end
local _0x661D = _0xB9CE:FindFirstChildOfClass("UICorner")
if _0x661D then _0x661D.CornerRadius = UDim.new(0, 12) else _0x4157(_0xB9CE, 12) end
for _0xA3FE, _0xA0F9 in ipairs(_0xB9CE:GetChildren()) do if _0xA0F9:IsA("UIStroke") then _0xA0F9:Destroy() end end
_0x0909(_0xB9CE, 0.8)
end
_0x8B5E(_0x8150.ChildAdded, function(_0x661D) task.defer(_0xD2AD, _0x661D) end)
task.defer(function() for _0xA3FE, _0x661D in ipairs(_0x8150:GetChildren()) do _0xD2AD(_0x661D) end end)
end
local function _0xE9F5()
_0x3686()
for _0xA3FE, _0x61E5 in ipairs(_0x1BCC) do pcall(function() _0x61E5[1][_0x61E5[2]] = _0xC1E3[_0x61E5[3]] end) end
for _0xA3FE, _0xACCF in ipairs(_0xA65A) do _0xACCF.Color = ColorSequence.new(_0xC1E3.clay, _0xC1E3.accent2) end
for _0xA3FE, gp in ipairs(_0x26B3) do gp[1].BackgroundTransparency = math.clamp(_0x0C44.glass / 100 + gp[2], 0, 0.95) end
for _0xA3FE, _0xEC25 in ipairs(_0xDEE9) do pcall(_0xEC25) end
_0xF744()
for _0xA3FE, _0xEC25 in ipairs(_0xBD20.repaint) do pcall(_0xEC25) end
pcall(function() writefile(_0xA750, _0x8827:JSONEncode(_0x0C44)) end)
end
_0x0328.applyTheme = _0xE9F5
task.defer(function()
local _0xD4F8 = _0xBD20.tab("Theme", 999)
_0xD4F8:section("Preset")
local _0x56CE = {} for _0xA3FE, _0x69BF in ipairs(_0x31E9) do _0x56CE[#_0x56CE + 1] = _0x69BF.name end
local _0xF538 = {}
_0xD4F8:choice("Theme","preset", _0x56CE, function()
_0x0C44.primary, _0x0C44.secondary = nil, nil_0xE9F5()
for _0xA3FE, _0xEC25 in ipairs(_0xF538) do _0xEC25() end
end,"Shared by all my hubs: pick it once and every hub uses it.", _0x0C44)
_0xD4F8:slider("Glass (transparency %)","glass", 5, 45, 1, function() _0xE9F5() end, nil, _0x0C44)
local function _0x6B08(_0x61E7, _0x7AA4)
_0xD4F8:section(_0x61E7)
local _0x1749 = {}
local function _0x2237() return _0x7AA4 =="primary"and _0xC1E3.clay or _0xC1E3.accent2 end
local function _0xCF15() local _0xE9B8, _0xA0F9, _0xBF86 = _0x2237():ToHSV() _0x1749.h, _0x1749.s, _0x1749.v = math.floor(_0xE9B8 * 360 + 0.5), math.floor(_0xA0F9 * 100 + 0.5), math.floor(_0xBF86 * 100 + 0.5) end
_0xCF15()
local _0xEC25 = _0x8C6E(_0xD4F8, 40)
_0x4E19(_0xEC25,"Colour")
local _0xF2E2 = _0xBA6B("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(48, 24), BorderSizePixel = 0, BackgroundColor3 = _0x2237()}, _0xEC25)
_0x4157(_0xF2E2,"pill") _0x0909(_0xF2E2, 0.55)
local _0x9528 = _0x1BB3(_0xBA6B("TextBox", {Text ="", FontFace = _0x9D06(_0x2A9F), TextSize = 12, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -70, 0.5, 0),
Size = UDim2.fromOffset(88, 24), ClearTextOnFocus = false}, _0xEC25),"TextColor3","text")
_0x4157(_0x9528,"pill") _0xD6D3(_0x9528)
local _0xF8A5 = {}
local function _0x851E(_0x661D)
_0x0C44[_0x7AA4] = _0x661D:ToHex()
_0xE9F5()
_0xF2E2.BackgroundColor3 = _0x661D
_0x9528.Text ="#".. _0x661D:ToHex():upper()
end
local function _0x44FF() _0x851E(Color3.fromHSV(_0x1749.h / 360, _0x1749.s / 100, _0x1749.v / 100)) end
_0xF8A5[#_0xF8A5 + 1] = _0xD4F8:slider("Hue","h", 0, 360, 1, _0x44FF, nil, _0x1749)
_0xF8A5[#_0xF8A5 + 1] = _0xD4F8:slider("Saturation","s", 0, 100, 1, _0x44FF, nil, _0x1749)
_0xF8A5[#_0xF8A5 + 1] = _0xD4F8:slider("Brightness","v", 0, 100, 1, _0x44FF, nil, _0x1749)
_0x9528.FocusLost:Connect(function() local _0x661D = _0x6C67((_0x9528.Text:gsub("#",""))) if _0x661D then _0x851E(_0x661D) _0xCF15() for _0xA3FE, _0x69BF in ipairs(_0xF8A5) do _0x69BF() end end end)
local function _0x042F() _0xCF15() for _0xA3FE, _0x69BF in ipairs(_0xF8A5) do _0x69BF() end _0xF2E2.BackgroundColor3 = _0x2237() _0x9528.Text ="#".. _0x2237():ToHex():upper() end
_0x042F()
_0xF538[#_0xF538 + 1] = _0x042F
end
_0x6B08("Primary colour","primary")
_0x6B08("Secondary colour","secondary")
_0xD4F8:button("Reset to preset colours", function() _0x0C44.primary, _0x0C44.secondary = nil, nil _0xE9F5() for _0xA3FE, _0xEC25 in ipairs(_0xF538) do _0xEC25() end end)
_0xF744()
end)
local function _0xFCDE()local _0xFF6A = _0x8FD5:WaitForChild("Remotes")
local _0xD0C2, _0xB0C8 = _0xFF6A:WaitForChild("Functions"), _0xFF6A:WaitForChild("Events")
local _0x8028 = _0xD0D4:WaitForChild("PlayerData"):WaitForChild("__REFLECT")
local _0xEC4E = false
local _0xBEE2 = {}_0x0328.F = _0xBEE2
local function _0x997D(name, ...)
local _0x2224 = _0xD0C2:FindFirstChild(name)
if not _0x2224 then return false,"missing remote ".. name end
return pcall(_0x2224.InvokeServer, _0x2224, ...)
end
local function _0xD650() local _0x8EF2 = _0xD0D4:FindFirstChild("leaderstats") local _0x661D = _0x8EF2 and _0x8EF2:FindFirstChild("Cash") return _0x661D and _0x661D.Value or 0 end
local function _0x9EF4() local _0x8EF2 = _0xD0D4:FindFirstChild("leaderstats") local _0x3955 = _0x8EF2 and _0x8EF2:FindFirstChild("Miles") return _0x3955 and _0x3955.Value or 0 end
local function _0x7AFA() local _0x661D = _0xD0D4.Character return _0x661D and _0x661D:FindFirstChild("HumanoidRootPart") end
local function _0x0B6B(_0xCAD9) _0xCAD9 = math.floor(tonumber(_0xCAD9) or 0) local _0xA0F9 = tostring(math.abs(_0xCAD9)):reverse():gsub("(%d%d%d)","%1,"):reverse():gsub("^,","") return (_0xCAD9 < 0 and"-$"or"$") .. _0xA0F9 end
local function _0x06A8(_0x69BF) local _0x2224 = _0x7AFA() return _0x2224 and _0x69BF and (_0x69BF - _0x2224.Position).Magnitude or math.huge end
_0x0328.liveRequire = (function()
local _0x78E5, _0x20A3 = pcall(require, _0x8FD5.Remotes)
local _0x801B, _0xA7C0 = pcall(require, _0x8FD5.Shared.Network)
return _0x78E5 and _0x801B and type(_0x20A3) =="table"and type(_0xA7C0) =="table"and _0xA7C0.Remotes == _0x20A3
end)()
local function _0xC9FD(_0xAF34, ...)
local _0x1CCE, _0xDF6C, _0x9978 = table.pack(...), nil, false
task.spawn(function() _0xDF6C = table.pack(pcall(_0xAF34, table.unpack(_0x1CCE, 1, _0x1CCE.n))) _0x9978 = true end)
local _0x8861 = os.clock()
while not _0x9978 and os.clock() - _0x8861 < 6 do task.wait() end
if not (_0xDF6C and _0xDF6C[1]) then return nil, _0xDF6C and _0xDF6C[2] or"timed out"end
return table.unpack(_0xDF6C, 2, _0xDF6C.n)
end
local _0x1893 ="needs a stronger executor: this one's require() starts a fresh copy of the game's code, so changes never reach your car"local function _0x6093()
for _0xA3FE, _0x661D in ipairs(workspace:WaitForChild("__PLAYERCARS"):GetChildren()) do
if _0x661D:GetAttribute("OwnerUID") == _0xD0D4.UserId then
local _0x0ED2 = _0x661D:FindFirstChild("DriveSeat")
if _0x0ED2 and _0x0ED2.Occupant and _0x0ED2.Occupant.Parent == _0xD0D4.Character then return _0x661D, true end
end
end
for _0xA3FE, _0x661D in ipairs(workspace.__PLAYERCARS:GetChildren()) do if _0x661D:GetAttribute("OwnerUID") == _0xD0D4.UserId and _0x661D:GetAttribute("EngineOn") then return _0x661D, false end end
end
local _0xBE21 = {cash0 = _0xD650(), miles0 = _0x9EF4(), _0x8861 = os.clock(), jobs = 0, bought = 0, spent = 0, drive = 0}
_0x8B5E(_0xB0C8:WaitForChild("DriveEarningsPaid").OnClientEvent, function(_0xCAD9) _0xBE21.drive += tonumber(_0xCAD9) or 0 end)
_0x0328.why ="idle"local _0xB6FB = {}
function _0xBEE2.log(_0xEF83)
table.insert(_0xB6FB, 1, os.date("%H:%M") .."  ".. _0xEF83)
if #_0xB6FB > 6 then table.remove(_0xB6FB) end
end
local function _0xC17F(_0xEC25)
local _0x61E5 = {_0xEC25 = _0xEC25, _0x2D74 = _0xEC25:GetAttribute("Id"), pay = _0xEC25:GetAttribute("Payment") or 0, exp = _0xEC25:GetAttribute("EXPReward") or 0, _0xA741 = _0xEC25:GetAttribute("Quality") or 0,
who = _0xEC25:GetAttribute("CustomerName") or"?", _0x3F13 = _0xEC25:GetAttribute("Status"), tasks = 0, _0x9978 = 0, installs = 0, accepted = _0xEC25:GetAttribute("AcceptedAt")}
local _0xBF86 = _0xEC25:FindFirstChild("Vehicle") _0x61E5.car = _0xBF86 and _0xBF86:GetAttribute("DisplayName") or"car"local _0xA48E = _0xEC25:FindFirstChild("Tasks")
for _0xA3FE, x in ipairs(_0xA48E and _0xA48E:GetChildren() or {}) do
_0x61E5.tasks += 1
if x:GetAttribute("IsComplete") then _0x61E5.done += 1 elseif x:GetAttribute("Type") =="InstallEngineComponent"or x:GetAttribute("IsScrapped") then _0x61E5.installs += 1 end
end
return _0x61E5
end
function _0xBEE2.offers() local _0x61E5 = {} local _0xB9CE = _0x8028:FindFirstChild("CustomerJobs") _0xB9CE = _0xB9CE and _0xB9CE:FindFirstChild("Offers") for _0xA3FE, _0xEC25 in ipairs(_0xB9CE and _0xB9CE:GetChildren() or {}) do _0x61E5[#_0x61E5 + 1] = _0xC17F(_0xEC25) end return _0x61E5 end
function _0xBEE2.active() local _0x61E5 = {} local _0xB9CE = _0x8028:FindFirstChild("CustomerJobs") _0xB9CE = _0xB9CE and _0xB9CE:FindFirstChild("ActiveJobs") for _0xA3FE, _0xEC25 in ipairs(_0xB9CE and _0xB9CE:GetChildren() or {}) do _0x61E5[#_0x61E5 + 1] = _0xC17F(_0xEC25) end return _0x61E5 end
local _0x562C = {
["Highest pay"] = function(_0x20A3, _0xA677) return _0x20A3.pay > _0xA677.pay end,
["Most EXP"] = function(_0x20A3, _0xA677) return _0x20A3.exp > _0xA677.exp end,
["Pay per task"] = function(_0x20A3, _0xA677) return _0x20A3.pay / math.max(_0x20A3.tasks, 1) > _0xA677.pay / math.max(_0xA677.tasks, 1) end,
["Fewest tasks"] = function(_0x20A3, _0xA677) if _0x20A3.tasks == _0xA677.tasks then return _0x20A3.pay > _0xA677.pay end return _0x20A3.tasks < _0xA677.tasks end,
}
function _0xBEE2.bestOffer()
local _0x0422 = {}
for _0xA3FE, _0xC6FF in ipairs(_0xBEE2.offers()) do if _0xC6FF.id and _0xC6FF.pay >= _0xFC3C.JobMinPay and _0xC6FF.status ~="Expired"then _0x0422[#_0x0422 + 1] = _0xC6FF end end
table.sort(_0x0422, _0x562C[_0xFC3C.JobPick] or _0x562C["Highest pay"])
return _0x0422[1], _0x0422
end
function _0xBEE2.accept(_0xC6FF)
local _0x78E5, _0xDF6C, _0xEF83 = _0x997D("AcceptCustomerJob", _0xC6FF.id)
_0xBEE2.log((_0x78E5 and _0xDF6C ~= false) and ("Accepted ".. _0xC6FF.who .."'s ".. _0xC6FF.car .." (".. _0x0B6B(_0xC6FF.pay) ..")") or ("Couldn't accept ".. _0xC6FF.who .."'s job"))
_0x183D("Customer jobs", (_0x78E5 and _0xDF6C ~= false) and ("Took ".. _0xC6FF.who .."'s ".. _0xC6FF.car .." · ".. _0x0B6B(_0xC6FF.pay)) or ("Couldn't take the job: ".. tostring(_0xEF83 or _0xDF6C)), (_0x78E5 and _0xDF6C ~= false) and _0xC1E3.clay or Color3.fromRGB(255, 120, 110))
return _0x78E5 and _0xDF6C ~= false
end
local _0x3999, _0x4596 = {}, {}
local _0x018C = {}
_0xBEE2.nextStep, _0xBEE2.nextAccept = 0, 0
function _0xBEE2.paceSec() return math.max(_0xFC3C.JobPace or 0, 0) * 60 end
function _0xBEE2.stepGap() return _0xBEE2.paceSec() / 24 * (0.6 + math.random() * 0.8) endlocal function _0x4205(_0x2D74) if not _0x018C[_0x2D74] then _0x018C[_0x2D74] = _0xBEE2.paceSec() * (0.85 + math.random() * 0.3) end return _0x018C[_0x2D74] end
_0xA5F0(3, function()
if _0xEC4E then return end
local _0x8C27 = _0xBEE2.active()
for _0xA3FE, _0xC6FF in ipairs(_0x8C27) do
local _0x6FA5 = _0xC6FF.accepted and (workspace:GetServerTimeNow() - _0xC6FF.accepted) or math.huge
local _0x5CA3 = math.max(_0x4205(_0xC6FF.id) - _0x6FA5, 0)
_0xBEE2.handWhy = (_0xFC3C.AutoComplete and _0xC6FF.tasks > 0 and _0xC6FF.done >= _0xC6FF.tasks and _0x5CA3 > 0) and string.format("all done · handing over in %d:%02d (pace)", _0x5CA3 // 60, math.floor(_0x5CA3 % 60)) or nil
if _0xFC3C.AutoComplete and _0xC6FF.tasks > 0 and _0xC6FF.done >= _0xC6FF.tasks and not _0x4596[_0xC6FF.id] and _0x5CA3 <= 0 then
_0x4596[_0xC6FF.id] = true
local _0x78E5, _0xDF6C, _0xEF83 = _0x997D("CompleteCustomerJob", _0xC6FF.id)
if _0x78E5 and _0xDF6C ~= false then _0xBE21.jobs += 1 _0xBEE2.handWhy = nil _0xBEE2.nextAccept = os.clock() + (_0xBEE2.paceSec() > 0 and math.random(8, 25) or 0) _0xBEE2.log("Handed over ".. _0xC6FF.car .." (".. _0x0B6B(_0xC6FF.pay) ..")") _0x183D("Customer jobs","Handed over ".. _0xC6FF.car .." · ".. _0x0B6B(_0xC6FF.pay), _0xC1E3.clay)
else _0x4596[_0xC6FF.id] = nil _0x183D("Customer jobs","Couldn't hand over yet: ".. tostring(_0xEF83 or _0xDF6C)) end
end
if _0xFC3C.AutoOrder and _0xC6FF.installs > 0 and not _0x3999[_0xC6FF.id] then
_0x3999[_0xC6FF.id] = true
local _0xEBFD, _0x1284, _0xBE8D = _0x997D("PreviewJobParts", _0xC6FF.id)
if _0xEBFD and _0x1284 == true and type(_0xBE8D) =="table"and type(_0xBE8D.Items) =="table"and next(_0xBE8D.Items) then
local _0x78E5, _0xDF6C = _0x997D("OrderJobParts", _0xC6FF.id)
local _0xDF3D = _0x78E5 and _0xDF6C == true
_0xBEE2.log(_0xDF3D and ("Ordered parts for ".. _0xC6FF.car .." (".. _0x0B6B(_0xBE8D.Total or 0) ..", ~".. math.ceil((_0xBE8D.Seconds or 0) / 60) .." min)") or ("Couldn't order parts for ".. _0xC6FF.car))
_0x183D("Customer jobs", _0xDF3D and ("Ordered the parts for ".. _0xC6FF.car .." · ".. _0x0B6B(_0xBE8D.Total or 0) .." · arrives in ~".. math.ceil((_0xBE8D.Seconds or 0) / 60) .." min") or"Couldn't order the parts")
end
end
end
if #_0x8C27 == 0 then _0xBEE2.handWhy = nil end
if _0xFC3C.AutoAccept and #_0x8C27 == 0 and os.clock() >= _0xBEE2.nextAccept and not (_0xBEE2.flipTurn and _0xBEE2.flipTurn()) then
local _0xC6FF = _0xBEE2.bestOffer()
if _0xC6FF then _0xBEE2.accept(_0xC6FF) end
end
end)
do
local _0x79ED = game:GetService("CollectionService")
local _0xA445 = _0xFF6A:WaitForChild("Events")
local function _0xEC9A(_0x2D74) for _0xA3FE, _0x661D in ipairs(workspace.__PLAYERCARS:GetChildren()) do if _0x661D:GetAttribute("CustomerJobId") == _0x2D74 then return _0x661D end end end
local function _0x036E() local _0x79E1 = workspace:FindFirstChild("__DEBRIS") _0x79E1 = _0x79E1 and _0x79E1:FindFirstChild("LooseParts") return _0x79E1 and _0x79E1:FindFirstChild(tostring(_0xD0D4.UserId)) end
local function _0xFA6B(_0x69BF) return _0x69BF:GetAttribute("EngineCategory") or _0x69BF:GetAttribute("ChassisPartId") or _0x69BF.Name end
local function _0x759D(_0x69BF) return _0x69BF:GetAttribute("ChassisPartId") ~= nil or _0x79ED:HasTag(_0x69BF,"ChassisPart") or _0x79ED:HasTag(_0x69BF,"DetachedChassisPart") end
local function _0x7CA5(_0x2D74, _0x3015)
local _0xEC25 = _0x036E()
for _0xA3FE, _0x69BF in ipairs(_0xEC25 and _0xEC25:GetChildren() or {}) do if _0x69BF:GetAttribute("CustomerJobId") and _0x2D74:find(_0x69BF:GetAttribute("CustomerJobId"), 1, true) == 1 and (not _0x3015 or _0xFA6B(_0x69BF) == _0x3015) then return _0x69BF end end
end
local function _0x259A(_0x2D74, _0x3015)
local _0xEC25 = _0x036E()
for _0xA3FE, _0x69BF in ipairs(_0xEC25 and _0xEC25:GetChildren() or {}) do if _0x69BF:GetAttribute("CustomerJobId") and _0x2D74:find(_0x69BF:GetAttribute("CustomerJobId"), 1, true) == 1 and _0xFA6B(_0x69BF) == _0x3015 and _0x69BF:GetAttribute("IsUsedPart") ~= true then return _0x69BF end end
end
local function _0x6B8D(_0x2D74)
local _0x61E5, _0xEC25 = {}, _0x036E()
for _0xA3FE, _0x69BF in ipairs(_0xEC25 and _0xEC25:GetChildren() or {}) do if _0x69BF:GetAttribute("CustomerJobId") and _0x2D74:find(_0x69BF:GetAttribute("CustomerJobId"), 1, true) == 1 then _0x61E5[#_0x61E5 + 1] = _0x69BF end end
return _0x61E5
end
local function _0x4811(_0xBD15, _0x3015)
for _0xA3FE, tag in ipairs({"EnginePart","ChassisPart"}) do
for _0xA3FE, _0x69BF in ipairs(_0x79ED:GetTagged(tag)) do if _0x69BF:IsDescendantOf(_0xBD15) and _0xFA6B(_0x69BF) == _0x3015 then return _0x69BF end end
end
end
local function _0x5168(_0xBD15, _0xEF83)
if type(_0xEF83) ~="string"then return nil end
_0xEF83 = _0xEF83:gsub("<[^>]->","")
local _0xCAD9 = _0xEF83:match("[Rr]emove the (.-) before") or _0xEF83:match("[Rr]emove (.-) first")
if not _0xCAD9 then return nil end
_0xCAD9 = _0xCAD9:gsub(" and %d+ others?$",""):gsub(" and .+$",""):gsub("^the ","")
return _0x4811(_0xBD15, (_0xCAD9:gsub(" ","")))
end
local function _0x7EFB(_0xBD15, _0x69BF, depth)
local _0xAF34 = _0x759D(_0x69BF) and"DetachChassisPart"or"DetachEnginePart"local _0x78E5, _0xDF6C, _0xEF83 = _0x997D(_0xAF34, _0x69BF)
if _0x78E5 and (_0xDF6C == true or (_0xDF6C == nil and _0xEF83 == nil)) then return true end
local _0xA677 = _0x5168(_0xBD15, _0xEF83)
if _0xA677 and (depth or 0) < 8 and _0x7EFB(_0xBD15, _0xA677, (depth or 0) + 1) then return _0x7EFB(_0xBD15, _0x69BF, (depth or 0) + 1) end
return false
end
local _0x0390local function _0xE6F6(_0xBD15, _0x69BF, clearWay, _0x2D74, depth)
local _0x1E74 = _0x69BF:GetAttribute("WheelCorner") and {"InstallWheel"} or _0x69BF:GetAttribute("BodyPanelItemId") and {"InstallBodyPanel"} or _0x759D(_0x69BF) and {"InstallChassisPart"} or _0x69BF:GetAttribute("EngineCategory") and {"InstallEngineComponent"}
or {"InstallEngineComponent","InstallChassisPart","InstallBodyPanel","InstallBodyKit","InstallWheel"}
for _0xA3FE = 1, 6 do
local _0xEF83
for _0xA3FE, _0xAF34 in ipairs(_0x1E74) do
local _0x78E5, _0xDF6C, _0x3955 = _0x997D(_0xAF34, _0xBD15, _0x69BF, _0x69BF:GetAttribute("WheelCorner"))if _0x78E5 and _0xDF6C == true then return true end
if type(_0x3955) =="string"and (not _0xEF83 or _0x3955:find("first") or _0x3955:find("before")) then _0xEF83 = _0x3955 end
end
local _0xA677 = clearWay and _0x5168(_0xBD15, _0xEF83)
if _0xA677 then if not _0x7EFB(_0xBD15, _0xA677) then return false, _0xEF83 end
elselocal _0xA741 = _0x2D74 and (depth or 0) < 6 and _0x0390(_0x2D74, _0xBD15, _0xEF83, _0xFA6B(_0x69BF))
if not (_0xA741 and _0xE6F6(_0xBD15, _0xA741, clearWay, _0x2D74, (depth or 0) + 1)) then return false, _0xEF83 end
end
task.wait(0.3)
end
return false
end
local function _0x6C3B(_0x69BF) return _0x69BF:GetAttribute("Repairing") == true end
local function _0xD747(_0x2D74, factor) local _0xCAD9 = 0 for _0xA3FE, _0x69BF in ipairs(_0x6B8D(_0x2D74)) do if _0x6C3B(_0x69BF) and _0x69BF:GetAttribute("RepairFactor") == factor then _0xCAD9 += 1 end end return _0xCAD9 end
local function _0x535D(_0x2D74, _0x69BF, factor)
if factor =="Wear"and (_0x69BF:GetAttribute("Rust") or 0) > 0 then factor ="Rust"end
if _0x6C3B(_0x69BF) or _0xD747(_0x2D74, factor) >= 3 then return factor end
_0xA445.RepairPart:FireServer(_0x69BF, factor, nil)
return factor
end
local function _0x58CF(_0xA0F9) return tostring(_0xA0F9):lower():gsub("[^%a]","") end
local function _0xEF6D(_0x2D74, target, newOnly)
for _0xA3FE, it in ipairs(_0x8028.Inventory:GetChildren()) do
local _0x700A = it:FindFirstChild("Metadata")
if it:GetAttribute("Class") ~="Vehicles"and _0x700A and _0x700A:GetAttribute("CustomerJobId") == _0x2D74 and _0x58CF(it:GetAttribute("ItemId")):find(_0x58CF(target), 1, true)
and not (newOnly and _0x700A:GetAttribute("IsUsedPart") == true) then
local _0x78E5, _0xDF6C = _0x997D("WithdrawPart", it:GetAttribute("UUID"))
if _0x78E5 and _0xDF6C then task.wait(1) return newOnly and _0x259A(_0x2D74, target) or _0x7CA5(_0x2D74, target) end
end
end
end
_0x0390 = function(_0x2D74, _0xBD15, _0xEF83, own)local _0xCAD9 = type(_0xEF83) =="string"and _0xEF83:gsub("<[^>]->",""):match("[Ii]nstall the (.-) first")
local _0x3015 = _0xCAD9 and (_0xCAD9:gsub("[^%w]",""))
if not _0x3015 or _0x3015 == own or _0x4811(_0xBD15, _0x3015) then return end
return _0x7CA5(_0x2D74, _0x3015) or _0xEF6D(_0x2D74, _0x3015)
end
_0xBEE2.workWhy = nil
_0xA5F0(1, function()
if _0xEC4E or not _0xFC3C.AutoWork then _0xBEE2.workWhy = nil return end
local _0x630A = _0x8028.CustomerJobs.ActiveJobs:GetChildren()[1]
if not _0x630A then _0xBEE2.workWhy = nil return end
local _0x2D74 = _0x630A:GetAttribute("Id")
local _0xBD15 = _0xEC9A(_0x2D74)
if not _0xBD15 then
if not _0xBEE2.flipBusy and _0x8028:GetAttribute("Location") ~="PlayerShop"and os.clock() > (_0xBEE2.shopTrip or 0) then
_0xBEE2.shopTrip = os.clock() + 15
local _0xE9B8 = _0xD0D4.Character and _0xD0D4.Character:FindFirstChildOfClass("Humanoid") if _0xE9B8 and _0xE9B8.SeatPart then _0xE9B8.Sit = false task.wait(0.5) end
_0x997D("TravelToLocation","YourShop")
end
_0xBEE2.workWhy ="the customer's car isn't in your shop"return
end
local _0xA9A7, _0x7FC6, _0x90F7 = {}, {}, {}
for _0xA3FE, _0x61E5 in ipairs(_0x630A.Tasks:GetChildren()) do
_0x7FC6[_0x61E5:GetAttribute("Target")] = _0x61E5:GetAttribute("Type")
if _0x61E5:GetAttribute("IsScrapped") then _0x90F7[_0x61E5:GetAttribute("Target")] = true end
if not _0x61E5:GetAttribute("IsComplete") then _0xA9A7[#_0xA9A7 + 1] = _0x61E5 end
end
local _0xC294
for _0xA3FE, _0x61E5 in ipairs(_0xA9A7) do
local _0x574D, _0x3015 = _0x61E5:GetAttribute("Type"), _0x61E5:GetAttribute("Target")
if (_0x574D =="RepairEngineComponent"or _0x574D =="ChargeBattery") and not _0x90F7[_0x3015] then
local _0x69BF = _0x7CA5(_0x2D74, _0x3015)
if _0x69BF and (_0x69BF:GetAttribute("Damage") or 0) < 100 then
local _0x3655 = _0x535D(_0x2D74, _0x69BF, _0x574D =="ChargeBattery"and"Charge"or"Wear")
_0xC294 = _0xC294 or ((_0x3655 =="Charge"and"charging the "or _0x3655 =="Rust"and"cleaning rust off the "or"polishing the ") .. _0x3015 .." (".. math.floor(_0x69BF:GetAttribute("Damage") or 0) .."%)")
end
end
end
local _0x8DE5 = os.clock() < _0xBEE2.nextStepif _0x8DE5 then _0xC294 = _0xC294 or"taking it slow (pace)"end
for _0xA3FE, _0x61E5 in ipairs(_0xA9A7) do
if _0x8DE5 then break end
local _0x574D, _0x3015 = _0x61E5:GetAttribute("Type"), _0x61E5:GetAttribute("Target")
if _0x90F7[_0x3015] then
local _0x1A00 = _0x4811(_0xBD15, _0x3015)
if _0x1A00 and _0x1A00:GetAttribute("IsUsedPart") ~= false and (_0x1A00:GetAttribute("Damage") or 100) < 100 then
_0xC294 = _0xC294 or ("taking off the scrapped ".. _0x3015) _0x8DE5 = _0x7EFB(_0xBD15, _0x1A00)
elseif not _0x1A00 then
local _0x69BF = _0x259A(_0x2D74, _0x3015) or _0xEF6D(_0x2D74, _0x3015, true)
if _0x69BF then _0xC294 = _0xC294 or ("fitting the new ".. _0x3015) _0x8DE5 = _0xE6F6(_0xBD15, _0x69BF, true, _0x2D74)
else _0xC294 = _0xC294 or ("waiting for the new ".. _0x3015 .." (order it / open the delivery)") end
end
elseif _0x574D =="InstallEngineComponent"then
local _0x69BF = _0x7CA5(_0x2D74, _0x3015) or _0xEF6D(_0x2D74, _0x3015)
if _0x69BF then
_0xC294 = _0xC294 or ("installing the ".. _0x3015)
_0x8DE5 = _0xE6F6(_0xBD15, _0x69BF, true, _0x2D74)
else _0xC294 = _0xC294 or ("waiting for the ".. _0x3015 .." part (order it / open the delivery)") end
elseif _0x574D =="RepairEngineComponent"or _0x574D =="ChargeBattery"then
local _0x69BF = _0x7CA5(_0x2D74, _0x3015)
if not _0x69BF then
local _0x1A00 = _0x4811(_0xBD15, _0x3015)
if _0x1A00 then _0xC294 = _0xC294 or ("taking off the ".. _0x3015 .." to repair it") _0x8DE5 = _0x7EFB(_0xBD15, _0x1A00)
elseif _0xEF6D(_0x2D74, _0x3015) then _0x8DE5 = true end
elseif (_0x69BF:GetAttribute("Damage") or 0) >= 100 and not _0x6C3B(_0x69BF) then
_0xC294 = _0xC294 or ("putting the ".. _0x3015 .." back")
_0x8DE5 = _0xE6F6(_0xBD15, _0x69BF, true, _0x2D74)
end
end
end
if not _0x8DE5 then
for _0xA3FE, _0x69BF in ipairs(_0x6B8D(_0x2D74)) do
local _0x3637 = _0x7FC6[_0xFA6B(_0x69BF)]
local _0xF372 = ((_0x3637 =="RepairEngineComponent"or _0x3637 =="ChargeBattery") and (_0x69BF:GetAttribute("Damage") or 0) < 100) or (_0x90F7[_0xFA6B(_0x69BF)] and _0x69BF:GetAttribute("IsUsedPart") == true)
if not _0xF372 and not _0x6C3B(_0x69BF) and _0xE6F6(_0xBD15, _0x69BF, false, _0x2D74) then _0xC294 = _0xC294 or ("putting the ".. _0xFA6B(_0x69BF) .." back") _0x8DE5 = true break end
end
end
if not _0x8DE5 and #_0x6B8D(_0x2D74) == 0 then
for _0xA3FE, it in ipairs(_0x8028.Inventory:GetChildren()) do
local _0x700A = it:FindFirstChild("Metadata")
local _0xF7A7 = it:GetAttribute("ItemId")
local _0x48DA = _0x90F7[_0xF7A7] and _0x700A and _0x700A:GetAttribute("IsUsedPart") == true
if _0x48DA and _0xFC3C.TrashScrapped then
local _0x78E5, _0xDF6C = _0x997D("DiscardPart", it:GetAttribute("UUID"))
if _0x78E5 and _0xDF6C ~= false then _0xBEE2.log("Threw away the scrapped ".. tostring(_0xF7A7)) end
elseif not _0x48DA and it:GetAttribute("Class") ~="Vehicles"and _0x700A and _0x700A:GetAttribute("CustomerJobId") == _0x2D74 and not _0x4811(_0xBD15, _0xF7A7) then
if _0xEF6D(_0x2D74, _0xF7A7) then _0xC294 = _0xC294 or ("bringing the ".. tostring(_0xF7A7) .." back out") break end
end
end
end
if _0x8DE5 and os.clock() >= _0xBEE2.nextStep then _0xBEE2.nextStep = os.clock() + _0xBEE2.stepGap() end
_0xBEE2.workWhy = #_0xA9A7 > 0 and (_0xC294 or"working") or nil
end)
end
_0xA5F0(4, function()
if _0xEC4E or not _0xFC3C.AutoCollect then return end
for _0xA3FE, _0x79E1 in ipairs(workspace:GetDescendants()) do
local _0x2D74 = _0x79E1:GetAttribute("DeliveryId")
if type(_0x2D74) =="string"and not _0x79E1:GetAttribute("MLH_Opened") then
local _0x78E5, _0xDF6C = _0x997D("OpenPartDelivery", _0x2D74)
if _0x78E5 and _0xDF6C == true then _0x79E1:SetAttribute("MLH_Opened", true) _0xBEE2.log("Opened a part delivery") _0x183D("Deliveries","Opened a part delivery") end
end
end
end)
local _0x4B11, _0x3693
pcall(function() _0x4B11 = require(_0x8FD5.Shared.JunkyardOdds) end)
pcall(function() _0x3693 = require(_0x8FD5.Shared.Directory.Vehicles) end)
function _0xBEE2.junk()
local _0x61E5 = {}
local _0x4E61 = workspace:FindFirstChild("__JUNKYARD") _0x4E61 = _0x4E61 and _0x4E61:FindFirstChild("Cars")
for _0xA3FE, _0x3955 in ipairs(_0x4E61 and _0x4E61:GetChildren() or {}) do
local _0x130C = _0x3955:FindFirstChild("__REFLECT")
local _0xBF86 = _0x130C and _0x130C:FindFirstChild("Value")
if _0xBF86 then
local _0xC2D6, _0xAE2C, _0x16F4, _0x0488 = _0xBF86:GetAttribute("Restored") or 0, _0xBF86:GetAttribute("Profit") or 0, _0xBF86:GetAttribute("StripCost") or 0, _0xBF86:GetAttribute("PartsCost") or 0
local _0x661D = {_0x3955 = _0x3955, restored = _0xC2D6, _0x7092 = _0xAE2C, margin = _0xBF86:GetAttribute("Margin") or 0, price = _0xC2D6 - _0xAE2C - _0x16F4 - _0x0488, dir = _0x3955:GetAttribute("VehicleId") or _0x3955.Name:gsub("^Junkyard_","")}
_0x661D.uuid, _0x661D.parts = _0x130C:GetAttribute("Uuid"), _0x0488
local _0xF727 = _0x130C:GetAttribute("Price") if type(_0xF727) =="number"and _0xF727 > 0 then _0x661D.price = _0xF727 end
local _0x744E = type(_0x3693) =="table"and _0x3693[_0x661D.dir]
_0x661D.name = type(_0x744E) =="table"and (_0x744E.DisplayName or _0x744E.Name) or _0x661D.dir
if _0x4B11 and _0x4B11.CarShare then local _0x9F51 = _0xC9FD(_0x4B11.CarShare, _0x661D.dir) if type(_0x9F51) =="number"then _0x661D.share = _0x9F51 end end
local _0x9C12, _0xCAD9 = 0, 0
for _0xA3FE, _0x69BF in ipairs(_0x130C:GetDescendants()) do local _0xE78B = _0x69BF:GetAttribute("Damage") if type(_0xE78B) =="number"then _0x9C12 += _0xE78B _0xCAD9 += 1 end end
_0x661D.cond = _0xCAD9 > 0 and math.floor(_0x9C12 / _0xCAD9) or nil
local _0x700A = _0x130C:FindFirstChild("Metadata") _0x661D.rust = _0x700A and _0x700A:GetAttribute("PaintRusted") == true
_0x661D.pos = _0x3955:GetPivot().Position
_0x61E5[#_0x61E5 + 1] = _0x661D
end
end
return _0x61E5
end
local _0x1A77 = {}
local function _0x28D4(_0x3955) local _0xECF3 = _0x1A77[_0x3955] if _0xECF3 then pcall(_0xECF3.bb.Destroy, _0xECF3.bb) pcall(_0xECF3.hl.Destroy, _0xECF3.hl) _0x1A77[_0x3955] = nil end end
_0xA5F0(0.5, function()
local _0x0422 = _0xFC3C.JunkESP and _0xBEE2.junk() or {}
local _0x1D24, _0x142A = nil, {}
for _0xA3FE, _0x661D in ipairs(_0x0422) do if _0x661D.price <= _0xD650() and (not _0x1D24 or _0x661D.profit > _0x1D24.profit) then _0x1D24 = _0x661D end end
for _0xA3FE, _0x661D in ipairs(_0x0422) do
local _0xECAF = _0x661D.profit >= _0xFC3C.JunkMinProfit and (not _0xFC3C.JunkAffordable or _0x661D.price <= _0xD650())
if _0xECAF then
_0x142A[_0x661D.m] = true
local _0xECF3 = _0x1A77[_0x661D.m]
if not _0xECF3 then
local _0x8E46 = _0x661D.m.PrimaryPart or _0x661D.m:FindFirstChildWhichIsA("BasePart", true)
_0xECF3 = {bb = _0xBA6B("BillboardGui", {AlwaysOnTop = true, Size = UDim2.fromOffset(230, 70), StudsOffset = Vector3.new(0, 5, 0), Adornee = _0x8E46}, _0x229A),
hl = _0xBA6B("Highlight", {FillTransparency = 0.8, OutlineTransparency = 0.2, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, Adornee = _0x661D.m}, _0x229A)}
_0xECF3.t = _0xBA6B("TextLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13, TextStrokeTransparency = 0.3, RichText = true}, _0xECF3.bb)
_0x1A77[_0x661D.m] = _0xECF3 _0x0328.insts[#_0x0328.insts + 1] = _0xECF3.bb _0x0328.insts[#_0x0328.insts + 1] = _0xECF3.hl
end
local _0x442B = _0x1D24 and _0x1D24.m == _0x661D.m
local _0x7698 = _0x442B and Color3.fromRGB(255, 214, 90) or (_0x661D.profit > 0 and Color3.fromRGB(110, 230, 140) or Color3.fromRGB(255, 120, 110))
_0xECF3.t.TextColor3, _0xECF3.hl.FillColor, _0xECF3.hl.OutlineColor = _0x7698, _0x7698, _0x7698
_0xECF3.t.Text = string.format("%s%s\n%s  ·  profit %s (%d%%)\ncondition %s%s%s  ·  %dm",
_0x442B and"★ BEST  "or"", _0x661D.name, _0x0B6B(_0x661D.price), _0x0B6B(_0x661D.profit), math.floor(_0x661D.margin * 100),
_0x661D.cond and (_0x661D.cond .."%") or"?", _0x661D.rust and" · rust"or"", _0x661D.share and string.format(" · %.1f%% spawn", _0x661D.share * (_0x661D.share <= 1 and 100 or 1)) or"", math.floor(_0x06A8(_0x661D.pos) * 0.28))
end
end
for _0x3955 in pairs(_0x1A77) do if not _0x142A[_0x3955] or not _0x3955.Parent then _0x28D4(_0x3955) end end
end)
function _0xBEE2.buyJunk(_0x661D)
local _0xFD7F, _0xE9B8 = _0x7AFA(), _0xD0D4.Character and _0xD0D4.Character:FindFirstChildOfClass("Humanoid")
if not (_0xFD7F and _0x661D.uuid and _0x661D.m.Parent) then return false,"the car's gone"end
if _0xE9B8 and _0xE9B8.SeatPart then _0xE9B8.Sit = false task.wait(0.5) end
local _0x4A03, _0xC306 = _0x661D.m:GetBoundingBox()
_0xFD7F.CFrame = CFrame.new(_0x4A03.Position + _0x4A03.RightVector * (_0xC306.X / 2 + 3) + Vector3.new(0, 2, 0))
task.wait(0.8)
local _0x78E5, _0xDF6C, _0xEF83
for _0xA3FE = 1, 2 do_0xB0C8.JunkyardHold:FireServer(_0x661D.uuid, true)
task.wait(1.2)
_0x78E5, _0xDF6C, _0xEF83 = _0x997D("BuyJunkyardCar", _0x661D.uuid)
if _0x78E5 and _0xDF6C == true or not tostring(_0xEF83 or _0xDF6C):find("look") then break end
end
_0xB0C8.JunkyardHold:FireServer(_0x661D.uuid, false)
if _0x78E5 and _0xDF6C == true then _0xBE21.bought += 1 _0xBE21.spent += _0x661D.price return true end
return false, _0xEF83 or _0xDF6C
end
local _0x8415, _0x39FF = 0, os.clock()
_0xA5F0(2, function()
if _0xEC4E or not _0xFC3C.Snipe then _0x39FF = os.clock() return end
local _0x23FA
for _0xA3FE, _0x661D in ipairs(_0xBEE2.junk()) do
if _0x661D.uuid and _0x661D.profit >= _0xFC3C.SnipeMinProfit and _0x661D.price >= _0xFC3C.SnipeMinPrice and (_0x661D.price <= _0xFC3C.SnipeMaxPrice or _0xFC3C.SnipeMaxPrice < _0xFC3C.SnipeMinPrice) and _0xD650() - _0x661D.price >= _0xFC3C.SnipeReserve and (not _0x23FA or _0x661D.profit > _0x23FA.profit) then _0x23FA = _0x661D end
end
if _0x23FA and os.clock() - _0x8415 > 7 then
_0x8415 = os.clock()
local _0xDF3D, _0xEF83 = _0xBEE2.buyJunk(_0x23FA)
if _0xDF3D then _0x39FF = os.clock() end
_0x183D("Junkyard sniper", _0xDF3D and ("Bought ".. _0x23FA.name .." for ".. _0x0B6B(_0x23FA.price) .." · profit ".. _0x0B6B(_0x23FA.profit)) or ("Couldn't buy ".. _0x23FA.name ..": ".. tostring(_0xEF83)), _0xDF3D and _0xC1E3.clay or Color3.fromRGB(255, 120, 110))
elseif not _0x23FA and _0xFC3C.SnipeHop and os.clock() - _0x39FF > 25 then
_0x39FF = os.clock()
_0xBEE2.hop("any")
end
end)
do
local _0x79ED = game:GetService("CollectionService")
local _0xEDA7 ="MLHub_flip_".. _0xD0D4.UserId ..".json"local _0x7F24 = {_0xDF23 = {}}
pcall(function() local _0x61E5 = _0x8827:JSONDecode(readfile(_0xEDA7)) if type(_0x61E5) =="table"and type(_0x61E5.cars) =="table"then _0x7F24 = _0x61E5 end end)
local function _0xB19D() pcall(writefile, _0xEDA7, _0x8827:JSONEncode(_0x7F24)) end
local _0x1180 = {flips = 0, _0x7092 = 0}
_0xBEE2.flipStats, _0xBEE2.flipWhy, _0xBEE2.flipBusy = _0x1180, nil, false
local _0xC2C4 = -1
local function _0x5961() local _0x661D = _0xD0D4.Character return _0x661D and _0x661D:FindFirstChildOfClass("Humanoid") end
local function _0xC089() local _0x61E5 = {} for _0xA3FE, it in ipairs(_0x8028.Inventory:GetChildren()) do if it:GetAttribute("Class") =="Vehicles"then _0x61E5[it:GetAttribute("UUID")] = it end end return _0x61E5 end
local function _0x7E6A()
for _0xA3FE, _0x661D in ipairs(workspace.__PLAYERCARS:GetChildren()) do
local _0x2D74 = _0x661D:GetAttribute("VehicleUUID")
if _0x661D:GetAttribute("OwnerUID") == _0xD0D4.UserId and _0x2D74 and _0x7F24.cars[_0x2D74] then return _0x661D, _0x7F24.cars[_0x2D74] end
end
end
local function _0x770A() local _0xE9B8 = _0x5961() if _0xE9B8 and _0xE9B8.SeatPart then _0xE9B8.Sit = false _0xE9B8.Jump = true task.wait(0.8) end end
local function _0x8482(_0xBD15, _0xE495, standAt)
_0x770A()
local _0x78E5, _0xDF6C, _0xEF83 = _0x997D("TravelToLocation", _0xE495)
if not (_0x78E5 and _0xDF6C) and not tostring(_0xEF83):find("already") then _0xBEE2.flipWhy ="couldn't travel: ".. tostring(_0xEF83 or _0xDF6C) return false end
task.wait(4)
if not _0xBD15 then return true end
local _0xFD7F = _0x7AFA()
if _0xFD7F and standAt then _0xFD7F.CFrame = CFrame.new(standAt) task.wait(1) end
local _0x801B, _0x6017, _0x9AFA = _0x997D("RequestSpawnVehicle", _0xBD15:GetAttribute("VehicleUUID"))
if not (_0x801B and _0x6017) then _0xBEE2.flipWhy ="couldn't bring the car: ".. tostring(_0x9AFA or _0x6017) return false end
task.wait(3)
_0x770A()return true
end
local function _0x20FF(_0x69BF) local _0xFD7F = _0x7AFA() if _0xFD7F and (_0xFD7F.Position - _0x69BF).Magnitude > 25 then _0x770A() _0xFD7F.CFrame = CFrame.new(_0x69BF + Vector3.new(0, 4, 0)) task.wait(0.8) end end
local function _0x2FDD(_0xBD15, _0x4A03)local _0x69BF = _0xBD15:GetPivot().Position local _0xB638 = _0x69BF.Y
for _0xA3FE, _0x79E1 in ipairs(_0xBD15:GetDescendants()) do if _0x79E1:IsA("BasePart") and (_0x79E1.Position - _0x69BF).Magnitude < 20 then _0xB638 = math.min(_0xB638, _0x79E1.Position.Y - _0x79E1.Size.Y / 2) end end
_0xBD15:PivotTo(_0x4A03 * CFrame.new(0, math.clamp(_0x69BF.Y - _0xB638, 0, 8) + 0.5, 0)) task.wait(1.2)
end
local function _0x41B3(_0xD4E4, _0xBD15)
local _0x0422 = {}
if _0xD4E4 =="Prep"then
local _0xEC25 = workspace:FindFirstChild("__INTERACTIONS") _0xEC25 = _0xEC25 and _0xEC25:FindFirstChild("PaintShop")
for _0xA3FE, _0x79E1 in ipairs(_0xEC25 and _0xEC25:GetDescendants() or {}) do if _0x79E1.Name =="PrepBooth_Area"and _0x79E1:IsA("BasePart") then _0x0422[#_0x0422 + 1] = _0x79E1 end end
else
for _0xA3FE, _0xA677 in ipairs(_0x79ED:GetTagged("PaintBooth")) do local _0x20A3 = _0xA677:FindFirstChild("_AREA") if _0x20A3 and _0x20A3:IsA("BasePart") then _0x0422[#_0x0422 + 1] = _0x20A3 end end
end
for _0xA3FE, _0x20A3 in ipairs(_0x0422) do if not _0x20A3:GetAttribute("Active") or _0x20A3:GetAttribute("ActiveCarUUID") == _0xBD15:GetAttribute("VehicleUUID") then return _0x20A3 end end
return nil, #_0x0422
end
local function _0x4DDC(name)
local _0x3F8B = _0x8FD5:FindFirstChild("__ZONES") _0x3F8B = _0x3F8B and _0x3F8B:FindFirstChild(name)
local _0x99E8 = _0x3F8B and _0x3F8B:FindFirstChildWhichIsA("Configuration", true)
if not _0x99E8 then return end
local _0x3BBF, _0x235C, _0xCAD9 = 0, 0, 0
for _0xA3FE, _0xBF86 in pairs(_0x99E8:GetAttributes()) do if typeof(_0xBF86) =="Vector2"then _0x3BBF += _0xBF86.X _0x235C += _0xBF86.Y _0xCAD9 += 1 end end
return _0xCAD9 > 0 and Vector3.new(_0x3BBF / _0xCAD9, _0x99E8:GetAttribute("Y") or 0, _0x235C / _0xCAD9) or nil
end
local _0x3EF5 = Color3.fromRGB(158, 162, 166)
local function _0x7BAD(_0xBF86) return typeof(_0xBF86) =="Color3"and math.abs(_0xBF86.R - _0x3EF5.R) < 0.01 and math.abs(_0xBF86.G - _0x3EF5.G) < 0.01 and math.abs(_0xBF86.B - _0x3EF5.B) < 0.01 end
local function _0xE1E4(_0xBD15, _0xAAF5)
if _0xAAF5.paint then return end
_0xAAF5.paint = {}
for k, _0xBF86 in pairs(_0xBD15:GetAttributes()) do
local _0x966E = k:match("^ExteriorPaint_(.+)$")
if _0x966E and typeof(_0xBF86) =="Color3"then _0xAAF5.paint[_0x966E] = {_0xBF86.R, _0xBF86.G, _0xBF86.B, _0xBD15:GetAttribute("ExteriorPaintVariant_".. _0x966E)} end
end
_0xB19D()
end
local function _0x9ABC(_0xBD15) for k, _0xBF86 in pairs(_0xBD15:GetAttributes()) do if k:match("^ExteriorPaint_") and _0x7BAD(_0xBF86) then return true end end return false end
local _0x22F3
local function _0x33C8(variant)
if not _0x22F3 then local _0xEBFD, _0xCEBA = pcall(require, _0x8FD5.Shared.Util.PaintFinishes) _0x22F3 = _0xEBFD and type(_0xCEBA) =="table"and _0xC9FD(_0xCEBA.List,"Exterior") or {} end
for _0xA3FE, _0xEC25 in ipairs(type(_0x22F3) =="table"and _0x22F3 or {}) do if _0xEC25.MaterialVariant == variant or _0xEC25.Id == variant then return _0xEC25.Id end end
end
local function _0xFA6B(_0x69BF) return _0x69BF:GetAttribute("EngineCategory") or _0x69BF:GetAttribute("ChassisPartId") or _0x69BF.Name end
local function _0x759D(_0x69BF) return _0x69BF:GetAttribute("ChassisPartId") ~= nil or _0x79ED:HasTag(_0x69BF,"ChassisPart") or _0x79ED:HasTag(_0x69BF,"DetachedChassisPart") end
local function _0x036E() local _0x79E1 = workspace:FindFirstChild("__DEBRIS") _0x79E1 = _0x79E1 and _0x79E1:FindFirstChild("LooseParts") return _0x79E1 and _0x79E1:FindFirstChild(tostring(_0xD0D4.UserId)) end
local function _0x51BC(_0x20A3, _0xA677) return type(_0x20A3) =="string"and type(_0xA677) =="string"and (_0x20A3:sub(1, #_0xA677) == _0xA677 or _0xA677:sub(1, #_0x20A3) == _0x20A3) end
local function _0xCB15(_0xAAF5, _0x9B86) for k in pairs(_0xAAF5.parts) do if _0x51BC(k, _0x9B86) then return true end end return false end
local function _0xE242(_0xAAF5) local _0x61E5 = {} for _0xA3FE, _0x69BF in ipairs(_0x036E() and _0x036E():GetChildren() or {}) do if _0xCB15(_0xAAF5, _0x69BF:GetAttribute("ItemUUID")) then _0x61E5[#_0x61E5 + 1] = _0x69BF end end return _0x61E5 end
local function _0x18E4(_0xAAF5) local _0x61E5 = {} for _0xA3FE, it in ipairs(_0x8028.Inventory:GetChildren()) do if it:GetAttribute("Class") ~="Vehicles"and _0xCB15(_0xAAF5, it:GetAttribute("UUID")) then _0x61E5[#_0x61E5 + 1] = it end end return _0x61E5 end
local function _0x420E(_0xBD15) local _0x61E5 = {} for _0xA3FE, tag in ipairs({"EnginePart","ChassisPart"}) do for _0xA3FE, _0x69BF in ipairs(_0x79ED:GetTagged(tag)) do if _0x69BF:IsDescendantOf(_0xBD15) then _0x61E5[#_0x61E5 + 1] = _0x69BF end end end return _0x61E5 end
local function _0x4811(_0xBD15, _0x3015) for _0xA3FE, _0x69BF in ipairs(_0x420E(_0xBD15)) do if _0xFA6B(_0x69BF) == _0x3015 then return _0x69BF end end end
local function _0xAD0B(_0x69BF) local _0x79E1 = _0x69BF:GetAttribute("Damage") return type(_0x79E1) =="number"and _0x79E1 < 100 end
local function _0x5481(_0xBD15, _0xAAF5) if #_0x18E4(_0xAAF5) > 0 then return true end for _0xA3FE, _0x69BF in ipairs(_0x420E(_0xBD15)) do if _0xAD0B(_0x69BF) then return true end end return false end
local function _0x5168(_0xBD15, _0xEF83)
if type(_0xEF83) ~="string"then return nil end
_0xEF83 = _0xEF83:gsub("<[^>]->","")
local _0xCAD9 = _0xEF83:match("[Rr]emove the (.-) before") or _0xEF83:match("[Rr]emove (.-) first")
if not _0xCAD9 then return nil end
_0xCAD9 = _0xCAD9:gsub(" and .+$",""):gsub("^the ","")
return _0x4811(_0xBD15, (_0xCAD9:gsub(" ","")))
end
local function _0x7EFB(_0xBD15, _0xAAF5, _0x69BF, depth)
local _0x3015 = _0xFA6B(_0x69BF)
local _0x78E5, _0xDF6C, _0xEF83 = _0x997D(_0x759D(_0x69BF) and"DetachChassisPart"or"DetachEnginePart", _0x69BF)
if _0x78E5 and (_0xDF6C == true or (_0xDF6C == nil and _0xEF83 == nil)) then
for _0xA3FE = 1, 10 do
for _0xA3FE, lp in ipairs(_0x036E() and _0x036E():GetChildren() or {}) do
local _0x9B86 = lp:GetAttribute("ItemUUID")
if _0x9B86 and _0xFA6B(lp) == _0x3015 and not lp:GetAttribute("CustomerJobId") and not _0xCB15(_0xAAF5, _0x9B86) then _0xAAF5.parts[_0x9B86] = true _0xB19D() return true end
end
task.wait(0.2)
end
return true
end
local _0xA677 = _0x5168(_0xBD15, _0xEF83)
if _0xA677 and (depth or 0) < 8 and _0x7EFB(_0xBD15, _0xAAF5, _0xA677, (depth or 0) + 1) then return _0x7EFB(_0xBD15, _0xAAF5, _0x69BF, (depth or 0) + 1) end
return false
end
local function _0x6A43(_0xBD15, _0xAAF5)
local _0x03A2 = {}
for _0xA3FE, _0x69BF in ipairs(_0xE242(_0xAAF5)) do _0x03A2[#_0x03A2 + 1] = _0x69BF:GetAttribute("ItemUUID") end
for _0xA3FE, it in ipairs(_0x18E4(_0xAAF5)) do
local _0x9B86, _0xAE65 = it:GetAttribute("UUID"), false
for _0xA3FE, k in ipairs(_0x03A2) do if _0x51BC(k, _0x9B86) then _0xAE65 = true end end
if not _0xAE65 then _0x997D("WithdrawPart", _0x9B86) task.wait(0.3) end
end
for _0xA3FE, lp in ipairs(_0x036E() and _0x036E():GetChildren() or {}) do
local _0x9B86 = lp:GetAttribute("ItemUUID")
if _0x9B86 and (lp:GetAttribute("EngineCategory") or lp:GetAttribute("ChassisPartId")) and not lp:GetAttribute("CustomerJobId") and not _0x4811(_0xBD15, _0xFA6B(lp)) and not _0xCB15(_0xAAF5, _0x9B86) then _0xAAF5.parts[_0x9B86] = true end
end
local _0x0D14, _0xC294 = _0xE242(_0xAAF5), nil
local _0xD747 = {}
for _0xA3FE, _0x69BF in ipairs(_0x0D14) do if _0x69BF:GetAttribute("Repairing") then local _0xEC25 = _0x69BF:GetAttribute("RepairFactor") or"?"_0xD747[_0xEC25] = (_0xD747[_0xEC25] or 0) + 1 end end
for _0xA3FE, _0x69BF in ipairs(_0x0D14) do
if _0xAD0B(_0x69BF) then
if not _0x69BF:GetAttribute("Repairing") then
local _0xEC25 = _0x759D(_0x69BF) and"Charge"or ((_0x69BF:GetAttribute("Rust") or 0) > 0 and"Rust"or"Wear")
if (_0xD747[_0xEC25] or 0) < 3 then _0xB0C8.RepairPart:FireServer(_0x69BF, _0xEC25, nil) _0xD747[_0xEC25] = (_0xD747[_0xEC25] or 0) + 1 end
end
_0xC294 = _0xC294 or ("repairing the ".. _0xFA6B(_0x69BF) .." (".. math.floor(_0x69BF:GetAttribute("Damage")) .."%)")
end
end
for _0xA3FE, _0x69BF in ipairs(_0x0D14) do
if not _0xAD0B(_0x69BF) and not _0x69BF:GetAttribute("Repairing") then
local _0x78E5, _0xDF6C = _0x997D(_0x759D(_0x69BF) and"InstallChassisPart"or"InstallEngineComponent", _0xBD15, _0x69BF, nil)
if _0x78E5 and _0xDF6C == true then _0xC294 = _0xC294 or ("putting the ".. _0xFA6B(_0x69BF) .." back") break end
end
end
for _0xA3FE, _0x69BF in ipairs(_0x420E(_0xBD15)) do if _0xAD0B(_0x69BF) and _0x7EFB(_0xBD15, _0xAAF5, _0x69BF) then _0xC294 = _0xC294 or ("taking off the ".. _0xFA6B(_0x69BF)) break end end
_0xBEE2.flipWhy = _0xC294 or"repairing the ".. _0xAAF5.name
end
local function _0xEF52()
local function _0x23FA()
local _0x1D24
for _0xA3FE, _0x661D in ipairs(_0xBEE2.junk()) do
if _0x661D.uuid and (_0x661D.parts or 0) == 0 and _0x661D.profit >= _0xFC3C.FlipMinProfit and _0x661D.price <= _0xD650() - _0xFC3C.FlipReserve and (not _0x1D24 or _0x661D.profit > _0x1D24.profit) then _0x1D24 = _0x661D end
end
return _0x1D24
end
if #_0xBEE2.junk() == 0 then _0xBEE2.flipWhy ="going to the junkyard"if not _0x8482(nil,"Junkyard") then return end end
local _0x1D24 = _0x23FA()
if not _0x1D24 then
_0xBEE2.flipWhy ="nothing at the junkyard worth flipping right now (minimum profit / cash)"_0xC2C4, _0xBEE2.flipRetry = _0xBE21.jobs, os.clock() + 60
return
end
_0xBEE2.flipBusy = true
_0xBEE2.flipWhy ="buying the ".. _0x1D24.name
local _0x0088 = _0xC089()
local _0x78E5, _0xEF83 = _0xBEE2.buyJunk(_0x1D24)
if not _0x78E5 then _0xBEE2.flipWhy ="couldn't buy the ".. _0x1D24.name ..": ".. tostring(_0xEF83) _0xBEE2.flipRetry = os.clock() + 5 return end
for _0xA3FE = 1, 20 do
for _0x2D74 in pairs(_0xC089()) do if not _0x0088[_0x2D74] then _0x7F24.cars[_0x2D74] = {_0x3E1C = _0x1D24.price, restored = _0x1D24.restored, name = _0x1D24.name, parts = {}} end end
if next(_0x7F24.cars) then break end
task.wait(0.25)
end
_0xB19D()
_0xBEE2.log("Bought a ".. _0x1D24.name .." to flip (".. _0x0B6B(_0x1D24.price) ..")")
_0x183D("Junkyard flip","Bought a ".. _0x1D24.name .." for ".. _0x0B6B(_0x1D24.price) .." · about ".. _0x0B6B(_0x1D24.profit) .." profit once it's done", _0xC1E3.clay)
end
local function _0x969C(_0xBD15, _0xAAF5)
local _0x79CF = (_0xAAF5.restored or 0) >= 250000
local _0xC19D, _0x61CE, _0xE495 = _0x79CF and"SpecialBuyer"or"UsedCarDealer", _0x79CF and"SpecialBuyer_CarBounds"or"SellCar_CarBounds", _0x79CF and"HighEndBuyer"or"Dealership"local _0x661D = _0x4DDC(_0x61CE)
if not _0x661D then _0xBEE2.flipWhy ="couldn't find the dealer's lot"return end
_0xBEE2.flipWhy ="selling the ".. _0xAAF5.name
if (_0xBD15:GetPivot().Position - _0x661D).Magnitude > 400 then _0x8482(_0xBD15, _0xE495, _0x661D + Vector3.new(0, 4, 0)) return end
_0x20FF(_0x661D + Vector3.new(14, 0, 0))
_0x2FDD(_0xBD15, CFrame.new(_0x661D) * (_0xBD15:GetPivot() - _0xBD15:GetPivot().Position))
_0x770A()local _0x78E5, _0xA741 = _0x997D("GetUsedCarQuote", _0xC19D)
if not (_0x78E5 and type(_0xA741) =="table"and _0xA741.Ok and type(_0xA741.Quote) =="table") then _0xBEE2.flipWhy ="the dealer said: ".. tostring(type(_0xA741) =="table"and _0xA741.Reason or _0xA741) return end
local _0xF0AE = _0xA741.Quote
if _0xF0AE.Uuid ~= _0xBD15:GetAttribute("VehicleUUID") then _0xBEE2.flipWhy ="the dealer is looking at a different car"return end
local _0x801B, _0xDF6C, _0xEF83, _0x3E1C = _0x997D("SellUsedCar", _0xF0AE.Uuid, _0xF0AE.Offer, _0xC19D)
if not (_0x801B and _0xDF6C) then _0xBEE2.flipWhy ="the sale fell through: ".. tostring(_0xEF83 or _0xDF6C) return end
local _0x56FD, _0xBA1F = tonumber(_0x3E1C) or _0xF0AE.Offer, tonumber(_0xF0AE.Listing) or 0
local _0x4B2D = math.max(150, math.round(_0xBA1F * 0.05 / 10) * 10) + (_0xAAF5.paint and math.max(50, math.round(_0xBA1F * 0.01 / 10) * 10) or 0)
local _0x7092 = _0x56FD - (_0xAAF5.paid or 0) - _0x4B2D
_0x1180.flips += 1 _0x1180.profit += _0x7092
_0x7F24.cars[_0xF0AE.Uuid] = nil _0xB19D()
_0xC2C4 = _0xBE21.jobs
_0xBEE2.log("Flipped a ".. _0xAAF5.name ..": sold for ".. _0x0B6B(_0x56FD) .." (".. _0x0B6B(_0x7092) .." profit)")
_0x183D("Junkyard flip","Sold the ".. _0xAAF5.name .." for ".. _0x0B6B(_0x56FD) .." · ".. _0x0B6B(_0x7092) .." profit", _0xC1E3.clay)
_0x8482(nil,"YourShop")
end
local function _0x12AB()
local _0xBD15, _0xAAF5 = _0x7E6A()
if not _0xBD15 then
local _0xEEDA = _0xC089()
for _0x2D74 in pairs(_0x7F24.cars) do
if _0xEEDA[_0x2D74] then _0xBEE2.flipBusy = true _0xBEE2.flipWhy ="getting your flip car out"_0x997D("RequestSpawnVehicle", _0x2D74) task.wait(3) return end
_0x7F24.cars[_0x2D74] = nil _0xB19D()
end
_0xBEE2.flipBusy = false
if #_0xBEE2.active() > 0 then _0xBEE2.flipWhy ="next car after the customer job"return end
if _0xFC3C.AutoAccept and _0xBE21.jobs <= _0xC2C4 then _0xBEE2.flipWhy ="doing a customer job first"return end
return _0xEF52()
end
_0xBEE2.flipBusy = true
_0xAAF5.parts = _0xAAF5.parts or {}
if _0xBD15:GetAttribute("PaintRusted") then _0xE1E4(_0xBD15, _0xAAF5) end
if _0x5481(_0xBD15, _0xAAF5) then
local _0xFD7F = _0x7AFA()
if _0x8028:GetAttribute("Location") ~="PlayerShop"or not _0xFD7F or (_0xBD15:GetPivot().Position - _0xFD7F.Position).Magnitude > 150 then
_0xBEE2.flipWhy ="taking the ".. _0xAAF5.name .." to your shop"_0x8482(_0xBD15,"YourShop")
return
end
return _0x6A43(_0xBD15, _0xAAF5)
end
if _0xBD15:GetAttribute("PaintRusted") or (_0x9ABC(_0xBD15) and _0xAAF5.paint and not _0xAAF5.painted) then
local _0xD4E4 = _0xBD15:GetAttribute("PaintRusted") and"Prep"or"Paint"_0xBEE2.flipWhy = _0xD4E4 =="Prep"and"stripping the rust"or"painting it back to its original colour"local _0x20A3, _0xCAD9 = _0x41B3(_0xD4E4, _0xBD15)
if not _0x20A3 or (_0xBD15:GetPivot().Position - _0x20A3.Position).Magnitude > 250 then
if not _0x20A3 then _0x8482(nil,"PaintShop") _0x20A3 = _0x41B3(_0xD4E4, _0xBD15) end
if _0x20A3 then _0x8482(_0xBD15,"PaintShop", (_0x20A3.CFrame * CFrame.new(0, 4, -18)).Position) end
if not _0x20A3 then _0xBEE2.flipWhy ="waiting for a free ".. (_0xD4E4 =="Prep"and"prep booth"or"paint booth") end
return
end
_0x20FF((_0x20A3.CFrame * CFrame.new(0, 0, -18)).Position)
_0x2FDD(_0xBD15, _0x20A3.CFrame)
local _0x78E5, _0xDF6C, _0xEF83
if _0xD4E4 =="Prep"then _0x78E5, _0xDF6C, _0xEF83 = _0x997D("PaintShopPrep", _0xBD15)
else
local _0x026C = {}
for _0x966E, _0xBF86 in pairs(_0xAAF5.paint) do _0x026C[#_0x026C + 1] = {Zone ="Exterior", SlotId = _0x966E, Color = Color3.new(_0xBF86[1], _0xBF86[2], _0xBF86[3]), Finish = _0x33C8(_0xBF86[4])} end
_0x78E5, _0xDF6C, _0xEF83 = _0x997D("PaintShopSetPaint", _0xBD15,"Exterior", _0x026C)
end
if not (_0x78E5 and _0xDF6C == true) then _0xBEE2.flipWhy = (_0xD4E4 =="Prep"and"prep booth: "or"paint booth: ") .. tostring(_0xEF83 or _0xDF6C) return end
for _0xA3FE = 1, 40 do task.wait(0.5) if not (_0xBD15:GetAttribute("Prepping") or _0xBD15:GetAttribute("Painting")) then break end end
if _0xD4E4 =="Paint"then _0xAAF5.painted = true _0xB19D() end
return
end
return _0x969C(_0xBD15, _0xAAF5)
end
function _0xBEE2.flipTurn() return _0xFC3C.AutoFlip and (_0xBEE2.flipBusy or not _0xFC3C.AutoAccept or _0xBE21.jobs > _0xC2C4) and not (_0xBEE2.flipRetry and os.clock() < _0xBEE2.flipRetry) end
_0xA5F0(1, function()
if _0xEC4E or not _0xFC3C.AutoFlip then _0xBEE2.flipWhy, _0xBEE2.flipBusy = nil, false return end
if _0xBEE2.flipRetry and os.clock() < _0xBEE2.flipRetry then return end
_0x12AB()
end)
end
do
local _0x1B73 = {"ApplyOverheatDamage","ApplyBoostDamage","ApplyOverRevDamage"}
local _0x90EA, _0xC2D6 = {}, nil
if _0x0328.liveRequire then pcall(function() _0xC2D6 = require(_0x8FD5.Remotes) end) end
local function _0xF246(_0x1A00)
if not _0xC2D6 then return end
for _0xA3FE, _0xCAD9 in ipairs(_0x1B73) do
if _0x1A00 then
if not _0x90EA[_0xCAD9] and _0xC2D6[_0xCAD9] then _0x90EA[_0xCAD9] = _0xC2D6[_0xCAD9] _0xC2D6[_0xCAD9] = {Name = _0xCAD9, FireServer = function() end} end
elseif _0x90EA[_0xCAD9] then _0xC2D6[_0xCAD9] = _0x90EA[_0xCAD9] _0x90EA[_0xCAD9] = nil end
end
end
_0xA5F0(1, function() _0xF246(_0xFC3C.NoDamage and not _0xEC4E) end)
_0x0328.undamage = function() _0xF246(false) end
_0x8B5E(_0x9D74.Heartbeat, function()
if not _0xFC3C.InfFuel then return end
local _0xBD15 = _0x6093()
if _0xBD15 then
if (_0xBD15:GetAttribute("Fuel") or 1) < 1 then _0xBD15:SetAttribute("Fuel", 1) end
local _0x7F8C = _0xBD15:GetAttribute("FuelCapacity")
if _0x7F8C and (_0xBD15:GetAttribute("FuelLevel") or _0x7F8C) < _0x7F8C then _0xBD15:SetAttribute("FuelLevel", _0x7F8C) end
end
end)
local _0xDCA1, _0xAA02
if _0x0328.liveRequire then pcall(function() _0xDCA1 = require(_0x8FD5.Shared.ChassisTools.Modifications) _0xAA02 = _0xDCA1.Resolve end) end
if _0xDCA1 and type(_0xAA02) =="function"then
_0xDCA1.Resolve = function(...)
local _0x2224 = _0xAA02(...)
if not (_0xFC3C.ModsOn and type(_0x2224) =="table") then return _0x2224 end
local _0x661D = table.clone(_0x2224)
local function _0x7995(k, _0xEC25) if type(_0x661D[k]) =="number"then _0x661D[k] = _0x661D[k] * _0xEC25 end end
for _0xA3FE, k in ipairs({"PeakTorqueValue","TorqueAtIdle","TorqueAtRedline","EV_PeakTorque"}) do _0x7995(k, _0xFC3C.Power) end
for _0xA3FE, k in ipairs({"MaxLateralG","MaxLateralGOnPower"}) do _0x7995(k, _0xFC3C.Grip) end
_0x7995("FootBrakeForce", _0xFC3C.Brakes) _0x7995("HandBrakeForce", _0xFC3C.Brakes)
for _0xA3FE, k in ipairs({"InnerSteerAngle","OuterSteerAngle"}) do if type(_0x661D[k]) =="number"then _0x661D[k] = math.min(_0x661D[k] * _0xFC3C.Steer, 60) end end
if type(_0x661D.AeroDrag) =="number"and _0xFC3C.TopSpeed > 0 then _0x661D.AeroDrag = _0x661D.AeroDrag / _0xFC3C.TopSpeed end
return _0x661D
end
_0x0328.unmod = function() _0xDCA1.Resolve = _0xAA02 end
_0x0328.modsOK = true
end
end
local _0x4C7C = {}
_0xA5F0(0.25, function()
local _0x142A = {}
if _0xFC3C.PlayerESP then
local _0xDF23 = {}
for _0xA3FE, _0x661D in ipairs(workspace.__PLAYERCARS:GetChildren()) do local _0xB9CE = _0x661D:GetAttribute("OwnerUID") if _0xB9CE then _0xDF23[_0xB9CE] = _0x661D end end
for _0xA3FE, _0x69BF in ipairs(_0x24D5:GetPlayers()) do
local _0x5108 = _0x69BF.Character
local _0xB350 = _0x5108 and _0x5108:FindFirstChild("HumanoidRootPart")
if _0xB350 and (_0x69BF ~= _0xD0D4 or _0xFC3C.ESPSelf) then
local _0xBD15 = _0xDF23[_0x69BF.UserId]
local _0x0ED2 = _0xBD15 and _0xBD15:FindFirstChild("DriveSeat")
local _0x5BB8 = _0x0ED2 and _0x0ED2.Occupant and _0x0ED2.Occupant.Parent == _0x5108
if _0x5BB8 or not _0xFC3C.DriversOnly then
_0x142A[_0x69BF] = true
local _0xECF3 = _0x4C7C[_0x69BF]
if not _0xECF3 or not _0xECF3.bb.Parent then
_0xECF3 = {bb = _0xBA6B("BillboardGui", {AlwaysOnTop = true, Size = UDim2.fromOffset(220, 44), StudsOffset = Vector3.new(0, 4, 0)}, _0x229A),
hl = _0xBA6B("Highlight", {FillTransparency = 0.85, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop}, _0x229A)}
_0xECF3.t = _0xBA6B("TextLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13, TextStrokeTransparency = 0.3, TextColor3 = Color3.fromRGB(130, 200, 255)}, _0xECF3.bb)
_0x4C7C[_0x69BF] = _0xECF3 _0x0328.insts[#_0x0328.insts + 1] = _0xECF3.bb _0x0328.insts[#_0x0328.insts + 1] = _0xECF3.hl
end
_0xECF3.bb.Adornee = _0xB350
_0xECF3.hl.Adornee = _0x5BB8 and _0xBD15 or _0x5108
local _0x8B61 = _0x5BB8 and math.floor(_0x0ED2.AssemblyLinearVelocity.Magnitude * 0.626) or nil
_0xECF3.t.Text = _0x69BF.DisplayName .. (_0x5BB8 and ("  ·  ".. (_0xBD15:GetAttribute("VehicleId") or _0xBD15.Name) .."  ·  ".. _0x8B61 .." mph") or"") .."\n".. math.floor(_0x06A8(_0xB350.Position) * 0.28) .."m"end
end
end
end
for _0x69BF, _0xECF3 in pairs(_0x4C7C) do if not _0x142A[_0x69BF] then pcall(_0xECF3.bb.Destroy, _0xECF3.bb) pcall(_0xECF3.hl.Destroy, _0xECF3.hl) _0x4C7C[_0x69BF] = nil end end
end)
do
local _0x3AE9 = {Game = nil, Morning = 8, Noon = 13, Sunset = 18.2, Night = 0}
_0xA5F0(1, function() local _0x61E5 = _0x3AE9[_0xFC3C.Sky] if _0x61E5 then _0x6906.ClockTime = _0x61E5 end end)
local _0xB5BE = 0
local _0x4BF6 = {Off = 0, Light = 1, Medium = 2, Maximum = 3, Ultra = 4}
function _0xBEE2.boost()
local _0x7B4B = _0x4BF6[_0xFC3C.FPSBoost] or 0
if _0x7B4B <= _0xB5BE then return end
if _0x7B4B >= 1 then _0x6906.GlobalShadows = false _0x6906.EnvironmentSpecularScale = 0 end
if _0x7B4B >= 2 then for _0xA3FE, _0x79E1 in ipairs(workspace:GetDescendants()) do if _0x79E1:IsA("ParticleEmitter") or _0x79E1:IsA("Trail") or _0x79E1:IsA("Smoke") or _0x79E1:IsA("Fire") or _0x79E1:IsA("Sparkles") then _0x79E1.Enabled = false end end end
if _0x7B4B >= 3 then
for _0xA3FE, _0x79E1 in ipairs(workspace:GetDescendants()) do
if _0x79E1:IsA("BasePart") and not _0x79E1:IsA("MeshPart") then _0x79E1.Material = Enum.Material.SmoothPlastic _0x79E1.Reflectance = 0
elseif _0x79E1:IsA("Decal") or _0x79E1:IsA("Texture") then _0x79E1.Transparency = 1 end
end
end
if _0x7B4B >= 4 then
for _0xA3FE, _0xECF3 in ipairs(_0x6906:GetChildren()) do if _0xECF3:IsA("PostEffect") then _0xECF3.Enabled = false elseif _0xECF3:IsA("Atmosphere") then _0xECF3.Density = 0 end end
pcall(function() workspace.Terrain.WaterWaveSize = 0 workspace.Terrain.WaterReflectance = 0 workspace.Terrain.Decoration = false end)
end
_0xB5BE = _0x7B4B
end
_0xA5F0(2, function() pcall(_0x9D74.Set3dRenderingEnabled, _0x9D74, not _0xFC3C.No3D) end)
_0x8B5E(_0xD0D4.Idled, function()
if not _0xFC3C.AntiAFK then return end
local _0x15C1 = game:GetService("VirtualUser")
_0x15C1:CaptureController() _0x15C1:ClickButton2(Vector2.new())
end)
if queue_on_teleport then
_0x8B5E(_0xD0D4.OnTeleport, function(state)
if _0xFC3C.ReloadTP and state == Enum.TeleportState.Started then
pcall(queue_on_teleport,'task.wait(5) if isfile("MLHub.lua") then loadstring(readfile("MLHub.lua"))() end')
end
end)
end
end
local function _0x4E54(small)
local _0x78E5, _0x8E61 = pcall(game.HttpGet, game,"https://games.roblox.com/v1/games/".. game.PlaceId .."/servers/Public?sortOrder=".. (small and"Asc"or"Desc") .."&limit=100")
local _0x801B, _0x61E5 = pcall(_0x8827.JSONDecode, _0x8827, _0x78E5 and _0x8E61 or"")
local _0x0422 = {}
for _0xA3FE, sv in ipairs(_0x801B and type(_0x61E5) =="table"and _0x61E5.data or {}) do
if sv.id ~= game.JobId and (sv.playing or 0) < (sv.maxPlayers or 0) then _0x0422[#_0x0422 + 1] = sv end
end
if small then table.sort(_0x0422, function(_0x20A3, _0xA677) return (_0x20A3.playing or 0) < (_0xA677.playing or 0) end) return _0x0422[1] and _0x0422[1].id end
return #_0x0422 > 0 and _0x0422[math.random(#_0x0422)].id or nil
end
function _0xBEE2.hop(mode)
local _0x8347 = game:GetService("TeleportService")
local _0x2D74 = mode =="rejoin"and game.JobId or _0x4E54(mode =="small")
_0x183D("Server", mode =="rejoin"and"Rejoining…"or"Joining another server…")
if not (_0x2D74 and pcall(_0x8347.TeleportToPlaceInstance, _0x8347, game.PlaceId, _0x2D74, _0xD0D4)) then pcall(_0x8347.Teleport, _0x8347, game.PlaceId, _0xD0D4) end
end
do
local _0x5DA1 ="MLHub_codes_".. _0xD0D4.UserId ..".json"local _0x1CA1 = {}
pcall(function() _0x1CA1 = _0x8827:JSONDecode(readfile(_0x5DA1)) end)
_0xBEE2.codeStatus ="not checked yet"local function _0x99F7()
local _0x0422, _0x142A = {}, {}
local function _0xC657(_0x661D)
_0x661D = tostring(_0x661D):gsub("&nbsp;",""):gsub("&amp;","&"):gsub("^%s+",""):gsub("%s+$","")
if #_0x661D > 1 and #_0x661D < 40 and not _0x142A[_0x661D:lower()] then _0x142A[_0x661D:lower()] = true _0x0422[#_0x0422 + 1] = _0x661D end
end
local _0x78E5, _0x8E61 = pcall(game.HttpGet, game,"https://robloxden.com/game-codes/mechanic-legends")
if _0x78E5 then for exp, code in _0x8E61:gmatch('data%-expired="(%a+)".-data%-copy="([^"]+)"') do if exp =="false"then _0xC657(code) end end end
local _0x801B, _0xBCCB = pcall(game.HttpGet, game,"https://beebom.com/mechanic-legends-codes/")
if _0x801B and #_0xBCCB > 0 then
local _0x6970 = _0xBCCB:find("[Ee]xpired [^<]-[Cc]odes")
for code in (_0x6970 and _0xBCCB:sub(1, _0x6970) or _0xBCCB):gmatch("<li>%s*<strong>([^<]+)</strong>") do _0xC657(code) end
end
return _0x0422, _0x78E5, _0x801B and #_0xBCCB > 0
end
local _0x8B14 = false
function _0xBEE2.redeem(code)
for _0xA3FE = 1, 4 do
local _0x78E5, _0xDF6C, _0xEF83 = _0x997D("RedeemCode", code)
if _0x78E5 and _0xDF6C == true then return"redeemed"end
local _0x3955 = tostring(_0xEF83 or""):lower()
local _0xE12E = _0x3955:match("wait (%d+)s")
if _0xE12E then task.wait(tonumber(_0xE12E) + 1)
elseif _0x3955:find("already") then return"claimed"elseif _0x3955:find("exist") or _0x3955:find("expired") or _0x3955:find("invalid") then return"invalid"else return nil, _0xEF83 end
end
end
function _0xBEE2.redeemAll()
if _0x8B14 then return end
_0x8B14 = true
_0xBEE2.codeStatus ="fetching the latest list…"local _0x0422, _0x20A3, _0xA677 = _0x99F7()
local _0xC19C = {} for _0xA3FE, _0x661D in ipairs(_0x0422) do if not _0x1CA1[_0x661D:lower()] then _0xC19C[#_0xC19C + 1] = _0x661D end end
local _0x56FD = {}
for _0xB7AA, _0x661D in ipairs(_0xC19C) do
_0xBEE2.codeStatus = string.format("trying %d/%d: %s", _0xB7AA, #_0xC19C, _0x661D)
local _0xDF6C = _0xBEE2.redeem(_0x661D)
if _0xDF6C then _0x1CA1[_0x661D:lower()] = _0xDF6C end
if _0xDF6C =="redeemed"then _0x56FD[#_0x56FD + 1] = _0x661D _0xBEE2.log("Redeemed code ".. _0x661D) end
task.wait(1)
end
pcall(writefile, _0x5DA1, _0x8827:JSONEncode(_0x1CA1))
local _0x143B = 0 for _0xA3FE in pairs(_0x1CA1) do _0x143B += 1 end
_0xBEE2.codeStatus = string.format("%d active online (RobloxDen %s, Beebom %s) · %d tried on this account%s", #_0x0422, _0x20A3 and"ok"or"failed", _0xA677 and"ok"or"no page",
_0x143B, #_0x56FD > 0 and (" · new: ".. table.concat(_0x56FD,", ")) or"")
if #_0x56FD > 0 then _0x183D("Codes","Redeemed ".. table.concat(_0x56FD,", "), _0xC1E3.clay) end
_0x8B14 = false
end
task.spawn(function()
task.wait(10)
while _0x0328.alive do
if _0xFC3C.AutoCodes and not _0xEC4E then _0xBEE2.redeemAll() end
task.wait(900)
end
end)
end
local _0xD4F8 = _0xBD20.tab("Jobs")
local _0x3F13 = _0xD4F8:label("…")
local _0xEC28 = _0xD4F8:label("<b>Activity</b>\nNothing yet")
_0xA5F0(1, function() _0xEC28("<b>Activity</b>\n".. (#_0xB6FB > 0 and table.concat(_0xB6FB,"\n") or"Nothing yet")) end)
_0xD4F8:section("Customer jobs")
_0xD4F8:choice("Pick jobs by","JobPick", {"Highest pay","Most EXP","Pay per task","Fewest tasks"}, _0x9A84,"Which offer auto accept (and the list below) puts first.")
_0xD4F8:slider("Minimum pay","JobMinPay", 0, 20000, 250, _0x9A84,"Offers below this are skipped.")
_0xD4F8:toggle("Auto accept the best job","AutoAccept", _0x9A84,"Takes the best offer whenever you have no job running.")
_0xD4F8:toggle("Auto order missing parts","AutoOrder", _0x9A84,"Orders the parts a job is missing, like the game's Order Parts button. Replacements for a job's missing parts are free.")
_0xD4F8:toggle("Auto open part deliveries","AutoCollect", _0x9A84,"Opens deliveries as soon as they arrive at your shop.")
_0xD4F8:slider("Job pace (minutes per job)","JobPace", 0, 10, 0.5, _0x9A84,"0 = as fast as the game allows (about 30 s a job). Higher = steps are spaced out and the car is handed over after about this long, so it looks like a person did it.")
_0xD4F8:toggle("Auto do the job","AutoWork", _0x9A84,"Installs the missing parts, takes off + polishes worn parts to 100%, charges the battery and puts everything back. Parts never have to be carried.")
_0xD4F8:toggle("Throw away scrapped parts","TrashScrapped", _0x9A84,"Old parts too damaged to repair get thrown away once the new one is fitted, so they don't fill your inventory.")
_0xD4F8:toggle("Auto hand over finished jobs","AutoComplete", _0x9A84,"Gives the car back and collects the pay the moment every task is done.")
_0xD4F8:section("Offers on the board")
local _0x1847 = _0xD4F8:list(150)
local function _0xF644()
for _0xA3FE, _0x661D in ipairs(_0x1847:GetChildren()) do if _0x661D:IsA("Frame") then _0x661D:Destroy() end end
local _0xA3FE, _0x0422 = _0xBEE2.bestOffer()
if #_0x0422 == 0 then
local _0x8BB1 = #_0xBEE2.offers()
_0x901F(_0x1847, _0x8BB1 > 0 and string.format("%d offer%s, all under your minimum pay (%s)", _0x8BB1, _0x8BB1 == 1 and""or"s", _0x0B6B(_0xFC3C.JobMinPay))
or"No offers right now · new customers show up every few minutes", nil, nil, 1)
end
for _0xB7AA, _0xC6FF in ipairs(_0x0422) do
_0x901F(_0x1847, string.format("%s · %s · %s · %d tasks · %d EXP", _0xC6FF.who, _0xC6FF.car, _0x0B6B(_0xC6FF.pay), _0xC6FF.tasks, _0xC6FF.exp),"Take", function() _0xBEE2.accept(_0xC6FF) end, _0xB7AA)
end
end
_0xA5F0(3, _0xF644)
_0xD4F8 = _0xBD20.tab("Junkyard")
_0xD4F8:section("ESP")
_0xD4F8:toggle("Junkyard ESP","JunkESP", _0x9A84,"Price, profit, margin, condition, rust and spawn chance over every car, ★ on the best one you can afford.")
_0xD4F8:slider("Show cars with profit from","JunkMinProfit", -5000, 20000, 250, _0x9A84)
_0xD4F8:toggle("Only cars I can afford","JunkAffordable", _0x9A84)
_0xD4F8:section("Sniper")
_0xD4F8:toggle("Auto buy good cars","Snipe", _0x9A84,"Buys the most profitable car that fits the limits below (one every 7 s). Repairs are still up to you.")
_0xD4F8:slider("Minimum profit","SnipeMinProfit", 0, 30000, 250, _0x9A84)
_0xD4F8:slider("Minimum price","SnipeMinPrice", 0, 500000, 1000, _0x9A84)_0xD4F8:slider("Maximum price","SnipeMaxPrice", 1000, 500000, 1000, _0x9A84)
_0xD4F8:slider("Always keep at least","SnipeReserve", 0, 200000, 1000, _0x9A84,"Cash the sniper never spends.")
_0xD4F8:toggle("Server hop when nothing's good","SnipeHop", _0x9A84,"After 25 s with no car worth buying, joins another server to check its junkyard.")
_0xD4F8:section("Auto flip")
_0xD4F8:toggle("Auto flip junkyard cars","AutoFlip", _0x9A84,"Buys the best car, repairs every part in your shop, strips the rust, paints the original colour back on and sells it at the dealer. Takes turns with customer jobs when auto accept is on.")
_0xD4F8:slider("Only cars with profit from","FlipMinProfit", 0, 20000, 250, _0x9A84,"Cars missing parts are skipped (those need parts bought).")
_0xD4F8:slider("Always keep at least","FlipReserve", 0, 200000, 1000, _0x9A84,"Cash the flip never spends.")
local _0xD67A = _0xD4F8:label("Flip: off")
_0xA5F0(1, function()
local _0xD691 = _0xBEE2.flipStats or {flips = 0, _0x7092 = 0}
_0xD67A(string.format("<b>Flip</b>  %s\n%d sold this session · %s profit", _0xFC3C.AutoFlip and (_0xBEE2.flipWhy or"starting…") or"off", _0xD691.flips, _0x0B6B(_0xD691.profit)))
end)
_0xD4F8 = _0xBD20.tab("Car")
_0xD4F8:section("Driving")
_0xD4F8:toggle("No engine damage","NoDamage", _0x9A84,"Overheating, over-boost and over-revving no longer hurt your engine.")
_0xD4F8:toggle("Infinite fuel","InfFuel", _0x9A84,"Your tank never runs dry while you drive.")
_0xD4F8:section("Car mods (apply when you next get in)")
_0xD4F8:toggle("Car mods","ModsOn", _0x9A84,"Scales your car's stats when you get in. Keep it moderate: your car reports its telemetry to the server.")
_0xD4F8:slider("Power","Power", 0.5, 3, 0.05, _0x9A84)
_0xD4F8:slider("Top speed","TopSpeed", 0.5, 3, 0.05, _0x9A84,"Less air drag, so the car keeps pulling at speed.")
_0xD4F8:slider("Grip","Grip", 0.5, 3, 0.05, _0x9A84)
_0xD4F8:slider("Brakes","Brakes", 0.5, 3, 0.05, _0x9A84)
_0xD4F8:slider("Steering","Steer", 0.5, 2, 0.05, _0x9A84)
if not _0x0328.liveRequire then _0xD4F8:label("<font color=\"#ff8a7a\">No engine damage and car mods ".. _0x1893 ..". Infinite fuel still works.</font>") end
_0xD4F8:section("Your cars")
local _0x9FEE, _0x95F7 = {}, {}
for _0xA3FE, it in ipairs(_0x8028:WaitForChild("Inventory"):GetChildren()) do
if it:GetAttribute("Class") =="Vehicles"then
local _0xC70C = (it:GetAttribute("ItemId") or"Car") .." · ".. tostring(it:GetAttribute("UUID")):sub(1, 4)
_0x9FEE[#_0x9FEE + 1] = _0xC70C _0x95F7[_0xC70C] = it:GetAttribute("UUID")
end
end
local _0x1265 = {Car = _0x9FEE[1] or"none"}
_0xD4F8:choice("Car","Car", #_0x9FEE > 0 and _0x9FEE or {"none"}, nil, nil, _0x1265)
_0xD4F8:button("Spawn this car", function()
local _0x2D74 = _0x95F7[_0x1265.Car] if not _0x2D74 then return end
local _0x78E5, _0xDF6C, _0xEF83 = _0x997D("RequestSpawnVehicle", _0x2D74)
_0x183D("Garage", (_0x78E5 and _0xDF6C ~= false) and ("Spawned ".. _0x1265.Car) or ("Couldn't spawn: ".. tostring(_0xEF83 or _0xDF6C)))
end)
_0xD4F8:button("Put it away", function()
local _0x2D74 = _0x95F7[_0x1265.Car] if not _0x2D74 then return end
local _0x78E5, _0xDF6C, _0xEF83 = _0x997D("RequestDespawnVehicle", _0x2D74)
_0x183D("Garage", (_0x78E5 and _0xDF6C ~= false) and"Put away"or ("Couldn't: ".. tostring(_0xEF83 or _0xDF6C)))
end)
_0xD4F8 = _0xBD20.tab("Travel")
_0xD4F8:label("Uses the map's own fast travel, the same as clicking a place on the full map.")
_0xD4F8:button("Your shop", function() local _0x78E5, _0xDF6C, _0xEF83 = _0x997D("TravelToLocation","YourShop") if not (_0x78E5 and _0xDF6C) then _0x183D("Travel","Couldn't travel: ".. tostring(_0xEF83 or _0xDF6C)) end end)
local _0xC9E7, _0x00A6 = pcall(require, _0x8FD5.Shared.Types.Locations)
local _0xA26E = _0xC9E7 and type(_0x00A6) =="table"and _0x00A6.ByMarker or {}
for _0xA3FE, _0x3955 in ipairs(workspace:WaitForChild("__MAPMARKERS"):GetChildren()) do
local _0xBE8D = _0xA26E[_0x3955.Name]
if type(_0xBE8D) =="table"and _0xBE8D.Destination then
local _0x61E7 = _0x3955:GetAttribute("MarkerDisplayName") or _0x3955.Name
_0xD4F8:button(_0x61E7, function() local _0x78E5, _0xDF6C, _0xEF83 = _0x997D("TravelToLocation", _0x3955.Name) if not (_0x78E5 and _0xDF6C) then _0x183D("Travel","Couldn't travel: ".. tostring(_0xEF83 or _0xDF6C)) end end)
end
end
_0xD4F8 = _0xBD20.tab("Visuals")
_0xD4F8:section("Players")
_0xD4F8:toggle("Player ESP","PlayerESP", _0x9A84,"Name, distance, and their car + speed when driving.")
_0xD4F8:toggle("Only show drivers","DriversOnly", _0x9A84)
_0xD4F8:toggle("Include yourself","ESPSelf", _0x9A84)
_0xD4F8:section("Screen")
_0xD4F8:choice("Sky (time of day)","Sky", {"Game","Morning","Noon","Sunset","Night"}, _0x9A84)
_0xD4F8 = _0xBD20.tab("Extras")
_0xD4F8:section("Codes")
_0xD4F8:toggle("Auto redeem codes","AutoCodes", _0x9A84,"Gets the active codes from RobloxDen / Beebom and redeems the new ones (checks every 15 min, each code only once).")
local _0x8C24 = _0xD4F8:label("Codes: …")
_0xA5F0(1, function() _0x8C24("Codes: ".. _0xBEE2.codeStatus) end)
_0xD4F8:button("Check codes now", function() _0xBEE2.redeemAll() end)
_0xD4F8:input("Redeem a code","type a code + Enter", function(txt, enter)
if not enter or txt ==""then return end
local _0xDF6C, _0xEF83 = _0xBEE2.redeem(txt)
_0x183D("Codes", _0xDF6C =="redeemed"and ("Redeemed ".. txt) or _0xDF6C =="claimed"and"Already redeemed on this account"or _0xDF6C =="invalid"and"That code doesn't exist"or ("Code didn't work: ".. tostring(_0xEF83)))
end)
do
local _0x9452, _0x63A1, _0x8347, _0x1E26, _0xE57D = game:GetService("Players"), game:GetService("HttpService"), game:GetService("TeleportService"), game:GetService("RunService"), game:GetService("Lighting")
local _0x02CB = _0xD4F8
local function _0x61CD() return _0x8150 ~= nil and _0x8150.Parent ~= nil end_0x02CB:section("General")
_0x02CB:toggle("Reload the hub after teleports","ReloadTP", _0x9A84)
_0x02CB:toggle("Anti-AFK","AntiAFK", _0x9A84)
_0x02CB:toggle("Notifications","Notify", _0x9A84)
_0x02CB:section("Performance")
_0x02CB:toggle("Turn off 3D rendering","No3D", _0x9A84,"Black screen, much less GPU, for AFK runs.")
_0x02CB:section("Server")
local function _0xF6B3(mode)
if mode =="rejoin"then _0x183D("Server","Rejoining…") pcall(_0x8347.TeleportToPlaceInstance, _0x8347, game.PlaceId, game.JobId, _0x9452.LocalPlayer) return endlocal _0x042A = _0x9452.MaxPlayers
local _0x0D14 = _0x042A <= 6 and 1 or 2
local _0x90F9 = math.min(5, math.max(_0x0D14, math.floor(_0x042A / 2)))
local _0x026C, _0x9949, _0x9495 = {}, nil, false
for _0xA3FE = 1, 3 do
local _0x78E5, _0x8E61 = pcall(game.HttpGet, game,"https://games.roblox.com/v1/games/".. game.PlaceId .."/servers/Public?sortOrder=".. (mode =="small"and"Asc"or"Desc") .."&excludeFullGames=true&limit=100".. (_0x9949 and ("&cursor=".. _0x9949) or""))
local _0x801B, _0x61E5 = pcall(_0x63A1.JSONDecode, _0x63A1, _0x78E5 and _0x8E61 or"")
if not (_0x801B and type(_0x61E5) =="table") then break end
_0x9495 = true
for _0xA3FE, sv in ipairs(_0x61E5.data or {}) do
local _0xB339 = (sv.maxPlayers or 0) - (sv.playing or 0)
if sv.id ~= game.JobId and _0xB339 > 0 and (mode ~="full"or (_0xB339 >= _0x0D14 and _0xB339 <= _0x90F9)) then _0x026C[#_0x026C + 1] = sv end
end
_0x9949 = _0x61E5.nextPageCursor
if #_0x026C > 0 or not _0x9949 then break end
end
if not _0x9495 then _0x183D("Server","Couldn't look up servers on this executor.") if mode ~="full"then pcall(_0x8347.Teleport, _0x8347, game.PlaceId, _0x9452.LocalPlayer) end return end
if #_0x026C == 0 then _0x183D("Server", mode =="full"and"No server with very limited spots right now. Try again in a bit."or"No other server found right now.") return end
if mode =="small"then table.sort(_0x026C, function(x, y) return (x.playing or 0) < (y.playing or 0) end) end
local _0x23FA = mode =="small"and _0x026C[1] or _0x026C[math.random(#_0x026C)]
_0x183D("Server", mode =="full"and"Joining a server with very limited spots…"or mode =="small"and"Joining a small server…"or"Joining another server…")
if not pcall(_0x8347.TeleportToPlaceInstance, _0x8347, game.PlaceId, _0x23FA.id, _0x9452.LocalPlayer) then _0x183D("Server","Couldn't join that server, try again.") end
end
_0x02CB:button("Rejoin", function() _0xBEE2.hop("rejoin") end)
_0x02CB:button("Server hop", function() _0xBEE2.hop("any") end)
_0x02CB:button("Join a small server", function() _0xBEE2.hop("small") end)
if _0x9452.MaxPlayers > 1 then_0x02CB:button("Join a full server", function() _0xF6B3("full") end,"A server with very limited spots left")
end
end
_0xD4F8:button("Unload", function() _0x0328.Unload() end,"Stops everything and removes the menu")
_0xD4F8:section("Your executor")
dolocal function _0x8C6E(_0x78E5, what, _0xC294) return (_0x78E5 and"<font color=\"#8fe3a1\">✓</font> "or"<font color=\"#ff8a7a\">✗</font> ") .. what .. (_0x78E5 and""or ("  <font color=\"#9a9a9a\">(".. _0xC294 ..")</font>")) end
_0xD4F8:label(table.concat({
_0x8C6E(_0x0328.liveRequire,"No engine damage + car mods","doesn't work on this executor"),
_0x8C6E(writefile ~= nil and readfile ~= nil,"Saves your settings + flip progress","doesn't work on this executor"),
_0x8C6E(pcall(function() return game.HttpGet end),"Auto codes + small servers","type codes in Extras → Redeem a code; Server hop and Rejoin still work"),
_0x8C6E(queue_on_teleport ~= nil,"Reloads itself after server hops","put the hub in your executor's autoexec folder"),
},"\n"))
end
_0x8B5E(_0x326A.InputBegan, function(_0xB7AA, gp)
if _0xB7AA.KeyCode == Enum.KeyCode.RightShift then _0xF059.Visible = not _0xF059.Visible
elseif _0xB7AA.KeyCode == Enum.KeyCode.F6 and not gp then _0xEC4E = not _0xEC4E _0x183D("Mechanic Legends Hub", _0xEC4E and"Stopped every automation (F6 to resume)"or"Automation back on") end
end)
_0xA5F0(1, function()
local _0x0B1F = math.max((os.clock() - _0xBE21.t0) / 60, 0.01)
local _0xA372 = _0xD650() - _0xBE21.cash0
local _0x8C27 = _0xBEE2.active()[1]
_0x3F13(string.format("<b>Session</b>  %s earned (%s/hour) · %d miles · %d jobs · %d cars bought%s%s",
_0x0B6B(_0xA372), _0x0B6B(_0xA372 / _0x0B1F * 60), _0x9EF4() - _0xBE21.miles0, _0xBE21.jobs, _0xBE21.bought,
_0x8C27 and string.format("\n<b>Job</b>  %s's %s · %d/%d tasks done · %s%s", _0x8C27.who, _0x8C27.car, _0x8C27.done, _0x8C27.tasks, _0x0B6B(_0x8C27.pay), (_0xBEE2.workWhy or _0xBEE2.handWhy) and ("\n<b>Now</b>  ".. (_0xBEE2.workWhy or _0xBEE2.handWhy)) or"") or"",
_0xEC4E and"\n<font color=\"#d97757\">Paused (F6)</font>"or""))
end)
function _0x0328.Unload()
_0x0328.alive = false
if _0x0328.undamage then pcall(_0x0328.undamage) end
if _0x0328.unmod then pcall(_0x0328.unmod) end
pcall(_0x9D74.Set3dRenderingEnabled, _0x9D74, true)
for _0xA3FE, _0x661D in ipairs(_0x0328.conns) do pcall(_0x661D.Disconnect, _0x661D) end
for _0xA3FE, _0xB7AA in ipairs(_0x0328.insts) do pcall(_0xB7AA.Destroy, _0xB7AA) end
if _0x38D7.MLH == _0x0328 then _0x38D7.MLH = nil end
end
_0x183D("Mechanic Legends Hub", (_0x326A.KeyboardEnabled and"Ready · RightShift menu · F6 stops automation"or"Ready · tap the menu button"), _0xC1E3.clay)
task.delay(1.5, _0x183D,"Executor check", (_0x0328.liveRequire and""or"Some car features won't work on this executor. ") .."See Extras → Your executor for what works and what doesn't.", _0xC1E3.clay)
print("[RinnHUB] Mechanic Legends Hub loaded")
end
_0xFCDE()