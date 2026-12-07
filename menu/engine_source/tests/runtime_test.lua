package.path="./?.lua;"..package.path
local fixture=dofile("tests/game_fixture.lua")
local App=require("nvhmod.app")
local checks=0
local function check(value,message)checks=checks+1;assert(value,message)end
local function read(path)local file=assert(io.open(path,"rb"));local bytes=file:read("*a");file:close();return bytes end
local e=fixture()
local app
if arg[1] then
    local factory=assert(loadfile(arg[1],"bt",e))()
    local runtime=factory(e)();app=runtime.app
else app=App.new(e,{logo=read("assets/logo.png")});app:start() end
local function frames(count)e.frames(count or 1)end
local function click(text)
    for _,entry in ipairs(app.menu.targets)do
        if entry.text:GetText()==text then
            if entry.scrolling then app.menu:setScroll(math.max(0,entry.y-140));frames(1) end
            entry.button.OnClicked:emit();for _=1,200 do frames(1);if app.runtime.ready and not app.menu.building then break end end;frames(2);return entry
        end
    end
    error("Missing button: "..text)
end
check(e.waitReady(app),"all pages/assets finish preparation")
frames(40)
check(app.active and e.ASGA8_20260926.ready,"complete app starts")
check(app.viewport.owner and app.viewport.owner:IsInViewport() and app.root.parent==app.viewport.owner.root,"real UserWidget hosts the menu Canvas")
check(app.root.AddToViewport==nil,"CanvasPanel never pretends to be a UserWidget")
check(app.menu.open,"first successful mount opens the menu automatically")
check(app.lastError==nil,"startup has no runtime error: "..tostring(app.lastError))
check(app.esp.humans==1 and app.esp.bots==1,"human/bot counters skip teammate")
check(app.renderer.used.line>15 and app.renderer.used.text>=2,"ESP draws real skeleton, box, ray and captions")
check(e.projected>0,"ESP uses native world projection")
check(app.menu.logo~=nil,"round NVH logo conversion completes in bounded slices")
check(app.scheduler.mode=="LateUpdate","one native game tick drives app")
check(e.fpsLimit==144,"FPS setting reaches console API")
click("")
check(not app.menu.open,"floating launcher closes the initially open menu")
click("")
check(app.menu.open,"floating launcher opens menu through event routing")
for _,tab in ipairs({{"ESP","esp"},{"AIM","aim"},{"VẬT PHẨM","items"},{"FPS","fps"},{"TÍNH NĂNG","features"},{"MOD SKIN","skins"},{"TRANG CHỦ","home"}})do
    click(tab[1])
    check(app.menu.page==tab[2],"navigation selects "..tab[2])
    check(app.lastError==nil,"tab has no Lua error: "..tab[1].." / "..tostring(app.lastError))
