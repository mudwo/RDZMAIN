-- discord.gg/syncrypt

loadstring(game:HttpGet("https://raw.githubusercontent.com/mudwo/RDZMAIN/refs/heads/main/core.lua"))()

local v1 = loadstring(game:HttpGet("https://raw.githubusercontent.com/mudwo/RDZMAIN/refs/heads/main/ui.lua"))():MakeWindow({
	Title = "Redz Hub : Blox Fruits",
	SubTitle = " ",
	SaveFolder = "oknaiget.json"
})

v1:NewMinimizer({
	KeyCode = Enum.KeyCode.LeftControl
}):CreateMobileMinimizer({
	Image = "rbxassetid://132684424743910",
	BackgroundColor3 = Color3.fromRGB(25, 25, 25)
})

local t1 = {
	Info = v1:MakeTab({
		Title = "Info And Status",
		Icon = "Info"
	}),
	Main = v1:MakeTab({
		Title = "Farming",
		Icon = "rbxassetid://7733960981"
	}),
	Settings = v1:MakeTab({
		Title = "Setting",
		Icon = "rbxassetid://7734053495"
	}),
	Fish = v1:MakeTab({
		Title = "Fishing",
		Icon = "rbxassetid://127664059821666"
	}),
	Quests = v1:MakeTab({
		Title = "Quest And Item",
		Icon = "rbxassetid://13075622619"
	}),
	SeaEvent = v1:MakeTab({
		Title = "Sea Event",
		Icon = "waves"
	}),
	Prehistoric = v1:MakeTab({
		Title = "Volcano Event",
		Icon = "tent"
	}),
	Race = v1:MakeTab({
		Title = "Mirage And Race",
		Icon = "rbxassetid://11162889532"
	}),
	Esp = v1:MakeTab({
		Title = "Stats And Esp",
		Icon = "rbxassetid://7040410130"
	}),
	Raids = v1:MakeTab({
		Title = "Fruit And Raid",
		Icon = "rbxassetid://11155986081"
	}),
	Combat = v1:MakeTab({
		Title = "Local Player",
		Icon = "rbxassetid://13075651575"
	}),
	Travel = v1:MakeTab({
		Title = "Teleport",
		Icon = "locate"
	}),
	Shop = v1:MakeTab({
		Title = "Shopping",
		Icon = "rbxassetid://6031265976"
	}),
	Misc = v1:MakeTab({
		Title = "Miscellaneous",
		Icon = "rbxassetid://10709783577"
	})
}

t1.Info:AddSection("Status Server")
t1.Info:AddButton({
	Name = "Discord Community",
	Description = "Copy link discord community",
	Callback = function()
		setclipboard("https://discord.gg/SE3Fg6nfWD")
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Discord Community",
			Text = "Link discord copied successfully!",
			Duration = 5
		})
	end
})

local v3 = t1.Info:AddParagraph("Game Time", "")

UpdateGameTime = function()
	local v4 = math.floor(workspace.DistributedGameTime + 0.5)

	v3:SetDesc(math.floor(v4 / 3600) % 24 .. " Hour (h) " .. math.floor(v4 / 60) % 60 .. " Minute (m) " .. math.floor(v4 / 1) % 60 .. " Second (s)")
end
spawn(function()
	while true do
		UpdateGameTime()
		wait(1)
	end
end)

do
	local v5 = t1.Info:AddParagraph("Mirage Island", "Status: ")
	local s1 = ""

	spawn(function()
		pcall(function()
			while true do
				wait(1)

				local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil and "✅" or "❌"

				if status ~= s1 then
					v5:SetDesc("Status: " .. status)
					s1 = status
				end
			end
		end)
	end)
end

do
	local v8 = t1.Info:AddParagraph("Kitsune Island", "Status: ")
	local s2 = ""

	spawn(function()
		while task.wait(1) do
			pcall(function()
				local status = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland") and "✅" or "❌"

				if status ~= s2 then
					v8:SetDesc("Status: " .. status)
					s2 = status
				end
			end)
		end
	end)
end

do
	local v11 = t1.Info:AddParagraph("Prehistoric Island", "Status: ")
	local s3 = ""

	task.spawn(function()
		while task.wait(1) do
			pcall(function()
				local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") and "✅" or "❌"

				if status ~= s3 then
					v11:SetDesc("Status: " .. status)
					s3 = status
				end
			end)
		end
	end)
end

do
	local v14 = t1.Info:AddParagraph("Frozen Dimension", "Status: ")
	local s4 = ""

	spawn(function()
		while wait(1) do
			pcall(function()
				local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") and "✅" or "❌"

				if status ~= s4 then
					v14:SetDesc("Status: " .. status)
					s4 = status
				end
			end)
		end
	end)
end

do
	local v17 = t1.Info:AddParagraph("Rip Indra", "Status: ")
	local s5 = ""

	spawn(function()
		while wait(1) do
			pcall(function()
				local RipIndraTrueForm = game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form")

				RipIndraTrueForm = (RipIndraTrueForm or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")) and "✅" or "❌"

				if RipIndraTrueForm ~= s5 then
					v17:SetDesc("Status: " .. RipIndraTrueForm)
					s5 = RipIndraTrueForm
				end
			end)
		end
	end)
end

do
	local v20 = t1.Info:AddParagraph("Dough King", "Status: ")
	local s6 = ""

	spawn(function()
		while wait(1) do
			pcall(function()
				local status = (game:GetService("ReplicatedStorage"):FindFirstChild("Dough King") or game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) and "✅" or "❌"

				if status ~= s6 then
					v20:SetDesc("Status: " .. status)
					s6 = status
				end
			end)
		end
	end)
end

local v23 = t1.Info:AddParagraph("Full Moon", "")

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			local MoonTextureId = game:GetService("Lighting").Sky.MoonTextureId
			local s7 = "Moon: 0/5"

			if MoonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
				s7 = "Moon: 5/5 (Full Moon) ✅"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
				s7 = "Moon: 4/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
				s7 = "Moon: 3/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
				s7 = "Moon: 2/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
				s7 = "Moon: 1/5"
			end

			v23:SetDesc(s7)
		end)
	end
end)

local v26 = t1.Info:AddParagraph("Legendary Sword", "Status: ")

