package.path="./?.lua;"..package.path
local fixture=dofile("tests/game_fixture.lua")
local Engine=require("nvhmod.engine.bridge")
local Widgets=require("nvhmod.ui.widgets")
local Projection=require("nvhmod.engine.projection")
local Resources=require("nvhmod.runtime.resources")
local Entities=require("nvhmod.engine.entities")
local Renderer=require("nvhmod.ui.renderer")
local Items=require("nvhmod.features.items")
local Catalog=require("nvhmod.engine.skin_catalog")
local Settings=require("nvhmod.settings")
local App=require("nvhmod.app")
local checks=0;local function check(value,message)checks=checks+1;assert(value,message)end
local function ready(e,app)
    for _=1,600 do e.frames(1);if app.runtime.ready and not app.menu.building then e.frames(2);return end end
    error(app.lastError or "UI did not finish building")
end
local e=fixture();local app=App.new(e,{});app:start();ready(e,app)
for _,entry in ipairs(app.menu.targets)do
    local caption=entry.text:GetText()
    check(caption~="BẬT"and caption~="TẮT","direct toggle tiles never spawn side BẬT/TẮT buttons")
end
for _,entry in ipairs(app.menu.targets)do if entry.navKey=="esp"then entry.button.OnClicked:emit();break end end
ready(e,app);check(app.menu.page=="esp","ESP tab activates")
local espToggle;for _,entry in ipairs(app.menu.targets)do if entry.pageKey=="esp"and entry.optionKey=="esp"then espToggle=entry;break end end
check(espToggle~=nil and espToggle.text:GetText()=="Bật ESP"and espToggle.optionActive==true,"ESP master toggle is a direct feature-name tile")
espToggle.button.OnClicked:emit();e.frames(2)
check(app.config.values.esp==false and espToggle.optionActive==false,"clicking feature-name tile toggles setting off directly")
espToggle.button.OnClicked:emit();e.frames(2)
check(app.config.values.esp==true and espToggle.optionActive==true,"clicking feature-name tile toggles setting back on")
for _,entry in ipairs(app.menu.targets)do if entry.navKey=="aim"then entry.button.OnClicked:emit();break end end
ready(e,app)
local chestChip;for _,entry in ipairs(app.menu.targets)do if entry.pageKey=="aim"and entry.optionKey=="aim_part"and entry.text:GetText()=="Ngực"then chestChip=entry;break end end
check(chestChip~=nil,"segmented choice chip renders direct option label")
chestChip.button.OnClicked:emit();e.frames(2)
check(app.config.values.aim_part=="chest"and chestChip.optionActive==true,"clicking segmented choice selects value in one tap")
for _,entry in ipairs(app.menu.targets)do if entry.navKey=="fps"then entry.button.OnClicked:emit();break end end
ready(e,app)
local fpsChip;for _,entry in ipairs(app.menu.targets)do if entry.pageKey=="fps"and entry.optionKey=="fps"and entry.text:GetText()=="165"then fpsChip=entry;break end end
check(fpsChip~=nil,"FPS tab renders direct numeric choice chips")
fpsChip.button.OnClicked:emit();e.frames(2)
check(app.config.values.fps==165 and fpsChip.optionActive==true,"FPS direct chip selects target FPS in one tap")
local allText={};for _,widget in ipairs(e.widgets)do if widget.kind=="TextBlock"and widget.text then allText[widget.text]=true end end
for _,heading in ipairs({"HIỂN THỊ","KÍCH THƯỚC","CHẾ ĐỘ NGẮM","TÔ MÀU NHÂN VẬT","GIỚI HẠN FPS"})do
    check(allText[heading],"UTF-8 uppercase section heading renders cleanly: "..heading)
