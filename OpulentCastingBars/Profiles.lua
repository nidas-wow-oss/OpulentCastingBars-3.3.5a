SCB.Profiles = {}

local function SetSolidColor(tex, r, g, b, a)
    tex:SetTexture("Interface\\Buttons\\WHITE8X8")
    tex:SetVertexColor(r, g, b, a)
end

local function SetWidgetEnabled(widget, enabled)
    if not widget then return end
    if widget.SetEnabled then
        widget.SetEnabled(widget, enabled)
    elseif enabled then
        if widget.Enable then widget:Enable() end
    else
        if widget.Disable then widget:Disable() end
    end
end

local PROFILE_KEY    = "__currentProfile"
local PROFILES_KEY   = "__profiles"
local ACTIVE_MAP_KEY = "__activeProfiles"
local DEFAULT        = "Default"

local IC_KEYS = { "enabled", "disableWhileMounted", "disableWhileDruidFlightForm" }

local UF_KEYS = {
    "enabled", "scale", "barWidth", "barHeight",
    "targetEnabled", "focusEnabled", "bossEnabled",
    "targetPos", "focusPos", "boss1Pos", "boss2Pos", "boss3Pos", "boss4Pos", "boss5Pos",
    "hideBlizzTarget", "hideBlizzFocus",
    "targetShowFriendly", "targetShowHostile", "focusShowFriendly", "focusShowHostile",
    "showSpellName", "showCastTime", "showShield", "defaultSchool",
    "textFont", "textNameSize", "textNameAnchor", "textNameX", "textNameY",
    "textTimerSize", "textTimerAnchor", "textTimerX", "textTimerY",
    "textOutline", "textShadow",
    "textNameColor", "textTimerColor",
    "textNameColorCustomR", "textNameColorCustomG", "textNameColorCustomB",
    "textTimerColorCustomR", "textTimerColorCustomG", "textTimerColorCustomB",

    "targetScale", "focusScale", "bossScale",
    "targetWidth", "focusWidth", "bossWidth",
}

local function DeepCopy(t)
    if type(t) ~= "table" then return t end
    local c = {}
    for k, v in pairs(t) do c[k] = DeepCopy(v) end
    return c
end

local function SnapMain()
    local s = {}
    for k in pairs(SCB.Config.defaults) do s[k] = DeepCopy(SCB.Config:Get(k)) end
    return s
end

local function SnapModules()
    local m = {}
    if OCBInstantCastDB then
        local ic = {}
        for _, k in ipairs(IC_KEYS) do ic[k] = OCBInstantCastDB[k] end

        ic.overrides = DeepCopy(OCBInstantCastDB.overrides) or {}
        m.instantcast = ic
    end
    if OCBUnitFrameCastBarsDB then
        local uf = {}
        for _, k in ipairs(UF_KEYS) do uf[k] = OCBUnitFrameCastBarsDB[k] end
        m.unitframes = uf
    end
    return m
end

local function ApplyLive()
    SCB.Bar:Resize(SCB.Config:Get("barWidth"), SCB.Config:Get("barHeight"))
    SCB.Bar.frame:SetScale(SCB.Config:Get("scale"))
    SCB.Bar.frame:ClearAllPoints()
    SCB.Bar.frame:SetPoint(
        SCB.Config:Get("anchor"), UIParent, SCB.Config:Get("anchor"),
        SCB.Config:Get("x"), SCB.Config:Get("y"))
    SCB.Bar.frame:EnableMouse(not SCB.Config:Get("locked"))
    SCB.Bar.frame:SetFrameStrata(SCB.Config:Get("barStrata") or "MEDIUM")
    if SCB.Bar.frameInner then SCB.Bar.frameInner:SetFrameStrata(SCB.Config:Get("barStrata") or "MEDIUM") end
    SCB.ApplyHideBlizzardBar(SCB.Config:Get("hideBlizzardBar"))
    SCB.Bar:ApplyTextPrefs()

    if SCB.Options.RefreshFromConfig then SCB.Options.RefreshFromConfig() end
end

local function ApplyMain(snap)
    if not snap then return end

    for k, v in pairs(snap) do SCB.Config:Set(k, DeepCopy(v)) end

    for k, v in pairs(SCB.Config.defaults) do
        if snap[k] == nil then
            SCB.Config:Set(k, type(v) == "table" and DeepCopy(v) or v)
        end
    end
