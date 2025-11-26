local FRAME = CreateFrame("Frame")
local manaRegenResumeTime = 0
local fiveSecondRuleDuration = 5

-- Mana tick detection
local lastMana = nil
local lastTickTime = nil
local nextTickTime = nil

-- UI Frame
local display = CreateFrame("Frame", nil, UIParent)
display:SetSize(180, 70)
display:SetPoint("CENTER", UIParent, "CENTER", 0, 200)

display.text = display:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
display.text:SetPoint("CENTER")

-- Movable
display:EnableMouse(true)
display:SetMovable(true)
display:RegisterForDrag("LeftButton")
display:SetScript("OnDragStart", display.StartMoving)
display:SetScript("OnDragStop", display.StopMovingOrSizing)

-------------------------
-- UPDATE LOOP
-------------------------
FRAME:SetScript("OnUpdate", function(self, elapsed)
    if not lastMana then lastMana = UnitPower("player") end

    local now = GetTime()
    local baseRegen = select(1, GetManaRegen())
    local mp5 = baseRegen * 5

    -- FSR remaining
    local fsrRemaining = manaRegenResumeTime - now
    if fsrRemaining < 0 then fsrRemaining = 0 end

    -- Tick countdown
    local tickCountdown = nil
    if nextTickTime then
        tickCountdown = nextTickTime - now
        if tickCountdown < 0 then tickCountdown = 0 end
    end

    display.text:SetText(string.format(
        "MP5: %.1f\nTick: %s\nFSR: %s",
        mp5,
        tickCountdown and string.format("%.1fs", tickCountdown) or "detecting…",
        fsrRemaining > 0 and string.format("%.1fs", fsrRemaining) or "-"
    ))
end)

-------------------------
-- REAL MANA EVENT TRACKING
-------------------------
FRAME:RegisterEvent("UNIT_POWER_UPDATE")

FRAME:SetScript("OnEvent", function(self, event, unit, powerType)
    if unit ~= "player" or powerType ~= "MANA" then return end

    local currentMana = UnitPower("player")
    if not lastMana then lastMana = currentMana return end

    local now = GetTime()

    -- 1. Detect MP5 tick (mana goes UP)
    if currentMana > lastMana then
        if lastTickTime then
            local dt = now - lastTickTime
            if dt > 1.5 and dt < 2.5 then
                nextTickTime = now + 2
            end
        end
        lastTickTime = now
    end

    -- 2. Detect spell mana cost (mana goes DOWN)
    if currentMana < lastMana then
        -- Start FSR when mana is actually spent
        manaRegenResumeTime = now + fiveSecondRuleDuration
    end

    lastMana = currentMana
end)
