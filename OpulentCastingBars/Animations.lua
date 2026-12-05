SCB.Animations = {}

local COMPLETE_FADE_DURATION  = 0.65
local FAIL_SHAKE_INTERVAL     = 0.04
local FAIL_SHAKE_COUNT        = 4
local FAIL_SHAKE_AMOUNT       = 3
local FAIL_FADE_DURATION      = 0.50

local fadeFrame   = CreateFrame("Frame")
fadeFrame:Hide()
local _fadeActive = false
local _fadeDone   = nil
local _fadeTarget = nil
local _fadeAlpha  = 1
local _fadeSpeed  = 0

local _fadePhase    = "fade"
local _fadeHold     = 0
local _fadeHoldFill = nil
local _fadeHoldCol  = nil

local COMPLETE_HOLD_DURATION = 0.25
local RECAST_FLASH_DURATION  = 0.30
local _recastFlash  = false
local _recastTimer  = 0
local RECAST_FLASH_DURATION = 0.30
local PUSHBACK_FLASH_DURATION = 0.25
local PUSHBACK_FLASH_COLOR    = { 1.0, 0.25, 0.15 }
local _pushbackFlash  = false
local _pushbackTimer  = 0
local _pushbackFill   = nil
local HIGHLIGHT_COLORS = {
    frost      = { 0.7, 0.95, 1.0  },
    fire       = { 1.0, 0.6,  0.15 },
    lava       = { 1.0, 0.5,  0.05 },
    inferno    = { 1.0, 0.40, 0.02 },
    felfire    = { 0.15, 1.0, 0.15 },
    frostfire  = { 0.6, 0.85, 1.0  },
    earth      = { 0.9, 0.75, 0.45 },
    shadow     = { 0.6, 0.2,  0.9  },
    nature     = { 0.3, 1.0,  0.25 },
    mistweaver = { 0.21, 0.98, 0.71 },
    herbalism  = { 0.3, 1.0,  0.25 },
    mining     = { 0.8, 0.65, 0.35 },
    lumber     = { 0.72, 0.50, 0.22 },
    fishing    = { 0.35, 0.80, 1.0  },
    void       = { 0.55, 0.20, 1.0  },
    arcane     = { 0.7, 0.3,  1.0  },
    arcaneum   = { 0.62, 0.40, 1.0  },
    chaos      = { 0.2, 0.9,  0.3  },
    holy       = { 1.0, 0.95, 0.5  },
    thunder    = { 0.6, 0.8,  1.0  },
    aim        = { 1.0, 0.15, 0.05 },
    alliance   = { 0.2, 0.5,  1.0  },
    horde      = { 1.0, 0.15, 0.05 },
    metal      = { 0.95, 0.82, 0.58 },
    honey_icon = { 1.0,  0.82, 0.30 },
    default    = { 1.0, 1.0,  0.85 },
}
local HIGHLIGHT_DURATION = 0.18

local EMPOWER_PULSE_COUNT    = 3
local EMPOWER_PULSE_DURATION = 0.18
local EMPOWER_PULSE_GAP      = 0.08
local EMPOWER_PULSE_COLOR    = { 1.0, 0.88, 0.45 }

local _empowerPulseActive = false
local _empowerPulseTimer  = 0
local _empowerPulseIndex  = 0
local _empowerPulsePhase  = "pulse"

