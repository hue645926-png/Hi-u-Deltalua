package.path = "./?.lua;" .. package.path
local Engine = require("nvhmod.engine.bridge")
local Context = require("nvhmod.engine.context")
local Catalog = require("nvhmod.engine.skin_catalog")
local checks = 0
local function check(condition, description)
    checks = checks + 1
    assert(condition, description)
end

local world = {}
local activeWorld = world
local currentWeapon = { GetWeaponId = function() return 18010000021 end }
local character = { GetRealWeapon = function() return currentWeapon end }
local controller = { GetPawn = function() return character end }
local loading, frontEnd, range = false, false, false
local flowCharacter = character
local tables = {
    ["WeaponSkin/WeaponSkinDataTable"] = {
        [28010050272] = { BaseWeaponId = 18010000021, Name = "SCAR-H - Đẳng Cấp Game Thủ" },
        [28010030021] = { BaseWeaponId = 18010000021, Name = "SCAR-H - Công Nghệ Cổ Điển" },
        [28019999999] = { BaseWeaponId = 18010000022, Name = "Súng khác" },
    },
    ["WeaponSkin/MeleeWeaponSkinDataTable"] = {
        [28101250009] = { MeleeWeaponID = 18020000001, Name = "Hắc Ưng" },
    },
    ["Hero/HeroFashionData"] = {
        [39000000001] = { BelongedHeroID = 1001, Name = "Ngoại hình nhân vật" },
    },
}
local rangeState = {}
local imported = 0
local environment = {
    GetWorld = function() return activeWorld end,
    Facade = {
        GameFlowManager = {
            GetWorld = function() return activeWorld end,
            GetCharacter = function() return flowCharacter end,
            IsLoading = function() return loading end,
            CheckIsInFrontEnd = function() return frontEnd end,
        },
        TableManager = { GetTable = function(_, path) return tables[path] end },
    },
    package = { loaded = {
        ["DFM.Business.Module.RangeModule.Logic.RangeTargetLogic"] = rangeState,
    } },
    GameplayStatics = {
        GetPlayerController = function(receivedWorld, index)
            assert(receivedWorld == activeWorld and index == 0, "static arguments")
            return controller
        end,
        GetPlayerCharacter = function(receivedWorld, index)
            assert(receivedWorld == activeWorld and index == 0, "static arguments")
            return character
        end,
    },
    import = function(name) imported = imported + 1; if name == "LateClass" then return {} end end,
}
local engine = Engine.new(environment)
local context = Context.new(engine)
local catalog = Catalog.new(engine)

check(engine:read(nil, "x") == nil, "nil UE object is safe")
local unreadable = setmetatable({}, { __index = function() error("native object expired") end })
check(engine:read(unreadable, "x") == nil, "expired native property is caught")
check(not engine:method({}, "Missing"), "missing API is reported")
local receiver = {}
function receiver:Echo(...) assert(self == receiver); return ... end
local values = table.pack(engine:method(receiver, "Echo", "a", nil, "b", nil))
check(values.n == 5 and values[1] and values[2] == "a" and values[3] == nil
    and values[4] == "b" and values[5] == nil, "method keeps nil arguments and results")
local staticValues = table.pack(engine:static({ Echo = function(...) return ... end },
    "Echo", 12, nil, 14))
check(staticValues.n == 4 and staticValues[2] == 12 and staticValues[4] == 14,
    "static call does not insert self")
check(engine:resolve("LateClass") == engine:resolve("LateClass") and imported == 1,
    "successful class import is cached")
check(engine:id("28010050272") == 28010050272, "large game ID stays integer")
check(math.type(engine:id("28010050272")) == "integer", "ID never rounded through float")
check(engine:id("1e10") == nil and engine:id("1.2") == nil, "ID rejects exponent and fractions")
check(engine:id("9223372036854775808") == nil, "ID rejects signed int64 overflow")
check(engine:id("0") == nil and engine:id(-1) == nil, "ID rejects nonpositive values")
check(engine:id("0398048355") == 398048355, "leading zero is explicit numeric normalization")

