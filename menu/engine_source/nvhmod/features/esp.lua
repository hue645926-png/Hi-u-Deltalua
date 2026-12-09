local Entities=require("nvhmod.engine.entities")
local ESP={}
ESP.__index=ESP

-- Loại bỏ byte UTF-8 hỏng, ký tự thay thế U+FFFD () và ký tự điều khiển để không hiện ????.
local function sanitizeUtf8(text)
    text=tostring(text or ""):gsub("\239\191\189",""):gsub("[%z\1-\31\127]",""):gsub("%s+"," "):match("^%s*(.-)%s*$") or ""
    if text=="" then return "" end
    if utf8 and utf8.len then
        local out={};local i=1;local n=#text
        while i<=n do
            local ok,pos=utf8.len(text,i,n)
            if ok then out[#out+1]=text:sub(i,n);break end
            if pos and pos>i then out[#out+1]=text:sub(i,pos-1) end
            i=(pos or i)+1
        end
        text=table.concat(out):gsub("%s+"," "):match("^%s*(.-)%s*$") or ""
    end
    return text
end

local function utf8Truncate(text,limit)
    text=sanitizeUtf8(text)
    if text=="" then return "" end
    if utf8 and utf8.len and utf8.offset then
        local len=utf8.len(text)
        if len and len>limit then
            local stop=utf8.offset(text,limit)
            if stop and stop>1 then return text:sub(1,stop-1).."…" end
        end
        return text
    end
    if #text>limit then return text:sub(1,limit-1).."…" end
    return text
end

local function cleanPlayerName(raw,isBot)
    local clean=utf8Truncate(raw,14)
    if clean=="" or clean:match("^[%?%s%p]+$") then
        return isBot==true and "BOT" or "ĐỊCH"
    end
    return clean
end

local WEAPON_CLASS_SUFFIXES={
    "súng trường tấn công","súng trường xạ thủ","súng trường bắn tỉa","súng trường chiến đấu",
    "súng máy hạng nhẹ","súng máy đa năng","súng tiểu liên","súng trường","súng bắn tỉa",
    "súng máy","súng ngắn","súng lục","tiểu liên","bắn tỉa",
    "assault rifle","submachine gun","marksman rifle","sniper rifle","light machine gun",
    "general machine gun","machine gun","battle rifle","tactical rifle","lever%-action rifle",
    "shotgun","handgun","pistol","revolver","carbine","rifle","smg","lmg","dmr",
}

local function shortWeaponName(raw)
    local text=sanitizeUtf8(raw)
    if text=="" then return "" end
    -- Bỏ ID debug gắn đuôi ("AKM-18010000021") và bỏ tên skin phía sau dấu phân tách ("SCAR-H - Đẳng Cấp...").
    text=text:gsub("%-%d%d%d%d+$","")
    for _,sep in ipairs({" %- "," – "," — "," | "," / "," %("," %["})do
        local cut=text:find(sep)
        if cut and cut>2 then text=text:sub(1,cut-1) end
    end
    -- Bỏ phần hậu tố phân loại súng ("AKM Assault Rifle" -> "AKM", "Bizon Submachine Gun" -> "Bizon").
    local lower=text:lower()
    for _,suffix in ipairs(WEAPON_CLASS_SUFFIXES)do
        local s=lower:find("%s+"..suffix.."%s*$")
        if s and s>2 then
            text=text:sub(1,s-1)
            lower=text:lower()
        end
    end
    text=text:gsub("%s+"," "):match("^%s*(.-)%s*$") or ""
    return utf8Truncate(text,12)
end

local function compactEquipTag(letter,id,name,quality)
    if quality and quality>=1 and quality<=6 then return letter..tostring(quality) end
    local tier=name and (name:match("[Cc]ấp%s*(%d)") or name:match("[Ll][Vv]%.?%s*(%d)") or name:match("[Tt](%d)"))
    if tier then return letter..tier end
    local clean=utf8Truncate(name,8)
    if clean~="" then return letter..":"..clean end
    return letter..":"..tostring(id)
end

function ESP.new(engine,entities,projection,renderer,catalog)
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,catalog=catalog,
        status="Sẵn sàng",humans=0,bots=0,unknown=0,details=setmetatable({}, {__mode="k"}),clock=0,
        humanColor=engine:color(1,.08,.18,1),botColor=engine:color(1,.8,.15,1),
        visibleHumanColor=engine:color(.08,1,.28,1),coveredHumanColor=engine:color(1,.10,.18,1),
        visibleBotColor=engine:color(.15,.95,.75,1),coveredBotColor=engine:color(1,.58,.08,1),
        knockedColor=engine:color(1,.55,.10,1),coveredKnockedColor=engine:color(.85,.34,.16,1),
        textColor=engine:color(1,1,1,1),gearColor=engine:color(1,.86,.45,1),
        radarBg=engine:color(.02,.03,.05,.72),radarOuter=engine:color(1,.68,.18,.88),
        radarRing=engine:color(1,.68,.18,.34),radarAxis=engine:color(1,.68,.18,.26),
        radarFov=engine:color(.92,.96,1,.30),radarSelf=engine:color(.18,.95,1,1),
        radarBot=engine:color(1,.78,.12,1),radarHuman=engine:color(1,.08,.18,1),
        hazardDangerColor=engine:color(1,.18,.18,1),hazardSkillColor=engine:color(1,.78,.16,1),
        hazardRingColor=engine:color(1,.26,.18,.88),hazardSkillRingColor=engine:color(1,.78,.16,.78),
        hazardSelfColor=engine:color(.16,.92,1,1),hazardSelfRingColor=engine:color(.16,.92,1,.84),
        hazardBannerBg=engine:color(.42,.04,.06,.86),hazardActors={},trackedHazards={},hazardCursor=0,hazardElapsed=.15,hazardCount=0,
        healthBackground=engine:color(.03,.03,.03,.8),healthColors={}},ESP)