spawn(function()
	while wait(5) do
		pcall(function()
			local t2 = {}

			for _, v in ipairs({
				"Shizu",
				"Saishi",
				"Oroshi"
			}) do
				if GetWP(v) then
					table.insert(t2, v .. " ✅")
				end
			end

			v26:SetDesc(#t2 > 0 and table.concat(t2, ", ") or "Not Found")
		end)
	end
end)

do
	local v30 = t1.Info:AddParagraph("Cake Prince", "")

	spawn(function()
		while wait(1) do
			local ok, result = pcall(function()
				return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
			end)
			local s8 = "Cake Prince: ✅"

			if ok and type(result) == "string" and string.len(result) >= 86 then
				s8 = "Killed: " .. string.sub(result, 39, 41)
			end

			v30:SetDesc(s8)
		end
	end)
end

local Bone_ = t1.Info:AddParagraph("Bone", "")

spawn(function()
	while wait(1) do
		pcall(function()
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")

			Bone_:SetDesc("You Have: " .. tostring(response) .. " Bones")
		end)
	end
end)
WeaponDropdown = t1.Main:AddDropdown({
	Name = "Select Weapon",
	Options = {
		"Melee",
		"Sword",
		"Blox Fruit",
		"Gun"
	},
	Default = "Melee",
	Callback = function(p1)
		_G.ChooseWP = p1
	end
})
t1.Main:AddDropdown({
	Name = "UI Scale",
	Options = {
		"Small",
		"Normal",
		"Big"
	},
	Default = "Normal",
	Callback = function(p2)
		v1:SetUIScale(({
			Small = 0.8,
			Normal = 1,
			Big = 1.2
		})[p2])
	end
})
t1.Main:AddSection("Farming")
FarmLevel = t1.Main:AddToggle({
	Name = "Auto Farm Level",
	Description = "",
	Default = false,
	Callback = function(p3)
		_G.Level = p3

		if not p3 then
			alreadyTeleported = false
			teleporting = false
		end
	end
})
ClosetMons = t1.Main:AddToggle({
	Name = "Auto Farm Nearest",
	Description = "",
	Default = false,
	Callback = function(p4)
		_G.AutoFarmNear = p4
	end
})
FactoryRaids = t1.Main:AddToggle({
	Name = "Auto Factory Raid",
	Description = "",
	Default = false,
	Callback = function(p5)
		_G.AutoFactory = p5
	end
})
CastleRaids = t1.Main:AddToggle({
	Name = "Auto Pirate Raid",
	Description = "",
	Default = false,
	Callback = function(p6)
		_G.AutoRaidCastle = p6
	end
})
Ecto = t1.Main:AddToggle({
	Name = "Auto Farm Ectoplasm",
	Description = "",
	Default = false,
	Callback = function(p7)
		_G.AutoEctoplasm = p7
	end
})
t1.Main:AddSection("Chest")
ChestTW = t1.Main:AddToggle({
	Name = "Auto Farm Chest",
	Description = "",
	Default = false,
	Callback = function(p8)
		_G.AutoFarmChest = p8
	end
})
ChestBP = t1.Main:AddToggle({
	Name = "Auto Chest Bypass",
	Description = "",
	Default = false,
	Callback = function(p9)
		_G.AutoChestBP = p9

		if p9 then
			local LocalPlayer = game:GetService("Players").LocalPlayer
			local u37 = false
			local t3 = {}
			local u39 = true

			local function v40()
				if not LocalPlayer.Character then
					LocalPlayer.CharacterAdded:Wait()
				end

				LocalPlayer.Character:WaitForChild("HumanoidRootPart")

				return LocalPlayer.Character
			end
			local function v41()
				if u39 then
					u39 = false

					for _, descendant in pairs(game:GetDescendants()) do
						if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
							table.insert(t3, descendant)
						end
					end
				end

				local t4 = {}

				for _, v in pairs(t3) do
					if v:FindFirstChild("TouchInterest") then
						table.insert(t4, v)
					end
				end

				local LowerTorso = v40().LowerTorso

				table.sort(t4, function(p10, p11)
					return (LowerTorso.Position - p10.Position).Magnitude < (LowerTorso.Position - p11.Position).Magnitude
				end)

				return t4
			end
			local function v48()
				if u37 then
					return
				end

				u37 = true
				task.spawn(function()
					while _G.AutoChestBP and LocalPlayer.Character and LocalPlayer.Character.Parent do
						local v49 = v41()

						if #v49 > 0 then
							v40().HumanoidRootPart.CFrame = v49[1].CFrame
						end

						task.wait(0.1)
					end

					u37 = false
				end)
			end

			LocalPlayer.CharacterAdded:Connect(function()
				v40()
				task.wait(0.5)

				if _G.AutoChestBP then
					v48()
				end
			end)
			v48()
		end
	end
})
StopI = t1.Main:AddToggle({
	Name = "Stop Farm for FOD & Chalice",
	Description = "",
	Default = true,
	Callback = function(p12)
		_G.StopWhenChalice = p12
	end
})
t1.Main:AddSection("Berry")
Berry = t1.Main:AddToggle({
	Name = "Auto Farm Berry",
	Description = "",
	Default = false,
	Callback = function(p13)
		_G.AutoBerry = p13
	end
})

do
	BerryH = t1.Main:AddToggle({
		Name = "Auto Farm Berry + Hop",
		Description = "",
		Default = false,
		Callback = function(p14)
			_G.AutoBerryH = p14
		end
	})
end

t1.Main:AddSection("Farm Mob")

do
	if World1 then
		t1.Main:AddDropdown({
			Name = "Select Mob",
			Default = Bandit,
			Options = {
				"Bandit",
				"Monkey",
				"Gorilla",
				"Pirate",
				"Brute",
				"Desert Bandit",
				"Desert Officer",
				"Snow Bandit",
				"Snowman",
				"Chief Petty Officer",
				"Sky Bandit",
				"Dark Master",
				"Toga Warrior",
				"Gladiator",
				"Military Soldier",
				"Military Spy",
				"Fishman Warrior",
				"Fishman Commando",
				"God's Guard",
				"Shanda",
				"Royal Squad",
				"Royal Soldier",
				"Galley Pirate",
				"Galley Captain"
			},
			Callback = function(p15)
				getgenv().SelectMob = p15
			end
		})
	end
end

if World2 then
	t1.Main:AddDropdown({
		Name = "Select Mob",
		Default = Raider,
		Options = {
			"Raider",
			"Mercenary",
			"Swan Pirate",
			"Factory Staff",
			"Marine Lieutenant",
			"Marine Captain",
			"Zombie",
			"Vampire",
			"Snow Trooper",
			"Winter Warrior",
			"Lab Subordinate",
			"Horned Warrior",
			"Magma Ninja",
			"Lava Pirate",
			"Ship Deckhand",
			"Ship Engineer",
			"Ship Steward",
			"Ship Officer",
			"Arctic Warrior",
			"Snow Lurker",
			"Sea Soldier",
			"Water Fighter"
		},
		Callback = function(p16)
			getgenv().SelectMob = p16
		end
	})
end

if World3 then
	t1.Main:AddDropdown({
		Name = "Select Mob",
		Options = {
			"Pirate Millionaire",
			"Dragon Crew Warrior",
			"Dragon Crew Archer",
			"Female Islander",
			"Giant Islander",
			"Marine Commodore",
			"Marine Rear Admiral",
			"Fishman Raider",
			"Fishman Captain",
			"Forest Pirate",
			"Mythological Pirate",
			"Jungle Pirate",
			"Musketeer Pirate",
			"Reborn Skeleton",
			"Living Zombie",
			"Demonic Soul",
			"Posessed Mummy",
			"Peanut Scout",
			"Peanut President",
			"Ice Cream Chef",
			"Ice Cream Commander",
			"Cookie Crafter",
			"Cake Guard",
			"Baking Staff",
			"Head Baker",
			"Cocoa Warrior",
			"Chocolate Bar Battler",
			"Sweet Thief",
			"Candy Rebel",
			"Candy Pirate",
			"Snow Demon",
			"Isle Outlaw",
			"Island Boy",
			"Sun-kissed Warrior",
			"Isle Champion"
		},
		Callback = function(p17)
			getgenv().SelectMob = p17
		end
	})
end

t1.Main:AddToggle({
	Name = "Auto Farm Mob",
	Default = false,
	Callback = function(p18)
		_G.AutoKillMob = p18
	end
})
t1.Main:AddSection("Farm Island")

local function v50()
	local t5 = {}
	local Island = Core.Island or {}

	for k in pairs(Island) do
		table.insert(t5, k)
	end

	table.sort(t5)

	return t5
end

t1.Main:AddDropdown({
	Name = "Select Island",
	Options = v50(),
	Callback = function(p19)
		_G.SelectIsland = p19
	end
})
t1.Main:AddToggle({
	Name = "Auto Farm Island",
	Default = false,
	Callback = function(p20)
		_G.AutoFarmIsland = p20
	end
})
t1.Main:AddSection("Elite Hunter")

local v54 = t1.Main:AddParagraph("Elite Hunter", "Status: ❌ | Killed: 0")

spawn(function()
	while wait(1) do
		local v55 = (game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "✅" or "❌"
		local ok, result = pcall(function()
			return replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
		end)

		v54:SetDesc("Status: " .. v55 .. " | Killed: " .. tostring(ok and result or 0))
	end
end)
EliteQ = t1.Main:AddToggle({
	Name = "Auto Farm Elite Hunter",
	Description = "",
	Default = false,
	Callback = function(p21)
		_G.FarmEliteHunt = p21
	end
})
EliteH = t1.Main:AddToggle({
	Name = "Auto Farm Elite Hunter + Hop",
	Description = "",
	Default = false,
	Callback = function(p22)
		_G.FarmEliteH = p22
	end
})
t1.Main:AddSection("Rip Indra")
t1.Main:AddToggle({
	Name = "Auto Farm Rip Indra",
	Description = "",
	Default = false,
	Callback = function(p23)
		_G.AutoRipIngay = p23
	end
})
t1.Main:AddToggle({
	Name = "Auto Unlocked Haki",
	Description = "",
	Default = false,
	Callback = function(p24)
		_G.AutoUnHaki = p24
	end
})
t1.Main:AddSection("Cake Prince")

do
	local v58 = t1.Main:AddParagraph("Cake Princes", "")

	spawn(function()
		while wait(0.2) do
			pcall(function()
				local v59 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

				if v59 then
					v58:SetDesc("Killed : " .. (500 - tonumber(v59) or 0))
				end
			end)
		end
	end)
end

Cake = t1.Main:AddToggle({
	Name = "Auto Farm Cake Prince",
	Description = "",
	Default = false,
	Callback = function(p25)
		_G.Auto_Cake_Prince = p25
	end
})

do
	CakeQ = t1.Main:AddToggle({
		Name = "Accept Quests",
		Description = "",
		Default = false,
		Callback = function(p26)
			_G.AcceptQuestC = p26
		end
	})
end

CakeSM = t1.Main:AddToggle({
	Name = "Auto Summon Cake Prince",
	Description = "",
	Default = false,
	Callback = function(p27)
		_G.AutoSpawnCP = p27
	end
})
t1.Main:AddToggle({
	Name = "Auto Farm Dough King",
	Default = false,
	Callback = function(p28)
		_G.AutoAttackDoughKing = p28
	end
})
t1.Main:AddToggle({
	Name = "Auto Farm Dough King Fully",
	Default = false,
	Callback = function(p29)
		_G.AutoDoughKing = p29
	end
})
t1.Main:AddToggle({
	Name = "Auto Farm Dough King + Hop",
	Default = false,
	Callback = function(p30)
		_G.AutoHop_Dough = p30
	end
})
t1.Main:AddSection("Bone")

local Bones = t1.Main:AddParagraph("Bones", "")

spawn(function()
	while wait(1) do
		pcall(function()
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")

			Bones:SetDesc("Bones : " .. tostring(response))
		end)
	end
end)

do
	t1.Main:AddToggle({
		Name = "Auto Farm Bone",
		Description = "",
		Default = false,
		Callback = function(p31)
			_G.AutoFarm_Bone = p31
		end
	})
end

do
	BoneQ = t1.Main:AddToggle({
		Name = "Accept Quests",
		Description = "",
		Default = false,
		Callback = function(p32)
			_G.AcceptQuestB = p32
		end
	})
end

RanBone = t1.Main:AddToggle({
	Name = "Auto Random Bones",
	Description = "",
	Default = false,
	Callback = function(p33)
		_G.Auto_Random_Bone = p33
	end
})

do
	t1.Main:AddToggle({
		Name = "Auto Soul Reaper",
		Description = "",
		Default = false,
		Callback = function(p34)
			_G.AutoHytHallow = p34
		end
	})
end

Lucky = t1.Main:AddToggle({
	Name = "Auto Try Luck Gravestone",
	Description = "",
	Default = false,
	Callback = function(p35)
		_G.TryLucky = p35
	end
})
Pray = t1.Main:AddToggle({
	Name = "Auto Pray Gravestone",
	Description = "",
	Default = false,
	Callback = function(p36)
		_G.Praying = p36
	end
})
t1.Main:AddSection("Tyrant of the Skies")

local v62 = t1.Main:AddParagraph("Boss Spawn", "")

spawn(function()
	pcall(function()
		while wait(1) do
			if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
				v62:SetDesc("✅")
			else
				v62:SetDesc("❌")
			end
		end
	end)
end)

do
	local v63 = t1.Main:AddParagraph("Check Status Eyes", "")

	task.spawn(function()
		local v64 = false

		while task.wait(1) do
			local ok, result, result2 = pcall(Check_Eye)

			if ok then
				v63:SetDesc("Eyes: " .. result .. "/4")

				if result2 then
					if not v64 then
						v64 = true

						continue
					end
				end

				if not result2 then
					v64 = false
				end
			end
		end
	end)
end

FarmTyrant = t1.Main:AddToggle({
	Name = "Auto Farm Tyrant of the Skies",
	Description = "",
	Default = false,
	Callback = function(p37)
		_G.FarmTyrant = p37
	end
})
FarmPhaBinh = t1.Main:AddToggle({
	Name = "Auto Summon Tyrant of the Skies",
	Description = "",
	Default = false,
	Callback = function(p38)
		_G.FarmPhaBinh = p38
	end
})
t1.Main:AddSection("Material")
Test = t1.Main:AddDropdown({
	Name = "Select Material",
	Description = "",
	Options = MaterialList,
	Callback = function(p39)
		getgenv().SelectMaterial = p39
	end
})
Toggle = t1.Main:AddToggle({
	Name = "Auto Farm Material",
	Description = "",
	Default = false,
	Callback = function(p40)
		getgenv().AutoMaterial = p40
	end
})
t1.Main:AddSection("Boss")
BossDropdown = t1.Main:AddDropdown({
	Name = "Select Boss",
	Description = "",
	Options = BossList,
	Callback = function(p41)
		_G.FindBoss = p41
	end
})
FarmBoss = t1.Main:AddToggle({
	Name = "Auto Farm Boss",
	Description = "",
	Default = false,
	Callback = function(p42)
		_G.FarmBoss = p42
	end
})

do
	BossQ = t1.Main:AddToggle({
		Name = "Accept Quests",
		Description = "",
		Default = true,
		Callback = function(p43)
			_G.AcceptQuestBoss = p43
		end
	})
end

FarmAllBoss = t1.Main:AddToggle({
	Name = "Auto Farm All Boss",
	Default = false,
	Callback = function(p44)
		_G.AutoFarmAllBoss = p44
	end
})
t1.Main:AddSection("Mastery")
t1.Main:AddDropdown({
	Name = "Choose Island",
	Description = "",
	Options = {
		"Cake",
		"Bone"
	},
	Default = Bone,
	Callback = function(p45)
		SelectIsland = p45
	end
})

do
	t1.Main:AddSlider({
		Title = "NPC Health % Switch to Weapon",
		Description = "Switches to mastery weapon moves when NPC HP drops below this percent",
		Min = 10,
		Max = 95,
		Default = 70,
		Callback = function(p46)
			_G.MasteryHealthPct = p46
		end
	})
end

t1.Main:AddDropdown({
	Name = "Select Skills",
	Description = "Select which skills to spam (locked skills are auto-skipped)",
	Options = {
		"Z",
		"X",
		"C",
		"V",
		"F",
		"Y"
	},
	Default = {
		"Z",
		"X",
		"C",
		"V",
		"F"
	},
	MultiSelect = true,
	Callback = function(p47)
		_G.SelectedMasterySkills = p47
	end
})
t1.Main:AddToggle({
	Name = "Auto Mastery Fruits",
	Description = "",
	Default = false,
	Callback = function(p48)
		_G.FarmMastery_Dev = p48
	end
})

do
	t1.Main:AddToggle({
		Name = "Auto Mastery Gun",
		Description = "",
		Default = false,
		Callback = function(p49)
			_G.FarmMastery_G = p49
		end
	})
end

t1.Main:AddToggle({
	Name = "Auto Mastery All Sword",
	Description = "",
	Default = false,
	Callback = function(p50)
		_G.FarmMastery_S = p50
	end
})
t1.Settings:AddSection("Setting")
Initialize = t1.Settings:AddToggle({
	Name = "Fast Attack",
	Description = "",
	Default = true,
	Callback = function(p51)
		_G.Seriality = p51
	end
})
Bringmob = t1.Settings:AddToggle({
	Name = "Bring Mobs",
	Description = "",
	Default = true,
	Callback = function(p52)
		_B = p52
	end
})
t1.Settings:AddToggle({
	Name = "Auto Hop Server with time",
	Default = false,
	Callback = function(p53)
		_G.AutoHopServer = p53

		if not p53 then
			_G.HopTimer = nil
		end
	end
})
t1.Settings:AddSlider({
	Name = "Hop Delay (Minutes)",
	Min = 5,
	Max = 120,
	Default = 30,
	Increment = 1,
	Callback = function(p54)
		_G.HopDelay = p54 * 60
	end
})
t1.Settings:AddToggle({
	Name = "Auto Set Spawn Point",
	Default = false,
	Callback = function(p55)
		getgenv().Set = p55

		if p55 then
			pcall(function()
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
			end)
		end
	end
})
BusuAura = t1.Settings:AddToggle({
	Name = "Auto Turn on Buso",
	Description = "",
	Default = true,
	Callback = function(p56)
		Boud = p56
	end
})
t1.Settings:AddToggle({
	Name = "Auto Haki Observation",
	Default = false,
	Callback = function(p57)
		getgenv().Observation = p57
	end
})
RaceV3Aura = t1.Settings:AddToggle({
	Name = "Auto Turn on Race V3",
	Description = "",
	Default = false,
	Flag = "AutoTurnonRaceV3",
	Callback = function(p58)
		_G.RaceClickAutov3 = p58
	end
})
RaceV4Aura = t1.Settings:AddToggle({
	Name = "Auto Turn on Race V4",
	Description = "",
	Default = false,
	Callback = function(p59)
		_G.RaceClickAutov4 = p59
	end
})
RandomAround = t1.Settings:AddToggle({
	Name = "Auto Turn on Spin  xyz",
	Description = "",
	Default = false,
	Callback = function(p60)
		RandomCFrame = p60
	end
})

do
	SafeModes = t1.Settings:AddToggle({
		Name = "Safe Mode",
		Description = "",
		Default = false,
		Callback = function(p61)
			_G.Safemode = p61
		end
	})
end

DisableHitVFX = t1.Settings:AddToggle({
	Name = "Remove Hit VFX",
	Description = "Removes slash and sword visual effects for better visibility",
	Default = false,
	Callback = function(p62)
		_G.DestroyHit = p62
	end
})

do
	RmvVFX = t1.Settings:AddToggle({
		Name = "Remove Death & Respawned VFX",
		Description = "",
		Default = false,
		Callback = function(p63)
			RDeath = p63
		end
	})
end

DisblesNotify = t1.Settings:AddToggle({
	Name = "Disable Notify",
	Description = "",
	Default = false,
	Callback = function(p64)
		RemoveDamage = p64
	end
})
t1.Settings:AddToggle({
	Name = "Anti AFK",
	Default = true,
	Callback = function(p65)
		if p65 then
			local VirtualUser = game:GetService("VirtualUser")

			repeat
				wait()
			until game:IsLoaded()

			game:GetService("Players").LocalPlayer.Idled:Connect(function()
				VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
				wait(1)
				VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			end)
		end
	end
})
t1.Settings:AddToggle({
	Name = "Auto Anti - Admin Join Server",
	Description = "",
	Default = true,
	Callback = function(p66)
		getgenv().HopServerAdmin = p66
	end
})
t1.Settings:AddToggle({
	Name = "No Clip",
	Default = false,
	Callback = function(p67)
		getgenv().NoClip = p67
	end
})
t1.Fish:AddSection("Fishing")

do
	t1.Fish:AddDropdown({
		Name = "Select Fishing Rod",
		Description = "",
		Options = {
			"Fishing Rod",
			"Gold Rod",
			"Shark Rod",
			"Shell Rod",
			"Treasure Rod"
		},
		Default = "Fishing Rod",
		Callback = function(p68)
			_G.SelectedRod = p68
		end
	})
end

BaitDropdown = t1.Fish:AddDropdown({
	Name = "Select Bait",
	Description = "",
	Options = {
		"Basic Bait",
		"Kelp Bait",
		"Good Bait",
		"Abyssal Bait",
		"Frozen Bait",
		"Epic Bait",
		"Carnivore Bait"
	},
	Default = "Basic Bait",
	Callback = function(p69)
		_G.SelectedBait = p69

		if _G.AutoBuyBait then
			pcall(function()
				Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
			end)
		end
	end
})
BuyBaitToggle = t1.Fish:AddToggle({
	Name = "Auto Buy Bait",
	Description = "",
	Default = false,
	Callback = function(p70)
		_G.AutoBuyBait = p70

		if p70 then
			pcall(function()
				Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
			end)
		end
	end
})
FishingToggle = t1.Fish:AddToggle({
	Name = "Auto Fishing",
	Description = "",
	Default = false,
	Callback = function(p71)
		_G.AutoFishing = p71
	end
})
SellFishToggle = t1.Fish:AddToggle({
	Name = "Auto Sell Fish",
	Description = "",
	Default = false,
	Callback = function(p72)
		_G.AutoSellFish = p72

		if p72 then
			pcall(function()
				Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
			end)
		end
	end
})
FishingQ = t1.Fish:AddToggle({
	Name = "Auto Quest Fishing",
	Description = "",
	Default = false,
	Callback = function(p73)
		_G.AutoFishingQuest = p73
	end
})
QuestToggle = t1.Fish:AddToggle({
	Name = "Auto Complete Quest",
	Description = "",
	Default = false,
	Callback = function(p74)
		_G.AutoQuestComplete = p74

		if p74 then
			pcall(function()
				Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
			end)
		end
	end
})
SpamSkillZ = t1.Fish:AddToggle({
	Name = "Auto Spam Skill Z",
	Description = "",
	Default = false,
	Callback = function(p75)
		_G.AutoSkillZ = p75
	end
})
TravelDress = t1.Quests:AddToggle({
	Name = "Auto Quest Sea 2",
	Description = "",
	Default = false,
	Callback = function(p76)
		_G.TravelDres = p76
	end
})
Zou = t1.Quests:AddToggle({
	Name = "Auto Quest Sea 3",
	Description = "",
	Default = false,
	Callback = function(p77)
		_G.AutoZou = p77
	end
})
t1.Quests:AddSection("Tushita + Yama")

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Tushita Sword",
		Description = "",
		Default = false,
		Callback = function(p78)
			_G.Auto_Tushita = p78
		end
	})
