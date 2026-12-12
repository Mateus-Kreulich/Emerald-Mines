-- Emerald Mines v0.1.3 visual patch. Run in Studio Command Bar in Edit mode.
local world=assert(workspace:FindFirstChild("EmeraldWorld"),"EmeraldWorld ausente")
local roof={["Telhado da cabana"]=true,["Água do telhado"]=true,Caibro=true,Nervura=true}
local mats={Solo=Enum.Material.Grass,["Praça"]=Enum.Material.Cobblestone,["Fundação"]=Enum.Material.Cobblestone,["Piso da loja"]=Enum.Material.WoodPlanks,["Parede traseira"]=Enum.Material.WoodPlanks,["Base de pedra"]=Enum.Material.Slate,Coluna=Enum.Material.Wood,Pilar=Enum.Material.Wood,Balcão=Enum.Material.WoodPlanks,Tampo=Enum.Material.Wood,["Telhado da cabana"]=Enum.Material.Slate,["Água do telhado"]=Enum.Material.Slate,Caibro=Enum.Material.Wood,Nervura=Enum.Material.Wood,Cumeeira=Enum.Material.Wood,Piso=Enum.Material.Rock}
for _,p in ipairs(world:GetDescendants()) do
 if p:IsA("BasePart") then
  if roof[p.Name] then
   local x,y,z=p.CFrame:ToOrientation()
   p.CFrame=CFrame.new(p.Position)*CFrame.Angles(-x,0,0)
  end
  if mats[p.Name] then p.Material=mats[p.Name]; p.TopSurface=Enum.SurfaceType.Smooth; p.BottomSurface=Enum.SurfaceType.Smooth end
 end
end
