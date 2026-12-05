local FX = {}
SCB.FX           = SCB.FX or {}
SCB.FX["water"]  = FX

local function rand(a, b)   return a + math.random() * (b - a) end
local function lerp(a, b, t) return a + (b - a) * math.max(0, math.min(t, 1)) end
local function rad(deg)      return deg * math.pi / 180 end
local pi2 = math.pi * 2

local WATER_R, WATER_G, WATER_B = 0x3b/255, 0xbc/255, 0xdc/255

local GLOW_COUNT      = 24
local GLOW_SPAWN_RATE = 0.02
local GLOW_STOP_AT    = 0.87
local GLOW_ALPHA      = 0.55
local GLOW_SIZE_MIN   = 4
local GLOW_SIZE_MAX   = 9
local GLOW_LIFE_MIN   = 0.10
local GLOW_LIFE_MAX   = 0.20

local EMBER_COUNT = 24
local EMBER_SPAWN = 0.03

local emberTypes = {
    { sizeMin=8,  sizeMax=14, speedMin=25,  speedMax=60,  lifeMin=0.8, lifeMax=1.6, gravity=8,  spread=140, driftX=0.4 },
    { sizeMin=4,  sizeMax=8,  speedMin=80,  speedMax=160, lifeMin=0.3, lifeMax=0.7, gravity=15, spread=80,  driftX=0.0 },
    { sizeMin=6,  sizeMax=12, speedMin=40,  speedMax=90,  lifeMin=0.6, lifeMax=1.2, gravity=20, spread=100, driftX=0.2 },
}

local CIRCLE_COUNT      = 8
local CIRCLE_SPAWN_MIN  = 0.30
local CIRCLE_SPAWN_MAX  = 0.75
local CIRCLE_LIFE_MIN   = 1.20
local CIRCLE_LIFE_MAX   = 2.20
local CIRCLE_ALPHA_MAX  = 0.80
local CIRCLE_FG_ALPHA_MAX = CIRCLE_ALPHA_MAX * 0.50
local CIRCLE_SCALE_MIN  = 0.60
local CIRCLE_SCALE_MAX  = 1.28

local FADE_DUR = 0.60

local isActive     = false
local partsFading  = false
local partsFadeT   = 0
local castDuration = 5

local texLight  = nil
local maskLight = nil

local glowParts    = {}
local glowSpawnAcc = 0

local emberParts    = {}
local emberSpawnAcc = 0

local circleParts   = {}
local circleAcc     = 0
local circleNext    = 0

local circleFGParts = {}
local circleFGAcc   = 0
local circleFGNext  = 0

local function SpawnGlow(frontX, cy, barH)
    for _, p in ipairs(glowParts) do
        if not p.active then
            local spread  = math.min(barH * 0.25, 10)
            p.active  = true
            p.life    = 0
            p.maxLife = rand(GLOW_LIFE_MIN, GLOW_LIFE_MAX)
            p.x       = frontX + rand(-2, 2)
            p.y       = cy + rand(-spread, spread)
            p.vy      = rand(-5, 5)
            p.phase   = math.random() * pi2
            local size = rand(GLOW_SIZE_MIN, GLOW_SIZE_MAX)
            p.tex:SetSize(size, size)
            p.tex:SetAlpha(0)
            p.tex:SetPoint("CENTER", UIParent, "BOTTOMLEFT", p.x, p.y)
            return
        end
    end
end

local function UpdateGlow(p, dt, gFade)
    if not p.active then return end
    p.life = p.life + dt
    local t = p.life / p.maxLife
    if t >= 1 then p.active = false ; p.tex:SetAlpha(0) ; return end
    p.vy = p.vy * 0.90
    p.y  = p.y + p.vy * dt + math.sin(p.life * 10 + p.phase) * 0.3
    p.tex:SetPoint("CENTER", UIParent, "BOTTOMLEFT", p.x, p.y)
    local env
    if     t < 0.2 then env = t / 0.2
    elseif t < 0.8 then env = 1
    else             env = (1 - t) / 0.2 end
    p.tex:SetAlpha(math.max(0, env) * GLOW_ALPHA * (gFade or 1))
end