end

Q = t1.Quests:AddToggle({
	Name = "Auto Yama Sword",
	Description = "",
	Default = false,
	Callback = function(p79)
		_G.Auto_Yama = p79
	end
})
t1.Quests:AddSection("Skull Guitar")

local v69 = t1.Quests:AddParagraph("Skull Guitar Quests", "")

spawn(function()
	while wait(0.2) do
		pcall(function()
			if Quest1 == true then
				v69:SetDesc("Quest Number : Quest1")
			elseif Quest2 == true then
				v69:SetDesc("Quest Number : Quest2")
			elseif Quest3 == true then
				v69:SetDesc("Quest Number : Quest3")
			elseif Quest4 == true then
				v69:SetDesc("Quest Number : Quest4")
			elseif GetWP("Skull Guitar") then
				v69:SetDesc("Quest Number : Collect!!")
			else
				v69:SetDesc("Quest Number : No Quest!!")
			end
		end)
	end
end)
t1.Quests:AddToggle({
	Name = "Auto Skull Guitar",
	Description = "",
	Default = false,
	Callback = function(p80)
		_G.Auto_Soul_Guitar = p80
	end
})
t1.Quests:AddToggle({
	Name = "Auto Farm Material Skull Guitar",
	Description = "",
	Default = false,
	Callback = function(p81)
		_G.AutoMatSoul = p81
	end
})
t1.Quests:AddSection("Cursed Dual Katana")

local v70 = t1.Quests:AddParagraph("Number Cursed Dual Katana quests", "Quest Numbers :")

spawn(function()
	local exitTo

	while true do
		if not wait(0.2) then
			exitTo = 1

			break
		end

		if QuestYama_1 == true then
			break
		end

		if QuestYama_2 == true then
			exitTo = 2

			break
		end

		if QuestYama_3 == true then
			exitTo = 3

			break
		end

		if QuestTushita_1 == true then
			exitTo = 4

			break
		end

		if QuestTushita_2 ~= true then
			if not GetWP("Cursed Dual Katana") then
				continue
			end

			exitTo = 6

			break
		end

		exitTo = 5

		break
	end

	if exitTo ~= 1 then
		local exitTo3

		if exitTo == 2 then
			local exitTo2

			repeat
				v70:SetDesc("Quest Numbers : yama quest 2")
				exitTo2 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						v70:SetDesc("Quest Numbers : yama quest 1")
					else
						if QuestYama_2 == true then
							exitTo2 = 1

							break
						end

						if QuestYama_3 == true then
							v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo2 = 2

							break
						end
					end
				end
			until exitTo2 ~= 1

			if exitTo2 == 2 then
				repeat
					v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		elseif exitTo == 3 then
			local exitTo4

			repeat
				v70:SetDesc("Quest Numbers : yama quest 3")
				exitTo4 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						v70:SetDesc("Quest Numbers : yama quest 1")
					elseif QuestYama_2 == true then
						v70:SetDesc("Quest Numbers : yama quest 2")
					else
						if QuestYama_3 == true then
							exitTo4 = 1

							break
						end

						if QuestTushita_1 == true then
							v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo4 = 2

							break
						end
					end
				end
			until exitTo4 ~= 1

			if exitTo4 == 2 then
				repeat
					v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		elseif exitTo == 4 then
			local exitTo5

			repeat
				v70:SetDesc("Quest Numbers : tushita quest 1")
				exitTo5 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						v70:SetDesc("Quest Numbers : yama quest 1")
					elseif QuestYama_2 == true then
						v70:SetDesc("Quest Numbers : yama quest 2")
					elseif QuestYama_3 == true then
						v70:SetDesc("Quest Numbers : yama quest 3")
					elseif QuestTushita_1 == true then
						exitTo5 = 1

						break
					elseif QuestTushita_2 == true then
						v70:SetDesc("Quest Numbers : tushita quest 2")
					elseif GetWP("Cursed Dual Katana") then
						exitTo5 = 2

						break
					end
				end
			until exitTo5 ~= 1

			if exitTo5 == 2 then
				repeat
					v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		elseif exitTo == 5 then
			local exitTo6

			repeat
				v70:SetDesc("Quest Numbers : tushita quest 2")
				exitTo6 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						v70:SetDesc("Quest Numbers : yama quest 1")
					elseif QuestYama_2 == true then
						v70:SetDesc("Quest Numbers : yama quest 2")
					elseif QuestYama_3 == true then
						v70:SetDesc("Quest Numbers : yama quest 3")
					elseif QuestTushita_1 == true then
						v70:SetDesc("Quest Numbers : tushita quest 1")
					elseif QuestTushita_2 == true then
						exitTo6 = 1

						break
					elseif GetWP("Cursed Dual Katana") then
						exitTo6 = 2

						break
					end
				end
			until exitTo6 ~= 1

			if exitTo6 == 2 then
				repeat
					v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		elseif exitTo == 6 then
			repeat
				v70:SetDesc("Quest Numbers : CDK done!!")
				exitTo3 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						v70:SetDesc("Quest Numbers : yama quest 1")
					elseif QuestYama_2 == true then
						v70:SetDesc("Quest Numbers : yama quest 2")
					elseif QuestYama_3 == true then
						v70:SetDesc("Quest Numbers : yama quest 3")
					elseif QuestTushita_1 == true then
						v70:SetDesc("Quest Numbers : tushita quest 1")
					elseif QuestTushita_2 == true then
						v70:SetDesc("Quest Numbers : tushita quest 2")
					elseif GetWP("Cursed Dual Katana") then
						exitTo3 = 1

						break
					end
				end
			until exitTo3 ~= 1
		else
			local exitTo7

			repeat
				v70:SetDesc("Quest Numbers : yama quest 1")
				exitTo7 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						exitTo7 = 1

						break
					end

					if QuestYama_2 == true then
						v70:SetDesc("Quest Numbers : yama quest 2")
					elseif QuestYama_3 == true then
						v70:SetDesc("Quest Numbers : yama quest 3")
					elseif QuestTushita_1 == true then
						v70:SetDesc("Quest Numbers : tushita quest 1")
					elseif QuestTushita_2 == true then
						v70:SetDesc("Quest Numbers : tushita quest 2")
					elseif GetWP("Cursed Dual Katana") then
						exitTo7 = 2

						break
					end
				end
			until exitTo7 ~= 1

			if exitTo7 == 2 then
				repeat
					v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		end
	end
end)
Q = t1.Quests:AddToggle({
	Name = "Auto Get CDK Last Quest",
	Description = "",
	Default = false,
	Callback = function(p82)
		_G.CDK = p82
	end
})

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Yama CDK",
		Description = "",
		Default = false,
		Callback = function(p83)
			_G.CDK_YM = p83
		end
	})
end

Q = t1.Quests:AddToggle({
	Name = "Auto Tushita CDK",
	Description = "",
	Default = false,
	Callback = function(p84)
		_G.CDK_TS = p84
	end
})
t1.Quests:AddSection("True Triple Katana")
t1.Quests:AddButton({
	Name = "Buy Legendary Sword",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
	end
})
t1.Quests:AddButton({
	Name = "Buy True Triple Katana Sword",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
	end
})
Q = t1.Quests:AddToggle({
	Name = "Tween to Legendary Sword Dealer",
	Description = "",
	Default = false,
	Callback = function(p85)
		_G.Tp_LgS = p85
	end
})
t1.Quests:AddSection("Rengoku")
Q = t1.Quests:AddToggle({
	Name = "Auto Rengoku Sword",
	Description = "",
	Default = false,
	Callback = function(p86)
		_G.IceBossRen = p86
	end
})

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Key Rengoku",
		Description = "",
		Default = false,
		Callback = function(p87)
			_G.KeysRen = p87
		end
	})
end

t1.Quests:AddSection("Sword")

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Pole V1",
		Description = "",
		Default = false,
		Callback = function(p88)
			_G.AutoPole = p88
		end
	})
end

Q = t1.Quests:AddToggle({
	Name = "Auto Pole V2",
	Description = "",
	Default = false,
	Callback = function(p89)
		_G.AutoPoleV2 = p89
	end
})

do
	t1.Quests:AddToggle({
		Name = "Auto Saw Sword",
		Description = "",
		Default = false,
		Callback = function(p90)
			_G.AutoSaw = p90
		end
	})
end

Q = t1.Quests:AddToggle({
	Name = "Auto Saber Sword",
	Description = "",
	Default = false,
	Callback = function(p91)
		_G.AutoSaber = p91
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Warden Sword",
	Description = "",
	Default = false,
	Callback = function(p92)
		_G.WardenBoss = p92
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Long Sword",
	Description = "",
	Default = false,
	Callback = function(p93)
		_G.LongsWord = p93
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Canvendish Sword",
	Description = "",
	Default = false,
	Callback = function(p94)
		_G.Auto_Cavender = p94
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Twin Hooks",
	Description = "",
	Default = false,
	Callback = function(p95)
		_G.TwinHook = p95
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Bigmom",
	Description = "",
	Default = false,
	Callback = function(p96)
		_G.AutoBigmom = p96
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Midnight Blade",
	Description = "",
	Default = false,
	Callback = function(p97)
		_G.AutoEcBoss = p97
	end
})

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Black Spikey",
		Description = "",
		Default = false,
		Callback = function(p98)
			_G.BlackSpikey = p98
		end
	})
