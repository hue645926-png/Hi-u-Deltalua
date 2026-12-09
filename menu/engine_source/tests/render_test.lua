package.path="./?.lua;"..package.path
local fixture=dofile("tests/game_fixture.lua")
local Engine=require("nvhmod.engine.bridge")
local Widgets=require("nvhmod.ui.widgets")
local Renderer=require("nvhmod.ui.renderer")
local Projection=require("nvhmod.engine.projection")
local App=require("nvhmod.app")
local checks=0
local function check(value,message)checks=checks+1;assert(value,message)end
local function near(a,b)return math.abs(a-b)<1e-5 end
local e=fixture();local engine=Engine.new(e);local widgets=Widgets.new(engine)
local root=widgets:make("CanvasPanel");local renderer=Renderer.new(widgets,root)
local function endpoints(item)
    local p,s=item.slot.Position,item.slot.Size
    local angle=math.rad(assert(item.widget.angle,"native angle was never assigned"))
    return p.X,p.Y+s.Y/2,p.X+s.X*math.cos(angle),p.Y+s.Y/2+s.X*math.sin(angle)
end
renderer:beginFrame()
for _,segment in ipairs({{10,20,110,120},{110,120,30,240},{30,240,30,20},{30,20,10,20}})do
    renderer:line(segment[1],segment[2],segment[3],segment[4],e.FLinearColor(1,0,0,1),2)
    local a,b,c,d=endpoints(renderer.pools.line[renderer.used.line])
    check(near(a,segment[1])and near(b,segment[2])and near(c,segment[3])and near(d,segment[4]),"native transformed line endpoints match both world-projected joints")
end
check(renderer.pools.line[1].widget.SetRenderAngle==nil,"fixture rejects nonexistent SetRenderAngle")
for _=1,20 do renderer:beginFrame();renderer:circle(640,360,145,e.FLinearColor(1,0,0,1));renderer:endFrame()end
local count=renderer.used.line
check(count>=64 and count<=128,"circle has a bounded smooth polygon budget")
for index=1,count do
    local x1,y1,x2,y2=endpoints(renderer.pools.line[index])
    local nx,ny=endpoints(renderer.pools.line[index%count+1])
    check(near(x2,nx)and near(y2,ny),"circle segments join, including closing edge")
    check(near(math.sqrt((x1-640)^2+(y1-360)^2),145),"FOV vertex stays on requested radius")
end
renderer:beginFrame()
for i=1,8 do renderer:label("BOT • 34m",600,300,e.FLinearColor(1,1,1,1),20)end
for i,a in ipairs(renderer.labelRects)do for j,b in ipairs(renderer.labelRects)do
    if i~=j then check(not(a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y),"label placement never overlaps an accepted label")end
end end
check(renderer.labelsSkipped>0,"dense labels have a bounded stack instead of unlimited overdraw")
-- Verify fixed uniform font size, identical row height, RenderScale=(1,1), and upward head stacking across short & long labels.
renderer:beginFrame()
local okShort,yShort,hShort=renderer:label("45m",300,200,e.FLinearColor(1,1,1,1),18,420,-1)
local okLong,yLong,hLong=renderer:label("[2] ChiếnBinhDài • 185m",300,200,e.FLinearColor(1,1,1,1),18,420,-1)
renderer:endFrame()
check(okShort and okLong and hShort==hLong and yLong<yShort,"above-head labels stack upward with identical row height")
local w1,w2=renderer.pools.text[1].widget,renderer.pools.text[2].widget
check(w1.Font.Size==18 and w2.Font.Size==18,"near/far and short/long ESP labels lock identical font size without shrinking")
check(w1.RenderScale.X==1 and w1.RenderScale.Y==1 and w2.RenderScale.X==1 and w2.RenderScale.Y==1,"ESP labels stay at 1:1 RenderScale")

local projection=Projection.new(engine)
local geometry={GetLocalSize=function()return e.FVector2D(800,400)end,
    AbsoluteToLocal=function(_,p)return e.FVector2D((p.X-120)/2,(p.Y-64)/2)end}