local function SpawnEmber(wx, wy)
    local roll    = math.random(10)
    local typeIdx = roll <= 4 and 1 or (roll <= 7 and 3 or 2)
    local ptype   = emberTypes[typeIdx]
    for _, p in ipairs(emberParts) do
        if not p.active and p.typeIdx == typeIdx then
            local tCast = math.max(0, math.min((castDuration - 2) / 3, 1))
            local speed = rand(
                lerp(ptype.speedMax * 0.5, ptype.speedMin,       tCast),
                lerp(ptype.speedMax,       ptype.speedMax * 0.8, tCast))
            local angle = rad(90 + rand(-ptype.spread * 0.5, ptype.spread * 0.5))
            local size  = rand(ptype.sizeMin, ptype.sizeMax)
            p.active  = true ; p.life = 0
            p.maxLife = rand(ptype.lifeMin, ptype.lifeMax)
            p.x       = wx + rand(-5, 5)
            p.y       = wy + rand(-8, 8)
            p.vx      = math.cos(angle) * speed
            p.vy      = math.sin(angle) * speed
            p.drift   = rand(-ptype.driftX, ptype.driftX) * 30
            p.tex:SetPoint("CENTER", UIParent, "BOTTOMLEFT", p.x, p.y)
            p.tex:SetSize(size, size)
            p.tex:SetAlpha(1)
            return
        end
    end
end

local function UpdateEmber(p, dt, gFade)
    if not p.active then return end
    p.life = p.life + dt
    local t = p.life / p.maxLife
    if t >= 1 then p.active = false ; p.tex:SetAlpha(0) ; return end
    p.vy = p.vy - p.ptype.gravity * dt
    p.vx = p.vx + p.drift * dt * (1 - t)
    p.x  = p.x  + p.vx * dt
    p.y  = p.y  + p.vy * dt
    p.tex:SetPoint("CENTER", UIParent, "BOTTOMLEFT", p.x, p.y)
    local alpha
    if p.typeIdx == 2 then
        alpha = t < 0.15 and 1 or math.max(0, 1 - (t - 0.15) / 0.85)
    else
        alpha = t < 0.5  and 1 or math.max(0, (1 - t) / 0.5)
    end
    p.tex:SetAlpha(alpha * 0.85 * (gFade or 1))
end

local CIRCLE_ROT_SPEED_MIN = 0.25
local CIRCLE_ROT_SPEED_MAX = 0.80

local CIRCLE_EDGE_FACTOR = 0.80

local function SpawnCircle(parts, fillLX, filledW, barCY, barH)
    for _, p in ipairs(parts) do
        if not p.active then

            local marginPx = 30
            local xMin = fillLX + 0.06 * filledW + marginPx
            local xMax = fillLX + 0.94 * filledW + marginPx
            if xMin >= xMax then xMin = fillLX + filledW * 0.5 ; xMax = xMin end
            local x = rand(xMin, xMax)

            local isAbove = (math.random(2) == 1)

            local clipY   = isAbove and (barCY + barH * 0.5)
                                     or (barCY - barH * 0.5)

            local scale    = rand(CIRCLE_SCALE_MIN, CIRCLE_SCALE_MAX)
            local diameter = barH * 1.2 * scale
            local radius   = diameter * 0.5

            local anchorY = isAbove and (clipY - 70) or (clipY + 70)
            local circleY = isAbove and (anchorY - radius * CIRCLE_EDGE_FACTOR)
                                     or (anchorY + radius * CIRCLE_EDGE_FACTOR)

            local angle    = rand(0, pi2)
            local rotSpeed = rand(CIRCLE_ROT_SPEED_MIN, CIRCLE_ROT_SPEED_MAX)
                             * (math.random(2) == 1 and 1 or -1)

            p.active   = true
            p.life     = 0
            p.maxLife  = rand(CIRCLE_LIFE_MIN, CIRCLE_LIFE_MAX)
            p.isAbove  = isAbove
            p.x        = x
            p.y        = circleY
            p.clipY    = clipY
            p.diameter = diameter
            p.radius   = radius
            p.angle    = angle
            p.rotSpeed = rotSpeed

            p.tex:SetAlpha(0)

            local maskH = 40
            local y0 = isAbove and (clipY - 70) or (clipY + 70 - maskH)
            local y1 = y0 + maskH
            local top, bot = circleY + radius, circleY - radius
            if y1 > top then y1 = top end
            if y0 < bot then y0 = bot end
            if y1 - y0 < 1 then
                p.active = false
                return
            end
            p.tex:ClearAllPoints()
            p.tex:SetSize(diameter, y1 - y0)
            p.tex:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", x - radius, y0)
            p.tex:SetTexCoord(0, 1, (top - y1) / diameter, (top - y0) / diameter)
            return
        end
    end
end

local function UpdateCircle(p, dt, gFade, alphaMax)
    if not p.active then return end
    p.life = p.life + dt
    local t = p.life / p.maxLife
    if t >= 1 then
        p.active = false
        p.tex:SetAlpha(0)
        return
    end

    local env
    if     t < 0.30 then env = t / 0.30
    elseif t < 0.70 then env = 1
    else             env = (1 - t) / 0.30 end
    p.tex:SetAlpha(math.max(0, env) * (alphaMax or CIRCLE_ALPHA_MAX) * (gFade or 1))
