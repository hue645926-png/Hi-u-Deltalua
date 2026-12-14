-- End-to-end native-widget fixture checks; actual Android/iOS GPU remains unverified.
package.path='./?.lua;'..package.path
local fixture=dofile('tests/game_fixture.lua');local App=require('nvhmod.app')
local e=fixture();e.enemies={};local checks=0
local function check(v,m)checks=checks+1;assert(v,m)end
local app
if arg[1]then app=assert(loadfile(arg[1],'bt',e))()(e)().app
else app=App.new(e,dofile('tests/ui_assets.lua'));app:start()end
check(e.waitReady(app),'tactical menu prepared')
check(app.menu:versionTag()=='V20.13' and app.runtime.custom_build_id:find('V20_13',1,true),'visible build label agrees with runtime, not the old hardcoded V20.6')
check(app.menu.homeArt.applied and not app.resources.errors.gold_hero,'real home texture is decoded and bound')
check(app.menu.bodyLeft==16 and app.menu.frameWidth==1400,'sidebar and content geometry do not overlap')
for _,entry in ipairs(app.menu.nav)do
 check(entry.y+entry.h<app.menu.bodyTop,'navigation hit target remains outside content')
end
app.menu:setOpen(true);e.frames(12)
check(app.menu.openOpacity==1,'opening fade completes without a perpetual animation')
local before=#e.widgets
local function home()app.menu:switchPage('home');e.frames(2)end
home()
for _,key in ipairs({'esp','hand_mode','aim'})do
 local target
 for _,v in ipairs(app.menu.targets)do if v.pageKey=='home'and v.homeToggle and v.optionKey==key then target=v end end
 check(target~=nil,'prepared home toggle exists: '..key)
 local value=app.config.values[key];target.button.OnClicked:emit();e.frames(2)
 check(app.config.values[key]~=value and target.optionActive==not value,'home toggle changes real config and indicator: '..key)
 target.button.OnClicked:emit();e.frames(2)
 check(app.config.values[key]==value,'second tap restores value: '..key)
end
for _,page in ipairs({'esp','aim','items','skins'})do
 home();local target
 for _,v in ipairs(app.menu.nav)do if v.navKey==page then target=v end end
 check(target~=nil,'prepared navigation: '..page)
 e.frames(8);target.button.OnClicked:emit();e.frames(2)
 check(app.menu.page==page and not app.menu.building,'navigation selects prepared page: '..page)
end
home();local slider
for _,v in ipairs(app.menu.sliders)do if v.pageKey=='home'and v.key=='aim_radius'then slider=v end end
check(slider~=nil,'home FOV slider is a real prepared input')
local x=app.menu.left+(app.menu.bodyLeft+slider.x+slider.w)*app.menu.scale
local y=app.menu.top+(app.menu.bodyTop+slider.y+slider.h/2)*app.menu.scale
local gesture=app.menu:beginGesture(x,y)
check(gesture~=nil,'FOV slider accepts touch at its visual location')
if gesture and gesture.update then gesture.update(x,y)end;e.frames(2)
check(app.config.values.aim_radius==500,'home slider reaches the same configured max as AIM')
check(#e.widgets==before,'home actions, routes and sliders allocate zero widgets')
for _,geometry in ipairs({{1280,720},{2340,1080},{960,540}})do
 app.projection.width=geometry[1];app.projection.height=geometry[2];app.menu:resize()
 check(app.menu.left>=0 and app.menu.top>=0 and app.menu.left+1400*app.menu.scale<=geometry[1]and app.menu.top+748*app.menu.scale<=geometry[2],'menu fits phone aspect ratio without clipping')
end
app:stop();local refs=0;for _,n in pairs(e.refs)do refs=refs+n end
check(refs==0,'art textures, page widgets and originals are released')
print('Tactical UI PASS: '..checks..' assertions; real art bindings, build label, sidebar geometry, home toggles/routes/FOV input, zero allocations, aspect ratios and cleanup (mock UMG)')