end
function ESP:metadata(record)
    local cached=self.details[record.actor]
    if cached and self.clock-cached.time<1 then return cached end
    local engine=self.engine
    local weapon=engine:methodValue(record.actor,"GetRealWeapon")
    local weaponId=engine:id(engine:methodValue(weapon,"GetWeaponId"))
    local equipment=self.entities:equipment(record.actor)
    local equipTags={}
    for _,entry in ipairs({{"helmet","M"},{"armor","G"},{"backpack","B"}})do
        local id=equipment[entry[1]]
        if id then
            local name=self.catalog:itemName(id)
            local quality=self.catalog:itemQuality(id)
            equipTags[entry[1]]=compactEquipTag(entry[2],id,name,quality)
        end
    end
    local fashion=engine:read(record.actor,"CharacterFashionComponent")
    local hero=engine:id(engine:read(fashion,"currentCharacterHeroID"))
    local heroes=engine:gameTable("Hero/HeroData")
    local heroRow=hero and (engine:read(heroes,hero) or engine:read(heroes,tostring(hero)))
    cached={time=self.clock,weapon=weaponId and shortWeaponName(self.catalog:itemName(weaponId)) or "",
        equipment=equipment,equipTags=equipTags,operator=utf8Truncate(engine:text(engine:read(heroRow,"Name")),12)}
    self.details[record.actor]=cached;return cached
