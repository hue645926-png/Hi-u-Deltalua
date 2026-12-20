-- Pipeline skin: kiểm tra dữ liệu -> clone descriptor -> thử áp dụng -> xác nhận -> lưu lựa chọn.
-- Descriptor gốc được giữ riêng để rollback; không sửa skin trong lúc dựng UI.
local Skins={}
Skins.__index=Skins
function Skins.new(engine,catalog,config)
    return setmetatable({engine=engine,catalog=catalog,config=config,records={},heroes={},elapsed=0,
        status="Đang chờ nhân vật",selected=nil,applied=nil},Skins)
end
function Skins:appearanceContext()
    local e=self.engine;local flow=e:read(e:read(e.environment,"Facade"),"GameFlowManager")
    if e:methodValue(flow,"IsLoading")==true or e:methodValue(flow,"CheckIsInFrontEnd")~=true then return end
    local actor=e:methodValue(flow,"GetCharacter")
    if not e:isValid(actor)then return end
    local fashion=e:read(actor,"CharacterFashionComponent")or e:component(actor,"DFMCharacterFashionComponent")
    if not fashion then return end
    local hero=e:id(e:read(fashion,"currentCharacterHeroID"))or e:id(e:methodValue(e:read(e:read(e.environment,"Server"),"HeroServer"),"GetCurUsedHeroId"))
    local weapon=e:methodValue(actor,"GetRealWeapon")
    return{world=e:world(),character=actor,fashion=fashion,heroId=hero,weapon=weapon,weaponId=e:id(e:methodValue(weapon,"GetWeaponId")),preview=true}
end
function Skins:menuContext(snapshot)
    if snapshot then return snapshot end
    local preview=self:appearanceContext();if preview then return preview end
    local e=self.engine
    local hero=e:id(e:methodValue(e:read(e:read(e.environment,"Server"),"HeroServer"),"GetCurUsedHeroId"))
    if hero then return{heroId=hero,preview=true,pending=true}end
end
function Skins:clone(descriptor)
    local copy,message=self.engine:construct("GPModularWeaponDesc")
    if not copy then return nil,message end
    self.engine:retain(copy)
    local ok,result=self.engine:method(copy,"BuildFromModularWeaponDesc",descriptor)
    if not ok or result==false then self.engine:release(copy);return nil,"Không sao chép được descriptor" end
    return copy
end
function Skins:refreshWeapon(weapon,descriptor,candidate,full)
    if full then
        local ok,result=self.engine:method(descriptor,"BuildFromModularWeaponDesc",candidate)
        if not ok or result==false then return false,"Không cập nhật được mô tả đầy đủ của dao"end
    end
    local info=self.engine:methodValue(candidate,"GetSkinInfo")
    if not info then return false,"Không đọc được SkinInfo của mẫu" end
    local ok,result=self.engine:method(descriptor,"SetSkinInfo",info)
    if not ok or result==false then return false,"SetSkinInfo thất bại: "..tostring(result) end
    -- Đúng ABI DFVN: self, boolean, number; không bỏ đối số cuối như lỗi bản 1.5.
    ok,result=self.engine:method(weapon,"RefreshConfigs",true,0)
    if not ok or result==false then return false,"RefreshConfigs thất bại: "..tostring(result) end
    local appearance=self.engine:component(weapon,"WeaponDataComponentAppearance")
    if appearance and type(self.engine:read(appearance,"ModifyWeaponParts"))=="function" then
        ok,result=self.engine:method(appearance,"ModifyWeaponParts",candidate)
        if not ok or result==false then return false,"ModifyWeaponParts thất bại: "..tostring(result) end
    end
    return true
