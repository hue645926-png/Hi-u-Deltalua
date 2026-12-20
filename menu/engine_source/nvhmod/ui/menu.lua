local Widgets=require("nvhmod.ui.widgets")
local Input=require("nvhmod.ui.input")
local Glass=require("nvhmod.ui.glass")
local Rarity=require("nvhmod.ui.rarity")
local Settings=require("nvhmod.settings")
local Menu={}
Menu.__index=Menu

local TABS={{"home","TỔNG QUAN"},{"esp","ESP"},{"aim","AIM"},{"items","VẬT PHẨM"},
    {"fps","FPS"},{"features","TÍNH NĂNG"},{"skins","MOD SKIN"}}
local RAIL_TABS={
    {"esp","glass_icon_esp","glass_icon_esp_on"},
    {"aim","glass_icon_aim","glass_icon_aim_on"},
    {"items","glass_icon_items","glass_icon_items_on"},
    {"features","glass_icon_features","glass_icon_features_on"},
    {"fps","glass_icon_fps","glass_icon_fps_on"},
    {"skins","glass_icon_skins","glass_icon_skins_on"},
}
local FRAME_WIDTH,FRAME_HEIGHT=1040,680
local RAIL_W=82
local BODY_LEFT,BODY_TOP,BODY_WIDTH,BODY_HEIGHT=106,92,910,548
local SCROLL_X,SCROLL_W=1024,4
local LAUNCH_SIZE=64
local RARITY_THUMBS={
    [6]="gold_thumb_xich",[5]="gold_thumb_kim",[4]="gold_thumb_kim",
    [3]="gold_thumb_bang",[2]="gold_thumb_bach",[1]="gold_thumb_bach",
}
local RARITY_KEYS={"loot_white","loot_green","loot_blue","loot_purple","loot_gold","loot_red"}

