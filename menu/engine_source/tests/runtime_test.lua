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
app.config.values.helmet=true;app.config.values.armor=true;app.config.values.backpack=true;app.config.values.team=true
frames(4)
local sawCompactHead,sawCompactGear,sawVerboseGear=false,false,false
for i=1,app.renderer.used.text do
    local tw=app.renderer.pools.text[i] and app.renderer.pools.text[i].widget
    local txt=tw and tw:GetText() or ""
    if txt:find("•",1,true) and txt:find("m",1,true) then sawCompactHead=true end
    if txt:find("M:",1,true) or txt:find("M%d") then sawCompactGear=true end
    if txt:find("MŨ:",1,true) or txt:find("GIÁP:",1,true) then sawVerboseGear=true end
    if tw then check(tw.Font.Size==app.config.values.font_size,"live ESP text keeps exact configured font size") end
end
check(sawCompactHead and sawCompactGear and not sawVerboseGear,"ESP uses minimalist head and equipment tags instead of verbose strings")
app.config.values.helmet=false;app.config.values.armor=false;app.config.values.backpack=false;app.config.values.team=false
check(e.projected>0,"ESP uses native world projection")
check(app.menu.logo~=nil,"round NVH logo conversion completes in bounded slices")
check(app.scheduler.mode=="LateUpdate","one native game tick drives app")
check(e.fpsLimit==144,"FPS setting reaches console API")
click("")
check(not app.menu.open,"floating launcher closes the initially open menu")
click("")
check(app.menu.open,"floating launcher opens menu through event routing")
local function clickNav(key)
    for _,entry in ipairs(app.menu.nav)do if entry.navKey==key then entry.button.OnClicked:emit();frames(2);return end end
    error("Missing nav "..tostring(key))
end
for _,tab in ipairs({{"ESP","esp"},{"AIM","aim"},{"VẬT PHẨM","items"},{"FPS","fps"},{"TÍNH NĂNG","features"},{"MOD SKIN","skins"},{"TRANG CHỦ","home"}})do
    clickNav(tab[2])
    check(app.menu.page==tab[2],"navigation selects "..tab[2])
    check(app.lastError==nil,"tab has no Lua error: "..tab[1].." / "..tostring(app.lastError))
end
clickNav("skins")
frames(3)
check(app.config.skins.gun['18010000021']==nil,"opening catalog never selects a skin")
check(e.weapon.desc.info.SkinId==54,"opening catalog never mutates weapon")
-- Verify Normal vs Special skin separation + direct sub-skin selection + automatic gun/knife switching
click("Skin thường")
local sawNormal,sawSpecialInNormal=false,false
for _,entry in ipairs(app.menu.targets)do
    if entry.pageKey=="skins" then
        local txt=entry.text:GetText()
        if txt:find("Công Nghệ Cổ Điển",1,true) then sawNormal=true end
        if txt:find("Đẳng Cấp Game Thủ",1,true) then sawSpecialInNormal=true end
    end
end
check(sawNormal and not sawSpecialInNormal,"normal skin sub-tab shows only normal skins")
click("Đặc biệt")
local specialBtn
for _,entry in ipairs(app.menu.targets)do
    if entry.pageKey=="skins" and entry.text:GetText():find("Đẳng Cấp Game Thủ",1,true) then specialBtn=entry;break end
end
check(specialBtn~=nil,"special skin sub-tab shows special skins with sub-variants")
specialBtn.button.OnClicked:emit();frames(3)
check(e.weapon.desc.info.SkinId==28010050272,"clicking special skin applies it immediately")
click("Mẫu gạch")
check(e.weapon.desc.info.MysticalId==24 and e.weapon.desc.info.FancyColorID==0,"clicking direct sub-skin button applies special mystical variant")
click("Xanh")
check(e.weapon.desc.info.FancyColorID==12 and e.weapon.desc.info.MysticalId==0,"clicking direct sub-skin color button applies fancy color variant")
click("Mặc định (bản gốc skin)")
check(e.weapon.desc.info.FancyColorID==0 and e.weapon.desc.info.MysticalId==0,"default sub-skin clears variant back to base special skin")
-- Verify holding a knife automatically switches VŨ KHÍ tab to knife skins
local heldGun=e.weapon
e.weapon=e.makeWeapon();e.weapon.id=18020000001;frames(4)
click("Skin thường")
local sawKnife=false
for _,entry in ipairs(app.menu.targets)do
    if entry.pageKey=="skins" and entry.text:GetText():find("Hắc Ưng",1,true) then sawKnife=true end
