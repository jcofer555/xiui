-- XIUI Pet Buff Handler
-- Tracks status effects on the player's pet. Buffs show timer, debuffs show icon only.
-- The server never sends a pet's status list, so everything here comes from battle
-- messages. Debuffs also expire on their own, because the wear-off message is not
-- always sent to the pet's owner.

require('common');
require('handlers.helpers');
local buffTable = require('libs.bufftable');
local debuffHandler = require('handlers.debuffhandler');
local MOB_SKILL_AILMENTS = require('handlers.database.mobskill_ailments');

local petBuffHandler = {};
local petEffects = {};
local currentPetServerId = nil;
local activeEffectIds = {};
local activeEffectTimes = {};
local activeEffectUncertain = {};

-- Pet ability buffs: [abilityId] = { effectId, duration, playerCast (optional) }
local PET_ABILITY_BUFFS = {
    [688] = { effectId = 92, duration = 180 },  -- Lizard Secretion (Evasion Boost)
    [690] = { effectId = 56, duration = 120 },  -- Sheep/Ram Rage (Berserk)
    [694] = { effectId = 41, duration = 180 },  -- Crab Bubble Curtain (Shell)
    [696] = { effectId = 93, duration = 60 },   -- Crab Scissor Guard (Defense Boost)
    [710] = { effectId = 92, duration = 180 },  -- Beetle Rhino Guard (Evasion Boost)
    [295] = { effectId = 37, duration = 300, playerCast = true },  -- DRG Steady Wing
    [78]  = { effectId = 42, duration = 180, playerCast = true },  -- BST Reward (Regen)
};

-- Message IDs for "target gains/receives/is <status>" (LSB msg_basic.h + msg_std.h). Param = effect icon/ID.
local statusOnMes = {
    [186]=true,             -- USES_SKILL_GAINS_EFFECT
    [203]=true,             -- IS_STATUS
    [205]=true,             -- MsgStd::GainsEffect
    [230]=true, [236]=true, [237]=true,  -- MAGIC_GAINS_EFFECT, MAGIC_STATUS, MAGIC_RECEIVES_EFFECT
    [242]=true, [243]=true, -- USES_SKILL_STATUS, USES_SKILL_RECEIVES_EFFECT
    [266]=true, [277]=true, [278]=true,  -- TARGET_GAINS_EFFECT, TARGET_STATUS, TARGET_RECEIVES_EFFECT
    [127]=true, [141]=true, [645]=true,  -- JA: <target> is <status>
    [160]=true, [164]=true, -- Additional effect: <status> (melee/ranged hits)
    [194]=true, [375]=true, [412]=true,  -- WS / item: target gains/receives effect
    [267]=true, [270]=true, [279]=true, [280]=true,  -- AoE: target receives/is/gains
    [268]=true, [269]=true, [271]=true, [272]=true,  -- Magic Burst! <target> receives/is
    [319]=true, [320]=true, -- JA: target gains/receives effect
    [754]=true, [755]=true, [804]=true,  -- WS/JA Magic Burst! <target> is/receives
};
-- Message IDs for "effect wears off / target loses status" (LSB msg_basic.h + msg_std.h). Param = effect icon/ID.
-- Includes normal expiry, dispel, DRG Spirit Link and BST Reward II clearing pet buffs (server sends 206 per effect).
local statusOffMes = {
    [206]=true,             -- MsgStd::EffectWearsOff
    [343]=true,             -- MsgBasic::TARGET_EFFECT_DISAPPEARS
    [378]=true,             -- MsgBasic::USES_ABILITY_DISPEL
    [64]=true, [204]=true, [350]=true, [531]=true,  -- <target> is no longer <status> (poison, sleep, ...)
    [83]=true, [123]=true,  -- Spell/JA successfully removes <target>'s <status>
    [159]=true, [168]=true, [321]=true, [322]=true, [341]=true, [342]=true,
    [344]=true, [647]=true, [805]=true, [806]=true, -- <target>'s <status> effect disappears / wears off
    [426]=true, [427]=true, -- MsgBasic::DOUBLEUP_BUST, DOUBLEUP_BUST_SUB
};
local deathMes = {
    [6]=true, [20]=true, [97]=true, [113]=true, [406]=true, [605]=true, [646]=true,
};

