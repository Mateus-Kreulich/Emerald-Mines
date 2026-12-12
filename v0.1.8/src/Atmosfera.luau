-- Emerald Mines v0.1.8 | Addicty
local lighting = game:GetService("Lighting")
lighting.ClockTime = 14
lighting.Brightness = 2
lighting.GlobalShadows = true
lighting.OutdoorAmbient = Color3.fromRGB(145,145,150)
local function ensure(parent, class, name)
 local object = parent:FindFirstChild(name)
 if not object then object = Instance.new(class); object.Name = name; object.Parent = parent end
 return object
end
local atmosphere = ensure(lighting,"Atmosphere","EmeraldAtmosphere")
atmosphere.Density = .25
atmosphere.Haze = 1
atmosphere.Color = Color3.fromRGB(205,225,255)
local clouds = ensure(workspace.Terrain,"Clouds","EmeraldClouds")
clouds.Cover = .35
clouds.Density = .45
local rays = ensure(lighting,"SunRaysEffect","EmeraldSun")
rays.Intensity = .035
rays.Spread = .75