end

Q = t1.Quests:AddToggle({
	Name = "Auto Dragon Trident",
	Description = "",
	Default = false,
	Callback = function(p99)
		_G.AutoTridentW2 = p99
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Bisento V2",
	Description = "",
	Default = false,
	Callback = function(p100)
		_G.Greybeard = p100
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Dark Blade V3",
	Description = "",
	Default = false,
	Callback = function(p101)
		_G.DarkBladev3 = p101
	end
})
t1.Quests:AddSection("Accessories")
Q = t1.Quests:AddToggle({
	Name = "Auto Usoap's Hat",
	Description = "",
	Default = false,
	Callback = function(p102)
		_G.AutoGetUsoap = p102
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Marine Coat",
	Description = "",
	Default = false,
	Callback = function(p103)
		_G.MarinesCoat = p103
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Swan Coat",
	Description = "",
	Default = false,
	Callback = function(p104)
		_G.SwanCoat = p104
	end
})

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Swan Glasses",
		Description = "",
		Default = false,
		Callback = function(p105)
			_G.Auto_SwanGG = p105
		end
	})
end

Q = t1.Quests:AddToggle({
	Name = "Auto Lei Accessory",
	Description = "",
	Default = false,
	Callback = function(p106)
		_G.AutoKilo = p106
	end
})
t1.Quests:AddSection("Gun")

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Serpent Bow",
		Description = "",
		Default = false,
		Callback = function(p107)
			_G.AutoSerpentBow = p107
		end
	})
end

t1.Quests:AddSection("Other")
Q = t1.Quests:AddToggle({
	Name = "Auto Cybrog",
	Description = "",
	Default = false,
	Callback = function(p108)
		_G.AutoColShad = p108
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Darkbeard",
	Description = "",
	Default = false,
	Callback = function(p109)
		_G.Auto_Def_DarkCoat = p109
	end
})

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Unlocked DonSwan",
		Description = "",
		Default = false,
		Callback = function(p110)
			_G.Auto_DonAcces = p110
		end
	})
end

do
	Bartilo = t1.Quests:AddToggle({
		Name = "Auto Done Bartilo Quest",
		Description = "",
		Default = false,
		Callback = function(p111)
			_G.Bartilo_Quest = p111
		end
	})
end

CitizenQ = t1.Quests:AddToggle({
	Name = "Auto Done Citizen Quest",
	Description = "",
	Default = false,
	Callback = function(p112)
		_G.CitizenQuest = p112
	end
})
Q = t1.Quests:AddToggle({
	Name = "Auto Training Dummy",
	Description = "",
	Default = false,
	Callback = function(p113)
		_G.DummyMan = p113
	end
})
t1.Quests:AddSection("Haki Color")
t1.Quests:AddButton({
	Name = "Buy Buso Colors",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
	end
})

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Rainbow Haki",
		Description = "",
		Default = false,
		Callback = function(p114)
			_G.Auto_Rainbow_Haki = p114
		end
	})
end

do
	Q = t1.Quests:AddToggle({
		Name = "Accept Rainbow Haki Quest",
		Description = "",
		Default = false,
		Callback = function(p115)
			_G.GetQFast = p115
		end
	})
end

Q = t1.Quests:AddToggle({
	Name = "Auto Teleport Barista Cousin",
	Description = "",
	Default = false,
	Callback = function(p116)
		_G.Tp_MasterA = p116
	end
})
t1.Quests:AddSection("Observation")

do
	Q = t1.Quests:AddToggle({
		Name = "Auto Farm Observation",
		Description = "",
		Default = false,
		Callback = function(p117)
			_G.obsFarm = p117
		end
	})
end

Q = t1.Quests:AddToggle({
	Name = "Auto Observation V2",
	Description = "",
	Default = false,
	Callback = function(p118)
		_G.AutoKenVTWO = p118
	end
})
t1.Quests:AddSection("Fighting Style")

do
	SuperHuman = t1.Quests:AddToggle({
		Name = "Auto Superhuman",
		Description = "",
		Default = false,
		Callback = function(p119)
			_G.Auto_SuperHuman = p119
		end
	})
end

do
	DeathStep = t1.Quests:AddToggle({
		Name = "Auto DeathStep",
		Description = "",
		Default = false,
		Callback = function(p120)
			_G.AutoDeathStep = p120
		end
	})
end

SharkManV2 = t1.Quests:AddToggle({
	Name = "Auto Sharkman Karate",
	Description = "",
	Default = false,
	Callback = function(p121)
		_G.Auto_SharkMan_Karate = p121
	end
})
ElectricClaw = t1.Quests:AddToggle({
	Name = "Auto ElectricClaw",
	Description = "",
	Default = false,
	Callback = function(p122)
		_G.Auto_Electric_Claw = p122
	end
})
DragonTalon = t1.Quests:AddToggle({
	Name = "Auto DragonTalon",
	Description = "",
	Default = false,
	Callback = function(p123)
		_G.AutoDragonTalon = p123
	end
})
Godhuman = t1.Quests:AddToggle({
	Name = "Auto Godhuman",
	Description = "",
	Default = false,
	Callback = function(p124)
		_G.Auto_God_Human = p124
	end
})

do
	SanguineArt = t1.Quests:AddToggle({
		Name = "Auto SanguineArt",
		Description = "",
		Default = false,
		Callback = function(p125)
			_G.Snaguine = p125
		end
	})
end

t1.SeaEvent:AddButton({
	Name = "Remove Lighting Effect",
	Callback = function()
		game:GetService("Lighting").BaseAtmosphere:Destroy()
	end
})
t1.SeaEvent:AddToggle({
	Name = "Ship Speed Modifier",
	Default = false,
	Callback = function(p126)
		getgenv().SpeedBoat = p126
	end
})

do
	game:GetService("RunService").RenderStepped:Connect(function()
		if getgenv().SpeedBoat then
			local LocalPlayer = game:GetService("Players").LocalPlayer

			if LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.Sit then
					for _, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
						local VehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat")

						if VehicleSeat then
							VehicleSeat.MaxSpeed = SetSpeedBoat
						end
					end
				end
			end
		end
	end)
end

t1.SeaEvent:AddSlider({
	Name = "Ship Speed",
	Min = 0,
	Max = 1000,
	Increment = 1,
	Default = 300,
	Callback = function(p127)
		SetSpeedBoat = p127
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Press W",
	Default = false,
	Callback = function(p128)
		getgenv().AutoPressW = p128
	end
})
t1.SeaEvent:AddToggle({
	Name = "No Clip Ship",
	Default = false,
	Callback = function(p129)
		getgenv().NoClipShip = p129
	end
})
t1.SeaEvent:AddSection("Sea Event")
Q = t1.SeaEvent:AddDropdown({
	Name = "Select Boats",
	Options = ListSeaBoat,
	Callback = function(p130)
		_G.SelectedBoat = p130
	end
})
t1.SeaEvent:AddButton({
	Name = "Buy Boats",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
	end
})

do
	Q = t1.SeaEvent:AddDropdown({
		Name = "Select Sea Level",
		Options = ListSeaZone,
		Callback = function(p131)
			_G.DangerSc = p131
		end
	})
end

Q = t1.SeaEvent:AddToggle({
	Name = "Auto Sail Boat",
	Description = "",
	Default = false,
	Callback = function(p132)
		_G.SailBoats = p132
	end
})
t1.SeaEvent:AddSection("Sea Event Entity")
t1.SeaEvent:AddToggle({
	Name = "Auto Shark",
	Description = "",
	Default = false,
	Callback = function(p133)
		_G.Shark = p133
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Piranha",
	Description = "",
	Default = false,
	Callback = function(p134)
		_G.Piranha = p134
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Terror Shark",
	Description = "",
	Default = false,
	Callback = function(p135)
		_G.TerrorShark = p135
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Fish Crew Member",
	Description = "",
	Default = false,
	Callback = function(p136)
		_G.MobCrew = p136
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Haunted Crew Member",
	Description = "",
	Default = false,
	Callback = function(p137)
		_G.HCM = p137
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Attack PirateGrandBrigade",
	Description = "",
	Default = false,
	Callback = function(p138)
		_G.PGB = p138
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Attack Fish Boat",
	Description = "",
	Default = false,
	Callback = function(p139)
		_G.FishBoat = p139
	end
})

do
	t1.SeaEvent:AddToggle({
		Name = "Auto Attack Sea Beast",
		Description = "",
		Default = false,
		Callback = function(p140)
			_G.SeaBeast1 = p140
		end
	})
end

t1.SeaEvent:AddSection("Sea Event Crafting")

do
	t1.SeaEvent:AddButton({
		Name = "Craft SharkTooth",
		Description = "",
		Callback = function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
				"CraftItem",
				"Craft",
				"SharkTooth"
			}))
		end
	})
end

t1.SeaEvent:AddButton({
	Name = "Craft TerrorJaw",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"TerrorJaw"
		}))
	end
})
t1.SeaEvent:AddButton({
	Name = "Craft SharkAnchor",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"SharkAnchor"
		}))
	end
})
t1.SeaEvent:AddButton({
	Name = "Craft LeviathanCrown",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"LeviathanCrown"
		}))
	end
})

do
	t1.SeaEvent:AddButton({
		Name = "Craft LeviathanShield",
		Description = "",
		Callback = function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
				"CraftItem",
				"Craft",
				"LeviathanShield"
			}))
		end
	})
end

t1.SeaEvent:AddButton({
	Name = "Craft LeviathanBoat",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"LeviathanBoat"
		}))
	end
})
t1.SeaEvent:AddButton({
	Name = "Craft LegendaryScroll",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"LegendaryScroll"
		}))
	end
})
t1.SeaEvent:AddButton({
	Name = "Craft MythicalScroll",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"MythicalScroll"
		}))
	end
})
t1.SeaEvent:AddSection("Kitsune Event")

local v82 = t1.SeaEvent:AddParagraph("Kitsune Island Status", "")

spawn(function()
	while wait(0.2) do
		if not workspace.Map:FindFirstChild("KitsuneIsland") then
			if not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
				v82:SetDesc("Kitsune Island : False")

				continue
			end
		end

		v82:SetDesc("Kitsune Island : True")
	end
end)

do
	t1.SeaEvent:AddToggle({
		Name = "Auto Find Kitsune Island",
		Description = "",
		Default = false,
		Callback = function(p141)
			_G.AutofindKitIs = p141
		end
	})
end

t1.SeaEvent:AddToggle({
	Name = "Auto Teleport to Shrine Actived",
	Description = "",
	Default = false,
	Callback = function(p142)
		_G.tweenShrine = p142
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Collect Azure Ember",
	Description = "",
	Default = false,
	Callback = function(p143)
		_G.Collect_Ember = p143
	end
})

do
	t1.SeaEvent:AddToggle({
		Name = "Auto Trade Azure Ember",
		Description = "",
		Default = false,
		Callback = function(p144)
			_G.Trade_Ember = p144
		end
	})
end

t1.SeaEvent:AddButton({
	Name = "Trade Azure Ember",
	Description = "",
	Callback = function()
		replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
	end
})
t1.SeaEvent:AddButton({
	Name = "Talk with kitsune statue",
	Description = "",
	Callback = function()
		replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
	end
})
t1.SeaEvent:AddSection("Frozen Dimension")

local v83 = t1.SeaEvent:AddParagraph("FrozenDimension Status", "")

spawn(function()
	pcall(function()
		if wait(0.2) then
			repeat
				if workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
					v83:SetDesc("Frozen Dimension : True")
				else
					v83:SetDesc("Frozen Dimension : False")
				end
			until not wait(0.2)
		end
	end)
end)

local v84 = t1.SeaEvent:AddParagraph("Spy Status", "")

spawn(function()
	while wait(0.2) do
		pcall(function()
			local v85 = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")

			if v85 then
				v84:SetDesc("Spy Leviathan : " .. tostring(v85))

				if tonumber(v85) == 5 then
					v84:SetDesc("Spy Leviathan : Already Done!!")
				end
			end
		end)
	end
end)
t1.SeaEvent:AddButton({
	Name = "Buy Spy",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
	end
})

do
	t1.SeaEvent:AddToggle({
		Name = "Auto Teleport Frozen Dimension",
		Description = "",
		Default = false,
		Callback = function(p145)
			_G.FrozenTP = p145
		end
	})
end

t1.SeaEvent:AddToggle({
	Name = "Auto Drive To Hydra Island",
	Description = "",
	Default = false,
	Callback = function(p146)
		_G.SailBoat_Hydra = p146
	end
})
t1.SeaEvent:AddToggle({
	Name = "Auto Attack Leviathan",
	Description = "",
	Default = false,
	Callback = function(p147)
		_G.Leviathan1 = p147
	end
})
t1.Prehistoric:AddSection("Dojo")

do
	t1.Prehistoric:AddButton({
		Title = "Teleport To Dragon Dojo",
		Callback = function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, -334.96499633789062))
			_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))
		end
	})
