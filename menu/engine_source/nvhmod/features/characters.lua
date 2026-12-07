local Characters={}
Characters.__index=Characters
local COLORS={{1,.05,.1},{.1,1,.25},{.1,.5,1},{1,.8,.05},{.85,.1,1},{.1,1,1}}
local MATERIAL="/Engine/EngineDebugMaterials/VolumeTranslucenceMaterial.VolumeTranslucenceMaterial"
function Characters.new(engine,resources,patches)
    return setmetatable({engine=engine,resources=resources,patches=patches,meshes={},scales={},status="Đã tắt"},Characters)
end
function Characters:restoreMesh(mesh,record)
    if self.engine:isValid(mesh)then
        local failed=false
        for index,material in pairs(record.originals)do
            local ok,result=self.engine:method(mesh,"SetMaterial",index,material)
            if not ok or result==false then failed=true end
        end
        if failed then self.status="Chưa khôi phục được vật liệu; giữ bản gốc để thử lại";return false end
    end
    for _,instance in pairs(record.instances)do self.engine:release(instance)end
    for _,material in pairs(record.originals)do self.engine:release(material)end
    self.engine:release(mesh);return true
end
function Characters:restoreMaterials()
    for mesh,record in pairs(self.meshes)do if self:restoreMesh(mesh,record)then self.meshes[mesh]=nil end end
    self.patches:restore("xray")
end
function Characters:restoreScales()
    for actor,scale in pairs(self.scales)do
        local ok,result=true,nil
        if self.engine:isValid(actor)then ok,result=self.engine:method(actor,"SetActorScale3D",scale)end
        if ok and result~=false then self.scales[actor]=nil end
    end
end
function Characters:highlight(mesh,settings)
    local material=self.resources.loaded[MATERIAL]
    if not material then
        if not self.materialRequested then self.materialRequested=true;self.resources:load(MATERIAL,function()end) end
        self.status=self.resources.errors[MATERIAL] or "Đang nạp vật liệu tô màu"
        return
    end
    local record=self.meshes[mesh]
    if not record then
        local count=tonumber(self.engine:methodValue(mesh,"GetNumMaterials")) or 0
        if count<=0 then return end
        record={originals={},instances={}};self.meshes[mesh]=record;self.engine:retain(mesh)
        for index=0,math.min(15,count-1) do
            local original=self.engine:methodValue(mesh,"GetMaterial",index)
            if original then
                self.engine:retain(original);record.originals[index]=original
                local instance=self.engine:methodValue(mesh,"CreateDynamicMaterialInstance",index,material)
                if not instance then instance=self.engine:methodValue(mesh,"CreateDynamicMaterialInstance",index,material,"None")end
                if not instance then instance=self.engine:staticValue(self.engine:resolve("KismetMaterialLibrary"),"CreateDynamicMaterialInstance",self.world,material) end
                if instance then
                    self.engine:retain(instance);record.instances[index]=instance
                    self.engine:method(mesh,"SetMaterial",index,instance)
                end
            end
        end
    end
    local signature=table.concat({settings.color_index,settings.brightness,settings.opacity,tostring(settings.xray)},":")
    if record.signature==signature then
        if self.clock>=(record.nextCheck or 0)then
            record.nextCheck=self.clock+.5
            for index,instance in pairs(record.instances)do
                local current=self.engine:methodValue(mesh,"GetMaterial",index)
                if current and current~=instance then
                    self.engine:retain(current);self.engine:release(record.originals[index]);record.originals[index]=current
                    self.engine:method(mesh,"SetMaterial",index,instance)
                end
            end
        end
        return
    end
    local color=COLORS[settings.color_index] or COLORS[1]
    local tint=self.engine:color(color[1]*settings.brightness,color[2]*settings.brightness,color[3]*settings.brightness,settings.opacity)
    local applied=0
    for _,instance in pairs(record.instances) do
        local ok,result=self.engine:method(instance,"SetVectorParameterValue","Color",tint)
        if ok and result~=false then applied=applied+1 end
        local base=self.engine:methodValue(instance,"GetMaterial")
        if base and type(self.engine:read(base,"bDisableDepthTest"))=="boolean" then self.patches:set("xray",base,"bDisableDepthTest",settings.xray) end
    end
    if applied>0 then record.signature=signature end
    self.status=applied>0 and "Đã cập nhật màu nhân vật" or "Chưa tạo được vật liệu động"
end
function Characters:update(snapshot,records,settings,delta)
    self.clock=(self.clock or 0)+(delta or .016)
    if self.world~=snapshot.world then self:stop();self.world=snapshot.world;self.materialRequested=false end
    if not settings.highlight and next(self.meshes) then self:restoreMaterials() end
    if not settings.scale and next(self.scales) then self:restoreScales() end
    if not settings.highlight and not settings.scale and not next(self.meshes)and not next(self.scales)then self.status="Đã tắt";return end
    local wantedMeshes,wantedScales={},{}
    local function changeScale(actor)
        local original=self.scales[actor] or self.engine:methodValue(actor,"GetActorScale3D")
        if not original then return end
        if not self.scales[actor] then self.scales[actor]=original end
        local factor=settings.scale_percent/100
        local x,y,z=self.engine:read(original,"X"),self.engine:read(original,"Y"),self.engine:read(original,"Z")
        if type(x)=="number" and type(y)=="number" and type(z)=="number" then
            self.engine:method(actor,"SetActorScale3D",self.engine:vector(x*factor,y*factor,z*factor));wantedScales[actor]=true
        end
    end
    for _,record in ipairs(records) do
        if not record.teammate and (settings.show_bots or record.bot~=true) then
            if settings.highlight and record.mesh then self:highlight(record.mesh,settings);wantedMeshes[record.mesh]=true end
            if settings.scale then changeScale(record.actor) end
        end
    end
    if settings.scale and settings.scale_self then changeScale(snapshot.character) end
    for mesh,record in pairs(self.meshes) do
        if not wantedMeshes[mesh] then
            if self:restoreMesh(mesh,record)then self.meshes[mesh]=nil end
        end
    end
    for actor,scale in pairs(self.scales) do
        if not wantedScales[actor]then
            local ok,result=self.engine:method(actor,"SetActorScale3D",scale)
            if ok and result~=false then self.scales[actor]=nil end
        end
    end
    if not settings.xray then self.patches:restore("xray") end
    if not settings.highlight and not settings.scale then
        self.status=(next(self.meshes)or next(self.scales))and "Đang chờ khôi phục giá trị gốc"or "Đã tắt"
    end
end
function Characters:stop() self:restoreMaterials();self:restoreScales() end
return Characters
