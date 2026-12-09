package.path='./?.lua;'..package.path
local fixture=dofile('tests/game_fixture.lua')
local App=require('nvhmod.app');local Engine=require('nvhmod.engine.bridge');local checks=0
local function check(v,m)checks=checks+1;assert(v,m)end
local function assets()
 local result={}
 for _,name in ipairs({'logo','cyber_shell','cyber_core','cyber_overview','cyber_stat','cyber_card','cyber_actions_panel','cyber_nav','cyber_selection','cosmic_hex','cosmic_check_on','cosmic_check_off','cosmic_hud_pill'})do
  local f=assert(io.open('assets/'..name..'.png','rb'));result[name]=f:read('*a');f:close()
 end
 return result
end
local e=fixture();local app=App.new(e,assets());app:start()
for _=1,600 do
 if app.runtime.ready then break end
 check(app.root.visibility==2,'partial UI is hidden until all pages/assets are ready')
 e.frames(1)
end
check(app.runtime.ready and app.menu.ready,'prepared menu becomes ready')
local n=0;for _,state in pairs(app.menu.pages)do
 n=n+1;check(next(state.widgets.fitRequests)==nil,'cached page labels are measured before first display')
 for _,entry in ipairs(state.art)do check(entry.applied,'all cached page textures are assigned before display')end