fadeFrame:SetScript("OnUpdate", function(self_frame, dt)

    if _empowerPulseActive then
        _empowerPulseTimer = _empowerPulseTimer + dt

        local fill = SCB.Bar and SCB.Bar.texFill
        if not fill then
            _empowerPulseActive = false
        elseif _empowerPulsePhase == "pulse" then
            local t = _empowerPulseTimer / EMPOWER_PULSE_DURATION
            if t >= 1 then

                fill:SetVertexColor(1, 1, 1)
                _empowerPulseIndex = _empowerPulseIndex + 1
                if _empowerPulseIndex > EMPOWER_PULSE_COUNT then
                    _empowerPulseActive = false
                else
                    _empowerPulsePhase = "gap"
                    _empowerPulseTimer = 0
                end
            else

                local intensity = math.sin(t * math.pi)
                local c = EMPOWER_PULSE_COLOR
                fill:SetVertexColor(
                    1 - (1 - c[1]) * intensity,
                    1 - (1 - c[2]) * intensity,
                    1 - (1 - c[3]) * intensity)
            end
        elseif _empowerPulsePhase == "gap" then
            if _empowerPulseTimer >= EMPOWER_PULSE_GAP then
                _empowerPulsePhase = "pulse"
                _empowerPulseTimer = 0
            end
        end
    end

    if _recastFlash then
        _recastTimer = _recastTimer + dt
        local t = _recastTimer / RECAST_FLASH_DURATION
        local school = SCB.Bar and (SCB.Bar.currentSchoolKey or "default")
        local fill = SCB.Bar and SCB.Bar.texFill
        if t >= 1 then
            _recastFlash = false
            if fill then fill:SetVertexColor(1, 1, 1) end
        else
            if fill then
                local intensity = math.sin(t * math.pi)
                local col = HIGHLIGHT_COLORS[school] or HIGHLIGHT_COLORS.default
                fill:SetVertexColor(
                    1 - (1 - col[1]) * intensity,
                    1 - (1 - col[2]) * intensity,
                    1 - (1 - col[3]) * intensity)
            end
        end
    end

    if _pushbackFlash then
        _pushbackTimer = _pushbackTimer + dt
        local t = _pushbackTimer / PUSHBACK_FLASH_DURATION
        if t >= 1 then
            _pushbackFlash = false
            if _pushbackFill then
                _pushbackFill:SetVertexColor(1, 1, 1)
                _pushbackFill = nil
            end
        else
            local intensity = math.sin(t * math.pi)
            if _pushbackFill then
                local c = PUSHBACK_FLASH_COLOR
                _pushbackFill:SetVertexColor(
                    1 - (1 - c[1]) * intensity,
                    1 - (1 - c[2]) * intensity,
                    1 - (1 - c[3]) * intensity)
            end
        end
    end

    if not _fadeActive or not _fadeTarget then
        if not (_empowerPulseActive or _recastFlash or _pushbackFlash) then
            self_frame:Hide()
        end
        return
    end

    if _fadePhase == "hold" then
        _fadeHold = _fadeHold - dt
        local t = 1 - (_fadeHold / COMPLETE_HOLD_DURATION)

        local intensity
        if t < 0.4 then
            intensity = t / 0.4
        elseif t < 0.6 then
            intensity = 1
        else
            intensity = (1 - t) / 0.4
        end
        if _fadeHoldFill then
            local col = _fadeHoldCol or {1, 1, 0.85}
            _fadeHoldFill:SetVertexColor(
                1 - (1 - col[1]) * intensity,
                1 - (1 - col[2]) * intensity,
                1 - (1 - col[3]) * intensity)
        end
        if _fadeHold <= 0 then
            if _fadeHoldFill then
                _fadeHoldFill:SetVertexColor(1, 1, 1)
                _fadeHoldFill = nil
                _fadeHoldCol  = nil
            end
            _fadePhase = "fade"
        else
            _fadeTarget:SetAlpha(1)
            if SCB.Bar and SCB.Bar.texSabre and SCB.Bar._sabreActive then
                SCB.Bar.texSabre:SetAlpha(1)
            end
        end
        return
    end

    _fadeAlpha = _fadeAlpha - dt * _fadeSpeed
    if _fadeAlpha <= 0 then
        _fadeAlpha  = 0
        _fadeActive = false
        _fadeTarget:SetAlpha(0)
        if SCB.Bar and SCB.Bar.texSabre then SCB.Bar.texSabre:SetAlpha(0) end

        if SCB.Bar and SCB.Bar.texBG then SCB.Bar.texBG:SetAlpha(1) end
        _fadeTarget = nil
        if _fadeDone then _fadeDone() end
        return
    end
    _fadeTarget:SetAlpha(_fadeAlpha)

    if SCB.Bar and SCB.Bar.texSabre and SCB.Bar._sabreActive then
        SCB.Bar.texSabre:SetAlpha(_fadeAlpha)
    end

    if SCB.Bar and SCB.Bar.texBG then
        local school = SCB.Bar.currentSchool
        if school and school.bgFastFade then

            local bgAlpha = math.max(0, (_fadeAlpha - 0.5) * 2)
            SCB.Bar.texBG:SetAlpha(bgAlpha)
        end
    end
end)

local function StartFade(frame, duration, onDone)
    _fadeTarget = frame
    _fadeAlpha  = frame:GetAlpha()
    _fadeSpeed  = _fadeAlpha / duration
    _fadeDone   = onDone
    _fadeActive = true
    fadeFrame:Show()
end

