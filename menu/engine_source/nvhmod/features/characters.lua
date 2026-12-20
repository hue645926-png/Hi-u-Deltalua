local Characters={}
Characters.__index=Characters
local COLORS={{1,.05,.1},{.08,1,.28},{.1,.5,1},{1,.8,.05},{.85,.1,1},{.1,1,1}}
local MATERIAL_BASE="/Engine/EngineDebugMaterials/VolumeTranslucenceMaterial.VolumeTranslucenceMaterial"

function Characters.new(engine,resources,patches,entities)
    return setmetatable({engine=engine,resources=resources,patches=patches,entities=entities,
        meshes={},scales={},requested={},xrayMode="",status="Đã tắt"},Characters)
end

function Characters:ensureMaterial(path)
    if self.resources.loaded[path] then return self.resources.loaded[path] end
    if not self.requested[path] and not self.resources.errors[path] then
        self.requested[path]=true
        self.resources:load(path,function()end)
    end
    return self.resources.loaded[path]
end

function Characters:selectMaterial(xray)
    local base=self:ensureMaterial(MATERIAL_BASE)
    -- Giữ vật liệu có tham số Color đang dùng cho mesh. Widget3DPassThrough
    -- cần texture SlateUI; MID vẫn tạo được nhưng mesh có thể trở nên trong suốt.
    if base then return base,"VolumeTranslucence" end
    return nil,nil
end

function Characters:restoreMeshXray(mesh,record)
    if not self.engine:isValid(mesh) then return true end
    local restored=true
    if record.customDepthChanged then
        local ok,result=self.engine:method(mesh,"SetRenderCustomDepth",record.origCustomDepth==true)
        local good=ok and result~=false
        if type(record.origStencil)=="number" then
            local set,value=self.engine:method(mesh,"SetCustomDepthStencilValue",record.origStencil)
            good=good and set and value~=false
        end
        if good then record.customDepthChanged=nil else restored=false end
    end
    if record.boundsChanged then
        local origBounds=type(record.origBounds)=="number" and record.origBounds or 1
        local ok,result=self.engine:method(mesh,"SetBoundsScale",origBounds)
        if not ok or result==false then ok=self.engine:write(mesh,"BoundsScale",origBounds) end
        if ok then record.boundsChanged=nil else restored=false end
    end
    if record.dirtyXray then
        self.engine:method(mesh,"MarkRenderStateDirty")
        record.dirtyXray=nil
    end
    return restored
end

function Characters:restoreMesh(mesh,record)
    if self.engine:isValid(mesh)then
        if not self:restoreMeshXray(mesh,record)then return false end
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