end
check(sawKnife and app.menu.skinCategory=="knife","holding knife automatically switches unified weapon tab to knife skins")
e.weapon=heldGun;frames(4);click("Đặc biệt")
e.clipboard="28010050272";click("Dán ID")
check(app.menu.idText=="28010050272","paste ID fills only explicit input")
click("Áp dụng ID")
check(e.weapon.desc.info.SkinId==28010050272,"custom ID applies to held weapon")
check(app.config.skins.gun['18010000021'].id==28010050272,"successful skin choice persists")
check(e.weapon.refreshes>0,"skin invokes DFVN self,true,0 refresh")
app.menu:nextVariant("color");frames(1)
check(e.weapon.desc.info.FancyColorID==12,"color variant reaches SkinInfo")
app.menu:nextVariant("mystical");frames(1)
check(e.weapon.desc.info.MysticalId==24 and e.weapon.desc.info.FancyColorID==0,"mystical variant excludes color")
click("Seed +");click("Mòn +")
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
-- Verify broken U+FFFD enemy name cleanup + short weapon name stripping + composite font propagation
local itemTool=e.package.loaded['DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool']
local oldGetItemName=itemTool.GetItemName
local oldEnemyWeapon=e.enemies[1].GetRealWeapon
itemTool.GetItemName=function(id)
    if id==18010000021 then return "AKM Assault Rifle - Đẳng Cấp Game Thủ" end
    return oldGetItemName(id)
end
e.enemies[1].GetRealWeapon=function()return {GetWeaponId=function()return 18010000021 end}end
e.enemies[1].PlayerState.GetPlayerName=function()return "\239\191\189\239\191\189\239\191\189\239\191\189" end
app.entities.metadata={};app.esp.details={};app.catalog:clear()
app.config.values.weapon=true;app.config.values.name=true
frames(4)
local sawCleanFallback,sawShortWeapon,sawBadDiamond,sawLongWeapon=false,false,false,false
for i=1,app.renderer.used.text do
    local tw=app.renderer.pools.text[i] and app.renderer.pools.text[i].widget
    local txt=tw and tw:GetText() or ""
    if txt:find("ĐỊCH",1,true) then sawCleanFallback=true end
    if txt:find("AKM",1,true) then sawShortWeapon=true end
    if txt:find("\239\191\189",1,true) then sawBadDiamond=true end
    if txt:find("Assault",1,true) or txt:find("Đẳng Cấp",1,true) then sawLongWeapon=true end
