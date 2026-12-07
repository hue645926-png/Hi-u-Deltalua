local Math=require("nvhmod.engine.math3d")
local Entities={}
Entities.__index=Entities
local ALIASES={
    head={"head","biphead","skull"},chest={"spine2","spine03","chest","spine3"},
    abdomen={"spine1","spine02","spine"},pelvis={"pelvis","hips","hip"},
    leftUpperArm={"upperarml","leftarm","leftupperarm"},leftForearm={"lowerarml","leftforearm"},leftHand={"handl","lefthand"},
    rightUpperArm={"upperarmr","rightarm","rightupperarm"},rightForearm={"lowerarmr","rightforearm"},rightHand={"handr","righthand"},
    leftThigh={"thighl","leftupleg","leftthigh"},leftCalf={"calfl","leftleg","leftcalf"},leftFoot={"footl","leftfoot"},
    rightThigh={"thighr","rightupleg","rightthigh"},rightCalf={"calfr","rightleg","rightcalf"},rightFoot={"footr","rightfoot"},
}
Entities.links={{"head","chest"},{"chest","abdomen"},{"abdomen","pelvis"},
    {"chest","leftUpperArm"},{"leftUpperArm","leftForearm"},{"leftForearm","leftHand"},
    {"chest","rightUpperArm"},{"rightUpperArm","rightForearm"},{"rightForearm","rightHand"},
    {"pelvis","leftThigh"},{"leftThigh","leftCalf"},{"leftCalf","leftFoot"},
    {"pelvis","rightThigh"},{"rightThigh","rightCalf"},{"rightCalf","rightFoot"}}
function Entities.new(engine)
    return setmetatable({engine=engine,actors={},elapsed=1,clock=0,boneCache=setmetatable({}, {__mode="k"}),metadata=setmetatable({}, {__mode="k"}),partCache={},status="Đang chờ nhân vật"},Entities)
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
    local point=Math.point(self.engine:methodValue(mesh,"GetSocketLocation",bone));cached[part]=point or false;return point
end
function Entities:visible(snapshot,actor,position)
    local ok,result=self.engine:method(snapshot.controller,"LineOfSightTo",actor,
        self.engine:vector(position.X,position.Y,position.Z),false)
    if ok and type(result)=="boolean" then return result end
    return nil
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
    return{halfHeight=half,radius=radius,time=self.clock,valid=valid,health=hp,maxHealth=maximum,bot=bot,team=self:team(actor),name=name,mesh=mesh,
        dead=self.engine:methodValue(actor,"IsDead")==true}
end
function Entities:update(snapshot,delta)
    self.clock=self.clock+delta;self.partCache={};self.boneStepsLeft=48;self.metadataUpdates=0
    if self.world~=snapshot.world then
        self.world=snapshot.world;self.actors={};self.elapsed=1
        self.boneCache=setmetatable({}, {__mode="k"});self.metadata=setmetatable({}, {__mode="k"});self.localTeamAt=nil
        self.metadataCursor=1
    end
    self.elapsed=self.elapsed+delta
    if self.elapsed>=.75 then self.elapsed=0;self:scan(snapshot)end
    local result={};local origin=self:position(snapshot.character);if not origin then return result end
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
            if metadata and metadata.valid and not metadata.dead and(metadata.health==nil or metadata.health>0)then
                local position=self:position(actor)
                if position then
                    result[#result+1]={actor=actor,position=position,health=metadata.health,maxHealth=metadata.maxHealth,
                        halfHeight=metadata.halfHeight,radius=metadata.radius,bot=metadata.bot,team=metadata.team,name=metadata.name,mesh=metadata.mesh,
                        teammate=localTeam~=nil and metadata.team~=nil and localTeam==metadata.team,distance=Math.distance(origin,position)/100}
                end
            end
        end
    end
    table.sort(result,function(a,b)return a.distance<b.distance end)
    return result
end
return Entities
