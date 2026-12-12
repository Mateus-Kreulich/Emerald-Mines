-- ServerScriptService; preserves existing NPC interactions.
local world=workspace:WaitForChild("EmeraldWorld")
local descriptions={Comerciante="Venda seus minérios por esmeraldas",Ferreiro="Compre e repare picaretas",Encantador="Melhore eficiência, fortuna e durabilidade",Mochilas="Amplie a capacidade do inventário",Banco="Deposite e retire seus recursos",Mercado="Comércio entre jogadores — em desenvolvimento",["Missões"]="Complete objetivos e receba recompensas",["Prestígio"]="Reinicie sua progressão no nível 100",Portal="Viaje para as minas desbloqueadas"}
for name,description in pairs(descriptions) do
 local shop=world:FindFirstChild(name,true)
 local sign=shop and shop:FindFirstChild("Placa")
 if sign and sign:IsA("BasePart") then
  sign.Material=Enum.Material.WoodPlanks
  for _,face in ipairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
   local key="MarketSign_"..face.Name
   local old=sign:FindFirstChild(key);if old then old:Destroy() end
   local surface=Instance.new("SurfaceGui");surface.Name=key;surface.Face=face;surface.CanvasSize=Vector2.new(600,220);surface.MaxDistance=80;surface.Parent=sign
   local title=Instance.new("TextLabel",surface);title.Size=UDim2.fromScale(1,.45);title.BackgroundTransparency=1;title.Text=name;title.Font=Enum.Font.GothamBold;title.TextColor3=Color3.fromRGB(255,224,155);title.TextScaled=true
   local body=Instance.new("TextLabel",surface);body.Position=UDim2.fromScale(.04,.46);body.Size=UDim2.fromScale(.92,.5);body.BackgroundTransparency=1;body.Text=description;body.TextWrapped=true;body.TextScaled=true;body.Font=Enum.Font.Gotham;body.TextColor3=Color3.fromRGB(255,245,220)
  end
 end
end
