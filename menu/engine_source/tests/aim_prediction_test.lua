package.path="./?.lua;"..package.path
local Engine=require("nvhmod.engine.bridge")
local Aim=require("nvhmod.features.aim")
local Settings=require("nvhmod.settings")
local e=dofile("tests/game_fixture.lua")()
local checks=0
local function check(v,m)checks=checks+1;assert(v,m)end
local function near(a,b)return math.abs(a-b)<1e-7 end
local velocity={X=0,Y=100,Z=0}
local actor={GetVelocity=function()return velocity end}
local speed=1000
local snapshot={world=e.world,character=e.character,controller=e.controller,
    weapon={GetBulletSpeed=function()return speed end}}
local aim=Aim.new(Engine.new(e),{position=function(_,b)return b.location end},{},{circle=function()end})
local settings=Settings.new();settings.prediction=true;settings.aim_speed=100
local target={record={actor=actor},point={X=1000,Y=0,Z=40}}
local origin={X=0,Y=0,Z=40}
for _,strength in ipairs({0,50,100,200})do
    settings.prediction_strength=strength
    local p=aim:predictPoint(snapshot,target,settings,origin)
    check(near(p.X,1000) and near(p.Y,strength) and near(p.Z,40),"prediction amount "..strength.."% scales the lead point")
    check(aim:steer(snapshot,target,settings,1/60),"predicted target reaches control rotation")
    check(near(e.rotation.Yaw,math.deg(math.atan(strength,1000))),"strength changes actual aim yaw at "..strength.."%")
end
check(target.point.Y==0,"prediction never mutates source bone location")
settings.prediction=false
check(aim:predictPoint(snapshot,target,settings,origin).Y==0 and aim.predictionStatus=="Đã tắt","toggle disables prediction")
settings.prediction=true;settings.prediction_strength=100
actor.GetVelocity=nil
check(aim:predictPoint(snapshot,target,settings,origin).Y==0 and aim.predictionStatus:find("vận tốc"),"missing velocity reports an inactive prediction")
actor.GetVelocity=function()return velocity end
for _,bad in ipairs({0,-1,math.huge,0/0})do
    speed=bad
    check(aim:predictPoint(snapshot,target,settings,origin).Y==0 and aim.predictionStatus:find("tốc độ đạn"),"invalid speed never invents lead")
end
snapshot.weapon.GetBulletSpeed=nil
check(aim:predictPoint(snapshot,target,settings,origin).Y==0,"absent speed leaves target unchanged")
check(near(aim:predictPoint(snapshot,target,settings,origin,1000).Y,100),"measured projectile speed supports prediction without weapon speed API")
settings.prediction_strength=200
check(near(aim:predictPoint(snapshot,target,settings,origin,2).Y,200),"prediction travel time is capped at two seconds")
settings.prediction_strength=0/0
check(aim:predictPoint(snapshot,target,settings,origin,1000).Y==0,"NaN strength is rejected")
check(Settings.assign(settings,"prediction_strength",999) and settings.prediction_strength==200,"UI setting bounds prediction strength")
-- Theo dõi đạn dùng cùng mức dự đoán với tốc độ viên đạn đang bay.
settings.homing_probability=100;settings.prediction_strength=100
local bullet={CharacterOwner=e.character,location=origin,BulletMovementComp={Velocity={X=1000,Y=0,Z=0}}}
local foreign={CharacterOwner={},location=origin,BulletMovementComp={Velocity={X=1000,Y=0,Z=0}}}
aim.engine.actors=function()return {bullet,foreign},true end
aim.select=function()return target end
aim:homing(snapshot,{},settings)
check(bullet.BulletMovementComp.Velocity.Y>0,"homing predicts moving target using local projectile speed")
check(foreign.BulletMovementComp.Velocity.Y==0,"homing leaves foreign projectile untouched")
settings.prediction_strength=0;aim:homing(snapshot,{},settings)
check(near(bullet.BulletMovementComp.Velocity.Y,0),"zero strength removes homing lead too")
print("AIM prediction PASS: "..checks.." assertions; strength affects aim and local projectile output, missing data is reported (mock native)")
