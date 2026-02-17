local Masque = LibStub("Masque", true)
if not Masque then return end

local Group = Masque:Group("Bartender4")

local function IsBT4Button(btn)
    if not btn or type(btn) ~= "table" then return false end
    local name = btn:GetName()
    return name and name:match("^BT4Button%d+")
end

local function SkinButtons()
    for i = 1, 120 do
        local btn = _G["BT4Button"..i]
        if btn and IsBT4Button(btn) then
            Group:AddButton(btn)
        end
    end
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", SkinButtons)
