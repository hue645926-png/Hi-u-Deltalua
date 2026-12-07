local Entities=require("nvhmod.engine.entities")
local ESP={}
ESP.__index=ESP
function ESP.new(engine,entities,projection,renderer,catalog)
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,catalog=catalog,
        status="Sẵn sàng",humans=0,bots=0,unknown=0,details=setmetatable({}, {__mode="k"}),clock=0,
        humanColor=engine:color(1,.08,.18,1),botColor=engine:color(1,.8,.15,1),textColor=engine:color(1,1,1,1),healthBackground=engine:color(.03,.03,.03,.8),healthColors={}},ESP)
end
function ESP:metadata(record)
    local cached=self.details[record.actor]
    if cached and self.clock-cached.time<1 then return cached end
    local engine=self.engine
    local weapon=engine:methodValue(record.actor,"GetRealWeapon")
    local weaponId=engine:id(engine:methodValue(weapon,"GetWeaponId"))
    local equipment=self.entities:equipment(record.actor)
    local fashion=engine:read(record.actor,"CharacterFashionComponent")
    local hero=engine:id(engine:read(fashion,"currentCharacterHeroID"))
    local heroes=engine:gameTable("Hero/HeroData")
    local heroRow=hero and (engine:read(heroes,hero) or engine:read(heroes,tostring(hero)))
    cached={time=self.clock,weapon=weaponId and self.catalog:itemName(weaponId) or "",
        equipment=equipment,operator=engine:text(engine:read(heroRow,"Name"))}
    self.details[record.actor]=cached;return cached
end
function ESP:radar(snapshot,records,settings)
    local render,projection=self.renderer,self.projection
    local size=settings.radar_size
    local x,y=24,90
    local pale=self.engine:color(1,.65,.15,.7)
    render:rect(x,y,size,size,self.engine:color(.02,.02,.03,.7))
    render:box(x,y,size,size,pale,1)
    render:line(x+size/2,y,x+size/2,y+size,pale,.5)
    render:line(x,y+size/2,x+size,y+size/2,pale,.5)
    local origin=self.entities:position(snapshot.character)
    if not origin then return end
    local rotation=self.engine:methodValue(snapshot.controller,"GetControlRotation")
    local yaw=math.rad(tonumber(self.engine:read(rotation,"Yaw")) or 0)
    for _,record in ipairs(records) do
        if not (settings.ignore_team and record.teammate) and (settings.show_bots or record.bot~=true) then
            local dx,dy=(record.position.X-origin.X)/100,(record.position.Y-origin.Y)/100
            local rx=(-dx*math.sin(yaw)+dy*math.cos(yaw))/settings.radar_range
            local ry=(-dx*math.cos(yaw)-dy*math.sin(yaw))/settings.radar_range
            if math.abs(rx)<=1 and math.abs(ry)<=1 then
                render:rect(x+size/2+rx*(size/2-5)-2,y+size/2+ry*(size/2-5)-2,4,4,
                    record.bot and self.engine:color(1,.75,.1,1) or self.engine:color(1,.05,.15,1))
            end
        end
    end
end
-- Bounds come from the live capsule, not a fixed percentage of projected height.
function ESP:bounds(record)
    local p=record.position;local half=record.halfHeight or 90;local radius=record.radius or 28
    local minX,minY,maxX,maxY=math.huge,math.huge,-math.huge,-math.huge
    for _,x in ipairs({-radius,radius})do for _,y in ipairs({-radius,radius})do for _,z in ipairs({-half,half})do
        local screen=self.projection:world(self.engine:vector(p.X+x,p.Y+y,p.Z+z))
        if not screen then return end
        minX,minY,maxX,maxY=math.min(minX,screen.x),math.min(minY,screen.y),math.max(maxX,screen.x),math.max(maxY,screen.y)
    end end end
    if maxX-minX<1 or maxY-minY<3 then return end
    return minX,minY,maxX-minX,maxY-minY
