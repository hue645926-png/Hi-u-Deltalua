package.path='./?.lua;'..package.path
local e=dofile('tests/game_fixture.lua')()
local app=require('nvhmod.app').new(e,{})
local cfg=app.config.values
assert(cfg.combat_button==false and cfg.combat_mode==false)
local function profile(values)
    assert(app.config:applyPayload({schema=1,values=values}))
end
profile({combat_mode=true})
assert(not cfg.combat_mode and not cfg.combat_button)
profile({combat_button=true,combat_mode=true})
assert(cfg.combat_button and cfg.combat_mode)
profile({combat_button='true',combat_mode=1})
assert(not cfg.combat_mode and not cfg.combat_button)

local function pickup(class,x)
    return {GetName=function()return class end,PickupItemInfo={ItemId=500,Price=50000,Quality=5},
        K2_GetActorLocation=function()return e.FVector(x,0,0)end}
end
e.pickups={pickup('InventoryPickup',500),pickup('InventoryPickup_DeadBody',1400)}
cfg.loot,cfg.corpse,cfg.show_bots,cfg.radar,cfg.esp_wall_check=true,true,true,true,false
cfg.highlight=true
local playerMesh,botMesh=e.enemies[1].Mesh,e.enemies[2].Mesh
local originalBotMaterial=botMesh:GetMaterial(0)
app:start()
assert(e.waitReady(app),app.lastError)
local menu=app.menu
local quick=assert(menu.combatButton)
local preparedWidgets=#menu.widgets.owned
assert(menu.combatOverlay.visibility==1 and quick.disabled)
menu:switchPage('esp')
e.frames(1)
if menu.goldGroups and menu.goldGroups.esp and menu.goldGroups.esp[2] then
    menu.goldGroups.esp[2].button.button.OnClicked:emit()
    e.frames(1)
end
local tile
for _,entry in ipairs(menu.targets)do if entry.optionKey=='combat_button' then tile=entry end end
assert(tile and tile.pageKey=='esp')
menu:setScroll(tile.y-100)
e.frames(2)
local function tap(entry)
    entry.button.OnClicked:emit()
    e.frames(1)
end
tap(tile)
assert(cfg.combat_button and not cfg.combat_mode and menu.combatOverlay.visibility==4)
menu:setOpen(false)

local function checkDraw(bots,loot,corpse)
    local labels,dots={},{}
    local renderer=app.renderer
    local label,rect=renderer.label,renderer.rect
    renderer.label=function(self,text,...)labels[#labels+1]=text;return label(self,text,...)end
    renderer.rect=function(self,x,y,w,h,color)
        dots[color]=(dots[color] or 0)+1
        return rect(self,x,y,w,h,color)
    end
    e.frames(1)
    renderer.label,renderer.rect=label,rect
    local text=table.concat(labels,'\n')
    assert(text:find('Enemy',1,true) and dots[app.esp.radarHuman]==1,'player ESP and radar')
    assert((text:find('BOT',1,true)~=nil)==bots and (dots[app.esp.radarBot]~=nil)==bots,'bot ESP and radar')
    assert(cfg.highlight and playerMesh:GetMaterial(0).color,'player chams')
    assert((botMesh:GetMaterial(0)~=originalBotMaterial)==bots,'bot chams restored or applied')
    local seen={}
    for _,item in ipairs(app.items.visible)do seen[item.corpse]=true end
    assert((seen[false]==true)==loot and (seen[true]==true)==corpse,'loot and corpse visibility')
    if cfg.combat_mode then
        assert(app.items.status=='Đang giao tranh' and app.items.metadataUpdates==0 and app.esp.bots==0)
        assert(not menu.counts:GetText():find('BOT',1,true))
        assert(not text:find('HỘP XÁC',1,true) and not text:find('Vật phẩm 500',1,true))
    end
end
checkDraw(true,true,true)
tap(quick)
assert(cfg.combat_mode and cfg.show_bots and cfg.loot and cfg.corpse)
checkDraw(false,false,false)
tap(quick)
checkDraw(true,true,true)
cfg.show_bots,cfg.loot=false,false
tap(quick)
menu:setOpen(true)
e.frames(1)
tap(tile)
assert(not cfg.combat_button and not cfg.combat_mode and quick.disabled and menu.combatOverlay.visibility==1)
tap(quick)
assert(not cfg.combat_mode and not cfg.show_bots and not cfg.loot and cfg.corpse)
checkDraw(false,false,true)
assert(menu.combatButton==quick and #menu.widgets.owned==preparedWidgets)
app:stop()
print('Combat mode PASS (mock UMG, ESP, radar and items)')
