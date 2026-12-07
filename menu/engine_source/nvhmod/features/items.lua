local Math=require("nvhmod.engine.math3d")
local Items={}
Items.__index=Items
local QUALITY={"white","green","blue","purple","gold","red"}
local COLORS={{.9,.9,.9},{.1,1,.3},{.15,.6,1},{.75,.2,1},{1,.75,.1},{1,.05,.15}}
function Items.new(engine,entities,projection,renderer,catalog)
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,catalog=catalog,
        actors={},elapsed=1,clock=0,cache=setmetatable({}, {__mode="k"}),status="Đã tắt",visible={}},Items)
end
function Items:scan(snapshot,settings)
    local classes=not settings.loot and{"InventoryPickup_DeadBody"}or(settings.loot_full_map and
        {"PickupBase","InventoryPickup","InventoryPickup_DeadBody"}or{"InventoryPickup","InventoryPickup_DeadBody"})
    local actors,supported=self.engine:actors(snapshot.world,classes,512)
    local server=self.engine:read(self.engine.environment,"Server")
    local looting=self.engine:read(server,"LootingServer") or self.engine:read(server,"Looting")
    local nearby=self.engine:read(looting,"_nearbyPickupMapping")
    local seen={};for _,actor in ipairs(actors) do seen[actor]=true end
    if settings.loot and type(nearby)=="table" then
        for _,actor in pairs(nearby) do
            if #actors>=512 then break end
            if not seen[actor] and self.engine:isValid(actor) then actors[#actors+1]=actor;seen[actor]=true end
        end
    end
    self.actors=actors
    self.itemTable=self.engine:gameTable("GameItem");self.priceTable=self.engine:gameTable("ItemPriceTable")
    self.status=(supported or #actors>0) and ("Đã quét "..#actors.." vật thể") or "API vật phẩm chưa khả dụng"
end
function Items:describe(actor,info)
    local e=self.engine
    info=info or e:methodValue(actor,"GetPickupItemInfo")or e:read(actor,"PickupItemInfo")
    local id=e:id(e:read(info,"ItemId"))or e:id(e:read(info,"ItemID"))or e:id(e:read(actor,"InventoryIdName"))
    local helper=e:module("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
    local row=id and(e:staticValue(helper,"GetItemConfigById",id)or e:read(self.itemTable,tostring(id))or e:read(self.itemTable,id))
    local name=id and self.catalog:itemName(id)or ""
    if name==""then name=e:text(e:read(row,"Name")or e:read(info,"Name"))end
    local price=tonumber(e:read(info,"Price")or e:read(info,"Value"))
    local quality=tonumber(e:read(row,"Quality")or e:read(info,"Quality")or e:read(info,"Rare"))
    if not quality and id then quality=tonumber(e:staticValue(helper,"GetItemQuality",id))end
    local server=e:read(e.environment,"Server");local looting=e:read(server,"LootingServer")
    local gid=e:read(info,"ItemGid")or e:read(actor,"InventoryGID")
    local item=gid and(e:methodValue(looting,"GetItemDataByGid",gid)or e:read(e:read(looting,"_slotItemMap"),gid))
    if item and (not id or e:id(e:read(item,"id"))==id)then price=tonumber(e:methodValue(item,"GetSingleSellPrice"))or price end
    if not price and id then
        price=tonumber(e:methodValue(e:read(server,"ShopServer"),"GetShopDynamicGuidePrice",id))
            or tonumber(e:rowField(self.itemTable,id,"InitialGuidePrice"))
            or tonumber(e:rowField(self.priceTable,id,"Price"))
            or tonumber(e:staticValue(helper,"GetItemValueById",id))
    end
    local class=e:name(e:methodValue(actor,"GetName")):lower()
    return{id=id,name=name,price=price,quality=quality,corpse=class:find("deadbody",1,true)~=nil}
end
function Items:describeActor(actor)
    local result={self:describe(actor)}
    local output={}
    local subs=self.engine:methodValue(actor,"GetSubPickups",output)or output
    for _,info in ipairs(self.engine:arrayValues(subs,24))do
        local item=self:describe(actor,info);if item.id then result[#result+1]=item end
    end
    return result
end
function Items:update(snapshot,settings,delta)
    self.clock=self.clock+delta;self.metadataUpdates=0
    self.visible={}
    if not settings.loot and not settings.corpse then self.status="Đã tắt";return end
    if self.world~=snapshot.world then self.world=snapshot.world;self.actors={};self.elapsed=1;self.cache=setmetatable({}, {__mode="k"});self.cursor=1 end
    self.elapsed=self.elapsed+delta
    if self.elapsed>=1 then self.elapsed=0;self:scan(snapshot,settings) end
    local origin=self.entities:position(snapshot.character)
    if not origin then return end
    local total=#self.actors;local inspected=0
    while total>0 and inspected<total and self.metadataUpdates<8 do
        local index=((self.cursor or 1)-1)%total+1;local actor=self.actors[index]
        self.cursor=index%total+1;inspected=inspected+1
        local record=self.cache[actor]
        if self.engine:isValid(actor)and(not record or self.clock-record.time>=1)then
            self.cache[actor]={time=self.clock,items=self:describeActor(actor),position=self.entities:position(actor)}
            self.metadataUpdates=self.metadataUpdates+1
        end
    end
    local unknownPrices=0
    for _,actor in ipairs(self.actors) do
        if self.engine:isValid(actor) then
            local cached=self.cache[actor]
            local position=cached and cached.position
            if position then
                local distance=Math.distance(origin,position)/100
                if distance<=settings.loot_range then
                    for _,item in ipairs(cached.items)do
                    if not item.price then unknownPrices=unknownPrices+1 end
                    local quality=item.quality and math.max(1,math.min(6,math.tointeger(item.quality)or 1))
                    local allowed=item.corpse and settings.corpse or settings.loot and
                        (quality==nil or settings["loot_"..QUALITY[quality]]) and ((item.price~=nil and item.price>=settings.loot_min_value)or settings.loot_min_value==0)
                    if allowed then
                        local screen=self.projection:world(self.engine:vector(position.X,position.Y,position.Z))
                        if screen then
                            local name=item.corpse and "HỘP XÁC" or item.name~="" and item.name or ("Vật phẩm "..tostring(item.id or "?"))
                            local text=string.format("%s | %.0f m%s",name,distance,item.price and (" | "..tostring(item.price)) or "")
                            local rgb=COLORS[quality or 1]
                            self.renderer:label(text,screen.x,screen.y,self.engine:color(rgb[1],rgb[2],rgb[3],1),settings.font_size,300)
                            self.visible[#self.visible+1]={name=name,id=item.id,price=item.price,distance=distance}
                            if #self.visible>=32 then break end
                        end
                    end
                    end
                end
            end
        end
        if #self.visible>=32 then break end
    end
    self.status="Đã vẽ "..#self.visible.." vật phẩm"..(unknownPrices>0 and ("; chưa đọc được giá "..unknownPrices.." vật thể") or "")
end
return Items
