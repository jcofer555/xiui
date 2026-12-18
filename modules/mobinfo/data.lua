--[[
    Mob Database Module for XIUI
    Loads zone-specific mob data from MobDB submodule (ThornyFFXI/mobdb)
    Data format is compatible with MobDB addon
    MobDB is licensed under MIT License
    https://github.com/ThornyFFXI/mobdb
]]

require('common');

local mobdata = {};

-- Current zone data
local currentZoneId = 0;
local zoneData = {
    Names = {},    -- Lookup by mob name
    Indices = {}   -- Lookup by mob index (not used but kept for compatibility)
};

-- Get the base path for mob data files
local function GetMobDataPath()
    local path = string.gsub(addon.path, '\\\\', '\\');
    return path .. '/submodules/mobdb/data/';
end

-- Horizon-specific mob data overrides (Dynamis zone name/job changes for the
-- HorizonXI rebase). Only a handful of zones exist here; any zone not present
-- falls back to the base MobDB data above.
-- Source: https://github.com/Mr-Sithel/HorizonXI-Dynamis-Mobdb (edits by Mr-Sithel,
-- original MobDB data by Thorny).
local function GetHorizonMobDataPath()
    local path = string.gsub(addon.path, '\\\\', '\\');
    return path .. '/submodules/mobdb_horizon/mobdb/data/';
end

-- HorizonXI aggro data (aggro_horizon.lua, built from the HorizonXI wiki
-- bestiary). MobDB marks some mobs aggressive that are not on HorizonXI (for
-- example Coralline Uragnite in Bibiki Bay), so the wiki decides aggro and
-- detection wherever it has an answer. See the header of aggro_horizon.lua for
-- the format.
local horizonAggro = nil;

local function LoadHorizonAggro()
    if horizonAggro ~= nil then
        return horizonAggro;
    end
    horizonAggro = {};
    local path = string.gsub(addon.path, '\\\\', '\\') .. '/modules/mobinfo/aggro_horizon.lua';
    local chunk = loadfile(path);
    if chunk ~= nil then
        local ok, t = pcall(chunk);
        if ok and type(t) == 'table' then
            horizonAggro = t;
        end
    end
    return horizonAggro;
end

