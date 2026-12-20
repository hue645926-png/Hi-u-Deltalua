-- Chỉ dùng một tick chính. Timer là dự phòng, không đệ quy khi Timer chạy đồng bộ.
local Scheduler = {}
Scheduler.__index = Scheduler

function Scheduler.new(engine, callback)
    return setmetatable({engine=engine,callback=callback,active=false,frames=0},Scheduler)
end

function Scheduler:start()
    if self.active then return true end
    self.active=true
    local engine=self.engine
    local class=engine:resolve("LuaTickController")
    local controller=engine:methodValue(class,"Get")or engine:staticValue(class,"Get")
    local owner={};local nativeFrames,seenNative=0,0
    function owner.LateUpdate(_,delta)
        if self.active then nativeFrames=nativeFrames+1;self.mode="LateUpdate";self.frames=self.frames+1;self.callback(tonumber(delta) or .016) end
    end
    local ok, accepted=engine:method(controller,"RegisterTick",owner)
    if ok and accepted~=false then
        self.controller,self.owner,self.mode=controller,owner,"LateUpdate"
    end
    local nativeAccepted=self.owner~=nil
    if not nativeAccepted then self.mode="Timer" end
    local interval=nativeAccepted and .05 or 1/60
    local function schedule()
        if not self.active then return end
        local dispatching, synchronous=true,false
        local okTimer, acceptedTimer=engine:static(engine:resolve("Timer"),"DelayCall",interval,function()
            if dispatching then synchronous=true;return end
            if self.active then
                if not nativeAccepted or nativeFrames==seenNative then
                    self.mode=nativeAccepted and "Timer watchdog" or "Timer"
                    self.frames=self.frames+1;self.callback(interval)
                end
                seenNative=nativeFrames;schedule()
            end
        end)
        dispatching=false
        if synchronous or not okTimer or acceptedTimer==false then
            self.error=synchronous and "Timer chạy đồng bộ" or "Không có tick/Timer"
            if not nativeAccepted then self.active=false end
        end
    end
    schedule()
    return self.active,self.error
end

function Scheduler:stop()
    self.active=false
    if self.owner then self.engine:method(self.controller,"RemoveTick",self.owner) end
    self.owner,self.controller=nil,nil
end
return Scheduler

