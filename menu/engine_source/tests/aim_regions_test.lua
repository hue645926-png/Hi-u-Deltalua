package.path="./?.lua;"..package.path
local Aim=require("nvhmod.features.aim")
local Engine=require("nvhmod.engine.bridge")
local Entities=require("nvhmod.engine.entities")
local Settings=require("nvhmod.settings")
local fixture=dofile("tests/game_fixture.lua")
local checks=0
local function check(v,m)checks=checks+1;assert(v,m)end
local e=fixture();local traceCalls,losCalls=0,0
local visibility=function()return false end
e.classes.ETraceTypeQuery={Visibility=1};e.classes.EDrawDebugTrace={None=0}
e.classes.KismetSystemLibrary.LineTraceSingle=function(world,origin,dest,channel,complex,ignored,draw,outHit,ignoreSelf)
    check(world==e.world and channel==1 and complex==false and draw==0 and ignoreSelf==true,"per-point trace uses local world and verified argument layout")
    traceCalls=traceCalls+1;outHit.Actor=nil
    local seen=visibility(dest)
    if seen==nil then return nil end
    if seen then return false end
    outHit.Actor={wall=true};return true
end
e.controller.LineOfSightTo=function()losCalls=losCalls+1;return true end
local engine=Engine.new(e);local entities=Entities.new(engine)
entities.part=function(_,actor,part)return actor.points and actor.points[part]end
local projection={centerX=0,centerY=0,world=function(_,p)return{x=p.X,y=p.Z}end}
local aim=Aim.new(engine,entities,projection,{circle=function()end})
local settings=Settings.new();settings.aim_part="exposed";settings.aim_radius=100
local actor={points={head={X=0,Y=100,Z=60},neck={X=1,Y=100,Z=45},chest={X=2,Y=100,Z=30},
    abdomen={X=3,Y=100,Z=10},pelvis={X=4,Y=100,Z=0},
    leftUpperArm={X=5,Y=100,Z=25},rightUpperArm={X=6,Y=100,Z=25},
    leftForearm={X=7,Y=100,Z=15},rightForearm={X=8,Y=100,Z=15},
    leftHand={X=9,Y=100,Z=5},rightHand={X=10,Y=100,Z=5},
    leftThigh={X=11,Y=100,Z=-20},rightThigh={X=12,Y=100,Z=-20},
    leftCalf={X=13,Y=100,Z=-40},rightCalf={X=14,Y=100,Z=-40},
    leftFoot={X=15,Y=100,Z=-60},rightFoot={X=16,Y=100,Z=-60}}}
local record={actor=actor,position={X=0,Y=100,Z=0},distance=10,health=100,bot=false,teammate=false}
local snapshot={world=e.world,character=e.character,controller=e.controller,weapon=e.weapon}
local function select(records)
    aim.clock=aim.clock+.016
    local calls=traceCalls
    local result=aim:select(snapshot,records or{record},settings)
    check(traceCalls-calls<=8 and aim.regionQueries<=8 and aim.regionProjects<=32,"region checks stay within per-frame native budget")
    return result
end
local function find(part)
    local found
    for _=1,6 do found=select();if found then break end end
    check(found and found.part==part,"only exposed "..part.." is selected")
    return found
end
for _,part in ipairs({"head","neck","leftFoot","leftHand","rightCalf"})do
    local point=actor.points[part]
    visibility=function(p)return p.X==point.X and p.Z==point.Z end
    local target=find(part)
    check(target.point==point,"selection keeps the exact bone point for prediction")
end
check(losCalls==0,"exposed mode never substitutes whole-actor LineOfSightTo")
visibility=function()return false end
check(select()==nil,"closing cover invalidates a held region immediately")
visibility=function()return nil end
check(select()==nil and aim.regionStatus:find("API"),"unknown trace never claims a body region is exposed")
settings.aim_visible=false
check(select()==nil,"exposed mode still requires trace confirmation with generic visibility toggle off")
local trace=e.classes.KismetSystemLibrary.LineTraceSingle
e.classes.KismetSystemLibrary.LineTraceSingle=nil
check(select()==nil and losCalls==0,"missing point trace cannot fall back to actor visibility")
e.classes.KismetSystemLibrary.LineTraceSingle=trace
visibility=function()return true end
settings.aim_part="neck"
local target=select()
check(target and target.part=="neck" and target.point==actor.points.neck,"neck mode uses the real neck bone")
local neck=actor.points.neck;actor.points.neck=nil
check(select()==nil,"missing neck bone does not silently aim at chest")
actor.points.neck=neck
settings.aim_part="legs"
target=select()
check(target and target.part:find("Thigh"),"leg mode chooses the leg point nearest the crosshair")
local points=actor.points;actor.points={head=points.head}
check(select()==nil,"missing leg bones never fall back to the torso")
actor.points=points
settings.aim_part="head"
check(select().part=="head","head mode remains supported")
settings.aim_part="exposed";settings.aim_radius=1
visibility=function()return true end
target=select();check(target==nil or target.screenDistance<=1,"each candidate bone must lie inside FOV")
settings.aim_radius=100
record.teammate=true;check(select()==nil,"region selection excludes teammates")
record.teammate=false;record.bot=true;settings.aim_ignore_bots=true
check(select()==nil,"region selection respects bot filter")
record.bot=false;settings.aim_ignore_bots=false;record.distance=999
check(select()==nil,"region selection respects distance limit")
record.distance=10
-- Một đám đông không được làm mất giới hạn trace, cursor phải tiếp tục ở tick sau.
local many={}
for i=1,30 do many[i]={actor={points=points},position=record.position,distance=i,health=100}end
visibility=function()return false end
select(many);local cursor=aim.regionCursor;select(many)
check(aim.regionCursor~=cursor,"bounded scan advances through candidate regions")
settings.aim_part="neck";select()
check(aim.regionTarget==nil,"switching to fixed mode releases auto-region hold")
local values=Settings.new()
for _,old in ipairs({"chest","abdomen"})do
    check(Settings.assign(values,"aim_part",old) and values.aim_part=="head","legacy "..old.." selection migrates to head")
end
check(#Settings.choices.aim_part==4,"menu exposes exactly four aim choices")
for i,name in ipairs({"Đầu","Cổ","Chân","Hở là dính"})do
    check(Settings.choiceLabels[Settings.choices.aim_part[i]]==name,"choice label is exactly "..name)
end
aim:stop()
check(aim.regionTarget==nil and aim.regionPawn==nil and aim.regionWeapon==nil and aim.world==nil,"cleanup drops region/native context references")
print("AIM regions PASS: "..checks.." assertions; exact bones, point traces, closed/unknown cover, filters, budgets and legacy config (mock native)")