end

local function ApplyModules(mods)
    if not mods then return end

    if mods.instantcast and OCBInstantCastDB then
        for _, k in ipairs(IC_KEYS) do
            if mods.instantcast[k] ~= nil then OCBInstantCastDB[k] = mods.instantcast[k] end
        end
        if mods.instantcast.overrides then
            OCBInstantCastDB.overrides = DeepCopy(mods.instantcast.overrides)
        end
    end

    if OCBSpellOverrides and OCBSpellOverrides.Sync then OCBSpellOverrides.Sync() end

    if mods.unitframes and OCBUnitFrameCastBarsDB then
        if mods.unitframes.__resetToDefaults then

            if OCBUnitFrameCastBars and OCBUnitFrameCastBars.Reset then
                OCBUnitFrameCastBars.Reset()
            end
        else

            OCBUnitFrameCastBarsDB.targetScale = nil
            OCBUnitFrameCastBarsDB.focusScale  = nil
            OCBUnitFrameCastBarsDB.bossScale   = nil
            OCBUnitFrameCastBarsDB.targetWidth = nil
            OCBUnitFrameCastBarsDB.focusWidth  = nil
            OCBUnitFrameCastBarsDB.bossWidth   = nil
            OCBUnitFrameCastBarsDB.bossPos     = nil

            for _, k in ipairs(UF_KEYS) do
                if mods.unitframes[k] ~= nil then OCBUnitFrameCastBarsDB[k] = mods.unitframes[k] end
            end
            if OCBUnitFrameCastBars and OCBUnitFrameCastBars.ApplyAllSettings then
                OCBUnitFrameCastBars.ApplyAllSettings()
            end
        end
    end
end

local function GetCharKey()
    local name = UnitName and UnitName("player") or "Unknown"
    local realm = GetRealmName and GetRealmName() or "UnknownRealm"
    return tostring(name) .. "-" .. tostring(realm)
end

local function SetCurrentProfile(name)
    OpulentCastingBarsCharDB = OpulentCastingBarsCharDB or {}
    OpulentCastingBarsCharDB[PROFILE_KEY] = name
    OpulentCastingBarsDB[ACTIVE_MAP_KEY] = OpulentCastingBarsDB[ACTIVE_MAP_KEY] or {}
    OpulentCastingBarsDB[ACTIVE_MAP_KEY][GetCharKey()] = name
end

function SCB.Profiles:Init()

    local db = OpulentCastingBarsDB
    if not db[PROFILES_KEY] then db[PROFILES_KEY] = {} end

    if not db[PROFILES_KEY][DEFAULT] then
        db[PROFILES_KEY][DEFAULT] = { main = SnapMain(), modules = SnapModules() }
    end
    db[ACTIVE_MAP_KEY] = db[ACTIVE_MAP_KEY] or {}

    OpulentCastingBarsCharDB = OpulentCastingBarsCharDB or {}

    local charKey = GetCharKey()
    if not OpulentCastingBarsCharDB[PROFILE_KEY] then
        OpulentCastingBarsCharDB[PROFILE_KEY] = db[ACTIVE_MAP_KEY][charKey] or DEFAULT
    end

    local charProfile = OpulentCastingBarsCharDB[PROFILE_KEY]
    local snap = db[PROFILES_KEY][charProfile]
    if not snap then
        SetCurrentProfile(DEFAULT)
        charProfile = DEFAULT
        snap = db[PROFILES_KEY][DEFAULT]
    end
    if snap then
        SetCurrentProfile(charProfile)
        self._suspendAutosave = true
        local ok, err = pcall(function()
            ApplyMain(snap.main)
            ApplyModules(snap.modules)
            ApplyLive()
        end)
        self._suspendAutosave = nil
        if not ok then geterrorhandler()(err) end
    end
end

function SCB.Profiles:OnSettingChanged()
    if self._suspendAutosave then return end
    if not OpulentCastingBarsDB or not OpulentCastingBarsDB[PROFILES_KEY] then return end
    if not OpulentCastingBarsCharDB then return end
    self:SaveCurrent()
end

function SCB.Profiles:GetCurrent()
    return OpulentCastingBarsCharDB[PROFILE_KEY] or DEFAULT
end