end
click("MOD SKIN")
frames(3)
check(app.config.skins.gun['18010000021']==nil,"opening catalog never selects a skin")
check(e.weapon.desc.info.SkinId==54,"opening catalog never mutates weapon")
e.clipboard="28010050272";click("DÁN ID")
check(app.menu.idText=="28010050272","paste ID fills only explicit input")
check(e.weapon.desc.info.SkinId==54,"paste alone never applies skin")
click("ÁP DỤNG ID")
check(e.weapon.desc.info.SkinId==28010050272,"custom ID applies to held weapon")
check(app.config.skins.gun['18010000021'].id==28010050272,"successful skin choice persists")
check(e.weapon.refreshes>0,"skin invokes DFVN self,true,0 refresh")
click("MẪU MÀU TIẾP")
check(e.weapon.desc.info.FancyColorID==12,"color variant reaches SkinInfo")
click("MẪU GẠCH TIẾP")
check(e.weapon.desc.info.MysticalId==24 and e.weapon.desc.info.FancyColorID==0,"mystical variant excludes color")
click("SEED +");click("ĐỘ MÒN +")
check(e.weapon.desc.info.MaterialRandomSeed==1 and math.abs(e.weapon.desc.info.Wear-.1)<.001,"seed and wear controls update skin parameters")
local originalWeapon=e.weapon
e.weapon=e.makeWeapon();frames(30)
check(e.weapon.desc.info.SkinId==28010050272,"weapon switch reapplies saved choice")
e.weapon.desc.info.SkinId=54;frames(30)
check(e.weapon.desc.info.SkinId==28010050272,"game resetting skin triggers reapplication")
e.failRefresh=true
local ok=app.skins:select(app.snapshot,"gun",28010030021)
check(not ok,"failed native refresh is reported as failure")
check(e.weapon.desc.info.SkinId==28010050272,"failed native refresh restores preceding descriptor")
check(app.config.skins.gun['18010000021'].id==28010050272,"failed apply preserves saved choice")
local rejected=app.skins:select(app.snapshot,"gun","0398048355")
check(not rejected and e.weapon.desc.info.SkinId==28010050272,"unknown custom ID cannot alter weapon")
local selected=app.skins:select(app.snapshot,"character",39000000002)
check(selected and e.character.skin==39000000002,"character skin applies through fashion API")
app.skins:restore(app.snapshot,true,false)
check(e.character.skin==39000000001 and e.weapon.desc.info.SkinId==54,"restore returns original character and gun")
check(next(app.config.skins.gun)==nil and next(app.config.skins.character)==nil,"restore clears desired choices")
local settings=app.config.values
settings.no_recoil=true;settings.no_spread=true;settings.anti_shake=true
settings.highlight=true;settings.xray=true;settings.scale=true;settings.scale_percent=150
frames(8)
check(e.weapon.vertical==0 and e.weapon.horizontal==0,"direct weapon recoil scales changed")
check(e.tables['WeaponBase/WeaponRecoilTable'][1].FireRecoilVerticalScale==0,"recoil table modified")
check(e.tables['WeaponBase/WeaponSpreadTable'][1].Spread==0,"spread table modified")
check(e.enemies[1].scale.X==1.5,"character scale uses original scale")
check(e.enemies[1].Mesh.materials[0].color~=nil,"highlight sets material color")
check(e.debugMaterial.bDisableDepthTest==true,"xray sets owned depth flag")
settings.no_recoil=false;settings.no_spread=false;settings.anti_shake=false
settings.highlight=false;settings.xray=false;settings.scale=false
frames(4)
check(e.weapon.vertical==1 and e.weapon.horizontal==2,"turning off recoil restores weapon values")
check(e.tables['WeaponBase/WeaponRecoilTable'][1].FireRecoilVerticalScale==2,"recoil table restores original")
check(e.tables['WeaponBase/WeaponSpreadTable'][1].Spread==5,"spread table restores original")
check(e.enemies[1].scale.X==1,"scale restores original")
check(e.enemies[1].Mesh.materials[0].name=="original","material restores original")
check(e.debugMaterial.bDisableDepthTest==false,"depth flag restores original")
local restoreScope={flag=true,value=2}
app.patches:set("A",restoreScope,"flag",false);app.patches:set("A",restoreScope,"value",0)
app.patches:set("B",restoreScope,"value",3);app.patches:restore("B")
check(restoreScope.flag==false and restoreScope.value==0,"patch layers preserve false and zero")
app.patches:restore("A")
check(restoreScope.flag==true and restoreScope.value==2,"last patch removal restores base")
settings.aim_fire=true;e.firing=true
app.menu:setOpen(false);frames(6)
check((e.aimChanges or 0)>0,"aim writes a smoothed native control rotation")
local aimChanges=e.aimChanges;e.covered=true;frames(4)
check(e.aimChanges==aimChanges,"visibility guard rejects covered targets")
e.covered=false;settings.aim_fire=false;settings.homing=true
local own={CharacterOwner=e.character,location=e.FVector(5,0,0),BulletMovementComp={Velocity=e.FVector(100,0,0)}}
function own:K2_GetActorLocation()return self.location end
local foreign={CharacterOwner=e.enemies[1],location=e.FVector(5,0,0),BulletMovementComp={Velocity=e.FVector(100,0,0)}}
function foreign:K2_GetActorLocation()return self.location end
e.bullets={own,foreign};frames(4)
check(own.BulletMovementComp.Velocity.Z~=0,"homing redirects local projectile velocity")
check(foreign.BulletMovementComp.Velocity.Z==0,"homing leaves foreign projectiles untouched")
local item={PickupItemInfo={ItemId=500,Price=50000,Quality=5}}
function item:K2_GetActorLocation()return e.FVector(500,0,0)end
function item:GetName()return "InventoryPickup"end
e.pickups={item};settings.loot=true;frames(30)
check(#app.items.visible==1 and app.items.visible[1].price==50000,"loot price/quality filter displays valid item")
settings.loot_min_value=100000;frames(2)
check(#app.items.visible==0,"minimum price filter is effective")
settings.third_person=true;settings.fov=110;frames(3)
check(e.character.cameraMode==1 and e.controller.PlayerCameraManager.fov==110,"third-person/FOV use native APIs")
settings.third_person=false;frames(2)
check(e.character.cameraMode==0 and e.controller.PlayerCameraManager.fov==90,"disabling camera settings restores view")
settings.fov=105;app.config:save();settings.fov=90;app.config:load()
check(settings.fov==105,"JSON config round-trip preserves settings")
e.loading=true;frames(2)
check(app.snapshot==nil and app.contextError=="Đang chuyển cảnh","loading clears actor context")
check(app.renderer.used.line==0,"loading removes stale ESP primitives")
e.loading=false;frames(3)
check(app.snapshot~=nil,"runtime resumes after loading")
check(app.lastError==nil,"all feature groups ran without Lua error: "..tostring(app.lastError))
local usedNativeEditor=false
for _,widget in ipairs(e.widgets)do if widget.kind=="EditableTextBox" then usedNativeEditor=true end end
check(not usedNativeEditor,"skin ID keypad never invokes native IME")
app:stop()
check(not app.active and not e.ASGA8_20260926.ready,"stop clears runtime ready flag")
check(next(e.owners)==nil,"stop removes native ticks")
check(e.fpsLimit==120,"stop restores original FPS limit")
local leaked=0;for _,count in pairs(e.refs)do leaked=leaked+count end
check(leaked==0,"stop releases native references")
local Camera=require("nvhmod.features.camera")
local camera=Camera.new(app.engine)
e.character.cameraMode=1
local cameraSettings={fps=144,third_person=false,fov=100,hand_mode=false}
camera:update({world=e.world,character=e.character,controller=e.controller},cameraSettings,.05)
check(e.character.cameraMode==1,"disabled camera feature never forces a first-person change")
cameraSettings.third_person=true;camera:update({world=e.world,character=e.character,controller=e.controller},cameraSettings,.05)
camera:stop()
check(e.character.cameraMode==1,"camera cleanup restores the actual previous mode")
for _,widget in ipairs(e.widgets)do
    if widget.OnClicked then check(next(widget.OnClicked.handlers)==nil,"stop removes button delegates")end
end
print("Readable engine runtime PASS: "..checks.." assertions; all tabs, ESP/bones, aim/visibility, local projectiles, weapons, materials/scale, loot, skin select/rollback/reapply, config and cleanup.")
