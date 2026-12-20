-- Glass UI V21.0: bố cục 2 cột thẻ kính bo góc, ô tích vàng, công tắc trượt viên thuốc và Showcase Mod Skin Kiểu B.
local Settings=require("nvhmod.settings")
local Glass={}

local COL_W=444
local COL_GAP=22
local LX=0
local RX=COL_W+COL_GAP
local PAD=18

Glass.HEADERS={
    home={"Tổng quan  •  NVHMOD V1","Bật nhanh tính năng & xem trạng thái hệ thống"},
    esp={"Visuals  •  ESP","Hiển thị người chơi, bot, cảnh báo & hòm đồ"},
    aim={"Aimbot  •  Auto Recoil","Hỗ trợ ngắm, dự đoán chuyển động & bù giật theo súng"},
    items={"Vật phẩm  •  Loot & Hòm đồ","Lọc theo độ hiếm, giá trị tối thiểu & tách riêng OpenBox"},
    features={"Tính năng  •  Vũ khí & Chams","Cấu hình vũ khí (V20.18), tô màu & kích thước nhân vật"},
    fps={"FPS  •  Camera & Đồ họa","Giới hạn khung hình, góc nhìn & tối ưu độ mượt"},
    skins={"Mod Skin  •  Showcase Tinh Gọn","Danh sách gọn bên trái • ảnh xem trước & thông số bên phải"},
}

function Glass.card(m,x,y,w,h,title,subtitle)
    local ui=m.pageWidgets
    local panel=ui:make("CanvasPanel")
    ui:place(m.content,panel,x,y,w,h,0)
    ui:visibility(panel,true,true)
    local fb=ui:rect(panel,1,1,w-2,h-2,m.colors.card,0)
    local art=m:artwork(ui,panel,"glass_card",0,0,w,h,1)
    art.fallback=fb
    if title then
        local t=ui:text(panel,title,PAD,13,w-PAD*2,24,18,m.colors.white)
        ui:call(t,"SetAutoWrapText",false)
    end
    if subtitle then
        local s=ui:text(panel,subtitle,PAD,36,w-PAD*2,18,12,m.colors.muted)
        ui:call(s,"SetAutoWrapText",false)
    end
    return panel
end

local function putCheck(m,key,x,y,w)
    return m:toggleTile(key,x,y,w,32)
end

local function putSwitch(m,key,x,y,w,labelOverride)
    return m:switchTile(key,x,y,w,34,labelOverride)
end

local function putSlider(m,key,x,y,w)
    return m:numberControl(key,x,y,w)
end

local function putChoices(m,key,x,y,w)
    return m:choiceControl(key,x,y,w)
end

