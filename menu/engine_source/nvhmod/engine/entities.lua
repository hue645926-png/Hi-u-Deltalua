local Math=require("nvhmod.engine.math3d")
local Entities={}
Entities.__index=Entities
local ALIASES={
    head={"head","biphead","skull"},neck={"neck","neck01","neck1"},chest={"spine2","spine03","chest","spine3"},
    abdomen={"spine1","spine02","spine"},pelvis={"pelvis","hips","hip"},
    leftUpperArm={"upperarml","leftarm","leftupperarm","lshoulder"},leftForearm={"lowerarml","leftforearm","larm"},leftHand={"handl","lefthand","lhand"},
    rightUpperArm={"upperarmr","rightarm","rightupperarm","rshoulder"},rightForearm={"lowerarmr","rightforearm","rarm"},rightHand={"handr","righthand","rhand"},
    leftThigh={"thighl","leftupleg","leftthigh","lupleg"},leftCalf={"calfl","leftleg","leftcalf"},leftFoot={"footl","leftfoot","lfoot"},
    rightThigh={"thighr","rightupleg","rightthigh","rupleg"},rightCalf={"calfr","rightleg","rightcalf"},rightFoot={"footr","rightfoot","rfoot"},
}
Entities.links={{"head","chest"},{"chest","abdomen"},{"abdomen","pelvis"},
    {"chest","leftUpperArm"},{"leftUpperArm","leftForearm"},{"leftForearm","leftHand"},
    {"chest","rightUpperArm"},{"rightUpperArm","rightForearm"},{"rightForearm","rightHand"},
    {"pelvis","leftThigh"},{"leftThigh","leftCalf"},{"leftCalf","leftFoot"},
    {"pelvis","rightThigh"},{"rightThigh","rightCalf"},{"rightCalf","rightFoot"}}
function Entities.new(engine)
    return setmetatable({engine=engine,actors={},deadActors={},elapsed=1,clock=0,boneCache=setmetatable({}, {__mode="k"}),
        metadata=setmetatable({}, {__mode="k"}),visCache=setmetatable({}, {__mode="k"}),partCache={},
        localAttached={},localAttachedAt=-1,status="Đang chờ nhân vật"},Entities)
end
function Entities:position(actor)
    return Math.point(self.engine:methodValue(actor,"K2_GetActorLocation"))
end
function Entities:mesh(actor)
    return self.engine:read(actor,"Mesh") or self.engine:methodValue(actor,"GetMesh")or self.engine:component(actor,"SkeletalMeshComponent")
end
function Entities:team(actor)
    local state=self.engine:read(actor,"PlayerState") or self.engine:methodValue(actor,"GetPlayerState")
    return self.engine:methodValue(actor,"GetTeamID") or self.engine:read(actor,"TeamID")
        or self.engine:methodValue(state,"GetTeamID") or self.engine:read(state,"TeamID")
end
function Entities:health(actor)
    local component=self.engine:methodValue(actor,"GetHealthComp") or self.engine:component(actor,"DFMHealthDataComponent")
    local source=component or actor
    local health=self.engine:methodValue(source,"GetHealth") or self.engine:methodValue(actor,"GetCurrentHealth")
    local maximum=self.engine:methodValue(source,"GetHealthMAX")or self.engine:methodValue(source,"GetHealthMax")
        or self.engine:methodValue(source,"GetMaxHealth")or self.engine:methodValue(actor,"GetMaxHealth")or self.engine:read(source,"MaxHealth")
    return tonumber(health),tonumber(maximum) or 100
end
function Entities:isAI(actor)
    local value=self.engine:methodValue(actor,"IsAI")
    if type(value)=="boolean" then return value end
    local state=self.engine:read(actor,"PlayerState") or self.engine:methodValue(actor,"GetPlayerState")
    value=self.engine:read(state,"bIsABot")
    if type(value)=="boolean" then return value end
    local className=self.engine:text(self.engine:methodValue(actor,"GetName")):lower()
    if className:find("rangetarget",1,true) then return true end
    return nil
