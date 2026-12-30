-- Toujours Pro | GTA VI 1.0.2.1 | VISE
-- Profils criminels de Jason et Lucia en mode Histoire.
-- Fonctions du jeu documentées par No Honor (noburuboer/gta6-no-honor).

local professionalScore = 4
local jason = vise.joaat("jason")
local lucia = vise.joaat("lucia")
local playerNames = { [jason] = "Jason", [lucia] = "Lucia" }
local confirmed = {}
local natives = vise.native
local lastError = nil

local function restoreProfessional(playerId)
    local score = natives.call("0xDBC5FD94E329B1B7", "u32->f32", playerId)
    local breakingPoints = natives.call("0x8E7E5529D775CC9F", "u32->i32", playerId)
    if type(score) ~= "number" or score ~= score or type(breakingPoints) ~= "number" then
        return
    end

    if score ~= professionalScore then
        natives.call("0x4FA3A918D3A62600", "u32,f32->", playerId, professionalScore)
    end
    if breakingPoints > 0 then
        natives.call("0xB99BA0E3611EFFBB", "u32,i32->", playerId, 0)
    end
    if score == professionalScore and breakingPoints == 0 and not confirmed[playerId] then
        confirmed[playerId] = true
        vise.log("Toujours Pro : profil Professionnel confirme pour " .. playerNames[playerId])
    end
end

local function updateProfiles()
    local activePlayer = natives.call("0x726FFB7950D1EB82", "->u32")
    if playerNames[activePlayer] == nil then
        return
    end

    restoreProfessional(jason)
    restoreProfessional(lucia)
end

vise.on_tick(function()
    if not natives.available() then
        return
    end

    local ok, err = pcall(updateProfiles)
    if not ok and err ~= lastError then
        lastError = err
        vise.log("Toujours Pro : " .. tostring(err))
    end
end)

vise.log("Toujours Pro : script charge")
