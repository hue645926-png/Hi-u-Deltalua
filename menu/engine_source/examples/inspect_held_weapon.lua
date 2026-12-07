-- Ví dụ đọc dữ liệu thật. Chưa đăng ký Tick hoặc thay đổi ngoại hình.
local Engine = require("nvhmod.engine.bridge")
local Context = require("nvhmod.engine.context")
local Catalog = require("nvhmod.engine.skin_catalog")

local engine = Engine.new(_G)
local context = Context.new(engine)
local catalog = Catalog.new(engine)

local snapshot, errorMessage = context:update()
if not snapshot then return nil, errorMessage end
if not snapshot.weapon then return nil, "Nhân vật hiện không cầm vũ khí" end
catalog:setWorld(snapshot.world)

-- Súng và dao được đối chiếu bằng bảng dữ liệu, không đoán từ đầu số ID.
local gunSkins, gunError = catalog:forOwner("gun", snapshot.weaponId)
local knifeSkins, knifeError = catalog:forOwner("knife", snapshot.weaponId)
if not gunSkins and not knifeSkins then return nil, gunError or knifeError end

return {
    weaponId = snapshot.weaponId,
    weaponSource = snapshot.weaponSource,
    actorSource = snapshot.actorSource,
    gunSkins = gunSkins or {},
    knifeSkins = knifeSkins or {},
}