function Characters:pickColorIndex(settings,visible)
    local exposed=settings.color_index or 2
    if not settings.chams_wall_check or visible~=false then return exposed end
    local hidden=settings.hidden_color_index or 1
    if hidden==exposed then hidden=(exposed%#COLORS)+1 end
    return hidden
end

function Characters:rebuildInstances(mesh,record,material)
    local replacement={};local complete=true
    for index in pairs(record.originals)do
        local instance=self.engine:methodValue(mesh,"CreateDynamicMaterialInstance",index,material)
        if not instance then instance=self.engine:methodValue(mesh,"CreateDynamicMaterialInstance",index,material,"None")end
        if not instance then instance=self.engine:staticValue(self.engine:resolve("KismetMaterialLibrary"),"CreateDynamicMaterialInstance",self.world,material) end
        if instance then
            local ok,result=self.engine:method(mesh,"SetMaterial",index,instance)
            if ok and result~=false and self.engine:methodValue(mesh,"GetMaterial",index)==instance then
                self.engine:retain(instance);replacement[index]=instance
            else complete=false end
        else complete=false end
    end
    -- Chỉ thả MID cũ sau khi slot thay thế đã được xác nhận. Giữ màu khi tạo lỗi.
    for index,instance in pairs(replacement)do
        if record.instances[index]then self.engine:release(record.instances[index])end
        record.instances[index]=instance
    end
    if complete then record.material=material end
    record.signature=nil
    return complete
end

function Characters:applyXrayFlags(mesh,record,material,xray,visible)
    local flags={}
    -- 1. Đặt bDisableDepthTest trên vật liệu gốc trước khi đánh dấu dirty render state.
    if material and type(self.engine:read(material,"bDisableDepthTest"))=="boolean" then
        local applied=self.patches:set("xray",material,"bDisableDepthTest",xray==true)
        if applied and self.engine:read(material,"bDisableDepthTest")==xray then flags[#flags+1]="depth-readback" end
    end
    for _,instance in pairs(record.instances)do
        local base=self.engine:methodValue(instance,"GetMaterial")
        if base and base~=material and type(self.engine:read(base,"bDisableDepthTest"))=="boolean" then
            self.patches:set("xray",base,"bDisableDepthTest",xray==true)
        end
    end
    if xray then
        -- 2. Mở rộng BoundsScale để UE4 Mobile Hardware Occlusion Culling không ẩn mesh địch khi nấp sau tường/đá.
        if not record.boundsChanged then
            record.origBounds=tonumber(self.engine:read(mesh,"BoundsScale")) or 1
            local ok,res=self.engine:method(mesh,"SetBoundsScale",10)
            if not ok or res==false then ok=self.engine:write(mesh,"BoundsScale",10) end
            if ok then record.boundsChanged=true;flags[#flags+1]="bounds" end
        else flags[#flags+1]="bounds" end
        -- 3. Bật CustomDepth + StencilValue (hỗ trợ kênh viền/xuyên tường của engine nếu bật post-process).
        local stencil=visible==false and 2 or 1
        if not record.customDepthChanged then
            record.origCustomDepth=self.engine:read(mesh,"bRenderCustomDepth")==true
            record.origStencil=tonumber(self.engine:read(mesh,"CustomDepthStencilValue")) or 0
        end
        local okDepth,resDepth=self.engine:method(mesh,"SetRenderCustomDepth",true)
        if okDepth and resDepth~=false then
            self.engine:method(mesh,"SetCustomDepthStencilValue",stencil)
            record.customDepthChanged=true;flags[#flags+1]="stencil"
        end
        self.engine:method(mesh,"MarkRenderStateDirty")
        record.dirtyXray=true
    else
        self:restoreMeshXray(mesh,record)
    end
    return table.concat(flags,"+")
end

function Characters:highlight(mesh,settings,visible)
    local material,materialKind=self:selectMaterial(settings.xray==true)
    if not material then
        self.status=self.resources.errors[MATERIAL_BASE] or "Đang nạp vật liệu tô màu"
        return false
    end
    -- Đặt bDisableDepthTest trước khi tạo DynamicMaterialInstance để vật liệu nhận đúng cờ ngay từ đầu.
    if settings.xray and type(self.engine:read(material,"bDisableDepthTest"))=="boolean" then
        self.patches:set("xray",material,"bDisableDepthTest",true)
    end
    local record=self.meshes[mesh]
    if not record then
        local count=tonumber(self.engine:methodValue(mesh,"GetNumMaterials")) or 0
        if count<=0 then return false end
        record={originals={},instances={},material=nil};self.meshes[mesh]=record;self.engine:retain(mesh)
        for index=0,math.min(15,count-1) do
            local original=self.engine:methodValue(mesh,"GetMaterial",index)
            if original then
                self.engine:retain(original);record.originals[index]=original
            end
        end
        self:rebuildInstances(mesh,record,material)
    elseif record.material~=material then
        self:rebuildInstances(mesh,record,material)
    end
    local colorIdx=self:pickColorIndex(settings,visible)
    local visTag=visible==false and 0 or 1
    local signature=table.concat({materialKind,colorIdx,settings.brightness,settings.opacity,tostring(settings.xray),visTag},":")
    if record.signature==signature then
        if not settings.xray and (record.boundsChanged or record.customDepthChanged)then self:restoreMeshXray(mesh,record)end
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
        return true
    end
    local color=COLORS[colorIdx] or COLORS[1]
    local tint=self.engine:color(color[1]*settings.brightness,color[2]*settings.brightness,color[3]*settings.brightness,settings.opacity)
    local applied=0
    for _,instance in pairs(record.instances) do
        local ok1,r1=self.engine:method(instance,"SetVectorParameterValue","Color",tint)
        local ok2,r2=self.engine:method(instance,"SetVectorParameterValue","TintColorAndOpacity",tint)
        if (ok1 and r1~=false) or (ok2 and r2~=false) then
            applied=applied+1
        else
            local ok3,r3=self.engine:method(instance,"SetVectorParameterValue","EmissiveColor",tint)
            if ok3 and r3~=false then applied=applied+1 end
        end
    end
    local xrayFlags=self:applyXrayFlags(mesh,record,material,settings.xray==true,visible)
    self.xrayMode=materialKind..(xrayFlags~="" and ("["..xrayFlags.."]") or "")
    if applied>0 then record.signature=signature;record.colorIndex=colorIdx end
    return applied>0
end

function Characters:update(snapshot,records,settings,delta)
    self.clock=(self.clock or 0)+(delta or .016)
    if self.world~=snapshot.world then self:stop();self.world=snapshot.world;self.requested={} end
    if not settings.highlight and next(self.meshes) then self:restoreMaterials() end
    if not settings.scale and next(self.scales) then self:restoreScales() end
    if not settings.highlight and not settings.scale and not next(self.meshes)and not next(self.scales)then self.status="Đã tắt";return end
    local wantedMeshes,wantedScales={},{}
    local exposedCount,coveredCount,coloredCount=0,0,0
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
            if settings.highlight and record.mesh and not (settings.combat_mode and record.bot==true) then
                local visible=nil
                if settings.chams_wall_check and self.entities and snapshot then
                    visible=self.entities:isVisible(snapshot,record)
                end
                if self:highlight(record.mesh,settings,visible) then
                    coloredCount=coloredCount+1
                    if visible==true then exposedCount=exposedCount+1 elseif visible==false then coveredCount=coveredCount+1 end
                end
                wantedMeshes[record.mesh]=true
            end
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
    if settings.highlight and self.resources.loaded[MATERIAL_BASE] then
        if settings.chams_wall_check then
            self.status=coloredCount>0 and ("Đã tô màu (lộ: "..exposedCount.." | nấp: "..coveredCount..")") or "Chưa tạo được vật liệu động"
        else
            self.status=coloredCount>0 and "Đã cập nhật màu nhân vật" or "Chưa tạo được vật liệu động"
        end
    elseif not settings.highlight and not settings.scale then
        self.status=(next(self.meshes)or next(self.scales))and "Đang chờ khôi phục giá trị gốc"or "Đã tắt"
    end
    if settings.highlight and settings.xray and not self.xrayMode:find("depth-readback",1,true)then
        self.status=self.status.." | Vật liệu chưa xác nhận cờ xuyên"
    end
end
function Characters:stop() self:restoreMaterials();self:restoreScales() end
return Characters