end
function Skins:applyWeapon(snapshot,category,selection)
    local weapon=snapshot.weapon
    if not self.engine:isValid(weapon) then return false,"Chưa cầm vũ khí" end
    local record,message=self.catalog:find(category,selection.id,snapshot.weaponId)
    if not record then return false,message end
    if (selection.color or 0)>0 and (selection.mystical or 0)>0 then return false,"Chỉ chọn một loại mẫu cùng lúc" end
    for _,kind in ipairs({"color","mystical"}) do
        local id=selection[kind] or 0
        if id>0 then
            local found=false
            for _,variant in ipairs(self.catalog:variants(kind,selection.id) or {}) do if variant.id==id then found=true end end
            if not found then return false,"Mẫu không thuộc skin đã chọn" end
        end
    end
    local descriptor=self.engine:methodValue(weapon,"GetModularWeaponDesc",false)
        or self.engine:methodValue(weapon,"GetModularWeaponDescFallback",false)
    if not descriptor then return false,"Chưa có mô tả vũ khí" end
    if type(self.engine:read(weapon,"RefreshConfigs"))~="function" then return false,"Game chưa mở API RefreshConfigs" end
    local oldRecord=self.records[weapon]
    local beforeInfo=self.engine:methodValue(descriptor,"GetSkinInfo")
    local beforeSkin=self.engine:id(self.engine:read(beforeInfo,"SkinId"))
    local externallyReused=oldRecord and oldRecord.weaponId~=snapshot.weaponId and beforeSkin and oldRecord.selection and beforeSkin~=oldRecord.selection.id
    local base=descriptor
    if category=="knife"then
        local library=self.engine:resolve("AssembleWeaponDataLibrary")or self.engine:resolve("UAssembleWeaponDataLibrary")
        base=self.engine:staticValue(library,"GetWeaponDescFromWeaponID",record.ownerId)
        if not base then return false,"Chưa lấy được mô tả riêng của dao đã chọn"end
    end
    local candidate,cloneError=self:clone(base)
    if not candidate then return false,cloneError end
    local previous,previousError=self:clone(descriptor)
    if not previous then self.engine:release(candidate);return false,previousError end
    local ok,result=self.engine:method(candidate,"SetSkin",selection.id,0)
    local info=ok and result~=false and self.engine:methodValue(candidate,"GetSkinInfo")
    if not info then self.engine:release(previous);self.engine:release(candidate);return false,"Không tạo được mô tả skin mới" end
    local parameters={FancyColorID=selection.color or 0,MysticalId=selection.mystical or 0,
        MaterialRandomSeed=selection.seed or 0,Wear=selection.wear or 0}
    if self.engine:read(info,"SkinApperanceId")~=nil then
        parameters.SkinApperanceId=selection.mystical or 0
    end
    for field,value in pairs(parameters) do
        if value~=0 or self.engine:read(info,field)~=nil then
            local written,errorMessage=self.engine:write(info,field,value)
            if not written then self.engine:release(previous);self.engine:release(candidate);return false,"Không ghi được "..field..": "..tostring(errorMessage) end
        end
    end
    ok,result=self.engine:method(candidate,"SetSkinInfo",info)
    if not ok or result==false then self.engine:release(previous);self.engine:release(candidate);return false,"Không ghi được tham số mẫu skin" end
    local applied,errorMessage=self:refreshWeapon(weapon,descriptor,candidate,category=="knife")
    if not applied then
        self:refreshWeapon(weapon,descriptor,previous,category=="knife")
        self.engine:release(previous);self.engine:release(candidate)
        return false,errorMessage
    end
    local actual=self.engine:methodValue(descriptor,"GetSkinInfo")
    local actualId=self.engine:id(self.engine:read(actual,"SkinId"))
    if actualId and actualId~=selection.id then
        self:refreshWeapon(weapon,descriptor,previous,category=="knife")
        self.engine:release(previous);self.engine:release(candidate)
        return false,"Game chưa xác nhận ID skin mới"
    end
    local saved=self.records[weapon]
    if saved and externallyReused then
        self.engine:release(saved.original)
        saved.original=previous;saved.weaponId=snapshot.weaponId;saved.full=category=="knife"
    elseif not saved then
        self.engine:retain(weapon)
        saved={original=previous,weaponId=snapshot.weaponId,full=category=="knife"};self.records[weapon]=saved
    else self.engine:release(previous) end
    if saved.applied then self.engine:release(saved.applied) end
    saved.applied=candidate;saved.selection=selection
    self.applied={category=category,id=selection.id,owner=snapshot.weaponId}
    return true,"Đã áp dụng "..record.name