end
for _,entry in ipairs(app.menu.targets)do if entry.navKey=="skins"then entry.button.OnClicked:emit();break end end
ready(e,app);check(app.menu.page=="skins"and app.menu.scrollMax>0,"MOD SKIN page has a real scroll extent")
local delegates=e.classes.DFMGameHudDelegates.Get(e.instance)
local function pointer(x,y)return{GetScreenSpacePosition=function()return e.FVector2D(x,y)end,GetPointerIndex=function()return 0 end}end
local toggle;for _,entry in ipairs(app.menu.targets)do if entry.pageKey=="skins"and entry.optionKey=="skin_auto_apply"then toggle=entry;break end end
check(toggle~=nil,"MOD SKIN auto-apply control is a direct scrolling toggle tile")
local dragBtn;for _,entry in ipairs(app.menu.targets)do if entry.pageKey=="skins"and entry.scrolling and entry.y>100 and entry.y<550 then dragBtn=entry;break end end
check(dragBtn~=nil,"MOD SKIN has visible scrolling buttons in initial viewport")
local x,y=dragBtn.rect.x+dragBtn.rect.w/2,dragBtn.rect.y+dragBtn.rect.h/2
local beforeTier=app.menu.skinTier
delegates.OnHandleMouseButtonDownEvent:emit(pointer(x,y))
delegates.OnHandleMouseMoveEvent:emit(pointer(x,y-75))
check((app.menu.pendingScroll or 0)>0 and app.menu.scrollOffset==0,"native drag callback only queues scroll work")
e.frames(1);check(app.menu.scrollOffset>0 and app.menu.contentSlot.Position.Y==-app.menu.scrollOffset,"queued drag moves the clipped content Canvas")
delegates.OnHandleMouseButtonUpEvent:emit(pointer(x,y-75));dragBtn.button.OnClicked:emit();e.frames(2)
check(app.menu.skinTier==beforeTier,"dragging from a button cannot accidentally trigger a click")
local top=app.menu.top+app.menu.bodyTop*app.menu.scale;local height=app.menu.bodyHeight*app.menu.scale;local trackX=app.menu.left+(app.menu.scrollTrackX+4)*app.menu.scale
delegates.OnHandleMouseButtonDownEvent:emit(pointer(trackX,top+height));e.frames(1)
delegates.OnHandleMouseButtonUpEvent:emit(pointer(trackX,top+height));e.frames(1)
check(math.abs(app.menu.scrollOffset-app.menu.scrollMax)<.001,"custom scrollbar reaches the bottom")
delegates.OnHandleMouseButtonDownEvent:emit(pointer(trackX,top));e.frames(1)
delegates.OnHandleMouseButtonUpEvent:emit(pointer(trackX,top));e.frames(1)
check(app.menu.scrollOffset==0,"custom scrollbar returns to the top")
local touch={down=false,x=0,y=0}
e.controller.GetInputTouchState=function(_,finger)if finger==0 then return touch.x,touch.y,touch.down end;return 0,0,false end
touch.x=app.menu.left+650*app.menu.scale;touch.y=top+height*.7;touch.down=true;e.frames(1)
touch.y=touch.y-90;e.frames(1);touch.down=false;e.frames(1)
check(app.menu.scrollOffset>0,"touch polling scrolls even without mouse delegates")
check(app.menu.body.kind=="CanvasPanel"and app.menu.body.SetClipping_args[1]==1,"scroll viewport explicitly clips off-screen controls")
check(app.menu.input.diagnostics().drags>=2,"actual drag gestures are recorded")
for _,widget in ipairs(e.widgets)do if widget.kind=="TextBlock"then check(not widget.invalidTextColor,"all captions use FSlateColor instead of an accepted-but-invalid LinearColor")end end
app:stop()

local engine=Engine.new(e);local projection=Projection.new(engine)
local rootGeometry={GetLocalSize=function()return e.FVector2D(3082.6667480469,1011.9047851562)end,
    AbsoluteToLocal=function(_,p)return e.FVector2D(p.X/.75,p.Y/.75)end}
projection.root={GetCachedGeometry=function()return rootGeometry end}
e.classes.WidgetLayoutLibrary={GetViewportSize=function()return e.FVector2D(2312,1080)end,GetViewportScale=function()return .75 end,
    GetViewportWidgetGeometry=function()return{LocalToAbsolute=function(_,p)return e.FVector2D(p.X*.75,p.Y*.75)end}end}
projection:update({world=e.world,controller=e.controller})
check(math.abs(projection.rootHeight-1011.9047851562)<.001 and math.abs(projection.height-1440)<.001,"phone's constrained template height does not shrink the usable viewport")
check(math.abs(projection.centerY*.75-540)<.001,"FOV center aligns with the real 1080px viewport, not the template midpoint")