end

DojoQ = t1.Prehistoric:AddToggle({
	Name = "Auto Dojo Trainer",
	Description = "",
	Default = false,
	Callback = function(p148)
		_G.Dojoo = p148
	end
})
BlazeEM = t1.Prehistoric:AddToggle({
	Name = "Auto Dragon Hunter",
	Description = "",
	Default = false,
	Callback = function(p149)
		_G.FarmBlazeEM = p149
	end
})
t1.Prehistoric:AddSection("Droco Trial")
Toggle = t1.Prehistoric:AddToggle({
	Name = "Tween To Upgrade Droco Trial",
	Description = "",
	Default = false,
	Callback = function(p150)
		_G.UPGDrago = p150
	end
})
Toggle = t1.Prehistoric:AddToggle({
	Name = "Auto Draco V1",
	Description = "",
	Default = false,
	Callback = function(p151)
		_G.DragoV1 = p151
	end
})

do
	fireflower = t1.Prehistoric:AddToggle({
		Name = "Auto Draco V2",
		Description = "",
		Default = false,
		Callback = function(p152)
			_G.AutoFireFlowers = p152
		end
	})
end

Toggle = t1.Prehistoric:AddToggle({
	Name = "Auto Draco V3",
	Description = "",
	Default = false,
	Callback = function(p153)
		_G.DragoV3 = p153
	end
})
Toggle = t1.Prehistoric:AddToggle({
	Name = "Auto Relic Draco Trial",
	Description = "",
	Default = false,
	Callback = function(p154)
		_G.Relic123 = p154
	end
})
Toggle = t1.Prehistoric:AddToggle({
	Name = "Auto Train Droco v4",
	Description = "",
	Default = false,
	Callback = function(p155)
		_G.TrainDrago = p155
	end
})
dragoTpVolcano = t1.Prehistoric:AddToggle({
	Name = "Tween to Droco Trials",
	Description = "",
	Default = false,
	Callback = function(p156)
		_G.TpDrago_Prehis = p156
	end
})
bdrago = t1.Prehistoric:AddToggle({
	Name = "Swap Drago Race",
	Description = "",
	Default = false,
	Callback = function(p157)
		_G.BuyDrago = p157
	end
})

do
	UpTalon = t1.Prehistoric:AddToggle({
		Name = "Upgrade Dragon Talon With Uzoth",
		Description = "",
		Default = false,
		Callback = function(p158)
			_G.DT_Uzoth = p158
		end
	})
end

t1.Prehistoric:AddSection("Volcano Crafting")

do
	t1.Prehistoric:AddButton({
		Name = "Craft Dragonheart",
		Description = "",
		Callback = function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
				"CraftItem",
				"Craft",
				"Dragonheart"
			}))
		end
	})
end

t1.Prehistoric:AddButton({
	Name = "Craft Dragonstorm",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"Dragonstorm"
		}))
	end
})
t1.Prehistoric:AddButton({
	Name = "Craft Dino Hood",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"DinoHood"
		}))
	end
})
t1.Prehistoric:AddButton({
	Name = "Craft T-Rex Skull",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"TRexSkull"
		}))
	end
})
t1.Prehistoric:AddSection("Prehistoric Island")

do
	local v86 = t1.Prehistoric:AddParagraph("Prehistoric Island Status", "")

	spawn(function()
		while wait(0.2) do
			if not workspace.Map:FindFirstChild("PrehistoricIsland") then
				if not workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
					v86:SetDesc("Prehistoric Island : False")

					continue
				end
			end

			v86:SetDesc("Prehistoric Island : True")
		end
	end)
end

t1.Prehistoric:AddButton({
	Name = "Craft Volcanic Magnet",
	Callback = function()
		game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]:InvokeServer("PossibleHardcode", "Volcanic Magnet")
	end
})
t1.Prehistoric:AddToggle({
	Name = "Craft Volcanic Magnet",
	Default = false,
	Callback = function(p159)
		getgenv().AutoCraftVolcanic = p159
	end
})
t1.Prehistoric:AddToggle({
	Name = "Auto Find Prehistoric Island",
	Description = "",
	Default = false,
	Callback = function(p160)
		_G.Prehis_Find = p160
		PrehisUser.Find = p160
	end
})
t1.Prehistoric:AddToggle({
	Name = "Auto Start Volcano Event",
	Default = false,
	Callback = function(p161)
		_G.AutoStartPrehistoric = p161
	end
})

do
	t1.Prehistoric:AddToggle({
		Name = "Auto Patch Volcano Event",
		Description = "",
		Default = false,
		Callback = function(p162)
			_G.Prehis_Skills = p162
			PrehisUser.Skills = p162
		end
	})
end

Kaura = t1.Prehistoric:AddToggle({
	Name = "Kill Aura",
	Description = "",
	Default = false,
	Callback = function(p163)
		_G.KillAuraFull = p163
	end
})

do
	Vocan = t1.Prehistoric:AddToggle({
		Name = "Auto Collect Dino Bones",
		Description = "",
		Default = false,
		Callback = function(p164)
			_G.Prehis_DB = p164
		end
	})
end

Vocan = t1.Prehistoric:AddToggle({
	Name = "Auto Collect Dragon Eggs",
	Description = "",
	Default = false,
	Callback = function(p165)
		_G.Prehis_DE = p165
		PrehisUser.DE = p165
	end
})
Toggle = t1.Prehistoric:AddToggle({
	Name = "Auto Reset When Complete Volcano",
	Description = "",
	Default = false,
	Callback = function(p166)
		_G.ResetPH = p166
	end
})
t1.Race:AddSection("Mirage Island")

do
	local v87 = t1.Race:AddParagraph("FullMoon Status", "")
	local v88 = t1.Race:AddParagraph("Mirage Island Status", "")

	spawn(function()
		while wait(0.2) do
			if not workspace.Map:FindFirstChild("MysticIsland") then
				if not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
					v88:SetDesc("Mirage Island : False")

					continue
				end
			end

			v88:SetDesc("Mirage Island : True")
		end
	end)
	spawn(function()
		while wait(0.2) do
			pcall(function()
				local v89 = Getmoon()

				if v89 == "http://www.roblox.com/asset/?id=9709135895" then
					v87:SetDesc("Moon : 0 / 8")
				elseif v89 == "http://www.roblox.com/asset/?id=9709139597" then
					v87:SetDesc("Moon : 1 / 8")
				elseif v89 == "http://www.roblox.com/asset/?id=9709143733" then
					v87:SetDesc("Moon : 2 / 8")
				elseif v89 == "http://www.roblox.com/asset/?id=9709149052" then
					v87:SetDesc("Moon : 3 / 8 [ Next Night ]")
				elseif v89 == "http://www.roblox.com/asset/?id=9709149431" then
					v87:SetDesc("Moon : 4 / 8 [ Full Moon ]")
				elseif v89 == "http://www.roblox.com/asset/?id=9709149680" then
					v87:SetDesc("Moon : 5 / 8 [ Last Night ]")
				elseif v89 == "http://www.roblox.com/asset/?id=9709150086" then
					v87:SetDesc("Moon : 6 / 8")
				elseif v89 == "http://www.roblox.com/asset/?id=9709150401" then
					v87:SetDesc("Moon : 7 / 8")
				end
			end)
		end
	end)
end

t1.Race:AddToggle({
	Name = "Auto Find Mirage Island",
	Description = "",
	Default = false,
	Callback = function(p167)
		_G.FindMirage = p167
	end
})

do
	t1.Race:AddToggle({
		Name = "Esp Mirage Island",
		Description = "",
		Value = false,
		Callback = function(p168)
			MirageIslandESP = p168

			if MirageIslandESP then
				task.spawn(function()
					while MirageIslandESP do
						if UpdateIslandMirageESP then
							UpdateIslandMirageESP()
						end

						task.wait(1)
					end
				end)
			elseif UpdateIslandMirageESP then
				UpdateIslandMirageESP()
			end
		end
	})
end

t1.Race:AddToggle({
	Name = "Auto Tween To Mirage Island",
	Description = "",
	Default = false,
	Callback = function(p169)
		_G.AutoMysticIsland = p169
	end
})

do
	t1.Race:AddToggle({
		Name = "Auto Tween To Highest Point",
		Description = "",
		Default = false,
		Callback = function(p170)
			_G.HighestMirage = p170
		end
	})
end

do
	t1.Race:AddToggle({
		Name = "Auto Collect Gear",
		Description = "",
		Default = false,
		Callback = function(p171)
			_G.TPGEAR = p171
		end
	})
end

t1.Race:AddToggle({
	Name = "Change Transparency can see",
	Description = "",
	Default = false,
	Callback = function(p172)
		_G.can = p172
	end
})
t1.Race:AddToggle({
	Name = "Auto Tween Advanced Fruit Dealer",
	Description = "",
	Default = false,
	Callback = function(p173)
		_G.Addealer = p173
	end
})
t1.Race:AddToggle({
	Name = "Auto Collect Mirage Chest",
	Description = "",
	Default = false,
	Callback = function(p174)
		_G.FarmChestM = p174
	end
})
t1.Race:AddToggle({
	Name = "Auto Look At Moon",
	Description = "",
	Default = false,
	Callback = function(p175)
		LookM = p175
	end
})

do
	t1.Race:AddToggle({
		Name = "Look Moon + Auto V3",
		Description = "",
		Default = false,
		Callback = function(p176)
			LookMV3 = p176
		end
	})
end

do
	t1.Race:AddButton({
		Name = "Talk With Stone",
		Description = "",
		Callback = function()
			replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
			replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
			replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
			replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
		end
	})
end

t1.Race:AddSection("Races V2 And V3")
RaceMink = t1.Race:AddToggle({
	Name = "Auto Upgrade Mink",
	Description = "",
	Default = false,
	Callback = function(p177)
		_G.Auto_Mink = p177
	end
})

do
	RaceHuman = t1.Race:AddToggle({
		Name = "Auto Upgrade Human",
		Description = "",
		Default = false,
		Callback = function(p178)
			_G.Auto_Human = p178
		end
	})
end

do
	RaceSky = t1.Race:AddToggle({
		Name = "Auto Upgrade Angel",
		Description = "",
		Default = false,
		Callback = function(p179)
			_G.Auto_Skypiea = p179
		end
	})
end

do
	RaceFish = t1.Race:AddToggle({
		Name = "Auto Upgrade FishMan",
		Description = "",
		Default = false,
		Callback = function(p180)
			_G.Auto_Fish = p180
		end
	})
end

t1.Race:AddSection("Trial Race V4")

local v90 = t1.Race:AddParagraph("Tiers V4 Status", "")

spawn(function()
	pcall(function()
		while wait(0.2) do
			v90:SetDesc("Tiers - V4 : " .. " " .. plr.Data.Race.C.Value)
		end
	end)
end)
PullLv = t1.Race:AddToggle({
	Name = "Auto Pull Lever",
	Description = "",
	Default = false,
	Callback = function(p181)
		_G.Lver = p181
	end
})
Train = t1.Race:AddToggle({
	Name = "Auto Train V4",
	Description = "",
	Default = false,
	Callback = function(p182)
		_G.AcientOne = p182
	end
})

do
	t1.Race:AddButton({
		Name = "Teleport to Temple of Time",
		Description = "",
		Callback = function()
			local LocalPlayer = game:GetService("Players").LocalPlayer
			local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
			end

			if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
				local MapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

				if MapStash then
					if MapStash:FindFirstChild("Temple of Time") then
						MapStash["Temple of Time"].Parent = workspace.Map
					end
				end
			end
		end
	})
end

t1.Race:AddButton({
	Name = "Teleport to Ancient One",
	Description = "",
	Callback = function()
		local LocalPlayer = game:GetService("Players").LocalPlayer
		local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart then
			HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		end

		if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
			local MapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

			if MapStash and MapStash:FindFirstChild("Temple of Time") then
				MapStash["Temple of Time"].Parent = workspace.Map
			end
		end

		task.wait(2)
		tween(CFrame.new(28981.552734375, 14888.4267578125, -120.245849609375))
	end
})
t1.Race:AddButton({
	Name = "Teleport to Ancient Clock",
	Description = "",
	Callback = function()
		local LocalPlayer = game:GetService("Players").LocalPlayer
		local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local cFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		local cFrame2 = CFrame.new(29549, 15069, -88)

		if HumanoidRootPart then
			HumanoidRootPart.CFrame = cFrame
		end

		task.delay(2, function()
			_tp(cFrame2)
		end)

		if not workspace.Map:FindFirstChild("Temple of Time") and World3 then
			local MapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

			if MapStash and MapStash:FindFirstChild("Temple of Time") then
				MapStash["Temple of Time"].Parent = workspace.Map
			end
		end
	end
})
Doors = t1.Race:AddToggle({
	Name = "Auto Teleport to Race Doors",
	Description = "",
	Default = false,
	Callback = function(p183)
		_G.TPDoor = p183
	end
})
Trials = t1.Race:AddToggle({
	Name = "Auto Complete Trial Race",
	Description = "",
	Default = false,
	Callback = function(p184)
		_G.Complete_Trials = p184
	end
})

