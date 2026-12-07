-- Một nơi khai báo toàn bộ tùy chọn; UI và runtime dùng chung tên khóa.
local Settings = {}
Settings.defaults = {
    esp = true, ray = true, box = true, health = true, skeleton = true,
    name = true, distance = true, team = false, weapon = false,
    helmet = false, armor = false, backpack = false, operator = false,
    corpse = false, show_bots = true, ignore_team = true,
    draw_range = 300, font_size = 18, ray_width = 1.5, bone_width = 1.8,
    radar = false, radar_range = 150, radar_size = 180,
    aim_fire = false, aim_ads = false, aim_speed = 50, aim_radius = 90,
    aim_distance = 150, aim_part = "head", aim_priority = "crosshair",
    aim_ignore_bots = false, aim_visible = true, prediction = false,
    homing = false, homing_radius = 90, homing_probability = 100,
    homing_part = "chest", homing_ignore_bots = false,
    no_recoil = false, no_spread = false, anti_shake = false,
    highlight = false, xray = false, color_index = 1, opacity = .75, brightness = 1,
    scale = false, scale_self = false, scale_percent = 100,
    loot = false, loot_full_map = false, loot_range = 100, loot_min_value = 10000,
    loot_white = false, loot_green = false, loot_blue = true,
    loot_purple = true, loot_gold = true, loot_red = true,
    fps = 144, third_person = false, fov = 90, hand_mode = false,
    skin_auto_apply = true,
}
Settings.sections = {
    esp = {
        {"Hiển thị", {"esp", "ray", "box", "health", "skeleton", "name", "distance", "team", "weapon"}},
        {"Trang bị", {"helmet", "armor", "backpack", "operator", "corpse", "show_bots", "ignore_team"}},
        {"Kích thước", {"draw_range", "font_size", "ray_width", "bone_width"}},
        {"Radar", {"radar", "radar_range", "radar_size"}},
    },
    aim = {
        {"Hỗ trợ ngắm", {"aim_fire", "aim_ads", "aim_speed", "aim_radius", "aim_distance", "aim_part", "aim_priority", "aim_ignore_bots", "aim_visible", "prediction"}},
        {"Theo dõi đạn", {"homing", "homing_radius", "homing_probability", "homing_part", "homing_ignore_bots"}},
    },
    items = {{"Lọc vật phẩm", {"loot", "loot_full_map", "loot_range", "loot_min_value"}},
        {"Độ hiếm", {"loot_white", "loot_green", "loot_blue", "loot_purple", "loot_gold", "loot_red"}}},
    fps = {{"Hình ảnh", {"fps", "third_person", "fov"}}},
    features = {{"Vũ khí", {"no_recoil", "no_spread", "anti_shake"}},
        {"Tô màu nhân vật", {"highlight", "xray", "color_index", "opacity", "brightness"}},
        {"Kích thước nhân vật", {"scale", "scale_self", "scale_percent"}}},
}
Settings.labels = {
    esp="Bật ESP", ray="Đường kẻ", box="Khung nhân vật", health="Thanh máu",
    skeleton="Xương", name="Tên", distance="Khoảng cách", team="Số đội", weapon="Vũ khí",
    helmet="Mũ", armor="Giáp", backpack="Balo", operator="Đặc vụ", corpse="Hộp xác",
    show_bots="Hiện bot", ignore_team="Bỏ qua đồng đội", draw_range="Tầm hiển thị (m)",
    font_size="Cỡ chữ", ray_width="Độ dày đường kẻ", bone_width="Độ dày xương",
    radar="Radar", radar_range="Tầm radar (m)", radar_size="Kích thước radar",
    aim_fire="Ngắm khi bắn", aim_ads="Ngắm khi mở kính", aim_speed="Tốc độ ngắm",
    aim_radius="Bán kính ngắm", aim_distance="Tầm ngắm (m)", aim_part="Vị trí ngắm",
    aim_priority="Ưu tiên mục tiêu", aim_ignore_bots="Bỏ qua bot", aim_visible="Kiểm tra vật cản",
    prediction="Dự đoán chuyển động", homing="Theo dõi đạn", homing_radius="Phạm vi theo dõi",
    homing_probability="Xác suất (%)", homing_part="Vị trí theo dõi", homing_ignore_bots="Theo dõi: bỏ qua bot",
    no_recoil="Không giật", no_spread="Gom đạn", anti_shake="Chống rung",
    highlight="Tô màu", xray="Hiển thị qua vật cản", color_index="Màu nhân vật",
    opacity="Độ đậm màu", brightness="Độ sáng", scale="Đổi kích thước",
    scale_self="Áp dụng cho bản thân", scale_percent="Kích thước (%)",
    loot="Vẽ vật phẩm", loot_full_map="Quét toàn bản đồ", loot_range="Tầm vật phẩm (m)",
    loot_min_value="Giá trị tối thiểu", loot_white="Trắng", loot_green="Xanh lá", loot_blue="Xanh dương",
    loot_purple="Tím", loot_gold="Vàng", loot_red="Đỏ", fps="Giới hạn FPS",
    third_person="Góc nhìn thứ ba", fov="Góc nhìn (FOV)", hand_mode="Chế độ hiện tay",
    skin_auto_apply="Tự áp dụng skin đã lưu",
}
Settings.limits = {
    draw_range={25,1000,25}, font_size={12,32,1}, ray_width={.5,5,.5}, bone_width={.5,5,.5},
    radar_range={25,500,25}, radar_size={100,300,20}, aim_speed={1,100,5}, aim_radius={10,500,10},
    aim_distance={10,500,10}, homing_radius={10,500,10}, homing_probability={0,100,5},
    color_index={1,6,1}, opacity={.1,1,.1}, brightness={.1,5,.1}, scale_percent={25,200,5},
    loot_range={10,500,10}, loot_min_value={0,1000000,10000}, fps={30,240,30}, fov={60,120,5},
}
Settings.choices = { aim_part={"head","chest","abdomen"}, homing_part={"head","chest","abdomen"},
    aim_priority={"crosshair","distance","health"}, fps={60,90,120,144,165,180,240} }
Settings.choiceLabels = {head="Đầu",chest="Ngực",abdomen="Bụng",crosshair="Gần tâm ngắm",distance="Gần nhất",health="Máu thấp nhất"}

function Settings.new()
    local values = {}
    for key, value in pairs(Settings.defaults) do values[key] = value end
    return values
end

function Settings.assign(values, key, value)
    local default = Settings.defaults[key]
    if default == nil then return false, "Không có tùy chọn này" end
    if type(value) ~= type(default) then return false, "Sai kiểu tùy chọn" end
    if type(value) == "number" then
        if value ~= value or math.abs(value) == math.huge then return false, "Số không hợp lệ" end
        local limits = Settings.limits[key]
        if limits then value = math.max(limits[1], math.min(limits[2], value)) end
    end
    if Settings.choices[key] then
        local valid = false
        for _, candidate in ipairs(Settings.choices[key]) do if candidate == value then valid = true end end
        if not valid then return false, "Lựa chọn không hợp lệ" end
    end
    values[key] = value
    return true
end

return Settings