end
check(n==7,'all seven tabs exist before user opens anything')
app.config.values.esp=false;app.config.values.radar=false;e.frames(5)
local before=#e.widgets;local originalHome=app.menu.pages.home.content
for _=1,20 do app.menu:setOpen(false);app.menu:setOpen(true);e.frames(1)end
check(#e.widgets==before and app.menu.pages.home.content==originalHome,'opening/reopening never constructs widgets')
for _,key in ipairs({'esp','aim','items','fps','features','skins','home'})do
 local button;for _,entry in ipairs(app.menu.targets)do if entry.navKey==key then button=entry;break end end
 button.button.OnClicked:emit();e.frames(1)
 check(app.menu.page==key and app.runtime.ready and not app.menu.building,'tab switches to complete cached content in one tick')
 check(#e.widgets==before,'first tab visit allocates zero widgets')
end
local inactive;for _,entry in ipairs(app.menu.targets)do if entry.pageKey=='esp'and entry.optionKey=='esp'then inactive=entry;break end end
check(inactive~=nil,'ESP direct toggle tile exists in prepared cache')
inactive.button.OnClicked:emit();e.frames(1);check(not app.config.values.esp,'hidden page controls cannot fire')
app.menu:switchPage('skins');e.frames(1)
local function click(text)
 for _,entry in ipairs(app.menu.targets)do if entry.pageKey=='skins'and entry.text:GetText()==text then entry.button.OnClicked:emit();e.frames(1);return end end
 error('missing '..text)
end
click('NHÂN VẬT');click('VŨ KHÍ (SÚNG & DAO)');click('SKIN ĐẶC BIỆT');click('SKIN THƯỜNG');click('TRANG SAU');click('TRANG TRƯỚC');click('MẪU SAU');click('MẪU TRƯỚC')
check(#e.widgets==before and app.menu.page=='skins','skin tab/tier/pager changes update existing rows without rebuilding')
app:stop();local refs=0;for _,count in pairs(e.refs)do refs=refs+count end;check(refs==0,'all prepared pages and retained feature objects release')

local broken=fixture();local makeImage=broken.import('Image')
broken.classes.Image=function()local image=makeImage();image.SetBrushFromTextureDynamic=function()return false end;return image end
local fallback=App.new(broken,assets());fallback:start();check(broken.waitReady(fallback),'texture-binding failure keeps complete native fallback instead of endless loading')
fallback:stop()
local failure=fixture();local makeText=failure.import('TextBlock')
failure.classes.TextBlock=function()local text=makeText();text.SetText=function()return false end;return text end
local invalid=App.new(failure,{});invalid:start();failure.waitReady(invalid)
check(invalid.stopped and not invalid.runtime.ready and failure.ASGA8_20260926_ERROR,'rejected native captions cannot claim a complete UI')

local g=fixture();local engine=Engine.new(g);local patches=require('nvhmod.runtime.patches').new(engine)
local object={value=9,flag=true};patches:set('A',object,'value',1);patches:set('B',object,'flag',false)
object.value=7;patches:restore('missing');check(object.value==7,'restoring an unrelated scope never writes other fields')
patches:restore('B');check(object.flag==true and object.value==7,'scope restoration touches only its own fields')
local write=engine.write;local reject=true
engine.write=function(self,target,field,value)if reject and target==object and field=='value'and value==9 then return false,'blocked' end;return write(self,target,field,value)end
local ok=patches:restore('A');check(not ok and patches.objects[object]~=nil,'failed restore retains the original and layer')
reject=false;check(patches:restore('A')and object.value==9 and next(patches.objects)==nil,'retry restores the original and releases its record')
local catalog=require('nvhmod.engine.skin_catalog').new(engine)
local cfg=require('nvhmod.runtime.config').new(engine,'/DFM/')
local skins=require('nvhmod.features.skins').new(engine,catalog,cfg)
local snapshot={world=g.world,character=g.character,weapon=g.weapon,weaponId=g.weapon.id,heroId=1001,fashion=g.character.CharacterFashionComponent}
check(skins:select(snapshot,'gun',28010050272),'skin selection succeeds before restore test')
g.failRefresh=true;check(not skins:restore(snapshot,false,false)and skins.records[g.weapon]~=nil,'failed weapon refresh preserves original descriptor')
check(skins:restore(snapshot,false,false)and g.weapon.desc.info.SkinId==54,'next restore retries the same original descriptor')
local gameplay=g.GameplayStatics;local actors=gameplay.GetAllActorsOfClass
gameplay.GetAllActorsOfClass=function(...)actors(...);return true end
local list=engine:actors(g.world,{'Pawn'},32);check(#list==#g.enemies,'boolean native success does not replace the populated out array')
g.classes.EEquipmentType={Helmet=1,BreastPlate=2,Bag=3}
local equipment=require('nvhmod.engine.entities').new(engine):equipment(g.character)
check(equipment.armor==102 and equipment.backpack==103,'equipment honors BreastPlate and Bag enums from dump')
local residual=0;for _,count in pairs(g.refs)do residual=residual+count end;check(residual==0,'retry paths release retained originals')
local materialGame=fixture();local me=Engine.new(materialGame)
local chars=require('nvhmod.features.characters').new(me,require('nvhmod.runtime.resources').new(me,{}),require('nvhmod.runtime.patches').new(me))
local opts=require('nvhmod.settings').new();opts.highlight=true
local ms={world=materialGame.world,character=materialGame.character};local mesh=materialGame.enemies[1].Mesh
chars:update(ms,{{actor=materialGame.enemies[1],mesh=mesh}},opts,.05)
chars:update(ms,{{actor=materialGame.enemies[1],mesh=mesh}},opts,.05)
local nativeSet=mesh.SetMaterial;local block=true
mesh.SetMaterial=function(self,index,material)if block and material.name=='original'then return false end;return nativeSet(self,index,material)end
chars:restoreMaterials();check(chars.meshes[mesh]~=nil,'material restore failure preserves originals')
block=false;chars:restoreMaterials();check(next(chars.meshes)==nil and mesh.materials[0].name=='original','material retry restores original')
local preview=fixture();local pe=Engine.new(preview)
preview.Facade.GameFlowManager.CheckIsInFrontEnd=function()return true end
preview.Server={HeroServer={GetCurUsedHeroId=function()return'1001'end,GetFashionSuitIdByHeroId=function()return 39000000001 end}}
local pcfg=require('nvhmod.runtime.config').new(pe,'/DFM/')
local cosmetic=require('nvhmod.features.skins').new(pe,require('nvhmod.engine.skin_catalog').new(pe),pcfg)
check(cosmetic:select(nil,'character',39000000002)and preview.character.skin==39000000002,'lobby uses appearance context without enabling gameplay context')
check(cosmetic:restore(nil,false,false,'character')and preview.character.skin==39000000001,'lobby appearance restores')
preview.Facade.GameFlowManager.GetCharacter=function()return nil end
check(cosmetic:select(nil,'character',39000000002)and pcfg.skins.character['1001']~=nil,'explicit character choice waits for absent preview actor')
check(cosmetic:restore(nil,false,false,'character')and pcfg.skins.character['1001']==nil,'restore cancels unapplied queued choice')
local swapped=fixture();local se=Engine.new(swapped)
local scfg=require('nvhmod.runtime.config').new(se,'/DFM/')
local sk=require('nvhmod.features.skins').new(se,require('nvhmod.engine.skin_catalog').new(se),scfg)
local ss={world=swapped.world,character=swapped.character,heroId=1001,fashion=swapped.character.CharacterFashionComponent}
check(sk:select(ss,'character',39000000002),'original hero selected')
ss.fashion.currentCharacterHeroID=1002;swapped.character.skin=39000000003
check(sk:restore(ss,true,false)and swapped.character.skin==39000000003,'old hero backup never restores over a different hero on reused preview actor')
local reused=fixture();local re=Engine.new(reused)
local rcfg=require('nvhmod.runtime.config').new(re,'/DFM/')
local rs=require('nvhmod.features.skins').new(re,require('nvhmod.engine.skin_catalog').new(re),rcfg)
local rt={world=reused.world,weapon=reused.weapon,weaponId=reused.weapon.id}
check(rs:select(rt,'gun',28010050272),'weapon has a saved original')
reused.weapon.id=18010000099;reused.weapon.desc.info.SkinId=99
check(rs:restore(rt,true,false)and reused.weapon.desc.info.SkinId==99,'original of a different physical weapon is never restored onto a reused object')
local camGame=fixture();local ce=Engine.new(camGame);local camera=require('nvhmod.features.camera').new(ce)
local cs=require('nvhmod.settings').new();cs.third_person=true;cs.fov=110
camera:update({world=camGame.world,character=camGame.character,controller=camGame.controller},cs,.05)
local nativeFov=camGame.controller.PlayerCameraManager.SetFOV
camGame.controller.PlayerCameraManager.SetFOV=function()return false end
check(not camera:restoreView()and camera.originalFov==90,'camera restore failure keeps the original FOV')
camGame.controller.PlayerCameraManager.SetFOV=nativeFov
check(camera:restoreView()and camGame.controller.PlayerCameraManager.fov==90,'camera restore retries the same original')
camera:stop()
print('Prepared UI/audit PASS: '..checks..' assertions; hidden preflight, seven cached tabs, zero widget allocation on open/tab/skin, fallback, failed restore retry and verified API aliases')