function SCB.Profiles:GetAll()
    local list = {}
    for name in pairs(OpulentCastingBarsDB[PROFILES_KEY] or {}) do
        list[#list + 1] = name
    end
    table.sort(list, function(a, b)
        if a == DEFAULT then return true end
        if b == DEFAULT then return false end
        return a < b
    end)
    return list
end

function SCB.Profiles:SaveCurrent()
    local name = self:GetCurrent()
    local db   = OpulentCastingBarsDB[PROFILES_KEY]
    db[name]         = db[name] or {}
    SetCurrentProfile(name)
    db[name].main    = SnapMain()
    db[name].modules = SnapModules()
end

function SCB.Profiles:Switch(name)
    local db = OpulentCastingBarsDB
    if not db[PROFILES_KEY][name] then return false end
    self:SaveCurrent()
    local snap = db[PROFILES_KEY][name]
    SetCurrentProfile(name)
    self._suspendAutosave = true
    local ok, err = pcall(function()
        ApplyMain(snap.main)
        ApplyModules(snap.modules)
        ApplyLive()
    end)
    self._suspendAutosave = nil
    if not ok then geterrorhandler()(err) end
    return true
end

local function BlankModules()
    local m = {}
    if OCBInstantCastDB then
        m.instantcast = {
            enabled                     = true,
            disableWhileMounted         = false,
            disableWhileDruidFlightForm = false,

            overrides = {
                [188196] = { base = 1.5 },
                [768]    = { base = 1.0 },
                [452201] = { base = 1.5 },
            },
        }
    end
    if OCBSpellOverridesDB then
        m.spelloverride = {}
    end
    if OCBUnitFrameCastBarsDB then

        m.unitframes = { __resetToDefaults = true }
    end
    return m
end

function SCB.Profiles:New(name, copyFromCurrent)
    local db = OpulentCastingBarsDB
    if db[PROFILES_KEY][name] then return false, "Profile already exists" end
    if copyFromCurrent then
        self:SaveCurrent()
        db[PROFILES_KEY][name] = DeepCopy(db[PROFILES_KEY][self:GetCurrent()])
    else
        local blank = {}
        for k, v in pairs(SCB.Config.defaults) do blank[k] = v end

        db[PROFILES_KEY][name] = { main = blank, modules = BlankModules() }
    end
    SetCurrentProfile(name)
    self._suspendAutosave = true
    local ok, err = pcall(function()
        ApplyMain(db[PROFILES_KEY][name].main)
        ApplyModules(db[PROFILES_KEY][name].modules)
        ApplyLive()
    end)
    self._suspendAutosave = nil
    if not ok then geterrorhandler()(err) end
    return true
end

function SCB.Profiles:Delete(name)
    if name == DEFAULT then return false, "Cannot delete the Default profile" end
    local profiles = OpulentCastingBarsDB[PROFILES_KEY]
    if not profiles[name] then return false, "Profile not found" end
    profiles[name] = nil
    if self:GetCurrent() == name then

        local snap = profiles[DEFAULT]
        SetCurrentProfile(DEFAULT)
        if snap then
            self._suspendAutosave = true
            local ok, err = pcall(function()
                ApplyMain(snap.main)
                ApplyModules(snap.modules)
                ApplyLive()
            end)
            self._suspendAutosave = nil
            if not ok then geterrorhandler()(err) end
        end
    end
    return true
end

function SCB.Profiles:Reset(name)
    name = name or self:GetCurrent()
    local blank = {}
    for k, v in pairs(SCB.Config.defaults) do blank[k] = v end
    local blankMods = BlankModules()
    OpulentCastingBarsDB[PROFILES_KEY][name] = { main = blank, modules = blankMods }
    if self:GetCurrent() == name then
        self._suspendAutosave = true
        local ok, err = pcall(function()
            ApplyMain(blank)
            ApplyModules(blankMods)
            ApplyLive()
        end)
        self._suspendAutosave = nil
        if not ok then geterrorhandler()(err) end
    end
end

StaticPopupDialogs["SCB_NEW_PROFILE_COPY"] = {
    text       = "Opulent Casting Bars\nNew profile (copy of current):",
    button1    = ACCEPT, button2 = CANCEL,
    hasEditBox = 1, maxLetters = 32,
    timeout = 0, whileDead = 1, hideOnEscape = 1,
    OnAccept = function(self)
        local name = (self.editBox or self:GetEditBox()):GetText()
        if name and name ~= "" then
            local ok, err = SCB.Profiles:New(name, true)
            if not ok then print("|cffFF4444OCB Profiles:|r " .. (err or "error")) end
            if SCB.Profiles._refreshUI then SCB.Profiles._refreshUI() end
        end
    end,
    EditBoxOnEnterPressed = function(self)
        local p = self:GetParent()
        local b = p.button1 or p:GetButton1()
        if b:IsEnabled() then StaticPopup_OnClick(p, 1) end
    end,
    EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
    EditBoxOnTextChanged = function(self)
        local p = self:GetParent()
        local b = p.button1 or p:GetButton1()
        local ok = self:GetText() ~= "" and not OpulentCastingBarsDB[PROFILES_KEY][self:GetText()]
        if ok then b:Enable() else b:Disable() end
    end,
    OnShow = function(self) (self.editBox or self:GetEditBox()):SetFocus() end,
}

StaticPopupDialogs["SCB_NEW_PROFILE_BLANK"] = {
    text       = "Opulent Casting Bars\nNew profile (blank / defaults):",
    button1    = ACCEPT, button2 = CANCEL,
    hasEditBox = 1, maxLetters = 32,
    timeout = 0, whileDead = 1, hideOnEscape = 1,
    OnAccept = function(self)
        local name = (self.editBox or self:GetEditBox()):GetText()
        if name and name ~= "" then
            local ok, err = SCB.Profiles:New(name, false)
            if not ok then print("|cffFF4444OCB Profiles:|r " .. (err or "error")) end
            if SCB.Profiles._refreshUI then SCB.Profiles._refreshUI() end
        end
    end,
    EditBoxOnEnterPressed = function(self)
        local p = self:GetParent()
        local b = p.button1 or p:GetButton1()
        if b:IsEnabled() then StaticPopup_OnClick(p, 1) end
    end,
    EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
    EditBoxOnTextChanged = function(self)
        local p = self:GetParent()
        local b = p.button1 or p:GetButton1()
        local ok = self:GetText() ~= "" and not OpulentCastingBarsDB[PROFILES_KEY][self:GetText()]
        if ok then b:Enable() else b:Disable() end
    end,
    OnShow = function(self) (self.editBox or self:GetEditBox()):SetFocus() end,
}

StaticPopupDialogs["SCB_DELETE_PROFILE"] = {
    text = "Opulent Casting Bars\nDelete profile \"%s\"?",
    button1 = DELETE, button2 = CANCEL,
    timeout = 0, whileDead = 1, hideOnEscape = 1,
    OnAccept = function(self)
        local ok, err = SCB.Profiles:Delete(self.data)
        if not ok then print("|cffFF4444OCB Profiles:|r " .. (err or "error")) end
        if SCB.Profiles._refreshUI then SCB.Profiles._refreshUI() end
    end,
}

StaticPopupDialogs["SCB_RESET_PROFILE"] = {
    text = "Opulent Casting Bars\nReset \"%s\" to defaults?",
    button1 = OKAY, button2 = CANCEL,
    timeout = 0, whileDead = 1, hideOnEscape = 1,
    OnAccept = function(self)
        SCB.Profiles:Reset(self.data)
        if SCB.Profiles._refreshUI then SCB.Profiles._refreshUI() end
    end,
}

local function BuildProfilesPanel()
    local panel = CreateFrame("Frame")
    panel.name  = "Profiles"

    local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText("Opulent Casting Bars — Profiles")

    local curLbl = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    curLbl:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -20)
    curLbl:SetText("Active profile:")

    local curName = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightLarge")
    curName:SetPoint("LEFT", curLbl, "RIGHT", 8, 0)
    curName:SetTextColor(0.3, 1.0, 0.5)

    local LIST_H   = 22
    local LIST_W   = 220
    local listTop  = CreateFrame("Frame", nil, panel)
    listTop:SetPoint("TOPLEFT", curLbl, "BOTTOMLEFT", 0, -16)
    listTop:SetSize(LIST_W, 1)

    local sep = panel:CreateTexture(nil, "BACKGROUND")
    SetSolidColor(sep, 0.35, 0.35, 0.35, 0.8)
    sep:SetSize(LIST_W, 1)
    sep:SetPoint("TOPLEFT", listTop, "TOPLEFT", 0, 3)

    local MAX_ROWS = 20
    local listRows = {}
    local btnDelete

    for i = 1, MAX_ROWS do
        local row = CreateFrame("Button", nil, panel)
        row:SetSize(LIST_W, LIST_H)
        if i == 1 then
            row:SetPoint("TOPLEFT", listTop, "TOPLEFT", 0, 0)
        else
            row:SetPoint("TOPLEFT", listRows[i - 1], "BOTTOMLEFT")
        end
        local hl = row:CreateTexture(nil, "HIGHLIGHT")
        hl:SetTexture("Interface\\QuestFrame\\UI-QuestLogTitleHighlight")
        hl:SetBlendMode("ADD") ; hl:SetAllPoints()
        row:SetHighlightTexture(hl)

        local selBg = row:CreateTexture(nil, "BACKGROUND")
        selBg:SetTexture("Interface\\QuestFrame\\UI-QuestLogTitleHighlight")
        selBg:SetAllPoints() ; selBg:SetAlpha(0)
        row._selBg = selBg

        local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        fs:SetPoint("LEFT", row, "LEFT", 6, 0)
        row._label = fs

        row:Hide()
        listRows[i] = row
    end

    local function RefreshList()
        curName:SetText(SCB.Profiles:GetCurrent())

        local profiles = SCB.Profiles:GetAll()
        local current  = SCB.Profiles:GetCurrent()

        for i = 1, MAX_ROWS do
            local row = listRows[i]
            if i <= #profiles then
                local pName    = profiles[i]
                local isActive = (pName == current)
                row._label:SetText(pName)
                row._label:SetTextColor(isActive and 0.3 or 1, isActive and 1.0 or 1, isActive and 0.5 or 1)
                row._selBg:SetAlpha(isActive and 0.25 or 0)
                row._data = pName
                row:SetScript("OnClick", function()
                    if row._data ~= SCB.Profiles:GetCurrent() then
                        SCB.Profiles:Switch(row._data)
                        RefreshList()
                    end
                end)
                row:Show()
            else
                row:Hide()
            end
        end

        if btnDelete then
            SetWidgetEnabled(btnDelete, current ~= DEFAULT)
        end
    end

    SCB.Profiles._refreshUI = RefreshList

    local BTN_W, BTN_H = 190, 24
    local BTN_GAP = 6
    local btnTop = CreateFrame("Frame", nil, panel)
    btnTop:SetPoint("TOPLEFT", listTop, "TOPRIGHT", 28, 0)
    btnTop:SetSize(1, 1)

    local function MakeBtn(label, idx)
        local b = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
        b:SetSize(BTN_W, BTN_H)
        b:SetPoint("TOPLEFT", btnTop, "TOPLEFT", 0, -(idx - 1) * (BTN_H + BTN_GAP))
        b:SetText(label)
        return b
    end

    local btnNew    = MakeBtn("New Profile (copy current)", 1)
    local btnBlank  = MakeBtn("New Profile (blank)",        2)
    btnDelete       = MakeBtn("Delete Profile",             3)
    local btnReset  = MakeBtn("Reset to Defaults",          4)

    btnNew:SetScript("OnClick",   function() StaticPopup_Show("SCB_NEW_PROFILE_COPY") end)
    btnBlank:SetScript("OnClick", function() StaticPopup_Show("SCB_NEW_PROFILE_BLANK") end)
    btnDelete:SetScript("OnClick", function()
        local cur = SCB.Profiles:GetCurrent()
        StaticPopup_Show("SCB_DELETE_PROFILE", cur, nil, cur)
    end)
    btnReset:SetScript("OnClick", function()
        local cur = SCB.Profiles:GetCurrent()
        StaticPopup_Show("SCB_RESET_PROFILE", cur, nil, cur)
    end)

    panel:SetScript("OnShow", RefreshList)

    RefreshList()

    if Settings and Settings.RegisterCanvasLayoutSubcategory then
        local subcat = Settings.RegisterCanvasLayoutSubcategory(
            SCB.Options.category, panel, panel.name)
        Settings.RegisterAddOnCategory(subcat)
        SCB.Options.profilesCategory = subcat
    elseif InterfaceOptions_AddCategory then
        InterfaceOptions_AddCategory(panel)
    end
end

function SCB.Profiles:BuildPanel()
    BuildProfilesPanel()
end