end
function ESP:radar(snapshot,records,settings)
    local render,projection=self.renderer,self.projection
    local size=settings.radar_size
    local radius=size*.5
    local maxX=math.max(0,(projection.width or 1280)-size)
    local maxY=math.max(0,(projection.height or 720)-size)
    local rxPct=math.max(0,math.min(100,tonumber(settings.radar_x)or 4))/100
    local ryPct=math.max(0,math.min(100,tonumber(settings.radar_y)or 14))/100
    local x=(projection.originX or 0)+rxPct*maxX
    local y=(projection.originY or 0)+ryPct*maxY
    local cx,cy=x+radius,y+radius
    -- Nền tròn phân tầng bằng các dải ngang cắt theo bán kính (tối ưu số widget)
    local slices=14
    local sliceH=size/slices
    for i=0,slices-1 do
        local sy=y+i*sliceH
        local midY=(sy+sliceH*.5)-cy
        local chord=radius*radius-midY*midY
        if chord>1 then
            local halfW=math.sqrt(chord)
            render:rect(cx-halfW,sy,halfW*2,sliceH+.6,self.radarBg)
        end
    end
    -- 3 vòng đồng tâm (ngoài, giữa, tâm) + trục chữ thập + nón hướng nhìn
    render:ring(cx,cy,radius,self.radarOuter,1.5,32)
    render:ring(cx,cy,radius*.66,self.radarRing,1,24)
    render:ring(cx,cy,radius*.33,self.radarRing,1,18)
    render:line(cx,cy-radius,cx,cy+radius,self.radarAxis,.7)
    render:line(cx-radius,cy,cx+radius,cy,self.radarAxis,.7)
    local fovAngle=math.rad(35)
    local fx,fy=math.sin(fovAngle)*radius,math.cos(fovAngle)*radius
    render:line(cx,cy,cx-fx,cy-fy,self.radarFov,1)
    render:line(cx,cy,cx+fx,cy-fy,self.radarFov,1)
    render:rect(cx-2.5,cy-2.5,5,5,self.radarSelf)
    local origin=self.entities:position(snapshot.character)
    if not origin then return end
    local rotation=self.engine:methodValue(snapshot.controller,"GetControlRotation")
    local yaw=math.rad(tonumber(self.engine:read(rotation,"Yaw")) or 0)
    local sinY,cosY=math.sin(yaw),math.cos(yaw)
    local invRange=1/math.max(1,settings.radar_range)
    local innerR=radius-5
    for _,record in ipairs(records) do
        if not (settings.ignore_team and record.teammate) and (settings.show_bots or record.bot~=true) then
            local dx,dy=(record.position.X-origin.X)*.01,(record.position.Y-origin.Y)*.01
            local rx=(-dx*sinY+dy*cosY)*invRange
            local ry=(-dx*cosY-dy*sinY)*invRange
            if rx*rx+ry*ry<=1 then
                local dotColor
                if settings.esp_wall_check then
                    local vis=self.entities:isVisible(snapshot,record)
                    if record.bot==true then dotColor=vis==true and self.visibleBotColor or (vis==false and self.coveredBotColor or self.radarBot)
                    else dotColor=vis==true and self.visibleHumanColor or (vis==false and self.coveredHumanColor or self.radarHuman) end
                else
                    dotColor=record.bot and self.radarBot or self.radarHuman
                end
                render:rect(cx+rx*innerR-2.5,cy+ry*innerR-2.5,5,5,dotColor)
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
local HAZARD_RULES={
    {keys={"artillery","mortar","cruise","missile","rocket","barrage","airstrike","shell"},label="PHÁO / TÊN LỬA",radius=900,kind="area"},
    {keys={"cluster","c4","satchel","magnetic","detonat","explos","bomb"},label="BOM / C4",radius=650,kind="area"},
    {keys={"stun","flash","concuss","emp"},label="LỰU CHOÁNG",radius=500,kind="area"},
    {keys={"molotov","incendiary","flame","thermite","firebomb"},label="BOM LỬA",radius=500,kind="area"},
    {keys={"grenade","frag","throwable","throw","launcher"},label="LỰU ĐẠN",radius=600,kind="area"},
    {keys={"mine","claymore","tripwire","trap"},label="MÌN / BẪY",radius=450,kind="area"},
    {keys={"arrow","bow","volt","shock","recon","electric"},label="CUNG / MŨI TÊN",radius=420,kind="skill"},
    {keys={"drone","uav","dart","knife","sonic","sensor","beacon","turret","gadget","tactical","skill","ability","proj"},label="KỸ NĂNG / VẬT NÉM",radius=450,kind="skill"},
}

local HAZARD_SKIP={
    "pickup","deadbody","openbox","smoke","pawn","controller","camera","light",
    "widget","hud","manager","audio","sound","spawner","vehicle","building",
    "door","window","floor","wall","decals","foliage","landscape","sky","fog","postprocess",
    "character_ai","dfmcharacter","gpcharacter","playerstate","gamestate","gamemode",
}