-- "<pet> is paralyzed" (turn lost). Carries no status id, but proves Paralysis is on.
local paralyzedMes = { [29]=true, [84]=true };
-- Spell damage messages (Dia/Bio/Helix and blue magic land their status on these).
local spellDamageMes = { [2]=true, [252]=true, [264]=true, [265]=true };
-- Mob skill damage messages (main target, HP drain, AoE targets).
local skillDamageMes = { [185]=true, [187]=true, [264]=true };
-- Any HP damage, which wakes Sleep and usually breaks Bind.
local damageHitMes = {
    [1]=true, [2]=true, [67]=true, [110]=true, [163]=true, [185]=true,
    [187]=true, [229]=true, [252]=true, [264]=true, [265]=true, [317]=true,
    [352]=true, [353]=true, [379]=true, [576]=true, [577]=true, [802]=true,
};
local STATUS_SPIKES_MESSAGE = 374;  -- Striking <target>'s armor causes <actor> to become <status>
local PARALYSIS_EFFECT = 4;
local BIND_EFFECT = 11;
local SLEEP_EFFECTS = { 2, 19, 193 };  -- Sleep I, Sleep II, Lullaby (only one can be active)

local function GetPetServerId()
    local playerEntity = GetPlayerEntity();
    if not playerEntity or playerEntity.PetTargetIndex == 0 then return nil; end
    local pet = GetEntity(playerEntity.PetTargetIndex);
    return pet and pet.ServerId or nil;
end

local function ClearAllEffects()
    petEffects = {};
end

local function ApplyEffect(opts)
    if not opts or not opts.effect then return; end
    local effectId = opts.effect;
    local duration = opts.duration;
    local isBuff = duration ~= nil;
    if isBuff and (type(duration) ~= 'number' or duration < 0) then return; end
    local existing = petEffects[effectId];
    if existing and existing.isBuff and not isBuff then return; end
    local expiry = isBuff and (os.time() + duration) or nil;
    petEffects[effectId] = { expiryTime = expiry, isBuff = isBuff };
end

local function ClearSleep()
    for i = 1, #SLEEP_EFFECTS do
        petEffects[SLEEP_EFFECTS[i]] = nil;
    end
end

local function RemoveEffect(effectId)
    if not effectId then return; end
    if effectId == 2 then
        -- Sleep I/II/Lullaby all wear off as status 2
        ClearSleep();
    end
    petEffects[effectId] = nil;
end

-- Add a status ailment. uncertain = inferred from a hit, the pet may have resisted it.
local function ApplyAilment(effectId, duration, uncertain)
    local existing = petEffects[effectId];
    local expiry = os.time() + (duration or debuffHandler.GetFallbackDuration(effectId));
    if uncertain and existing and not existing.uncertain then
        -- Already confirmed: keep it confirmed, a new hit can only extend it
        if existing.expiryTime and existing.expiryTime < expiry then
            existing.expiryTime = expiry;
        end
        return;
    end
    if effectId == 2 or effectId == 19 or effectId == 193 then
        ClearSleep();
    end
    petEffects[effectId] = { expiryTime = expiry, isBuff = false, uncertain = uncertain == true };
end

-- How long the status from this action can last, or nil when the source is unknown.
local function GetAilmentDuration(pkt, effectId)
    if not pkt then return nil; end
    if pkt.Type == 4 then
        local spell = debuffHandler.GetSpellData(pkt.Param);
        return spell and spell.duration or nil;
    end
    if pkt.Type == 3 or pkt.Type == 11 then
        local skill = MOB_SKILL_AILMENTS[bit.band(pkt.Param or 0, 0xFFFF)];
        return skill and skill[effectId] or nil;
    end
    return nil;