end
check(sawCleanFallback and not sawBadDiamond,"broken U+FFFD enemy names sanitize cleanly instead of showing replacement diamonds")
check(sawShortWeapon and not sawLongWeapon,"ESP weapon name strips class suffix and skin title down to short base name")
itemTool.GetItemName=oldGetItemName;e.enemies[1].GetRealWeapon=oldEnemyWeapon
e.enemies[1].PlayerState.GetPlayerName=function()return "Enemy" end
app.entities.metadata={};app.esp.details={};app.catalog:clear();app.config.values.weapon=false
-- Verify wall-check switches BOTH ESP and Character Chams colors between exposed (green) and covered (red) + xray bounds/stencil + strict <= 3 traces/tick budget
local boundsApplied,customDepthApplied,stencilApplied
e.enemies[1].Mesh.SetBoundsScale=function(_,v)boundsApplied=v;return true end
e.enemies[1].Mesh.SetRenderCustomDepth=function(_,v)customDepthApplied=v;return true end
e.enemies[1].Mesh.SetCustomDepthStencilValue=function(_,v)stencilApplied=v;return true end
local chamsRec=app.characters.meshes[e.enemies[1].Mesh]
chamsRec.signature=nil;chamsRec.boundsChanged=nil;chamsRec.customDepthChanged=nil
e.covered=false;app.entities.visCache={};frames(3)
local exposedChams=e.enemies[1].Mesh.materials[0].color
local exposedEspLine=app.renderer.pools.line[1] and app.renderer.pools.line[1].color
e.covered=true;app.entities.visCache={};frames(3)
local coveredChams=e.enemies[1].Mesh.materials[0].color
local coveredEspLine=app.renderer.pools.line[1] and app.renderer.pools.line[1].color
check(exposedChams.G>exposedChams.R and coveredChams.R>coveredChams.G,"character chams wall-check swaps exposed green vs covered red color")
check(exposedEspLine~=coveredEspLine and exposedEspLine.G>exposedEspLine.R and coveredEspLine.R>coveredEspLine.G,"ESP wall-check swaps exposed green vs covered red color")
check(boundsApplied==10,"xray expands mesh BoundsScale to avoid mobile occlusion culling behind walls")
check(customDepthApplied==true and stencilApplied==2,"xray enables CustomDepth + covered stencil value")
-- Also verify LineTraceSingle primary path and strict <= 3 traces/tick budget
local traceCalls=0
e.classes.ETraceTypeQuery={Visibility=0};e.classes.EDrawDebugTrace={None=0};e.classes.EPropertyClass={Byte=1,Object=2}
e.classes.KismetSystemLibrary.LineTraceSingle=function(_,startV,endV)
    traceCalls=traceCalls+1
    check(startV.Z==40,"LineTraceSingle starts from local camera location, not target position")
    return e.covered==true,{}
