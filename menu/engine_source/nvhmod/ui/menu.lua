local Widgets=require("nvhmod.ui.widgets")
local Input=require("nvhmod.ui.input")
local Gold=require("nvhmod.ui.gold")
local Rarity=require("nvhmod.ui.rarity")
local Settings=require("nvhmod.settings")
local Menu={}
Menu.__index=Menu
local TABS={{"home","TRANG CHỦ"},{"esp","ESP"},{"aim","AIM"},{"items","VẬT PHẨM"},
    {"fps","FPS"},{"features","TÍNH NĂNG"},{"skins","MOD SKIN"}}
local FRAME_WIDTH,FRAME_HEIGHT=1400,748
local BODY_LEFT,BODY_TOP,BODY_WIDTH,BODY_HEIGHT=16,82,1368,616
local SCROLL_X,SCROLL_W=1387,5

function Menu.new(app)
    local self=setmetatable({app=app,engine=app.engine,widgets=Widgets.new(app.engine),targets={},sliders={},actions={},
        open=false,active=true,page="home",refreshers={},skinTab="weapon",skinTier="normal",skinCategory="gun",
        skinPage=1,variantPage=1,idText="",phase=0,fpsAccum=0,fpsFrames=0,fpsDisplay=60,stars={},
        art={},pageArt={},nav={},pages={},goldSelected={},goldGroups={},bodyLeft=BODY_LEFT,bodyTop=BODY_TOP,bodyWidth=BODY_WIDTH,
        bodyHeight=BODY_HEIGHT,frameWidth=FRAME_WIDTH,frameHeight=FRAME_HEIGHT,scrollTrackX=SCROLL_X},Menu)
    local engine=self.engine
    self.colors={
        background=engine:color(.042,.046,.053,.98),
        card=engine:color(.075,.080,.086,.99),
        headerBar=engine:color(.10,.105,.11,.99),
        red=engine:color(1,.61,.075,1),
        redDim=engine:color(.37,.26,.13,.90),
        gold=engine:color(1,.72,.19,1),
        fpsRed=engine:color(.97,.42,.42,1),
        white=engine:color(.97,.96,.93,1),
        soft=engine:color(.82,.81,.77,1),
        muted=engine:color(.63,.62,.58,1),
        button=engine:color(.12,.125,.13,.99),
        track=engine:color(.16,.17,.18,1),
        divider=engine:color(.64,.56,.40,.65),
        rarity={
            loot_white=engine:color(.86,.86,.90,1),
            loot_green=engine:color(.18,.86,.42,1),
            loot_blue=engine:color(.24,.56,.98,1),
            loot_purple=engine:color(.68,.42,.98,1),
            loot_gold=engine:color(.98,.74,.20,1),
            loot_red=engine:color(.96,.24,.30,1),
        },
    }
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
    local fallback=widgets:rect(panel,1,1,width-2,height-2,self.colors.card,0)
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
                            brush.Margin=margin(12/212,12/78,12/212,12/78)
                            brush.ImageSize=self.engine:vector2(212,78);entry.image:SetBrush(brush)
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

function Menu:button(widgets,parent,label,x,y,width,height,callback,page,scrolling,opts)
    opts=opts or {}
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
    local face=widgets:rect(content,0,0,width,height,opts.transparent and self.engine:color(0,0,0,0) or self.colors.button,0)
    local normalArt,activeArt
    if not opts.transparent then
        normalArt=self:artwork(widgets,content,"gold_button",0,0,width,height,1)
        activeArt=self:artwork(widgets,content,opts.circleCheck and "gold_checked" or "gold_selected",0,0,width,height,2)
        normalArt.sliced=true;activeArt.sliced=true;activeArt.wanted=false
    else
        widgets:visibility(face,false)
    end
    local checkOnArt,checkOffArt,underlineBar,accentBar
    if opts.circleCheck then
        local cSize=26;local cy=math.floor((height-cSize)/2)
        checkOnArt=self:artwork(widgets,content,"gold_check_on",6,cy,cSize,cSize,3);checkOnArt.wanted=false
        checkOffArt=self:artwork(widgets,content,"gold_check_off",6,cy,cSize,cSize,3);checkOffArt.wanted=true
    elseif opts.underline then
        underlineBar=widgets:rect(content,10,height-4,math.max(20,width-20),3,self.colors.red,4)
        widgets:visibility(underlineBar,false)
    elseif opts.accentBar then
        local barH=math.max(14,height-18)
        accentBar=widgets:rect(content,7,math.floor((height-barH)/2),4,barH,opts.idleAccent or self.colors.redDim,3)
    end
    local fontSize=opts.fontSize or 20
    local padL=opts.circleCheck and 42 or (opts.padX or (opts.accentBar and 16 or 10))
    local padR=opts.padX or 10
    local textH=opts.captionH or math.min(height-4,math.floor(fontSize*1.36))
    local textY=opts.captionY or math.floor((height-textH)/2)
    local initialColor=opts.dimWhenInactive and self.colors.soft or self.colors.white
    local text=widgets:text(content,label,padL,textY,math.max(12,width-padL-padR),textH,fontSize,initialColor)
    widgets:call(text,"SetJustification",opts.circleCheck and 0 or (opts.justify or 1))
    widgets:call(text,"SetAutoWrapText",false)
    widgets:call(text,"SetWrapTextAt",math.max(12,width-padL-padR))
    local entry={
        button=button,content=content,text=text,face=face,normalArt=normalArt,activeArt=activeArt,accentBar=accentBar,
        checkOnArt=checkOnArt,checkOffArt=checkOffArt,underlineBar=underlineBar,transparent=opts.transparent==true,
        circleCheck=opts.circleCheck==true,
        activeAccent=opts.activeAccent or self.colors.gold,idleAccent=opts.idleAccent or self.colors.redDim,
        dimWhenInactive=opts.dimWhenInactive==true,optionKey=opts.optionKey,toggle=opts.toggle==true,
        choice=opts.choice==true,choiceValue=opts.choiceValue,
        widgets=widgets,x=x+(scrolling and self.controlOriginX or 0),y=y+(scrolling and self.controlOriginY or 0),w=width,h=height,page=page,pageKey=scrolling and self.page or nil,groupKey=scrolling and self.buildGroup or nil,
        scrolling=scrolling,rect={},callback=callback
    }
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
            self:queue(function()
                if not entry.disabled and (not entry.pageKey or entry.pageKey==self.page)
                    and (not entry.groupKey or self.goldSelected[self.page]==entry.groupKey) then entry.callback()end
            end)
        end,function()
            if not self.active or entry.disabled then return false end
            if entry.pageKey and entry.pageKey~=self.page then return false end
            if entry.groupKey and self.goldSelected[self.page]~=entry.groupKey then return false end
            if not entry.page then return true end
            if self.building then return false end
            if not self.open then return false end
            if entry.scrolling then
                local center=entry.rect.y+entry.rect.h/2
                return center>=self.top+BODY_TOP*self.scale and center<=self.top+(BODY_TOP+BODY_HEIGHT)*self.scale
            end
            return true
        end)
    end