projection.root={GetCachedGeometry=function()return geometry end}
e.classes.WidgetLayoutLibrary={GetViewportSize=function()return e.FVector2D(1600,800)end,GetViewportScale=function()return 2 end,
    GetViewportWidgetGeometry=function()return{LocalToAbsolute=function(_,p)return e.FVector2D(p.X*1.5+20,p.Y*1.5+14)end}end,
    ProjectWorldLocationToWidgetPosition=function(_,_,out)out.X=300;out.Y=200;return true end}
projection:update({world=e.world,controller=e.controller})
local p=projection:world(e.FVector(1,2,3))
check(near(p.x,175)and near(p.y,125)and projection.mode=="widget_geometry_affine","projection converts through viewport absolute geometry into the actual Canvas")
check(projection.rootWidth==800 and projection.rootHeight==400 and projection.width==600 and projection.height==300,"FOV center and ESP use the same measured Canvas size")
e.classes.WidgetLayoutLibrary.ProjectWorldLocationToWidgetPosition=function()return true,e.FVector2D(300,200)end
p=projection:world(e.FVector(1,2,3));check(near(p.x,175)and near(p.y,125),"returned SLua out vector matches mutated-out binding")
e.classes.WidgetLayoutLibrary.ProjectWorldLocationToWidgetPosition=function()return e.FVector2D(300,200),true end
p=projection:world(e.FVector(1,2,3));check(near(p.x,175)and near(p.y,125),"alternate reflected return ordering is normalized")
e.classes.WidgetLayoutLibrary.GetViewportWidgetGeometry=nil
e.classes.WidgetLayoutLibrary.ProjectWorldLocationToWidgetPosition=nil
e.controller.ProjectWorldLocationToScreen=function(_,_,out)out.X=600;out.Y=400;return true end
projection:update({world=e.world,controller=e.controller});p=projection:world(e.FVector(1,2,3))
check(near(p.x,300)and near(p.y,200),"pixel projection fallback removes DPI exactly once")
e.controller.ProjectWorldLocationToScreen=function()return true end
check(projection:world(e.FVector(1,2,3))==nil and projection.error=="PROJECT_OUTPUT_MISSING","missing native output cannot draw all actors at a fake zero coordinate")

local game=fixture();local assets={}
for _,name in ipairs({"logo","cyber_shell","cyber_core","cyber_overview","cyber_stat","cyber_card","cyber_actions_panel","cyber_nav","cyber_selection","cosmic_hex","cosmic_check_on","cosmic_check_off","cosmic_hud_pill"})do
    local f=assert(io.open("assets/"..name..".png","rb"));assets[name]=f:read("*a");f:close()
end
local app=App.new(game,assets);app:start();check(game.waitReady(app),"complete preflight finishes before display")
check(app.runtime.ready and app.lastError==nil,"cyber skin mounts under the real readable runtime")
check(app.menu.frame.Slot.Size.X==1280 and app.menu.frame.Slot.Size.Y==850,"shell uses the menu's design dimensions")
check(near(app.menu.scale*1280/app.projection.width,.56),"menu fills the intended ergonomic viewport proportion without double-DPI shrink")
local found={}
for _,w in ipairs(game.widgets)do if w.text then found[w.text]=true end end
for _,label in ipairs({"TỔNG QUAN TRANG CHỦ","THAO TÁC NHANH","CÀI ĐẶT VẼ","CÀI ĐẶT VẬT PHẨM","QUẢN LÝ CẤU HÌNH","ẨN CỬA SỔ NỔI"})do check(found[label],"legacy home label exists: "..label)end
check(app.menu.launchLogo.applied and app.menu.logo.Brush.ResourceObject~=nil,"logo is assigned with the real two-argument texture API")
check(app.menu.logoPlaceholder.visibility==1,"successful round logo hides text fallback without a white Image")
for _,entry in ipairs(app.menu.art)do check(entry.applied,"main-shell artwork resolves without native image errors")end
app:stop()
print("Readable render PASS: "..checks.." assertions; transformed endpoints, closed FOV, label collisions, geometry/DPI, SLua returns and legacy cyber assets")