end
function ESP:draw(snapshot,records,settings,delta)
    self.clock=self.clock+delta;self.humans,self.bots,self.unknown=0,0,0
    for _,record in ipairs(records) do
        if not record.teammate then
            if record.bot==true then self.bots=self.bots+1 elseif record.bot==false then self.humans=self.humans+1 else self.unknown=self.unknown+1 end
        end
    end
    if settings.radar then self:radar(snapshot,records,settings) end
    if not settings.esp then return end
    local render,projection=self.renderer,self.projection
    local painted,boneActors=0,0
    for _,record in ipairs(records) do
        if record.distance<=settings.draw_range and not (settings.ignore_team and record.teammate)
            and (settings.show_bots or record.bot~=true) then
            local head=self.entities:part(record.actor,"head")
            -- Khi model chưa có bones, dùng vị trí thân để giữ tên/đường kẻ; không vẽ xương giả.
            local top=head and projection:world(self.engine:vector(head.X,head.Y,head.Z+12))
            local leftFoot=self.entities:part(record.actor,"leftFoot");local rightFoot=self.entities:part(record.actor,"rightFoot")
            local foot=leftFoot and rightFoot and(leftFoot.Z<rightFoot.Z and leftFoot or rightFoot)or leftFoot or rightFoot
            local bottom=foot and projection:world(self.engine:vector(foot.X,foot.Y,foot.Z))
                or projection:world(self.engine:vector(record.position.X,record.position.Y,record.position.Z-90))
            local center=projection:world(self.engine:vector(record.position.X,record.position.Y,record.position.Z))
            top=top or center
            if top and bottom then
                local height=math.abs(bottom.y-top.y)
                if height>=3 and height<projection.height*3 then
                    local left,boxTop,width,boxHeight=self:bounds(record)
                    left=left or top.x-2;width=width or 4
                    if boxTop then top={x=left+width/2,y=boxTop};bottom={x=left+width/2,y=boxTop+boxHeight};height=boxHeight end
                    local color=record.bot==true and self.botColor or self.humanColor
                    if settings.ray then render:line(projection.centerX,projection.originY+30,top.x,top.y,color,settings.ray_width) end
                    if settings.box then render:box(left,top.y,width,height,color,1) end
                    if settings.health and record.health then
                        local fraction=math.max(0,math.min(1,record.health/math.max(1,record.maxHealth)))
                        render:rect(left-7,top.y,4,height,self.healthBackground)
                        local bucket=math.floor(fraction*20+.5);local tint=self.healthColors[bucket]
                        if not tint then tint=self.engine:color(1-bucket/20,bucket/20,.1,1);self.healthColors[bucket]=tint end
                        render:rect(left-7,top.y+height*(1-fraction),4,height*fraction,tint)
                    end
                    local title={}
                    if settings.name then title[#title+1]=record.name end
                    if settings.team and record.team then title[#title+1]="ĐỘI "..tostring(record.team) end
                    if #title>0 then render:label(table.concat(title," | "),top.x,top.y-settings.font_size-5,self.textColor,settings.font_size) end
                    local detail={}
                    if settings.distance then detail[#detail+1]=string.format("%.0f m",record.distance) end
                    if settings.weapon or settings.helmet or settings.armor or settings.backpack or settings.operator then
                        local metadata=self:metadata(record)
                        if settings.weapon and metadata.weapon~="" then detail[#detail+1]=metadata.weapon end
                        if settings.operator and metadata.operator~="" then detail[#detail+1]=metadata.operator end
                        for _,entry in ipairs({{"helmet","MŨ"},{"armor","GIÁP"},{"backpack","BALO"}}) do
                            local id=metadata.equipment[entry[1]]
                            if settings[entry[1]] and id then
                                local name=self.catalog:itemName(id)
                                detail[#detail+1]=entry[2]..": "..(name~="" and name or tostring(id))
                            end
                        end
                    end
                    if #detail>0 then render:label(table.concat(detail," | "),top.x,bottom.y+3,self.textColor,settings.font_size) end
                    if settings.skeleton and boneActors<6 then
                        boneActors=boneActors+1
                        local points={}
                        for _,link in ipairs(Entities.links) do
                            for _,part in ipairs(link) do
                                if points[part]==nil then
                                    local point=self.entities:part(record.actor,part)
                                    points[part]=point and projection:world(self.engine:vector(point.X,point.Y,point.Z)) or false
                                end
                            end
                            local first,second=points[link[1]],points[link[2]]
                            if first and second then render:line(first.x,first.y,second.x,second.y,color,settings.bone_width) end
                        end
                    end
                    painted=painted+1
                    if painted>=24 then break end
                end
            end
        end
    end
    self.status="Đã vẽ "..painted.." nhân vật"
end
return ESP