end
e.covered=false;app.entities.visCache={};traceCalls=0;frames(1)
check(traceCalls>=1 and traceCalls<=3,"wall-check obeys strict per-frame trace budget to prevent FPS lag")
check(app.entities.visibilityMode=="LineTraceSingle" and e.enemies[1].Mesh.materials[0].color.G>e.enemies[1].Mesh.materials[0].color.R,"LineTraceSingle detects exposed enemy")
e.covered=true;app.entities.visCache={};frames(3)
check(e.enemies[1].Mesh.materials[0].color.R>e.enemies[1].Mesh.materials[0].color.G,"LineTraceSingle detects covered enemy behind wall")
e.classes.KismetSystemLibrary.LineTraceSingle=nil;e.covered=false;app.entities.visCache={}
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
local Settings=require("nvhmod.settings")
Settings.assign(settings,"aim",true);check(settings.aim==true and settings.homing==false,"aim enables cleanly and keeps homing off")
Settings.assign(settings,"homing",true);check(settings.homing==true and settings.aim==false,"enabling homing disables aim (mutual exclusion)")
Settings.assign(settings,"aim",true);check(settings.aim==true and settings.homing==false,"enabling aim disables homing (mutual exclusion)")
settings.aim_fire=true;e.firing=true
app.menu:setOpen(false);frames(6)
check((e.aimChanges or 0)>0,"aim writes a smoothed native control rotation")
local oldSpeed,oldRecoil,oldShake=settings.aim_speed,settings.no_recoil,settings.anti_shake
settings.aim_speed=100;settings.no_recoil=false;settings.anti_shake=false;frames(2)
local unadjustedPitch=e.rotation.Pitch
settings.aim_recoil=true;settings.aim_recoil_auto=false;settings.aim_recoil_degrees=.5;frames(2)
check(math.abs(e.rotation.Pitch-(unadjustedPitch-.5))<1e-7,"runtime applies configured recoil offset before setting camera rotation")
frames(10)
check(math.abs(e.rotation.Pitch-(unadjustedPitch-.5))<1e-7,"runtime recoil offset remains bounded while firing")
settings.aim_recoil=false;frames(2)
check(math.abs(e.rotation.Pitch-unadjustedPitch)<1e-7,"disabling runtime compensation restores normal target angle")
local oldVelocity,oldBulletSpeed=e.enemies[1].GetVelocity,e.weapon.GetBulletSpeed
e.enemies[1].GetVelocity=function()return e.FVector(0,100,0)end
e.weapon.GetBulletSpeed=function()return 1000 end
local predictedTarget={record={actor=e.enemies[1]},point={X=1000,Y=0,Z=40}}
settings.prediction=true;settings.prediction_strength=50
check(app.aim:steer(app.snapshot,predictedTarget,settings,.05) and math.abs(e.rotation.Yaw-math.deg(math.atan(50,1000)))<1e-7,"runtime uses prediction strength in camera output")
settings.prediction_strength=150
check(app.aim:steer(app.snapshot,predictedTarget,settings,.05) and math.abs(e.rotation.Yaw-math.deg(math.atan(150,1000)))<1e-7,"higher prediction strength changes compiled runtime output")
e.enemies[1].GetVelocity=oldVelocity;e.weapon.GetBulletSpeed=oldBulletSpeed
settings.prediction=false;settings.prediction_strength=100
local oldPart=settings.aim_part
settings.aim_part="neck";frames(3)
local neckTarget=app.aim:select(app.snapshot,app.entities:update(app.snapshot,.01),settings)
check(neckTarget and neckTarget.part=="neck" and neckTarget.point.Z==75,"runtime selects actual neck socket")
settings.aim_part="legs";frames(3)
local legTarget=app.aim:select(app.snapshot,app.entities:update(app.snapshot,.01),settings)
check(legTarget and legTarget.point.Z<0,"runtime leg mode selects an actual lower-body socket")
local kismet=e.classes.KismetSystemLibrary
e.classes.ETraceTypeQuery={Visibility=1};e.classes.EDrawDebugTrace={None=0}
local feetOpen=true
kismet.LineTraceSingle=function(_,_,dest,_,_,_,_,outHit)
    outHit.Actor=nil
    if feetOpen and dest.Z<=-70 then return false end
    outHit.Actor={wall=true};return true
end
app.entities.traceCache=nil
settings.aim_part="exposed";frames(8)
check(app.aim.regionTarget and (app.aim.regionTarget.part=="leftFoot" or app.aim.regionTarget.part=="rightFoot"),"runtime exposed mode selects an uncovered foot behind torso cover")
local changes=e.aimChanges;feetOpen=false;frames(3)
check(e.aimChanges==changes,"runtime immediately stops steering when all body points are covered")
kismet.LineTraceSingle=nil;app.entities.traceCache=nil
settings.aim_part=oldPart
settings.aim_speed=oldSpeed;settings.no_recoil=oldRecoil;settings.anti_shake=oldShake
local aimChanges=e.aimChanges;e.covered=true;frames(4)
check(e.aimChanges==aimChanges,"visibility guard rejects covered targets")
e.covered=false;Settings.assign(settings,"homing",true)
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
settings.fov=105;settings.aim_recoil=true;settings.aim_recoil_degrees=.7;settings.prediction_strength=135;settings.aim_part="exposed"
app.config:save();settings.fov=90;settings.aim_recoil=false;settings.aim_recoil_degrees=0;settings.prediction_strength=0;settings.aim_part="head";app.config:load()
check(settings.fov==105,"JSON config round-trip preserves settings")
check(settings.aim_recoil==true and settings.aim_recoil_degrees==.7,"JSON config round-trip preserves recoil toggle and angular amount")
check(settings.prediction_strength==135,"JSON config round-trip preserves prediction strength")
check(settings.aim_part=="exposed","JSON config round-trip preserves exposed region choice")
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
