-- Run from menu/engine_source with the handoff script path, or in the merged Gold tree.
local root=arg[0]:match('^(.*[/\\])tests[/\\]') or './'
package.path=root..'?.lua;./?.lua;'..package.path
local e=dofile('tests/game_fixture.lua')()
e.enemies={}
local art={}
for _,name in ipairs({'glass_combat_off','glass_combat_on'})do
    local f=assert(io.open(root..'assets/glass/'..name..'.png','rb'))
    art[name]=f:read('*a');f:close()
end
local app=require('nvhmod.app').new(e,art)
app:start()
assert(e.waitReady(app),app.lastError)
local menu,cfg=app.menu,app.config.values
local quick=assert(menu.combatButton)
local count=#e.widgets
local function tap(entry)
    if entry==quick and cfg.combat_button then
        local r=entry.rect
        local pointer={GetScreenSpacePosition=function()return e.FVector2D(r.x+r.w/2,r.y+r.h/2)end}
        local events=e.classes.DFMGameHudDelegates.Get(e.instance)
        events.OnHandleMouseButtonDownEvent:emit(pointer)
        events.OnHandleMouseButtonUpEvent:emit(pointer)
    else
        entry.button.OnClicked:emit()
    end
    e.frames(1)
end
assert(not cfg.combat_button and not cfg.combat_mode and menu.combatOverlay.visibility==1)
menu:switchPage('esp')
e.frames(1)
if menu.goldGroups and menu.goldGroups.esp and menu.goldGroups.esp[2] then
    tap(menu.goldGroups.esp[2].button)
end
local tile
for _,entry in ipairs(menu.targets)do if entry.optionKey=='combat_button' then tile=entry end end
assert(tile and tile.pageKey=='esp' and (tile.text:GetText():find('Nút giao tranh',1,true)))
tap(tile)
assert(cfg.combat_button and not cfg.combat_mode and menu.combatOverlay.visibility==4)
menu:setOpen(false)
assert(quick.rect.x>=menu.launchLeft+menu.launchButton.rect.w)
tap(quick)
assert(cfg.combat_mode and quick.text:GetText()=='HIỆN BOT+ĐỒ' and quick.activeArt.image.visibility==3)
tap(quick)
assert(not cfg.combat_mode and quick.text:GetText()=='GIAO TRANH' and quick.activeArt.image.visibility==1)
tap(quick)
menu:setOpen(true);e.frames(1)
tap(tile)
assert(not cfg.combat_mode and not cfg.combat_button and menu.combatOverlay.visibility==1)
tap(quick)
assert(not cfg.combat_mode and menu.combatButton==quick and #e.widgets==count)
app:stop()
print('Gold combat button PASS (mock UMG, group, closed menu, artwork and widget reuse)')
