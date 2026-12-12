-- LocalScript in StarterPlayerScripts
local player=game:GetService("Players").LocalPlayer
local gui=player:WaitForChild("PlayerGui"):WaitForChild("EmeraldHUD")
local function style(v)
 if not v:IsA("GuiObject") or v:IsA("UIComponent") then return end
 if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("ScrollingFrame") then
 local c=Instance.new("UICorner",v);c.CornerRadius=UDim.new(0,10)
 local s=Instance.new("UIStroke",v);s.Color=Color3.fromRGB(78,115,99);s.Transparency=.45;s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 v.BackgroundColor3=v:IsA("TextButton") and Color3.fromRGB(32,104,76) or Color3.fromRGB(23,32,39)
 v.BackgroundTransparency=.12
 if v:IsA("TextLabel") or v:IsA("TextButton") then v.Font=Enum.Font.GothamMedium;v.TextColor3=Color3.fromRGB(240,248,245) end
 if v:IsA("ScrollingFrame") then v.ScrollBarThickness=5 end
 end
end
for _,v in ipairs(gui:GetDescendants()) do style(v) end
gui.DescendantAdded:Connect(style)
local names={"Madeira","Pedra","Ferro","Ouro","Diamante","Esmeralda","Obsidiana","Netherita","Rubi","Titânio","Celestial"}
local mats={Enum.Material.Wood,Enum.Material.Slate,Enum.Material.Metal,Enum.Material.Metal,Enum.Material.Glass,Enum.Material.Glass,Enum.Material.Slate,Enum.Material.Metal,Enum.Material.Glass,Enum.Material.Metal,Enum.Material.Neon}
local colors={Color3.fromRGB(130,87,48),Color3.fromRGB(110,115,120),Color3.fromRGB(185,190,195),Color3.fromRGB(240,190,55),Color3.fromRGB(85,220,240),Color3.fromRGB(35,210,110),Color3.fromRGB(48,30,70),Color3.fromRGB(70,65,65),Color3.fromRGB(220,45,70),Color3.fromRGB(150,170,190),Color3.fromRGB(160,120,255)}
local function equip(t)
 if not t:IsA("Tool") or not t:GetAttribute("MiningPickaxe") then return end
 local i=table.find(names,t.Name:gsub("^Picareta de ","")) or 1
 for _,p in ipairs(t:GetChildren()) do if p:IsA("BasePart") then
 p.Material=p.Name=="Handle" and Enum.Material.Wood or mats[i]
 if p.Name~="Handle" then p.Color=colors[i] end
 end end
end
local function character(c) for _,t in ipairs(c:GetChildren()) do equip(t) end;c.ChildAdded:Connect(equip) end
player.CharacterAdded:Connect(character);if player.Character then character(player.Character) end