local function CancelFade()
    if _fadeActive and _fadeTarget then
        _fadeTarget:SetAlpha(1)
    end
    if _fadeHoldFill then
        _fadeHoldFill:SetVertexColor(1, 1, 1)
        _fadeHoldFill = nil
        _fadeHoldCol  = nil
    end
    _recastFlash = false
    _pushbackFlash = false
    if _pushbackFill then
        _pushbackFill:SetVertexColor(1, 1, 1)
        _pushbackFill = nil
    end
    _empowerPulseActive = false
    if SCB.Bar then
        if SCB.Bar.texFill      then SCB.Bar.texFill:SetVertexColor(1, 1, 1)      end
        if SCB.Bar.texFillRight then SCB.Bar.texFillRight:SetVertexColor(1, 1, 1) end
    end
    _fadeActive = false
    _fadePhase  = "fade"
    _fadeHold   = 0
    _fadeDone   = nil
    _fadeTarget = nil
end

function SCB.Animations:Cancel(frame)
    CancelFade()

    if SCB.Bar and SCB.Bar.frameInner then
        SCB.Bar.frameInner:SetAlpha(1)
    end
    local anchor = SCB.Config:Get("anchor")
    local x      = SCB.Config:Get("x")
    local y      = SCB.Config:Get("y")
    frame:ClearAllPoints()
    frame:SetPoint(anchor, UIParent, anchor, x, y)
    frame:SetAlpha(1)

end

function SCB.Animations:FlashRecast()
    _recastTimer = 0
    _recastFlash = true
    fadeFrame:Show()
end

function SCB.Animations:PlayComplete(frame, gen, onDone)

    if gen ~= SCB.Bar.castGeneration then
        if onDone then onDone() end
        return
    end

    CancelFade()
    frame:SetAlpha(1)

    local school     = SCB.Bar.currentSchoolKey or "default"
    local col        = HIGHLIGHT_COLORS[school] or HIGHLIGHT_COLORS.default
    local schoolData = SCB.Schools and SCB.Schools.data and SCB.Schools.data[school]
    local noHold     = schoolData and schoolData.noCompletionHold

    if not noHold then

        local currentSchool = SCB.Schools and SCB.Schools.data[school]
        local fill
        if currentSchool and currentSchool.fillMask then

            local fx = SCB.FX and SCB.FX[school]
            fill = fx and fx.texFillA or SCB.Bar.texFill
        else
            fill = SCB.Bar.texFill
        end
        if fill then
            _fadeHoldFill = fill
            _fadeHoldCol  = col
        end
        _fadePhase = "hold"
        _fadeHold  = COMPLETE_HOLD_DURATION
    else

        _fadePhase = "fade"
        _fadeHold  = 0
    end

    _fadeTarget = frame
    _fadeAlpha  = 1
    _fadeSpeed  = 1 / COMPLETE_FADE_DURATION
    _fadeDone   = onDone
    _fadeActive = true
    fadeFrame:Show()
end

function SCB.Animations:PlayFail(frame, onDone)
    CancelFade()

    local anchor = SCB.Config:Get("anchor")
    local origX  = SCB.Config:Get("x")
    local origY  = SCB.Config:Get("y")
    local shakeCount = 0

    frame:SetAlpha(1)
    StartFade(frame, FAIL_FADE_DURATION, function()
        frame:ClearAllPoints()
        frame:SetPoint(anchor, UIParent, anchor, origX, origY)
        if onDone then onDone() end
    end)

    local function doShake()
        if not SCB.Bar.isFading then return end

        shakeCount = shakeCount + 1
        if shakeCount > FAIL_SHAKE_COUNT then
            frame:ClearAllPoints()
            frame:SetPoint(anchor, UIParent, anchor, origX, origY)
            return
        end

        local offsetX = (shakeCount % 2 == 0) and FAIL_SHAKE_AMOUNT or -FAIL_SHAKE_AMOUNT
        frame:ClearAllPoints()
        frame:SetPoint(anchor, UIParent, anchor, origX + offsetX, origY)
        SCB.Compat.After(FAIL_SHAKE_INTERVAL, doShake)
    end

    doShake()
end

function SCB.Animations:PlayPushback(frame)

    local school = SCB.Bar and SCB.Bar.currentSchoolKey or "default"
    local currentSchool = SCB.Schools and SCB.Schools.data[school]
    if currentSchool and currentSchool.fillMask then
        local fx = SCB.FX and SCB.FX[school]
        _pushbackFill = (fx and fx.texFillA) or (SCB.Bar and SCB.Bar.texFill)
    else
        _pushbackFill = SCB.Bar and SCB.Bar.texFill
    end
    _pushbackTimer = 0
    _pushbackFlash = true
    fadeFrame:Show()
end

function SCB.Animations:PlayEmpowerPulse()
    _empowerPulseActive = true
    fadeFrame:Show()
    _empowerPulseTimer  = 0
    _empowerPulseIndex  = 1
    _empowerPulsePhase  = "pulse"
end