end

function FX.Init(container, bar)
    local school = SCB.Schools.data["water"]
    if not school then return end
    local f = SCB.Bar.frameInner
    if not f then return end

    if school.light then
        texLight = f:CreateTexture(nil, "OVERLAY", nil, 6)
        texLight:SetTexture(school.light)
        texLight:SetBlendMode("ADD")
        texLight:SetAllPoints(f)
        maskLight = SCB.Compat.CreateMaskTexture(f)
        maskLight:SetTexture("Interface\\BUTTONS\\WHITE8X8",
            "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        maskLight:SetPoint("TOPLEFT",    f, "TOPLEFT")
        maskLight:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT")
        maskLight:SetWidth(1)
        SCB.Compat.AddMaskTexture(texLight, maskLight)
        texLight:SetAlpha(0)

        local pl = UIParent:CreateTexture(nil, "BACKGROUND")
        pl:SetTexture(school.light)
        pl:SetSize(1, 1) ; pl:SetAlpha(0.0001)
        pl:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", 0, 0)
    end

    local partTex = SCB.TEX_PATH .. "frost\\Particle_Frost_01"
    glowParts = {}
    for i = 1, GLOW_COUNT do
        local tex = container:CreateTexture(nil, "OVERLAY")
        tex:SetTexture(partTex)
        tex:SetBlendMode("ADD")
        tex:SetVertexColor(WATER_R, WATER_G, WATER_B)
        tex:SetAlpha(0)
        glowParts[i] = { tex=tex, active=false, life=0, maxLife=0,
                         x=0, y=0, vy=0, phase=0 }
    end

    emberParts = {}
    for i = 1, EMBER_COUNT do
        local typeIdx = ((i - 1) % 3) + 1
        local ptype   = emberTypes[typeIdx]
        local tex = container:CreateTexture(nil, "OVERLAY")
        tex:SetTexture(partTex)
        tex:SetBlendMode("ADD")
        tex:SetVertexColor(WATER_R, WATER_G, WATER_B)
        tex:SetAlpha(0)
        emberParts[i] = {
            tex=tex, ptype=ptype, typeIdx=typeIdx,
            active=false, life=0, maxLife=0,
            x=0, y=0, vx=0, vy=0, drift=0,
        }
    end

    local circleTex = school.circle
    circleParts = {}
    for i = 1, CIRCLE_COUNT do
        local tex = bar:CreateTexture(nil, "BACKGROUND")
        if circleTex then
            tex:SetTexture(circleTex)
        end
        tex:SetBlendMode("ADD")
        tex:SetVertexColor(WATER_R, WATER_G, WATER_B)
        tex:SetAlpha(0)

        local mask = SCB.Compat.CreateMaskTexture(bar)
        mask:SetTexture("Interface\\BUTTONS\\WHITE8X8",
            "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetSize(1, 1)
        SCB.Compat.AddMaskTexture(tex, mask)

        circleParts[i] = {
            tex=tex, mask=mask,
            active=false, life=0, maxLife=0,
            x=0, y=0, clipY=0, isAbove=true,
            diameter=0, radius=0, angle=0, rotSpeed=0,
        }
    end

    circleFGParts = {}
    for i = 1, CIRCLE_COUNT do
        local tex = container:CreateTexture(nil, "OVERLAY")
        if circleTex then
            tex:SetTexture(circleTex)
        end
        tex:SetBlendMode("ADD")
        tex:SetVertexColor(WATER_R, WATER_G, WATER_B)
        tex:SetAlpha(0)

        local mask = SCB.Compat.CreateMaskTexture(container)
        mask:SetTexture("Interface\\BUTTONS\\WHITE8X8",
            "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetSize(1, 1)
        SCB.Compat.AddMaskTexture(tex, mask)

        circleFGParts[i] = {
            tex=tex, mask=mask,
            active=false, life=0, maxLife=0,
            x=0, y=0, clipY=0, isAbove=true,
            diameter=0, radius=0, angle=0, rotSpeed=0,
        }
    end
end

function FX.Start(duration)
    castDuration  = duration or 5
    isActive      = true
    partsFading   = false
    glowSpawnAcc  = 0
    emberSpawnAcc = 0
    circleAcc     = 0
    circleNext    = rand(CIRCLE_SPAWN_MIN, CIRCLE_SPAWN_MAX)
    circleFGAcc   = 0
    circleFGNext  = rand(CIRCLE_SPAWN_MIN, CIRCLE_SPAWN_MAX)
    if texLight  then texLight:SetAlpha(1) end
    if maskLight then maskLight:SetWidth(1) end
    for _, p in ipairs(glowParts)     do p.active = false ; p.tex:SetAlpha(0) end
    for _, p in ipairs(emberParts)    do p.active = false ; p.tex:SetAlpha(0) end
    for _, p in ipairs(circleParts)   do p.active = false ; p.tex:SetAlpha(0) end
    for _, p in ipairs(circleFGParts) do p.active = false ; p.tex:SetAlpha(0) end
end

function FX.Stop()
    isActive      = false
    partsFading   = true
    partsFadeT    = 0
    glowSpawnAcc  = 0
    emberSpawnAcc = 0
end

function FX.UpdateFade(dt)
    if not partsFading then return end
    partsFadeT = partsFadeT + dt
    local gFade = math.max(0, 1 - partsFadeT / FADE_DUR)
    if texLight then texLight:SetAlpha(gFade) end
    for _, p in ipairs(glowParts)     do UpdateGlow(p,   dt, gFade) end
    for _, p in ipairs(emberParts)    do UpdateEmber(p,  dt, gFade) end
    for _, p in ipairs(circleParts)   do UpdateCircle(p, dt, gFade) end
    for _, p in ipairs(circleFGParts) do UpdateCircle(p, dt, gFade, CIRCLE_FG_ALPHA_MAX) end
    if partsFadeT >= FADE_DUR then
        partsFading = false
        if texLight then texLight:SetAlpha(0) end
        for _, p in ipairs(glowParts)     do p.active = false ; p.tex:SetAlpha(0) end
        for _, p in ipairs(emberParts)    do p.active = false ; p.tex:SetAlpha(0) end
        for _, p in ipairs(circleParts)   do p.active = false ; p.tex:SetAlpha(0) end
        for _, p in ipairs(circleFGParts) do p.active = false ; p.tex:SetAlpha(0) end
    end
end

function FX.Reset()
    isActive = false ; partsFading = false
    if texLight  then texLight:SetAlpha(0) end
    if maskLight then maskLight:SetWidth(1) end
    for _, p in ipairs(glowParts)     do p.active = false ; p.tex:SetAlpha(0) end
    for _, p in ipairs(emberParts)    do p.active = false ; p.tex:SetAlpha(0) end
    for _, p in ipairs(circleParts)   do p.active = false ; p.tex:SetAlpha(0) end
    for _, p in ipairs(circleFGParts) do p.active = false ; p.tex:SetAlpha(0) end
end

function FX.Update(dt, progress, frontX, cy, barW, barH, fillLX, fillW)
    if not isActive then return end

    local f = SCB.Bar.frameInner
    local _, barCY = f:GetCenter()
    if not barCY then return end

    if maskLight then
        local frameW = SCB.Bar.frame:GetWidth()
        maskLight:SetWidth(math.max(frameW * progress, 1))
    end

    for _, p in ipairs(glowParts) do UpdateGlow(p, dt, 1) end
    if progress < GLOW_STOP_AT then
        glowSpawnAcc = glowSpawnAcc + dt
        if glowSpawnAcc >= GLOW_SPAWN_RATE then
            glowSpawnAcc = 0
            for _ = 1, math.random(2, 4) do
                SpawnGlow(frontX, barCY, barH)
            end
        end
    end

    for _, p in ipairs(emberParts) do UpdateEmber(p, dt, 1) end
    emberSpawnAcc = emberSpawnAcc + dt
    if emberSpawnAcc >= EMBER_SPAWN then
        emberSpawnAcc = 0
        for _ = 1, math.random(2, 4) do
            SpawnEmber(frontX, barCY)
        end
    end

    for _, p in ipairs(circleParts)   do UpdateCircle(p, dt, 1) end
    for _, p in ipairs(circleFGParts) do UpdateCircle(p, dt, 1, CIRCLE_FG_ALPHA_MAX) end
    if progress > 0.05 then
        local filledW = fillW * progress
        circleAcc = circleAcc + dt
        if circleAcc >= circleNext then
            circleAcc  = 0
            circleNext = rand(CIRCLE_SPAWN_MIN, CIRCLE_SPAWN_MAX)
            SpawnCircle(circleParts,   fillLX, filledW, barCY, barH)
        end
        circleFGAcc = circleFGAcc + dt
        if circleFGAcc >= circleFGNext then
            circleFGAcc  = 0
            circleFGNext = rand(CIRCLE_SPAWN_MIN, CIRCLE_SPAWN_MAX)
            SpawnCircle(circleFGParts, fillLX, filledW, barCY, barH)
        end
    end
end
