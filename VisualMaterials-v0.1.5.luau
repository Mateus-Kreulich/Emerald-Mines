local world=assert(workspace:FindFirstChild("EmeraldWorld"))
local materials={Corpo=Enum.Material.Fabric,Capuz=Enum.Material.Fabric,Avental=Enum.Material.Leather,Bota=Enum.Material.Leather,Cinto=Enum.Material.Leather,Bolsa=Enum.Material.Leather,Fivela=Enum.Material.Metal,["Parede traseira"]=Enum.Material.WoodPlanks,["Telhado da cabana"]=Enum.Material.Slate,["Água do telhado"]=Enum.Material.Slate,["Base de pedra"]=Enum.Material.Cobblestone,["Fundação"]=Enum.Material.Cobblestone,Coluna=Enum.Material.Wood,Pilar=Enum.Material.Wood,Caibro=Enum.Material.Wood,Nervura=Enum.Material.Wood,["Piso da loja"]=Enum.Material.WoodPlanks,Balcão=Enum.Material.WoodPlanks,Tampo=Enum.Material.Wood,["Praça"]=Enum.Material.Cobblestone,Solo=Enum.Material.Grass}
for _,p in ipairs(world:GetDescendants()) do
 if p:IsA("BasePart") and materials[p.Name] then
 p.Material=materials[p.Name]
 p.TopSurface=Enum.SurfaceType.Smooth
 p.BottomSurface=Enum.SurfaceType.Smooth
 end
end