function Glass.buildHome(m)
    local c=m.app.config.values
    Glass.card(m,LX,0,COL_W,312,"Bật nhanh","Các công tắc hay dùng nhất trong trận")
    putSwitch(m,"esp",LX+PAD,64,COL_W-PAD*2)
    putSwitch(m,"combat_button",LX+PAD,104,COL_W-PAD*2,"Nút giao tranh (nổi)")
    putSwitch(m,"aim",LX+PAD,144,COL_W-PAD*2)
    putSwitch(m,"loot",LX+PAD,184,COL_W-PAD*2)
    putSwitch(m,"skin_auto_apply",LX+PAD,224,COL_W-PAD*2)
    putSwitch(m,"no_recoil",LX+PAD,264,COL_W-PAD*2)

    Glass.card(m,RX,0,COL_W,186,"Vũ khí & Khung hình","Thiết lập nhanh cho độ mượt")
    putSwitch(m,"no_spread",RX+PAD,64,COL_W-PAD*2)
    putSwitch(m,"anti_shake",RX+PAD,104,COL_W-PAD*2)
    putSwitch(m,"reduce_grass",RX+PAD,144,COL_W-PAD*2)

    local sCard=Glass.card(m,RX,202,COL_W,110,"Trạng thái phiên","Dữ liệu hiển thị thời gian thực")
    local ui=m.pageWidgets
    local info=ui:text(sCard,"Sẵn sàng",PAD,60,COL_W-PAD*2,24,15,m.colors.amber)
    local last=""
    m.refreshers[#m.refreshers+1]=function()
        local tag=c.combat_mode and "ĐANG GIAO TRANH" or ((c.aim or c.homing) and "AIM ĐANG BẬT" or "BÌNH THƯỜNG")
        local txt=tag.."  •  Người "..m.app.esp.humans.." / Bot "..(c.combat_mode and 0 or m.app.esp.bots)
        if txt~=last then last=txt;ui:setText(info,txt) end
    end

    local bW=212
    m:pageButton("LƯU CẤU HÌNH",LX,334,bW,42,function()
        local _,msg=m.app.config:save();m.message=msg
    end,{primary=true,fontSize=15,padX=8})
    m:pageButton("TẢI LẠI CẤU HÌNH",LX+bW+20,334,bW,42,function()
        local _,msg=m.app.config:load();m.message=msg
    end,{fontSize=15,padX=8})
    m:pageButton("MỞ TAB ESP",RX,334,bW,42,function()m:switchPage("esp")end,{fontSize=15,padX=8})
    m:pageButton("MỞ TAB AIM",RX+bW+20,334,bW,42,function()m:switchPage("aim")end,{fontSize=15,padX=8})
    return 410
end

function Glass.buildESP(m)
    -- Card trái: Player ESP (checkboxes gọn gàng giống ảnh mẫu!)
    Glass.card(m,LX,0,COL_W,362,"Player ESP","Khung, xương & chỉ báo khoảng cách")
    local leftKeys={"box","ray","skeleton","health","weapon","esp_wall_check","hazard_esp","ignore_team"}
    for i,k in ipairs(leftKeys) do
        putCheck(m,k,LX+PAD,64+(i-1)*35,COL_W-PAD*2)
    end

    -- Card phải trên: Chế độ chính (pill toggles, gồm Nút giao tranh nổi!)
    Glass.card(m,RX,0,COL_W,148,"Chế độ chính","Bật/tắt nhanh & nút giao tranh")
    putSwitch(m,"esp",RX+PAD,64,COL_W-PAD*2,"Bật ESP")
    putSwitch(m,"combat_button",RX+PAD,104,COL_W-PAD*2,"Nút giao tranh (nổi)")

    -- Card phải dưới: Chi tiết mục tiêu
    Glass.card(m,RX,164,COL_W,198,"Chi tiết mục tiêu","Nhãn hiển thị trên đầu địch")
    local detKeys={"name","distance","show_bots","corpse"}
    for i,k in ipairs(detKeys) do
        putCheck(m,k,RX+PAD,226+(i-1)*32,COL_W-PAD*2)
    end

    -- Hàng dưới (cuộn nhẹ): Trang bị & Cảnh báo
    Glass.card(m,LX,378,COL_W,202,"Trang bị & Cảnh báo","Phụ kiện mặc trên địch & vòng 3D")
    putCheck(m,"team",LX+PAD,442,200)
    putCheck(m,"helmet",LX+PAD+212,442,196)
    putCheck(m,"armor",LX+PAD,478,200)
    putCheck(m,"backpack",LX+PAD+212,478,196)
    putCheck(m,"operator",LX+PAD,514,200)
    putCheck(m,"hazard_ring",LX+PAD+212,514,196)

    -- Card Kích thước ESP
    Glass.card(m,LX,596,COL_W,294,"Kích thước ESP","Tầm hiển thị, cỡ chữ & độ nét")
    putSlider(m,"draw_range",LX+PAD,656,COL_W-PAD*2)
    putSlider(m,"font_size",LX+PAD,714,COL_W-PAD*2)
    putSlider(m,"ray_width",LX+PAD,772,COL_W-PAD*2)
    putSlider(m,"bone_width",LX+PAD,830,COL_W-PAD*2)

    -- Card Radar
    Glass.card(m,RX,378,COL_W,362,"Radar","Bản đồ nhỏ quanh vị trí nhân vật")
    putSwitch(m,"radar",RX+PAD,442,COL_W-PAD*2)
    putSlider(m,"radar_range",RX+PAD,486,COL_W-PAD*2)
    putSlider(m,"radar_size",RX+PAD,544,COL_W-PAD*2)
    putSlider(m,"radar_x",RX+PAD,602,COL_W-PAD*2)
    putSlider(m,"radar_y",RX+PAD,660,COL_W-PAD*2)

    m:pageButton("LƯU CẤU HÌNH",RX,760,COL_W,44,function()
        local _,msg=m.app.config:save();m.message=msg
    end,{primary=true,fontSize=15,padX=8})
    m:pageButton("ĐẶT LẠI NHÓM ESP",RX,816,COL_W,40,function()
        local c=m.app.config.values
        for _,k in ipairs({"esp","ray","box","health","skeleton","name","distance","team","weapon","helmet","armor","backpack","operator","corpse","hazard_esp","hazard_ring","show_bots","combat_button","ignore_team","esp_wall_check","draw_range","font_size","ray_width","bone_width","radar","radar_range","radar_size","radar_x","radar_y"}) do
            Settings.assign(c,k,Settings.defaults[k])
        end
        m.message="Đã đặt lại mặc định nhóm ESP"
    end,{fontSize=14,padX=8})
    return 910
end

function Glass.buildAim(m)
    -- Đúng bố cục Aim v2 đã duyệt: có thanh Mức dự đoán (%) [0-200%] + Bù giật auto!
    Glass.card(m,LX,0,COL_W,148,"Chế độ ngắm","Chỉ bật 1 trong 2 chế độ")
    putSwitch(m,"aim",LX+PAD,64,COL_W-PAD*2,"Hỗ trợ ngắm (Aim)")
    putSwitch(m,"homing",LX+PAD,104,COL_W-PAD*2,"Theo dõi đạn (Homing)")

    Glass.card(m,LX,164,COL_W,426,"Cài đặt chung","FOV, tầm ngắm, tốc độ & vùng khóa")
    putSlider(m,"aim_radius",LX+PAD,224,COL_W-PAD*2)
    putSlider(m,"aim_distance",LX+PAD,282,COL_W-PAD*2)
    putSlider(m,"aim_speed",LX+PAD,340,COL_W-PAD*2)
    putChoices(m,"aim_part",LX+PAD,402,COL_W-PAD*2)
    putCheck(m,"aim_visible",LX+PAD,476,COL_W-PAD*2)
    putCheck(m,"aim_ignore_bots",LX+PAD,512,COL_W-PAD*2)

    Glass.card(m,RX,0,COL_W,262,"Bù giật auto (V20.17+)","Tự nhận diện súng + phụ kiện")
    putSwitch(m,"aim_recoil",RX+PAD,64,COL_W-PAD*2,"Bù giật khi bắn")
    putSwitch(m,"aim_recoil_auto",RX+PAD,104,COL_W-PAD*2,"Auto súng + phụ kiện")
    putSlider(m,"aim_recoil_strength",RX+PAD,146,COL_W-PAD*2)
    putSlider(m,"aim_recoil_degrees",RX+PAD,204,COL_W-PAD*2)

    Glass.card(m,RX,278,COL_W,312,"Dự đoán chuyển động & Điều kiện","Chỉnh đón đầu đạn (0–200%)")
    putSwitch(m,"prediction",RX+PAD,340,COL_W-PAD*2,"Dự đoán chuyển động")
    putSlider(m,"prediction_strength",RX+PAD,382,COL_W-PAD*2)
    putCheck(m,"aim_fire",RX+PAD,446,COL_W-PAD*2)
    putCheck(m,"aim_ads",RX+PAD,480,COL_W-PAD*2)
    putChoices(m,"aim_priority",RX+PAD,516,COL_W-PAD*2)

    -- Tỉ lệ trúng đạn (Homing) & Lưu
    Glass.card(m,LX,606,COL_W,126,"Theo dõi đạn (Homing)","Tỉ lệ bẻ hướng đạn local")
    putSlider(m,"homing_probability",LX+PAD,664,COL_W-PAD*2)
    m:pageButton("LƯU CẤU HÌNH AIM",RX,612,COL_W,44,function()
        local _,msg=m.app.config:save();m.message=msg
    end,{primary=true,fontSize=15,padX=8})
    m:pageButton("ĐẶT LẠI NHÓM AIM",RX,668,COL_W,40,function()
        local c=m.app.config.values
        for _,k in ipairs({"aim","aim_fire","aim_ads","aim_speed","aim_radius","aim_distance","aim_part","aim_priority","aim_ignore_bots","aim_visible","prediction","prediction_strength","aim_recoil","aim_recoil_auto","aim_recoil_strength","aim_recoil_degrees","homing","homing_probability"}) do
            Settings.assign(c,k,Settings.defaults[k])
        end
        m.message="Đã đặt lại mặc định nhóm AIM"
    end,{fontSize=14,padX=8})
    return 752
end

function Glass.buildItems(m)
    local ui=m.pageWidgets
    Glass.card(m,LX,0,COL_W,266,"Lọc vật phẩm","Hiển thị đồ rơi & hòm chưa mở (OpenBox)")
    putSwitch(m,"loot",LX+PAD,64,COL_W-PAD*2)
    putSwitch(m,"loot_full_map",LX+PAD,104,COL_W-PAD*2)
    putSlider(m,"loot_range",LX+PAD,146,COL_W-PAD*2)
    putSlider(m,"loot_min_value",LX+PAD,204,COL_W-PAD*2)

    Glass.card(m,LX,282,COL_W,182,"Độ hiếm hiển thị","Khớp đúng 6 màu nhãn trong game")
    local rkeys={"loot_white","loot_green","loot_blue","loot_purple","loot_gold","loot_red"}
    for i,k in ipairs(rkeys) do
        local col=(i-1)%2
        local row=math.floor((i-1)/2)
        putCheck(m,k,LX+PAD+col*208,346+row*36,196)
    end

    local stage=Glass.card(m,RX,0,COL_W,464,"Xem trước nhãn loot","Minh họa màu bậc & trạng thái hòm đồ")
    local pw,ph=COL_W-PAD*2,232
    m:artwork(ui,stage,"gold_loot",PAD,64,pw,ph,2)
    local chips={}
    for _,v in ipairs({{"loot_purple",80000,"80.000",.22,.36},{"loot_gold",120000,"120.000",.51,.15},{"loot_red",350000,"350.000",.79,.52}}) do
        local cw,ch=100,28
        local chip=ui:make("CanvasPanel")
        ui:place(stage,chip,PAD+pw*v[4]-cw/2,64+ph*v[5],cw,ch,4)
        ui:rect(chip,0,0,cw,ch,m.colors.chipBg,0)
        ui:rect(chip,0,ch-3,cw,3,m.colors.rarity[v[1]],1)
        local txt=ui:text(chip,v[3],2,2,cw-4,22,15,m.colors.rarity[v[1]])
        ui:call(txt,"SetJustification",1)
        chips[#chips+1]={node=chip,key=v[1],price=v[2]}
    end
    m.refreshers[#m.refreshers+1]=function()
        local c=m.app.config.values
        for _,v in ipairs(chips) do
            ui:visibility(v.node,c.loot and c[v.key] and c.loot_min_value<=v.price,false)
        end
    end
    local badges={
        {"HÒM ĐỒ [CHƯA MỞ]",m.colors.rarity.loot_gold},
        {"HỘP XÁC [ĐÃ MỞ]",m.engine:color(1,.62,.14,1)},
        {"Vật phẩm đỏ • 18m • 350k",m.colors.rarity.loot_red},
    }
    for i,b in ipairs(badges) do
        local by=312+(i-1)*40
        ui:rect(stage,PAD,by,pw,32,m.colors.chipBg,2)
        ui:rect(stage,PAD,by,4,32,b[2],3)
        ui:text(stage,b[1],PAD+14,by+6,pw-24,20,14,b[2])
    end

    m:pageButton("LƯU CẤU HÌNH VẬT PHẨM",LX,482,COL_W,44,function()
        local _,msg=m.app.config:save();m.message=msg
    end,{primary=true,fontSize=15,padX=8})
    m:pageButton("BẬT ĐỦ 6 MÀU ĐỘ HIẾM",RX,482,COL_W,44,function()
        local c=m.app.config.values
        for _,k in ipairs(rkeys) do Settings.assign(c,k,true) end
        m.message="Đã bật đủ 6 độ hiếm vật phẩm"
    end,{fontSize=14,padX=8})
    return 548
end

function Glass.buildFeatures(m)
    Glass.card(m,LX,0,COL_W,230,"Vũ khí (V20.18)","Quét động component & *Method = nil")
    putSwitch(m,"no_recoil",LX+PAD,64,COL_W-PAD*2)
    putSwitch(m,"no_spread",LX+PAD,104,COL_W-PAD*2)
    putSwitch(m,"anti_shake",LX+PAD,144,COL_W-PAD*2)
    putSwitch(m,"no_smoke",LX+PAD,184,COL_W-PAD*2)

    Glass.card(m,LX,246,COL_W,218,"Kích thước nhân vật","Phóng to/thu nhỏ mô hình hiển thị")
    putSwitch(m,"scale",LX+PAD,310,COL_W-PAD*2)
    putSwitch(m,"scale_self",LX+PAD,350,COL_W-PAD*2)
    putSlider(m,"scale_percent",LX+PAD,396,COL_W-PAD*2)

    Glass.card(m,RX,0,COL_W,464,"Tô màu nhân vật (Chams)","Hiển thị màu riêng khi lộ & khi nấp")
    putSwitch(m,"highlight",RX+PAD,64,COL_W-PAD*2)
    putCheck(m,"xray",RX+PAD,108,COL_W-PAD*2)
    putCheck(m,"chams_wall_check",RX+PAD,144,COL_W-PAD*2)
    putSlider(m,"color_index",RX+PAD,186,COL_W-PAD*2)
    putSlider(m,"hidden_color_index",RX+PAD,244,COL_W-PAD*2)
    putSlider(m,"opacity",RX+PAD,302,COL_W-PAD*2)
    putSlider(m,"brightness",RX+PAD,360,COL_W-PAD*2)

    m:pageButton("LƯU CẤU HÌNH TÍNH NĂNG",LX,482,COL_W,44,function()
        local _,msg=m.app.config:save();m.message=msg
    end,{primary=true,fontSize=15,padX=8})
    m:pageButton("ĐẶT LẠI NHÓM TÍNH NĂNG",RX,482,COL_W,44,function()
        local c=m.app.config.values
        for _,k in ipairs({"no_recoil","no_spread","anti_shake","no_smoke","highlight","xray","chams_wall_check","color_index","hidden_color_index","opacity","brightness","scale","scale_self","scale_percent"}) do
            Settings.assign(c,k,Settings.defaults[k])
        end
        m.message="Đã đặt lại mặc định nhóm Tính năng"
    end,{fontSize=14,padX=8})
    return 548
end

function Glass.buildFPS(m)
    Glass.card(m,LX,0,COL_W,150,"Mức FPS mục tiêu","Chọn tần số quét hiển thị phù hợp")
    putChoices(m,"fps",LX+PAD,64,COL_W-PAD*2)

    Glass.card(m,LX,166,COL_W,230,"Camera & Góc nhìn","Điều chỉnh góc nhìn & FOV nhân vật")
    putSwitch(m,"third_person",LX+PAD,230,COL_W-PAD*2)
    putSwitch(m,"hand_mode",LX+PAD,270,COL_W-PAD*2)
    putSlider(m,"fov",LX+PAD,318,COL_W-PAD*2)

    Glass.card(m,RX,0,COL_W,186,"Tối ưu đồ họa","Giảm hiệu ứng nặng để giữ FPS ổn định")
    putSwitch(m,"reduce_grass",RX+PAD,64,COL_W-PAD*2)
    putSwitch(m,"reduce_fog",RX+PAD,104,COL_W-PAD*2)
    putSwitch(m,"low_graphics",RX+PAD,144,COL_W-PAD*2)

    local stCard=Glass.card(m,RX,202,COL_W,194,"Trạng thái khung hình","Tối ưu hóa giao diện Glass 9-slice")
    local ui=m.pageWidgets
    local bigFps=ui:text(stCard,"144 FPS",PAD,78,COL_W-PAD*2,44,32,m.colors.amber)
    ui:text(stCard,"Nền kính 9-slice • tải GPU tối thiểu",PAD,132,COL_W-PAD*2,22,14,m.colors.green)
    local lastFps
    m.refreshers[#m.refreshers+1]=function()
        local f=m.lastFpsShown or m.app.config.values.fps or 60
        if f~=lastFps then lastFps=f;ui:setText(bigFps,tostring(f).." FPS") end
    end

    m:pageButton("LƯU CẤU HÌNH FPS",LX,414,COL_W,44,function()
        local _,msg=m.app.config:save();m.message=msg
    end,{primary=true,fontSize=15,padX=8})
    m:pageButton("ĐẶT LẠI MẶC ĐỊNH FPS",RX,414,COL_W,44,function()
        local c=m.app.config.values
        for _,k in ipairs({"fps","third_person","fov","hand_mode","reduce_grass","reduce_fog","low_graphics"}) do
            Settings.assign(c,k,Settings.defaults[k])
        end
        m.message="Đã đặt lại mặc định nhóm FPS"
    end,{fontSize=14,padX=8})
    return 478
end

function Glass.build(m)
    local p=m.page
    if p=="home" then return Glass.buildHome(m)
    elseif p=="esp" then return Glass.buildESP(m)
    elseif p=="aim" then return Glass.buildAim(m)
    elseif p=="items" then return Glass.buildItems(m)
    elseif p=="features" then return Glass.buildFeatures(m)
    elseif p=="fps" then return Glass.buildFPS(m) end
end

return Glass
