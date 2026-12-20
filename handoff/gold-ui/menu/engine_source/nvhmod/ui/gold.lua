local Settings = require("nvhmod.settings")
local Gold = {}

local layout = { rail = 270, middle = 286, middleWidth = 514, right = 816, rightWidth = 548, height = 602 }
local groups = {
    esp = {
        {"Hiển thị","HIỂN THỊ",{"esp","ray","box","skeleton","health","name","distance","team","weapon","draw_range","font_size"}},
        {"Trang bị","TRANG BỊ",Settings.sections.esp[2][2]},
        {"Kích thước","KÍCH THƯỚC",Settings.sections.esp[3][2]},
        {"Radar","RADAR",Settings.sections.esp[4][2]},
    },
    aim = {
        {"Cài đặt chung","HỖ TRỢ NGẮM",{"aim","aim_radius","aim_distance","aim_speed","aim_priority","aim_part","aim_ignore_bots"}},
        {"Chế độ ngắm","CHẾ ĐỘ NGẮM",{"aim_fire","aim_ads","aim_visible","aim_recoil","aim_recoil_degrees"}},
        {"Theo dõi","THEO DÕI",{"homing","homing_probability","prediction","prediction_strength"}},
    },
    items = {
        {"Bộ lọc","LỌC VẬT PHẨM",{"loot","loot_full_map","loot_range","loot_min_value","loot_white","loot_purple","loot_green","loot_gold","loot_blue","loot_red"}},
        {"Độ hiếm","ĐỘ HIẾM",Settings.sections.items[2][2]},
    },
    fps = {
        {"Khung hình","GIỚI HẠN FPS",{"fps","fov","hand_mode","reduce_grass","reduce_fog"}},
        {"Góc nhìn","GÓC NHÌN",{"fov","third_person","hand_mode"}},
        {"Đồ họa","ĐỒ HỌA",Settings.sections.fps[4][2]},
    },
    features = {
        {"Tô màu","TÔ MÀU NHÂN VẬT",Settings.sections.features[2][2]},
        {"Kích thước","KÍCH THƯỚC",Settings.sections.features[3][2]},
        {"Vũ khí","VŨ KHÍ",Settings.sections.features[1][2]},
    },
}
local tones={{1,.05,.1},{.08,1,.28},{.1,.5,1},{1,.8,.05},{.85,.1,1},{.1,1,1}}
local tabNames={home="TRANG CHỦ",esp="ESP",aim="AIM",items="VẬT PHẨM",fps="FPS",features="TÍNH NĂNG",skins="MOD SKIN"}
Gold.tabNames=tabNames

local function canvas(m,parent,x,y,w,h,z)
    local ui=m.pageWidgets
    local c=ui:make("CanvasPanel")
    ui:place(parent,c,x,y,w,h,z or 2)
    ui:visibility(c,true,true)
    return c
end

local function title(m,label,x,y,width)
    local ui=m.pageWidgets
    ui:rect(m.content,x,y+4,4,23,m.colors.gold,3)
    return m:text(label,x+13,y,width-15,32,22,m.colors.white)
end

local function align(m,widget,justify)
    m.pageWidgets:call(widget,"SetJustification",justify)
    return widget
end

local function picture(m,parent,asset,x,y,w,h,z)
    return m:artwork(m.pageWidgets,parent,asset,x,y,w,h,z or 2)
end

local function showArt(m,art,on)
    art.wanted=on
    art.widgets:visibility(art.image,art.applied and on,false)
end

local function settingAction(m,save,x,y,width)
    local label=save and "LƯU CẤU HÌNH" or "TẢI CẤU HÌNH"
    local button=m:pageButton(label,x,y,width,48,function()
        local config=m.app.config
        config.onSync=function(_,message)m.message=message;m.messageAt=m.app.clock end
        local ok,message
        if save then ok,message=config:save() else ok,message=config:load() end
        m.message=message or (ok and (save and "Đã lưu cấu hình" or "Đã tải cấu hình") or "Lỗi cấu hình")
    end,{fontSize=18,padX=7})
    button.optionActive=save
end

local function previewFrame(m,x,width,label)
    m:panel(m.pageWidgets,m.content,"gold_panel",x,0,width,layout.height,0)
    title(m,label or "XEM TRƯỚC",x+15,16,width-30)
    local w,h=width-16,layout.height-68
    local stage=canvas(m,m.content,x+8,56,w,h,2)
    m.pageWidgets:call(stage,"SetClipping",1)
    return stage,w,h
end

