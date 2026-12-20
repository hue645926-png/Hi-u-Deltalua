local Math=require("nvhmod.engine.math3d")
local Items={}
Items.__index=Items
local QUALITY={"white","green","blue","purple","gold","red"}
local COLORS={{.95,.96,.98},{.18,.96,.36},{.20,.66,1},{.78,.32,1},{1,.80,.14},{1,.16,.20}}
function Items.new(engine,entities,projection,renderer,catalog)
    local qualityColors={}
    for i,rgb in ipairs(COLORS)do qualityColors[i]=engine:color(rgb[1],rgb[2],rgb[3],1) end
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,catalog=catalog,
        actors={},corpseActors={},elapsed=2.5,clock=0,cache=setmetatable({}, {__mode="k"}),
        qualityColors=qualityColors,corpseColor=engine:color(1,.62,.14,1),
        status="Đã tắt",visible={}},Items)
end
function Items:scan(snapshot,settings)
    local classes,maps={},{}
    if settings.loot then
        classes[#classes+1]="InventoryPickup"
        classes[#classes+1]="InventoryPickup_OpenBox"
        maps[#maps+1]="_nearbyPickupMapping"
    end
    if settings.corpse then
        classes[#classes+1]="InventoryPickup_DeadBody"
        maps[#maps+1]="_nearbyDeadBodyMapping"
        maps[#maps+1]="_deadBodyMapping"
    end
    if settings.loot and settings.loot_full_map then classes[#classes+1]="PickupBase" end
    local actors,supported=self.engine:actors(snapshot.world,classes,512)
    local seen={};for _,actor in ipairs(actors) do seen[actor]=true end
    local server=self.engine:read(self.engine.environment,"Server")
    local looting=self.engine:read(server,"LootingServer") or self.engine:read(server,"Looting")
    for _,mapKey in ipairs(maps)do
        local nearby=self.engine:read(looting,mapKey)
        if type(nearby)=="table" then
            for _,actor in pairs(nearby) do
                if #actors>=512 then break end
                if not seen[actor] and self.engine:isValid(actor) then actors[#actors+1]=actor;seen[actor]=true end
            end
        end
    end
    -- Tái sử dụng danh sách nhân vật đã chết từ Entities (0 lần GetAllActorsOfClass thừa).
    self.corpseActors=settings.corpse and (self.entities.deadActors or {}) or {}
    self.actors=actors
    self.itemTable=self.engine:gameTable("GameItem");self.priceTable=self.engine:gameTable("ItemPriceTable")
    self.status=(supported or #actors>0 or #self.corpseActors>0) and ("Đã quét "..(#actors+#self.corpseActors).." vật thể") or "API vật phẩm chưa khả dụng"
end
local function pickQuality(...)
    for i=1,select("#",...) do
        local q=tonumber((select(i,...)))
        if q and q>=1 and q<=6 then return math.floor(q+.5) end
    end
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
    -- Ưu tiên đọc độ hiếm chuẩn (1..6) qua catalog/ItemConfigTool; không để info.Quality=0 chặn bước tra bảng!
    local quality=id and self.catalog:itemQuality(id) or nil
    if not quality or quality<=0 then
        quality=pickQuality(e:read(row,"Quality"),e:read(row,"Rare"),
            e:read(info,"Quality"),e:read(info,"Rare"),e:read(actor,"Quality"),e:read(actor,"Rare"),
            id and e:staticValue(helper,"GetItemQuality",id) or nil)
    end
    local server=e:read(e.environment,"Server");local looting=e:read(server,"LootingServer")
    local gid=e:read(info,"ItemGid")or e:read(actor,"InventoryGID")
    local item=gid and(e:methodValue(looting,"GetItemDataByGid",gid)or e:read(e:read(looting,"_slotItemMap"),gid))
    if item and (not id or e:id(e:read(item,"id"))==id)then
        price=tonumber(e:methodValue(item,"GetSingleSellPrice"))or price
        if not quality or quality<=0 then
            quality=pickQuality(e:read(item,"quality"),e:read(item,"Quality"),e:methodValue(item,"GetQuality"))
        end
    end
    if not price and id then
        price=tonumber(e:methodValue(e:read(server,"ShopServer"),"GetShopDynamicGuidePrice",id))
            or tonumber(e:rowField(self.itemTable,id,"InitialGuidePrice"))
            or tonumber(e:rowField(self.priceTable,id,"Price"))
            or tonumber(e:staticValue(helper,"GetItemValueById",id))
    end
    local class=actor and e:name(e:methodValue(actor,"GetName")):lower() or ""
    local isCorpse=class:find("deadbody",1,true)~=nil or class:find("deathbox",1,true)~=nil or class:find("deadbox",1,true)~=nil
    local isOpenBox=class:find("openbox",1,true)~=nil
    local boxState,boxOwner,boxRank=nil,nil,nil
    if isCorpse or isOpenBox then
        local rawState=e:read(actor,"BoxState") or e:read(actor,"OpenState") or e:methodValue(actor,"GetBoxState")
        local opened=e:read(actor,"bIsOpened")
        if type(opened)~="boolean" then opened=e:read(actor,"bOpened") end
        if type(opened)~="boolean" then opened=e:methodValue(actor,"IsOpened") end
        if type(opened)=="boolean" then boxState=opened and "ĐÃ MỞ" or "CHƯA MỞ"
        elseif type(rawState)=="number" then boxState=(rawState>0) and "ĐÃ MỞ" or "CHƯA MỞ"
        elseif type(rawState)=="string" and rawState~="" then
            local low=rawState:lower()
            boxState=(low:find("open",1,true) or low:find("loot",1,true)) and "ĐÃ MỞ" or "CHƯA MỞ"
        end
        local ps=e:read(actor,"PlayerState") or e:methodValue(actor,"GetPlayerState")
        boxOwner=e:text(e:methodValue(ps,"GetPlayerName") or e:read(ps,"PlayerName") or e:read(actor,"OwnerName"))
        if boxOwner=="" then boxOwner=nil end
        boxRank=pickQuality(e:read(actor,"Rank"),e:read(actor,"BoxRank"),e:read(actor,"MaxQuality"),
            e:read(info,"Quality"),e:read(actor,"Quality"))
        if boxRank then quality=boxRank end
        price=tonumber(e:read(actor,"TotalValue") or e:read(actor,"BoxValue") or e:read(actor,"Worth") or e:methodValue(actor,"GetTotalValue")) or price
    end
    return{id=id,name=name,price=price,quality=quality,corpse=isCorpse,openBox=isOpenBox,boxState=boxState,boxOwner=boxOwner,boxRank=boxRank}
end
function Items:describeActor(actor)
    local first=self:describe(actor)
    local result={first}
    -- Không giải mã 24 sub-item bên trong hòm xác mỗi lần quét (tránh khựng khi đứng gần / mở balo địch).
    if first.corpse then return result end
    local output={}
    local subs=self.engine:methodValue(actor,"GetSubPickups",output)or output
    -- Đồ bên trong không kế thừa loại, hạng hay tổng giá của vỏ hòm.
    local parent=not first.openBox and actor or nil
    for _,info in ipairs(self.engine:arrayValues(subs,16))do
        local item=self:describe(parent,info);if item.id then result[#result+1]=item end
    end
    if first.openBox and #result>1 and not first.id and first.name=="" then table.remove(result,1) end
    return result
end
function Items:update(snapshot,settings,delta)
    self.clock=self.clock+delta;self.metadataUpdates=0
    self.visible={}
    if settings.combat_mode then self.status="Đang giao tranh";self.elapsed=2.5;return end
    if not settings.loot and not settings.corpse then self.status="Đã tắt";return end
    if self.world~=snapshot.world then self.world=snapshot.world;self.actors={};self.corpseActors={};self.elapsed=2.5;self.cache=setmetatable({}, {__mode="k"});self.cursor=1 end
    self.elapsed=self.elapsed+delta
    if self.elapsed>=2.5 then self.elapsed=0;self:scan(snapshot,settings) end
    local origin=self.entities:position(snapshot.character)
    if not origin then return end
    local total=#self.actors;local inspected=0;local refreshes=0
    while total>0 and inspected<total and self.metadataUpdates<8 do
        local index=((self.cursor or 1)-1)%total+1;local actor=self.actors[index]
        self.cursor=index%total+1;inspected=inspected+1
        local record=self.cache[actor]
        if self.engine:isValid(actor)then
            if not record then
                self.cache[actor]={time=self.clock,items=self:describeActor(actor),position=self.entities:position(actor)}
                self.metadataUpdates=self.metadataUpdates+1
            elseif refreshes<2 and self.clock-record.time>=6 then
                self.cache[actor]={time=self.clock,items=self:describeActor(actor),position=self.entities:position(actor)}
                self.metadataUpdates=self.metadataUpdates+1;refreshes=refreshes+1
            end
        end
    end
    local unknownPrices=0
    local drawnCorpses={}
    for _,actor in ipairs(self.actors) do
        if self.engine:isValid(actor) then
            local cached=self.cache[actor]
            local position=cached and cached.position
            if position then
                local distance=Math.distance(origin,position)/100
                for _,item in ipairs(cached.items)do
                    local maxDist=item.corpse and math.max(settings.loot_range,settings.draw_range or 300) or settings.loot_range
                    if distance<=maxDist then
                        if not item.price and not item.corpse and not item.openBox then unknownPrices=unknownPrices+1 end
                        local rawQ=item.quality and math.tointeger(item.quality) or nil
                        local quality=rawQ and math.max(1,math.min(6,rawQ==0 and 1 or rawQ)) or 1
                        local hasItem=item.id~=nil or item.name~=""
                        local allowed
                        if item.corpse then
                            allowed=settings.corpse
                        elseif item.openBox then
                            local priced=hasItem and item.price and item.price>0
                            allowed=settings.loot and (not priced or item.price>=settings.loot_min_value)
                        else
                            allowed=settings.loot and hasItem and settings["loot_"..QUALITY[quality]]==true and
                                ((item.price~=nil and item.price>=settings.loot_min_value) or settings.loot_min_value<=0)
                        end
                        if allowed then
                            local screen=self.projection.worldFast and self.projection:worldFast(position.X,position.Y,position.Z) or self.projection:world(self.engine:vector(position.X,position.Y,position.Z))
                            if screen then
                                local name
                                if item.corpse or item.openBox then
                                    name=item.corpse and "HỘP XÁC" or "HÒM ĐỒ"
                                    if item.boxState then name=name.." ["..item.boxState.."]" end
                                    if item.boxOwner then name=name.." "..item.boxOwner end
                                else
                                    name=item.name~="" and item.name or ("VP "..tostring(item.id or "?"))
                                end
                                if utf8 and utf8.len and utf8.offset then
                                    local len=utf8.len(name)
                                    if len and len>24 then local stop=utf8.offset(name,24);if stop and stop>1 then name=name:sub(1,stop-1).."…" end end
                                elseif #name>24 then name=name:sub(1,23).."…" end
                                local priceTag=""
                                if item.price and item.price>0 then
                                    if item.price>=1000000 then priceTag=string.format(" • %.1fM",item.price/1000000)
                                    elseif item.price>=1000 then priceTag=string.format(" • %.0fk",item.price/1000)
                                    else priceTag=" • "..tostring(item.price) end
                                end
                                local text=string.format("%s • %.0fm%s",name,distance,priceTag)
                                local color=self.qualityColors[quality]
                                if item.corpse and not item.boxRank then color=self.corpseColor
                                elseif item.openBox and not item.boxRank then color=self.qualityColors[5] end
                                self.renderer:label(text,screen.x,screen.y,color,settings.font_size,420,1)
                                self.visible[#self.visible+1]={name=name,id=item.id,price=item.price,distance=distance,quality=quality,corpse=item.corpse,openBox=item.openBox,boxState=item.boxState,boxRank=item.boxRank}
                                if item.corpse then drawnCorpses[#drawnCorpses+1]=position end
                                if #self.visible>=32 then break end
                            end
                        end
                    end
                end
            end
        end
        if #self.visible>=32 then break end
    end
    -- Vẽ thêm xác nhân vật đã chết (nếu chưa trùng vị trí Hộp xác đã vẽ)
    if settings.corpse and #self.visible<32 then
        local corpseMax=math.max(settings.loot_range,settings.draw_range or 300)
        for _,actor in ipairs(self.corpseActors or {}) do
            if #self.visible>=32 then break end
            if self.engine:isValid(actor) then
                local position=self.entities:position(actor)
                if position then
                    local distance=Math.distance(origin,position)/100
                    if distance<=corpseMax then
                        local dup=false
                        for _,p in ipairs(drawnCorpses)do
                            if Math.distance(p,position)<160 then dup=true;break end
                        end
                        if not dup then
                            local screen=self.projection.worldFast and self.projection:worldFast(position.X,position.Y,position.Z+18) or self.projection:world(self.engine:vector(position.X,position.Y,position.Z+18))
                            if screen then
                                local text=string.format("HỘP XÁC • %.0fm",distance)
                                self.renderer:label(text,screen.x,screen.y,self.corpseColor,settings.font_size,420,1)
                                self.visible[#self.visible+1]={name="HỘP XÁC",distance=distance,corpse=true}
                                drawnCorpses[#drawnCorpses+1]=position
                            end
                        end
                    end
                end
            end
        end
    end
    self.status="Đã vẽ "..#self.visible.." vật phẩm"..(unknownPrices>0 and ("; chưa đọc được giá "..unknownPrices.." vật thể") or "")
end
return Items

