-- Lấy đúng nhân vật và vũ khí local; không quét/chọn vũ khí của người khác.
local Context = {}
Context.__index = Context

function Context.new(engine)
    return setmetatable({ engine = engine, revision = 0 }, Context)
end

function Context:heldWeapon(character)
    local engine = self.engine
    local function accept(weapon, source)
        if engine:isValid(weapon) then
            local id = engine:id(engine:methodValue(weapon, "GetWeaponId"))
            if id then return weapon, id, source end
        end
    end

    local weapon, id, source = accept(
        engine:methodValue(character, "GetRealWeapon"), "GetRealWeapon"
    )
    if weapon then return weapon, id, source end

    local managers = {}
    local function add(manager, name)
        if engine:isValid(manager) then
            managers[#managers + 1] = { object = manager, source = name }
        end
    end
    add(engine:read(character, "WeaponManagerComponent"), "WeaponManagerComponent")
    add(engine:methodValue(character, "GetWeaponManager"), "GetWeaponManager")
    add(engine:read(character, "WeaponManager"), "WeaponManager")
    add(engine:read(engine:read(character, "Blackboard"), "WeaponManager"),
        "Blackboard.WeaponManager")

    for _, entry in ipairs(managers) do
        local manager = entry.object
        weapon, id, source = accept(
            engine:read(manager, "CurrentWeaponReplicated"),
            entry.source .. ".CurrentWeaponReplicated"
        )
        if not weapon then
            weapon, id, source = accept(engine:methodValue(manager, "GetCurrentWeapon"),
                entry.source .. ".GetCurrentWeapon")
        end
        if not weapon then
            weapon, id, source = accept(engine:read(manager, "CurrentWeapon"),
                entry.source .. ".CurrentWeapon")
        end
        if not weapon then
            weapon, id, source = accept(engine:methodValue(manager, "BP_GetCurrentWeapon"),
                entry.source .. ".BP_GetCurrentWeapon")
        end
        if weapon then return weapon, id, source end
    end
end

function Context:inTrainingRange()
    local engine = self.engine
    local loaded = engine:read(engine:read(engine.environment, "package"), "loaded")
    local logic = engine:read(loaded, "DFM.Business.Module.RangeModule.Logic.RangeTargetLogic")
        or engine:read(loaded, "dfm.business.module.rangemodule.logic.rangetargetlogic")
    local flag = engine:read(logic, "bInRangeStage")
    return flag == true or flag == 1
end

function Context:update()
    local engine = self.engine
    local previous = self.current
    local world = engine:world()
    if not world then
        self.current = nil
        return nil, "Đang chờ thế giới game"
    end

    local flow = engine:read(engine:read(engine.environment, "Facade"), "GameFlowManager")
    if engine:methodValue(flow, "IsLoading") == true then
        self.current = nil
        return nil, "Đang chuyển cảnh"
    end

    local gameplay = engine:resolve("GameplayStatics") or engine:resolve("UGameplayStatics")
    local controller = engine:staticValue(gameplay, "GetPlayerController", world, 0)
    local pawn = engine:methodValue(controller, "GetPawn") or engine:read(controller, "Pawn")
    local player = engine:staticValue(gameplay, "GetPlayerCharacter", world, 0)
    local flowCharacter = engine:methodValue(flow, "GetCharacter")
    local frontEnd = engine:methodValue(flow, "CheckIsInFrontEnd") == true
    local range = self:inTrainingRange()

    -- nil trong danh sách không được làm ipairs dừng trước các nguồn phía sau.
    local candidates, seen = {}, {}
    local function add(character, source)
        if engine:isValid(character) and not seen[character] then
            seen[character] = true
            candidates[#candidates + 1] = { character = character, source = source }
        end
    end
    add(pawn, "controller_pawn")
    add(player, "gameplay_character")
    if not engine:isValid(pawn)and not engine:isValid(player)then
        local inGame=engine:resolve("InGameController")
        inGame=engine:methodValue(inGame,"Get")or engine:staticValue(inGame,"Get")
        add(engine:methodValue(inGame,"GetGPCharacter"),"ingame_character")
    end
    add(flowCharacter, "gameflow_character")

    local selected
    for _, candidate in ipairs(candidates) do
        local weapon, weaponId, weaponSource = self:heldWeapon(candidate.character)
        local locallyControlled = candidate.source ~= "gameflow_character"
        if not frontEnd or range or (locallyControlled and weapon) then
            local snapshot = {
                world = world, controller = controller, character = candidate.character,
                weapon = weapon, weaponId = weaponId,
                actorSource = candidate.source, weaponSource = weaponSource,
                inRange = range, frontEnd = frontEnd,
            }
            if weapon then selected = snapshot; break end
            selected = selected or snapshot
        end
    end
    if not selected then
        self.current = nil
        return nil, "Chưa có nhân vật local có thể điều khiển"
    end

    local changed = not previous or previous.world ~= selected.world
        or previous.character ~= selected.character or previous.weapon ~= selected.weapon
        or previous.weaponId ~= selected.weaponId
    if changed then self.revision = self.revision + 1 end
    selected.fashion=engine:read(selected.character,"CharacterFashionComponent")
        or engine:component(selected.character,"DFMCharacterFashionComponent")
    selected.heroId=engine:id(engine:read(selected.fashion,"currentCharacterHeroID"))
        or engine:id(engine:methodValue(selected.fashion,"GetCurrentCharacterHeroID"))
        or engine:id(engine:methodValue(engine:read(engine:read(engine.environment,"Server"),"HeroServer"),"GetCurUsedHeroId"))
    selected.revision = self.revision
    self.current = selected
    return selected, nil, changed
end

return Context