end
function Skins:applyCharacter(snapshot,selection)
    if not snapshot.heroId or not snapshot.fashion then return false,"Chưa có dữ liệu nhân vật" end
    local skin,message=self.catalog:find("character",selection.id,snapshot.heroId)
    if not skin then return false,message end
    local actor=snapshot.character
    local original=self.engine:id(self.engine:methodValue(actor,"GetCurrentClientCharacterAvatarID"))
        or self.engine:id(self.engine:methodValue(actor,"GetDSCharacterAvatarID"))
    if not original then
        local server=self.engine:read(self.engine:read(self.engine.environment,"Server"),"HeroServer")
        original=self.engine:id(self.engine:methodValue(server,"GetFashionSuitIdByHeroId",snapshot.heroId))
    end
    if not original then return false,"Không đọc được ngoại hình gốc để khôi phục"end
    local savedHero=self.heroes[actor]
    if savedHero and savedHero.heroId~=snapshot.heroId then
        self.engine:release(actor);self.engine:release(savedHero.fashion);self.heroes[actor]=nil
    end
    local backup=self.heroes[actor]or{id=original,heroId=snapshot.heroId,fashion=snapshot.fashion}
    local setter=self.engine:read(actor,"SetCurrentClientCharacterAvatarID")
    if type(setter)=="function"then
        local ok,result=self.engine:method(actor,"SetCurrentClientCharacterAvatarID",selection.id)
        if not ok or result==false then return false,"Không cập nhật được ID ngoại hình"end
    end
    local ok,result=self.engine:method(snapshot.fashion,"UpdateUsingHeroFashionData",snapshot.heroId,selection.id,true,true,true)
    if not ok or result==false then ok,result=self.engine:method(snapshot.fashion,"DebugSpecificCharacterAvatar",selection.id) end
    if not ok or result==false then
        self.engine:method(actor,"SetCurrentClientCharacterAvatarID",original)
        self.engine:method(snapshot.fashion,"UpdateUsingHeroFashionData",snapshot.heroId,original,true,true,true)
        return false,"API đổi ngoại hình nhân vật thất bại: "..tostring(result)
    end
    self.engine:method(actor,"SetCurrentClientCharacterAvatarID",selection.id)
    self.engine:write(snapshot.fashion,"currentCharacterHeroID",snapshot.heroId)
    self.engine:method(snapshot.fashion,"OnRep_UsingHeroFashionData")
    self.engine:method(snapshot.fashion,"OnRep_CharacterAvatarID")
    if not self.heroes[actor]then
        self.engine:retain(actor);self.engine:retain(snapshot.fashion)
    end
    self.heroes[actor]=backup;backup.applied=selection.id
    self.applied={category="character",id=selection.id,owner=snapshot.heroId}
    return true,"Đã áp dụng "..skin.name
end
function Skins:apply(snapshot,category,selection)
    if not snapshot then return false,"Đang chờ nhân vật" end
    if category=="character" then return self:applyCharacter(snapshot,selection) end
    return self:applyWeapon(snapshot,category,selection)
end
function Skins:select(snapshot,category,skinId,parameters)
    snapshot=self:menuContext(snapshot)
    local owner
    if snapshot then if category=="character" then owner=snapshot.heroId else owner=snapshot.weaponId end end
    if not owner then self.status="Chưa có nhân vật/vũ khí hiện tại";return false,self.status end
    local record,message=self.catalog:find(category,skinId,owner)
    if not record then self.status=message;return false,message end
    parameters=parameters or {}
    local selection={id=record.id,color=math.max(0,math.tointeger(tonumber(parameters.color)) or 0),
        mystical=math.max(0,math.tointeger(tonumber(parameters.mystical)) or 0),
        seed=math.max(0,math.min(2147483647,math.tointeger(tonumber(parameters.seed)) or 0)),wear=math.max(0,math.min(1,tonumber(parameters.wear) or 0))}
    local ok,result
    if category=="character"and snapshot and snapshot.pending then
        ok=true;result="Đã lưu skin; chờ nhân vật xuất hiện để áp dụng"
    else ok,result=self:apply(snapshot,category,selection)end
    self.status=result
    if ok then
        self.config.skins[category][tostring(owner)]=selection
        self.selected={category=category,id=record.id,owner=owner}
        self.lastWeapon,self.lastWeaponId,self.lastCharacter,self.lastHeroId=snapshot.weapon,snapshot.weaponId,snapshot.character,snapshot.heroId
        local saved,saveError=self.config:save()
        if not saved then self.status=result.."; chưa lưu: "..tostring(saveError) end
    end
    return ok,self.status