end
function Entities:boneNames(mesh)
    local key=self.engine:read(mesh,"SkeletalMesh") or mesh
    local job=self.boneCache[key]
    if not job then
        local count=tonumber(self.engine:methodValue(mesh,"GetNumBones"))or 0
        if count<=0 then return{}end
        job={mapping={},index=0,count=math.min(256,count)};self.boneCache[key]=job
    end
    if job.index>=job.count or(self.boneStepsLeft or 48)<=0 then return job.mapping end
    local discovered=job.mapping
    for index=job.index,math.min(job.count-1,job.index+15)do
        if(self.boneStepsLeft or 48)<=0 then break end
        self.boneStepsLeft=(self.boneStepsLeft or 48)-1;job.index=index+1
        local name=self.engine:methodValue(mesh,"GetBoneName",index)
        local text=self.engine:name(name):lower():gsub("[^%w]","")
        for part,aliases in pairs(ALIASES) do
            if not discovered[part] then
                for _,alias in ipairs(aliases) do
                    if text==alias or text:sub(-#alias)==alias then discovered[part]=name;break end
                end
            end
        end
    end
    return discovered
end
function Entities:part(actor,part)
    local cached=self.partCache[actor]
    if not cached then cached={};self.partCache[actor]=cached end
    if cached[part]~=nil then return cached[part]or nil end
    local mesh=self:mesh(actor)
    if not mesh then return nil end
    local bone=self:boneNames(mesh)[part]
    if not bone then return nil end
    local point=Math.point(self.engine:methodValue(mesh,"GetSocketLocation",bone))
        or Math.point(self.engine:methodValue(mesh,"GetBoneLocation",bone))
    cached[part]=point or false;return point
end
function Entities:cameraOrigin(snapshot)
    if self.frameCameraAt==self.clock and self.frameCamera then return self.frameCamera end
    local camera=self.engine:read(snapshot.controller,"PlayerCameraManager")
    local point=Math.point(self.engine:methodValue(camera,"GetCameraLocation"))
        or Math.point(self.engine:methodValue(snapshot.controller,"GetFocalLocation"))
    if not point then
        local localPos=self:position(snapshot.character)
        if localPos then point={X=localPos.X,Y=localPos.Y,Z=localPos.Z+64} end
    end
    self.frameCamera=point;self.frameCameraAt=self.clock
    return point
end
function Entities:traceEnv(snapshot)
    local kismet=self.engine:resolve("KismetSystemLibrary")
    if not kismet or type(self.engine:read(kismet,"LineTraceSingle"))~="function" then return nil end
    local env=self.traceCache
    if not env then
        local queryEnum=self.engine:resolve("ETraceTypeQuery")
        local debugEnum=self.engine:resolve("EDrawDebugTrace")
        local channel=self.engine:read(queryEnum,"Visibility")
        if channel==nil then channel=self.engine:read(queryEnum,"TraceTypeQuery1") end
        local drawNone=self.engine:read(debugEnum,"None")
        if channel==nil or drawNone==nil then return nil end
        env={
            channel=channel,drawNone=drawNone,
            traceColor=self.engine:color(0,0,0,0),
            hitResult=self.engine:construct("HitResult") or self.engine:construct("FHitResult") or {},
        }
        self.traceCache=env
    end
    -- Cache danh sách vũ khí/phụ kiện đính kèm của nhân vật local 1 giây/lần thay vì quét mọi frame.
    if snapshot.character and (self.localAttachedOwner~=snapshot.character or self.clock-self.localAttachedAt>=1) then
        self.localAttachedOwner=snapshot.character;self.localAttachedAt=self.clock
        local attached={}
        local out=self.engine:methodValue(snapshot.character,"GetAttachedActors",attached) or attached
        self.localAttached=self.engine:arrayValues(out,8)
    end
    return kismet,env
end
function Entities:traceLine(snapshot,actor,origin,target)
    local kismet,env=self:traceEnv(snapshot)
    if not kismet or not env then return nil end
    local startVec=self.engine:vector(origin.X,origin.Y,origin.Z)
    local endVec=self.engine:vector(target.X,target.Y,target.Z)
    if not startVec or not endVec then return nil end
    -- Không gọi GetAttachedActors lên từng địch mỗi frame để tránh lag; kiểm tra hitOwner nếu tia chạm phụ kiện địch.
    local ignored=self.engine:newArray("Actor")
    if ignored then
        if snapshot.character then pcall(ignored.Add,ignored,snapshot.character) end
        for _,child in ipairs(self.localAttached) do pcall(ignored.Add,ignored,child) end
        pcall(ignored.Add,ignored,actor)
    else
        ignored={}
        if snapshot.character then ignored[#ignored+1]=snapshot.character end
        for _,child in ipairs(self.localAttached) do ignored[#ignored+1]=child end
        ignored[#ignored+1]=actor
    end
    local ok,hit,outHit=self.engine:static(kismet,"LineTraceSingle",snapshot.world,startVec,endVec,env.channel,false,ignored,env.drawNone,env.hitResult,true,env.traceColor,env.traceColor,0)
    if not ok or type(hit)~="boolean" then return nil end
    self.visibilityMode="LineTraceSingle"
    if not hit then return true end
    local hitRec=(type(outHit)=="table" or type(outHit)=="userdata") and outHit or env.hitResult
    local hitActor=self.engine:read(hitRec,"Actor") or self.engine:read(hitRec,"HitObjectHandle")
    if hitActor==actor then return true end
    if hitActor and (self.engine:methodValue(hitActor,"GetOwner")==actor or self.engine:methodValue(hitActor,"GetAttachParentActor")==actor) then
        return true
    end
    return false
end
function Entities:visible(snapshot,actor,position)
    if not snapshot or not actor then return nil end
    local origin=self:cameraOrigin(snapshot)
    local target=position or self:part(actor,"chest") or self:part(actor,"head") or self:position(actor)
    if origin and target then
        local traced=self:traceLine(snapshot,actor,origin,target)
        if type(traced)=="boolean" then return traced end
    end
    -- AController::LineOfSightTo(Other, ViewPoint, bAlternateChecks) nhận ViewPoint là vị trí camera/mắt local.
    local viewPoint=origin and self.engine:vector(origin.X,origin.Y,origin.Z) or self.engine:vector(0,0,0)
    local ok,result=self.engine:method(snapshot.controller,"LineOfSightTo",actor,viewPoint,false)
    if ok and type(result)=="boolean" then self.visibilityMode="LineOfSightTo";return result end
    return nil
end
function Entities:isVisible(snapshot,record)
    if not snapshot or not record or not record.actor then return nil end
    local cached=self.visCache[record.actor]
    local dist=record.distance or 0
    local ttl=dist<=60 and .15 or (dist<=130 and .25 or .40)
    if cached and self.clock-cached.time<ttl then return cached.value end
    -- Giới hạn cứng tối đa 3 truy vấn check tường mỗi tick (round-robin tự nhiên nhờ TTL) để không tụt FPS.
    if (self.visQueriesLeft or 3)<=0 then return cached and cached.value or nil end
    self.visQueriesLeft=(self.visQueriesLeft or 3)-1
    local chest=self:part(record.actor,"chest")
    local head=self:part(record.actor,"head")
    local primary=chest or (head and {X=head.X,Y=head.Y,Z=head.Z+6}) or (record.position and {X=record.position.X,Y=record.position.Y,Z=record.position.Z+45})
    local seen=self:visible(snapshot,record.actor,primary)
    -- Chỉ bắn tia thứ 2 lên đầu ở cự ly gần (<= 55m) khi địch ló đầu sau vật cản để tiết kiệm CPU ở tầm xa.
    if seen==false and dist<=55 and head and primary~=head and (self.visQueriesLeft or 0)>0 then
        self.visQueriesLeft=self.visQueriesLeft-1
        local headSeen=self:visible(snapshot,record.actor,{X=head.X,Y=head.Y,Z=head.Z+8})
        if headSeen==true then seen=true end
    end
    if type(seen)=="boolean" then self.visCache[record.actor]={value=seen,time=self.clock} end
    return seen
end
function Entities:scan(snapshot)
    local actors,seen={},{}
    local function add(actor)
        if self.engine:isValid(actor) and actor~=snapshot.character and not seen[actor] then
            seen[actor]=true;actors[#actors+1]=actor
        end
    end
    local gameplay=self.engine:resolve("GameplayStatics")
    local state=self.engine:staticValue(gameplay,"GetGameState",snapshot.world)
    for _,playerState in ipairs(self.engine:arrayValues(self.engine:read(state,"PlayerArray"),256)) do
        add(self.engine:methodValue(playerState,"GetPawn") or self.engine:read(playerState,"PawnPrivate"))
    end
    local scanned,supported=self.engine:actors(snapshot.world,{"Pawn","RangeTarget","RangeTargetActor"},512)
    for _,actor in ipairs(scanned) do add(actor) end
    self.actors=actors
    self.status=(supported or #actors>0) and ("Đã quét "..#actors.." nhân vật") or "API danh sách nhân vật chưa khả dụng"
end
function Entities:equipment(actor)
    local component=self.engine:component(actor,"SOLCharacterEquipComponent") or self.engine:component(actor,"CharacterEquipComponent")
    local enum=self.engine:resolve("EEquipmentType")
    local result={}
    for label,names in pairs({helmet={"Helmet","Head"},armor={"BreastPlate","BodyArmor","Armor"},backpack={"Backpack","Bag"}}) do
        local kind
        for _,name in ipairs(names) do kind=self.engine:read(enum,name);if kind~=nil then break end end
        if kind~=nil then
            local id=self.engine:id(self.engine:methodValue(component,"GetEquipmentItemIdByType",kind))
            if id then result[label]=id end
        end
    end
    return result
end
function Entities:describe(actor)
    local hp,maximum=self:health(actor)
    local state=self.engine:read(actor,"PlayerState")or self.engine:methodValue(actor,"GetPlayerState")
    local mesh=self:mesh(actor);local bot=self:isAI(actor)
    local valid=state~=nil or hp~=nil or bot~=nil or(mesh and(tonumber(self.engine:methodValue(mesh,"GetNumBones"))or 0)>0)
    local name=bot==true and "BOT"or self.engine:text(self.engine:methodValue(state,"GetPlayerName"))
    if name==""then name=bot==nil and "CHƯA RÕ"or "NGƯỜI"end
    local capsule=self.engine:read(actor,"CapsuleComponent")
    local half=tonumber(self.engine:methodValue(capsule,"GetScaledCapsuleHalfHeight"))
    local radius=tonumber(self.engine:methodValue(capsule,"GetScaledCapsuleRadius"))
    local dead=self.engine:methodValue(actor,"IsDead")==true
    local dying=self.engine:methodValue(actor,"IsDying")==true or self.engine:methodValue(actor,"IsDowned")==true
        or self.engine:methodValue(actor,"IsKnockedDown")==true or self.engine:methodValue(actor,"IsDBNO")==true
        or self.engine:read(actor,"bIsDying")==true or self.engine:read(actor,"bIsDowned")==true
    local healthComp=self.engine:methodValue(actor,"GetHealthComp") or self.engine:component(actor,"DFMHealthDataComponent")
    local dyingHp=tonumber(self.engine:methodValue(healthComp or actor,"GetDyingHealth") or self.engine:read(healthComp or actor,"DyingHealth"))
    local knocked=not dead and (dying or (dyingHp~=nil and dyingHp>0 and (hp==nil or hp<=0)) or (hp~=nil and hp<=0))
    if knocked and dyingHp and dyingHp>0 then hp=dyingHp end
    return{halfHeight=half,radius=radius,time=self.clock,valid=valid,health=hp,maxHealth=maximum,bot=bot,team=self:team(actor),name=name,mesh=mesh,
        dead=dead,knocked=knocked}
end
function Entities:update(snapshot,delta)
    self.clock=self.clock+delta;self.partCache={};self.boneStepsLeft=48;self.metadataUpdates=0;self.visQueriesLeft=3
    if self.world~=snapshot.world then
        self.world=snapshot.world;self.actors={};self.elapsed=1
        self.boneCache=setmetatable({}, {__mode="k"});self.metadata=setmetatable({}, {__mode="k"});self.visCache=setmetatable({}, {__mode="k"})
        self.traceCache=nil;self.localAttached={};self.localAttachedOwner=nil;self.localTeamAt=nil;self.metadataCursor=1
    end
    self.elapsed=self.elapsed+delta
    if self.elapsed>=.75 then self.elapsed=0;self:scan(snapshot)end
    local result={};local deadList={};local origin=self:position(snapshot.character);if not origin then self.deadActors=deadList;return result end
    if not self.localTeamAt or self.clock>=self.localTeamAt then self.localTeam=self:team(snapshot.character);self.localTeamAt=self.clock+.5 end
    local localTeam=self.localTeam
    local total=#self.actors;local inspected=0
    while total>0 and inspected<total and self.metadataUpdates<12 do
        local index=((self.metadataCursor or 1)-1)%total+1;local actor=self.actors[index]
        self.metadataCursor=index%total+1;inspected=inspected+1
        local old=self.metadata[actor]
        if self.engine:isValid(actor)and(not old or self.clock-old.time>=.25)then
            self.metadata[actor]=self:describe(actor);self.metadataUpdates=self.metadataUpdates+1
        end
    end
    for _,actor in ipairs(self.actors)do
        if self.engine:isValid(actor)then
            local metadata=self.metadata[actor]
            if metadata and metadata.valid then
                if metadata.dead then
                    deadList[#deadList+1]=actor
                elseif metadata.knocked or metadata.health==nil or metadata.health>0 then
                    local position=self:position(actor)
                    if position then
                        result[#result+1]={actor=actor,position=position,health=metadata.health,maxHealth=metadata.maxHealth,
                            halfHeight=metadata.halfHeight,radius=metadata.radius,bot=metadata.bot,team=metadata.team,name=metadata.name,mesh=metadata.mesh,
                            knocked=metadata.knocked==true,
                            teammate=localTeam~=nil and metadata.team~=nil and localTeam==metadata.team,distance=Math.distance(origin,position)/100}
                    end
                end
            end
        end
    end
    self.deadActors=deadList
    table.sort(result,function(a,b)return a.distance<b.distance end)
    return result
end
return Entities

