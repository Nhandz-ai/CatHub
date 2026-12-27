return setmetatable({[14012] = function(y, y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function()
      local y = r.Character
      local r = y and (y:FindFirstChild("HumanoidRootPart"))
      if not (r) then
        return nil
      end
      y = GetHightFloor()
      if not y then
        return nil
      end
      local B = workspace.Map.Dungeon:FindFirstChild(tostring(y))
      if not (B) then
        return nil
      end
      local V, g = 1 / 0
      for x, d in ipairs(workspace.Enemies:GetChildren()) do
        if IsMobAlive(d) then
          if d.Name == "PropHitboxPlaceholder" then
            x = d:FindFirstChild("HumanoidRootPart")
            d:FindFirstChildOfClass("Humanoid")
            if IsPointInsideModel(B, x.Position) then
              y = (x.Position - r.Position).Magnitude
              if y < V then
                V, g = y, d
              else
              end
            else
            end
          else
          end
        else
        end
      end
      return g
    end
  end
end, [72] = buffer.writei16, [44] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    return function()
      if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
        if string.find(GetQuestText(), "Defeat 50 Swan Pirate", 1, true) then
          local y, V = "Swan Pirate", DetectMob("Swan Pirate")
          if V then
            repeat
              task.wait()
              sizepart(V)
              BringMob(V)
              UsedualFlock()
              ClickM1(V)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
            until not IsMobAlive(V)
          elseif typeof(y) == "table" then
            if #r[5][r[4]] >= 11 then
              r[5][r[4]] = {}
              return
            end
            local V = DetectPartSpawnMob(DetectNameTablePart(y))
            if V then
              table.insert(r[5][r[4]], DetectNameTablePart(y))
              while true do
                wait()
                toTarget(V.CFrame * CFrame.new(0, 60, 0))
                local r, g = V.Position, B.Character.HumanoidRootPart
                if ((r - g.Position).Magnitude <= 100) or DetectMob(y) then
                  break
                end
              end
              wait(1)
            end
          else
            local r = DetectPartSpawnMob(y, true)
            if r then
              Instance.new("IntValue", r).Name = "Ignored"
              while true do
                wait()
                toTarget(r.CFrame * CFrame.new(0, 60, 0))
                local V, g = r.Position, B.Character.HumanoidRootPart
                if ((V - g.Position).Magnitude <= 100) or DetectMob(y) then
                  break
                end
              end
              wait(1)
            else
              DeleteIgnoredMobSpawn()
            end
          end
        elseif (B.Character.HumanoidRootPart.Position - CFrame.new(-456.28952, 73.0200958, 299.895966).Position).Magnitude > 8 then
          toTarget(CFrame.new(-456.28952, 73.0200958, 299.895966))
        else
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "BartiloQuest", [3] = 1}))
        end
      elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
        local y = CheckNameBoss("Jeremy")
        if y then
          repeat
            task.wait()
            sizepart(y)
            UsedualFlock()
            ClickM1(y)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
          until not IsMobAlive(y)
        end
      elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
        repeat
          task.wait()
          if (B.Character.HumanoidRootPart.Position - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude > 100 then
            toTarget(CFrame.new(-1835.65, 10.4325, 1679.75))
          else
            B.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()].CFrame
            task.wait()
            firetouchinterest(game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()], game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
            firetouchinterest(game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()], game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
          end
        until game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3
      end
    end
  end
end, [2770] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    return function()
      if CheckItemInventory("Volcanic Magnet") then
        if Settings["Auto Crafting Volcanic Magnet"] then
          SaveSettings("Auto Crafting Volcanic Magnet", false)
          g[5][g[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done Craft Volcanic Magnet", ShowTime = 5})
          ToggleAutoCraftingVolcanicMagnet:SetStage(false)
        end
      else
        if CheckCountItem("Scrap Metal", 10) then
          if not (CheckCountItem("Blaze Ember", 15)) then
            local y = (workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter")) or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
            if getgenv().QuestHunterDragon then
              local g = DetectEmberTemplate()
              if g then
                Instance.new("IntValue", g).Name = "Ignored"
                repeat
                  wait()
                  toTarget(g.Part.CFrame)
                until if g then not g.Parent else not g
                return
              end
              if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                local x = DetectMob("Hydra Enforcer")
                if x then
                  while true do
                    task.wait()
                    sizepart(x)
                    BringMob(x)
                    UsedualFlock()
                    ClickM1(x)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                      toTarget(x.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                      toTarget(x.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                    end
                    local d = IsMobAlive(x)
                    if (if d then not Settings["Auto Crafting Volcanic Magnet"] else not d) or g then
                      break
                    end
                  end
                else
                  local x = DetectPartSpawnMob("Hydra Enforcer", true)
                  if x then
                    Instance.new("IntValue", x).Name = "Ignored"
                    while true do
                      wait()
                      toTarget(x.CFrame * CFrame.new(0, 60, 0))
                      local d, F = x.Position, B.Character.HumanoidRootPart
                      if ((((d - F.Position).Magnitude <= 100) or DetectMob("Hydra Enforcer")) or not Settings["Auto Quest Dragon Hunter"]) or g then
                        break
                      end
                    end
                    wait(1)
                  else
                    DeleteIgnoredMobSpawn()
                  end
                end
              elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                local x = DetectMob("Venomous Assailant")
                if x then
                  while true do
                    task.wait()
                    sizepart(x)
                    BringMob(x)
                    UsedualFlock()
                    ClickM1(x)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                      toTarget(x.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                      toTarget(x.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                    end
                    local d = IsMobAlive(x)
                    if (if d then not Settings["Auto Crafting Volcanic Magnet"] else not d) or g then
                      break
                    end
                  end
                else
                  local x = DetectPartSpawnMob("Venomous Assailant", true)
                  if x then
                    Instance.new("IntValue", x).Name = "Ignored"
                    while true do
                      wait()
                      toTarget(x.CFrame * CFrame.new(0, 60, 0))
                      local d, F = x.Position, B.Character.HumanoidRootPart
                      if ((((d - F.Position).Magnitude <= 100) or DetectMob("Venomous Assailant")) or not Settings["Auto Crafting Volcanic Magnet"]) or g then
                        break
                      end
                    end
                    wait(1)
                  else
                    DeleteIgnoredMobSpawn()
                  end
                end
              elseif string.find(getgenv().QuestHunterDragon, "trees") then
                local x, d = DetectTree(), workspace.CurrentCamera
                if x then
                  Instance.new("IntValue", x).Name = "Ignored"
                  local F = tick()
                  repeat
                    wait()
                    local O = x.WorldPivot.Position
                    if B:DistanceFromCharacter(O) < 50 then
                      AutoAllSkill()
                    end
                    if x:FindFirstChild("Meshes/plant1_Icosphere", true) then
                      toTarget(x.WorldPivot)
                      getgenv().AimPos = x.WorldPivot
                      V.Hit = CFrame.new(d.CFrame.Position, O)
                      V.Target = x
                    else
                      local O, s = (x.WorldPivot * CFrame.new(5, -20, 0)).Position, (x.WorldPivot * CFrame.new(0, -20, 0)).Position
                      toTarget(CFrame.new(O))
                      getgenv().AimPos = CFrame.new(s)
                      V.Hit = CFrame.new(d.CFrame.Position, s)
                      V.Target = x
                    end
                  until ((((if x then not x.Parent else not x) or not Settings["Auto Crafting Volcanic Magnet"]) or g) or x:GetAttribute("AlreadyDestroyedClient")) or ((tick() - F) >= 15)
                end
              end
            elseif B:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
            else
              local y = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
              if if y then y and not y.Text else not y then
                getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
              else
                getgenv().QuestHunterDragon = y.Text
              end
            end
            return
          end
        else
          local y = {"Jungle Pirate"}
          local V = DetectMob(y)
          if V then
            while true do
              task.wait()
              sizepart(V)
              BringMob(V)
              UsedualFlock()
              ClickM1(V)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              local g = IsMobAlive(V)
              if if g then not Settings["Auto Crafting Volcanic Magnet"] else not g then
                break
              end
            end
          elseif typeof(y) == "table" then
            if #r[5][r[4]] >= #y then
              r[5][r[4]] = {}
              return
            end
            local V = DetectPartSpawnMob(DetectNameTablePart(y))
            if V then
              table.insert(r[5][r[4]], DetectNameTablePart(y))
              while true do
                wait()
                toTarget(V.CFrame * CFrame.new(0, 60, 0))
                local r, g = V.Position, B.Character.HumanoidRootPart
                if (((r - g.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Auto Crafting Volcanic Magnet"] then
                  break
                end
              end
              wait(1)
            end
          end
          return
        end
        if CheckCountItem("Scrap Metal", 10) then
          if CheckCountItem("Blaze Ember", 15) then
            game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {}}))
            wait(2)
          end
        end
      end
    end
  end
end, Vy = function(y, r, B, V, g, x, d, F, O)
  if B <= 73 then
    if B <= 72 then
      return ((x <= 132) and 48) or 105, V, g, d
    else
      local s, a = 128 * (g - 128), F - 128
      local e = s + ((16384 * r) + a)
      return 4, V + 3, e, d
    end
  elseif B <= 74 then
    local r, s = 128 * (V - 128), g - 128
    return 60, (r + (F * 16384)) + s, 3, d
  elseif B <= 75 then
    local r = (d - 128) + (128 * x)
    return 119, V, 2 + g, r
  else
    local r = y[93](d, V, g)
    O[F] = r
    return 104, r, g, d
  end
end, [16] = buffer.writei32, u = function(y, r, B, V, g, x, d, F)
  if d <= 48 then
    local O = (r - 128) + (F * 128)
    return 27, B, x, 2 + g, O, F
  elseif d <= 49 then
    local d = y[96](V, 1 + g)
    return ((d >= 128) and 131) or 48, B, x, g, r, d
  else
    return 66, (B - 128) + (x * 128), 2 + g, g, r, F
  end
end, [5996] = function(y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    return function()
      local y = DetectNpc("Dragon Hunter")
      if getgenv().QuestHunterDragon then
        local V = DetectEmberTemplate()
        if V then
          Instance.new("IntValue", V).Name = "Ignored"
          repeat
            wait()
            toTarget(V.Part.CFrame)
          until if V then not V.Parent else not V
          return
        end
        if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
          local g = DetectMob("Hydra Enforcer")
          if g then
            while true do
              task.wait()
              sizepart(g)
              BringMob(g)
              UsedualFlock()
              ClickM1(g)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              local x = IsMobAlive(g)
              if (if x then not Settings["Auto Quest Dragon Hunter"] else not x) or V then
                break
              end
            end
          else
            local g = DetectPartSpawnMob("Hydra Enforcer", true)
            if g then
              Instance.new("IntValue", g).Name = "Ignored"
              while true do
                wait()
                toTarget(g.CFrame * CFrame.new(0, 60, 0))
                local x, d = g.Position, r.Character.HumanoidRootPart
                if ((((x - d.Position).Magnitude <= 100) or DetectMob("Hydra Enforcer")) or not Settings["Auto Quest Dragon Hunter"]) or V then
                  break
                end
              end
              wait(1)
            else
              DeleteIgnoredMobSpawn()
            end
          end
        elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
          local g = DetectMob("Venomous Assailant")
          if g then
            while true do
              task.wait()
              sizepart(g)
              BringMob(g)
              UsedualFlock()
              ClickM1(g)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              local x = IsMobAlive(g)
              if (if x then not Settings["Auto Quest Dragon Hunter"] else not x) or V then
                break
              end
            end
          else
            local g = DetectPartSpawnMob("Venomous Assailant", true)
            if g then
              Instance.new("IntValue", g).Name = "Ignored"
              while true do
                wait()
                toTarget(g.CFrame * CFrame.new(0, 60, 0))
                local x, d = g.Position, r.Character.HumanoidRootPart
                if ((((x - d.Position).Magnitude <= 100) or DetectMob("Venomous Assailant")) or not Settings["Auto Quest Dragon Hunter"]) or V then
                  break
                end
              end
              wait(1)
            else
              DeleteIgnoredMobSpawn()
            end
          end
        elseif string.find(getgenv().QuestHunterDragon, "trees") then
          local g, x = workspace.CurrentCamera, DetectTree()
          if x then
            Instance.new("IntValue", x).Name = "Ignored"
            local d = tick()
            repeat
              task.wait()
              local F = x.WorldPivot.Position
              if r:DistanceFromCharacter(F) < 50 then
                AutoAllSkill()
              end
              if x:FindFirstChild("Meshes/plant1_Icosphere", true) then
                toTarget(x.WorldPivot)
                getgenv().AimPos = x.WorldPivot
                B.Hit = CFrame.new(g.CFrame.Position, F)
                B.Target = x
              else
                local F, O = (x.WorldPivot * CFrame.new(5, -20, 0)).Position, (x.WorldPivot * CFrame.new(0, -20, 0)).Position
                toTarget(CFrame.new(F))
                getgenv().AimPos = CFrame.new(O)
                B.Hit = CFrame.new(g.CFrame.Position, O)
                B.Target = x
              end
            until ((((if x then not x.Parent else not x) or not Settings["Auto Quest Dragon Hunter"]) or V) or x:GetAttribute("AlreadyDestroyedClient")) or ((tick() - d) >= 15)
          end
        end
      elseif r:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
        toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
      else
        local y = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
        if if y then y and not y.Text else not y then
          getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
        else
          getgenv().QuestHunterDragon = y.Text
        end
      end
    end
  end
end, [18] = buffer.readf32, [77] = buffer.readi16, [1391] = function(y, y, y, y, y)
  return function(y, y)
    return function()
      local y, r, B, V = {}, next, game.Workspace.Characters:GetChildren()
      for g, g in r, B, V do
        if g:IsA("Model") then
          if g.Name ~= game.Players.LocalPlayer.Name then
            if g:FindFirstChild("HumanoidRootPart") then
              if g:FindFirstChild("Humanoid") then
                if g.Humanoid.Health > 0 then
                  if (g.HumanoidRootPart.Position - Vector3.new(28718.068359375, 14887.5625, -60.5482177734375)).Magnitude <= 400 then
                    table.insert(y, g.Name)
                  end
                end
              end
            end
          end
        end
      end
      return y
    end
  end
end, [83] = buffer.writei8, [65] = function(y, y, y, y, y, y, y)
  return function()
    return function()
      if not (workspace._WorldOrigin:FindFirstChild("Present")) then
        return
      end
      for y, y in pairs(workspace._WorldOrigin:GetChildren()) do
        if y.Name == "Present" then
          if y:FindFirstChild("Highlight") then
            if y:FindFirstChild("Box") then
              if y.Box:FindFirstChild("ProximityPrompt") then
                return y
              end
            end
          end
        end
      end
    end
  end
end, V = function(y, r, B, V, g, x, d, F, O, s, a)
  if B <= 72 then
    if B <= 70 then
      return 2, V, O, a + 1, d, s
    elseif B <= 71 then
      local e = g - 128
      return 52, (128 * V) + e, O, a + 2, d, s
    else
      local g = y[96](V, a + 1)
      return ((128 <= g) and 77) or 54, V, O, a, d, g
    end
  elseif B <= 73 then
    local g = y[96](V, a + 2)
    return ((g >= 128) and 96) or 15, V, O, a, g, s
  elseif B <= 74 then
    r[x] = F
    return 112, V, O, a, d, s
  else
    return 66, V, 1 + a, a, d, s
  end
end, [55] = coroutine.isyieldable, Uy = function(y, r, B, V, g, x, d, F)
  if B <= 120 then
    if B <= 119 then
      return 35, V, d, x, F, r, 1 + g
    else
      local O = 1 + d
      local s, a, a = y[96](F, O), O + 1, 2 + d
      O = y[96](F, a)
      return ((128 > O) and 128) or 87, s, a, O, F, r, g
    end
  elseif B <= 121 then
    local O = y[96](F, 1 + V)
    return ((128 > O) and 10) or 108, V, d, O, F, r, g
  elseif B <= 122 then
    local B = d + 1
    local O = y[96](g, B)
    return ((128 <= O) and 84) or 33, B, O, x, F, r, g
  else
    local r, B, O = y[39](F, 3), y[20](F, 2), 4733
    if r == 0 then
      return 90, V, d, x, r, B, g
    else
      return 35, V, d, x, r, B, O
    end
  end
end, [11338] = function(y, y, y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      local y = ipairs
      for g, x in y(r) do
        while _G.autoDrive and task.wait(0.1) do
          local y = checkboatFind()
          if not y then
            return
          end
          g = B(y, x)
          if (y.PrimaryPart.Position - x).Magnitude < 10 then
            y.PrimaryPart.ThrottleFloat = 0
            y.PrimaryPart.Throttle = 0
            break
          end
          spawn(function()
            y.VehicleSeat.MaxSpeed = Settings["Speed Boat Auto Drive"] or 300
            NoclipBoat(y)
          end)
          if math.abs(g) > 5 then
            V(y, x)
            y.PrimaryPart.ThrottleFloat = 0
            y.PrimaryPart.Throttle = 0
          else
            y.PrimaryPart.ThrottleFloat = 1
            y.PrimaryPart.Throttle = 1
          end
        end
      end
    end
  end
end, [63] = buffer.readu32, [8277] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function(y)
      getgenv().PathAnimationSeabit = y.Humanoid.AnimationPlayed:Connect(function(y)
        if table.find(r, tostring(y.Animation.AnimationId)) then
          getgenv().PosDodgeskill = 0
          if tostring(y.Animation.AnimationId) == "rbxassetid://8708222556" then
            task.wait(0.7)
          else
            task.wait(1.9)
          end
          local r = tick()
          getgenv().PosDodgeskill = 600
          while true do
            task.wait()
            local B = y.IsPlaying
            if if B then (tick() - r) >= 10 else not B then
              break
            end
          end
          getgenv().PosDodgeskill = 0
        end
      end)
    end
  end
end, A = function(y, r, B, V, g, x, d, F, O)
  if B <= 10 then
    local B = y[96](V, 3 + x)
    local y, s, a, e = g - 128, 128 * (d - 128), (r - 128) * 2097152, 16384 * (B % 128)
    return 52, ((((B - (B % 128)) * 2097152) + a) + e) + (y + s), x + 4, F
  else
    local y, r = (F - 128) * 128, O - 128
    local B = y + ((g * 16384) + r)
    return 104, V, 3 + x, B
  end
end, [4474] = function(y, y, y, y)
  return function(y, y)
    return function(y)
      local r, B, V = next, workspace.Map["Simulation Hub"].Pads:GetChildren()
      for g, g in r, B, V do
        if y and (g:GetAttribute("Initiator") == game.Players.LocalPlayer.UserId) then
          return g
        elseif g:GetAttribute("NumPlayersOnPad") == 0 then
          return g
        end
      end
    end
  end
end, Iy = function(y)
  return true, 16, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
end, [38] = buffer.readu16, [6790] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    return function()
      if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Check") == 2 then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Plz Turn Off", ShowTime = 5})
        wait(5)
        return
      end
      if game.PlaceId ~= getgenv().CheckPlaceId2 then
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "TravelDressrosa"}))
        return
      end
      if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Check") then
        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Buy")
        return
      end
      if if B[5][B[4]] then not B[5][B[4]] else not DetectItemPlr("Core Brain") then
        repeat
          wait(1)
          fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
        until (DetectkeyCyborg("{color1_Green}Please supply a {item1} to continue.{color1_/}") or DetectkeyCyborg("{color1_Green}Supply a {item1} to continue.{color1_/}")) or DetectkeyCyborg("{color1_Red}Microchip not found.{color1_/}")
        if DetectkeyCyborg("{color1_Red}Microchip not found.{color1_/}") then
          V[5][V[4]] = false
        elseif DetectkeyCyborg("{color1_Green}Please supply a {item1} to continue.{color1_/}") then
          V[5][V[4]] = true
        elseif DetectkeyCyborg("{color1_Green}Supply a {item1} to continue.{color1_/}") then
          V[5][V[4]] = true
        end
        B[5][B[4]] = true
      end
      if (Settings["Auto Get Fully Cyborg"] and not CheckNameBoss("Order")) and not V[5][V[4]] then
        if DetectItemPlr("Fist of Darkness") then
          wait(1)
          repeat
            wait()
            fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
          until not DetectItemPlr("Fist of Darkness")
          wait(0.5)
          ToggleAutoGetFullyCyborg:SetStage(false)
          V[5][V[4]] = true
        else
          if g[5][g[4]] >= 20 then
            if Settings["Auto Get Cyborg Hop Collect Chest"] then
              if not (getgenv().DelayHop) then
                task.delay(5, function()
                  getgenv().DelayHop = true
                  spawn(function()
                    HopLessAll()
                  end)
                  spawn(function()
                    HopServer()
                  end)
                  getgenv().DelayHop = false
                end)
              end
              return
            end
          end
          local y = GetNearestChest()
          if y then
            g[5][g[4]] += 1
            local r
            repeat
              task.wait()
              if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - y.Position).Magnitude <= 5 then
                if r then
                  if (tick() - r) >= 5 then
                    Instance.new("IntValue", y).Name = "Ignored"
                    wait(0.5)
                  end
                else
                  r = tick()
                end
                local r, B = game, game
                r:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, B)
                wait()
                r, B = game, game
                r:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, B)
                TweenManager.CancelCurrent()
              else
              end
              toTarget(y.CFrame, true)
            until ((((if y then not y.Parent else not y) or not Settings["Auto Get Cyborg"]) or y:GetAttribute("IsDisabled")) or y:FindFirstChild("Ignored")) or not y:FindFirstChild("TouchInterest")
          else
            local y = PathFindChest()
            if y then
              toTarget(y.Part.CFrame)
              if ((y.Part.Position - x.Character.HumanoidRootPart.Position).Magnitude <= 100) or GetNearestChest() then
                Instance.new("IntValue", y).Name = "Ignored"
              end
            else
              print("delete")
              for y, y in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                if y:FindFirstChild("Ignored") then
                  y:FindFirstChild("Ignored"):Destroy()
                end
              end
            end
          end
        end
        return
      end
      if V[5][V[4]] then
        if DetectItemPlr("Core Brain") then
          fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
          return
        end
        local y = CheckNameBoss("Order")
        if y then
          while true do
            task.wait()
            sizepart(y)
            UsedualFlock()
            ClickM1(y)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
            local r = IsMobAlive(y)
            if if r then not Settings["Auto Get Cyborg"] else not r then
              break
            end
          end
        else
          local y = DetectItemPlr("Microchip")
          if if y then not y else game.Players.LocalPlayer.Data.Fragments.Value >= 1000 then
            BuyChipLaw()
            wait(2)
          elseif DetectItemPlr("Microchip") then
            fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
          end
        end
      end
    end
  end
end, [2067] = function(y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true) == "[You already own this item.]" then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "[You already own this item.]", ShowTime = 5})
        task.wait(5)
        return
      end
      if B.Data.Fragments.Value < 5000 then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Frag >= 5k", ShowTime = 5})
        wait(5)
        return
      end
      if CheckCountItem("Dark Fragment", 1) then
        if CheckCountItem("Ectoplasm", 250) then
          if CheckCountItem("Bones", 500) then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy")
            if game.PlaceId == getgenv().CheckPlaceId then
              GuitarPuzzleProgress()
            else
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
            end
            return
          end
        end
      end
      if CheckCountItem("Dark Fragment", 1) then
        local y, r, g = DetectRequestSoulGuitar()
        if game.PlaceId == r then
          local r = DetectMob(y)
          if r then
            while true do
              task.wait()
              sizepart(r)
              BringMob(r)
              UsedualFlock()
              ClickM1(r)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(r.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(r.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              local x = IsMobAlive(r)
              if if x then not Settings["Auto Soul Guitar"] else not x then
                break
              end
            end
          elseif typeof(y) == "table" then
            if #V[5][V[4]] >= #y then
              V[5][V[4]] = {}
              return
            end
            local r = DetectPartSpawnMob(DetectNameTablePart(y))
            if r then
              table.insert(V[5][V[4]], DetectNameTablePart(y))
              while true do
                wait()
                toTarget(r.CFrame * CFrame.new(0, 60, 0))
                local V, x = r.Position, B.Character.HumanoidRootPart
                if (((V - x.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Auto Soul Guitar"] then
                  break
                end
              end
              wait(1)
            end
          else
            local r = DetectPartSpawnMob(y, true)
            if r then
              Instance.new("IntValue", r).Name = "Ignored"
              while true do
                wait()
                toTarget(r.CFrame * CFrame.new(0, 60, 0))
                local V, x = r.Position, B.Character.HumanoidRootPart
                if (((V - x.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Auto Soul Guitar"] then
                  break
                end
              end
              wait(1)
            else
              DeleteIgnoredMobSpawn()
            end
          end
        else
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(g)
        end
      elseif game.PlaceId == getgenv().CheckPlaceId2 then
        if CheckNameBoss("Darkbeard") then
          local y = CheckNameBoss("Darkbeard")
          if y then
            while true do
              task.wait()
              sizepart(y)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              UsedualFlock()
              ClickM1(y)
              local r = IsMobAlive(y)
              if if r then not Settings["Auto Soul Guitar"] else not r then
                break
              end
            end
          end
        elseif B.Character:FindFirstChild("Fist of Darkness") or B.Backpack:FindFirstChild("Fist of Darkness") then
          if (game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.Position - B.Character.HumanoidRootPart.Position).Magnitude <= 5 then
            equiptool("Fist of Darkness")
            firetouchinterest(game.Players.LocalPlayer.Character["Fist of Darkness"].Handle, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 0)
            firetouchinterest(game.Players.LocalPlayer.Character["Fist of Darkness"].Handle, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 1)
            firetouchinterest(B.Character.HumanoidRootPart, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 0)
            firetouchinterest(B.Character.HumanoidRootPart, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 1)
          else
            toTarget(game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.CFrame)
          end
        else
          local y = GetNearestChest()
          if y then
            local r
            while true do
              task.wait()
              if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - y.Position).Magnitude <= 5 then
                if r then
                  if (tick() - r) >= 5 then
                    Instance.new("IntValue", y).Name = "Ignored"
                    wait(0.5)
                  end
                else
                  r = tick()
                end
                local r, V = game, game
                r:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, V)
                wait()
                r, V = game, game
                r:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, V)
                TweenManager.CancelCurrent()
              else
              end
              toTarget(y.CFrame, true)
              local r = (((if y then not y.Parent else not y) or not Settings["Auto Soul Guitar"]) or B.Character:FindFirstChild("Fist of Darkness")) or B.Backpack:FindFirstChild("Fist of Darkness")
              if ((r or y:GetAttribute("IsDisabled")) or y:FindFirstChild("Ignored")) or not y:FindFirstChild("TouchInterest") then
                break
              end
            end
          else
            local y = PathFindChest()
            if y then
              toTarget(y.Part.CFrame)
              if ((y.Part.Position - B.Character.HumanoidRootPart.Position).Magnitude <= 100) or GetNearestChest() then
                Instance.new("IntValue", y).Name = "Ignored"
              end
            else
              print("delete")
              for y, y in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                if y:FindFirstChild("Ignored") then
                  y:FindFirstChild("Ignored"):Destroy()
                end
              end
            end
          end
        end
      else
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
      end
    end
  end
end, [864] = function(y, y, y, y, y)
  return function(y)
    return function()
      local y, r, B, V, g = {}, {}, next, require(game:GetService("ReplicatedStorage").Quests)
      for x, x in B, V, g do
        for B, B in next, x, nil do
          for V, g in next, B.Task, nil do
            if g > 1 then
              table.insert(r, V)
            end
          end
        end
      end
      if game:GetService("Workspace")._WorldOrigin.EnemySpawns:FindFirstChildWhichIsA("Part") then
        for B, B in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
          if not (string.find(B.Name, "Boss")) then
            if y[B.Name] == nil then
              y[B.Name] = false
            end
          end
        end
        if string.find(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()[1].Name, "Lv.") then
          for B, B in pairs(getnilinstances()) do
            if table.find(r, tostring(B.Name:gsub(" %pLv. %d+%p", ""))) then
              if y[B.Name] == nil then
                y[B.Name] = false
              end
            end
          end
        else
          for B, B in pairs(getnilinstances()) do
            if table.find(r, B.Name) then
              if y[B.Name] == nil then
                y[B.Name] = false
              end
            end
          end
        end
      end
      return y
    end
  end
end, f = function(y, r, B, V, g, x, d, F, O, s, a, e)
  if d <= 44 then
    if d <= 43 then
      local w = y[96](B, s)
      return ((128 > w) and 93) or 162, O, F, w, s, r, x, a
    else
      local w = (r - 128) + (e * 128)
      return 68, O, 2 + F, V, s, w, x, a
    end
  elseif d <= 45 then
    return 133, O, F, V, 1 + s, r, x, a
  elseif d <= 46 then
    local d = y[96](B, s)
    return ((d >= 128) and 0) or 18, O, F, V, s, r, x, d
  else
    return 102, O[2], F, V, g, r, s, a
  end
end, [78] = table.create, Zy = function(y, r, B, V, g, x, d, F, O, s, a)
  if F <= 17 then
    if F <= 16 then
      return 2, 21, r[5], B, O, x, s, g
    else
      local e, w = a[5][V], a[4]
      local V = e + 1
      e = y[96](w, V)
      return 2, ((e < 128) and 11) or 7, r, B, w, V, e, g
    end
  elseif F <= 18 then
    return 1
  else
    local y = g - 128
    local V = (d * 128) + y
    return 2, 0, r, 2 + B, O, x, s, V
  end
end, vy = function(y, r, B, V, g, x, d, F)
  if B <= 88 then
    local O = y[96](g, r + 3)
    local s, a, e, w = F - 128, 128 * (x - 128), 2097152 * (d - 128), (O % 128) * 16384
    local x = (((O - (O % 128)) * 2097152) + a) + ((w + s) + e)
    return 119, r + 4, x
  elseif B <= 89 then
    local B, x, d = V[4], V[5], V[3]
    local O, s = B + x, x <= 0
    B, x = O >= d, O <= d
    d = (s and B) or (not s and x)
    V[4] = O
    if d then
      return 61, r, O
    else
      return 2, r, F
    end
  else
    local B = y[96](g, r)
    return ((B >= 128) and 49) or 66, r, B
  end
end, W = function(y, r, B, V, g, x, d)
  if d <= 163 then
    local d = y[96](V, x + 2)
    return ((d >= 128) and 166) or 29, V, d, g
  else
    local x = y[96](V, 2 + r)
    if 128 > x then
      return 63, x, B, g
    else
      return 128, V, B, x
    end
  end
end, My = function(y)
  return true, 82, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
end, [12515] = function(y, r, r, r, r)
  return function(r, B)
    local B = r[1]
    local V = r[2]
    local g = r[3]
    return function(r)
      if not (Settings["Bring Mob"]) then
        return
      end
      if r then
        if B[5][B[4]] ~= r then
          B[5][B[4]] = r
          V[5][V[4]] = r.HumanoidRootPart.CFrame
          DeleteIgnoredMob()
        end
      end
      if DaBringMob then
        delay(0.1, function()
          getgenv().DaBringMob = false
        end)
        return
      end
      local B = {}
      if not (r:FindFirstChild("Ignored")) then
        table.insert(B, r)
      end
      local x, d = pairs, y[60](game:GetService("Workspace").Enemies:GetChildren())
      for F, O in x(y:cy(d)) do
        if O ~= r then
          if O.Name == r.Name then
            if not (O:FindFirstChild("Ignored")) then
              if IsMobAlive(O) then
                if isnetworkowner2(O.HumanoidRootPart) then
                  F = (O.HumanoidRootPart.Position - V[5][V[4]].Position).Magnitude
                  if F <= 200 then
                    if #B < 1 then
                      table.insert(B, O)
                    end
                  end
                end
              end
            end
          end
        end
      end
      if (V[5][V[4]] and ((g.Character.HumanoidRootPart.Position - r.HumanoidRootPart.Position).Magnitude <= 50)) and isnetworkowner2(g.Character.HumanoidRootPart) then
        d = pairs
        for y, y in d(B) do
          sizepart(y)
          y.HumanoidRootPart.CFrame = V[5][V[4]] * CFrame.new(0, math.random(0, 2), math.random(0, 2))
          task.spawn(function()
            local r = y.Humanoid.Health
            task.wait(3.5)
            if y.Humanoid.Health == r then
              if not (y:FindFirstChild("Ignored")) then
                y.HumanoidRootPart.CFrame = y.WorldPivot
                Instance.new("IntValue", y).Name = "Ignored"
                task.wait(0.3)
              end
            end
          end)
          getgenv().DaBringMob = true
        end
      end
    end
  end
end, G1 = function(y, r, B, V)
  local g, x, d, F, O, s, a, e, w, P, b, M = y:J()
  local R, j, N, p, c, X, _, n, A, Z, q, J, m, L = x, d, r, B, V, F, O, s, a, e, w, P, b, M
  while g do
    if R <= 15 then
      if R <= 7 then
        if R <= 3 then
          R, _, n, A, L = y:By(j, Z, L, R, n, A, c, q, X, _)
        else
          R, c, _, n, A = y:dy(q, X, A, _, n, R, c, Z)
        end
      elseif R <= 11 then
        R, p, _, Z = y:ny(c, Z, J, X, p, _, n, A, R, L, q)
      elseif R <= 13 then
        R, n, Z = y:my(n, Z, c, R, j, q)
      else
        R, j, p, n, A, Z, q, J, m = y:Sy(q, J, n, Z, m, A, c, p, j, R)
      end
    elseif R <= 23 then
      if R <= 19 then
        B, x, V, e, d, r, P, s = y:Zy(j, c, p, A, _, Z, R, X, n, N)
        if B == 2 then
          R, j, c, X, _, n, A = x, V, e, d, r, P, s
        elseif B == 1 then
          return N, p
        end
      else
        R, j, c, n, A = y:Hy(n, Z, A, R, q, J, m, c, j)
      end
    elseif R <= 27 then
      R, j, N, p, c, _, n, Z = y:by(R, n, Z, A, j, _, q, c, N, p, X)
    else
      R, c, A, J = y:py(c, Z, J, R, q, A)
    end
  end
end, Sy = function(y, r, B, V, g, x, d, F, O, s, a)
  if a <= 14 then
    local a, e, w, P = (F + O) % 256, y[15](V), F * 16843009, V - (V % 4)
    local y, F = P - 1, 4 + 0
    return 3, {F, 0 - F, y + 0, nil, s}, a, V, 41, 37, e, w, P
  else
    local y, F = (V - 128) * 128, d - 128
    return 27, s, O, y + ((g * 16384) + F), d, g, r, B, x
  end
end, [13015] = function(y, y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      local y = ipairs
      for g, x in y(r) do
        while _G.autoDrive and task.wait() do
          local y = checkboatFind()
          if not y then
            return
          end
          g = B(y, x)
          if (y.PrimaryPart.Position - x).Magnitude < 10 then
            y.PrimaryPart.ThrottleFloat = 0
            y.PrimaryPart.Throttle = 0
            break
          end
          spawn(function()
            y.VehicleSeat.MaxSpeed = Settings["Speed Boat Auto Drive"] or 300
            NoclipBoat(y)
          end)
          if math.abs(g) > 5 then
            V(y, x)
            y.PrimaryPart.ThrottleFloat = 0
            y.PrimaryPart.Throttle = 0
          else
            y.PrimaryPart.ThrottleFloat = 1
            y.PrimaryPart.Throttle = 1
          end
        end
      end
    end
  end
end, [11778] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      if Settings["Auto Finish Train Quest"] then
        if Settings["Stack Train With Trial Race"] then
          if CheckGoTrain() then
            return
          end
        end
      end
      local y = game.Lighting.ClockTime
      if (((CheckMoon() == "Full Moon") and not ((y > 5) and (y < 12))) or (CheckMoon() == "Next Night")) and Settings["Hop Server [Trial Or Pull Lever]"] then
        if getgenv().TurnOffHOPSVPullAndTrial then
          getgenv().TurnOffHOPSVPullAndTrial:SetStage(false)
        end
        task.wait(3)
      elseif Settings["Hop Server [Trial Or Pull Lever]"] then
        HopServer()
        return
      end
      y = GetTempleOfTime()
      if not y then
        if not (VerifyNearbyTrial()) then
          toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
          return
        end
      end
      if ((y and y.FFABorder:FindFirstChild("Forcefield")) and (y.FFABorder.Forcefield.Transparency == 1)) or VerifyNearbyTrial() then
        if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
          if VerifyNearbyTrial() then
            if not (getgenv().VerifyTrial) then
              getgenv().VerifyTrial = true
            end
          end
          repeat
            wait()
          until VerifyNearbyTrial() or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
          local B = game.Players.LocalPlayer.Data.Race.Value
          if B == "Human" then
            while true do
              task.wait()
              local V = TrialHuman()
              if V then
                while true do
                  task.wait()
                  sizepart(V)
                  if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                  else
                    toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                  end
                  ClickM1(V)
                  UsedualFlock()
                  local g = IsMobAlive(V)
                  if (if g then not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible else not g) or ((game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000) then
                    break
                  end
                end
              end
              V = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
              if if V then (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000 else not V then
                break
              end
            end
          elseif B == "Skypiea" then
            while true do
              task.wait()
              if game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"] then
                if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"].CFrame.Position).Magnitude <= 1000 then
                  toTarget(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.CFrame)
                  task.wait(3)
                end
              end
              local V = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
              local g = if V then workspace.Map:FindFirstChild("Temple of Time") and (workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0) else not V
              V = g or (r:DistanceFromCharacter(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.Position) > 1000)
              if V then
                break
              end
            end
          elseif B == "Fishman" then
            local V = if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") else nil
            if V and ((V.Position - r.Character.HumanoidRootPart.Position).Magnitude < 1500) then
              local V = GetSeaBeastTrial()
              while true do
                task.wait()
                if V then
                  local g = V:FindFirstChild("HumanoidRootPart")
                  getgenv().AimPos = CFrame.new(g.Position.X, 40, g.Position.Z)
                  TeleportSeabeast2(V)
                  if r:DistanceFromCharacter(g.Position) < 400 then
                    AutoAllSkill()
                  end
                end
                local g = (((if V then not V.Parent else not V) or (V.Health.Value == 0)) or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible) or (workspace.Map:FindFirstChild("Temple of Time") and (workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0))
                local V = g or (r:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water").Position) > 1000)
                if V then
                  break
                end
              end
            end
          elseif B == "Mink" then
            while true do
              task.wait()
              if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Speed"].Position).Magnitude <= 1000 then
                toTarget(game:GetService("Workspace").StartPoint.CFrame * CFrame.new(0, 2, 0))
              end
              local V = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
              local g = if V then r:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Speed").Position) > 1000 else not V
              if g then
                break
              end
            end
          elseif B == "Ghoul" then
            while true do
              task.wait()
              local V = TrialGhoul()
              if V then
                while true do
                  task.wait()
                  sizepart(V)
                  if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                  else
                    toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                  end
                  UsedualFlock()
                  ClickM1(V)
                  local g = IsMobAlive(V)
                  local x = (if g then not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible else not g) or (r:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage").Position) > 1000)
                  if x then
                    break
                  end
                end
              end
              V = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
              local g = if V then r:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage").Position) > 1000 else not V
              if g then
                break
              end
            end
          elseif B == "Cyborg" then
            repeat
              task.wait()
              toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
            until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
          end
        else
          if not y then
            return
          end
          local B = y[r.Data.Race.Value .. "Corridor"].Door.Door.RightDoor.Union
          if r:DistanceFromCharacter(B.Position) > 8 then
            toTarget(B.CFrame)
          end
          if Settings["Multi Trial"] then
            if CheckMultiTeleDoor() then
              if r:DistanceFromCharacter(B.Position) <= 8 then
                local y, r = game, game
                y:service("VirtualInputManager"):SendKeyEvent(true, "T", false, r)
                task.wait()
                r, y = game, game
                r:service("VirtualInputManager"):SendKeyEvent(false, "T", false, y)
                return
              end
            end
          end
          if Settings["Auto Turn On V3 Near Door"] then
            if CheckMultiPlayerNearDoor() then
              local y, r = game, game
              y:service("VirtualInputManager"):SendKeyEvent(true, "T", false, r)
              task.wait()
              r, B = game, game
              r:service("VirtualInputManager"):SendKeyEvent(false, "T", false, B)
            end
          end
        end
      elseif getgenv().VerifyTrial then
        if not (Settings["Multi Trial"]) then
          if not (Settings["Auto Reset Character"]) then
            Settings["Auto Trial"] = false
            ToggleAutoTrial:SetStage(false)
          end
        end
        getgenv().VerifyTrial = false
      end
    end
  end
end, [12288] = function(y, y, y, y)
  return function()
    return function(y, r)
      local B, V = 1 / 0
      local g = 0
      for x, d in next, y, nil do
        local y = Vector3.new(d.X, 0, d.Z)
        local F = (Vector3.new(r.Position.X, 0, r.Position.Z) - y).Magnitude
        if B > F then
          B, V, g = F, d, x
        else
        end
      end
      return V, g
    end
  end
end, [15086] = function(y, y, y, y, y, y)
  return function(y, y)
    return function()
      if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage") then
        if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position).Magnitude <= 1000 then
          for y, y in pairs(game.Workspace.Enemies:GetChildren()) do
            if IsMobAlive(y) then
              if (y.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position).Magnitude <= 1000 then
                return y
              end
            end
          end
        end
      end
    end
  end
end, Oy = function(y, r, B, V, g, x, d, F, O)
  if V <= 15 then
    if V <= 14 then
      local s, a, e, e, w = 1 + r, (68 + O) % 256, 0, y[88], y.O1
      local P = y[63](x, 0 + s)
      e(w, 0, (y[94](y.D1[a], P, 1145324612)))
      w = y.M1[a]
      return 104, y[41](y.O1, B), r
    else
      local B = y[96](F, 3)
      local x, F, s, a, e = g - 128, (r - 128) * 128, 2097152 * (O - 128), (B % 128) * 16384, (B - (B % 128)) * 2097152
      return 60, (((a + F) + x) + e) + s, 4
    end
  elseif V <= 16 then
    return 149, 1 + g, r
  elseif V <= 17 then
    return 104, y:G1(g, O, 116), r
  else
    return ((d > 168) and 56) or 72, g, r
  end
end, [10797] = function(y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      if game.PlaceId ~= getgenv().CheckPlaceId2 then
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "TravelDressrosa"}))
        return
      end
      if ((game:GetService("Players").LocalPlayer.Data.Race.Value == "Ghoul") or (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "BuyCheck", 4, true) == 2)) or (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Change", 4, true) == 1) then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Plz Turn Off", ShowTime = 5})
        wait(5)
        return
      end
      if not (CheckCountItem("Ectoplasm", 100)) then
        local y = {"Ship Deckhand", "Ship Steward", "Ship Officer", "Ship Engineer"}
        local g = DetectMob(y)
        if g then
          while true do
            task.wait()
            sizepart(g)
            BringMob(g)
            UsedualFlock()
            ClickM1(g)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
            local x = IsMobAlive(g)
            if if x then not Settings["Auto Get Ghoul"] else not x then
              break
            end
          end
        elseif typeof(y) == "table" then
          if #B[5][B[4]] >= #y then
            B[5][B[4]] = {}
            return
          end
          local g = DetectPartSpawnMob(DetectNameTablePart(y))
          if g then
            table.insert(B[5][B[4]], DetectNameTablePart(y))
            while true do
              wait()
              toTarget(g.CFrame * CFrame.new(0, 60, 0))
              local B, x = g.Position, V.Character.HumanoidRootPart
              if (((B - x.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Auto Get Ghoul"] then
                break
              end
            end
            wait(1)
          end
        else
          local B = DetectPartSpawnMob(y, true)
          if B then
            Instance.new("IntValue", B).Name = "Ignored"
            while true do
              wait()
              toTarget(B.CFrame * CFrame.new(0, 60, 0))
              local g, x = B.Position, V.Character.HumanoidRootPart
              if (((g - x.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Auto Get Ghoul"] then
                break
              end
            end
            wait(1)
          else
            DeleteIgnoredMobSpawn()
          end
        end
        return
      end
      if DetectItemPlr("Hellfire Torch") then
        if (CFrame.new(918.615234, 122.202454, 33454.3789, -0.999998808, 0, 0.00172644004, 0, 1, 0, -0.00172644004, 0, -0.999998808).Position - V.Character.HumanoidRootPart.Position).Magnitude <= 8 then
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "Ectoplasm", [2] = "BuyCheck", [3] = 4}))
          v352 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 4)
        else
          toTarget(CFrame.new(918.615234, 122.202454, 33454.3789, -0.999998808, 0, 0.00172644004, 0, 1, 0, -0.00172644004, 0, -0.999998808))
        end
      else
        local y = CheckNameBoss("Cursed Captain")
        if y then
          while true do
            task.wait()
            sizepart(y)
            UsedualFlock()
            ClickM1(y)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
            local B = IsMobAlive(y)
            if if B then not Settings["Auto Get Ghoul"] else not B then
              break
            end
          end
          wait(5)
        else
          if Settings["Hop Server Get Ghoul"] then
            SpecialHop("Cursed Captain")
          end
          r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Wating Boss Spawn", ShowTime = 5})
          wait(5)
        end
      end
    end
  end
end, [2481] = function(y, y, y, y)
  return function()
    return function()
      local y, r, B = next, game.Workspace.Characters:GetChildren()
      local V = 0
      for g, x in y, r, B do
        g = GetOtherPlayerRaces()[x.Name]
        V = if g then if DetectNameAbility(x.HumanoidRootPart) then if (x.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][g .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude < 100 then V + 1 else V else V else V
      end
      if V >= 2 then
        return true
      end
    end
  end
end, a = function(y, r, B, V, g, x, d, F, O, s)
  if r <= 93 then
    if r <= 92 then
      local a = y[96](x, 2 + d)
      if 128 <= a then
        return 10, x, g, d, s, a
      else
        return 6, a, g, d, s, B
      end
    else
      return 167, x, g, d + 1, s, B
    end
  elseif r <= 94 then
    local a = g - 128
    return 167, x, (O * 128) + a, 2 + d, s, B
  elseif r <= 95 then
    return ((0 == g) and 150) or 157, x, g, d, s, B
  else
    local r = y[96](x, d + 3)
    local y, O, a, e = s - 128, 128 * (V - 128), 2097152 * (F - 128), (r % 128) * 16384
    local V = ((2097152 * (r - (r % 128))) + y) + ((O + e) + a)
    return 76, x, g, 4 + d, V, B
  end
end, s = function(y, r, B, V, g, x, d, F, O, s, a, e, w)
  if e <= 159 then
    if e <= 157 then
      return 1
    elseif e <= 158 then
      local P = y[96](x, a + 3)
      local b, M, R, j, N = g - 128, 128 * (O - 128), 2097152 * (r - 128), (P % 128) * 16384, P % 128
      local r = 2097152 * (P - N)
      N = (R + (b + M)) + (j + r)
      return 2, 27, B, 4 + a, V, d, s, F, N
    else
      local r = d - 128
      local O = (128 * w) + r
      return 2, 61, B, a + 2, V, O, s, F, g
    end
  elseif e <= 160 then
    return 2, 27, B, 1 + a, V, d, s, F, g
  elseif e <= 161 then
    local r, O, e = y[63](x, a), a + 4, 1 + 0
    local w = 1 - e
    return 2, 120, {r + 0, w, nil, e, B}, O, V, d, 1, {}, g
  else
    local r = y[96](x, 1 + a)
    return 2, ((128 > r) and 94) or 163, B, a, r, d, s, F, g
  end
end, [11] = function(y, y, y, y, y, y)
  return function(y, y)
    return function(y)
      local r = {}
      for B, B in pairs(game:GetService("Workspace"):WaitForChild("Enemies"):GetChildren()) do
        table.insert(r, B)
      end
      if y then
        for y, y in pairs(game:GetService("Workspace"):WaitForChild("Characters"):GetChildren()) do
          table.insert(r, y)
        end
      end
      return r
    end
  end
end, [759] = function(y, y, y, y, y, y)
  return function(y, r, r, r)
    local r = y[1]
    return function()
      if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") < 30 then
        local y = DetectEliteHunter()
        if string.find(GetQuestText(), y.Name, 1, true) then
          while true do
            task.wait()
            sizepart(y)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
            UsedualFlock()
            ClickM1(y)
            local B = IsMobAlive(y)
            if if B then not Settings["Auto Yama"] else not B then
              break
            end
          end
        else
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
        end
      else
        local y = game.Workspace.Map:FindFirstChild("Waterfall")
        if if y then not game.Workspace.Map.Waterfall:FindFirstChild("SealedKatana") else not y then
          toTarget((CFrame.new(5251.900390625, 17.18115234375, 453.6025390625)))
          return
        end
        if (game.Workspace.Map.Waterfall.SealedKatana.WorldPivot.Position - r.Character.HumanoidRootPart.Position).Magnitude > 50 then
          toTarget(game.Workspace.Map.Waterfall.SealedKatana.WorldPivot)
        elseif game.Workspace.Enemies:FindFirstChild("Ghost") then
          y = DetectMob("Ghost")
          if y then
            while true do
              task.wait()
              sizepart(y)
              BringMob(y)
              UsedualFlock()
              ClickM1(y)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              local r = IsMobAlive(y)
              if if r then not Settings["Auto Yama"] else not r then
                break
              end
            end
          end
        else
          fireclickdetector(workspace.Map.Waterfall.SealedKatana.Hitbox.ClickDetector)
        end
      end
    end
  end
end, [57] = string.sub, [7] = type, [8983] = function(y, r, B, V, g, x, d, F, O, s, a, e, e, e, w, P)
  local b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L, z, f, G = y[78], y[20], y[85], y.H1, y[39], y[73], y[109], y[94], y[96], y[88], y[63], y[84], y[60], y[91], y[79], y[48], y[90], y.b1, y[59]
  return function(T, E)
    local E, I, k, t, l, S, U, h, Q, H, v, Y, o, C, D, K, u, W, y1 = b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L, z, f, G
    return function(...)
      local b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L
      local z, f, G = s[1], s[2], E(g)
      local g, s
      if a == 218 then
        g, s = O, a
        while true do
          local r1 = e[g]
          if r1 < 90 then
            if r1 < 45 then
              if r1 < 22 then
                if r1 >= 11 then
                  if r1 >= 16 then
                    if r1 < 19 then
                      if r1 < 17 then
                        A += _
                        N = if _ <= 0 then A >= q else A <= q
                        if N then
                          G[d[g]] = A
                          g = B[g]
                        else
                          g = x[g]
                        end
                      else
                        if r1 == 18 then
                          N = B[g]
                          G[N], G[N + 1] = x[g], d[g]
                        else
                          G[x[g]] = G[d[g]] / B[g]
                        end
                      end
                    else
                      if r1 < 20 then
                        N = T[x[g]]
                        G[B[g]] = N[5][N[4]][G[d[g]]]
                      else
                        if r1 ~= 21 then
                          N = B[g]
                          G[N], G[N + 1] = d[g], G[x[g]]
                        else
                          N = x[g]
                          Z, M, c, X = G[N], G[N + 1], G[N + 2], G[N + 3]
                          G[N] = Z(M, c, X)
                        end
                      end
                    end
                  else
                    if r1 >= 13 then
                      if r1 >= 14 then
                        if r1 ~= 15 then
                          G[x[g]] = I(G[d[g]], B[g])
                        else
                          g = if G[x[g]] then B[g] else d[g]
                        end
                      else
                        A, q, _, b = p[6], p[9], p[8], p[5]
                        p = p[7]
                      end
                    else
                      if r1 ~= 12 then
                        N, Z = B[g], x[g]
                        M = {n = (Z - N) + 1}
                        k(G, N, Z, 1, M)
                        G[d[g]] = M
                      else
                        N = x[g]
                        G[N], G[N + 1] = r[g], G[B[g]]
                      end
                    end
                  end
                else
                  if r1 < 5 then
                    if r1 >= 2 then
                      if r1 >= 3 then
                        if r1 == 4 then
                          G[x[g]] = G[B[g]] % d[g]
                        else
                          g = if G[B[g]] <= G[x[g]] then g else d[g]
                        end
                      else
                        N = B[g]
                        G[N], G[N + 1] = G[x[g]], r[g]
                      end
                    else
                      if r1 == 1 then
                        G[x[g]] = G[B[g]]
                      else
                        g = if G[x[g]] then B[g] else d[g]
                      end
                    end
                  else
                    if r1 < 8 then
                      if r1 >= 6 then
                        if r1 ~= 7 then
                          G[d[g]] = G[x[g]] <= B[g]
                        else
                          G[B[g]] = t[V[g]]
                        end
                      else
                        local B1, V1, g1 = d[g], B[g], V[g]
                        local x1, d1 = l(V1, 4294967295), l(g1, 4294967295)
                        local F1, O1, s1, a1 = l(x1, 65535), I(x1, 16), l(d1, 65535), I(d1, 16)
                        g1 = l((F1 * s1) + S(l((F1 * a1) + (O1 * s1), 65535), 16), 4294967295)
                        V1 = nil
                        repeat
                          F1 = g1 % 4294967296
                          if F1 ~= F1 then
                            V1 = 0
                            break
                          end
                          V1 = F1 - (F1 % 1)
                        until true
                        G[B1] = V1
                      end
                    elseif r1 < 9 then
                      if J then
                        for B1 in U, J, nil do
                          local V1 = J[B1]
                          if V1 then
                            V1[5] = V1
                            V1[6] = G[B1]
                            V1[4] = 6
                            J[B1] = nil
                          end
                        end
                      end
                      if R then
                        for B1, V1 in U, R, nil do
                          local g1 = V1[6]
                          if R then
                            V1 = R[B1]
                            if V1 then
                              local x1 = E(g1)
                              k(G, B1, (B1 + g1) - 1, 1, x1)
                              V1[5] = x1
                              V1[4] = 1
                              R[B1] = nil
                            end
                          end
                        end
                      end
                      return G[B[g]]
                    elseif r1 == 10 then
                      G[d[g]] = G[B[g]] % G[x[g]]
                    else
                      G[x[g]] = G[d[g]][P[g]]
                    end
                  end
                end
              else
                if r1 < 33 then
                  if r1 < 27 then
                    if r1 < 24 then
                      if r1 ~= 23 then
                        local B1, V1, g1 = x[g], G[d[g]], B[g]
                        local x1, d1 = l(V1, 4294967295), l(g1, 4294967295)
                        local F1, O1, s1, a1 = l(x1, 65535), I(x1, 16), l(d1, 65535), I(d1, 16)
                        g1 = l((F1 * s1) + S(l((F1 * a1) + (O1 * s1), 65535), 16), 4294967295)
                        V1 = nil
                        repeat
                          a1 = g1 % 4294967296
                          if a1 ~= a1 then
                            V1 = 0
                            break
                          end
                          V1 = a1 - (a1 % 1)
                        until true
                        G[B1] = V1
                      else
                        N = B[g]
                        G[N], G[N + 1] = r[g], V[g]
                      end
                    else
                      if r1 >= 25 then
                        if r1 ~= 26 then
                          if J then
                            for B1 in U, J, nil do
                              local V1 = J[B1]
                              if V1 then
                                V1[5] = V1
                                V1[6] = G[B1]
                                V1[4] = 6
                                J[B1] = nil
                              end
                            end
                          end
                          if R then
                            for B1, V1 in U, R, nil do
                              local g1 = V1[6]
                              if R then
                                V1 = R[B1]
                                if V1 then
                                  local x1, d1 = (B1 + g1) - 1, E(g1)
                                  k(G, B1, x1, 1, d1)
                                  V1[5] = d1
                                  V1[4] = 1
                                  R[B1] = nil
                                end
                              end
                            end
                          end
                          return P[g]
                        else
                          G[B[g]] = G[d[g]] == V[g]
                        end
                      else
                        G[B[g]](r[g], V[g])
                      end
                    end
                  else
                    if r1 >= 30 then
                      if r1 >= 31 then
                        if r1 ~= 32 then
                          t[V[g]][G[d[g]]] = G[B[g]]
                        else
                          if J then
                            for B1 in U, J, nil do
                              local V1 = J[B1]
                              if V1 then
                                V1[5] = V1
                                V1[6] = G[B1]
                                V1[4] = 6
                                J[B1] = nil
                              end
                            end
                          end
                          if R then
                            for B1, V1 in U, R, nil do
                              local g1 = V1[6]
                              if R then
                                V1 = R[B1]
                                if V1 then
                                  local x1 = E(g1)
                                  k(G, B1, (B1 + g1) - 1, 1, x1)
                                  V1[5] = x1
                                  V1[4] = 1
                                  R[B1] = nil
                                end
                              end
                            end
                          end
                          return G[B[g]](G[d[g]])
                        end
                      else
                        G[B[g]] = G[x[g]] > d[g]
                      end
                    elseif r1 < 28 then
                      G[d[g]] = G[B[g]] - x[g]
                    elseif r1 ~= 29 then
                      G[B[g]] = l(G[d[g]], x[g])
                    else
                      G[d[g]] = T[B[g]][V[g]]
                    end
                  end
                else
                  if r1 < 39 then
                    if r1 >= 36 then
                      if r1 >= 37 then
                        if r1 ~= 38 then
                          if J then
                            for B1 in U, J, nil do
                              local V1 = J[B1]
                              if V1 then
                                V1[5] = V1
                                V1[6] = G[B1]
                                V1[4] = 6
                                J[B1] = nil
                              end
                            end
                          end
                          if R then
                            for B1, V1 in U, R, nil do
                              local g1 = V1[6]
                              if R then
                                V1 = R[B1]
                                if V1 then
                                  local x1 = E(g1)
                                  k(G, B1, (B1 + g1) - 1, 1, x1)
                                  V1[5] = x1
                                  V1[4] = 1
                                  R[B1] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]]()
                        else
                          g = if x[g] < G[d[g]] then g else B[g]
                        end
                      else
                        z = G[d[g]]
                      end
                    else
                      if r1 < 34 then
                        G[B[g]] = S(G[x[g]], d[g])
                      elseif r1 ~= 35 then
                        G[B[g]] = #G[x[g]]
                      else
                        local B1, V1, g1 = x[g], h(B[g], (l(h(z, (l(I(z, 29), 7))), 536870911))), w[5]
                        local x1 = h(g1[B1], 504006457)
                        g1[B1] = x1
                        B1, g1 = w[4], x1 + 1
                        x1 = Q(B1, g1)
                        local d1, F1
                        if x1 < 128 then
                          d1, F1 = x1, g1 + 1
                        else
                          local O1 = Q(B1, g1 + 1)
                          if O1 < 128 then
                            d1, F1 = (x1 - 128) + (O1 * 128), g1 + 2
                          else
                            local s1 = Q(B1, g1 + 2)
                            if s1 < 128 then
                              d1, F1 = (((x1 - 128) * 128) + (O1 - 128)) + (s1 * 16384), g1 + 3
                            else
                              local a1 = Q(B1, g1 + 3)
                              d1, F1 = ((((x1 - 128) + ((O1 - 128) * 128)) + ((s1 - 128) * 2097152)) + ((a1 % 128) * 16384)) + ((a1 - (a1 % 128)) * 2097152), g1 + 4
                            end
                          end
                        end
                        x1, g1 = V1 * 16843009, F1 + d1
                        local O1 = g1 - (d1 % 4)
                        for d1 = F1, O1 - 1, 4 do
                          H(B1, d1, (h(v(B1, d1), x1)))
                        end
                        for x1 = O1, g1 - 1, 1 do
                          Y(B1, x1, (h(Q(B1, x1), V1)))
                        end
                        x[g] = 161
                        B[g] = 43
                        d[g] = 224
                        e[g] = 86
                      end
                    end
                  else
                    if r1 >= 42 then
                      if r1 < 43 then
                        N = B[g]
                        local B1, V1, g1 = A()
                        if B1 then
                          G[N] = V1
                          G[N + 1] = g1
                          g = d[g]
                        else
                          g = x[g]
                        end
                        Z, M, c = B1, V1, g1
                      else
                        if r1 == 44 then
                          G[x[g]] = d[g]
                        else
                          G[d[g]] = h(G[x[g]], P[g])
                        end
                      end
                    else
                      if r1 >= 40 then
                        if r1 == 41 then
                          G[d[g]], G[x[g]] = G[B[g]]()
                        else
                          G[x[g]] = G[d[g]] + P[g]
                        end
                      else
                        G[B[g]] = G[d[g]] ~= V[g]
                      end
                    end
                  end
                end
              end
            else
              if r1 < 67 then
                if r1 >= 56 then
                  if r1 < 61 then
                    if r1 >= 58 then
                      if r1 >= 59 then
                        if r1 == 60 then
                          G[d[g]] = G[B[g]] * V[g]
                        else
                          g = if G[B[g]] < G[x[g]] then g else d[g]
                        end
                      else
                        G[x[g]] = P[g] - G[d[g]]
                      end
                    else
                      local B1 = g
                      if r1 == 57 then
                        s = B[B1]
                        g = x[B1] + 1
                        break
                      else
                        G[d[B1]] = V[B1] .. G[B[B1]]
                      end
                      g = B1
                    end
                  else
                    if r1 >= 64 then
                      if r1 >= 65 then
                        if r1 ~= 66 then
                          g = if G[d[g]] <= V[g] then g else B[g]
                        else
                          local B1, V1, g1 = x[g], B[g], w[5]
                          local x1 = h(g1[B1], 504006457)
                          g1[B1] = x1
                          B1, g1 = w[4], x1 + 1
                          x1 = Q(B1, g1)
                          local d1, F1
                          if x1 < 128 then
                            d1, F1 = x1, g1 + 1
                          else
                            local O1 = Q(B1, g1 + 1)
                            if O1 < 128 then
                              d1, F1 = (x1 - 128) + (O1 * 128), g1 + 2
                            else
                              local s1 = Q(B1, g1 + 2)
                              if s1 < 128 then
                                d1, F1 = (((x1 - 128) * 128) + (O1 - 128)) + (s1 * 16384), g1 + 3
                              else
                                local a1 = Q(B1, g1 + 3)
                                d1, F1 = ((((x1 - 128) + ((O1 - 128) * 128)) + ((s1 - 128) * 2097152)) + ((a1 % 128) * 16384)) + ((a1 - (a1 % 128)) * 2097152), g1 + 4
                              end
                            end
                          end
                          g1, x1 = V1 * 16843009, F1 + d1
                          local O1 = x1 - (d1 % 4)
                          for d1 = F1, O1 - 1, 4 do
                            H(B1, d1, (h(v(B1, d1), g1)))
                          end
                          for g1 = O1, x1 - 1, 1 do
                            Y(B1, g1, (h(Q(B1, g1), V1)))
                          end
                          x[g] = 45
                          B[g] = 168
                          d[g] = 71
                          e[g] = 86
                        end
                      else
                        if J then
                          for B1 in U, J, nil do
                            local V1 = J[B1]
                            if V1 then
                              V1[5] = V1
                              V1[6] = G[B1]
                              V1[4] = 6
                              J[B1] = nil
                            end
                          end
                        end
                        if R then
                          for B1, V1 in U, R, nil do
                            local g1 = V1[6]
                            if R then
                              V1 = R[B1]
                              if V1 then
                                local x1 = E(g1)
                                k(G, B1, (B1 + g1) - 1, 1, x1)
                                V1[5] = x1
                                V1[4] = 1
                                R[B1] = nil
                              end
                            end
                          end
                        end
                        return G[x[g]], P[g]
                      end
                    else
                      if r1 >= 62 then
                        if r1 ~= 63 then
                          N, Z, M = B[g], d[g], x[g]
                          c, X = G[N], N + Z
                          m = G[X]
                          k(G, N + 1, X - 1, M + 1, c)
                          k(m, 1, m.n, M + Z, c)
                        else
                          G[x[g]] = o(G[d[g]](C(G[B[g]], 1, G[B[g]].n)))
                        end
                      else
                        G[d[g]] = B[g] * G[x[g]]
                      end
                    end
                  end
                else
                  if r1 < 50 then
                    if r1 < 47 then
                      if r1 == 46 then
                        local B1, V1, g1 = d[g], G[B[g]]
                        repeat
                          local x1 = V1 % 4294967296
                          if x1 ~= x1 then
                            g1 = 0
                            break
                          end
                          g1 = x1 - (x1 % 1)
                        until true
                        G[B1] = g1
                      else
                        G[d[g]] = G[x[g]](G[B[g]])
                      end
                    else
                      if r1 >= 48 then
                        if r1 == 49 then
                          G[d[g]](C(G[x[g]], 1, G[x[g]].n))
                        else
                          G[x[g]] = G[B[g]] / G[d[g]]
                        end
                      else
                        local B1
                        local V1 = r[g]
                        if V1 then
                          local g1 = #V1 / 3
                          if g1 > 0 then
                            B1 = {}
                            local x1, d1 = J, R
                            for F1 = 1, g1, 1 do
                              local g1 = (F1 - 1) * 3
                              local O1, s1 = V1[g1 + 3], V1[g1 + 2]
                              if O1 == 3 then
                                x1 = x1 or {}
                                local a1 = x1[s1]
                                if a1 then
                                else
                                  a1 = {[4] = s1, [5] = G}
                                  x1[s1] = a1
                                end
                                B1[F1] = a1
                              else
                                if O1 == 2 then
                                  B1[F1] = G[s1]
                                else
                                  if O1 == 1 then
                                    B1[F1] = T[s1]
                                  else
                                    if O1 == 0 then
                                      d1 = d1 or {}
                                      local O1 = d1[s1]
                                      if O1 then
                                      else
                                        O1 = {[6] = V1[g1 + 1], [5] = G, [4] = s1}
                                        d1[s1] = O1
                                      end
                                      B1[F1] = O1
                                    else
                                    end
                                  end
                                end
                              end
                            end
                            J, R = x1, d1
                          else
                          end
                        else
                        end
                        G[B[g]] = V[g](B1)
                        N = B1
                      end
                    end
                  else
                    if r1 >= 53 then
                      if r1 < 54 then
                        N, Z = d[g], G[B[g]]
                        G[N + 1] = Z
                        G[N] = Z[V[g]]
                        G[x[g + 1]] = G[B[g + 1]]
                        G[x[g + 2]] = P[g + 2]
                        G[x[g + 3]] = G[B[g + 3]]
                        g = g + 3
                      else
                        if r1 ~= 55 then
                          N = T[x[g]]
                          G[d[g]] = N[5][N[4]][P[g]]
                        else
                          Z, N = x[g], d[g] + 1
                          for B1 = 1, B[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            x[N] = h(x[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            d[N] = h(d[N], (l(I(Z, 14), 127)))
                            e[N] = h(e[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          e[g] = 86
                        end
                      end
                    else
                      if r1 < 51 then
                        N, Z, M = B[g], {...}, x[g]
                        k(Z, 1, N - 1, M, G)
                        G[(M + N) - 1] = o(D(N, ...))
                      else
                        if r1 == 52 then
                          G[d[g]][G[B[g]]] = G[x[g]]
                        else
                          N = B[g]
                          G[N], G[N + 1] = V[g], d[g]
                        end
                      end
                    end
                  end
                end
              else
                if r1 >= 78 then
                  if r1 < 84 then
                    if r1 < 81 then
                      if r1 >= 79 then
                        if r1 == 80 then
                          if J then
                            for D in U, J, nil do
                              local B1 = J[D]
                              if B1 then
                                B1[5] = B1
                                B1[6] = G[D]
                                B1[4] = 6
                                J[D] = nil
                              end
                            end
                          end
                          if R then
                            for D, B1 in U, R, nil do
                              local V1 = B1[6]
                              if R then
                                B1 = R[D]
                                if B1 then
                                  local g1, x1 = (D + V1) - 1, E(V1)
                                  k(G, D, g1, 1, x1)
                                  B1[5] = x1
                                  B1[4] = 1
                                  R[D] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]](G[B[g]], r[g])
                        else
                          if J then
                            for D in U, J, nil do
                              local B1 = J[D]
                              if B1 then
                                B1[5] = B1
                                B1[6] = G[D]
                                B1[4] = 6
                                J[D] = nil
                              end
                            end
                          end
                          if R then
                            for D, B1 in U, R, nil do
                              local V1 = B1[6]
                              if R then
                                B1 = R[D]
                                if B1 then
                                  local g1, x1 = (D + V1) - 1, E(V1)
                                  k(G, D, g1, 1, x1)
                                  B1[5] = x1
                                  B1[4] = 1
                                  R[D] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]](G[B[g]], G[d[g]])
                        end
                      else
                        G[B[g]] = G[d[g]]()
                      end
                    else
                      if r1 >= 82 then
                        if r1 ~= 83 then
                          G[d[g]] = h(G[B[g]], x[g])
                        else
                          g = B[g]
                        end
                      else
                        G[x[g]] = G[B[g]]
                        G[x[g + 1]] = P[g + 1]
                        G[x[g + 2]] = G[B[g + 2]]
                        N = x[g + 3]
                        Z, M, c = G[N], G[N + 1], G[N + 2]
                        G[N] = Z(M, c)
                        g = g + 3
                      end
                    end
                  else
                    if r1 < 87 then
                      if r1 >= 85 then
                        if r1 ~= 86 then
                          G[x[g]] = G[d[g]](P[g])
                        end
                      else
                        G[d[g]] = not G[x[g]]
                      end
                    elseif r1 < 88 then
                      G[x[g]](r[g], C(G[B[g]], 1, G[B[g]].n))
                    elseif r1 ~= 89 then
                      G[x[g]] = G[B[g]] .. r[g]
                    else
                      G[d[g]] = h(P[g], V[g])
                    end
                  end
                else
                  if r1 < 72 then
                    if r1 < 69 then
                      if r1 == 68 then
                        G[d[g]] = G[B[g]] >= x[g]
                      else
                        G[B[g]] = l(G[x[g]], r[g])
                      end
                    else
                      if r1 < 70 then
                        G[x[g]][r[g]] = B[g]
                      else
                        if r1 == 71 then
                          G[x[g]] = G[B[g]] * d[g]
                        else
                          N, Z, M = x[g], d[g], B[g]
                          c, X, m = (N + M) - 1, N + Z, o(G[N](C(G, N + 1, N + Z)))
                          k(m, 1, M, N, G)
                        end
                      end
                    end
                  else
                    if r1 >= 75 then
                      if r1 < 76 then
                        G[B[g]] = G[x[g]][G[d[g]]]
                      elseif r1 ~= 77 then
                        local D, B1, V1 = x[g], G[B[g]], G[d[g]]
                        local g1, x1 = l(B1, 4294967295), l(V1, 4294967295)
                        local B1, d1, F1, O1 = l(g1, 65535), I(g1, 16), l(x1, 65535), I(x1, 16)
                        V1 = l((B1 * F1) + S(l((B1 * O1) + (d1 * F1), 65535), 16), 4294967295)
                        O1 = nil
                        repeat
                          B1 = V1 % 4294967296
                          if B1 ~= B1 then
                            O1 = 0
                            break
                          end
                          O1 = B1 - (B1 % 1)
                        until true
                        G[D] = O1
                      else
                        G[x[g]] = K(G[d[g]], G[B[g]])
                      end
                    elseif r1 < 73 then
                      G[x[g]] = K(G[B[g]], r[g])
                    elseif r1 ~= 74 then
                      if J then
                        for D in U, J, nil do
                          local B1 = J[D]
                          if B1 then
                            B1[5] = B1
                            B1[6] = G[D]
                            B1[4] = 6
                            J[D] = nil
                          end
                        end
                      end
                      if R then
                        for D, B1 in U, R, nil do
                          local V1 = B1[6]
                          if R then
                            B1 = R[D]
                            if B1 then
                              local g1 = E(V1)
                              k(G, D, (D + V1) - 1, 1, g1)
                              B1[5] = g1
                              B1[4] = 1
                              R[D] = nil
                            end
                          end
                        end
                      end
                      return G[x[g]], G[B[g]]
                    else
                      local D, B1, V1 = x[g], h(B[g], (l(h(f, (l(I(f, 29), 7))), 536870911))), w[5]
                      local g1 = h(V1[D], 504006457)
                      V1[D] = g1
                      V1, D = w[4], g1 + 1
                      g1 = Q(V1, D)
                      local x1, d1
                      if g1 < 128 then
                        x1, d1 = g1, D + 1
                      else
                        local F1 = Q(V1, D + 1)
                        if F1 < 128 then
                          x1, d1 = (g1 - 128) + (F1 * 128), D + 2
                        else
                          local O1 = Q(V1, D + 2)
                          if O1 < 128 then
                            x1, d1 = (((g1 - 128) * 128) + (F1 - 128)) + (O1 * 16384), D + 3
                          else
                            local s1 = Q(V1, D + 3)
                            x1, d1 = ((((g1 - 128) + ((F1 - 128) * 128)) + ((O1 - 128) * 2097152)) + ((s1 % 128) * 16384)) + ((s1 - (s1 % 128)) * 2097152), D + 4
                          end
                        end
                      end
                      g1, D = B1 * 16843009, d1 + x1
                      local F1 = D - (x1 % 4)
                      for x1 = d1, F1 - 1, 4 do
                        H(V1, x1, (h(v(V1, x1), g1)))
                      end
                      for g1 = F1, D - 1, 1 do
                        Y(V1, g1, (h(Q(V1, g1), B1)))
                      end
                      x[g] = 210
                      B[g] = 129
                      d[g] = 186
                      e[g] = 86
                    end
                  end
                end
              end
            end
          else
            if r1 < 135 then
              if r1 < 112 then
                if r1 >= 101 then
                  if r1 < 106 then
                    if r1 < 103 then
                      if r1 ~= 102 then
                        G[B[g]](V[g], G[d[g]])
                      else
                        G[d[g]][P[g]] = G[x[g]]
                      end
                    else
                      if r1 >= 104 then
                        if r1 == 105 then
                          T[d[g]][V[g]] = B[g]
                        else
                          t[r[g]][V[g]] = G[B[g]]
                        end
                      else
                        N = T[d[g]]
                        N[5][N[4]] = P[g]
                      end
                    end
                  else
                    if r1 < 109 then
                      if r1 < 107 then
                        G[d[g]] = o(G[B[g]]())
                      elseif r1 ~= 108 then
                        G[d[g]] = G[x[g]](C(G[B[g]], 1, G[B[g]].n))
                      else
                        G[B[g]] = G[d[g]] - V[g]
                      end
                    else
                      if r1 < 110 then
                        if J then
                          local D = x[g]
                          local B1 = J[D]
                          if B1 then
                            B1[5] = B1
                            B1[6] = G[D]
                            B1[4] = 6
                            J[D] = nil
                          end
                        end
                      else
                        if r1 == 111 then
                          G[x[g]] = G[B[g]] ~= G[d[g]]
                        else
                          g = if G[B[g]] < r[g] then g else x[g]
                        end
                      end
                    end
                  end
                else
                  if r1 >= 95 then
                    if r1 < 98 then
                      if r1 < 96 then
                        N = B[g]
                        G[N], G[N + 1] = G[x[g]], d[g]
                      else
                        if r1 == 97 then
                          G[d[g]] = l(G[B[g]], G[x[g]])
                        else
                          G[x[g]] = G[d[g]] == G[B[g]]
                        end
                      end
                    else
                      if r1 >= 99 then
                        if r1 == 100 then
                          Z, N = (h(B[g], (l(h(z, (l(I(z, 29), 7))), 536870911)))), x[g] + 1
                          for D = 1, d[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            x[N] = h(x[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            d[N] = h(d[N], (l(I(Z, 14), 127)))
                            e[N] = h(e[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          e[g] = 86
                        else
                          if J then
                            local D = B[g]
                            local B1 = J[D]
                            if B1 then
                              B1[5] = B1
                              B1[6] = G[D]
                              B1[4] = 6
                              J[D] = nil
                            end
                            D = x[g]
                            B1 = J[D]
                            if B1 then
                              B1[5] = B1
                              B1[6] = G[D]
                              B1[4] = 6
                              J[D] = nil
                            end
                            B1 = d[g]
                            D = J[B1]
                            if D then
                              D[5] = D
                              D[6] = G[B1]
                              D[4] = 6
                              J[B1] = nil
                            end
                          end
                        end
                      else
                        G[d[g]] = B[g] + G[x[g]]
                      end
                    end
                  else
                    if r1 >= 92 then
                      if r1 < 93 then
                        G[x[g]] = G[d[g]] == B[g]
                      else
                        if r1 ~= 94 then
                          N = x[g]
                          G[N], G[N + 1] = G[d[g]], G[B[g]]
                        else
                          N = x[g]
                          Z, M, c = G[N], G[N + 1], G[N + 2]
                          G[N] = Z(M, c)
                        end
                      end
                    else
                      if r1 == 91 then
                        G[x[g]](G[d[g]], G[B[g]])
                      else
                        N = B[g]
                        G[N], G[N + 1] = d[g], V[g]
                      end
                    end
                  end
                end
              else
                if r1 < 123 then
                  if r1 >= 117 then
                    if r1 < 120 then
                      local D, B1, V1 = N, Z, M
                      if r1 >= 118 then
                        if r1 ~= 119 then
                          G[x[g]][G[d[g]]] = P[g]
                        else
                          G[B[g]] = K(G[d[g]], x[g])
                        end
                      else
                        N = x[g]
                        M = N + d[g]
                        if J then
                          for g1 in U, J, nil do
                            local x1 = J[g1]
                            if x1 then
                              x1[5] = x1
                              x1[6] = G[g1]
                              x1[4] = 6
                              J[g1] = nil
                            end
                          end
                        end
                        if R then
                          for g1, x1 in U, R, nil do
                            local d1 = x1[6]
                            if R then
                              x1 = R[g1]
                              if x1 then
                                local F1 = E(d1)
                                k(G, g1, (g1 + d1) - 1, 1, F1)
                                x1[5] = F1
                                x1[4] = 1
                                R[g1] = nil
                              end
                            end
                          end
                        end
                        return G[N](C(G, N + 1, M))
                      end
                      N, Z, M = D, B1, V1
                    else
                      if r1 < 121 then
                        N, Z, M, c = h(z, l(I(z, 14), 262143), (l(I(z, 28), 15))), d[g], x[g], B[g]
                        X = ((Z < 2097152) and 7) or 14
                        m, L = l(Z, S(1, X) - 1), I(Z, X)
                        B[g] = h(c, 80, (l(I(N, 7), 127)))
                        e[g] = h(L, 5, (l(I(N, 21), 127)))
                        d[g] = h(m, 45, (l(I(N, 14), 127)))
                        x[g] = h(M, 49, (l(N, 127)))
                        g = g - 1
                      else
                        if r1 == 122 then
                          G[x[g]] = G[B[g]] + G[d[g]]
                        else
                          G[x[g]] = G[B[g]] // d[g]
                        end
                      end
                    end
                  else
                    if r1 < 114 then
                      if r1 == 113 then
                        g = if x[g] <= G[d[g]] then g else B[g]
                      else
                        G[x[g]] = r[g] + G[B[g]]
                      end
                    else
                      if r1 < 115 then
                        g = if G[B[g]] < x[g] then g else d[g]
                      else
                        if r1 ~= 116 then
                          T[x[g]][r[g]] = G[B[g]]
                        else
                          g = G[B[g]]
                        end
                      end
                    end
                  end
                else
                  if r1 >= 129 then
                    if r1 >= 132 then
                      if r1 < 133 then
                        if J then
                          for D in U, J, nil do
                            local B1 = J[D]
                            if B1 then
                              B1[5] = B1
                              B1[6] = G[D]
                              B1[4] = 6
                              J[D] = nil
                            end
                          end
                        end
                        if R then
                          for D, B1 in U, R, nil do
                            local V1 = B1[6]
                            if R then
                              B1 = R[D]
                              if B1 then
                                local g1, x1 = (D + V1) - 1, E(V1)
                                k(G, D, g1, 1, x1)
                                B1[5] = x1
                                B1[4] = 1
                                R[D] = nil
                              end
                            end
                          end
                        end
                        return
                      elseif r1 == 134 then
                        G[B[g]] = G[d[g]] ~= x[g]
                      else
                        G[x[g]](G[d[g]], C(G[B[g]], 1, G[B[g]].n))
                      end
                    elseif r1 < 130 then
                      G[x[g]] = P[g]
                    elseif r1 == 131 then
                      G[d[g]] = P[g] / G[x[g]]
                    else
                      G[B[g]](r[g])
                    end
                  else
                    if r1 >= 126 then
                      if r1 >= 127 then
                        if r1 == 128 then
                          G[B[g]] = {}
                        else
                          g = if G[x[g]] <= d[g] then g else B[g]
                        end
                      else
                        G[x[g]] = T[B[g]][G[d[g]]]
                      end
                    else
                      if r1 >= 124 then
                        if r1 == 125 then
                          N = T[B[g]]
                          N[5][N[4]][V[g]] = r[g]
                        else
                          local D, B1, V1 = B[g], V[g], G[d[g]]
                          local g1, x1 = l(B1, 4294967295), l(V1, 4294967295)
                          local d1, F1, O1, s1 = l(g1, 65535), I(g1, 16), l(x1, 65535), I(x1, 16)
                          V1 = l((d1 * O1) + S(l((d1 * s1) + (F1 * O1), 65535), 16), 4294967295)
                          B1 = nil
                          repeat
                            d1 = V1 % 4294967296
                            if d1 ~= d1 then
                              B1 = 0
                              break
                            end
                            B1 = d1 - (d1 % 1)
                          until true
                          G[D] = B1
                        end
                      else
                        G[d[g]] = o(G[x[g]](G[B[g]]))
                      end
                    end
                  end
                end
              end
            else
              local D
              if r1 < 158 then
                if r1 >= 146 then
                  if r1 >= 152 then
                    if r1 < 155 then
                      if r1 < 153 then
                        g = if V[g] <= G[B[g]] then g else d[g]
                      else
                        if r1 ~= 154 then
                          N, Z = {...}, x[g]
                          k(N, 1, B[g], Z, G)
                        else
                          G[B[g]] = G[d[g]] - G[x[g]]
                        end
                      end
                    else
                      if r1 < 156 then
                        N, Z, M, c = d[g], B[g], x[g], h(z, l(I(z, 14), 262143), (l(I(z, 28), 15)))
                        X = ((Z < 16384) and 7) or (((Z < 2097152) and 14) or 21)
                        m, L = I(Z, X), l(Z, S(1, X) - 1)
                        d[g] = h(N, 36, (l(I(c, 14), 127)))
                        e[g] = h(m, 111, (l(I(c, 21), 127)))
                        B[g] = h(L, 23, (l(I(c, 7), 127)))
                        x[g] = h(M, 108, (l(c, 127)))
                        g = g - 1
                      else
                        if r1 ~= 157 then
                          N, Z = d[g], G[B[g]]
                          G[N + 1] = Z
                          G[N] = Z[V[g]]
                        else
                          G[x[g]] = G[B[g]] * G[d[g]]
                        end
                      end
                    end
                  else
                    if r1 < 149 then
                      if r1 < 147 then
                        g = if G[B[g]] ~= V[g] then d[g] else g
                      else
                        if r1 == 148 then
                          G[B[g]] = h(G[x[g]], G[d[g]])
                        else
                          N, Z, M = B[g], d[g], x[g]
                          c = G[N]
                          k(G, N + 1, N + Z, M + 1, c)
                        end
                      end
                    else
                      if r1 >= 150 then
                        if r1 == 151 then
                          G[d[g]] = G[B[g]] < G[x[g]]
                        else
                          if J then
                            for B1 in U, J, nil do
                              local V1 = J[B1]
                              if V1 then
                                V1[5] = V1
                                V1[6] = G[B1]
                                V1[4] = 6
                                J[B1] = nil
                              end
                            end
                          end
                          if R then
                            for B1, V1 in U, R, nil do
                              local g1 = V1[6]
                              if R then
                                V1 = R[B1]
                                if V1 then
                                  local x1 = E(g1)
                                  k(G, B1, (B1 + g1) - 1, 1, x1)
                                  V1[5] = x1
                                  V1[4] = 1
                                  R[B1] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]](r[g])
                        end
                      else
                        G[d[g]](G[x[g]])
                      end
                    end
                  end
                else
                  if r1 >= 140 then
                    if r1 < 143 then
                      if r1 >= 141 then
                        if r1 ~= 142 then
                          D = p
                          p, N, Z = {[8] = _, [5] = b, [9] = q, [7] = D, [6] = A}, B[g], u(W)
                          Z(y, G[N], G[N + 1], G[N + 2])
                          b = d[g]
                          g, A = x[g], Z
                        else
                          G[x[g]] = G[B[g]][d[g]]
                        end
                      else
                        f = G[B[g]]
                      end
                    else
                      if r1 >= 144 then
                        if r1 ~= 145 then
                          G[d[g]] = G[x[g]] % P[g]
                        else
                          G[B[g]]()
                        end
                      else
                        G[B[g]] = G[d[g]] .. G[x[g]]
                      end
                    end
                  else
                    if r1 < 137 then
                      if r1 == 136 then
                        N, Z, M = d[g], B[g], x[g]
                        c, X = (N + M) - 1, N + Z
                        m = G[X]
                        L = m.n
                        j = (Z + L) - 1
                        m.n = j
                        k(m, 1, L, Z, m)
                        k(G, N + 1, X - 1, 1, m)
                        n = o(G[N](C(m, 1, m.n)))
                        k(n, 1, M, N, G)
                      else
                        g = if P[g] < G[x[g]] then g else d[g]
                      end
                    else
                      if r1 < 138 then
                        G[B[g]] = y[x[g]]
                      else
                        if r1 ~= 139 then
                          G[x[g]] = B[g] - G[d[g]]
                        else
                          g = if G[x[g]] ~= d[g] then B[g] else g
                        end
                      end
                    end
                  end
                end
              else
                if r1 >= 169 then
                  if r1 >= 175 then
                    if r1 >= 178 then
                      if r1 < 179 then
                        g = if G[x[g]] ~= G[B[g]] then d[g] else g
                      else
                        if r1 ~= 180 then
                          G[x[g]][P[g]] = r[g]
                        else
                          G[d[g]] = y1(G[x[g]])
                        end
                      end
                    else
                      if r1 >= 176 then
                        if r1 ~= 177 then
                          G[B[g]] = z
                        else
                          G[B[g]] = -G[d[g]]
                        end
                      else
                        G[d[g]] = f
                      end
                    end
                  else
                    if r1 < 172 then
                      if r1 < 170 then
                        D = p
                        p, N = {[8] = _, [5] = b, [9] = q, [7] = D, [6] = A}, B[g]
                        _, q = G[N + 2] + 0, G[N + 1] + 0
                        A = G[N] - _
                        g = x[g]
                      else
                        if r1 == 171 then
                          G[d[g]] = o(G[B[g]](V[g]))
                        else
                          t[P[g]] = V[g]
                        end
                      end
                    else
                      if r1 < 173 then
                        G[B[g]](G[d[g]], V[g])
                      elseif r1 == 174 then
                        G[x[g]] = T[d[g]]
                      else
                        G[d[g]] = G[B[g]] < x[g]
                      end
                    end
                  end
                else
                  if r1 >= 163 then
                    if r1 >= 166 then
                      if r1 < 167 then
                        G[B[g]] = t[V[g]][G[d[g]]]
                      else
                        if r1 ~= 168 then
                          t[P[g]] = G[d[g]]
                        else
                          N = T[d[g]]
                          G[x[g]] = N[5][N[4]]
                        end
                      end
                    else
                      if r1 < 164 then
                        N = T[x[g]]
                        N[5][N[4]] = G[d[g]]
                      else
                        if r1 == 165 then
                          G[d[g]][x[g]] = P[g]
                        else
                          Z, N = (h(B[g], (l(h(f, (l(I(f, 29), 7))), 536870911)))), x[g] + 1
                          for D = 1, d[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            x[N] = h(x[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            d[N] = h(d[N], (l(I(Z, 14), 127)))
                            e[N] = h(e[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          e[g] = 86
                        end
                      end
                    end
                  else
                    if r1 >= 160 then
                      if r1 >= 161 then
                        if r1 == 162 then
                          G[d[g]] = G[x[g]] // G[B[g]]
                        else
                          G[d[g]] = G[B[g]] + x[g]
                        end
                      else
                        N, Z, M = d[g], x[g], B[g]
                        c = N + Z
                        G[N] = o(G[N](C(G, N + 1, c)))
                      end
                    else
                      if r1 ~= 159 then
                        T[x[g]][P[g]] = r[g]
                      else
                        G[x[g]] = t[P[g]][r[g]]
                      end
                    end
                  end
                end
              end
            end
          end
          g = g + 1
        end
      else
        g, s = O, a
      end
      if s == 223 then
        while true do
          local O = d[g]
          if O < 98 then
            if O >= 49 then
              if O < 73 then
                if O < 61 then
                  if O >= 55 then
                    if O >= 58 then
                      if O >= 59 then
                        if O ~= 60 then
                          G[B[g]] = G[e[g]]()
                        else
                          N, Z, M = x[g], e[g], B[g]
                          c = N + Z
                          G[N] = o(G[N](C(G, N + 1, c)))
                        end
                      else
                        local a, D, r1 = x[g], B[g], w[5]
                        local B1 = h(r1[a], 504006457)
                        r1[a] = B1
                        r1, a = w[4], B1 + 1
                        B1 = Q(r1, a)
                        local V1, g1
                        if B1 < 128 then
                          V1, g1 = B1, a + 1
                        else
                          local x1 = Q(r1, a + 1)
                          if x1 < 128 then
                            V1, g1 = (B1 - 128) + (x1 * 128), a + 2
                          else
                            local d1 = Q(r1, a + 2)
                            if d1 < 128 then
                              V1, g1 = (((B1 - 128) * 128) + (x1 - 128)) + (d1 * 16384), a + 3
                            else
                              local F1 = Q(r1, a + 3)
                              V1, g1 = ((((B1 - 128) + ((x1 - 128) * 128)) + ((d1 - 128) * 2097152)) + ((F1 % 128) * 16384)) + ((F1 - (F1 % 128)) * 2097152), a + 4
                            end
                          end
                        end
                        B1, a = D * 16843009, g1 + V1
                        local x1 = a - (V1 % 4)
                        for V1 = g1, x1 - 1, 4 do
                          H(r1, V1, (h(v(r1, V1), B1)))
                        end
                        for B1 = x1, a - 1, 1 do
                          Y(r1, B1, (h(Q(r1, B1), D)))
                        end
                        x[g] = 210
                        B[g] = 77
                        e[g] = 27
                        d[g] = 181
                      end
                    else
                      if O >= 56 then
                        if O ~= 57 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1, V1 = a + r1, E(r1)
                                  k(G, a, B1 - 1, 1, V1)
                                  D[5] = V1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return F[g]
                        else
                          N, Z, M = x[g], e[g], B[g]
                          c, X = (N + M) - 1, N + Z
                          m = G[X]
                          L = m.n
                          j = (Z + L) - 1
                          m.n = j
                          k(m, 1, L, Z, m)
                          k(G, N + 1, X - 1, 1, m)
                          n = o(G[N](C(m, 1, m.n)))
                          k(n, 1, M, N, G)
                        end
                      else
                        G[B[g]] = G[e[g]] .. V[g]
                      end
                    end
                  else
                    if O < 52 then
                      if O >= 50 then
                        if O ~= 51 then
                          G[e[g]]()
                        else
                          N, Z, M, c = x[g], B[g], h(z, l(I(z, 14), 262143), (l(I(z, 28), 15))), e[g]
                          X = ((N < 16384) and 7) or (((N < 2097152) and 14) or 21)
                          m, L = I(N, X), l(N, S(1, X) - 1)
                          B[g] = h(Z, 82, (l(I(M, 7), 127)))
                          x[g] = h(L, 37, (l(M, 127)))
                          e[g] = h(c, 82, (l(I(M, 14), 127)))
                          d[g] = h(m, 123, (l(I(M, 21), 127)))
                          g = g - 1
                        end
                      else
                        G[B[g]] = y
                      end
                    else
                      if O < 53 then
                        G[B[g]] = G[e[g]] + G[x[g]]
                      elseif O == 54 then
                        local a, D, r1 = x[g], h(B[g], (l(h(f, (l(I(f, 29), 7))), 536870911))), w[5]
                        local B1 = h(r1[a], 504006457)
                        r1[a] = B1
                        a, r1 = w[4], B1 + 1
                        B1 = Q(a, r1)
                        local V1, g1
                        if B1 < 128 then
                          V1, g1 = B1, r1 + 1
                        else
                          local x1 = Q(a, r1 + 1)
                          if x1 < 128 then
                            V1, g1 = (B1 - 128) + (x1 * 128), r1 + 2
                          else
                            local d1 = Q(a, r1 + 2)
                            if d1 < 128 then
                              V1, g1 = (((B1 - 128) * 128) + (x1 - 128)) + (d1 * 16384), r1 + 3
                            else
                              local F1 = Q(a, r1 + 3)
                              V1, g1 = ((((B1 - 128) + ((x1 - 128) * 128)) + ((d1 - 128) * 2097152)) + ((F1 % 128) * 16384)) + ((F1 - (F1 % 128)) * 2097152), r1 + 4
                            end
                          end
                        end
                        r1, B1 = D * 16843009, g1 + V1
                        local x1 = B1 - (V1 % 4)
                        for V1 = g1, x1 - 1, 4 do
                          H(a, V1, (h(v(a, V1), r1)))
                        end
                        for r1 = x1, B1 - 1, 1 do
                          Y(a, r1, (h(Q(a, r1), D)))
                        end
                        x[g] = 193
                        B[g] = 241
                        e[g] = 98
                        d[g] = 181
                      else
                        G[e[g]] = t[V[g]][P[g]]
                      end
                    end
                  end
                else
                  if O >= 67 then
                    if O < 70 then
                      if O >= 68 then
                        if O == 69 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1 = E(r1)
                                  k(G, a, (a + r1) - 1, 1, B1)
                                  D[5] = B1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return G[B[g]], V[g]
                        else
                          G[B[g]] = T[e[g]][G[x[g]]]
                        end
                      else
                        G[x[g]] = h(G[B[g]], e[g])
                      end
                    else
                      if O < 71 then
                        t[V[g]][G[B[g]]] = G[e[g]]
                      else
                        if O ~= 72 then
                          G[e[g]] = l(G[x[g]], P[g])
                        else
                          N = T[e[g]]
                          N[5][N[4]][P[g]] = V[g]
                        end
                      end
                    end
                  else
                    if O >= 64 then
                      if O < 65 then
                        G[B[g]] = G[x[g]] + e[g]
                      else
                        if O == 66 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1, V1 = a + r1, E(r1)
                                  k(G, a, B1 - 1, 1, V1)
                                  D[5] = V1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return G[B[g]](V[g])
                        else
                          N = T[B[g]]
                          N[5][N[4]] = V[g]
                        end
                      end
                    else
                      if O >= 62 then
                        if O ~= 63 then
                          G[B[g]] = G[e[g]] % G[x[g]]
                        else
                          g = G[B[g]]
                        end
                      else
                        g = if G[x[g]] then B[g] else e[g]
                      end
                    end
                  end
                end
              else
                if O < 85 then
                  if O < 79 then
                    if O >= 76 then
                      if O >= 77 then
                        if O ~= 78 then
                          N = T[B[g]]
                          N[5][N[4]][G[x[g]]] = G[e[g]]
                        else
                          N = B[g]
                          Z, M, c, X = G[N], G[N + 1], G[N + 2], G[N + 3]
                          G[N] = Z(M, c, X)
                        end
                      else
                        G[B[g]] = V[g]
                      end
                    else
                      if O >= 74 then
                        if O ~= 75 then
                          G[B[g]] = G[x[g]]
                          G[B[g + 1]] = V[g + 1]
                          G[B[g + 2]] = G[x[g + 2]]
                          N = e[g + 3]
                          Z, M, c = G[N], G[N + 1], G[N + 2]
                          G[N] = Z(M, c)
                          g = g + 3
                        else
                          G[B[g]] = G[x[g]] < G[e[g]]
                        end
                      else
                        N, Z = B[g], G[e[g]]
                        G[N + 1] = Z
                        G[N] = Z[V[g]]
                        G[B[g + 1]] = G[x[g + 1]]
                        G[B[g + 2]] = V[g + 2]
                        G[B[g + 3]] = G[x[g + 3]]
                        N = e[g + 4]
                        Z, M, c = G[N], G[N + 1], G[N + 2]
                        G[N] = Z(M, c)
                        g = g + 4
                      end
                    end
                  else
                    if O < 82 then
                      if O >= 80 then
                        if O == 81 then
                          local a, D, r1 = e[g], G[B[g]], G[x[g]]
                          local B1, V1 = l(D, 4294967295), l(r1, 4294967295)
                          local D, r1, g1, x1 = l(B1, 65535), I(B1, 16), l(V1, 65535), I(V1, 16)
                          B1 = l((D * g1) + S(l((D * x1) + (r1 * g1), 65535), 16), 4294967295)
                          g1 = nil
                          repeat
                            D = B1 % 4294967296
                            if D ~= D then
                              g1 = 0
                              break
                            end
                            g1 = D - (D % 1)
                          until true
                          G[a] = g1
                        else
                          local a, D, r1 = x[g], B[g], G[e[g]]
                          local B1, V1 = l(D, 4294967295), l(r1, 4294967295)
                          local D, r1, g1, x1 = l(B1, 65535), I(B1, 16), l(V1, 65535), I(V1, 16)
                          V1 = l((D * g1) + S(l((D * x1) + (r1 * g1), 65535), 16), 4294967295)
                          x1 = nil
                          repeat
                            D = V1 % 4294967296
                            if D ~= D then
                              x1 = 0
                              break
                            end
                            x1 = D - (D % 1)
                          until true
                          G[a] = x1
                        end
                      else
                        g = if G[x[g]] ~= G[B[g]] then e[g] else g
                      end
                    else
                      if O >= 83 then
                        if O ~= 84 then
                          A, q, _, b = p[6], p[9], p[8], p[5]
                          p = p[7]
                        else
                          G[x[g]] = G[e[g]] <= B[g]
                        end
                      else
                        N = G[x[g]]
                        G[B[g]] = o(C(N, e[g], N.n))
                      end
                    end
                  end
                else
                  if O >= 91 then
                    if O >= 94 then
                      if O >= 96 then
                        if O ~= 97 then
                          G[x[g]] = G[e[g]] % B[g]
                        else
                          G[e[g]] = G[x[g]](G[B[g]])
                        end
                      elseif O ~= 95 then
                        G[B[g]] = G[e[g]] // G[x[g]]
                      else
                        G[B[g]] = G[x[g]] >= G[e[g]]
                      end
                    else
                      if O >= 92 then
                        if O == 93 then
                          Z, N = (h(B[g], (l(h(z, (l(I(z, 29), 7))), 536870911)))), x[g] + 1
                          for a = 1, e[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            x[N] = h(x[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            e[N] = h(e[N], (l(I(Z, 14), 127)))
                            d[N] = h(d[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          d[g] = 181
                        else
                          G[e[g]] = x[g] + G[B[g]]
                        end
                      else
                        if J then
                          for a in U, J, nil do
                            local D = J[a]
                            if D then
                              D[5] = D
                              D[6] = G[a]
                              D[4] = 6
                              J[a] = nil
                            end
                          end
                        end
                        if R then
                          for a, D in U, R, nil do
                            local r1 = D[6]
                            if R then
                              D = R[a]
                              if D then
                                local B1 = E(r1)
                                k(G, a, (a + r1) - 1, 1, B1)
                                D[5] = B1
                                D[4] = 1
                                R[a] = nil
                              end
                            end
                          end
                        end
                        return G[x[g]](G[e[g]], C(G[B[g]], 1, G[B[g]].n))
                      end
                    end
                  else
                    if O >= 88 then
                      if O >= 89 then
                        if O ~= 90 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1 = E(r1)
                                  k(G, a, (a + r1) - 1, 1, B1)
                                  D[5] = B1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return G[B[g]]
                        else
                          g = if F[g] ~= G[x[g]] then B[g] else g
                        end
                      else
                        G[B[g]](C(G[x[g]], 1, G[x[g]].n))
                      end
                    else
                      if O >= 86 then
                        if O == 87 then
                          G[e[g]] = P[g] + G[x[g]]
                        else
                          G[B[g]] = l(G[e[g]], x[g])
                        end
                      elseif J then
                        local a = e[g]
                        local D = J[a]
                        if D then
                          D[5] = D
                          D[6] = G[a]
                          D[4] = 6
                          J[a] = nil
                        end
                        a = x[g]
                        D = J[a]
                        if D then
                          D[5] = D
                          D[6] = G[a]
                          D[4] = 6
                          J[a] = nil
                        end
                        D = B[g]
                        a = J[D]
                        if a then
                          a[5] = a
                          a[6] = G[D]
                          a[4] = 6
                          J[D] = nil
                        end
                      end
                    end
                  end
                end
              end
            else
              if O < 24 then
                if O < 12 then
                  if O < 6 then
                    if O >= 3 then
                      if O >= 4 then
                        if O == 5 then
                          N, Z, M = B[g], e[g], x[g]
                          c = N + Z
                          X = G[c]
                          m = X.n
                          L = (Z + m) - 1
                          X.n = L
                          k(X, 1, m, Z, X)
                          k(G, N + 1, c - 1, 1, X)
                          G[N] = o(G[N](C(X, 1, X.n)))
                        else
                          G[e[g]] = #G[x[g]]
                        end
                      else
                        N = e[g]
                        Z, M, c = G[N], G[N + 1], G[N + 2]
                        G[N] = Z(M, c)
                      end
                    else
                      if O >= 1 then
                        if O == 2 then
                          z = G[e[g]]
                        else
                          T[B[g]][G[x[g]]] = F[g]
                        end
                      else
                        N, Z = B[g], G[e[g]]
                        G[N + 1] = Z
                        G[N] = Z[V[g]]
                        G[B[g + 1]] = G[x[g + 1]]
                        G[B[g + 2]] = V[g + 2]
                        g = g + 2
                      end
                    end
                  else
                    if O >= 9 then
                      if O >= 10 then
                        if O ~= 11 then
                          g = if G[x[g]] then B[g] else e[g]
                        else
                          local a, D, r1 = x[g], h(B[g], (l(h(z, (l(I(z, 29), 7))), 536870911))), w[5]
                          local B1 = h(r1[a], 504006457)
                          r1[a] = B1
                          a, r1 = w[4], B1 + 1
                          B1 = Q(a, r1)
                          local V1, g1
                          if B1 < 128 then
                            V1, g1 = B1, r1 + 1
                          else
                            local x1 = Q(a, r1 + 1)
                            if x1 < 128 then
                              V1, g1 = (B1 - 128) + (x1 * 128), r1 + 2
                            else
                              local d1 = Q(a, r1 + 2)
                              if d1 < 128 then
                                V1, g1 = (((B1 - 128) * 128) + (x1 - 128)) + (d1 * 16384), r1 + 3
                              else
                                local F1 = Q(a, r1 + 3)
                                V1, g1 = ((((B1 - 128) + ((x1 - 128) * 128)) + ((d1 - 128) * 2097152)) + ((F1 % 128) * 16384)) + ((F1 - (F1 % 128)) * 2097152), r1 + 4
                              end
                            end
                          end
                          B1, r1 = D * 16843009, g1 + V1
                          local x1 = r1 - (V1 % 4)
                          for V1 = g1, x1 - 1, 4 do
                            H(a, V1, (h(v(a, V1), B1)))
                          end
                          for B1 = x1, r1 - 1, 1 do
                            Y(a, B1, (h(Q(a, B1), D)))
                          end
                          x[g] = 246
                          B[g] = 149
                          e[g] = 109
                          d[g] = 181
                        end
                      else
                        T[e[g]][P[g]] = V[g]
                      end
                    else
                      if O < 7 then
                        G[e[g]] = G[x[g]] * B[g]
                      elseif O ~= 8 then
                        G[e[g]] = G[x[g]] // B[g]
                      else
                        G[x[g]] = K(G[B[g]], e[g])
                      end
                    end
                  end
                else
                  if O >= 18 then
                    if O < 21 then
                      if O >= 19 then
                        if O ~= 20 then
                          G[e[g]] = G[B[g]] < x[g]
                        else
                          G[x[g]](G[B[g]], C(G[e[g]], 1, G[e[g]].n))
                        end
                      else
                        G[e[g]] = G[B[g]] / V[g]
                      end
                    else
                      if O >= 22 then
                        if O ~= 23 then
                          N = x[g]
                          G[N], G[N + 1] = P[g], e[g]
                        else
                          N = T[B[g]]
                          G[x[g]] = N[5][N[4]]
                        end
                      else
                        G[e[g]] = G[x[g]] == G[B[g]]
                      end
                    end
                  else
                    if O >= 15 then
                      if O >= 16 then
                        if O == 17 then
                          G[e[g]] = not G[B[g]]
                        else
                          G[x[g]] = e[g] - G[B[g]]
                        end
                      else
                        T[x[g]][P[g]] = G[e[g]]
                      end
                    else
                      if O >= 13 then
                        if O == 14 then
                          t[V[g]][F[g]] = G[B[g]]
                        else
                          local a, D, r1 = e[g], G[B[g]]
                          repeat
                            local B1 = D % 4294967296
                            if B1 ~= B1 then
                              r1 = 0
                              break
                            end
                            r1 = B1 - (B1 % 1)
                          until true
                          G[a] = r1
                        end
                      else
                        g = if G[B[g]] ~= x[g] then e[g] else g
                      end
                    end
                  end
                end
              else
                if O >= 36 then
                  if O < 42 then
                    if O < 39 then
                      if O < 37 then
                        N = T[e[g]]
                        G[B[g]] = N[5][N[4]][G[x[g]]]
                      else
                        if O == 38 then
                          G[e[g]] = h(G[x[g]], P[g])
                        else
                          G[e[g]] = G[B[g]] < V[g]
                        end
                      end
                    else
                      if O < 40 then
                        G[e[g]](V[g], P[g])
                      elseif O ~= 41 then
                        G[x[g]] = d
                      else
                        G[x[g]] = G[e[g]] - G[B[g]]
                      end
                    end
                  else
                    if O < 45 then
                      if O >= 43 then
                        if O ~= 44 then
                          G[x[g]] = o(G[B[g]](G[e[g]]))
                        else
                          G[x[g]] = e
                        end
                      else
                        G[B[g]] = I(G[e[g]], x[g])
                      end
                    else
                      if O < 47 then
                        if O == 46 then
                          N, Z, M = B[g], x[g], e[g]
                          c = G[N]
                          k(G, N + 1, N + Z, M + 1, c)
                        else
                          if J then
                            local a = e[g]
                            local D = J[a]
                            if D then
                              D[5] = D
                              D[6] = G[a]
                              D[4] = 6
                              J[a] = nil
                            end
                            a = x[g]
                            D = J[a]
                            if D then
                              D[5] = D
                              D[6] = G[a]
                              D[4] = 6
                              J[a] = nil
                            end
                          end
                        end
                      else
                        if O ~= 48 then
                          N = B[g]
                          G[N], G[N + 1] = G[x[g]], F[g]
                        else
                          G[e[g]] = G[B[g]][V[g]]
                        end
                      end
                    end
                  end
                else
                  if O < 30 then
                    if O < 27 then
                      if O >= 25 then
                        if O == 26 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1, V1 = a + r1, E(r1)
                                  k(G, a, B1 - 1, 1, V1)
                                  D[5] = V1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]]()
                        else
                          N = e[g]
                          G[N], G[N + 1] = B[g], G[x[g]]
                        end
                      else
                        g = if G[e[g]] < B[g] then g else x[g]
                      end
                    else
                      if O < 28 then
                        if J then
                          local a = e[g]
                          local D = J[a]
                          if D then
                            D[5] = D
                            D[6] = G[a]
                            D[4] = 6
                            J[a] = nil
                          end
                        end
                      elseif O ~= 29 then
                        G[x[g]](P[g])
                      else
                        t[V[g]][P[g]] = F[g]
                      end
                    end
                  else
                    if O >= 33 then
                      if O >= 34 then
                        if O == 35 then
                          G[B[g]] = {}
                        else
                          G[e[g]] = f
                        end
                      else
                        N = e[g]
                        G[N], G[N + 1] = P[g], V[g]
                      end
                    else
                      if O >= 31 then
                        if O ~= 32 then
                          G[x[g]] = t[P[g]]
                        else
                          A += _
                          N = if _ <= 0 then A >= q else A <= q
                          if N then
                            G[B[g]] = A
                            g = x[g]
                          else
                            g = e[g]
                          end
                        end
                      else
                        N = x[g]
                        G[N], G[N + 1] = e[g], B[g]
                      end
                    end
                  end
                end
              end
            end
          else
            local a
            if O >= 147 then
              if O < 172 then
                if O >= 159 then
                  if O >= 165 then
                    if O >= 168 then
                      if O < 170 then
                        if O ~= 169 then
                          G[x[g]](F[g], C(G[B[g]], 1, G[B[g]].n))
                        else
                          G[e[g]] = G[x[g]] + P[g]
                        end
                      elseif O == 171 then
                        G[x[g]] = e[g] * G[B[g]]
                      else
                        G[B[g]] = G[x[g]] == e[g]
                      end
                    else
                      if O < 166 then
                        G[x[g]] = G[e[g]] / G[B[g]]
                      else
                        if O == 167 then
                          g = if G[x[g]] ~= F[g] then B[g] else g
                        else
                          G[e[g]] = o(G[x[g]]())
                        end
                      end
                    end
                  else
                    if O < 162 then
                      if O < 160 then
                        G[B[g]] = G[x[g]]
                      else
                        if O == 161 then
                          g = if e[g] < G[x[g]] then g else B[g]
                        else
                          s = x[g]
                          g = e[g] + 1
                          break
                        end
                      end
                    else
                      if O >= 163 then
                        if O == 164 then
                          G[B[g]] = T[e[g]]
                        else
                          G[e[g]] = x
                        end
                      else
                        G[x[g]] = K(G[e[g]], G[B[g]])
                      end
                    end
                  end
                else
                  if O < 153 then
                    if O >= 150 then
                      if O < 151 then
                        G[B[g]] = G[e[g]] / x[g]
                      elseif O == 152 then
                        t[V[g]] = G[B[g]]
                      else
                        if J then
                          for D in U, J, nil do
                            local r1 = J[D]
                            if r1 then
                              r1[5] = r1
                              r1[6] = G[D]
                              r1[4] = 6
                              J[D] = nil
                            end
                          end
                        end
                        if R then
                          for D, r1 in U, R, nil do
                            local B1 = r1[6]
                            if R then
                              r1 = R[D]
                              if r1 then
                                local V1, g1 = (D + B1) - 1, E(B1)
                                k(G, D, V1, 1, g1)
                                r1[5] = g1
                                r1[4] = 1
                                R[D] = nil
                              end
                            end
                          end
                        end
                        return
                      end
                    else
                      if O >= 148 then
                        if O ~= 149 then
                          f = G[B[g]]
                        else
                          local D, r1, B1 = x[g], G[e[g]], B[g]
                          local V1, g1 = l(r1, 4294967295), l(B1, 4294967295)
                          local r1, x1, d1, F1 = l(V1, 65535), I(V1, 16), l(g1, 65535), I(g1, 16)
                          B1 = l((r1 * d1) + S(l((r1 * F1) + (x1 * d1), 65535), 16), 4294967295)
                          V1 = nil
                          repeat
                            g1 = B1 % 4294967296
                            if g1 ~= g1 then
                              V1 = 0
                              break
                            end
                            V1 = g1 - (g1 % 1)
                          until true
                          G[D] = V1
                        end
                      else
                        G[B[g]][G[e[g]]] = G[x[g]]
                      end
                    end
                  else
                    if O >= 156 then
                      if O < 157 then
                        G[e[g]] = G[B[g]][G[x[g]]]
                      else
                        if O == 158 then
                          N, Z, M = e[g], B[g], x[g]
                          c, X = G[N], N + Z
                          m = G[X]
                          k(G, N + 1, X - 1, M + 1, c)
                          k(m, 1, m.n, M + Z, c)
                        else
                          a = p
                          p, N = {[8] = _, [5] = b, [9] = q, [7] = a, [6] = A}, e[g]
                          _, q = G[N + 2] + 0, G[N + 1] + 0
                          A = G[N] - _
                          g = B[g]
                        end
                      end
                    else
                      if O < 154 then
                        N = T[B[g]]
                        N[5][N[4]][F[g]] = x[g]
                      else
                        if O == 155 then
                          G[x[g]] = G[e[g]](P[g])
                        else
                          G[x[g]] = G[e[g]] * P[g]
                        end
                      end
                    end
                  end
                end
              else
                if O < 184 then
                  if O >= 178 then
                    if O >= 181 then
                      if O >= 182 then
                        if O ~= 183 then
                          G[x[g]] = G[B[g]] ~= e[g]
                        else
                          local D
                          local r1 = F[g]
                          if r1 then
                            local B1 = #r1 / 3
                            if B1 > 0 then
                              D = {}
                              local V1, g1 = J, R
                              for x1 = 1, B1, 1 do
                                local B1 = (x1 - 1) * 3
                                local d1, F1 = r1[B1 + 3], r1[B1 + 2]
                                if d1 == 3 then
                                  V1 = V1 or {}
                                  local O1 = V1[F1]
                                  if O1 then
                                  else
                                    O1 = {[4] = F1, [5] = G}
                                    V1[F1] = O1
                                  end
                                  D[x1] = O1
                                else
                                  if d1 == 2 then
                                    D[x1] = G[F1]
                                  else
                                    if d1 == 1 then
                                      D[x1] = T[F1]
                                    else
                                      if d1 == 0 then
                                        g1 = g1 or {}
                                        local d1 = g1[F1]
                                        if d1 then
                                        else
                                          d1 = {[6] = r1[B1 + 1], [5] = G, [4] = F1}
                                          g1[F1] = d1
                                        end
                                        D[x1] = d1
                                      else
                                      end
                                    end
                                  end
                                end
                              end
                              J, R = V1, g1
                            else
                            end
                          else
                          end
                          G[B[g]] = V[g](D)
                          N = D
                        end
                      else
                      end
                    else
                      if O >= 179 then
                        if O == 180 then
                          G[x[g]][P[g]] = F[g]
                        else
                          N, Z, M, c = x[g], h(z, l(I(z, 14), 262143), (l(I(z, 28), 15))), e[g], B[g]
                          X = ((M < 2097152) and 7) or 14
                          m, L = l(M, S(1, X) - 1), I(M, X)
                          B[g] = h(c, 39, (l(I(Z, 7), 127)))
                          e[g] = h(m, 45, (l(I(Z, 14), 127)))
                          d[g] = h(L, 92, (l(I(Z, 21), 127)))
                          x[g] = h(N, 38, (l(Z, 127)))
                          g = g - 1
                        end
                      else
                        G[x[g]] = G[B[g]] > G[e[g]]
                      end
                    end
                  else
                    if O >= 175 then
                      if O < 176 then
                        G[B[g]][e[g]] = G[x[g]]
                      else
                        if O ~= 177 then
                          N, Z = B[g], G[e[g]]
                          G[N + 1] = Z
                          G[N] = Z[V[g]]
                          G[B[g + 1]] = G[x[g + 1]]
                          G[B[g + 2]] = V[g + 2]
                          G[B[g + 3]] = G[x[g + 3]]
                          g = g + 3
                        else
                          G[x[g]] = G[B[g]] ~= G[e[g]]
                        end
                      end
                    else
                      if O < 173 then
                        N = T[x[g]]
                        N[5][N[4]] = G[B[g]]
                      else
                        if O ~= 174 then
                          if J then
                            for D in U, J, nil do
                              local r1 = J[D]
                              if r1 then
                                r1[5] = r1
                                r1[6] = G[D]
                                r1[4] = 6
                                J[D] = nil
                              end
                            end
                          end
                          if R then
                            for D, r1 in U, R, nil do
                              local B1 = r1[6]
                              if R then
                                r1 = R[D]
                                if r1 then
                                  local V1 = E(B1)
                                  k(G, D, (D + B1) - 1, 1, V1)
                                  r1[5] = V1
                                  r1[4] = 1
                                  R[D] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]], G[e[g]], G[B[g]]
                        else
                          g = if V[g] < G[B[g]] then g else e[g]
                        end
                      end
                    end
                  end
                else
                  if O >= 190 then
                    local D = M
                    if O < 193 then
                      if O < 191 then
                        N, Z = B[g], G[e[g]]
                        G[N + 1] = Z
                        G[N] = Z[V[g]]
                      else
                        if O ~= 192 then
                          N = x[g]
                          G[N], G[N + 1] = F[g], G[B[g]]
                        else
                          G[x[g]](P[g], G[e[g]])
                        end
                      end
                    else
                      local r1, B1 = N, Z
                      if O >= 195 then
                        if O == 196 then
                          N = B[g]
                          M = N + x[g]
                          if J then
                            for V1 in U, J, nil do
                              local g1 = J[V1]
                              if g1 then
                                g1[5] = g1
                                g1[6] = G[V1]
                                g1[4] = 6
                                J[V1] = nil
                              end
                            end
                          end
                          if R then
                            for V1, g1 in U, R, nil do
                              local x1 = g1[6]
                              if R then
                                g1 = R[V1]
                                if g1 then
                                  local d1, F1 = (V1 + x1) - 1, E(x1)
                                  k(G, V1, d1, 1, F1)
                                  g1[5] = F1
                                  g1[4] = 1
                                  R[V1] = nil
                                end
                              end
                            end
                          end
                          return G[N](C(G, N + 1, M))
                        else
                          G[B[g]] = w
                        end
                      else
                        if O == 194 then
                          g = if G[B[g]] <= x[g] then g else e[g]
                        else
                          G[x[g]] = G[e[g]] - B[g]
                        end
                      end
                      N, Z = r1, B1
                    end
                    M = D
                  else
                    if O < 187 then
                      if O < 185 then
                        G[B[g]] = G[e[g]][x[g]]
                      else
                        if O ~= 186 then
                          N = B[g]
                          local D, r1, B1 = A()
                          if D then
                            G[N] = r1
                            G[N + 1] = B1
                            g = x[g]
                          else
                            g = e[g]
                          end
                          Z, M, c = D, r1, B1
                        else
                          g = if e[g] <= G[x[g]] then g else B[g]
                        end
                      end
                    else
                      if O < 188 then
                        G[B[g]] = e[g]
                      else
                        if O == 189 then
                          g = if G[e[g]] < P[g] then g else x[g]
                        else
                          G[B[g]] = y1(G[e[g]])
                        end
                      end
                    end
                  end
                end
              end
            else
              if O < 122 then
                if O >= 110 then
                  if O >= 116 then
                    if O < 119 then
                      if O < 117 then
                        if J then
                          for D in U, J, nil do
                            local r1 = J[D]
                            if r1 then
                              r1[5] = r1
                              r1[6] = G[D]
                              r1[4] = 6
                              J[D] = nil
                            end
                          end
                        end
                        if R then
                          for D, r1 in U, R, nil do
                            local B1 = r1[6]
                            if R then
                              r1 = R[D]
                              if r1 then
                                local V1, g1 = (D + B1) - 1, E(B1)
                                k(G, D, V1, 1, g1)
                                r1[5] = g1
                                r1[4] = 1
                                R[D] = nil
                              end
                            end
                          end
                        end
                        return G[e[g]], G[x[g]]
                      elseif O == 118 then
                        N = x[g]
                        G[N], G[N + 1] = G[B[g]], e[g]
                      else
                        N = T[B[g]]
                        N[5][N[4]][G[e[g]]] = V[g]
                      end
                    else
                      if O < 120 then
                        G[B[g]] = G[x[g]] > e[g]
                      else
                        if O ~= 121 then
                          Z, N = x[g], e[g] + 1
                          for D = 1, B[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            x[N] = h(x[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            e[N] = h(e[N], (l(I(Z, 14), 127)))
                            d[N] = h(d[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          d[g] = 181
                        else
                          G[B[g]] = t[V[g]][G[e[g]]]
                        end
                      end
                    end
                  else
                    if O >= 113 then
                      if O >= 114 then
                        g = if O == 115 then if G[B[g]] < G[e[g]] then g else x[g] else B[g]
                      else
                        G[B[g]](G[x[g]])
                      end
                    else
                      if O < 111 then
                        G[x[g]](G[e[g]], P[g])
                      elseif O == 112 then
                        G[B[g]][V[g]] = e[g]
                      else
                        G[B[g]] = G[x[g]] * G[e[g]]
                      end
                    end
                  end
                else
                  if O < 104 then
                    if O >= 101 then
                      if O < 102 then
                        G[x[g]](G[e[g]], G[B[g]])
                      elseif O ~= 103 then
                        G[B[g]] = l(G[e[g]], G[x[g]])
                      else
                        G[e[g]] = T[x[g]][P[g]]
                      end
                    elseif O < 99 then
                      G[x[g]] = G[B[g]] ~= F[g]
                    elseif O ~= 100 then
                      G[e[g]] = G[B[g]] - V[g]
                    else
                      local D, r1, B1 = B[g], F[g], G[x[g]]
                      local V1, g1 = l(r1, 4294967295), l(B1, 4294967295)
                      local r1, x1, d1, F1 = l(V1, 65535), I(V1, 16), l(g1, 65535), I(g1, 16)
                      V1 = l((r1 * d1) + S(l((r1 * F1) + (x1 * d1), 65535), 16), 4294967295)
                      B1 = nil
                      repeat
                        x1 = V1 % 4294967296
                        if x1 ~= x1 then
                          B1 = 0
                          break
                        end
                        B1 = x1 - (x1 % 1)
                      until true
                      G[D] = B1
                    end
                  else
                    if O >= 107 then
                      if O >= 108 then
                        if O ~= 109 then
                          T[x[g]][F[g]] = B[g]
                        else
                          G[e[g]] = G[B[g]] == V[g]
                        end
                      else
                        g = if F[g] <= G[B[g]] then g else x[g]
                      end
                    else
                      if O >= 105 then
                        if O == 106 then
                          G[B[g]] = z
                        else
                          a = p
                          p, N, Z = {[8] = _, [5] = b, [9] = q, [7] = a, [6] = A}, e[g], u(W)
                          Z(y, G[N], G[N + 1], G[N + 2])
                          b = x[g]
                          g, A = B[g], Z
                        end
                      else
                        N, Z, M = e[g], x[g], B[g]
                        c, X, m = (N + M) - 1, N + Z, o(G[N](C(G, N + 1, N + Z)))
                        k(m, 1, M, N, G)
                      end
                    end
                  end
                end
              else
                if O < 134 then
                  if O >= 128 then
                    if O < 131 then
                      if O >= 129 then
                        if O == 130 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1 = E(r1)
                                  k(G, a, (a + r1) - 1, 1, B1)
                                  D[5] = B1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]](G[B[g]], G[e[g]])
                        else
                          Z, N = (h(B[g], (l(h(f, (l(I(f, 29), 7))), 536870911)))), x[g] + 1
                          for a = 1, e[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            x[N] = h(x[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            e[N] = h(e[N], (l(I(Z, 14), 127)))
                            d[N] = h(d[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          d[g] = 181
                        end
                      else
                        G[e[g]] = h(G[B[g]], G[x[g]])
                      end
                    else
                      if O < 132 then
                        G[B[g]] = G[e[g]] > V[g]
                      elseif O ~= 133 then
                        G[e[g]] = G[x[g]](C(G[B[g]], 1, G[B[g]].n))
                      else
                        G[B[g]] = K(G[x[g]], F[g])
                      end
                    end
                  else
                    if O >= 125 then
                      if O < 126 then
                        G[e[g]] = -G[B[g]]
                      else
                        if O ~= 127 then
                          g = if G[B[g]] <= G[e[g]] then g else x[g]
                        else
                          local a, D, r1 = x[g], e[g], P[g]
                          local B1, V1 = l(D, 4294967295), l(r1, 4294967295)
                          local D, r1, g1, x1 = l(B1, 65535), I(B1, 16), l(V1, 65535), I(V1, 16)
                          B1 = l((D * g1) + S(l((D * x1) + (r1 * g1), 65535), 16), 4294967295)
                          D = nil
                          repeat
                            r1 = B1 % 4294967296
                            if r1 ~= r1 then
                              D = 0
                              break
                            end
                            D = r1 - (r1 % 1)
                          until true
                          G[a] = D
                        end
                      end
                    else
                      if O >= 123 then
                        if O ~= 124 then
                          G[x[g]] = S(G[B[g]], e[g])
                        else
                          G[e[g]][G[B[g]]] = V[g]
                        end
                      else
                        G[B[g]] = G[e[g]] <= G[x[g]]
                      end
                    end
                  end
                else
                  if O >= 140 then
                    if O >= 143 then
                      if O >= 145 then
                        if O == 146 then
                          G[x[g]] = F[g] .. G[B[g]]
                        else
                          G[B[g]] = G[x[g]] >= e[g]
                        end
                      else
                        if O ~= 144 then
                          N = B[g]
                          local a, D = A()
                          if a then
                            G[N] = D
                            g = x[g]
                          else
                            g = e[g]
                          end
                          Z, M = a, D
                        else
                          local a, D, r1 = e[g], V[g], P[g]
                          local B1, V1 = l(D, 4294967295), l(r1, 4294967295)
                          local D, r1, g1, x1 = l(B1, 65535), I(B1, 16), l(V1, 65535), I(V1, 16)
                          V1 = l((D * g1) + S(l((D * x1) + (r1 * g1), 65535), 16), 4294967295)
                          D = nil
                          repeat
                            x1 = V1 % 4294967296
                            if x1 ~= x1 then
                              D = 0
                              break
                            end
                            D = x1 - (x1 % 1)
                          until true
                          G[a] = D
                        end
                      end
                    else
                      if O < 141 then
                        G[e[g]][V[g]] = G[B[g]]
                      else
                        if O ~= 142 then
                          N = T[B[g]]
                          N[5][N[4]][F[g]] = G[x[g]]
                        else
                          G[x[g]] = B
                        end
                      end
                    end
                  else
                    if O >= 137 then
                      if O >= 138 then
                        if O ~= 139 then
                          N = T[B[g]]
                          G[x[g]] = N[5][N[4]][F[g]]
                        else
                          t[V[g]] = P[g]
                        end
                      else
                        G[B[g]] = G[x[g]] .. G[e[g]]
                      end
                    else
                      if O >= 135 then
                        if O ~= 136 then
                          G[x[g]] = y[B[g]]
                        else
                          N = x[g]
                          G[N], G[N + 1] = G[e[g]], G[B[g]]
                        end
                      else
                        N = e[g]
                        G[N], G[N + 1] = B[g], V[g]
                      end
                    end
                  end
                end
              end
            end
          end
          g = g + 1
        end
      else
      end
      if s == 118 then
        while true do
          local O, a = x[g]
          if O < 104 then
            if O >= 52 then
              if O < 78 then
                if O < 65 then
                  if O < 58 then
                    if O < 55 then
                      if O < 53 then
                        N = B[g]
                        Z, M, c = G[N], G[N + 1], G[N + 2]
                        G[N] = Z(M, c)
                      else
                        if O ~= 54 then
                          G[d[g]] = K(e[g], G[B[g]])
                        else
                          G[d[g]] = P[g] % G[e[g]]
                        end
                      end
                    else
                      if O >= 56 then
                        if not (O ~= 57) then
                          G[e[g]](r[g], G[B[g]])
                        end
                      else
                        G[e[g]] = G[B[g]] > d[g]
                      end
                    end
                  else
                    if O < 61 then
                      if O < 59 then
                        T[B[g]][r[g]] = e[g]
                      else
                        if O ~= 60 then
                          A, q, _, b = p[6], p[9], p[8], p[5]
                          p = p[7]
                        else
                          G[B[g]] = G[e[g]] / G[d[g]]
                        end
                      end
                    else
                      if O < 63 then
                        if O == 62 then
                          G[d[g]] = y[B[g]]
                        else
                          N, Z, M = e[g], B[g], d[g]
                          c, X = (N + M) - 1, N + Z
                          m = G[X]
                          L = m.n
                          j = (Z + L) - 1
                          m.n = j
                          k(m, 1, L, Z, m)
                          k(G, N + 1, X - 1, 1, m)
                          n = o(G[N](C(m, 1, m.n)))
                          k(n, 1, M, N, G)
                        end
                      else
                        if O == 64 then
                          N = B[g]
                          G[N], G[N + 1] = d[g], G[e[g]]
                        else
                          G[e[g]] = B[g] ^ G[d[g]]
                        end
                      end
                    end
                  end
                else
                  if O >= 71 then
                    if O >= 74 then
                      if O >= 76 then
                        if O ~= 77 then
                          if J then
                            for D in U, J, nil do
                              local r1 = J[D]
                              if r1 then
                                r1[5] = r1
                                r1[6] = G[D]
                                r1[4] = 6
                                J[D] = nil
                              end
                            end
                          end
                          if R then
                            for D, r1 in U, R, nil do
                              local B1 = r1[6]
                              if R then
                                r1 = R[D]
                                if r1 then
                                  local V1 = E(B1)
                                  k(G, D, (D + B1) - 1, 1, V1)
                                  r1[5] = V1
                                  r1[4] = 1
                                  R[D] = nil
                                end
                              end
                            end
                          end
                          return G[e[g]], P[g]
                        elseif J then
                          local D = B[g]
                          local r1 = J[D]
                          if r1 then
                            r1[5] = r1
                            r1[6] = G[D]
                            r1[4] = 6
                            J[D] = nil
                          end
                          D = e[g]
                          r1 = J[D]
                          if r1 then
                            r1[5] = r1
                            r1[6] = G[D]
                            r1[4] = 6
                            J[D] = nil
                          end
                          D = d[g]
                          r1 = J[D]
                          if r1 then
                            r1[5] = r1
                            r1[6] = G[D]
                            r1[4] = 6
                            J[D] = nil
                          end
                        end
                      elseif O ~= 75 then
                        G[e[g]] = G[d[g]] < G[B[g]]
                      else
                        local D, r1, B1 = d[g], h(B[g], (l(h(f, (l(I(f, 29), 7))), 536870911))), w[5]
                        local V1 = h(B1[D], 504006457)
                        B1[D] = V1
                        B1, D = w[4], V1 + 1
                        V1 = Q(B1, D)
                        local g1, x1
                        if V1 < 128 then
                          g1, x1 = V1, D + 1
                        else
                          local d1 = Q(B1, D + 1)
                          if d1 < 128 then
                            g1, x1 = (V1 - 128) + (d1 * 128), D + 2
                          else
                            local F1 = Q(B1, D + 2)
                            if F1 < 128 then
                              g1, x1 = (((V1 - 128) * 128) + (d1 - 128)) + (F1 * 16384), D + 3
                            else
                              local O1 = Q(B1, D + 3)
                              g1, x1 = ((((V1 - 128) + ((d1 - 128) * 128)) + ((F1 - 128) * 2097152)) + ((O1 % 128) * 16384)) + ((O1 - (O1 % 128)) * 2097152), D + 4
                            end
                          end
                        end
                        D, V1 = r1 * 16843009, x1 + g1
                        local d1 = V1 - (g1 % 4)
                        for g1 = x1, d1 - 1, 4 do
                          H(B1, g1, (h(v(B1, g1), D)))
                        end
                        for D = d1, V1 - 1, 1 do
                          Y(B1, D, (h(Q(B1, D), r1)))
                        end
                        d[g] = 196
                        B[g] = 19
                        e[g] = 234
                        x[g] = 56
                      end
                    else
                      if O >= 72 then
                        if O == 73 then
                          T[d[g]][F[g]] = G[B[g]]
                        else
                          G[B[g]] = G[d[g]](G[e[g]])
                        end
                      else
                        N = e[g]
                        Z, M, c, X = G[N], G[N + 1], G[N + 2], G[N + 3]
                        G[N] = Z(M, c, X)
                      end
                    end
                  else
                    if O < 68 then
                      if O < 66 then
                        G[e[g]] = P[g] + G[d[g]]
                      else
                        if O == 67 then
                          G[B[g]] = l(G[e[g]], G[d[g]])
                        else
                          N = d[g]
                          local D, r1, B1 = A()
                          if D then
                            G[N] = r1
                            G[N + 1] = B1
                            g = B[g]
                          else
                            g = e[g]
                          end
                          Z, M, c = D, r1, B1
                        end
                      end
                    else
                      if O < 69 then
                        N = e[g]
                        G[N], G[N + 1] = B[g], d[g]
                      else
                        if O ~= 70 then
                          N = e[g]
                          G[N], G[N + 1] = P[g], d[g]
                        else
                          G[e[g]] = r[g] .. G[B[g]]
                        end
                      end
                    end
                  end
                end
              else
                local D = M
                if O >= 91 then
                  if O >= 97 then
                    if O >= 100 then
                      if O < 102 then
                        if O ~= 101 then
                          g = if G[d[g]] then e[g] else B[g]
                        else
                          N = T[B[g]]
                          N[5][N[4]][G[d[g]]] = G[e[g]]
                        end
                      else
                        if O == 103 then
                          local r1, B1, V1 = B[g], F[g], r[g]
                          local g1, x1 = l(B1, 4294967295), l(V1, 4294967295)
                          local V1, d1, F1, O1 = l(g1, 65535), I(g1, 16), l(x1, 65535), I(x1, 16)
                          B1 = l((V1 * F1) + S(l((V1 * O1) + (d1 * F1), 65535), 16), 4294967295)
                          d1 = nil
                          repeat
                            g1 = B1 % 4294967296
                            if g1 ~= g1 then
                              d1 = 0
                              break
                            end
                            d1 = g1 - (g1 % 1)
                          until true
                          G[r1] = d1
                        else
                          G[d[g]] = B[g] * G[e[g]]
                        end
                      end
                    else
                      if O < 98 then
                        T[e[g]][r[g]] = P[g]
                      else
                        if O ~= 99 then
                          G[B[g]] = l(d[g], G[e[g]])
                        else
                          a = p
                          p, N = {[8] = _, [5] = b, [9] = q, [7] = a, [6] = A}, e[g]
                          _, q = G[N + 2] + 0, G[N + 1] + 0
                          A = G[N] - _
                          g = B[g]
                        end
                      end
                    end
                  else
                    if O >= 94 then
                      if O >= 95 then
                        if O == 96 then
                          if J then
                            local r1 = d[g]
                            local B1 = J[r1]
                            if B1 then
                              B1[5] = B1
                              B1[6] = G[r1]
                              B1[4] = 6
                              J[r1] = nil
                            end
                            r1 = e[g]
                            B1 = J[r1]
                            if B1 then
                              B1[5] = B1
                              B1[6] = G[r1]
                              B1[4] = 6
                              J[r1] = nil
                            end
                          end
                        else
                          g = if G[d[g]] then e[g] else B[g]
                        end
                      else
                        G[B[g]] = G[d[g]]()
                      end
                    else
                      if O < 92 then
                        N = B[g]
                        G[N], G[N + 1] = G[d[g]], G[e[g]]
                      else
                        if O == 93 then
                          if J then
                            for r1 in U, J, nil do
                              local B1 = J[r1]
                              if B1 then
                                B1[5] = B1
                                B1[6] = G[r1]
                                B1[4] = 6
                                J[r1] = nil
                              end
                            end
                          end
                          if R then
                            for r1, B1 in U, R, nil do
                              local V1 = B1[6]
                              if R then
                                B1 = R[r1]
                                if B1 then
                                  local g1 = E(V1)
                                  k(G, r1, (r1 + V1) - 1, 1, g1)
                                  B1[5] = g1
                                  B1[4] = 1
                                  R[r1] = nil
                                end
                              end
                            end
                          end
                          return G[e[g]](r[g])
                        else
                          G[d[g]][G[B[g]]] = F[g]
                        end
                      end
                    end
                  end
                else
                  if O < 84 then
                    if O >= 81 then
                      if O < 82 then
                        G[e[g]] = G[d[g]] == P[g]
                      elseif O == 83 then
                        G[d[g]] = F[g] - G[B[g]]
                      else
                        G[B[g]][e[g]] = d[g]
                      end
                    else
                      if O < 79 then
                        N = T[d[g]]
                        G[e[g]] = N[5][N[4]][G[B[g]]]
                      else
                        if O == 80 then
                          if J then
                            for r1 in U, J, nil do
                              local B1 = J[r1]
                              if B1 then
                                B1[5] = B1
                                B1[6] = G[r1]
                                B1[4] = 6
                                J[r1] = nil
                              end
                            end
                          end
                          if R then
                            for r1, B1 in U, R, nil do
                              local V1 = B1[6]
                              if R then
                                B1 = R[r1]
                                if B1 then
                                  local g1, x1 = (r1 + V1) - 1, E(V1)
                                  k(G, r1, g1, 1, x1)
                                  B1[5] = x1
                                  B1[4] = 1
                                  R[r1] = nil
                                end
                              end
                            end
                          end
                          return G[e[g]](G[d[g]], P[g])
                        else
                          Z, N = (h(B[g], (l(h(z, (l(I(z, 29), 7))), 536870911)))), d[g] + 1
                          for r1 = 1, e[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            d[N] = h(d[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            e[N] = h(e[N], (l(I(Z, 14), 127)))
                            x[N] = h(x[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          x[g] = 56
                        end
                      end
                    end
                  else
                    local r1, B1 = N, Z
                    if O >= 87 then
                      if O >= 89 then
                        if O == 90 then
                          g = if G[e[g]] <= G[B[g]] then g else d[g]
                        else
                          N = B[g]
                          M = N + d[g]
                          if J then
                            for V1 in U, J, nil do
                              local g1 = J[V1]
                              if g1 then
                                g1[5] = g1
                                g1[6] = G[V1]
                                g1[4] = 6
                                J[V1] = nil
                              end
                            end
                          end
                          if R then
                            for V1, g1 in U, R, nil do
                              local x1 = g1[6]
                              if R then
                                g1 = R[V1]
                                if g1 then
                                  local d1, F1 = V1 + x1, E(x1)
                                  k(G, V1, d1 - 1, 1, F1)
                                  g1[5] = F1
                                  g1[4] = 1
                                  R[V1] = nil
                                end
                              end
                            end
                          end
                          return G[N](C(G, N + 1, M))
                        end
                      else
                        if O ~= 88 then
                          G[B[g]] = G[e[g]] / r[g]
                        else
                          G[B[g]](G[d[g]], F[g])
                        end
                      end
                    else
                      if O < 85 then
                        G[e[g]] = h(G[d[g]], B[g])
                      elseif O == 86 then
                        G[e[g]] = h(G[d[g]], G[B[g]])
                      else
                        G[e[g]] = G[B[g]] > r[g]
                      end
                    end
                    N, Z = r1, B1
                  end
                end
                M = D
              end
            else
              if O < 26 then
                if O < 13 then
                  if O >= 6 then
                    if O < 9 then
                      if O < 7 then
                        G[B[g]](G[e[g]])
                      else
                        if O ~= 8 then
                          if J then
                            for D in U, J, nil do
                              local r1 = J[D]
                              if r1 then
                                r1[5] = r1
                                r1[6] = G[D]
                                r1[4] = 6
                                J[D] = nil
                              end
                            end
                          end
                          if R then
                            for D, r1 in U, R, nil do
                              local B1 = r1[6]
                              if R then
                                r1 = R[D]
                                if r1 then
                                  local V1 = E(B1)
                                  k(G, D, (D + B1) - 1, 1, V1)
                                  r1[5] = V1
                                  r1[4] = 1
                                  R[D] = nil
                                end
                              end
                            end
                          end
                          return F[g]
                        else
                          N = B[g]
                          G[N], G[N + 1] = d[g], F[g]
                        end
                      end
                    else
                      if O >= 11 then
                        if O ~= 12 then
                          G[e[g]] = G[B[g]] == d[g]
                        else
                          G[d[g]](P[g], F[g])
                        end
                      elseif O ~= 10 then
                        G[e[g]][r[g]] = P[g]
                      else
                        G[e[g]] = y[r[g]]
                      end
                    end
                  else
                    if O >= 3 then
                      if O >= 4 then
                        if O ~= 5 then
                          G[B[g]] = K(G[e[g]], r[g])
                        else
                          G[B[g]] = G[e[g]] .. G[d[g]]
                        end
                      else
                        t[r[g]] = G[B[g]]
                      end
                    else
                      if O >= 1 then
                        if O == 2 then
                          N = T[d[g]]
                          G[e[g]] = N[5][N[4]]
                        else
                          y[F[g]] = r[g]
                        end
                      else
                        G[e[g]] = d[g]
                      end
                    end
                  end
                else
                  if O >= 19 then
                    if O < 22 then
                      if O < 20 then
                        G[e[g]] = G[d[g]]
                      else
                        if O ~= 21 then
                          g = if G[B[g]] <= d[g] then g else e[g]
                        else
                          G[B[g]] = z
                        end
                      end
                    else
                      if O >= 24 then
                        if O == 25 then
                          A += _
                          N = if _ <= 0 then A >= q else A <= q
                          if N then
                            G[e[g]] = A
                            g = B[g]
                          else
                            g = d[g]
                          end
                        else
                          g = if G[d[g]] ~= e[g] then B[g] else g
                        end
                      else
                        if O == 23 then
                          G[e[g]] = G[B[g]] // G[d[g]]
                        else
                          G[B[g]] = o(G[d[g]](F[g]))
                        end
                      end
                    end
                  else
                    if O >= 16 then
                      if O >= 17 then
                        if O ~= 18 then
                          g = if G[B[g]] <= r[g] then g else e[g]
                        else
                          G[e[g]] = G[d[g]] ~= G[B[g]]
                        end
                      else
                        for D = e[g], B[g], 1 do
                          G[D] = nil
                        end
                      end
                    else
                      if O >= 14 then
                        if O ~= 15 then
                          local D
                          local r1 = r[g]
                          if r1 then
                            local B1 = #r1 / 3
                            if B1 > 0 then
                              D = {}
                              local V1, g1 = J, R
                              for x1 = 1, B1, 1 do
                                local B1 = (x1 - 1) * 3
                                local d1, F1 = r1[B1 + 3], r1[B1 + 2]
                                if d1 == 3 then
                                  V1 = V1 or {}
                                  local O1 = V1[F1]
                                  if O1 then
                                  else
                                    O1 = {[4] = F1, [5] = G}
                                    V1[F1] = O1
                                  end
                                  D[x1] = O1
                                else
                                  if d1 == 2 then
                                    D[x1] = G[F1]
                                  else
                                    if d1 == 1 then
                                      D[x1] = T[F1]
                                    else
                                      if d1 == 0 then
                                        g1 = g1 or {}
                                        local d1 = g1[F1]
                                        if d1 then
                                        else
                                          d1 = {[6] = r1[B1 + 1], [5] = G, [4] = F1}
                                          g1[F1] = d1
                                        end
                                        D[x1] = d1
                                      else
                                      end
                                    end
                                  end
                                end
                              end
                              J, R = V1, g1
                            else
                            end
                          else
                          end
                          G[e[g]] = P[g](D)
                          N = D
                        else
                          G[B[g]] = G[d[g]][G[e[g]]]
                        end
                      else
                        N = T[d[g]]
                        N[5][N[4]][F[g]] = P[g]
                      end
                    end
                  end
                end
              else
                if O >= 39 then
                  if O < 45 then
                    if O >= 42 then
                      if O >= 43 then
                        if O ~= 44 then
                          g = G[e[g]]
                        else
                          f = G[B[g]]
                        end
                      else
                        G[B[g]] = G[d[g]][e[g]]
                      end
                    else
                      if O < 40 then
                        G[e[g]][G[d[g]]] = G[B[g]]
                      elseif O == 41 then
                        t[F[g]][G[B[g]]] = G[d[g]]
                      else
                        if J then
                          for D in U, J, nil do
                            local r1 = J[D]
                            if r1 then
                              r1[5] = r1
                              r1[6] = G[D]
                              r1[4] = 6
                              J[D] = nil
                            end
                          end
                        end
                        if R then
                          for D, r1 in U, R, nil do
                            local B1 = r1[6]
                            if R then
                              r1 = R[D]
                              if r1 then
                                local V1, g1 = (D + B1) - 1, E(B1)
                                k(G, D, V1, 1, g1)
                                r1[5] = g1
                                r1[4] = 1
                                R[D] = nil
                              end
                            end
                          end
                        end
                        return G[d[g]]()
                      end
                    end
                  else
                    if O >= 48 then
                      if O < 50 then
                        if O ~= 49 then
                          G[e[g]] = G[B[g]] % r[g]
                        else
                          G[B[g]] = t[r[g]]
                        end
                      elseif O ~= 51 then
                        G[d[g]] = G[B[g]] // e[g]
                      else
                        G[e[g]] = G[d[g]] - B[g]
                      end
                    elseif O >= 46 then
                      if O == 47 then
                        G[e[g]] = {}
                      else
                        G[B[g]] = G[e[g]] > G[d[g]]
                      end
                    else
                      G[d[g]] = e[g] - G[B[g]]
                    end
                  end
                else
                  if O < 32 then
                    if O >= 29 then
                      if O >= 30 then
                        if O ~= 31 then
                          local D, r1, B1 = d[g], G[e[g]], G[B[g]]
                          local V1, g1 = l(r1, 4294967295), l(B1, 4294967295)
                          local r1, x1, d1, F1 = l(V1, 65535), I(V1, 16), l(g1, 65535), I(g1, 16)
                          V1 = l((r1 * d1) + S(l((r1 * F1) + (x1 * d1), 65535), 16), 4294967295)
                          F1 = nil
                          repeat
                            B1 = V1 % 4294967296
                            if B1 ~= B1 then
                              F1 = 0
                              break
                            end
                            F1 = B1 - (B1 % 1)
                          until true
                          G[D] = F1
                        else
                          G[e[g]] = G[d[g]] - P[g]
                        end
                      else
                        local D, r1, B1 = d[g], h(B[g], (l(h(z, (l(I(z, 29), 7))), 536870911))), w[5]
                        local V1 = h(B1[D], 504006457)
                        B1[D] = V1
                        D, B1 = w[4], V1 + 1
                        V1 = Q(D, B1)
                        local g1, x1
                        if V1 < 128 then
                          g1, x1 = V1, B1 + 1
                        else
                          local d1 = Q(D, B1 + 1)
                          if d1 < 128 then
                            g1, x1 = (V1 - 128) + (d1 * 128), B1 + 2
                          else
                            local F1 = Q(D, B1 + 2)
                            if F1 < 128 then
                              g1, x1 = (((V1 - 128) * 128) + (d1 - 128)) + (F1 * 16384), B1 + 3
                            else
                              local O1 = Q(D, B1 + 3)
                              g1, x1 = ((((V1 - 128) + ((d1 - 128) * 128)) + ((F1 - 128) * 2097152)) + ((O1 % 128) * 16384)) + ((O1 - (O1 % 128)) * 2097152), B1 + 4
                            end
                          end
                        end
                        B1, V1 = r1 * 16843009, x1 + g1
                        local d1 = V1 - (g1 % 4)
                        for g1 = x1, d1 - 1, 4 do
                          H(D, g1, (h(v(D, g1), B1)))
                        end
                        for B1 = d1, V1 - 1, 1 do
                          Y(D, B1, (h(Q(D, B1), r1)))
                        end
                        d[g] = 51
                        B[g] = 18
                        e[g] = 104
                        x[g] = 56
                      end
                    else
                      if O >= 27 then
                        if O ~= 28 then
                          N, Z, M = B[g], d[g], e[g]
                          c = N + Z
                          G[N] = o(G[N](C(G, N + 1, c)))
                        else
                          g = if F[g] < G[d[g]] then g else B[g]
                        end
                      else
                        G[B[g]]()
                      end
                    end
                  else
                    if O < 35 then
                      if O >= 33 then
                        if O == 34 then
                          N, Z, M = e[g], d[g], B[g]
                          c = G[N]
                          k(G, N + 1, N + Z, M + 1, c)
                        else
                          N, Z, M, c = B[g], d[g], e[g], h(z, l(I(z, 14), 262143), (l(I(z, 28), 15)))
                          X = ((Z < 16384) and 7) or (((Z < 2097152) and 14) or 21)
                          m, L = I(Z, X), l(Z, S(1, X) - 1)
                          d[g] = h(L, 84, (l(c, 127)))
                          e[g] = h(M, 97, (l(I(c, 14), 127)))
                          x[g] = h(m, 126, (l(I(c, 21), 127)))
                          B[g] = h(N, 30, (l(I(c, 7), 127)))
                          g = g - 1
                        end
                      else
                        G[B[g]] = e[g] + G[d[g]]
                      end
                    else
                      if O < 37 then
                        if O ~= 36 then
                          N = B[g]
                          G[N], G[N + 1] = r[g], G[e[g]]
                        else
                          G[d[g]] = G[e[g]] <= B[g]
                        end
                      else
                        if O == 38 then
                          G[B[g]] = t[F[g]][G[d[g]]]
                        else
                          G[e[g]] = y1(G[B[g]])
                        end
                      end
                    end
                  end
                end
              end
            end
          else
            if O < 156 then
              if O < 130 then
                if O >= 117 then
                  if O < 123 then
                    if O < 120 then
                      local D = g
                      if O >= 118 then
                        if O ~= 119 then
                          N, Z, M = B[D], d[D], e[D]
                          c = N + Z
                          X = G[c]
                          m = X.n
                          L = (Z + m) - 1
                          X.n = L
                          k(X, 1, m, Z, X)
                          k(G, N + 1, c - 1, 1, X)
                          G[N] = o(G[N](C(X, 1, X.n)))
                        else
                          G[B[D]] = h(G[e[D]], r[D])
                        end
                      else
                        s = B[D]
                        g = e[D] + 1
                        break
                      end
                      g = D
                    else
                      if O < 121 then
                        N, Z, M, c = d[g], e[g], h(z, l(I(z, 14), 262143), (l(I(z, 28), 15))), B[g]
                        X = ((N < 2097152) and 7) or 14
                        m, L = l(N, S(1, X) - 1), I(N, X)
                        x[g] = h(L, 96, (l(I(M, 21), 127)))
                        e[g] = h(Z, 31, (l(I(M, 14), 127)))
                        B[g] = h(c, 100, (l(I(M, 7), 127)))
                        d[g] = h(m, 36, (l(M, 127)))
                        g = g - 1
                      else
                        if O ~= 122 then
                          if J then
                            for D in U, J, nil do
                              local r1 = J[D]
                              if r1 then
                                r1[5] = r1
                                r1[6] = G[D]
                                r1[4] = 6
                                J[D] = nil
                              end
                            end
                          end
                          if R then
                            for D, r1 in U, R, nil do
                              local B1 = r1[6]
                              if R then
                                r1 = R[D]
                                if r1 then
                                  local V1, g1 = (D + B1) - 1, E(B1)
                                  k(G, D, V1, 1, g1)
                                  r1[5] = g1
                                  r1[4] = 1
                                  R[D] = nil
                                end
                              end
                            end
                          end
                          return G[d[g]]
                        else
                          G[B[g]] = l(G[e[g]], r[g])
                        end
                      end
                    end
                  else
                    if O >= 126 then
                      if O < 128 then
                        if O == 127 then
                          G[d[g]] = G[e[g]] + P[g]
                        else
                          G[B[g]](C(G[e[g]], 1, G[e[g]].n))
                        end
                      elseif O ~= 129 then
                        G[e[g]] = G[B[g]](C(G[d[g]], 1, G[d[g]].n))
                      else
                        G[e[g]] = G[d[g]] % B[g]
                      end
                    elseif O >= 124 then
                      if O == 125 then
                        if J then
                          for D in U, J, nil do
                            local r1 = J[D]
                            if r1 then
                              r1[5] = r1
                              r1[6] = G[D]
                              r1[4] = 6
                              J[D] = nil
                            end
                          end
                        end
                        if R then
                          for D, r1 in U, R, nil do
                            local B1 = r1[6]
                            if R then
                              r1 = R[D]
                              if r1 then
                                local V1, g1 = (D + B1) - 1, E(B1)
                                k(G, D, V1, 1, g1)
                                r1[5] = g1
                                r1[4] = 1
                                R[D] = nil
                              end
                            end
                          end
                        end
                        return G[d[g]](G[B[g]], G[e[g]])
                      else
                        G[e[g]] = G[B[g]] <= G[d[g]]
                      end
                    else
                      G[e[g]] = G[d[g]] ~= B[g]
                    end
                  end
                else
                  if O < 110 then
                    if O >= 107 then
                      if O >= 108 then
                        if O ~= 109 then
                          G[d[g]] = h(F[g], P[g])
                        else
                          g = d[g]
                        end
                      else
                        G[e[g]] = f
                      end
                    else
                      if O >= 105 then
                        if O == 106 then
                          G[e[g]] = K(G[d[g]], G[B[g]])
                        else
                          local D, r1, B1 = e[g], d[g], w[5]
                          local V1 = h(B1[D], 504006457)
                          B1[D] = V1
                          B1, D = w[4], V1 + 1
                          V1 = Q(B1, D)
                          local g1, x1
                          if V1 < 128 then
                            g1, x1 = V1, D + 1
                          else
                            local d1 = Q(B1, D + 1)
                            if d1 < 128 then
                              g1, x1 = (V1 - 128) + (d1 * 128), D + 2
                            else
                              local F1 = Q(B1, D + 2)
                              if F1 < 128 then
                                g1, x1 = (((V1 - 128) * 128) + (d1 - 128)) + (F1 * 16384), D + 3
                              else
                                local O1 = Q(B1, D + 3)
                                g1, x1 = ((((V1 - 128) + ((d1 - 128) * 128)) + ((F1 - 128) * 2097152)) + ((O1 % 128) * 16384)) + ((O1 - (O1 % 128)) * 2097152), D + 4
                              end
                            end
                          end
                          D, V1 = r1 * 16843009, x1 + g1
                          local d1 = V1 - (g1 % 4)
                          for g1 = x1, d1 - 1, 4 do
                            H(B1, g1, (h(v(B1, g1), D)))
                          end
                          for D = d1, V1 - 1, 1 do
                            Y(B1, D, (h(Q(B1, D), r1)))
                          end
                          e[g] = 154
                          d[g] = 127
                          B[g] = 194
                          x[g] = 56
                        end
                      else
                        G[e[g]] = G[B[g]] == G[d[g]]
                      end
                    end
                  else
                    if O < 113 then
                      if O < 111 then
                        G[d[g]] = G[e[g]] * P[g]
                      else
                        if O ~= 112 then
                          G[B[g]] = t[r[g]][F[g]]
                        else
                          g = if G[d[g]] ~= G[e[g]] then B[g] else g
                        end
                      end
                    else
                      if O >= 115 then
                        if O ~= 116 then
                          g = if G[d[g]] < G[e[g]] then g else B[g]
                        else
                          G[d[g]] = K(F[g], G[B[g]])
                        end
                      else
                        if O ~= 114 then
                          G[d[g]](G[e[g]], C(G[B[g]], 1, G[B[g]].n))
                        else
                          G[e[g]] = T[d[g]][G[B[g]]]
                        end
                      end
                    end
                  end
                end
              else
                if O < 143 then
                  if O >= 136 then
                    if O < 139 then
                      if O < 137 then
                        G[d[g]] = S(G[B[g]], e[g])
                      else
                        if O ~= 138 then
                          G[B[g]] = G[e[g]] * G[d[g]]
                        else
                          g = if P[g] <= G[d[g]] then g else e[g]
                        end
                      end
                    else
                      if O >= 141 then
                        if O ~= 142 then
                          G[B[g]] = I(G[d[g]], e[g])
                        else
                          local D, r1, B1 = B[g], r[g], G[e[g]]
                          local V1, g1 = l(r1, 4294967295), l(B1, 4294967295)
                          local r1, x1, d1, F1 = l(V1, 65535), I(V1, 16), l(g1, 65535), I(g1, 16)
                          B1 = l((r1 * d1) + S(l((r1 * F1) + (x1 * d1), 65535), 16), 4294967295)
                          V1 = nil
                          repeat
                            x1 = B1 % 4294967296
                            if x1 ~= x1 then
                              V1 = 0
                              break
                            end
                            V1 = x1 - (x1 % 1)
                          until true
                          G[D] = V1
                        end
                      elseif O ~= 140 then
                        G[B[g]] = G
                      else
                        if J then
                          for D in U, J, nil do
                            local r1 = J[D]
                            if r1 then
                              r1[5] = r1
                              r1[6] = G[D]
                              r1[4] = 6
                              J[D] = nil
                            end
                          end
                        end
                        if R then
                          for D, r1 in U, R, nil do
                            local B1 = r1[6]
                            if R then
                              r1 = R[D]
                              if r1 then
                                local V1 = E(B1)
                                k(G, D, (D + B1) - 1, 1, V1)
                                r1[5] = V1
                                r1[4] = 1
                                R[D] = nil
                              end
                            end
                          end
                        end
                        return G[e[g]], G[d[g]]
                      end
                    end
                  else
                    if O >= 133 then
                      if O < 134 then
                        N = B[g]
                        local D, r1 = A()
                        if D then
                          G[N] = r1
                          g = e[g]
                        else
                          g = d[g]
                        end
                        Z, M = D, r1
                      else
                        if O == 135 then
                          G[d[g]] = o(G[e[g]](G[B[g]]))
                        else
                          Z, N = B[g], e[g] + 1
                          for D = 1, d[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            d[N] = h(d[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            e[N] = h(e[N], (l(I(Z, 14), 127)))
                            x[N] = h(x[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          x[g] = 56
                        end
                      end
                    else
                      if O < 131 then
                        N = B[g]
                        G[N], G[N + 1] = r[g], F[g]
                      else
                        if O == 132 then
                          G[e[g]] = G[d[g]] ~= P[g]
                        else
                          G[e[g]] = o(G[B[g]]())
                        end
                      end
                    end
                  end
                else
                  if O >= 149 then
                    if O < 152 then
                      if O >= 150 then
                        if O ~= 151 then
                          g = if G[d[g]] ~= F[g] then B[g] else g
                        else
                          N, Z = B[g], G[d[g]]
                          G[N + 1] = Z
                          G[N] = Z[F[g]]
                          G[e[g + 1]] = G[d[g + 1]]
                          G[B[g + 2]] = F[g + 2]
                          G[e[g + 3]] = G[d[g + 3]]
                          N = B[g + 4]
                          Z, M, c = G[N], G[N + 1], G[N + 2]
                          G[N] = Z(M, c)
                          g = g + 4
                        end
                      else
                        G[e[g]] = G[d[g]] >= G[B[g]]
                      end
                    else
                      if O >= 154 then
                        if O == 155 then
                          z = G[e[g]]
                        else
                          N = T[d[g]]
                          N[5][N[4]] = G[B[g]]
                        end
                      else
                        if O ~= 153 then
                          G[d[g]] = G[B[g]] - G[e[g]]
                        else
                          N, Z, M = B[g], e[g], d[g]
                          c, X, m = (N + M) - 1, N + Z, o(G[N](C(G, N + 1, N + Z)))
                          k(m, 1, M, N, G)
                        end
                      end
                    end
                  else
                    if O >= 146 then
                      if O < 147 then
                        G[d[g]] = G[B[g]] / e[g]
                      elseif O == 148 then
                        G[e[g]] = E(B[g])
                      else
                        G[e[g]](P[g], C(G[d[g]], 1, G[d[g]].n))
                      end
                    else
                      if O >= 144 then
                        if O ~= 145 then
                          t[P[g]] = F[g]
                        else
                          G[d[g]] = G[e[g]] >= B[g]
                        end
                      else
                        N = T[d[g]]
                        N[5][N[4]] = F[g]
                      end
                    end
                  end
                end
              end
            else
              if O >= 182 then
                if O >= 195 then
                  if O >= 202 then
                    if O >= 205 then
                      if O >= 207 then
                        if O ~= 208 then
                          if J then
                            local D = d[g]
                            local r1 = J[D]
                            if r1 then
                              r1[5] = r1
                              r1[6] = G[D]
                              r1[4] = 6
                              J[D] = nil
                            end
                          end
                        else
                          G[d[g]] = T[e[g]]
                        end
                      else
                        if O == 206 then
                          G[d[g]] = G[e[g]] + G[B[g]]
                        else
                          a = p
                          p, N, Z = {[8] = _, [5] = b, [9] = q, [7] = a, [6] = A}, B[g], u(W)
                          Z(y, G[N], G[N + 1], G[N + 2])
                          b = d[g]
                          g, A = e[g], Z
                        end
                      end
                    else
                      if O < 203 then
                        y[e[g]] = G[B[g]]
                      else
                        if O == 204 then
                          g = if G[B[g]] < d[g] then g else e[g]
                        else
                          N = T[e[g]]
                          G[d[g]] = N[5][N[4]][P[g]]
                        end
                      end
                    end
                  else
                    if O >= 198 then
                      if O < 200 then
                        if O ~= 199 then
                          G[e[g]][G[d[g]]] = B[g]
                        else
                          G[d[g]] = G[e[g]] < B[g]
                        end
                      else
                        if O == 201 then
                          N = e[g]
                          G[N], G[N + 1] = G[B[g]], d[g]
                        else
                          g = if e[g] < G[B[g]] then g else d[g]
                        end
                      end
                    else
                      if O < 196 then
                        G[e[g]] = G[B[g]][r[g]]
                      else
                        if O == 197 then
                          N, Z = B[g], G[d[g]]
                          G[N + 1] = Z
                          G[N] = Z[F[g]]
                          G[e[g + 1]] = G[d[g + 1]]
                          G[B[g + 2]] = F[g + 2]
                          G[e[g + 3]] = G[d[g + 3]]
                          g = g + 3
                        else
                          N, Z = B[g], G[d[g]]
                          G[N + 1] = Z
                          G[N] = Z[F[g]]
                        end
                      end
                    end
                  end
                else
                  if O < 188 then
                    if O >= 185 then
                      if O >= 186 then
                        if O == 187 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1, V1 = a + r1, E(r1)
                                  k(G, a, B1 - 1, 1, V1)
                                  D[5] = V1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return
                        else
                          G[B[g]] = G[e[g]](r[g])
                        end
                      else
                        G[e[g]] = l(r[g], G[B[g]])
                      end
                    else
                      if O < 183 then
                        N = T[B[g]]
                        N[5][N[4]][G[e[g]]] = d[g]
                      else
                        if O ~= 184 then
                          G[e[g]] = G[B[g]] .. r[g]
                        else
                          G[d[g]] = P[g] + F[g]
                        end
                      end
                    end
                  else
                    if O >= 191 then
                      if O < 193 then
                        if O ~= 192 then
                          G[e[g]][P[g]] = G[d[g]]
                        else
                          N, Z, M = d[g], B[g], e[g]
                          c, X = G[N], N + Z
                          m = G[X]
                          k(G, N + 1, X - 1, M + 1, c)
                          k(m, 1, m.n, M + Z, c)
                        end
                      else
                        if O ~= 194 then
                          G[e[g]] = G[d[g]] * B[g]
                        else
                          Z, N = (h(B[g], (l(h(f, (l(I(f, 29), 7))), 536870911)))), d[g] + 1
                          for a = 1, e[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            d[N] = h(d[N], (l(I(Z, 0), 127)))
                            B[N] = h(B[N], (l(I(Z, 7), 127)))
                            e[N] = h(e[N], (l(I(Z, 14), 127)))
                            x[N] = h(x[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          x[g] = 56
                        end
                      end
                    else
                      if O >= 189 then
                        if O == 190 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1, V1 = a + r1, E(r1)
                                  k(G, a, B1 - 1, 1, V1)
                                  D[5] = V1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return G[d[g]](G[e[g]], C(G[B[g]], 1, G[B[g]].n))
                        else
                          t[r[g]][P[g]] = F[g]
                        end
                      else
                        t[r[g]][F[g]] = G[B[g]]
                      end
                    end
                  end
                end
              else
                if O < 169 then
                  if O < 162 then
                    if O < 159 then
                      if O >= 157 then
                        if O ~= 158 then
                          G[e[g]] = -G[B[g]]
                        else
                          G[d[g]] = h(P[g], G[e[g]])
                        end
                      else
                        g = if e[g] <= G[d[g]] then g else B[g]
                      end
                    else
                      if O >= 160 then
                        if O ~= 161 then
                          G[e[g]] = l(G[B[g]], d[g])
                        else
                          G[B[g]](G[e[g]], G[d[g]])
                        end
                      else
                        G[d[g]] = G[B[g]] + e[g]
                      end
                    end
                  else
                    if O >= 165 then
                      if O >= 167 then
                        if O ~= 168 then
                          G[e[g]] = #G[B[g]]
                        else
                          G[d[g]] = e[g] % G[B[g]]
                        end
                      elseif O ~= 166 then
                        G[d[g]][e[g]] = G[B[g]]
                      else
                        G[B[g]] = not G[e[g]]
                      end
                    else
                      if O >= 163 then
                        if O ~= 164 then
                          N = B[g]
                          G[N], G[N + 1] = G[d[g]], F[g]
                        else
                          G[e[g]][r[g]] = B[g]
                        end
                      else
                        G[d[g]][e[g]] = P[g]
                      end
                    end
                  end
                else
                  if O < 175 then
                    if O < 172 then
                      if O >= 170 then
                        if O ~= 171 then
                          g = if G[e[g]] < r[g] then g else B[g]
                        else
                          local a, D, r1 = B[g], G[d[g]], e[g]
                          local B1, V1 = l(D, 4294967295), l(r1, 4294967295)
                          local r1, g1, x1, d1 = l(B1, 65535), I(B1, 16), l(V1, 65535), I(V1, 16)
                          B1 = l((r1 * x1) + S(l((r1 * d1) + (g1 * x1), 65535), 16), 4294967295)
                          D = nil
                          repeat
                            g1 = B1 % 4294967296
                            if g1 ~= g1 then
                              D = 0
                              break
                            end
                            D = g1 - (g1 % 1)
                          until true
                          G[a] = D
                        end
                      else
                        G[B[g]] = F[g]
                      end
                    else
                      if O >= 173 then
                        if O ~= 174 then
                          if J then
                            for a in U, J, nil do
                              local D = J[a]
                              if D then
                                D[5] = D
                                D[6] = G[a]
                                D[4] = 6
                                J[a] = nil
                              end
                            end
                          end
                          if R then
                            for a, D in U, R, nil do
                              local r1 = D[6]
                              if R then
                                D = R[a]
                                if D then
                                  local B1 = E(r1)
                                  k(G, a, (a + r1) - 1, 1, B1)
                                  D[5] = B1
                                  D[4] = 1
                                  R[a] = nil
                                end
                              end
                            end
                          end
                          return G[d[g]](G[B[g]])
                        else
                          local a, D, r1 = B[g], d[g], G[e[g]]
                          local B1, V1 = l(D, 4294967295), l(r1, 4294967295)
                          local D, g1, x1, d1 = l(B1, 65535), I(B1, 16), l(V1, 65535), I(V1, 16)
                          B1 = l((D * x1) + S(l((D * d1) + (g1 * x1), 65535), 16), 4294967295)
                          r1 = nil
                          repeat
                            g1 = B1 % 4294967296
                            if g1 ~= g1 then
                              r1 = 0
                              break
                            end
                            r1 = g1 - (g1 % 1)
                          until true
                          G[a] = r1
                        end
                      else
                        N = T[d[g]]
                        N[5][N[4]][P[g]] = e[g]
                      end
                    end
                  else
                    if O < 178 then
                      if O >= 176 then
                        if O == 177 then
                          local a, D, r1 = B[g], G[e[g]]
                          repeat
                            local B1 = D % 4294967296
                            if B1 ~= B1 then
                              r1 = 0
                              break
                            end
                            r1 = B1 - (B1 % 1)
                          until true
                          G[a] = r1
                        else
                          local a, D, r1 = e[g], G[B[g]], r[g]
                          local r, B1 = l(D, 4294967295), l(r1, 4294967295)
                          local D, r1, V1, g1 = l(r, 65535), I(r, 16), l(B1, 65535), I(B1, 16)
                          r = l((D * V1) + S(l((D * g1) + (r1 * V1), 65535), 16), 4294967295)
                          V1 = nil
                          repeat
                            D = r % 4294967296
                            if D ~= D then
                              V1 = 0
                              break
                            end
                            V1 = D - (D % 1)
                          until true
                          G[a] = V1
                        end
                      else
                        g = G[d[g]]
                      end
                    else
                      if O >= 180 then
                        if O == 181 then
                          G[e[g]] = y
                        else
                          G[d[g]](P[g])
                        end
                      elseif O ~= 179 then
                        G[B[g]] = T[d[g]][F[g]]
                      else
                        G[e[g]] = G[d[g]] % G[B[g]]
                      end
                    end
                  end
                end
              end
            end
          end
          g = g + 1
        end
      else
      end
      if s == 13 then
        while true do
          local r, O = d[g]
          if r >= 91 then
            if r >= 136 then
              if r < 159 then
                if r < 147 then
                  if r < 141 then
                    if r < 138 then
                      if r == 137 then
                        G[B[g]](G[x[g]], C(G[e[g]], 1, G[e[g]].n))
                      else
                        g = if G[e[g]] <= G[B[g]] then g else x[g]
                      end
                    else
                      if r >= 139 then
                        if r == 140 then
                          O = p
                          p, N = {[8] = _, [5] = b, [9] = q, [7] = O, [6] = A}, x[g]
                          _, q = G[N + 2] + 0, G[N + 1] + 0
                          A = G[N] - _
                          g = B[g]
                        else
                          g = if G[x[g]] then e[g] else B[g]
                        end
                      else
                        G[e[g]] = h(G[x[g]], G[B[g]])
                      end
                    end
                  else
                    if r >= 144 then
                      if r < 145 then
                        G[e[g]] = G[B[g]] % x[g]
                      elseif r == 146 then
                        G[x[g]] = G[B[g]] * F[g]
                      else
                        G[e[g]] = B[g] - G[x[g]]
                      end
                    elseif r >= 142 then
                      if r ~= 143 then
                        G[B[g]] = G[e[g]] / G[x[g]]
                      else
                        G[x[g]] = G[e[g]] > P[g]
                      end
                    else
                      G[x[g]] = G[B[g]] - G[e[g]]
                    end
                  end
                else
                  if r < 153 then
                    if r >= 150 then
                      if r >= 151 then
                        if r ~= 152 then
                          G[x[g]] = G[e[g]] ~= P[g]
                        else
                          G[e[g]][G[x[g]]] = G[B[g]]
                        end
                      else
                        z = G[e[g]]
                      end
                    else
                      if r >= 148 then
                        if r ~= 149 then
                          g = e[g]
                        else
                          local s, a, D = B[g], h(x[g], (l(h(z, (l(I(z, 29), 7))), 536870911))), w[5]
                          local r1 = h(D[s], 504006457)
                          D[s] = r1
                          D, s = w[4], r1 + 1
                          r1 = Q(D, s)
                          local B1, V1
                          if r1 < 128 then
                            B1, V1 = r1, s + 1
                          else
                            local g1 = Q(D, s + 1)
                            if g1 < 128 then
                              B1, V1 = (r1 - 128) + (g1 * 128), s + 2
                            else
                              local x1 = Q(D, s + 2)
                              if x1 < 128 then
                                B1, V1 = (((r1 - 128) * 128) + (g1 - 128)) + (x1 * 16384), s + 3
                              else
                                local d1 = Q(D, s + 3)
                                B1, V1 = ((((r1 - 128) + ((g1 - 128) * 128)) + ((x1 - 128) * 2097152)) + ((d1 % 128) * 16384)) + ((d1 - (d1 % 128)) * 2097152), s + 4
                              end
                            end
                          end
                          s, r1 = a * 16843009, V1 + B1
                          local g1 = r1 - (B1 % 4)
                          for B1 = V1, g1 - 1, 4 do
                            H(D, B1, (h(v(D, B1), s)))
                          end
                          for s = g1, r1 - 1, 1 do
                            Y(D, s, (h(Q(D, s), a)))
                          end
                          B[g] = 177
                          x[g] = 207
                          e[g] = 78
                          d[g] = 49
                        end
                      else
                        g = if x[g] < G[e[g]] then g else B[g]
                      end
                    end
                  else
                    if r < 156 then
                      if r < 154 then
                        N = e[g]
                        G[N], G[N + 1] = x[g], P[g]
                      else
                        if r == 155 then
                          G[e[g]] = T[x[g]][G[B[g]]]
                        else
                          G[e[g]] = f
                        end
                      end
                    else
                      if r >= 157 then
                        if r == 158 then
                          G[x[g]](F[g], P[g])
                        else
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local D = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local r1 = E(D)
                                  k(G, s, (s + D) - 1, 1, r1)
                                  a[5] = r1
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return G[e[g]](G[B[g]], G[x[g]])
                        end
                      else
                        G[B[g]](F[g])
                      end
                    end
                  end
                end
              else
                if r >= 170 then
                  if r >= 176 then
                    if r < 179 then
                      if r < 177 then
                        G[x[g]] = G[B[g]] / e[g]
                      elseif r == 178 then
                        G[x[g]] = G[B[g]][e[g]]
                      else
                        G[B[g]] = G[x[g]] // G[e[g]]
                      end
                    elseif r >= 180 then
                      if r == 181 then
                        G[x[g]] = G[B[g]] <= G[e[g]]
                      else
                        G[x[g]][G[B[g]]] = F[g]
                      end
                    else
                      G[e[g]] = not (B[g] < G[x[g]])
                    end
                  else
                    if r < 173 then
                      if r >= 171 then
                        if r == 172 then
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local D = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local r1, B1 = (s + D) - 1, E(D)
                                  k(G, s, r1, 1, B1)
                                  a[5] = B1
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return G[B[g]], G[x[g]], G[e[g]]
                        else
                          G[B[g]] = G[x[g]] ~= e[g]
                        end
                      else
                        G[x[g]] = z
                      end
                    else
                      if r >= 174 then
                        if r == 175 then
                          G[x[g]] = G[B[g]](C(G[e[g]], 1, G[e[g]].n))
                        else
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local D = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local r1 = E(D)
                                  k(G, s, (s + D) - 1, 1, r1)
                                  a[5] = r1
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]](P[g])
                        end
                      else
                        g = if x[g] <= G[e[g]] then g else B[g]
                      end
                    end
                  end
                else
                  if r >= 164 then
                    if r < 167 then
                      if r >= 165 then
                        if r ~= 166 then
                          N = T[e[g]]
                          G[x[g]] = N[5][N[4]][P[g]]
                        else
                          G[B[g]] = y1(G[x[g]])
                        end
                      else
                        if J then
                          for s in U, J, nil do
                            local a = J[s]
                            if a then
                              a[5] = a
                              a[6] = G[s]
                              a[4] = 6
                              J[s] = nil
                            end
                          end
                        end
                        if R then
                          for s, a in U, R, nil do
                            local D = a[6]
                            if R then
                              a = R[s]
                              if a then
                                local y1 = E(D)
                                k(G, s, (s + D) - 1, 1, y1)
                                a[5] = y1
                                a[4] = 1
                                R[s] = nil
                              end
                            end
                          end
                        end
                        return G[x[g]](C(G[e[g]], 1, G[e[g]].n))
                      end
                    else
                      if r < 168 then
                        A, q = p[6], p[9]
                        _, b, p = p[8], p[5], p[7]
                      else
                        if r == 169 then
                          G[e[g]] = G[B[g]] < x[g]
                        else
                          local s, a = P[g]
                          if s then
                            local D = #s / 3
                            if D > 0 then
                              a = {}
                              local y1, r1 = J, R
                              for B1 = 1, D, 1 do
                                local D = (B1 - 1) * 3
                                local V1, g1 = s[D + 3], s[D + 2]
                                if V1 == 3 then
                                  y1 = y1 or {}
                                  local x1 = y1[g1]
                                  if x1 then
                                  else
                                    x1 = {[4] = g1, [5] = G}
                                    y1[g1] = x1
                                  end
                                  a[B1] = x1
                                else
                                  if V1 == 2 then
                                    a[B1] = G[g1]
                                  else
                                    if V1 == 1 then
                                      a[B1] = T[g1]
                                    else
                                      if V1 == 0 then
                                        r1 = r1 or {}
                                        local V1 = r1[g1]
                                        if V1 then
                                        else
                                          V1 = {[6] = s[D + 1], [5] = G, [4] = g1}
                                          r1[g1] = V1
                                        end
                                        a[B1] = V1
                                      else
                                      end
                                    end
                                  end
                                end
                              end
                              J, R = y1, r1
                            else
                            end
                          else
                          end
                          G[e[g]] = V[g](a)
                          N = a
                        end
                      end
                    end
                  else
                    if r < 161 then
                      if r ~= 160 then
                        t[F[g]] = V[g]
                      else
                        G[x[g]] = G[e[g]] == P[g]
                      end
                    else
                      if r < 162 then
                        N = B[g]
                        G[N], G[N + 1] = V[g], e[g]
                      else
                        if r ~= 163 then
                          G[B[g]] = G[x[g]] ~= G[e[g]]
                        else
                          Z, N = (h(x[g], (l(h(z, (l(I(z, 29), 7))), 536870911)))), B[g] + 1
                          for s = 1, e[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            B[N] = h(B[N], (l(I(Z, 0), 127)))
                            x[N] = h(x[N], (l(I(Z, 7), 127)))
                            e[N] = h(e[N], (l(I(Z, 14), 127)))
                            d[N] = h(d[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          d[g] = 49
                        end
                      end
                    end
                  end
                end
              end
            else
              if r < 113 then
                if r >= 102 then
                  if r >= 107 then
                    if r < 110 then
                      if r < 108 then
                        N, Z, M = e[g], x[g], B[g]
                        c = N + Z
                        X = G[c]
                        m = X.n
                        L = (Z + m) - 1
                        X.n = L
                        k(X, 1, m, Z, X)
                        k(G, N + 1, c - 1, 1, X)
                        G[N] = o(G[N](C(X, 1, X.n)))
                      else
                        if r ~= 109 then
                          G[e[g]] = G[B[g]] - x[g]
                        else
                          t[F[g]][V[g]] = P[g]
                        end
                      end
                    else
                      if r >= 111 then
                        if r == 112 then
                          f = G[x[g]]
                        else
                          G[x[g]][P[g]] = e[g]
                        end
                      else
                        if J then
                          local s = e[g]
                          local a = J[s]
                          if a then
                            a[5] = a
                            a[6] = G[s]
                            a[4] = 6
                            J[s] = nil
                          end
                          s = x[g]
                          a = J[s]
                          if a then
                            a[5] = a
                            a[6] = G[s]
                            a[4] = 6
                            J[s] = nil
                          end
                          a = B[g]
                          s = J[a]
                          if s then
                            s[5] = s
                            s[6] = G[a]
                            s[4] = 6
                            J[a] = nil
                          end
                        end
                      end
                    end
                  else
                    if r < 104 then
                      if r == 103 then
                        t[V[g]] = G[e[g]]
                      else
                        G[B[g]] = G[e[g]] < V[g]
                      end
                    else
                      if r >= 105 then
                        if r ~= 106 then
                          G[B[g]] = G[e[g]] == G[x[g]]
                        else
                          G[x[g]] = G[e[g]] * G[B[g]]
                        end
                      else
                        Z, N = (h(x[g], (l(h(f, (l(I(f, 29), 7))), 536870911)))), B[g] + 1
                        for s = 1, e[g], 1 do
                          Z = l(h(Z, (S(Z, 13))), 536870911)
                          Z = h(Z, (I(Z, 13)))
                          Z = l(h(Z, (S(Z, 14))), 536870911)
                          B[N] = h(B[N], (l(I(Z, 0), 127)))
                          x[N] = h(x[N], (l(I(Z, 7), 127)))
                          e[N] = h(e[N], (l(I(Z, 14), 127)))
                          d[N] = h(d[N], (l(I(Z, 21), 127)))
                          N = N + 1
                        end
                        d[g] = 49
                      end
                    end
                  end
                else
                  if r < 96 then
                    if r < 93 then
                      if r == 92 then
                        if J then
                          for s in U, J, nil do
                            local a = J[s]
                            if a then
                              a[5] = a
                              a[6] = G[s]
                              a[4] = 6
                              J[s] = nil
                            end
                          end
                        end
                        if R then
                          for s, a in U, R, nil do
                            local D = a[6]
                            if R then
                              a = R[s]
                              if a then
                                local y1, r1 = s + D, E(D)
                                k(G, s, y1 - 1, 1, r1)
                                a[5] = r1
                                a[4] = 1
                                R[s] = nil
                              end
                            end
                          end
                        end
                        return G[e[g]], C(G[B[g]], 1, G[B[g]].n)
                      else
                        t[V[g]][F[g]] = G[B[g]]
                      end
                    else
                      local s, a, D
                      if r >= 94 then
                        if r == 95 then
                          if J then
                            for y1 in U, J, nil do
                              local r1 = J[y1]
                              if r1 then
                                r1[5] = r1
                                r1[6] = G[y1]
                                r1[4] = 6
                                J[y1] = nil
                              end
                            end
                          end
                          if R then
                            for y1, r1 in U, R, nil do
                              local B1 = r1[6]
                              if R then
                                r1 = R[y1]
                                if r1 then
                                  local V1, g1 = (y1 + B1) - 1, E(B1)
                                  k(G, y1, V1, 1, g1)
                                  r1[5] = g1
                                  r1[4] = 1
                                  R[y1] = nil
                                end
                              end
                            end
                          end
                          return V[g], G[B[g]]
                        else
                          N, s, a, D = e[g], A()
                          if s then
                            G[N] = a
                            G[N + 1] = D
                            g = B[g]
                          else
                            g = x[g]
                          end
                        end
                      else
                        N = B[g]
                        M = N + e[g]
                        if J then
                          for y1 in U, J, nil do
                            local r1 = J[y1]
                            if r1 then
                              r1[5] = r1
                              r1[6] = G[y1]
                              r1[4] = 6
                              J[y1] = nil
                            end
                          end
                        end
                        if R then
                          for y1, r1 in U, R, nil do
                            local B1 = r1[6]
                            if R then
                              r1 = R[y1]
                              if r1 then
                                local V1, g1 = (y1 + B1) - 1, E(B1)
                                k(G, y1, V1, 1, g1)
                                r1[5] = g1
                                r1[4] = 1
                                R[y1] = nil
                              end
                            end
                          end
                        end
                        return G[N](C(G, N + 1, M))
                      end
                      Z, M, c = s, a, D
                    end
                  else
                    if r >= 99 then
                      if r < 100 then
                        G[e[g]] = G[x[g]] == B[g]
                      else
                        if r ~= 101 then
                          g = if G[B[g]] ~= F[g] then x[g] else g
                        else
                          N = T[e[g]]
                          N[5][N[4]] = G[B[g]]
                        end
                      end
                    else
                      if r >= 97 then
                        if r == 98 then
                          N = x[g]
                          G[N], G[N + 1] = G[B[g]], G[e[g]]
                        else
                          G[B[g]], G[e[g]] = G[x[g]]()
                        end
                      else
                        N = B[g]
                        G[N], G[N + 1] = F[g], G[x[g]]
                      end
                    end
                  end
                end
              else
                if r < 124 then
                  if r < 118 then
                    if r >= 115 then
                      if r < 116 then
                        G[B[g]] = l(G[x[g]], G[e[g]])
                      elseif r == 117 then
                        if J then
                          for s in U, J, nil do
                            local a = J[s]
                            if a then
                              a[5] = a
                              a[6] = G[s]
                              a[4] = 6
                              J[s] = nil
                            end
                          end
                        end
                        if R then
                          for s, a in U, R, nil do
                            local D = a[6]
                            if R then
                              a = R[s]
                              if a then
                                local y1 = E(D)
                                k(G, s, (s + D) - 1, 1, y1)
                                a[5] = y1
                                a[4] = 1
                                R[s] = nil
                              end
                            end
                          end
                        end
                        return G[B[g]](G[e[g]])
                      else
                        G[B[g]] = G[e[g]]
                      end
                    else
                      if r ~= 114 then
                        G[x[g]] = y[B[g]]
                      else
                        N = T[e[g]]
                        N[5][N[4]][P[g]] = V[g]
                      end
                    end
                  else
                    if r < 121 then
                      if r < 119 then
                        G[x[g]] = {}
                      else
                        if r ~= 120 then
                          G[x[g]] = G[B[g]] * e[g]
                        else
                          Z, N = e[g], B[g] + 1
                          for s = 1, x[g], 1 do
                            Z = l(h(Z, (S(Z, 13))), 536870911)
                            Z = h(Z, (I(Z, 13)))
                            Z = l(h(Z, (S(Z, 14))), 536870911)
                            B[N] = h(B[N], (l(I(Z, 0), 127)))
                            x[N] = h(x[N], (l(I(Z, 7), 127)))
                            e[N] = h(e[N], (l(I(Z, 14), 127)))
                            d[N] = h(d[N], (l(I(Z, 21), 127)))
                            N = N + 1
                          end
                          d[g] = 49
                        end
                      end
                    else
                      if r >= 122 then
                        if r == 123 then
                          N = B[g]
                          G[N], G[N + 1] = x[g], e[g]
                        else
                          local s, a, D = e[g], G[B[g]]
                          repeat
                            local y1 = a % 4294967296
                            if y1 ~= y1 then
                              D = 0
                              break
                            end
                            D = y1 - (y1 % 1)
                          until true
                          G[s] = D
                        end
                      else
                        G[e[g]] = G[x[g]] // B[g]
                      end
                    end
                  end
                else
                  if r < 130 then
                    if r >= 127 then
                      if r >= 128 then
                        if r ~= 129 then
                          G[x[g]] = h(G[B[g]], F[g])
                        else
                          N, Z, M = e[g], B[g], x[g]
                          c = N + Z
                          G[N] = o(G[N](C(G, N + 1, c)))
                        end
                      else
                        g = if G[e[g]] ~= G[x[g]] then B[g] else g
                      end
                    else
                      if r < 125 then
                        G[x[g]] = #G[e[g]]
                      else
                        if r == 126 then
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local D = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local y1, r1 = s + D, E(D)
                                  k(G, s, y1 - 1, 1, r1)
                                  a[5] = r1
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return G[x[g]]
                        else
                          g = if G[x[g]] < B[g] then g else e[g]
                        end
                      end
                    end
                  else
                    if r >= 133 then
                      if r >= 134 then
                        if r == 135 then
                          G[e[g]] = o(G[x[g]](P[g]))
                        else
                          G[x[g]] = K(G[B[g]], G[e[g]])
                        end
                      else
                        G[e[g]] = G[B[g]] .. G[x[g]]
                      end
                    elseif r >= 131 then
                      if r ~= 132 then
                        G[e[g]][x[g]] = P[g]
                      else
                        if J then
                          for s in U, J, nil do
                            local a = J[s]
                            if a then
                              a[5] = a
                              a[6] = G[s]
                              a[4] = 6
                              J[s] = nil
                            end
                          end
                        end
                        if R then
                          for s, a in U, R, nil do
                            local D = a[6]
                            if R then
                              a = R[s]
                              if a then
                                local y1, r1 = (s + D) - 1, E(D)
                                k(G, s, y1, 1, r1)
                                a[5] = r1
                                a[4] = 1
                                R[s] = nil
                              end
                            end
                          end
                        end
                        return G[x[g]], P[g]
                      end
                    else
                      G[B[g]](G[e[g]], G[x[g]])
                    end
                  end
                end
              end
            end
          else
            if r >= 45 then
              if r >= 68 then
                if r < 79 then
                  if r < 73 then
                    if r < 70 then
                      if r == 69 then
                        G[e[g]][V[g]] = P[g]
                      else
                        G[x[g]] = t[P[g]]
                      end
                    elseif r < 71 then
                      G[e[g]](C(G[B[g]], 1, G[B[g]].n))
                    elseif r ~= 72 then
                      local s, a, D = e[g], P[g], G[x[g]]
                      local y1, r1 = l(a, 4294967295), l(D, 4294967295)
                      local B1, V1, g1, x1 = l(y1, 65535), I(y1, 16), l(r1, 65535), I(r1, 16)
                      y1 = l((B1 * g1) + S(l((B1 * x1) + (V1 * g1), 65535), 16), 4294967295)
                      a = nil
                      repeat
                        D = y1 % 4294967296
                        if D ~= D then
                          a = 0
                          break
                        end
                        a = D - (D % 1)
                      until true
                      G[s] = a
                    else
                      G[B[g]] = G[e[g]] + x[g]
                    end
                  else
                    if r >= 76 then
                      if r >= 77 then
                        if r == 78 then
                          N, Z, M = x[g], e[g], B[g]
                          c = G[N]
                          k(G, N + 1, N + Z, M + 1, c)
                        else
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local D = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local y1, r1 = (s + D) - 1, E(D)
                                  k(G, s, y1, 1, r1)
                                  a[5] = r1
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return V[g]
                        end
                      else
                        G[e[g]] = G[x[g]][P[g]]
                      end
                    else
                      if r >= 74 then
                        if r ~= 75 then
                          G[e[g]](G[x[g]])
                        else
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local D = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local y1, r1 = s + D, E(D)
                                  k(G, s, y1 - 1, 1, r1)
                                  a[5] = r1
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return G[e[g]]()
                        end
                      else
                        if J then
                          for s in U, J, nil do
                            local a = J[s]
                            if a then
                              a[5] = a
                              a[6] = G[s]
                              a[4] = 6
                              J[s] = nil
                            end
                          end
                        end
                        if R then
                          for s, a in U, R, nil do
                            local D = a[6]
                            if R then
                              a = R[s]
                              if a then
                                local y1 = E(D)
                                k(G, s, (s + D) - 1, 1, y1)
                                a[5] = y1
                                a[4] = 1
                                R[s] = nil
                              end
                            end
                          end
                        end
                        return G[e[g]], G[x[g]]
                      end
                    end
                  end
                else
                  if r < 85 then
                    if r >= 82 then
                      if r >= 83 then
                        if r == 84 then
                          g = if G[e[g]] <= B[g] then g else x[g]
                        else
                          N = e[g]
                          G[N], G[N + 1] = G[x[g]], P[g]
                        end
                      else
                        y[F[g]] = G[B[g]]
                      end
                    else
                      if r >= 80 then
                        if r ~= 81 then
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local D = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local y1 = E(D)
                                  k(G, s, (s + D) - 1, 1, y1)
                                  a[5] = y1
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return C(G[e[g]], 1, G[e[g]].n)
                        else
                          N = B[g]
                          Z, M, c = G[N], G[N + 1], G[N + 2]
                          G[N] = Z(M, c)
                        end
                      else
                        G[e[g]] = G[x[g]] .. P[g]
                      end
                    end
                  else
                    if r < 88 then
                      if r >= 86 then
                        if r == 87 then
                          g = if G[B[g]] < V[g] then g else e[g]
                        else
                          local s, a, D = B[g], e[g], V[g]
                          local y1, r1 = l(a, 4294967295), l(D, 4294967295)
                          local D, B1, V1, g1 = l(y1, 65535), I(y1, 16), l(r1, 65535), I(r1, 16)
                          a = l((D * V1) + S(l((D * g1) + (B1 * V1), 65535), 16), 4294967295)
                          g1 = nil
                          repeat
                            r1 = a % 4294967296
                            if r1 ~= r1 then
                              g1 = 0
                              break
                            end
                            g1 = r1 - (r1 % 1)
                          until true
                          G[s] = g1
                        end
                      else
                        G[x[g]](P[g], C(G[e[g]], 1, G[e[g]].n))
                      end
                    else
                      if r < 89 then
                        G[x[g]] = P[g] .. G[e[g]]
                      else
                        if r == 90 then
                          G[B[g]] = G[x[g]] < G[e[g]]
                        else
                          N, Z, M, c = e[g], B[g], h(z, l(I(z, 14), 262143), (l(I(z, 28), 15))), x[g]
                          X = ((N < 2097152) and 7) or 14
                          m, L = I(N, X), l(N, S(1, X) - 1)
                          B[g] = h(Z, 32, (l(M, 127)))
                          e[g] = h(L, 41, (l(I(M, 14), 127)))
                          x[g] = h(c, 9, (l(I(M, 7), 127)))
                          d[g] = h(m, 84, (l(I(M, 21), 127)))
                          g = g - 1
                        end
                      end
                    end
                  end
                end
              else
                if r >= 56 then
                  if r >= 62 then
                    if r >= 65 then
                      if r < 66 then
                        G[e[g]][x[g]] = G[B[g]]
                      else
                        if r ~= 67 then
                          local s, a, D = e[g], G[x[g]], B[g]
                          local y1, r1 = l(a, 4294967295), l(D, 4294967295)
                          local D, B1, V1, g1 = l(y1, 65535), I(y1, 16), l(r1, 65535), I(r1, 16)
                          y1 = l((D * V1) + S(l((D * g1) + (B1 * V1), 65535), 16), 4294967295)
                          r1 = nil
                          repeat
                            a = y1 % 4294967296
                            if a ~= a then
                              r1 = 0
                              break
                            end
                            r1 = a - (a % 1)
                          until true
                          G[s] = r1
                        else
                          g = G[x[g]]
                        end
                      end
                    else
                      if r < 63 then
                        G[e[g]] = G[x[g]] + G[B[g]]
                      else
                        if r == 64 then
                          N = T[x[g]]
                          G[e[g]] = N[5][N[4]][G[B[g]]]
                        else
                          N = T[B[g]]
                          N[5][N[4]] = F[g]
                        end
                      end
                    end
                  else
                    if r < 59 then
                      if r < 57 then
                        G[B[g]] = K(G[x[g]], F[g])
                      else
                        if r ~= 58 then
                          g = if G[B[g]] then e[g] else x[g]
                        else
                          G[x[g]] = G[B[g]]()
                        end
                      end
                    else
                      if r >= 60 then
                        if r == 61 then
                          G[e[g]] = G[B[g]](V[g])
                        else
                          G[x[g]] = T[B[g]][F[g]]
                        end
                      else
                        A += _
                        N = if _ <= 0 then A >= q else A <= q
                        if N then
                          G[B[g]] = A
                          g = x[g]
                        else
                          g = e[g]
                        end
                      end
                    end
                  end
                else
                  if r < 50 then
                    if r >= 47 then
                      if r >= 48 then
                        if not (r == 49) then
                          local s, a, D = x[g], P[g], F[g]
                          local K, y1 = l(a, 4294967295), l(D, 4294967295)
                          local a, D, r1, B1 = l(K, 65535), I(K, 16), l(y1, 65535), I(y1, 16)
                          K = l((a * r1) + S(l((a * B1) + (D * r1), 65535), 16), 4294967295)
                          a = nil
                          repeat
                            y1 = K % 4294967296
                            if y1 ~= y1 then
                              a = 0
                              break
                            end
                            a = y1 - (y1 % 1)
                          until true
                          G[s] = a
                        end
                      else
                        g = if G[x[g]] <= F[g] then g else B[g]
                      end
                    else
                      if r == 46 then
                        T[B[g]][G[x[g]]] = G[e[g]]
                      else
                        G[e[g]] = B[g] + G[x[g]]
                      end
                    end
                  else
                    if r < 53 then
                      if r >= 51 then
                        if r ~= 52 then
                          G[B[g]] = G[e[g]] >= G[x[g]]
                        else
                          G[e[g]] = not G[B[g]]
                        end
                      else
                        G[x[g]] = y[P[g]]
                      end
                    else
                      if r < 54 then
                        T[e[g]][P[g]] = G[x[g]]
                      else
                        if r ~= 55 then
                          G[x[g]] = S(G[B[g]], e[g])
                        else
                          N = T[x[g]]
                          G[e[g]] = N[5][N[4]]
                        end
                      end
                    end
                  end
                end
              end
            else
              if r >= 22 then
                if r < 33 then
                  if r >= 27 then
                    if r < 30 then
                      if r >= 28 then
                        if r == 29 then
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local D = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local K, y1 = s + D, E(D)
                                  k(G, s, K - 1, 1, y1)
                                  a[5] = y1
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return
                        else
                          G[x[g]] = G[B[g]] + F[g]
                        end
                      else
                        G[x[g]] = e[g]
                      end
                    else
                      if r < 31 then
                        g = if G[x[g]] < G[e[g]] then g else B[g]
                      else
                        if r == 32 then
                          G[x[g]] = h(G[e[g]], B[g])
                        else
                          G[e[g]] = G[x[g]] / P[g]
                        end
                      end
                    end
                  else
                    if r < 24 then
                      if r == 23 then
                        G[e[g]] = o(G[B[g]]())
                      else
                        G[e[g]][V[g]] = G[B[g]]
                      end
                    elseif r < 25 then
                      y[B[g]] = G[e[g]]
                    elseif r == 26 then
                      G[x[g]] = G[e[g]] <= B[g]
                    else
                      local s, a, D = x[g], B[g], w[5]
                      local K = h(D[s], 504006457)
                      D[s] = K
                      s, D = w[4], K + 1
                      K = Q(s, D)
                      local y1, r1
                      if K < 128 then
                        y1, r1 = K, D + 1
                      else
                        local B1 = Q(s, D + 1)
                        if B1 < 128 then
                          y1, r1 = (K - 128) + (B1 * 128), D + 2
                        else
                          local V1 = Q(s, D + 2)
                          if V1 < 128 then
                            y1, r1 = (((K - 128) * 128) + (B1 - 128)) + (V1 * 16384), D + 3
                          else
                            local g1 = Q(s, D + 3)
                            y1, r1 = ((((K - 128) + ((B1 - 128) * 128)) + ((V1 - 128) * 2097152)) + ((g1 % 128) * 16384)) + ((g1 - (g1 % 128)) * 2097152), D + 4
                          end
                        end
                      end
                      D, K = a * 16843009, r1 + y1
                      local B1 = K - (y1 % 4)
                      for y1 = r1, B1 - 1, 4 do
                        H(s, y1, (h(v(s, y1), D)))
                      end
                      for D = B1, K - 1, 1 do
                        Y(s, D, (h(Q(s, D), a)))
                      end
                      x[g] = 215
                      B[g] = 136
                      e[g] = 197
                      d[g] = 49
                    end
                  end
                else
                  if r >= 39 then
                    if r < 42 then
                      if r >= 40 then
                        if r == 41 then
                          G[x[g]] = t[F[g]][P[g]]
                        else
                          if J then
                            for s in U, J, nil do
                              local a = J[s]
                              if a then
                                a[5] = a
                                a[6] = G[s]
                                a[4] = 6
                                J[s] = nil
                              end
                            end
                          end
                          if R then
                            for s, a in U, R, nil do
                              local t = a[6]
                              if R then
                                a = R[s]
                                if a then
                                  local D = E(t)
                                  k(G, s, (s + t) - 1, 1, D)
                                  a[5] = D
                                  a[4] = 1
                                  R[s] = nil
                                end
                              end
                            end
                          end
                          return G[e[g]](G[B[g]], V[g])
                        end
                      else
                        G[x[g]] = G[e[g]][G[B[g]]]
                      end
                    else
                      if r >= 43 then
                        if r ~= 44 then
                          if J then
                            local s = e[g]
                            local a = J[s]
                            if a then
                              a[5] = a
                              a[6] = G[s]
                              a[4] = 6
                              J[s] = nil
                            end
                            a = B[g]
                            s = J[a]
                            if s then
                              s[5] = s
                              s[6] = G[a]
                              s[4] = 6
                              J[a] = nil
                            end
                          end
                        else
                          N, Z, M, c = h(z, l(I(z, 14), 262143), (l(I(z, 28), 15))), B[g], x[g], e[g]
                          X = ((M < 16384) and 7) or (((M < 2097152) and 14) or 21)
                          m, L = I(M, X), l(M, S(1, X) - 1)
                          B[g] = h(Z, 95, (l(N, 127)))
                          e[g] = h(c, 32, (l(I(N, 14), 127)))
                          d[g] = h(m, 9, (l(I(N, 21), 127)))
                          x[g] = h(L, 89, (l(I(N, 7), 127)))
                          g = g - 1
                        end
                      else
                        N = T[B[g]]
                        N[5][N[4]][V[g]] = e[g]
                      end
                    end
                  else
                    if r >= 36 then
                      if r < 37 then
                        G[B[g]] = o(G[x[g]](G[e[g]]))
                      else
                        if r == 38 then
                          G[x[g]] = l(G[B[g]], F[g])
                        else
                          g = if G[e[g]] ~= B[g] then x[g] else g
                        end
                      end
                    else
                      if r < 34 then
                        G[x[g]] = G[e[g]] > B[g]
                      else
                        if r == 35 then
                          N = e[g]
                          G[N], G[N + 1] = x[g], G[B[g]]
                        else
                          G[B[g]] = G[x[g]] - F[g]
                        end
                      end
                    end
                  end
                end
              else
                if r >= 11 then
                  if r < 16 then
                    if r < 13 then
                      if r ~= 12 then
                        G[B[g]] = T[e[g]]
                      else
                        N, Z, M = B[g], x[g], e[g]
                        c, X, m = (N + M) - 1, N + Z, o(G[N](C(G, N + 1, N + Z)))
                        k(m, 1, M, N, G)
                      end
                    else
                      if r < 14 then
                        G[x[g]] = B[g] * G[e[g]]
                      else
                        if r == 15 then
                          G[x[g]](G[B[g]], F[g])
                        else
                          N, Z = e[g], G[x[g]]
                          G[N + 1] = Z
                          G[N] = Z[P[g]]
                        end
                      end
                    end
                  else
                    if r < 19 then
                      if r < 17 then
                        local s, a, z = B[g], G[x[g]], G[e[g]]
                        local t, D = l(a, 4294967295), l(z, 4294967295)
                        local z, K, y1, r1 = l(t, 65535), I(t, 16), l(D, 65535), I(D, 16)
                        a = l((z * y1) + S(l((z * r1) + (K * y1), 65535), 16), 4294967295)
                        y1 = nil
                        repeat
                          t = a % 4294967296
                          if t ~= t then
                            y1 = 0
                            break
                          end
                          y1 = t - (t % 1)
                        until true
                        G[s] = y1
                      elseif r ~= 18 then
                        G[B[g]]()
                      else
                        T[e[g]][P[g]] = V[g]
                      end
                    else
                      if r < 20 then
                        if J then
                          local s = x[g]
                          local a = J[s]
                          if a then
                            a[5] = a
                            a[6] = G[s]
                            a[4] = 6
                            J[s] = nil
                          end
                        end
                      else
                        if r ~= 21 then
                          N, Z, M = B[g], e[g], x[g]
                          c, X = (N + M) - 1, N + Z
                          m = G[X]
                          L = m.n
                          j = (Z + L) - 1
                          m.n = j
                          k(m, 1, L, Z, m)
                          k(G, N + 1, X - 1, 1, m)
                          n = o(G[N](C(m, 1, m.n)))
                          k(n, 1, M, N, G)
                        else
                          O = p
                          p, N, Z = {[8] = _, [5] = b, [9] = q, [7] = O, [6] = A}, x[g], u(W)
                          Z(y, G[N], G[N + 1], G[N + 2])
                          b = e[g]
                          g, A = B[g], Z
                        end
                      end
                    end
                  end
                else
                  if r >= 5 then
                    if r < 8 then
                      if r >= 6 then
                        if r ~= 7 then
                          G[x[g]](P[g], G[e[g]])
                        else
                          local y, O, s = B[g], h(x[g], (l(h(f, (l(I(f, 29), 7))), 536870911))), w[5]
                          local a = h(s[y], 504006457)
                          s[y] = a
                          y, s = w[4], a + 1
                          a = Q(y, s)
                          local w, b
                          if a < 128 then
                            w, b = a, s + 1
                          else
                            local M = Q(y, s + 1)
                            if M < 128 then
                              w, b = (a - 128) + (M * 128), s + 2
                            else
                              local j = Q(y, s + 2)
                              if j < 128 then
                                w, b = (((a - 128) * 128) + (M - 128)) + (j * 16384), s + 3
                              else
                                local p = Q(y, s + 3)
                                w, b = ((((a - 128) + ((M - 128) * 128)) + ((j - 128) * 2097152)) + ((p % 128) * 16384)) + ((p - (p % 128)) * 2097152), s + 4
                              end
                            end
                          end
                          s, a = O * 16843009, b + w
                          local M = a - (w % 4)
                          for w = b, M - 1, 4 do
                            H(y, w, (h(v(y, w), s)))
                          end
                          for s = M, a - 1, 1 do
                            Y(y, s, (h(Q(y, s), O)))
                          end
                          B[g] = 248
                          x[g] = 160
                          e[g] = 133
                          d[g] = 49
                        end
                      else
                        G[e[g]] = I(G[x[g]], B[g])
                      end
                    else
                      if r >= 9 then
                        if r ~= 10 then
                          g = if V[g] <= G[B[g]] then g else e[g]
                        else
                          if J then
                            for y in U, J, nil do
                              local d = J[y]
                              if d then
                                d[5] = d
                                d[6] = G[y]
                                d[4] = 6
                                J[y] = nil
                              end
                            end
                          end
                          if R then
                            for y, d in U, R, nil do
                              local O = d[6]
                              if R then
                                d = R[y]
                                if d then
                                  local s, a = (y + O) - 1, E(O)
                                  k(G, y, s, 1, a)
                                  d[5] = a
                                  d[4] = 1
                                  R[y] = nil
                                end
                              end
                            end
                          end
                          return P[g], G[x[g]], F[g]
                        end
                      else
                        g = if F[g] < G[B[g]] then g else x[g]
                      end
                    end
                  else
                    if r < 2 then
                      if r == 1 then
                        G[B[g]] = G[x[g]] >= e[g]
                      else
                        G[e[g]] = V[g]
                      end
                    else
                      if r >= 3 then
                        if r ~= 4 then
                          G[x[g]] = -G[B[g]]
                        else
                          G[e[g]] = G[B[g]](G[x[g]])
                        end
                      else
                        N = x[g]
                        G[N], G[N + 1] = P[g], F[g]
                      end
                    end
                  end
                end
              end
            end
          end
          g = g + 1
        end
      end
    end
  end
end, [121] = function(y, r, r, r, r)
  return function(r, B, B)
    local B = r[1]
    local V = r[2]
    local g = r[3]
    return function(r)
      if not (Settings["Bring Mob"]) then
        return
      end
      if r then
        if B[5][B[4]] ~= r then
          B[5][B[4]] = r
          V[5][V[4]] = DetectPartMobBring(r.Name, r, true).CFrame
          if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
            if g.Character:FindFirstChild("RaceTransformed") then
              if g.Character.RaceTransformed.Value then
                V[5][V[4]] = getcenter(r.Name)
              end
            end
          end
          DeleteIgnoredMob()
        end
      end
      if DaBringMob then
        delay(0.1, function()
          getgenv().DaBringMob = false
        end)
        return
      end
      local B = {}
      if not (r:FindFirstChild("Ignored")) then
        table.insert(B, r)
      end
      local x = Settings["Bring Mob Count"] or 2
      local d, F = if x > 2 then 350 else 200
      if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
        if g.Character:FindFirstChild("RaceTransformed") then
          if g.Character.RaceTransformed.Value then
            local O, s = 300, 6
            d, F = O, s
          else
            F = x
          end
        else
          F = x
        end
      else
        F = x
      end
      local O, s = pairs, y[60](workspace.Enemies:GetChildren())
      for a, e in O(y:cy(s)) do
        if e ~= r then
          if e.Name == r.Name then
            if not (e:FindFirstChild("Ignored")) then
              if IsMobAlive(e) then
                if isnetworkowner2(e.HumanoidRootPart) then
                  a = (e.HumanoidRootPart.Position - V[5][V[4]].Position).Magnitude
                  if a <= d then
                    if #B < F then
                      table.insert(B, e)
                    end
                  end
                end
              end
            end
          end
        end
      end
      if ((V[5][V[4]] and ((g.Character.HumanoidRootPart.Position - r.HumanoidRootPart.Position).Magnitude <= 50)) and isnetworkowner2(g.Character.HumanoidRootPart)) and (#B >= 2) then
        x = pairs
        for y, y in x(B) do
          sizepart(y)
          if isnetworkowner2(y.HumanoidRootPart) then
            y.HumanoidRootPart.CFrame = V[5][V[4]] * CFrame.new(0, math.random(0, 2), math.random(0, 2))
            task.spawn(function()
              local r = y.Humanoid.Health
              task.wait(2.2)
              if y.Humanoid.Health == r then
                if not (y:FindFirstChild("Ignored")) then
                  y.HumanoidRootPart.CFrame = y.WorldPivot
                  Instance.new("IntValue", y).Name = "Ignored"
                  task.wait(0.3)
                end
              end
            end)
          else
            y.HumanoidRootPart.CFrame = y.WorldPivot
            Instance.new("IntValue", y).Name = "Ignored"
            task.wait(0.3)
          end
          getgenv().DaBringMob = true
        end
      end
    end
  end
end, p = function(y)
  return true, 14, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
end, [12208] = function(y, y, y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    local d = y[6]
    local F = y[7]
    local O = y[8]
    local s = y[9]
    local a = y[10]
    local e = y[11]
    return function(y, w, P, b)
      if not y or not y:IsA("BasePart") then
        return
      elseif typeof(w) ~= "CFrame" then
        return
      end
      P = (Settings["FastTweenBoat (risk)"] and math.clamp(tonumber(Settings["FastTweenBoat Speed"]) or 330, 150, 330)) or 150
      local M = b or "TweenBoat"
      if not (r[y]) then
        if (y.Position - w.Position).Magnitude <= B then
          return
        end
      end
      local b = r[y]
      if b then
        if b.TweenKey == M then
          if b.PlaybackState == Enum.PlaybackState.Playing then
            b.Target = w
            b.Speed = P
            b.SpeedCap = math.min(b.SpeedCap or P, P)
            getgenv()[M] = b
            return b
          end
        end
      end
      if b then
        b:Cancel()
      end
      local b = getgenv()[M]
      if b then
        pcall(function()
          b:Cancel()
        end)
      end
      local b = {}
      b.PlaybackState = Enum.PlaybackState.Playing
      b.Speed = P
      b.SpeedCap = P
      b.Target = w
      b.TweenKey = M
      local w, P, R = false, false, false
      local j = y.CFrame
      local function N(p)
        if R then
          return
        end
        R = true
        b.PlaybackState = p
        V[5][V[4]] = math.max(V[5][V[4]] - 1, 0)
        if r[y] == b then
          r[y] = nil
        end
        if getgenv()[M] == b then
          getgenv()[M] = nil
        end
        if V[5][V[4]] == 0 then
          if not ((type(ToggleNoclip) == "function") and (ToggleNoclip() == true)) then
            g(false)
            getgenv().noclip = false
          end
        end
      end
      b.Play = function(p)
        if R then
          return
        end
        P = false
        p.PlaybackState = Enum.PlaybackState.Playing
      end
      b.Pause = function(p)
        if R then
          return
        end
        P = true
        p.PlaybackState = Enum.PlaybackState.Paused
      end
      b.Cancel = function(p)
        if R then
          return
        end
        w = true
        N(Enum.PlaybackState.Cancelled)
      end
      b.Destroy = function(p)
        p:Cancel()
      end
      r[y] = b
      getgenv()[M] = b
      V[5][V[4]] += 1
      g(true)
      getgenv().noclip = true
      local r = x(y)
      local V
      task.spawn(function()
        while true do
          local g = if w then not w else not R
          if not (g and y.Parent) then
            break
          end
          g = RunService.Heartbeat:Wait()
          if not (P) then
            if r then
              if r.Parent then
                local x, w = pcall(NoclipBoat, r)
                if not (x) then
                  if d(r, "Error") then
                    print("bug when try to call NoclipBoat:", r:GetFullName(), "ghe:", y:GetFullName(), tostring(w))
                  end
                end
              end
            end
            local r = F.Character and F.Character:FindFirstChildOfClass("Humanoid")
            if if r then r.SeatPart ~= y else not r then
              V = V or tick()
              if (tick() - V) > 0.35 then
                print("tween false , mat seat ", "ghe muc tieu:", y:GetFullName(), "ghe hien tai:", ((r and r.SeatPart) and r.SeatPart:GetFullName()) or "nil", "thoi gian mat ghe:", tick() - V, "trang thai:", tostring(b.PlaybackState))
                WarnOnce("BoatNotSeated", "Lost seat , stop tween ")
                N(Enum.PlaybackState.Cancelled)
                break
              end
            else
              V = nil
            end
            r = Settings["FastTweenBoat (risk)"]
            b.Speed = (r and math.clamp(tonumber(Settings["FastTweenBoat Speed"]) or 330, 150, 330)) or 150
            local V, x = os.clock(), b.Speed
            if r then
              if V < O[5][O[4]] then
                b.SpeedCap = 150
              else
                if O[5][O[4]] > 0 then
                  O[5][O[4]] = 0
                end
                b.SpeedCap = math.min(b.Speed, (b.SpeedCap or b.Speed) + (36 * math.min(g, 0.07)))
              end
              x = math.min(b.Speed, b.SpeedCap)
            else
              if V < O[5][O[4]] then
                x = math.max(b.Speed * s, a)
              else
                b.SpeedCap = 150
                if O[5][O[4]] > 0 then
                  O[5][O[4]] = 0
                end
              end
            end
            local d = y.CFrame
            local F, w = d.Position, b.Target
            local P, M, p = CFrame.new(w.X, F.Y, w.Z) * (w - w.Position), CFrame.new(F.X, F.Y, F.Z), j
            j = M * (p - j.Position)
            M, w = Vector3.new(j.X, 0, j.Z), Vector3.new(P.X, 0, P.Z)
            local p, c, X = (w - M).Magnitude, x * g, (Vector3.new(F.X, 0, F.Z) - M).Magnitude
            if X > math.max(25, c * 4) then
              O[5][O[4]] = V + e
              x = (r and 150) or math.max(b.Speed * s, a)
              if r then
                b.SpeedCap = 150
              end
              j = CFrame.new(F.X, F.Y, F.Z) * (d - F)
              c = x * g
              p = (w - Vector3.new(j.X, 0, j.Z)).Magnitude
            else
            end
            if (p <= c) or (p <= B) then
              j = CFrame.new(P.X, F.Y, P.Z) * (P - P.Position)
              y.CFrame = j
              y.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
              y.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
              N(Enum.PlaybackState.Completed)
              break
            end
            w = j
            j = w:Lerp(P, c / p)
            V, w = CFrame.new(j.X, F.Y, j.Z), j
            j = V * (w - j.Position)
            y.CFrame = j
            y.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            y.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
          end
        end
        if not (R) then
          N(Enum.PlaybackState.Cancelled)
        end
      end)
      return b
    end
  end
end, Ey = function(y, r, B, V, g, x, d, F, O, s, a)
  if g <= 92 then
    if g <= 91 then
      return ((19 < V) and 99) or 133, d, x
    else
      y[88](s, r, (y[94](y[63](F, r + O), a, y.D1[d])))
      return 28, y.M1[d], x
    end
  elseif g <= 93 then
    local r = y[96](s, O + 2)
    return ((r < 128) and 97) or 88, d, r
  elseif g <= 94 then
    return ((B ~= 111) and 138) or 109, d, x
  else
    local y = 1 + O
    return 65, d, x
  end
end, [36] = string.find, [74] = pairs, Ay = function(y, r, B, V, g, x, d, F, O)
  if B <= 1 then
    if B <= 0 then
      local s = y[96](V, 3 + F)
      local y, V, a, e, w = g - 128, (x - 128) * 128, 2097152 * (r - 128), 16384 * (s % 128), s % 128
      local r = (s - w) * 2097152
      s = (y + V) + (e + (a + r))
      return 76, d, F + 4, s
    else
      return 4, d, F + 1, g
    end
  elseif B <= 2 then
    local y = d[2]
    g[O] = x
    return 142, y, F, g
  else
    local y, r, B = d[2], d[5], d[4]
    local V, x = y + r, r <= 0
    y, r = V >= B, V <= B
    B = (x and y) or (not x and r)
    d[2] = V
    if B then
      return 26, d, F, V
    else
      return 143, d, F, g
    end
  end
end, ey = function(y, r, B, V, g, x, d, F, O)
  if x <= 81 then
    local x, s = y.M1[F], 4
    local a, e, w = y[88], y.O1, y[63](O, d + s)
    a(e, s, (y[94](y.D1[x], w, g)))
    e = y.M1[x]
    return 104, y[68](y.O1, V), B, V, O, r
  else
    local V, g = 0, d[4]
    local x, s = y[96](g, F), 1 + F
    if x > 86 then
      return 125, d, B, V, g, x
    else
      return 39, V, g, x, O, r
    end
  end
end, [112] = buffer.writef64, [108] = string.rep, [702] = function(y, y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      if CheckItemInventory("Dark Dagger") then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "u haved Yoru Mini", ShowTime = 5})
        return
      end
      local y = CheckNameBoss("rip_indra True Form")
      if y then
        while true do
          task.wait()
          sizepart(y)
          if Settings["Select Weapon"] == "Blox Fruit" then
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
          else
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
          end
          UsedualFlock()
          ClickM1(y)
          local r = IsMobAlive(y)
          if if r then not Settings["Auto Yoru Mini"] else not r then
            break
          end
        end
      elseif DetectItemPlr("God's Chalice") then
        B[5][B[4]] = Settings["Value Collect Chest to Hop"] or 20
        local y = IsMisisngLegHaki()
        if if y then not y else DetectButtons() then
          TouchPadHaki()
        elseif not (DetectButtons()) then
          equiptool("God's Chalice")
          toTarget(game:GetService("Workspace").Map["Boat Castle"].Summoner.Detection.CFrame)
        end
      else
        elitehunter = DetectEliteHunter()
        if elitehunter then
          local y = elitehunter
          if y then
            if string.find(GetQuestText(), y.Name, 1, true) then
              while true do
                task.wait()
                sizepart(y)
                if Settings["Select Weapon"] == "Blox Fruit" then
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
                UsedualFlock()
                ClickM1(y)
                local r = IsMobAlive(y)
                if if r then not Settings["Auto Yoru Mini"] else not r then
                  break
                end
              end
            else
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
            end
          end
        else
          local y = Settings["Value Collect Chest to Hop"] or 20
          if B[5][B[4]] then
            if B[5][B[4]] >= y then
              if Settings["Auto Yoru Mini (Hop Server)"] then
                HopServer()
                return
              end
            end
          end
          y = GetNearestChest()
          if y then
            B[5][B[4]] += 1
            local r
            repeat
              task.wait()
              if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - y.Position).Magnitude <= 5 then
                if r then
                  if (tick() - r) >= 5 then
                    Instance.new("IntValue", y).Name = "Ignored"
                    wait(0.5)
                  end
                else
                  r = tick()
                end
                local r, B = game, game
                r:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, B)
                wait()
                B, r = game, game
                B:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, r)
                TweenManager.CancelCurrent()
              else
              end
              toTarget(y.CFrame, true)
            until ((((if y then not y.Parent else not y) or not Settings["Auto Yoru Mini"]) or y:GetAttribute("IsDisabled")) or y:FindFirstChild("Ignored")) or not y:FindFirstChild("TouchInterest")
          else
            local y = PathFindChest()
            if y then
              toTarget(y.Part.CFrame)
              if ((y.Part.Position - V.Character.HumanoidRootPart.Position).Magnitude <= 100) or GetNearestChest() then
                Instance.new("IntValue", y).Name = "Ignored"
              end
            else
              print("delete")
              for y, y in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                if y:FindFirstChild("Ignored") then
                  y:FindFirstChild("Ignored"):Destroy()
                end
              end
            end
          end
        end
      end
    end
  end
end, q1 = function(y, ...)
  local r, B, V, g, x, d, F, O, s, a, e, w = y:Iy()
  local P, b, M, R, j, N, p, c, X, _, n, A = B, V, y[60](...), g, x, d, F, O, s, a, e, w
  while r do
    if P <= 17 then
      if P <= 8 then
        if P <= 3 then
          P, N, p, _ = y:sy(A, P, N, p, _, n, c)
        else
          P, b, R, N, X = y:Wy(c, X, R, b, N, _, j, p, P)
        end
      elseif P <= 12 then
        P, N, p, c, _, A = y:Qy(X, _, P, p, A, c, N, R)
      else
        g = y[60](y:Jy(X, p, N, b, _, P, n, j, c, R, y:cy(M)))
        B, O, x, F, d, V, s, e, w = y:cy(g)
        P, b, R, j, N, p, c, X, n = B, O, x, F, d, V, s, e, w
      end
    elseif P <= 26 then
      if P <= 21 then
        P, N, c, X = y:B1(c, R, P, N, X, _)
      else
        local r, B, V, g, x, d = y:d1(P, N, n, c, j, b, R, X)
        if r == 2 then
          P, b, c, X, n = B, V, g, x, d
        elseif r == 1 then
          return R
        end
      end
    elseif P <= 31 then
      if P <= 28 then
        P, N, _ = y:n1(_, R, b, P, n, N, A)
      else
        P, N, X, _ = y:m1(X, _, R, N, n, P, b)
      end
    else
      P, N, p, c, _ = y:S1(X, N, R, p, P, c, _, n)
    end
  end
end, c = function(y, r, B, V, g, x, d, F, O, s, a, e, w)
  if F then
    if g <= 168 then
      local F = y[96](d, w)
      return ((128 <= F) and 148) or 100, e, d, a, w, r, O, F
    elseif g <= 169 then
      local F = y[96](d, a + 1)
      if F < 128 then
        return 28, e, F, a, w, r, O, B
      else
        return 164, e, d, a, w, F, O, B
      end
    else
      return 115, e[2], d, a, w, r, O, B
    end
  elseif g <= 171 then
    return 132, e, d, a, w + 1, r, O, B
  elseif g <= 172 then
    local g = y[96](d, 3 + a)
    local y, F, P, b, M = w - 128, 128 * (s - 128), 2097152 * (r - 128), 16384 * (g % 128), g % 128
    local s = 2097152 * (g - M)
    g = y + (b + ((P + F) + s))
    return 98, e, d, a + 4, g, r, O, B
  else
    local y = (128 * (O - 128)) + ((V - 128) + (x * 16384))
    return 132, e, d, a, w + 3, r, y, B
  end
end, [1285] = function(y, y, y, y)
  return function(y, y)
    return function(y)
      for r, r in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
        if r:IsA("Tool") then
          if y and (r.Name == y) then
            return r.Level.Value
          elseif y then
          elseif r.ToolTip == "Melee" then
            return r.Level.Value
          end
        end
      end
      for r, r in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
        if r:IsA("Tool") then
          if y and (r.Name == y) then
            return r.Level.Value
          elseif y then
          elseif r.ToolTip == "Melee" then
            return r.Level.Value
          end
        end
      end
    end
  end
end, [10326] = function(y, y, y, y)
  return function(y, r, r, r)
    local r = y[1]
    return function()
      WarnOnce("AutoCDKGoodHeaven", "Auto CDK: dang lam Good Trial 5/5.")
      if (game:GetService("Workspace")._WorldOrigin.Locations["Heavenly Dimension"].Position - r.Character.HumanoidRootPart.Position).Magnitude < 1000 then
        if game:GetService("Workspace").Map.HeavenlyDimension.Exit.BrickColor == BrickColor.new("Cloudy grey") then
          game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame
          toTarget(game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame)
          return
        end
        if DetectMobCDK() then
          WarnOnce("AutoCDKGoodHeavenMobs", "Auto CDK: dang don enemy trong Heavenly Dimension.")
          repeat
            task.wait()
            local y = DetectMobHell()
            sizepart(y)
            equiptool(NameWeapon("Sword"))
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            getgenv().ClickM1(y)
          until not DetectMobCDK()
        else
          local y = TourchGood5()
          if y then
            WarnOnce("AutoCDKGoodTorch", "Auto CDK: dang kich hoat Torch " .. (y .. " trong Heavenly Dimension."))
            repeat
              task.wait()
              if (r.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. y].Position).Magnitude > 5 then
                toTarget(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. y].CFrame)
              else
                fireproximityprompt(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. y].ProximityPrompt, 0)
                fireproximityprompt(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. y].ProximityPrompt, 1)
              end
            until DetectMobCDK()
            r.Character.HumanoidRootPart.CFrame = r.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
          else
            WarnOnce("AutoCDKGoodHeavenWait", "Auto CDK: dang cho enemy hoac Torch trong Heavenly Dimension.")
          end
        end
      elseif CheckNameBoss("Cake Queen") then
        local y = CheckNameBoss("Cake Queen")
        WarnOnce("AutoCDKGoodCakeQueen", "Auto CDK: dang danh Cake Queen.")
        while true do
          task.wait()
          sizepart(y)
          equiptool(NameWeapon("Sword"))
          ClickM1(y)
          if Settings["Select Weapon"] == "Blox Fruit" then
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
          else
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
          end
          local r = IsMobAlive(y)
          if if r then not Settings["Auto CDK"] else not r then
            break
          end
        end
        TweenManager.CancelCurrent()
      else
        if Settings["Select Method Hop CDK1"] then
          if Settings["Select Method Hop CDK1"]["Find Cake Queen"] then
            WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang hop server tim Cake Queen.")
            HopServer()
          else
            WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang cho Cake Queen xuat hien.")
          end
        else
          WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang cho Cake Queen xuat hien.")
        end
        wait(5)
      end
    end
  end
end, [69] = buffer.readi8, [122] = setfenv, [1330] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      local y = GetNearestChest()
      if y then
        local B
        repeat
          task.wait()
          if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - y.Position).Magnitude <= 5 then
            if B then
              if (tick() - B) >= 5 then
                Instance.new("IntValue", y).Name = "Ignored"
                wait(0.5)
              end
            else
              B = tick()
            end
            local B, V = game, game
            B:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, V)
            wait()
            V, B = game, game
            V:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, B)
            TweenManager.CancelCurrent()
          else
          end
          toTarget(y.CFrame, true)
        until ((((if y then not y.Parent else not y) or not Settings["Auto Upgrade Race V2-V3"]) or y:GetAttribute("IsDisabled")) or y:FindFirstChild("Ignored")) or not y:FindFirstChild("TouchInterest")
      else
        local y = PathFindChest()
        if y then
          toTarget(y.Part.CFrame)
          if ((y.Part.Position - r.Character.HumanoidRootPart.Position).Magnitude <= 100) or GetNearestChest() then
            Instance.new("IntValue", y).Name = "Ignored"
          end
        else
          for y, y in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
            if y:FindFirstChild("Ignored") then
              y:FindFirstChild("Ignored"):Destroy()
            end
          end
        end
      end
    end
  end
end, Ky = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P, b)
  if B <= 101 then
    if B <= 100 then
      local M, R, j = e[5], e[4], e[1]
      local N, p = M + R, R <= 0
      R, M = N >= j, N <= j
      j = (p and R) or (not p and M)
      e[5] = N
      if j then
        return 2, 127, O, r, N
      else
        return 2, 134, O, r, V
      end
    else
      return 2, 79, O, 1 + r, V
    end
  elseif B <= 102 then
    local e = r + 1
    local M = y[96](a, e)
    return 2, ((128 <= M) and 53) or 16, e, M, V
  elseif B <= 103 then
    w(g, b, (s(d, F, x)))
    local B = 1
    y[84](y.O1, B, (y[94]((P + (F * V)) % 256, y[96](a, B + r), x)))
    return 2, 104, y[38](y.O1, O), r, V
  else
    return 1
  end
end, P = function(y, r, B, V, g, x, d, F, O, s)
  if O then
    if F <= 87 then
      local O = y[96](g, s + 2)
      return ((128 <= O) and 81) or 107, O, s, x, B, V
    else
      local O = y[96](g, 1 + s)
      return ((128 <= O) and 65) or 89, r, s, x, B, O
    end
  elseif F <= 89 then
    local O = B - 128
    local a = (128 * V) + O
    return 51, r, s + 2, x, a, V
  elseif F <= 90 then
    local F = y[96](g, 3 + s)
    local O, a, e, w, P = B - 128, (V - 128) * 128, 2097152 * (d - 128), 16384 * (F % 128), F % 128
    local d = (F - P) * 2097152
    P = ((e + a) + w) + (O + d)
    return 51, r, 4 + s, x, P, V
  else
    local x = y[96](g, s)
    return ((x >= 128) and 139) or 142, r, s, x, B, V
  end
end, [50] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    return function(y, V)
      pcall(function()
        local g, x = request, {}
        x.Url, x.Method = string.format("%s/schema/delete?authId=%s&userId=%s", r, B:UrlEncode(y), B:UrlEncode(V)), "DELETE"
        g(x)
      end)
      wait(0.5)
      return UploadSchemaToWeb(y, V)
    end
  end
end, [11396] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    return function()
      if CommF:InvokeServer("GuitarPuzzleProgress", "Check") then
        if r.PlayerGui.Main.Dialogue.Visible then
          game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
          game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
        end
        if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Swamp then
          if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Gravestones then
            if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Ghost then
              if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Trophies then
                if not (CommF:InvokeServer("GuitarPuzzleProgress", "Check").Pipes) then
                  for y, V in pairs(Pipes) do
                    local g = game.workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model[y]
                    if g.BrickColor.Name ~= V then
                      repeat
                        task.wait()
                        fireclickdetector(g.ClickDetector)
                      until g.BrickColor.Name == V
                    end
                  end
                end
              else
                if r:DistanceFromCharacter(Vector3.new(-9530.0126953125, 6.104853630065918, 6054.83349609375)) > 50 then
                  toTarget(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375))
                end
                local y = game.workspace.Map["Haunted Castle"].Tablet
                for V, g in pairs(BlankTablets) do
                  V = y[g]
                  if V.Line.Position.X ~= -9707.86328125 then
                    repeat
                      task.wait()
                      fireclickdetector(V.ClickDetector)
                    until V.Line.Position.X == -9707.86328125
                  end
                end
                for V, g in pairs(Trophy) do
                  local x = tostring(game.workspace.Map["Haunted Castle"].Trophies.Quest[g].Handle.CFrame):split(", ")[4]
                  g = if x == "1" then "90" else if x == "-1" then "90" else "180"
                  if not (string.find(tostring(y[V].Line.Rotation.Z), g)) then
                    while true do
                      task.wait()
                      fireclickdetector(y[V].ClickDetector)
                      local x, d, F = string.find, tostring, y[V]
                      if x(d(F.Line.Rotation.Z), g) then
                        break
                      end
                    end
                    print(V, g)
                  end
                end
              end
            else
              if r:DistanceFromCharacter(Vector3.new(-9755.6591796875, 271.0661315917969, 6290.61474609375)) > 50 then
                toTarget(CFrame.new(-9755.6591796875, 271.0661315917969, 6290.61474609375))
              end
              CommF:InvokeServer("GuitarPuzzleProgress", "Ghost")
              task.wait(3)
            end
          elseif r:DistanceFromCharacter(Vector3.new(-8761.4765625, 142.10487365722656, 6086.07861328125)) > 50 then
            toTarget(CFrame.new(-8761.4765625, 142.10487365722656, 6086.07861328125))
          else
            local y = {game.workspace.Map["Haunted Castle"].Placard1.Right.ClickDetector, game.workspace.Map["Haunted Castle"].Placard2.Right.ClickDetector, game.workspace.Map["Haunted Castle"].Placard3.Left.ClickDetector, game.workspace.Map["Haunted Castle"].Placard4.Right.ClickDetector, game.workspace.Map["Haunted Castle"].Placard5.Left.ClickDetector, game.workspace.Map["Haunted Castle"].Placard6.Left.ClickDetector, game.workspace.Map["Haunted Castle"].Placard7.Left.ClickDetector}
            for V, V in pairs(y) do
              fireclickdetector(V)
            end
          end
        else
          if (CFrame.new(-10171.7607421875, 138.62667846679688, 6008.0654296875).Position - r.Character.HumanoidRootPart.Position).Magnitude > 100 then
            toTarget(CFrame.new(-10171.7607421875, 158.62667846679688, 6008.0654296875))
          elseif CountZombie() == 6 then
            repeat
              task.wait()
              local y = DetectHighHealthMob("Living Zombie")
              repeat
                task.wait()
                y = DetectHighHealthMob("Living Zombie")
                sizepart(y)
                UsedualFlock()
                ClickM1(y)
                if Settings["Select Weapon"] == "Blox Fruit" then
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
              until not IsMobAlive(y)
            until CountZombie() == 0
          end
          return
        end
      else
        local y = (game.Lighting.Sky.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431") and ((game.Lighting.ClockTime > 16) or (game.Lighting.ClockTime < 5))
        if y then
          if r:DistanceFromCharacter(Vector3.new(-8654.314453125, 140.9499053955078, 6167.5283203125)) > 50 then
            toTarget(CFrame.new(-8654.314453125, 140.9499053955078, 6167.5283203125))
          end
          CommF:InvokeServer("gravestoneEvent", 2)
          CommF:InvokeServer("gravestoneEvent", 2, true)
          task.wait(1)
        else
          B[5][B[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Hop Full Moon", ShowTime = 5})
          SpecialHop("FullMoon")
        end
      end
    end
  end
end, [7038] = function(y, y, y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    return function()
      if not (StackFarmOther) then
        return
      end
      local y = Settings["Value Collect Chest to Hop"] or 20
      if CheckNameBoss("Darkbeard") then
        if Settings["Attack Darkbeard"] then
          r[5][r[4]] = y
          return
        end
      end
      if DetectItemPlr("Fist of Darkness") then
        if Settings["Summon Darkbeard"] then
          r[5][r[4]] = y
          return
        end
      end
      if DetectItemPlr("Fist of Darkness") then
        if Settings["Tween Safe if have Items"] then
          return
        end
      elseif DetectItemPlr("God's Chalice") then
        if Settings["Tween Safe if have Items"] then
          return
        end
      end
      if r[5][r[4]] then
        if r[5][r[4]] >= y then
          if Settings["Auto Chest Hop"] then
            HopServer()
            return
          end
        end
      end
      y = GetNearestChest()
      if y then
        r[5][r[4]] += 1
        local r
        repeat
          task.wait()
          if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - y.Position).Magnitude <= 5 then
            if r then
              if (tick() - r) >= 5 then
                Instance.new("IntValue", y).Name = "Ignored"
                wait(0.1)
              end
            else
              r = tick()
            end
            if not (Settings["Use Method Teleport"]) then
              local r, V = game, game
              r:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, V)
              wait()
              V, r = game, game
              V:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, r)
            end
            TweenManager.CancelCurrent()
          else
          end
          if Settings["Use Method Teleport"] then
            B.Character.HumanoidRootPart.CFrame = y.CFrame
            TweenManager.CancelCurrent()
          else
            toTarget(y.CFrame, true)
          end
        until (((((if y then not y.Parent else not y) or not Settings["Auto Chest"]) or y:GetAttribute("IsDisabled")) or y:FindFirstChild("Ignored")) or not y:FindFirstChild("TouchInterest")) or not StackFarmOther
      else
        local y = PathFindChest()
        if y then
          toTarget(y.Part.CFrame)
          if ((y.Part.Position - B.Character.HumanoidRootPart.Position).Magnitude <= 100) or GetNearestChest() then
            Instance.new("IntValue", y).Name = "Ignored"
          end
        else
          for y, y in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
            if y:FindFirstChild("Ignored") then
              y:FindFirstChild("Ignored"):Destroy()
            end
          end
        end
      end
    end
  end
end, T = function(y, r, B, V, g, x, d, F, O, s, a, e, w)
  if F <= 142 then
    if F <= 141 then
      local P
      local b = g[6]
      if 1 ~= V then
        return 95, w, P, r, s, b, a, x, O
      else
        return 43, w, g, b, s, B, a, x, O
      end
    else
      return 151, w, g, r, s + 1, B, a, x, O
    end
  elseif F <= 143 then
    local V = y[96](w, 1 + r)
    return ((V >= 128) and 58) or 84, w, g, r, s, B, V, x, O
  elseif F <= 144 then
    local V = y[96](w, s + 3)
    local F, P, b, M = x - 128, 128 * (e - 128), (d - 128) * 2097152, (V % 128) * 16384
    local d = ((b + (2097152 * (V - (V % 128)))) + M) + (P + F)
    return 2, w, g, r, s + 4, B, a, d, O
  else
    local V = y[96](w, s + 1)
    if 128 <= V then
      return 92, w, g, r, s, B, a, x, V
    else
      return 71, V, g, r, s, B, a, x, O
    end
  end
end, [16136] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function(y)
      local B = (game.PlaceId == getgenv().CheckPlaceId2) and game:GetService("Workspace").Map.CircleIsland.RaidSummon2.Button:FindFirstChild("Main")
      B = if game.PlaceId == getgenv().CheckPlaceId then game:GetService("Workspace").Map:FindFirstChild("Boat Castle") and game:GetService("Workspace").Map["Boat Castle"].RaidSummon2.Button:FindFirstChild("Main") else B
      if not (r.PlayerGui.Main.TopHUDList.RaidTimer.Visible) then
        if CheckInRaid() then
        elseif B then
        else
          if DetectItemPlr("Special Microchip") then
            toTarget(CFrame.new(-5500, 314, -2855), false, true)
          else
            toTarget(CFrame.new(-5500, 314, -2855))
          end
          return
        end
      end
      if Settings["Account Pick Slot Raid"] then
        if not (r.PlayerGui.Main.TopHUDList.RaidTimer.Visible) then
          if not (CheckInRaid()) then
            if not (NearSlotRaid(B.Parent.Parent)) then
              local V = Random.new():NextNumber(0, 2)
              task.wait(V)
              toTarget(DetectSlotRaid(B.Parent.Parent).Hitbox.CFrame * CFrame.new(0, -2, 0))
            end
          end
        end
      end
      if DetectItemPlr("Special Microchip") then
        if getgenv().waitgoraid then
          wait(5)
          getgenv().waitgoraid = false
        end
        getgenv().buychip = false
        if DetectMultiStartRaid(B.Parent.Parent) then
          if Settings["Account Buy Chip"] then
            fireclickdetector(B.ClickDetector)
          end
        end
        if getgenv().Tween then
          getgenv().Tween:Pause()
          getgenv().Tween:Cancel()
        end
        return
      end
      if r.PlayerGui.Main.TopHUDList.RaidTimer.Visible and CheckInRaid() then
        getgenv().waitgoraid = true
        getgenv().buychip = true
        local B = DetectMobRaid()
        if B then
          repeat
            task.wait()
            UsedualFlock()
            ClickM1(B)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(B.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(B.HumanoidRootPart.CFrame * CFrame.new(10, 20, 0))
            end
          until not IsMobAlive(B)
        else
          local B = GetLastRaidIsland()
          if B then
            if (B.Name == "Island 2") and (Settings["Select Raid"] == "Phoenix") then
              toTarget(B.CFrame * CFrame.new(300, 60, 0))
            else
              toTarget(B.CFrame * CFrame.new(0, 60, 0))
            end
          end
        end
        return
      end
      if Settings["Account Buy Chip"] then
        if getgenv().buychip then
          if r.Data.Level.Value >= 1100 then
            if not (r.PlayerGui.Main.TopHUDList.RaidTimer.Visible) then
              if not (DetectItemPlr("Special Microchip")) then
                if not (CheckInRaid()) then
                  if not (CheckFruitplr()) then
                    if TakeFruitInventory(true) then
                      if Settings["Get Fruit In Inventory Low Beli"] then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory(true))
                      end
                    end
                  end
                  game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
                  game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", y or "Flame")
                  wait(1)
                end
              end
            end
          end
        end
      end
    end
  end
end, [20] = bit32.rshift, [123] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function(y)
      local B = r.Character and r.Character:FindFirstChild("HumanoidRootPart")
      if not (B) then
        return
      end
      local r, V, g, x = next, {workspace.NPCs, game:GetService("ReplicatedStorage").NPCs}, 1 / 0
      for d, F in r, V, nil do
        local r, V, O = next, F:GetChildren()
        for F, F in r, V, O do
          if F:GetAttribute("NPCLoaded") then
            if F:GetAttribute("NPCReady") then
              if F.Name == y then
                if F:FindFirstChild("HumanoidRootPart") then
                  d = (B.Position - F.HumanoidRootPart.Position).Magnitude
                  if d < g then
                    g, x = d, F
                  else
                  end
                else
                end
              else
              end
            else
            end
          else
          end
        end
      end
      if not (x) then
        return NPCManager.getNPCsByName(y)[1]._modelState._instance
      end
      return x, g
    end
  end
end, [25] = coroutine.close, [115] = string.match, [182] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    return function()
      if Settings["Auto Destroy IDK"] then
        if getgenv().DesIdk then
          getgenv().DesIdk2 = true
          return
        end
      end
      if Settings["Auto Destroy IDK"] then
        if getgenv().DesIdk2 then
          toTarget(getgenv().OldBoat.VehicleSeat.CFrame)
          if r.Character.Humanoid.Sit then
            getgenv().DesIdk2 = false
          end
          return
        end
      end
      local y = checkboatFind()
      if game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
        if getgenv().TweenBoat then
          getgenv().TweenBoat:Pause()
          getgenv().TweenBoat:Cancel()
        end
        if getgenv().TweenBoatBack then
          getgenv().TweenBoatBack:Pause()
          getgenv().TweenBoatBack:Cancel()
        end
        B[5][B[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Frozen Dimension Spawned", ShowTime = 5})
        if getgenv().RespawnLeviathan then
          if Settings["Webhook Find Leviathan"] then
            getgenv().RespawnLeviathan = false
            WebhookFindLeviathan()
          end
        end
        wait(5)
      else
        getgenv().RespawnLeviathan = true
        local B = checkboat()
        if if B then not B else Settings["Auto Buy Boat Beast Hunter"] then
          local V = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
          if (V.Position - r.Character.HumanoidRootPart.Position).Magnitude > 8 then
            if (V.Position - r.Character.HumanoidRootPart.Position).Magnitude > 1000 then
              if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
                r.Character.Humanoid.Health = 0
                return
              end
            end
            toTarget(V)
          else
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "Beast Hunter")
            wait(3)
          end
        elseif y then
          getgenv().noclip = false
          local V, g = y.VehicleSeat.Position.Y, 150
          local x = CFrame.new(-118834.515625, V, -78.9505844116211) * CFrame.new(0, 0, 99999999)
          CFrame.new(-32975.9921875, V, 25963.7109375)
          local d, F = if Settings["Will Back When over 10km"] then if DistanceFindLeviathan() >= 12000 then true else if DistanceFindLeviathan() <= 4800 then false else false else false, y.VehicleSeat:FindFirstChild("BodyVelocity")
          local O = F and F.MaxForce
          if F then
            F.MaxForce = Vector3.new(0, 0, 0)
            F.Velocity = Vector3.new(0, 0, 0)
          end
          local s = false
          while true do
            task.wait(0.5)
            NoclipBoat(y)
            if r.Character:FindFirstChild("HumanoidRootPart") and r.Character:FindFirstChild("Humanoid") then
              local a, e, w = next, r.Character:GetDescendants()
              for P, P in a, e, w do
                if P:IsA("MeshPart") then
                  if P.CanCollide then
                    P.CanCollide = false
                  end
                elseif P:IsA("Part") then
                  if P.CanCollide then
                    P.CanCollide = false
                  end
                end
              end
            end
            V = y.VehicleSeat.Position.Y
            local a
            if (if s then not s else DetectSeaEventDodge(true)) and (V < 500) then
              x = CFrame.new(-118834.515625, V + 200, -78.9505844116211) * CFrame.new(0, 0, 99999999)
              s, a = true, CFrame.new(-32975.9921875, V + 200, 25963.7109375)
            else
              if s and not DetectSeaEventDodge(true) then
                x = CFrame.new(-118834.515625, V, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                s, a = false, CFrame.new(-32975.9921875, V, 25963.7109375)
              else
                x = CFrame.new(-118834.515625, V, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                a = CFrame.new(-32975.9921875, V, 25963.7109375)
              end
            end
            if Settings["Will Back When over 10km"] then
              d = if DistanceFindLeviathan() >= 10000 then true else if DistanceFindLeviathan() <= 4800 then false else d
              if d then
                manageTween(y.VehicleSeat, a, g, "TweenBoatBack")
              end
            else
            end
            if d then
              if not (Settings["Will Back When over 10km"]) then
                manageTween(y.VehicleSeat, x, g, "TweenBoat")
              end
            else
              manageTween(y.VehicleSeat, x, g, "TweenBoat")
            end
            local V = Settings["Auto Find Leviathan"]
            local g = ((if V then not r.Character.Humanoid.Sit else not V) or game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension")) or (Settings["Auto Destroy IDK"] and getgenv().DesIdk)
            if g then
              break
            end
          end
          if F then
            if O then
              F.MaxForce = O
            end
          end
          getgenv().OldBoat = y
          if getgenv().TweenBoat then
            getgenv().TweenBoat:Pause()
            getgenv().TweenBoat:Cancel()
          end
          if getgenv().TweenBoatBack then
            getgenv().TweenBoatBack:Pause()
            getgenv().TweenBoatBack:Cancel()
          end
        elseif B then
          if Settings["Auto Buy Boat Beast Hunter"] then
            if not (r.Character.Humanoid.Sit) then
              toTarget(B.VehicleSeat.CFrame)
            end
          end
        end
      end
    end
  end
end, [10014] = function(y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    return function()
      if game.Players.LocalPlayer.Data.Race.Value ~= "Draco" then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Change Race Draco plz", ShowTime = 5})
        wait(5)
        return
      elseif DetectItemPlr("Primordial Reign") then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done V3 Draco", ShowTime = 5})
        wait(5)
        return
      end
      local y, r = (workspace.NPCs:FindFirstChild("Dragon Wizard") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Wizard")) or NPCManager.getNPCsByName("Dragon Wizard")[1]._modelState._instance, getgenv().QuestDraco
      local x = if r then getgenv().QuestDraco and not table.find(B, getgenv().QuestDraco.AvailableVQuest) else not r
      if x then
        if V:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
          toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
        else
          getgenv().QuestDraco = game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Speak"})
          wait(1)
          if (getgenv().QuestDraco and (getgenv().QuestDraco.AvailableVQuest == "V2")) or (getgenv().QuestDraco.AvailableVQuest == "V3") then
            game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Begin"})
            getgenv().QuestDraco = game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Speak"})
          end
        end
      elseif getgenv().QuestDraco.AvailableVQuest == "V2TurnInReady" then
        game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
        getgenv().QuestDraco = nil
      elseif getgenv().QuestDraco.AvailableVQuest == "V3TurnInReady" then
        game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
        getgenv().QuestDraco = nil
      elseif getgenv().QuestDraco.AvailableVQuest == "V2InProgress" then
        if CheckCountItem("Fire Flower", 5) then
          if V:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
          else
            game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
            getgenv().QuestDraco = nil
          end
        else
          r = DetectFireFlower()
          if r then
            toTarget(r.PrimaryPart.CFrame)
            if V:DistanceFromCharacter(r.PrimaryPart.Position) < 8 then
              fireproximityprompt(r.ProximityPrompt, 1)
            end
          else
            local r = DetectMob("Forest Pirate")
            if r then
              while true do
                task.wait()
                sizepart(r)
                BringMob(r)
                UsedualFlock()
                ClickM1(r)
                if Settings["Select Weapon"] == "Blox Fruit" then
                  toTarget(r.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                  toTarget(r.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
                local B = IsMobAlive(r)
                if if B then not Settings["Auto Upgrade Race V2-V3 Draco"] else not B then
                  break
                end
              end
            else
              local r = DetectPartSpawnMob("Forest Pirate", true)
              if r then
                Instance.new("IntValue", r).Name = "Ignored"
                while true do
                  wait()
                  toTarget(r.CFrame * CFrame.new(0, 60, 0))
                  local B, x = r.Position, V.Character.HumanoidRootPart
                  if ((((B - x.Position).Magnitude <= 100) or DetectMob("Forest Pirate")) or not Settings["Auto Upgrade Race V2-V3 Draco"]) or wait(1) then
                    break
                  end
                end
              else
                DeleteIgnoredMobSpawn()
              end
            end
          end
        end
      elseif getgenv().QuestDraco.AvailableVQuest == "V3InProgress" then
        SaveSettings("V3InProgress", true)
        if getgenv().KilledTerroshark then
          if V:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
          else
            game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
            getgenv().QuestDraco = nil
            getgenv().KilledTerroshark = false
          end
        else
          local y, r = CheckNameBoss("Terrorshark"), checkboat()
          if y then
            while true do
              task.wait()
              TeleportSeaEvents(y)
              local B = y:FindFirstChild("HumanoidRootPart")
              getgenv().AimPos = CFrame.new(B.Position.X, 40, B.Position.Z)
              UsedualFlock()
              ClickM1(y, true)
              B = IsMobAlive(y)
              if if B then not Settings["Auto Upgrade Race V2-V3 Draco"] else not B then
                break
              end
            end
            getgenv().KilledTerroshark = true
          elseif r then
            local y = DecectPartRoughSea()
            if y then
              wait(1)
              g[5][g[4]] = if g[5][g[4]] == 0 then 7000 else 0
              Instance.new("IntValue", y).Name = "Ignored"
              wait(0.5)
            end
            getgenv().RoughSea = g[5][g[4]]
            y = CFrame.new(-32975.9921875, r.WorldPivot.Y, 25963.7109375) * CFrame.new(0, r.WorldPivot.Y, 0 + RoughSea)
            if V.Character.Humanoid.Sit then
              manageTween(r.VehicleSeat, y, 150, "TweenBoat")
            else
              toTarget(r.VehicleSeat.CFrame)
            end
          else
            local y = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
            if (y.Position - V.Character.HumanoidRootPart.Position).Magnitude > 8 then
              toTarget(y)
            else
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
            end
          end
        end
      end
    end
  end
end, [99] = bit32.rrotate, [56] = buffer.writebits, [8591] = function(y, y, y, y, y)
  return function(y, r, r, r)
    local r = y[1]
    local B = y[2]
    return function()
      local y = 0
      while true do
        if y <= 0 then
          r[5][r[4]](B[5][B[4]])
          y = 1
        else
          return
        end
      end
    end
  end
end, A1 = function(y, r)
  local B = {[2] = r}
  local r, V = y:Dy(B)
  if r == 1 then
    return V
  end
end, [105] = function(y, y, y, y, y)
  return function(y)
    return function(y)
      return tostring(y):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", "")
    end
  end
end, Ny = function(y, r, B, V, g, x, d, F, O, s, a)
  if V <= 125 then
    if V <= 124 then
      return ((O > 117) and 71) or 14, r, F, g
    else
      return ((127 >= O) and 148) or 18, r, F, g
    end
  elseif V <= 126 then
    local e = y[96](d, 3 + r)
    local w, P, b, M = F - 128, (g - 128) * 128, (x - 128) * 2097152, 16384 * (e % 128)
    local R = ((2097152 * (e - (e % 128))) + (b + w)) + (M + P)
    return 34, r + 4, R, g
  elseif V <= 127 then
    local V = ((g * O) + a) % 256
    y[84](s, B, (y[94](d, y[96](x, B + F), V)))
    return 100, r, F, V
  else
    return 9, r, 1 + F, g
  end
end, [5784] = function(y, r, B, V, g, x, d, F, O, s, a, e, e, e, w, P)
  local b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L = y[78], y[109], y[85], y[20], y[39], y[94], y[73], y.H1, y[96], y[88], y[63], y[84], y[60], y[91], y[90], y.b1
  return function(z, f, f)
    local f, G, T, E, I, k, t, l, S, U, h, Q, H, v, Y, o = b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L
    return function(...)
      local b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m
      local L, C = s[1]
      local s = f(g)
      local g
      if a == 244 then
        g = O
        while true do
          local D = e[g]
          if D < 27 then
            if D >= 13 then
              if D >= 20 then
                if D >= 23 then
                  if D < 25 then
                    if D ~= 24 then
                      j = B[g]
                      s[j], s[j + 1] = s[d[g]], s[x[g]]
                    else
                      s[d[g]] = s[x[g]] + s[B[g]]
                    end
                  else
                    if D == 26 then
                      if N then
                        for K in G, N, nil do
                          local u = N[K]
                          if u then
                            u[5] = u
                            u[6] = s[K]
                            u[4] = 6
                            N[K] = nil
                          end
                        end
                      end
                      if q then
                        for K, u in G, q, nil do
                          local W = u[6]
                          if q then
                            u = q[K]
                            if u then
                              local y1, r1 = K + W, f(W)
                              T(s, K, y1 - 1, 1, r1)
                              u[5] = r1
                              u[4] = 1
                              q[K] = nil
                            end
                          end
                        end
                      end
                      return r[g]
                    end
                  end
                else
                  if D < 21 then
                    s[d[g]] = s[x[g]] + B[g]
                  else
                    if D == 22 then
                      j = x[g]
                      s[j], s[j + 1] = r[g], P[g]
                    else
                      s[B[g]] = s[x[g]] / s[d[g]]
                    end
                  end
                end
              else
                if D >= 16 then
                  if D < 18 then
                    if D == 17 then
                      s[x[g]] = s[B[g]] ~= d[g]
                    else
                      s[x[g]] = s[d[g]][P[g]]
                    end
                  elseif D == 19 then
                    s[x[g]] = L
                  else
                    s[x[g]] = z[d[g]]
                  end
                else
                  if D >= 14 then
                    if D == 15 then
                      m, j = (k(d[g], (I(k(L, (I(E(L, 29), 7))), 536870911)))), x[g] + 1
                      for K = 1, B[g], 1 do
                        m = I(k(m, (t(m, 13))), 536870911)
                        m = k(m, (E(m, 13)))
                        m = I(k(m, (t(m, 14))), 536870911)
                        x[j] = k(x[j], (I(E(m, 0), 127)))
                        d[j] = k(d[j], (I(E(m, 7), 127)))
                        B[j] = k(B[j], (I(E(m, 14), 127)))
                        e[j] = k(e[j], (I(E(m, 21), 127)))
                        j = j + 1
                      end
                      e[g] = 25
                    else
                      s[B[g]][r[g]] = x[g]
                    end
                  else
                    g = if s[x[g]] then d[g] else B[g]
                  end
                end
              end
            else
              if D >= 6 then
                if D < 9 then
                  if D >= 7 then
                    if D ~= 8 then
                      if N then
                        for K in G, N, nil do
                          local u = N[K]
                          if u then
                            u[5] = u
                            u[6] = s[K]
                            u[4] = 6
                            N[K] = nil
                          end
                        end
                      end
                      if q then
                        for K, u in G, q, nil do
                          local W = u[6]
                          if q then
                            u = q[K]
                            if u then
                              local y1, r1 = K + W, f(W)
                              T(s, K, y1 - 1, 1, r1)
                              u[5] = r1
                              u[4] = 1
                              q[K] = nil
                            end
                          end
                        end
                      end
                      return s[B[g]]
                    else
                      s[B[g]] = s[d[g]] .. V[g]
                    end
                  else
                    s[d[g]] = l[V[g]]
                  end
                else
                  if D < 11 then
                    if D == 10 then
                      g = d[g]
                    else
                      local K
                      local u = P[g]
                      if u then
                        local W = #u / 3
                        if W > 0 then
                          K = {}
                          local y1, r1 = N, q
                          for B1 = 1, W, 1 do
                            local W = (B1 - 1) * 3
                            local V1, g1 = u[W + 3], u[W + 2]
                            if V1 == 3 then
                              y1 = y1 or {}
                              local x1 = y1[g1]
                              if x1 then
                              else
                                x1 = {[4] = g1, [5] = s}
                                y1[g1] = x1
                              end
                              K[B1] = x1
                            else
                              if V1 == 2 then
                                K[B1] = s[g1]
                              else
                                if V1 == 1 then
                                  K[B1] = z[g1]
                                else
                                  if V1 == 0 then
                                    r1 = r1 or {}
                                    local V1 = r1[g1]
                                    if V1 then
                                    else
                                      V1 = {[6] = u[W + 1], [5] = s, [4] = g1}
                                      r1[g1] = V1
                                    end
                                    K[B1] = V1
                                  else
                                  end
                                end
                              end
                            end
                          end
                          N, q = y1, r1
                        else
                        end
                      else
                      end
                      s[d[g]] = V[g](K)
                      j = K
                    end
                  else
                    if D == 12 then
                      s[B[g]] = s[d[g]]
                    else
                      j = B[g]
                      s[j], s[j + 1] = x[g], d[g]
                    end
                  end
                end
              else
                if D < 3 then
                  if D >= 1 then
                    if D ~= 2 then
                      g = if s[d[g]] then x[g] else B[g]
                    else
                      l[P[g]] = r[g]
                    end
                  else
                    s[B[g]] = s[d[g]] .. s[x[g]]
                  end
                else
                  if D < 4 then
                    if N then
                      for K in G, N, nil do
                        local u = N[K]
                        if u then
                          u[5] = u
                          u[6] = s[K]
                          u[4] = 6
                          N[K] = nil
                        end
                      end
                    end
                    if q then
                      for K, u in G, q, nil do
                        local W = u[6]
                        if q then
                          u = q[K]
                          if u then
                            local y1 = f(W)
                            T(s, K, (K + W) - 1, 1, y1)
                            u[5] = y1
                            u[4] = 1
                            q[K] = nil
                          end
                        end
                      end
                    end
                    return
                  elseif D ~= 5 then
                    L = s[B[g]]
                  else
                    s[d[g]][V[g]] = s[B[g]]
                  end
                end
              end
            end
          else
            if D >= 40 then
              if D < 47 then
                if D >= 43 then
                  if D < 45 then
                    if D ~= 44 then
                      s[d[g]] = s[x[g]] - B[g]
                    else
                      m, j = B[g], d[g] + 1
                      for K = 1, x[g], 1 do
                        m = I(k(m, (t(m, 13))), 536870911)
                        m = k(m, (E(m, 13)))
                        m = I(k(m, (t(m, 14))), 536870911)
                        x[j] = k(x[j], (I(E(m, 0), 127)))
                        d[j] = k(d[j], (I(E(m, 7), 127)))
                        B[j] = k(B[j], (I(E(m, 14), 127)))
                        e[j] = k(e[j], (I(E(m, 21), 127)))
                        j = j + 1
                      end
                      e[g] = 25
                    end
                  else
                    if D ~= 46 then
                      local K, u, W = d[g], x[g], w[5]
                      local y1 = k(W[K], 504006457)
                      W[K] = y1
                      K, W = w[4], y1 + 1
                      y1 = S(K, W)
                      local r1, B1
                      if y1 < 128 then
                        r1, B1 = y1, W + 1
                      else
                        local V1 = S(K, W + 1)
                        if V1 < 128 then
                          r1, B1 = (y1 - 128) + (V1 * 128), W + 2
                        else
                          local g1 = S(K, W + 2)
                          if g1 < 128 then
                            r1, B1 = (((y1 - 128) * 128) + (V1 - 128)) + (g1 * 16384), W + 3
                          else
                            local x1 = S(K, W + 3)
                            r1, B1 = ((((y1 - 128) + ((V1 - 128) * 128)) + ((g1 - 128) * 2097152)) + ((x1 % 128) * 16384)) + ((x1 - (x1 % 128)) * 2097152), W + 4
                          end
                        end
                      end
                      y1, W = u * 16843009, B1 + r1
                      local V1 = W - (r1 % 4)
                      for r1 = B1, V1 - 1, 4 do
                        U(K, r1, (k(h(K, r1), y1)))
                      end
                      for y1 = V1, W - 1, 1 do
                        Q(K, y1, (k(S(K, y1), u)))
                      end
                      d[g] = 134
                      x[g] = 236
                      B[g] = 86
                      e[g] = 25
                    else
                      g = if s[d[g]] ~= B[g] then x[g] else g
                    end
                  end
                else
                  if D < 41 then
                    s[x[g]] = s[d[g]] == B[g]
                  elseif D ~= 42 then
                    s[x[g]] = d[g] - s[B[g]]
                  else
                    local K, u, W = d[g], s[B[g]]
                    repeat
                      local y1 = u % 4294967296
                      if y1 ~= y1 then
                        W = 0
                        break
                      end
                      W = y1 - (y1 % 1)
                    until true
                    s[K] = W
                  end
                end
              else
                if D < 50 then
                  if D < 48 then
                    s[d[g]] = P[g] .. s[x[g]]
                  else
                    if D ~= 49 then
                      s[B[g]] = l[V[g]][r[g]]
                    else
                      j = d[g]
                      s[j], s[j + 1] = V[g], s[B[g]]
                    end
                  end
                else
                  if D < 52 then
                    if D ~= 51 then
                      j, m = {...}, x[g]
                      T(j, 1, B[g], m, s)
                    else
                      s[B[g]] = s[x[g]](s[d[g]])
                    end
                  else
                    if D == 53 then
                      j, m, b = B[g], d[g], x[g]
                      C, _, n = (j + b) - 1, j + m, H(s[j](v(s, j + 1, j + m)))
                      T(n, 1, b, j, s)
                    else
                      s[x[g]] = {}
                    end
                  end
                end
              end
            else
              if D >= 33 then
                if D >= 36 then
                  if D < 38 then
                    if D == 37 then
                      s[x[g]] = d[g]
                    else
                      s[B[g]] = z[d[g]][V[g]]
                    end
                  else
                    if D == 39 then
                      s[d[g]] = P[g]
                    else
                      j, m, b = d[g], B[g], x[g]
                      C = j + m
                      s[j] = H(s[j](v(s, j + 1, C)))
                    end
                  end
                else
                  if D >= 34 then
                    if D ~= 35 then
                      s[B[g]](s[x[g]], s[d[g]])
                    else
                      j, m = d[g], s[x[g]]
                      s[j + 1] = m
                      s[j] = m[P[g]]
                    end
                  else
                    s[d[g]](V[g], s[B[g]])
                  end
                end
              else
                if D < 30 then
                  if D >= 28 then
                    if D ~= 29 then
                      local V, K, u = x[g], k(d[g], (I(k(L, (I(E(L, 29), 7))), 536870911))), w[5]
                      local W = k(u[V], 504006457)
                      u[V] = W
                      V, u = w[4], W + 1
                      W = S(V, u)
                      local y1, r1
                      if W < 128 then
                        y1, r1 = W, u + 1
                      else
                        local B1 = S(V, u + 1)
                        if B1 < 128 then
                          y1, r1 = (W - 128) + (B1 * 128), u + 2
                        else
                          local V1 = S(V, u + 2)
                          if V1 < 128 then
                            y1, r1 = (((W - 128) * 128) + (B1 - 128)) + (V1 * 16384), u + 3
                          else
                            local g1 = S(V, u + 3)
                            y1, r1 = ((((W - 128) + ((B1 - 128) * 128)) + ((V1 - 128) * 2097152)) + ((g1 % 128) * 16384)) + ((g1 - (g1 % 128)) * 2097152), u + 4
                          end
                        end
                      end
                      u, W = K * 16843009, r1 + y1
                      local B1 = W - (y1 % 4)
                      for y1 = r1, B1 - 1, 4 do
                        U(V, y1, (k(h(V, y1), u)))
                      end
                      for u = B1, W - 1, 1 do
                        Q(V, u, (k(S(V, u), K)))
                      end
                      x[g] = 223
                      d[g] = 134
                      B[g] = 241
                      e[g] = 25
                    else
                      s[x[g]][P[g]] = r[g]
                    end
                  else
                    s[x[g]] = k(r[g], P[g])
                  end
                else
                  if D < 31 then
                    s[B[g]](r[g], v(s[x[g]], 1, s[x[g]].n))
                  else
                    if D == 32 then
                      j, m, b, C = x[g], B[g], k(L, I(E(L, 14), 262143), (I(E(L, 28), 15))), d[g]
                      _ = ((j < 16384) and 7) or (((j < 2097152) and 14) or 21)
                      n, A = E(j, _), I(j, t(1, _) - 1)
                      e[g] = k(n, 97, (I(E(b, 21), 127)))
                      B[g] = k(m, 59, (I(E(b, 14), 127)))
                      d[g] = k(C, 36, (I(E(b, 7), 127)))
                      x[g] = k(A, 56, (I(b, 127)))
                      g = g - 1
                    else
                      s[B[g]] = not s[x[g]]
                    end
                  end
                end
              end
            end
          end
          g = g + 1
        end
      else
        g = O
      end
      if a == 57 then
        while true do
          local V = x[g]
          if V >= 36 then
            if V < 54 then
              if V >= 45 then
                if V >= 49 then
                  if V >= 51 then
                    if V < 52 then
                      local O
                      local a = F[g]
                      if a then
                        local D = #a / 3
                        if D > 0 then
                          O = {}
                          local K, u = N, q
                          for W = 1, D, 1 do
                            local D = (W - 1) * 3
                            local y1, r1 = a[D + 3], a[D + 2]
                            if y1 == 3 then
                              K = K or {}
                              local B1 = K[r1]
                              if B1 then
                              else
                                B1 = {[4] = r1, [5] = s}
                                K[r1] = B1
                              end
                              O[W] = B1
                            else
                              if y1 == 2 then
                                O[W] = s[r1]
                              else
                                if y1 == 1 then
                                  O[W] = z[r1]
                                else
                                  if y1 == 0 then
                                    u = u or {}
                                    local y1 = u[r1]
                                    if y1 then
                                    else
                                      y1 = {[6] = a[D + 1], [5] = s, [4] = r1}
                                      u[r1] = y1
                                    end
                                    O[W] = y1
                                  else
                                  end
                                end
                              end
                            end
                          end
                          N, q = K, u
                        else
                        end
                      else
                      end
                      s[d[g]] = P[g](O)
                      j = O
                    else
                      if V == 53 then
                        s[B[g]] = s[e[g]] .. r[g]
                      else
                        s[d[g]] = s[e[g]] ~= B[g]
                      end
                    end
                  else
                    if V ~= 50 then
                      g = if s[e[g]] ~= P[g] then d[g] else g
                    else
                      l[F[g]] = P[g]
                    end
                  end
                else
                  if V >= 47 then
                    if V ~= 48 then
                      s[B[g]][F[g]] = d[g]
                    else
                      g = if s[e[g]] then B[g] else d[g]
                    end
                  else
                    if V == 46 then
                      s[B[g]] = H(s[d[g]](s[e[g]]))
                    else
                      j = e[g]
                      s[j], s[j + 1] = r[g], P[g]
                    end
                  end
                end
              else
                if V < 40 then
                  if V >= 38 then
                    if V ~= 39 then
                      j = z[e[g]]
                      j[5][j[4]] = r[g]
                    else
                      s[d[g]] = l[P[g]]
                    end
                  else
                    if V ~= 37 then
                      s[B[g]] = z[e[g]][r[g]]
                    else
                      j, m, b = d[g], B[g], e[g]
                      C, _ = (j + b) - 1, j + m
                      n = s[_]
                      A = n.n
                      R = (m + A) - 1
                      n.n = R
                      T(n, 1, A, m, n)
                      T(s, j + 1, _ - 1, 1, n)
                      Z = H(s[j](v(n, 1, n.n)))
                      T(Z, 1, b, j, s)
                    end
                  end
                else
                  if V < 42 then
                    if V ~= 41 then
                      s[e[g]] = #s[d[g]]
                    else
                      s[e[g]] = s[d[g]][B[g]]
                    end
                  else
                    if V < 43 then
                      if N then
                        for O in G, N, nil do
                          local a = N[O]
                          if a then
                            a[5] = a
                            a[6] = s[O]
                            a[4] = 6
                            N[O] = nil
                          end
                        end
                      end
                      if q then
                        for O, a in G, q, nil do
                          local R = a[6]
                          if q then
                            a = q[O]
                            if a then
                              local Z, D = O + R, f(R)
                              T(s, O, Z - 1, 1, D)
                              a[5] = D
                              a[4] = 1
                              q[O] = nil
                            end
                          end
                        end
                      end
                      return
                    elseif V ~= 44 then
                      s[B[g]] = s[e[g]]
                    else
                      j, m, b, C = e[g], B[g], k(L, I(E(L, 14), 262143), (I(E(L, 28), 15))), d[g]
                      _ = ((C < 16384) and 7) or (((C < 2097152) and 14) or 21)
                      n, A = I(C, t(1, _) - 1), E(C, _)
                      e[g] = k(j, 106, (I(E(b, 14), 127)))
                      d[g] = k(n, 104, (I(E(b, 7), 127)))
                      B[g] = k(m, 91, (I(b, 127)))
                      x[g] = k(A, 24, (I(E(b, 21), 127)))
                      g = g - 1
                    end
                  end
                end
              end
            else
              if V < 63 then
                if V < 58 then
                  if V >= 56 then
                    if V == 57 then
                      s[d[g]] = l[F[g]][P[g]]
                    else
                      s[B[g]] = d[g] - s[e[g]]
                    end
                  else
                    if V ~= 55 then
                      s[B[g]] = L
                    else
                      j = B[g]
                      s[j], s[j + 1] = F[g], d[g]
                    end
                  end
                else
                  if V >= 60 then
                    if V >= 61 then
                      if V ~= 62 then
                        if N then
                          for O in G, N, nil do
                            local a = N[O]
                            if a then
                              a[5] = a
                              a[6] = s[O]
                              a[4] = 6
                              N[O] = nil
                            end
                          end
                        end
                        if q then
                          for O, a in G, q, nil do
                            local R = a[6]
                            if q then
                              a = q[O]
                              if a then
                                local Z, D = (O + R) - 1, f(R)
                                T(s, O, Z, 1, D)
                                a[5] = D
                                a[4] = 1
                                q[O] = nil
                              end
                            end
                          end
                        end
                        return s[d[g]](s[B[g]], v(s[e[g]], 1, s[e[g]].n))
                      else
                        s[e[g]] = s[d[g]] / s[B[g]]
                      end
                    else
                      s[d[g]] = s[B[g]] + e[g]
                    end
                  else
                    if V ~= 59 then
                      s[B[g]] = s[e[g]]()
                    else
                      j = e[g]
                      s[j], s[j + 1] = s[B[g]], s[d[g]]
                    end
                  end
                end
              else
                if V >= 68 then
                  if V < 70 then
                    if V ~= 69 then
                      s[B[g]] = e[g] * s[d[g]]
                    else
                      l[r[g]] = s[e[g]]
                    end
                  elseif V < 71 then
                    s[e[g]][P[g]] = s[d[g]]
                  elseif V ~= 72 then
                    s[e[g]](r[g])
                  else
                    if N then
                      for O in G, N, nil do
                        local a = N[O]
                        if a then
                          a[5] = a
                          a[6] = s[O]
                          a[4] = 6
                          N[O] = nil
                        end
                      end
                    end
                    if q then
                      for O, a in G, q, nil do
                        local R = a[6]
                        if q then
                          a = q[O]
                          if a then
                            local Z, l = (O + R) - 1, f(R)
                            T(s, O, Z, 1, l)
                            a[5] = l
                            a[4] = 1
                            q[O] = nil
                          end
                        end
                      end
                    end
                    return s[d[g]](s[e[g]])
                  end
                else
                  if V >= 65 then
                    if V < 66 then
                      m, j = (k(d[g], (I(k(L, (I(E(L, 29), 7))), 536870911)))), B[g] + 1
                      for O = 1, e[g], 1 do
                        m = I(k(m, (t(m, 13))), 536870911)
                        m = k(m, (E(m, 13)))
                        m = I(k(m, (t(m, 14))), 536870911)
                        B[j] = k(B[j], (I(E(m, 0), 127)))
                        d[j] = k(d[j], (I(E(m, 7), 127)))
                        e[j] = k(e[j], (I(E(m, 14), 127)))
                        x[j] = k(x[j], (I(E(m, 21), 127)))
                        j = j + 1
                      end
                      x[g] = 27
                    else
                      if V ~= 67 then
                        j, m = {...}, d[g]
                        T(j, 1, B[g], m, s)
                      else
                        j, m, b = e[g], B[g], d[g]
                        C, _, n = (j + b) - 1, j + m, H(s[j](v(s, j + 1, j + m)))
                        T(n, 1, b, j, s)
                      end
                    end
                  else
                    if V == 64 then
                      if N then
                        for O in G, N, nil do
                          local a = N[O]
                          if a then
                            a[5] = a
                            a[6] = s[O]
                            a[4] = 6
                            N[O] = nil
                          end
                        end
                      end
                      if q then
                        for O, a in G, q, nil do
                          local R = a[6]
                          if q then
                            a = q[O]
                            if a then
                              local Z = f(R)
                              T(s, O, (O + R) - 1, 1, Z)
                              a[5] = Z
                              a[4] = 1
                              q[O] = nil
                            end
                          end
                        end
                      end
                      return F[g]
                    else
                      s[B[g]](s[d[g]], F[g])
                    end
                  end
                end
              end
            end
          else
            if V >= 18 then
              if V >= 27 then
                if V >= 31 then
                  if V < 33 then
                    if V == 32 then
                      p, j, m = {[5] = M, [8] = J, [9] = c, [6] = X, [7] = p}, e[g], Y(o)
                      m(y, s[j], s[j + 1], s[j + 2])
                      M = B[g]
                      g, X = d[g], m
                    else
                      s[B[g]][F[g]] = r[g]
                    end
                  else
                    if V >= 34 then
                      if V ~= 35 then
                        s[d[g]] = s[B[g]](s[e[g]])
                      else
                        s[e[g]] = s[B[g]] + r[g]
                      end
                    else
                      s[d[g]](s[e[g]])
                    end
                  end
                else
                  if V < 29 then
                    if V == 28 then
                      s[e[g]] = s[d[g]] - B[g]
                    end
                  else
                    if V == 30 then
                      j, m, b, C = d[g], e[g], k(L, I(E(L, 14), 262143), (I(E(L, 28), 15))), B[g]
                      _ = ((m < 2097152) and 7) or 14
                      n, A = I(m, t(1, _) - 1), E(m, _)
                      B[g] = k(C, 31, (I(b, 127)))
                      x[g] = k(A, 50, (I(E(b, 21), 127)))
                      e[g] = k(n, 90, (I(E(b, 14), 127)))
                      d[g] = k(j, 106, (I(E(b, 7), 127)))
                      g = g - 1
                    else
                      s[d[g]] = {}
                    end
                  end
                end
              else
                if V >= 22 then
                  if V >= 24 then
                    if V >= 25 then
                      if V == 26 then
                        s[B[g]] = k(s[d[g]], F[g])
                      else
                        g = if s[e[g]] ~= d[g] then B[g] else g
                      end
                    else
                      j = z[d[g]]
                      j[5][j[4]] = s[B[g]]
                    end
                  else
                    if V == 23 then
                      local y, F, O = B[g], k(d[g], (I(k(L, (I(E(L, 29), 7))), 536870911))), w[5]
                      local a = k(O[y], 504006457)
                      O[y] = a
                      O, y = w[4], a + 1
                      a = S(O, y)
                      local M, R
                      if a < 128 then
                        M, R = a, y + 1
                      else
                        local p = S(O, y + 1)
                        if p < 128 then
                          M, R = (a - 128) + (p * 128), y + 2
                        else
                          local c = S(O, y + 2)
                          if c < 128 then
                            M, R = (((a - 128) * 128) + (p - 128)) + (c * 16384), y + 3
                          else
                            local _ = S(O, y + 3)
                            M, R = ((((a - 128) + ((p - 128) * 128)) + ((c - 128) * 2097152)) + ((_ % 128) * 16384)) + ((_ - (_ % 128)) * 2097152), y + 4
                          end
                        end
                      end
                      a, y = F * 16843009, R + M
                      local p = y - (M % 4)
                      for M = R, p - 1, 4 do
                        U(O, M, (k(h(O, M), a)))
                      end
                      for a = p, y - 1, 1 do
                        Q(O, a, (k(S(O, a), F)))
                      end
                      B[g] = 175
                      d[g] = 217
                      e[g] = 164
                      x[g] = 27
                    else
                      local y, F, O = e[g], d[g], w[5]
                      local a = k(O[y], 504006457)
                      O[y] = a
                      y, O = w[4], a + 1
                      a = S(y, O)
                      local w, M
                      if a < 128 then
                        w, M = a, O + 1
                      else
                        local R = S(y, O + 1)
                        if R < 128 then
                          w, M = (a - 128) + (R * 128), O + 2
                        else
                          local p = S(y, O + 2)
                          if p < 128 then
                            w, M = (((a - 128) * 128) + (R - 128)) + (p * 16384), O + 3
                          else
                            local c = S(y, O + 3)
                            w, M = ((((a - 128) + ((R - 128) * 128)) + ((p - 128) * 2097152)) + ((c % 128) * 16384)) + ((c - (c % 128)) * 2097152), O + 4
                          end
                        end
                      end
                      O, a = F * 16843009, M + w
                      local R = a - (w % 4)
                      for w = M, R - 1, 4 do
                        U(y, w, (k(h(y, w), O)))
                      end
                      for O = R, a - 1, 1 do
                        Q(y, O, (k(S(y, O), F)))
                      end
                      e[g] = 205
                      d[g] = 20
                      B[g] = 235
                      x[g] = 27
                    end
                  end
                else
                  if V < 20 then
                    if V ~= 19 then
                      j, m = e[g], s[d[g]]
                      s[j + 1] = m
                      s[j] = m[P[g]]
                    else
                      if N then
                        for y in G, N, nil do
                          local F = N[y]
                          if F then
                            F[5] = F
                            F[6] = s[y]
                            F[4] = 6
                            N[y] = nil
                          end
                        end
                      end
                      if q then
                        for y, F in G, q, nil do
                          local O = F[6]
                          if q then
                            F = q[y]
                            if F then
                              local a = f(O)
                              T(s, y, (y + O) - 1, 1, a)
                              F[5] = a
                              F[4] = 1
                              q[y] = nil
                            end
                          end
                        end
                      end
                      return s[e[g]]
                    end
                  else
                    if V ~= 21 then
                      g = if s[d[g]] < s[e[g]] then g else B[g]
                    else
                      s[d[g]] = s[e[g]][P[g]]
                    end
                  end
                end
              end
            else
              if V < 9 then
                if V < 4 then
                  if V >= 2 then
                    if V ~= 3 then
                      s[d[g]] = s[e[g]] .. s[B[g]]
                    else
                      j = z[e[g]]
                      s[d[g]] = j[5][j[4]]
                    end
                  else
                    if V ~= 1 then
                      s[B[g]][e[g]] = s[d[g]]
                    else
                      j = d[g]
                      local y, F, O = X()
                      if y then
                        s[j] = F
                        s[j + 1] = O
                        g = e[g]
                      else
                        g = B[g]
                      end
                      m, b, C = y, F, O
                    end
                  end
                else
                  if V >= 6 then
                    if V >= 7 then
                      if V == 8 then
                        m, j = B[g], e[g] + 1
                        for y = 1, d[g], 1 do
                          m = I(k(m, (t(m, 13))), 536870911)
                          m = k(m, (E(m, 13)))
                          m = I(k(m, (t(m, 14))), 536870911)
                          B[j] = k(B[j], (I(E(m, 0), 127)))
                          d[j] = k(d[j], (I(E(m, 7), 127)))
                          e[j] = k(e[j], (I(E(m, 14), 127)))
                          x[j] = k(x[j], (I(E(m, 21), 127)))
                          j = j + 1
                        end
                        x[g] = 27
                      else
                        s[B[g]] = s[e[g]] * s[d[g]]
                      end
                    else
                      g = B[g]
                    end
                  else
                    if V == 5 then
                      g = if s[d[g]] then B[g] else e[g]
                    else
                      s[d[g]] = z[B[g]]
                    end
                  end
                end
              else
                if V >= 13 then
                  if V < 15 then
                    if V == 14 then
                      s[e[g]] = r[g]
                    else
                      j = d[g]
                      m, b, C = s[j], s[j + 1], s[j + 2]
                      s[j] = m(b, C)
                    end
                  else
                    if V >= 16 then
                      if V == 17 then
                        s[e[g]] = P[g] .. s[d[g]]
                      else
                        s[d[g]](s[B[g]], s[e[g]])
                      end
                    else
                      s[d[g]] = k(s[e[g]], B[g])
                    end
                  end
                else
                  if V >= 11 then
                    if V ~= 12 then
                      s[e[g]] = s[B[g]][s[d[g]]]
                    else
                      L = s[e[g]]
                    end
                  else
                    if V ~= 10 then
                      g = if s[B[g]] ~= s[e[g]] then d[g] else g
                    else
                      s[d[g]] = B[g]
                    end
                  end
                end
              end
            end
          end
          g = g + 1
        end
      end
    end
  end
end, [10790] = function(y, y, y, y, y, y)
  return function(y, y)
    return function()
      if #workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() > 0 then
        for y, y in workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() do
          if y.Name == "DragonEgg" then
            if y:FindFirstChild("Molten") then
              if y.Molten:FindFirstChild("ProximityPrompt") then
                return y
              end
            end
          end
        end
      end
    end
  end
end, N = function(y, r, B, V, g, x, d, F, O, s, a, e)
  if V <= 127 then
    local w, P, b = B[5], B[2], B[3]
    local M, R = w + P, P <= 0
    P, w = M >= b, M <= b
    b = (R and P) or (not R and w)
    B[5] = M
    if b then
      return 149, F, e, M, d
    else
      return 35, F, e, x, d
    end
  elseif V <= 128 then
    local B = y[96](F, e + 3)
    local y, V, w, P = s - 128, 128 * (r - 128), (O - 128) * 2097152, (B % 128) * 16384
    return 156, (y + (w + (((B - (B % 128)) * 2097152) + V))) + P, e + 4, x, d
  else
    local y, r = 128 * (d - 128), a - 128
    local B = (g * 16384) + (y + r)
    return 27, F, e, 3 + x, B
  end
end, [9987] = function(y, y, y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    return function(y)
      local V = game:GetService("Players").LocalPlayer.PlayerGui.Notifications
      local g, x, d, F = V:FindFirstChild("NotificationStack") or V, r[y]
      if x then
        d, F = x:match("^(.-){item1}(.-)$")
      else
      end
      local O, s, a = next, g:GetChildren()
      for e, w in O, s, a do
        if (w.Name == "NotificationTemplate") or (w.Name == "Notification") then
          if w.Visible then
            e = w:FindFirstChild("TranslateMe")
            if e then
              if e.Text == y then
                return true
              end
            end
            local O, s, a
            if x then
              O, s, a = x, d, F
            else
              B[5][B[4]] = B[5][B[4]] or game:GetService("LocalizationService"):GetTranslatorForPlayer(game:GetService("Players").LocalPlayer)
              O = B[5][B[4]]:Translate(game, y):gsub("{color1_[^}]+}", "")
              r[y] = O
              O, s, a = O, O:match("^(.-){item1}(.-)$")
            end
            g = (w:IsA("TextLabel") and w) or w:FindFirstChildWhichIsA("TextLabel", true)
            V = g and g.Text:gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("<[^>]+>", "")
            if V then
              if V == O then
                return true
              elseif s then
                if V:sub(1, #s) == s then
                  if V:sub(-#a) == a then
                    return true
                  end
                end
              end
            end
            x, d, F = O, s, a
          else
          end
        else
        end
      end
    end
  end
end, [85] = table.move, [6375] = function(y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    return function()
      local y = CheckItemInventory("Valkyrie Helm")
      if if y then not CheckItemInventory("Mirror Fractal") else not y then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Not Valkyrie Helm or not Mirror Fractal", ShowTime = 5})
        wait(5)
        return
      end
      if game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("CheckTempleDoor") then
        y = GetTempleOfTime()
        if not y then
          toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
          return
        end
        if (y.Lever.Lever.CFrame.Z > (V.Z + g)) or (y.Lever.Lever.CFrame.Z < (V.Z - g)) then
          if (B.Character.HumanoidRootPart.Position - y.Lever.Part.Position).Magnitude > 10 then
            toTarget(y.Lever.Part.CFrame)
          else
            fireproximityprompt(y.Lever.Prompt.ProximityPrompt, 1)
          end
        else
          r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done Pull Lever", ShowTime = 5})
          wait(5)
        end
      else
        local y = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
        if y == 1 then
          game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Begin")
          return
        elseif y == 2 then
          toTarget(CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375))
          if (CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375).Position - B.Character.HumanoidRootPart.Position).Magnitude < 8 then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport")
          end
          return
        elseif y == 3 then
          game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Continue")
          return
        end
        if game:GetService("Workspace").Map:FindFirstChild("MysticIsland") and (CheckClockTime() == "Night") then
          CollectBlueGear()
        elseif game:GetService("Workspace").Map:FindFirstChild("MysticIsland") and (CheckClockTime() ~= "Night") then
          if not (getHighestPoint()) then
            y = DetectNpc("Advanced Fruit Dealer")
            if y then
              toTarget(y.HumanoidRootPart.CFrame)
              return
            end
          end
          if getHighestPoint() then
            if ((getHighestPoint().CFrame * CFrame.new(0, 211.88, 0).Position) - B.Character.HumanoidRootPart.Position).Magnitude > 10 then
              toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
            end
          end
        elseif not (game:GetService("Workspace").Map:FindFirstChild("MysticIsland")) then
          if Settings["Hop Server [Trial Or Pull Lever]"] then
            SpecialHop("Mirage")
          end
        end
      end
    end
  end
end, R = function(y, r, B, V, g, x, d)
  if r <= 130 then
    local r, F, O = x[1], x[4], x[2]
    local s, a = r + F, F <= 0
    F, r = s >= O, s <= O
    O = (a and F) or (not a and r)
    x[1] = s
    if O then
      return 20, s, g
    else
      return 31, d, g
    end
  else
    local r = y[96](V, B + 2)
    return ((128 <= r) and 158) or 129, d, r
  end
end, [8] = tonumber, [100] = string.format, [48] = bit32.bor, [3961] = function(y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    return function()
      if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan") == 1 then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done Get Rainbow Haki", ShowTime = 5})
        wait(5)
        return
      end
      local y = (workspace.NPCs:FindFirstChild("Horned Man") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Horned Man")) or NPCManager.getNPCsByName("Horned Man")[1]._modelState._instance
      if DetectQuestRainBowHaki() then
        if B:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
          toTarget(y.HumanoidRootPart.CFrame)
        else
          wait(2)
          game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
        end
      else
        local y = CheckNameBoss(DetectQuestRainBowHaki(true))
        if y then
          while true do
            task.wait()
            sizepart(y)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
            ClickM1(y)
            UsedualFlock()
            local B = IsMobAlive(y)
            if if B then not Settings["Auto Get Rainbow Haki"] else not B then
              break
            end
          end
        else
          r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Spawn", ShowTime = 5})
          wait(5)
        end
      end
    end
  end
end, [10529] = function(y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      if workspace.Map:FindFirstChild("FrozenHeart") then
        if workspace.Map.FrozenHeart.Inside:GetAttribute("Harpooned") then
          V[5][V[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Successfully Fire Shoot Heart Leviathan", ShowTime = 5})
          wait(5)
        else
          local y = checkboatBeastHunter()
          NoclipBoat(y)
          local V, g = game:service("TweenService"), (CFrame.new(workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.X, y.WorldPivot.Y, workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.Z) * CFrame.new(0, 0, 300)) * CFrame.Angles(0, 6.283185307179586, 0)
          if (g.Position - y.VehicleSeat.Position).Magnitude > 5 then
            if r.Character.Humanoid.SeatPart and (r.Character.Humanoid.SeatPart.Name == "VehicleSeat") then
              local x = TweenInfo.new((g.Position - y.VehicleSeat.Position).Magnitude / 150, Enum.EasingStyle.Quad)
              local d = V:Create(y.VehicleSeat, x, {CFrame = g})
              d:Play()
              d.Completed:wait()
              wait(1)
              B(y, workspace.Map:FindFirstChild("FrozenHeart").Inside.Position)
            else
              toTarget(y.VehicleSeat.CFrame)
            end
          elseif r.Character.Humanoid.SeatPart and (r.Character.Humanoid.SeatPart.Parent.Name == "Harpoon") then
            local r = {[1] = "FireHarpoon", [2] = 0.7853981633974483, [3] = 0.00044342573293783646, [4] = y.Harpoon, [5] = workspace:GetServerTimeNow()}
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(r))
          else
            toTarget(y.Harpoon.Seat.CFrame)
          end
        end
      end
    end
  end
end, k = function(y, r, B, V, g, x, d, F, O, s)
  if B <= 77 then
    if B <= 76 then
      local a = d - 23885
      local e, w, P = y[78](a), y[78](a), 1 + 0
      local b = 1 - P
      return 39, {a + 0, r, nil, b, P}, s, g, e, w, x
    else
      local a = y[96](O, s + 2)
      return ((128 <= a) and 144) or 165, r, s, g, d, V, a
    end
  elseif B <= 78 then
    local a = y[96](O, s)
    return ((a < 128) and 24) or 88, r, s, a, d, V, x
  elseif B <= 79 then
    local B
    F[g], B = y[63](O, s), s + 4
    return 17, r, B, g, d, V, x
  else
    return 2, r, s + 2, g, d, V, x
  end
end, [3244] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    return function()
      if r.Data.Level.Value >= 200 then
        if doorsaber() then
          local y = CheckNameBoss("Saber Expert")
          if y then
            while true do
              task.wait()
              sizepart(y)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              UsedualFlock()
              ClickM1(y)
              local V = IsMobAlive(y)
              if if V then not Settings["Auto Saber"] else not V then
                break
              end
            end
          else
            local y = game.ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
            local V, g = y and (y:FindFirstChild("Saber Expert")), r.Character and r.Character:FindFirstChild("HumanoidRootPart")
            if (V and g) and ((g.Position - V.Position).Magnitude > 12) then
              toTarget(V.CFrame)
            elseif V then
              if g then
                if not (CheckItemInventory("Saber")) then
                  WarnOnce("SaberExpertRespawn", "plz wait boss respawn or hop server")
                end
              end
            end
          end
        elseif game:GetService("Workspace").Map.Jungle.QuestPlates.Door.CanCollide then
          toTarget(doortourch().Button.CFrame)
        elseif doorcup() then
          if (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") ~= 0) and (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") ~= 1) then
            local y = r.Character:FindFirstChild("Cup")
            if if y then not y else not r.Backpack:FindFirstChild("Cup") then
              local y = workspace.Map.Desert:FindFirstChild("Cup")
              local V = r.Character and r.Character:FindFirstChild("HumanoidRootPart")
              if y and V then
                if typeof(firetouchinterest) == "function" then
                  pcall(function()
                    firetouchinterest(y, V, 0)
                    firetouchinterest(y, V, 1)
                  end)
                end
              end
              return
            else
              equiptool("Cup")
              local y = (r.Backpack:FindFirstChild("Cup") and r.Backpack.Cup.Handle:FindFirstChild("TouchInterest")) or (r.Character:FindFirstChild("Cup") and r.Character.Cup.Handle:FindFirstChild("TouchInterest"))
              if y then
                local y = workspace.Map.Ice.ParticleDrop:FindFirstChild("Water")
                local V, g = r.Character and r.Character:FindFirstChild("HumanoidRootPart"), r.Character and r.Character:FindFirstChild("Cup")
                if y then
                  toTarget(CFrame.new(y.Position - Vector3.new(0, 8, 0)))
                  if V then
                    if g then
                      if g:FindFirstChild("Handle") then
                        if (V.Position - (y.Position - Vector3.new(0, 8, 0))).Magnitude <= 12 then
                          if (os.clock() - (B.LastSaberWaterTouch or 0)) >= 1 then
                            if typeof(firetouchinterest) == "function" then
                              B.LastSaberWaterTouch = os.clock()
                              pcall(function()
                                firetouchinterest(g.Handle, y, 0)
                                firetouchinterest(g.Handle, y, 1)
                              end)
                            end
                          end
                        end
                      end
                    end
                  end
                end
              else
                local y = (r.Backpack:FindFirstChild("Cup") and not r.Backpack.Cup.Handle:FindFirstChild("TouchInterest")) or (r.Character:FindFirstChild("Cup") and not r.Character.Cup.Handle:FindFirstChild("TouchInterest"))
                if y then
                  if (r.Character.HumanoidRootPart.Position - Vector3.new(1457.8768310547, 88.377502441406, -1390.6892089844)).Magnitude > 8 then
                    toTarget(CFrame.new(1457.8768310547, 88.377502441406, -1390.6892089844))
                  else
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan")
                  end
                end
              end
            end
          elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 0 then
            local y = CheckNameBoss("Mob Leader")
            if y then
              while true do
                task.wait()
                sizepart(y)
                if Settings["Select Weapon"] == "Blox Fruit" then
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
                UsedualFlock()
                ClickM1(y)
                local V = IsMobAlive(y)
                if if V then not Settings["Auto Saber"] else not V then
                  break
                end
              end
            end
          elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 1 then
            local y = r.Character:FindFirstChild("Relic")
            if if y then not y else not r.Backpack:FindFirstChild("Relic") then
              if (r.Character.HumanoidRootPart.Position - CFrame.new(-1404.07996, 29.8520069, 5.26677656, 0.888123989, -4.0340602e-09, 0.459603906, 7.5884703e-09, 1, -5.8864642e-09, -0.459603906, 8.71560069e-09, 0.888123989).Position).Magnitude > 8 then
                toTarget(CFrame.new(-1404.07996, 29.8520069, 5.26677656, 0.888123989, -4.0340602e-09, 0.459603906, 7.5884703e-09, 1, -5.8864642e-09, -0.459603906, 8.71560069e-09, 0.888123989))
              else
                game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
              end
            else
              local y = r.Character and r.Character:FindFirstChild("Relic")
              local V = workspace.Map.Jungle.Final:FindFirstChild("Part")
              if not y then
                equiptool("Relic")
              elseif y:FindFirstChild("Handle") then
                if V then
                  if typeof(firetouchinterest) ~= "function" then
                    toTarget(V.CFrame)
                  elseif (os.clock() - (B.LastSaberRelicTouch or 0)) >= 1 then
                    B.LastSaberRelicTouch = os.clock()
                    pcall(function()
                      firetouchinterest(y.Handle, V, 0)
                      firetouchinterest(y.Handle, V, 1)
                    end)
                  end
                end
              end
            end
          end
        else
          local y = r.Character:FindFirstChild("Torch")
          if if y then not y else not r.Backpack:FindFirstChild("Torch") then
            toTarget(game:GetService("Workspace").Map.Jungle.Torch.CFrame)
          else
            equiptool("Torch")
            local y = (r.Character and r.Character:FindFirstChild("Torch")) and r.Character.Torch:FindFirstChild("Handle")
            local r = workspace.Map.Desert.Burn:FindFirstChild("Fire")
            if y and r then
              if typeof(firetouchinterest) == "function" then
                pcall(function()
                  firetouchinterest(y, r, 0)
                  firetouchinterest(y, r, 1)
                end)
              end
            end
            return
          end
        end
      end
    end
  end
end, yy = function(y, r, B, V, g, x, d, F, O)
  if V <= 34 then
    if V <= 33 then
      return 69, B + 1, x, O
    else
      local s = y[15](x)
      y[29](s, 0, F, B, x)
      local a = B + x
      return 104, s, x, O
    end
  elseif V <= 35 then
    B[r + 1] = F
    B[r + 3] = d
    B[2 + r] = O
    return 77, B, x, O
  elseif V <= 36 then
    return 104, B + (x * 4294967296), x, O
  else
    local r = y[96](d, x + 3)
    local y, V, d, s, a = O - 128, (F - 128) * 128, (g - 128) * 2097152, 16384 * (r % 128), r % 128
    local g = 2097152 * (r - a)
    a = (s + ((y + d) + V)) + g
    return 79, B, 4 + x, a
  end
end, jy = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P)
  if g <= 135 then
    if g <= 134 then
      local b, M = s[2], y[96](w, B)
      return ((128 > M) and 59) or 50, b, M, e
    else
      return 46, s[4], B, e
    end
  elseif g <= 136 then
    F(x, r, (a(O, d, w)))
    local x, d = y.M1[V], 8
    local F, a, w = y[88], y.O1, y[63](P, d + e)
    F(a, d, (y[94](O, y.D1[x], w)))
    F, w = y.M1[x], y.O1
    a, d, x = y[18](w, B), y[18](w, 4), y[18](w, 8)
    return 104, s, y[11870](a, d, x), e
  elseif g <= 137 then
    return 123, s, B, e + 1
  else
    local B, g, g = 1 + e, 0, (37 + (((39 + O) % 256) * 41)) % 256
    y[84](y.O1, 0, (y[94](g, y[96](r, 0 + B), 39)))
    return 104, s, -y[96](y.O1, V), e
  end
end, [49] = function(y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    local d = y[6]
    local F = y[7]
    local O = y[8]
    local s = y[9]
    local a = y[10]
    local e = y[11]
    return function(y, w)
      if typeof(y) ~= "CFrame" then
        return
      end
      local P = r.Character
      if P then
        if not (P:FindFirstChild("HumanoidRootPart")) then
          return
        end
      else
        return
      end
      local b, M = P.HumanoidRootPart, P:FindFirstChildOfClass("Humanoid")
      if not (M) then
        return
      end
      if B.EntranceInFlight then
        return
      end
      B.LastCall = tick()
      if M then
        if M.Sit then
          TweenManager.CancelCurrent()
          task.wait(0.1)
          getgenv().noclip = false
          V:SendKeyEvent(true, "Space", false, game)
          task.wait()
          V:SendKeyEvent(false, "Space", false, game)
          task.wait(0.1)
          if b:FindFirstChild("EffectsSY") then
            b.EffectsSY:Destroy()
          end
          M.Jump = true
          task.wait(0.1)
          b.CFrame = b.CFrame * CFrame.new(0, 10, 0)
          return
        end
      end
      if not (b:FindFirstChild("FloatForce")) then
        B.EnsureFloatForce(b)
      end
      local V, R, j, N = (y.Position - b.Position).Magnitude, false, false, workspace:FindFirstChild("_WorldOrigin")
      local p = N and (N:FindFirstChild("Locations"))
      N = p and (p:FindFirstChild("Submerged Island"))
      if N then
        if N:IsA("BasePart") then
          p = N:FindFirstChild("Mesh")
          if p then
            if p:IsA("DataModelMesh") then
              local c = (p.Scale.X / 2) + 8
              local X, _ = (y.Position - N.Position).Magnitude <= c, (b.Position - N.Position).Magnitude <= c
              R, j = X, _
            else
            end
          else
          end
        else
        end
      else
      end
      p = (game.PlaceId == getgenv().CheckPlaceId) and (R ~= j)
      if Settings["Teleport Y"] then
        N = Settings["% Health Player"] or 40
        if (M.Health / M.MaxHealth) < (N / 100) then
          g[5][g[4]] = true
        elseif (M.Health / M.MaxHealth) > 0.8 then
          g[5][g[4]] = false
        end
      else
        g[5][g[4]] = false
      end
      N, M = (((((B.RouteConfig.Enabled and not ReadyToDodge) and not g[5][g[4]]) and not R) and not j) and not B.IsSpecialRoutePoint(b.Position)) and not B.IsSpecialRoutePoint(y.Position), (w and 8) or 50
      w = if V < M then if g[5][g[4]] then false else if ReadyToDodge then false else if p then false else if N then B.FindRouteBlocker(P, b.Position, y.Position, B.RouteConfig.EndpointAllowance, true) ~= nil else false else false
      if V < M then
        if not g[5][g[4]] then
          if ReadyToDodge then
          elseif p then
          elseif w then
          else
            TweenManager.CancelTweenOnly()
            x()
            b.CFrame = y
            return
          end
        end
      end
      if game.PlaceId ~= 122478697296975 then
        w = CFrame.new(28609.392578125, 14896.533203125, 106.4216537475586)
        if game.PlaceId == getgenv().CheckPlaceId then
          if (y.Position - w.Position).Magnitude > 3000 then
            if (w.Position - b.Position).Magnitude <= 3000 then
              B.PlayToTargetTween(b, w, 400, 8, false)
              if (w.Position - b.Position).Magnitude < 8 then
                game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
                game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "TeleportBack")
                TweenManager.CancelCurrent()
              end
              return
            end
          end
        end
        if game.PlaceId == getgenv().CheckPlaceId then
          if R then
            if not (j) then
              M = CFrame.new(-16269.4082, 23.9799957, 1371.66235, -0.999388933, 0, -0.0349550731, 0, 1, 0, 0.0349550731, 0, -0.999388933)
              B.PlayToTargetTween(b, M, 350, 8, false)
              if (M.Position - b.Position).Magnitude < 8 then
                game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer(unpack({[1] = "TravelToSubmergedIsland"}))
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "SetLastSpawnPoint", [2] = "SubmergedIsland"}))
                TweenManager.CancelCurrent()
              end
              return
            end
          end
        end
        if game.PlaceId == getgenv().CheckPlaceId then
          if R then
          elseif j then
            p = CFrame.new(11427.9189, -2156.36401, 9726.24023, -0.929097056, -7.17796156e-34, 0.369835705, -7.17796156e-34, 1, 1.37611875e-34, -0.369835705, -1.37611875e-34, -0.929097056)
            B.PlayToTargetTween(b, p, 350, 8, false)
            if (p.Position - b.Position).Magnitude < 8 then
              game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer(unpack({[1] = "GetAvailableLocations"}))
              game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer(unpack({[1] = "InitiateTeleport", [2] = "Tiki Outpost"}))
              TweenManager.CancelCurrent()
            end
            return
          end
        end
        if Settings["Use Portal Teleport"] then
          local M = r.Character:FindFirstChild("Portal-Portal") or r.Backpack:FindFirstChild("Portal-Portal")
          if (M and (M.Level.Value > 200)) and d() then
            local d, M = F[game.Workspace:GetAttribute("MAP")], pairs
            local F = d or {}
            for R, j in M(F) do
              if ((y.Position - j).Magnitude <= 3000) and (V >= 3000) then
                getgenv().noclip = true
                TweenManager.CancelTweenOnly()
                if O(R) then
                  d = tick() + 5
                  while true do
                    task.wait(0.2)
                    local F = r.Character and ((r.Character.HumanoidRootPart.Position - j).Magnitude < 500)
                    if F or (tick() > d) then
                      break
                    end
                  end
                  return
                end
              end
            end
          end
        end
        if B.HandlePortalBoundary(b, y.Position) then
          return
        end
        local d, F, O, M = s(b.Position), s(y.Position), a(y.Position), a(b.Position)
        local s = (F and (F.Name == "Celestial Domain")) and (if d then d.Name ~= "Celestial Domain" else not d)
        if s then
          local a = DetectNpcOni()
          if a then
            if not (a:FindFirstChild("HumanoidRootPart")) then
              return
            end
          else
            return
          end
          local R = a.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
          B.PlayToTargetTween(b, R, 350, 12, false)
          if (R.Position - b.Position).Magnitude < 300 then
            game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToTemple")
            CelestialDomainController:LoadMap()
            TweenManager.CancelCurrent()
            task.wait(1)
          end
          return
        end
        s = O and ((O.Name == "Celestial Domain (Interior)") or (O.Name == "Celestial Domain <Interior>"))
        if s then
          if d then
            if d.Name == "Celestial Domain" then
              game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToInterior")
              TweenManager.CancelCurrent()
              task.wait(1)
              return
            end
          end
          local a = M and ((M.Name == "Celestial Domain (Interior)") or (M.Name == "Celestial Domain <Interior>"))
          local R = if d then (d.Name ~= "Celestial Domain") and not a else not d
          if R then
            local a = DetectNpcOni()
            if a then
              if not (a:FindFirstChild("HumanoidRootPart")) then
                return
              end
            else
              return
            end
            local R = a.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
            B.PlayToTargetTween(b, R, 350, 12, false)
            if (R.Position - b.Position).Magnitude < 300 then
              game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToTemple")
              CelestialDomainController:LoadMap()
              TweenManager.CancelCurrent()
              task.wait(1)
              game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToInterior")
            end
            return
          end
        end
        if (M and ((M.Name == "Celestial Domain (Interior)") or (M.Name == "Celestial Domain <Interior>"))) and (if O then (O.Name ~= "Celestial Domain (Interior)") and (O.Name ~= "Celestial Domain <Interior>") else not O) then
          game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("Leave")
          TweenManager.CancelCurrent()
          task.wait(1)
          return
        end
        if (d and (d.Name == "Celestial Domain")) and (if F then F.Name ~= "Celestial Domain" else not F) then
          game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("Leave")
          TweenManager.CancelCurrent()
          return
        end
        M, d, O = tick(), pairs, B.EntranceSuppressedUntil
        for a, R in d(O) do
          if M >= R then
            B.EntranceSuppressedUntil[a] = nil
          end
        end
        if B.EntranceInFlight then
          return
        end
        s, F, O, d = pairs
        for a, R in s(e) do
          local j, c = (y.Position - R).Magnitude, M < (B.EntranceSuppressedUntil[a] or 0)
          if (if c then not c else (a ~= "Temple Clock") or (j <= 3000)) and ((if F then j < F else not F) or ((math.abs(j - F) <= 0.001) and (tostring(a) < tostring(O)))) then
            F, O, d = j, a, R
          else
          end
        end
        s = B.EntranceName
        local a = s and e[s]
        if a then
          if F then
            local e, R = (y.Position - a).Magnitude, M < (B.EntranceSuppressedUntil[s] or 0)
            if if R then not R else (s ~= "Temple Clock") or (e <= 3000) then
              if (e + 750) < V then
                if e <= (F + 150) then
                  O, d, F = s, a, e
                else
                end
              else
              end
            else
            end
          else
          end
        else
        end
        a = d and ((F + 750) < V)
        if a then
          if M < B.EntranceBusyUntil then
            return
          end
          B.EntranceName = O
          TweenManager.CancelTweenOnly()
          getgenv().noclip = true
          x()
          B.EntranceInFlight = true
          local a, e, M = pcall(TeleToTempleOfTime)
          x()
          F, s = false, tick() + 0.75
          if a then
            if e then
              local x = F
              repeat
                local R = r.Character
                local r, j = R and (R:FindFirstChildOfClass("Humanoid")), R and (R:FindFirstChild("HumanoidRootPart"))
                if R ~= P then
                  break
                elseif r then
                  if r.Health <= 0 then
                    break
                  end
                else
                  break
                end
                if j and ((j.Position - d).Magnitude < 500) then
                  x = true
                  break
                end
                task.wait(0.05)
              until tick() >= s
              F = x
            else
            end
          else
          end
          if M then
            if M.Parent == workspace.Map then
              M:SetAttribute("ClientBorrowed", nil)
              if not F then
                local r = game.ReplicatedStorage:FindFirstChild("MapStash")
                if r then
                  M.Parent = r
                end
              end
            end
          end
          B.EntranceInFlight = false
          B.EntranceBusyUntil = tick() + 1.5
          if (a and e) and F then
            B.EntranceFailures[O] = nil
            B.EntranceSuppressedUntil[O] = nil
          else
            M = (B.EntranceFailures[O] or 0) + 1
            B.EntranceFailures[O] = M
            if M >= 2 then
              B.EntranceFailures[O] = nil
              B.EntranceSuppressedUntil[O] = tick() + 8
            end
          end
          return
        end
        if game.PlaceId == getgenv().CheckPlaceId then
          if workspace.Map:FindFirstChild("CakeLoaf") then
            if workspace.Map.CakeLoaf:FindFirstChild("BigMirror") then
              if workspace.Map.CakeLoaf.BigMirror:FindFirstChild("Main") then
                if (Vector3.new(-1990.67, 4532.97, -14973.67) - y.Position).Magnitude <= 1000 then
                  if (Vector3.new(-1990.67, 4532.97, -14973.67) - b.Position).Magnitude > 1000 then
                    B.PlayToTargetTween(b, workspace.Map.CakeLoaf.BigMirror.Main.CFrame, 400, 8, false)
                    return
                  end
                end
              end
            end
          end
        end
      end
      if b.Position.Y < -60 then
        if b.Position.Y > -100 then
          b.CFrame = b.CFrame * CFrame.new(0, 20, 0)
        end
      end
      w = CFrame.new()
      w = if ReadyToDodge then CFrame.new(0, 200, 0) else if g[5][g[4]] then CFrame.new(0, Settings["Distance Teleport Y"] or 800, 0) else w
      p = y * w
      V = (p.Position - b.Position).Magnitude
      w = if V < 3 then if N then B.FindRouteBlocker(P, b.Position, p.Position, B.RouteConfig.EndpointAllowance, true) ~= nil else false else false
      if V < 3 then
        if not (ReadyToDodge) then
          if g[5][g[4]] then
          elseif w then
          else
            TweenManager.CancelTweenOnly()
            b.CFrame = p
            return
          end
        end
      end
      B.PlayToTargetTween(b, p, B.RouteConfig.TweenSpeed, nil, N)
    end
  end
end, [79] = select, L = function(y, y, r, B, V, g, x, d, F)
  if d <= 15 then
    local O = (128 * (F - 128)) + ((V - 128) + (16384 * y))
    return 76, g, 3 + x, r, O
  elseif d <= 16 then
    return 68, 1 + g, x, r, F
  else
    local y, V, d = B[2], B[3], B[4]
    local O, s = y + V, V <= 0
    y, V = O >= d, O <= d
    d = (s and y) or (not s and V)
    B[2] = O
    if d then
      return 79, g, x, O, F
    else
      return 105, g, x, r, F
    end
  end
end, r = function(y, r, B, V, g, x, d, F, O)
  if F <= 61 then
    if F <= 59 then
      return 141, g, V, 1, B
    elseif F <= 60 then
      return 61, g, V, d + 1, B
    else
      O[B] = x
      return 122, g, V, d, B
    end
  elseif F <= 62 then
    local O = ((B - 128) * 128) + ((x - 128) + (16384 * r))
    return 138, g, V, d + 3, O
  elseif F <= 63 then
    local r = 128 * (B - 128)
    return 156, (x - 128) + ((g * 16384) + r), V + 3, d, B
  else
    local r = y[96](g, d)
    return ((128 <= r) and 125) or 119, g, V, d, r
  end
end, [2852] = function(y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      local y = 0
      while true do
        if y <= 0 then
          r[5][r[4]] = true
          B[5][B[4]] = (B[5][B[4]] - (B[5][B[4]] % 2)) + 1
          V[5][V[4]], y = ((279573 * V[5][V[4]]) + 119554797) % 268435456, 1
        else
          return
        end
      end
    end
  end
end, [110] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function(y, B)
      local V = ((((r.Character and r.Character:FindFirstChild("HumanoidRootPart")) and y) and y:FindFirstChild("HumanoidRootPart")) and (y.Humanoid.Health > 0)) and ((r.Character.HumanoidRootPart.Position - y.HumanoidRootPart.Position).Magnitude < (B or 70))
      if V then
        if getgenv().SmartMob ~= y then
          getgenv().SmartMob = y
          getgenv().SmartHealth = y.Humanoid.Health
          getgenv().SmartTime = tick()
          B = NameWeapon("Blox Fruit", true)
          if B and ((((string.find(B.Name, "T-Rex") or string.find(B.Name, "Kitsune")) or string.find(B.Name, "Leopard")) or string.find(B.Name, "Mammoth")) or string.find(B.Name, "Dough")) then
            getgenv().YPosFruit = 7
          else
            getgenv().YPosFruit = 20
          end
        elseif y.Humanoid.Health < getgenv().SmartHealth then
          getgenv().SmartHealth = y.Humanoid.Health
          getgenv().SmartTime = tick()
        elseif (tick() - getgenv().SmartTime) > 1.5 then
          getgenv().YPosFruit = math.max(0, (getgenv().YPosFruit or 20) - 5)
          getgenv().SmartTime = tick()
        end
      end
      return V
    end
  end
end, [71] = rawset, [1733] = function(y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 0 then
        if string.find(GetQuestText(), "Defeat 50 Forest Pirate", 1, true) then
          local y = DetectMob("Forest Pirate")
          if y then
            while true do
              task.wait()
              sizepart(y)
              BringMob(y)
              UsedualFlock()
              ClickM1(y)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              local g = IsMobAlive(y)
              if if g then not Settings["Auto UP Observation V2"] else not g then
                break
              end
            end
          else
            local y = "Forest Pirate"
            if typeof(y) == "table" then
              if #r[5][r[4]] >= 13 then
                r[5][r[4]] = {}
                return
              end
              local g = DetectPartSpawnMob(DetectNameTablePart(y))
              if g then
                table.insert(r[5][r[4]], DetectNameTablePart(y))
                while true do
                  wait()
                  toTarget(g.CFrame * CFrame.new(0, 60, 0))
                  local r, x = g.Position, B.Character.HumanoidRootPart
                  if (((r - x.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Auto UP Observation V2"] then
                    break
                  end
                end
                wait(1)
              end
            else
              local r = DetectPartSpawnMob(y, true)
              if r then
                Instance.new("IntValue", r).Name = "Ignored"
                while true do
                  wait()
                  toTarget(r.CFrame * CFrame.new(0, 60, 0))
                  local g, x = r.Position, B.Character.HumanoidRootPart
                  if (((g - x.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Auto UP Observation V2"] then
                    break
                  end
                end
                wait(1)
              else
                DeleteIgnoredMobSpawn()
              end
            end
          end
        elseif B:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "CitizenQuest", [3] = 1}))
        else
          toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
        end
      elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 1 then
        if string.find(GetQuestText(), "Captain Elephant", 1, true) then
          local y = CheckNameBoss("Captain Elephant")
          if y then
            while true do
              wait()
              sizepart(y)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              ClickM1(y)
              equiptool(NameWeapon(Settings["Select Weapon"]))
              local r = IsMobAlive(y)
              if if r then not Settings["Auto UP Observation V2"] else not r then
                break
              end
            end
          else
            V[5][V[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Captain Elephant", ShowTime = 5})
            wait(5)
          end
        elseif B:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "CitizenQuest", [3] = 1}))
        else
          toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
        end
      elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
        toTarget(CFrame.new(-12513.8, 336.167, -9872.91))
      elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 3 then
        local y, r = string.gsub, game
        local g = tonumber((y(r.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Status"), "%D", "")))
        if g >= 5000 then
          game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
          r = (B.Data.Beli.Value >= 5000000) and ((DetectItemPlr("Pineapple") and DetectItemPlr("Apple")) and DetectItemPlr("Banana"))
          if r or DetectItemPlr("Fruit Bowl") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
          else
            local r, g = {"PineappleSpawner", "BananaSpawner", "AppleSpawner"}, pairs
            for x, x in g(r) do
              if game:GetService("Workspace"):FindFirstChild(x) then
                if game:GetService("Workspace"):FindFirstChild(x):FindFirstChildOfClass("Tool") then
                  firetouchinterest(B.Character.HumanoidRootPart, game:GetService("Workspace"):FindFirstChild(x):FindFirstChildOfClass("Tool").Handle, 0)
                else
                  V[5][V[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Wating Fruit", ShowTime = 5})
                  wait(3)
                end
              end
            end
          end
        else
          local r, B, V = next, game.workspace.Enemies:GetChildren()
          y = nil
          for g, g in r, B, V do
            y = if g:IsA("Model") then if g.Name == "Marine Commodore" then if g:FindFirstChild("HumanoidRootPart") then if g.Humanoid.Health > 0 then g else y else y else y else y
          end
          if game:GetService("Lighting").Blur.Enabled then
            if y then
              while true do
                task.wait()
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                V = Settings["Auto UP Observation V2"]
                if if V then not game:GetService("Lighting").Blur.Enabled else not V then
                  break
                end
              end
            else
              GetPart = DetectPartSpawnMob("Marine Commodore")
              toTarget(GetPart.CFrame * CFrame.new(0, 60, 0))
            end
          else
            if y then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 0, 50))
            end
            B, r = game, game
            B:GetService("VirtualInputManager"):SendKeyEvent(true, "E", false, r)
            local y, r = game, game
            y:GetService("VirtualInputManager"):SendKeyEvent(false, "E", false, r)
            wait(2)
          end
        end
      end
    end
  end
end, ly = function(y, r, B, V, g, x, d)
  if g <= 111 then
    if g <= 110 then
      local F = y[96](d, B + 3)
      local y, d, O, s = r - 128, 128 * (V - 128), (x - 128) * 2097152, 16384 * (F % 128)
      local a = ((F - (F % 128)) * 2097152) + ((O + y) + (d + s))
      return 123, 4 + B, a
    else
      return ((V < 9) and 44) or 54, B, r
    end
  elseif g <= 112 then
    return ((77 < V) and 57) or 120, B, r
  elseif g <= 113 then
    return ((V > 9) and 153) or 111, B, r
  else
    local y, g, d = (V - 128) * 128, x - 128, r * 16384
    local r, V = (g + y) + d, B + 3
    return 65, B, r
  end
end, [4] = function(y, y, y, y, y, y, y)
  return function()
    return function(y, r)
      for B, B in pairs(y:GetChildren()) do
        if string.match(B.Name, r) then
          return B
        end
      end
      return nil
    end
  end
end, j = function(y, r, B, V, g, x, d, F, O)
  if d <= 132 then
    local s, a = y[78](F), 1 + 0
    return 17, {nil, 1 - a, a, F + 0, V}, x, s, r
  elseif d <= 133 then
    local d = y[96](g, x)
    return ((d >= 128) and 72) or 70, V, x, F, d
  else
    local d = y[96](g, 3 + x)
    local y, g, s, a, e = r - 128, (O - 128) * 128, (B - 128) * 2097152, 16384 * (d % 128), d % 128
    local r = 2097152 * (d - e)
    e = (s + (y + g)) + (a + r)
    return 104, V, 4 + x, F, e
  end
end, [8074] = function(y, r, B, V, g, x, d, F, O, s, a, e, e, e, w, P, b)
  local b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L = y[78], y.H1, y[109], y[85], y[20], y[39], y[94], y[73], y[96], y[88], y[63], y[84], y[90], y.b1, y[60], y[91]
  return function(z, f)
    local f, G, T, E, I, k, t, l, S, U, h, Q, H, v, Y, o = b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L
    return function(...)
      local b, M, R, j, N
      local p, c, X, _, n, A, Z = s[1]
      local s = f(g)
      local g, q, J, m, L, C
      if a == 72 then
        C = O
        while true do
          local D = d[C]
          if D >= 33 then
            if D >= 49 then
              if D < 57 then
                if D >= 53 then
                  if D >= 55 then
                    if D ~= 56 then
                      s[e[C]], s[x[C]] = s[B[C]]()
                    else
                      G[V[C]] = s[e[C]]
                    end
                  else
                    if D == 54 then
                      if L then
                        for K in T, L, nil do
                          local u = L[K]
                          if u then
                            u[5] = u
                            u[6] = s[K]
                            u[4] = 6
                            L[K] = nil
                          end
                        end
                      end
                      if b then
                        for K, u in T, b, nil do
                          local W = u[6]
                          if b then
                            u = b[K]
                            if u then
                              local y1 = f(W)
                              E(s, K, (K + W) - 1, 1, y1)
                              u[5] = y1
                              u[4] = 1
                              b[K] = nil
                            end
                          end
                        end
                      end
                      return
                    else
                      R, _, J = x[C], B[C], e[C]
                      X = s[R]
                      E(s, R + 1, R + _, J + 1, X)
                    end
                  end
                else
                  if D < 51 then
                    if D ~= 50 then
                      s[x[C]] = not s[e[C]]
                    else
                      R = x[C]
                      _, J, X = s[R], s[R + 1], s[R + 2]
                      s[R] = _(J, X)
                    end
                  else
                    if D == 52 then
                      _, R = (t(x[C], (k(t(p, (k(I(p, 29), 7))), 536870911)))), B[C] + 1
                      for K = 1, e[C], 1 do
                        _ = k(t(_, (l(_, 13))), 536870911)
                        _ = t(_, (I(_, 13)))
                        _ = k(t(_, (l(_, 14))), 536870911)
                        B[R] = t(B[R], (k(I(_, 0), 127)))
                        x[R] = t(x[R], (k(I(_, 7), 127)))
                        e[R] = t(e[R], (k(I(_, 14), 127)))
                        d[R] = t(d[R], (k(I(_, 21), 127)))
                        R = R + 1
                      end
                      d[C] = 20
                    else
                      Z, n, q, g = A[6], A[9], A[8], A[5]
                      A = A[7]
                    end
                  end
                end
              else
                if D >= 61 then
                  if D < 63 then
                    if D ~= 62 then
                      R = z[e[C]]
                      R[5][R[4]] = s[x[C]]
                    else
                      s[e[C]] = G[V[C]][P[C]]
                    end
                  else
                    if D >= 64 then
                      if D ~= 65 then
                        s[B[C]] = s[e[C]]
                      else
                        local K, u = F[C]
                        if K then
                          local W = #K / 3
                          if W > 0 then
                            u = {}
                            local y1, r1 = L, b
                            for B1 = 1, W, 1 do
                              local W = (B1 - 1) * 3
                              local V1, g1 = K[W + 3], K[W + 2]
                              if V1 == 3 then
                                y1 = y1 or {}
                                local x1 = y1[g1]
                                if x1 then
                                else
                                  x1 = {[4] = g1, [5] = s}
                                  y1[g1] = x1
                                end
                                u[B1] = x1
                              else
                                if V1 == 2 then
                                  u[B1] = s[g1]
                                else
                                  if V1 == 1 then
                                    u[B1] = z[g1]
                                  else
                                    if V1 == 0 then
                                      r1 = r1 or {}
                                      local V1 = r1[g1]
                                      if V1 then
                                      else
                                        V1 = {[6] = K[W + 1], [5] = s, [4] = g1}
                                        r1[g1] = V1
                                      end
                                      u[B1] = V1
                                    else
                                    end
                                  end
                                end
                              end
                            end
                            L, b = y1, r1
                          else
                          end
                        else
                        end
                        s[B[C]] = V[C](u)
                        R = u
                      end
                    else
                      local K, u, W = B[C], t(x[C], (k(t(p, (k(I(p, 29), 7))), 536870911))), w[5]
                      local y1 = t(W[K], 504006457)
                      W[K] = y1
                      K, W = w[4], y1 + 1
                      y1 = S(K, W)
                      local r1, B1
                      if y1 < 128 then
                        r1, B1 = y1, W + 1
                      else
                        local V1 = S(K, W + 1)
                        if V1 < 128 then
                          r1, B1 = (y1 - 128) + (V1 * 128), W + 2
                        else
                          local g1 = S(K, W + 2)
                          if g1 < 128 then
                            r1, B1 = (((y1 - 128) * 128) + (V1 - 128)) + (g1 * 16384), W + 3
                          else
                            local x1 = S(K, W + 3)
                            r1, B1 = ((((y1 - 128) + ((V1 - 128) * 128)) + ((g1 - 128) * 2097152)) + ((x1 % 128) * 16384)) + ((x1 - (x1 % 128)) * 2097152), W + 4
                          end
                        end
                      end
                      y1, W = u * 16843009, B1 + r1
                      local V1 = W - (r1 % 4)
                      for r1 = B1, V1 - 1, 4 do
                        U(K, r1, (t(h(K, r1), y1)))
                      end
                      for y1 = V1, W - 1, 1 do
                        Q(K, y1, (t(S(K, y1), u)))
                      end
                      B[C] = 72
                      x[C] = 120
                      e[C] = 77
                      d[C] = 20
                    end
                  end
                else
                  if D < 59 then
                    if D == 58 then
                      C = if s[x[C]] ~= e[C] then B[C] else C
                    else
                      s[x[C]] = s[B[C]][F[C]]
                    end
                  else
                    if D ~= 60 then
                      p = s[e[C]]
                    else
                      A, R, _ = {[6] = Z, [8] = q, [7] = A, [5] = g, [9] = n}, B[C], H(v)
                      _(y, s[R], s[R + 1], s[R + 2])
                      g = x[C]
                      C, Z = e[C], _
                    end
                  end
                end
              end
            else
              if D < 41 then
                if D >= 37 then
                  if D >= 39 then
                    if D ~= 40 then
                      s[B[C]] = G[V[C]]
                    else
                      s[e[C]] = Y(s[B[C]](s[x[C]]))
                    end
                  else
                    if D ~= 38 then
                      R, _, J, X = t(p, k(I(p, 14), 262143), (k(I(p, 28), 15))), x[C], e[C], B[C]
                      N = ((J < 2097152) and 7) or 14
                      j, c = k(J, l(1, N) - 1), I(J, N)
                      d[C] = t(c, 115, (k(I(R, 21), 127)))
                      e[C] = t(j, 95, (k(I(R, 14), 127)))
                      x[C] = t(_, 110, (k(I(R, 7), 127)))
                      B[C] = t(X, 83, (k(R, 127)))
                      C = C - 1
                    else
                      R, _ = {...}, x[C]
                      E(R, 1, B[C], _, s)
                    end
                  end
                else
                  if D >= 35 then
                    if D == 36 then
                      s[B[C]] = s[x[C]] == F[C]
                    else
                      if L then
                        for K in T, L, nil do
                          local u = L[K]
                          if u then
                            u[5] = u
                            u[6] = s[K]
                            u[4] = 6
                            L[K] = nil
                          end
                        end
                      end
                      if b then
                        for K, u in T, b, nil do
                          local W = u[6]
                          if b then
                            u = b[K]
                            if u then
                              local y1 = f(W)
                              E(s, K, (K + W) - 1, 1, y1)
                              u[5] = y1
                              u[4] = 1
                              b[K] = nil
                            end
                          end
                        end
                      end
                      return F[C]
                    end
                  else
                    if D == 34 then
                      C = if e[C] < s[x[C]] then C else B[C]
                    else
                      G[F[C]] = V[C]
                    end
                  end
                end
              else
                if D < 45 then
                  if D >= 43 then
                    if D ~= 44 then
                      s[B[C]] = z[x[C]][F[C]]
                    else
                      C = if s[e[C]] < x[C] then C else B[C]
                    end
                  else
                    if D == 42 then
                      s[x[C]] = s[B[C]](F[C])
                    else
                      s[e[C]] = s[x[C]] * P[C]
                    end
                  end
                else
                  if D < 47 then
                    if D == 46 then
                      R, _, J, X = B[C], t(p, k(I(p, 14), 262143), (k(I(p, 28), 15))), x[C], e[C]
                      N = ((J < 16384) and 7) or (((J < 2097152) and 14) or 21)
                      j, c = I(J, N), k(J, l(1, N) - 1)
                      B[C] = t(R, 104, (k(_, 127)))
                      d[C] = t(j, 66, (k(I(_, 21), 127)))
                      x[C] = t(c, 52, (k(I(_, 7), 127)))
                      e[C] = t(X, 82, (k(I(_, 14), 127)))
                      C = C - 1
                    else
                      s[B[C]] = s[x[C]] ~= s[e[C]]
                    end
                  else
                    if D == 48 then
                      R = B[C]
                      s[R], s[R + 1] = V[C], F[C]
                    else
                      s[e[C]] = P[C]
                    end
                  end
                end
              end
            end
          else
            if D >= 16 then
              if D < 24 then
                if D < 20 then
                  if D >= 18 then
                    if D == 19 then
                      s[e[C]] = Y(s[x[C]]())
                    else
                      s[e[C]] = s[B[C]] == x[C]
                    end
                  else
                    if D == 17 then
                      C = if s[e[C]] ~= V[C] then B[C] else C
                    else
                      R, _, J = x[C], B[C], e[C]
                      X, N, j = (R + J) - 1, R + _, Y(s[R](o(s, R + 1, R + _)))
                      E(j, 1, J, R, s)
                    end
                  end
                else
                  if D >= 22 then
                    if D ~= 23 then
                      s[B[C]](F[C])
                    else
                      R = z[e[C]]
                      s[x[C]] = R[5][R[4]]
                    end
                  else
                    if D == 21 then
                      s[e[C]] = z[x[C]]
                    end
                  end
                end
              else
                if D < 28 then
                  if D < 26 then
                    if D == 25 then
                      C = e[C]
                    else
                      s[e[C]] = s[x[C]] ~= B[C]
                    end
                  else
                    if D ~= 27 then
                      C = if e[C] <= s[x[C]] then C else B[C]
                    else
                      R, _, J = e[C], B[C], x[C]
                      X, N = (R + J) - 1, R + _
                      j = s[N]
                      c = j.n
                      M = (_ + c) - 1
                      j.n = M
                      E(j, 1, c, _, j)
                      E(s, R + 1, N - 1, 1, j)
                      m = Y(s[R](o(j, 1, j.n)))
                      E(m, 1, J, R, s)
                    end
                  end
                else
                  if D >= 30 then
                    if D < 31 then
                      C = if s[B[C]] then x[C] else e[C]
                    else
                      if D == 32 then
                        s[x[C]] = B[C]
                      else
                        s[B[C]] = G[V[C]][s[e[C]]]
                      end
                    end
                  else
                    if D ~= 29 then
                      R, _ = x[C], s[e[C]]
                      s[R + 1] = _
                      s[R] = _[P[C]]
                    else
                      C = if s[B[C]] <= s[e[C]] then C else x[C]
                    end
                  end
                end
              end
            else
              if D >= 8 then
                if D < 12 then
                  if D < 10 then
                    if D ~= 9 then
                      s[B[C]] = s[e[C]] == s[x[C]]
                    else
                      s[x[C]] = {}
                    end
                  else
                    if D ~= 11 then
                      s[B[C]] = s[e[C]]()
                    else
                      R = e[C]
                      local K, u, W = Z()
                      if K then
                        s[R] = u
                        s[R + 1] = W
                        C = B[C]
                      else
                        C = x[C]
                      end
                      _, J, X = K, u, W
                    end
                  end
                else
                  if D < 14 then
                    if D == 13 then
                      R = B[C]
                      s[R], s[R + 1] = s[e[C]], s[x[C]]
                    else
                      _, R = B[C], x[C] + 1
                      for K = 1, e[C], 1 do
                        _ = k(t(_, (l(_, 13))), 536870911)
                        _ = t(_, (I(_, 13)))
                        _ = k(t(_, (l(_, 14))), 536870911)
                        B[R] = t(B[R], (k(I(_, 0), 127)))
                        x[R] = t(x[R], (k(I(_, 7), 127)))
                        e[R] = t(e[R], (k(I(_, 14), 127)))
                        d[R] = t(d[R], (k(I(_, 21), 127)))
                        R = R + 1
                      end
                      d[C] = 20
                    end
                  else
                    if D ~= 15 then
                      s[e[C]] = #s[B[C]]
                    else
                      local K, u, W = B[C], x[C], w[5]
                      local y1 = t(W[K], 504006457)
                      W[K] = y1
                      K, W = w[4], y1 + 1
                      y1 = S(K, W)
                      local r1, B1
                      if y1 < 128 then
                        r1, B1 = y1, W + 1
                      else
                        local V1 = S(K, W + 1)
                        if V1 < 128 then
                          r1, B1 = (y1 - 128) + (V1 * 128), W + 2
                        else
                          local g1 = S(K, W + 2)
                          if g1 < 128 then
                            r1, B1 = (((y1 - 128) * 128) + (V1 - 128)) + (g1 * 16384), W + 3
                          else
                            local x1 = S(K, W + 3)
                            r1, B1 = ((((y1 - 128) + ((V1 - 128) * 128)) + ((g1 - 128) * 2097152)) + ((x1 % 128) * 16384)) + ((x1 - (x1 % 128)) * 2097152), W + 4
                          end
                        end
                      end
                      W, y1 = u * 16843009, B1 + r1
                      local V1 = y1 - (r1 % 4)
                      for r1 = B1, V1 - 1, 4 do
                        U(K, r1, (t(h(K, r1), W)))
                      end
                      for W = V1, y1 - 1, 1 do
                        Q(K, W, (t(S(K, W), u)))
                      end
                      B[C] = 114
                      x[C] = 73
                      e[C] = 143
                      d[C] = 20
                    end
                  end
                end
              else
                if D < 4 then
                  if D >= 2 then
                    if D == 3 then
                      C = if s[e[C]] ~= s[x[C]] then B[C] else C
                    else
                      s[x[C]] = s[B[C]] - s[e[C]]
                    end
                  else
                    if D ~= 1 then
                      s[e[C]] = s[B[C]] < s[x[C]]
                    else
                      s[x[C]](s[e[C]], s[B[C]])
                    end
                  end
                else
                  if D >= 6 then
                    if D == 7 then
                      C = if s[e[C]] then x[C] else B[C]
                    else
                      s[e[C]] = s[B[C]](s[x[C]])
                    end
                  else
                    if D ~= 5 then
                      s[e[C]] = p
                    else
                      s[e[C]](s[B[C]], V[C])
                    end
                  end
                end
              end
            end
          end
          C = C + 1
        end
      else
        C = O
      end
      if a == 108 then
        while true do
          local V = x[C]
          if V >= 29 then
            if V < 44 then
              if V < 36 then
                if V < 32 then
                  if V >= 30 then
                    if V == 31 then
                      R = e[C]
                      s[R], s[R + 1] = P[C], d[C]
                    else
                      s[e[C]] = {}
                    end
                  else
                    s[B[C]] = r[C] .. s[e[C]]
                  end
                else
                  if V >= 34 then
                    if V == 35 then
                      R, _ = {...}, B[C]
                      E(R, 1, e[C], _, s)
                    else
                      C = if s[B[C]] then e[C] else d[C]
                    end
                  else
                    if V ~= 33 then
                      _, R = (t(d[C], (k(t(p, (k(I(p, 29), 7))), 536870911)))), B[C] + 1
                      for O = 1, e[C], 1 do
                        _ = k(t(_, (l(_, 13))), 536870911)
                        _ = t(_, (I(_, 13)))
                        _ = k(t(_, (l(_, 14))), 536870911)
                        B[R] = t(B[R], (k(I(_, 0), 127)))
                        d[R] = t(d[R], (k(I(_, 7), 127)))
                        e[R] = t(e[R], (k(I(_, 14), 127)))
                        x[R] = t(x[R], (k(I(_, 21), 127)))
                        R = R + 1
                      end
                      x[C] = 54
                    else
                      s[e[C]] = G[P[C]][r[C]]
                    end
                  end
                end
              else
                if V >= 40 then
                  if V < 42 then
                    if V ~= 41 then
                      s[e[C]] = Y(s[B[C]](r[C]))
                    else
                      s[d[C]] = s[e[C]] .. s[B[C]]
                    end
                  else
                    if V ~= 43 then
                      C = if B[C] <= s[e[C]] then C else d[C]
                    else
                      _, R = e[C], B[C] + 1
                      for O = 1, d[C], 1 do
                        _ = k(t(_, (l(_, 13))), 536870911)
                        _ = t(_, (I(_, 13)))
                        _ = k(t(_, (l(_, 14))), 536870911)
                        B[R] = t(B[R], (k(I(_, 0), 127)))
                        d[R] = t(d[R], (k(I(_, 7), 127)))
                        e[R] = t(e[R], (k(I(_, 14), 127)))
                        x[R] = t(x[R], (k(I(_, 21), 127)))
                        R = R + 1
                      end
                      x[C] = 54
                    end
                  end
                else
                  if V >= 38 then
                    if V == 39 then
                      s[d[C]](s[B[C]], F[C])
                    else
                      s[B[C]](s[d[C]], s[e[C]])
                    end
                  elseif V ~= 37 then
                    s[e[C]] = s[B[C]](s[d[C]])
                  else
                    s[B[C]] = s[d[C]] - e[C]
                  end
                end
              end
            else
              if V >= 51 then
                if V >= 55 then
                  if V >= 57 then
                    if V ~= 58 then
                      s[e[C]] = z[d[C]][P[C]]
                    else
                      s[B[C]] = F[C]
                    end
                  else
                    if V ~= 56 then
                      p = s[e[C]]
                    else
                      R = B[C]
                      s[R], s[R + 1] = s[e[C]], s[d[C]]
                    end
                  end
                else
                  if V >= 53 then
                    if not (V == 54) then
                      s[B[C]][r[C]] = F[C]
                    end
                  elseif V == 52 then
                    s[d[C]](P[C])
                  else
                    local O, a, D = B[C], t(d[C], (k(t(p, (k(I(p, 29), 7))), 536870911))), w[5]
                    local K = t(D[O], 504006457)
                    D[O] = K
                    D, O = w[4], K + 1
                    K = S(D, O)
                    local u, W
                    if K < 128 then
                      u, W = K, O + 1
                    else
                      local y1 = S(D, O + 1)
                      if y1 < 128 then
                        u, W = (K - 128) + (y1 * 128), O + 2
                      else
                        local r1 = S(D, O + 2)
                        if r1 < 128 then
                          u, W = (((K - 128) * 128) + (y1 - 128)) + (r1 * 16384), O + 3
                        else
                          local B1 = S(D, O + 3)
                          u, W = ((((K - 128) + ((y1 - 128) * 128)) + ((r1 - 128) * 2097152)) + ((B1 % 128) * 16384)) + ((B1 - (B1 % 128)) * 2097152), O + 4
                        end
                      end
                    end
                    K, O = a * 16843009, W + u
                    local y1 = O - (u % 4)
                    for u = W, y1 - 1, 4 do
                      U(D, u, (t(h(D, u), K)))
                    end
                    for K = y1, O - 1, 1 do
                      Q(D, K, (t(S(D, K), a)))
                    end
                    B[C] = 168
                    d[C] = 35
                    e[C] = 53
                    x[C] = 54
                  end
                end
              else
                if V >= 47 then
                  if V < 49 then
                    local O
                    if V == 48 then
                      O = nil
                      local a = r[C]
                      if a then
                        local D = #a / 3
                        if D > 0 then
                          O = {}
                          local K, u = L, b
                          for W = 1, D, 1 do
                            local D = (W - 1) * 3
                            local y1, r1 = a[D + 3], a[D + 2]
                            if y1 == 3 then
                              K = K or {}
                              local B1 = K[r1]
                              if B1 then
                              else
                                B1 = {[4] = r1, [5] = s}
                                K[r1] = B1
                              end
                              O[W] = B1
                            else
                              if y1 == 2 then
                                O[W] = s[r1]
                              else
                                if y1 == 1 then
                                  O[W] = z[r1]
                                else
                                  if y1 == 0 then
                                    u = u or {}
                                    local y1 = u[r1]
                                    if y1 then
                                    else
                                      y1 = {[6] = a[D + 1], [5] = s, [4] = r1}
                                      u[r1] = y1
                                    end
                                    O[W] = y1
                                  else
                                  end
                                end
                              end
                            end
                          end
                          L, b = K, u
                        else
                        end
                      else
                      end
                      s[B[C]] = F[C](O)
                    else
                      if L then
                        for a in T, L, nil do
                          local D = L[a]
                          if D then
                            D[5] = D
                            D[6] = s[a]
                            D[4] = 6
                            L[a] = nil
                          end
                        end
                      end
                      if b then
                        for a, D in T, b, nil do
                          local K = D[6]
                          if b then
                            D = b[a]
                            if D then
                              local u, W = a + K, f(K)
                              E(s, a, u - 1, 1, W)
                              D[5] = W
                              D[4] = 1
                              b[a] = nil
                            end
                          end
                        end
                      end
                      return s[d[C]]
                    end
                    R = O
                  else
                    if V ~= 50 then
                      s[d[C]](s[B[C]], o(s[e[C]], 1, s[e[C]].n))
                    else
                      s[e[C]] = s[B[C]]
                    end
                  end
                else
                  if V >= 45 then
                    if V ~= 46 then
                      R = d[C]
                      s[R], s[R + 1] = P[C], F[C]
                    else
                      s[d[C]][P[C]] = s[e[C]]
                    end
                  else
                    C = if s[B[C]] ~= s[e[C]] then d[C] else C
                  end
                end
              end
            end
          else
            if V >= 14 then
              if V < 21 then
                if V < 17 then
                  if V >= 15 then
                    if V ~= 16 then
                      if L then
                        for O in T, L, nil do
                          local a = L[O]
                          if a then
                            a[5] = a
                            a[6] = s[O]
                            a[4] = 6
                            L[O] = nil
                          end
                        end
                      end
                      if b then
                        for O, a in T, b, nil do
                          local P = a[6]
                          if b then
                            a = b[O]
                            if a then
                              local D = f(P)
                              E(s, O, (O + P) - 1, 1, D)
                              a[5] = D
                              a[4] = 1
                              b[O] = nil
                            end
                          end
                        end
                      end
                      return s[B[C]](s[d[C]])
                    else
                      s[B[C]](o(s[d[C]], 1, s[d[C]].n))
                    end
                  else
                    R, _, J = B[C], d[C], e[C]
                    X, N = (R + J) - 1, R + _
                    j = s[N]
                    c = j.n
                    M = (_ + c) - 1
                    j.n = M
                    E(j, 1, c, _, j)
                    E(s, R + 1, N - 1, 1, j)
                    m = Y(s[R](o(j, 1, j.n)))
                    E(m, 1, J, R, s)
                  end
                else
                  if V < 19 then
                    if V ~= 18 then
                      s[d[C]](s[e[C]])
                    else
                      s[d[C]] = not s[B[C]]
                    end
                  else
                    if V ~= 20 then
                      R, _, J = d[C], e[C], B[C]
                      X = s[R]
                      E(s, R + 1, R + _, J + 1, X)
                    else
                      s[d[C]] = s[B[C]](F[C])
                    end
                  end
                end
              else
                if V < 25 then
                  if V >= 23 then
                    if V ~= 24 then
                      local O, a, P = e[C], B[C], w[5]
                      local M = t(P[O], 504006457)
                      P[O] = M
                      O, P = w[4], M + 1
                      M = S(O, P)
                      local w, m
                      if M < 128 then
                        w, m = M, P + 1
                      else
                        local D = S(O, P + 1)
                        if D < 128 then
                          w, m = (M - 128) + (D * 128), P + 2
                        else
                          local K = S(O, P + 2)
                          if K < 128 then
                            w, m = (((M - 128) * 128) + (D - 128)) + (K * 16384), P + 3
                          else
                            local u = S(O, P + 3)
                            w, m = ((((M - 128) + ((D - 128) * 128)) + ((K - 128) * 2097152)) + ((u % 128) * 16384)) + ((u - (u % 128)) * 2097152), P + 4
                          end
                        end
                      end
                      P, M = a * 16843009, m + w
                      local D = M - (w % 4)
                      for w = m, D - 1, 4 do
                        U(O, w, (t(h(O, w), P)))
                      end
                      for w = D, M - 1, 1 do
                        Q(O, w, (t(S(O, w), a)))
                      end
                      e[C] = 218
                      B[C] = 184
                      d[C] = 75
                      x[C] = 54
                    else
                      R = d[C]
                      s[R], s[R + 1] = e[C], B[C]
                    end
                  else
                    if V == 22 then
                      R = B[C]
                      local O, a, w = Z()
                      if O then
                        s[R] = a
                        s[R + 1] = w
                        C = d[C]
                      else
                        C = e[C]
                      end
                      _, J, X = O, a, w
                    else
                      s[B[C]] = z[d[C]]
                    end
                  end
                else
                  if V < 27 then
                    if V == 26 then
                      A, R, _ = {[6] = Z, [8] = q, [7] = A, [5] = g, [9] = n}, e[C], H(v)
                      _(y, s[R], s[R + 1], s[R + 2])
                      g = B[C]
                      C, Z = d[C], _
                    else
                      R = B[C]
                      _, J, X = s[R], s[R + 1], s[R + 2]
                      s[R] = _(J, X)
                    end
                  else
                    if V == 28 then
                      s[e[C]] = s[B[C]][s[d[C]]]
                    else
                      s[B[C]] = G[F[C]]
                    end
                  end
                end
              end
            else
              if V >= 7 then
                if V >= 10 then
                  if V >= 12 then
                    if V == 13 then
                      s[e[C]] = s[B[C]] .. r[C]
                    else
                      s[d[C]] = Y(s[e[C]](s[B[C]]))
                    end
                  elseif V ~= 11 then
                    s[d[C]] = e[C]
                  elseif L then
                    local y = d[C]
                    local r = L[y]
                    if r then
                      r[5] = r
                      r[6] = s[y]
                      r[4] = 6
                      L[y] = nil
                    end
                  end
                else
                  if V >= 8 then
                    if V == 9 then
                      R, _ = B[C], s[d[C]]
                      s[R + 1] = _
                      s[R] = _[F[C]]
                    else
                      R = z[d[C]]
                      s[B[C]] = R[5][R[4]]
                    end
                  else
                    C = d[C]
                  end
                end
              else
                if V >= 3 then
                  if V < 5 then
                    if V ~= 4 then
                      C = if s[B[C]] ~= F[C] then d[C] else C
                    else
                      if L then
                        for y in T, L, nil do
                          local r = L[y]
                          if r then
                            r[5] = r
                            r[6] = s[y]
                            r[4] = 6
                            L[y] = nil
                          end
                        end
                      end
                      if b then
                        for y, r in T, b, nil do
                          local g = r[6]
                          if b then
                            r = b[y]
                            if r then
                              local O = f(g)
                              E(s, y, (y + g) - 1, 1, O)
                              r[5] = O
                              r[4] = 1
                              b[y] = nil
                            end
                          end
                        end
                      end
                      return
                    end
                  else
                    if V ~= 6 then
                      s[B[C]] = s[d[C]][F[C]]
                    else
                      s[d[C]] = s[B[C]] - s[e[C]]
                    end
                  end
                else
                  if V >= 1 then
                    if V ~= 2 then
                      R, _, J = B[C], d[C], e[C]
                      X, N, j = (R + J) - 1, R + _, Y(s[R](o(s, R + 1, R + _)))
                      E(j, 1, J, R, s)
                    else
                      R, _, J, X = d[C], e[C], B[C], t(p, k(I(p, 14), 262143), (k(I(p, 28), 15)))
                      N = ((_ < 16384) and 7) or (((_ < 2097152) and 14) or 21)
                      j, c = k(_, l(1, N) - 1), I(_, N)
                      d[C] = t(R, 37, (k(I(X, 7), 127)))
                      B[C] = t(J, 26, (k(X, 127)))
                      e[C] = t(j, 25, (k(I(X, 14), 127)))
                      x[C] = t(c, 109, (k(I(X, 21), 127)))
                      C = C - 1
                    end
                  else
                    s[e[C]] = s[d[C]]()
                  end
                end
              end
            end
          end
          C = C + 1
        end
      end
    end
  end
end, [12551] = function(y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      local y = DetectIsland()
      if y then
        local B = Instance.new("IntValue", y)
        B.Name = "Ignored"
        local V = Drawing.new("Text")
        V.Visible = false
        V.Transparency = 1
        V.Text = y.Name
        V.Color = Color3.fromRGB(255, 255, 255)
        V.Size = 20
        V.Outline = true
        V.OutlineColor = Color3.fromRGB(0, 0, 0)
        V.Center = true
        V.Font = 1
        spawn(function()
          repeat
            task.wait()
            if not (pcall(function()
              local g, x = game.workspace.CurrentCamera:WorldToViewportPoint(y:GetAttribute("CFrame").Position)
              if x then
                V.Text = y.Name .. (" (" .. (math.round(r:DistanceFromCharacter(y:GetAttribute("CFrame").Position)) .. ")"))
                V.Position = Vector2.new(g.X, g.Y - 20)
                V.Visible = true
              else
                V.Visible = false
              end
            end)) then
              V.Visible = false
            end
          until (if y then not y.Parent else not y) or not Settings["ESP Island"]
          V:Remove()
          if y.Parent then
            B:Destroy()
          end
        end)
      end
    end
  end
end, [6683] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      if CheckItemInventory("Shark Anchor") then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done Shark Anchor", ShowTime = 5})
        wait(5)
        return
      end
      if not (CheckItemInventory("Monster Magnet")) then
        local y = CheckItemInventory("Shark Tooth Necklace")
        if (if y then not y else CheckCountItem("Mutant Tooth", 1)) and CheckCountItem("Shark Tooth", 5) then
          game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "ToothNecklace", [3] = 1, [4] = {}}))
        else
          local y = CheckItemInventory("Terror Jaw")
          if (((if y then not y else CheckCountItem("Mutant Tooth", 2)) and CheckCountItem("Shark Tooth", 5)) and CheckCountItem("Terror Eyes", 1)) and CheckCountItem("Fool's Gold", 10) then
            game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "TerrorJaw", [3] = 1, [4] = {}}))
          elseif CheckItemInventory("Shark Tooth Necklace") then
            if CheckItemInventory("Terror Jaw") then
              if CheckCountItem("Terror Eyes", 2) then
                if CheckCountItem("Shark Tooth", 10) then
                  if CheckCountItem("Electric Wing", 10) then
                    if CheckCountItem("Fool's Gold", 20) then
                      game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "SharkAnchor", [3] = 1, [4] = {}}))
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end, Gy = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P, b, M)
  if r <= 20 then
    if r <= 19 then
      local R = V - 128
      local V, j = (g * 128) + R, 2 + x
      return 65, a, x, B, V, w, P, F, M, O, e, b
    else
      local V, R, j = x + 1, 41, 37
      local N, p = 0, (j + (R * ((B + 242) % 256))) % 256
      return 55, V, 242, R, j, N, p, y[84], y.O1, y[96](s, V + N), y[94], b
    end
  elseif r <= 21 then
    local r = y[96](s, 2 + a)
    return ((128 > r) and 151) or 126, a, x, B, r, w, P, F, M, O, e, b
  else
    local y, r, V = d[5], d[2], d[4]
    local s, R = y + r, r <= 0
    r, y = s >= V, s <= V
    V = (R and r) or (not R and y)
    d[5] = s
    if V then
      return 7, a, x, B, g, w, P, F, M, O, e, s
    else
      return 40, a, x, B, g, w, P, F, M, O, e, b
    end
  end
end, [16245] = function(y, y, y, y, y, y)
  return function(y, y, y)
    return function()
      if not (game.Workspace.Map:FindFirstChild("FishmanTrial")) then
        return
      end
      local y = if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") else nil
      if y then
        local r, B, V = next, game:GetService("Workspace").SeaBeasts:GetChildren()
        for g, g in r, B, V do
          if string.find(g.Name, "SeaBeast") then
            if g:FindFirstChild("HumanoidRootPart") then
              if (g.HumanoidRootPart.Position - y.Position).Magnitude <= 1500 then
                if g.Health.Value > 0 then
                  return g
                end
              end
            end
          end
        end
      end
    end
  end
end, [9161] = function(y, y, y, y, y, y, y)
  return function()
    return function()
      local y = if Settings["Kill All Boss"] then CheckNameBoss(TableBoss()) else CheckNameBoss(Settings["Select Boss"])
      if y then
        while true do
          wait()
          sizepart(y)
          if Settings["Select Weapon"] == "Blox Fruit" then
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
          else
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
          end
          ClickM1(y)
          UsedualFlock()
          local r = IsMobAlive(y)
          if if r then not Settings["Kill Boss"] else not r then
            break
          end
        end
      elseif Settings["Hop Server Find Boss"] then
        HopServer()
        wait(5)
      end
    end
  end
end, [32] = function(y, y, y, y)
  return function(y, y)
    return function(y, r)
      local B, V = 1 / 0
      for g, x in ipairs((r or workspace:WaitForChild("Map")):GetDescendants()) do
        if x:IsA("BasePart") then
          if x.CanCollide then
            if (x.Position.Y + (x.Size.Y / 2)) > y.Y then
              g = (x.Position - y).Magnitude
              if g < B then
                B, V = g, x
              else
              end
            else
            end
          else
          end
        else
        end
      end
      if V then
        return Vector3.new(V.Position.X, V.Position.Y + (V.Size.Y / 2), V.Position.Z), V
      end
      return nil
    end
  end
end, sy = function(y, y, r, B, V, g, x, d)
  if r <= 1 then
    if r <= 0 then
      local F, O = 128 * (g - 128), x - 128
      local x = (y * 16384) + (O + F)
      return 19, B + 3, V, x
    else
      return 19, B + 1, V, g
    end
  elseif r <= 2 then
    local y = V - 128
    local r = (128 * d) + y
    return 11, B + 2, r, g
  else
    return 6, 1 + B, V, g
  end
end, [45] = function(y, y, y, y, y, y)
  return function(y, y)
    return function(y)
      local r, B
      for V, g in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
        if g:IsA("BasePart") then
          if g:GetAttribute("IgnoreInTracking") then
          else
            V = (g.Position - y).Magnitude
            if r then
              if V < r then
                r, B = V, g
              else
              end
            else
              r, B = V, g
            end
          end
        else
        end
      end
      return B
    end
  end
end, z = function(y, r, B, V, g, x, d, F, O, s, a, e)
  if B <= 55 then
    if B <= 54 then
      return 80, d, a, e, x, (F - 128) + (O * 128)
    else
      local w, P = (x - 128) * 128, s - 128
      local s = (w + (16384 * r)) + P
      return 51, d + 3, a, e, s, F
    end
  elseif B <= 56 then
    local r = F - 128
    local s = (128 * O) + r
    return 104, d + 2, a, e, x, s
  elseif B <= 57 then
    local r = y[96](V, d + 2)
    return ((r >= 128) and 7) or 147, d, a, r, x, F
  else
    local r = y[96](V, g + 2)
    return ((128 <= r) and 172) or 83, d, r, e, x, F
  end
end, gy = function(y, y, r, B, V, g, x, d, F, O, s)
  if g <= 141 then
    local a = 128 * (x - 128)
    local e = ((y - 128) + (16384 * d)) + a
    return 123, r, O, V + 3, s, e
  elseif g <= 142 then
    local y, g, d = r[5], r[4], r[3]
    local a, e = y + g, g <= 0
    y, g = a >= d, a <= d
    d = (e and y) or (not e and g)
    r[5] = a
    if d then
      return 58, r, O, V, a, x
    else
      return 52, r, O, V, s, x
    end
  else
    local y, g = r[3], B(F)
    x[s] = g
    return 104, y, g, V, s, x
  end
end, [60] = table.pack, [4295] = function(y, r, r, r, r)
  return function(r)
    local B = r[1]
    return function()
      local r, V, g = {}, pairs, y[60](game:GetService("Players"):GetChildren())
      for x, x in V(y:cy(g)) do
        if x.Name ~= B.Name then
          if not (table.find(r, x.Name)) then
            table.insert(r, x.Name)
          end
        end
      end
      return r
    end
  end
end, e = function(y, r, B, V, g, x, d, F, O)
  if x <= 84 then
    local s = (r - 128) + (128 * F)
    return 98, d + 2, s, g
  elseif x <= 85 then
    local x, F = (g - 128) * 128, V - 128
    local V = (16384 * B) + (x + F)
    return 74, d, 3 + r, V
  else
    local B = y[96](O, 1 + r)
    return ((128 > B) and 26) or 73, d, r, B
  end
end, [117] = function(y, y, y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    return function(y, x)
      spawn(function()
        local d = r.Character
        x = x or NameWeapon("Gun")
        local r = (d and x) and d:FindFirstChild(x)
        local F = (((typeof(y) == "CFrame") and {CFrame = y, Position = y.Position}) or ((typeof(y) == "Instance") and ((((y:IsA("BasePart") and y) or y:FindFirstChild("HumanoidRootPart")) or y:FindFirstChild("Hitbox")) or (y:IsA("Model") and y.PrimaryPart)))) or ((type(y) == "table") and (y.HumanoidRootPart or ((y.CFrame and y.Position) and y)))
        if not r or not F then
          return
        elseif require(B.CombatUtil):IsGunReloading(r) then
          return
        end
        local y = getupvalues(require(V.Controllers.CombatController).Attack)[9]
        if type(y) ~= "function" then
          return
        end
        if x == "Dragonstorm" then
          local O, s = g(y)
          V.Remotes.Validator2:FireServer(O, s)
          B.Net:FindFirstChild("RE/ShootGunEvent"):FireServer(F.Position, {F})
          task.wait(r.Cooldown.Value)
          return
        end
        local B
        for V, V in ipairs(getupvalues(y)) do
          if type(V) == "table" then
            if type(rawget(V, "getTargetInfo")) == "function" then
              B = V
              break
            end
          end
        end
        if not (B) then
          return
        end
        local V, g = B.getTargetInfo, game:GetService("UserInputService")
        B.getTargetInfo = function()
          return {Part = F}
        end
        local F = {}
        F.UserInputType = ((g.TouchEnabled and not g.MouseEnabled) and Enum.UserInputType.Touch) or Enum.UserInputType.MouseButton1
        F.Position = Vector3.new(0, 0, 0)
        if (x == "Skull Guitar") or (x == "Cannon") then
          if type(getthreadidentity) ~= "function" then
            B.getTargetInfo = V
            return
          elseif type(setthreadidentity) ~= "function" then
            B.getTargetInfo = V
            return
          end
          d, g = pcall(getthreadidentity)
          if d then
            if g == nil then
              B.getTargetInfo = V
              return
            end
          else
            B.getTargetInfo = V
            return
          end
          pcall(function()
            setthreadidentity(2)
            y(r, F)
          end)
          pcall(setthreadidentity, g)
        else
          pcall(y, r, F)
        end
        B.getTargetInfo = V
      end)
    end
  end
end, C = function(y, r, B, V, g, x, d, F, O, s)
  if B <= 81 then
    local a = y[96](r, F + 3)
    local e, w, P, b = V - 128, (O - 128) * 128, 2097152 * (s - 128), 16384 * (a % 128)
    return 66, ((e + (2097152 * (a - (a % 128)))) + (w + P)) + b, 4 + F, F, g
  elseif B <= 82 then
    local B = y[96](r, 1 + F)
    return ((128 <= B) and 12) or 159, V, O, F, B
  else
    local y, r, B = (F - 128) * 128, d - 128, x * 16384
    local x = (r + y) + B
    return 98, V, 3 + O, x, g
  end
end, [102] = bit32.lrotate, Jy = function(y, r, B, V, g, x, d, F, O, s, a, ...)
  if d <= 14 then
    if d <= 13 then
      local e = (s - 128) + (128 * r)
      return 23, g, a, O, V + 2, B, e, r, F
    else
      local e, w, P = 128 * (r - 128), x - 128, F * 16384
      local x = (w + e) + P
      return 6, g, a, O, 3 + V, B, s, x, F
    end
  elseif d <= 15 then
    local x = g[2]
    y.n = ...
    local e, w, P = y.n, y[114], {}
    local b, M = y[96](e, w), w + 1
    P[7] = 0 ~= b
    b = y[96](e, M)
    return ((b < 128) and 21) or 22, x, e, P, M, b, s, r, F
  elseif d <= 16 then
    local x = 1 + 0
    return 27, {nil, g, 0 - x, x, 255 + 0}, 41, 37, V, B, s, r, F
  else
    local x = y[96](a, 1 + V)
    return ((128 <= x) and 10) or 32, g, a, O, V, B, s, r, x
  end
end, [103] = function(y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      local y = r.Character and r.Character:FindFirstChild("HumanoidRootPart")
      if not (y) then
        return
      end
      local r, B, V, g = next, {workspace.NPCs, game:GetService("ReplicatedStorage").NPCs}, 1 / 0
      for x, x in r, B, nil do
        local r, B, d = next, x:GetChildren()
        for x, F in r, B, d do
          if F:GetAttribute("NPCLoaded") then
            if F:GetAttribute("NPCReady") then
              if F:GetAttribute("DisplayName") == "Celestial Member" then
                if F:FindFirstChild("HumanoidRootPart") then
                  x = (y.Position - F.HumanoidRootPart.Position).Magnitude
                  if x < V then
                    V, g = x, F
                  else
                  end
                else
                end
              else
              end
            else
            end
          else
          end
        end
      end
      return g, V
    end
  end
end, [96] = buffer.readu8, [88] = buffer.writeu32, [3673] = function(y, y, y, y, y)
  return function(y, r, r, r)
    local r = y[1]
    return function()
      local y, B = r:GetNearestNPC(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, 2600)[1], math.floor
      local V = (r:GetDistance(y) - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude / 10
      return (B(V))
    end
  end
end, n1 = function(y, r, B, V, g, x, d, F)
  if g <= 27 then
    local g, O, s = V[3], V[4], V[5]
    local a, e = g + O, O <= 0
    g, O = a >= s, a <= s
    s = (e and g) or (not e and O)
    V[3] = a
    if s then
      return 7, a, r
    else
      return 15, d, r
    end
  else
    local V = y[96](B, d + 3)
    local y, B, g, O, s = r - 128, 128 * (x - 128), 2097152 * (F - 128), 16384 * (V % 128), V % 128
    local r = 2097152 * (V - s)
    V = g + (((O + y) + B) + r)
    return 19, 4 + d, V
  end
end, F = function(y, r, B, V, g, x, d, F, O, s)
  if F <= 12 then
    local a = y[96](B, 2 + r)
    return ((a >= 128) and 22) or 116, d, O, s, a
  elseif F <= 13 then
    local r = y[96](B, d + 3)
    local F, a, e, w = s - 128, (x - 128) * 128, (V - 128) * 2097152, (r % 128) * 16384
    local V = (a + (e + ((r - (r % 128)) * 2097152))) + (w + F)
    return 68, d + 4, O, V, g
  else
    local r = y[96](B, 0)
    return ((r >= 128) and 9) or 59, nil, r, s, g
  end
end, [8182] = function(y, y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    return function()
      local y = 1
      while true do
        if y <= 0 then
          return
        else
          r[5][r[4]] = (r[5][r[4]] - (r[5][r[4]] % 2)) + 1
          B[5][B[4]], y = ((167649 * B[5][B[4]]) + 65161413) % 268435456, 0
        end
      end
    end
  end
end, [15] = buffer.create, [28] = coroutine.resume, [27] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0 then
        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 then
          if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0 then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
          end
        end
      end
      if (game.PlaceId == getgenv().CheckPlaceId2) and (r.Data.Level.Value >= 1500) then
        if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3 then
          if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") ~= 0 then
            if #getbackpack() >= 1 then
              toTarget(CFrame.new(-339.79840087891, 331.86065673828, 643.83178710938))
              if (Vector3.new(-339.79840087891, 331.86065673828, 643.83178710938) - r.Character.HumanoidRootPart.Position).Magnitude <= 5 then
                if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") ~= 1 then
                  local y, B, V = next, getbackpack()
                  for g, g in y, B, V do
                    r.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild(g))
                  end
                  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                end
              end
            elseif not (CheckFruitplr()) then
              if TakeFruitInventory() then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory())
              end
            end
          elseif ((game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0) and (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1)) and (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0) then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
          elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") then
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 0 then
              if (r.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.IndraIsland.Part.Position).Magnitude > 1000 then
                toTarget(cframethangdaubuoiredhead)
                if (cframethangdaubuoiredhead.p - r.Character.HumanoidRootPart.Position).Magnitude <= 5 then
                  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin")
                end
              else
                local y, B, V = next, workspace.Enemies:GetChildren()
                for g, g in y, B, V do
                  if (((g.Name == "rip_indra") and g:FindFirstChild("HumanoidRootPart")) and g:FindFirstChild("Humanoid")) and (g.Humanoid.Health > 0) then
                    if (g.HumanoidRootPart.Position - r.Character.HumanoidRootPart.Position).Magnitude > 300 then
                      toTarget(g.HumanoidRootPart.CFrame)
                    else
                      repeat
                        task.wait()
                        sizepart(g)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                          toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                          toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                        end
                        ClickM1(g)
                        UsedualFlock()
                      until not workspace.Enemies:FindFirstChild("rip_indra")
                    end
                  end
                end
              end
            end
          elseif CheckNameBoss("Don Swan") then
            local y = CheckNameBoss("Don Swan")
            repeat
              task.wait()
              sizepart(y)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              UsedualFlock()
              ClickM1(y)
            until (if y then not y.Parent else not y) or (y.Humanoid.Health == 0)
          end
        else
          AutoQuestBarito()
        end
      end
    end
  end
end, ky = function(y, r, B, V, g, x, d, F, O)
  if g <= 77 then
    local g, s, a = B[3], B[5], B[1]
    local e, w = g + s, s <= 0
    g, s = e >= a, e <= a
    a = (w and g) or (not w and s)
    B[3] = e
    if a then
      return 144, F, V, e
    else
      return 129, F, V, O
    end
  else
    y[88](y.O1, x, (y[94](y[63](d, x + F), y.D1[O], V)))
    local B, B = y.M1[O], y.O1
    local g, x = y[63](B, r), y[63](B, 4)
    if x ~= 0 then
      return 8, g, x, O
    else
      return 104, g, V, O
    end
  end
end, [82] = function(y, y, y, y)
  return function(y)
    local r = y[1]
    return function()
      local y, B, V = pairs, r.Backpack
      for g, g in y(B:GetChildren()) do
        V = if string.find(g.Name, "Chest") then g else V
      end
      y, B = pairs, r.Character
      for r, r in y(B:GetChildren()) do
        V = if string.find(r.Name, "Chest") then r else V
      end
      return V
    end
  end
end, [116] = table.concat, b1 = function(y, r, B, V)
  local g = y[37]
  g()
  for y, x in r, B, V do
    g(true, y, x)
  end
end, [80] = function(y, y, y, y, y)
  return function()
    return function(y, r)
      local B, V, g, x, d, F, O = require(game:GetService("ReplicatedStorage").Modules.CombatUtil), getgenv().getBladeHits, y.Character, {y.Character.HumanoidRootPart}, 1 / 0
      for s, a in V(g, x, r, true) do
        s = B:GetRigOfHitPart(a)
        if s then
          if B:IsVulnerable(s) then
            local r = (y.Character.HumanoidRootPart.Position - a.Position).Magnitude
            if r < d then
              d, F, O = r, s, a
            else
            end
          else
          end
        else
        end
      end
      if F then
        if O then
          return {F, O}
        end
      end
      return nil
    end
  end
end, [104] = bit32.countrz, Ry = function(y, r, B, V, g, x, d, F, O, s)
  if s <= 130 then
    if s <= 129 then
      return 104, B[2], O, d, F, g, x
    else
      local a = y[96](V, 2 + d)
      return ((128 > a) and 13) or 139, B, O, d, F, g, a
    end
  elseif s <= 131 then
    local a = y[96](r, 1 + d)
    return ((a < 128) and 32) or 11, B, O, d, F, a, x
  elseif s <= 132 then
    return 76, B, 1 + O, d, F, g, x
  else
    local r, g, x, s = 1 + d, (203 + F) % 256, 3419130827, 0
    local d, F, a = y[88], y.O1, y[63](V, r + s)
    d(F, s, (y[94](y.D1[g], a, x)))
    return 146, B, O, r, x, y.M1[g], 4
  end
end, [119] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    return function(y)
      if typeof(y) == "table" then
        if #r[5][r[4]] >= #y then
          r[5][r[4]] = {}
          return
        end
        local r = DetectPartSpawnMob(DetectNameTablePart(y))
        if r then
          toTarget(r.CFrame * CFrame.new(0, 60, 0))
          wait(0.5)
        end
      else
        wait(0.5)
        local r = DetectPartSpawnMob(y, true)
        if r then
          if ((r.Position - B.Character.HumanoidRootPart.Position).Magnitude <= 100) or DetectMob(y) then
            Instance.new("IntValue", r).Name = "Ignored"
          end
          toTarget(r.CFrame * CFrame.new(0, 60, 0))
        else
          DeleteIgnoredMobSpawn()
        end
      end
    end
  end
end, [106] = function(y, y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function(y, B)
      local V = getgenv().questpoint[y]
      if V then
      else
        CFrameQuest()
        task.wait(1.5)
        V = getgenv().questpoint[y]
        if not (V) then
          return
        end
      end
      local g, x = r.Character and r.Character:FindFirstChild("HumanoidRootPart"), r.Character and r.Character:FindFirstChildOfClass("Humanoid")
      if g then
        if not (x) then
          return
        end
      else
        return
      end
      if (V.Position - g.Position).Magnitude <= 8 then
        if x.Health > 0 then
          CommF:InvokeServer("StartQuest", y, B)
          task.wait(0.5)
        end
      else
        toTarget(V * CFrame.new(0, 4, 2), true)
      end
    end
  end
end, [35] = buffer.len, [5899] = function(y, y, y, y, y, y)
  return function(y, y)
    return function()
      if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Strength") then
        StrengthPart = game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"]
        if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
          for y, y in pairs(game.Workspace.Enemies:GetChildren()) do
            if IsMobAlive(y) then
              if (y.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
                return y
              end
            end
          end
        end
      end
    end
  end
end, [10] = Rect.new, [76] = UDim.new, [15156] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    return function()
      local y = CheckRace()
      if y == " V3" then
        r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done V3", ShowTime = 5})
        wait(5)
        return
      end
      if game.PlaceId ~= getgenv().CheckPlaceId2 then
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "TravelDressrosa"}))
        return
      end
      if y == " V1" then
        if B.Data.Beli.Value < 500000 then
          r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Beli >= 500k", ShowTime = 5})
          wait(5)
          return
        end
        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
          game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "2")
        elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
          if DetectItemPlr("Flower 1") then
            if DetectItemPlr("Flower 2") then
              if not (DetectItemPlr("Flower 3")) then
                local d = DetectMob("Swan Pirate")
                if d then
                  while true do
                    task.wait()
                    sizepart(d)
                    BringMob(d)
                    UsedualFlock()
                    ClickM1(d)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                      toTarget(d.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                      toTarget(d.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                    end
                    local F = IsMobAlive(d)
                    if if F then not Settings["Auto Upgrade Race V2-V3"] else not F then
                      break
                    end
                  end
                else
                  local d = "Swan Pirate"
                  if typeof(d) == "table" then
                    if #V[5][V[4]] >= 11 then
                      V[5][V[4]] = {}
                      return
                    end
                    local F = DetectPartSpawnMob(DetectNameTablePart(d))
                    if F then
                      table.insert(V[5][V[4]], DetectNameTablePart(d))
                      while true do
                        wait()
                        toTarget(F.CFrame * CFrame.new(0, 60, 0))
                        local V, O = F.Position, B.Character.HumanoidRootPart
                        if (((V - O.Position).Magnitude <= 100) or DetectMob(d)) or not Settings["Auto Upgrade Race V2-V3"] then
                          break
                        end
                      end
                      wait(1)
                    end
                  else
                    local V = DetectPartSpawnMob(d, true)
                    if V then
                      Instance.new("IntValue", V).Name = "Ignored"
                      while true do
                        wait()
                        toTarget(V.CFrame * CFrame.new(0, 60, 0))
                        local F, O = V.Position, B.Character.HumanoidRootPart
                        if (((F - O.Position).Magnitude <= 100) or DetectMob(d)) or not Settings["Auto Upgrade Race V2-V3"] then
                          break
                        end
                      end
                      wait(1)
                    else
                      DeleteIgnoredMobSpawn()
                    end
                  end
                end
              end
            else
              toTarget(game:GetService("Workspace").Flower2.CFrame)
            end
          else
            toTarget(game:GetService("Workspace").Flower1.CFrame)
          end
        elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
          if (CFrame.new(-2777.6001, 72.9661407, -3571.42285).Position - B.Character.HumanoidRootPart.Position).Magnitude < 8 then
            toTarget(CFrame.new(-2777.6001, 72.9661407, -3571.42285))
          else
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Alchemist", "3")
          end
        else
          AutoQuestBarito()
        end
      else
        local V = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
        if V == 0 then
          game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
          return
        elseif V == 2 then
          game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
          return
        elseif V == -1 then
          r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Beli >= 2m", ShowTime = 5})
          wait(5)
          return
        end
        V = game:GetService("Players").LocalPlayer.Data.Race.Value .. y
        if V == "Human V2" then
          local y = table.find(BlBossHuman, "Jeremy")
          local d, F = if y then not y else CheckNameBoss("Jeremy")
          if d then
            F = d
          else
            y = table.find(BlBossHuman, "Orbitus")
            F = if y then not y else CheckNameBoss("Orbitus")
          end
          d = nil
          if F then
            d = F
          else
            y = table.find(BlBossHuman, "Diamond")
            d = if y then not y else CheckNameBoss("Diamond")
          end
          if d then
            F = CheckNameBoss(d.Name)
            if F then
              repeat
                task.wait()
                sizepart(F)
                UsedualFlock()
                ClickM1(F)
                if Settings["Select Weapon"] == "Blox Fruit" then
                  toTarget(F.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                  toTarget(F.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
              until not IsMobAlive(F)
              if not (table.find(BlBossHuman, d.Name)) then
                table.insert(BlBossHuman, d.Name)
              end
            end
          else
            r[5][r[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Spawn", ShowTime = 5})
            wait(5)
          end
        elseif V == "Mink V2" then
          AutoMinkV2()
        elseif V == "Cyborg V2" then
          if not (CheckFruitplr()) then
            if TakeFruitInventory(true) then
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory(true))
            end
          end
        elseif V == "Fishman V2" then
          AutoFishV2()
        elseif V == "Skypiea V2" then
          local y = DetectPlayerAngel()
          if y then
            table.insert(g, y.Name)
            local r = tick()
            repeat
              wait()
              spawn(function()
                if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
                  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
                end
              end)
              spawn(function()
                getgenv().AimPos = CFrame.new(y.Character.HumanoidRootPart.CFrame.p, y.Character.HumanoidRootPart.Position + (y.Character.HumanoidRootPart.Velocity / 1.2))
                if B:DistanceFromCharacter(y.Character.HumanoidRootPart.Position) < 50 then
                  B.Character.HumanoidRootPart.CFrame = y.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                else
                  toTarget(y.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                end
              end)
              spawn(function()
                if B:DistanceFromCharacter(y.Character.HumanoidRootPart.Position) < 50 then
                  AutoAllSkill(true)
                end
              end)
            until (((((((tick() - r) >= 70) or not y.Character) or not y.Character.Parent) or (y.Character.Humanoid.Health == 0)) or CheckSafezone(y.Character)) or CheckPlayercantAttack(y.Character)) or not Settings["Auto Upgrade Race V2-V3"]
          else
            HopServer()
            wait(5)
          end
        elseif V == "Ghoul V2" then
          local y = DetectPlayerGhoul()
          if y then
            table.insert(x, y.Name)
            local r = tick()
            repeat
              wait()
              spawn(function()
                if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
                  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
                end
              end)
              spawn(function()
                getgenv().AimPos = CFrame.new(y.Character.HumanoidRootPart.CFrame.p, y.Character.HumanoidRootPart.Position + (y.Character.HumanoidRootPart.Velocity / 1.2))
                if B:DistanceFromCharacter(y.Character.HumanoidRootPart.Position) < 50 then
                  B.Character.HumanoidRootPart.CFrame = y.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                else
                  toTarget(y.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                end
              end)
              spawn(function()
                if B:DistanceFromCharacter(y.Character.HumanoidRootPart.Position) < 50 then
                  AutoAllSkill(true)
                end
              end)
            until (((((((tick() - r) >= 70) or not y.Character) or not y.Character.Parent) or (y.Character.Humanoid.Health == 0)) or CheckSafezone(y.Character)) or CheckPlayercantAttack(y.Character)) or not Settings["Auto Upgrade Race V2-V3"]
          else
            HopServer()
            wait(5)
          end
        end
      end
    end
  end
end, [75] = coroutine.status, [11409] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function()
      local y = r.Character
      local r = y and (y:FindFirstChild("HumanoidRootPart"))
      if not (r) then
        return nil
      end
      y = GetHightFloor()
      if not y then
        return nil
      end
      local B = workspace.Map.Dungeon:FindFirstChild(tostring(y))
      if not (B) then
        return nil
      end
      local V, g = 1 / 0
      for x, d in ipairs(workspace.Enemies:GetChildren()) do
        if IsMobAlive(d) then
          if d.Name ~= "Blank Buddy" then
            y = d:FindFirstChild("HumanoidRootPart")
            d:FindFirstChildOfClass("Humanoid")
            if IsPointInsideModel(B, y.Position) then
              x = (y.Position - r.Position).Magnitude
              if x < V then
                V, g = x, d
              else
              end
            else
            end
          else
          end
        else
        end
      end
      return g
    end
  end
end, [11555] = function(y, y, y, y, y)
  return function(y)
    return function()
      for y, y in game.workspace:GetChildren() do
        if y.Name == "DinoBone" then
          return y
        end
      end
    end
  end
end, F1 = function(y, r, B, V, g)
  local x, d, F, O, s, a, e, w, P, b, M, R, j = y:My()
  local N, p, c, X, _, n, A, Z, q, J, m, L, z, f, G, T = d, F, B, r, V, g, O, s, a, e, w, P, b, M, R, j
  while x do
    if N <= 76 then
      if N <= 37 then
        if N <= 18 then
          if N <= 8 then
            if N <= 3 then
              N, p, c, X = y:Ay(q, N, Z, X, A, p, c, _)
            else
              N, c, X, n, A = y:Fy(f, A, c, q, n, Z, T, z, X, N)
            end
          elseif N <= 13 then
            N, c, X, _, n, A, Z = y:Ly(n, _, A, Z, N, c, m, X)
          else
            N, c, X = y:Oy(X, A, N, c, Z, q, m, _)
          end
        elseif N <= 27 then
          if N <= 22 then
            N, c, X, _, n, q, J, m, L, z, f, T = y:Gy(N, _, A, n, X, p, m, z, Z, c, f, q, J, T, L)
          else
            N, X, _, n, A, q = y:qy(Z, _, q, c, m, n, z, A, N, X, L)
          end
        elseif N <= 32 then
          N, c, X, n, f = y:xy(f, X, n, N, A, p, Z, c)
        else
          N, c, X, A = y:yy(_, c, N, q, X, n, Z, A)
        end
      elseif N <= 56 then
        if N <= 46 then
          if N <= 41 then
            N, p, c, X, _, A, Z, q, J, m, L, z = y:wy(N, J, Z, q, A, _, m, z, c, p, n, X, L)
          else
            N, p, c, X, A = y:fy(c, p, A, q, _, X, N, n, z)
          end
        elseif N <= 51 then
          N, c, X, _, A, Z, q, J, m, L, z, f = y:uy(m, Z, A, z, N, n, _, c, X, q, f, J, L)
        else
          N, p, c, X, _, A = y:hy(A, J, m, c, q, L, _, X, f, p, z, N, n, Z)
        end
      elseif N <= 66 then
        if N <= 61 then
          N, p, c, X, A = y:zy(_, N, A, c, n, X, Z, p)
        else
          N, p, c, X, Z = y:ry(Z, N, c, A, n, X, p, _)
        end
      elseif N <= 71 then
        N, p, _, A, q, J, m, L, z, f, G = y:_y(X, J, f, z, Z, m, A, c, L, p, q, _, N, G)
      else
        N, c, X, Z = y:Vy(A, N, c, X, q, Z, _, n)
      end
    elseif N <= 114 then
      if N <= 95 then
        if N <= 85 then
          if N <= 80 then
            if N <= 78 then
              N, c, X, _ = y:ky(A, p, X, N, n, Z, c, _)
            else
              N, p, c, X, _, Z, q, J, m, L, z = y:Cy(p, J, X, L, _, A, c, N, Z, z, m, q)
            end
          elseif N <= 82 then
            N, c, n, A, Z, q = y:ey(q, n, A, _, N, c, X, Z)
          else
            N, c, A, q = y:Py(n, N, q, A, c, X, _, Z)
          end
        elseif N <= 90 then
          if N <= 87 then
            N, c, X, A = y:ay(n, c, A, N, X, Z)
          else
            N, X, Z = y:vy(X, N, p, m, q, J, Z)
          end
        else
          N, _, J = y:Ey(f, q, A, N, J, _, n, X, m, L)
        end
      elseif N <= 104 then
        if N <= 99 then
          N, c, X, n, Z = y:ty(c, J, n, A, _, q, N, X, Z)
        else
          B, F, O, R, a = y:Ky(X, N, A, L, _, z, J, c, f, n, p, m, Z, q)
          if B == 2 then
            N, c, X, A = F, O, R, a
          elseif B == 1 then
            return c
          end
        end
      elseif N <= 109 then
        N, c, X, _, n, A = y:iy(n, Z, c, N, A, _, X)
      else
        N, X, n = y:ly(n, X, A, N, Z, m)
      end
    elseif N <= 133 then
      if N <= 123 then
        if N <= 118 then
          N, p, c, X, _ = y:Yy(_, G, c, X, N, q, p, Z, A)
        else
          N, c, X, _, n, A, Z = y:Uy(A, N, c, Z, _, X, n)
        end
      elseif N <= 128 then
        N, c, X, _ = y:Ny(c, A, N, _, n, Z, X, q, m, J)
      else
        N, p, c, X, _, A, Z = y:Ry(m, p, n, A, Z, X, _, c, N)
      end
    elseif N <= 143 then
      if N <= 138 then
        N, p, c, X = y:jy(Z, c, A, N, J, L, q, _, p, z, X, m, n)
      elseif N <= 140 then
        N, X, _, q = y:Xy(c, X, n, q, Z, _, A, N)
      else
        N, p, c, X, _, n = y:gy(A, p, J, X, N, n, Z, z, c, _)
      end
    elseif N <= 148 then
      N, c, X, _, n = y:Ty(N, c, X, m, q, _, n, A, Z)
    else
      N, p, c, X, A = y:oy(q, c, Z, _, X, p, n, N, A)
    end
  end
end, [7074] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    return function()
      local y = 1
      while true do
        if y <= 0 then
          return
        else
          r[5][r[4]] = true
          local r = B[5][B[4]][nil]
          V[5][V[4]](362994869, 4)
          g[5][g[4]] = 388883961
          x[5][x[4]]()
          y = 0
        end
      end
    end
  end
end, [4168] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      local y, B = DetectBerryESP()
      if y then
        local V = Instance.new("IntValue", y.Parent)
        V.Name = "Ignored"
        local g = Drawing.new("Text")
        g.Visible = false
        g.Transparency = 1
        g.Text = y.Name
        g.Color = Color3.fromRGB(255, 255, 255)
        g.Size = 20
        g.Outline = true
        g.OutlineColor = Color3.fromRGB(0, 0, 0)
        g.Center = true
        g.Font = 1
        spawn(function()
          repeat
            task.wait()
            if not (pcall(function()
              local x, d = game.workspace.CurrentCamera:WorldToViewportPoint(y.Parent.WorldPivot.Position)
              if d then
                g.Text = B .. (" (" .. (math.round(r:DistanceFromCharacter(y.Parent.WorldPivot.Position)) .. ")"))
                g.Position = Vector2.new(x.X, x.Y - 20)
                g.Visible = true
              else
                g.Visible = false
              end
            end)) then
              g.Visible = false
            end
          until ((if y then not y.Parent else not y) or not Settings["ESP Berry"]) or not DetectBerryCFrame(y:GetAttributes())
          g:Remove()
          if y.Parent then
            V:Destroy()
          end
        end)
      end
    end
  end
end, hy = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P, b)
  if w <= 53 then
    if w <= 52 then
      return 104, a[2], O, O, F, r
    else
      local M = y[96](P, g + 1)
      return ((M >= 128) and 42) or 80, a, g, O, M, r
    end
  elseif w <= 54 then
    local M = 1 + O
    local R = y[96](P, M)
    return ((128 <= R) and 63) or 101, a, g, M, F, R
  elseif w <= 55 then
    V(d, x, (s(e, B, O)))
    local V, d = 1, ((B * F) + P) % 256
    y[84](y.O1, V, (y[94](O, y[96](b, g + V), d)))
    return 104, a, y[77](y.O1, r), O, F, r
  else
    return ((177 >= x) and 85) or 145, a, g, O, F, r
  end
end, [15850] = function(y, y, y, y)
  return function(y)
    return function()
      local y = (workspace.Map:FindFirstChild("Waterfall") and game.Workspace.Map.Waterfall:FindFirstChild("IslandModel")) and workspace.Map.Waterfall.IslandModel:FindFirstChild("Hitbox", true)
      if y then
        return y
      end
      local y, r, B = next, getnilinstances()
      for V, V in y, r, B do
        if V.Name == "Hitbox" then
          if (V.Position - Vector3.new(5713.53759765625, 38.38311767578125, 255.2017059326172)).Magnitude == 0 then
            return V
          end
        end
      end
    end
  end
end, [43] = pcall, [47] = string.byte, [114] = (0), [15130] = function(y, r, r, r, r)
  return function(r, B, B, B)
    local B = r[1]
    return function(r)
      local V = {}
      if Settings["Select Players Multi"] and not r then
        for r, g in next, Settings["Select Players Multi"], nil do
          if g then
            V[r] = true
          end
        end
      end
      local r, g = pairs, y[60](game:GetService("Players"):GetChildren())
      for x, x in r(y:cy(g)) do
        if x.Name ~= B.Name then
          if not (table.find(V, x.Name)) then
            V[x.Name] = false
          end
        end
      end
      return V
    end
  end
end, Z = function(y, ...)
  return (...)()
end, y = function(y, r, B, V, g, x, d, F)
  if g <= 37 then
    local O, s, a, e = y[96](B, 3), F - 128, 128 * (V - 128), 2097152 * (r - 128)
    return 141, ((a + ((16384 * (O % 128)) + ((O - (O % 128)) * 2097152))) + s) + e, 4, x
  elseif g <= 38 then
    return 52, F, V + 1, x
  else
    local y, r, B = d[4], d[5], d[1]
    local g, O = y + r, r <= 0
    y, r = g >= B, g <= B
    B = (O and y) or (not O and r)
    d[4] = g
    if B then
      return 168, F, V, g
    else
      return 170, F, V, x
    end
  end
end, [58] = setmetatable, [15356] = function(y, y, y, y)
  return function(y, y, y)
    return function()
      for y, y in pairs(game:GetService("Players"):GetChildren()) do
        if y.Name == Settings["Select Player PVP"] then
          return y
        end
      end
    end
  end
end, G = function(y, r, B, V, g, x, d, F, O, s)
  if g <= 22 then
    if g <= 21 then
      local a = y[96](B, x + 3)
      local e, w, P, b = V - 128, (s - 128) * 128, 2097152 * (d - 128), (a % 128) * 16384
      local d = (2097152 * (a - (a % 128))) + ((b + (P + w)) + e)
      return 151, F, x + 4, O, d
    else
      local d, a, e, w = y[96](B, x + 3), O - 128, (V - 128) * 128, 2097152 * (s - 128)
      local y = (((d % 128) * 16384) + ((d - (d % 128)) * 2097152)) + ((a + e) + w)
      return 61, F, x + 4, y, V
    end
  elseif g <= 23 then
    return 78, F[5], x, O, V
  elseif g <= 24 then
    return 51, F, 1 + x, O, V
  else
    return ((128 <= r) and 37) or 33, F, x, O, V
  end
end, [89] = string.gmatch, [0] = function(y, y, y, y, y, y)
  return function(y, y)
    return function()
      require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Hub : Hop Server<Color=/>"):Display()
      local y, r, B = game.PlaceId, {}, ""
      local V = os.date("!*t").hour
      local g = pcall(function()
        r = game:GetService("HttpService"):JSONDecode(readfile("Banana Cat Hub/NotSameServers.json"))
      end)
      if not (g) then
        table.insert(r, V)
        writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(r))
      end
      function HopServerLess()
        local g, x = if B == "" then game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. (y .. "/servers/Public?sortOrder=Asc&limit=100"))) else game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. (y .. ("/servers/Public?sortOrder=Asc&limit=100&cursor=" .. B)))), ""
        if g.nextPageCursor then
          if g.nextPageCursor ~= "null" then
            if g.nextPageCursor ~= nil then
              B = g.nextPageCursor
            end
          end
        end
        local y, B = pairs, g.data
        local g = 0
        for d, F in y(B) do
          d = true
          x = tostring(F.id)
          if tonumber(F.maxPlayers) > tonumber(F.playing) then
            if tonumber(F.playing) <= 3 then
              local y, B, F = r, g, d
              for d, d in pairs(y) do
                if B ~= 0 then
                  F = if x == tostring(d) then false else F
                else
                  if tonumber(V) ~= tonumber(d) then
                    pcall(function()
                      delfile("Banana Cat Hub/NotSameServers.json")
                      r = {}
                      table.insert(r, V)
                    end)
                  end
                end
                B = B + 1
              end
              if F == true then
                table.insert(r, x)
                wait()
                pcall(function()
                  writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(r))
                  wait()
                  game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", x)
                  getgenv().limit_type("clearAll")
                end)
                wait(4)
              end
              g = B
            else
            end
          else
          end
        end
      end
      while wait() do
        HopServerLess()
      end
    end
  end
end, [12756] = function(y, y, y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    return function()
      if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
        local y = r:GetAttribute("CurrentLocation")
        if if y then r:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not y then
          local d = DetectNpc("Fossil Expert")
          if d then
            toTarget(d.HumanoidRootPart.CFrame)
            return
          end
        end
        if DetectLava() then
          local d, F, O = next, workspace.Map.PrehistoricIsland:GetDescendants()
          for s, s in d, F, O do
            if s.Name == "TouchInterest" then
              if s.Parent.Name ~= "TrialTeleport" then
                s:Destroy()
              end
            end
          end
        end
        if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
          DeleteLava()
        end
        y = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
        if if y then not y else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
          if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
            toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
            if r:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
              fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
              wait(3)
            end
            return
          elseif not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")) then
            if not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")) then
              local y = DetectNpc("Fossil Expert")
              if y then
                toTarget(y.HumanoidRootPart.CFrame)
                return
              end
            end
          end
        else
          if B[5][B[4]] then
            local y = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
            while true do
              task.wait()
              toTarget(y.CFrame)
              local d = (r:DistanceFromCharacter(y.Position) <= 200) or DetectGolem()
              if d or DetectRockVolcano() then
                break
              end
            end
            B[5][B[4]] = false
            return
          end
          local y = DetectGolem()
          if y then
            while true do
              task.wait()
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 20, 7))
              if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                if r:DistanceFromCharacter(y.HumanoidRootPart.Position) < 50 then
                  KillRaidEnemy()
                end
              else
                equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                getgenv().ClickM1Volcano(y)
              end
              if not (getgenv().KillMobRaid) then
                if Settings["Kill Aura Only Raid And Volcano"] then
                  getgenv().KillMobRaid = true
                  local d = Settings["Time Delay Kill"] or 5
                  y.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                  delay(d, function()
                    getgenv().KillMobRaid = false
                  end)
                end
              end
              local d = IsMobAlive(y)
              if if d then not Settings["Auto Event Prehistoric Island"] else not d then
                break
              end
            end
          end
          y = DetectRockVolcano()
          if y then
            if Settings["Fix Volcano Safe"] then
              local d = DetectPositionVolcano()
              local F, F = CheckPosnearRock(d, r.Character.HumanoidRootPart)
              local O = CheckPosnearRock(d, y.WorldPivot)
              if r:DistanceFromCharacter(O) >= 400 then
                V[5][V[4]] = F + 1
                if F >= 7 then
                  V[5][V[4]] = 1
                end
                local F = d[V[5][V[4]]]
                toTarget(CFrame.new(F))
              else
                local V = g[math.floor(y.WorldPivot.Position.Y)]
                repeat
                  task.wait()
                  if r:DistanceFromCharacter((y.WorldPivot * V).Position) > 8 then
                    toTarget(y.WorldPivot * V)
                  end
                  if r:DistanceFromCharacter(y.WorldPivot.Position) < 100 then
                    AutoUseSkillFixLava()
                  end
                  getgenv().AimPos = y.WorldPivot
                  local V = workspace.CurrentCamera
                  x.Hit = y.WorldPivot
                  x.Target = y
                until (((if y then not y.Parent else not y) or not Settings["Auto Event Prehistoric Island"]) or not RockGlowing(y)) or DetectGolem()
                if not (DetectGolem()) then
                  B[5][B[4]] = true
                end
                wait(1)
              end
            else
              local V = g[math.floor(y.WorldPivot.Position.Y)]
              repeat
                task.wait()
                if r:DistanceFromCharacter((y.WorldPivot * V).Position) > 8 then
                  toTarget(y.WorldPivot * V)
                end
                if r:DistanceFromCharacter(y.WorldPivot.Position) < 100 then
                  AutoUseSkillFixLava()
                end
                getgenv().AimPos = y.WorldPivot
                local r = workspace.CurrentCamera
                x.Hit = y.WorldPivot
                x.Target = y
              until (((if y then not y.Parent else not y) or not Settings["Auto Event Prehistoric Island"]) or not RockGlowing(y)) or DetectGolem()
              if not (DetectGolem()) then
                B[5][B[4]] = true
              end
            end
          end
        end
      end
    end
  end
end, [126] = xpcall, [13498] = function(y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function()
      local y = GetEspFruit()
      if not y then
        return
      end
      local B = GetFruitName(y)
      local V = y:FindFirstChild("Handle")
      if not V then
        return
      end
      local g = Instance.new("IntValue")
      g.Name = "Ignored"
      g.Parent = V
      local g = ({["Leopard Fruit"] = Color3.fromRGB(255, 170, 0), ["Dragon (East) Fruit"] = Color3.fromRGB(255, 0, 0), ["Dragon (West) Fruit"] = Color3.fromRGB(255, 80, 80), ["Kitsune Fruit"] = Color3.fromRGB(200, 100, 255), ["Spirit Fruit"] = Color3.fromRGB(120, 200, 255), ["Venom Fruit"] = Color3.fromRGB(180, 60, 200), ["Dough Fruit"] = Color3.fromRGB(255, 220, 180), ["Light Fruit"] = Color3.fromRGB(255, 255, 150)})[B] or Color3.fromRGB(255, 255, 255)
      local x = Drawing.new("Text")
      x.Visible = false
      x.Transparency = 1
      x.Text = B
      x.Color = g
      x.Size = 20
      x.Outline = true
      x.OutlineColor = Color3.fromRGB(0, 0, 0)
      x.Center = true
      x.Font = 2
      local d = Drawing.new("Square")
      d.Visible = false
      d.Filled = true
      d.Color = Color3.fromRGB(0, 0, 0)
      d.Transparency = 0.4
      spawn(function()
        repeat
          task.wait()
          if not (pcall(function()
            local F, O = workspace.CurrentCamera:WorldToViewportPoint(V.Position)
            if O then
              local O = math.round(r:DistanceFromCharacter(V.Position))
              x.Text = B .. (" [" .. (O .. "m]"))
              x.Position = Vector2.new(F.X, F.Y - 20)
              x.Color = g
              x.Visible = true
              O = x.TextBounds
              d.Position = Vector2.new((x.Position.X - (O.X / 2)) - 4, x.Position.Y - 2)
              d.Size = Vector2.new(O.X + 8, O.Y + 4)
              d.Visible = true
            else
              x.Visible = false
              d.Visible = false
            end
          end)) then
            x.Visible = false
            d.Visible = false
          end
        until ((if y then not y.Parent else not y) or not V.Parent) or not Settings["ESP Fruit"]
        x:Remove()
        d:Remove()
        if V:FindFirstChild("Ignored") then
          V.Ignored:Destroy()
        end
      end)
    end
  end
end, [7653] = function(y, y, y, y, y)
  return function(y, y)
    return function()
      local y = {}
      v28 = workspace:WaitForChild("Map"):WaitForChild("DracoTrial")
      local r = {"Relic1", "Relic2", "Relic3", "EndRelic1", "EndRelic2", "EndRelic3", "Door1", "Door2", "Door3", "Brazier1", "Brazier2", "Brazier3", "Center", "EndPlatform", "TeleportOut"}
      for B, B in pairs(r) do
        y[B] = v28:FindFirstChild(B, true)
      end
      local B, V, g = next, workspace._WorldOrigin:GetChildren()
      for x, x in B, V, g do
        if x:IsA("Model") then
          if x.Name == "Relic" then
            r = x:FindFirstChildWhichIsA("MeshPart")
            if r.Color == Color3.fromRGB(132, 203, 0) then
              y.RelicModel1 = x
            end
            if r.Color == Color3.fromRGB(232, 106, 110) then
              y.RelicModel2 = x
            end
            if r.Color == Color3.fromRGB(191, 153, 0) then
              y.RelicModel3 = x
            end
          end
        end
      end
      return y
    end
  end
end, Hy = function(y, r, B, V, g, x, d, F, O, s)
  if g <= 21 then
    if g <= 20 then
      local a = y[96](x, O)
      return ((128 <= a) and 13) or 31, s, O, r, a
    else
      local a, e = r - 1, 1 + 0
      local w = F - e
      return 12, {a + 0, nil, s, w, e}, O, r, V
    end
  elseif g <= 22 then
    local g = r - 128
    return 28, s, O, (128 * V) + g, V
  else
    local g = y[96](x, O + 3)
    local y, x, F, a = V - 128, (B - 128) * 128, 2097152 * (d - 128), 16384 * (g % 128)
    local B = (y + (F + ((g - (g % 128)) * 2097152))) + (x + a)
    return 0, s, O + 4, r, B
  end
end, Fy = function(y, r, B, V, g, x, d, F, O, s, a)
  if a <= 5 then
    if a <= 4 then
      return 104, y[78](s, y[96](x, V), 1 + V), s, x, B
    else
      local e = s - 128
      local w = (B * 128) + e
      return 76, V + 2, w, x, B
    end
  elseif a <= 6 then
    local e, w, P, b = y[96](x, s + 3), B - 128, (d - 128) * 128, (g - 128) * 2097152
    local g, M = ((e % 128) * 16384) + ((P + ((e - (e % 128)) * 2097152)) + (w + b)), 4 + s
    return 65, V, s, g, B
  elseif a <= 7 then
    local g, a = y[88], y[63](d, F + V)
    g(O, F, (y[94](r, y.D1[B], a)))
    return 22, V, s, x, y.M1[B]
  else
    return ((s < 2147483648) and 36) or 45, V, s, x, B
  end
end, [1] = string.char, v = function(y, r, B, V, g, x, d, F, O)
  if F <= 98 then
    if F <= 97 then
      local s = y[96](x, V)
      if 128 <= s then
        return 145, x, V, B, O, s
      else
        return 38, s, V, B, O, d
      end
    else
      local s = y[96](x, r)
      if s >= 128 then
        return 169, x, V, s, O, d
      else
        return 42, s, V, B, O, d
      end
    end
  elseif F <= 99 then
    return 76, x, V + 1, B, O, d
  elseif F <= 100 then
    return 104, x, 1 + V, B, O, d
  else
    local y = O - 128
    local r = (g * 128) + y
    return 151, x, 2 + V, B, r, d
  end
end, [7519] = function(y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    local d = y[6]
    local F = y[7]
    local O = y[8]
    return function()
      if not (Settings["Auto Turn On V4"]) then
        r:SetStage(true)
      end
      if not (Settings["Auto Choose Gears"]) then
        if getgenv().ToggleAutoChooseGears then
          getgenv().ToggleAutoChooseGears:SetStage(true)
        end
      end
      if CheckAcientOneDracoStatus() == "Ready For Trial" then
        if getgenv().WaitingjoinTrial then
          wait(5)
          getgenv().WaitingjoinTrial = false
        end
        if B:DistanceFromCharacter(workspace._WorldOrigin.Locations["Trial of Flames"].Position) <= 3000 then
          if workspace.Map.DracoTrial.TrialDoor.DoorTouch:FindFirstChild("TouchInterest") then
            getgenv().DoneTrialDraco = true
            toTarget(workspace.Map.DracoTrial.TrialDoor.DoorTouch.CFrame)
            wait(2)
            return
          end
          if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
            local y = CheckModelTrialDraco()
            local r, s = GetRelicChuaDat(y)
            local a, e = GetRelicChuanbiDat(y)
            if a then
              local a = y["EndRelic" .. e:split("RelicModel")[2]]
              local e = a:FindFirstChildWhichIsA("ProximityPrompt", true)
              if B:DistanceFromCharacter(a.WorldPivot.Position) > 8 then
                toTarget(a.WorldPivot)
              else
                wait(2)
                fireproximityprompt(e)
                wait(2)
              end
            elseif r then
              local r = y["Relic" .. s:split("RelicModel")[2]]
              local y = r:FindFirstChildWhichIsA("ProximityPrompt", true)
              if B:DistanceFromCharacter(r.WorldPivot.Position) > 8 then
                toTarget(r.WorldPivot)
              else
                wait(2)
                fireproximityprompt(y)
                wait(2)
              end
            end
          else
            game.ReplicatedStorage.Remotes.DracoTrial:InvokeServer()
            wait(3)
          end
        else
          if getgenv().DoneTrialDraco then
            wait(5)
            getgenv().DoneTrialDraco = false
            return
          end
          if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
            if getgenv().turnoffnoclipBoatt then
              getgenv().turnoffnoclipBoatt = false
              local y = checkboat()
              if y then
                TurnOffNoclipBoat(y)
              end
            end
            if getgenv().RespawnVolcano then
              if Settings["Webhook Find Prehistoric Island"] then
                getgenv().RespawnVolcano = false
                WebhookFindVolcano()
              end
            end
            if getgenv().TweenBoat then
              getgenv().TweenBoat:Pause()
              getgenv().TweenBoat:Cancel()
            end
            local y = B:GetAttribute("CurrentLocation")
            if if y then B:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not y then
              local r = DetectNpc("Fossil Expert")
              if r then
                toTarget(r.HumanoidRootPart.CFrame)
                return
              end
            end
            if workspace.Map.PrehistoricIsland:FindFirstChild("TrialRock", true).Transparency == 1 then
              getgenv().WaitingjoinTrial = true
              toTarget(workspace.Map.PrehistoricIsland.TrialTeleport.CFrame)
              return
            end
            if DetectLava() then
              local r, s, a = next, workspace.Map.PrehistoricIsland:GetDescendants()
              for e, e in r, s, a do
                if e.Name == "TouchInterest" then
                  if e.Parent.Name ~= "TrialTeleport" then
                    e:Destroy()
                  end
                end
              end
            end
            if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
              DeleteLava()
            end
            y = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
            if if y then not y else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
              if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
                toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
                if B:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
                  fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
                  wait(3)
                end
                return
              elseif not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")) then
                if not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")) then
                  local y = DetectNpc("Fossil Expert")
                  if y then
                    toTarget(y.HumanoidRootPart.CFrame)
                    return
                  end
                end
              end
            else
              if x[5][x[4]] then
                local y = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
                while true do
                  task.wait()
                  toTarget(y.CFrame)
                  local r = (B:DistanceFromCharacter(y.Position) <= 200) or DetectGolem()
                  if r or DetectRockVolcano() then
                    break
                  end
                end
                x[5][x[4]] = false
                return
              end
              local y = DetectGolem()
              if y then
                while true do
                  task.wait()
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 20, 7))
                  if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                    if B:DistanceFromCharacter(y.HumanoidRootPart.Position) < 50 then
                      KillRaidEnemy()
                    end
                  else
                    equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                    getgenv().ClickM1Volcano(y)
                  end
                  if not (getgenv().KillMobRaid) then
                    if Settings["Kill Aura Only Raid And Volcano"] then
                      getgenv().KillMobRaid = true
                      local r = Settings["Time Delay Kill"] or 5
                      y.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                      delay(r, function()
                        getgenv().KillMobRaid = false
                      end)
                    end
                  end
                  local r = IsMobAlive(y)
                  local s, a = (if r then not Settings["Fully Trial Draco"] else not r) or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                  if s then
                    a = s
                  else
                    r = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                    a = if r then not r else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                  end
                  if a then
                    break
                  end
                end
              end
              y = DetectRockVolcano()
              if y then
                if Settings["Fix Volcano Safe"] then
                  local r = DetectPositionVolcano()
                  local s, s = CheckPosnearRock(r, B.Character.HumanoidRootPart)
                  local a = CheckPosnearRock(r, y.WorldPivot)
                  if B:DistanceFromCharacter(a) >= 400 then
                    d[5][d[4]] = s + 1
                    if s >= 7 then
                      d[5][d[4]] = 1
                    end
                    local s = r[d[5][d[4]]]
                    toTarget(CFrame.new(s))
                  else
                    local r = F[math.floor(y.WorldPivot.Position.Y)]
                    while true do
                      task.wait()
                      if B:DistanceFromCharacter((y.WorldPivot * r).Position) > 8 then
                        toTarget(y.WorldPivot * r)
                      end
                      if B:DistanceFromCharacter(y.WorldPivot.Position) < 100 then
                        AutoUseSkillFixLava()
                      end
                      getgenv().AimPos = y.WorldPivot
                      local r = workspace.CurrentCamera
                      g.Hit = y.WorldPivot
                      g.Target = y
                      local r, d = ((((if y then not y.Parent else not y) or not Settings["Fully Trial Draco"]) or not RockGlowing(y)) or DetectGolem()) or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                      if r then
                        d = r
                      else
                        local r = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                        d = if r then not r else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                      end
                      if d then
                        break
                      end
                    end
                    if not (DetectGolem()) then
                      x[5][x[4]] = true
                    end
                    wait(1)
                  end
                else
                  local r = F[math.floor(y.WorldPivot.Position.Y)]
                  while true do
                    task.wait()
                    if B:DistanceFromCharacter((y.WorldPivot * r).Position) > 8 then
                      toTarget(y.WorldPivot * r)
                    end
                    if B:DistanceFromCharacter(y.WorldPivot.Position) < 100 then
                      AutoUseSkillFixLava()
                    end
                    getgenv().AimPos = y.WorldPivot
                    local r = workspace.CurrentCamera
                    g.Hit = y.WorldPivot
                    g.Target = y
                    local r, d = ((((if y then not y.Parent else not y) or not Settings["Fully Trial Draco"]) or not RockGlowing(y)) or DetectGolem()) or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                    if r then
                      d = r
                    else
                      local y = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                      d = if y then not y else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                    end
                    if d then
                      break
                    end
                  end
                  if not (DetectGolem()) then
                    x[5][x[4]] = true
                  end
                end
              end
            end
          else
            getgenv().RespawnVolcano = true
            getgenv().turnoffnoclipBoatt = true
            local y = CheckItemInventory("Volcanic Magnet")
            if if y then not y else not Settings["Ignore Craft Volcanic Magnet Draco"] then
              if getgenv().dacoMagnet then
                local y = tick()
                repeat
                  wait()
                until ((tick() - y) >= 5) or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                getgenv().dacoMagnet = false
                return
              end
              if CheckCountItem("Scrap Metal", 10) then
                if not (CheckCountItem("Blaze Ember", 15)) then
                  local y = (workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter")) or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
                  if getgenv().QuestHunterDragon then
                    local r = DetectEmberTemplate()
                    if r then
                      Instance.new("IntValue", r).Name = "Ignored"
                      repeat
                        wait()
                        toTarget(r.Part.CFrame)
                      until if r then not r.Parent else not r
                      return
                    end
                    if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                      local x = DetectMob("Hydra Enforcer")
                      if x then
                        while true do
                          task.wait()
                          sizepart(x)
                          BringMob(x)
                          UsedualFlock()
                          ClickM1(x)
                          if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(x.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                          else
                            toTarget(x.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                          end
                          local d = IsMobAlive(x)
                          if (if d then not Settings["Fully Trial Draco"] else not d) or r then
                            break
                          end
                        end
                      else
                        local x = DetectPartSpawnMob("Hydra Enforcer", true)
                        if x then
                          Instance.new("IntValue", x).Name = "Ignored"
                          while true do
                            wait()
                            toTarget(x.CFrame * CFrame.new(0, 60, 0))
                            local d, F = x.Position, B.Character.HumanoidRootPart
                            if ((((d - F.Position).Magnitude <= 100) or DetectMob("Hydra Enforcer")) or not Settings["Fully Trial Draco"]) or r then
                              break
                            end
                          end
                          wait(1)
                        else
                          DeleteIgnoredMobSpawn()
                        end
                      end
                    elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                      local x = DetectMob("Venomous Assailant")
                      if x then
                        while true do
                          task.wait()
                          sizepart(x)
                          BringMob(x)
                          UsedualFlock()
                          ClickM1(x)
                          if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(x.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                          else
                            toTarget(x.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                          end
                          local d = IsMobAlive(x)
                          if (if d then not Settings["Fully Trial Draco"] else not d) or r then
                            break
                          end
                        end
                      else
                        local x = DetectPartSpawnMob("Venomous Assailant", true)
                        if x then
                          Instance.new("IntValue", x).Name = "Ignored"
                          while true do
                            wait()
                            toTarget(x.CFrame * CFrame.new(0, 60, 0))
                            local d, F = x.Position, B.Character.HumanoidRootPart
                            if ((((d - F.Position).Magnitude <= 100) or DetectMob("Venomous Assailant")) or not Settings["Fully Trial Draco"]) or r then
                              break
                            end
                          end
                          wait(1)
                        else
                          DeleteIgnoredMobSpawn()
                        end
                      end
                    elseif string.find(getgenv().QuestHunterDragon, "trees") then
                      local x, d = workspace.CurrentCamera, DetectTree()
                      if d then
                        Instance.new("IntValue", d).Name = "Ignored"
                        local F = tick()
                        repeat
                          wait()
                          local s = d.WorldPivot.Position
                          if B:DistanceFromCharacter(s) < 50 then
                            AutoAllSkill()
                          end
                          if d:FindFirstChild("Meshes/plant1_Icosphere", true) then
                            toTarget(d.WorldPivot)
                            getgenv().AimPos = d.WorldPivot
                            g.Hit = CFrame.new(x.CFrame.Position, s)
                            g.Target = d
                          else
                            local s, a = (d.WorldPivot * CFrame.new(5, -20, 0)).Position, (d.WorldPivot * CFrame.new(0, -20, 0)).Position
                            toTarget(CFrame.new(s))
                            getgenv().AimPos = CFrame.new(a)
                            g.Hit = CFrame.new(x.CFrame.Position, a)
                            g.Target = d
                          end
                        until ((((if d then not d.Parent else not d) or not Settings["Fully Trial Draco"]) or r) or d:GetAttribute("AlreadyDestroyedClient")) or ((tick() - F) >= 15)
                      end
                    end
                  elseif B:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
                    toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                  else
                    local y = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                    if if y then y and not y.Text else not y then
                      getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                    else
                      getgenv().QuestHunterDragon = y.Text
                    end
                  end
                  return
                end
              else
                local y = {"Jungle Pirate", "Musketeer Pirate"}
                local r = DetectMob(y)
                if r then
                  while true do
                    task.wait()
                    sizepart(r)
                    BringMob(r)
                    UsedualFlock()
                    ClickM1(r)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                      toTarget(r.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                      toTarget(r.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                    end
                    local g = IsMobAlive(r)
                    if if g then not Settings["Fully Trial Draco"] else not g then
                      break
                    end
                  end
                elseif typeof(y) == "table" then
                  if #V[5][V[4]] >= #y then
                    V[5][V[4]] = {}
                    return
                  end
                  local r = DetectPartSpawnMob(DetectNameTablePart(y))
                  if r then
                    table.insert(V[5][V[4]], DetectNameTablePart(y))
                    while true do
                      wait()
                      toTarget(r.CFrame * CFrame.new(0, 60, 0))
                      local g, x = r.Position, B.Character.HumanoidRootPart
                      if (((g - x.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Fully Trial Draco"] then
                        break
                      end
                    end
                    wait(1)
                  end
                end
                return
              end
              if CheckCountItem("Scrap Metal", 10) then
                if CheckCountItem("Blaze Ember", 15) then
                  game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {}}))
                  wait(2)
                end
              end
            else
              getgenv().dacoMagnet = true
              local y = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
              if (if y then not y else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                local y = checkboat()
                local r = not y or (y and (B:DistanceFromCharacter(y.VehicleSeat.Position) >= 4000))
                if r then
                  local r = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                  if (r.Position - B.Character.HumanoidRootPart.Position).Magnitude > 8 then
                    if (r.Position - B.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                      local g = B:GetAttribute("CurrentLocation")
                      if if g then B:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not g then
                        if (game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki") or (game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2") then
                          B.Character.Humanoid.Health = 0
                          return
                        end
                      end
                    end
                    toTarget(r)
                  else
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                    wait(3)
                  end
                elseif B.Character.Humanoid.Sit then
                  task.spawn(function()
                    NoclipBoat(y)
                  end)
                  local r = CFrame.new(-118834.515625, y.WorldPivot.Y, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                  manageTween(y.VehicleSeat, r, 150, "TweenBoat")
                else
                  if getgenv().TweenBoat then
                    getgenv().TweenBoat:Pause()
                    getgenv().TweenBoat:Cancel()
                  end
                  toTarget(y.VehicleSeat.CFrame)
                end
              end
            end
          end
        end
      elseif string.find(CheckAcientOneDracoStatus(), "Can Buy Gear") then
        BuyGearDracoV4()
      else
        local y = DetectMob(O)
        if y then
          while true do
            task.wait()
            sizepart(y)
            BringMob(y)
            UsedualFlock()
            ClickM1(y)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
            local r = IsMobAlive(y)
            if if r then not Settings["Fully Trial Draco"] else not r then
              break
            end
          end
        elseif typeof(O) == "table" then
          if #V[5][V[4]] >= #O then
            V[5][V[4]] = {}
            return
          end
          local y = DetectPartSpawnMob(DetectNameTablePart(O))
          if y then
            table.insert(V[5][V[4]], DetectNameTablePart(O))
            while true do
              wait()
              toTarget(y.CFrame * CFrame.new(0, 60, 0))
              local r, V = y.Position, B.Character.HumanoidRootPart
              if (((r - V.Position).Magnitude <= 100) or DetectMob(O)) or not Settings["Fully Trial Draco"] then
                break
              end
            end
            wait(1)
          end
        else
          local y = DetectPartSpawnMob(O, true)
          if y then
            Instance.new("IntValue", y).Name = "Ignored"
            while true do
              wait()
              toTarget(y.CFrame * CFrame.new(0, 60, 0))
              local r, V = y.Position, B.Character.HumanoidRootPart
              if (((r - V.Position).Magnitude <= 100) or DetectMob(O)) or not Settings["Fully Trial Draco"] then
                break
              end
            end
            wait(1)
          else
            DeleteIgnoredMobSpawn()
          end
        end
      end
    end
  end
end, [3986] = function(y, r, r, r, r, r)
  return function(r, B)
    local B = r[1]
    return function()
      local r, V, g = {}, pairs, y[60](game.Workspace.Enemies:GetChildren())
      for x, x in V(y:cy(g)) do
        if table.find(B, x.Name) then
          table.insert(r, x.Name)
        end
      end
      g, V = pairs, y[60](game.ReplicatedStorage:GetChildren())
      for x, x in g(y:cy(V)) do
        if table.find(B, x.Name) then
          table.insert(r, x.Name)
        end
      end
      return r
    end
  end
end, Dy = function(y, r)
  local B, V, g, x = 1, r[2]
  while true do
    if B <= 1 then
      if B <= 0 then
        r[1] = r[2][5]
        local d = {__index = function(F, O)
          local s, a = y:L1(r, F, O)
          if s == 1 then
            return a
          end
        end}
        r[2][6] = d
        B, g, V, x = 4, r[1], r[2], d
      else
        B, g, V = (r[2][7] and 2) or 3, r[1], r[2]
      end
    elseif B <= 2 then
      return 1, (y[64](r[2]))
    elseif B <= 3 then
      local y = r[2][6]
      if y then
        B, g, V, x = 4, r[1], r[2], y
      else
        B, g, V = 0, r[1], r[2]
      end
    else
      return 1, x
    end
  end
  r[2] = V
  r[1] = g
  return 0
end, q = function(y, y, r, B, V, g, x, d, F, O, s, a, e, w, P)
  if r <= 28 then
    if r <= 26 then
      local b = (a - 128) + (128 * F)
      return 76, s, x, V, y, O + 2, e, b
    elseif r <= 27 then
      d[B] = g
      return 130, s, x, V, y, O, e, a
    else
      local B = e - 128
      return 156, s, (x * 128) + B, 2 + V, y, O, e, a
    end
  elseif r <= 29 then
    return 167, s, x, V, ((y - 128) * 128) + ((w - 128) + (e * 16384)), 3 + O, e, a
  elseif r <= 30 then
    local r = e - 128
    local B = (128 * P) + r
    return 138, s, x, V, y, 2 + O, B, a
  else
    return 97, s[5], x, V, y, O, e, a
  end
end, B = function(y, ...)
  (...)[...] = nil
end, ny = function(y, r, B, V, g, x, d, F, O, s, a, e)
  if s <= 9 then
    if s <= 8 then
      local w = (B + (x * O)) % 256
      y[84](e, F, (y[94](r, y[96](g, d + F), w)))
      return 12, w, d, B
    else
      local F = y[96](e, r + 2)
      return ((F >= 128) and 6) or 26, x, d, F
    end
  elseif s <= 10 then
    local r, F = y[88], y[63](g, d + a)
    r(e, a, (y[94](y.D1[x], F, V)))
    return 3, y.M1[x], d, B
  else
    return 14, x, d + 1, B
  end
end, ty = function(y, r, B, V, g, x, d, F, O, s)
  if F <= 97 then
    if F <= 96 then
      local a = y[96](V, O + 1)
      if a >= 128 then
        return 23, r, O, V, a
      else
        return 19, r, O, a, s
      end
    else
      local a = (s - 128) * 128
      local e = (d - 128) + (a + (16384 * B))
      return 119, r, O + 3, V, e
    end
  elseif F <= 98 then
    local B, F = 128 * (O - 128), g - 128
    local g = B + ((16384 * d) + F)
    return 69, 3 + r, g, V, s
  else
    local B, g, g = O + 1, 0, (37 + (41 * ((137 + x) % 256))) % 256
    y[84](y.O1, 0, (y[94](137, y[96](V, 0 + B), g)))
    return 104, 171 ~= y[96](y.O1, r), O, V, s
  end
end, [12] = function(y, y, y, y, y)
  return function(y, y)
    return function(y)
      local r, B, V = next, game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)
      for g, g in r, B, V do
        if g.Name == y then
          return g
        end
      end
    end
  end
end, t = function(y, r, B, V, g, x, d, F, O, s)
  if V <= 109 then
    if V <= 108 then
      return 141, g, (d - 128) + (128 * r), 2, F, O, B
    else
      local a = y[96](s, 1 + r)
      return ((128 <= a) and 117) or 106, g, d, r, F, O, a
    end
  elseif V <= 110 then
    return 8, g[1], d, r, F, O, B
  elseif V <= 111 then
    local V = y[96](s, 1 + x)
    return ((128 <= V) and 19) or 44, g, d, r, V, O, B
  else
    local y, V, x = g[3], g[2], g[5]
    local s, a = y + V, V <= 0
    y, V = s >= x, s <= x
    x = (a and y) or (not a and V)
    g[3] = s
    if x then
      return 46, g, d, r, F, s, B
    else
      return 110, g, d, r, F, O, B
    end
  end
end, [101] = function(y, y, y, y, y)
  return function()
    return function(y)
      local function r()
        HopToRandomServer()
      end
      local B = y or (Settings["Time Hop Server"] or 5)
      require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Cat Hub : Wait " .. (B .. "s [Hop Server]<Color=/>")):Display()
      while wait(B) do
        require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Cat Hub : Hop Server<Color=/>"):Display()
        r()
      end
    end
  end
end, [90] = coroutine.wrap, D1 = {}, [94] = bit32.bxor, [15397] = Vector2.new, [61] = function(y, y, y, y, y, y)
  return function(y)
    return function(y, r)
      local B = {}
      for V, V in ipairs(r) do
        B[V] = {Title = V, KeyName = V, Min = 0, Max = 5, Default = Settings["Skill " .. (V .. (" " .. y))] or 0.5, Precise = true}
      end
      HoldSkillsSection.CreateDropdown({Title = "Set Delay " .. y, List = B, Slider = true}, function(r, r)
        if r then
          if r.KeyName then
            SaveSettings("Skill " .. (r.KeyName .. (" " .. y)), r.Default)
          end
        end
      end)
    end
  end
end, d = {24563, 575580897, 1468997869, 1339767526, 2285488959, 494124140, 1047029774, 1246042823, 2955500316}, [865] = function(y, r, B, V, g, x, d, F, O, s, a, e, e, e, w, P)
  local b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L = y[78], y[94], y[20], y[39], y[96], y[88], y[63], y[84], y[85], y[73], y.H1, y[60], y[91], y[90], y.b1, y[109]
  return function(z, f)
    local f, G, T, E, I, k, t, l, S, U, h, Q, H, v, Y, o = b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L
    return function(...)
      local b, M, R, j, N, p, c, X, _, n, A, Z, q, J, m, L
      local C, D = s[1], f(g)
      local g
      if a == 71 then
        g = O
        while true do
          local s = B[g]
          if s >= 24 then
            if s >= 36 then
              if s < 42 then
                if s < 39 then
                  if s < 37 then
                    D[x[g]] = D[e[g]](D[d[g]])
                  else
                    if s == 38 then
                      b, n = {[6] = j, [7] = b, [8] = L, [9] = A, [5] = _}, x[g]
                      L, A = D[n + 2] + 0, D[n + 1] + 0
                      j = D[n] - L
                      g = e[g]
                    else
                      g = if x[g] <= D[d[g]] then g else e[g]
                    end
                  end
                else
                  if s < 40 then
                    D[x[g]][r[g]] = F[g]
                  elseif s == 41 then
                    D[d[g]] = C
                  else
                    D[x[g]] = e[g]
                  end
                end
              else
                if s < 45 then
                  if s >= 43 then
                    if s ~= 44 then
                      D[e[g]] = G(D[d[g]], D[x[g]])
                    else
                      D[d[g]] = D[e[g]][x[g]]
                    end
                  else
                    D[e[g]][V[g]] = D[d[g]]
                  end
                else
                  if s >= 46 then
                    if s ~= 47 then
                      local K, u, W = x[g], G(d[g], (E(G(C, (E(T(C, 29), 7))), 536870911))), w[5]
                      local y1 = G(W[K], 504006457)
                      W[K] = y1
                      K, W = w[4], y1 + 1
                      y1 = I(K, W)
                      local r1, B1
                      if y1 < 128 then
                        r1, B1 = y1, W + 1
                      else
                        local V1 = I(K, W + 1)
                        if V1 < 128 then
                          r1, B1 = (y1 - 128) + (V1 * 128), W + 2
                        else
                          local g1 = I(K, W + 2)
                          if g1 < 128 then
                            r1, B1 = (((y1 - 128) * 128) + (V1 - 128)) + (g1 * 16384), W + 3
                          else
                            local x1 = I(K, W + 3)
                            r1, B1 = ((((y1 - 128) + ((V1 - 128) * 128)) + ((g1 - 128) * 2097152)) + ((x1 % 128) * 16384)) + ((x1 - (x1 % 128)) * 2097152), W + 4
                          end
                        end
                      end
                      y1, W = u * 16843009, B1 + r1
                      local V1 = W - (r1 % 4)
                      for r1 = B1, V1 - 1, 4 do
                        k(K, r1, (G(t(K, r1), y1)))
                      end
                      for y1 = V1, W - 1, 1 do
                        l(K, y1, (G(I(K, y1), u)))
                      end
                      x[g] = 228
                      d[g] = 25
                      e[g] = 212
                      B[g] = 0
                    else
                      n, q = {...}, e[g]
                      S(n, 1, x[g], q, D)
                    end
                  else
                    D[e[g]] = G(D[d[g]], x[g])
                  end
                end
              end
            else
              if s >= 30 then
                if s >= 33 then
                  if s < 34 then
                    D[e[g]] = G(V[g], r[g])
                  else
                    if s ~= 35 then
                      D[d[g]] = D[e[g]] + D[x[g]]
                    else
                      q, n = x[g], d[g] + 1
                      for K = 1, e[g], 1 do
                        q = E(G(q, (U(q, 13))), 536870911)
                        q = G(q, (T(q, 13)))
                        q = E(G(q, (U(q, 14))), 536870911)
                        x[n] = G(x[n], (E(T(q, 0), 127)))
                        d[n] = G(d[n], (E(T(q, 7), 127)))
                        e[n] = G(e[n], (E(T(q, 14), 127)))
                        B[n] = G(B[n], (E(T(q, 21), 127)))
                        n = n + 1
                      end
                      B[g] = 0
                    end
                  end
                else
                  if s < 31 then
                    D[e[g]] = D[d[g]][V[g]]
                  else
                    if s ~= 32 then
                      n = x[g]
                      D[n], D[n + 1] = e[g], d[g]
                    else
                      return D[x[g]]
                    end
                  end
                end
              else
                if s >= 27 then
                  if s < 28 then
                    g = d[g]
                  else
                    if s == 29 then
                      D[e[g]] = r[g] .. D[x[g]]
                    else
                      D[e[g]] = D[x[g]] == r[g]
                    end
                  end
                else
                  if s < 25 then
                    return V[g]
                  elseif s == 26 then
                    D[x[g]] = D[d[g]]
                  else
                    D[x[g]] = D[e[g]] + d[g]
                  end
                end
              end
            end
          else
            if s < 12 then
              if s < 6 then
                if s >= 3 then
                  if s >= 4 then
                    if s == 5 then
                      D[e[g]] = D[x[g]][D[d[g]]]
                    else
                      D[e[g]] = D[d[g]] ~= x[g]
                    end
                  else
                    D[d[g]] = h[F[g]]
                  end
                else
                  if s >= 1 then
                    if s == 2 then
                      D[d[g]] = h[F[g]][V[g]]
                    else
                      n = x[g]
                      D[n], D[n + 1] = r[g], F[g]
                    end
                  else
                  end
                end
              else
                if s >= 9 then
                  if s < 10 then
                    g = if D[x[g]] then e[g] else d[g]
                  else
                    if s ~= 11 then
                      g = if D[e[g]] ~= D[x[g]] then d[g] else g
                    else
                      n, q, M, N = d[g], e[g], x[g], G(C, E(T(C, 14), 262143), (E(T(C, 28), 15)))
                      J = ((M < 16384) and 7) or (((M < 2097152) and 14) or 21)
                      c, p = E(M, U(1, J) - 1), T(M, J)
                      B[g] = G(p, 108, (E(T(N, 21), 127)))
                      e[g] = G(q, 103, (E(T(N, 14), 127)))
                      x[g] = G(c, 24, (E(N, 127)))
                      d[g] = G(n, 57, (E(T(N, 7), 127)))
                      g = g - 1
                    end
                  end
                else
                  if s >= 7 then
                    if s ~= 8 then
                      n, q, M = d[g], x[g], e[g]
                      N, J, c = (n + M) - 1, n + q, Q(D[n](H(D, n + 1, n + q)))
                      S(c, 1, M, n, D)
                    else
                      D[x[g]] = D[d[g]] == e[g]
                    end
                  else
                    local K, u, W = d[g], x[g], w[5]
                    local y1 = G(W[K], 504006457)
                    W[K] = y1
                    K, W = w[4], y1 + 1
                    y1 = I(K, W)
                    local r1, B1
                    if y1 < 128 then
                      r1, B1 = y1, W + 1
                    else
                      local V1 = I(K, W + 1)
                      if V1 < 128 then
                        r1, B1 = (y1 - 128) + (V1 * 128), W + 2
                      else
                        local g1 = I(K, W + 2)
                        if g1 < 128 then
                          r1, B1 = (((y1 - 128) * 128) + (V1 - 128)) + (g1 * 16384), W + 3
                        else
                          local x1 = I(K, W + 3)
                          r1, B1 = ((((y1 - 128) + ((V1 - 128) * 128)) + ((g1 - 128) * 2097152)) + ((x1 % 128) * 16384)) + ((x1 - (x1 % 128)) * 2097152), W + 4
                        end
                      end
                    end
                    W, y1 = u * 16843009, B1 + r1
                    local V1 = y1 - (r1 % 4)
                    for r1 = B1, V1 - 1, 4 do
                      k(K, r1, (G(t(K, r1), W)))
                    end
                    for W = V1, y1 - 1, 1 do
                      l(K, W, (G(I(K, W), u)))
                    end
                    d[g] = 85
                    x[g] = 29
                    e[g] = 54
                    B[g] = 0
                  end
                end
              end
            else
              if s >= 18 then
                if s >= 21 then
                  if s < 22 then
                    g = if D[e[g]] ~= r[g] then x[g] else g
                  else
                    if s ~= 23 then
                      D[d[g]] = D[e[g]] >= x[g]
                    else
                      D[x[g]] = r[g]
                    end
                  end
                else
                  if s >= 19 then
                    if s == 20 then
                      n = x[g]
                      q, M, N = D[n], D[n + 1], D[n + 2]
                      D[n] = q(M, N)
                    else
                      n = d[g]
                      q, M, N, J = D[n], D[n + 1], D[n + 2], D[n + 3]
                      D[n] = q(M, N, J)
                    end
                  else
                    g = if D[d[g]] ~= x[g] then e[g] else g
                  end
                end
              else
                if s < 15 then
                  if s >= 13 then
                    if s ~= 14 then
                      n, q = e[g], D[x[g]]
                      D[n + 1] = q
                      D[n] = q[r[g]]
                    else
                      j += L
                      n = if L <= 0 then j >= A else j <= A
                      if n then
                        D[e[g]] = j
                        g = d[g]
                      else
                        g = x[g]
                      end
                    end
                  else
                    q, n = (G(d[g], (E(G(C, (E(T(C, 29), 7))), 536870911)))), x[g] + 1
                    for K = 1, e[g], 1 do
                      q = E(G(q, (U(q, 13))), 536870911)
                      q = G(q, (T(q, 13)))
                      q = E(G(q, (U(q, 14))), 536870911)
                      x[n] = G(x[n], (E(T(q, 0), 127)))
                      d[n] = G(d[n], (E(T(q, 7), 127)))
                      e[n] = G(e[n], (E(T(q, 14), 127)))
                      B[n] = G(B[n], (E(T(q, 21), 127)))
                      n = n + 1
                    end
                    B[g] = 0
                  end
                else
                  if s >= 16 then
                    if s ~= 17 then
                      C = D[x[g]]
                    else
                      return
                    end
                  else
                    g = if D[d[g]] then x[g] else e[g]
                  end
                end
              end
            end
          end
          g = g + 1
        end
      else
        g = O
      end
      if a == 130 then
        while true do
          local O = x[g]
          if O < 32 then
            if O < 16 then
              if O >= 8 then
                if O < 12 then
                  if O >= 10 then
                    if O ~= 11 then
                      D[d[g]] = D[B[g]] .. D[e[g]]
                    else
                      n = z[e[g]]
                      D[B[g]] = n[5][n[4]]
                    end
                  else
                    if O == 9 then
                      D[d[g]] = G(P[g], F[g])
                    else
                      D[B[g]] = G(D[d[g]], D[e[g]])
                    end
                  end
                else
                  if O >= 14 then
                    if O ~= 15 then
                      g = if D[B[g]] then d[g] else e[g]
                    else
                      D[B[g]] = h[F[g]]
                    end
                  else
                    if O ~= 13 then
                      g = if e[g] < D[B[g]] then g else d[g]
                    else
                      D[d[g]](D[e[g]])
                    end
                  end
                end
              else
                if O < 4 then
                  if O < 2 then
                    if O == 1 then
                      n = z[e[g]]
                      D[d[g]] = n[5][n[4]][D[B[g]]]
                    else
                      n, q = e[g], D[d[g]]
                      D[n + 1] = q
                      D[n] = q[P[g]]
                    end
                  else
                    if O == 3 then
                      D[B[g]] = r[g] .. D[e[g]]
                    else
                      D[e[g]] = Q(D[d[g]](D[B[g]]))
                    end
                  end
                else
                  if O >= 6 then
                    if O == 7 then
                      n, q, M, N = B[g], G(C, E(T(C, 14), 262143), (E(T(C, 28), 15))), d[g], e[g]
                      J = ((n < 16384) and 7) or (((n < 2097152) and 14) or 21)
                      c, p = T(n, J), E(n, U(1, J) - 1)
                      d[g] = G(M, 103, (E(q, 127)))
                      x[g] = G(c, 2, (E(T(q, 21), 127)))
                      B[g] = G(p, 38, (E(T(q, 14), 127)))
                      e[g] = G(N, 103, (E(T(q, 7), 127)))
                      g = g - 1
                    else
                      n = z[d[g]]
                      n[5][n[4]] = D[e[g]]
                    end
                  else
                    if O ~= 5 then
                      n, q = {...}, B[g]
                      S(n, 1, d[g], q, D)
                    else
                      D[e[g]], D[d[g]] = D[B[g]]()
                    end
                  end
                end
              end
            else
              if O < 24 then
                if O >= 20 then
                  if O >= 22 then
                    if O == 23 then
                      D[e[g]] = C
                    else
                      n = e[g]
                      D[n], D[n + 1] = D[B[g]], D[d[g]]
                    end
                  else
                    if O ~= 21 then
                      D[B[g]][r[g]] = F[g]
                    else
                      g = if D[e[g]] ~= D[d[g]] then B[g] else g
                    end
                  end
                else
                  if O >= 18 then
                    if O == 19 then
                      g = if D[e[g]] < D[d[g]] then g else B[g]
                    else
                      n, q, M = e[g], B[g], d[g]
                      N, J = (n + M) - 1, n + q
                      c = D[J]
                      p = c.n
                      X = (q + p) - 1
                      c.n = X
                      S(c, 1, p, q, c)
                      S(D, n + 1, J - 1, 1, c)
                      R = Q(D[n](H(c, 1, c.n)))
                      S(R, 1, M, n, D)
                    end
                  else
                    if O ~= 17 then
                      D[e[g]] = d[g]
                    else
                      local s, p, K = d[g], G(e[g], (E(G(C, (E(T(C, 29), 7))), 536870911))), w[5]
                      local u = G(K[s], 504006457)
                      K[s] = u
                      s, K = w[4], u + 1
                      u = I(s, K)
                      local W, y1
                      if u < 128 then
                        W, y1 = u, K + 1
                      else
                        local r1 = I(s, K + 1)
                        if r1 < 128 then
                          W, y1 = (u - 128) + (r1 * 128), K + 2
                        else
                          local B1 = I(s, K + 2)
                          if B1 < 128 then
                            W, y1 = (((u - 128) * 128) + (r1 - 128)) + (B1 * 16384), K + 3
                          else
                            local V1 = I(s, K + 3)
                            W, y1 = ((((u - 128) + ((r1 - 128) * 128)) + ((B1 - 128) * 2097152)) + ((V1 % 128) * 16384)) + ((V1 - (V1 % 128)) * 2097152), K + 4
                          end
                        end
                      end
                      K, u = p * 16843009, y1 + W
                      local r1 = u - (W % 4)
                      for W = y1, r1 - 1, 4 do
                        k(s, W, (G(t(s, W), K)))
                      end
                      for K = r1, u - 1, 1 do
                        l(s, K, (G(I(s, K), p)))
                      end
                      d[g] = 22
                      e[g] = 235
                      B[g] = 27
                      x[g] = 49
                    end
                  end
                end
              else
                if O < 28 then
                  if O >= 26 then
                    if O ~= 27 then
                      D[B[g]] = not D[e[g]]
                    else
                      local s
                      local p = r[g]
                      if p then
                        local K = #p / 3
                        if K > 0 then
                          s = {}
                          local u, W = Z, m
                          for y1 = 1, K, 1 do
                            local K = (y1 - 1) * 3
                            local r1, B1 = p[K + 3], p[K + 2]
                            if r1 == 3 then
                              u = u or {}
                              local V1 = u[B1]
                              if V1 then
                              else
                                V1 = {[4] = B1, [5] = D}
                                u[B1] = V1
                              end
                              s[y1] = V1
                            else
                              if r1 == 2 then
                                s[y1] = D[B1]
                              else
                                if r1 == 1 then
                                  s[y1] = z[B1]
                                else
                                  if r1 == 0 then
                                    W = W or {}
                                    local r1 = W[B1]
                                    if r1 then
                                    else
                                      r1 = {[6] = p[K + 1], [5] = D, [4] = B1}
                                      W[B1] = r1
                                    end
                                    s[y1] = r1
                                  else
                                  end
                                end
                              end
                            end
                          end
                          Z, m = u, W
                        else
                        end
                      else
                      end
                      D[e[g]] = P[g](s)
                      n = s
                    end
                  else
                    if O == 25 then
                      D[d[g]] = {}
                    else
                      D[d[g]] = z[B[g]]
                    end
                  end
                else
                  if O >= 30 then
                    if O == 31 then
                      D[B[g]] = D[d[g]][F[g]]
                    else
                      b, n, q = {[6] = j, [7] = b, [8] = L, [9] = A, [5] = _}, d[g], v(Y)
                      q(y, D[n], D[n + 1], D[n + 2])
                      _ = B[g]
                      g, j = e[g], q
                    end
                  else
                    if O ~= 29 then
                      D[e[g]] = #D[d[g]]
                    else
                      D[d[g]] = D[B[g]]
                    end
                  end
                end
              end
            end
          else
            if O >= 48 then
              if O < 56 then
                if O < 52 then
                  if O >= 50 then
                    if O == 51 then
                      n, q, M = B[g], d[g], e[g]
                      N = D[n]
                      S(D, n + 1, n + q, M + 1, N)
                    else
                      if Z then
                        for y in o, Z, nil do
                          local s = Z[y]
                          if s then
                            s[5] = s
                            s[6] = D[y]
                            s[4] = 6
                            Z[y] = nil
                          end
                        end
                      end
                      if m then
                        for y, s in o, m, nil do
                          local b = s[6]
                          if m then
                            s = m[y]
                            if s then
                              local p = f(b)
                              S(D, y, (y + b) - 1, 1, p)
                              s[5] = p
                              s[4] = 1
                              m[y] = nil
                            end
                          end
                        end
                      end
                      return D[B[g]]
                    end
                  else
                    g = if O ~= 49 then d[g] else g
                  end
                else
                  if O < 54 then
                    if O == 53 then
                      g = if D[d[g]] ~= B[g] then e[g] else g
                    else
                      D[B[g]] = G(D[e[g]], r[g])
                    end
                  else
                    if O ~= 55 then
                      q, n = (G(e[g], (E(G(C, (E(T(C, 29), 7))), 536870911)))), d[g] + 1
                      for y = 1, B[g], 1 do
                        q = E(G(q, (U(q, 13))), 536870911)
                        q = G(q, (T(q, 13)))
                        q = E(G(q, (U(q, 14))), 536870911)
                        d[n] = G(d[n], (E(T(q, 0), 127)))
                        e[n] = G(e[n], (E(T(q, 7), 127)))
                        B[n] = G(B[n], (E(T(q, 14), 127)))
                        x[n] = G(x[n], (E(T(q, 21), 127)))
                        n = n + 1
                      end
                      x[g] = 49
                    else
                      D[B[g]][F[g]] = D[d[g]]
                    end
                  end
                end
              else
                if O < 60 then
                  if O < 58 then
                    if O ~= 57 then
                      q, n = e[g], B[g] + 1
                      for y = 1, d[g], 1 do
                        q = E(G(q, (U(q, 13))), 536870911)
                        q = G(q, (T(q, 13)))
                        q = E(G(q, (U(q, 14))), 536870911)
                        d[n] = G(d[n], (E(T(q, 0), 127)))
                        e[n] = G(e[n], (E(T(q, 7), 127)))
                        B[n] = G(B[n], (E(T(q, 14), 127)))
                        x[n] = G(x[n], (E(T(q, 21), 127)))
                        n = n + 1
                      end
                      x[g] = 49
                    else
                      local y, s, b = e[g], B[g], w[5]
                      local p = G(b[y], 504006457)
                      b[y] = p
                      y, b = w[4], p + 1
                      p = I(y, b)
                      local w, A
                      if p < 128 then
                        w, A = p, b + 1
                      else
                        local L = I(y, b + 1)
                        if L < 128 then
                          w, A = (p - 128) + (L * 128), b + 2
                        else
                          local T = I(y, b + 2)
                          if T < 128 then
                            w, A = (((p - 128) * 128) + (L - 128)) + (T * 16384), b + 3
                          else
                            local E = I(y, b + 3)
                            w, A = ((((p - 128) + ((L - 128) * 128)) + ((T - 128) * 2097152)) + ((E % 128) * 16384)) + ((E - (E % 128)) * 2097152), b + 4
                          end
                        end
                      end
                      p, b = s * 16843009, A + w
                      local L = b - (w % 4)
                      for w = A, L - 1, 4 do
                        k(y, w, (G(t(y, w), p)))
                      end
                      for w = L, b - 1, 1 do
                        l(y, w, (G(I(y, w), s)))
                      end
                      e[g] = 146
                      B[g] = 13
                      d[g] = 58
                      x[g] = 49
                    end
                  else
                    if O ~= 59 then
                      h[P[g]] = D[d[g]]
                    else
                      D[B[g]] = D[e[g]] - d[g]
                    end
                  end
                else
                  if O < 62 then
                    if O ~= 61 then
                      D[B[g]] = D[e[g]]()
                    else
                      n = B[g]
                      local y, x, s = j()
                      if y then
                        D[n] = x
                        D[n + 1] = s
                        g = e[g]
                      else
                        g = d[g]
                      end
                      q, M, N = y, x, s
                    end
                  else
                    if O ~= 63 then
                      g = if D[e[g]] then B[g] else d[g]
                    else
                      if Z then
                        for y in o, Z, nil do
                          local x = Z[y]
                          if x then
                            x[5] = x
                            x[6] = D[y]
                            x[4] = 6
                            Z[y] = nil
                          end
                        end
                      end
                      if m then
                        for y, x in o, m, nil do
                          local s = x[6]
                          if m then
                            x = m[y]
                            if x then
                              local w = f(s)
                              S(D, y, (y + s) - 1, 1, w)
                              x[5] = w
                              x[4] = 1
                              m[y] = nil
                            end
                          end
                        end
                      end
                      return F[g]
                    end
                  end
                end
              end
            else
              if O < 40 then
                if O < 36 then
                  if O >= 34 then
                    if O == 35 then
                      D[d[g]](F[g], P[g])
                    else
                      C = D[d[g]]
                    end
                  else
                    if O ~= 33 then
                      D[d[g]] = D[e[g]] == B[g]
                    else
                      g = if D[e[g]] ~= P[g] then d[g] else g
                    end
                  end
                else
                  if O < 38 then
                    if O == 37 then
                      D[e[g]] = D[B[g]] + d[g]
                    else
                      D[B[g]][D[e[g]]] = D[d[g]]
                    end
                  elseif O == 39 then
                    D[d[g]] = h[F[g]][P[g]]
                  else
                    D[B[g]]()
                  end
                end
              else
                if O >= 44 then
                  if O >= 46 then
                    if O == 47 then
                      n = e[g]
                      D[n], D[n + 1] = r[g], P[g]
                    else
                      if Z then
                        for y in o, Z, nil do
                          local x = Z[y]
                          if x then
                            x[5] = x
                            x[6] = D[y]
                            x[4] = 6
                            Z[y] = nil
                          end
                        end
                      end
                      if m then
                        for y, x in o, m, nil do
                          local s = x[6]
                          if m then
                            x = m[y]
                            if x then
                              local w = f(s)
                              S(D, y, (y + s) - 1, 1, w)
                              x[5] = w
                              x[4] = 1
                              m[y] = nil
                            end
                          end
                        end
                      end
                      return
                    end
                  else
                    if O ~= 45 then
                      D[d[g]] = D[B[g]][e[g]]
                    else
                      D[e[g]] = P[g]
                    end
                  end
                else
                  if O < 42 then
                    if O == 41 then
                      D[B[g]] = D[d[g]](D[e[g]])
                    else
                      D[e[g]] = D[B[g]] .. r[g]
                    end
                  else
                    if O == 43 then
                      n, q, M = e[g], d[g], B[g]
                      N, J, c = (n + M) - 1, n + q, Q(D[n](H(D, n + 1, n + q)))
                      S(c, 1, M, n, D)
                    else
                      D[d[g]][F[g]] = B[g]
                    end
                  end
                end
              end
            end
          end
          g = g + 1
        end
      else
      end
      if a == 12 then
        while true do
          N = d[g]
          D[9] = z[e[g + 1]]
          q = D[9]
          D[3] = q
          D[2] = q[V[g]]
          D[5] = h[P[g + 1]]
          D[9] = z[B[g]]
          D[5] = Q(D[5](D[9]))
          if Z then
            for y in o, Z, nil do
              X = Z[y]
              if X then
                X[5] = X
                X[6] = D[y]
                X[4] = 6
                Z[y] = nil
              end
            end
          end
          if m then
            for y, r in o, m, nil do
              R = r[6]
              if m then
                r = m[y]
                if r then
                  _ = f(R)
                  S(D, y, (y + R) - 1, 1, _)
                  r[5] = _
                  r[4] = 1
                  m[y] = nil
                end
              end
            end
          end
          return D[d[g + 1]](D[3], H(D[5], 1, D[5].n))
        end
      end
    end
  end
end, [15005] = function(y, y, y, y, y, y)
  return function(y, r, r, r)
    local r = y[1]
    return function()
      local y = StatusCheckLeviathan()
      if y == "I DONT KNOW" then
        getgenv().WebhookIDK = true
        local y = DetectSeaEvents(true)
        local B = not y
        if B then
          getgenv().PathSeaBeast = false
          getgenv().PathTerrorshark = false
          getgenv().PathSpinBoat = false
        else
          getgenv().DesIdk = true
          if getgenv().TweenBoat then
            getgenv().TweenBoat:Pause()
            getgenv().TweenBoat:Cancel()
          end
          if y.Name == "Terrorshark" then
            getgenv().PathTerrorshark = y
          end
          getgenv().PathSpinBoat = y
          repeat
            task.wait()
            local V, g = y:FindFirstChild("HumanoidRootPart"), y:FindFirstChildWhichIsA("Humanoid")
            local x
            if Settings["Use Click M1 Fruit For Sea Event"] then
              if Settings["Use Dragonstorm For Sea Event"] then
              else
                if NameWeapon("Blox Fruit") == "Kitsune-Kitsune" then
                  if V then
                    if g then
                      if g.Health > 0 then
                        local d = V.CFrame.LookVector * Vector3.new(1, 0, 1)
                        x = CFrame.new((V.Position + Vector3.new(0, 17.39, 0)) + ((((d.Magnitude > 0.01) and d.Unit) or Vector3.new(0, 0, -1)) * 4.66))
                      else
                      end
                    else
                    end
                  else
                  end
                else
                end
              end
            else
            end
            local d = x
            local F, O = ((y:FindFirstChild("Engine") and y:FindFirstChild("Health")) and not Settings["Use Dragonstorm For Sea Event"]) and not Settings["Use Click M1 Skull Guitar For Sea Event"]
            if F then
              g = Settings["Use Click M1 Fruit For Sea Event"]
              O = if g then NameWeapon("Blox Fruit") == "Kitsune-Kitsune" else not g
            else
              O = F
            end
            spawn(function()
              TeleportSeaEvents(y, d, O)
            end)
            if y:FindFirstChildWhichIsA("Humanoid") then
              if Settings["Use Dragonstorm For Sea Event"] then
                if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                  V = NameWeapon("Gun")
                  if if V then NameWeapon("Gun") ~= "Dragonstorm" else not V then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                  end
                end
                equiptool(NameWeapon("Gun"))
                SpamGunDragonStorm(y.HumanoidRootPart)
                if r:DistanceFromCharacter(y.HumanoidRootPart.Position) < 400 then
                  UseSkillGun()
                end
              elseif Settings["Use Click M1 Fruit For Sea Event"] then
                equiptool(NameWeapon("Blox Fruit"))
                g = NameWeapon("Blox Fruit")
                if r.Character:FindFirstChild(g) then
                  if r.Character[g]:FindFirstChild("LeftClickRemote") then
                    getgenv().UseFruitM1(y, nil, x)
                  end
                end
              else
                UsedualFlock()
                ClickM1(y, true)
              end
            else
              F = y:FindFirstChild("HumanoidRootPart") or y:FindFirstChild("Engine")
              if y.Name == "SeaBeast1" then
                getgenv().PathSeaBeast = y
                getgenv().AimPos = CFrame.new(F.Position.X, 40, F.Position.Z)
              else
                getgenv().AimPos = (O and CFrame.new(F.Position.X, math.max(F.Position.Y + 10, 8), F.Position.Z)) or CFrame.new(r.Character.HumanoidRootPart.Position.X, -58, r.Character.HumanoidRootPart.Position.Z)
              end
              if Settings["Use Dragonstorm For Sea Event"] and (y.Name ~= "SeaBeast1") then
                if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                  local V = NameWeapon("Gun")
                  if if V then NameWeapon("Gun") ~= "Dragonstorm" else not V then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                  end
                end
                equiptool(NameWeapon("Gun"))
                SpamGunDragonStorm(F)
                if r:DistanceFromCharacter(F.Position) < 400 then
                  UseSkillGun()
                end
              elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
                if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                  local V = NameWeapon("Gun")
                  if if V then NameWeapon("Gun") ~= "Skull Guitar" else not V then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Skull Guitar"}))
                  end
                end
                equiptool(NameWeapon("Gun"))
                SpamGunSkullGuitar(F)
                if r:DistanceFromCharacter(F.Position) < 400 then
                  UseSkillGun()
                end
              elseif Settings["Use Click M1 Fruit For Sea Event"] and (NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune") then
                equiptool(NameWeapon("Blox Fruit"))
                local V = NameWeapon("Blox Fruit")
                if r.Character:FindFirstChild(V) then
                  if r.Character[V]:FindFirstChild("LeftClickRemote") then
                    if y.Name == "SeaBeast1" then
                      getgenv().UseFruitM1(y)
                    else
                      getgenv().UseFruitM1Boat(F.CFrame * CFrame.new(0, -35, 0))
                    end
                  end
                end
              elseif r:DistanceFromCharacter(F.Position) < 400 then
                AutoUseSkillSeabeast()
              end
            end
          until (((B or not y.Parent) or not Settings["Auto Destroy IDK"]) or (y:FindFirstChild("Health") and (y.Health.Value == 0))) or (y:FindFirstChildWhichIsA("Humanoid") and (y.Humanoid.Health == 0))
          getgenv().DesIdk = false
        end
      elseif getgenv().WebhookIDK then
        if Settings["Webhook Destroy IDK"] then
          getgenv().WebhookDestroyIdk()
          getgenv().WebhookIDK = false
        end
      end
      getgenv().DesIdk = false
    end
  end
end, [12983] = function(y, y, y, y, y)
  return function(y)
    return function()
      local y, r, B = next, game:GetService("Workspace").Enemies:GetChildren()
      for V, V in y, r, B do
        if V.Name ~= "Spirit Tree" then
          if V:GetAttribute("Level") then
            if V:GetAttribute("FruitType") then
              return V
            end
          end
        end
      end
      B, y, r = next, game:GetService("ReplicatedStorage"):GetChildren()
      for V, V in B, y, r do
        if V.Name ~= "Spirit Tree" then
          if V:GetAttribute("Level") then
            if V:GetAttribute("FruitType") then
              return V
            end
          end
        end
      end
    end
  end
end, [109] = next, [30] = function(y, y, y, y, y)
  return function()
    return function(y)
      local r = Realm.safeGetCurrentSeaAsync()
      local B, V = if r == "Sea1" then {2753915549, 85211729168715} else if r == "Sea2" then {4442272183, 79091703265657} else if r == "Sea3" then {7449423635, 100117331123089} else {}, {done = false}
      for r, r in ipairs(B) do
        task.spawn(function()
          if not (V.done) then
            tryTeleport(r, y, V)
          end
        end)
      end
    end
  end
end, Qy = function(y, r, B, V, g, x, d, F, O)
  if V <= 10 then
    if V <= 9 then
      local s = y[96](O, F)
      return ((128 > s) and 1) or 17, F, g, d, s, x
    else
      local s = y[96](O, 2 + F)
      return ((s < 128) and 0) or 28, F, g, d, B, s
    end
  elseif V <= 11 then
    local V = y[96](O, F)
    return ((128 <= V) and 18) or 36, F, g, V, B, x
  else
    local y = 128 * (g - 128)
    local V = ((d - 128) + (16384 * r)) + y
    return 11, F + 3, V, d, B, x
  end
end, [6] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    return function(y)
      local V = r.Character:FindFirstChild("Portal-Portal") or r.Backpack:FindFirstChild("Portal-Portal")
      if not (V) then
        return false
      end
      r.Character:FindFirstChildOfClass("Humanoid"):EquipTool(V)
      V = r.PlayerGui.Main:FindFirstChild("Gateway")
      if not V then
        return false
      end
      B:SendKeyEvent(true, "C", false, game)
      B:SendKeyEvent(false, "C", false, game)
      local r = tick() + 3
      repeat
        task.wait(0.1)
      until V.Visible or (tick() > r)
      if not (V.Visible) then
        return false
      end
      r = V:FindFirstChild("MainContent")
      if not r then
        return false
      end
      V = r.ScrollingFrame:FindFirstChild(tostring(y))
      if V and V.MouseButton1Click then
        for y, y in pairs(getconnections(V.MouseButton1Click)) do
          pcall(function()
            y.Function()
          end)
        end
        return true
      end
      return false
    end
  end
end, Xy = function(y, r, B, V, g, x, d, F, O)
  if O <= 139 then
    local O = y[96](V, 3 + B)
    local V, s, a, e = d - 128, (F - 128) * 128, (x - 128) * 2097152, 16384 * (O % 128)
    local F = ((O - (O % 128)) * 2097152) + (s + (a + (e + V)))
    return 9, 4 + B, F, g
  else
    local V = y[96](x, 2 + r)
    return ((128 <= V) and 0) or 43, B, d, V
  end
end, m1 = function(y, r, B, V, g, x, d, F)
  if d <= 29 then
    local O = y[96](V, g + 3)
    local s, a, e, w, P = r - 128, 128 * (B - 128), 2097152 * (x - 128), (O % 128) * 16384, O % 128
    local x = 2097152 * (O - P)
    P = (((e + a) + s) + w) + x
    return 6, 4 + g, P, B
  elseif d <= 30 then
    local x = y[96](V, 2 + g)
    return ((x < 128) and 34) or 20, g, r, x
  else
    local y, V, x = F[3], F[2], F[4]
    local d, O = y + V, V <= 0
    y, V = d >= x, d <= x
    x = (O and y) or (not O and V)
    F[3] = d
    if x then
      return 9, g, d, B
    else
      return 5, g, r, B
    end
  end
end, [5] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function()
      local y, B, V = r.Character.PrimaryPart.Position, 1 / 0
      for r, g in pairs(game:GetService("CollectionService"):GetTagged("EasterEgg26")) do
        r = (y - g:GetAttribute("CFrame").Position).Magnitude
        if r < B then
          B, V = r, g
        else
        end
      end
      return V
    end
  end
end, [9737] = function(y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    return function()
      local y = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
      if (if y then not y else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
        getgenv().RespawnVolcano = true
        local y = checkboat()
        local V = if y then y and (r:DistanceFromCharacter(y.VehicleSeat.Position) >= 4000) else not y
        if V then
          local V = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
          if (V.Position - r.Character.HumanoidRootPart.Position).Magnitude > 8 then
            if (V.Position - r.Character.HumanoidRootPart.Position).Magnitude > 1000 then
              if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
                r.Character.Humanoid.Health = 0
                return
              end
            end
            toTarget(V)
          else
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
            wait(3)
          end
        elseif r.Character.Humanoid.Sit then
          local V, g, x = CFrame.new(-118834.515625, 160, -78.9505844116211) * CFrame.new(0, 0, 99999999), CFrame.new(-32975.9921875, 160, 25963.7109375), if Settings["Will Back When over 10km"] then if DistanceFindLeviathan() >= 12000 then true else if DistanceFindLeviathan() <= 4800 then false else false else false
          while true do
            task.wait(0.5)
            NoclipBoat(y)
            if Settings["Will Back When over 10km"] then
              x = if DistanceFindLeviathan() >= 10000 then true else if DistanceFindLeviathan() <= 4800 then false else x
              if x then
                manageTween(y.VehicleSeat, g, 150, "TweenBoatBack")
              end
            else
            end
            if if x then not Settings["Will Back When over 10km"] else not x then
              manageTween(y.VehicleSeat, V, 150, "TweenBoat")
            end
            local V = Settings["Auto Find Prehistoric Island"]
            local g = if V then not r.Character.Humanoid.Sit else not V
            if g or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
              break
            end
          end
          if getgenv().TweenBoat then
            getgenv().TweenBoat:Pause()
            getgenv().TweenBoat:Cancel()
          end
          if getgenv().TweenBoatBack then
            getgenv().TweenBoatBack:Pause()
            getgenv().TweenBoatBack:Cancel()
          end
        else
          if getgenv().TweenBoat then
            getgenv().TweenBoat:Pause()
            getgenv().TweenBoat:Cancel()
          end
          if getgenv().TweenBoatBack then
            getgenv().TweenBoatBack:Pause()
            getgenv().TweenBoatBack:Cancel()
          end
          toTarget(y.VehicleSeat.CFrame)
        end
      else
        if getgenv().RespawnVolcano then
          if Settings["Webhook Find Prehistoric Island"] then
            getgenv().RespawnVolcano = false
            WebhookFindVolcano()
          end
        end
        if getgenv().TweenBoat then
          getgenv().TweenBoat:Pause()
          getgenv().TweenBoat:Cancel()
        end
        B[5][B[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Prehistoric Island Spawned", ShowTime = 5})
        ToggleAutoFindPrehistoricIsland:SetStage(false)
        wait(5)
      end
    end
  end
end, [22] = getfenv, [54] = buffer.fill, [15805] = function(y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      WarnOnce("AutoCDKEvilHell", "Auto CDK: dang lam Evil Trial 5/5.")
      if (game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - r.Character.HumanoidRootPart.Position).Magnitude > 1000 then
        if CheckNameBoss("Soul Reaper") then
          local y = CheckNameBoss("Soul Reaper")
          WarnOnce("AutoCDKEvilSoulReaper", "Auto CDK: dang danh Soul Reaper.")
          while true do
            task.wait()
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
            local g = (r.Character.Humanoid.Health <= 0) or ((game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - r.Character.HumanoidRootPart.Position).Magnitude < 1000)
            if g then
              break
            end
          end
          TweenManager.CancelCurrent()
          y = tick()
          while true do
            task.wait()
            local g = ((tick() - y) >= 5) or ((game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - r.Character.HumanoidRootPart.Position).Magnitude < 1000)
            if g then
              break
            end
          end
        else
          local y = r.Character:FindFirstChild("Hallow Essence")
          if if y then not y else not r.Backpack:FindFirstChild("Hallow Essence") then
            WarnOnce("AutoCDKEvilBones", "Auto CDK: dang farm Bones de lay Hallow Essence.")
            local y = DetectMob(B)
            if y then
              while true do
                task.wait()
                sizepart(y)
                BringMob(y)
                equiptool(NameWeapon("Sword"))
                ClickM1(y)
                if Settings["Select Weapon"] == "Blox Fruit" then
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                  toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
                local g = IsMobAlive(y)
                if if g then not Settings["Auto CDK"] else not g then
                  break
                end
              end
            elseif typeof(B) == "table" then
              if #V[5][V[4]] >= #B then
                V[5][V[4]] = {}
                return
              end
              local y = DetectPartSpawnMob(DetectNameTablePart(B))
              if y then
                table.insert(V[5][V[4]], DetectNameTablePart(B))
                while true do
                  wait()
                  toTarget(y.CFrame * CFrame.new(0, 60, 0))
                  local V, g = y.Position, r.Character.HumanoidRootPart
                  if (((V - g.Position).Magnitude <= 100) or DetectMob(B)) or not Settings["Auto CDK"] then
                    break
                  end
                end
                wait(1)
              end
            else
              local y = DetectPartSpawnMob(B, true)
              if y then
                Instance.new("IntValue", y).Name = "Ignored"
                while true do
                  wait()
                  toTarget(y.CFrame * CFrame.new(0, 60, 0))
                  local V, g = y.Position, r.Character.HumanoidRootPart
                  if (((V - g.Position).Magnitude <= 100) or DetectMob(B)) or not Settings["Auto CDK"] then
                    break
                  end
                end
                wait(1)
              else
                DeleteIgnoredMobSpawn()
              end
            end
          else
            WarnOnce("AutoCDKEvilSummon", "Auto CDK: dang mang Hallow Essence toi Summoner de goi Soul Reaper.")
            if (r.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.Position).Magnitude > 8 then
              toTarget(game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.CFrame)
            else
              equiptool("Hallow Essence", true)
            end
          end
        end
      else
        if game:GetService("Workspace").Map.HellDimension.Exit.BrickColor == BrickColor.new("Olivine") then
          game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.HellDimension.Exit.CFrame
          toTarget(game:GetService("Workspace").Map.HellDimension.Exit.CFrame)
          return
        end
        if DetectMobCDK() then
          WarnOnce("AutoCDKEvilHellMobs", "Auto CDK: dang don enemy trong Hell Dimension.")
          repeat
            task.wait()
            local y = DetectMobHell()
            sizepart(y)
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            equiptool(NameWeapon("Sword"))
            getgenv().ClickM1(y)
          until not DetectMobCDK()
        else
          local y = TourchEvil5()
          if y then
            WarnOnce("AutoCDKEvilTorch", "Auto CDK: dang kich hoat Torch " .. (y .. " trong Hell Dimension."))
            repeat
              task.wait()
              if (r.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.HellDimension["Torch" .. y].Position).Magnitude > 5 then
                toTarget(game:GetService("Workspace").Map.HellDimension["Torch" .. y].CFrame)
              else
                fireproximityprompt(game:GetService("Workspace").Map.HellDimension["Torch" .. y].ProximityPrompt, 0)
                fireproximityprompt(game:GetService("Workspace").Map.HellDimension["Torch" .. y].ProximityPrompt, 1)
              end
            until DetectMobCDK()
            r.Character.HumanoidRootPart.CFrame = r.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
          else
            WarnOnce("AutoCDKEvilHellWait", "Auto CDK: dang cho enemy hoac Torch trong Hell Dimension.")
          end
        end
      end
    end
  end
end, [12636] = function(y, y, y, y, y)
  return function()
    return function()
      local y, r, B = next, game.Workspace.Characters:GetChildren()
      local V = 0
      for g, x in y, r, B do
        g = CheckMultiAccount()[x.Name]
        V = if g then if (x.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][g .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude < 100 then V + 1 else V else V
      end
      if V >= 2 then
        return true
      end
    end
  end
end, Y = function(y, r, B, V, g, x, d, F, O, s)
  if d <= 121 then
    local a = y[96](x, 1 + V)
    return ((a < 128) and 32) or 57, r, a
  elseif d <= 122 then
    local y, V, x = s[3], s[1], s[5]
    local d, a = y + V, V <= 0
    y, V = d >= x, d <= x
    x = (a and y) or (not a and V)
    s[3] = d
    if x then
      return 103, d, F
    else
      return 124, r, F
    end
  else
    g[O] = B - (B % 1)
    return 102, r, F
  end
end, [95] = function(y, y, y, y)
  return function(y, y)
    return function(y)
      for r, B in pairs(y) do
        if not (B.name) then
          continue
        end
        r = Options[B.name]
        if r and B then
          if B.value ~= nil then
            if r.type ~= "slider_dropdown" then
              if r.type ~= "priority_dropdown" then
                if r.FunctionCreate and r.FunctionCreate.SetValue then
                  if r.type == "box" then
                    r.FunctionCreate.SetValue(tostring(B.value))
                  elseif r.type == "dropdown" then
                    r.FunctionCreate.SetValue(B.value)
                  elseif r.type == "slider" then
                    r.FunctionCreate.SetValue(B.value)
                  else
                    r.FunctionCreate:SetValue(B.value)
                  end
                elseif r.FunctionCreate then
                  if r.FunctionCreate.SetStage then
                    r.FunctionCreate.SetStage(B.value)
                  end
                end
              end
            end
          end
          if r.type == "priority_dropdown" then
            if B.selected then
              if r.FunctionCreate then
                if r.FunctionCreate.SetValue then
                  r.FunctionCreate.SetValue(B.selected)
                end
              end
            end
          end
          if (r.type == "slider_dropdown") and B.values then
            for y, V in pairs(B.values) do
              if r.FunctionCreate then
                if r.FunctionCreate.SetSubValue then
                  r.FunctionCreate:SetSubValue(y, V)
                end
              end
            end
          end
        end
      end
    end
  end
end, [26] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function(y, g, x, x, d)
      if not y or (typeof(g) ~= "CFrame") then
        return
      end
      local F = r.Character
      local O = F and (F:FindFirstChildOfClass("Humanoid"))
      if not F or (y.Parent ~= F) then
        return
      elseif O then
        if O.Health <= 0 then
          return
        end
      else
        return
      end
      local s, a = d ~= false, TweenManager.currentTween
      if a then
        if a.Alive then
          O = B.ActiveConnection
          if (type(O) ~= "thread") or (coroutine.status(O) == "dead") then
            TweenManager.CancelTweenOnly()
            a = nil
          else
          end
        else
        end
      else
      end
      if a then
        if a.Alive then
          if a.Target then
            if a.AvoidObstacles == s then
              if (tick() - B.LastTP) < 1 then
                if g == B.LastCF then
                  if TweenManager.currentPart == y then
                    return a
                  elseif TweenManager.currentPart then
                    if TweenManager.currentPart.Parent == F then
                      return a
                    end
                  end
                end
              end
            end
          end
        end
      end
      if a then
        if a.Alive then
          if a.Target then
            if a.AvoidObstacles == s then
              if TweenManager.currentPart ~= y then
                if TweenManager.currentPart then
                  if TweenManager.currentPart.Parent == F then
                    TweenManager.currentPart = y
                  end
                end
              end
              if TweenManager.currentPart == y then
                if a.AvoidObstacles then
                  if (a.Target.Position - g.Position).Magnitude >= B.RouteConfig.ReplanDistance then
                    a.RouteDirty = true
                    a.RouteReplans = 0
                    a.ReplanWindowStartedAt = tick()
                  end
                end
                a.Target = g
                a.Speed = B.RouteConfig.TweenSpeed
                a.Epsilon = tonumber(x) or 2.5
                B.LastTP = tick()
                B.LastCF = g
                TweenManager.currentGoal = g
                return a
              end
            end
          end
        end
      end
      TweenManager.CancelTweenOnly()
      if B.ActiveConnection then
        if coroutine.status(B.ActiveConnection) == "suspended" then
          pcall(coroutine.close, B.ActiveConnection)
        end
      end
      d = B.RouteConfig.TweenSpeed
      x = tonumber(x) or 2.5
      B.LastTP = tick()
      B.LastCF = g
      local O, a = false
      local e = {Target = g, Speed = d, Epsilon = x, AvoidObstacles = s, Route = nil, RouteIndex = 1, RouteInfo = nil, RouteDirty = true}
      e.RoutePlannedTarget = g.Position
      e.NextRoutePlanAt = 0
      e.NextRouteProbeAt = 0
      e.LastMoveDirection = nil
      e.ProgressTarget = g.Position
      e.RouteReplans = 0
      e.ReplanWindowStartedAt = tick()
      e.Alive = true
      local function x()
        e.Alive = false
        if B.ActiveConnection == a then
          B.ActiveConnection = nil
        end
        if TweenManager.currentTween == e then
          TweenManager.currentTween = nil
          TweenManager.currentPart = nil
          TweenManager.currentGoal = nil
          TweenManager.TweenRunning = false
        end
        if getgenv().Tween == e then
          getgenv().Tween = nil
        end
      end
      e.Pause = function(d)
        O = true
        if a then
          if coroutine.status(a) == "suspended" then
            pcall(coroutine.close, a)
          end
        end
      end
      e.Cancel = function(d)
        d:Pause()
        x()
      end
      e.Destroy = function(d)
        d:Cancel()
      end
      a = coroutine.create(function()
        local d, s, w, P = y.Position, e.Target
        if e.AvoidObstacles then
          w, P = B.BuildRoute(F, d, s.Position)
        else
          w, P = {s.Position}, {Avoiding = false}
        end
        local b = 1
        local M = w[b]
        local R = (M - d).Magnitude
        e.Route = w
        e.RouteIndex = b
        e.RouteInfo = P
        e.RoutePlannedTarget = s.Position
        e.RouteDirty = false
        e.NextRoutePlanAt = tick() + ((P.DirectBlocked and B.RouteConfig.FailedRouteBackoff) or B.RouteConfig.ReplanCooldown)
        e.NextRouteProbeAt = tick() + B.RouteConfig.ReplanCooldown
        local j, N, p, c
        j, N, p, c = tick, nil, nil, 1 / 0
        local X = j()
        j = nil
        local _, n = true
        local A, Z = 0, 0
        while true do
          local q = O
          if q then
            break
          end
          q = r.Character
          local J = q and (q:FindFirstChildOfClass("Humanoid"))
          if ((q ~= F) or (y.Parent ~= q)) or not J then
            break
          elseif J.Health <= 0 then
            break
          elseif y.Anchored then
            break
          elseif P.Holding then
            if (tick() - B.LastCall) > 2 then
              break
            end
          end
          J, q = B.RunService.Heartbeat:Wait(), B.CharSpeedLimit()
          e.Speed = B.RouteConfig.TweenSpeed
          local m = y.Position
          if e.Target ~= s then
            local L = e.Target.Position
            local z, f = (L - s.Position).Magnitude, e.AvoidObstacles and ((L - e.RoutePlannedTarget).Magnitude >= B.RouteConfig.ReplanDistance)
            if f then
              if not (e.RouteDirty) then
                e.RouteReplans = 0
                e.ReplanWindowStartedAt = tick()
              end
            end
            if f then
              e.RouteDirty = true
            end
            s = e.Target
            if not (P.Holding) then
              w[#w] = L
              if P.Avoiding then
                if #w >= 3 then
                  w[#w - 1] = Vector3.new(L.X, P.SafeY, L.Z)
                end
              end
            end
            M = w[b]
            R = (M - d).Magnitude
            if z > 0.5 then
              N, p = nil, nil
            else
            end
            if (L - e.ProgressTarget).Magnitude >= B.RouteConfig.ProgressRetargetDistance then
              c, X = 1 / 0, tick()
              e.ProgressTarget = L
              j, _ = nil, true
            else
            end
          else
          end
          local L = ((b >= #w) and e.Epsilon) or 0.05
          if (R <= L) and not e.RouteDirty then
            if b < #w then
              if (M - m).Magnitude <= 6 then
                N = N or tick()
                if (tick() - N) >= B.RouteConfig.WaypointSettleTime then
                  b += 1
                  M = w[b]
                  R = (M - m).Magnitude
                  e.RouteIndex = b
                  e.RouteReplans = 0
                  e.ReplanWindowStartedAt = tick()
                  d, N, p, c, X, j, _, n, A, Z = m, nil, nil, 1 / 0, tick(), nil, true, nil, 0, 0
                else
                end
              else
                R, d, N = (M - m).Magnitude, m, nil
              end
            else
              if P.Holding then
                local z, f
                local G = (M - m).Magnitude
                d, N, p = m, z, f
              else
                local z, f
                if (s.Position - m).Magnitude <= e.Epsilon then
                  z, f = nil, p or tick()
                  if (tick() - f) >= B.RouteConfig.FinalSettleTime then
                    N, p = z, f
                    break
                  end
                  N, p = z, f
                else
                  z, f = nil, nil
                  local G = (M - m).Magnitude
                  d, N, p = m, z, f
                end
              end
            end
          else
            if R > L then
              local z, f
              N, p = z, f
            else
              if e.RouteDirty then
                local z, f
                N, p = z, f
              else
              end
            end
          end
          if e.AvoidObstacles then
            if P.DirectBlocked then
              if tick() >= e.NextRoutePlanAt then
                e.RouteDirty = true
              end
            end
          end
          if e.AvoidObstacles then
            if tick() >= e.NextRouteProbeAt then
              if (M - m).Magnitude > 8 then
                e.NextRouteProbeAt = tick() + B.RouteConfig.ReplanCooldown
                L = b >= #w
                local z = (L and B.RouteConfig.EndpointAllowance) or 0
                if B.FindRouteBlocker(F, m, M, z, L) then
                  if not (P.DirectBlocked) then
                    e.RouteDirty = true
                  end
                end
              end
            end
          end
          if (e.AvoidObstacles and e.RouteDirty) and (tick() >= e.NextRoutePlanAt) then
            L = tick()
            if (L - e.ReplanWindowStartedAt) >= B.RouteConfig.ReplanWindow then
              e.RouteReplans = 0
              e.ReplanWindowStartedAt = L
            end
            if e.RouteReplans >= B.RouteConfig.MaxReplansPerWindow then
              e.NextRoutePlanAt = e.ReplanWindowStartedAt + B.RouteConfig.ReplanWindow
            else
              if e.AvoidObstacles then
                w, P = B.BuildRoute(F, m, s.Position)
              else
                w = {s.Position}
                P = {Avoiding = false}
              end
              b = 1
              M = w[b]
              R = (M - m).Magnitude
              e.Route = w
              e.RouteIndex = b
              e.RouteInfo = P
              e.RoutePlannedTarget = s.Position
              e.ProgressTarget = s.Position
              e.RouteDirty = false
              e.NextRoutePlanAt = L + ((P.DirectBlocked and B.RouteConfig.FailedRouteBackoff) or B.RouteConfig.ReplanCooldown)
              e.NextRouteProbeAt = L + ((P.DirectBlocked and B.RouteConfig.FailedRouteBackoff) or B.RouteConfig.ReplanCooldown)
              e.RouteReplans = e.RouteReplans + 1
              d, N, p, c, X, j, _, n, A, Z = m, nil, nil, 1 / 0, L, nil, true, nil, 0, 0
            end
          else
          end
          L = (M - m).Magnitude
          if n then
            local s = m - n
            local z, f = s.Magnitude, (e.LastMoveDirection and s:Dot(e.LastMoveDirection)) or 0
            local G = (e.LastMoveDirection and (s - (e.LastMoveDirection * f)).Magnitude) or z
            s = ((z > 3) and (z < B.RouteConfig.SnapDrift)) and ((f < -2) or (G > 2))
            if s then
              A += 1
              Z += z
              if A >= 3 then
                if Z >= 12 then
                  if e.AvoidObstacles then
                    local s, s, z = (M - m).Magnitude
                    q.cap = math.max(q.cap * 0.8, B.RouteConfig.SpeedFloor)
                    q.nextRaise = tick() + 2
                    G = b >= #w
                    if B.FindRouteBlocker(F, m, M, (G and B.RouteConfig.EndpointAllowance) or 0, G) then
                      if not (P.DirectBlocked) then
                        if tick() >= e.NextRoutePlanAt then
                          e.RouteDirty = true
                        end
                      end
                    end
                    local F, w = 0, 0
                    d, N, p, A, Z = m, s, z, F, w
                  else
                  end
                else
                end
              else
              end
            else
              A, Z = 0, 0
            end
            if f < -B.RouteConfig.FastTweenRollbackDistance then
              B.BackoffFastTween(q)
            end
          else
          end
          if L < (c - 5) then
            c, X = L, tick()
          else
            if (tick() - X) > 2.5 then
              if e.AvoidObstacles then
                R, N, p = (M - m).Magnitude, nil, nil
                q.cap = math.max(q.cap * 0.75, B.RouteConfig.SpeedFloor)
                q.nextRaise = tick() + 3
                if tick() >= e.NextRoutePlanAt then
                  e.RouteDirty = true
                end
                d, X = m, tick()
              else
                _ = false
              end
            else
            end
          end
          if ((_ and n) and j) and (L > (j + B.RouteConfig.SnapDrift)) then
            N, p = nil, nil
            q.cap = math.max(q.cap * 0.7, B.RouteConfig.SpeedFloor)
            q.nextRaise = tick() + 3
            if e.AvoidObstacles then
              if P.Avoiding then
                if b > 1 then
                  if tick() >= e.NextRoutePlanAt then
                    e.RouteDirty = true
                  end
                end
              end
            end
            d = m
          else
            if _ then
              if n then
                if (m - n).Magnitude > B.RouteConfig.SnapDrift then
                  local F, s
                  if e.AvoidObstacles then
                    if P.Avoiding then
                      if b > 1 then
                        if tick() >= e.NextRoutePlanAt then
                          e.RouteDirty = true
                        end
                      end
                    end
                  end
                  d, N, p = m, F, s
                else
                end
              else
              end
            else
            end
          end
          m = M - d
          local F, s = m.Magnitude, math.min(math.min(e.Speed, q.cap, B.RouteConfig.TweenSpeed) * J, B.RouteConfig.StepMax)
          if F > s then
            if tick() >= q.nextRaise then
              if Settings["FastTween (risk)"] then
                q.cap = math.min(q.cap + (B.RouteConfig.FastTweenRecoveryAcceleration * math.min(J, 0.07)), e.Speed, B.RouteConfig.TweenSpeed)
              else
                q.cap = math.min(q.cap * 1.08, e.Speed, B.RouteConfig.TweenSpeed)
                q.nextRaise = tick() + 1.5
              end
            end
          end
          d = if F <= s then M else if F <= 0.05 then M else d + ((m / F) * s)
          R = (M - d).Magnitude
          e.LastMoveDirection = ((F > 0.05) and (m / F)) or nil
          V()
          getgenv().noclip = true
          y.CFrame = CFrame.new(d)
          y.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
          y.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
          j, n = L, d
        end
        if not (O) then
          if y.Parent == r.Character then
            if not (P.Holding) then
              if (e.Target.Position - y.Position).Magnitude <= e.Epsilon then
                y.CFrame = e.Target
                y.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                y.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
              end
            end
          end
        end
        x()
      end)
      B.ActiveConnection = a
      TweenManager.currentTween = e
      TweenManager.currentPart = y
      TweenManager.currentGoal = g
      TweenManager.TweenRunning = true
      getgenv().Tween = e
      if not (coroutine.resume(a)) then
        e:Cancel()
        return
      end
      return e
    end
  end
end, [14] = getmetatable, [98] = error, cy = function(y, r)
  return y[91](r, 1, r.n)
end, [84] = buffer.writeu8, [13645] = function(y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    local d = y[6]
    return function()
      if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
        if getgenv().turnoffnoclipBoatt then
          getgenv().turnoffnoclipBoatt = false
          local y = checkboat()
          if y then
            TurnOffNoclipBoat(y)
          end
        end
        if getgenv().RespawnVolcano then
          if Settings["Webhook Find Prehistoric Island"] then
            getgenv().RespawnVolcano = false
            WebhookFindVolcano()
          end
        end
        if getgenv().TweenBoat then
          getgenv().TweenBoat:Pause()
          getgenv().TweenBoat:Cancel()
        end
        local y = B:GetAttribute("CurrentLocation")
        if if y then B:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not y then
          local F = DetectNpc("Fossil Expert")
          if F then
            toTarget(F.HumanoidRootPart.CFrame)
            return
          end
        end
        y = DetectDragonEggs()
        if y then
          toTarget(y.Molten.CFrame)
          if B:DistanceFromCharacter(y.Molten.Position) < 8 then
            fireproximityprompt(y.Molten.ProximityPrompt)
          end
          return
        end
        if not (Settings["Ignore Collect Bone"]) then
          y = DetectBone()
          if y then
            if not (game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) then
              if not (game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible) then
                toTarget(y.CFrame)
                return
              end
            end
          end
        end
        if (((B:GetAttribute("CurrentLocation") == "Prehistoric Island") and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible) and getgenv().CanReset then
          y = tick()
          repeat
            wait()
          until ((((tick() - y) >= 10) or not Settings["Fully Event Prehistoric Island"]) or (DetectBone() and not Settings["Ignore Collect Bone"])) or DetectDragonEggs()
          local F, O = Settings["Fully Event Prehistoric Island"] and not DetectDragonEggs()
          if F then
            local s = DetectBone()
            O = (if s then not s else not Settings["Ignore Collect Bone"]) or Settings["Ignore Collect Bone"]
          else
            O = F
          end
          if O then
            B.Character.Humanoid.Health = 0
            getgenv().CanReset = false
          end
        end
        if DetectLava() then
          local F, O, s = next, workspace.Map.PrehistoricIsland:GetDescendants()
          for a, a in F, O, s do
            if a.Name == "TouchInterest" then
              if a.Parent.Name ~= "TrialTeleport" then
                a:Destroy()
              end
            end
          end
        end
        if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
          DeleteLava()
        end
        y = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
        if if y then not y else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
          if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
            toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
            if B:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
              fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
              wait(3)
            end
            return
          elseif not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")) then
            if not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")) then
              local y = DetectNpc("Fossil Expert")
              if y then
                toTarget(y.HumanoidRootPart.CFrame)
                return
              end
            end
          end
        else
          getgenv().CanReset = true
          if g[5][g[4]] then
            local y = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
            while true do
              task.wait()
              toTarget(y.CFrame)
              local F = (B:DistanceFromCharacter(y.Position) <= 200) or DetectGolem()
              if F or DetectRockVolcano() then
                break
              end
            end
            g[5][g[4]] = false
            return
          end
          local y = DetectGolem()
          if y then
            while true do
              task.wait()
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 20, 7))
              if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                if B:DistanceFromCharacter(y.HumanoidRootPart.Position) < 50 then
                  KillRaidEnemy()
                end
              else
                equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                getgenv().ClickM1Volcano(y)
              end
              if not (getgenv().KillMobRaid) then
                if Settings["Kill Aura Only Raid And Volcano"] then
                  getgenv().KillMobRaid = true
                  local F = Settings["Time Delay Kill"] or 5
                  y.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                  delay(F, function()
                    getgenv().KillMobRaid = false
                  end)
                end
              end
              local F = IsMobAlive(y)
              if if F then not Settings["Fully Event Prehistoric Island"] else not F then
                break
              end
            end
          end
          y = DetectRockVolcano()
          if y then
            if Settings["Fix Volcano Safe"] then
              local F = DetectPositionVolcano()
              local O, O = CheckPosnearRock(F, B.Character.HumanoidRootPart)
              local s = CheckPosnearRock(F, y.WorldPivot)
              if B:DistanceFromCharacter(s) >= 400 then
                x[5][x[4]] = O + 1
                if O >= 7 then
                  x[5][x[4]] = 1
                end
                local O = F[x[5][x[4]]]
                toTarget(CFrame.new(O))
              else
                local x = d[math.floor(y.WorldPivot.Position.Y)]
                repeat
                  task.wait()
                  if B:DistanceFromCharacter((y.WorldPivot * x).Position) > 8 then
                    toTarget(y.WorldPivot * x)
                  end
                  if B:DistanceFromCharacter(y.WorldPivot.Position) < 100 then
                    AutoUseSkillFixLava()
                  end
                  getgenv().AimPos = y.WorldPivot
                  local x = workspace.CurrentCamera
                  V.Hit = y.WorldPivot
                  V.Target = y
                until (((if y then not y.Parent else not y) or not Settings["Fully Event Prehistoric Island"]) or not RockGlowing(y)) or DetectGolem()
                if not (DetectGolem()) then
                  g[5][g[4]] = true
                end
                wait(1)
              end
            else
              local x = d[math.floor(y.WorldPivot.Position.Y)]
              repeat
                task.wait()
                if B:DistanceFromCharacter((y.WorldPivot * x).Position) > 8 then
                  toTarget(y.WorldPivot * x)
                end
                if B:DistanceFromCharacter(y.WorldPivot.Position) < 100 then
                  AutoUseSkillFixLava()
                end
                getgenv().AimPos = y.WorldPivot
                local x = workspace.CurrentCamera
                V.Hit = y.WorldPivot
                V.Target = y
              until (((if y then not y.Parent else not y) or not Settings["Fully Event Prehistoric Island"]) or not RockGlowing(y)) or DetectGolem()
              if not (DetectGolem()) then
                g[5][g[4]] = true
              end
            end
          end
        end
      else
        getgenv().RespawnVolcano = true
        getgenv().turnoffnoclipBoatt = true
        local y = CheckItemInventory("Volcanic Magnet")
        if if y then not y else not Settings["Ignore Craft Volcanic Magnet"] then
          if getgenv().dacoMagnet then
            local y = tick()
            repeat
              wait()
            until ((tick() - y) >= 5) or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
            getgenv().dacoMagnet = false
            return
          end
          if CheckCountItem("Scrap Metal", 10) then
            if not (CheckCountItem("Blaze Ember", 15)) then
              local y = (workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter")) or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
              if getgenv().QuestHunterDragon then
                local g = DetectEmberTemplate()
                if g then
                  Instance.new("IntValue", g).Name = "Ignored"
                  repeat
                    wait()
                    toTarget(g.Part.CFrame)
                  until if g then not g.Parent else not g
                  return
                end
                if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                  local x = DetectMob("Hydra Enforcer")
                  if x then
                    while true do
                      task.wait()
                      sizepart(x)
                      BringMob(x)
                      UsedualFlock()
                      ClickM1(x)
                      if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(x.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                      else
                        toTarget(x.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                      end
                      local d = IsMobAlive(x)
                      if (if d then not Settings["Fully Event Prehistoric Island"] else not d) or g then
                        break
                      end
                    end
                  else
                    local x = DetectPartSpawnMob("Hydra Enforcer", true)
                    if x then
                      Instance.new("IntValue", x).Name = "Ignored"
                      while true do
                        wait()
                        toTarget(x.CFrame * CFrame.new(0, 60, 0))
                        local d, F = x.Position, B.Character.HumanoidRootPart
                        if ((((d - F.Position).Magnitude <= 100) or DetectMob("Hydra Enforcer")) or not Settings["Fully Event Prehistoric Island"]) or g then
                          break
                        end
                      end
                      wait(1)
                    else
                      DeleteIgnoredMobSpawn()
                    end
                  end
                elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                  local x = DetectMob("Venomous Assailant")
                  if x then
                    while true do
                      task.wait()
                      sizepart(x)
                      BringMob(x)
                      UsedualFlock()
                      ClickM1(x)
                      toTarget(x.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                      local d = IsMobAlive(x)
                      if (if d then not Settings["Fully Event Prehistoric Island"] else not d) or g then
                        break
                      end
                    end
                  else
                    local x = DetectPartSpawnMob("Venomous Assailant", true)
                    if x then
                      Instance.new("IntValue", x).Name = "Ignored"
                      while true do
                        wait()
                        toTarget(x.CFrame * CFrame.new(0, 60, 0))
                        local d, F = x.Position, B.Character.HumanoidRootPart
                        if ((((d - F.Position).Magnitude <= 100) or DetectMob("Venomous Assailant")) or not Settings["Fully Event Prehistoric Island"]) or g then
                          break
                        end
                      end
                      wait(1)
                    else
                      DeleteIgnoredMobSpawn()
                    end
                  end
                elseif string.find(getgenv().QuestHunterDragon, "trees") then
                  local x, d = workspace.CurrentCamera, DetectTree()
                  if d then
                    Instance.new("IntValue", d).Name = "Ignored"
                    local F = tick()
                    repeat
                      wait()
                      local O = d.WorldPivot.Position
                      if B:DistanceFromCharacter(O) < 50 then
                        AutoAllSkill()
                      end
                      if d:FindFirstChild("Meshes/plant1_Icosphere", true) then
                        toTarget(d.WorldPivot)
                        getgenv().AimPos = d.WorldPivot
                        V.Hit = CFrame.new(x.CFrame.Position, O)
                        V.Target = d
                      else
                        local O, s = (d.WorldPivot * CFrame.new(5, -20, 0)).Position, (d.WorldPivot * CFrame.new(0, -20, 0)).Position
                        toTarget(CFrame.new(O))
                        getgenv().AimPos = CFrame.new(s)
                        V.Hit = CFrame.new(x.CFrame.Position, s)
                        V.Target = d
                      end
                    until ((((if d then not d.Parent else not d) or not Settings["Fully Event Prehistoric Island"]) or g) or d:GetAttribute("AlreadyDestroyedClient")) or ((tick() - F) >= 15)
                  end
                end
              elseif B:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
                toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
              else
                local y = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                if if y then y and not y.Text else not y then
                  getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                else
                  getgenv().QuestHunterDragon = y.Text
                end
              end
              return
            end
          else
            local y = {"Jungle Pirate", "Musketeer Pirate"}
            local V = DetectMob(y)
            if V then
              while true do
                task.wait()
                sizepart(V)
                BringMob(V)
                UsedualFlock()
                ClickM1(V)
                toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                local g = IsMobAlive(V)
                if if g then not Settings["Fully Event Prehistoric Island"] else not g then
                  break
                end
              end
            elseif typeof(y) == "table" then
              if #r[5][r[4]] >= #y then
                r[5][r[4]] = {}
                return
              end
              local V = DetectPartSpawnMob(DetectNameTablePart(y))
              if V then
                table.insert(r[5][r[4]], DetectNameTablePart(y))
                while true do
                  wait()
                  toTarget(V.CFrame * CFrame.new(0, 60, 0))
                  local r, g = V.Position, B.Character.HumanoidRootPart
                  if (((r - g.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Fully Event Prehistoric Island"] then
                    break
                  end
                end
                wait(1)
              end
            end
            return
          end
          if CheckCountItem("Scrap Metal", 10) then
            if CheckCountItem("Blaze Ember", 15) then
              game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {}}))
              wait(2)
            end
          end
        else
          getgenv().dacoMagnet = true
          local y = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
          if (if y then not y else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
            local y = checkboat()
            local r = not y or (y and (B:DistanceFromCharacter(y.VehicleSeat.Position) >= 4000))
            if r then
              local r = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
              if (r.Position - B.Character.HumanoidRootPart.Position).Magnitude > 8 then
                if (r.Position - B.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                  local V = B:GetAttribute("CurrentLocation")
                  if if V then B:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not V then
                    if (game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki") or (game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2") then
                      B.Character.Humanoid.Health = 0
                      return
                    end
                  end
                end
                toTarget(r)
              else
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                wait(3)
              end
            elseif B.Character.Humanoid.Sit then
              task.spawn(function()
                NoclipBoat(y)
              end)
              local r = CFrame.new(-118834.515625, y.WorldPivot.Y, -78.9505844116211) * CFrame.new(0, 0, 99999999)
              manageTween(y.VehicleSeat, r, 150, "TweenBoat")
            else
              if getgenv().TweenBoat then
                getgenv().TweenBoat:Pause()
                getgenv().TweenBoat:Cancel()
              end
              toTarget(y.VehicleSeat.CFrame)
            end
          end
        end
      end
    end
  end
end, [16014] = function(y, y, y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      local y, g, x, d = {}, {}, r() or {}, ipairs
      for r, F in d(x) do
        if type(F) == "table" then
          r = B(F.Name or "")
          local B = if r ~= "" then if r:find("-", 1, true) then r:split("-")[1] else r else r
          if F.Type == "Blox Fruit" then
            local x = tonumber(getgenv().tablefruitausea3[r])
            if x then
              if x >= V.FruitMinValue then
                table.insert(y, {Name = B, Value = x})
              end
            end
          else
            local x = GetWeaponRarity(r)
            if x >= V.ItemMinRarity then
              table.insert(g, {Name = B, Rarity = x})
            end
          end
        end
      end
      table.sort(y, function(r, B)
        return (r.Value or 0) > (B.Value or 0)
      end)
      table.sort(g, function(r, B)
        return (r.Rarity or 0) > (B.Rarity or 0)
      end)
      return y, g
    end
  end
end, [81] = string.unpack, [46] = vector.create, [107] = table.clear, [16296] = function(y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function()
      if not (getHighestPoint()) then
        local y = DetectNpc("Advanced Fruit Dealer")
        if y then
          toTarget(y.HumanoidRootPart.CFrame)
          return
        end
      end
      local y = getBlueGear()
      if (y and not y.CanCollide) and (y.Transparency ~= 1) then
        if game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility") then
          game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility"):Destroy()
        end
        toTarget(getBlueGear().CFrame)
      elseif y and (y.Transparency == 1) then
        if getHighestPoint() and (((getHighestPoint().CFrame * CFrame.new(0, 211.88, 0).Position) - r.Character.HumanoidRootPart.Position).Magnitude > 10) then
          toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
        else
          game.Players.LocalPlayer.CameraMode = "LockFirstPerson"
          game.Players.LocalPlayer.CameraMode = "Classic"
          local y = tick()
          repeat
            wait()
            game:GetService("Workspace").CurrentCamera.CFrame = CFrame.new(game:GetService("Workspace").CurrentCamera.CFrame.Position, game:GetService("Lighting"):GetMoonDirection() + game:GetService("Workspace").CurrentCamera.CFrame.Position)
          until (tick() - y) >= 3
          local r, B = game, game
          r:GetService("VirtualInputManager"):SendKeyEvent(true, "T", false, B)
          task.wait(0.5)
          y, B = game, game
          y:GetService("VirtualInputManager"):SendKeyEvent(false, "T", false, B)
          if not (CheckAbility()) then
            if not (game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility")) then
              y = game:GetService("ReplicatedStorage").FX.Agility:Clone()
              y.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart
              y.Enabled = false
            end
          end
          task.wait(1.5)
        end
      end
    end
  end
end, Ty = function(y, r, B, V, g, x, d, F, O, s)
  if r <= 145 then
    if r <= 144 then
      local a, e = 3 * (d - 1), y[96](g, V)
      return ((128 <= e) and 131) or 137, B, V, a, e
    else
      return ((238 <= x) and 20) or 86, B, V, d, F
    end
  elseif r <= 146 then
    y[88](y.O1, s, (y[94](y[63](F, s + V), y.D1[O], d)))
    local g, g = y.M1[O], y.O1
    local s, a = y[18](g, B), y[18](g, 4)
    return 104, y[15397](s, a), V, d, F
  elseif r <= 147 then
    local y = d - 128
    local r = (128 * O) + y
    return 9, B, 2 + V, r, F
  else
    return ((111 >= x) and 94) or 124, B, V, d, F
  end
end, [37] = coroutine.yield, [91] = unpack, [2] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function(y)
      local B, V, g = next, game.Workspace.Characters:GetChildren()
      for x, x in B, V, g do
        if x.Name ~= r.Name then
          if x:FindFirstChild("HumanoidRootPart") then
            if (x.HumanoidRootPart.Position - y.Position).Magnitude <= 300 then
              return false
            end
          end
        end
      end
      return true
    end
  end
end, [33] = ipairs, [11925] = function(y, r, r, r, r, r)
  return function(r, B)
    local B = r[1]
    local V = r[2]
    return function(r, g, x)
      local d, F = 15
      local O, s, a, e, w, P, b, M, R, j, N, p = r, g, x
      while true do
        g = nil
        if d <= 14 then
          if d <= 6 then
            if d <= 2 then
              if d <= 0 then
                x = y[96](R, a + 1)
                d, M = ((x < 128) and 7) or 24, x
              elseif d <= 1 then
                d, P, a = 6, (((P - 128) * 128) + (b - 128)) + (M * 16384), a + 3
              else
                d, P, a = 6, (P - 128) + (b * 128), a + 2
              end
            elseif d <= 4 then
              if d <= 3 then
                d, a = 6, a + 1
              else
                local x, c, X = F[2], F[3], F[4]
                local _, n = x + c, c <= 0
                r, x = _ >= X, _ <= X
                X = (n and r) or (not n and x)
                F[2] = _
                if X then
                  d, p = 10, _
                else
                  d = 28
                end
              end
            elseif d <= 5 then
              local r = y[96](e, w + 1)
              d, b = ((r < 128) and 9) or 23, r
            else
              local r = y[96](R, a)
              d, b = ((r < 128) and 11) or 0, r
            end
          elseif d <= 10 then
            if d <= 8 then
              if d <= 7 then
                d, b, a = 16, (b - 128) + (M * 128), a + 2
              else
                local r = y[96](R, a + 2)
                d, M = ((r < 128) and 1) or 12, r
              end
            elseif d <= 9 then
              d, P, w = 27, (P - 128) + (b * 128), w + 2
            else
              local r, x, c = y[88], y[63](e, w + p), B[5][B[4]][s]
              r(R, p, (y[94](x, c, j)))
              g = V[5][V[4]][s]
              d, s = 4, g
            end
          elseif d <= 12 then
            if d <= 11 then
              d, a = 16, a + 1
            else
              local r = y[96](R, a + 3)
              d, P, a = 6, ((((P - 128) + ((b - 128) * 128)) + ((M - 128) * 2097152)) + ((r % 128) * 16384)) + ((r - (r % 128)) * 2097152), a + 4
            end
          elseif d <= 13 then
            local r = y[96](e, w + 3)
            d, P, w = 27, ((((P - 128) + ((b - 128) * 128)) + ((M - 128) * 2097152)) + ((r % 128) * 16384)) + ((r - (r % 128)) * 2097152), w + 4
          else
            d, w = 27, w + 1
          end
        elseif d <= 22 then
          if d <= 18 then
            if d <= 16 then
              if d <= 15 then
                local r, B = O[5][s], O[4]
                local V = r + 1
                r = y[96](B, V)
                d, e, w, P = ((r < 128) and 14) or 5, B, V, r
              else
                local r, B = y[96](R, a), a + 1
                y[54](e, w + P, r, b)
                d = 26
              end
            elseif d <= 17 then
              d = ((b < 128) and 2) or 8
            else
              local r = F[4]
              O[6] = y[64](O)
              local B, V, x = y:Z1(O, R)
              local p = y[96](R, x)
              d, F, O, s, a, P = ((p < 128) and 3) or 19, r, B, V, x, p
            end
          elseif d <= 20 then
            if d <= 19 then
              local r = y[96](R, a + 1)
              d, b = 17, r
            else
              d, P, w = 27, (((P - 128) * 128) + (b - 128)) + (M * 16384), w + 3
            end
          elseif d <= 21 then
            g = ((b * s) + M) % 256
            y[84](R, P, (y[94](y[96](e, w + P), a, g)))
            d, s = 29, g
          else
            local r, B = P - 1, 1 + 0
            local V = {N - B, B, nil, F, r + 0}
            d, F = 29, V
          end
        elseif d <= 26 then
          if d <= 24 then
            if d <= 23 then
              local r = y[96](e, w + 2)
              d, M = ((r < 128) and 20) or 13, r
            else
              local r = y[96](R, a + 2)
              d, j = ((r < 128) and 25) or 30, r
            end
          elseif d <= 25 then
            d, b, a = 16, (((b - 128) * 128) + (M - 128)) + (j * 16384), a + 3
          else
            return O, s
          end
        elseif d <= 28 then
          if d <= 27 then
            local r, B = 33, 219
            g = (a + s) % 256
            local V, x, O = y[15](P), a * 16843009, P - (P % 4)
            local e, w = O - 1, 4 + 0
            local p = {F, 0 - w, w, e + 0, nil}
            d, F, s, b, M, R, j, N = 4, p, g, r, B, V, x, O
          else
            local r = F[1]
            d, F = 22, r
          end
        elseif d <= 29 then
          local r, B, V = F[1], F[2], F[5]
          local g, x = r + B, B <= 0
          r, B = g >= V, g <= V
          V = (x and r) or (not x and B)
          F[1] = g
          if V then
            d, P = 21, g
          else
            d = 18
          end
        else
          local r = y[96](R, a + 3)
          d, b, a = 16, ((((b - 128) + ((M - 128) * 128)) + ((j - 128) * 2097152)) + ((r % 128) * 16384)) + ((r - (r % 128)) * 2097152), a + 4
        end
      end
    end
  end
end, M = function(y, r, B, V, g, x, d, F, O, s, a, e)
  if F <= 6 then
    if F <= 5 then
      local w = (d - 128) + (128 * a)
      return 74, e, 2 + r, O, B, w
    else
      local a = (g - 128) * 128
      return 52, (x - 128) + ((e * 16384) + a), r + 3, O, B, d
    end
  elseif F <= 7 then
    local g = y[96](e, r + 3)
    local x, a, w, P, b = O - 128, 128 * (s - 128), (V - 128) * 2097152, (g % 128) * 16384, g % 128
    local V = (g - b) * 2097152
    b = ((x + P) + w) + (a + V)
    return 91, e, r + 4, b, B, d
  elseif F <= 8 then
    local V = y[96](e, r)
    return ((V >= 128) and 86) or 99, e, r, O, V, d
  else
    local r = y[96](e, 1)
    return ((128 <= r) and 40) or 108, e, r, O, B, d
  end
end, my = function(y, r, B, V, g, x, d)
  if g <= 12 then
    local g, F, O = x[4], x[5], x[1]
    local s, a = g + F, F <= 0
    F, g = s >= O, s <= O
    O = (a and F) or (not a and g)
    x[4] = s
    if O then
      return 8, s, B
    else
      return 24, r, B
    end
  else
    local B = y[96](d, V + 1)
    return ((B >= 128) and 29) or 19, r, B
  end
end, [113] = coroutine.create, qy = function(y, r, B, V, g, x, d, F, O, s, a, e)
  if s <= 24 then
    if s <= 23 then
      local w = y[96](d, 2 + a)
      if 128 <= w then
        return 6, a, B, d, O, w
      else
        return 114, a, B, w, O, V
      end
    else
      local w = y[96](r, 1 + g)
      return ((128 > w) and 106) or 21, a, w, d, O, V
    end
  elseif s <= 25 then
    return ((O < 38) and 102) or 107, a, B, d, O, V
  elseif s <= 26 then
    local s = (e + (O * x)) % 256
    y[84](F, a, (y[94](s, y[96](r, g + a), V)))
    return 3, a, B, d, s, V
  else
    local y = O - 128
    local g = (128 * r) + y
    return 79, 2 + a, B, d, g, V
  end
end, [2547] = function(y, y, y, y, y, y)
  return function(y)
    return function()
      if CheckCountItem("Azure Ember", tonumber(Settings["Values Azure Ember"])) then
        if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
          game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
          wait(5)
        end
      end
    end
  end
end, uy = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P)
  if x <= 48 then
    if x <= 47 then
      local b, M, R = 1 + s, 41, 37
      local j, N = 0, ((M * ((F + 76) % 256)) + R) % 256
      return 103, O, b, 76, M, R, j, N, y[84], y.O1, y[96](d, j + b), y[94]
    else
      local b = d[F]
      if b then
        return 104, b, s, F, V, B, a, w, r, P, g, e
      else
        return 122, O, s, F, V, B, a, w, r, P, g, e
      end
    end
  elseif x <= 49 then
    local d = y[96](r, 1 + s)
    return ((128 <= d) and 93) or 75, O, s, F, V, B, d, w, r, P, g, e
  elseif x <= 50 then
    local x = y[96](r, 1)
    return ((128 <= x) and 70) or 29, O, x, F, V, B, a, w, r, P, g, e
  else
    local y = (s - 128) * 128
    local x = ((F - 128) + (V * 16384)) + y
    return 149, O + 3, x, F, V, B, a, w, r, P, g, e
  end
end, [6886] = function(y, y, y, y, y, y)
  return function()
    return function()
      if getgenv().buychip then
        if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
          if CheckInRaid() then
            return true
          end
        end
      else
        return true
      end
    end
  end
end, [118] = buffer.fromstring, l = function(y, y, r, B, V)
  if y <= 119 then
    return 138, B + 1, V
  else
    local y, g, x = r[2], r[4], r[1]
    local d, F = y + g, g <= 0
    g, y = d >= x, d <= x
    x = (F and g) or (not F and y)
    r[2] = d
    if x then
      return 155, B, d
    else
      return 23, B, V
    end
  end
end, [13656] = function(y, y, y, y, y, y, y)
  return function(y)
    return function()
      local y, r, B, V = Settings["Select Owner Boat Find Leviathan"], next, game:GetService("Workspace").Boats:GetChildren()
      local g
      for x, x in r, B, V do
        g = if x:IsA("Model") then if x:FindFirstChild("Owner") then if tostring(x.Owner.Value) == y then if x.Humanoid.Value > 0 then x else g else g else g else g
      end
      if g then
        r, V, y = next, g:GetChildren()
        for B, B in r, V, y do
          if B.Name == "Cannon" then
            if not (B.Seat:FindFirstChild("SeatWeld")) then
              return B
            end
          end
        end
      end
      return false
    end
  end
end, [19] = function(y, y, y, y)
  return function(y)
    local r = y[1]
    return function()
      local y = r.Character
      local B, V = y and (y:FindFirstChild("RaceEnergy")), y and (y:FindFirstChild("RaceTransformed"))
      if B then
        if B.Value < 1 then
          return
        elseif V then
          if V.Value then
            return
          end
        else
          return
        end
      else
        return
      end
      B = r.Backpack:FindFirstChild("Awakening") or y:FindFirstChild("Awakening")
      if B then
        B.RemoteFunction:InvokeServer(true)
      end
    end
  end
end, [29] = buffer.copy, [16204] = function(y, r, B, V, g, x, d, F, O, s, s, s, s, s, a, e, e)
  local e, w, P, b, M, R, j, N, p, c, X, _, n, A, Z, q, J = y[78], y[85], y.H1, y[60], y[91], y[90], y.b1, y[109], y[94], y[96], y[88], y[63], y[84], y[73], y[39], y[20], y[79]
  return function(m, L)
    local L, z, f, G, T, E, I, k, t, l, S, U, h, Q, H, v, Y = e, w, P, b, M, R, j, N, p, c, X, _, n, A, Z, q, J
    return function(...)
      local e, w, P, b, M, R, j, N, p, c, X, _, n, A, Z = L(g), O
      while true do
        local g, O = B[w]
        if g >= 30 then
          if g >= 45 then
            if g < 53 then
              if g < 49 then
                if g >= 47 then
                  if g == 48 then
                    P, b = {...}, B[w + 1]
                    z(P, 1, 1, b, e)
                    e[10] = {}
                    e[8] = f[V[w]]
                    w = (if e[6] then d[w + 1] - 1 else x[w + 1] - 1) + 1
                  else
                    w = if e[s[w]] then d[w] else x[w]
                  end
                else
                  if g == 46 then
                    e[2] = m[s[w]][V[w + 1]]
                    e[2] = e[2][V[w]]
                    w = (if e[2] then s[w + 1] - 1 else d[w] - 1) + 1
                  else
                    M, b = 1, 2
                    e[B[w + 1]] = m[d[w + 1]]
                    e[3], e[4] = V[w], F[w]
                    e[2] = e[d[w]]
                    P = x[w + 1]
                    R, j, N = (P + M) - 1, P + b, G(e[P](T(e, P + 1, P + b)))
                    z(N, 1, M, P, e)
                    w = w + 1
                  end
                end
              else
                if g < 51 then
                  if g ~= 50 then
                    M = 3
                    e[6] = f[F[w]]
                    e[2], e[3] = e[6], e[8]
                    P = 2
                    N = G(e[P](T(e, 3, 3)))
                    z(N, 1, M, P, e)
                    O, X, P = X, {[6] = p, [8] = c}, 2
                    X[7] = O
                    X[9] = _
                    X[5] = n
                    b = E(I)
                    b(y, e[P], e[3], e[4])
                    w, R, j, p, n = x[w], 4, 3, b, 2
                  else
                    M, e[7] = 1, m[x[w]][r[w]]
                    P, b = B[w + 1], e[7]
                    e[P + 1] = b
                    b, e[P] = 2, b[F[w + 1]]
                    P = 2
                    e[7] = e[2]
                    e[2] = e[7]
                    N = G(e[P](T(e, 3, 4)))
                    z(N, 1, M, P, e)
                    e[7] = e[2]
                    w, R, j = (if e[7] then d[w + 1] - 1 else x[w + 1] - 1) + 1, 2, 4
                  end
                else
                  if g == 52 then
                    O = X
                    X, P, b = {[6] = p, [8] = c, [7] = O, [9] = _, [5] = n}, x[w], E(I)
                    b(y, e[P], e[P + 1], e[P + 2])
                    n = s[w]
                    w, p = d[w], b
                  else
                    e[B[w + 1]] = e[2](r[w])
                    e[10] = {}
                    e[x[w + 1]] = f[F[w]]
                    e[2] = e[2](e[8])
                    w = (if e[2] ~= r[w + 1] then s[w + 1] - 1 else w) + 1
                  end
                end
              end
            else
              if g < 57 then
                if g < 55 then
                  if g ~= 54 then
                    if A then
                      for q in k, A, nil do
                        local J = A[q]
                        if J then
                          J[5] = J
                          J[6] = e[q]
                          J[4] = 6
                          A[q] = nil
                        end
                      end
                    end
                    if Z then
                      for q, J in k, Z, nil do
                        local o = J[6]
                        if Z then
                          J = Z[q]
                          if J then
                            local C = L(o)
                            z(e, q, (q + o) - 1, 1, C)
                            J[5] = C
                            J[4] = 1
                            Z[q] = nil
                          end
                        end
                      end
                    end
                    return r[w]
                  else
                    e[B[w + 1]] = F[w]
                    w = (if e[4] ~= V[w] then d[w + 1] - 1 else w) + 1
                  end
                else
                  if g ~= 56 then
                    w = if e[d[w]] ~= F[w] then x[w] else w
                  else
                    e[2] = f[r[w]][F[w]]
                    if A then
                      for q in k, A, nil do
                        local J = A[q]
                        if J then
                          J[5] = J
                          J[6] = e[q]
                          J[4] = 6
                          A[q] = nil
                        end
                      end
                    end
                    if Z then
                      for q, J in k, Z, nil do
                        local o = J[6]
                        if Z then
                          J = Z[q]
                          if J then
                            local C = L(o)
                            z(e, q, (q + o) - 1, 1, C)
                            J[5] = C
                            J[4] = 1
                            Z[q] = nil
                          end
                        end
                      end
                    end
                    return e[2](V[w])
                  end
                end
              else
                if g < 59 then
                  if g == 58 then
                    e[2] = m[d[w]][F[w + 1]]
                    w = (if e[B[w + 1]] then x[w] - 1 else d[w + 1] - 1) + 1
                  else
                    e[d[w]] = {}
                    if A then
                      for q in k, A, nil do
                        local J = A[q]
                        if J then
                          J[5] = J
                          J[6] = e[q]
                          J[4] = 6
                          A[q] = nil
                        end
                      end
                    end
                    if Z then
                      for q, J in k, Z, nil do
                        local o = J[6]
                        if Z then
                          J = Z[q]
                          if J then
                            local C = L(o)
                            z(e, q, (q + o) - 1, 1, C)
                            J[5] = C
                            J[4] = 1
                            Z[q] = nil
                          end
                        end
                      end
                    end
                    return e[2]
                  end
                else
                  if g == 60 then
                    e[4] = F[w]
                    w = d[w]
                  else
                    e[13] = x[w]
                    w = if e[7] then s[w] else d[w]
                  end
                end
              end
            end
          else
            if g < 37 then
              if g >= 33 then
                if g < 35 then
                  if g == 34 then
                    P = 2
                    e[12] = m[x[w]]
                    e[8] = e[12](e[B[w + 1]])
                    e[10][e[6]] = e[8]
                    local q, J, o = p()
                    if q then
                      e[P] = J
                      e[3] = o
                      w = d[w] - 1
                    else
                      w = d[w + 1] - 1
                    end
                    w, b, M, R = w + 1, q, J, o
                  else
                    M, b = 1, 2
                    e[9] = m[x[w + 1]]
                    P = B[w + 2]
                    e[P], e[P + 1] = r[w + 2], V[w]
                    e[2] = e[9]
                    P = B[w + 1]
                    R, j, N = (P + M) - 1, P + b, G(e[P](T(e, P + 1, P + b)))
                    z(N, 1, M, P, e)
                    w = (if e[s[w + 1]] ~= F[w] then s[w + 2] - 2 else w) + 2
                  end
                else
                  if g ~= 36 then
                    local q, J, o = s[w], d[w], a[5]
                    local C = t(o[q], 504006457)
                    o[q] = C
                    q, o = a[4], C + 1
                    C = l(q, o)
                    local a, D
                    if C < 128 then
                      a, D = C, o + 1
                    else
                      local K = l(q, o + 1)
                      if K < 128 then
                        a, D = (C - 128) + (K * 128), o + 2
                      else
                        local u = l(q, o + 2)
                        if u < 128 then
                          a, D = (((C - 128) * 128) + (K - 128)) + (u * 16384), o + 3
                        else
                          local W = l(q, o + 3)
                          a, D = ((((C - 128) + ((K - 128) * 128)) + ((u - 128) * 2097152)) + ((W % 128) * 16384)) + ((W - (W % 128)) * 2097152), o + 4
                        end
                      end
                    end
                    C, o = J * 16843009, D + a
                    local K = o - (a % 4)
                    for a = D, K - 1, 4 do
                      S(q, a, (t(U(q, a), C)))
                    end
                    for a = K, o - 1, 1 do
                      h(q, a, (t(l(q, a), J)))
                    end
                    s[w] = 163
                    d[w] = 57
                    x[w] = 222
                    B[w] = 22
                  else
                    e[2] = f[V[w]][r[w + 1]]
                    e[2](e[B[w + 1]])
                    if A then
                      for a in k, A, nil do
                        local q = A[a]
                        if q then
                          q[5] = q
                          q[6] = e[a]
                          q[4] = 6
                          A[a] = nil
                        end
                      end
                    end
                    if Z then
                      for a, q in k, Z, nil do
                        local J = q[6]
                        if Z then
                          q = Z[a]
                          if q then
                            local l = L(J)
                            z(e, a, (a + J) - 1, 1, l)
                            q[5] = l
                            q[4] = 1
                            Z[a] = nil
                          end
                        end
                      end
                    end
                    return e[d[w]]
                  end
                end
              else
                if g < 31 then
                  b, M, R = 1, 2, 3
                  local a
                  local q = V[w]
                  j = 3
                  if q then
                    local J = #q / 3
                    if J > 0 then
                      a = {}
                      local l, S = A, Z
                      for U = 1, J, 1 do
                        local J = (U - 1) * 3
                        local h, o = q[J + 3], q[J + 2]
                        if h == 3 then
                          l = l or {}
                          local C = l[o]
                          if C then
                          else
                            C = {[4] = o, [5] = e}
                            l[o] = C
                          end
                          a[U] = C
                        else
                          if h == 2 then
                            a[U] = e[o]
                          else
                            if h == 1 then
                              a[U] = m[o]
                            else
                              if h == 0 then
                                S = S or {}
                                local h = S[o]
                                if h then
                                else
                                  h = {[6] = q[J + 1], [5] = e, [4] = o}
                                  S[o] = h
                                end
                                a[U] = h
                              else
                              end
                            end
                          end
                        end
                      end
                      A, Z = l, S
                    else
                    end
                  else
                  end
                  e[d[w]] = F[w](a)
                  e[2], P, e[3] = e[4], 2, e[6]
                  N = G(e[P](T(e, 3, 3)))
                  z(N, 1, M, P, e)
                else
                  if g == 32 then
                    e[x[w]] = m[s[w]]
                  else
                    e[6] = e[3][r[w]]
                    w = if e[6] then s[w] else x[w]
                  end
                end
              end
            else
              if g >= 41 then
                if g >= 43 then
                  if g ~= 44 then
                    P = 2
                    e[B[w + 3]] = f[r[w + 1]]
                    e[10] = {}
                    e[3] = m[d[w + 2]]
                    e[B[w + 2]][F[w + 3]] = e[3]
                    e[B[w + 1]][V[w + 2]] = F[w + 1]
                    e[x[w]] = {}
                    e[3][r[w]] = V[w + 1]
                    e[10][F[w + 2]] = e[3]
                    e[6] = m[x[w + 3]]
                    b = e[d[w + 3]]
                    e[3] = b
                    e[P] = b[F[w]]
                    e[6] = e[2]
                    w = w + 3
                  else
                    p, _, c, n, X = X[6], X[9], X[8], X[5], X[7]
                    w = x[w]
                  end
                else
                  if g == 42 then
                    M = 1
                    e[9] = m[x[w + 1]][F[w + 1]]
                    b = e[9]
                    e[3] = b
                    e[2] = b[F[w]]
                    b = 2
                    e[9] = e[2]
                    e[B[w + 1]] = e[9]
                    P = d[w + 1]
                    R, j, N = (P + M) - 1, P + b, G(e[P](T(e, P + 1, P + b)))
                    z(N, 1, M, P, e)
                    e[7] = e[2]
                    w = (d[w] - 1) + 1
                  else
                    e[6] = #e[10]
                    e[B[w + 1]] = e[6] + 1
                    e[8] = e[3][F[w]]
                    w = (if e[8] then x[w] - 1 else d[w + 1] - 1) + 1
                  end
                end
              else
                if g >= 39 then
                  if g == 40 then
                    w = d[w]
                  else
                    e[11] = {}
                    e[4], e[5] = V[w + 1], F[w]
                    e[6], e[7] = V[w], r[w + 2]
                    P = B[w + 3]
                    e[P], e[P + 1] = r[w], r[w + 3]
                    e[B[w + 2]] = F[w + 3]
                    e[B[w + 1]] = e[11]
                    z(e, 4, 10, 1, e[3])
                    e[16] = {}
                    e[x[w + 3]] = f[r[w + 1]]
                    e[2], e[3] = e[5], e[11]
                    P, M = 2, s[w + 2]
                    R, N = (P + M) - 1, G(e[P](T(e, 3, 3)))
                    z(N, 1, M, P, e)
                    O, X, P = X, {}, 2
                    X[6] = p
                    X[8] = c
                    X[7] = O
                    X[9] = _
                    X[5] = n
                    b = E(I)
                    b(y, e[P], e[3], e[4])
                    n = s[w + 1]
                    w, j, p = (x[w + 2] - 3) + 3, 3, b
                  end
                else
                  if g ~= 38 then
                    e[2] = m[d[w + 1]][V[w]]
                    e[B[w + 2]] = e[2][V[w + 1]]
                    e[B[w + 1]] = e[2][r[w + 2]]
                    w = (if e[4] then s[w] - 2 else x[w + 2] - 2) + 2
                  else
                    b, M = 1, 3
                    e[2], e[3] = e[8], e[x[w]]
                    P = d[w]
                    R, j, N = (P + M) - 1, P + b, G(e[P](T(e, P + 1, P + b)))
                    z(N, 1, M, P, e)
                  end
                end
              end
            end
          end
        else
          if g < 15 then
            if g >= 7 then
              if g < 11 then
                if g < 9 then
                  if g ~= 8 then
                    b = e[B[w + 1]]
                    e[9] = b
                    e[8] = b[r[w + 1]]
                    e[5] = e[B[w + 3]]
                    e[10], P, e[11] = V[w + 2], 8, r[w + 2]
                    e[8] = e[5]
                    b = B[w + 2]
                    j = P + b
                    local a, q
                    a, q, b = e[P], P + b, 2
                    z(G(a(T(e, 9, q))), 1, 1, P, e)
                    P = 5
                    e[6] = F[w + 2] .. e[8]
                    e[s[w + 1]] = m[x[w + 1]]
                    e[7] = V[w + 3]
                    e[5] = e[s[w + 3]]
                    M = s[w]
                    R, N = (P + M) - 1, G(e[P](T(e, 6, 7)))
                    z(N, 1, M, P, e)
                    w, j = (d[w] - 3) + 3, 7
                  else
                    e[5] = f[F[w]][V[w + 1]]
                    e[5](e[16], e[B[w + 1]])
                    P = d[w]
                    local a, q, J = p()
                    if a then
                      e[P] = q
                      e[P + 1] = J
                      w = x[w] - 1
                    else
                      w = d[w + 1] - 1
                    end
                    w, b, M, R = w + 1, a, q, J
                  end
                elseif g == 10 then
                  e[2] = f[F[w]][r[w]]
                  if A then
                    for a in k, A, nil do
                      local q = A[a]
                      if q then
                        q[5] = q
                        q[6] = e[a]
                        q[4] = 6
                        A[a] = nil
                      end
                    end
                  end
                  if Z then
                    for a, q in k, Z, nil do
                      local J = q[6]
                      if Z then
                        q = Z[a]
                        if q then
                          local l = L(J)
                          z(e, a, (a + J) - 1, 1, l)
                          q[5] = l
                          q[4] = 1
                          Z[a] = nil
                        end
                      end
                    end
                  end
                  return e[2]
                else
                  e[1] = f[F[w]][r[w]]
                  if A then
                    for a in k, A, nil do
                      local q = A[a]
                      if q then
                        q[5] = q
                        q[6] = e[a]
                        q[4] = 6
                        A[a] = nil
                      end
                    end
                  end
                  if Z then
                    for a, q in k, Z, nil do
                      local J = q[6]
                      if Z then
                        q = Z[a]
                        if q then
                          local l = L(J)
                          z(e, a, (a + J) - 1, 1, l)
                          q[5] = l
                          q[4] = 1
                          Z[a] = nil
                        end
                      end
                    end
                  end
                  return e[1](e[7], V[w])
                end
              else
                if g < 13 then
                  if g == 12 then
                    if A then
                      for a in k, A, nil do
                        local q = A[a]
                        if q then
                          q[5] = q
                          q[6] = e[a]
                          q[4] = 6
                          A[a] = nil
                        end
                      end
                    end
                    if Z then
                      for a, q in k, Z, nil do
                        local J = q[6]
                        if Z then
                          q = Z[a]
                          if q then
                            local l = L(J)
                            z(e, a, (a + J) - 1, 1, l)
                            q[5] = l
                            q[4] = 1
                            Z[a] = nil
                          end
                        end
                      end
                    end
                    return e[d[w]]
                  else
                    P = 2
                    e[4] = m[x[w]]
                    e[B[w + 1]] = e[d[w]]
                    z(G(e[P](T(e, 3, 4))), 1, 1, P, e)
                    e[10][F[w + 1]] = e[d[w + 1]]
                    e[8](e[10])
                    if A then
                      for a in k, A, nil do
                        local q = A[a]
                        if q then
                          q[5] = q
                          q[6] = e[a]
                          q[4] = 6
                          A[a] = nil
                        end
                      end
                    end
                    if Z then
                      for a, q in k, Z, nil do
                        local J = q[6]
                        if Z then
                          q = Z[a]
                          if q then
                            local l, S = a + J, L(J)
                            z(e, a, l - 1, 1, S)
                            q[5] = S
                            q[4] = 1
                            Z[a] = nil
                          end
                        end
                      end
                    end
                    return
                  end
                else
                  if g == 14 then
                    b, P = x[w], s[w] + 1
                    for a = 1, d[w], 1 do
                      b = H(t(b, (Q(b, 13))), 536870911)
                      b = t(b, (v(b, 13)))
                      b = H(t(b, (Q(b, 14))), 536870911)
                      x[P] = t(x[P], (H(v(b, 0), 127)))
                      s[P] = t(s[P], (H(v(b, 7), 127)))
                      d[P] = t(d[P], (H(v(b, 14), 127)))
                      B[P] = t(B[P], (H(v(b, 21), 127)))
                      P = P + 1
                    end
                    B[w] = 22
                  else
                    b = e[B[w + 1]]
                    e[10] = b
                    b, e[9] = 2, b[V[w + 1]]
                    e[2] = e[9]
                    e[11] = F[w]
                    e[9] = e[2]
                    P, M = d[w + 1], x[w]
                    R, j, N = (P + M) - 1, P + b, G(e[P](T(e, P + 1, P + b)))
                    z(N, 1, M, P, e)
                    e[13] = 0
                    w = (if e[9] then d[w] - 1 else s[w + 1] - 1) + 1
                  end
                end
              end
            else
              if g >= 3 then
                if g >= 5 then
                  if g ~= 6 then
                    z({...}, 1, 0, 21, e)
                    e[21] = G(Y(1, ...))
                    P = 20
                    e[B[w + 1]] = {}
                    b, M, R = x[w], s[w + 1], e[P]
                    j = P + b
                    N = e[j]
                    z(e, 21, j - 1, M + 1, R)
                    z(N, 1, N.n, M + b, R)
                    e[4] = f[r[w]]
                    w = w + 1
                  else
                    M = 1
                    e[4] = m[d[w]][V[w]]
                    b = e[4]
                    e[3] = b
                    b, e[2] = 2, b[F[w]]
                    P = 2
                    e[9] = e[2]
                    e[4] = r[w + 1]
                    e[2] = e[9]
                    N = G(e[P](T(e, 3, 4)))
                    z(N, 1, M, P, e)
                    w, R, j = (if e[B[w + 1]] then s[w + 1] - 1 else x[w + 1] - 1) + 1, 2, 4
                  end
                else
                  if g == 4 then
                    e[13] = B[w + 1]
                    w = (if e[d[w]] ~= r[w + 1] then x[w] - 1 else w) + 1
                  else
                    e[6] = f[F[w + 1]]
                    e[6] = e[6](e[3])
                    w = (if e[B[w + 1]] ~= r[w + 1] then d[w] - 1 else w) + 1
                  end
                end
              else
                if g < 1 then
                  e[2] = f[r[w]][V[w]]
                  if A then
                    for a in k, A, nil do
                      local q = A[a]
                      if q then
                        q[5] = q
                        q[6] = e[a]
                        q[4] = 6
                        A[a] = nil
                      end
                    end
                  end
                  if Z then
                    for a, q in k, Z, nil do
                      local J = q[6]
                      if Z then
                        q = Z[a]
                        if q then
                          local t = L(J)
                          z(e, a, (a + J) - 1, 1, t)
                          q[5] = t
                          q[4] = 1
                          Z[a] = nil
                        end
                      end
                    end
                  end
                  return e[B[w + 1]](e[10], F[w])
                else
                  if g ~= 2 then
                    e[2] = f[F[w + 1]]
                    e[3] = e[7][r[w]]
                    e[3] = e[B[w + 1]][V[w]]
                    e[d[w + 1]] = e[s[w]](e[x[w + 1]])
                    w = w + 1
                  else
                    P, e[B[w + 1]] = 1, #e[7]
                    e[5] = e[5] + x[w + 1]
                    e[9] = m[s[w]]
                    e[9] = e[9](e[d[w + 1]])
                    e[7][e[5]] = e[s[w + 1]]
                    local a, q, J = p()
                    if a then
                      e[P] = q
                      e[2] = J
                      w = x[w] - 1
                    else
                      w = d[w] - 1
                    end
                    w, b, M, R = w + 1, a, q, J
                  end
                end
              end
            end
          else
            if g >= 22 then
              if g < 26 then
                if g >= 24 then
                  if g ~= 25 then
                    w = if e[x[w]] ~= s[w] then d[w] else w
                  else
                    M, e[6] = 1, m[s[w + 1]]
                    e[3], P, e[4] = F[w], 2, r[w]
                    e[B[w + 1]] = e[6]
                    b = x[w + 1]
                    j, N = P + b, G(e[P](T(e, 3, P + b)))
                    z(N, 1, M, P, e)
                    w, R = w + 1, 2
                  end
                else
                  if g ~= 23 then
                  else
                    e[8] = e[3]
                    w = d[w]
                  end
                end
              else
                if g >= 28 then
                  if g ~= 29 then
                    e[1], P, e[2] = e[5], 1, e[d[w]]
                    M = x[w]
                    R, N = (P + M) - 1, G(e[P](T(e, 2, 2)))
                    z(N, 1, M, P, e)
                    P, O = 1, X
                    X, b = {[6] = p, [8] = c, [7] = O, [9] = _, [5] = n}, E(I)
                    b(y, e[P], e[2], e[3])
                    w, j, p, n = s[w], 2, b, 2
                  else
                    e[2] = f[V[w]][F[w]]
                    e[2](e[16])
                    if A then
                      for F in k, A, nil do
                        local O = A[F]
                        if O then
                          O[5] = O
                          O[6] = e[F]
                          O[4] = 6
                          A[F] = nil
                        end
                      end
                    end
                    if Z then
                      for F, O in k, Z, nil do
                        local a = O[6]
                        if Z then
                          O = Z[F]
                          if O then
                            local j = L(a)
                            z(e, F, (F + a) - 1, 1, j)
                            O[5] = j
                            O[4] = 1
                            Z[F] = nil
                          end
                        end
                      end
                    end
                    return e[16]
                  end
                else
                  if g ~= 27 then
                    P = s[w]
                    local F, O, a = p()
                    if F then
                      e[P] = O
                      e[P + 1] = a
                      w = d[w]
                    else
                      w = x[w]
                    end
                    b, M, R = F, O, a
                  else
                    e[B[w + 1]] = m[d[w]][V[w + 1]]
                    w = (if e[7] then s[w] - 1 else x[w] - 1) + 1
                  end
                end
              end
            else
              if g >= 18 then
                if g < 20 then
                  if g == 19 then
                    e[13] = 0
                    if A then
                      for F in k, A, nil do
                        local O = A[F]
                        if O then
                          O[5] = O
                          O[6] = e[F]
                          O[4] = 6
                          A[F] = nil
                        end
                      end
                    end
                    if Z then
                      for F, O in k, Z, nil do
                        local a = O[6]
                        if Z then
                          O = Z[F]
                          if O then
                            local j, N = (F + a) - 1, L(a)
                            z(e, F, j, 1, N)
                            O[5] = N
                            O[4] = 1
                            Z[F] = nil
                          end
                        end
                      end
                    end
                    return e[4], e[d[w]]
                  else
                    if A then
                      for F in k, A, nil do
                        local O = A[F]
                        if O then
                          O[5] = O
                          O[6] = e[F]
                          O[4] = 6
                          A[F] = nil
                        end
                      end
                    end
                    if Z then
                      for F, O in k, Z, nil do
                        local a = O[6]
                        if Z then
                          O = Z[F]
                          if O then
                            local j = L(a)
                            z(e, F, (F + a) - 1, 1, j)
                            O[5] = j
                            O[4] = 1
                            Z[F] = nil
                          end
                        end
                      end
                    end
                    return e[x[w]], e[d[w]]
                  end
                else
                  if g == 21 then
                    e[2] = m[x[w]][r[w + 1]]
                    w = (if e[2] then d[w] - 1 else s[w + 1] - 1) + 1
                  else
                    P, b = {}, 13
                    y:p1(P, 0, ...)
                    z(P, 1, 1, b, e)
                    e[7] = {}
                    e[x[w]] = f[r[w]]
                  end
                end
              else
                if g >= 16 then
                  if g == 17 then
                    e[s[w]] = {}
                  else
                    e[x[w]] = {}
                    w = d[w]
                  end
                else
                  P = 2
                  e[6] = f[V[w + 1]][r[w]]
                  e[B[w + 1]] = m[s[w + 1]]
                  e[s[w]] = G(e[8](e[2]))
                  e[6](e[10], T(e[8], 1, e[8].n))
                  local y, r, B = p()
                  if y then
                    e[P] = r
                    e[3] = B
                    w = d[w + 1] - 1
                  else
                    w = x[w] - 1
                  end
                  w, b, M, R = w + 1, y, r, B
                end
              end
            end
          end
        end
        w = w + 1
      end
    end
  end
end, [124] = string.pack, [40] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function(y)
      local B = r(y)
      if not (B) then
        return nil
      end
      local r = B:FindFirstChild("Mesh")
      if r then
        if (r.Scale.X / 2) >= (B.Position - y).Magnitude then
          return B
        else
          return nil
        end
      end
      return B
    end
  end
end, [6139] = function(y, y, y, y, y)
  return function(y)
    return function()
      local y, r = tonumber(Settings["Value Speed Boat"]) or 200, checkSpeedboat()
      if r then
        r.VehicleSeat.MaxSpeed = y
      end
    end
  end
end, [9691] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      local y, B, V = next, game:GetService("CollectionService"):GetTagged("BerryBush")
      local g, x = 1 / 0
      for d, F in y, B, V do
        if F.Parent:FindFirstChild("IgnoredBerry") then
        else
          d = r:DistanceFromCharacter(F.Parent:GetAttribute("CFrame").Position)
          if g > d then
            g, x = d, F
          else
          end
        end
      end
      return x
    end
  end
end, [66] = string.gsub, [10480] = function(y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function()
      local y = 1
      while true do
        if y <= 0 then
          return
        else
          r[5][r[4]] = true
          B[5][B[4]] = (B[5][B[4]] - (B[5][B[4]] % 2)) + 1
          V[5][V[4]], y = ((706897 * V[5][V[4]]) + 193297403) % 268435456, 0
        end
      end
    end
  end
end, [31] = tostring, [67] = rawget, [11424] = function(y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function()
      if (tick() - (getgenv().__BF_SwordRarityAt or 0)) > 60 then
        getgenv().__BF_SwordRarityAt = tick()
        local y, B = pcall(function()
          return CommF:InvokeServer("getInventoryWeapons")
        end)
        if y and (type(B) == "table") then
          getgenv().__BF_SwordRarity = {}
          for y, y in ipairs(B) do
            getgenv().__BF_SwordRarity[y.Name] = y.Rarity or 0
          end
        end
      end
      local y, B, V = next, r()
      local r, g
      for x, d in y, B, V do
        x = (getgenv().__BF_SwordRarity or {})[d.Name] or 0
        if d.Type == "Sword" then
          if d.Mastery < 600 then
            if r then
              if x > g then
                local y = d.Name
                r, g = y, x
              else
              end
            else
              local y = d.Name
              r, g = y, x
            end
          else
          end
        else
        end
      end
      return r
    end
  end
end, h = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P, b, M, R, j, N, p, c, X)
  if P <= 51 then
    local _ = e - 23885
    local n, A, Z = y[78](_), y[78](_), 1 + 0
    return 112, {N, Z, 1 - Z, nil, _ + 0}, c, g, n, A, p
  elseif P <= 52 then
    local P = {}
    X[-2] = O
    B[-2] = d
    w[-2] = e
    b[-2] = x
    X[-1] = P
    B[-1] = P
    w[-1] = P
    b[-1] = P
    y[58](X, g)
    y[58](B, g)
    y[58](w, g)
    y[58](b, g)
    return 157, N, y[V](y, b, e, X, s, O, x, B, M, F, a, nil, j, d, c, w), R, e, w, p
  else
    local B = y[96](V, r + 2)
    return ((128 <= B) and 134) or 11, N, c, g, e, w, B
  end
end, L1 = function(y, r, B, V)
  local g, x, d = 1, B, V
  while true do
    if g <= 0 then
      return 1, x
    else
      B = x[-2][d]
      V = y:F1(r[1][B], r[2], B, x[-1])
      x[d] = V
      g, x = 0, V
    end
  end
  return 0
end, ay = function(y, r, B, V, g, x, d)
  if g <= 86 then
    local g = x + 1
    local F = y[96](d, g)
    return ((128 > F) and 31) or 24, g, F, V
  else
    local V = y[96](r, x + 1)
    return ((128 <= V) and 130) or 147, B, x, V
  end
end, [23] = Color3.new, [24] = buffer.writestring, [39] = bit32.band, [73] = bit32.lshift, By = function(y, r, B, V, g, x, d, F, O, s, a)
  if g <= 1 then
    if g <= 0 then
      local e, w = y[96](O, F), F + 1
      y[54](s, x + a, e, d)
      return 18, a, x, d, V
    else
      local e = y[96](O, F + 1)
      return ((e >= 128) and 9) or 22, a, x, e, V
    end
  elseif g <= 2 then
    local g, F, O, e = y[96](s, 3 + a), x - 128, (d - 128) * 128, 2097152 * (B - 128)
    local y = O + ((16384 * (g % 128)) + ((F + ((g - (g % 128)) * 2097152)) + e))
    return 14, a + 4, y, d, V
  else
    local y, B, g = r[2], r[1], r[3]
    local F, O = y + B, B <= 0
    B, y = F >= g, F <= g
    g = (O and B) or (not O and y)
    r[2] = F
    if g then
      return 10, a, x, d, F
    else
      return 16, a, x, d, V
    end
  end
end, wy = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P)
  if r <= 39 then
    if r <= 38 then
      local b, M, R, j = w + 1, (235 + d) % 256, 3958107115, 0
      y[88](y.O1, j, (y[94](R, y[63](e, b + j), y.D1[M])))
      local N = y.M1[M]
      j = 4
      return 136, a, s, b, R, N, j, y[88], y.O1, y[63](e, b + j), y.D1[N], y[94]
    else
      return ((x > 26) and 62) or 113, a, s, w, d, x, V, g, B, F, P, O
    end
  elseif r <= 40 then
    return 115, a[1], s, w, d, x, V, g, B, F, P, O
  else
    local r, b, M = w + 1, (d + 67) % 256, 0
    y[88](y.O1, 0, (y[94](y[63](e, 0 + r), y.D1[b], 1128481603)))
    r = y.M1[b]
    return 104, a, y[63](y.O1, s), w, d, x, V, g, B, F, P, O
  end
end, [87] = buffer.writef32, [53] = buffer.writeu16, [7672] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function()
      local y = CheckItemInventory("Tushita")
      if if y then not CheckItemInventory("Yama") else not y then
        WarnOnce("AutoCDKItems", "Auto CDK: can ca Tushita va Yama truoc.")
        wait(5)
        return
      end
      if CheckItemInventory("Tushita") and CheckItemInventory("Yama") then
        y = CheckMasterSword("Yama", 350)
        if if y then not CheckMasterSword("Tushita", 350) else not y then
          WarnOnce("AutoCDKMastery", "Auto CDK: nang mastery ca Yama va Tushita len 350.")
          wait(5)
          return
        end
        if not (r.Character:FindFirstChild("Tushita")) then
          if not (r.Backpack:FindFirstChild("Tushita")) then
            if not (r.Character:FindFirstChild("Yama")) then
              if not (r.Backpack:FindFirstChild("Yama")) then
                WarnOnce("AutoCDKLoadSword", "Auto CDK: dang load Tushita de bat dau trial.")
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", "Tushita")
                return
              end
            end
          end
        end
        getgenv().Good = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Good
        getgenv().Evil = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Evil
        local y = if (getgenv().Good == 4) and (getgenv().Evil == 3) then "Pedestal2" else if getgenv().Good == 3 then if getgenv().Evil == 4 then "Pedestal1" else nil else nil
        if y then
          WarnOnce("AutoCDKPedestal", "Auto CDK: dang dat thanh kiem vao " .. (y .. "."))
          if (game:GetService("Workspace").Map.Turtle.Cursed[y].Position - r.Character.HumanoidRootPart.Position).Magnitude < 10 then
            fireproximityprompt(game:GetService("Workspace").Map.Turtle.Cursed[y].ProximityPrompt)
          else
            toTarget(game:GetService("Workspace").Map.Turtle.Cursed[y].CFrame)
          end
        end
        if r.PlayerGui.Main.Dialogue.Visible then
          game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
          game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
        end
        if (getgenv().Good == 4) and (getgenv().Evil == 4) then
          WarnOnce("AutoCDKFinalPedestal", "Auto CDK: ca hai trial xong; dang den Pedestal3 de dat gem.")
          if (game:GetService("Workspace").Map.Turtle.Cursed.Pedestal3.Position - r.Character.HumanoidRootPart.Position).Magnitude > 10 then
            toTarget(game:GetService("Workspace").Map.Turtle.Cursed.Pedestal3.CFrame)
          elseif game:GetService("Workspace").Map.Turtle.Cursed.PlacedGem.Transparency == 0 then
            if game.Workspace.Enemies:FindFirstChild("Cursed Skeleton Boss") then
              WarnOnce("AutoCDKFinalBoss", "Auto CDK: dang danh Cursed Skeleton Boss.")
              local y, r, B = next, game.Workspace.Enemies:GetChildren()
              for V, V in y, r, B do
                if (V:IsA("Model") and (V.Name == "Cursed Skeleton Boss")) and (V.Humanoid.Health > 0) then
                  repeat
                    task.wait()
                    sizepart(V)
                    equiptool(NameWeapon("Sword"))
                    ClickM1(V)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                      toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                      toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                    end
                  until (if V then not V.Parent else not V) or (V.Humanoid.Health <= 0)
                end
              end
            else
              WarnOnce("AutoCDKFinalBossWait", "Auto CDK: dang cho Cursed Skeleton Boss xuat hien.")
              toTarget(CFrame.new(-12341.66796875, 603.3455810546875, -6550.6064453125))
            end
          else
            WarnOnce("AutoCDKPlaceGem", "Auto CDK: dang kich hoat Pedestal3 de dat gem.")
            fireproximityprompt(game:GetService("Workspace").Map.Turtle.Cursed.Pedestal3.ProximityPrompt)
          end
        end
        if (getgenv().Good ~= 4) and (getgenv().Good ~= -2) then
          if getgenv().Good == -3 then
            WarnOnce("AutoCDKGood3", "Auto CDK: Good Trial 3/5 - Boat Quest.")
          elseif getgenv().Good == -4 then
            WarnOnce("AutoCDKGood4", "Auto CDK: Good Trial 4/5 - Pirate Raid Castle.")
          elseif getgenv().Good == -5 then
            WarnOnce("AutoCDKGood5", "Auto CDK: Good Trial 5/5 - Heavenly Dimension.")
          else
            WarnOnce("AutoCDKGoodProgress", "Auto CDK: dang bat dau Good Trial.")
          end
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Good")
          if getgenv().Good == -3 then
            QuestGood3()
          elseif getgenv().Good == -4 then
            QuestGood4()
          elseif getgenv().Good == -5 then
            Questgood5()
          end
        else
          if getgenv().Evil == -3 then
            WarnOnce("AutoCDKEvil3", "Auto CDK: Evil Trial 3/5 - Marine Commodore.")
          elseif getgenv().Evil == -4 then
            WarnOnce("AutoCDKEvil4", "Auto CDK: Evil Trial 4/5 - Haze.")
          elseif getgenv().Evil == -5 then
            WarnOnce("AutoCDKEvil5", "Auto CDK: Evil Trial 5/5 - Hell Dimension.")
          else
            WarnOnce("AutoCDKEvilProgress", "Auto CDK: dang bat dau Evil Trial.")
          end
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
          if getgenv().Evil == -3 then
            QuestEvil3()
          elseif getgenv().Evil == -4 then
            QuestEvil4()
          elseif getgenv().Evil == -5 then
            spawn(function()
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
            end)
            QuestEvil5()
          end
        end
      end
    end
  end
end, [127] = function(y, y, y, y)
  return function()
    return function()
      local y, r, B = next, workspace.ActiveFishingSpots:GetChildren()
      local V, g = 1 / 0
      for x, d in y, r, B do
        if d.Name == "GoldenVortex" then
          x = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - d.Position).Magnitude
          if x < V then
            V, g = x, d
          else
          end
        else
        end
      end
      return g
    end
  end
end, K = function(y, r, B, V, g, x, d, F, O)
  if x <= 113 then
    local s = y[96](g, B + 3)
    local a, e, w, P, b = V - 128, (F - 128) * 128, (r - 128) * 2097152, 16384 * (s % 128), s % 128
    local r = (s - b) * 2097152
    s = (P + a) + ((r + w) + e)
    return 132, d, 4 + B, s, O
  elseif x <= 114 then
    local r = y[96](g, B + 1)
    return ((128 <= r) and 87) or 50, r, B, V, O
  else
    local r = y[96](g, B)
    return ((r >= 128) and 109) or 45, d, B, V, r
  end
end, D = function(y, r, B, V, g, x, d, F, O, s)
  if d <= 1 then
    if d <= 0 then
      local a = y[96](B, F + 1)
      return ((128 <= a) and 41) or 5, s, F, V, x, a, g, O
    else
      local a = y[96](B, 2 + F)
      return ((128 > a) and 34) or 21, s, F, V, a, r, g, O
    end
  elseif d <= 2 then
    local a = g - 23885
    local e, w, P = y[78](a), y[78](a), 1 + 0
    return 130, {1 - P, a + 0, nil, P, s}, F, V, x, r, e, w
  elseif d <= 3 then
    local d = y[96](B, 1 + F)
    return ((d >= 128) and 154) or 4, s, F, V, d, r, g, O
  else
    local y = V - 128
    local B = (128 * x) + y
    return 132, s, 2 + F, B, x, r, g, O
  end
end, [14033] = function(y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function()
      local y = DetectPlayerESP()
      if y then
        local B = Instance.new("IntValue", y)
        B.Name = "Ignored"
        local V = Drawing.new("Text")
        V.Visible = false
        V.Transparency = 1
        V.Text = y.Name
        V.Color = Color3.fromRGB(255, 255, 255)
        V.Size = 20
        V.Outline = true
        V.OutlineColor = Color3.fromRGB(0, 0, 0)
        V.Center = true
        V.Font = 1
        spawn(function()
          repeat
            task.wait()
            if not (pcall(function()
              local g, x = game.workspace.CurrentCamera:WorldToViewportPoint(y.HumanoidRootPart.Position)
              if x then
                V.Text = y.Name .. (" (" .. (math.round(r:DistanceFromCharacter(y.HumanoidRootPart.Position)) .. (")" .. ("\n" .. (y.Humanoid.Health .. (" / " .. y.Humanoid.MaxHealth))))))
                V.Position = Vector2.new(g.X, g.Y - 20)
                V.Visible = true
              else
                V.Visible = false
              end
            end)) then
              V.Visible = false
            end
          until (if y then not y.Parent else not y) or not Settings["ESP Player"]
          V:Remove()
          if y.Parent then
            B:Destroy()
          end
        end)
      end
    end
  end
end, [6463] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    return function()
      if not (StackFarmOther) then
        return
      end
      local y = {}
      for V, g in next, Settings["Select Mob"], nil do
        g = V:gsub(" %pLv. %d+%p", "")
        table.insert(y, g)
      end
      local V = DetectMob(y)
      if V then
        while true do
          task.wait()
          sizepart(V)
          BringMob(V)
          UsedualFlock()
          ClickM1(V)
          if Settings["Select Weapon"] == "Blox Fruit" then
            toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
          else
            toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
          end
          local g = IsMobAlive(V)
          if (if g then not Settings["Kill Mob"] else not g) or not StackFarmOther then
            break
          end
        end
      elseif typeof(y) == "table" then
        if #r[5][r[4]] >= #y then
          r[5][r[4]] = {}
          return
        end
        local V = DetectPartSpawnMob(DetectNameTablePart(y))
        if V then
          table.insert(r[5][r[4]], DetectNameTablePart(y))
          while true do
            wait()
            toTarget(V.CFrame * CFrame.new(0, 60, 0))
            local r, g = V.Position, B.Character.HumanoidRootPart
            if (((r - g.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Kill Mob"] then
              break
            end
          end
          wait(1)
        end
      else
        local r = DetectPartSpawnMob(y, true)
        if r then
          Instance.new("IntValue", r).Name = "Ignored"
          while true do
            wait()
            toTarget(r.CFrame * CFrame.new(0, 60, 0))
            local V, g = r.Position, B.Character.HumanoidRootPart
            if (((V - g.Position).Magnitude <= 100) or DetectMob(y)) or not Settings["Kill Mob"] then
              break
            end
          end
          wait(1)
        else
          DeleteIgnoredMobSpawn()
        end
      end
    end
  end
end, [8491] = function(y, r, r, r, r, r)
  return function(r, B)
    local B = r[1]
    return function()
      local r, V, g, x = pairs, y[60](game.Workspace.Characters:GetChildren()), 1 / 0
      for d, F in r(y:cy(V)) do
        if F:IsA("Model") then
          d = (F.Name ~= B.Name) and (((game.Players.LocalPlayer.Team == game.Teams.Marines) and (game.Players[F.Name].Team ~= game.Teams.Marines)) or (game.Players.LocalPlayer.Team ~= game.Teams.Marines))
          if d then
            local y = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - F.HumanoidRootPart.Position).Magnitude
            if y < g then
              g, x = y, F
            else
            end
          else
          end
        else
        end
      end
      return x
    end
  end
end, [68] = buffer.readf64, [125] = buffer.readbits, Yy = function(y, r, B, V, g, x, d, F, O, s)
  if x <= 116 then
    if x <= 115 then
      local a, e = g - 1, 1 + 0
      return 3, {nil, B - e, F, a + 0, e}, V, g, r
    else
      local B = (g - 128) + (s * 128)
      return 69, F, V + 2, B, r
    end
  elseif x <= 117 then
    local B, x, a, e = 1 + g, (r + 186) % 256, 3132799674, 0
    y[88](y.O1, e, (y[94](y[63](O, B + e), a, y.D1[x])))
    return 81, F, B, x, a
  else
    local B = y[96](O, 3 + V)
    local y, x, O, a, e = g - 128, 128 * (s - 128), 2097152 * (d - 128), 16384 * (B % 128), B % 128
    local g = (B - e) * 2097152
    B = (y + (a + O)) + (g + x)
    return 69, F, 4 + V, B, r
  end
end, [86] = function(y, y, y, y, y, y)
  return function()
    return function(y, r)
      local B, V = "Select Skills " .. y, {}
      for g, g in ipairs(r) do
        V[g] = false
      end
      EnsureAllTrueDefaults(B, r)
      y = PrepareMultiSelectList(V, Settings[B], true)
      V, r = SelectSkillsSection.CreateDropdown, {Title = B, List = y, Search = true, Selected = true}
      r.Default = Settings[B] or nil
      V(r, function(y, r)
        SaveSettings(B, y, r)
      end)
    end
  end
end, [12045] = function(y, r, r, r)
  return function(r, B, B)
    local B = r[1]
    return function()
      local r, V, g = {}, pairs, y[60](game:GetService("Players"):GetChildren())
      for x, x in V(y:cy(g)) do
        if x.Name ~= B.Name then
          r[x.Name] = false
        end
      end
      return r
    end
  end
end, d1 = function(y, r, B, V, g, x, d, F, O)
  if r <= 23 then
    if r <= 22 then
      local s = y[96](F, B + 1)
      return 2, ((128 > s) and 2) or 4, d, s, O, V
    else
      local s = g - 40732
      local a = y[78](s)
      x[5] = a
      local x = 1 + 0
      return 2, 31, {nil, x, 1 - x, s + 0, d}, a, O, V
    end
  elseif r <= 24 then
    local x = y[96](F, B + 2)
    return 2, ((128 <= x) and 29) or 14, d, g, O, x
  elseif r <= 25 then
    return 1
  else
    local r = y[96](F, B)
    return 2, ((128 > r) and 3) or 33, d, 4, r, V
  end
end, [111] = function(y, y, y, y, y, y)
  return function(y, y)
    return function(y, r, B, V)
      local g, x = {}, if string.find(y, "Lv.") then y:gsub(" %pLv. %d+%p", "") else nil
      for d, F in pairs(TableMobSpawn) do
        d = if string.find(F.Name, "Lv.") then F.Name:gsub(" %pLv. %d+%p", "") else nil
        if F:IsA("Part") then
          if d and (d == y) then
            table.insert(g, F)
          elseif y == F.Name then
            table.insert(g, F)
          elseif x then
            if F.Name == x then
              table.insert(g, F)
            end
          end
        end
      end
      if B then
        local B, x = 1 / 0
        for d, F in next, g, nil do
          d = (r.HumanoidRootPart.Position - F.Position).Magnitude
          if B > d then
            B, x = d, F
          else
          end
        end
        return x
      else
        y = {}
        for r, r in next, g, nil do
          if (V.Position - r.Position).Magnitude <= 200 then
            table.insert(y, r)
          end
        end
        if #y < #g then
          return true
        end
      end
    end
  end
end, [12671] = function(y, r, r, r, r)
  return function(r, B, B)
    local B = r[1]
    local V = r[2]
    local g = r[3]
    local x = r[4]
    local d = r[5]
    return function(r)
      local F = DetectNameWpUpgrade(r)
      if not (F) then
        if getgenv().StatusUpgradeWP then
          StatusUpgradeWP.SetText("No " .. (r .. " to upgrade"))
        end
        return
      end
      if NameWeapon(r) ~= F then
        if getgenv().StatusUpgradeWP then
          StatusUpgradeWP.SetText("Change Weapon" .. F)
        end
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", F)
        return
      end
      if if B[5][B[4]] then B[5][B[4]].NameWp ~= F else not B[5][B[4]] then
        if V[5][V[4]] then
          if getgenv().StatusUpgradeWP then
            StatusUpgradeWP.SetText("Get info Upgrade WP")
          end
          if g:DistanceFromCharacter(V[5][V[4]].Position) > 10 then
            toTarget(V[5][V[4]], true)
          else
            B[5][B[4]] = DetectItemUpgrade(r)
          end
        else
          local O, s = pairs, y[60](game.Workspace.NPCs:GetDescendants())
          for a, a in O(y:cy(s)) do
            if a:IsA("Model") then
              if a.Name == "Blacksmith" then
                if a:FindFirstChild("Head") then
                  V[5][V[4]] = a.Head.CFrame * CFrame.new(0, -2, 2)
                end
              end
            end
          end
          s, O = pairs, y[60](game:GetService("ReplicatedStorage").NPCs:GetDescendants())
          for a, a in s(y:cy(O)) do
            if a:IsA("Model") then
              if a.Name == "Blacksmith" then
                if a:FindFirstChild("Head") then
                  V[5][V[4]] = V[5][V[4]] or (a.Head.CFrame * CFrame.new(0, -2, 2))
                end
              end
            end
          end
        end
        return
      end
      F = if B[5][B[4]] then DetectMaterialsUpgrade() else nil
      if B[5][B[4]] then
        if not F then
          if getgenv().StatusUpgradeWP then
            StatusUpgradeWP.SetText("Go Upgrade Weapon")
          end
          toTarget(V[5][V[4]], true)
          if g:DistanceFromCharacter(V[5][V[4]].Position) < 10 then
            local y = UpgradeInvoke("Check", game:GetService("Players").LocalPlayer.Backpack:FindFirstChild(NameWeapon(r)) or game:GetService("Players").LocalPlayer.Character:FindFirstChild(NameWeapon(r)))
            if ((y and y.Result) and y.Result.Could) and y.Result.Physical then
              if getgenv().StatusUpgradeWP then
                StatusUpgradeWP.SetText("Upgrading " .. tostring(y.Result.Name))
              end
              UpgradeInvoke("Upgrade", y.Result.Physical)
              B[5][B[4]] = nil
              wait(1)
            else
              B[5][B[4]] = nil
              if getgenv().StatusUpgradeWP then
                StatusUpgradeWP.SetText("Cannot upgrade yet: " .. tostring(((y and y.Result) and y.Result.ErrorMessage) or "missing ingredients"))
              end
              wait(3)
            end
          end
        end
      end
      if F then
        r = NameMaterials[F]
        if not r then
          local y, B = x[5][x[4]].CreateNoti, {Title = "Banana Cat Hub"}
          B.Desc, B.ShowTime = "Not Support Material" .. (F .. "Sorry"), 5
          y(B)
          wait(5)
          return
        end
        if not (NameWorldMaterials[F][game.PlaceId]) then
          local y = (NameWorldMaterials[F][getgenv().CheckPlaceId2] or NameWorldMaterials[F][getgenv().CheckPlaceId3]) or NameWorldMaterials[F][getgenv().CheckPlaceId]
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(y)
          return
        end
        if getgenv().StatusUpgradeWP then
          StatusUpgradeWP.SetText("Farm Material " .. F)
        end
        local y = DetectMob(r)
        if y then
          while true do
            task.wait()
            sizepart(y)
            BringMob(y)
            UsedualFlock()
            ClickM1(y)
            if Settings["Select Weapon"] == "Blox Fruit" then
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
              toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
            local B = IsMobAlive(y)
            local y, V = not B
            if B then
              local B = Settings["Auto Upgrade Sword Inventory"]
              V = if B then not B else not Settings["Auto Upgrade Gun Inventory"]
            else
              V = y
            end
            if V then
              break
            end
          end
        elseif typeof(r) == "table" then
          if #d[5][d[4]] >= #r then
            d[5][d[4]] = {}
            return
          end
          local y = DetectPartSpawnMob(DetectNameTablePart(r))
          if y then
            table.insert(d[5][d[4]], DetectNameTablePart(r))
            while true do
              wait()
              toTarget(y.CFrame * CFrame.new(0, 60, 0))
              local B, V = ((y.Position - g.Character.HumanoidRootPart.Position).Magnitude <= 100) or DetectMob(r)
              if B then
                V = B
              else
                local y = Settings["Auto Upgrade Sword Inventory"]
                V = if y then not y else not Settings["Auto Upgrade Gun Inventory"]
              end
              if V then
                break
              end
            end
            wait(1)
          end
        else
          local y = DetectPartSpawnMob(r, true)
          if y then
            Instance.new("IntValue", y).Name = "Ignored"
            while true do
              wait()
              toTarget(y.CFrame * CFrame.new(0, 60, 0))
              local B, V = ((y.Position - g.Character.HumanoidRootPart.Position).Magnitude <= 100) or DetectMob(r)
              if B then
                V = B
              else
                local y = Settings["Auto Upgrade Sword Inventory"]
                V = if y then not y else not Settings["Auto Upgrade Gun Inventory"]
              end
              if V then
                break
              end
            end
            wait(1)
          else
            DeleteIgnoredMobSpawn()
          end
        end
      end
    end
  end
end, w = function(y, r, B, V, g, x, d)
  if r <= 40 then
    return 25, d, y[96](x, 2), V
  elseif r <= 41 then
    local r = y[96](x, 2 + g)
    return ((r >= 128) and 136) or 85, d, B, r
  else
    return 156, d + 1, B, V
  end
end, U = function(y, r, B, V, g, x, d, F)
  if x <= 124 then
    return 64, B[4], d, V, g, r
  elseif x <= 125 then
    local x = y[96](F, d + 1)
    return ((x >= 128) and 137) or 30, B, d, x, g, r
  else
    local r, x = y[63](F, d), 4 + d
    local d, O, s, a = y[63](F, x), 4 + x, g - (g % 1), 1 + 0
    x = s - a
    return 140, {a, B, nil, r + 0, x}, r, V, d, O
  end
end, [8345] = function(y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    return function()
      local y = 2
      while true do
        if y <= 1 then
          if y <= 0 then
            r[5][r[4]] = ((909325 * r[5][r[4]]) + 157668339) % 268435456
            r[5][r[4]] = ((84665 * r[5][r[4]]) + 160733697) % 268435456
            B[5][B[4]] = ((1 * B[5][B[4]]) + 80636580) % 268435456
            r[5][r[4]], y = ((135115 * r[5][r[4]]) + 95692177) % 268435456, 3
          else
            return
          end
        elseif y <= 2 then
          r[5][r[4]] = ((1039801 * r[5][r[4]]) + 47264285) % 268435456
          r[5][r[4]] = ((981517 * r[5][r[4]]) + 219716137) % 268435456
          r[5][r[4]] = ((188691 * r[5][r[4]]) + 67679231) % 268435456
          r[5][r[4]], y = ((896311 * r[5][r[4]]) + 168283717) % 268435456, 0
        else
          r[5][r[4]] = ((413967 * r[5][r[4]]) + 169830327) % 268435456
          r[5][r[4]] = ((208377 * r[5][r[4]]) + 181080801) % 268435456
          r[5][r[4]] = ((643067 * r[5][r[4]]) + 242268243) % 268435456
          r[5][r[4]], y = ((662259 * r[5][r[4]]) + 27717363) % 268435456, 1
        end
      end
    end
  end
end, H = {}, O1 = buffer.create(16), H1 = getfenv(), [42] = coroutine.running, ry = function(y, r, B, V, g, x, d, F, O)
  if B <= 63 then
    if B <= 62 then
      return ((g <= 38) and 25) or 112, F, V, d, r
    else
      local s = y[96](x, d + 1)
      return ((s >= 128) and 83) or 27, F, V, d, s
    end
  elseif B <= 64 then
    local s = y[96](x, V + 3)
    local x, a, e, w, P = d - 128, (O - 128) * 128, (g - 128) * 2097152, (s % 128) * 16384, s % 128
    local g = (s - P) * 2097152
    s = (x + w) + (g + (e + a))
    return 149, F, 4 + V, s, r
  elseif B <= 65 then
    local B, g = y[78](O), 1 + 0
    local y = 1 - g
    return 142, {nil, F, O + 0, g, y}, V, B, r
  else
    return 119, F, V, d + 1, r
  end
end, [93] = buffer.readstring, O = function(y, r, B, V, g, x, d)
  if x <= 18 then
    return 74, d + 1, g, V
  elseif x <= 19 then
    local x = y[96](r, B + 2)
    return ((x < 128) and 118) or 13, d, x, V
  else
    local B = y[96](r, d)
    return ((B < 128) and 160) or 49, d, g, B
  end
end, [5268] = function(y, r, r, r, r)
  return function(r, B)
    local B = r[1]
    local V = r[2]
    return function(r)
      if DaBringMob then
        delay(0.15, function()
          getgenv().DaBringMob = false
        end)
        return
      end
      if B[5][B[4]] and ((V.Character.HumanoidRootPart.Position - r.HumanoidRootPart.Position).Magnitude <= 50) then
        local V, g = pairs, y[60](game:GetService("Workspace").Enemies:GetChildren())
        for x, d in V(y:cy(g)) do
          if d ~= r then
            if not (d:FindFirstChild("Ignored")) then
              if IsMobAlive(d) then
                if isnetworkowner2(d.HumanoidRootPart) then
                  x = (d.HumanoidRootPart.Position - B[5][B[4]].Position).Magnitude
                  if x <= 350 then
                    sizepart(d)
                    d.HumanoidRootPart.CFrame = B[5][B[4]] * CFrame.new(0, math.random(0, 2), math.random(0, 2))
                    getgenv().DaBringMob = true
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end, Ly = function(y, r, B, V, g, x, d, F, O)
  if x <= 10 then
    if x <= 9 then
      local s = y[96](r, O)
      if s >= 128 then
        return 96, d, O, B, r, s, g
      else
        return 95, d, O, B, s, V, g
      end
    else
      local s = (O - 128) + (B * 128)
      return 4, 2 + d, s, B, r, V, g
    end
  elseif x <= 11 then
    local s = y[96](F, 2 + O)
    return ((128 > s) and 141) or 110, d, O, B, r, V, s
  elseif x <= 12 then
    local x = y[96](r, 3 + d)
    local y, F, s, a, e = O - 128, 128 * (B - 128), (V - 128) * 2097152, (x % 128) * 16384, x % 128
    local w = (x - e) * 2097152
    e = (s + y) + (w + (F + a))
    return 4, d + 4, e, B, r, V, g
  else
    local y = 128 * (B - 128)
    local B = ((V - 128) + (g * 16384)) + y
    return 9, d, 3 + O, B, r, V, g
  end
end, [17] = table.insert, [4194] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    return function()
      if not (StackFarmOther) then
        return
      end
      local y = false
      for V, g in next, SafeMultiSelect("Select Sea Events"), nil do
        if g and (V ~= "Only Farm Ship Brigade") then
          y = true
          break
        end
      end
      if not (y) then
        WarnOnce("NoSeaEvent", "Chua chon su kien nao o Sea Event > Select Sea Events.")
        return
      end
      local y = DetectSeaEvents()
      if y then
        r()
        if y.Name == "Terrorshark" then
          getgenv().PathTerrorshark = y
        end
        getgenv().PathSpinBoat = y
        repeat
          task.wait()
          local r, V = y:FindFirstChild("HumanoidRootPart"), y:FindFirstChildWhichIsA("Humanoid")
          local g
          if Settings["Use Click M1 Fruit For Sea Event"] then
            if Settings["Use Dragonstorm For Sea Event"] then
            else
              if NameWeapon("Blox Fruit") == "Kitsune-Kitsune" then
                if r then
                  if V then
                    if V.Health > 0 then
                      local x = r.CFrame.LookVector * Vector3.new(1, 0, 1)
                      g = CFrame.new((r.Position + Vector3.new(0, 17.39, 0)) + ((((x.Magnitude > 0.01) and x.Unit) or Vector3.new(0, 0, -1)) * 4.66))
                    else
                    end
                  else
                  end
                else
                end
              else
              end
            end
          else
          end
          V, r = ((y:FindFirstChild("Engine") and y:FindFirstChild("Health")) and not Settings["Use Dragonstorm For Sea Event"]) and not Settings["Use Click M1 Skull Guitar For Sea Event"]
          if V then
            local x = Settings["Use Click M1 Fruit For Sea Event"]
            r = if x then NameWeapon("Blox Fruit") == "Kitsune-Kitsune" else not x
          else
            r = V
          end
          V = r and not Settings["Auto Change Dragonstorm When Kill Boat"]
          TeleportSeaEvents(y, g, V)
          if y:FindFirstChildWhichIsA("Humanoid") then
            if Settings["Use Dragonstorm For Sea Event"] then
              if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                r = NameWeapon("Gun")
                if if r then NameWeapon("Gun") ~= "Dragonstorm" else not r then
                  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                end
              end
              equiptool(NameWeapon("Gun"))
              SpamGunDragonStorm(y.HumanoidRootPart)
              if B:DistanceFromCharacter(y.HumanoidRootPart.Position) < 400 then
                UseSkillGun()
              end
            elseif Settings["Use Click M1 Fruit For Sea Event"] then
              equiptool(NameWeapon("Blox Fruit"))
              local r = NameWeapon("Blox Fruit")
              if B.Character:FindFirstChild(r) then
                if B.Character[r]:FindFirstChild("LeftClickRemote") then
                  getgenv().UseFruitM1(y, nil, g)
                end
              end
            else
              UsedualFlock()
              ClickM1(y, true)
            end
          else
            local r = y:FindFirstChild("HumanoidRootPart") or y:FindFirstChild("Engine")
            if r then
              if y.Name == "SeaBeast1" then
                getgenv().PathSeaBeast = y
                getgenv().AimPos = CFrame.new(r.Position.X, 40, r.Position.Z)
              else
                getgenv().AimPos = (V and CFrame.new(r.Position.X, math.max(r.Position.Y + 10, 8), r.Position.Z)) or CFrame.new(B.Character.HumanoidRootPart.Position.X, -58, B.Character.HumanoidRootPart.Position.Z)
              end
              if Settings["Use Dragonstorm For Sea Event"] then
                if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                  local V = NameWeapon("Gun")
                  if if V then NameWeapon("Gun") ~= "Dragonstorm" else not V then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                  end
                end
                equiptool(NameWeapon("Gun"))
                SpamGunDragonStorm(r)
                if B:DistanceFromCharacter(r.Position) < 400 then
                  UseSkillGun()
                end
              elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
                if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                  local V = NameWeapon("Gun")
                  if if V then NameWeapon("Gun") ~= "Skull Guitar" else not V then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Skull Guitar"}))
                  end
                end
                equiptool(NameWeapon("Gun"))
                SpamGunSkullGuitar(r)
                if B:DistanceFromCharacter(r.Position) < 400 then
                  UseSkillGun()
                end
              elseif ((Settings["Auto Change Dragonstorm When Kill Boat"] and y:FindFirstChild("Health")) and (y.Health.Value > 0)) and y:FindFirstChild("Engine") then
                local V = NameWeapon("Gun")
                if if V then NameWeapon("Gun") ~= "Dragonstorm" else not V then
                  game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                end
                equiptool(NameWeapon("Gun"))
                SpamGunDragonStorm(r)
                if B:DistanceFromCharacter(r.Position) < 400 then
                  UseSkillGun()
                end
              elseif Settings["Use Click M1 Fruit For Sea Event"] and (NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune") then
                equiptool(NameWeapon("Blox Fruit"))
                local V = NameWeapon("Blox Fruit")
                if B.Character:FindFirstChild(V) then
                  if B.Character[V]:FindFirstChild("LeftClickRemote") then
                    if y.Name == "SeaBeast1" then
                      getgenv().UseFruitM1(y)
                    else
                      getgenv().UseFruitM1Boat(r.CFrame * CFrame.new(0, -35, 0))
                    end
                  end
                end
              elseif B:DistanceFromCharacter(r.Position) < 400 then
                AutoUseSkillSeabeast()
              end
            end
          end
        until ((((if y then not y.Parent else not y) or not Settings["Auto Sea Event"]) or (y:FindFirstChild("Health") and (y.Health.Value == 0))) or (y:FindFirstChildWhichIsA("Humanoid") and (y.Humanoid.Health == 0))) or not StackFarmOther
      else
        getgenv().PathSeaBeast = false
        getgenv().PathTerrorshark = false
        getgenv().PathSpinBoat = false
        BuyBoatAndTeleBoat()
      end
    end
  end
end, Q = function(y, r, B, V, g, x, d, F, O, s, a)
  if r <= 165 then
    local e, w = (F - 128) * 128, O - 128
    local O = e + ((V * 16384) + w)
    return 2, d, B, x + 3, a, O
  elseif r <= 166 then
    local r = y[96](g, 3 + x)
    local V, g, O, e, w = B - 128, 128 * (a - 128), 2097152 * (s - 128), 16384 * (r % 128), (r - (r % 128)) * 2097152
    return 167, d, (g + O) + (e + (V + w)), 4 + x, a, F
  else
    local r = B - 23885
    local B, V, g = y[78](r), y[78](r), 1 + 0
    return 122, {g, nil, 1 - g, d, r + 0}, B, x, V, F
  end
end, [7652] = function(y, y, y, y, y)
  return function(y)
    local r = y[1]
    return function()
      local y, B = game.Lighting.ClockTime, checkboat()
      if Settings["Hop Server Kitsune Island"] then
        local V = CheckMoon()
        if not (((V == "Full Moon") and (math.floor(18 - y) <= 5)) and (math.floor(18 - y) >= 0)) then
          if not (V == "Next Night") then
            if V == "Full Moon" then
              if y <= 5 then
                if not (math.floor(5 - y) >= 11) then
                  HopServer()
                  return
                end
              else
                HopServer()
                return
              end
            else
              HopServer()
              return
            end
          end
        end
      end
      if not (B) then
        local V = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
        V = if game.PlaceId == getgenv().CheckPlaceId then CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375) else V
        if (V.Position - r.Character.HumanoidRootPart.Position).Magnitude > 8 then
          toTarget(V)
        else
          local V = Settings["Select Boat"]
          if not (V) then
            WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
            return
          end
          V = if V == "Brigade" then "Pirate" .. V else if V == "GrandBrigade" then "Pirate" .. V else V
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", V)
          task.wait(3)
        end
        return
      end
      NoclipBoat(B)
      local V = B.WorldPivot.Y
      local g = CFrame.new(-32975.9921875, V, 25963.7109375) * CFrame.new(0, 0, 1000)
      if (CheckMoon() == "Full Moon") and (math.floor(18 - y) <= 0) then
        if (B.VehicleSeat.Position - g.Position).Magnitude > 200 then
          if r.Character.Humanoid.Sit then
            manageTween(B.VehicleSeat, g, 150, "TweenBoat")
          else
            toTarget(B.VehicleSeat.CFrame)
          end
        elseif not (r.Character.Humanoid.Sit) then
          toTarget(B.VehicleSeat.CFrame)
        end
      else
        if (B.VehicleSeat.Position - g.Position).Magnitude > 200 then
          manageTween(B.VehicleSeat, g, 150, "TweenBoat")
        end
        toTarget(g * CFrame.new(0, 2000, 0))
      end
    end
  end
end, [59] = bit32.bnot, Wy = function(y, r, B, V, g, x, d, F, O, s)
  if s <= 5 then
    if s <= 4 then
      local a = y[96](V, 2 + x)
      return ((a >= 128) and 35) or 12, g, V, x, a
    else
      return 26, g[5], V, x, B
    end
  elseif s <= 6 then
    local a = y[15](B)
    y[29](a, 0, V, x, B)
    local e = B + x
    F[r] = a
    y[114] = e
    return 25, g, y:G1(F, O, 116)(y.H), x, B
  elseif s <= 7 then
    local r = (F + (x * V)) % 256
    local O = (F + (r * V)) % 256
    local s = (F + (O * V)) % 256
    local a, e, w, P = ((V * s) + F) % 256, y.D1, 256 * O, s * 65536
    e[x] = r + ((w + (a * 16777216)) + P)
    y.M1[x] = a
    return 27, g, V, x, B
  else
    local y = (B - 128) + (128 * d)
    return 6, g, V, 2 + x, y
  end
end, py = function(y, r, B, V, g, x, d)
  if g <= 29 then
    if g <= 28 then
      return 20, r + 2, d, V
    else
      local F = y[96](x, r + 2)
      return ((128 <= F) and 23) or 30, r, d, F
    end
  elseif g <= 30 then
    local y, g = (d - 128) * 128, B - 128
    local B = (V * 16384) + (y + g)
    return 0, 3 + r, B, V
  else
    return 0, r + 1, d, V
  end
end, [10922] = function(y, y, y, y, y)
  return function()
    return function(y, r, B)
      if not (y) then
        return
      end
      if y:FindFirstChild("Engine") then
        if y:FindFirstChild("Health") then
          if y.Health.Value > 0 then
            if B then
              local V = y.Engine.CFrame * CFrame.new(25, 0, 0)
              toTarget(CFrame.new(V.Position.X, math.max(y.Engine.Position.Y + 10, 8), V.Position.Z))
            else
              local V = (Settings["Use Click M1 Fruit For Sea Event"] and -25) or -15
              toTarget(y.Engine.CFrame * CFrame.new(0, V, 0))
            end
            return
          end
        end
      end
      if (y.Name == "SeaBeast1") and y:FindFirstChild("HumanoidRootPart") then
        local V, g, x = Vector3.new(0, y:FindFirstChild("HumanoidRootPart").Position.Y, 0), Vector3.new(0, -60, 0), 200
        if Settings["Use Click M1 Fruit For Sea Event"] then
          B = NameWeapon("Blox Fruit")
          x = if B then if string.find(B, "T-Rex") then 30 else if string.find(B, "Leopard") then 30 else if string.find(B, "Mammoth") then 30 else if string.find(B, "Dough") then 30 else x else x
        else
        end
        if (V - g).Magnitude <= 175 then
          if Settings["Use Click M1 Fruit For Sea Event"] then
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, x + PosDodgeskill, 0), true)
          else
            toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, x + PosDodgeskill, 50), true)
          end
        else
          toTarget(CFrame.new(y.HumanoidRootPart.Position.X, -60 + x, y.HumanoidRootPart.Position.Z), true)
        end
      else
        local B = if y.Name == "Terrorshark" then 60 else 20
        B = if Settings["Use Click M1 Fruit For Sea Event"] then ((NameWeapon("Blox Fruit") == "Kitsune-Kitsune") and 18) or 20 else B
        if y:FindFirstChildWhichIsA("Humanoid") then
          if y.Humanoid.Health > 0 then
            toTarget(r or (y.HumanoidRootPart.CFrame * CFrame.new(0, B, 0)))
          end
        end
      end
    end
  end
end, [41] = buffer.readi32, [3] = function(y, y, y, y, y, y)
  return function(y, r, r, r)
    local r = y[1]
    return function()
      if ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((Settings["Start Farm"] or Settings["Auto Present Event"]) or Settings["Auto Celestial Soldier"]) or Settings["Auto Rip Commander"]) or Settings["Auto Event Halloween"]) or Settings["Auto Farm Pumpkins"]) or Settings["Auto Farm Jack o' Lantern & Pumpkin Snowman"]) or Settings["Auto Halloween Bosses"]) or Settings["Auto Summon Great Pumpkin"]) or Settings["Auto Collect Candy Spill"]) or Settings["Auto Attack Dungeon"]) or Settings["Auto Fishing"]) or Settings["Auto Secret Quest"]) or Settings["Teleport To Fruit"]) or Settings["Auto Factory"]) or Settings["Auto Pirate Raid"]) or Settings["Auto Elite Hunter"]) or Settings["Auto Touch Pad Haki"]) or Settings["Auto Summon Rip Indra"]) or Settings["Attack Rip Indra"]) or Settings["Attack Soul Reaper"]) or Settings["Attack Dough King"]) or Settings["Attack Darkbeard"]) or Settings["Auto Raid"]) or Settings["Auto Sea Event"]) or Settings["Auto Shipwright"]) or Settings["Teleport Acient Clock"]) or Settings["Auto Upgrade Race V2-V3"]) or Settings["Auto Trial"]) or Settings["Auto Get Ghoul"]) or Settings["Auto Get Cyborg"]) or Settings["Auto Pull Lever"]) or r["Teleport Mirage"]) or r["Teleport To Island"]) or r["Teleport To Npc"]) or r["Teleport Prehistoric Island"]) or r["Sanguine Art"]) or r["God Human"]) or r["Dragon Talon"]) or r["Electric Claw"]) or r["Sharkman Karate"]) or r["Death Step"]) or r.SuperHuman) or r.DragonClaw) or r.Electro) or r["Fishman Karate"]) or r["Black Leg"]) or Settings["Teleport To Kitsune Island"]) or Settings["Auto Spawn Kitsune Island"]) or Settings["Auto Collect Soul Ember"]) or Settings["Auto Summon Soul Ember"]) or Settings["Auto Attack Leviathan"]) or Settings["Auto Soul Guitar"]) or Settings["Auto CDK"]) or Settings["Auto Yama"]) or Settings["Auto Tushita"]) or Settings["Auto Upgrade Sword Inventory"]) or Settings["Teleport Player"]) or Settings["Auto Chest"]) or Settings["Farm Observation"]) or Settings["Auto Upgrade Gun Inventory"]) or Settings["Kill Boss"]) or Settings["Kill Mob"]) or Settings["Auto UP Observation V2"]) or Settings["Auto New World"]) or Settings["Auto Third World"]) or Settings["Tween Safe if have Items"]) or Settings["Teleport Frozen Dimension"]) or Settings["Auto Yoru Mini"]) or Settings["Auto Quest Dojo Trainer"]) or Settings["Auto Sharkman Master"]) or Settings["Auto Quest Dragon Hunter"]) or Settings["Auto Crafting Volcanic Magnet"]) or Settings["Auto Find Prehistoric Island"]) or Settings["Auto Find Mirage"]) or Settings["Auto Event Prehistoric Island"]) or Settings["Auto Collect Bone"]) or Settings["Auto Collect Berry"]) or Settings["Auto Upgrade Race V2-V3 Draco"]) or Settings["Auto Trial Draco"]) or Settings["Auto Get Rainbow Haki"]) or Settings["Follow Player Select"] then
        return true
      elseif Settings["Auto Tween To Prehistoric Island"] then
        return true
      elseif Settings["Auto Kill Golem"] then
        return true
      elseif Settings["Auto Fix Volcano"] then
        return true
      elseif Settings["Multi Find Leviathan"] then
        return true
      elseif Settings["Fully Event Prehistoric Island"] then
        return true
      elseif Settings["Auto Multi Raid"] then
        return true
      elseif Settings["Auto Fire Shoot Heart Leviathan"] then
        return true
      elseif Settings["Auto Buy Chip and Attack Law"] then
        return true
      elseif Settings["Fully Trial Draco"] then
        return true
      elseif Settings["Auto Finish Train Quest"] then
        return true
      elseif Settings["Auto Destroy IDK"] then
        return true
      elseif Settings["Auto Finish Train Draco Quest"] then
        return true
      elseif Settings["Auto TTK"] then
        return true
      elseif Settings["Auto Attack All Mob and Boss"] then
        return true
      elseif Settings["Auto Collect Egg"] then
        return true
      elseif Settings["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] then
        return true
      end
    end
  end
end, I = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P)
  if P <= 153 then
    if P <= 152 then
      return 91, x, e, 1 + r, d, V, s, O
    else
      local b = y[96](a, 3 + r)
      local M, R, j, N, p = d - 128, 128 * (F - 128), (g - 128) * 2097152, (b % 128) * 16384, b % 128
      local g = (b - p) * 2097152
      p = ((j + M) + g) + (R + N)
      return 138, x, e, r + 4, p, V, s, O
    end
  elseif P <= 154 then
    local g = y[96](a, 2 + r)
    return ((g < 128) and 173) or 113, x, e, r, d, V, g, O
  elseif P <= 155 then
    local g, F = y[63](a, r), 4 + r
    local P = g / 2
    if 0 ~= (g % 2) then
      return 126, x, e, F, d, P, s, O
    else
      return 123, x, e, F, d, V, s, P
    end
  else
    B[-2] = x
    B[-1] = {}
    y[58](B, w)
    return 157, y[a](y, B, nil, nil), r, e, d, V, s, O
  end
end, Cy = function(y, r, B, V, g, x, d, F, O, s, a, e, w)
  if O <= 79 then
    local O, P, b = (x + 77) % 256, y[15](d), d - (d % 4)
    local y, d = b - 1, 4 + 0
    local M = 0 - d
    return 28, {nil, y + 0, M, r, d}, F, V, O, 77, 41, 37, P, 1296911693, b
  else
    local y = (V - 128) + (x * 128)
    return 149, r, 2 + F, y, x, s, w, B, e, g, a
  end
end, by = function(y, r, B, V, g, x, d, F, O, s, a, e)
  if r <= 25 then
    if r <= 24 then
      local w = x[3]
      s[6] = y:A1(s)
      local P, b, M = y:Z1(s, F)
      local R = y[96](F, M)
      return ((R < 128) and 4) or 1, w, P, b, M, d, R, V
    else
      local F = y[96](e, 2 + d)
      return ((F >= 128) and 2) or 15, x, s, a, O, d, B, F
    end
  elseif r <= 26 then
    local y = ((B - 128) * 128) + ((g - 128) + (V * 16384))
    return 20, x, s, a, O + 3, d, y, V
  else
    return 14, x, s, a, O, d + 3, B, V
  end
end, [3649] = function(y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    return function()
      local y = game.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
      local V = y:InvokeServer("TushitaProgress")
      if V.OpenedDoor then
        if CheckNameBoss("Longma") then
          local V = CheckNameBoss("Longma")
          if V then
            while true do
              task.wait()
              sizepart(V)
              if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
              else
                toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
              end
              UsedualFlock()
              ClickM1(V)
              local g = IsMobAlive(V)
              if if g then not Settings["Auto Tushita"] else not g then
                break
              end
            end
          end
        end
      else
        local V = GetHitBoxTouch()
        if not (V) then
          toTarget((CFrame.new(5677.541015625, 28.533447265625, 357.9483642578125)))
          return
        end
        if V:FindFirstChild("TouchInterest") then
          local g = r.Character:FindFirstChild("Holy Torch")
          if if g then not g else not r.Backpack:FindFirstChild("Holy Torch") then
            toTarget(V.CFrame)
          else
            equiptool("Holy Torch")
            if checkTorch() then
              for r = 1, 5, 1 do
                y:InvokeServer("TushitaProgress", "Torch", r)
              end
              wait(2)
            end
          end
        else
          B[5][B[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "Rip Indra Dont Spawn", ShowTime = 5})
          wait(5)
        end
      end
    end
  end
end, [14671] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    return function(y)
      local g = checkboat()
      if Settings["Auto Sea Event With Friend"] then
        if Settings["Auto Sea Event"] then
          toTarget(game:GetService("Players")[Settings["Select Friend"]].Character.HumanoidRootPart.CFrame)
          return
        end
      end
      if Settings["Auto Sea Event"] then
      elseif y then
      else
        return
      end
      local x = not g or (g and (r:DistanceFromCharacter(g.VehicleSeat.Position) >= 4000))
      if x then
        local x = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
        x = if game.PlaceId == getgenv().CheckPlaceId then CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375) else x
        if (x.Position - r.Character.HumanoidRootPart.Position).Magnitude > 8 then
          if (x.Position - r.Character.HumanoidRootPart.Position).Magnitude > 1000 then
            if game.PlaceId == getgenv().CheckPlaceId then
              if Settings["Reset Character Buy Boat"] then
                local d = r:GetAttribute("CurrentLocation")
                if if d then r:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not d then
                  if (game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki") or (game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2") then
                    r.Character.Humanoid.Health = 0
                    return
                  end
                end
              end
            end
          end
          toTarget(x)
        else
          local x = Settings["Select Boat"]
          if not (x) then
            WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
            return
          end
          x = if x == "Brigade" then "Pirate" .. x else if x == "GrandBrigade" then "Pirate" .. x else x
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", x)
          task.wait(3)
        end
      else
        task.spawn(function()
          NoclipBoat(g)
        end)
        if Settings["Tween Until Have Sea Event"] then
          local x = CFrame.new(-118834.515625, g.WorldPivot.Y, 999920.0494155884)
          if r.Character.Humanoid.Sit then
            B(g, x, 150)
          else
            toTarget(g.VehicleSeat.CFrame)
          end
        else
          local x, d = CFrame.new(654.3875732421875, g.WorldPivot.Y, 6321.95947265625), DecectPartRoughSea()
          if d then
            task.wait(1)
            V[5][V[4]] = if V[5][V[4]] == 0 then 7000 else 0
            Instance.new("IntValue", d).Name = "Ignored"
            task.wait(0.5)
          end
          getgenv().RoughSea = (Settings["Teleport Boat Other CFrame if Rough Sea"] and V[5][V[4]]) or 0
          x = if game.PlaceId == getgenv().CheckPlaceId then SelectedZoneCFrame() * CFrame.new(0, g.WorldPivot.Y, 0 + RoughSea) else x
          if (g.VehicleSeat.Position - x.Position).Magnitude > 200 then
            d = CFrame.new(x.Position.X, g.WorldPivot.Y, x.Position.Z)
            if r.Character.Humanoid.Sit then
              B(g, d, 150)
            else
              toTarget(g.VehicleSeat.CFrame)
            end
          else
            if Settings["Auto Repair Ur Ship"] then
              if r.PlayerGui.Main.BottomHUDList.ShipHealthBar.Visible then
                local V = string.gsub(game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.ShipHealthBar.TextLabel.Text, "Ship ", "")
                V = string.split(V, "/")
                if tonumber(V[1]) < tonumber(V[2]) then
                  if r:DistanceFromCharacter(g.PrimaryPart.Position) < 20 then
                    if r.Character.Humanoid.Sit then
                      r.Character.Humanoid.Sit = false
                    elseif r.Character:FindFirstChild("_RepairHammer") then
                      if r.Character._RepairHammer:FindFirstChild("M1UP") then
                        r.Character._RepairHammer.M1UP:Destroy()
                      elseif not (r.Character._RepairHammer:GetAttribute("Repairing")) then
                        r.Character._RepairHammer.M1Down:FireServer("Default")
                        task.wait(0.5)
                      end
                    else
                      game:GetService("ReplicatedStorage").Remotes.SubclassNetwork.UseSubclass:InvokeServer(unpack({[1] = {Action = "RequestHammer"}}))
                      task.wait(3)
                    end
                  else
                    r.Character.Humanoid.Sit = false
                  end
                  return
                end
              end
            end
            if not (y) then
              if not (r.Character.Humanoid.Sit) then
                toTarget(g.VehicleSeat.CFrame)
              end
              local y = CFrame.new(x.Position.X, g.WorldPivot.Y, x.Position.Z)
              if r.Character.Humanoid.Sit then
                B(g, y, 150)
              end
            end
          end
        end
      end
    end
  end
end, oy = function(y, r, B, V, g, x, d, F, O, s)
  if O <= 150 then
    if O <= 149 then
      local a, e, e = y[96](F, B), 1 + B, y[15](x)
      y[54](e, 0, a)
      return 104, d, e, x, s
    else
      local a, e = y[78](B * 3), 1 + 0
      local y = 1 - e
      return 77, {B + 0, d, y, nil, e}, a, x, s
    end
  elseif O <= 151 then
    local y = (x - 128) * 128
    local a = (g - 128) + ((16384 * F) + y)
    return 34, d, 3 + B, a, s
  elseif O <= 152 then
    local y, g = 128 * (s - 128), V - 128
    local V = (16384 * r) + (y + g)
    return 79, d, B, x + 3, V
  else
    return ((s > 11) and 91) or 47, d, B, x, s
  end
end, E = function(y, r, B, V, g, x, d, F, O, s, a, e, w)
  if d <= 104 then
    if d <= 102 then
      return 120, x, r, V, e, F, g + 1, O
    elseif d <= 103 then
      local P = y[96](w, e)
      return ((P < 128) and 60) or 82, x, r, V, e, P, g, O
    else
      B[O] = a
      return 39, x, r, V, e, F, g, O
    end
  elseif d <= 105 then
    return 161, x[5], r, V, e, F, g, O
  elseif d <= 106 then
    local y = O - 128
    local B = (128 * a) + y
    return 133, x, r, V, e + 2, F, g, B
  else
    local y, B, d = (r - 128) * 128, V - 128, 16384 * s
    return 66, x, (B + y) + d, e + 3, e, F, g, O
  end
end, [4317] = function(y, r, r, r, r)
  return function(r, B)
    local B = r[1]
    local V = r[2]
    local g = r[3]
    return function()
      local r, x, d, F, O, s, a, e, w, P, b, M, R, j, N = 10
      while true do
        local p, c
        if r <= 5 then
          if r <= 2 then
            if r <= 0 then
              local X, _, n = x[5], x[4], x[1]
              local A, Z = X + _, _ <= 0
              _, X = A >= n, A <= n
              n = (Z and _) or (not Z and X)
              x[5] = A
              if n then
                r, d = 11, A
              else
                r = 8
              end
            elseif r <= 1 then
              local X, _ = w - 1, 1 + 0
              local n = M - _
              local A = {X + 0, nil, x, _, n}
              r, x = 0, A
            else
              return b
            end
          elseif r <= 3 then
            local X = y[39](N, 255)
            P[j], P[X] = P[X], P[j]
            local _ = y[48](d, O, s, F, (y[73](P[y[39](P[j] + P[X], 255)], 24)))
            y[88](b, R, (y[94](y[63](a, e + R), _)))
            r, d, F, O, s = 4, j, X, j, X
          elseif r <= 4 then
            local X, _, n = x[5], x[1], x[3]
            local A, Z = X + _, _ <= 0
            X, _ = A >= n, A <= n
            n = (Z and X) or (not Z and _)
            x[5] = A
            if n then
              r, R = 5, A
            else
              r = 6
            end
          else
            local R, X = 0, y[39](O + 1, 255)
            local _ = y[39](s + P[X], 255)
            P[X], P[_] = P[_], P[X]
            r, d, F, O, s = 7, R, _, y[73](P[y[39](P[X] + P[_], 255)], 0), X + 1
          end
        elseif r <= 8 then
          if r <= 6 then
            local R = x[4]
            r, x = 1, R
          elseif r <= 7 then
            local R = y[39](s, 255)
            local X = y[39](F + P[R], 255)
            P[R], P[X] = P[X], P[R]
            local _
            s, r, F, _ = y[73](P[y[39](P[R] + P[X], 255)], 8), 9, X, y[39](R + 1, 255)
            j = _
          else
            local R = x[3]
            r, x = 2, R
          end
        elseif r <= 9 then
          local R = y[39](F + P[j], 255)
          P[j], P[R] = P[R], P[j]
          local X
          F, r, X = y[73](P[y[39](P[j] + P[R], 255)], 16), 3, y[39](j + 1, 255)
          j, N = X, R + P[X]
        elseif r <= 10 then
          local F, R = B[5][B[4]], V[5][V[4]]
          local B, V, j, N = y[35](F) - R
          V, p, c, j, N = g[5][g[4]], 0, 0, y[15](B), B - (B % 4)
          local g, X = N - 1, 4 + 0
          local _, n = 0 - X
          n, r = {X, nil, g + 0, x, _}, 4
          x, O, s, a, e, w, P, b, M = n, 0, 0, F, R, B, V, j, N
        else
          p = y[39](O + 1, 255)
          c = y[39](s + P[p], 255)
          P[p], P[c] = P[c], P[p]
          local B = P[y[39](P[p] + P[c], 255)]
          y[84](b, d, (y[94](y[96](a, e + d), B)))
          r, O, s = 0, p, c
        end
      end
    end
  end
end, [5683] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    return function()
      local y = 1
      while true do
        if y <= 0 then
          return
        else
          r[5][r[4]](B[5][B[4]])
          y = 0
        end
      end
    end
  end
end, [11870] = Vector3.new, [51] = buffer.tostring, [1870] = function(y, y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function()
      local y, B, V, g, x, d = Settings["Select Card Priority"] or {}, {}, pairs, r.PlayerGui, 1 / 0
      for r, F in V(g:GetChildren()) do
        local V, g, O = F:FindFirstChild("DisplayName", true), F:FindFirstChild("BuffDescription", true), F:FindFirstChildWhichIsA("TextButton", true)
        if V then
          if g then
            if O then
              if V:IsA("TextLabel") then
                r, F = stripFont, V.Text
                local V = DisplayNameToKey[r(F)]
                if V then
                  if IsSkillCooldown(V) then
                    continue
                  end
                  local r, g = x, d
                  for F, s in ipairs(y) do
                    if DisplayNameToKey[s] == V then
                      if F < r then
                        r, g = F, O
                      else
                      end
                      break
                    end
                  end
                  table.insert(B, O)
                  x, d = r, g
                else
                end
              else
              end
            else
            end
          else
          end
        else
        end
      end
      if d then
        print("AUTO PICK (PRIORITY INDEX):", x)
        for r, r in pairs(getconnections(d.Activated)) do
          r.Function()
        end
        return true
      end
      if #B > 0 then
        y = B[math.random(1, #B)]
        print("AUTO PICK (RANDOM)")
        for r, r in pairs(getconnections(y.Activated)) do
          r.Function()
        end
        return true
      end
      return false
    end
  end
end, _ = function(y, r, B, V, g, x, d, F, O, s, a, e, w)
  if d <= 66 then
    if d <= 65 then
      local P = y[96](w, s + 2)
      return ((P < 128) and 55) or 90, O, r, V, s, P, a
    else
      local P, b, M = y[78](r), y[78](r), 1 + 0
      local R = 1 - M
      return 127, {nil, M, r + 0, O, R}, P, b, s, B, a
    end
  elseif d <= 67 then
    local P = y[96](w, s + 3)
    local b, M, R, j, N = a - 128, (F - 128) * 128, (x - 128) * 2097152, 16384 * (P % 128), P % 128
    local x = (P - N) * 2097152
    P = (b + j) + ((M + R) + x)
    return 133, O, r, V, s + 4, B, P
  elseif d <= 68 then
    r[s] = g
    return 127, O, r, V, s, B, a
  else
    local g = y[96](w, e)
    return ((128 <= g) and 143) or 146, O, r, V, g, B, a
  end
end, Py = function(y, r, B, V, g, x, d, F, O)
  if B <= 83 then
    local s = y[96](r, 2 + d)
    return ((128 > s) and 152) or 37, x, g, s
  elseif B <= 84 then
    local r = y[96](O, 1 + x)
    return ((128 > r) and 116) or 68, x, r, V
  else
    local r, B, B = d + 1, 0, (37 + (41 * ((F + 92) % 256))) % 256
    y[84](y.O1, 0, (y[94](y[96](O, r + 0), B, 92)))
    return 104, y[96](y.O1, g), g, V
  end
end, [97] = UDim2.new, fy = function(y, r, B, V, g, x, d, F, O, s)
  if F <= 43 then
    if F <= 42 then
      local a = y[96](O, r + 2)
      return ((a >= 128) and 64) or 51, B, r, d, a
    else
      local a = ((d - 128) * 128) + ((V - 128) + (g * 16384))
      return 76, B, r + 3, a, V
    end
  elseif F <= 44 then
    local g, a, e, e, w = d + 1, (x + 208) % 256, 0, y[88], y.O1
    local x = y[63](O, 0 + g)
    e(w, 0, (y[94](y.D1[a], x, 3503345872)))
    g = y.M1[a]
    return 104, B, y[18](y.O1, r), d, V
  elseif F <= 45 then
    return 36, B, r, d - 4294967296, V
  else
    local y, g = V - 1, 1 + 0
    local x = s - g
    return 100, {y + 0, B, nil, g, x}, r, d, V
  end
end, X = function(y, r, B, V, g, x, d, F, O)
  if B <= 135 then
    local s, a = (V - 128) * 128, g - 128
    local e = ((16384 * d) + a) + s
    return 133, 3 + x, F, r, e
  elseif B <= 136 then
    local B = y[96](O, 3 + x)
    local d, s, a, e, w = r - 128, (V - 128) * 128, (g - 128) * 2097152, 16384 * (B % 128), B % 128
    local g = (B - w) * 2097152
    B = (e + (d + a)) + (s + g)
    return 74, x + 4, F, B, V
  else
    local B = y[96](O, x + 2)
    return ((B < 128) and 62) or 153, x, B, r, V
  end
end, J = function(y)
  return true, 17, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
end, zy = function(y, r, B, V, g, x, d, F, O)
  if B <= 58 then
    if B <= 57 then
      return ((V == 80) and 41) or 38, O, g, d, V
    else
      local s, a = y[78](x), 1 + 0
      local e = 1 - a
      return 89, {nil, O, x + 0, e, a}, g, d, s
    end
  elseif B <= 59 then
    return 60, O, g, 1, V
  elseif B <= 60 then
    local B = y.b
    if 0 >= g then
      return 104, O, B, d, V
    else
      return 150, O, g, d, V
    end
  else
    V[F] = y[94](g, F * r)
    return 89, O, g, d, V
  end
end, [1104] = function(y, y, y, y, y)
  return function(y, y)
    return function(y)
      if (Vector3.new(0, y:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude <= 175 then
        toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 200, 50))
      else
        toTarget(CFrame.new(y.HumanoidRootPart.Position.X, 140, y.HumanoidRootPart.Position.Z))
      end
    end
  end
end, M1 = {}, x = function(y, y, r, B, V, g, x, d, F, O, s, a)
  if s <= 33 then
    if s <= 32 then
      local e = g - 128
      local w = (128 * O) + e
      return 91, a, y, 2 + B, w, O
    else
      local e, w = 128 * (y - 128), B - 128
      return 141, a, w + ((16384 * x) + e), 3, g, O
    end
  elseif s <= 34 then
    local x, e = (O - 128) * 128, F - 128
    local F = ((16384 * d) + e) + x
    return 151, a, y, 3 + B, g, F
  elseif s <= 35 then
    return 69, a[4], y, B, g, O
  else
    V[r] = d
    return 140, a, y, B, g, O
  end
end, Z1 = function(y, r, B)
  local V, g, x, d, F, O, s, a, e, w, P, b, M, R, j, N, p, c, X, _, n, A, Z = y:p()
  local q, J, m, L, z, f, G, T, E, I, k, t, l, S, U, h, Q, H, v, Y, o, C, D, K = g, x, B, r, d, F, O, s, a, e, w, P, b, M, R, j, N, p, c, X, _, n, A, Z
  while V do
    if q <= 86 then
      if q <= 42 then
        if q <= 20 then
          if q <= 9 then
            if q <= 4 then
              q, J, G, t, l, H, v, Y = y:D(H, m, t, v, l, q, G, Y, J)
            else
              q, m, G, I, h, Q = y:M(G, h, t, o, C, Q, q, I, k, H, m)
            end
          elseif q <= 14 then
            if q <= 11 then
              q, m, G, v = y:A(D, q, m, o, G, C, v, Y)
            else
              q, z, f, E, t = y:F(G, m, k, t, I, z, q, f, E)
            end
          elseif q <= 17 then
            q, z, G, l, h = y:L(H, l, J, Q, z, G, q, h)
          else
            q, G, k, C = y:O(m, z, C, k, q, G)
          end
        elseif q <= 31 then
          if q <= 25 then
            q, J, G, I, k = y:G(T, m, k, q, G, l, J, I, t)
          else
            q, J, m, z, f, G, E, h = y:q(f, q, o, z, C, m, v, Q, G, J, h, E, T, I)
          end
        elseif q <= 36 then
          q, J, f, G, I, k = y:x(f, h, G, S, I, T, l, t, k, q, J)
        elseif q <= 39 then
          q, f, G, H = y:y(T, m, G, q, H, J, f)
        else
          q, z, T, v = y:w(q, T, v, G, m, z)
        end
      elseif q <= 64 then
        if q <= 53 then
          if q <= 47 then
            q, J, z, f, G, E, l, Q = y:f(E, m, f, U, l, q, z, J, G, Q, I)
          elseif q <= 50 then
            q, L, z, G, C, D = y:u(C, L, m, G, z, q, D)
          else
            q, J, L, z, l, U, o = y:h(G, Y, m, z, h, v, t, f, E, I, l, U, q, Q, H, k, S, J, o, L, T)
          end
        elseif q <= 58 then
          q, G, I, t, l, v = y:z(h, q, m, z, l, G, v, Y, U, I, t)
        else
          q, m, z, G, E = y:r(k, E, z, m, I, G, q, f)
        end
      elseif q <= 75 then
        if q <= 69 then
          q, J, L, f, G, h, H = y:_(L, h, f, E, Y, q, v, J, G, H, z, m)
        else
          q, m, z, G, H, Y = y:V(l, q, m, o, h, H, Q, z, Y, G)
        end
      elseif q <= 80 then
        q, J, G, l, h, Q, o = y:k(J, q, Q, l, o, h, t, m, G)
      elseif q <= 83 then
        q, L, z, G, k = y:C(m, q, L, k, I, E, G, z, f)
      else
        q, z, G, Q = y:e(G, v, H, Q, q, z, E, m)
      end
    elseif q <= 129 then
      if q <= 107 then
        if q <= 96 then
          if q <= 91 then
            c = q <= 88
            p, F, M, A, e, Z = y:P(f, l, U, m, k, h, q, c, G)
            q, f, G, k, l, U = p, F, M, A, e, Z
          else
            q, m, f, G, h, D = y:a(q, D, Q, f, m, G, H, T, h)
          end
        elseif q <= 101 then
          q, m, G, E, k, o = y:v(z, E, G, t, m, o, q, k)
        else
          q, J, L, z, G, I, l, H = y:E(L, h, z, l, J, q, I, H, f, v, G, m)
        end
      elseif q <= 118 then
        if q <= 112 then
          q, J, f, G, I, h, v = y:t(G, v, q, J, z, f, I, h, m)
        elseif q <= 115 then
          q, z, G, t, H = y:K(S, G, t, m, q, z, l, H)
        else
          q, z, G, E, I, Y = y:i(m, E, I, G, k, t, z, q, Y)
        end
      elseif q <= 123 then
        if q <= 120 then
          q, G, U = y:l(q, J, G, U)
        else
          q, E, k = y:Y(E, U, G, S, m, q, k, l, J)
        end
      elseif q <= 126 then
        q, J, G, I, l, U = y:U(U, J, I, l, q, G, m)
      else
        q, m, z, G, C = y:N(I, J, q, K, G, C, m, k, E, D, z)
      end
    elseif q <= 151 then
      if q <= 140 then
        if q <= 134 then
          if q <= 131 then
            q, o, K = y:R(q, G, m, K, J, o)
          else
            q, J, G, t, v = y:j(v, o, J, m, G, q, t, Y)
          end
        elseif q <= 137 then
          q, G, k, Q, H = y:X(Q, q, H, v, G, Y, k, m)
        else
          q, I, t, h = y:g(q, G, h, t, m, J, I)
        end
      elseif q <= 145 then
        q, m, L, z, G, T, E, v, C = y:T(z, T, f, L, v, o, q, C, G, E, Y, m)
      else
        q, L, z, G, E, I, t, Y = y:o(I, q, G, E, k, L, z, t, m, Y)
      end
    elseif q <= 162 then
      if q <= 156 then
        q, L, z, G, E, l, S, U = y:I(G, f, l, k, L, E, I, U, S, m, z, T, q)
      else
        R, B, d, b, w, j, _, P, r = y:s(K, J, T, C, m, I, S, D, l, G, q, k)
        if R == 1 then
          return L, z, G
        elseif R == 2 then
          q, J, G, T, I, l, S, C = B, d, b, w, j, _, P, r
        end
      end
    elseif q <= 167 then
      if q <= 164 then
        q, m, E, k = y:W(z, E, m, k, G, q)
      else
        q, J, f, G, T, v = y:Q(q, f, o, m, G, J, v, Y, E, T)
      end
    else
      N = q <= 170
      local r, B, V, g, x, d, F, O = y:c(I, v, l, q, S, m, N, t, E, z, J, G)
      q, J, m, z, G, I, t, v = r, B, V, g, x, d, F, O
    end
  end
end, [13] = bit32.countlz, [7401] = function(y, y, y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function()
      local y, B = DetectSeabeast(), checkboat()
      if y then
        repeat
          task.wait()
          TeleportSeaEvents(y)
          local V = y:FindFirstChild("HumanoidRootPart")
          getgenv().AimPos = CFrame.new(V.Position.X, 40, V.Position.Z)
          if r:DistanceFromCharacter(V.Position) < 400 then
            AutoAllSkill()
          end
        until ((if y then not y.Parent else not y) or (y.Health.Value <= 0)) or not Settings["Auto Upgrade Race V2-V3"]
      elseif B then
        local y = CFrame.new(753.0653686523438, B.WorldPivot.Y, 6994.5146484375)
        if (B.VehicleSeat.Position - y.Position).Magnitude > 50 then
          B.VehicleSeat.CFrame = y
        elseif not (r.Character.Humanoid.Sit) then
          toTarget(B.VehicleSeat.CFrame)
        end
      else
        local y = CFrame.new(-11.94833755493164, 10.293913841247559, 2957.010498046875)
        if (y.Position - r.Character.HumanoidRootPart.Position).Magnitude > 8 then
          toTarget(y)
        else
          game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
        end
      end
    end
  end
end, xy = function(y, r, B, V, g, x, d, F, O)
  if g <= 29 then
    if g <= 28 then
      local s, a, e = d[3], d[5], d[2]
      local w, P = s + a, a <= 0
      s, a = w >= e, w <= e
      e = (P and s) or (not P and a)
      d[3] = w
      if e then
        return 92, O, B, V, w
      else
        return 135, O, B, V, r
      end
    else
      return 60, (O - 128) + (B * 128), 2, V, r
    end
  elseif g <= 30 then
    local d = 1 + B
    local s = y[96](F, d)
    return ((s < 128) and 132) or 67, d, s, V, r
  elseif g <= 31 then
    return 34, 1 + O, B, V, r
  else
    local y = V - 128
    local V = (128 * x) + y
    return 123, O, 2 + B, V, r
  end
end, B1 = function(y, r, B, V, g, x, d)
  if V <= 19 then
    if V <= 18 then
      local F = y[96](B, 1 + g)
      return ((128 > F) and 13) or 30, g, r, F
    else
      r[x] = d
      return 31, g, r, x
    end
  elseif V <= 20 then
    local V = y[96](B, g + 3)
    local y, B, F, O, s = r - 128, (x - 128) * 128, (d - 128) * 2097152, 16384 * (V % 128), V % 128
    local d = (V - s) * 2097152
    s = (y + (B + O)) + (d + F)
    return 23, g + 4, s, x
  else
    return 11, 1 + g, r, x
  end
end, [52] = function(y, y, y, y, y)
  return function()
    return function(y)
      game.CoreGui.RobloxGui.Enabled = y
    end
  end
end, [70] = assert, o = function(y, r, B, V, g, x, d, F, O, s, a)
  if B <= 148 then
    if B <= 146 then
      return 98, d, 1 + F, V, g, r, O, a
    elseif B <= 147 then
      local e, w = (r - 128) * 128, x - 128
      local x = (O * 16384) + (w + e)
      return 91, d, F, V + 3, g, x, O, a
    else
      local x = y[96](s, 1 + V)
      return ((x < 128) and 56) or 53, d, F, V, g, r, O, x
    end
  elseif B <= 149 then
    local x = y[96](s, F)
    return ((128 > x) and 16) or 111, d, F, V, x, r, O, a
  elseif B <= 150 then
    local B = y[96](s, V)
    return ((128 > B) and 75) or 114, B, F, V, g, r, O, a
  else
    local B = y[96](s, V)
    return ((B >= 128) and 3) or 171, d, F, V, g, r, B, a
  end
end, iy = function(y, r, B, V, g, x, d, F)
  if g <= 106 then
    if g <= 105 then
      local O = r[d]
      if O then
        return 104, O, F, d, r, x
      else
        return 30, V, F, d, r, x
      end
    else
      local O = (F - 128) + (d * 128)
      return 34, V + 2, O, d, r, x
    end
  elseif g <= 107 then
    local O = 1 + F
    local s = y[96](r, O)
    return ((s < 128) and 1) or 121, O, s, d, r, x
  elseif g <= 108 then
    local g = y[96](r, 2 + V)
    return ((g < 128) and 73) or 12, V, F, d, r, g
  else
    local r, V, g, O = F + 1, (5 + d) % 256, 84215045, 0
    y[88](y.O1, O, (y[94](y[63](B, r + O), y.D1[V], g)))
    return 78, r, g, y.M1[V], 4, x
  end
end, [7403] = function(y, y, y, y, y)
  return function(y)
    return function(y)
      if not (y) then
        return false
      end
      if y:find("Cooldown") then
        if y:find("ZCooldown") then
          return true
        elseif y:find("XCooldown") then
          return true
        elseif y:find("CCooldown") then
          return true
        elseif y:find("VCooldown") then
          return true
        end
      end
      return false
    end
  end
end, [120] = function(y, y, y, y, y, y, y)
  return function(y)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    return function(y)
      local x = y ~= nil
      local d = y or r(B.Data.Level.Value)
      y = B.PlayerGui.Main:FindFirstChild("Quest")
      local function r()
        local F = (x and select(1, V())) or (if x then not x else GetQuestText() ~= "")
        return F
      end
      if not d or not d.Pos then
        return
      elseif y then
        if r() then
          return
        end
      else
        return
      end
      local y, V, x = ((typeof(d.Pos) == "CFrame") and d.Pos.Position) or d.Pos, B.Character and B.Character:FindFirstChild("HumanoidRootPart"), B.Character and B.Character:FindFirstChild("Humanoid")
      if V then
        if not x then
          return
        end
      else
        return
      end
      if ((y - V.Position).Magnitude <= 8) and (x.Health > 0) then
        g.EnsureFloatForce(V)
        g.QuestClaimCount = g.QuestClaimCount + 1
        pcall(function()
          task.wait(2)
          if r() then
            return
          elseif x.Health <= 0 then
            return
          end
          for B = 1, 2, 1 do
            pcall(function()
              CommF:InvokeServer("StartQuest", tostring(d.QuestName), d.Id)
            end)
            task.wait(1)
            if r() then
              return
            elseif x.Health <= 0 then
              return
            end
          end
        end)
        g.QuestClaimCount = g.QuestClaimCount - 1
      else
        toTarget(CFrame.new(y) * CFrame.new(0, 4, 2), true)
      end
    end
  end
end, [92] = function(y, y, y, y)
  return function()
    return function(y, r, B)
      local V = {}
      for g, g in pairs(y:GetChildren()) do
        if g:IsA("BasePart") then
          if (g.Position - r).Magnitude <= B then
            table.insert(V, g)
          end
        end
      end
      return V
    end
  end
end, S = function(y, ...)
  return (...)[...]
end, _y = function(y, r, B, V, g, x, d, F, O, s, a, e, w, P, b)
  if P <= 68 then
    if P <= 67 then
      local M = y[96](x, 1 + O)
      return ((128 <= M) and 140) or 5, a, w, M, e, B, d, s, g, V, b
    else
      local M = y[96](x, 2 + O)
      return ((M < 128) and 98) or 118, a, w, F, M, B, d, s, g, V, b
    end
  elseif P <= 69 then
    local x, O, M, R = y[51], (w + 45) % 256, y[15](r), r - (r % 4)
    local r, j = R - 1, 4 + 0
    local N = 0 - j
    return 22, {a, j, nil, r + 0, N}, w, O, 45, x, 41, 37, M, 757935405, R
  elseif P <= 70 then
    local r = y[96](d, 2)
    return ((128 > r) and 74) or 15, a, r, F, e, B, d, s, g, V, b
  else
    return ((e <= 121) and 117) or 17, a, w, F, e, B, d, s, g, V, b
  end
end, [5121] = function(y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    local B = y[2]
    local V = y[3]
    local g = y[4]
    local x = y[5]
    return function()
      local y, d = QuestDojoTrainer(), CFrame.new(5868.453125, 1207.7784423828125, 870.819580078125) * CFrame.new(0, 4, -2)
      if getgenv().QuestTrainer then
        if (getgenv().QuestTrainer.BeltName == "White") and (getgenv().QuestTrainer.CountKillMob < 20) then
          SaveSettings("QuestDojo", true)
          local F = V()
          local V = (F and F.Text) or ""
          if F then
            local F = DetectMob(V)
            if F then
              while true do
                task.wait()
                sizepart(F)
                BringMob(F)
                UsedualFlock()
                ClickM1(F)
                if game:GetService("Players").LocalPlayer.PlayerGui.TransformationHUD.ImageLabel.Visible and (Settings["Auto Finish Train Quest"] or Settings["Auto Finish Train Draco Quest"]) then
                  toTarget(F.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                elseif Settings["Select Weapon"] == "Blox Fruit" then
                  toTarget(F.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit, 0))
                else
                  toTarget(F.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
                local O = IsMobAlive(F)
                if if O then not Settings["Auto Quest Dojo Trainer"] else not O then
                  break
                end
              end
              if getgenv().QuestTrainer then
                if getgenv().QuestTrainer.CountKillMob then
                  getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
                end
              end
            else
              local F = DetectPartSpawnMob(V, true)
              if F then
                Instance.new("IntValue", F).Name = "Ignored"
                while true do
                  task.wait()
                  toTarget(F.CFrame * CFrame.new(0, 60, 0))
                  local O, s = F.Position, r.Character.HumanoidRootPart
                  if (((O - s.Position).Magnitude <= 100) or DetectMob(V)) or not Settings["Auto Quest Dojo Trainer"] then
                    break
                  end
                end
                wait(1)
              else
                DeleteIgnoredMobSpawn()
              end
            end
          else
            TakeQuestLevel()
          end
        elseif (getgenv().QuestTrainer.BeltName == "White") and (getgenv().QuestTrainer.CountKillMob >= 20) then
          SaveSettings("QuestDojo", false)
          getgenv().QuestTrainer = nil
        elseif (getgenv().QuestTrainer.BeltName == "Yellow") and (getgenv().QuestTrainer.CountKillMob < 5) then
          SaveSettings("QuestDojo", true)
          local V, F = DetectQuestSeaDragon(), checkboat()
          if V then
            repeat
              task.wait()
              TeleportSeaEvents(V)
              local O = V:FindFirstChild("HumanoidRootPart") or V:FindFirstChild("Engine")
              getgenv().AimPos = CFrame.new(O.Position.X, 40, O.Position.Z)
              if V:FindFirstChildWhichIsA("Humanoid") then
                UsedualFlock()
                ClickM1(V, true)
              elseif r:DistanceFromCharacter(O.Position) < 400 then
                AutoAllSkill()
              end
            until (((if V then not V.Parent else not V) or (V:FindFirstChildWhichIsA("Humanoid") and (V.Humanoid.Health <= 0))) or (V:FindFirstChild("Health") and (V.Health.Value <= 0))) or not Settings["Auto Quest Dojo Trainer"]
            if getgenv().QuestTrainer then
              if getgenv().QuestTrainer.CountKillMob then
                getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
              end
            end
          elseif not F then
            local V = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
            if (V.Position - r.Character.HumanoidRootPart.Position).Magnitude > 8 then
              toTarget(V)
            else
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
            end
          else
            task.spawn(function()
              NoclipBoat(F)
            end)
            local V = DecectPartRoughSea()
            if V then
              wait(1)
              g[5][g[4]] = if g[5][g[4]] == 0 then 7000 else 0
              Instance.new("IntValue", V).Name = "Ignored"
              wait(0.5)
            end
            getgenv().RoughSea = g[5][g[4]]
            V = CFrame.new(-32975.9921875, F.WorldPivot.Y, 25963.7109375) * CFrame.new(0, F.WorldPivot.Y, 0 + RoughSea)
            if r.Character.Humanoid.Sit then
              manageTween(F.VehicleSeat, V, 150, "TweenBoat")
            else
              toTarget(F.VehicleSeat.CFrame)
            end
          end
        elseif (getgenv().QuestTrainer.BeltName == "Yellow") and (getgenv().QuestTrainer.CountKillMob >= 5) then
          SaveSettings("QuestDojo", false)
          getgenv().QuestTrainer = nil
        elseif (getgenv().QuestTrainer.BeltName == "Purple") and (getgenv().QuestTrainer.CountKillMob < 3) then
          SaveSettings("QuestDojo", true)
          local V = DetectEliteHunter()
          if V then
            StackFarm = false
            local F = r.PlayerGui:FindFirstChild("TrackedQuestFrame")
            F = F and (F:FindFirstChild("Frame"))
            if ((if F then not F:FindFirstChild("header") else not F) or not F:FindFirstChild("progress")) or not string.find(F.header.textLabel.Text .. (" " .. F.progress.Text), V.Name) then
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
            else
              while true do
                task.wait()
                sizepart(V)
                if Settings["Select Weapon"] == "Blox Fruit" then
                  toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                  toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
                ClickM1(V)
                UsedualFlock()
                local F = IsMobAlive(V)
                if if F then not Settings["Auto Quest Dojo Trainer"] else not F then
                  break
                end
              end
              if getgenv().QuestTrainer then
                if getgenv().QuestTrainer.CountKillMob then
                  getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
                end
              end
            end
            return
          end
        elseif (getgenv().QuestTrainer.BeltName == "Purple") and (getgenv().QuestTrainer.CountKillMob >= 3) then
          SaveSettings("QuestDojo", false)
          getgenv().QuestTrainer = nil
        elseif (getgenv().QuestTrainer.BeltName == "Green") and (getgenv().QuestTrainer.CountKillMob == 300) then
          SaveSettings("QuestDojo", true)
          if game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible and (tonumber(game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.TextLabel.Text) == 6) then
            local V = tick()
            while true do
              wait()
              local F, O = tick() - V, getgenv
              if ((F >= O().QuestTrainer.Progress) or not game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible) or not Settings["Auto Quest Dojo Trainer"] then
                break
              end
            end
            getgenv().QuestTrainer = nil
            SaveSettings("QuestDojo", false)
          else
            local V = checkboat()
            if not V then
              local F = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
              if (F.Position - r.Character.HumanoidRootPart.Position).Magnitude > 8 then
                toTarget(F)
              else
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
              end
            else
              task.spawn(function()
                NoclipBoat(V)
              end)
              local F = DecectPartRoughSea()
              if F then
                wait(1)
                g[5][g[4]] = if g[5][g[4]] == 0 then 7000 else 0
                Instance.new("IntValue", F).Name = "Ignored"
                wait(0.5)
              end
              getgenv().RoughSea = g[5][g[4]]
              F = CFrame.new(-32975.9921875, V.WorldPivot.Y, 25963.7109375) * CFrame.new(0, V.WorldPivot.Y, 0 + RoughSea)
              if r.Character.Humanoid.Sit then
                manageTween(V.VehicleSeat, F, 150, "TweenBoat")
              else
                toTarget(V.VehicleSeat.CFrame)
              end
            end
          end
        elseif (getgenv().QuestTrainer.BeltName == "Red") and (getgenv().QuestTrainer.CountKillMob == 0) then
          SaveSettings("QuestDojo", true)
          local V = workspace:FindFirstChild("SeaBeasts")
          local F
          for O, O in ipairs((V and V:GetChildren()) or {}) do
            if O.Name == "SeaBeast1" then
              if IsMobAlive(O) then
                F = O
                break
              end
            end
          end
          local O, s = CheckNameBoss("Terrorshark"), checkboat()
          V = not O
          local a = if O then V else ((F and (r:DistanceFromCharacter(F.HumanoidRootPart.Position) < 2000)) and F) or DetectSeaEvents(true)
          if O then
            x.AvoidThreat = nil
            x.AvoidTarget = nil
          elseif (a and s) and (x.AvoidThreat ~= a) then
            local F = a:FindFirstChild("HumanoidRootPart") or a:FindFirstChild("Engine")
            if F then
              local e = Vector3.new(s.VehicleSeat.Position.X - F.Position.X, 0, s.VehicleSeat.Position.Z - F.Position.Z)
              x.AvoidTarget = CFrame.new(s.VehicleSeat.Position + ((((e.Magnitude > 1) and e.Unit) or Vector3.new(1, 0, 0)) * 2500))
              x.AvoidThreat = a
            end
          elseif x.AvoidThreat then
            local F = x.AvoidThreat.Parent
            local e = if F then x.AvoidThreat:FindFirstChild("Health") and (x.AvoidThreat.Health.Value <= 0) else not F
            if e then
              x.AvoidThreat = nil
              x.AvoidTarget = nil
            elseif x.AvoidThreat:FindFirstChildWhichIsA("Humanoid") then
              if x.AvoidThreat:FindFirstChildWhichIsA("Humanoid").Health <= 0 then
                x.AvoidThreat = nil
                x.AvoidTarget = nil
              end
            end
          end
          if O then
            repeat
              task.wait()
              TeleportSeaEvents(O)
              a = O:FindFirstChild("HumanoidRootPart")
              getgenv().AimPos = CFrame.new(a.Position.X, 40, a.Position.Z)
              if O:FindFirstChildWhichIsA("Humanoid") then
                UsedualFlock()
                ClickM1(O, true)
              elseif r:DistanceFromCharacter(a.Position) < 400 then
                AutoAllSkill()
              end
            until ((if O then not O.Parent else V) or (O.Humanoid.Health <= 0)) or not Settings["Auto Quest Dojo Trainer"]
            getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
          elseif s then
            local V = x.AvoidTarget
            local F = if V then not V else DecectPartRoughSea()
            if F then
              wait(1)
              g[5][g[4]] = if g[5][g[4]] == 0 then 7000 else 0
              Instance.new("IntValue", F).Name = "Ignored"
              wait(0.5)
            end
            getgenv().RoughSea = g[5][g[4]]
            F = x.AvoidTarget or (CFrame.new(-32975.9921875, s.WorldPivot.Y, 25963.7109375) * CFrame.new(0, s.WorldPivot.Y, 0 + RoughSea))
            if r.Character.Humanoid.Sit then
              manageTween(s.VehicleSeat, F, 150, "TweenBoat")
            else
              toTarget(s.VehicleSeat.CFrame)
            end
          else
            local V = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
            if (V.Position - r.Character.HumanoidRootPart.Position).Magnitude > 8 then
              toTarget(V)
            else
              game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
            end
          end
        elseif getgenv().QuestTrainer.BeltName == "Red" then
          if getgenv().QuestTrainer.CountKillMob > 0 then
            SaveSettings("QuestDojo", false)
            getgenv().QuestTrainer = nil
          end
        end
      elseif r:DistanceFromCharacter(d.Position) > 8 then
        toTarget(d)
      elseif y then
        if y.Quest.Progress >= y.Quest.Goal then
          game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/InteractDragonQuest"):InvokeServer(unpack({[1] = {NPC = "Dojo Trainer", Command = "ClaimQuest"}}))
          wait(1)
          return
        end
        if y.Quest.BeltName == "White" then
          getgenv().QuestTrainer = {BeltName = "White", CountKillMob = 0}
        elseif y.Quest.BeltName == "Yellow" then
          getgenv().QuestTrainer = {BeltName = "Yellow", CountKillMob = 0}
        elseif y.Quest.BeltName == "Green" then
          local r, V = getgenv(), {BeltName = "Green", CountKillMob = 300}
          V.Progress, r.QuestTrainer = y.Quest.Progress, V
        elseif y.Quest.BeltName == "Purple" then
          getgenv().QuestTrainer = {BeltName = "Purple", CountKillMob = 0}
        elseif y.Quest.BeltName == "Red" then
          getgenv().QuestTrainer = {BeltName = "Red", CountKillMob = 0}
        else
          B[5][B[4]].CreateNoti({Title = "Banana Cat Hub", Desc = "That's enough training for today... Come back tomorrow and we can continue.\n or dont support Belt Currently", ShowTime = 5})
          wait(5)
          return
        end
      end
    end
  end
end, [9] = function(y, y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function()
      local y = GetNameDoubleQuest()
      if not (y) then
        return false
      end
      local B, V = pairs
      for g, x in B(r) do
        if string.find(y, g) then
          V = g
          break
        end
      end
      if V and Settings["Select Quest Fishing"] then
        for r, B in next, Settings["Select Quest Fishing"], nil do
          if string.find(y, r) then
            return true
          end
        end
        return false
      end
      return true
    end
  end
end, g = function(y, r, B, V, g, x, d, F)
  if r <= 138 then
    local O = y[96](x, B)
    return ((128 > O) and 152) or 121, O, g, V
  elseif r <= 139 then
    local r = y[96](x, 1 + B)
    return ((128 > r) and 101) or 1, F, r, V
  else
    local y, r, B = d[5], d[1], d[4]
    local x, O = y + r, r <= 0
    y, r = x >= B, x <= B
    B = (O and y) or (not O and r)
    d[5] = x
    if B then
      return 36, F, g, x
    else
      return 47, F, g, V
    end
  end
end, [10764] = function(y, y, y, y, y, y)
  return function(y, r, r)
    local r = y[1]
    return function()
      FLYING = false
      if game.Players.LocalPlayer.PlayerGui:FindFirstChild("ScreenGuiFly") then
        game.Players.LocalPlayer.PlayerGui.ScreenGuiFly:Destroy()
      end
      if flyKeyDown or flyKeyUp then
        flyKeyDown:Disconnect()
        flyKeyUp:Disconnect()
      end
      if r.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        r.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
      end
      pcall(function()
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
      end)
    end
  end
end, [21] = typeof, i = function(y, r, B, V, g, x, d, F, O, s)
  if O <= 116 then
    local a = (128 * (V - 128)) + ((x - 128) + (16384 * d))
    return 61, F, 3 + g, B, a, s
  elseif O <= 117 then
    local d = y[96](r, 2 + g)
    return ((128 > d) and 135) or 67, F, g, B, V, d
  else
    local y = ((B - 128) * 128) + ((V - 128) + (x * 16384))
    return 68, F + 3, g, y, V, s
  end
end, dy = function(y, r, B, V, g, x, d, F, O)
  if d <= 5 then
    if d <= 4 then
      return 20, 1 + F, g, x, V
    else
      local s = x - 128
      local a = (128 * V) + s
      return 14, F, 2 + g, a, V
    end
  elseif d <= 6 then
    local d = y[96](r, F + 3)
    local r, s, a, e, w = x - 128, 128 * (V - 128), (O - 128) * 2097152, (d % 128) * 16384, d % 128
    local O = 2097152 * (d - w)
    w = (e + r) + ((O + s) + a)
    return 20, 4 + F, g, w, V
  else
    local r = y[96](B, g + 1)
    return ((128 > r) and 5) or 25, F, g, x, r
  end
end, p1 = function(y, r, B, ...)
  local V = y[60](...)
  y[85](V, 1, V.n, B + 1, r)
end, S1 = function(y, r, B, V, g, x, d, F, O)
  if x <= 33 then
    if x <= 32 then
      local s = F - 128
      local a = (128 * O) + s
      return 19, 2 + B, g, d, a
    else
      local O = y[96](V, B + 1)
      return ((128 <= O) and 24) or 8, B, g, d, O
    end
  elseif x <= 34 then
    local O = (d - 128) * 128
    local s = (r - 128) + (O + (F * 16384))
    return 23, 3 + B, g, s, F
  elseif x <= 35 then
    local x = y[96](V, B + 3)
    local y, V, O, s = g - 128, 128 * (d - 128), (r - 128) * 2097152, (x % 128) * 16384
    local r = (y + (((2097152 * (x - (x % 128))) + O) + V)) + s
    return 11, B + 4, r, d, F
  else
    return 23, B + 1, g, d, F
  end
end, [62] = function(y, y, y, y)
  return function(y, r)
    local r = y[1]
    return function()
      local y, B, V = next, game:GetService("CollectionService"):GetTagged("_ChestTagged")
      local g, x, d = 1 / 0
      for F, O in y, B, V do
        if O:GetAttribute("IsDisabled") then
        else
          if O:FindFirstChild("Ignored") then
          else
            F = r:DistanceFromCharacter(O.Position)
            if F < g then
              local y = i
              g, x, d = F, y, O
            else
            end
          end
        end
      end
      return d
    end
  end
end, b = {}}, {}):q1(...)