local function personPreview(m,x,width)
    local stage,w,h=previewFrame(m,x,width)
    local ui=m.pageWidgets
    local pw=math.min(w,h*.8)
    local ph=pw*1.25
    local ox,oy=(w-pw)*.5,(h-ph)*.5
    ui:rect(stage,0,0,w,h,m.colors.track,0)
    picture(m,stage,"gold_person",ox,oy,pw,ph,1)
    local t={}
    local function layer(key)
        local c=canvas(m,stage,0,0,w,h,3)
        t[key]=c
        return c
    end
    local ink=m.engine:color(.99,.14,.10,1)
    local function point(u,v)return ox+u*pw,oy+v*ph end
    local function line(parent,x1,y1,x2,y2,thick)
        local ax,ay=point(x1,y1)
        local bx,by=point(x2,y2)
        ui:segment(parent,ax,ay,bx,by,ink,thick,2)
    end
    local box=layer("box")
    line(box,.29,.096,.71,.096,2);line(box,.71,.096,.71,.885,2)
    line(box,.71,.885,.29,.885,2);line(box,.29,.885,.29,.096,2)
    local ray=layer("ray")
    line(ray,0,0,.5,.096,2)
    local bones=layer("skeleton")
    local joints={{.502,.17},{.5,.237},{.397,.259},{.342,.381},{.324,.493},{.604,.26},{.659,.382},{.673,.488},{.5,.455},{.423,.469},{.421,.638},{.388,.858},{.567,.469},{.588,.64},{.613,.86}}
    for _,e in ipairs({{1,2},{2,3},{3,4},{4,5},{2,6},{6,7},{7,8},{2,9},{9,10},{10,11},{11,12},{9,13},{13,14},{14,15}})do
        local a,b=joints[e[1]],joints[e[2]];line(bones,a[1],a[2],b[1],b[2],2)
    end
    local health=layer("health")
    local hx,hy=point(.29,.096)
    local barH=.789*ph
    ui:rect(health,hx-12,hy,7,barH,m.colors.track,1)
    ui:rect(health,hx-11,hy+.15*barH,5,.85*barH,m.engine:color(.39,.88,.15,1),2)
    local caption=ui:text(stage,"",0,math.max(0,hy-28),w,26,18,m.colors.white)
    align(m,caption,1)
    local previousName,previousSize
    m.refreshers[#m.refreshers+1]=function()
        local c=m.app.config.values
        local visible=c.esp and c.draw_range>=45
        for k,widget in pairs(t)do ui:visibility(widget,visible and c[k],false)end
        local text=""
        if visible and c.name then text="Ghost" end
        if visible and c.distance then text=text=="" and "45 m" or text.."  •  45 m" end
        if text~=previousName then ui:setText(caption,text);previousName=text end
        if c.font_size~=previousSize then ui:font(caption,c.font_size);previousSize=c.font_size end
    end
end

local function aimPreview(m)
    local stage,w,h=previewFrame(m,layout.right,layout.rightWidth)
    local ui=m.pageWidgets
    picture(m,stage,"gold_target",0,0,w,h,1)
    local ring=picture(m,stage,"gold_ring",0,0,1,1,3)
    local tag=ui:text(stage,"",0,h-45,w,35,21,m.colors.white)
    align(m,tag,1)
    local old
    m.refreshers[#m.refreshers+1]=function()
        local radius=m.app.config.values.aim_radius
        if radius==old then return end
        old=radius
        local d=(.13+.81*radius/Settings.limits.aim_radius[2])*math.min(w,h)
        ui:call(ring.image.Slot,"SetPosition",m.engine:vector2((w-d)/2,(h-d)/2))
        ui:call(ring.image.Slot,"SetSize",m.engine:vector2(d,d))
        ui:setText(tag,"FOV  "..radius)
    end
end

local function lootPreview(m)
    local stage,w,h=previewFrame(m,layout.right,layout.rightWidth)
    local ui=m.pageWidgets
    picture(m,stage,"gold_loot",0,0,w,h,1)
    local labels={}
    for _,v in ipairs({{"loot_purple",80000,"80.000",.21,.38},{"loot_gold",120000,"120.000",.50,.16},{"loot_red",350000,"350.000",.81,.52}})do
        local chip=canvas(m,stage,w*v[4]-54,h*v[5],108,32,4)
        ui:rect(chip,0,0,108,32,m.colors.background,0)
        ui:rect(chip,0,29,108,3,m.colors.rarity[v[1]],1)
        align(m,ui:text(chip,v[3],2,3,104,25,17,m.colors.rarity[v[1]]),1)
        labels[#labels+1]={node=chip,key=v[1],price=v[2]}
    end
    m.refreshers[#m.refreshers+1]=function()
        local c=m.app.config.values
        for _,v in ipairs(labels)do ui:visibility(v.node,c.loot and c[v.key] and c.loot_min_value<=v.price,false)end
    end
end

local function fpsPreview(m)
    local stage,w,h=previewFrame(m,layout.right,layout.rightWidth)
    local ui=m.pageWidgets
    picture(m,stage,"gold_dam",0,0,w,h-99,1)
    ui:text(stage,"KHUNG HÌNH",14,h-87,160,23,15,m.colors.soft)
    local count=ui:text(stage,"—",14,h-61,190,45,30,m.colors.gold)
    local ms=ui:text(stage,"",205,h-34,w-220,25,16,m.colors.soft)
    local values,lines={},{}
    local gx,gy,gw,gh=201,h-90,w-220,45
    for i=1,16 do lines[i]=select(2,ui:rect(stage,gx+(i-1)*gw/16,gy+gh,math.max(2,gw/16-2),2,m.colors.gold,3))end
    local serial
    m.refreshers[#m.refreshers+1]=function()
        if not m.lastFpsShown or serial==m.fpsSample then return end
        serial=m.fpsSample
        local fps=m.lastFpsShown
        if #values==16 then table.remove(values,1)end
        values[#values+1]=fps
        ui:setText(count,fps.." FPS")
        ui:setText(ms,string.format("%.1f ms / khung",1000/fps):gsub("%.",","))
        for i,slot in ipairs(lines)do
            local value=values[i-(16-#values)] or 0
            local bh=math.max(2,math.min(1,value/240)*gh)
            ui:call(slot,"SetPosition",m.engine:vector2(gx+(i-1)*gw/16,gy+gh-bh))
            ui:call(slot,"SetSize",m.engine:vector2(math.max(2,gw/16-2),bh))
        end
    end
end

local function colorPreview(m)
    local stage,w,h=previewFrame(m,layout.right,layout.rightWidth)
    local ui=m.pageWidgets
    local pw,ph=math.min(w-14,(h-60)*.68),h-60
    local ox,oy=(w-pw)*.5,14
    local plain=picture(m,stage,"gold_model",ox,oy,pw,ph,2)
    local clip=canvas(m,stage,w/2,0,w/2,h,3)
    ui:call(clip,"SetClipping",1)
    local tint=picture(m,clip,"gold_model",ox-w/2,oy,pw,ph,2)
    ui:rect(stage,w/2,8,1,h-48,m.colors.divider,4)
    ui:text(stage,"Gốc",18,h-38,130,25,16,m.colors.soft)
    align(m,ui:text(stage,"Tô màu",w-149,h-38,130,25,16,m.colors.gold),2)
    local was,index,opacity,brightness,scale
    m.refreshers[#m.refreshers+1]=function()
        local c=m.app.config.values
        local size=c.scale and c.scale_percent or 100
        if size~=scale then
            scale=size
            local nw,nh=pw*size/100,ph*size/100
            local nx,ny=(w-nw)/2,oy+(ph-nh)/2
            ui:call(plain.image.Slot,"SetSize",m.engine:vector2(nw,nh))
            ui:call(plain.image.Slot,"SetPosition",m.engine:vector2(nx,ny))
            ui:call(tint.image.Slot,"SetSize",m.engine:vector2(nw,nh))
            ui:call(tint.image.Slot,"SetPosition",m.engine:vector2(nx-w/2,ny))
        end
        if was==c.highlight and index==c.color_index and opacity==c.opacity and brightness==c.brightness then return end
        was,index,opacity,brightness=c.highlight,c.color_index,c.opacity,c.brightness
        local rgb=tones[index] or tones[1]
        ui:call(tint.image,"SetColorAndOpacity",m.engine:color(rgb[1]*brightness,rgb[2]*brightness,rgb[3]*brightness,opacity))
        showArt(m,tint,was==true)
    end
    return plain
end

local function rail(m,key)
    m:panel(m.pageWidgets,m.content,"gold_panel",0,0,layout.rail,layout.height,0)
    picture(m,m.content,"gold_nav_"..key,7,7,layout.rail-14,166)
    m:text(tabNames[key],15,181,layout.rail-30,34,24,m.colors.white)
end
local function colorControl(m,key,x,y,w)
    local ui=m.pageWidgets
    m:text(key=="color_index" and "Màu khi lộ" or "Màu khi nấp",x,y,w,24,18,m.colors.soft)
    local chipWidth=(w-5*8)/6
    local chips={}
    for index,rgb in ipairs(tones)do
        local chip=m:pageButton(tostring(index),x+(index-1)*(chipWidth+8),y+27,chipWidth,38,function()
            Settings.assign(m.app.config.values,key,index)
        end,{choice=true,optionKey=key,choiceValue=index,fontSize=16,captionY=4,captionH=22})
        ui:rect(chip.content,5,30,chipWidth-10,4,m.engine:color(rgb[1],rgb[2],rgb[3],1),4)
        chips[index]=chip
    end
    local last
    m.refreshers[#m.refreshers+1]=function()
        local current=m.app.config.values[key]
        if last==current then return end
        last=current
        for i,chip in ipairs(chips)do chip.optionActive=i==current end
    end
end

local function groupControls(m,spec)
    local cfg=m.app.config.values
    local x,y,w=layout.middle+15,68,layout.middleWidth-30
    local list=spec[3];local i=1
    while i<=#list do
        local key,nextKey=list[i],list[i+1]
        if type(cfg[key])=="boolean" and nextKey and type(cfg[nextKey])=="boolean" and key~="esp" and key~="aim" and key~="highlight" then
            local half=math.floor((w-8)/2)
            m:toggleTile(key,x,y,half,42)
            m:toggleTile(nextKey,x+half+8,y,w-half-8,42)
            i=i+2;y=y+49
        elseif type(cfg[key])=="boolean" then
            m:toggleTile(key,x,y,w,42)
            i=i+1;y=y+49
        else
            if key=="color_index" or key=="hidden_color_index" then colorControl(m,key,x,y,w)
            elseif Settings.choices[key] then m:choiceControl(key,x,y,w) else m:numberControl(key,x,y,w) end
            i=i+1;y=y+74
        end
    end
    assert(y<=550,"Nhóm vượt chiều cao: "..spec[2])
end
function Gold.selectGroup(m,page,index)
    local localGroups=m.goldGroups and m.goldGroups[page]
    if not localGroups or not localGroups[index] then return end
    m.goldSelected[page]=index
    for i,group in ipairs(localGroups)do
        group.ui:visibility(group.node,i==index,true)
        group.button.optionActive=i==index
    end
end

function Gold.settings(m)
    local page=m.page
    local specs=assert(groups[page])
    local ui,root=m.pageWidgets,m.content
    rail(m,page)
    m:panel(ui,root,"gold_panel",layout.middle,0,layout.middleWidth,layout.height,0)
    local common=m.refreshers
    local available={}
    m.goldGroups[page]=available
    for i,spec in ipairs(specs)do
        local button=m:pageButton(spec[1],10,230+(i-1)*56,layout.rail-20,48,function()Gold.selectGroup(m,page,i)end,{fontSize=18,justify=0,padX=16,dimWhenInactive=true})
        local node=canvas(m,root,0,0,1364,layout.height,2)
        m.content=node;m.buildGroup=i;m.refreshers={}
        title(m,spec[2],layout.middle+15,16,layout.middleWidth-30)
        groupControls(m,spec)
        m.buildGroup=nil;m.content=root
        available[i]={ui=ui,node=node,button=button,refresh=m.refreshers}
        m.refreshers=common
    end
    m:pageButton("Đặt lại nhóm",10,546,layout.rail-20,44,function()
        for _,key in ipairs(specs[m.goldSelected[page]][3])do Settings.assign(m.app.config.values,key,Settings.defaults[key])end
        m.message="Đã đặt lại nhóm "..specs[m.goldSelected[page]][1];m.messageAt=m.app.clock
    end,{fontSize=17})
    settingAction(m,true,layout.middle+15,541,layout.middleWidth-30)
    if page=="esp" then personPreview(m,layout.right,layout.rightWidth)
    elseif page=="aim" then aimPreview(m)
    elseif page=="items" then lootPreview(m)
    elseif page=="fps" then fpsPreview(m)
    else colorPreview(m)end
    common[#common+1]=function()
        local selected=available[m.goldSelected[page]]
        if selected then for _,refresh in ipairs(selected.refresh)do refresh()end end
    end
    Gold.selectGroup(m,page,1)
    return layout.height+4
end

function Gold.home(m)
    local ui=m.pageWidgets
    local left,center,middleW,right=354,368,532,914
    m:panel(ui,m.content,"gold_panel",0,0,left,layout.height,0)
    m.homeArt=picture(m,m.content,"gold_hero",6,6,left-12,416)
    m:text("HỒ SƠ",16,434,left-32,24,16,m.colors.gold)
    m:text("GOLD EDITION",14,458,left-28,52,38,m.colors.white)
    local meter=m:text("",16,572,left-32,24,16,m.colors.gold)
    local fps
    m.refreshers[#m.refreshers+1]=function()
        if m.lastFpsShown~=fps then fps=m.lastFpsShown;ui:setText(meter,fps and (fps.." FPS") or "")end
    end
    for i,entry in ipairs({{"aim","AIM"},{"hand_mode","Hiện tay"}})do
        local b=m:toggleTile(entry[1],12+(i-1)*166,518,161,40,entry[2]);b.homeToggle=true
    end
    m:panel(ui,m.content,"gold_panel",center,0,middleW,layout.height,0)
    title(m,"THIẾT LẬP NHANH",center+16,15,middleW-32)
    for i,entry in ipairs({{"ray","Đường kẻ"},{"box","Khung"},{"skeleton","Xương"},{"name","Tên"},{"health","Thanh máu"},{"distance","Khoảng cách"}})do
        m:toggleTile(entry[1],center+14+((i-1)%3)*170,70+math.floor((i-1)/3)*74,162,66,entry[2])
    end
    m:numberControl("draw_range",center+17,237,middleW-34)
    m:numberControl("font_size",center+17,324,middleW-34)
    m:numberControl("aim_radius",center+17,411,middleW-34)
    settingAction(m,true,center+14,541,247)
    settingAction(m,false,center+269,541,249)
    personPreview(m,right,1364-right)
    local master=m:toggleTile("esp",1252,8,100,39,"ESP");master.homeToggle=true
    return layout.height+4
end

local looks = {{"kim","Hắc Kim"},{"bang","Băng Ảnh"},{"xich","Xích Vệ"},{"bach","Bạch Dạ"}}
function Gold.wardrobe(m)
    local ui=m.pageWidgets
    rail(m,"skins")
    m:panel(ui,m.content,"gold_panel",layout.middle,0,layout.middleWidth,layout.height,0)
    title(m,"BỘ SƯU TẬP",layout.middle+15,16,layout.middleWidth-30)
    local stage,w,h=previewFrame(m,layout.right,layout.rightWidth)
    local heroes,buttons={},{}
    local caption=ui:text(stage,"",16,h-54,w-32,35,25,m.colors.white)
    ui:call(caption.Slot,"SetZOrder",5)
    local selection=1
    local function selectLook(index)
        selection=index
        for i,hero in ipairs(heroes)do
            showArt(m,hero,i==selection)
            buttons[i].optionActive=i==selection
        end
        ui:setText(caption,looks[index][2])
    end
    for i,look in ipairs(looks)do
        local x=layout.middle+14+(i-1)%2*245
        local y=68+math.floor((i-1)/2)*187
        local width=236
        local b=m:pageButton(look[2],x,y,width,174,function() selectLook(i) end,{fontSize=18,padX=7,captionY=139,captionH=27})
        picture(m,b.content,"gold_thumb_"..look[1],5,5,width-10,126,3)
        b.lookIndex=i;buttons[i]=b
        local pw=i==1 and math.min(w,h*.975) or math.min(w,h*.52)
        heroes[i]=picture(m,stage,"gold_"..look[1],(w-pw)/2,0,pw,h,2)
        heroes[i].wanted=i==1
    end
    m:text("Ảnh minh họa Gold Edition",layout.middle+16,454,layout.middleWidth-32,28,16,m.colors.soft)
    local top=628
    local function catalog(key)
        if key then m.skinTab=key;m.skinPage=1;m.variantPage=1 end
        if m.skinRefresher then m.skinRefresher(true)end
        m:setScroll(top)
    end
    m:pageButton("Bộ sưu tập",10,230,layout.rail-20,48,function()m:setScroll(0)end,{fontSize=18}).optionActive=true
    m:pageButton("Nhân vật",10,286,layout.rail-20,48,function()catalog("character")end,{fontSize=18})
    m:pageButton("Vũ khí",10,342,layout.rail-20,48,function()catalog("weapon")end,{fontSize=18})
    m:pageButton("Khôi phục skin",10,546,layout.rail-20,44,function()
        local _,message=m.app.skins:restore(m.app.snapshot,true,false);m.message=message
    end,{fontSize=17})
    m:pageButton("DANH MỤC TRONG GAME",layout.middle+15,541,layout.middleWidth-30,48,function()catalog()end,{fontSize=19}).optionActive=true
    selectLook(1)
    local root=m.content
    m.content=canvas(m,root,76,top,1212,1040,2)
    m.controlOriginX,m.controlOriginY=76,top
    local height=m:skinCatalog()
    m:pageButton("↑  BỘ SƯU TẬP",22,height-46,282,42,function()m:setScroll(0)end,{fontSize=17})
    m.content=root;m.controlOriginX,m.controlOriginY=nil,nil
    return top+height+12
end

return Gold