end

-- Damaging spells and mob skills that land an ailment without a message for it.
local function ApplyDamageAilments(pkt, message, damage)
    if not damage or damage <= 0 then return; end
    if pkt.Type == 4 and spellDamageMes[message] then
        local spell = debuffHandler.GetSpellData(pkt.Param);
        if not spell or not (spell.applyOnDamage or spell.onDamage) then return; end
        for _, clearId in ipairs(spell.clearsBuffs or {}) do
            petEffects[clearId] = nil;
        end
        for _, effectId in ipairs(spell.buffIds or { spell.buffId }) do
            ApplyAilment(effectId, spell.duration, not spell.applyOnDamage);
        end
    elseif (pkt.Type == 3 or pkt.Type == 11) and skillDamageMes[message] then
        local skill = MOB_SKILL_AILMENTS[bit.band(pkt.Param or 0, 0xFFFF)];
        for effectId, duration in pairs(skill or {}) do
            ApplyAilment(effectId, duration, true);
        end
    end
end

local function tryApplyUnknownStatus(message, param, pkt, alreadyHandled)
    if alreadyHandled or not statusOnMes[message] then return; end
    local effectId = param;
    if (not effectId or effectId == 0 or effectId > 1000) and pkt and pkt.Type == 4 then
        effectId = buffTable.GetBuffIdBySpellId(pkt.Param);
    end
    if not effectId or effectId <= 0 or effectId >= 1000 then return; end
    local duration;
    for _, buffData in pairs(PET_ABILITY_BUFFS) do
        if buffData.effectId == effectId then
            duration = buffData.duration;
            break;
        end
    end
    if duration or buffTable.IsBuff(effectId) then
        ApplyEffect({ effect = effectId, duration = duration });
    else
        ApplyAilment(effectId, GetAilmentDuration(pkt, effectId), false);
    end
end

petBuffHandler.HandleActionPacket = function(actionPacket)
    if not actionPacket then return; end

    local petServerId = GetPetServerId();
    if not petServerId then return; end

    if currentPetServerId ~= petServerId then
        ClearAllEffects();
        currentPetServerId = petServerId;
    end

    local abilityId = actionPacket.Param;
    local playerEntity = GetPlayerEntity();
    local playerServerId = playerEntity and playerEntity.ServerId or nil;
    local actorIsMyPet = (actionPacket.UserId == petServerId);
    local actorIsMe = playerServerId and (actionPacket.UserId == playerServerId);

    -- Spiked enemies (Ice Spikes etc.) afflict the pet when it hits them
    if actorIsMyPet then
        for _, target in pairs(actionPacket.Targets or {}) do
            for _, action in pairs(target.Actions or {}) do
                local spikes = action.SpikesEffect;
                if spikes and spikes.Message == STATUS_SPIKES_MESSAGE and spikes.Param and spikes.Param > 0 and spikes.Param < 1000 then
                    ApplyAilment(spikes.Param, nil, false);
                end
            end
        end
    end

    for _, target in pairs(actionPacket.Targets or {}) do
        if target.Id == petServerId then
            for _, action in pairs(target.Actions or {}) do
                local message = action.Message;
                local param = action.Param;
                local handled = false;

                if damageHitMes[message] and param and param > 0 then
                    ClearSleep();
                    petEffects[BIND_EFFECT] = nil;
                end
                if not actorIsMyPet then
                    ApplyDamageAilments(actionPacket, message, param);
                end

                local buffData = PET_ABILITY_BUFFS[abilityId];
                -- Jug pets: server sends mob skill ID in Param, not ability ID; match by result effect ID
                if not buffData and param and param > 0 and param < 1000 then
                    for _, b in pairs(PET_ABILITY_BUFFS) do
                        if b.effectId == param then
                            buffData = b;
                            break;
                        end
                    end
                end
                if buffData then
                    local allowApply = actorIsMyPet or (buffData.playerCast and actorIsMe);
                    if allowApply then
                        ApplyEffect({ effect = buffData.effectId, duration = buffData.duration });
                        handled = true;
                    end
                end

                tryApplyUnknownStatus(message, param, actionPacket, handled);

                if action.AdditionalEffect and action.AdditionalEffect.Message and action.AdditionalEffect.Param then
                    tryApplyUnknownStatus(action.AdditionalEffect.Message, action.AdditionalEffect.Param, actionPacket, false);
                end

                if statusOffMes[message] then
                    RemoveEffect(param);
                end
                if action.AdditionalEffect and statusOffMes[action.AdditionalEffect.Message] then
                    RemoveEffect(action.AdditionalEffect.Param);
                end
            end
        end
    end