-- True when a wiki zone name is this zone or one of its areas
-- ("Bibiki Bay - Purgonorgo Isle" belongs to "Bibiki Bay").
local function ZoneMatches(wikiZone, zoneName)
    if zoneName == nil or zoneName == '' then
        return false;
    end
    return wikiZone == zoneName or wikiZone:sub(1, #zoneName + 3) == zoneName .. ' - ';
end

-- Look up the wiki entry for a mob.
-- @return flags string (this zone's row first, else any row that has flags),
--         or '' when the wiki lists the mob but left every Notes cell blank,
--         or nil when the wiki doesn't list it. Second value: wiki says NM.
local function GetHorizonAggroFlags(name, zoneName)
    local data = LoadHorizonAggro();
    if name == nil then
        return nil, false;
    end
    local key = string.lower(name):gsub('^%s+', ''):gsub('%s+$', '');
    local rows = data[key];
    if rows == nil then
        return nil, false;
    end
    -- This zone's rows; when the wiki has more than one (day/night or level
    -- variants), an aggressive row wins so the icon errs on the safe side.
    local zoneFlags = nil;
    for _, r in ipairs(rows) do
        if r[4] ~= '' and ZoneMatches(r[1], zoneName) then
            if zoneFlags == nil or (r[4]:find('a', 1, true) and not zoneFlags:find('a', 1, true)) then
                zoneFlags = r[4];
            end
        end
    end
    if zoneFlags ~= nil then
        return zoneFlags, rows.nm == true;
    end
    for _, r in ipairs(rows) do
        if r[4] ~= '' then
            return r[4], rows.nm == true;
        end
    end
    return '', rows.nm == true;
end

local function HasFlag(flags, f)
    return flags:find(f, 1, true) ~= nil;
end

-- Copy a MobDB entry with aggro and detection corrected from the wiki:
--  * wiki has flags: they decide Aggro, and (unless the row is only A or NA)
--    Link, Sight, Sound, True Sight, Magic, Scent/low HP and JA.
--  * wiki lists a normal mob but left its Notes blank everywhere: it is shown
--    as passive unless MobDB says it aggros by magic, low HP, blood or JA.
--  * wiki doesn't list it, or it's a blank NM: MobDB data is kept as is.
local function ApplyHorizonAggro(entry, zoneName)
    if type(entry) ~= 'table' or entry.Name == nil then
        return entry;
    end
    local flags, isNM = GetHorizonAggroFlags(entry.Name, zoneName);
    if flags == nil or (flags == '' and (isNM or entry.Notorious)) then
        return entry;
    end
    local fixed = {};
    for k, v in pairs(entry) do
        fixed[k] = v;
    end
    if flags == '' then
        fixed.Aggro = (entry.Aggro and (entry.Magic or entry.Scent or entry.Blood or entry.JA)) and true or false;
        return fixed;
    end
    fixed.Aggro = HasFlag(flags, 'a') and not HasFlag(flags, 'n');
    -- Rows that only say A or NA don't tell us how it detects or links.
    if not flags:find('[lshtumcpj]') then
        return fixed;
    end
    fixed.Link = HasFlag(flags, 'l');
    fixed.Sight = HasFlag(flags, 's');
    fixed.Sound = HasFlag(flags, 'h') or HasFlag(flags, 'u');
    fixed.TrueSight = HasFlag(flags, 't');
    fixed.Magic = HasFlag(flags, 'm');
    fixed.Scent = HasFlag(flags, 'c') or HasFlag(flags, 'p');
    fixed.JA = HasFlag(flags, 'j');
    return fixed;
end

local function ApplyHorizonAggroToTable(tbl, zoneName)
    if type(tbl) ~= 'table' then
        return tbl;
    end
    local out = {};
    for k, v in pairs(tbl) do
        out[k] = ApplyHorizonAggro(v, zoneName);
    end
    return out;
end

--[[
    Load mob data for a specific zone
    @param zoneId: The zone ID to load data for
    @return boolean: true if data was loaded successfully
]]
mobdata.LoadZone = function(zoneId)
    -- Skip if already loaded or invalid zone
    if zoneId == currentZoneId then
        return zoneData.Names ~= nil and next(zoneData.Names) ~= nil;
    end

    -- Clear existing data
    zoneData.Names = {};
    zoneData.Indices = {};
    currentZoneId = zoneId;

    -- Zone 0 is invalid
    if zoneId == 0 then
        return false;
    end

    -- Prefer the Horizon Dynamis overlay when the setting is on and that zone
    -- file exists; otherwise use the base MobDB data.
    local filePath = GetMobDataPath() .. tostring(zoneId) .. '.lua';
    if gConfig and gConfig.mobInfoUseHorizonData then
        local hzPath = GetHorizonMobDataPath() .. tostring(zoneId) .. '.lua';
        local hzFile = io.open(hzPath, 'r');
        if hzFile ~= nil then
            hzFile:close();
            filePath = hzPath;
        end
    end

    -- Check if file exists
    local file = io.open(filePath, 'r');
    if file == nil then
        -- No data file for this zone - this is normal for many zones
        return false;
    end
    file:close();

    -- Load the data file
    local loadFunc, loadErr = loadfile(filePath);
    if loadFunc == nil then
        print('[XIUI] Error loading mob data for zone ' .. tostring(zoneId) .. ': ' .. tostring(loadErr));
        return false;
    end

    -- Execute the loaded function to get the data
    local success, result = pcall(loadFunc);
    if not success then
        print('[XIUI] Error executing mob data for zone ' .. tostring(zoneId) .. ': ' .. tostring(result));
        return false;
    end

    -- Store the data, with aggro corrected from the HorizonXI wiki data
    local zoneName = nil;
    local resMgr = AshitaCore:GetResourceManager();
    if resMgr ~= nil then
        zoneName = resMgr:GetString('zones.names', zoneId);
    end
    if result and result.Names then
        zoneData.Names = ApplyHorizonAggroToTable(result.Names, zoneName);
    end
    if result and result.Indices then
        zoneData.Indices = ApplyHorizonAggroToTable(result.Indices, zoneName);
    end

    return zoneData.Names ~= nil and next(zoneData.Names) ~= nil;
end

--[[
    Get mob information by entity index (preferred) or name
    @param mobName: The name of the mob to look up (used as fallback)
    @param entityIndex: Optional entity index for more accurate lookup (different spawn points may have different jobs)
    @return table or nil: Mob data table or nil if not found

    Mob data table fields:
    - Name: string - Mob name
    - MinLevel / MaxLevel: number - Level range
    - Job: number - Job ID (0 for standard mobs)
    - Aggro: boolean - Whether mob is aggressive
    - Link: boolean - Whether mob links with others
    - Sight: boolean - Detects by sight
    - TrueSight: boolean - Detects by true sight (ignores sneak/invis)
    - Sound: boolean - Detects by sound
    - Scent: boolean - Detects by scent (low HP aggro)
    - Magic: boolean - Detects magic casting
    - JA: boolean - Detects job abilities
    - Blood: boolean - Aggro based on blood (undead)
    - Immunities: number - Bitfield of status immunities
    - Modifiers: table - Damage type modifiers (multipliers)
        - Fire, Ice, Wind, Earth, Lightning, Water, Light, Dark
        - Slashing, Piercing, H2H, Impact

    Note: Many mobs (like Om'aern) have different jobs depending on spawn point.
    The Indices table contains spawn-specific data, while Names has generic fallback data.
]]
mobdata.GetMobInfo = function(mobName, entityIndex)
    if mobName == nil then
        return nil;
    end

    -- Try index lookup first for spawn-specific data (more accurate job info)
    if entityIndex ~= nil and zoneData.Indices ~= nil then
        local indexData = zoneData.Indices[entityIndex];
        if indexData ~= nil then
            return indexData;
        end
    end

    -- Fall back to name lookup
    if zoneData.Names == nil then
        return nil;
    end
    return zoneData.Names[mobName];
end

--[[
    Get the current zone ID
    @return number: The currently loaded zone ID
]]
mobdata.GetCurrentZoneId = function()
    return currentZoneId;
end

--[[
    Check if mob data is available for the current zone
    @return boolean: true if data is loaded
]]
mobdata.HasData = function()
    return zoneData.Names ~= nil and next(zoneData.Names) ~= nil;
end

--[[
    Handle zone packet (0x00A) to load new zone data
    @param e: The packet event data
]]
mobdata.HandleZonePacket = function(e)
    if e == nil or e.data == nil then
        return;
    end

    -- Extract zone ID from packet at offset 0x30 (0x31 with 1-based indexing)
    local zoneId = struct.unpack('H', e.data, 0x30 + 1);

    -- Load data for the new zone
    mobdata.LoadZone(zoneId);
end

--[[
    Clear all loaded data (called on unload)
]]
mobdata.Cleanup = function()
    zoneData.Names = {};
    zoneData.Indices = {};
    currentZoneId = 0;
end

-- Force-reload the current zone (used when Horizon overlay is toggled).
mobdata.ReloadCurrentZone = function()
    local zoneId = currentZoneId;
    if zoneId == 0 then
        local party = AshitaCore:GetMemoryManager():GetParty();
        if party then
            zoneId = party:GetMemberZone(0) or 0;
        end
    end
    currentZoneId = 0;
    if zoneId and zoneId > 0 then
        mobdata.LoadZone(zoneId);
    end
end

--[[
    Get detection methods as a table of booleans
    @param mobInfo: The mob data table from GetMobInfo
    @return table: Detection methods that are active
]]
mobdata.GetDetectionMethods = function(mobInfo)
    if mobInfo == nil then
        return {};
    end

    local methods = {};

    if mobInfo.Sight then methods.sight = true; end
    if mobInfo.TrueSight then methods.truesight = true; end
    if mobInfo.Sound then methods.sound = true; end
    if mobInfo.Scent then methods.scent = true; end
    if mobInfo.Magic then methods.magic = true; end
    if mobInfo.JA then methods.ja = true; end
    if mobInfo.Blood then methods.blood = true; end

    return methods;
end

--[[
    Get level display string
    @param mobInfo: The mob data table from GetMobInfo
    @return string: Level display (e.g., "75" or "75-80")
]]
mobdata.GetLevelString = function(mobInfo)
    if mobInfo == nil then
        return '';
    end

    local minLevel = mobInfo.MinLevel or mobInfo.Level;
    local maxLevel = mobInfo.MaxLevel or mobInfo.Level;

    if minLevel == nil and maxLevel == nil then
        return '?';
    end

    if minLevel == maxLevel or maxLevel == nil then
        return tostring(minLevel or '?');
    end

    return tostring(minLevel) .. '-' .. tostring(maxLevel);
end

--[[
    Get job abbreviation string
    @param mobInfo: The mob data table from GetMobInfo
    @return string or nil: Job abbreviation (WAR, MNK, etc.) or nil if no job
]]
mobdata.GetJobString = function(mobInfo)
    if mobInfo == nil or mobInfo.Job == nil or mobInfo.Job == 0 then
        return nil;
    end
    return AshitaCore:GetResourceManager():GetString("jobs.names_abbr", mobInfo.Job);
end

--[[
    Get resistances (modifiers < 1.0)
    @param mobInfo: The mob data table from GetMobInfo
    @return table: Table of {type = modifier} for resistances
]]
mobdata.GetResistances = function(mobInfo)
    if mobInfo == nil or mobInfo.Modifiers == nil then
        return {};
    end

    local resistances = {};
    for damageType, modifier in pairs(mobInfo.Modifiers) do
        if modifier < 1.0 then
            resistances[damageType] = modifier;
        end
    end
    return resistances;
end

--[[
    Get weaknesses (modifiers > 1.0)
    @param mobInfo: The mob data table from GetMobInfo
    @return table: Table of {type = modifier} for weaknesses
]]
mobdata.GetWeaknesses = function(mobInfo)
    if mobInfo == nil or mobInfo.Modifiers == nil then
        return {};
    end

    local weaknesses = {};
    for damageType, modifier in pairs(mobInfo.Modifiers) do
        if modifier > 1.0 then
            weaknesses[damageType] = modifier;
        end
    end
    return weaknesses;
end

--[[
    Immunity bit flags (matching MobDB format)
]]
mobdata.ImmunityFlags = {
    Sleep = 0x01,
    Gravity = 0x02,
    Bind = 0x04,
    Stun = 0x08,
    Silence = 0x10,
    Paralyze = 0x20,
    Blind = 0x40,
    Slow = 0x80,
    Poison = 0x100,
    Elegy = 0x200,
    Requiem = 0x400,
};

--[[
    Get immunities as a table of booleans
    @param mobInfo: The mob data table from GetMobInfo
    @return table: Table of {immunityName = true} for each immunity
]]
mobdata.GetImmunities = function(mobInfo)
    if mobInfo == nil or mobInfo.Immunities == nil or mobInfo.Immunities == 0 then
        return {};
    end

    local immunities = {};
    for name, flag in pairs(mobdata.ImmunityFlags) do
        if bit.band(mobInfo.Immunities, flag) ~= 0 then
            immunities[name] = true;
        end
    end
    return immunities;
end

return mobdata;