local widgets=Widgets.new(engine);local text=widgets:make("TextBlock");widgets:setText(text,"TRANG CHỦ")
widgets:font(text,40)
text.GetDesiredSize=function()return e.FVector2D(text.Font.Size*10,text.Font.Size*2)end
widgets:fitText(text,180,36);widgets:flushFits(1)
check(text.Font.Size<=18 and text.RenderScale.X==1,"measured oversized native fonts fit into their actual control bounds")
local invalid=widgets:make("TextBlock");invalid:SetColorAndOpacity(e.FLinearColor(1,1,1,1))
check(invalid.invalidTextColor,"test reproduces a native call that succeeds but paints magenta")
widgets:textColor(invalid,e.FLinearColor(1,1,1,1))
check(not invalid.invalidTextColor and invalid.textColor.R==1 and invalid.textColor.G==1,"typed color path repairs the reproduced magenta failure")
widgets:destroy()

local timed=fixture();local timeEngine=Engine.new(timed);local simulated=0;local originalClock=os.clock
local protected,message=pcall(function()
    os.clock=function()return simulated end
    timed.slua.Array=function()return{Add=function()simulated=simulated+.00005 end}end
    timed.classes.LuaResourceConverter={ConvertTextureFromBin=function()return{}end}
    local resources=Resources.new(timeEngine,{logo=string.rep("x",2048)})
    resources:texture("logo");resources:tick(.001)
    check(resources.maxSliceMs<=2,"slow native byte insertion is bounded instead of processing a fixed 2048-call burst")
    check(resources.tasks.logo~=nil,"slow texture construction yields without blocking the whole frame")
    resources:stop()
end)
os.clock=originalClock;assert(protected,message)

local load=fixture();local growing=App.new(load,{});growing:start();local maxGrowth=0
for _=1,600 do local beforeCount=#load.widgets;load.frames(1);maxGrowth=math.max(maxGrowth,#load.widgets-beforeCount)end
check(growing.runtime.ready and maxGrowth<=110,"whole UI is built in bounded batches instead of one large allocation burst")
growing:stop()
local metadata=fixture();local entities=Entities.new(Engine.new(metadata));local snapshot={world=metadata.world,character=metadata.character}
for i=1,192 do metadata.enemies[i]=metadata.makeActor("Enemy"..i,1000+i,0,false,2)end
for _=1,18 do entities:update(snapshot,.05);check(entities.metadataUpdates<=12,"large matches have bounded metadata refresh work")end
for _,actor in ipairs(metadata.enemies)do check(entities.metadata[actor]~=nil,"round-robin metadata reaches every actor instead of starving later entries")end
local healthActor={GetHealth=function()return 150 end,GetHealthMAX=function()return 200 end}
local hp,maximum=entities:health(healthActor);check(hp==150 and maximum==200,"health uses the original game's GetHealthMAX binding")
local calls=0;local fname={ToString=function()return"spine_03"end}
metadata.classes.KismetTextLibrary={Conv_TextToString=function()calls=calls+1;error("FName is not FText")end}
check(entities.engine:name(fname)=="spine_03"and calls==0,"bone names never cross the incompatible FText conversion path")
local paint=Widgets.new(entities.engine);local draw=Renderer.new(paint,paint:make("CanvasPanel"));draw:beginFrame()
for i=1,100 do draw:line(i,0,i,100,metadata.FLinearColor(1,1,1,1))end
check(draw.created<=8,"cold ESP drawing cannot allocate 128 native widgets in one frame")
local itemProjection=Projection.new(entities.engine);itemProjection:update({world=metadata.world,controller=metadata.controller})
local items=Items.new(entities.engine,entities,itemProjection,draw,Catalog.new(entities.engine))
for i=1,80 do
    local pickup={PickupItemInfo={ItemId=4001,Name="Vật phẩm",Price=20000,Quality=1},
        GetName=function()return"InventoryPickup"end,K2_GetActorLocation=function()return metadata.FVector(i*10,0,0)end}
    metadata.pickups[i]=pickup
end
local settings=Settings.new();settings.loot=true;settings.loot_min_value=0
for _=1,12 do draw:beginFrame();items:update(snapshot,settings,.05);draw:endFrame();check(items.metadataUpdates<=8,"loot metadata also has a bounded per-frame budget")end
for _,actor in ipairs(metadata.pickups)do check(items.cache[actor]~=nil,"loot scan eventually describes all pickups")end
check(#items.visible<=32,"loot drawing respects its visible-label limit")
paint:destroy()
print("Readable interaction/performance PASS: "..checks.." assertions; real drag/thumb/poll, magenta struct mismatch, measured font fit, phone geometry, time/creation/metadata budgets and health/FName bindings")
