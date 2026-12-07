package.path='./?.lua;'..package.path
local fixture=dofile('tests/game_fixture.lua');local Engine=require('nvhmod.engine.bridge');local checks=0
local function check(v,m)checks=checks+1;assert(v,m)end
local e=fixture();local eng=Engine.new(e);local class={};local owners={}
function class:Get()assert(self==class);return{RegisterTick=function(_,o)owners[o]=true;return true end,RemoveTick=function(_,o)owners[o]=nil end}end
e.LuaTickController=class
local ticks=0;local scheduler=require('nvhmod.runtime.scheduler').new(eng,function()ticks=ticks+1 end)
check(scheduler:start()and scheduler.mode=='LateUpdate','singleton colon binding');for o in pairs(owners)do o:LateUpdate(.016)end
check(ticks==1,'native tick fired');scheduler:stop();check(next(owners)==nil,'native cleanup')
local settings=require('nvhmod.settings').new();local cap=120
local system={GetConsoleVariableFloatValue=function(name)assert(name=='t.maxFPS');return cap end,ExecuteConsoleCommand=function(context,cmd,pc)assert(context==e.instance and pc==nil);cap=assert(tonumber(cmd:match('t%.maxFPS (.+)')))end}
e.classes.KismetSystemLibrary=system
local camera=require('nvhmod.features.camera').new(eng);settings.fps=165;camera:update({world=e.world},settings,.05)
check(cap==165 and camera.appliedFps==165,'FPS in lobby uses instance/nil and readback')
system.ExecuteConsoleCommand=function()end;settings.fps=180;camera:update({world=e.world},settings,.05);check(camera.appliedFps==nil,'ignored setter is not success')
system.ExecuteConsoleCommand=function(_,cmd)cap=assert(tonumber(cmd:match('t%.maxFPS (.+)')))end
local mode={fpp=true,GetbUnderFPPMode=function(self,flag)assert(flag==true);return self.fpp end,SetGPCameraMode=function(self,reason,value,guard,blend)assert(reason==8 and guard==false and blend==0);self.fpp=value==1 end}
e.classes.EGPCharacterCameraModeReason={ECameraModeReason_UserXppChange=8};e.classes.EGPCharacterCameraModeType={ECameraMode_FPP=1,ECameraMode_TPP=2}
e.character.Blackboard={CameraMode=mode};e.character.GetGPCameraMode=nil;e.character.SetGPCameraMode=nil
settings.third_person=true;settings.fov=105;camera:update({world=e.world,character=e.character,controller=e.controller},settings,.6)
check(not mode.fpp and camera.thirdPerson and e.controller.PlayerCameraManager.fov==105,'camera uses Blackboard mode object')
settings.third_person=false;camera:update({world=e.world,character=e.character,controller=e.controller},settings,.05)
check(mode.fpp and e.controller.PlayerCameraManager.fov==90,'camera restoration');camera:stop();check(cap==120,'FPS restored')
local g=fixture();local engine=Engine.new(g);local Catalog=require('nvhmod.engine.skin_catalog');local cat=Catalog.new(engine)
g.tables.GameItem={['4001']={Name='CPU',Quality=5,InitialGuidePrice=45000}};g.tables.ItemPriceTable={['4001']={Price=50000}}
g.classes.ItemIDUtil={ToUint64=function(v)return v.raw end};g.package={loaded={['DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool']={GetItemName=function()return'CPU'end}}}
local entities=require('nvhmod.engine.entities').new(engine)
local items=require('nvhmod.features.items').new(engine,entities,{world=function()return{x=600,y=400}end},{label=function()return true end},cat)
local actor={PickupItemInfo={ItemId={raw=4001},ItemGid='g1'},K2_GetActorLocation=function()return g.FVector(100,0,0)end,GetName=function()return'InventoryPickup'end}
g.pickups={actor};local opts=require('nvhmod.settings').new();opts.loot=true
local snap={world=g.world,character=g.character,controller=g.controller,weapon=g.weapon,weaponId=18010000021}
items:update(snap,opts,.05);check(#items.visible==1 and items.visible[1].price==45000,'GameItem quality/price and native ID are visible with default filter')
g.Server={LootingServer={GetItemDataByGid=function()return{id=4001,GetSingleSellPrice=function()return 75000 end}end}}
check(items:describe(actor).price==75000,'dynamic GID price');actor.GetSubPickups=function()return{{ItemId=4001}}end;check(#items:describeActor(actor)==2,'subpickups')
local cfg=require('nvhmod.runtime.config').new(engine,'/DFM/');local skins=require('nvhmod.features.skins').new(engine,cat,cfg)
g.tables['WeaponSkin/MeleeWeaponSkinDataTable'][28101250012]={MeleeWeaponID=18020000002,Name='Other knife'};g.weapon=g.makeWeapon(18020000001)
g.classes.AssembleWeaponDataLibrary={GetWeaponDescFromWeaponID=function(id)check(id==18020000002,'selected knife base');return g.makeDescriptor()end}
snap.weapon=g.weapon;snap.weaponId=18020000001
local ok,msg=skins:select(snap,'knife',28101250012);check(ok and g.weapon.desc.info.SkinId==28101250012,'full knife descriptor: '..tostring(msg))
skins:restore(snap,true,false);check(g.weapon.desc.info.SkinId==54,'knife restore')
g.tables['Hero/HeroFashionData']={wrongKey={FashionID=39000000002,BelongedHeroID=1001,Name='Hero'}};cat:clear();check(cat:find('character',39000000002,1001)~=nil,'FashionID is catalog ID')
g.character.CharacterFashionComponent.currentCharacterHeroID=nil;g.Server.HeroServer={GetCurUsedHeroId=function()return'1001'end,GetFashionSuitIdByHeroId=function()return 39000000001 end}
local context=require('nvhmod.engine.context').new(engine);local resolved=context:update();check(resolved.heroId==1001,'hero server fallback')
g.character.GetCurrentClientCharacterAvatarID=nil
check(skins:select(resolved,'character',39000000002)and g.character.skin==39000000002,'hero original from server');skins:restore(resolved,true,false);check(g.character.skin==39000000001,'hero restoration')
local esp=require('nvhmod.features.esp').new(engine,entities,{world=function(_,p)return{x=p.X,y=-p.Z}end},{},cat)
local x,y,w,h=esp:bounds({position={X=0,Y=0,Z=0},radius=21,halfHeight=48});check(x==-21 and y==-48 and w==42 and h==96,'capsule dimensions define box')
local attr={vertical=2,horizontal=3,GetFireRecoilVerticalScale=function(s)return s.vertical end,GetFireRecoilHorizontalScale=function(s)return s.horizontal end,SetFireRecoilVerticalScaleSimple=function(s,v)s.vertical=v end,SetFireRecoilHorizontalScaleSimple=function(s,v)s.horizontal=v end}
g.classes.GPAttributeSetOther={};g.character.Blackboard={GPASC={FindAttributeSetByClass=function()return attr end}}
local method={};g.weapon.WeaponFuncComponentSpread={FireSpreadMethod=method}
local weapons=require('nvhmod.features.weapons').new(engine,require('nvhmod.runtime.patches').new(engine));opts.no_recoil=true;opts.no_spread=true
weapons:update(resolved,opts,.05);check(attr.vertical==0 and attr.horizontal==0,'GPASC recoil attributes');check(g.weapon.WeaponFuncComponentSpread.FireSpreadMethod==nil,'native spread component')
weapons:stop();check(attr.vertical==2 and attr.horizontal==3 and g.weapon.WeaponFuncComponentSpread.FireSpreadMethod==method,'native originals restored')
local cadenceGame=fixture();local app=require('nvhmod.app').new(cadenceGame,{});app:start();cadenceGame.frames(120)
local before=app.frames;local timeBefore=app.clock
for _=1,650 do app:tick(1/65)end
check(math.abs((app.frames-before)-600)<=1,'60Hz cadence retains remainder instead of halving updates at 65FPS')
check(math.abs(app.clock-timeBefore-10)<.04,'cadence clock does not double-count carried remainder')
app:stop()
print('Dump API regression PASS: '..checks..' assertions')
