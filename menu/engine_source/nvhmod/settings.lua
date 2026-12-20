-- Một nơi khai báo toàn bộ tùy chọn; UI và runtime dùng chung tên khóa.
local Settings = {}
Settings.defaults = {
    esp = true, ray = true, box = true, health = true, skeleton = true,
    name = true, distance = true, team = false, weapon = false,
    helmet = false, armor = false, backpack = false, operator = false,
    combat_button = false, combat_mode = false,
    corpse = false, hazard_esp = true, hazard_ring = true, show_bots = true, ignore_team = true, esp_wall_check = true,
    draw_range = 300, font_size = 18, ray_width = 1.5, bone_width = 1.8,
    radar = false, radar_range = 150, radar_size = 180, radar_x = 4, radar_y = 14,
    aim = false, aim_fire = true, aim_ads = true, aim_speed = 50, aim_radius = 90,
    aim_distance = 150, aim_part = "head", aim_priority = "crosshair",
    aim_ignore_bots = false, aim_visible = true, prediction = false, prediction_strength = 100,
    aim_recoil = false, aim_recoil_auto = true, aim_recoil_strength = 70, aim_recoil_degrees = .5,
    homing = false, homing_probability = 100,
    no_recoil = false, no_spread = false, anti_shake = false, no_smoke = false,
    highlight = false, xray = false, chams_wall_check = true, color_index = 2, hidden_color_index = 1, opacity = .75, brightness = 1,
    scale = false, scale_self = false, scale_percent = 100,
    loot = false, loot_full_map = false, loot_range = 100, loot_min_value = 0,
    loot_white = true, loot_green = true, loot_blue = true,
    loot_purple = true, loot_gold = true, loot_red = true,
    fps = 144, third_person = false, fov = 90, hand_mode = false,
    reduce_grass = false, reduce_fog = false, low_graphics = false,
    skin_auto_apply = true,
}
Settings.sections = {
    esp = {
        {"HIỂN THỊ", {"esp", "ray", "box", "health", "skeleton", "name", "distance", "team", "weapon"}},
        {"TRANG BỊ", {"helmet", "armor", "backpack", "operator", "corpse", "hazard_esp", "hazard_ring", "show_bots", "combat_button", "ignore_team", "esp_wall_check"}},
        {"KÍCH THƯỚC", {"draw_range", "font_size", "ray_width", "bone_width"}},
        {"RADAR", {"radar", "radar_range", "radar_size", "radar_x", "radar_y"}},
    },
    aim = {
        columns = 2,
        {"CHẾ ĐỘ NGẮM", {"aim", "homing"}, {fullWidth = true}},
        {"CÀI ĐẶT CHUNG", {"aim_radius", "aim_distance", "aim_part", "aim_priority", "aim_ignore_bots", "aim_visible", "prediction", "prediction_strength"}},
        {"HỖ TRỢ NGẮM & THEO DÕI ĐẠN", {"aim_speed", "aim_fire", "aim_ads", "homing_probability"}},
        {"BÙ GIẬT KHI AIM", {"aim_recoil", "aim_recoil_auto", "aim_recoil_strength", "aim_recoil_degrees"}},
    },
    items = {
        {"LỌC VẬT PHẨM", {"loot", "loot_full_map", "loot_range", "loot_min_value"}},
        {"ĐỘ HIẾM", {"loot_white", "loot_green", "loot_blue", "loot_purple", "loot_gold", "loot_red"}},
    },
    fps = {
        columns = 2,
        {"GIỚI HẠN FPS", {"fps"}, {fullWidth = true}},
        {"CAMERA & GÓC NHÌN", {"third_person", "hand_mode"}},
        {"TẦM NHÌN (FOV)", {"fov"}},
        {"TỐI ƯU ĐỒ HỌA", {"reduce_grass", "reduce_fog", "low_graphics"}},
    },
    features = {
        {"VŨ KHÍ", {"no_recoil", "no_spread", "anti_shake", "no_smoke"}},
        {"TÔ MÀU NHÂN VẬT", {"highlight", "xray", "chams_wall_check", "color_index", "hidden_color_index", "opacity", "brightness"}},
        {"KÍCH THƯỚC NHÂN VẬT", {"scale", "scale_self", "scale_percent"}},
    },
}
Settings.fullWidthToggles = {
    esp = true, radar = true,
    prediction = true,
    loot = true, loot_full_map = true,
    no_recoil = true, highlight = true, xray = true, chams_wall_check = true, scale = true, scale_self = true,
    third_person = true, hand_mode = true, skin_auto_apply = true,
    reduce_grass = true, reduce_fog = true, low_graphics = true,
}
Settings.labels = {
    esp="Bật ESP", ray="Đường kẻ", box="Khung nhân vật", health="Thanh máu",
    skeleton="Xương", name="Tên", distance="Khoảng cách", team="Số đội", weapon="Vũ khí",
    helmet="Mũ", armor="Giáp", backpack="Balo", operator="Đặc vụ", corpse="Hộp xác",
    hazard_esp="Cảnh báo ném / Skill", hazard_ring="Vòng bán kính 3D",
    show_bots="Hiện bot", combat_button="Nút giao tranh", ignore_team="Bỏ qua đồng đội", esp_wall_check="Check tường ESP", draw_range="Tầm hiển thị (m)",
    font_size="Cỡ chữ", ray_width="Độ dày đường kẻ", bone_width="Độ dày xương",
    radar="Bật Radar", radar_range="Tầm radar (m)", radar_size="Kích thước radar",
    radar_x="Vị trí ngang radar (%)", radar_y="Vị trí dọc radar (%)",
    aim="Hỗ trợ ngắm", aim_fire="Ngắm khi bắn", aim_ads="Ngắm khi mở kính", aim_speed="Tốc độ ngắm bắn",
    aim_radius="Kích cỡ FOV", aim_distance="Tầm ngắm (m)", aim_part="Vị trí ngắm",
    aim_priority="Ưu tiên mục tiêu", aim_ignore_bots="Bỏ qua bot", aim_visible="Kiểm tra vật cản",
    prediction="Dự đoán chuyển động", prediction_strength="Mức dự đoán (%)", homing="Theo dõi đạn", homing_probability="Tỉ lệ trúng đạn (%)",
    aim_recoil="Bù giật khi bắn", aim_recoil_auto="Auto nhận diện súng + PK", aim_recoil_strength="Mức giảm giật auto (%)", aim_recoil_degrees="Trần / góc bù giật (độ)",
    no_recoil="Không giật", no_spread="Gom đạn", anti_shake="Chống rung", no_smoke="Xóa khói",
    highlight="Bật tô màu nhân vật", xray="Hiển thị qua vật cản", chams_wall_check="Check tường tô màu", color_index="Màu khi lộ (1-6)",
    hidden_color_index="Màu khi nấp (1-6)", opacity="Độ đậm màu", brightness="Độ sáng", scale="Bật đổi kích thước",
    scale_self="Áp dụng cho bản thân", scale_percent="Kích thước (%)",
    loot="Vẽ vật phẩm", loot_full_map="Quét toàn bản đồ", loot_range="Tầm vật phẩm (m)",
    loot_min_value="Giá trị tối thiểu", loot_white="Trắng", loot_green="Xanh lá", loot_blue="Xanh dương",
    loot_purple="Tím", loot_gold="Vàng", loot_red="Đỏ", fps="Mức FPS mục tiêu",
    third_person="Góc nhìn thứ ba", fov="Góc nhìn (FOV)", hand_mode="Chế độ hiện tay",
    skin_auto_apply="Tự áp dụng skin đã lưu",
    reduce_grass="Giảm cỏ", reduce_fog="Giảm sương", low_graphics="Giảm chất lượng đồ họa",
}
Settings.limits = {
    draw_range={25,1000,25}, font_size={12,32,1}, ray_width={.5,5,.5}, bone_width={.5,5,.5},
    radar_range={25,500,25}, radar_size={100,300,20}, radar_x={0,100,2}, radar_y={0,100,2}, aim_speed={1,100,5}, aim_radius={10,500,10},
    aim_distance={10,500,10}, homing_probability={0,100,5}, aim_recoil_strength={0,100,5}, aim_recoil_degrees={0,1.5,.1}, prediction_strength={0,200,5},
    color_index={1,6,1}, hidden_color_index={1,6,1}, opacity={.1,1,.1}, brightness={.1,5,.1}, scale_percent={25,200,5},
    loot_range={10,500,10}, loot_min_value={0,1000000,1000}, fps={30,240,30}, fov={60,120,5},
}
Settings.choices = { aim_part={"head","neck","legs","exposed"},
    aim_priority={"crosshair","distance","health"}, fps={60,90,120,144,165,180,240} }
Settings.choiceLabels = {head="Đầu",neck="Cổ",legs="Chân",exposed="Hở là dính",crosshair="Gần tâm",distance="Gần nhất",health="Máu thấp"}

function Settings.new()
    local values = {}
    for key, value in pairs(Settings.defaults) do values[key] = value end
    return values
end

function Settings.assign(values, key, value)
    -- Cấu hình cũ chỉ có ngực/bụng: chuyển về Đầu khi nâng menu.
    if key=="aim_part" and (value=="chest" or value=="abdomen")then value="head"end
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
    if key=="combat_button" and not value then values.combat_mode=false end
    -- Loại trừ lẫn nhau: bật Hỗ trợ ngắm sẽ tắt Theo dõi đạn và ngược lại.
    if key == "aim" and value == true then values.homing = false
    elseif key == "homing" and value == true then values.aim = false end
    return true
end

return Settings