end
function Skins:restore(snapshot,all,keepChoices,category)
    snapshot=snapshot or self:menuContext(nil)
    local errors={}
    for weapon,record in pairs(self.records)do
        if all or(category~="character"and snapshot and snapshot.weapon==weapon)then
            local restored=not self.engine:isValid(weapon)
            if not restored then
                local descriptor=self.engine:methodValue(weapon,"GetModularWeaponDesc",false)
                    or self.engine:methodValue(weapon,"GetModularWeaponDescFallback",false)
                if descriptor then
                    local currentId=self.engine:id(self.engine:methodValue(weapon,"GetWeaponId"))
                    local info=self.engine:methodValue(descriptor,"GetSkinInfo")
                    local skinId=self.engine:id(self.engine:read(info,"SkinId"))
                    if currentId and currentId~=record.weaponId and skinId and record.selection and skinId~=record.selection.id then restored=true
                    else
                        local ok,message=self:refreshWeapon(weapon,descriptor,record.original,record.full)
                        restored=ok;if not ok then errors[#errors+1]=message end
                    end
                else errors[#errors+1]="Chưa có descriptor để khôi phục vũ khí"end
            end
            if restored then
                if not keepChoices then for _,category in ipairs({"gun","knife"})do self.config.skins[category][tostring(record.weaponId)]=nil end end
                if record.applied then self.engine:release(record.applied)end
                self.engine:release(record.original);self.engine:release(weapon);self.records[weapon]=nil
            end
        end
    end
    for actor,record in pairs(self.heroes)do
        if all or((category==nil or category=="character")and snapshot and snapshot.character==actor)then
            local currentHero=self.engine:id(self.engine:read(record.fashion,"currentCharacterHeroID"))
            local restored=not self.engine:isValid(actor)or(currentHero~=nil and currentHero~=record.heroId)
            if not restored then
                local setter=self.engine:read(actor,"SetCurrentClientCharacterAvatarID")
                local idOk=true
                if type(setter)=="function"then
                    local ok,result=self.engine:method(actor,"SetCurrentClientCharacterAvatarID",record.id);idOk=ok and result~=false
                end
                local ok,result=self.engine:method(record.fashion,"UpdateUsingHeroFashionData",record.heroId,record.id,true,true,true)
                if not ok or result==false then ok,result=self.engine:method(record.fashion,"DebugSpecificCharacterAvatar",record.id)end
                restored=idOk and ok and result~=false
                if restored then
                    self.engine:write(record.fashion,"currentCharacterHeroID",record.heroId)
                    self.engine:method(record.fashion,"OnRep_UsingHeroFashionData")
                    self.engine:method(record.fashion,"OnRep_CharacterAvatarID")
                else errors[#errors+1]="Khôi phục nhân vật thất bại; vẫn giữ ngoại hình gốc để thử lại"end
            end
            if restored then
                if not keepChoices then self.config.skins.character[tostring(record.heroId)]=nil end
                self.engine:release(actor);self.engine:release(record.fashion);self.heroes[actor]=nil
            end
        end
    end
    if not keepChoices then
        if all then
            local retained={gun={},knife={},character={}}
            for _,record in pairs(self.records)do for _,kind in ipairs({"gun","knife"})do
                local id=tostring(record.weaponId);retained[kind][id]=self.config.skins[kind][id]
            end end
            for _,record in pairs(self.heroes)do local id=tostring(record.heroId);retained.character[id]=self.config.skins.character[id]end
            self.config.skins=retained
        elseif snapshot then
            if category~="character"and snapshot.weaponId and not self.records[snapshot.weapon]then
                self.config.skins.gun[tostring(snapshot.weaponId)]=nil;self.config.skins.knife[tostring(snapshot.weaponId)]=nil
            end
            if(category==nil or category=="character")and snapshot.heroId and not self.heroes[snapshot.character]then
                self.config.skins.character[tostring(snapshot.heroId)]=nil
            end
        end
    end
    if #errors==0 then self.applied=nil;self.selected=nil end
    self.status=#errors>0 and table.concat(errors,"; ")or "Đã khôi phục ngoại hình gốc"
    if not keepChoices then self.config:save()end
    return #errors==0,self.status
end
function Skins:update(snapshot,delta)
    self.elapsed=self.elapsed+delta
    if self.world~=snapshot.world then
        self:restore(nil,true,true);self.world=snapshot.world;self.lastWeapon=nil;self.lastCharacter=nil
        self.catalog:setWorld(snapshot.world)
    end
    if not self.config.values.skin_auto_apply or self.elapsed<1 then return end
    self.elapsed=0
    local descriptor=self.engine:methodValue(snapshot.weapon,"GetModularWeaponDesc",false)
        or self.engine:methodValue(snapshot.weapon,"GetModularWeaponDescFallback",false)
    local actual=self.engine:id(self.engine:read(self.engine:methodValue(descriptor,"GetSkinInfo"),"SkinId"))
    if self.lastWeapon~=snapshot.weapon or self.lastWeaponId~=snapshot.weaponId or actual then
        for _,category in ipairs({"gun","knife"}) do
            local selection=self.config.skins[category][tostring(snapshot.weaponId)]
            if selection and (self.lastWeapon~=snapshot.weapon or self.lastWeaponId~=snapshot.weaponId or actual~=selection.id) then
                local ok,message=self:apply(snapshot,category,selection);self.status=message
                if ok then self.lastWeapon=snapshot.weapon;self.lastWeaponId=snapshot.weaponId end
            end
        end
    end
    local avatar=self.engine:id(self.engine:methodValue(snapshot.character,"GetCurrentClientCharacterAvatarID"))
    local choice=snapshot.heroId and self.config.skins.character[tostring(snapshot.heroId)]
    if (self.lastCharacter~=snapshot.character or self.lastHeroId~=snapshot.heroId or(choice and avatar and avatar~=choice.id))and snapshot.heroId then
        local selection=self.config.skins.character[tostring(snapshot.heroId)]
        if selection then local ok,message=self:apply(snapshot,"character",selection);self.status=message;if ok then self.lastCharacter=snapshot.character;self.lastHeroId=snapshot.heroId end end
    end
end
function Skins:stop() self:restore(nil,true,true) end
return Skins

