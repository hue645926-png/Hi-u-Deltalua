package.path='./?.lua;'..package.path
local e=dofile('tests/game_fixture.lua')()
local app=require('nvhmod.app').new(e,{})
app:start()
assert(e.waitReady(app),app.lastError)

local items,renderer=app.items,app.renderer
local settings=app.config.values
settings.loot,settings.corpse=true,true
items.catalog.itemQuality=function() return nil end
e.Server={LootingServer={_slotItemMap={test={id=500,quality=0,Quality=4}}}}
local received
local label=renderer.label
renderer.label=function(_,text,x,y,color) received=color end
local function draw(...)
    e.pickups={...}
    received=nil
    items:update(app.snapshot,settings,2.5)
    return items.visible[1]
end
local function checkPickup(info,actor,quality,corpse,rank)
    info.ItemId=500
    actor.PickupItemInfo=info
    actor.GetName=function() return corpse and 'DeadBody' or 'InventoryPickup' end
    actor.K2_GetActorLocation=function() return e.FVector(500,0,0) end
    local record=items:describe(actor)
    assert(record.quality==quality and record.boxRank==rank,'unexpected rarity or box rank')
    draw(actor)
    local expected=corpse and not rank and items.corpseColor or items.qualityColors[quality]
    assert(#items.visible==1 and received==expected,'unexpected label color')
end
checkPickup({Quality=5},{},5)
checkPickup({Quality=0,Rare=6},{},6)
checkPickup({ItemGid='test'},{},4)
checkPickup({},{Quality=3},3)
checkPickup({Quality='3.6'},{Rare=6},4)
checkPickup({},{Rank=0,BoxRank=5},5,true,5)
checkPickup({},{},nil,true)

local function container(class,contents)
    return {GetName=function() return class end,subCalls=0,
        K2_GetActorLocation=function() return e.FVector(500,0,0) end,
        GetSubPickups=function(self) self.subCalls=self.subCalls+1;return contents end}
end
settings.corpse,settings.loot_full_map=false,true
local box=container('InventoryPickup_OpenBox',{{ItemId=501,Quality=5,Price=75000}})
box.BoxRank,box.TotalValue=3,1000
local inner=draw(box)
assert(#items.visible==1 and inner.id==501 and inner.name=='Vật phẩm 501','show only the decoded item')
assert(not inner.corpse and not inner.openBox and inner.price==75000 and received==items.qualityColors[5],
    'the item must keep its own gold color and price')

settings.loot_white,settings.loot_min_value=false,50000
local sealed=container('InventoryPickup_OpenBox',{})
sealed.bIsOpened=false
local shell=draw(sealed)
assert(#items.visible==1 and shell.openBox and not shell.corpse and shell.name=='HÒM ĐỒ [CHƯA MỞ]',
    'sealed box must survive white and price filters')
assert(received==items.qualityColors[5],'unranked box accent')
local ranked=container('InventoryPickup_OpenBox',{})
ranked.BoxState,ranked.OwnerName,ranked.BoxRank=1,'An',4
assert(draw(ranked).name=='HÒM ĐỒ [ĐÃ MỞ] An' and received==items.qualityColors[4],'box state, owner and rank')
local priced=container('InventoryPickup_OpenBox',{})
priced.PickupItemInfo={ItemId=503,Price=49999,Quality=5}
assert(not draw(priced),'a priced item on the shell respects the minimum value')
settings.loot_gold=false
assert(not draw(box),'decoded items obey rarity filters')
settings.loot_gold=true
draw(box,sealed)
assert(#items.visible==2,'both the sealed box and decoded loot are visible')
settings.combat_mode=true
draw(box,sealed)
assert(#items.visible==0 and not received and items.metadataUpdates==0,'combat hides boxes and contents')
settings.combat_mode=false

local body=container('InventoryPickup_DeadBody',{{ItemId=502,Quality=5,Price=75000}})
local actors=items.engine.actors
local scanned
items.engine.actors=function(self,world,classes,limit)
    scanned=table.concat(classes,',')
    return actors(self,world,classes,limit)
end
e.Server.LootingServer._nearbyDeadBodyMapping={body}
assert(not draw() and #items.actors==0,'disabled corpse mappings must not take pickup slots')
assert(not draw(body) and not received,'corpse must stay hidden even if returned by a pickup scan')
assert(scanned=='InventoryPickup,InventoryPickup_OpenBox,PickupBase','prioritize loot boxes before the full map')
settings.corpse=true
assert(draw().name=='HỘP XÁC' and body.subCalls==0,'never decode corpse contents')
e.Server.LootingServer._nearbyDeadBodyMapping=nil
settings.loot=false
assert(not draw(sealed) and scanned=='InventoryPickup_DeadBody','corpse-only scan must exclude boxes')
items.engine.actors=actors
renderer.label=label

local chips={['80.000']='loot_purple',['120.000']='loot_gold',['350.000']='loot_red'}
for _,widget in ipairs(e.widgets) do
    local key=chips[widget.text]
    if key then
        local actual,expected=widget.textColor,app.menu.colors.rarity[key]
        assert(actual and actual.R==expected.R and actual.G==expected.G and actual.B==expected.B and actual.A==expected.A,key)
        chips[widget.text]=nil
    end
end
assert(not next(chips),'missing preview chip')

renderer:beginFrame()
local widget=assert(renderer:acquire('text')).widget
local attempts,fallback=0,0
local setter=widget.SetColorAndOpacity
widget.SetColorAndOpacity=function(self,value)
    attempts=attempts+1
    if attempts==1 then return false end
    return setter(self,value)
end
widget.SetTextColor=function() fallback=fallback+1;return false end
local color=app.engine:color(.37,.42,.58,1)
for frame=1,3 do
    renderer:beginFrame()
    assert(renderer:label('retry',100,100,color,18))
    renderer:endFrame()
    assert(attempts==math.min(frame,2) and fallback==1,'unexpected color setter attempts')
end
assert(widget.textColor==color,'retried color did not reach widget')
app:stop()
print('Item color PASS')