end

petBuffHandler.HandleMessagePacket = function(messagePacket)
    if not messagePacket then return; end

    local petServerId = GetPetServerId();
    if not petServerId then return; end

    local targetId = messagePacket.target;
    local senderId = messagePacket.sender;
    local message = messagePacket.message;
    local param = messagePacket.param;

    local isPetRelevant = (targetId == petServerId) or (message == 206 and senderId == petServerId);
    if not isPetRelevant then return; end

    if deathMes[message] then
        ClearAllEffects();
        return;
    end

    if paralyzedMes[message] then
        -- Confirm it without restarting a timer that is already running
        local existing = petEffects[PARALYSIS_EFFECT];
        if existing then
            existing.uncertain = false;
        else
            ApplyAilment(PARALYSIS_EFFECT, nil, false);
        end
    else
        tryApplyUnknownStatus(message, param, nil, false);
    end

    if statusOffMes[message] then
        RemoveEffect(param);
    end
end

petBuffHandler.HandleZonePacket = function()
    ClearAllEffects();
    currentPetServerId = nil;
end

petBuffHandler.GetActiveEffects = function()
    local petServerId = GetPetServerId();
    if not petServerId then return nil, nil, nil; end

    if currentPetServerId ~= petServerId then
        ClearAllEffects();
        currentPetServerId = petServerId;
        return nil, nil, nil;
    end

    for i = 1, #activeEffectIds do
        activeEffectIds[i] = nil;
        activeEffectTimes[i] = nil;
    end
    for effectId in pairs(activeEffectUncertain) do
        activeEffectUncertain[effectId] = nil;
    end

    local count = 0;
    local currentTime = os.time();
    local toRemove = {};

    for effectId, effectData in pairs(petEffects) do
        local expiryTime = effectData.expiryTime;
        local remaining = expiryTime and (expiryTime - currentTime) or nil;
        if effectData.isBuff and remaining and remaining > 300 then
            toRemove[effectId] = true;
        elseif not effectData.isBuff and remaining and remaining <= 0 then
            toRemove[effectId] = true;
        else
            count = count + 1;
            activeEffectIds[count] = effectId;
            activeEffectTimes[count] = (effectData.isBuff and remaining and remaining > 0) and remaining or nil;
            if effectData.uncertain then
                activeEffectUncertain[effectId] = true;
            end
        end
    end

    for effectId in pairs(toRemove) do
        petEffects[effectId] = nil;
    end

    if count == 0 then return nil, nil, nil; end
    return activeEffectIds, activeEffectTimes, activeEffectUncertain;
end

petBuffHandler.HasEffect = function(effectId)
    return effectId and petEffects[effectId] ~= nil;
end

petBuffHandler.GetEffectRemainingTime = function(effectId)
    if not effectId then return 0; end
    local data = petEffects[effectId];
    if not data then return 0; end
    if not data.isBuff then return nil; end
    return math.max(0, data.expiryTime - os.time());
end

petBuffHandler.ClearAll = function()
    ClearAllEffects();
    currentPetServerId = nil;
end

return petBuffHandler;