local function isSkippedActor(low)
    if low:gsub("%s+","")=="" then return true end
    for _,bad in ipairs(HAZARD_SKIP) do
        if low:find(bad,1,true) then return true end
    end
    return false
end

local function classifyHazard(name,className)
    local low=(tostring(name or "").." "..tostring(className or "")):lower()
    if isSkippedActor(low) then return nil end
    for _,rule in ipairs(HAZARD_RULES) do
        for _,k in ipairs(rule.keys) do
            if low:find(k,1,true) then return rule end
        end
    end
    return nil
end

local RING_SEGS=10
local RING_COS,RING_SIN={},{}
for i=0,RING_SEGS do
    local a=i*(2*math.pi/RING_SEGS)
    RING_COS[i]=math.cos(a);RING_SIN[i]=math.sin(a)
end

function ESP:drawGroundRing(pos,radiusCm,color,thickness)
    local projection,render=self.projection,self.renderer
    local prev=nil
    local px,py,pz=pos.X,pos.Y,pos.Z
    local fast=projection.worldFast
    for i=0,RING_SEGS do
        local wx=px+RING_COS[i]*radiusCm
        local wy=py+RING_SIN[i]*radiusCm
        local pt=fast and fast(projection,wx,wy,pz) or projection:world(self.engine:vector(wx,wy,pz))
        if pt then
            if prev then render:line(prev.x,prev.y,pt.x,pt.y,color,thickness) end
            prev=pt
        else
            prev=nil
        end
    end
end

