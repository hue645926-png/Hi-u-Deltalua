-- CVar đối chiếu từ module 4 của HTY 免ROOT 1.3.9 (chỉ phân tích tĩnh).
-- Không phụ thuộc Lua/hook/xác thực HTY. Tên CVar trong một build chưa chứng
-- minh tồn tại ở build khác; getter trả 0 cũng có thể là tên chưa đăng ký.
local Graphics={};Graphics.__index=Graphics
Graphics.labels={no_smoke="Xóa khói",reduce_grass="Giảm cỏ",reduce_fog="Giảm sương",low_graphics="Giảm đồ họa"}
Graphics.order={"no_smoke","reduce_grass","reduce_fog","low_graphics"}
-- Mọi tên, kiểu đọc và giá trị đích đặt tại đây; không nhận command tùy ý.
Graphics.specs={
    {name="r.DF.SmokeQuality",kind="int",target=0,groups={"no_smoke"}},
    {name="r.Mobile.ScreenEffectRenderNum",kind="int",target=0,groups={"no_smoke"}},
    {name="r.VolumetricFog",kind="int",target=0,groups={"no_smoke","reduce_fog"}},
    {name="openworld.foliage.Grass.UniformDensityFactor",kind="float",target=0,groups={"reduce_grass"}},
    {name="r.Fog",kind="int",target=0,groups={"reduce_fog"}},
    {name="r.MipMapLODBias",kind="float",target=1.5,groups={"low_graphics"}},
    {name="r.MobileMSAA",kind="int",target=0,groups={"low_graphics"}},
    {name="r.Streaming.MaxEffectiveScreenSize",kind="float",target=360,groups={"low_graphics"}},
    {name="fx.EffectQualityLevel",kind="int",target=0,groups={"low_graphics"}},
    {name="r.ParticleLightQuality",kind="int",target=0,groups={"low_graphics"}},
    {name="r.SceneColorFringeQuality",kind="int",target=0,groups={"low_graphics"}},
    {name="r.MobileGhostEffect",kind="int",target=0,groups={"low_graphics"}},
}
local function finite(value)return type(value)=="number" and value==value and value~=math.huge and value~=-math.huge end
local function same(a,b)return finite(a) and finite(b) and math.abs(a-b)<=.00001*math.max(1,math.abs(b))end
function Graphics.new(engine)
    local entries={}
    for _,spec in ipairs(Graphics.specs)do entries[#entries+1]={spec=spec,nextAt=0}end
    return setmetatable({engine=engine,entries=entries,clock=0,commands=0,status="Đã tắt",groups={},pendingRestore=0},Graphics)
end
function Graphics:read(spec)
    local e=self.engine;local system=e:resolve("KismetSystemLibrary")
    local method=spec.kind=="int" and "GetConsoleVariableIntValue" or "GetConsoleVariableFloatValue"
    local ok,value=e:static(system,method,spec.name)
    if not ok or not finite(value)then
        -- Float getter đọc được CVar integer; không dùng int getter cho float vì mất phần lẻ gốc.
        if spec.kind=="int" then ok,value=e:static(system,"GetConsoleVariableFloatValue",spec.name)end
    end
    if ok and finite(value)then return value end
    return nil,"Không đọc được "..spec.name
end
function Graphics:command(spec,value,snapshot)
    if not finite(value) or not spec.name:match("^[%w_.]+$")then return false,"CVar không hợp lệ" end
    local e=self.engine;local command=spec.name.." "..string.format("%.17g",value)
    local system=e:resolve("KismetSystemLibrary")
    local world=snapshot and snapshot.world
    if not e:isValid(world)then world=e:world()end
    local instance=e:staticValue(e.environment,"GetGameInstance")
    if not e:isValid(world) and not e:isValid(instance)then return false,"Đang chờ world để áp dụng đồ họa" end
    local ok,result=false,nil
    if e:isValid(world)then ok,result=e:static(system,"ExecuteConsoleCommand",world,command,snapshot and snapshot.controller)end
    if (not ok or result==false) and e:isValid(instance)then
        ok,result=e:static(system,"ExecuteConsoleCommand",instance,command,nil)
    end
    if ok and result~=false then self.commands=self.commands+1;return true end
    return false,"Không gửi được lệnh "..spec.name
end
function Graphics:step(entry,wanted,snapshot,force)
    local changed=entry.wanted~=wanted;entry.wanted=wanted
    if not force and not changed and self.clock<entry.nextAt then return end
    entry.nextAt=self.clock+1
    if not wanted and not entry.captured then entry.sent=false;entry.matched=false;entry.error=nil;return end
    local actual,readError=self:read(entry.spec)
    if not finite(actual)then entry.error=readError;entry.matched=false;return end
    if wanted and not entry.captured then
        entry.original=actual;entry.captured=true;entry.sent=false
    end
    local target=wanted and entry.spec.target or entry.original
    -- Không ghi nếu chưa lưu được giá trị gốc. Giá trị 0 là bản gốc hợp lệ.
    if not entry.captured then return end
    if wanted and (not entry.sent or not same(actual,target)) then
        local ok,err=self:command(entry.spec,target,snapshot)
        if not ok then entry.error=err;entry.matched=false;return end
        entry.sent=true;actual,readError=self:read(entry.spec)
    elseif not wanted and not same(actual,target)then
        local ok,err=self:command(entry.spec,target,snapshot)
        if not ok then entry.error=err;entry.matched=false;return end
        actual,readError=self:read(entry.spec)
    end
    entry.lastRead=actual;entry.matched=same(actual,target)
    entry.error=entry.matched and nil or (readError or "Chưa đọc khớp "..entry.spec.name)
    if not wanted and entry.matched then
        entry.captured=false;entry.original=nil;entry.sent=false;entry.error=nil
    end
end
function Graphics:summarize(settings)
    local pending,unreadable,matched,desired=0,0,0,0;local errors={};local parts={}
    for _,entry in ipairs(self.entries)do
        if entry.wanted then desired=desired+1;if entry.matched then matched=matched+1 end end
        if entry.captured and not entry.wanted then pending=pending+1 end
        if entry.error then errors[#errors+1]=entry.error;if not entry.captured then unreadable=unreadable+1 end end
    end
    for _,group in ipairs(Graphics.order)do
        local total,sent,readback,restoring=0,0,0,0
        for _,entry in ipairs(self.entries)do
            for _,name in ipairs(entry.spec.groups)do
                if name==group then
                    total=total+1
                    if entry.sent then sent=sent+1 end
                    if entry.matched and entry.wanted then readback=readback+1 end
                    if entry.captured and not entry.wanted then restoring=restoring+1 end
                end
            end
        end
        local state
        if settings[group]then state=(sent==total and readback==total) and "đã gửi lệnh" or "chưa áp dụng đủ"
        else state=restoring>0 and "đang khôi phục" or "đã tắt"end
        self.groups[group]={enabled=settings[group]==true,total=total,sent=sent,readback=readback,status=state}
        if settings[group] or restoring>0 then parts[#parts+1]=Graphics.labels[group]..": "..state end
    end
    self.pendingRestore=pending;self.unreadable=unreadable;self.readback=matched;self.desired=desired
    self.lastError=table.concat(errors," | "):sub(1,600)
    self.status=#parts>0 and table.concat(parts," | ") or "Đã tắt"
end
function Graphics:update(snapshot,settings,delta)
    self.clock=self.clock+(delta or .016);self.snapshot=snapshot
    local world=snapshot and snapshot.world;local worldChanged=world~=self.world;self.world=world
    for _,entry in ipairs(self.entries)do
        local wanted=false
        for _,group in ipairs(entry.spec.groups)do if settings[group]then wanted=true;break end end
        self:step(entry,wanted,snapshot,worldChanged)
    end
    self:summarize(settings)
end
function Graphics:stop()
    for _,entry in ipairs(self.entries)do self:step(entry,false,self.snapshot,true)end
    self:summarize({})
    return self.pendingRestore==0
end
return Graphics

