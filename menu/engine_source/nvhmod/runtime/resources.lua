local Resources={}
Resources.__index=Resources
function Resources.new(engine,assets)
    return setmetatable({engine=engine,assets=assets or {},loaded={},errors={},tasks={},active=true},Resources)
end
function Resources:load(path,callback)
    if self.loaded[path] then callback(self.loaded[path]);return true end
    local manager=self.engine:read(self.engine:read(self.engine.environment,"Facade"),"ResourceManager")
    local ok,result=self.engine:method(manager,"AsyncLoadResource",nil,path,function(mapping)
        if not self.active then return end
        local object=self.engine:read(mapping,path)
        if object then
            if self.loaded[path]~=object then
                if self.loaded[path] then self.engine:release(self.loaded[path]) end
                self.engine:retain(object)
            end
            self.loaded[path]=object;self.errors[path]=nil;callback(object)
        else self.errors[path]="Tài nguyên chưa được nạp" end
    end,nil)
    if not ok or result==false then self.errors[path]="API nạp tài nguyên không khả dụng" end
    return ok and result~=false
end
function Resources:texture(name)
    if self.loaded[name] or self.errors[name] or self.tasks[name] then return self.loaded[name] end
    local customLogo=(name=="logo") and self.engine:read(self.engine.environment,"NVHMOD_BRAND_LOGO")
    local bytes=(type(customLogo)=="string" and #customLogo>24) and customLogo or self.assets[name]
    if type(bytes)~="string" then self.errors[name]="Thiếu ảnh "..name;return end
    self.tasks[name]=coroutine.create(function()
        local slua=self.engine:read(self.engine.environment,"slua")
        local arrayConstructor=self.engine:read(slua,"Array")
        local byteType=self.engine:read(self.engine:resolve("EPropertyClass"),"Byte")
        assert(type(arrayConstructor)=="function" and byteType,"Không có mảng byte SLua")
        local array=arrayConstructor(byteType)
        local add=self.engine:read(array,"Add");assert(type(add)=="function","Không có API thêm byte")
        for index=1,#bytes do
            self.engine.metrics.calls=self.engine.metrics.calls+1
            local ok,result=pcall(add,array,bytes:byte(index));assert(ok and result~=false,"Không thêm được byte ảnh")
            if index%32==0 and(index-(self.lastByte or 0)>=(self.byteQuota or 1024) or os.clock()>=(self.sliceDeadline or math.huge))then
                self.lastByte=index;coroutine.yield()
            end
        end
        local ok,texture=self.engine:static(self.engine:resolve("LuaResourceConverter"),"ConvertTextureFromBin",array)
        assert(ok and texture,"Không chuyển được ảnh PNG")
        local checked,empty=self.engine:static(self.engine:resolve("LuaResourceConverter"),"IsEmptyTexture",texture)
        assert(not checked or empty~=true,"Ảnh PNG trả về texture trống")
        self.engine:retain(texture);self.loaded[name]=texture
    end)
end
function Resources:tick(budget)
    if not self.active then return end
    local preferred=self.tasks.cyber_shell and "cyber_shell"or(self.tasks.cyber_nav and "cyber_nav"or
        (self.tasks.cyber_selection and "cyber_selection"or(self.tasks.logo and "logo"or next(self.tasks))))
    for name,task in pairs(self.tasks) do
        if name==preferred then
        local began=os.clock();if self.lastTask~=name then self.lastTask=name;self.lastByte=0 end;self.sliceDeadline=began+(budget or .001);self.byteQuota=(budget or .001)>.001 and 8192 or 1024
        local ok,message=coroutine.resume(task)
        self.maxSliceMs=math.max(self.maxSliceMs or 0,(os.clock()-began)*1000)
        if not ok then self.errors[name]=tostring(message);self.tasks[name]=nil
        elseif coroutine.status(task)=="dead" then self.tasks[name]=nil end
        break
        end
    end
end
function Resources:stop()
    self.active=false;self.tasks={}
    for _,resource in pairs(self.loaded) do self.engine:release(resource) end
    self.loaded={}
end
return Resources