end

function Menu:brand()
    local b=self.engine:read(self.engine.environment,"NVHMOD_BRAND")
    if self.brandValue and self.brandRaw==b then return self.brandValue end
    self.brandRaw=b
    if type(b)=="string" then
        b=b:match("^%s*(.-)%s*$") or ""
        if b~="" then self.brandValue=b;return b end
    end
    self.brandValue="NVHMOD";return self.brandValue
end
function Menu:shortBrand()
    local b=self:brand()
    if b=="NVHMOD" then return "NVH" end
    local up=b:upper()
    if utf8 and utf8.len and utf8.offset then
        local n=utf8.len(up)
        if n and n>4 then local stop=utf8.offset(up,5);if stop and stop>1 then return up:sub(1,stop-1) end end
        return up
    end
    return up:sub(1,4)
end
function Menu:versionTag()
    local bid=self.app and self.app.runtime and self.app.runtime.custom_build_id or ""
    if self.versionId==bid then return self.versionValue end
    self.versionId=bid
    local maj,min=tostring(bid):match("_V(%d+)_(%d+)")
    local single=tostring(bid):match("_V(%d+)")
    self.versionValue=maj and ("V"..maj.."."..min) or (single and "V"..single or "V20.16")
    return self.versionValue
end
function Menu:mount()self:beginBuild("mount")end
function Menu:mountNow()
    local ui=self.widgets
    local brand=self:brand()
    local verTag=self:versionTag()
    self.frame=self:panel(ui,self.app.root,"gold_shell",0,0,FRAME_WIDTH,FRAME_HEIGHT,90);self.surface=self.frame
    ui:hiddenForLayout(self.frame)
    self:artwork(ui,self.frame,"gold_mark",22,18,48,37,4)
    self.title=ui:text(self.frame,brand,78,16,172,45,31,self.colors.white)
    self.versionChip=ui:text(self.frame,verTag,245,21,69,32,18,self.colors.gold)
    ui:call(self.versionChip,"SetJustification",1)
    ui:rect(self.frame,318,18,1,38,self.colors.divider,3)
    local x=330
    local widths={162,80,81,155,81,171,155}
    for i,tab in ipairs(TABS)do
        local key=tab[1]
        local entry=self:button(ui,self.frame,tab[2],x,9,widths[i],58,function()self:switchPage(key)end,true,false,
            {fontSize=19,transparent=true,underline=true,dimWhenInactive=true,padX=4})
        entry.navKey=key;self.nav[#self.nav+1]=entry
        x=x+widths[i]+8
    end
    self.closeButton=self:button(ui,self.frame,"×",1336,14,46,46,function()self:setOpen(false)end,true,false,{fontSize=30,padX=3})
    -- Clipped content viewport + dedicated scrollbar lane
    self.body=ui:make("CanvasPanel");ui:call(self.body,"SetClipping",1);ui:visibility(self.body,true,true)
    ui:place(self.frame,self.body,BODY_LEFT,BODY_TOP,BODY_WIDTH,BODY_HEIGHT,3)
    self.scrollTrack,self.scrollTrackSlot=ui:rect(self.frame,SCROLL_X,BODY_TOP+4,SCROLL_W,BODY_HEIGHT-8,self.colors.track,8)
    self.scrollThumb,self.scrollThumbSlot=ui:rect(self.frame,SCROLL_X,BODY_TOP+4,SCROLL_W,80,self.colors.red,9)
    -- Footer status strip + bottom branding strip
    self.footer=ui:text(self.frame,"Sẵn sàng",BODY_LEFT,710,850,24,16,self.colors.soft)
    local channel=ui:text(self.frame,brand.."  •  "..verTag.."  •  GOLD EDITION",974,710,407,24,16,self.colors.gold)
    ui:call(channel,"SetJustification",2)
    -- Top-left live FPS HUD (red, matching demo image)
    self.fpsHud=ui:text(self.app.root,"FPS: 60",20,14,160,28,18,self.colors.fpsRed)
    self.fpsHud.Slot:SetZOrder(100);ui:hiddenForLayout(self.fpsHud)
    -- Top-left glowing purple hexagonal floating launcher (84x84, matching demo image)
    self.launcher=ui:make("CanvasPanel");ui:place(self.app.root,self.launcher,24,52,84,84,100);ui:visibility(self.launcher,true,true)
    self.hexArt=self:artwork(ui,self.launcher,"cosmic_hex",0,0,84,84,1)
    self.launchButton=self:button(ui,self.launcher,"",0,0,84,84,function()self:setOpen(not self.open)end,false,false,{transparent=true})
    self.logoPlaceholder=ui:text(self.launcher,self:shortBrand(),16,28,52,28,18,self.colors.gold)
    ui:call(self.logoPlaceholder,"SetJustification",1)
    self.launchLogo=self:artwork(ui,self.launcher,"logo",20,20,44,44,8);self.launchLogo.fallback=self.logoPlaceholder
    ui:hiddenForLayout(self.launcher)
    -- Top-center compact player/bot counter pill (matching demo image)
    self.hudPill=ui:make("CanvasPanel");ui:place(self.app.root,self.hudPill,0,12,248,42,100);ui:visibility(self.hudPill,true,true)
    self.hudPillArt=self:artwork(ui,self.hudPill,"cosmic_hud_pill",0,0,248,42,1)
    self.counts=ui:text(self.hudPill,"NGƯỜI: 0  •  BOT: 0",10,9,228,26,18,self.colors.white)
    ui:call(self.counts,"SetJustification",1);self.counts.Slot:SetZOrder(4)
    ui:hiddenForLayout(self.hudPill)
    -- Bottom-right watermark (matching demo image)
    self.watermark=ui:text(self.app.root,brand.." • "..verTag.." • VN • ESP",0,0,360,28,17,self.colors.gold)
    ui:call(self.watermark,"SetJustification",2);self.watermark.Slot:SetZOrder(100);ui:hiddenForLayout(self.watermark)
    for _,tab in ipairs(TABS)do self.page=tab[1];self:buildPageNow()end
    self.combatOverlay=ui:make("CanvasPanel")
    ui:place(self.app.root,self.combatOverlay,0,0,108,34,101)
    ui:hiddenForLayout(self.combatOverlay)
    self.combatButton=self:button(ui,self.combatOverlay,"GIAO TRANH",0,0,108,34,function()
        local cfg=self.app.config.values
        if cfg.combat_button then Settings.assign(cfg,"combat_mode",not cfg.combat_mode)end
    end,false,false,{fontSize=12,padX=4})
    -- Các trang được dựng một lần. Giữ nguyên thứ tự hit-test của danh sách gốc.
    for key,state in pairs(self.pages)do
        local visible={}
        for _,entry in ipairs(self.targets)do
            if not entry.pageKey or entry.pageKey==key then visible[#visible+1]=entry end
        end
        state.targets=visible
        if self.goldGroups[key] then
            state.groupTargets={}
            for i in ipairs(self.goldGroups[key])do
                local targets={}
                for _,entry in ipairs(visible)do
                    if not entry.groupKey or entry.groupKey==i then targets[#targets+1]=entry end
                end
                state.groupTargets[i]=targets
            end
        end
    end
    self:switchPage("home");self:resetInput()
    self.prepared=true
end

function Menu:setOpen(value)
    local wasOpen=self.open
    self.open=value==true and self.ready==true
    if self.open and not wasOpen then self.openOpacity=0;self.widgets:call(self.frame,"SetRenderOpacity",0)end
    self.widgets:visibility(self.frame,self.open,true)
end

function Menu:text(value,x,y,width,height,size,color)
    return self.pageWidgets:text(self.content,value,x,y,width,height,size or 19,color or self.colors.white)
end

function Menu:pageButton(label,x,y,width,height,callback,opts)
    -- x/y trong Canvas nội dung; hit rect được cập nhật cùng scroll offset.
    return self:button(self.pageWidgets,self.content,label,x,y,width,height,callback,true,true,opts)
end

local function formatNumber(value)
    return string.format("%.2f",value):gsub("0+$",""):gsub("%.$","")
end

function Menu:toggleTile(key,x,y,width,height,labelOverride)
    local settings=self.app.config.values
    local rarity=self.colors.rarity[key]
    local tile=self:pageButton(labelOverride or Settings.labels[key] or key,x,y,width,height or 44,function()
        Settings.assign(settings,key,not settings[key])
    end,{
        fontSize=17,circleCheck=true,transparent=false,dimWhenInactive=true,toggle=true,optionKey=key,
        activeAccent=rarity or self.colors.gold,idleAccent=rarity and self.colors.muted or self.colors.redDim,
        padX=10,
    })
    self.refreshers[#self.refreshers+1]=function()
        tile.optionActive=settings[key]==true
    end
    return tile
end

function Menu:choiceControl(key,x,y,width)
    local settings=self.app.config.values
    local ui=self.pageWidgets
    local label=self:text(Settings.labels[key] or key,x,y,width,24,18,self.colors.soft)
    ui:call(label,"SetAutoWrapText",false)
    local choices=Settings.choices[key]
    local gap=8
    local count=#choices
    local chipW=math.floor((width-gap*(count-1))/count)
    local chips={}
    for index,value in ipairs(choices)do
        local cx=x+(index-1)*(chipW+gap)
        local w=index==count and (x+width-cx) or chipW
        local caption=Settings.choiceLabels[value] or tostring(value)
        local chip=self:pageButton(caption,cx,y+28,w,40,function()
            Settings.assign(settings,key,value)
        end,{fontSize=count>5 and 18 or 19,dimWhenInactive=true,choice=true,optionKey=key,choiceValue=value,padX=6})
        chips[index]=chip
    end
    self.refreshers[#self.refreshers+1]=function()
        local current=settings[key]
        for _,chip in ipairs(chips)do chip.optionActive=chip.choiceValue==current end
    end
end

function Menu:numberControl(key,x,y,width)
    local settings=self.app.config.values
    local ui=self.pageWidgets
    local bounds=Settings.limits[key]
    local label=self:text(Settings.labels[key] or key,x,y,width-110,24,18,self.colors.soft)
    ui:call(label,"SetAutoWrapText",false)
    local valueText=self:text(formatNumber(settings[key]),x+width-110,y,110,24,19,self.colors.gold)
    ui:call(valueText,"SetJustification",2)
    local btnW,btnH=46,36
    self:pageButton("−",x,y+28,btnW,btnH,function()Settings.assign(settings,key,settings[key]-bounds[3])end,{fontSize=22,padX=4})
    self:pageButton("+",x+width-btnW,y+28,btnW,btnH,function()Settings.assign(settings,key,settings[key]+bounds[3])end,{fontSize=22,padX=4})
    local trackX,trackY,trackW,trackH=x+btnW+10,y+41,math.max(24,width-btnW*2-20),10
    -- Vùng kéo dùng cùng tọa độ nội dung như vạch vẽ; được tạo sẵn cho mọi tab.
    self.sliders[#self.sliders+1]={key=key,pageKey=self.page,groupKey=self.buildGroup,x=trackX,y=trackY-13,w=trackW,h=36}
    ui:rect(self.content,trackX,trackY,trackW,trackH,self.colors.track,2)
    local _,fillSlot=ui:rect(self.content,trackX,trackY,4,trackH,self.colors.red,3)
    local _,pipSlot=ui:rect(self.content,trackX,trackY-2,5,trackH+4,self.colors.gold,4)
    local thumb=self:artwork(ui,self.content,"gold_thumb",trackX-9,trackY-7,24,24,4)
    local lastValue
    self.refreshers[#self.refreshers+1]=function()
        local current=settings[key]
        if current==lastValue then return end
        lastValue=current
        ui:setText(valueText,formatNumber(current))
        local span=math.max(1e-6,bounds[2]-bounds[1])
        local ratio=math.max(0,math.min(1,(current-bounds[1])/span))
        local fillW=math.max(4,math.floor(trackW*ratio+.5))
        ui:call(fillSlot,"SetSize",self.engine:vector2(fillW,trackH))
        local thumbX=trackX+math.max(0,math.min(trackW-5,fillW-3))
        ui:call(pipSlot,"SetPosition",self.engine:vector2(thumbX,trackY-2))
        ui:call(thumb.image.Slot,"SetPosition",self.engine:vector2(thumbX-9,trackY-7))
    end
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

function Menu:skinCatalog()
    local ui=self.pageWidgets;local rows={};local tabButtons={};local tierButtons={};local variantRows={};local patternButtons={}
    -- 2 tab chính: VŨ KHÍ (gộp Súng + Dao tự nhận theo đồ đang cầm) và NHÂN VẬT tách riêng
    for i,entry in ipairs({{"weapon","VŨ KHÍ (SÚNG & DAO)"},{"character","NHÂN VẬT"}})do
        tabButtons[i]=self:pageButton(entry[2],6+(i-1)*606,8,590,48,function()
            self.skinTab=entry[1];self.skinPage=1;self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=20,accentBar=true,dimWhenInactive=true})
        tabButtons[i].tabKey=entry[1]
    end
    -- Cột trái: Danh mục skin + tab chia Skin thường / Skin đặc biệt
    self:panel(ui,self.content,"gold_panel",6,68,600,590,0)
    ui:rect(self.content,22,81,4,22,self.colors.red,2)
    ui:rect(self.content,20,112,572,1,self.colors.divider,2)
    self:text("DANH MỤC SKIN",36,80,540,28,20,self.colors.white)
    local contextText=self:text("Đang chờ nhân vật/vũ khí",22,120,568,24,15,self.colors.gold)
    for i,entry in ipairs({{"normal","SKIN THƯỜNG"},{"special","SKIN ĐẶC BIỆT"}})do
        tierButtons[i]=self:pageButton(entry[2],22+(i-1)*290,150,278,38,function()
            if self.skinTab~="weapon"then return end
            self.skinTier=entry[1];self.skinPage=1;self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=16,accentBar=true,dimWhenInactive=true,padX=8})
        tierButtons[i].tierKey=entry[1]
    end
    for i=1,6 do
        local row={}
        local ry=198+(i-1)*64
        row.button=self:pageButton("CHỌN SKIN",22,ry,568,40,function()
            if not row.record then return end
            local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,row.record.id)
            self.message=result
            if ok then self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)end
        end,{fontSize=17,accentBar=true,dimWhenInactive=true,padX=12})
        row.id=self:text("",32,ry+42,390,18,14,self.colors.muted)
        row.qualityLabel=self:text("",426,ry+42,150,18,13,self.colors.muted)
        ui:call(row.qualityLabel,"SetJustification",2)
        row.rarity=Rarity.new(ui,row.button.content,568,40,self.colors,self.engine)
        rows[i]=row
    end
    self:pageButton("TRANG TRƯỚC",22,596,192,44,function()
        self.skinPage=math.max(1,self.skinPage-1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=16,padX=6})
    local pager=self:text("1 / 1",224,606,164,26,19,self.colors.gold)
    ui:call(pager,"SetJustification",1)
    self:pageButton("TRANG SAU",398,596,192,44,function()
        self.skinPage=math.min(self.skinPages or 1,self.skinPage+1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=16,padX=6})
    -- Cột phải (ngang hàng chọn skin): Skin riêng / Biến thể của đúng skin đang chọn + Seed / Độ mòn
    self:panel(ui,self.content,"gold_panel",618,68,584,590,0)
    ui:rect(self.content,634,81,4,22,self.colors.red,2)
    ui:rect(self.content,632,112,556,1,self.colors.divider,2)
    self:text("SKIN RIÊNG / BIẾN THỂ",648,80,520,28,20,self.colors.white)
    local variantStatus=self:text("Chọn 1 skin đặc biệt để chọn skin riêng",634,120,552,24,15,self.colors.gold)
    for i=1,6 do
        local vrow={}
        vrow.button=self:pageButton("—",634,150+(i-1)*50,552,42,function()
            if not vrow.entry then return end
            self:selectSpecialVariant(vrow.entry)
            self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=17,accentBar=true,dimWhenInactive=true,padX=12})
        variantRows[i]=vrow
    end
    local variantPrev=self:pageButton("MẪU TRƯỚC",634,456,184,38,function()
        self.variantPage=math.max(1,(self.variantPage or 1)-1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=15,padX=6})
    local variantPager=self:text("1 / 1",826,464,168,24,18,self.colors.gold)
    ui:call(variantPager,"SetJustification",1)
    local variantNext=self:pageButton("MẪU SAU",1002,456,184,38,function()
        self.variantPage=math.min(self.variantPages or 1,(self.variantPage or 1)+1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=15,padX=6})
    patternButtons[#patternButtons+1]=variantPrev
    patternButtons[#patternButtons+1]=variantNext
    patternButtons[#patternButtons+1]=self:pageButton("MẪU MÀU TIẾP",634,504,270,38,function()
        if self.skinCategory~="character"then self:nextVariant("color");self.skinRefreshKey=nil;self.skinRefresher(true)end
    end,{fontSize=15,padX=6})
    patternButtons[#patternButtons+1]=self:pageButton("MẪU GẠCH TIẾP",916,504,270,38,function()
        if self.skinCategory~="character"then self:nextVariant("mystical");self.skinRefreshKey=nil;self.skinRefresher(true)end
    end,{fontSize=15,padX=6})
    for i,entry in ipairs({{"SEED −","seed",-1},{"SEED +","seed",1},{"ĐỘ MÒN −","wear",-.1},{"ĐỘ MÒN +","wear",.1}})do
        patternButtons[#patternButtons+1]=self:pageButton(entry[1],634+(i-1)*140,554,132,40,function()
            if self.skinCategory~="character"then self:adjustSkin(entry[2],entry[3]);self.skinRefreshKey=nil;self.skinRefresher(true)end
        end,{fontSize=14,padX=4})
    end
    -- Khung dưới: Điều khiển nhập ID, khôi phục, bàn phím số và tự áp dụng
    self:panel(ui,self.content,"gold_panel",6,672,1196,308,0)
    ui:rect(self.content,22,685,4,22,self.colors.red,2)
    ui:rect(self.content,20,714,1168,1,self.colors.divider,2)
    self:text("ĐIỀU KHIỂN & NHẬP ID",36,684,560,26,19,self.colors.white)
    ui:rect(self.content,22,726,568,44,self.colors.track,2)
    local idLabel=self:text("ID nhập: ",34,736,544,26,18,self.colors.gold)
    self.refreshers[#self.refreshers+1]=function()ui:setText(idLabel,"ID nhập: "..self.idText)end
    self:pageButton("DÁN ID",22,780,278,42,function()self:pasteId()end,{fontSize=17})
    self:pageButton("ÁP DỤNG ID",312,780,278,42,function()
        local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,self.idText)
        self.message=result;if ok then self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)end
    end,{fontSize=17})
    self:pageButton("KHÔI PHỤC",22,832,278,42,function()
        local _,result=self.app.skins:restore(self.app.snapshot,false,false,self.skinCategory)
        self.message=result;self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=17})
    self:pageButton("KHÔI PHỤC TẤT CẢ",312,832,278,42,function()
        local _,result=self.app.skins:restore(self.app.snapshot,true,false)
        self.message=result;self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=17})
    self:toggleTile("skin_auto_apply",22,886,568,46)
    for i,key in ipairs({"1","2","3","4","5","6","7","8","9","XÓA","0","⌫"})do
        self:pageButton(key,618+((i-1)%3)*192,726+math.floor((i-1)/3)*54,182,46,function()
            if key=="XÓA"then self.idText=""elseif key=="⌫"then self.idText=self.idText:sub(1,-2)
            elseif #self.idText<19 then self.idText=self.idText..key end
        end,{fontSize=19,padX=4})
    end
    self.skinRefresher=function(force)
        local snapshot=self.app.skins:menuContext(self.app.snapshot)
        local isCharacter=self.skinTab=="character"
        local owner=snapshot and(isCharacter and snapshot.heroId or snapshot.weaponId)
        local category=isCharacter and "character" or (owner and self.app.catalog:weaponCategory(owner) or "gun")
        self.skinCategory=category
        local saved=owner and self.app.config.skins[category][tostring(owner)]
        local savedSig=saved and(tostring(saved.id)..":"..tostring(saved.color or 0)..":"..tostring(saved.mystical or 0)) or "none"
        local key=table.concat({self.skinTab,self.skinTier,category,tostring(owner),tostring(self.app.catalog.revision),
            tostring(self.app.config.revision),tostring(self.skinPage),tostring(self.variantPage),savedSig},":")
        if not force and self.skinRefreshKey==key then return end
        self.skinRefreshKey=key
        local list,message,normalCount,specialCount={},nil,0,0
        if isCharacter then
            if owner then list,message=self.app.catalog:forOwner("character",owner)end
            list=list or {}
        else
            list,category,normalCount,specialCount,message=self.app.catalog:weaponSkinsForHeld(owner,self.skinTier)
            self.skinCategory=category
            saved=owner and self.app.config.skins[category][tostring(owner)]
        end
        self.skinOwner=owner
        self.skinPages=math.max(1,math.ceil(#list/6));self.skinPage=math.max(1,math.min(self.skinPages,self.skinPage))
        if isCharacter then
            ui:setText(contextText,message or("Nhân vật ID "..tostring(owner or "Đang chờ").." • "..#list.." skin"))
        else
            local heldKind=category=="knife" and "Dao / Cận chiến" or "Súng"
            local heldName=owner and self.app.catalog:itemName(owner) or ""
            local prefix=heldName~="" and (heldName.." ("..heldKind..")") or (heldKind.." "..tostring(owner or "Chưa cầm"))
            ui:setText(contextText,message or("Đang cầm: "..prefix.." • "..normalCount.." thường | "..specialCount.." đặc biệt"))
        end
        ui:setText(pager,self.skinPage.." / "..self.skinPages)
        for _,button in ipairs(tabButtons)do button.optionActive=button.tabKey==self.skinTab end
        for _,button in ipairs(tierButtons)do
            button.disabled=isCharacter
            ui:call(button.button,"SetIsEnabled",not isCharacter)
            ui:visibility(button.button,not isCharacter,true)
            button.optionActive=not isCharacter and button.tierKey==self.skinTier
        end
        for _,button in ipairs(patternButtons)do
            button.disabled=isCharacter;ui:call(button.button,"SetIsEnabled",not isCharacter)
        end
        for i,row in ipairs(rows)do
            local record=list[(self.skinPage-1)*6+i];row.record=record
            row.button.disabled=record==nil
            ui:call(row.button.button,"SetIsEnabled",record~=nil)
            row.button.optionActive=record~=nil and saved~=nil and saved.id==record.id
            ui:setText(row.button.text,record and((row.button.optionActive and "ĐÃ CHỌN | "or "CHỌN | ")..record.name)or "—")
            local sub=""
            if record then
                sub="ID "..record.id
                if record.special and (record.variantCount or 0)>0 then sub=sub.." • "..record.variantCount.." skin riêng"
                elseif record.special then sub=sub.." • Skin đặc biệt" end
            end
            ui:setText(row.id,sub)
        end
        -- Nạp danh sách skin riêng chỉ của đúng skin thuộc vũ khí đang cầm (không hiển thị tổng)
        local subList={}
        local activeRecord=not isCharacter and owner and saved and self.app.catalog:find(category,saved.id,owner) or nil
        if activeRecord then
            local rawVariants=self.app.catalog:variants("all",activeRecord.id) or {}
            if #rawVariants>0 then
                subList[1]={kind="default",id=0,name="MẶC ĐỊNH (Bản gốc skin)"}
                for _,v in ipairs(rawVariants)do subList[#subList+1]=v end
            end
        end
        self.variantPages=math.max(1,math.ceil(#subList/6))
        self.variantPage=math.max(1,math.min(self.variantPages,self.variantPage or 1))
        ui:setText(variantPager,self.variantPage.." / "..self.variantPages)
        if isCharacter then
            ui:setText(variantStatus,"Tab NHÂN VẬT không có skin riêng vũ khí")
        elseif not saved then
            ui:setText(variantStatus,"Chọn 1 skin ở mục SKIN ĐẶC BIỆT để hiển thị các skin riêng")
        elseif #subList==0 then
            ui:setText(variantStatus,(activeRecord and activeRecord.name or ("Skin "..saved.id)).." • Không có skin riêng đi kèm")
        else
            ui:setText(variantStatus,(activeRecord and activeRecord.name or ("Skin "..saved.id)).." • "..(#subList-1).." skin riêng (chạm để đổi ngay)")
        end
        for i,vrow in ipairs(variantRows)do
            local entry=subList[(self.variantPage-1)*6+i]
            vrow.entry=entry
            vrow.button.disabled=isCharacter or entry==nil
            ui:call(vrow.button.button,"SetIsEnabled",not vrow.button.disabled)
            local isActive=false
            if entry and saved then
                if entry.kind=="default" then isActive=(saved.color or 0)==0 and (saved.mystical or 0)==0
                elseif entry.kind=="color" then isActive=(saved.color or 0)==entry.id
                elseif entry.kind=="mystical" then isActive=(saved.mystical or 0)==entry.id end
            end
            vrow.button.optionActive=isActive
            local label="—"
            if entry then
                if entry.kind=="default" then label=entry.name
                elseif entry.kind=="color" then label="MÀU | "..entry.name
                else label="ĐẶC BIỆT | "..entry.name end
            end
            ui:setText(vrow.button.text,label)
        end
        ui:flushFits(32)
    end
    local qualityAt=-1
    local function refreshQuality(force)
        local now=self.app.clock or 0
        if not force and now-qualityAt<1 then return end
        qualityAt=now
        for _,row in ipairs(rows)do
            local id=row.record and row.record.id
            local quality=id and self.app.catalog:itemQuality(id) or nil
            row.rarity:set(id,quality,row.qualityLabel)
        end
    end
    local refreshCatalog=self.skinRefresher
    self.skinRefresher=function(force)
        local before=self.skinRefreshKey
        refreshCatalog(force)
        refreshQuality(force or before~=self.skinRefreshKey)
    end
    self.skinRefresher(true)
    return 994
end

function Menu:selectSpecialVariant(entry)
    local snapshot=self.app.skins:menuContext(self.app.snapshot)
    local owner=snapshot and snapshot.weaponId
    local category=self.skinCategory
    local selected=owner and self.app.config.skins[category][tostring(owner)]
    if not selected then self.message="Chọn skin đặc biệt trước khi chọn skin riêng";return end
    local parameters={color=0,mystical=0,seed=selected.seed,wear=selected.wear}
    if entry.kind=="color" then parameters.color=entry.id
    elseif entry.kind=="mystical" then parameters.mystical=entry.id end
    local _,message=self.app.skins:select(snapshot,category,selected.id,parameters)
    self.message=message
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
    
    if state.refreshSkin then state.refreshSkin(true)end
    for _,refresh in ipairs(state.refreshers)do refresh()end
end
function Menu:buildPageNow()
    self.pendingRebuild=false
    if self.pages[self.page]then self:switchPage(self.page);return end
    self.refreshers={};self.pageArt={};self.pageWidgets=Widgets.new(self.engine);self.buildingPageWidgets=self.pageWidgets
    self.content=self.pageWidgets:make("CanvasPanel")
    self.contentSlot=self.pageWidgets:place(self.body,self.content,0,0,BODY_WIDTH,1,1)
    self.pageWidgets:hiddenForLayout(self.content)
    local height
    if self.page=="home"then height=Gold.home(self)
    elseif self.page=="skins"then height=Gold.wardrobe(self)
    else height=Gold.settings(self)end
    self.contentHeight=height or BODY_HEIGHT
    self.pageWidgets:call(self.contentSlot,"SetSize",self.engine:vector2(BODY_WIDTH,self.contentHeight))
    self.pages[self.page]={widgets=self.pageWidgets,content=self.content,slot=self.contentSlot,
        height=self.contentHeight,max=math.max(0,self.contentHeight-BODY_HEIGHT),scrollOffset=0,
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
    self.widgets:visibility(self.fpsHud,true,false)
    self.widgets:visibility(self.hudPill,true,false)
    self.widgets:visibility(self.watermark,true,false)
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
        local trackH=BODY_HEIGHT-8
        local max=self.scrollMax or 0;local height=math.max(48,trackH*BODY_HEIGHT/math.max(BODY_HEIGHT,self.contentHeight or BODY_HEIGHT))
        local offset=max>0 and value/max*(trackH-height)or 0
        self.thumbHeight=height
        self.widgets:call(self.scrollThumbSlot,"SetPosition",self.engine:vector2(SCROLL_X,BODY_TOP+4+offset))
        self.widgets:call(self.scrollThumbSlot,"SetSize",self.engine:vector2(SCROLL_W,height))
        self.widgets:visibility(self.scrollTrack,max>0,false);self.widgets:visibility(self.scrollThumb,max>0,false)
    end
end
function Menu:beginGesture(x,y)
    if self.building or not self.scale then return end
    local combat=self.combatButton
    if combat and not combat.disabled then
        local r=combat.rect
        if r.w and x>=r.x and x<=r.x+r.w and y>=r.y and y<=r.y+r.h then return end
    end
    local lb=self.launchButton
    if lb and lb.rect and lb.rect.w and lb.rect.w>0 then
        local r=lb.rect
        if x>=r.x and x<=r.x+r.w and y>=r.y and y<=r.y+r.h then
            local offsetX,offsetY=x-r.x,y-r.y
            return{update=function(px,py)
                local proj=self.app.projection
                local minX=proj.originX+4*self.scale
                local minY=proj.originY+4*self.scale
                local maxX=math.max(minX,proj.originX+proj.width-r.w-4*self.scale)
                local maxY=math.max(minY,proj.originY+proj.height-r.h-4*self.scale)
                self.launchLeft=math.max(minX,math.min(maxX,px-offsetX))
                self.launchTop=math.max(minY,math.min(maxY,py-offsetY))
                self.launchDragged=true
                r.x=self.launchLeft;r.y=self.launchTop
                self.widgets:call(self.launcher.Slot,"SetPosition",self.engine:vector2(self.launchLeft,self.launchTop))
            end}
        end
    end
    if not self.open then return end
    local left=self.left+BODY_LEFT*self.scale;local top=self.top+BODY_TOP*self.scale
    local width,height=BODY_WIDTH*self.scale,BODY_HEIGHT*self.scale
    if x<left or x>self.left+(SCROLL_X+SCROLL_W+10)*self.scale or y<top or y>top+height then return end
    -- Thanh chỉnh bắt ngang trước thao tác cuộn dọc, kể cả trang không cần cuộn.
    for _,slider in ipairs(self.sliders)do
        if slider.pageKey==self.page and (not slider.groupKey or slider.groupKey==self.goldSelected[self.page]) then
            local sx=self.left+(BODY_LEFT+slider.x)*self.scale
            local sy=self.top+(BODY_TOP+slider.y-(self.scrollOffset or 0))*self.scale
            if x>=sx and x<=sx+slider.w*self.scale and y>=sy and y<=sy+slider.h*self.scale then
                local page=self.page;local bounds=Settings.limits[slider.key]
                return{immediate=true,update=function(px)
                    if not self.open or self.page~=page or self.building or (slider.groupKey and self.goldSelected[page]~=slider.groupKey) then return end
                    local ratio=math.max(0,math.min(1,(px-sx)/(slider.w*self.scale)))
                    local raw=bounds[1]+ratio*(bounds[2]-bounds[1])
                    local value=bounds[1]+math.floor((raw-bounds[1])/bounds[3]+.5+1e-9)*bounds[3]
                    Settings.assign(self.app.config.values,slider.key,value)
                end}
            end
        end
    end
    if (self.scrollMax or 0)<=0 then return end
    local start=self.pendingScroll or self.scrollOffset or 0
    if x>=self.left+(SCROLL_X-14)*self.scale then
        local thumb=(self.thumbHeight or 48)*self.scale
        return{immediate=true,update=function(_,py)
            self:setScroll((py-top-thumb/2)/math.max(1,height-thumb)*self.scrollMax)
        end}
    end
    return{update=function(_,py)self:setScroll(start+(y-py)/self.scale)end}
end

function Menu:resize()
    local projection=self.app.projection
    self.scale=math.min(projection.width*.97/FRAME_WIDTH,projection.height*.92/FRAME_HEIGHT)
    self.left=projection.originX+(projection.width-FRAME_WIDTH*self.scale)/2
    self.top=projection.originY+(projection.height-FRAME_HEIGHT*self.scale)/2
    if self.layoutScale==self.scale and self.layoutLeft==self.left and self.layoutTop==self.top then return end
    self.layoutScale,self.layoutLeft,self.layoutTop=self.scale,self.left,self.top
    self.widgets:call(self.frame,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.frame,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.frame.Slot,"SetPosition",self.engine:vector2(self.left,self.top))
    -- Top-left live FPS HUD
    self.widgets:call(self.fpsHud,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.fpsHud,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.fpsHud.Slot,"SetPosition",self.engine:vector2(projection.originX+20*self.scale,projection.originY+14*self.scale))
    -- Draggable glowing purple hexagonal launcher (defaults top-left below FPS)
    if self.launchDragged and self.launchLeft and self.launchTop then
        local w=84*self.scale
        local minX=projection.originX+4*self.scale
        local minY=projection.originY+4*self.scale
        local maxX=math.max(minX,projection.originX+projection.width-w-4*self.scale)
        local maxY=math.max(minY,projection.originY+projection.height-w-4*self.scale)
        self.launchLeft=math.max(minX,math.min(maxX,self.launchLeft))
        self.launchTop=math.max(minY,math.min(maxY,self.launchTop))
    else
        self.launchLeft=projection.originX+24*self.scale;self.launchTop=projection.originY+48*self.scale
    end
    self.widgets:call(self.launcher,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.launcher,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.launcher.Slot,"SetPosition",self.engine:vector2(self.launchLeft,self.launchTop))
    self.widgets:call(self.combatOverlay,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.combatOverlay,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    -- Top-center player/bot counter pill
    local pillLeft=projection.originX+(projection.width-248*self.scale)/2
    self.widgets:call(self.hudPill,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.hudPill,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.hudPill.Slot,"SetPosition",self.engine:vector2(pillLeft,projection.originY+12*self.scale))
    -- Bottom-right brand watermark
    self.widgets:call(self.watermark,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.watermark,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.watermark.Slot,"SetPosition",self.engine:vector2(
        projection.originX+projection.width-376*self.scale,
        projection.originY+projection.height-36*self.scale))
end

function Menu:updateCombatButton()
    local cfg,entry=self.app.config.values,self.combatButton
    entry.disabled=not cfg.combat_button
    self.widgets:visibility(self.combatOverlay,cfg.combat_button,true)
    if entry.disabled then return end
    local r,scale=entry.rect,self.scale
    local x=self.launchLeft+88*scale
    if x+entry.w*scale>self.app.projection.originX+self.app.projection.width then
        x=self.launchLeft-(entry.w+4)*scale
    end
    local y=self.launchTop+(84-entry.h)*scale/2
    if r.x~=x or r.y~=y or r.w~=entry.w*scale then
        r.x,r.y,r.w,r.h=x,y,entry.w*scale,entry.h*scale
        self.widgets:call(self.combatOverlay.Slot,"SetPosition",self.engine:vector2(x,y))
    end
    if entry.lit~=cfg.combat_mode then
        entry.lit=cfg.combat_mode
        self.widgets:setText(entry.text,entry.lit and "HIỆN BOT+ĐỒ" or "GIAO TRANH")
        self.widgets:textColor(entry.text,entry.lit and self.colors.background or self.colors.white)
        self.widgets:visibility(entry.activeArt.image,entry.lit and entry.activeArt.applied,false)
    end
end

function Menu:updateHud(delta)
    self.fpsAccum=(self.fpsAccum or 0)+(delta>0 and delta or 0)
    self.fpsFrames=(self.fpsFrames or 0)+1
    if self.fpsAccum>=.25 then
        local fps=math.max(1,math.min(999,math.floor(self.fpsFrames/self.fpsAccum+.5)))
        if self.lastFpsShown~=fps then
            self.lastFpsShown=fps
            self.widgets:setText(self.fpsHud,"FPS: "..fps)
        end
        self.fpsSample=(self.fpsSample or 0)+1
        self.fpsAccum,self.fpsFrames=0,0
    end
    local cfg=self.app.config.values
    local humans,bots=self.app.esp.humans,not cfg.combat_mode and self.app.esp.bots
    if self.lastHumans~=humans or self.lastBots~=bots then
        self.lastHumans,self.lastBots=humans,bots
        local counts="NGƯỜI: "..humans
        if bots then counts=counts.."  •  BOT: "..bots end
        self.lastCountsShown=counts
        self.widgets:setText(self.counts,counts)
    end
    local modeTag=(cfg.aim or cfg.homing) and "AIM" or (cfg.esp and "ESP" or "VN")
    local brand,version=self:brand(),self:versionTag()
    if self.hudBrand~=brand or self.hudVersion~=version or self.hudMode~=modeTag then
        self.hudBrand,self.hudVersion,self.hudMode=brand,version,modeTag
        self.readyText="SẴN SÀNG // "..brand.." "..version
        local wm=brand.." • "..version.." • VN • "..modeTag
        self.lastWatermarkShown=wm
        self.widgets:setText(self.watermark,wm)
    end
end

function Menu:tick(delta)
    if not self.active then return end
    if self.buildCo then if not self:buildStep()then return end end
    if not self.ready and not self:preflight()then return end
    local pending=self.actions
    if #pending>0 then self.actions={} end
    for index=1,math.min(4,#pending) do
        local ok,message=pcall(pending[index])
        if not ok then self.message=tostring(message);self.app.lastError=tostring(message) end
    end
    if #pending>0 and self.message then self.messageAt=self.app.clock end
    if self.messageAt and self.app.clock-self.messageAt>5 then self.message=nil;self.messageAt=nil end
    if #pending>4 then for index=5,#pending do self.actions[#self.actions+1]=pending[index] end end
    if self.open and self.page=="skins"then self.skinRefresher()end
    if self.pendingRebuild then self:buildPage()end
    self:resize()
    self:updateCombatButton()
    self:updateHud(delta)
    if not self.open then
        -- Tối ưu hiệu năng khi đóng menu: chỉ cập nhật nút nổi + HUD ngoài, bỏ qua 150+ widget đang ẩn.
        local lb=self.launchButton
        if lb then
            lb.rect.x=self.launchLeft;lb.rect.y=self.launchTop
            lb.rect.w=lb.w*self.scale;lb.rect.h=lb.h*self.scale
        end
        if self.input then self.input.tick(delta) end
        if self.launchLogo.applied then self.logo=self.launchLogo.image end
        return
    end
    if (self.openOpacity or 1)<1 then
        self.openOpacity=math.min(1,(self.openOpacity or 0)+delta/0.16)
        self.widgets:call(self.frame,"SetRenderOpacity",self.openOpacity)
    end
    self:applyScroll();local scroll=self.scrollOffset or 0
    local state=self.pages[self.page]
    local group=self.goldSelected[self.page]
    local targets=state.groupTargets and state.groupTargets[group] or state.targets
    if self.hitPage~=self.page or self.hitGroup~=group or self.hitScroll~=scroll or self.hitScale~=self.scale
        or self.hitLeft~=self.left or self.hitTop~=self.top then
        for _,entry in ipairs(targets) do
            if entry==self.launchButton then
                entry.rect.x=self.launchLeft;entry.rect.y=self.launchTop
            elseif entry.scrolling then
                entry.rect.x=self.left+(BODY_LEFT+entry.x)*self.scale
                entry.rect.y=self.top+(BODY_TOP+entry.y-scroll)*self.scale
            elseif entry~=self.combatButton then
                entry.rect.x=self.left+entry.x*self.scale
                entry.rect.y=self.top+entry.y*self.scale
            end
            entry.rect.w=entry.w*self.scale;entry.rect.h=entry.h*self.scale
        end
        self.hitPage,self.hitGroup,self.hitScroll,self.hitScale,self.hitLeft,self.hitTop=self.page,group,scroll,self.scale,self.left,self.top
    end
    if self.input then self.input.tick(delta) end
    for _,refresh in ipairs(self.refreshers) do refresh() end
    for _,entry in ipairs(targets)do
        if entry~=self.launchButton and entry~=self.combatButton then
            local active=entry.navKey==self.page or entry.optionActive==true
                or (entry.hover==true and not entry.navKey and not entry.toggle and not entry.choice and not entry.lookIndex)
            if entry.lit~=active then
                if not entry.transparent then
                    entry.widgets:tintPanel(entry.face,active and (entry.circleCheck and self.colors.redDim or self.colors.gold) or self.colors.button)
                end
                if entry.accentBar then entry.widgets:call(entry.accentBar,"SetBrushColor",active and entry.activeAccent or entry.idleAccent)end
                if entry.underlineBar then entry.widgets:visibility(entry.underlineBar,active,false)end
                local ink
                if active and entry.circleCheck then ink=entry.activeAccent
                elseif active and entry.navKey then ink=self.colors.gold
                elseif active and not entry.transparent then ink=self.colors.background
                else ink=entry.disabled and self.colors.muted or self.colors.white end
                entry.widgets:textColor(entry.text,ink)
                entry.lit=active
            end
            if entry.circleCheck then
                entry.checkOnArt.wanted=active;entry.checkOffArt.wanted=not active
                entry.widgets:visibility(entry.checkOnArt.image,entry.checkOnArt.applied and active,false)
                entry.widgets:visibility(entry.checkOffArt.image,entry.checkOffArt.applied and not active,false)
            end
            if entry.normalArt then
                entry.activeArt.wanted=active;entry.normalArt.wanted=not active or not entry.activeArt.applied
                entry.widgets:visibility(entry.normalArt.image,entry.normalArt.applied and entry.normalArt.wanted,false)
                entry.widgets:visibility(entry.activeArt.image,entry.activeArt.applied and active,false)
            end
        end
    end
    local status=self.readyText
    if self.page=="skins"then status=self.app.skins.status
    elseif self.page=="fps"then
        status=self.app.camera.status
        if self.app.camera.graphics.status~="Đã tắt"then status=status.." | "..self.app.camera.graphics.status end
    elseif not self.app.snapshot and self.page~="home"then status=self.app.contextError or "Đang chờ nhân vật"
    elseif self.page=="esp"then status=self.app.esp.status
    elseif self.page=="items"then status=self.app.items.status
    elseif self.page=="aim"then status=self.app.config.values.homing and self.app.aim.homingStatus or self.app.aim.status
    elseif self.page=="features"then
        status=self.app.weapons.status.." | "..self.app.characters.status
        if self.app.config.values.no_smoke then status=status.." | "..self.app.camera.graphics.status end
    end
    self.widgets:setText(self.footer,self.message or status)
    -- preflight đã chờ toàn bộ ảnh nạp xong hoặc báo lỗi.
    self.widgets:flushFits(8);if self.pageWidgets then self.pageWidgets:flushFits(10)end
    if self.launchLogo.applied then self.logo=self.launchLogo.image end
end

function Menu:stop()
    self.active=false;self.buildCo=nil;self.engine.buildYield=nil
    if self.input then self.input.stop() end
    if self.buildingPageWidgets then self.buildingPageWidgets:destroy();self.buildingPageWidgets=nil end
    for _,state in pairs(self.pages)do state.widgets:destroy()end
    self.pages={}
    self.widgets:destroy();self.actions={};self.targets={};self.sliders={}
end
return Menu
