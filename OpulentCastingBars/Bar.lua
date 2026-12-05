SCB.Bar = {}

local UPDATE_RATE = 0.016

local function TruncateSpellName(text)
    if type(text) ~= "string" then return "" end
    if not (SCB and SCB.Config and SCB.Config.Get and SCB.Config:Get("textNameTruncate")) then
        return text
    end
    local maxChars = 30
    if #text <= maxChars then return text end
    return text:sub(1, maxChars - 3) .. "..."
end

local SPARK = {
    aim              = { 1.0, 0.65, 0.55, 0.391, 0.543 },
    alliance         = { 0.55, 0.81, 1.0, 0.391, 0.543 },
    arcaneum         = { 0.86, 0.8, 1.0, 0.391, 0.527 },
    arctic           = { 0.62, 0.89, 1.0, 0.391, 0.527 },
    bronze           = { 1.0, 0.82, 0.55, 0.383, 0.539 },
    chaos            = { 0.76, 1.0, 0.67, 0.406, 0.539 },
    chiji            = { 0.77, 1.0, 0.97, 0.375, 0.566 },
    earth            = { 1.0, 0.83, 0.62, 0.398, 0.535 },
    engrenages       = { 1.0, 0.82, 0.6, 0.402, 0.535 },
    felfire          = { 0.55, 1.0, 0.55, 0.391, 0.547 },
    fire             = { 1.0, 0.68, 0.57, 0.406, 0.531 },
    fishing          = { 0.55, 0.96, 1.0, 0.344, 0.594 },
    fists            = { 0.68, 0.94, 1.0, 0.371, 0.566 },
    frost            = { 0.65, 0.91, 1.0, 0.406, 0.531 },
    frostfire        = { 0.98, 0.89, 1.0, 0.414, 0.527 },
    herbalism        = { 0.55, 1.0, 0.63, 0.344, 0.594 },
    holy             = { 1.0, 0.93, 0.78, 0.387, 0.547 },
    honey_icon       = { 1.0, 0.79, 0.56, 0.395, 0.531 },
    horde            = { 1.0, 0.7, 0.55, 0.391, 0.547 },
    inferno          = { 1.0, 0.72, 0.55, 0.395, 0.523 },
    lava             = { 1.0, 0.71, 0.55, 0.391, 0.543 },
    metal            = { 1.0, 0.89, 0.76, 0.402, 0.539 },
    metal_icon       = { 1.0, 0.89, 0.76, 0.41, 0.535 },
    mining           = { 1.0, 0.84, 0.62, 0.363, 0.582 },
    mistweaver       = { 0.55, 1.0, 0.86, 0.398, 0.551 },
    moon             = { 0.55, 0.78, 1.0, 0.395, 0.551 },
    mossystone       = { 0.58, 1.0, 0.89, 0.383, 0.566 },
    mossystone_icon  = { 0.6, 1.0, 0.9, 0.367, 0.551 },
    nature           = { 0.7, 1.0, 0.63, 0.402, 0.539 },
    neutral          = { 0.62, 0.92, 1.0, 0.375, 0.555 },
    neutral2         = { 0.63, 0.94, 1.0, 0.41, 0.523 },
    neutral3         = { 1.0, 0.6, 0.57, 0.391, 0.551 },
    paladin          = { 1.0, 0.79, 0.65, 0.438, 0.613 },
    sacred           = { 1.0, 0.91, 0.79, 0.441, 0.609 },
    shadow           = { 0.74, 0.6, 1.0, 0.406, 0.535 },
    skinning         = { 1.0, 0.84, 0.67, 0.387, 0.574 },
    thunder          = { 0.55, 0.85, 1.0, 0.391, 0.57 },
    viking           = { 0.64, 0.95, 1.0, 0.406, 0.527 },
    void             = { 0.57, 0.59, 1.0, 0.406, 0.531 },
    water            = { 0.55, 0.9, 1.0, 0.375, 0.574 },
}