local first, errorMessage, changed = context:update()
check(first ~= nil and errorMessage == nil and changed, "playable context resolves")
check(first.character == character and first.controller == controller, "uses local controller pawn")
check(first.weapon == currentWeapon and first.weaponId == 18010000021, "detects held weapon")
check(first.weaponSource == "GetRealWeapon", "reports exact weapon API source")
local second, _, changedAgain = context:update()
check(not changedAgain and second.revision == first.revision, "unchanged context stays stable")
local nextWeapon = { GetWeaponId = function() return 18020000001 end }
currentWeapon = nextWeapon
local switched, _, weaponChanged = context:update()
check(weaponChanged and switched.weaponId == 18020000001, "weapon switch updates ID")
check(switched.revision == first.revision + 1, "weapon switch increments context revision")
currentWeapon = nil
local unarmed = context:update()
check(unarmed and unarmed.weapon == nil, "unarmed character remains a valid character")

-- Một nguồn nil không che mất nguồn local còn hợp lệ ở phía sau.
local originalController = controller
controller = nil
local withoutController = context:update()
check(withoutController and withoutController.character == character, "character fallback survives nil pawn")
controller = originalController
loading = true
local duringLoad, loadReason = context:update()
check(duringLoad == nil and loadReason == "Đang chuyển cảnh", "loading clears stale actor context")
loading = false
activeWorld = {}
local newScene = context:update()
check(newScene.world == activeWorld and newScene.revision > switched.revision,
    "scene switch resolves fresh world")

frontEnd = true
currentWeapon = nil
check(context:update() == nil, "lobby preview is not accepted as a playable character")
rangeState.bInRangeStage = 1
currentWeapon = nextWeapon
local training = context:update()
check(training and training.inRange and training.weaponId == 18020000001,
    "training pawn is accepted despite front-end flag")
rangeState.bInRangeStage = false
frontEnd = false

-- Kiểm tra đường dự phòng WeaponManager khi GetRealWeapon chưa có object.
character.GetRealWeapon = function() return nil end
character.WeaponManagerComponent = { CurrentWeaponReplicated = nextWeapon }
local managed = context:update()
check(managed.weapon == nextWeapon and managed.weaponSource ==
    "WeaponManagerComponent.CurrentWeaponReplicated", "replicated current-weapon fallback")

catalog:setWorld(activeWorld)
local gunSkins = assert(catalog:forOwner("gun", 18010000021))
check(#gunSkins == 2, "skin catalog filters by base weapon ID")
check(gunSkins[1].id == 28010030021 and gunSkins[2].id == 28010050272,
    "skin list order is deterministic")
check(gunSkins[2].name == "SCAR-H - Đẳng Cấp Game Thủ", "skin names preserve UTF-8")
check(catalog:find("gun", 28010050272, 18010000021) == gunSkins[2], "valid skin selection resolves")
check(catalog:find("gun", 28019999999, 18010000021) == nil, "wrong-weapon skin is rejected")
check(catalog:find("gun", "0398048355", 18010000021) == nil, "unknown custom ID is not accepted")
local knifeSkins = assert(catalog:forOwner("knife", 18020000001))
check(#knifeSkins == 1 and knifeSkins[1].name == "Hắc Ưng", "knife catalog is independent")
local characterSkins = assert(catalog:forOwner("character", 1001))
check(#characterSkins == 1, "character skin is filtered by BelongedHeroID")
check(catalog:read("unknown") == nil, "unknown category reports an error")
local cacheRevision = catalog.revision
catalog:setWorld(activeWorld)
check(catalog.revision == cacheRevision, "same world keeps catalog cache")
tables["WeaponSkin/WeaponSkinDataTable"][28010050000] = {
    BaseWeaponId = 18010000021, Name = "Skin mới sau khi đổi cảnh",
}
catalog:setWorld({})
check(#assert(catalog:forOwner("gun", 18010000021)) == 3, "world change invalidates catalog cache")
check(#assert(catalog:forOwner("gun", 18099999999)) == 0, "weapon without catalog returns an empty list")

print("Engine source PASS: " .. checks .. " assertions; native calls, nil varargs, int64 IDs, local pawn/weapon, loading, scene changes and game skin catalogs.")