function Menu.new(app)
    local self=setmetatable({app=app,engine=app.engine,widgets=Widgets.new(app.engine),targets={},sliders={},actions={},
        open=false,active=true,page="home",refreshers={},skinTab="weapon",skinTier="normal",skinCategory="gun",
        skinPage=1,variantPage=1,idText="",phase=0,fpsAccum=0,fpsFrames=0,fpsDisplay=60,stars={},
        art={},pageArt={},nav={},pages={},goldSelected={},goldGroups={},bodyLeft=BODY_LEFT,bodyTop=BODY_TOP,bodyWidth=BODY_WIDTH,
        bodyHeight=BODY_HEIGHT,frameWidth=FRAME_WIDTH,frameHeight=FRAME_HEIGHT,scrollTrackX=SCROLL_X},Menu)
    local engine=self.engine
    self.colors={
        background=engine:color(.078,.086,.102,.96),
        card=engine:color(.11,.12,.14,.86),
        chipBg=engine:color(.05,.058,.075,.88),
        headerBar=engine:color(.10,.11,.13,.96),
        red=engine:color(.96,.718,.192,1),
        redDim=engine:color(.37,.28,.11,.90),
        gold=engine:color(.96,.718,.192,1),
        amber=engine:color(.96,.718,.192,1),
        green=engine:color(.36,.88,.60,1),
        fpsRed=engine:color(.96,.76,.28,1),
        white=engine:color(.957,.965,.980,1),
        soft=engine:color(.80,.82,.86,1),
        muted=engine:color(.58,.61,.67,1),
        darkInk=engine:color(.08,.09,.10,1),
        button=engine:color(.14,.15,.18,.94),
        track=engine:color(.20,.22,.26,.85),
        divider=engine:color(1,1,1,.14),
        rarity={
            loot_white=engine:color(.86,.87,.91,1),
            loot_green=engine:color(.26,.86,.45,1),
            loot_blue=engine:color(.27,.60,.99,1),
            loot_purple=engine:color(.70,.44,.99,1),
            loot_gold=engine:color(.98,.75,.20,1),
            loot_red=engine:color(.96,.27,.32,1),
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
    local fallback=widgets:rect(panel,1,1,width-2,height-2,self.colors.background,0)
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
                            brush.Margin=margin(10/160,10/40,10/160,10/40)
                            brush.ImageSize=self.engine:vector2(160,40);entry.image:SetBrush(brush)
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
    local transparent=opts.transparent==true or opts.circleCheck==true or opts.pillSwitch==true
    local face=widgets:rect(content,0,0,width,height,transparent and self.engine:color(0,0,0,0) or (opts.primary and self.colors.amber or self.colors.button),0)
    local normalArt,activeArt
    if not transparent then
        local normName=opts.normalArt or (opts.primary and "glass_btn_primary" or "glass_chip_off")
        local actName=opts.activeArt or "glass_chip_on"
        normalArt=self:artwork(widgets,content,normName,0,0,width,height,1)
        activeArt=self:artwork(widgets,content,actName,0,0,width,height,2)
        if opts.slice~=false then normalArt.sliced=true;activeArt.sliced=true end
        activeArt.wanted=false
    else
        widgets:visibility(face,false)
    end
    local checkOnArt,checkOffArt,switchOnArt,switchOffArt,iconOffArt,iconOnArt,navBgArt,dotRect
    if opts.circleCheck then
        local cSize=20;local cy=math.floor((height-cSize)/2)
        checkOnArt=self:artwork(widgets,content,"glass_check_on",2,cy,cSize,cSize,3);checkOnArt.wanted=false
        checkOffArt=self:artwork(widgets,content,"glass_check_off",2,cy,cSize,cSize,3);checkOffArt.wanted=true
    elseif opts.pillSwitch then
        local sw,sh=44,24;local sy=math.floor((height-sh)/2)
        switchOnArt=self:artwork(widgets,content,"glass_toggle_on",width-sw-2,sy,sw,sh,3);switchOnArt.wanted=false
        switchOffArt=self:artwork(widgets,content,"glass_toggle_off",width-sw-2,sy,sw,sh,3);switchOffArt.wanted=true
    end
    if opts.navIcon then
        navBgArt=self:artwork(widgets,content,"glass_nav_active",0,0,width,height,1);navBgArt.wanted=false
        local isz=28;local ix=math.floor((width-isz)/2);local iy=math.floor((height-isz)/2)
        iconOffArt=self:artwork(widgets,content,opts.navIcon,ix,iy,isz,isz,3);iconOffArt.wanted=true
        iconOnArt=self:artwork(widgets,content,opts.navIconOn,ix,iy,isz,isz,4);iconOnArt.wanted=false
    end
    if opts.dotColor then
        dotRect=widgets:rect(content,10,math.floor((height-8)/2),8,8,opts.dotColor,3)
    end
    local fontSize=opts.fontSize or 15
    local padL=opts.circleCheck and 30 or (opts.dotColor and 24 or (opts.pillSwitch and 2 or (opts.padL or opts.padX or 10)))
    local padR=opts.pillSwitch and 54 or (opts.padR or opts.padX or 10)
    local textH=opts.captionH or math.min(height-2,math.floor(fontSize*1.45))
    local textY=opts.captionY or math.floor((height-textH)/2)
    local initialColor=opts.primary and self.colors.darkInk or (opts.dimWhenInactive and self.colors.soft or self.colors.white)
    local text=widgets:text(content,label,padL,textY,math.max(10,width-padL-padR),textH,fontSize,initialColor)
    local justify=(opts.circleCheck or opts.pillSwitch or opts.dotColor) and 0 or (opts.justify or 1)
    widgets:call(text,"SetJustification",justify)
    widgets:call(text,"SetAutoWrapText",false)
    widgets:call(text,"SetWrapTextAt",math.max(10,width-padL-padR))
    local entry={
        button=button,content=content,text=text,face=face,normalArt=normalArt,activeArt=activeArt,
        checkOnArt=checkOnArt,checkOffArt=checkOffArt,switchOnArt=switchOnArt,switchOffArt=switchOffArt,
        iconOffArt=iconOffArt,iconOnArt=iconOnArt,navBgArt=navBgArt,dotRect=dotRect,
        transparent=transparent,circleCheck=opts.circleCheck==true,pillSwitch=opts.pillSwitch==true,
        primary=opts.primary==true,activeAccent=opts.activeAccent or self.colors.amber,
        idleAccent=opts.idleAccent or self.colors.muted,dimWhenInactive=opts.dimWhenInactive==true,
        optionKey=opts.optionKey,toggle=opts.toggle==true,choice=opts.choice==true,choiceValue=opts.choiceValue,
        widgets=widgets,x=x,y=y,w=width,h=height,page=page,pageKey=scrolling and self.page or nil,
        groupKey=scrolling and self.buildGroup or nil,scrolling=scrolling,rect={},callback=callback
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
                if not entry.disabled and (not entry.pageKey or entry.pageKey==self.page) then entry.callback() end
            end)
        end,function()
            if not self.active or entry.disabled then return false end
            if entry.pageKey and entry.pageKey~=self.page then return false end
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
    self.brandValue="NVHMOD";return "NVHMOD"
end
function Menu:shortBrand()
    local b=self:brand()
    if b=="NVHMOD" then return "N" end
    local up=b:upper()
    if #up<=3 then return up end
    return up:sub(1,1)
end
function Menu:versionTag()
    local bid=self.app.runtime and self.app.runtime.custom_build_id or "V21_0"
    if self.versionValue and self.versionId==bid then return self.versionValue end
    self.versionId=bid
    local maj,min=tostring(bid):match("_V(%d+)_(%d+)")
    local single=tostring(bid):match("_V(%d+)")
    self.versionValue=maj and ("V"..maj.."."..min) or (single and "V"..single or "V21.0")
    return self.versionValue
end

function Menu:mount()self:beginBuild("mount")end
function Menu:mountNow()
    local ui=self.widgets
    local brand=self:brand()
    local verTag=self:versionTag()
    self.frame=self:panel(ui,self.app.root,"glass_shell",0,0,FRAME_WIDTH,FRAME_HEIGHT,90);self.surface=self.frame
    ui:hiddenForLayout(self.frame)

    -- Sleek circular floating launcher (64x64) — register before rail icon buttons
    self.launcher=ui:make("CanvasPanel");ui:place(self.app.root,self.launcher,20,46,LAUNCH_SIZE,LAUNCH_SIZE,100);ui:visibility(self.launcher,true,true)
    self.hexArt=self:artwork(ui,self.launcher,"glass_launcher",0,0,LAUNCH_SIZE,LAUNCH_SIZE,1)
    self.launchButton=self:button(ui,self.launcher,"",0,0,LAUNCH_SIZE,LAUNCH_SIZE,function()self:setOpen(not self.open)end,false,false,{transparent=true})
    self.logoPlaceholder=ui:text(self.launcher,self:shortBrand(),10,18,44,28,20,self.colors.amber)
    ui:call(self.logoPlaceholder,"SetJustification",1);self.logoPlaceholder.Slot:SetZOrder(3)
    self.launchLogo=self:artwork(ui,self.launcher,"logo",14,14,36,36,4);self.launchLogo.fallback=self.logoPlaceholder
    ui:hiddenForLayout(self.launcher)

    -- Left narrow icon rail (82px): amber spark logo opens Home dashboard
    self:artwork(ui,self.frame,"glass_mark",21,20,40,40,4)
    local homeBtn=self:button(ui,self.frame,"",11,12,60,56,function()self:switchPage("home")end,true,false,{transparent=true})
    homeBtn.navKey="home";self.nav[#self.nav+1]=homeBtn
    for i,spec in ipairs(RAIL_TABS)do
        local key,iconOff,iconOn=spec[1],spec[2],spec[3]
        local entry=self:button(ui,self.frame,"",6,104+(i-1)*68,70,54,function()self:switchPage(key)end,true,false,{
            transparent=true,navIcon=iconOff,navIconOn=iconOn,
        })
        entry.navKey=key;self.nav[#self.nav+1]=entry
    end
    -- Bottom circular badge
    local badge=ui:make("CanvasPanel");ui:place(self.frame,badge,21,622,40,40,4)
    self:artwork(ui,badge,"glass_launcher",0,0,40,40,1)
    local bt=ui:text(badge,self:shortBrand(),0,8,40,24,15,self.colors.white)
    ui:call(bt,"SetJustification",1);bt.Slot:SetZOrder(3)

    -- Clean header bar inside main area
    self.headerTitle=ui:text(self.frame,"Visuals  •  ESP",BODY_LEFT,20,760,32,24,self.colors.white)
    self.headerSub=ui:text(self.frame,"Hiển thị người chơi, bot, cảnh báo & hòm đồ",BODY_LEFT,53,760,20,13,self.colors.muted)
    self.closeButton=self:button(ui,self.frame,"",984,22,36,36,function()self:setOpen(false)end,true,false,{transparent=true})
    self:artwork(ui,self.frame,"glass_close",984,22,36,36,4)

    -- Clipped content viewport + ultra-thin scrollbar
    self.body=ui:make("CanvasPanel");ui:call(self.body,"SetClipping",1);ui:visibility(self.body,true,true)
    ui:place(self.frame,self.body,BODY_LEFT,BODY_TOP,BODY_WIDTH,BODY_HEIGHT,3)
    self.scrollTrack,self.scrollTrackSlot=ui:rect(self.frame,SCROLL_X,BODY_TOP+4,SCROLL_W,BODY_HEIGHT-8,self.colors.track,8)
    self.scrollThumb,self.scrollThumbSlot=ui:rect(self.frame,SCROLL_X,BODY_TOP+4,SCROLL_W,80,self.colors.amber,9)

    -- Subtle footer strip
    self.footer=ui:text(self.frame,"Sẵn sàng",BODY_LEFT,650,620,22,12,self.colors.muted)
    local channel=ui:text(self.frame,brand.."  •  "..verTag.."  •  GLASS UI",740,650,278,22,12,self.colors.muted)
    ui:call(channel,"SetJustification",2)

    -- Top-left live FPS readout
    self.fpsHud=ui:text(self.app.root,"FPS: 60",20,14,160,28,16,self.colors.fpsRed)
    self.fpsHud.Slot:SetZOrder(100);ui:hiddenForLayout(self.fpsHud)

    -- Top-center frosted counter pill
    self.hudPill=ui:make("CanvasPanel");ui:place(self.app.root,self.hudPill,0,12,248,42,100);ui:visibility(self.hudPill,true,true)
    self.hudPillArt=self:artwork(ui,self.hudPill,"glass_hud_pill",0,0,248,42,1)
    self.counts=ui:text(self.hudPill,"NGƯỜI: 0  •  BOT: 0",10,10,228,24,15,self.colors.white)
    ui:call(self.counts,"SetJustification",1);self.counts.Slot:SetZOrder(4)
    ui:hiddenForLayout(self.hudPill)

    -- Bottom-right crisp watermark
    self.watermark=ui:text(self.app.root,brand.." • "..verTag.." • VN • ESP",0,0,340,24,14,self.colors.amber)
    ui:call(self.watermark,"SetJustification",2);self.watermark.Slot:SetZOrder(100);ui:hiddenForLayout(self.watermark)

    for _,tab in ipairs(TABS)do self.page=tab[1];self:buildPageNow()end

    -- Compact frosted floating Combat Mode pill (hidden by default: combat_button=false)
    self.combatOverlay=ui:make("CanvasPanel")
    ui:place(self.app.root,self.combatOverlay,0,0,118,34,101)
    ui:hiddenForLayout(self.combatOverlay)
    self.combatButton=self:button(ui,self.combatOverlay,"GIAO TRANH",0,0,118,34,function()
        local cfg=self.app.config.values
        if cfg.combat_button then Settings.assign(cfg,"combat_mode",not cfg.combat_mode)end
    end,false,false,{
        fontSize=11,padL=24,padR=8,normalArt="glass_combat_off",activeArt="glass_combat_on",slice=false,
    })

    for key,state in pairs(self.pages)do
        local visible={}
        for _,entry in ipairs(self.targets)do
            if not entry.pageKey or entry.pageKey==key then visible[#visible+1]=entry end
        end
        state.targets=visible
    end
    self:switchPage("esp");self:resetInput()
    self.prepared=true
end

function Menu:setOpen(value)
    local wasOpen=self.open
    self.open=value==true and self.ready==true
    if self.open and not wasOpen then self.openOpacity=0;self.widgets:call(self.frame,"SetRenderOpacity",0)end
    self.widgets:visibility(self.frame,self.open,true)
end

function Menu:text(value,x,y,width,height,size,color)
    return self.pageWidgets:text(self.content,value,x,y,width,height,size or 15,color or self.colors.white)
end

function Menu:pageButton(label,x,y,width,height,callback,opts)
    return self:button(self.pageWidgets,self.content,label,x,y,width,height,callback,true,true,opts)
end

local function formatNumber(value)
    return string.format("%.2f",value):gsub("0+$",""):gsub("%.$","")
end

function Menu:toggleTile(key,x,y,width,height,labelOverride)
    local settings=self.app.config.values
    local rarity=self.colors.rarity[key]
    local tile=self:pageButton(labelOverride or Settings.labels[key] or key,x,y,width,height or 32,function()
        Settings.assign(settings,key,not settings[key])
    end,{
        fontSize=14,circleCheck=true,dimWhenInactive=true,toggle=true,optionKey=key,
        activeAccent=rarity or self.colors.white,idleAccent=self.colors.muted,padX=6,
    })
    self.refreshers[#self.refreshers+1]=function()
        tile.optionActive=settings[key]==true
    end
    return tile
end

function Menu:switchTile(key,x,y,width,height,labelOverride)
    local settings=self.app.config.values
    local tile=self:pageButton(labelOverride or Settings.labels[key] or key,x,y,width,height or 34,function()
        Settings.assign(settings,key,not settings[key])
    end,{
        fontSize=14,pillSwitch=true,dimWhenInactive=true,toggle=true,optionKey=key,
        activeAccent=self.colors.white,idleAccent=self.colors.muted,
    })
    self.refreshers[#self.refreshers+1]=function()
        tile.optionActive=settings[key]==true
    end
    return tile
end

function Menu:choiceControl(key,x,y,width)
    local settings=self.app.config.values
    local ui=self.pageWidgets
    local label=self:text(Settings.labels[key] or key,x,y,width,20,13,self.colors.muted)
    ui:call(label,"SetAutoWrapText",false)
    local choices=Settings.choices[key]
    local gap=6
    local count=#choices
    local chipW=math.floor((width-gap*(count-1))/count)
    local chips={}
    for index,value in ipairs(choices)do
        local cx=x+(index-1)*(chipW+gap)
        local w=index==count and (x+width-cx) or chipW
        local caption=Settings.choiceLabels[value] or tostring(value)
        local chip=self:pageButton(caption,cx,y+24,w,34,function()
            Settings.assign(settings,key,value)
        end,{fontSize=count>5 and 12 or 13,dimWhenInactive=true,choice=true,optionKey=key,choiceValue=value,padX=4})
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
    local label=self:text(Settings.labels[key] or key,x,y,width-92,20,13,self.colors.soft)
    ui:call(label,"SetAutoWrapText",false)
    local valueText=self:text(formatNumber(settings[key]),x+width-92,y,92,20,13,self.colors.amber)
    ui:call(valueText,"SetJustification",2)
    local btnW,btnH=28,24
    self:pageButton("−",x,y+24,btnW,btnH,function()Settings.assign(settings,key,settings[key]-bounds[3])end,{fontSize=15,padX=2})
    self:pageButton("+",x+width-btnW,y+24,btnW,btnH,function()Settings.assign(settings,key,settings[key]+bounds[3])end,{fontSize=15,padX=2})
    local trackX,trackY,trackW,trackH=x+btnW+10,y+33,math.max(24,width-btnW*2-20),6
    self.sliders[#self.sliders+1]={key=key,pageKey=self.page,x=trackX,y=trackY-13,w=trackW,h=32}
    ui:rect(self.content,trackX,trackY,trackW,trackH,self.colors.track,2)
    local _,fillSlot=ui:rect(self.content,trackX,trackY,4,trackH,self.colors.amber,3)
    local thumb=self:artwork(ui,self.content,"glass_slider_thumb",trackX-8,trackY-6,18,18,4)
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
        local thumbX=trackX+math.max(0,math.min(trackW-4,fillW-2))
        ui:call(thumb.image.Slot,"SetPosition",self.engine:vector2(thumbX-7,trackY-6))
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

-- MOD SKIN — KIỂU B: DANH SÁCH SIÊU GỌN (7 dòng) + SHOWCASE GLASS BÊN PHẢI!
function Menu:skinCatalog()
    local ui=self.pageWidgets;local rows={};local tabButtons={};local tierButtons={};local variantRows={};local patternButtons={}
    local LIST_W,RX,RW=406,426,484
    local PAGE_ROWS=7

    -- Cột trái: Danh sách gọn
    Glass.card(self,0,0,LIST_W,492,nil,nil)
    for i,entry in ipairs({{"weapon","Vũ khí"},{"character","Nhân vật"}})do
        tabButtons[i]=self:pageButton(entry[2],14+(i-1)*192,14,186,32,function()
            self.skinTab=entry[1];self.skinPage=1;self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=13,dimWhenInactive=true,padX=6})
        tabButtons[i].tabKey=entry[1]
    end
    for i,entry in ipairs({{"normal","Skin thường"},{"special","Đặc biệt"}})do
        tierButtons[i]=self:pageButton(entry[2],14+(i-1)*192,52,186,28,function()
            if self.skinTab~="weapon"then return end
            self.skinTier=entry[1];self.skinPage=1;self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=12,dimWhenInactive=true,padX=6})
        tierButtons[i].tierKey=entry[1]
    end
    for i=1,PAGE_ROWS do
        local row={}
        local ry=90+(i-1)*49
        row.button=self:pageButton("—",14,ry,LIST_W-28,42,function()
            if not row.record then return end
            local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,row.record.id)
            self.message=result
            if ok then self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)end
        end,{fontSize=13,dimWhenInactive=true,padL=24,padR=96,justify=0,dotColor=self.colors.muted})
        row.qualityLabel=self:text("",LIST_W-112,ry+12,92,18,11,self.colors.muted)
        ui:call(row.qualityLabel,"SetJustification",2)
        row.rarity=Rarity.new(ui,row.button.content,LIST_W-28,42,self.colors,self.engine)
        rows[i]=row
    end
    self:pageButton("‹ Trước",14,442,118,34,function()
        self.skinPage=math.max(1,self.skinPage-1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=13,padX=4})
    local pager=self:text("1 / 1",140,450,126,20,13,self.colors.amber)
    ui:call(pager,"SetJustification",1)
    self:pageButton("Sau ›",274,442,118,34,function()
        self.skinPage=math.min(self.skinPages or 1,self.skinPage+1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=13,padX=4})

    -- Cột phải: Showcase Glass tinh gọn (Kiểu B!)
    local sc=Glass.card(self,RX,0,RW,492,nil,nil)
    local thumbPanel=ui:make("CanvasPanel");ui:place(sc,thumbPanel,18,18,RW-36,196,2)
    ui:rect(thumbPanel,0,0,RW-36,196,self.colors.chipBg,0)
    local thumbArts={}
    for _,name in ipairs({"gold_thumb_kim","gold_thumb_xich","gold_thumb_bang","gold_thumb_bach"})do
        local a=self:artwork(ui,thumbPanel,name,0,0,RW-36,196,1)
        a.wanted=false;thumbArts[name]=a
    end
    local showcaseRarity=Rarity.new(ui,thumbPanel,RW-36,196,self.colors,self.engine)
    local badgeBg=ui:rect(thumbPanel,12,12,102,24,self.colors.chipBg,8)
    local showcaseBadge=ui:text(thumbPanel,"CHƯA CHỌN",14,15,98,18,11,self.colors.amber)
    ui:call(showcaseBadge,"SetJustification",1);showcaseBadge.Slot:SetZOrder(9)

    local showcaseName=self:text("Chưa chọn skin",RX+18,228,RW-36,28,20,self.colors.white)
    local contextText=self:text("Đang chờ nhân vật / vũ khí",RX+18,258,RW-36,20,12,self.colors.muted)
    ui:rect(self.content,RX+18,288,RW-36,1,self.colors.divider,2)
    self:text("Trạng thái",RX+18,298,160,20,13,self.colors.muted)
    local stateVal=self:text("Sẵn sàng",RX+180,298,RW-198,20,13,self.colors.green)
    ui:call(stateVal,"SetJustification",2)
    ui:rect(self.content,RX+18,326,RW-36,1,self.colors.divider,2)
    self:text("Khôi phục gốc",RX+18,336,160,20,13,self.colors.muted)
    local restoreVal=self:text("Sẵn sàng",RX+180,336,RW-198,20,13,self.colors.soft)
    ui:call(restoreVal,"SetJustification",2)
    ui:rect(self.content,RX+18,364,RW-36,1,self.colors.divider,2)
    self:switchTile("skin_auto_apply",RX+18,376,RW-36,36)
    self:pageButton("ÁP DỤNG NGAY",RX+18,424,218,46,function()
        if self.selectedSkinId then
            local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,self.selectedSkinId)
            self.message=result;if ok then self.skinRefreshKey=nil;self.skinRefresher(true)end
        else self.message="Hãy chọn 1 skin ở danh sách bên trái" end
    end,{primary=true,fontSize=14,padX=6})
    self:pageButton("KHÔI PHỤC GỐC",RX+248,424,218,46,function()
        local _,result=self.app.skins:restore(self.app.snapshot,false,false,self.skinCategory)
        self.message=result;self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=14,padX=6})

    -- Phần cuộn dưới: Skin riêng / Biến thể + Nhập ID (giữ đủ 100% tính năng V20.18!)
    Glass.card(self,0,508,LIST_W,320,"Biến thể / Skin riêng","Chỉ hiện khi skin đang chọn có mẫu phụ")
    local variantStatus=self:text("Chưa có mẫu phụ",18,566,LIST_W-36,20,12,self.colors.amber)
    for i=1,4 do
        local vrow={}
        vrow.button=self:pageButton("—",16,594+(i-1)*42,LIST_W-32,36,function()
            if not vrow.entry then return end
            self:selectSpecialVariant(vrow.entry)
            self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=13,dimWhenInactive=true,padX=8})
        variantRows[i]=vrow
    end
    patternButtons[#patternButtons+1]=self:pageButton("‹ Mẫu",16,772,118,34,function()
        self.variantPage=math.max(1,(self.variantPage or 1)-1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=12,padX=4})
    local variantPager=self:text("1 / 1",140,780,126,20,12,self.colors.amber)
    ui:call(variantPager,"SetJustification",1)
    patternButtons[#patternButtons+1]=self:pageButton("Mẫu ›",274,772,118,34,function()
        self.variantPage=math.min(self.variantPages or 1,(self.variantPage or 1)+1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=12,padX=4})

    Glass.card(self,RX,508,RW,320,"Nhập ID & Tham số","Dán ID, chỉnh Seed/Độ mòn & khôi phục tất cả")
    ui:rect(self.content,RX+18,568,RW-36,34,self.colors.chipBg,2)
    local idLabel=self:text("ID nhập: ",RX+28,576,RW-56,20,13,self.colors.amber)
    self.refreshers[#self.refreshers+1]=function()ui:setText(idLabel,"ID nhập: "..self.idText)end
    self:pageButton("Dán ID",RX+18,610,144,34,function()self:pasteId()end,{fontSize=13,padX=4})
    self:pageButton("Áp dụng ID",RX+170,610,144,34,function()
        local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,self.idText)
        self.message=result;if ok then self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)end
    end,{primary=true,fontSize=13,padX=4})
    self:pageButton("Khôi phục hết",RX+322,610,144,34,function()
        local _,result=self.app.skins:restore(self.app.snapshot,true,false)
        self.message=result;self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=12,padX=4})
    for i,entry in ipairs({{"Seed −","seed",-1},{"Seed +","seed",1},{"Mòn −","wear",-.1},{"Mòn +","wear",.1}})do
        patternButtons[#patternButtons+1]=self:pageButton(entry[1],RX+18+(i-1)*114,654,106,32,function()
            if self.skinCategory~="character"then self:adjustSkin(entry[2],entry[3]);self.skinRefreshKey=nil;self.skinRefresher(true)end
        end,{fontSize=12,padX=2})
    end
    for i,key in ipairs({"1","2","3","4","5","6","7","8","9","Xóa","0","⌫"})do
        self:pageButton(key,RX+18+((i-1)%6)*76,698+math.floor((i-1)/6)*44,68,36,function()
            if key=="Xóa"then self.idText=""elseif key=="⌫"then self.idText=self.idText:sub(1,-2)
            elseif #self.idText<19 then self.idText=self.idText..key end
        end,{fontSize=14,padX=2})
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
        self.skinPages=math.max(1,math.ceil(#list/PAGE_ROWS));self.skinPage=math.max(1,math.min(self.skinPages,self.skinPage))
        if isCharacter then
            ui:setText(contextText,message or("Nhân vật ID "..tostring(owner or "Đang chờ").." • "..#list.." skin"))
        else
            local heldKind=category=="knife" and "Dao" or "Súng"
            local heldName=owner and self.app.catalog:itemName(owner) or ""
            local prefix=heldName~="" and heldName or (heldKind.." "..tostring(owner or "Chưa cầm"))
            ui:setText(contextText,message or(prefix.." • "..normalCount.." thường | "..specialCount.." đặc biệt"))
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
        local activeRecord=nil
        for i,row in ipairs(rows)do
            local record=list[(self.skinPage-1)*PAGE_ROWS+i];row.record=record
            row.button.disabled=record==nil
            ui:call(row.button.button,"SetIsEnabled",record~=nil)
            local isSel=record~=nil and saved~=nil and saved.id==record.id
            row.button.optionActive=isSel
            if isSel then activeRecord=record end
            ui:setText(row.button.text,record and record.name or "—")
            local q=record and self.app.catalog:itemQuality(record.id) or nil
            row.rarity:set(record and record.id or nil,q,row.qualityLabel)
            local dotCol=(q and self.colors.rarity[RARITY_KEYS[q]]) or self.colors.muted
            if row.button.dotRect then ui:call(row.button.dotRect,"SetBrushColor",record and dotCol or self.colors.track) end
        end
        -- Cập nhật Showcase bên phải (Kiểu B)
        local scRec=activeRecord or (saved and not isCharacter and owner and self.app.catalog:find(category,saved.id,owner)) or nil
        self.selectedSkinId=scRec and scRec.id or (saved and saved.id or nil)
        local scId=self.selectedSkinId
        local scQ=scId and self.app.catalog:itemQuality(scId) or nil
        showcaseRarity:set(scId,scQ,showcaseBadge)
        ui:visibility(badgeBg,scId~=nil,false)
        local chosenThumb=(scQ and RARITY_THUMBS[scQ]) or "gold_thumb_kim"
        for tname,art in pairs(thumbArts)do
            art.wanted=(scId~=nil and tname==chosenThumb)
            ui:visibility(art.image,art.applied and art.wanted,false)
        end
        ui:setText(showcaseName,scRec and scRec.name or (scId and ("Skin ID "..scId) or "Chưa chọn skin"))
        ui:setText(stateVal,scId and ("Đang chọn • ID "..scId) or "Chưa chọn")
        ui:setText(restoreVal,scId and "Sẵn sàng" or "—")

        local subList={}
        if scRec and not isCharacter then
            local rawVariants=self.app.catalog:variants("all",scRec.id) or {}
            if #rawVariants>0 then
                subList[1]={kind="default",id=0,name="Mặc định (bản gốc skin)"}
                for _,v in ipairs(rawVariants)do subList[#subList+1]=v end
            end
        end
        self.variantPages=math.max(1,math.ceil(#subList/4))
        self.variantPage=math.max(1,math.min(self.variantPages,self.variantPage or 1))
        ui:setText(variantPager,self.variantPage.." / "..self.variantPages)
        ui:setText(variantStatus,isCharacter and "Tab Nhân vật không có mẫu phụ" or (#subList>0 and ((#subList-1).." mẫu phụ (chạm để đổi)") or "Skin hiện tại chưa có mẫu phụ"))
        for i,vrow in ipairs(variantRows)do
            local entry=subList[(self.variantPage-1)*4+i];vrow.entry=entry
            vrow.button.disabled=isCharacter or entry==nil
            ui:call(vrow.button.button,"SetIsEnabled",not vrow.button.disabled)
            local isActive=false
            if entry and saved then
                if entry.kind=="default" then isActive=(saved.color or 0)==0 and (saved.mystical or 0)==0
                elseif entry.kind=="color" then isActive=(saved.color or 0)==entry.id
                elseif entry.kind=="mystical" then isActive=(saved.mystical or 0)==entry.id end
            end
            vrow.button.optionActive=isActive
            ui:setText(vrow.button.text,entry and entry.name or "—")
        end
        ui:flushFits(32)
    end
    self.skinRefresher(true)
    return 848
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
    local hdr=Glass.HEADERS[key]
    if hdr and self.headerTitle then
        self.widgets:setText(self.headerTitle,hdr[1])
        self.widgets:setText(self.headerSub,hdr[2])
    end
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
    local height=self.page=="skins" and self:skinCatalog() or Glass.build(self)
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
    for _,slider in ipairs(self.sliders)do
        if slider.pageKey==self.page then
            local sx=self.left+(BODY_LEFT+slider.x)*self.scale
            local sy=self.top+(BODY_TOP+slider.y-(self.scrollOffset or 0))*self.scale
            if x>=sx and x<=sx+slider.w*self.scale and y>=sy and y<=sy+slider.h*self.scale then
                local page=self.page;local bounds=Settings.limits[slider.key]
                return{immediate=true,update=function(px)
                    if not self.open or self.page~=page or self.building then return end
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
    self.scale=math.min(projection.width*.94/FRAME_WIDTH,projection.height*.90/FRAME_HEIGHT)
    self.left=projection.originX+(projection.width-FRAME_WIDTH*self.scale)/2
    self.top=projection.originY+(projection.height-FRAME_HEIGHT*self.scale)/2
    if self.layoutScale==self.scale and self.layoutLeft==self.left and self.layoutTop==self.top then return end
    self.layoutScale,self.layoutLeft,self.layoutTop=self.scale,self.left,self.top
    self.widgets:call(self.frame,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.frame,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.frame.Slot,"SetPosition",self.engine:vector2(self.left,self.top))
    self.widgets:call(self.fpsHud,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.fpsHud,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.fpsHud.Slot,"SetPosition",self.engine:vector2(projection.originX+20*self.scale,projection.originY+14*self.scale))
    if self.launchDragged and self.launchLeft and self.launchTop then
        local w=LAUNCH_SIZE*self.scale
        local minX=projection.originX+4*self.scale;local minY=projection.originY+4*self.scale
        local maxX=math.max(minX,projection.originX+projection.width-w-4*self.scale)
        local maxY=math.max(minY,projection.originY+projection.height-w-4*self.scale)
        self.launchLeft=math.max(minX,math.min(maxX,self.launchLeft))
        self.launchTop=math.max(minY,math.min(maxY,self.launchTop))
    else
        self.launchLeft=projection.originX+20*self.scale;self.launchTop=projection.originY+44*self.scale
    end
    self.widgets:call(self.launcher,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.launcher,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.launcher.Slot,"SetPosition",self.engine:vector2(self.launchLeft,self.launchTop))
    self.widgets:call(self.combatOverlay,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.combatOverlay,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    local pillLeft=projection.originX+(projection.width-248*self.scale)/2
    self.widgets:call(self.hudPill,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.hudPill,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.hudPill.Slot,"SetPosition",self.engine:vector2(pillLeft,projection.originY+12*self.scale))
    self.widgets:call(self.watermark,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.watermark,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.watermark.Slot,"SetPosition",self.engine:vector2(
        projection.originX+projection.width-354*self.scale,
        projection.originY+projection.height-32*self.scale))
end

function Menu:updateCombatButton()
    local cfg,entry=self.app.config.values,self.combatButton
    entry.disabled=not cfg.combat_button
    self.widgets:visibility(self.combatOverlay,cfg.combat_button,true)
    if entry.disabled then return end
    local r,scale=entry.rect,self.scale
    local x=self.launchLeft+(LAUNCH_SIZE+8)*scale
    if x+entry.w*scale>self.app.projection.originX+self.app.projection.width then
        x=self.launchLeft-(entry.w+8)*scale
    end
    local y=self.launchTop+(LAUNCH_SIZE-entry.h)*scale/2
    if r.x~=x or r.y~=y or r.w~=entry.w*scale then
        r.x,r.y,r.w,r.h=x,y,entry.w*scale,entry.h*scale
        self.widgets:call(self.combatOverlay.Slot,"SetPosition",self.engine:vector2(x,y))
    end
    if entry.lit~=cfg.combat_mode then
        entry.lit=cfg.combat_mode
        self.widgets:setText(entry.text,entry.lit and "HIỆN BOT+ĐỒ" or "GIAO TRANH")
        self.widgets:textColor(entry.text,entry.lit and self.colors.darkInk or self.colors.white)
        entry.activeArt.wanted=entry.lit==true
        entry.normalArt.wanted=not entry.lit or not entry.activeArt.applied
        self.widgets:visibility(entry.normalArt.image,entry.normalArt.applied and entry.normalArt.wanted,false)
        self.widgets:visibility(entry.activeArt.image,entry.activeArt.applied and entry.lit,false)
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
        self.readyText="Sẵn sàng  •  "..brand.." "..version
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
        self.openOpacity=math.min(1,(self.openOpacity or 0)+delta/0.14)
        self.widgets:call(self.frame,"SetRenderOpacity",self.openOpacity)
    end
    self:applyScroll();local scroll=self.scrollOffset or 0
    local state=self.pages[self.page]
    local targets=state.targets
    if self.hitPage~=self.page or self.hitScroll~=scroll or self.hitScale~=self.scale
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
        self.hitPage,self.hitScroll,self.hitScale,self.hitLeft,self.hitTop=self.page,scroll,self.scale,self.left,self.top
    end
    if self.input then self.input.tick(delta) end
    for _,refresh in ipairs(self.refreshers) do refresh() end
    for _,entry in ipairs(targets)do
        if entry~=self.launchButton and entry~=self.combatButton then
            local active=entry.navKey==self.page or entry.optionActive==true
                or (entry.hover==true and not entry.navKey and not entry.toggle and not entry.choice)
            if entry.lit~=active then
                if not entry.transparent then
                    local fill=(entry.primary or active) and self.colors.amber or self.colors.button
                    entry.widgets:tintPanel(entry.face,fill)
                end
                local ink
                if entry.primary or (active and not entry.transparent) then ink=self.colors.darkInk
                elseif active and (entry.circleCheck or entry.pillSwitch) then ink=entry.activeAccent
                elseif entry.disabled then ink=self.colors.muted
                elseif entry.dimWhenInactive then ink=self.colors.soft
                else ink=self.colors.white end
                entry.widgets:textColor(entry.text,ink)
                entry.lit=active
            end
            if entry.circleCheck then
                entry.checkOnArt.wanted=active;entry.checkOffArt.wanted=not active
                entry.widgets:visibility(entry.checkOnArt.image,entry.checkOnArt.applied and active,false)
                entry.widgets:visibility(entry.checkOffArt.image,entry.checkOffArt.applied and not active,false)
            end
            if entry.pillSwitch then
                entry.switchOnArt.wanted=active;entry.switchOffArt.wanted=not active
                entry.widgets:visibility(entry.switchOnArt.image,entry.switchOnArt.applied and active,false)
                entry.widgets:visibility(entry.switchOffArt.image,entry.switchOffArt.applied and not active,false)
            end
            if entry.navBgArt then
                entry.navBgArt.wanted=active
                entry.iconOnArt.wanted=active;entry.iconOffArt.wanted=not active
                entry.widgets:visibility(entry.navBgArt.image,entry.navBgArt.applied and active,false)
                entry.widgets:visibility(entry.iconOnArt.image,entry.iconOnArt.applied and active,false)
                entry.widgets:visibility(entry.iconOffArt.image,entry.iconOffArt.applied and not active,false)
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
