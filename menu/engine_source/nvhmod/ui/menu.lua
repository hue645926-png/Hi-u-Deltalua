local Widgets=require("nvhmod.ui.widgets")
local Input=require("nvhmod.ui.input")
local Settings=require("nvhmod.settings")
local Menu={}
Menu.__index=Menu
local TABS={{"home","TRANG CHỦ"},{"esp","ESP"},{"aim","AIM"},{"items","VẬT PHẨM"},
    {"fps","FPS"},{"features","TÍNH NĂNG"},{"skins","MOD SKIN"}}

function Menu.new(app)
    local self=setmetatable({app=app,engine=app.engine,widgets=Widgets.new(app.engine),targets={},actions={},
        open=false,active=true,page="home",refreshers={},skinCategory="gun",skinPage=1,idText="",phase=0,art={},pageArt={},nav={},pages={}},Menu)
    local engine=self.engine
    self.colors={background=engine:color(.002,.001,.003,1),card=engine:color(.006,.002,.004,1),
        red=engine:color(.72,.003,.025,1),gold=engine:color(.85,.44,.09,1),white=engine:color(.96,.93,.92,1),
        muted=engine:color(.5,.44,.45,1),button=engine:color(.014,.002,.006,1)}
    return self
end

function Menu:artwork(widgets,parent,name,x,y,width,height,z)
    local image=widgets:make("Image");widgets:place(parent,image,x,y,width,height,z or 1)
    widgets:visibility(image,false)
    local entry={widgets=widgets,image=image,name=name}
    local list=widgets==self.widgets and self.art or self.pageArt;list[#list+1]=entry
    self.app.resources:texture(name);return entry
end
function Menu:panel(widgets,parent,name,x,y,width,height,z)
    local panel=widgets:make("CanvasPanel");widgets:place(parent,panel,x,y,width,height,z or 1);widgets:visibility(panel,true,true)
    local fallback=widgets:cutPanel(panel,0,0,width,height,14,self.colors.background,self.colors.gold,0)
    local art=self:artwork(widgets,panel,name,0,0,width,height,1);art.fallback=fallback
    return panel
end
function Menu:refreshArt()
    local updated=0;local deadline=os.clock()+.001
    local lists={self.art}
    for _,state in pairs(self.pages)do lists[#lists+1]=state.art end
    for _,list in ipairs(lists)do for _,entry in ipairs(list)do
        if not entry.applied and not entry.failed then
            local texture=self.app.resources:texture(entry.name)
            if texture then
                local ok,result=entry.widgets:call(entry.image,"SetBrushFromTextureDynamic",texture,false)
                if ok and result~=false then
                    if entry.sliced then
                        pcall(function()
                            local brush=entry.image.Brush;brush.DrawAs=1
                            local margin=self.engine:resolve("Margin")or self.engine:read(self.engine.environment,"FMargin")
                            brush.Margin=margin(12/210,12/78,12/210,12/78)
                            brush.ImageSize=self.engine:vector2(210,78);entry.image:SetBrush(brush)
                        end)
                    end
                    entry.applied=true;entry.widgets:visibility(entry.image,entry.wanted~=false,false);updated=updated+1
                    if entry.fallback then entry.widgets:visibility(entry.fallback,false)end
                else entry.failed="TEXTURE_BIND_FAILED: "..tostring(result)end
            end
            if updated>=4 or os.clock()>=deadline then return end
        end
    end end
end

function Menu:queue(callback)
    if #self.actions<24 then self.actions[#self.actions+1]=callback end
end
function Menu:beginBuild(kind)
    if self.buildCo then return end
    self.buildKind=kind;self.building=true
    self.buildCo=coroutine.create(function()
        if kind=="mount"then self:mountNow();self.mounted=true else self:buildPageNow()end
    end)
end
function Menu:buildStep()
    if not self.buildCo then return true end
    local began=os.clock();local deadline=began+.0015;local operations=0
    self.engine.buildYield=function()
        operations=operations+1
        if operations>=40 or os.clock()>=deadline then coroutine.yield()end
    end
    local ok,message=coroutine.resume(self.buildCo);self.engine.buildYield=nil
    self.maxBuildMs=math.max(self.maxBuildMs or 0,(os.clock()-began)*1000)
    if not ok then self.buildCo=nil;self.building=false;error(message,0)end
    if coroutine.status(self.buildCo)=="dead"then self.buildCo=nil;self.building=false;return true end
    return false
end

function Menu:button(widgets,parent,label,x,y,width,height,callback,page,scrolling)
    local button=widgets:make("Button")
    widgets:place(parent,button,x,y,width,height,5)
    widgets:call(button,"SetBackgroundColor",self.engine:color(0,0,0,0))
    widgets:call(button,"SetIsFocusable",false)
    widgets:call(button,"SetTouchMethod",2);widgets:call(button,"SetClickMethod",3)
    local style=self.engine:read(button,"WidgetStyle")
    if style then pcall(function()for _,name in ipairs({"Normal","Hovered","Pressed","Disabled"})do if style[name]then style[name].DrawAs=0 end end;button:SetStyle(style)end)end
    local content=widgets:make("CanvasPanel");widgets:visibility(content,true,true)
    local slot=self.engine:methodValue(button,"AddChild",content)
    widgets:call(slot,"SetHorizontalAlignment",0);widgets:call(slot,"SetVerticalAlignment",0)
    local margin=self.engine:resolve("Margin");if margin then widgets:call(slot,"SetPadding",margin(0,0,0,0))end
    -- One reusable texture per visible face; the old rewrite used ~35 Borders
    -- per button, inflating Slate paint work even when Lua itself was idle.
    local face=widgets:rect(content,0,0,width,height,self.colors.button,0)
    local normalArt=self:artwork(widgets,content,"cyber_nav",0,0,width,height,1);normalArt.fallback=face
    local activeArt=self:artwork(widgets,content,"cyber_selection",0,0,width,height,2);activeArt.wanted=false
    normalArt.sliced=true;activeArt.sliced=true
    local text=widgets:text(content,label,10,(height-29)/2,width-20,40,30,self.colors.white)
    widgets:call(text,"SetJustification",1)
    widgets:call(text,"SetAutoWrapText",false)
    widgets:call(text,"SetWrapTextAt",width-12)
    local entry={button=button,text=text,face=face,normalArt=normalArt,activeArt=activeArt,widgets=widgets,x=x,y=y,w=width,h=height,page=page,pageKey=scrolling and self.page or nil,scrolling=scrolling,rect={},callback=callback}
    self.targets[#self.targets+1]=entry
    widgets:bind(button,"OnClicked",function() if entry.fire then entry.fire() end end)
    widgets:bind(button,"OnHovered",function()entry.hover=true end)
    widgets:bind(button,"OnUnhovered",function()entry.hover=false end)
    return entry
end

function Menu:resetInput()
    if self.input then self.input.stop() end
    local engine=self.engine
    self.input=Input.new(engine.environment,{
        active=function()return self.active and self.app.viewport.ready and self.app.runtime and self.app.runtime.ready end,
        root=function()return self.app.root end,
        world=function()return self.app.snapshot and self.app.snapshot.world or engine:world() end,
        fallbackPoint=function(point,space)
            local x,y=engine:read(point,"X"),engine:read(point,"Y")
            if type(x)=="number" and type(y)=="number" then
                if space=="viewport_pixels" then local p=self.app.projection:pixelPoint(x,y);if p then return p.x,p.y end;return end
                return x,y
            end
        end,
        beginGesture=function(x,y)return self:beginGesture(x,y)end,
    })
    for _,entry in ipairs(self.targets) do
        entry.fire=self.input.add("NVHMOD_"..tostring(entry.text),entry.button,entry.rect,function()
            self:queue(entry.callback)
        end,function()
            if not self.active or entry.disabled then return false end
            if entry.pageKey and entry.pageKey~=self.page then return false end
            if not entry.page then return true end
            if self.building then return false end
            if not self.open then return false end
            if entry.scrolling then
                local center=entry.rect.y+entry.rect.h/2
                return center>=self.top+116*self.scale and center<=self.top+774*self.scale
            end
            return true
        end)
    end
end

function Menu:mount()self:beginBuild("mount")end
function Menu:mountNow()
    local ui=self.widgets
    self.frame=self:panel(ui,self.app.root,"cyber_shell",0,0,1280,850,90);self.surface=self.frame
    ui:hiddenForLayout(self.frame)
    self:artwork(ui,self.frame,"logo",22,28,58,58,4)
    self.title=ui:text(self.frame,"NVHMOD",88,28,137,36,28,self.colors.white)
    ui:text(self.frame,"V1.0",88,67,130,30,21,self.colors.white)
    ui:text(self.frame,"DELTA",20,124,190,32,26,self.colors.white)
    self.subtitle=ui:text(self.frame,"TRANG CHỦ",248,38,640,42,27,self.colors.white)
    ui:text(self.frame,"NVHMOD // V1",915,42,250,34,20,self.colors.gold)
    self.scan,self.scanSlot=ui:rect(self.frame,246,110,1004,1,self.engine:color(.4,.001,.008,.16),7)
    self.closeButton=self:button(ui,self.frame,"×",1192,39,50,42,function()self:setOpen(false)end,true)
    for index,tab in ipairs(TABS) do
        local entry=self:button(ui,self.frame,tab[2],14,172+(index-1)*88,202,72,function()
            self:switchPage(tab[1])
        end,true)
        entry.navKey=tab[1];ui:font(entry.text,31);self.nav[#self.nav+1]=entry
    end
    self.body=ui:make("CanvasPanel");ui:call(self.body,"SetClipping",1);ui:visibility(self.body,true,true)
    ui:place(self.frame,self.body,246,116,1006,658,2)
    self.scrollTrack,self.scrollTrackSlot=ui:rect(self.frame,1238,116,10,658,self.colors.button,8)
    self.scrollThumb,self.scrollThumbSlot=ui:rect(self.frame,1238,116,10,80,self.colors.red,9)
    self.footer=ui:text(self.frame,"Sẵn sàng",246,780,1000,28,18,self.colors.muted)
    ui:text(self.frame,"PHIÊN BẢN HIỆN TẠI: 1.0",20,816,680,32,27,self.colors.white)
    ui:text(self.frame,"KÊNH CHÍNH THỨC: NVHMOD",865,816,380,32,24,self.colors.white)
    self.launcher=ui:cutPanel(self.app.root,0,0,524,76,18,self.colors.background,self.colors.gold,100)
    ui:rect(self.launcher,4,4,516,2,self.colors.red,2)
    self.launchButton=self:button(ui,self.launcher,"",0,0,524,76,function()self:setOpen(not self.open)end,false)
    ui:visibility(self.launchButton.face,false)
    self.launchButton.normalArt.wanted=false;self.launchButton.activeArt.wanted=false
    self.logoPlaceholder=ui:text(self.launcher,"NVH",14,23,56,35,20,self.colors.gold)
    self.launchLogo=self:artwork(ui,self.launcher,"logo",14,14,48,48,8);self.launchLogo.fallback=self.logoPlaceholder
    self.counts=ui:text(self.launcher,"NGƯỜI: 0       BOT: 0",80,22,426,38,25,self.colors.white)
    self.counts.Slot:SetZOrder(8)
    ui:hiddenForLayout(self.launcher)
    for _,tab in ipairs(TABS)do self.page=tab[1];self:buildPageNow()end
    self:switchPage("home");self:resetInput()
    self.prepared=true

end

function Menu:setOpen(value)
    self.open=value==true and self.ready==true
    self.widgets:visibility(self.frame,self.open,true)
end

function Menu:text(value,x,y,width,height,size,color)
    local scale=1
    return self.pageWidgets:text(self.content,value,x*scale,y*scale,width*scale,height*scale,(size or 23)*scale,color or self.colors.white)
end

function Menu:pageButton(label,x,y,width,height,callback)
    -- x/y trong Canvas nội dung; hit rect được cập nhật cùng scroll offset.
    local scale=1
    return self:button(self.pageWidgets,self.content,label,x*scale,y*scale,width*scale,height*scale,callback,true,true)
end

function Menu:control(key,x,y,width)
    local settings=self.app.config.values
    local ui=self.pageWidgets
    local boolean=type(settings[key])=="boolean"
    local label=self:text(Settings.labels[key] or key,x,y+(boolean and 12 or 0),boolean and width-112 or width,32,27)
    ui:call(label,"SetAutoWrapText",false);ui:call(label,"SetWrapTextAt",width)
    local function display()
        local value=settings[key]
        if type(value)=="boolean" then return value and "BẬT" or "TẮT" end
        if type(value)=="number" then return string.format("%.2f",value):gsub("0+$",""):gsub("%.$","") end
        return Settings.choiceLabels[value] or tostring(value)
    end
    if type(settings[key])=="boolean" then
        local control=self:pageButton(display(),x+width-100,y+6,100,42,function()
            Settings.assign(settings,key,not settings[key])
        end)
        self.refreshers[#self.refreshers+1]=function()ui:setText(control.text,display());control.optionActive=settings[key]end
    elseif Settings.choices[key] then
        local control=self:pageButton(display(),x,y+33,width,40,function()
            local choices=Settings.choices[key]
            local nextIndex=1
            for index,value in ipairs(choices) do if value==settings[key] then nextIndex=index%#choices+1 end end
            Settings.assign(settings,key,choices[nextIndex])
        end)
        self.refreshers[#self.refreshers+1]=function()ui:setText(control.text,display())end
    else
        local bounds=Settings.limits[key]
        self:pageButton("−",x,y+33,52,40,function()Settings.assign(settings,key,settings[key]-bounds[3])end)
        local valueText=self:text(display(),x+60,y+38,width-120,32,27,self.colors.gold)
        ui:call(valueText,"SetJustification",1)
        self:pageButton("+",x+width-52,y+33,52,40,function()Settings.assign(settings,key,settings[key]+bounds[3])end)
        self.refreshers[#self.refreshers+1]=function()ui:setText(valueText,display())end
    end
end

function Menu:sections(specifications)
    local columns={8,8}
    local fullWidth=#specifications==1
    for _,section in ipairs(specifications) do
        local column=fullWidth and 1 or (columns[1]<=columns[2] and 1 or 2)
        local x=column==1 and 4 or 508
        local width=fullWidth and 994 or 490
        local y=columns[column]
        local height=62;for _,key in ipairs(section[2])do height=height+(type(self.app.config.values[key])=="boolean"and 60 or 86)end
        self:panel(self.pageWidgets,self.content,"cyber_card",x,y,width,height,0)
        self.pageWidgets:cutPanel(self.content,x+7,y+8,width-14,43,9,self.colors.red,nil,2)
        self:text(section[1]:upper(),x+22,y+15,width-44,36,28)
        local row=y+61
        for _,key in ipairs(section[2])do self:control(key,x+20,row,width-40);row=row+(type(self.app.config.values[key])=="boolean"and 60 or 86)end
        columns[column]=y+height+14
    end
    return math.max(columns[1],columns[2])
end

function Menu:home()
    self:panel(self.pageWidgets,self.content,"cyber_overview",4,4,994,184,0)
    self:text("TỔNG QUAN TRANG CHỦ",22,18,550,40,31)
    self:text("NVHMOD V1.0 / NVHMOD",570,22,410,34,25)
    local cards={}
    for index,label in ipairs({"ESP","AIM","VẬT PHẨM","FPS"})do
        local x=17+(index-1)*244
        self:panel(self.pageWidgets,self.content,"cyber_stat",x,67,234,101,1)
        self:text(label,x+16,77,206,35,29)
        cards[index]=self:text("",x+16,113,206,42,27)
    end
    self:artwork(self.pageWidgets,self.content,"cyber_core",14,214,468,392,1)
    self:text("NVHMOD",32,224,420,42,32)
    self:text("GIAO DIỆN ĐIỀU KHIỂN // V1",32,568,430,31,22)
    self:panel(self.pageWidgets,self.content,"cyber_actions_panel",510,214,488,392,0)
    self:text("THAO TÁC NHANH",536,236,432,40,31)
    local function route(page)self:switchPage(page)end
    self:pageButton("CÀI ĐẶT VẼ",532,287,444,52,function()route("esp")end)
    self:pageButton("CÀI ĐẶT VẬT PHẨM",532,349,444,52,function()route("items")end)
    self:pageButton("QUẢN LÝ CẤU HÌNH",532,411,444,52,function()route("features")end)
    local hand=self:pageButton("",532,473,444,52,function()
        Settings.assign(self.app.config.values,"hand_mode",not self.app.config.values.hand_mode)
    end)
    self:pageButton("ẨN CỬA SỔ NỔI",532,535,444,52,function()self:setOpen(false)end)
    self:pageButton("LƯU CẤU HÌNH",14,620,310,38,function()
        local ok,message=self.app.config:save();self.message=ok and "Đã lưu cấu hình"or message
    end)
    self:pageButton("TẢI CẤU HÌNH",348,620,310,38,function()
        local ok,message=self.app.config:load();self.message=ok and "Đã tải cấu hình"or message
    end)
    self:pageButton("KHÔI PHỤC SKIN",682,620,310,38,function()
        local _,message=self.app.skins:restore(self.app.snapshot,true,false);self.message=message
    end)
    self.refreshers[#self.refreshers+1]=function()
        local settings=self.app.config.values;local enabled=0
        for _,key in ipairs({"ray","box","health","skeleton","name","distance","team","weapon","helmet","armor","backpack","operator","corpse","radar"})do
            if settings[key]then enabled=enabled+1 end
        end
        self.pageWidgets:setText(cards[1],settings.esp and(enabled.." MỤC ĐÃ BẬT")or "ĐÃ TẮT")
        self.pageWidgets:setText(cards[2],(settings.aim_fire or settings.aim_ads or settings.homing)and "ĐÃ BẬT"or "ĐÃ TẮT")
        self.pageWidgets:setText(cards[3],settings.loot and "ĐÃ BẬT"or "ĐÃ TẮT")
        self.pageWidgets:setText(cards[4],settings.fps.." FPS")
        self.pageWidgets:setText(hand.text,"CHẾ ĐỘ HIỆN TAY: "..(settings.hand_mode and "BẬT"or "TẮT"))
    end
    return 674
end

function Menu:pasteId()
    local clipboard=self.engine:resolve("ULuaExtension") or self.engine:resolve("LuaExtension")
    local text=self.engine:staticValue(clipboard,"GetFromClipboard")
    if type(text)~="string"then text=self.engine:text(text)end
    if type(text)=="string" then
        text=text:match("^%s*(.-)%s*$")
        if text:match("^%d+$") and #text<=19 then self.idText=text;return end
    end
    self.message="Clipboard chưa có ID hợp lệ"
end

function Menu:skinsPage()
    local ui=self.pageWidgets;local rows={};local categoryButtons={};local patternButtons={}
    for i,entry in ipairs({{"gun","SKIN SÚNG"},{"knife","SKIN DAO"},{"character","NHÂN VẬT"}})do
        categoryButtons[i]=self:pageButton(entry[2],8+(i-1)*332,8,320,54,function()
            self.skinCategory=entry[1];self.skinPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)
        end)
        categoryButtons[i].category=entry[1]
    end
    self:panel(ui,self.content,"cyber_card",4,78,626,586,0)
    self:panel(ui,self.content,"cyber_card",644,78,354,586,0)
    self:text("DANH MỤC SKIN",22,94,590,38,29)
    local contextText=self:text("Đang chờ nhân vật/vũ khí",22,134,590,36,23,self.colors.gold)
    for i=1,6 do
        local row={}
        row.button=self:pageButton("CHỌN SKIN",22,186+(i-1)*62,590,42,function()
            if not row.record then return end
            local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,row.record.id)
            self.message=result;if ok then self.skinRefreshKey=nil;self.skinRefresher(true)end
        end)
        row.id=self:text("",34,228+(i-1)*62,566,20,17,self.colors.muted)
        rows[i]=row
    end
    self:pageButton("TRANG TRƯỚC",22,588,172,44,function()
        self.skinPage=math.max(1,self.skinPage-1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end)
    local pager=self:text("1 / 1",210,600,206,32,25,self.colors.gold)
    self:pageButton("TRANG SAU",440,588,172,44,function()
        self.skinPage=math.min(self.skinPages or 1,self.skinPage+1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end)
    self:text("ĐIỀU KHIỂN",662,94,318,38,29)
    local idLabel=self:text("ID nhập: ",662,143,318,64,23,self.colors.gold)
    self.refreshers[#self.refreshers+1]=function()ui:setText(idLabel,"ID nhập: "..self.idText)end
    self:pageButton("DÁN ID",662,215,148,44,function()self:pasteId()end)
    self:pageButton("ÁP DỤNG ID",824,215,156,44,function()
        local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,self.idText)
        self.message=result;if ok then self.skinRefreshKey=nil;self.skinRefresher(true)end
    end)
    self:pageButton("KHÔI PHỤC",662,275,318,44,function()
        local _,result=self.app.skins:restore(self.app.snapshot,false,false,self.skinCategory)
        self.message=result;self.skinRefreshKey=nil;self.skinRefresher(true)
    end)
    self:pageButton("KHÔI PHỤC TẤT CẢ",662,329,318,44,function()
        local _,result=self.app.skins:restore(self.app.snapshot,true,false)
        self.message=result;self.skinRefreshKey=nil;self.skinRefresher(true)
    end)
    for i,key in ipairs({"1","2","3","4","5","6","7","8","9","XÓA","0","⌫"})do
        self:pageButton(key,662+((i-1)%3)*108,392+math.floor((i-1)/3)*44,102,38,function()
            if key=="XÓA"then self.idText=""elseif key=="⌫"then self.idText=self.idText:sub(1,-2)
            elseif #self.idText<19 then self.idText=self.idText..key end
        end)
    end
    self:control("skin_auto_apply",662,578,318)
    patternButtons[#patternButtons+1]=self:pageButton("MẪU MÀU TIẾP",12,690,470,48,function()
        if self.skinCategory~="character"then self:nextVariant("color")end
    end)
    patternButtons[#patternButtons+1]=self:pageButton("MẪU GẠCH TIẾP",510,690,478,48,function()
        if self.skinCategory~="character"then self:nextVariant("mystical")end
    end)
    for i,entry in ipairs({{"SEED −","seed",-1},{"SEED +","seed",1},{"ĐỘ MÒN −","wear",-.1},{"ĐỘ MÒN +","wear",.1}})do
        patternButtons[#patternButtons+1]=self:pageButton(entry[1],12+(i-1)*248,754,232,44,function()
            if self.skinCategory~="character"then self:adjustSkin(entry[2],entry[3])end
        end)
    end
    self.skinRefresher=function(force)
        local snapshot=self.app.skins:menuContext(self.app.snapshot);local category=self.skinCategory
        local owner=snapshot and(category=="character"and snapshot.heroId or snapshot.weaponId)
        local key=category..":"..tostring(owner)..":"..self.app.catalog.revision..":"..self.app.config.revision..":"..self.skinPage
        if not force and self.skinRefreshKey==key then return end
        self.skinRefreshKey=key
        local list,message
        if owner then list,message=self.app.catalog:forOwner(category,owner)end
        list=list or{};self.skinOwner=owner
        self.skinPages=math.max(1,math.ceil(#list/6));self.skinPage=math.max(1,math.min(self.skinPages,self.skinPage))
        ui:setText(contextText,message or("ID hiện tại: "..tostring(owner or "Đang chờ").." • "..#list.." skin"))
        ui:setText(pager,self.skinPage.." / "..self.skinPages)
        local saved=owner and self.app.config.skins[category][tostring(owner)]
        for _,button in ipairs(categoryButtons)do button.optionActive=button.category==category end
        for _,button in ipairs(patternButtons)do
            button.disabled=category=="character";ui:call(button.button,"SetIsEnabled",not button.disabled)
        end
        for i,row in ipairs(rows)do
            local record=list[(self.skinPage-1)*6+i];row.record=record
            row.button.disabled=record==nil
            ui:call(row.button.button,"SetIsEnabled",record~=nil)
            row.button.optionActive=record~=nil and saved~=nil and saved.id==record.id
            ui:setText(row.button.text,record and((row.button.optionActive and "ĐÃ CHỌN | "or "CHỌN | ")..record.name)or "—")
            ui:setText(row.id,record and("ID "..record.id)or "")
        end
        ui:flushFits(32)
    end
    self.skinRefresher(true)
    return 818
end

function Menu:adjustSkin(field,delta)
    local snapshot=self.app.snapshot
    local owner=snapshot and snapshot.weaponId
    local selected=owner and self.app.config.skins[self.skinCategory][tostring(owner)]
    if not selected then self.message="Chọn skin trước khi sửa tham số";return end
    local parameters={color=selected.color,mystical=selected.mystical,seed=selected.seed,wear=selected.wear}
    parameters[field]=(parameters[field] or 0)+delta
    local _,message=self.app.skins:select(snapshot,self.skinCategory,selected.id,parameters)
    self.message=message
end

function Menu:nextVariant(kind)
    local snapshot=self.app.snapshot
    local owner=snapshot and snapshot.weaponId
    local selected=owner and self.app.config.skins[self.skinCategory][tostring(owner)]
    if not selected then self.message="Chọn skin trước khi chọn mẫu";return end
    local list=self.app.catalog:variants(kind,selected.id) or {}
    if #list==0 then self.message="Chưa có danh mục mẫu của skin này";return end
    local nextIndex=1
    for index,entry in ipairs(list) do if entry.id==selected[kind] then nextIndex=index%#list+1 end end
    local parameters={color=0,mystical=0,seed=selected.seed,wear=selected.wear}
    parameters[kind]=list[nextIndex].id
    local _,message=self.app.skins:select(snapshot,self.skinCategory,selected.id,parameters)
    self.message=message
end

function Menu:buildPage()
    self.pendingRebuild=false
    self:switchPage(self.page)
end
function Menu:switchPage(key)
    local previous=self.pages[self.visiblePage or self.page]
    if previous then previous.scrollOffset=self.scrollOffset or 0 end
    for name,state in pairs(self.pages)do
        if name~=key then
            if self.ready then state.widgets:visibility(state.content,false)else state.widgets:hiddenForLayout(state.content)end
        end
    end
    self.page=key;self.visiblePage=key
    local state=self.pages[key];if not state then return end
    self.pageWidgets,self.content,self.contentSlot=state.widgets,state.content,state.slot
    self.refreshers,self.pageArt=state.refreshers,state.art
    self.contentHeight,self.scrollMax=state.height,state.max
    self.scrollOffset=state.scrollOffset or 0;self.pendingScroll=self.scrollOffset;self.scrollApplied=nil
    if self.ready then state.widgets:visibility(state.content,true,true)
    else state.widgets:hiddenForLayout(state.content)end
    self.widgets:setText(self.subtitle,({home="TRANG CHỦ",esp="HIỂN THỊ ESP",aim="HỖ TRỢ NGẮM",items="VẬT PHẨM",fps="HÌNH ẢNH",features="TÍNH NĂNG",skins="MOD SKIN"})[key])
    if state.refreshSkin then state.refreshSkin(true)end
    for _,refresh in ipairs(state.refreshers)do refresh()end
end
function Menu:buildPageNow()
    self.pendingRebuild=false
    if self.pages[self.page]then self:switchPage(self.page);return end
    self.refreshers={};self.pageArt={};self.pageWidgets=Widgets.new(self.engine);self.buildingPageWidgets=self.pageWidgets
    self.content=self.pageWidgets:make("CanvasPanel")
    self.contentSlot=self.pageWidgets:place(self.body,self.content,0,0,1006,1,1)
    self.pageWidgets:hiddenForLayout(self.content)
    local height
    if self.page=="home"then height=self:home()
    elseif self.page=="skins"then height=self:skinsPage()
    else height=self:sections(Settings.sections[self.page]or{})end
    self.contentHeight=height or 650
    self.pageWidgets:call(self.contentSlot,"SetSize",self.engine:vector2(1006,self.contentHeight))
    self.pages[self.page]={widgets=self.pageWidgets,content=self.content,slot=self.contentSlot,
        height=self.contentHeight,max=math.max(0,self.contentHeight-658),scrollOffset=0,
        refreshers=self.refreshers,art=self.pageArt,refreshSkin=self.page=="skins"and self.skinRefresher or nil}
    self.buildingPageWidgets=nil
end
function Menu:preflight()
    self:refreshArt();self.widgets:flushFits(32)
    assert(not self.widgets.textError,self.widgets.textError)
    local complete=next(self.widgets.fitRequests)==nil
    for _,state in pairs(self.pages)do
        state.widgets:flushFits(24)
        assert(not state.widgets.textError,state.widgets.textError)
        if next(state.widgets.fitRequests)then complete=false end
        for _,entry in ipairs(state.art)do if not entry.applied and not entry.failed and not self.app.resources.errors[entry.name]then complete=false end end
    end
    for _,entry in ipairs(self.art)do if not entry.applied and not entry.failed and not self.app.resources.errors[entry.name]then complete=false end end
    if not complete then return false end
    self.ready=true
    self.app.widgets:visibility(self.app.root,true,true)
    self.widgets:visibility(self.launcher,true,true)
    self:switchPage(self.page)
    return true
end

function Menu:setScroll(value)
    self.pendingScroll=math.max(0,math.min(self.scrollMax or 0,tonumber(value)or 0))
end
function Menu:applyScroll()
    local value=self.pendingScroll or self.scrollOffset or 0;self.pendingScroll=nil;self.scrollOffset=value
    if self.scrollApplied~=value or self.scrollAppliedMax~=self.scrollMax then
        self.scrollApplied=value;self.scrollAppliedMax=self.scrollMax
        self.pageWidgets:call(self.contentSlot,"SetPosition",self.engine:vector2(0,-value))
        local max=self.scrollMax or 0;local height=math.max(48,658*658/math.max(658,self.contentHeight or 658))
        local offset=max>0 and value/max*(658-height)or 0
        self.thumbHeight=height
        self.widgets:call(self.scrollThumbSlot,"SetPosition",self.engine:vector2(1238,116+offset))
        self.widgets:call(self.scrollThumbSlot,"SetSize",self.engine:vector2(10,height))
        self.widgets:visibility(self.scrollTrack,max>0,false);self.widgets:visibility(self.scrollThumb,max>0,false)
    end
end
function Menu:beginGesture(x,y)
    if not self.open or self.building or not self.scale or(self.scrollMax or 0)<=0 then return end
    local left=self.left+246*self.scale;local top=self.top+116*self.scale
    local width,height=1006*self.scale,658*self.scale
    if x<left or x>left+width+8*self.scale or y<top or y>top+height then return end
    local start=self.pendingScroll or self.scrollOffset or 0
    if x>=self.left+1216*self.scale then
        local thumb=(self.thumbHeight or 48)*self.scale
        return{immediate=true,update=function(_,py)
            self:setScroll((py-top-thumb/2)/math.max(1,height-thumb)*self.scrollMax)
        end}
    end
    return{update=function(_,py)self:setScroll(start+(y-py)/self.scale)end}
end

function Menu:resize()
    local projection=self.app.projection
    self.scale=math.min(projection.width*.42/1280,projection.height*.68/850)
    self.left=projection.originX+(projection.width-1280*self.scale)/2
    self.top=projection.originY+(projection.height-850*self.scale)/2
    if self.layoutScale==self.scale and self.layoutLeft==self.left and self.layoutTop==self.top then return end
    self.layoutScale,self.layoutLeft,self.layoutTop=self.scale,self.left,self.top
    self.widgets:call(self.frame,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.frame,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.frame.Slot,"SetPosition",self.engine:vector2(self.left,self.top))
    self.launchLeft=projection.originX+(projection.width-524*self.scale)/2;self.launchTop=projection.originY+8
    self.widgets:call(self.launcher,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.launcher,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.launcher.Slot,"SetPosition",self.engine:vector2(self.launchLeft,self.launchTop))
end

function Menu:tick(delta)
    if not self.active then return end
    if self.buildCo then if not self:buildStep()then return end end
    if not self.ready and not self:preflight()then return end
    local pending=self.actions;self.actions={}
    for index=1,math.min(4,#pending) do
        local ok,message=pcall(pending[index])
        if not ok then self.message=tostring(message);self.app.lastError=tostring(message) end
    end
    if #pending>0 and self.message then self.messageAt=self.app.clock end
    if self.messageAt and self.app.clock-self.messageAt>5 then self.message=nil;self.messageAt=nil end
    if #pending>4 then for index=5,#pending do self.actions[#self.actions+1]=pending[index] end end
    local owner
    if self.app.snapshot then if self.skinCategory=="character" then owner=self.app.snapshot.heroId else owner=self.app.snapshot.weaponId end end
    if self.open and self.page=="skins"then self.skinRefresher()end
    if self.pendingRebuild then self:buildPage()end
    self:resize()
    self:applyScroll();local scroll=self.scrollOffset or 0
    for _,entry in ipairs(self.targets) do
        if entry==self.launchButton then
            entry.rect.x=self.launchLeft;entry.rect.y=self.launchTop
        elseif entry.scrolling then
            entry.rect.x=self.left+(246+entry.x)*self.scale
            entry.rect.y=self.top+(116+entry.y-scroll)*self.scale
        else
            entry.rect.x=self.left+entry.x*self.scale
            entry.rect.y=self.top+entry.y*self.scale
        end
        entry.rect.w=entry.w*self.scale;entry.rect.h=entry.h*self.scale
    end
    if self.input then self.input.tick(delta) end
    self.phase=(self.phase+delta*.35)%1
    for _,entry in ipairs(self.targets)do
        if entry~=self.launchButton then
            local active=entry.navKey==self.page or entry.hover or entry.optionActive
            if entry.lit~=active then entry.widgets:tintPanel(entry.face,active and self.colors.red or self.colors.button);entry.lit=active end
            entry.normalArt.wanted=not active or not entry.activeArt.applied;entry.activeArt.wanted=active==true
            entry.widgets:visibility(entry.normalArt.image,entry.normalArt.applied and entry.normalArt.wanted,false)
            entry.widgets:visibility(entry.activeArt.image,entry.activeArt.applied and entry.activeArt.wanted,false)
        end
    end
    if self.open then
        self.widgets:call(self.scanSlot,"SetPosition",self.engine:vector2(246,110+650*self.phase))
        for _,refresh in ipairs(self.refreshers) do refresh() end
    end
    self.widgets:setText(self.counts,"NGƯỜI: "..self.app.esp.humans.."       BOT: "..self.app.esp.bots)
    local status="SẴN SÀNG // NVHMOD V1"
    if self.page=="skins"then status=self.app.skins.status
    elseif self.page=="fps"then status=self.app.camera.status
    elseif not self.app.snapshot and self.page~="home"then status=self.app.contextError or "Đang chờ nhân vật"
    elseif self.page=="esp"then status=self.app.esp.status
    elseif self.page=="items"then status=self.app.items.status
    elseif self.page=="aim"then status=self.app.config.values.homing and self.app.aim.homingStatus or self.app.aim.status
    elseif self.page=="features"then status=self.app.weapons.status.." | "..self.app.characters.status end
    self.widgets:setText(self.footer,self.message or status)
    self:refreshArt()
    self.widgets:flushFits(8);if self.pageWidgets then self.pageWidgets:flushFits(10)end
    if self.launchLogo.applied then self.logo=self.launchLogo.image end
end

function Menu:stop()
    self.active=false;self.buildCo=nil;self.engine.buildYield=nil
    if self.input then self.input.stop() end
    if self.buildingPageWidgets then self.buildingPageWidgets:destroy();self.buildingPageWidgets=nil end
    for _,state in pairs(self.pages)do state.widgets:destroy()end
    self.pages={}
    self.widgets:destroy();self.actions={};self.targets={}
end
return Menu