function ESP:drawHazards(snapshot,settings,delta)
    self.hazardCount=0
    if not settings.hazard_esp then return end
    if self.hazardWorld~=snapshot.world then
        self.hazardWorld=snapshot.world;self.hazardActors={};self.trackedHazards={}
        self.hazardChecked=setmetatable({},{__mode="k"})
        self.hazardCursor=0;self.hazardElapsed=.22
    end
    local origin=self.entities:position(snapshot.character)
    if not origin then return end
    self.hazardElapsed=self.hazardElapsed+(delta or 0)
    if self.hazardElapsed>=.22 then
        self.hazardElapsed=0
        local list=self.engine:actors(snapshot.world,{"GPWeaponBulletProjectile"},64)
        local seen={}
        for _,a in ipairs(list) do seen[a]=true end
        -- Quét nhẹ 120 actor mới sinh + 160 actor xoay vòng; bỏ qua ngay các actor tĩnh đã cache để không tụt FPS.
        local slice,nextCur=self.engine:actorSlice(snapshot.world,"Actor",self.hazardCursor,160,120)
        self.hazardCursor=nextCur
        for _,a in ipairs(slice) do
            if not seen[a] then seen[a]=true;list[#list+1]=a end
        end
        local checked=self.hazardChecked
        local now=self.clock
        for _,actor in ipairs(list) do
            if checked[actor]~=false then
                if self.engine:isValid(actor) and actor~=snapshot.character then
                    local hidden=self.engine:methodValue(actor,"IsHidden") or self.engine:read(actor,"bHidden")
                    if not hidden then
                        local cname=self.engine:name(self.engine:methodValue(actor,"GetName"))
                        local clsObj=self.engine:methodValue(actor,"GetClass")
                        local clsName=clsObj and self.engine:name(self.engine:methodValue(clsObj,"GetName")) or ""
                        local low=(cname.." "..clsName):lower()
                        if isSkippedActor(low) then
                            checked[actor]=false
                        else
                            local rule=classifyHazard(cname,clsName)
                            local byVelocity=false
                            if not rule then
                                local attached=self.engine:methodValue(actor,"GetAttachParentActor")
                                if not attached then
                                    local rawVel=self.engine:methodValue(actor,"GetVelocity")
                                    local vx,vy,vz=tonumber(rawVel and rawVel.X)or 0,tonumber(rawVel and rawVel.Y)or 0,tonumber(rawVel and rawVel.Z)or 0
                                    local spdSq=vx*vx+vy*vy+vz*vz
                                    if spdSq>=6400 and spdSq<=225000000 then
                                        local p=self.entities:position(actor)
                                        if p then
                                            local dx,dy,dz=p.X-origin.X,p.Y-origin.Y,p.Z-origin.Z
                                            if (dx*dx+dy*dy+dz*dz)<=100000000 then
                                                byVelocity=true
                                                rule={label="VẬT NÉM / SKILL",radius=550,kind="area"}
                                            end
                                        end
                                    end
                                end
                            end
                            if rule then
                                local radius=tonumber(self.engine:read(actor,"ExplosionRadius")
                                    or self.engine:read(actor,"DamageRadius")
                                    or self.engine:read(actor,"BlastRadius")
                                    or self.engine:read(actor,"EffectRadius")
                                    or self.engine:read(actor,"OuterRadius"))
                                if not radius or radius<100 or radius>3000 then radius=rule.radius end
                                local existing=self.trackedHazards[actor]
                                if existing then
                                    existing.lastSeen=now
                                    existing.hiddenSince=nil
                                    if not byVelocity then
                                        existing.label=rule.label;existing.radius=radius;existing.kind=rule.kind;existing.byVelocity=false
                                    end
                                else
                                    self.trackedHazards[actor]={
                                        actor=actor,
                                        label=rule.label,
                                        radius=radius,
                                        kind=rule.kind,
                                        firstSeen=now,
                                        lastSeen=now,
                                        byVelocity=byVelocity,
                                        wasAirborne=byVelocity,
                                    }
                                end
                            end
                        end
                    end
                else
                    checked[actor]=false
                end
            end
        end
        local active={}
        for actor,h in pairs(self.trackedHazards) do
            if not self.engine:isValid(actor) or (now-(h.firstSeen or now))>15 then
                self.trackedHazards[actor]=nil
            else
                local hidden=self.engine:methodValue(actor,"IsHidden") or self.engine:read(actor,"bHidden")
                if hidden then
                    h.hiddenSince=h.hiddenSince or now
                    if (now-h.hiddenSince)>.35 then
                        self.trackedHazards[actor]=nil
                    else
                        active[#active+1]=h
                    end
                else
                    h.hiddenSince=nil
                    active[#active+1]=h
                end
            end
        end
        self.hazardActors=active
    end
    if #self.hazardActors==0 then return end
    local render,projection=self.renderer,self.projection
    local fontSize=math.floor((tonumber(settings.font_size)or 18)+.5)
    local nearestDanger=nil
    local drawn=0
    local maxRange=math.min(120,settings.draw_range or 300)
    for _,h in ipairs(self.hazardActors) do
        if drawn>=6 then break end
        if self.engine:isValid(h.actor) then
            if h.ownerResolved==nil then
                local owner=self.engine:methodValue(h.actor,"GetCharacterOwner")
                    or self.engine:read(h.actor,"CharacterOwner")
                    or self.engine:methodValue(h.actor,"GetInstigator")
                    or self.engine:methodValue(h.actor,"GetOwner")
                h.owner=owner
                h.isSelf=(owner~=nil and owner==snapshot.character)
                h.isTeammate=false
                if owner and not h.isSelf and snapshot.team~=nil then
                    local oteam=self.entities:team(owner)
                    if oteam~=nil and oteam==snapshot.team then h.isTeammate=true end
                end
                h.ownerResolved=true
            end
            local isSelf=h.isSelf
            local isTeammate=settings.ignore_team and h.isTeammate
            local attached=self.engine:methodValue(h.actor,"GetAttachParentActor")
            local heldInHand=(attached~=nil and (attached==snapshot.character or (h.owner~=nil and attached==h.owner)))
            if not attached then h.wasAirborne=true end
            local pos=self.entities:position(h.actor)
            if pos and not (math.abs(pos.X)<1 and math.abs(pos.Y)<1 and math.abs(pos.Z)<1) then
                if not isTeammate and not heldInHand and (h.wasAirborne or not attached) then
                    local dx,dy,dz=pos.X-origin.X,pos.Y-origin.Y,pos.Z-origin.Z
                    local dist=math.sqrt(dx*dx+dy*dy+dz*dz)/100
                    if dist<=maxRange then
                        local isArea=h.kind=="area"
                        local color=isSelf and self.hazardSelfColor or (isArea and self.hazardDangerColor or self.hazardSkillColor)
                        local ringColor=isSelf and self.hazardSelfRingColor or (isArea and self.hazardRingColor or self.hazardSkillRingColor)
                        if settings.hazard_ring and dist<=65 then
                            self:drawGroundRing(pos,h.radius,ringColor,isArea and 2 or 1.5)
                        end
                        local scr=projection.worldFast and projection:worldFast(pos.X,pos.Y,pos.Z+25) or projection:world(self.engine:vector(pos.X,pos.Y,pos.Z+25))
                        if scr then
                            local tag=isSelf and (h.label.." (BẠN)") or h.label
                            local text=string.format("⚠ %s • %.0fm",tag,dist)
                            render:label(text,scr.x,scr.y-10,color,fontSize,360,-1)
                        end
                        local inside=dist<=(h.radius/100)
                        local dangerDist=math.max(12,h.radius/100+3)
                        if (not isSelf or inside) and dist<=dangerDist and (not nearestDanger or dist<nearestDanger.dist) then
                            nearestDanger={label=h.label,dist=dist,inside=inside}
                        end
                        drawn=drawn+1
                    end
                end
            end
        end
    end
    self.hazardCount=drawn
    if nearestDanger then
        local warnText=string.format("⚠ %s: %s • %.0fm",nearestDanger.inside and "TRONG VÙNG NỔ" or "CẢNH BÁO",nearestDanger.label,nearestDanger.dist)
        local cx=projection.centerX or ((projection.width or 1280)*.5)
        local topY=(projection.originY or 0)+62
        local bw=math.min(440,math.max(220,#warnText*11+28))
        local bh=math.ceil(fontSize*1.6)+10
        render:rect(cx-bw*.5,topY,bw,bh,self.hazardBannerBg)
        render:box(cx-bw*.5,topY,bw,bh,self.hazardDangerColor,1.5)
        render:label(warnText,cx,topY+4,self.textColor,fontSize,bw,1)
    end
end

function ESP:draw(snapshot,records,settings,delta)
    self.clock=self.clock+delta;self.humans,self.bots,self.unknown=0,0,0
    for _,record in ipairs(records) do
        if not record.teammate then
            if record.bot==true then self.bots=self.bots+1 elseif record.bot==false then self.humans=self.humans+1 else self.unknown=self.unknown+1 end
        end
    end
    if settings.radar then self:radar(snapshot,records,settings) end
    if not settings.esp then
        if settings.hazard_esp then pcall(self.drawHazards,self,snapshot,settings,delta) end
        return
    end
    local render,projection=self.renderer,self.projection
    local fontSize=math.floor((tonumber(settings.font_size)or 18)+.5)
    local rowHeight=math.ceil(fontSize*1.45)+4
    local painted,boneActors=0,0
    for _,record in ipairs(records) do
        if record.distance<=settings.draw_range and not (settings.ignore_team and record.teammate)
            and (settings.show_bots or record.bot~=true) then
            local p=record.position
            local half=record.halfHeight or 90
            local radius=record.radius or 28
            local head=self.entities:part(record.actor,"head")
            -- Tối ưu: chiếu nhanh qua fast_proj (worldFast tái sử dụng FVector) với 2 điểm đầu + chân capsule.
            local top=head and projection:worldFast(head.X,head.Y,head.Z+12)
                or projection:worldFast(p.X,p.Y,p.Z+half)
            local bottom=projection:worldFast(p.X,p.Y,p.Z-half)
            if top and bottom then
                local height=bottom.y-top.y
                if height<0 then top,bottom=bottom,top;height=-height end
                if height>=3 and height<projection.height*3 then
                    local width=math.max(4,height*(radius/math.max(1,half))*1.15)
                    local centerX=(top.x+bottom.x)*.5
                    local left=centerX-width*.5
                    top={x=centerX,y=top.y};bottom={x=centerX,y=bottom.y}
                    local color
                    if settings.esp_wall_check then
                        local visible=self.entities:isVisible(snapshot,record)
                        if record.knocked then
                            color=visible==true and self.knockedColor or self.coveredKnockedColor
                        elseif record.bot==true then
                            color=visible==true and self.visibleBotColor or (visible==false and self.coveredBotColor or self.botColor)
                        else
                            color=visible==true and self.visibleHumanColor or (visible==false and self.coveredHumanColor or self.humanColor)
                        end
                    else
                        color=record.knocked and self.knockedColor or (record.bot==true and self.botColor or self.humanColor)
                    end
                    if settings.ray then render:line(projection.centerX,projection.originY+30,top.x,top.y,color,settings.ray_width) end
                    if settings.box then render:box(left,top.y,width,height,color,1) end
                    if settings.health and record.health then
                        local fraction=math.max(0,math.min(1,record.health/math.max(1,record.maxHealth)))
                        render:rect(left-7,top.y,4,height,self.healthBackground)
                        local bucket=math.floor(fraction*20+.5);local tint=self.healthColors[bucket]
                        if not tint then tint=self.engine:color(1-bucket/20,bucket/20,.1,1);self.healthColors[bucket]=tint end
                        render:rect(left-7,top.y+height*(1-fraction),4,height*fraction,tint)
                    end
                    -- Dòng trên đầu tối giản: [GỤC] [Đội] Tên • 45m (đẩy lên trên nếu trùng, không đè thân địch)
                    local headParts={}
                    local identity=""
                    if record.knocked then identity="[GỤC]" end
                    if settings.team and record.team~=nil then
                        local teamTag="["..tostring(record.team).."]"
                        identity=identity~="" and (identity.." "..teamTag) or teamTag
                    end
                    if settings.name then
                        local shortName=cleanPlayerName(record.name,record.bot)
                        identity=identity~="" and (identity.." "..shortName) or shortName
                    end
                    if identity~="" then headParts[#headParts+1]=identity end
                    if settings.distance then headParts[#headParts+1]=string.format("%.0fm",record.distance) end
                    if #headParts>0 then
                        render:label(table.concat(headParts," • "),top.x,top.y-rowHeight-4,self.textColor,fontSize,420,-1)
                    end
                    -- Dòng dưới chân tối giản: tách gọn Trang bị (M5 G4 B3) và Tên súng ngắn gọn / Đặc vụ
                    local footY=math.max(bottom.y,top.y+18)+4
                    if settings.weapon or settings.helmet or settings.armor or settings.backpack or settings.operator then
                        local metadata=self:metadata(record)
                        local gear={}
                        for _,key in ipairs({"helmet","armor","backpack"}) do
                            if settings[key] and metadata.equipTags[key] then gear[#gear+1]=metadata.equipTags[key] end
                        end
                        local combat={}
                        if settings.weapon and metadata.weapon~="" then combat[#combat+1]=metadata.weapon end
                        if settings.operator and metadata.operator~="" then combat[#combat+1]=metadata.operator end
                        local gearLine=table.concat(gear," ")
                        local combatLine=table.concat(combat," • ")
                        if gearLine~="" and combatLine~="" then
                            local combined=gearLine.." • "..combatLine
                            local combinedLen=(utf8 and utf8.len and utf8.len(combined)) or #combined
                            if combinedLen<=24 then
                                render:label(combined,top.x,footY,self.gearColor,fontSize,420,1)
                            else
                                render:label(gearLine,top.x,footY,self.gearColor,fontSize,420,1)
                                render:label(combatLine,top.x,footY+rowHeight,self.textColor,fontSize,420,1)
                            end
                        elseif gearLine~="" then
                            render:label(gearLine,top.x,footY,self.gearColor,fontSize,420,1)
                        elseif combatLine~="" then
                            render:label(combatLine,top.x,footY,self.textColor,fontSize,420,1)
                        end
                    end
                    if settings.skeleton and boneActors<6 then
                        boneActors=boneActors+1
                        local points={}
                        for _,link in ipairs(Entities.links) do
                            for _,part in ipairs(link) do
                                if points[part]==nil then
                                    local point=self.entities:part(record.actor,part)
                                    points[part]=point and projection:worldFast(point.X,point.Y,point.Z) or false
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
    if settings.hazard_esp then pcall(self.drawHazards,self,snapshot,settings,delta) end
    self.status="Đã vẽ "..painted.." nhân vật"
end
return ESP