function SCB.Bar:Create()
    local cfg = SCB.Config
    local w   = cfg:Get("barWidth")
    local h   = cfg:Get("barHeight")

    local wrapper = CreateFrame("Frame", "OpulentCastingBarsWrapper", UIParent)
    wrapper:SetSize(w, h)
    wrapper:SetFrameStrata(SCB.Config:Get("barStrata") or "MEDIUM")
    wrapper:SetMovable(true)
    wrapper:SetClampedToScreen(true)
    wrapper:EnableMouse(false)

    if wrapper.SetPropagateMouseClicks then
        wrapper:SetPropagateMouseClicks(true)
    end
    wrapper:Hide()

    wrapper:SetScript("OnMouseDown", function(_, btn)
        if btn == "LeftButton" and not SCB.Config:Get("locked") then
            wrapper:StartMoving()
        end
    end)
    wrapper:SetScript("OnMouseUp", function()
        wrapper:StopMovingOrSizing()
        local point, _, _, x, y = wrapper:GetPoint()
        SCB.Config:Set("anchor", point)
        SCB.Config:Set("x", x)
        SCB.Config:Set("y", y)
    end)

    local f = CreateFrame("Frame", "OpulentCastingBarsFrame", wrapper)
    f:SetAllPoints(wrapper)
    f:SetFrameStrata(SCB.Config:Get("barStrata") or "MEDIUM")

    local texBGLight = f:CreateTexture(nil, "BACKGROUND", nil, -2)
    texBGLight:SetAllPoints(f)
    texBGLight:SetAlpha(0)
    texBGLight:SetBlendMode("ADD")

    local texBG = f:CreateTexture(nil, "BACKGROUND")
    texBG:SetAllPoints(f)

    local texFill = f:CreateTexture(nil, "ARTWORK")
    texFill:SetAllPoints(f)

    local texMask = SCB.Compat.CreateMaskTexture(f)
    texMask:SetTexture("Interface\\BUTTONS\\WHITE8X8", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    texMask:SetPoint("TOPLEFT",    f, "TOPLEFT")
    texMask:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT")
    texMask:SetWidth(1)
    SCB.Compat.AddMaskTexture(texFill, texMask)

    local texFrame = f:CreateTexture(nil, "OVERLAY")
    texFrame:SetAllPoints(f)

    local texFrameLight = f:CreateTexture(nil, "OVERLAY", nil, 2)
    texFrameLight:SetAllPoints(f)
    texFrameLight:SetAlpha(0)
    texFrameLight:SetBlendMode("ADD")

    local texContour = f:CreateTexture(nil, "OVERLAY", nil, 1)
    texContour:SetAllPoints(f)

    local spellNameFS = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    spellNameFS:SetPoint("LEFT", f, "LEFT", 66, 6)
    spellNameFS:SetJustifyH("LEFT")
    spellNameFS:SetTextColor(1, 1, 1, 1)
    spellNameFS:SetShadowOffset(1, -1)
    spellNameFS:SetFont(spellNameFS:GetFont(), 11)

    local castTimerFS = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    castTimerFS:SetPoint("RIGHT", f, "RIGHT", -60, 6)
    castTimerFS:SetJustifyH("RIGHT")
    castTimerFS:SetTextColor(1, 1, 1, 0.9)
    castTimerFS:SetShadowOffset(1, -1)
    castTimerFS:SetFont(castTimerFS:GetFont(), 11)

    local texBGRed = f:CreateTexture(nil, "BACKGROUND", nil, 0)
    texBGRed:SetAllPoints(f)
    texBGRed:SetAlpha(0)
    local maskBGRed = SCB.Compat.CreateMaskTexture(f)
    maskBGRed:SetTexture("Interface\\BUTTONS\\WHITE8X8",
                         "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    maskBGRed:SetPoint("TOPLEFT",    f, "TOPLEFT")
    maskBGRed:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT")
    maskBGRed:SetWidth(1)
    SCB.Compat.AddMaskTexture(texBGRed, maskBGRed)

    local texFrameRed = f:CreateTexture(nil, "OVERLAY", nil, 0)
    texFrameRed:SetAllPoints(f)
    texFrameRed:SetAlpha(0)
    local maskFrameRed = SCB.Compat.CreateMaskTexture(f)
    maskFrameRed:SetTexture("Interface\\BUTTONS\\WHITE8X8",
                            "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    maskFrameRed:SetPoint("TOPLEFT",    f, "TOPLEFT")
    maskFrameRed:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT")
    maskFrameRed:SetWidth(1)
    SCB.Compat.AddMaskTexture(texFrameRed, maskFrameRed)

    local texFillEffects = {}
    for i = 1, 6 do
        local t = f:CreateTexture(nil, "ARTWORK", nil, 1)
        t:SetAllPoints(f)
        t:SetAlpha(0)
        texFillEffects[i] = t
    end

    local texContoursFire = {}
    for i = 1, 6 do
        local t = f:CreateTexture(nil, "OVERLAY", nil, 2)
        t:SetAllPoints(f)
        t:SetAlpha(0)
        texContoursFire[i] = t
    end

    local texGivreFrostfire = f:CreateTexture(nil, "OVERLAY", nil, 1)
    texGivreFrostfire:SetAllPoints(f)
    texGivreFrostfire:SetAlpha(0)
    local maskGivreFrostfire = SCB.Compat.CreateMaskTexture(f)
    maskGivreFrostfire:SetTexture("Interface\\BUTTONS\\WHITE8X8",
                                  "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    maskGivreFrostfire:SetPoint("TOPLEFT",    f, "TOPLEFT")
    maskGivreFrostfire:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT")
    maskGivreFrostfire:SetWidth(1)
    SCB.Compat.AddMaskTexture(texGivreFrostfire, maskGivreFrostfire)

    local texFillEffectsFrostfire = {}
    for i = 1, 5 do
        local t = f:CreateTexture(nil, "ARTWORK", nil, 1)
        t:SetAllPoints(f)
        t:SetAlpha(0)
        texFillEffectsFrostfire[i] = t
    end

    local sableFrame = CreateFrame("Frame", nil, f)
    sableFrame:SetSize(w, h)
    sableFrame:SetPoint("CENTER", f, "CENTER", 0, 0)
    sableFrame:SetFrameLevel(f:GetFrameLevel())
    local texSabre = sableFrame:CreateTexture(nil, "BACKGROUND", nil, -2)
    texSabre:SetAllPoints(sableFrame)
    texSabre:SetAlpha(0)

    local sableAG   = sableFrame:CreateAnimationGroup()
    local sableTrans = sableAG:CreateAnimation("Translation")
    sableTrans:SetSmoothing("NONE")
    sableAG:SetLooping("NONE")

    local texFillLeft = f:CreateTexture(nil, "ARTWORK")
    texFillLeft:SetAllPoints(f)
    texFillLeft:SetAlpha(0)
    local maskFillLeft = SCB.Compat.CreateMaskTexture(f)
    maskFillLeft:SetTexture("Interface\\BUTTONS\\WHITE8X8", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    maskFillLeft:SetPoint("TOPLEFT",    f, "TOPLEFT")
    maskFillLeft:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT")
    maskFillLeft:SetWidth(1)
    SCB.Compat.AddMaskTexture(texFillLeft, maskFillLeft)

    local texFillRight = f:CreateTexture(nil, "ARTWORK")
    texFillRight:SetAllPoints(f)
    texFillRight:SetAlpha(0)
    local maskFillRight = SCB.Compat.CreateMaskTexture(f)
    maskFillRight:SetTexture("Interface\\BUTTONS\\WHITE8X8", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    maskFillRight:SetPoint("TOPRIGHT",    f, "TOPRIGHT")
    maskFillRight:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT")
    maskFillRight:SetWidth(1)
    SCB.Compat.AddMaskTexture(texFillRight, maskFillRight)

    local texFillEnding = f:CreateTexture(nil, "ARTWORK", nil, 2)
    texFillEnding:SetAllPoints(f)
    texFillEnding:SetAlpha(0)
    texFillEnding:SetBlendMode("ADD")

    local texSpark, texSpark2 = f:CreateTexture(nil, "ARTWORK", nil, 3), f:CreateTexture(nil, "ARTWORK", nil, 3)
    for _, t in ipairs({ texSpark, texSpark2 }) do
        t:SetTexture(SCB.TEX_PATH .. "Spark")
        t:SetBlendMode("ADD")
        t:Hide()
    end

    local particleContainer = CreateFrame("Frame", "SCBParticleContainer", f)
    particleContainer:SetPoint("CENTER", f, "CENTER")
    particleContainer:SetSize(w + 120, h + 120)
    particleContainer:SetFrameLevel(f:GetFrameLevel() + 10)

    self._accum = 0
    f:SetScript("OnUpdate", function(_, dt)
        self._accum = self._accum + dt
        if self._accum < UPDATE_RATE then return end
        SCB.Bar:_Tick(self._accum)
        self._accum = 0
    end)

    self.frame             = wrapper
    self.frameInner        = f
    self.texBGLight        = texBGLight
    self.texBG             = texBG
    self.texFill           = texFill
    self.texMask           = texMask
    self.texFrame          = texFrame
    self.texFrameLight     = texFrameLight
    self.texContour        = texContour
    self.spellNameText     = spellNameFS
    self.castTimerText     = castTimerFS
    self.particleContainer = particleContainer

    self.texBGRed        = texBGRed
    self.maskBGRed       = maskBGRed
    self.texFrameRed     = texFrameRed
    self.maskFrameRed    = maskFrameRed
    self.texFillEffects  = texFillEffects
    self.texContoursFire = texContoursFire

    self.texGivreFrostfire        = texGivreFrostfire
    self.maskGivreFrostfire       = maskGivreFrostfire
    self.texFillEffectsFrostfire  = texFillEffectsFrostfire
    self.texSabre                 = texSabre
    self.sableFrame               = sableFrame
    self.sableAG                  = sableAG
    self.sableTrans               = sableTrans

    self.texFillLeft    = texFillLeft
    self.maskFillLeft   = maskFillLeft
    self.texFillRight   = texFillRight
    self.maskFillRight  = maskFillRight
    self.texFillEnding  = texFillEnding
    self.texSpark       = texSpark
    self.texSpark2      = texSpark2

    for _, t in ipairs(texFillEffects) do
        SCB.Compat.AddMaskTexture(t, texMask)
    end

    SCB.Compat.AddMaskTexture(texBGLight, texMask)

    SCB.Compat.AddMaskTexture(texFrameLight, texMask)

    for _, t in ipairs(texFillEffectsFrostfire) do
        SCB.Compat.AddMaskTexture(t, texMask)
    end

    self.isActive   = false
    self.isFading   = false
    self.castStart  = 0
    self.castEnd    = 0
    self.currentSchool = nil

    SCB.Particles:Init()
end

local MAX_REMEMBERED = 8
local preloaded = {}
local preloadHolder

local function HoldTexture(path)
    local t = preloadHolder:CreateTexture(nil, "BACKGROUND")
    t:SetAllPoints(preloadHolder)
    t:SetTexture(path)
end

function SCB.Bar:PreloadTheme(key)
    if preloaded[key] then return end
    local school = SCB.Schools:Get(key)
    if not school then return end
    preloaded[key] = true
    if not preloadHolder then

        preloadHolder = CreateFrame("Frame", nil, UIParent)
        preloadHolder:SetSize(1, 1)
        preloadHolder:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", 0, 0)
        preloadHolder:SetAlpha(0)
    end
    SCB.Particles:EnsureFX(key)
    for _, v in pairs(school) do
        if type(v) == "string" and v:find("\\", 1, true) then
            HoldTexture(v)
        elseif type(v) == "table" then
            for _, sub in pairs(v) do
                if type(sub) == "string" and sub:find("\\", 1, true) then HoldTexture(sub) end
            end
        end
    end
end

function SCB.Bar:RememberTheme(key)
    OpulentCastingBarsCharDB = OpulentCastingBarsCharDB or {}
    local list = OpulentCastingBarsCharDB.usedThemes or {}
    OpulentCastingBarsCharDB.usedThemes = list
    for i, k in ipairs(list) do
        if k == key then table.remove(list, i); break end
    end
    list[#list + 1] = key
    if #list > MAX_REMEMBERED then table.remove(list, 1) end
    self:PreloadTheme(key)
end

function SCB.Bar:PreloadRememberedThemes()
    local list = OpulentCastingBarsCharDB and OpulentCastingBarsCharDB.usedThemes
    if not list then return end
    for _, key in ipairs(list) do self:PreloadTheme(key) end
end

function SCB.Bar:ApplySchool(schoolKey)
    local school = SCB.Schools:Get(schoolKey)
    if not school then return end

    SCB.Particles:EnsureFX(schoolKey)

    local configuredW = SCB.Config:Get("barWidth")
    local configuredH = SCB.Config:Get("barHeight")
    local barScale = tonumber(school.barScale) or 1
    local scaledW = math.floor((configuredW * barScale) + 0.5)
    local scaledH = math.floor((configuredH * barScale) + 0.5)
    local defaultW = (SCB.Config.defaults and SCB.Config.defaults.barWidth) or configuredW
    local widthLockedThemes = {
        engrenages = true,
        viking = true,
    }
    local isIconTheme = type(schoolKey) == "string" and schoolKey:find("_icon$") ~= nil
    local lockWidthToDefault = isIconTheme or widthLockedThemes[schoolKey] == true
    local appliedW = lockWidthToDefault and defaultW or scaledW

    self.frame:SetSize(appliedW, scaledH)
    self.particleContainer:SetSize(appliedW + 120, scaledH + 120)

    self.texBG:SetTexture(school.bg)
    if school.bgLight then
        self.texBGLight:SetTexture(school.bgLight)
        self.texBGLight:SetAlpha(1)
    else
        self.texBGLight:SetAlpha(0)
    end
    if school.frameLight then
        self.texFrameLight:SetTexture(school.frameLight)
        self.texFrameLight:SetBlendMode(school.frameLightBlend or "ADD")
        self.texFrameLight:SetAlpha(1)
    else
        self.texFrameLight:SetBlendMode("ADD")
        self.texFrameLight:SetAlpha(0)
    end

    local fillTex = school.fill
    if school.fillEvoker and SCB.Schools.pendingEmpowerFill then
        local _, classFile = UnitClass("player")
        if classFile == "EVOKER" then
            fillTex = school.fillEvoker
        end
    end
    self.texFill:SetTexture(fillTex)

    if school.fillMask then
        self.texFill:SetAlpha(0)
    else
        self.texFill:SetAlpha(1)
    end
    if school.frames then

        local fx = SCB.Particles:EnsureFX("nature")
        if fx and fx.ResetFrame then
            fx.ResetFrame()
        else
            self.texFrame:SetTexture(school.frames[1])
        end
        self.texFrame:SetAlpha(1)
    else

        local frameTex = school.frame
        local fc = SCB.Schools.pendingEmpowerFrame
        if fc then
            if     fc == "red"   and school.frameRed   then frameTex = school.frameRed
            elseif fc == "green" and school.frameGreen then frameTex = school.frameGreen
            elseif fc == "azur"  and school.frameAzur  then frameTex = school.frameAzur
            end
        end
        self.texFrame:SetTexture(frameTex)
        self.texFrame:SetAlpha(1)
    end

    self.texBG:SetAlpha(1)

    self.texBGRed:SetAlpha(0)
    self.maskBGRed:SetWidth(1)
    self.texFrameRed:SetAlpha(0)
    self.maskFrameRed:SetWidth(1)
    for _, t in ipairs(self.texFillEffects)  do t:SetAlpha(0) end
    for _, t in ipairs(self.texContoursFire) do t:SetAlpha(0) end

    self.texGivreFrostfire:SetAlpha(0)
    self.maskGivreFrostfire:SetWidth(1)
    for _, t in ipairs(self.texFillEffectsFrostfire) do t:SetAlpha(0) end

    self.texFillLeft:SetAlpha(0)
    self.texFillRight:SetAlpha(0)
    self.texFillEnding:SetAlpha(0)
    self.maskFillLeft:SetWidth(1)
    self.maskFillRight:SetWidth(1)
    self._aimEndingFired = false
    self._aimEndingT     = 0

    if self.sableAG then self.sableAG:Stop() end
    if self.sableFrame then
        self.sableFrame:ClearAllPoints()
        self.sableFrame:SetPoint("CENTER", self.frameInner, "CENTER", 0, 0)
    end
    self.texSabre:SetAlpha(0)
    self._sabreActive = false

    if school.bgRed then

        self.texBGRed:SetTexture(school.bgRed)
        self.texBGRed:SetAlpha(1)
        self.texFrameRed:SetTexture(school.frameRed)
        self.texFrameRed:SetAlpha(1)

        self.texContour:SetAlpha(0)
        if school.fillEffects then
            for i, t in ipairs(self.texFillEffects) do
                t:SetTexture(school.fillEffects[i] or school.fillEffects[1])
            end
        end
        if school.contours then
            for i, t in ipairs(self.texContoursFire) do
                t:SetTexture(school.contours[i] or school.contours[1])
            end
        end
    elseif school.frostfireEffects then

        self.texContour:SetAlpha(0)
        self.texGivreFrostfire:SetTexture(school.frostfireGivre)
        self.texGivreFrostfire:SetAlpha(1)
        for i, t in ipairs(self.texFillEffectsFrostfire) do
            t:SetTexture(school.frostfireEffects[i] or school.frostfireEffects[1])
        end
    elseif school.contours then

        self.texContour:SetAlpha(0)
        for i, t in ipairs(self.texContoursFire) do
            t:SetTexture(school.contours[i] or school.contours[1])

        end
    else

        if school.contour then
            self.texContour:SetTexture(school.contour)
            self.texContour:SetAlpha(1)
        else
            self.texContour:SetAlpha(0)
        end
    end

    if school.sable then
        self.texSabre:SetTexture(school.sable)
        if self.sableFrame then
            local drop = school.sableDropPx or 23
            self.sableFrame:SetSize(self.frameInner:GetWidth(), self.frameInner:GetHeight())

            self.sableFrame:ClearAllPoints()
            self.sableFrame:SetPoint("CENTER", self.frameInner, "CENTER", 0, 0)

            local dur = (self.castEnd or GetTime()+5) - (self.castStart or GetTime())
            dur = math.max(dur, 0.1)
            self.sableTrans:SetOffset(0, -drop)
            self.sableTrans:SetDuration(dur)
            self.sableAG:Stop()
            self.sableAG:Play()
        end
        self.texSabre:SetAlpha(1)
        self._sabreActive = true
        self._sabreDropPx = school.sableDropPx or 23
    end

    if school.splitFill then

        if school.fillRight then
            self.texFillRight:SetTexture(school.fillRight)
            self.texFillRight:SetAlpha(1)
        end

        if school.fillEnding then
            self.texFillEnding:SetTexture(school.fillEnding)
        end

        local bW = self.frame:GetWidth()
        local oR = bW * (school.fillMarginR or 0)
        self.maskFillRight:ClearAllPoints()
        self.maskFillRight:SetPoint("TOPRIGHT",    self.frameInner, "TOPRIGHT",    -oR, 0)
        self.maskFillRight:SetPoint("BOTTOMRIGHT", self.frameInner, "BOTTOMRIGHT", -oR, 0)
        self.maskFillRight:SetWidth(1)
    end

    self.currentSchool    = school
    self.currentSchoolKey = schoolKey

    local nameOffX  = school.textNameOffX  or 0
    local timerOffX = school.textTimerOffX or 0
    local textOffY  = school.textOffY      or 0
    self.spellNameText:ClearAllPoints()
    self.castTimerText:ClearAllPoints()
    self.spellNameText:SetPoint("LEFT",  self.frameInner, "LEFT",  66 + nameOffX,   4 + textOffY)
    self.castTimerText:SetPoint("RIGHT", self.frameInner, "RIGHT", -60 + timerOffX, 4 + textOffY)

    self.fillMarginL  = school.fillMarginL or 0
    self.fillMarginR  = school.fillMarginR or 0
    self._maskOffsetL   = nil
    self._maskOffsetR   = nil
    self._maskReverseDir = nil

    local d = SPARK[schoolKey]
    self._sparkData = d
    self._sparkQ    = nil
    self.texSpark:Hide()
    self.texSpark2:Hide()
    if d then
        local h = self.frame:GetHeight()
        local sparkH, sparkW = (d[5] - d[4]) * h, h * 0.10
        self._sparkY = (0.5 - (d[4] + d[5]) * 0.5) * h
        self.texSpark:SetVertexColor(d[1], d[2], d[3])
        self.texSpark:SetSize(sparkW, sparkH)
        self.texSpark2:SetVertexColor(d[1], d[2], d[3])
        self.texSpark2:SetSize(sparkW, sparkH)
    end
end

function SCB.Bar:StartCast(spellName, duration, schoolKey, isChannel, isEmpower, spellIcon)
    if not self.frame then return end
    if duration <= 0 then return end

    self.castGeneration = (self.castGeneration or 0) + 1
    local wasActive = self.isActive or self.isFading

    SCB.Animations:Cancel(self.frame)
    self.isFading          = false
    self.isActive          = true
    self.isChannel         = isChannel or false
    self._isEmpower        = isEmpower or false
    self._empowerPulseFired = false
    self.castStart  = GetTime() - duration * 0.10
    self.castEnd    = GetTime() + duration
    self._accum     = 0
    self._lastTenths = nil
    self.currentSpellIcon = spellIcon
    self.currentSpellName = spellName or ""

    if SCB._blizzardDynamic then
        SCB.HideBlizzardBarFrames(true)
    end

    self.frame:SetScale(SCB.Config:Get("scale") or 0.8)

    self:ApplySchool(schoolKey or "frost")

    if SCB.Config:Get("showSpellName") then
        self.spellNameText:SetText(TruncateSpellName(self.currentSpellName))
    else
        self.spellNameText:SetText("")
    end
    if SCB.Config:Get("showCastTime") then
        self.castTimerText:SetText(string.format("%.1f", duration))
    else
        self.castTimerText:SetText("")
    end

    SCB.Bar:ApplyTextPrefs()

    self.texMask:SetWidth(self.frame:GetWidth() * 0.10)

    SCB.Particles:Start(duration)

    self.frame:SetAlpha(1)

    SCB.Compat.After(0, function()
        if self.isActive then
            self.frame:Show()
        end
    end)

    if wasActive then
        SCB.Animations:FlashRecast()
    end
end

function SCB.Bar:StopCast(success)
    if not self.isActive then return end
    if self.isFading then return end

    self.isActive = false
    self.isFading = true
    self.texSpark:Hide()
    self.texSpark2:Hide()

    if self._sabreActive and self.sableFrame and self.sableAG then
        local drop = self._sabreDropPx or 23
        local now  = GetTime()
        local total = math.max((self.castEnd or now) - (self.castStart or now), 0.001)
        local elapsed = math.min(now - (self.castStart or now), total)
        local progress = math.min(elapsed / total, 1)
        local frozenY = -drop * progress

        self.sableFrame:ClearAllPoints()
        self.sableFrame:SetPoint("CENTER", self.frameInner, "CENTER", 0, frozenY)
        self.sableAG:Stop()
    end

    local gen = self.castGeneration

    SCB.Particles:Stop(success)

    if success then

        if self.currentSchool and self.currentSchool.splitFill then

            local barW  = self.frame:GetWidth()
            local fillW = barW * (1 - (self.fillMarginL or 0) - (self.fillMarginR or 0))
            local halfFillW = fillW * 0.5
            self.texMask:SetWidth(halfFillW)
            self.maskFillRight:SetWidth(halfFillW)
        elseif not (self.currentSchool and self.currentSchool.reverseFill) then

            self.texMask:SetWidth(self.frame:GetWidth())
        end
        SCB.Animations:PlayComplete(self.frame, gen, function()
            self.isFading = false
            SCB.Particles:ResetAll()
            if not self.isActive and SCB.Config:Get("hideWhenIdle") then
                self.frame:Hide()
            end
        end)
    else
        SCB.Animations:PlayFail(self.frame, function()
            self.isFading = false
            SCB.Particles:ResetAll()
            if not self.isActive and SCB.Config:Get("hideWhenIdle") then
                self.frame:Hide()
            end
        end)
    end
end

function SCB.Bar:ApplyPushback(newStartSec, newEndSec)
    if not self.isActive then return end

    self.castStart = newStartSec - (newEndSec - newStartSec) * 0.10
    self.castEnd   = newEndSec
    SCB.Animations:PlayPushback(self.frameInner)
end

function SCB.Bar:_UpdateSpark(barW, offsetL, offsetR, reverseDir, split)
    if not self._sparkData then return end
    local mask = self.texMask
    local q = mask._q
    if q and q == self._sparkQ then return end
    self._sparkQ = q
    local w = q and mask._step and q * mask._step or mask:GetWidth()
    local x = reverseDir and (barW - offsetR - w) or (offsetL + w)
    local spark = self.texSpark
    spark:SetPoint("CENTER", self.frameInner, "LEFT", x, self._sparkY)
    if not spark:IsShown() then spark:Show() end
    if split then
        local spark2 = self.texSpark2
        spark2:SetPoint("CENTER", self.frameInner, "LEFT", barW - offsetR - w, self._sparkY)
        if not spark2:IsShown() then spark2:Show() end
    end
end

function SCB.Bar:_Tick(elapsed)

    if self.isFading and not self.isActive then
        SCB.Particles:UpdateCirclesFade(elapsed)
        return
    end

    if not self.isActive then return end

    local now       = GetTime()
    local total     = self.castEnd - self.castStart
    local progress  = math.min((now - self.castStart) / total, 1)
    local remaining = math.max(self.castEnd - now, 0)

    local isAim     = self.currentSchool and self.currentSchool.splitFill
    local noReverse = self.currentSchool and self.currentSchool.noReverse
    local reverseFill = (not isAim) and (not noReverse) and (self.isChannel or (self.currentSchool and self.currentSchool.reverseFill))
    local fillProgress = reverseFill and (1 - progress) or progress

    local barW = self.frame:GetWidth()
    local mL   = self.fillMarginL or 0
    local mR   = self.fillMarginR or 0
    local fillMarginLPx = (self.currentSchool and self.currentSchool.fillMarginLPx) or 0
    local fillMarginRPx = (self.currentSchool and self.currentSchool.fillMarginRPx) or 0
    local fillW = barW * (1 - mL - mR) - fillMarginLPx - fillMarginRPx
    local offsetL = barW * mL + fillMarginLPx
    local offsetR = barW * mR + fillMarginRPx
    local reverseDir = self.currentSchool and self.currentSchool.reverseDir

    if (not self._maskOffsetL) or (self._maskOffsetL ~= offsetL) or
       (not self._maskOffsetR) or (self._maskOffsetR ~= offsetR) or
       (self._maskReverseDir ~= reverseDir) then
        self._maskOffsetL = offsetL
        self._maskOffsetR = offsetR
        self._maskReverseDir = reverseDir
        self.texMask:ClearAllPoints()
        if reverseDir then
            self.texMask:SetPoint("TOPRIGHT",    self.frameInner, "TOPRIGHT",    -offsetR, 0)
            self.texMask:SetPoint("BOTTOMRIGHT", self.frameInner, "BOTTOMRIGHT", -offsetR, 0)
        else
            self.texMask:SetPoint("TOPLEFT",    self.frameInner, "TOPLEFT",    offsetL, 0)
            self.texMask:SetPoint("BOTTOMLEFT", self.frameInner, "BOTTOMLEFT", offsetL, 0)
        end
    end

    if self.currentSchool and self.currentSchool.splitFill then
        self.texMask:SetWidth(math.max(fillW * 0.5 * fillProgress, 1))
    else
        self.texMask:SetWidth(math.max(fillW * fillProgress, 1))
    end
    self:_UpdateSpark(barW, offsetL, offsetR, reverseDir, isAim)

    if self.currentSchool and self.currentSchool.splitFill then
        local halfFillW = fillW * 0.5
        self.maskFillRight:SetWidth(math.max(halfFillW * fillProgress, 1))

        if fillProgress >= 0.97 then
            if not self._aimEndingFired then
                self._aimEndingFired = true
                self._aimEndingT     = 0
            end
        end
        if self._aimEndingFired then
            self._aimEndingT = (self._aimEndingT or 0) + elapsed
            local flashAlpha = math.abs(math.sin(self._aimEndingT * math.pi / 0.16)) * 0.90
            self.texFillEnding:SetAlpha(flashAlpha)
        end
    end

    if self._isEmpower and not self._empowerPulseFired and fillProgress >= 0.72 then
        self._empowerPulseFired = true
        SCB.Animations:PlayEmpowerPulse()
    end

    SCB.Particles:Update(elapsed, fillProgress)

    if SCB.Config:Get("showCastTime") then

        local tenths = math.floor(remaining * 10)
        if tenths ~= self._lastTenths then
            self._lastTenths = tenths
            self.castTimerText:SetFormattedText("%.1f", remaining)
        end
    end

    if progress >= 1 then
        self:StopCast(true)
    end
end

function SCB.Bar:Resize(w, h)
    self.frame:SetSize(w, h)
    self.particleContainer:SetSize(w + 120, h + 120)
    SCB.Config:Set("barWidth", w)
    SCB.Config:Set("barHeight", h)
end

local TEXT_COLORS = {
    white  = { 1.0, 1.0, 1.0, 1.0 },
    yellow = { 1.0, 0.85, 0.0, 1.0 },
}

local SCHOOL_COLORS = {
    fire      = { 1.0, 0.4,  0.1,  1.0 },
    frost     = { 0.5, 0.85, 1.0,  1.0 },
    arctic    = { 0.62, 0.90, 1.0,  1.0 },
    arcane    = { 0.7, 0.4,  1.0,  1.0 },
    arcaneum  = { 0.62, 0.40, 1.0,  1.0 },
    shadow    = { 0.7, 0.2,  0.9,  1.0 },
    mistweaver= { 0.21, 0.98, 0.71, 1.0 },
    nature    = { 0.3, 0.9,  0.3,  1.0 },
    holy      = { 1.0, 0.9,  0.5,  1.0 },
    chaos     = { 0.8, 0.1,  0.8,  1.0 },
    frostfire = { 0.4, 0.8,  1.0,  1.0 },
    bronze    = { 1.0, 0.75, 0.2,  1.0 },
    thunder   = { 0.6, 0.7,  1.0,  1.0 },
    aim       = { 1.0, 0.25, 0.05, 1.0 },
    neutral   = { 1.0, 1.0,  1.0,  1.0 },
    lumber    = { 0.72, 0.50, 0.22, 1.0 },
    metal     = { 0.95, 0.82, 0.58, 1.0 },
    metal_icon= { 0.95, 0.82, 0.58, 1.0 },
    engrenages= { 0.95, 0.82, 0.58, 1.0 },
    alliance  = { 0.3, 0.6,  1.0,  1.0 },
    horde     = { 1.0, 0.2,  0.1,  1.0 },
}

function SCB.Bar:ApplyTextPrefs()
    local cfg = SCB.Config
    local school = self.currentSchoolKey or "neutral"
    local school_data = SCB.Schools:Get(school)

    local schoolNameOffX  = (school_data and school_data.textNameOffX)  or 0
    local schoolTimerOffX = (school_data and school_data.textTimerOffX) or 0
    local schoolOffY      = (school_data and school_data.textOffY)      or 0

    local userNamePosX  = cfg:Get("textNamePosX")  or 0
    local userTimerPosX = cfg:Get("textTimerPosX") or 0

    local nameOffX  = schoolNameOffX  + userNamePosX
    local timerOffX = schoolTimerOffX + userTimerPosX
    local nameOffY  = schoolOffY + (cfg:Get("textNamePosY")  or 0)
    local timerOffY = schoolOffY + (cfg:Get("textTimerPosY") or 0)

    local barScale = cfg:Get("scale") or 1
    local fontScale = (barScale > 0 and barScale < 1) and (1 / barScale) or 1

    local textBarW = self.frame:GetWidth()
    local sd = school_data or {}
    local insetL = textBarW * (sd.fillMarginL or 0) + (sd.fillMarginLPx or 0) + 8
    local insetR = textBarW * (sd.fillMarginR or 0) + (sd.fillMarginRPx or 0) + 8

    local fontKey   = cfg:Get("fontFace") or "DEFAULT"
    local outline   = cfg:Get("textOutline") and "OUTLINE" or ""
    local KENYAN    = "Interface\\AddOns\\OpulentCastingBars\\Fonts\\KenyanCoffee.otf"
    local BLIZZARD  = "Fonts\\FRIZQT__.TTF"
    local function resolveFace(fs)
        if fontKey == "DEFAULT" then
            return KENYAN
        elseif fontKey == "BLIZZARD" then
            return BLIZZARD
        elseif fontKey == "GAME_CHINESE" then
            local locale = GetLocale and GetLocale() or ""
            return (locale == "zhTW") and "Fonts\\ARKai_T.ttf" or "Fonts\\ARKai_C.ttf"
        end

        local LSM = LibStub and LibStub("LibSharedMedia-3.0", true)
        if LSM then
            local path = LSM:Fetch(LSM.MediaType.FONT, fontKey, true)
            if path then return path end
        end

        if fontKey:find("%.[a-z]") then
            return "Interface\\AddOns\\OpulentCastingBars\\Fonts\\" .. fontKey
        end
        return KENYAN
    end

    local centered  = cfg:Get("textCentered")

    local function resolveColor(colorKey)
        if colorKey == "custom" then
            local col = cfg:Get("textCustomColor") or {r=1,g=1,b=1}
            return col.r, col.g, col.b, 1
        elseif colorKey == "school" then
            return unpack(SCHOOL_COLORS[school] or TEXT_COLORS.white)
        end
        return unpack(TEXT_COLORS[colorKey] or TEXT_COLORS.white)
    end

    local nameFS       = self.spellNameText
    local nameSize     = cfg:Get("textNameSize")  or 11
    local nameAlign    = cfg:Get("textNameAlign") or "LEFT"
    local nr, ng, nb, na = resolveColor(cfg:Get("textNameColor") or "white")

    nameFS:SetFont(resolveFace(nameFS), nameSize * fontScale, outline)
    nameFS:SetShadowOffset(fontScale, -fontScale)
    nameFS:SetTextColor(nr, ng, nb, na)
    if cfg:Get("showSpellName") then
        nameFS:SetText(TruncateSpellName(self.currentSpellName or ""))
    else
        nameFS:SetText("")
    end

    nameFS:ClearAllPoints()
    if centered then
        nameFS:SetJustifyH("RIGHT")
        nameFS:SetWidth(self.frame:GetWidth() * 0.42)
        nameFS:SetPoint("RIGHT", self.frameInner, "CENTER", 6 + userNamePosX, 4 + nameOffY)
    elseif nameAlign == "CENTER" then
        nameFS:SetJustifyH("CENTER")
        nameFS:SetWidth(self.frame:GetWidth() * 0.6)
        nameFS:SetPoint("CENTER", self.frameInner, "CENTER", userNamePosX, 4 + nameOffY)
    elseif nameAlign == "RIGHT" then
        nameFS:SetJustifyH("RIGHT")
        nameFS:SetWidth(0)
        nameFS:SetPoint("RIGHT", self.frameInner, "RIGHT",
            -math.max(60 - schoolNameOffX, insetR) + userNamePosX, 4 + nameOffY)
    else
        nameFS:SetJustifyH("LEFT")
        nameFS:SetWidth(0)
        nameFS:SetPoint("LEFT", self.frameInner, "LEFT",
            math.max(66 + schoolNameOffX, insetL) + userNamePosX, 4 + nameOffY)
    end

    local timerFS      = self.castTimerText
    local timerSize    = cfg:Get("textTimerSize")  or 11
    local timerAlign   = cfg:Get("textTimerAlign") or "RIGHT"
    local tr, tg, tb, ta = resolveColor(cfg:Get("textTimerColor") or "white")

    timerFS:SetFont(resolveFace(timerFS), timerSize * fontScale, outline)
    timerFS:SetShadowOffset(fontScale, -fontScale)
    timerFS:SetTextColor(tr, tg, tb, ta)

    timerFS:ClearAllPoints()
    if centered then
        timerFS:SetJustifyH("LEFT")
        timerFS:SetWidth(self.frame:GetWidth() * 0.25)
        timerFS:SetPoint("LEFT", self.frameInner, "CENTER", 14 + userTimerPosX, 4 + timerOffY)
    elseif timerAlign == "CENTER" then
        timerFS:SetJustifyH("CENTER")
        timerFS:SetWidth(self.frame:GetWidth() * 0.3)
        timerFS:SetPoint("CENTER", self.frameInner, "CENTER", userTimerPosX, 4 + timerOffY)
    elseif timerAlign == "LEFT" then
        timerFS:SetJustifyH("LEFT")
        timerFS:SetWidth(0)
        timerFS:SetPoint("LEFT", self.frameInner, "LEFT",
            math.max(66 + schoolTimerOffX, insetL) + userTimerPosX, 4 + timerOffY)
    else
        timerFS:SetJustifyH("RIGHT")
        timerFS:SetWidth(0)
        timerFS:SetPoint("RIGHT", self.frameInner, "RIGHT",
            -math.max(60 - schoolTimerOffX, insetR) + userTimerPosX, 4 + timerOffY)
    end
end