do
	AutoKill = t1.Race:AddToggle({
		Name = "Auto Kill Player After Trial",
		Description = "",
		Default = false,
		Callback = function(p185)
			_G.Defeating = p185
		end
	})
end

t1.Esp:AddSection("Stats")
StatusSelect = t1.Esp:AddSlider({
	Name = "Stats Value",
	Description = "",
	Default = 10,
	Min = 0,
	Max = 1000,
	Rounding = 1,
	Callback = function(p186)
		pSats = p186
	end
})
StatsUpg = t1.Esp:AddToggle({
	Name = "Auto Melee",
	Description = "",
	Default = false,
	Callback = function(p187)
		_G.Auto_Melee = p187
	end
})
StatsUpg = t1.Esp:AddToggle({
	Name = "Auto Swords",
	Description = "",
	Default = false,
	Callback = function(p188)
		_G.Auto_Sword = p188
	end
})
StatsUpg = t1.Esp:AddToggle({
	Name = "Auto Gun",
	Description = "",
	Default = false,
	Callback = function(p189)
		_G.Auto_Gun = p189
	end
})
StatsUpg = t1.Esp:AddToggle({
	Name = "Auto Blox Fruit",
	Description = "",
	Default = false,
	Callback = function(p190)
		_G.Auto_DevilFruit = p190
	end
})
StatsUpg = t1.Esp:AddToggle({
	Name = "Auto Defense",
	Description = "",
	Default = false,
	Callback = function(p191)
		_G.Auto_Defense = p191
	end
})
t1.Esp:AddSection("Esp")
t1.Esp:AddToggle({
	Name = "Esp Berry",
	Description = "",
	Default = false,
	Callback = function(p192)
		BerryEsp = p192

		if p192 then
			task.spawn(function()
				while BerryEsp do
					berriesEsp()
					task.wait()
				end
			end)
		else
			for _, child in ipairs(workspace:GetChildren()) do
				if child:IsA("Part") then
					if child.Name:match("BerryEspPart_.*") then
						child:Destroy()
					end
				end
			end
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Player",
	Description = "",
	Default = false,
	Callback = function(p193)
		PlayerEsp = p193

		if p193 then
			task.spawn(function()
				while PlayerEsp do
					EspPly()
					task.wait()
				end
			end)
		else
			local next_ = next
			local children, v106 = game.Players:GetChildren()

			for _, v in next_, children, v106 do
				pcall(function()
					if not isnil(v.Character) then
						if not isnil(v.Character.Head) then
							if v.Character.Head:FindFirstChild("NameEsp" .. Number) then
								v.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
							end
						end
					end
				end)
			end
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Chest",
	Description = "",
	Default = false,
	Callback = function(p194)
		ChestESP = p194

		if p194 then
			task.spawn(function()
				while ChestESP do
					ChestEsp()
					task.wait()
				end
			end)
		else
			for _, v in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
				local ChestEspAttachment = v:FindFirstChild("ChestEspAttachment")

				if ChestEspAttachment then
					ChestEspAttachment:Destroy()
				end
			end
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Fruit",
	Description = "",
	Default = false,
	Callback = function(p195)
		DevilFruitESP = p195

		if p195 then
			local function v112()
				while DevilFruitESP do
					DevEsp()
					task.wait()
				end
			end

			task.spawn(v112)
		else
			local next_ = next
			local children, v115 = workspace:GetChildren()

			for _, v in next_, children, v115 do
				pcall(function()
					if v:FindFirstChild("Handle") then
						if not v.Handle:FindFirstChild("NameEsp" .. Number) then
							return
						end

						v.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
					end
				end)
			end
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Island",
	Description = "",
	Default = false,
	Callback = function(p196)
		IslandESP = p196

		if p196 then
			task.spawn(function()
				while IslandESP do
					LocationEsp()
					task.wait()
				end
			end)
		else
			local next_ = next
			local children, v120 = workspace._WorldOrigin.Locations:GetChildren()

			for _, v in next_, children, v120 do
				pcall(function()
					if v:FindFirstChild("NameEsp") then
						v:FindFirstChild("NameEsp"):Destroy()
					end
				end)
			end
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Flower",
	Description = "",
	Default = false,
	Callback = function(p197)
		FlowerESP = p197

		if p197 then
			task.spawn(function()
				while FlowerESP do
					flowerEsp()
					task.wait()
				end
			end)
		else
			for _, child in pairs(workspace:GetChildren()) do
				pcall(function()
					if (child.Name == "Flower2" or child.Name == "Flower1") and child:FindFirstChild("NameEsp" .. Number) then
						child:FindFirstChild("NameEsp" .. Number):Destroy()
					end
				end)
			end
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Legendary Sword",
	Description = "",
	Default = false,
	Callback = function(p198)
		LegenS = p198

		if p198 then
			task.spawn(function()
				while LegenS do
					LegenSword()
					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Lgd") then
			workspace:FindFirstChild("Lgd"):Destroy()
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Haki Color",
	Description = "",
	Default = false,
	Callback = function(p199)
		ColorEsp = p199

		if p199 then
			task.spawn(function()
				while ColorEsp do
					HakiClorEsp()
					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Gay") then
			workspace:FindFirstChild("Gay"):Destroy()
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Gear",
	Description = "",
	Default = false,
	Callback = function(p200)
		ESPGear = p200

		if p200 then
			task.spawn(function()
				while ESPGear do
					gearEsp()
					task.wait()
				end
			end)
		else
			local MysticIsland = workspace.Map:FindFirstChild("MysticIsland")
			local pairs_ = pairs
			local descendants = MysticIsland and MysticIsland:GetDescendants() or {}

			for _, descendant in pairs_(descendants) do
				pcall(function()
					if descendant:FindFirstChild("NameEsp") then
						descendant:FindFirstChild("NameEsp"):Destroy()
					end
				end)
			end
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Sea Event Island",
	Description = "",
	Default = false,
	Callback = function(p201)
		EspEventIsland = p201

		if p201 then
			task.spawn(function()
				while EspEventIsland do
					EventIslandEsp()
					task.wait()
				end
			end)
		else
			for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
				pcall(function()
					if child:FindFirstChild("NameEsp") then
						child:FindFirstChild("NameEsp"):Destroy()
					end
				end)
			end
		end
	end
})
t1.Esp:AddToggle({
	Name = "Esp Advanced Dealer",
	Description = "",
	Default = false,
	Callback = function(p202)
		advanEsp = p202

		if p202 then
			task.spawn(function()
				while advanEsp do
					AdvanFruitEsp()
					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Adv") then
			workspace:FindFirstChild("Adv"):Destroy()
		end
	end
})
t1.Raids:AddSection("Fruit")

do
	local v132 = t1.Raids:AddParagraph("Stock Fruit", "Loading...")

	task.spawn(function()
		if task.wait(60) then
			repeat
				pcall(function()
					v132:SetDesc(getFruitStock())
				end)
			until not task.wait(60)
		end
	end)
	pcall(function()
		v132:SetDesc(getFruitStock())
	end)
end

RandomFF = t1.Raids:AddToggle({
	Name = "Auto Random Fruit",
	Description = "",
	Default = false,
	Callback = function(p203)
		_G.Random_Auto = p203
		_G.RandomFruitCooldown = nil
	end
})
DropF = t1.Raids:AddToggle({
	Name = "Auto Drop Fruit",
	Description = "",
	Default = false,
	Callback = function(p204)
		_G.DropFruit = p204
	end
})
StoredF = t1.Raids:AddToggle({
	Name = "Auto Store Fruit",
	Description = "",
	Default = false,
	Callback = function(p205)
		_G.StoreF = p205
	end
})

do
	TwF = t1.Raids:AddToggle({
		Name = "Auto Tween to Fruit",
		Description = "",
		Default = false,
		Callback = function(p206)
			_G.TwFruits = p206
		end
	})
end

BringF = t1.Raids:AddToggle({
	Name = "Auto Collect Fruit",
	Description = "",
	Default = false,
	Callback = function(p207)
		_G.InstanceF = p207
	end
})
t1.Raids:AddDropdown({
	Name = "Select Fruit Shop",
	Options = {
		"Rocket-Rocket",
		"Spin-Spin",
		"Blade-Blade",
		"Spring-Spring",
		"Bomb-Bomb",
		"Smoke-Smoke",
		"Spike-Spike",
		"Flame-Flame",
		"Ice-Ice",
		"Sand-Sand",
		"Dark-Dark",
		"Eagle-Eagle",
		"Diamond-Diamond",
		"Light-Light",
		"Rubber-Rubber",
		"Ghost-Ghost",
		"Magma-Magma",
		"Quake-Quake",
		"Buddha-Buddha",
		"Love-Love",
		"Creation-Creation",
		"Spider-Spider",
		"Sound-Sound",
		"Phoenix-Phoenix",
		"Portal-Portal",
		"Lightning-Lightning",
		"Pain-Pain",
		"Blizzard-Blizzard",
		"Gravity-Gravity",
		"T-Rex-T-Rex",
		"Mammoth-Mammoth",
		"Dough-Dough",
		"Shadow-Shadow",
		"Venom-Venom",
		"Gas-Gas",
		"Control-Control",
		"Spirit-Spirit",
		"Leopard-Leopard",
		"Yeti-Yeti",
		"Kitsune-Kitsune",
		"Dragon-Dragon"
	},
	Callback = function(p208)
		getgenv().SelectFruit = p208
	end
})
t1.Raids:AddToggle({
	Name = "Auto Buy Fruit Shop",
	Default = false,
	Callback = function(p209)
		getgenv().AutoBuyFruitSniper = p209
	end
})
t1.Raids:AddSection("Raid")
DungeonTables = {
	"Flame",
	"Ice",
	"Quake",
	"Light",
	"Dark",
	"String",
	"Rumble",
	"Magma",
	"Human: Buddha",
	"Sand",
	"Bird: Phoenix",
	"Dough"
}
Q = t1.Raids:AddDropdown({
	Name = "Select Chip",
	Description = "",
	Options = DungeonTables,
	Callback = function(p210)
		_G.SelectChip = p210
	end
})

do
	Q = t1.Raids:AddToggle({
		Name = "Auto Select Raid Chip",
		Description = "",
		Default = false,
		Callback = function(p211)
			_G.AutoSelectDungeon = p211
		end
	})
end

do
	t1.Raids:AddToggle({
		Name = "Get Fruit In Inventory Below 1M",
		Default = false,
		Callback = function(p212)
			getgenv().AutoGetFruit = p212
		end
	})
end

AutoChipBeli = t1.Raids:AddToggle({
	Name = "Auto Buy Chip",
	Description = "",
	Default = false,
	Callback = function(p213)
		_G.AutoChipBeli = p213
	end
})
AutoChipFruit = t1.Raids:AddToggle({
	Name = "Auto Buy Chip Fruit",
	Description = "",
	Default = false,
	Callback = function(p214)
		_G.AutoChipFruit = p214
	end
})
StartR = t1.Raids:AddToggle({
	Name = "Auto Start Raid",
	Description = "",
	Default = false,
	Callback = function(p215)
		_G.Auto_StartRaid = p215
	end
})

do
	Raiding = t1.Raids:AddToggle({
		Name = "Auto Raid + Next Island",
		Description = "",
		Default = false,
		Callback = function(p216)
			_G.Raiding = p216
		end
	})
end

KillAuraRaid = t1.Raids:AddToggle({
	Name = "Kill Aura (Island 4 & 5)",
	Description = "",
	Default = false,
	Callback = function(p217)
		_G.KillAuraRaid = p217
	end
})

do
	t1.Raids:AddToggle({
		Name = "Auto Awakening",
		Description = "",
		Default = false,
		Callback = function(p218)
			_G.Auto_Awakener = p218
		end
	})
end

t1.Raids:AddToggle({
	Name = "Teleport To Lab",
	Default = false,
	Callback = function(p219)
		_G.TpLab = p219

		while _G.TpLab do
			wait()

			if _G.TpLab then
				if World2 and _G.TpLab then
					_tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
				elseif World3 and _G.TpLab then
					_tp(CFrame.new(-5046, 314, -2960))
				end
			end
		end
	end
})
t1.Raids:AddSection("Law")
t1.Raids:AddButton({
	Name = "Buy Chip Law",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
	end
})
t1.Raids:AddButton({
	Name = "Start Law",
	Description = "",
	Callback = function()
		fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
	end
})
t1.Raids:AddToggle({
	Name = "Auto Buy Microchip Law",
	Description = "",
	Default = false,
	Callback = function(p220)
		getgenv().AutoBuyMicrochipLaw = p220
	end
})

do
	t1.Raids:AddToggle({
		Name = "Auto Start Law",
		Description = "",
		Default = false,
		Callback = function(p221)
			getgenv().AutoStartLawRaids = p221
		end
	})
end

t1.Raids:AddToggle({
	Name = "Auto Kill Law",
	Description = "",
	Default = false,
	Callback = function(p222)
		_G.AutoLawKak = p222
	end
})
t1.Raids:AddSection("Dungeon")
t1.Raids:AddToggle({
	Name = "Auto Dungeon",
	Description = "",
	Default = false,
	Callback = function(p223)
		_G.AutoFarmDungeon = p223
	end
})

do
	t1.Raids:AddToggle({
		Name = "TP Exit (1)",
		Default = false,
		Callback = function(p224)
			_G.TPFloor1 = p224
		end
	})
end

do
	t1.Raids:AddToggle({
		Name = "TP Exit (2)",
		Default = false,
		Callback = function(p225)
			_G.TPFloor2 = p225
		end
	})
end

t1.Raids:AddToggle({
	Name = "TP Exit (3)",
	Default = false,
	Callback = function(p226)
		_G.TPFloor3 = p226
	end
})
t1.Raids:AddToggle({
	Name = "TP Exit (4)",
	Default = false,
	Callback = function(p227)
		_G.TPFloor4 = p227
	end
})
t1.Combat:AddSection("Combat")

do
	local v133 = t1.Combat:AddParagraph("All Players On Server", "")

	spawn(function()
		while wait(Sec) do
			pcall(function()
				local v134 = #game:GetService("Players"):GetPlayers()

				if v134 == 12 then
					v133:SetDesc("All Players : " .. v134 .. " / 12 [Max]")
				else
					v133:SetDesc("All Players : " .. v134 .. " / 12")
				end
			end)
		end
	end)
end

do
	local v135 = t1.Combat:AddParagraph("Aimbot Status", "")

	Checking_AimStatus = function()
		if _G.AimCam then
			return "Aimbot Camera"
		end

		if _G.AimbotGun then
			return "Aimbot Guns"
		end

		return ""
	end
	spawn(function()
		if wait(0.2) then
			repeat
				pcall(function()
					if not _G.AimMethod then
						v135:SetDesc("Aimbot - Skills : False")
					elseif _G.AimCam or _G.AimbotGun then
						v135:SetDesc("Aimbot - " .. Checking_AimStatus() .. " : True")
					else
						v135:SetDesc("Aimbot - Skills : True")
					end
				end)
			until not wait(0.2)
		end
	end)
end

t1.Combat:AddDropdown({
	Name = "Select Players",
	Description = "",
	Options = PlrList,
	Callback = function(p228)
		_G.PlayersList = p228
	end
})
t1.Combat:AddToggle({
	Name = "Teleport To Select Players",
	Description = "",
	Default = false,
	Callback = function(p229)
		_G.TpPly = p229
	end
})
t1.Combat:AddToggle({
	Name = "Spectate Select Players",
	Description = "",
	Default = false,
	Callback = function(p230)
		SpectatePlys = p230
	end
})
t1.Combat:AddDropdown({
	Name = "Select Aim Method",
	Description = "",
	Options = {
		"Aim Player",
		"Nearest Aim"
	},
	Callback = function(p231)
		ABmethod = p231
	end
})
t1.Combat:AddToggle({
	Name = "Aimbot Method Skills",
	Description = "",
	Default = false,
	Callback = function(p232)
		_G.AimMethod = p232
	end
})

do
	t1.Combat:AddToggle({
		Name = "Aimbot Camera Closet Players",
		Description = "",
		Default = false,
		Callback = function(p233)
			_G.AimCam = p233
		end
	})
end

t1.Combat:AddSection("Quest Player")
t1.Combat:AddButton({
	Name = "Get player quest",
	Description = "",
	Callback = function()
		pcall(function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
		end)
	end
})
t1.Combat:AddToggle({
	Name = "Auto Get Player Quest",
	Description = "",
	Default = false,
	Callback = function(p234)
		_G.AutoReceivePlayerQuest = p234
	end
})
t1.Combat:AddToggle({
	Name = "Auto Kill Player Quest",
	Default = false,
	Callback = function(p235)
		_G.AutoPlayerHunter = p235

		if not p235 then
			Useskill = false
		end
	end
})
t1.Combat:AddToggle({
	Name = "Auto Enable PvP",
	Description = "",
	Default = false,
	Callback = function(p236)
		_G.AutoPvP = p236
	end
})
t1.Combat:AddToggle({
	Name = "Auto Safe Mode",
	Default = false,
	Callback = function(p237)
		_G.SafeMode = p237
	end
})
t1.Combat:AddSection("Local Player Setting")
t1.Combat:AddToggle({
	Name = "Enable Fly",
	Default = false,
	Callback = function(p238)
		toggleFly(p238)
	end
})
t1.Combat:AddSlider({
	Name = "Speed Fly Mode",
	Min = 10,
	Max = 200,
	Default = 50,
	Callback = function(p239)
		updateFlySpeed(p239)
	end
})
t1.Combat:AddToggle({
	Name = "Dash No Cooldown",
	Default = false,
	Callback = function(p240)
		getgenv().DodgeNoCD = p240
	end
})

do
	t1.Combat:AddToggle({
		Name = "Instance Mink V3 [ INF ]",
		Description = "",
		Default = false,
		Callback = function(p241)
			InfAblities = p241
		end
	})
end

t1.Combat:AddToggle({
	Name = "Instance Energy [ INF ]",
	Description = "",
	Default = false,
	Callback = function(p242)
		infEnergy = p242

		if p242 then
			getInfinity_Ability("Energy", infEnergy)
		end
	end
})
t1.Combat:AddToggle({
	Name = "Instance Soru [ INF ]",
	Description = "",
	Default = false,
	Callback = function(p243)
		_G.InfSoru = p243

		if p243 then
			getInfinity_Ability("Soru", _G.InfSoru)
		end
	end
})
t1.Combat:AddToggle({
	Name = "Instance Observation Range [ INF ]",
	Description = "",
	Default = false,
	Callback = function(p244)
		_G.InfiniteObRange = p244

		if p244 then
			getInfinity_Ability("Observation", _G.InfiniteObRange)
		end
	end
})
t1.Combat:AddToggle({
	Name = "Ignore Same Teams",
	Description = "",
	Default = false,
	Callback = function(p245)
		_G.NoAimTeam = p245
	end
})
t1.Combat:AddToggle({
	Name = "Accept Allies",
	Description = "",
	Default = false,
	Callback = function(p246)
		_G.AcceptAlly = p246
	end
})
t1.Travel:AddSection("Sea")
t1.Travel:AddButton({
	Name = "Travel Sea 1",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("TravelMain")
	end
})
t1.Travel:AddButton({
	Name = "Travel Sea 2",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
	end
})

do
	t1.Travel:AddButton({
		Name = "Travel Sea 3",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("TravelZou")
		end
	})
end

t1.Travel:AddSection("Island")
Location = {}

for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
	table.insert(Location, child.Name)
end

Travelllll = t1.Travel:AddDropdown({
	Name = "Select Island",
	Description = "",
	Options = Location,
	Callback = function(p247)
		_G.Island = p247
	end
})
GoIsland = t1.Travel:AddToggle({
	Name = "Auto Teleport",
	Description = "",
	Default = false,
	Callback = function(p248)
		_G.Teleport = p248

		if p248 then
			for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
				if child.Name == _G.Island then
					while true do
						wait()
						_tp(child.CFrame * CFrame.new(0, 30, 0))

						if not _G.Teleport then
							break
						elseif Root.CFrame == child.CFrame then
							break
						end
					end
				end
			end
		end
	end
})
t1.Travel:AddSection("Portal")

if World1 then
	Location_Portal = {
		"Sky",
		"UnderWater"
	}
elseif World2 then
	Location_Portal = {
		"SwanRoom",
		"Cursed Ship"
	}
elseif World3 then
	Location_Portal = {
		"Castle On The Sea",
		"Mansion Cafe",
		"Hydra Teleport",
		"Canvendish Room",
		"Temple of Time"
	}
end

PortalTP = t1.Travel:AddDropdown({
	Name = "Select Portal",
	Options = Location_Portal,
	Callback = function(p249)
		_G.Island_PT = p249
	end
})
t1.Travel:AddButton({
	Name = "Teleport Portal",
	Description = "",
	Callback = function()
		if _G.Island_PT == "Sky" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894, 5547, -380))
		elseif _G.Island_PT == "UnderWater" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
		elseif _G.Island_PT == "SwanRoom" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(2285, 15, 905))
		elseif _G.Island_PT == "Cursed Ship" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
		elseif _G.Island_PT == "Castle On The Sea" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
		elseif _G.Island_PT == "Mansion Cafe" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
		elseif _G.Island_PT == "Hydra Teleport" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
		elseif _G.Island_PT == "Canvendish Room" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
		elseif _G.Island_PT == "Temple of Time" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741, -0.469690144, -2.85620132e-08, -0.882831335, -3.23509219e-08, 1, -1.51411736e-08, 0.882831335, 2.14487486e-08, -0.469690144))
		end
	end
})
t1.Travel:AddSection("NPC")

