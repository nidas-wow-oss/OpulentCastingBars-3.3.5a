SCB = SCB or {}
SCB.Compat = SCB.Compat or {}

local MaskMT = {}
MaskMT.__index = MaskMT
local PixelStep

function MaskMT:SetTexture() end

function MaskMT:GetWidth()  return self.w or 1 end
function MaskMT:GetHeight() return self.h or 1 end

function MaskMT:ClearAllPoints()
    self._step, self._q = nil, nil
    self.dir         = nil
    self.anchorFrame  = nil
    self.off         = 0
end

function MaskMT:SetPoint(point, relTo, relPoint, x, y)
    self._step, self._q = nil, nil
    if point == "TOPRIGHT" or point == "BOTTOMRIGHT" then
        self.dir         = "right"
        self.anchorFrame  = relTo or self.anchorFrame
        self.off         = -(x or 0)
    elseif point == "TOPLEFT" or point == "BOTTOMLEFT" then
        self.dir         = "left"
        self.anchorFrame  = relTo or self.anchorFrame
        self.off         = x or 0
    end

    self:Apply()
end

function MaskMT:SetAllPoints(relTo)
    self.dir         = "full"
    self.anchorFrame  = relTo or self.anchorFrame
    self:Apply()
end

function MaskMT:SetWidth(w)
    self.w = w
    local af = self.anchorFrame
    if af then
        local step = self._step
        if not step then
            step = PixelStep(af)
            self._step = step
        end
        local q = math.floor(w / step + 0.5)
        if q == self._q then return end
        self._q = q
    end
    self:Apply()
end

function MaskMT:SetHeight(h)
    self.h = h
end

function MaskMT:SetSize(w, h)
    self.w, self.h = w, h

    self.dir = "full"
    self:Apply()
end

function MaskMT:Apply()
    if not self.deps then return end
    for tex in pairs(self.deps) do
        SCB.Compat.ApplyClip(tex)
    end
end

function SCB.Compat.CreateMaskTexture(frame)
    return setmetatable({ w = 1, h = 1, deps = {} }, MaskMT)
end

function SCB.Compat.AddMaskTexture(tex, mask)
    if not tex or not mask then return end
    mask.deps[tex] = true
    tex._scbMasks = tex._scbMasks or {}
    for _, m in ipairs(tex._scbMasks) do
        if m == mask then
            SCB.Compat.ApplyClip(tex)
            return
        end
    end
    table.insert(tex._scbMasks, mask)
    SCB.Compat.ApplyClip(tex)
end

local physH
function PixelStep(frame)
    if not physH then
        local res = GetCVar and GetCVar("gxResolution")
        physH = tonumber(res and res:match("%d+x(%d+)")) or 1080
    end
    local eff = frame.GetEffectiveScale and frame:GetEffectiveScale() or 1
    if not eff or eff <= 0 then eff = 1 end
    return 768 / (physH * eff)
end

function SCB.Compat.ApplyClip(tex)
    local masks = tex._scbMasks
    if not masks then return end

    if tex.IsShown and not tex:IsShown() then return end

    local anchorFrame, fullW, l, r
    for _, m in ipairs(masks) do

        if (m.dir == "left" or m.dir == "right") and m.anchorFrame and m.anchorFrame ~= tex then
            local ok, w = pcall(m.anchorFrame.GetWidth, m.anchorFrame)
            if ok and w and w > 0 then
                local mw  = math.min(math.max(m.w or 1, 0), w)
                local off = math.min(math.max(m.off or 0, 0), w)
                local ml, mr
                if m.dir == "right" then
                    mr = w - off
                    ml = mr - mw
                else
                    ml = off
                    mr = off + mw
                end
                if ml < 0 then ml = 0 end
                if mr > w then mr = w end
                if not l then
                    l, r, anchorFrame, fullW = ml, mr, m.anchorFrame, w
                else
                    if ml > l then l = ml end
                    if mr < r then r = mr end
                end
            end
        end
    end

    if not l then return end

    local box = tex._scbBox
    local bl, bw = 0, fullW
    local top, bot = 0, 0
    if box then
        if box.w then
            bw = box.w
            bl = (fullW - bw) * 0.5
            if l < bl then l = bl end
            if r > bl + bw then r = bl + bw end
            if r < l then r = l end
        end
        local extra = (anchorFrame:GetHeight() - box.h) * 0.5
        top, bot = extra - (box.y or 0), extra + (box.y or 0)
    end

    local step = PixelStep(anchorFrame)
    l = math.floor(l / step + 0.5) * step
    if r < fullW then r = math.floor(r / step + 0.5) * step end
    if r > fullW then r = fullW end
    if l > fullW - step then l = fullW - step end
    if l < 0 then l = 0 end
    if r - l < step then r = math.min(l + step, fullW) end

    local p, rel, _, x, y = tex:GetPoint(1)
    local p2 = tex:GetNumPoints() == 2 and tex:GetPoint(2)
    local anchored = (p == "TOPLEFT" and p2 == "BOTTOMLEFT" and rel == anchorFrame and x == l and y == -top)
    if not anchored then
        tex:ClearAllPoints()
        tex:SetPoint("TOPLEFT",    anchorFrame, "TOPLEFT",    l, -top)
        tex:SetPoint("BOTTOMLEFT", anchorFrame, "BOTTOMLEFT", l, bot)
    elseif tex._scbClipL == l and tex._scbClipR == r and tex._scbClipW == fullW then
        return
    end

    tex._scbClipL, tex._scbClipR, tex._scbClipW = l, r, fullW
    tex:SetWidth(r - l)
    local a, b = (l - bl) / bw, (r - bl) / bw
    tex._scbClipA, tex._scbClipB = a, b

    if tex._scbCoordFn then
        tex._scbCoordFn(tex, a, b)
    else
        tex:SetTexCoord(a, b, 0, 1)
    end
end

local pending = {}
local driver = CreateFrame("Frame")
driver:Hide()
driver:SetScript("OnUpdate", function(self, elapsed)
    for i = #pending, 1, -1 do
        local t = pending[i]
        t.remaining = t.remaining - elapsed
        if t.remaining <= 0 then
            table.remove(pending, i)
            local ok, err = pcall(t.callback)
            if not ok and geterrorhandler then
                geterrorhandler()(err)
            end
        end
    end
    if #pending == 0 then self:Hide() end
end)

function SCB.Compat.After(delay, callback)
    pending[#pending + 1] = { remaining = delay or 0, callback = callback }
    driver:Show()
end
