SCB.Commands = {}

function SCB.Commands:Register()
    SLASH_OCB1 = "/ocb"
    SLASH_OCB2 = "/opulentcastingbars"
    SlashCmdList["OCB"] = function(msg)
        SCB.Commands:Handle(msg)
    end
end

function SCB.Commands:Handle(msg)

    local args = {}
    for word in msg:gmatch("%S+") do
        table.insert(args, word:lower())
    end

    local cmd = args[1]

    if not cmd or cmd == "" then
        SCB.Options:Toggle()
        return
    end

    if cmd == "options" or cmd == "config" or cmd == "opt" then
        SCB.Options:Toggle()
        return
    end

    if cmd == "fps" then
        local school = args[2] or SCB.Config:Get("defaultSchool") or "neutral"
        if not SCB.Schools:Exists(school) then
            print("|cffFF9900[OCB]|r Unknown school: " .. school)
            return
        end
        local probe = SCB.Commands._fpsProbe or CreateFrame("Frame")
        SCB.Commands._fpsProbe = probe
        local phase, t, n, worst, worstAt, idleAvg, idleWorst = "idle", 0, 0, 0, 0
        print("|cff00CCFF[OCB]|r Measuring " .. school .. ": stand still for 8 seconds...")
        probe:SetScript("OnUpdate", function(self, dt)
            t, n = t + dt, n + 1
            if dt > worst then worst, worstAt = dt, t end
            if phase == "idle" and t >= 3 then
                idleAvg, idleWorst = n / t, 1 / worst
                phase, t, n, worst = "cast", 0, 0, 0
                SCB.Bar:StartCast("FPS Test", 5, school)
            elseif phase == "cast" and t >= 5 then
                self:SetScript("OnUpdate", nil)
                print(string.format(
                    "|cff00CCFF[OCB]|r %s  idle: %.0f fps (low %.0f)  casting: %.0f fps (low %.0f, %d ms freeze at %.1fs)",
                    school, idleAvg, idleWorst, n / t, 1 / worst, worst * 1000, worstAt))
            end
        end)
        return
    end

    if cmd == "test" then
        local school   = args[2] or "neutral"
        local duration = tonumber(args[3]) or 3

        if not SCB.Schools:Exists(school) then
            print("|cffFF9900[OCB]|r School '" .. school ..
                  "' not yet available. Using neutral.")
            school = "neutral"
        end

        duration = math.max(0.5, math.min(duration, 60))

        local displayName = SCB.Schools:Get(school).name
        print(string.format(
            "|cff00CCFF[OCB]|r Testing |cffffff00%s|r — |cffAAFFAA%.1fs|r",
            displayName, duration))

        SCB.Bar:StartCast(displayName .. " — Test", duration, school)
        return
    end

    if cmd == "debug" then
        SCB._debugMode = not SCB._debugMode
        if SCB._debugMode then
            print("|cff00CCFF[OCB]|r |cffFF9900Debug ON|r — Lance des sorts pour voir les spellIDs.")
        else
            print("|cff00CCFF[OCB]|r Debug OFF.")
        end
        return
    end

    if cmd == "stop" then
        SCB.Bar:StopCast(false)
        return
    end

    if cmd == "lock" then
        SCB.Config:Set("locked", true)
        SCB.Bar.frame:EnableMouse(false)
        print("|cff00CCFF[OCB]|r Bar |cffFF4444locked|r.")
        return
    end

    if cmd == "unlock" then
        SCB.Config:Set("locked", false)
        SCB.Bar.frame:EnableMouse(true)
        print("|cff00CCFF[OCB]|r Bar |cff00FF00unlocked|r — drag to reposition.")
        return
    end

    if cmd == "schools" then
        print("|cff00CCFF[OCB]|r Available schools :")
        for key, school in pairs(SCB.Schools.data) do
            print("  |cffffff00" .. key .. "|r  →  " .. school.name)
        end
        return
    end

    self:PrintHelp()
end

function SCB.Commands:PrintHelp()
    print("|cff00CCFFOpulent Casting Bars|r — Commands :")
    print("  |cffffff00/ocb|r                           Open options")
    print("  |cffffff00/ocb test [school] [seconds]|r   Preview a cast")
    print("  |cffffff00/ocb stop|r                      Stop current cast")
    print("  |cffffff00/ocb lock|r  /  |cffffff00unlock|r            Lock/unlock bar")
    print("  |cffffff00/ocb schools|r                   List available schools")
    print("  |cffffff00/ocb help|r                      Show this message")
    print(" ")
    print("  Schools : neutral, frost, fire, earth, arcane, arcaneum, nature, shadow, holy, physical")
    print("  Example : |cffffff00/ocb test earth 5|r")
end
