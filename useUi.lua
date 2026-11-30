-- how to load the ui


local Blossom = ... -- first variable

if not Blossom then
	if script and script.Parent and script.Parent:FindFirstChild("Blossom") then
		Blossom = require(script.Parent.Blossom) -- this shit see if the ui is load or not
	else
		Blossom = loadstring(game:HttpGet("https://raw.githubusercontent.com/brskofdp/blessom-ui-/refs/heads/main/blessom.txt"))()
	end
end -- if not load the ui


-- here how to create the windows
local Window = Blossom.new({ Title = "title ", Script = "Name shit ", Build = "thegame/version" })



-- this is category
Window:Category("Name")

--this is tab
local Rage = Window:Tab({ Name = "Rage", Icon = "target" })

--[[ here all icon {bullet, target, smile, globe, bomb , file , gear,
robot, wrench, cube, search,user , key , grip , check , layout , reset, logo} ]]--


--this shit is section in tab
local Ragebot = Rage:Section({ Name = "Ragebot", Icon = "robot", Side = 1 })



-- this is toggle
Ragebot:Toggle({ Name = "Enabled", Default = true, Keybind = Enum.KeyCode.C })


--this is uh divider
Ragebot:Divider()

--here toggle with callback
Ragebot:Toggle({ Name = "Auto Shoot", Default = true, Callback = function() print("hi") end})


--you can add a value in the function to see the actual stat of the toggle (true, false)


--this is slider it have uh one point
Ragebot:Slider({ Name = "Min Damage", Min = 1, Max = 100, Default = 20, Suffix = "hp" }) -- # normal slider


--this slider have 2 point
Ragebot:RangeSlider({ Name = "Damage Range", Min = 0, Max = 100, Default = { 20, 80 }, Suffix = "hp" }) -- 2 value


-- this is dropdown
Ragebot:Dropdown({ Name = "Target Selection", Options = { "Closest to Crosshair", "Lowest Health", "Highest Threat", "Closest Distance" }, Default = "Closest to Crosshair" })

--- this is a dropdown with multiple choice
Targeting:Dropdown({ Name = "Hitboxes", Options = { "Head", "Torso", "Arms", "Legs" }, Default = { "Head", "Torso" }, Multi = true })

-- for callback just add Callback = function(stat) print(stat) end
-- for keybind add
Keybind = Enum.KeyCode.C


-- for label you can add this
Plugins:Section({ Name = "Plugins", Icon = "file", Side = 1 }):Label({ Name = "No plugins loaded" })

:Label({ Name = "testing this shit " }) -- <-- but if u add it you can create toggle etc only use if you dont add feature to a tab
 --like this local test = Section:Label({ Name = "Hello World" })
wait(2)

--this is to change label text
test:Set("testing out ")


 --- is for build settings tab
 Window:BuildSettings(Settings)


 --after all this add this at the end of your  script
 return Window