for _, child in pairs(replicated.NPCs:GetChildren()) do
	table.insert(NPCList, child.Name)
end

NPCsPos = t1.Travel:AddDropdown({
	Name = "Select NPC",
	Options = NPCList,
	Callback = function(p250)
		NPClist = p250
	end
})
GoNPCs = t1.Travel:AddToggle({
	Name = "Tween to NPC",
	Description = "",
	Default = false,
	Callback = function(p251)
		_G.TPNpc = p251
	end
})
t1.Shop:AddSection("Shop")

do
	t1.Shop:AddButton({
		Name = "Buy Buso",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
		end
	})
end

t1.Shop:AddButton({
	Name = "Buy Geppo",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
	end
})
t1.Shop:AddButton({
	Name = "Buy Soru",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
	end
})
t1.Shop:AddButton({
	Name = "Buy Ken",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
	end
})
t1.Shop:AddSection("Fighting Style")
t1.Shop:AddButton({
	Name = "Buy Black Leg",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
	end
})
t1.Shop:AddButton({
	Name = "Buy Electro",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyElectro")
	end
})
t1.Shop:AddButton({
	Name = "Buy Fishman Karate",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
	end
})

do
	t1.Shop:AddButton({
		Name = "Buy DragonClaw",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
		end
	})
end

t1.Shop:AddButton({
	Name = "Buy Superhuman",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
	end
})
t1.Shop:AddButton({
	Name = "Buy Death Step",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
	end
})
t1.Shop:AddButton({
	Name = "Buy Sharkman Karate",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
	end
})
t1.Shop:AddButton({
	Name = "Buy ElectricClaw",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
	end
})
t1.Shop:AddButton({
	Name = "Buy DragonTalon",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
	end
})
t1.Shop:AddButton({
	Name = "Buy Godhuman",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
	end
})
t1.Shop:AddButton({
	Name = "Buy SanguineArt",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
	end
})
t1.Shop:AddSection("Accessories")
t1.Shop:AddButton({
	Name = "Buy Tomoe Ring",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
	end
})
t1.Shop:AddButton({
	Name = "Buy Black Cape",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
	end
})
t1.Shop:AddButton({
	Name = "Buy Swordsman Hat",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
	end
})

do
	t1.Shop:AddButton({
		Name = "Buy Bizarre Rifle",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
		end
	})
end

do
	t1.Shop:AddButton({
		Name = "Buy Ghoul Mask",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
		end
	})
end

t1.Shop:AddSection("Weapon")
t1.Shop:AddButton({
	Name = "Buy Cutlass",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
	end
})
t1.Shop:AddButton({
	Name = "Buy Katana",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
	end
})

do
	t1.Shop:AddButton({
		Name = "Buy Iron Mace",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
		end
	})
end

t1.Shop:AddButton({
	Name = "Buy Duel Katana",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
	end
})

do
	t1.Shop:AddButton({
		Name = "Buy Triple Katana",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
		end
	})
end

t1.Shop:AddButton({
	Name = "Buy Pipe",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
	end
})

do
	t1.Shop:AddButton({
		Name = "Buy Dual-Headed Blade",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
		end
	})
end

t1.Shop:AddButton({
	Name = "Buy Bisento",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
	end
})

do
	t1.Shop:AddButton({
		Name = "Buy Soul Cane",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
		end
	})
end

do
	t1.Shop:AddButton({
		Name = "Buy Slingshot",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
		end
	})
end

t1.Shop:AddButton({
	Name = "Buy Musket",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
	end
})
t1.Shop:AddButton({
	Name = "Buy Dual Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
	end
})
t1.Shop:AddButton({
	Name = "Buy Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
	end
})
t1.Shop:AddButton({
	Name = "Buy Refined Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
	end
})
t1.Shop:AddButton({
	Name = "Buy Cannon",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
	end
})

do
	t1.Shop:AddButton({
		Name = "Buy Kabucha",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
		end
	})
end

