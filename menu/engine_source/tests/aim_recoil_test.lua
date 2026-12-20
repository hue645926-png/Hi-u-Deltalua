package.path="./?.lua;"..package.path
local Engine=require("nvhmod.engine.bridge")
local Aim=require("nvhmod.features.aim")
local Settings=require("nvhmod.settings")
local fixture=dofile("tests/game_fixture.lua")
local checks=0
local function check(v,m)checks=checks+1;assert(v,m)end
local function near(a,b)return math.abs(a-b)<1e-7 end
local function setup()
    local e=fixture()
    local engine=Engine.new(e)
    local aim=Aim.new(engine,{}, {},{circle=function()end})
    local settings=Settings.new()
    settings.aim=true;settings.aim_recoil=true;settings.aim_recoil_auto=false;settings.aim_recoil_degrees=1;settings.aim_speed=100
    local snapshot={world=e.world,character=e.character,weapon=e.weapon,controller=e.controller}
    local target={record={actor={}},point={X=1000,Y=0,Z=40}}
    aim.select=function()return target end
    return e,aim,settings,snapshot,target
end
local e,aim,s,snap,target=setup()
e.firing=true
aim:update(snap,{},s,1/60)
check(near(e.rotation.Pitch,-1),"firing applies the selected downward target offset")
for _=1,120 do aim:update(snap,{},s,1/60)end
check(near(e.rotation.Pitch,-1),"held firing does not accumulate pitch offset every frame")
for _,hz in ipairs({30,60,120})do
    local a,b,c,d=setup();a.firing=true;c.aim_speed=50
    for _=1,hz do b:update(d,{},c,1/hz)end
    local expected=-1*(1-math.exp(-50*.25))
    check(near(a.rotation.Pitch,expected),"smoothed offset is consistent over one second at "..hz.." Hz")
end
e.firing=false
aim:update(snap,{},s,1/60)
check(near(e.rotation.Pitch,-1),"no firing/ADS trigger causes no control rotation write")
e.character.IsAiming=function()return true end
aim:update(snap,{},s,1/60)
check(near(e.rotation.Pitch,0) and aim.recoilStatus=="Chờ bắn","ADS alone aims without recoil offset")
e.firing=true
for _,key in ipairs({"no_recoil","anti_shake"})do
    s[key]=true;aim:update(snap,{},s,1/60)
    check(near(e.rotation.Pitch,0),key.." prevents double compensation")
    s[key]=false
end
s.aim_recoil=false;aim:update(snap,{},s,1/60)
check(near(e.rotation.Pitch,0),"disabled recoil option preserves normal aim")
s.aim_recoil=true
local before=e.aimChanges
aim.select=function()return nil end
aim:update(snap,{},s,1/60)
check(e.aimChanges==before,"no valid target means no recoil or camera update")
aim.select=function()return target end
-- Không có API bắn: chỉ suy ra từ đạn giảm sau một mẫu mốc hợp lệ.
e.weapon.IsFiring=false
e.character.IsAiming=function()return true end
local ammo=30;e.weapon.GetCurAmmoCount=function()return ammo end
aim:update(snap,{},s,1/60)
check(aim.firing==false and near(e.rotation.Pitch,0),"first ammo sample never invents a shot")
ammo=29;aim:update(snap,{},s,1/60)
check(aim.firing==true and aim.fireSource=="ammo_delta" and near(e.rotation.Pitch,-1),"ammo decrease enables bounded fallback compensation")
aim:update(snap,{},s,.23)
check(aim.firing==false and near(e.rotation.Pitch,0),"ammo inference expires without further shots")
ammo=28;aim:update(snap,{},s,.01)
ammo=30;aim:update(snap,{},s,.01)
check(aim.firing==false and near(e.rotation.Pitch,0),"reload clears inferred firing immediately")
ammo=29;aim:update(snap,{},s,.01)
snap.weapon={GetCurAmmoCount=function()return 10 end}
aim:update(snap,{},s,.01)
check(aim.firing==false and near(e.rotation.Pitch,0),"weapon swap resets old ammo and shot window")
-- Respawn trong cùng world phải bỏ trạng thái bắn của pawn trước.
snap.weapon.GetCurAmmoCount=function()return 9 end;aim:update(snap,{},s,.01)
snap.character={IsAiming=function()return true end}
aim:update(snap,{},s,.01)
check(aim.firing==false and near(e.rotation.Pitch,0),"same-world pawn change clears firing history")
snap.weapon={};s.aim_fire=false;s.aim_ads=false
aim:update(snap,{},s,.01)
check(aim.firing==nil and near(e.rotation.Pitch,0),"unknown firing can never enable recoil compensation")
snap.weapon={IsFiring=function()return true end,GetCurAmmoCount=function()return 20 end}
aim:update(snap,{},s,.01)
snap.weapon.IsFiring=function()return false end
snap.weapon.GetCurAmmoCount=function()return 19 end
aim:update(snap,{},s,.01)
check(aim.firing==false and near(e.rotation.Pitch,0),"native false overrides decreasing ammo")
s.homing=true;aim.homing=function()end;before=e.aimChanges
aim:update(snap,{},s,.01)
check(e.aimChanges==before and aim.firing==nil,"homing does not run camera compensation")
check(Settings.assign(s,"aim_recoil_degrees",99) and s.aim_recoil_degrees==1.5,"setting clamps to documented angular limit")
check(not Settings.assign(s,"aim_recoil_degrees",0/0),"settings reject NaN")
aim.firing=true;s.no_recoil=false;s.anti_shake=false;s.aim_recoil_degrees=0/0
check(aim:recoilOffset(s)==0,"runtime rejects invalid offset even if config validation is bypassed")
-- Góc pitch dạng 0..360 và giới hạn góc vẫn được giữ đúng.
s.aim_recoil_degrees=1;e.rotation.Pitch=355
check(aim:steer(snap,target,s,1/60) and near(e.rotation.Pitch,-1),"wrapped negative pitch remains valid")
target.point={X=1,Y=0,Z=-10000}
check(aim:steer(snap,target,s,1/60) and near(e.rotation.Pitch,-85),"compensated pitch respects camera clamp")
print("AIM recoil PASS: "..checks.." assertions; trigger, ammo, lifecycle, frame-rate independence and exclusions (mock native)")
