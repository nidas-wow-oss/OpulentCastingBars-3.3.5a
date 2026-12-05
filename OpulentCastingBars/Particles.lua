SCB.Particles = {}
SCB.FX        = SCB.FX or {}

local function GetBarDimensions()
    local f = SCB.Bar.frame
    local cx, cy = f:GetCenter()
    if not cx then return nil end
    return cx, cy, f:GetWidth(), f:GetHeight()
end

local TEX_FROST = SCB.TEX_PATH .. "frost\\"

function SCB.Particles:CreateFrostBG()
    local f   = SCB.Bar.frame
    local tex = f:CreateTexture(nil, "BACKGROUND", nil, -1)
    tex:SetAllPoints(f)
    tex:SetTexture(TEX_FROST .. "FrostBG_Frost")
    tex:SetAlpha(0.85)

    local mask = SCB.Compat.CreateMaskTexture(f)
    mask:SetTexture("Interface\\BUTTONS\\WHITE8X8",
                    "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    mask:SetPoint("TOPLEFT",    f, "TOPLEFT")
    mask:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT")
    mask:SetWidth(1)
    SCB.Compat.AddMaskTexture(tex, mask)

    self.frostBGTex  = tex
    self.frostBGMask = mask
end

function SCB.Particles:UpdateFrostBG(schoolKey, progress)
    if not self.frostBGMask then return end
    if schoolKey ~= "frost" then
        self.frostBGTex:SetAlpha(0)
        self.frostBGMask:SetWidth(1)
        return
    end
    self.frostBGTex:SetAlpha(0.85)
    self.frostBGMask:SetWidth(math.max(SCB.Bar.frame:GetWidth() * progress, 1))
end

function SCB.Particles:ResetFrostBG()
    if self.frostBGMask then self.frostBGMask:SetWidth(1) end
    if self.frostBGTex  then self.frostBGTex:SetAlpha(0) end
end

function SCB.Particles:UpdateFrostfireLayers(schoolKey, progress)
    local bar = SCB.Bar
    if schoolKey ~= "frostfire" then
        if bar.maskGivreFrostfire then bar.maskGivreFrostfire:SetWidth(1) end
        return
    end
    if bar.maskGivreFrostfire then
        bar.maskGivreFrostfire:SetWidth(math.max(bar.frame:GetWidth() * progress, 1))
    end
end

function SCB.Particles:ResetFrostfireLayers()
    local bar = SCB.Bar
    if bar.maskGivreFrostfire then bar.maskGivreFrostfire:SetWidth(1) end
    if bar.texGivreFrostfire  then bar.texGivreFrostfire:SetAlpha(0)  end
end

local isRunning    = false
local castDuration = 5
local currentFX    = nil

function SCB.Particles:Init()
    self:CreateFrostBG()

    local container  = SCB.Bar.particleContainer
    local frameInner = SCB.Bar.frameInner

    local texMask = SCB.Bar.texMask
    if texMask then
        for _, t in ipairs(SCB.Bar.texContoursFire) do
            SCB.Compat.AddMaskTexture(t, texMask)
        end
    end
end

local initedFX = {}
local activeFX = nil

local function RegionSet(frame)
    local set = {}
    for _, r in ipairs({ frame:GetRegions() }) do set[r] = true end
    return set
end

local function NewRegions(frame, before, list)
    for _, r in ipairs({ frame:GetRegions() }) do
        if not before[r] then list[#list + 1] = r end
    end
end

local function SetFXVisible(fx, on)
    local list = fx and fx._scbRegions
    if not list then return end
    for i = 1, #list do
        if on then
            list[i]:Show()
            SCB.Compat.ApplyClip(list[i])
        else
            list[i]:Hide()
        end
    end
end

function SCB.Particles:EnsureFX(key)
    local fx = SCB.FX[key]
    if fx and not initedFX[fx] then
        initedFX[fx] = true
        if fx.Init then
            local container, bar = SCB.Bar.particleContainer, SCB.Bar.frameInner
            local beforeC, beforeB = RegionSet(container), RegionSet(bar)
            fx.Init(container, bar)
            if key ~= "void" then
                local list = {}
                NewRegions(container, beforeC, list)
                NewRegions(bar, beforeB, list)
                fx._scbRegions = list
                if fx ~= activeFX then SetFXVisible(fx, false) end
            end
        end
    end
    return fx
end

function SCB.Particles:Start(duration)
    isRunning    = true
    castDuration = duration or 5

    self:ResetFrostBG()

    if activeFX and activeFX.Reset then activeFX.Reset() end

    local schoolKey = SCB.Bar.currentSchoolKey or "neutral"
    currentFX = self:EnsureFX(schoolKey)
    if currentFX ~= activeFX then
        SetFXVisible(activeFX, false)
        activeFX = currentFX
        SetFXVisible(activeFX, true)
        if activeFX and activeFX.Reset then activeFX.Reset() end
    end
    self._fxAccum = 0
    if currentFX and currentFX.Start then
        currentFX.Start(castDuration)
    end
end

function SCB.Particles:Stop(success)
    isRunning = false
    self:ResetFrostBG()

    if currentFX and currentFX.Stop then
        currentFX.Stop(success)
    end
end

function SCB.Particles:ResetAll()

    if activeFX and activeFX.Reset then activeFX.Reset() end
    self:ResetFrostfireLayers()
end

function SCB.Particles:UpdateCirclesFade(dt)

    if currentFX then
        if currentFX.UpdateCirclesFade then currentFX.UpdateCirclesFade(dt) end
        if currentFX.UpdateFade        then currentFX.UpdateFade(dt) end
    end
end

function SCB.Particles:Update(dt, progress)
    local schoolKey = SCB.Bar.currentSchoolKey

    self:UpdateFrostBG(schoolKey, progress)
    self:UpdateFrostfireLayers(schoolKey, progress)

    if not currentFX then return end

    self._fxAccum = (self._fxAccum or 0) + dt
    if self._fxAccum < 0.033 then return end
    dt = self._fxAccum
    self._fxAccum = 0

    local cx, cy, barW, barH = GetBarDimensions()
    if not cx then return end

    local school = SCB.Bar.currentSchool
    local mL = (school and school.fillMarginL or 0) * barW + (school and school.fillMarginLPx or 0)
    local mR = (school and school.fillMarginR or 0) * barW + (school and school.fillMarginRPx or 0)
    local fillW   = barW - mL - mR
    local fillLX  = cx - barW * 0.5 + mL
    local frontProgress = progress
    if school and school.reverseDir then
        frontProgress = 1 - progress
    end
    local frontX  = fillLX + fillW * frontProgress

    currentFX.Update(dt, progress, frontX, cy, barW, barH, fillLX, fillW)
end