t1.Shop:AddSection("Fragment")
t1.Shop:AddButton({
	Name = "Buy Refund Stats",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
	end
})
t1.Shop:AddButton({
	Name = "Buy Reroll Race",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
	end
})
t1.Shop:AddButton({
	Name = "Buy Ghoul Race",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
	end
})
t1.Shop:AddButton({
	Name = "Buy Cyborg Race (2.5k)",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
	end
})
t1.Shop:AddButton({
	Name = "Buy Draco Race",
	Callback = function()
		_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))

		local vector3 = Vector3.new(5814.42724609375, 1208.3267822265625, 884.57855224609375)
		local Character = player.Character or player.CharacterAdded:Wait()

		repeat
			wait()
		until (Character.HumanoidRootPart.Position - vector3).Magnitude < 1

		game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({ {
			NPC = "Dragon Wizard",
			Command = "DragonRace"
		} }))
	end
})
t1.Misc:AddSection("Server")
t1.Misc:AddButton({
	Name = "Redeem All Codes",
	Description = "",
	Callback = function()
		local t6 = {
			"LIGHTNINGABUSE",
			"1LOSTADMIN",
			"ADMINFIGHT",
			"GIFTING_HOURS",
			"NOMOREHACK",
			"BANEXPLOIT",
			"WildDares",
			"BossBuild",
			"GetPranked",
			"EARN_FRUITS",
			"SUB2GAMERROBOT_RESET1",
			"KITT_RESET",
			"Bignews",
			"CHANDLER",
			"Fudd10",
			"fudd10_v2",
			"Sub2UncleKizaru",
			"FIGHT4FRUIT",
			"kittgaming",
			"TRIPLEABUSE",
			"Sub2CaptainMaui",
			"Sub2Fer999",
			"Enyu_is_Pro",
			"Magicbus",
			"JCWK",
			"Starcodeheo",
			"Bluxxy",
			"SUB2GAMERROBOT_EXP1",
			"Sub2NoobMaster123",
			"Sub2Daigrock",
			"Axiore",
			"TantaiGaming",
			"StrawHatMaine",
			"Sub2OfficialNoobie",
			"TheGreatAce",
			"JULYUPDATE_RESET",
			"ADMINHACKED",
			"SEATROLLING",
			"24NOADMIN",
			"ADMIN_TROLL",
			"NEWTROLL",
			"SECRET_ADMIN",
			"staffbattle",
			"NOEXPLOIT",
			"NOOB2ADMIN",
			"CODESLIDE",
			"fruitconcepts",
			"krazydares"
		}
		local Redeem = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):FindFirstChild("Redeem")

		if not Redeem then
			return
		end

		for _, v in ipairs(t6) do
			task.wait(0)
			pcall(function()
				if Redeem.InvokeServer then
					Redeem:InvokeServer(v)
				else
					Redeem:FireServer(v)
				end
			end)
		end
	end
})
t1.Misc:AddButton({
	Name = "Rejoin Server",
	Description = "",
	Callback = function()
		game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
	end
})

do
	t1.Misc:AddButton({
		Name = "Hop Server",
		Description = "",
		Callback = function()
			task.spawn(function()
				local HttpService = game:GetService("HttpService")
				local TeleportService = game:GetService("TeleportService")
				local Players = game:GetService("Players")
				local ok, result = pcall(function()
					local response = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")

					return HttpService:JSONDecode(response).data
				end)

				if ok and result then
					local id

					for _, v in pairs(result) do
						if v.playing < v.maxPlayers then
							id = v.id
						end
					end

					if id then
						pcall(function()
							TeleportService:TeleportToPlaceInstance(game.PlaceId, id, Players.LocalPlayer)
						end)
					end
				end
			end)
		end
	})
end

t1.Misc:AddButton({
	Name = "Hop to Lowest Players",
	Description = "",
	Callback = function()
		game:GetService("HttpService")

		local TeleportService = game:GetService("TeleportService")
		local nextPageCursor
		local v159

		repeat
			local v160 = ListServers(nextPageCursor)

			v159 = v160.data[1]
			nextPageCursor = v160.nextPageCursor
		until v159

		TeleportService:TeleportToPlaceInstance(game.PlaceId, v159.id, plr)
	end
})

do
	t1.Misc:AddButton({
		Name = "Hop to Lowest Pings Server",
		Description = "",
		Callback = function()
			game:GetService("HttpService")

			local TeleportService = game:GetService("TeleportService")
			local Stats = game:GetService("Stats")
			local v163 = fetchServersData(game.PlaceId, 100)

			if not v163 then
				return
			end

			local v164 = v163[1]

			for _, v in pairs(v163) do
				if v.ping < v164.ping and v.playing < v.maxPlayers then
					v164 = v
				end
			end

			task.wait(0.5)

			if tonumber(Stats.Network.ServerStatsItem["Data Ping"]:GetValueString():match("(%d+)")) >= 100 then
				TeleportService:TeleportToPlaceInstance(game.PlaceId, v164.id)
			end
		end
	})
end

t1.Misc:AddTextBox({
	Name = "Input Job Id",
	Placeholder = "Job ID",
	ClearOnFocus = true,
	Callback = function(p252)
		getgenv().Job = p252
	end
})
t1.Misc:AddButton({
	Name = "Teleport Job ID",
	Callback = function()
		if getgenv().Job and getgenv().Job ~= "" then
			game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, getgenv().Job, game.Players.LocalPlayer)
		end
	end
})
t1.Misc:AddButton({
	Name = "Copy Job ID",
	Description = "",
	Callback = function()
		setclipboard(tostring(game.JobId))
	end
})
t1.Misc:AddSection("GUI")

do
	t1.Misc:AddButton({
		Name = "Open Awakenings Expert",
		Description = "",
		Callback = function()
			plr.PlayerGui.Main.AwakeningToggler.Visible = true
		end
	})
end

t1.Misc:AddButton({
	Name = "Open Title Selection",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("getTitles", true)
		plr.PlayerGui.Main.Titles.Visible = true
	end
})
DisbleChat = t1.Misc:AddToggle({
	Name = "Disable Chat GUI",
	Description = "",
	Default = false,
	Callback = function(p253)
		_G.Rechat = p253

		if _G.Rechat == true then
			game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
		elseif _G.chat == false then
			game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
		end
	end
})

do
	DisbleLeaderB = t1.Misc:AddToggle({
		Name = "Disable Leader Board GUI",
		Description = "",
		Default = false,
		Callback = function(p254)
			ReLeader = p254

			if ReLeader == true then
				game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
			elseif ReLeader == false then
				game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
			end
		end
	})
end

t1.Misc:AddSection("Boost FPS")

do
	rtxM = t1.Misc:AddToggle({
		Name = "Turn on RTX Mode",
		Description = "",
		Default = false,
		Callback = function(p255)
			_G.RTXMode = p255

			local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect", game.Lighting)
			local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", game.Lighting)

			OldAmbient = game.Lighting.Ambient
			OldBrightness = game.Lighting.Brightness
			OldColorShift_Top = game.Lighting.ColorShift_Top
			OldBrightnessc = ColorCorrectionEffect.Brightness
			OldContrastc = ColorCorrectionEffect.Contrast
			OldTintColorc = ColorCorrectionEffect.TintColor
			OldTintColore = ColorCorrectionEffect2.TintColor

			if not _G.RTXMode then
				return
			end

			while _G.RTXMode do
				wait()
				game.Lighting.Ambient = Color3.fromRGB(33, 33, 33)
				game.Lighting.Brightness = 0.3
				ColorCorrectionEffect.Brightness = 0.176
				ColorCorrectionEffect.Contrast = 0.39
				ColorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
				game.Lighting.FogEnd = 999

				if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
					local PointLight = Instance.new("PointLight")

					PointLight.Parent = plr.Character.HumanoidRootPart
					PointLight.Range = 15
					PointLight.Color = Color3.fromRGB(217, 145, 57)
				end

				if not _G.RTXMode then
					game.Lighting.Ambient = OldAmbient
					game.Lighting.Brightness = OldBrightness
					game.Lighting.ColorShift_Top = OldColorShift_Top
					ColorCorrectionEffect.Contrast = OldContrastc
					ColorCorrectionEffect.Brightness = OldBrightnessc
					ColorCorrectionEffect.TintColor = OldTintColorc
					ColorCorrectionEffect2.TintColor = OldTintColore
					game.Lighting.FogEnd = 2500
					plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
				end
			end
		end
	})
end

t1.Misc:AddButton({
	Name = "Turn on Fast Mode",
	Description = "",
	Callback = function()
		local descendants, v171 = workspace:GetDescendants()

		for _, v in next, descendants, v171 do
			if table.find(Past, v.ClassName) then
				v.Material = "Plastic"
			end
		end
	end
})
t1.Misc:AddButton({
	Name = "Turn on Low CPU",
	Description = "",
	Callback = function()
		LowCpu()
	end
})
t1.Misc:AddButton({
	Name = "Remove Sky Fog",
	Description = "",
	Callback = function()
		if Lighting:FindFirstChild("LightingLayers") then
			Lighting.LightingLayers:Destroy()
		end

		if Lighting:FindFirstChild("SeaTerrorCC") then
			Lighting.SeaTerrorCC:Destroy()
		end

		if Lighting:FindFirstChild("FantasySky") then
			Lighting.FantasySky:Destroy()
		end
	end
})
t1.Misc:AddSection("Other")
t1.Misc:AddButton({
	Name = "Rain Fruits (Client)",
	Description = "",
	Callback = function()
		for _, child in pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren()) do
			child.Parent = game.Workspace.Map
			child:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))

			if child.Fruit:FindFirstChild("AnimationController") then
				child.Fruit:FindFirstChild("AnimationController"):LoadAnimation(child.Fruit:FindFirstChild("Idle")):Play()
			end

			child.Handle.Touched:Connect(function(part)
				if part.Parent == plr.Character then
					child.Parent = plr.Backpack
					plr.Character.Humanoid:EquipTool(child)
				end
			end)
		end
	end
})
briggt1 = t1.Misc:AddToggle({
	Name = "Turn on Full Bright",
	Description = "",
	Default = false,
	Callback = function(p256)
		bright = p256

		if p256 == true then
			Lighting.Ambient = Color3.new(1, 1, 1)
			Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
			Lighting.ColorShift_Top = Color3.new(1, 1, 1)
		else
			Lighting.Ambient = Color3.new(0, 0, 0)
			Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
			Lighting.ColorShift_Top = Color3.new(0, 0, 0)
		end
	end
})
t1.Misc:AddButton({
	Name = "Turn on increase Boats",
	Description = "",
	Callback = function()
		for _, descendant in pairs(workspace.Boats:GetDescendants()) do
			if table.find(ListSeaBoat, descendant.Name) then
				if tostring(descendant.Owner.Value) == tostring(plr.Name) then
					descendant.VehicleSeat.MaxSpeed = 350
					descendant.VehicleSeat.Torque = 0.2
					descendant.VehicleSeat.TurnSpeed = 5
					descendant.VehicleSeat.HeadsUpDisplay = true
				end
			end
		end
	end
})
t1.Misc:AddButton({
	Name = "Set Pirate Team",
	Description = "",
	Callback = function()
		Pirates()
	end
})

do
	t1.Misc:AddButton({
		Name = "Set Marine Team",
		Description = "",
		Callback = function()
			Marines()
		end
	})
end

UnPortal = t1.Misc:AddToggle({
	Name = "Unlock All Portals",
	Description = "",
	Default = false,
	Callback = function(p257)
		_G.PortalUnLock = p257
	end
})
HakiSt = {
	"State 0",
	"State 1",
	"State 2",
	"State 3",
	"State 4",
	"State 5"
}

do
	HakiStat = t1.Misc:AddDropdown({
		Name = "Select Haki States",
		Options = HakiSt,
		Callback = function(p258)
			_G.SelectStateHaki = p258
		end
	})
end

t1.Misc:AddButton({
	Name = "ChangeBusoStage",
	Description = "",
	Callback = function()
		if _G.SelectStateHaki == "State 0" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
		elseif _G.SelectStateHaki == "State 1" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
		elseif _G.SelectStateHaki == "State 2" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
		elseif _G.SelectStateHaki == "State 3" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
		elseif _G.SelectStateHaki == "State 4" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
		elseif _G.SelectStateHaki == "State 5" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
		end
	end
})
DayN = t1.Misc:AddDropdown({
	Name = "Select Time",
	Description = "",
	Options = {
		"Day",
		"Night"
	},
	Default = Day,
	Callback = function(p259)
		_G.SelectDN = p259
	end
})

do
	dayornight = t1.Misc:AddToggle({
		Name = "Turn on Time",
		Description = "",
		Default = false,
		Callback = function(p260)
			_G.daylightN = p260
		end
	})
end

walkWater = t1.Misc:AddToggle({
	Name = "Turn on Walk on Water",
	Description = "",
	Default = true,
	Callback = function(p261)
		_G.WalkWater_Part = p261

		if _G.WalkWater_Part then
			game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
		else
			game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
		end
	end
})

do
	iceWalk = t1.Misc:AddToggle({
		Name = "Turn on Ice Walk",
		Description = "",
		Default = false,
		Callback = function(p262)
			_G.WalkWater = p262
		end
	})
end

v1:Notify({
	Title = "Redz Hub",
	Content = "Redz Hub comeback",
	Image = "rbxassetid://132684424743910",
	Duration = 5
})
