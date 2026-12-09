-- NVHMOD V1: source engine viết lại, có module và tên biến theo vai trò.
-- Đầu vào của server compiler V15. Không có bytecode/VM hoặc core cũ nhúng.
-- Sửa từng module trong project rồi chạy build.py để ghép lại file này.
return function(environment)
    local loaders, cache, loading = {}, {}, {}

-- ===== MODULE: nvhmod.app =====
loaders["nvhmod.app"]=function(require)
local _ENV=environment
local Engine=require("nvhmod.engine.bridge")
local Context=require("nvhmod.engine.context")
local Entities=require("nvhmod.engine.entities")
local Projection=require("nvhmod.engine.projection")
local Catalog=require("nvhmod.engine.skin_catalog")
local Config=require("nvhmod.runtime.config")
local Defense=require("nvhmod.runtime.defense")
local Patches=require("nvhmod.runtime.patches")
local Resources=require("nvhmod.runtime.resources")
local Scheduler=require("nvhmod.runtime.scheduler")
local Widgets=require("nvhmod.ui.widgets")
local Renderer=require("nvhmod.ui.renderer")
local Menu=require("nvhmod.ui.menu")
local Viewport=require("nvhmod.ui.viewport")
local ESP=require("nvhmod.features.esp")
local Aim=require("nvhmod.features.aim")
local Weapons=require("nvhmod.features.weapons")
local Characters=require("nvhmod.features.characters")
local Items=require("nvhmod.features.items")
local Skins=require("nvhmod.features.skins")
local App={}
App.__index=App

function App.new(environment,assets,options)
    options=options or {}
    local engine=Engine.new(environment)
    local root=options.root or engine:read(environment,"NVHMOD_RUNTIME_ROOT")
    assert(type(root)=="string","Chưa có thư mục DFM")
    if root:sub(-1)~="/" then root=root.."/" end
    local self=setmetatable({engine=engine,rootPath=root,active=false,clock=0,frames=0,maxFrameMs=0,failures={},lastReport=0,
        renderHz=60,tickAccum=0,pendingDelta=0,profile={},windowFrames=0,windowMs=0,windowMaxMs=0},App)
    self.config=Config.new(engine,root);self.config:load()
    self.context=Context.new(engine);self.entities=Entities.new(engine)
    self.projection=Projection.new(engine);self.catalog=Catalog.new(engine)
    self.patches=Patches.new(engine);self.defense=Defense.new(engine);self.resources=Resources.new(engine,assets)
    self.widgets=Widgets.new(engine)
    self.root=self.widgets:make("CanvasPanel")
    self.widgets:hiddenForLayout(self.root)
    engine:retain(self.root)
    self.projection.root=self.root
    self.viewport=Viewport.new(engine,self.resources,self.root)
    self.renderer=Renderer.new(self.widgets,self.root)
    self.esp=ESP.new(engine,self.entities,self.projection,self.renderer,self.catalog)
    self.aim=Aim.new(engine,self.entities,self.projection,self.renderer)
    self.weapons=Weapons.new(engine,self.patches)
    self.characters=Characters.new(engine,self.resources,self.patches,self.entities)
    self.items=Items.new(engine,self.entities,self.projection,self.renderer,self.catalog)
    self.skins=Skins.new(engine,self.catalog,self.config)
    self.menu=Menu.new(self)
    self.scheduler=Scheduler.new(engine,function(delta)self:tick(delta)end)
    return self
end

function App:run(name,callback)
    local failure=self.failures[name]
    if failure and failure.retryAt>self.clock then return false end
    local began=os.clock();local calls=self.engine.metrics.calls
    local ok,message=pcall(callback)
    local ms=(os.clock()-began)*1000;local stats=self.profile[name]or{mean=0,max=0}
    stats.mean=stats.mean*.9+ms*.1;stats.max=math.max(stats.max,ms);stats.calls=self.engine.metrics.calls-calls;self.profile[name]=stats
    if ok then self.failures[name]=nil
    else
        self.lastError=name..": "..tostring(message)
        self.failures[name]={retryAt=self.clock+1,message=tostring(message)}
    end
    return ok,message
end

function App:report()
    local open=self.engine:read(self.engine:read(self.engine.environment,"io"),"open")
    if type(open)~="function" then return end
    local lines={"build=NVHMOD_READABLE_ENGINE_V20_5","runtime_ready="..tostring(self.runtime and self.runtime.ready),
        "frames="..self.frames,"scheduler="..tostring(self.scheduler.mode),
        "ui_phase="..tostring(self.viewport.phase),"ui_owner="..tostring(self.viewport.owner~=nil),
        "ui_viewport="..tostring(self.viewport.ready),"ui_mounts="..tostring(self.viewport.mounts),
        "ui_error="..tostring(self.viewport.error or ""),"menu_open="..tostring(self.menu.open),
        "launcher="..tostring(self.menu.launcher~=nil),
        "ui_prepared="..tostring(self.menu.prepared),"ui_all_ready="..tostring(self.menu.ready),
        "projection="..tostring(self.projection.mode),"projection_error="..tostring(self.projection.error or ""),
        "canvas_size="..tostring(self.projection.width).."x"..tostring(self.projection.height),
        "template_canvas="..tostring(self.projection.rootWidth).."x"..tostring(self.projection.rootHeight),
        "viewport_center="..tostring(self.projection.centerX)..","..tostring(self.projection.centerY),
        "viewport_pixels="..tostring(self.projection.pixelWidth).."x"..tostring(self.projection.pixelHeight),
        "line_api="..tostring(self.renderer.lineAPI or ""),"labels_skipped="..tostring(self.renderer.labelsSkipped or 0),
        "max_frame_ms="..string.format("%.3f",self.maxFrameMs),
        "render_hz="..self.renderHz,"last_frame_ms="..string.format("%.3f",self.lastFrameMs or 0),
        "window_max_ms="..string.format("%.3f",self.windowMaxMs),
        "window_average_ms="..string.format("%.3f",self.windowMs/math.max(1,self.windowFrames)),
        "ui_build_slice_ms="..string.format("%.3f",self.menu.maxBuildMs or 0),
        "texture_slice_ms="..string.format("%.3f",self.resources.maxSliceMs or 0),
        "text_color_mode="..tostring(self.menu.widgets.colorMode or ""),
        "text_color_error="..tostring(self.menu.widgets.colorError or ""),
        "font_error="..tostring(self.menu.widgets.fontError or ""),
        "scroll="..tostring(self.menu.scrollOffset or 0).."/"..tostring(self.menu.scrollMax or 0),
        "scroll_drags="..tostring(self.menu.input and self.menu.input.diagnostics().drags or 0),
        "context="..tostring(self.contextError or "Nhân vật đã sẵn sàng"),
        "held_weapon_id="..tostring(self.snapshot and self.snapshot.weaponId),
        "hero_id="..tostring(self.snapshot and self.snapshot.heroId),
        "esp="..tostring(self.esp.status),"visibility_mode="..tostring(self.entities.visibilityMode or ""),"aim="..tostring(self.aim.status),
        "aim_fire_api="..tostring(self.aim.fireSource or ""),"aim_ads_api="..tostring(self.aim.adsSource or ""),
        "aim_recoil="..tostring(self.aim.recoilStatus or ""),
        "aim_prediction="..tostring(self.aim.predictionStatus or ""),
        "aim_region="..tostring(self.aim.regionStatus or ""),"aim_region_queries="..tostring(self.aim.regionQueries or 0),
        "homing="..tostring(self.aim.homingStatus),"weapons="..tostring(self.weapons.status),
        "characters="..tostring(self.characters.status),"chams_xray_mode="..tostring(self.characters.xrayMode or ""),
        "esp_font="..tostring(self.viewport.fontSource or "default"),"items="..tostring(self.items.status),
        "skin="..tostring(self.skins.status),"camera="..tostring(self.camera and self.camera.status),
        "defense="..tostring(self.defense and self.defense:formatStatus() or ""),
        "defense_targets="..tostring(self.defense and self.defense.resolvedSummary or "none"),
        "defense_last_blocked="..tostring(self.defense and self.defense.lastBlocked or ""),
        "defense_error="..tostring(self.defense and self.defense.lastError or ""),
        "last_error="..tostring(self.lastError or "")}
    for name,stats in pairs(self.profile)do lines[#lines+1]="profile_"..name.."="..string.format("%.3f",stats.mean).."ms,"..stats.calls.."calls"end
    pcall(function()local file=open(self.rootPath.."NVHMOD_ENGINE_STATUS.txt","w");if file then file:write(table.concat(lines,"\n").."\n");file:close()end end)
end

function App:finishTick(started)
    self.renderer:endFrame()
    self.runtime.custom_esp_humans=self.esp.humans
    self.runtime.custom_esp_bots=self.esp.bots
    self.runtime.last_error=self.lastError or self.viewport.error
    self.runtime.feature_context_status=self.contextError
    local ms=(os.clock()-started)*1000;self.lastFrameMs=ms;self.maxFrameMs=math.max(self.maxFrameMs,ms)
    self.windowFrames=self.windowFrames+1;self.windowMs=self.windowMs+ms;self.windowMaxMs=math.max(self.windowMaxMs,ms)
    self.averageMs=(self.averageMs or ms)*.9+ms*.1
    if self.clock-self.lastReport>=2 then
        self.lastReport=self.clock;self.windowFrames=0;self.windowMs=0;self.windowMaxMs=0
        if self.defense and self.defense.dirty then self.defense.dirty=false;self:report() end
    end
end

function App:tick(delta)
    if not self.active then return end
    local elapsed=math.max(.001,math.min(.1,tonumber(delta)or .016))
    self.tickAccum=self.tickAccum+elapsed;self.pendingDelta=self.pendingDelta+elapsed
    local interval=1/self.renderHz
    if self.tickAccum+1e-7<interval then return end
    local started=os.clock()
    delta=math.min(.1,self.pendingDelta);self.pendingDelta=0
    self.tickAccum=math.max(0,self.tickAccum-interval)%interval
    self.clock=self.clock+delta;self.engine.clock=self.clock;self.frames=self.frames+1
    self.fps=(self.fps or 1/delta)*.9+(1/delta)*.1
    self:run("defense",function()self.defense:tick(self.clock)end)
    self.renderer:beginFrame()
    self:run("context",function()self.snapshot,self.contextError=self.context:update()end)
    if self.snapshot then self.projection:update(self.snapshot,self.clock)
    else local world=self.engine:world();if world then self.projection:update({world=world},self.clock) end end
    local catalogWorld=self.snapshot and self.snapshot.world or self.engine:world()
    if catalogWorld then self.catalog:setWorld(catalogWorld)end
    self:run("resources",function()self.resources:tick(self.menu.ready and .001 or .004)end)
    local visible=self.viewport:tick(delta)
    if not visible then self.runtime.ready=false;self:finishTick(started);return end
    if self.viewport.fontObject then
        self.widgets:setCompositeFont(self.viewport.fontObject)
    elseif self.snapshot and not self.fontFallbackRequested then
        self.fontFallbackRequested=true
        self.resources:load("/Game/UI/Fonts/FZLTHJW_Font.FZLTHJW_Font",function(loaded)
            if self.active and loaded then
                self.viewport.fontSource=self.viewport.fontSource or "FZLTHJW_Font"
                self.widgets:setCompositeFont(loaded)
            end
        end)
    end
    local menuOK=self:run("menu",function()self.menu:tick(delta)end)
    if not menuOK and(not self.menu.mounted or not self.menu.ready)then
        self.engine.environment.ASGA8_20260926_ERROR=self.lastError or "MENU_BUILD_FAILED"
        self:stop();return
    end
    if not menuOK or not self.menu.mounted or self.menu.building or not self.menu.ready then self.runtime.ready=false;self:finishTick(started);return end
    if not self.firstShown then self.menu:setOpen(true);self.firstShown=true end
    self.runtime.ready=true
    self:run("camera",function()self.camera:update(self.snapshot or {world=self.engine:world()},self.config.values,delta)end)
    if self.snapshot then
        local snapshot,settings=self.snapshot,self.config.values
        local records={}
        self:run("entities",function()records=self.entities:update(snapshot,delta)end)
        self:run("esp",function()self.esp:draw(snapshot,records,settings,delta)end)
        if not self.menu.open then self:run("aim",function()self.aim:update(snapshot,records,settings,delta)end) end
        self:run("weapons",function()self.weapons:update(snapshot,settings,delta)end)
        self:run("characters",function()self.characters:update(snapshot,records,settings,delta)end)
        self:run("items",function()self.items:update(snapshot,settings,delta)end)
        self:run("skins",function()self.skins:update(snapshot,delta)end)
    elseif self.hadContext then
        self:run("world_cleanup",function()
            self.aim:stop();self.skins:stop();self.weapons:stop();self.characters:stop();self.camera:restoreView();self.camera:restoreSmoke();self.patches:restore();self:cleanupResources(false)
        end)
    end
    if not self.snapshot then
        self:run("skin_preview",function()
            local preview=self.skins:appearanceContext()
            if preview then self.skins:update(preview,delta)end
        end)
    end
    self.hadContext=self.snapshot~=nil
    self:finishTick(started)
end

function App:start()
    self.active=true
    local runtime={ready=false,custom_build_id="NVHMOD_READABLE_ENGINE_V20_5",app=self}
    runtime.save_config=function()return self.config:save()end
    runtime.load_config=function()return self.config:load()end
    runtime.cleanup=function()self:stop()end
    -- Giao kèo vòng đời với adapter cấp phép hiện có; không thay API/key server.
    for _,name in ipairs({"custom_esp_cleanup","custom_alive_hud_cleanup","volume_cleanup","status_overlay_cleanup","floating_cleanup"}) do
        runtime[name]=runtime.cleanup
    end
    self.runtime=runtime
    self.engine.environment.ASGA8_20260926=runtime
    local ok,errorMessage=pcall(function()
        local Camera=require("nvhmod.features.camera")
        self.camera=Camera.new(self.engine)
        self.defense:apply()
        self.menu:mount()
        local started,message=self.scheduler:start();assert(started,message)
    end)
    if not ok then
        self.lastError=tostring(errorMessage);self.engine.environment.ASGA8_20260926_ERROR=self.lastError
        self:stop();error(errorMessage,0)
    end
    self:report()
    return runtime
end

function App:cleanupResources(full)
    local e=self.engine
    local iconTool=e:module("DFM.StandaloneLua.BusinessTool.IconTool.RuntimeIconTool") or e:read(e.environment,"RuntimeIconTool")
    if full and iconTool and type(e:read(iconTool,"ClearDFMImage"))=="function" and self.widgets and self.widgets.owned then
        for _,w in ipairs(self.widgets.owned) do
            if e:isValid(w) and e:read(w,"Brush") then pcall(e:read(iconTool,"ClearDFMImage"),w) end
        end
    end
    local facade=e:read(e.environment,"Facade")
    local memMgr=e:read(facade,"LuaMemoryManager")
    if memMgr and type(e:read(memMgr,"ReleaseResource"))=="function" then
        local policy=e:module("DFM.YxFramework.Plugin.Memory.LuaMemoryPolicy")
        local groups=e:read(policy,"EReleaseResourceGroup")
        local group=e:read(groups,"SOLMatchSuccess") or 0
        e:method(memMgr,"ReleaseResource",group)
    end
    if full and self.viewport and self.viewport.owner and type(e:read(self.viewport.owner,"_ClearLuaEvent"))=="function" then
        e:method(self.viewport.owner,"_ClearLuaEvent")
    end
    if type(collectgarbage)=="function" then
        pcall(collectgarbage,full and "collect" or "step",full and nil or 64)
    end
end

function App:stop()
    if self.stopped then return end
    self.stopped=true;self.active=false
    self.scheduler:stop();self.menu:stop();self.viewport:stop()
    self.aim:stop();self.skins:stop();self.weapons:stop();self.characters:stop()
    if self.camera then self.camera:stop() end
    if self.defense then self.defense:restore() end
    self.patches:restore();self.resources:stop();self:cleanupResources(true);self.widgets:destroy();self.engine:release(self.root)
    if self.runtime then self.runtime.ready=false end
    self:report()
end
return App

end

-- ===== MODULE: nvhmod.engine.bridge =====
loaders["nvhmod.engine.bridge"]=function(require)
local _ENV=environment
-- Ranh giới giữa Lua và API UE/SLua của game.
-- Hàm tĩnh và phương thức được gọi riêng để không tự đoán/thêm đối số self.
local Engine = {}
Engine.__index = Engine

local function read(object, field)
    if object == nil then return nil end
    local ok, value = pcall(function() return object[field] end)
    if ok then return value end
    return nil
end

function Engine.new(environment)
    return setmetatable({ environment = environment or _G, classes = {},metrics={calls=0,missing=0} }, Engine)
end

function Engine:read(object, field)
    return read(object, field)
end

function Engine:method(object, methodName, ...)
    local method = read(object, methodName)
    if type(method) ~= "function" then
        self.metrics.missing=self.metrics.missing+1
        return false, "Không có phương thức " .. methodName
    end
    -- Chuyển tiếp toàn bộ đối số và kết quả, kể cả nil ở giữa/cuối.
    self.metrics.calls=self.metrics.calls+1;return pcall(method, object, ...)
end

function Engine:static(library, functionName, ...)
    local callback = read(library, functionName)
    if type(callback) ~= "function" then
        self.metrics.missing=self.metrics.missing+1
        return false, "Không có hàm tĩnh " .. functionName
    end
    self.metrics.calls=self.metrics.calls+1;return pcall(callback, ...)
end

function Engine:methodValue(object, methodName, ...)
    local ok, value = self:method(object, methodName, ...)
    if ok then return value end
    return nil
end

function Engine:staticValue(library, functionName, ...)
    local ok, value = self:static(library, functionName, ...)
    if ok then return value end
    return nil
end

function Engine:resolve(className)
    local cached = self.classes[className]
    if cached ~= nil then return cached end

    local value = read(self.environment, className)
        or read(read(self.environment, "UE"), className)
    local importer = read(self.environment, "import")
    if value == nil and type(importer) == "function" then
        local ok, imported = pcall(importer, className)
        if ok then value = imported end
    end
    -- Không cache nil: lớp có thể chỉ được nạp sau khi chuyển cảnh.
    if value ~= nil then self.classes[className] = value end
    return value
end

function Engine:isValid(object)
    if object == nil or object == false then return false end
    local environment = self.environment
    local isValid = read(environment, "isvalid")
    if type(isValid) == "function" then
        local ok, valid = pcall(isValid, object)
        if ok and type(valid) == "boolean" then return valid end
    end

    local nativeHandle = read(object, "__cppinst")
        or read(object, "_cppIns") or read(object, "_cppinst") or object
    local isCppValid = read(environment, "iscppvalid")
    if type(isCppValid) == "function" then
        local ok, valid = pcall(isCppValid, nativeHandle)
        if ok and type(valid) == "boolean" then return valid end
    end
    return type(object) == "table" or type(object) == "userdata"
end

function Engine:world()
    local getter = read(self.environment, "GetWorld")
    if type(getter) == "function" then
        local ok, world = pcall(getter)
        if ok and self:isValid(world) then return world end
    end

    local flow = read(read(self.environment, "Facade"), "GameFlowManager")
    local world = self:methodValue(flow, "GetWorld")
    if self:isValid(world) then return world end
    return nil
end

function Engine:gameTable(path)
    local manager = read(read(self.environment, "Facade"), "TableManager")
        or read(self.environment, "TableManager")
    local data = self:methodValue(manager, "GetTable", path)
    if type(data) == "userdata" then
        data = self:methodValue(data, "TableExtend") or data
    end
    return data
end

function Engine:module(name)
    return self:read(self:read(self:read(self.environment,"package"),"loaded"),name)
end

function Engine:rowField(data,id,field)
    local row=self:read(data,tostring(id))or self:read(data,id)
    local value=self:read(row,field)
    if value~=nil then return value end
    return self:methodValue(data,"GetRowField",tostring(id),field)
end

function Engine:text(value)
    if value == nil or value == false then return "" end
    if type(value) ~= "string" then
        local converted = self:staticValue(
            self:resolve("KismetTextLibrary"), "Conv_TextToString", value
        )
        if type(converted) == "string" then value = converted end
    end
    local ok, text = pcall(tostring, value)
    if not ok or text:match("^table: 0x") or text:match("^userdata: 0x") then
        return ""
    end
    return text:match("^%s*(.-)%s*$")
end

function Engine:name(value)
    if type(value)=="string"then return value end
    local converted=self:methodValue(value,"ToString")
    if type(converted)=="string"then return converted end
    local ok,text=pcall(tostring,value)
    if ok and not text:match("^userdata:")and not text:match("^table:")then return text end
    -- FName is not FText; never pass a bone name to Conv_TextToString.
    local result=self:staticValue(self:resolve("KismetStringLibrary"),"Conv_NameToString",value)
    return type(result)=="string"and result or ""
end

-- ID game dùng số nguyên 64 bit. Không round qua float hoặc chấp nhận ID lẻ.
function Engine:id(value)
    if type(value)=="table" or type(value)=="userdata" then
        local util=self:resolve("ItemIDUtil")
        local converted=self:staticValue(util,"ToUint64",value)
        if type(converted)=="number"or type(converted)=="string"then value=converted end
        local converter=read(self.environment,"ToUint64")
        if type(converter)=="function" then
            local ok,number=pcall(converter,value)
            if ok and (type(number)=="number" or type(number)=="string") then value=number end
        end
        if type(value)=="table" or type(value)=="userdata" then value=self:text(value) end
    end
    if type(value) == "string" and not value:match("^%d+$") then return nil end
    if type(value) ~= "string" and type(value) ~= "number" then return nil end
    local number = tonumber(value)
    local integer = number and math.tointeger(number)
    if integer and integer > 0 then return integer end
end

function Engine:arrayValues(container, maximum)
    local values = {}
    maximum = maximum or 512
    if type(container) == "table" and type(self:read(container,"Num"))~="function" then
        for index, value in ipairs(container) do
            if index > maximum then break end
            values[#values + 1] = value
        end
        return values
    end

    local count = self:methodValue(container, "Num")
    if type(count) ~= "number" then return values end
    count = math.max(0, math.min(maximum, math.floor(count)))
    for index = 0, count - 1 do
        local value = self:methodValue(container, "Get", index) or self:read(container, index)
        if value ~= nil then values[#values + 1] = value end
    end
    return values
end

function Engine:write(object, field, value)
    if object == nil then return false, "Object không còn tồn tại" end
    return pcall(function() object[field] = value end)
end

function Engine:construct(name, ...)
    local class = self:resolve(name) or self:read(self.environment, "F" .. name)
    if class == nil then return nil, "Chưa nạp lớp " .. name end
    local ok, value = pcall(class, ...)
    if ok then return value end
    return nil, tostring(value)
end

function Engine:vector(x, y, z)
    local constructor = self:read(self.environment, "FVector") or self:resolve("Vector")
    if constructor then local ok, value = pcall(constructor, x, y, z); if ok then return value end end
    return nil
end

function Engine:vector2(x, y)
    local constructor = self:read(self.environment, "FVector2D") or self:resolve("Vector2D")
    if constructor then local ok, value = pcall(constructor, x, y); if ok then return value end end
    return nil
end

function Engine:color(red, green, blue, alpha)
    local constructor = self:read(self.environment, "FLinearColor") or self:resolve("LinearColor")
    if constructor then local ok, value = pcall(constructor, red, green, blue, alpha or 1); if ok then return value end end
    return nil
end

function Engine:component(actor, name)
    local direct = self:read(actor, name)
    if self:isValid(direct) then return direct end
    local class = self:resolve(name)
    if not class then return nil end
    local componentClass = self:staticValue(class, "StaticClass") or class
    local component = self:methodValue(actor, "GetComponentByClass", componentClass)
    if not self:isValid(component) then
        component = self:staticValue(self:resolve("GameplayBlueprintHelper"),
            "FindComponentByClass", actor, componentClass)
    end
    if self:isValid(component) then return component end
end

function Engine:newArray(className)
    local slua = self:read(self.environment, "slua")
    local constructor = self:read(slua, "Array")
    local kinds = self:resolve("EPropertyClass")
    if type(constructor) ~= "function" then return nil end
    local kind = self:read(kinds, "Object") or self:read(kinds, "UObject")
    if not kind then return nil end
    local ok, array = pcall(constructor, kind, self:resolve(className or "Actor"))
    if ok then return array end
end

function Engine:actors(world, classNames, maximum)
    local result, seen, supported = {}, {}, false
    maximum = maximum or 512
    local gameplay = self:resolve("GameplayStatics") or self:resolve("UGameplayStatics")
    for _, name in ipairs(classNames) do
        local class = self:resolve(name)
        if class then
            local out = self:newArray("Actor")
            local actorClass = self:staticValue(class, "StaticClass") or class
            local ok, returned, extra
            if out then ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass, out)
            else ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass) end
            if ok then
                supported = true
                local container=(type(returned)=="table"or type(returned)=="userdata")and returned
                    or ((type(extra)=="table"or type(extra)=="userdata")and extra)or out
                local values=self:arrayValues(container,maximum)
                for _, actor in ipairs(values) do
                    if not seen[actor] and self:isValid(actor) then
                        seen[actor] = true
                        result[#result + 1] = actor
                        if #result >= maximum then return result, supported end
                    end
                end
            end
        end
    end
    return result, supported
end

function Engine:recentActors(world, className, tailCount)
    local result, seen = {}, {}
    tailCount = tailCount or 400
    local gameplay = self:resolve("GameplayStatics") or self:resolve("UGameplayStatics")
    local class = self:resolve(className or "Actor") or self:resolve("AActor")
    if not gameplay or not class then return result end
    local out = self:newArray("Actor")
    local actorClass = self:staticValue(class, "StaticClass") or class
    local ok, returned, extra
    if out then ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass, out)
    else ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass) end
    if not ok then return result end
    local container = (type(returned) == "table" or type(returned) == "userdata") and returned
        or ((type(extra) == "table" or type(extra) == "userdata") and extra) or out
    if type(container) == "table" and type(self:read(container, "Num")) ~= "function" then
        local total = #container
        local stop = math.max(1, total - tailCount + 1)
        for index = total, stop, -1 do
            local actor = container[index]
            if actor and not seen[actor] and self:isValid(actor) then
                seen[actor] = true; result[#result + 1] = actor
            end
        end
        return result
    end
    local total = self:methodValue(container, "Num")
    if type(total) ~= "number" or total <= 0 then return result end
    total = math.floor(total)
    local stop = math.max(0, total - tailCount)
    for index = total - 1, stop, -1 do
        local actor = self:methodValue(container, "Get", index) or self:read(container, index)
        if actor and not seen[actor] and self:isValid(actor) then
            seen[actor] = true; result[#result + 1] = actor
        end
    end
    return result
end

function Engine:actorSlice(world, className, cursor, limit, tailCount)
    local result, seen = {}, {}
    limit = limit or 600
    tailCount = tailCount or 200
    local gameplay = self:resolve("GameplayStatics") or self:resolve("UGameplayStatics")
    local class = self:resolve(className or "Actor") or self:resolve("AActor")
    if not gameplay or not class then return result, 0, 0 end
    local out = self:newArray("Actor")
    local actorClass = self:staticValue(class, "StaticClass") or class
    local ok, returned, extra
    if out then ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass, out)
    else ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass) end
    if not ok then return result, 0, 0 end
    local container = (type(returned) == "table" or type(returned) == "userdata") and returned
        or ((type(extra) == "table" or type(extra) == "userdata") and extra) or out
    local isLuaTable = (type(container) == "table" and type(self:read(container, "Num")) ~= "function")
    local total = isLuaTable and #container or self:methodValue(container, "Num")
    if type(total) ~= "number" or total <= 0 then return result, 0, 0 end
    total = math.floor(total)
    local function getAt(idx)
        if isLuaTable then return container[idx + 1] end
        return self:methodValue(container, "Get", idx) or self:read(container, idx)
    end
    -- 1. Luôn quét phần đuôi (actor vừa mới spawn) trước để bắt ngay lập tức.
    local tailStart = math.max(0, total - tailCount)
    for idx = total - 1, tailStart, -1 do
        local actor = getAt(idx)
        if actor and not seen[actor] and self:isValid(actor) then
            seen[actor] = true; result[#result + 1] = actor
        end
    end
    -- 2. Quét xoay vòng toàn bộ mảng Actor (bắt cả actor được object-pool ở đầu/giữa mảng).
    local startIdx = (cursor or 0) % total
    local endIdx = math.min(total - 1, startIdx + limit - 1)
    for idx = startIdx, endIdx do
        local actor = getAt(idx)
        if actor and not seen[actor] and self:isValid(actor) then
            seen[actor] = true; result[#result + 1] = actor
        end
    end
    local nextCursor = (endIdx + 1 >= total) and 0 or (endIdx + 1)
    return result, nextCursor, total
end

function Engine:retain(object)
    local slua = self:read(self.environment, "slua")
    local addRef = self:read(slua, "addRef")
    if type(addRef)=="function"then local ok,result=pcall(addRef,object);return ok and result~=false end
    return false
end

function Engine:release(object)
    local slua = self:read(self.environment, "slua")
    local removeRef = self:read(slua, "removeRef")
    if type(removeRef) == "function" then pcall(removeRef, object) end
end

return Engine

end

-- ===== MODULE: nvhmod.engine.context =====
loaders["nvhmod.engine.context"]=function(require)
local _ENV=environment
-- Lấy đúng nhân vật và vũ khí local; không quét/chọn vũ khí của người khác.
local Context = {}
Context.__index = Context

function Context.new(engine)
    return setmetatable({ engine = engine, revision = 0 }, Context)
end

function Context:heldWeapon(character)
    local engine = self.engine
    local function accept(weapon, source)
        if engine:isValid(weapon) then
            local id = engine:id(engine:methodValue(weapon, "GetWeaponId"))
            if id then return weapon, id, source end
        end
    end

    local weapon, id, source = accept(
        engine:methodValue(character, "GetRealWeapon"), "GetRealWeapon"
    )
    if weapon then return weapon, id, source end

    local managers = {}
    local function add(manager, name)
        if engine:isValid(manager) then
            managers[#managers + 1] = { object = manager, source = name }
        end
    end
    add(engine:read(character, "WeaponManagerComponent"), "WeaponManagerComponent")
    add(engine:methodValue(character, "GetWeaponManager"), "GetWeaponManager")
    add(engine:read(character, "WeaponManager"), "WeaponManager")
    add(engine:read(engine:read(character, "Blackboard"), "WeaponManager"),
        "Blackboard.WeaponManager")

    for _, entry in ipairs(managers) do
        local manager = entry.object
        weapon, id, source = accept(
            engine:read(manager, "CurrentWeaponReplicated"),
            entry.source .. ".CurrentWeaponReplicated"
        )
        if not weapon then
            weapon, id, source = accept(engine:methodValue(manager, "GetCurrentWeapon"),
                entry.source .. ".GetCurrentWeapon")
        end
        if not weapon then
            weapon, id, source = accept(engine:read(manager, "CurrentWeapon"),
                entry.source .. ".CurrentWeapon")
        end
        if not weapon then
            weapon, id, source = accept(engine:methodValue(manager, "BP_GetCurrentWeapon"),
                entry.source .. ".BP_GetCurrentWeapon")
        end
        if weapon then return weapon, id, source end
    end
end

function Context:inTrainingRange()
    local engine = self.engine
    local loaded = engine:read(engine:read(engine.environment, "package"), "loaded")
    local logic = engine:read(loaded, "DFM.Business.Module.RangeModule.Logic.RangeTargetLogic")
        or engine:read(loaded, "dfm.business.module.rangemodule.logic.rangetargetlogic")
    local flag = engine:read(logic, "bInRangeStage")
    return flag == true or flag == 1
end

function Context:update()
    local engine = self.engine
    local previous = self.current
    local world = engine:world()
    if not world then
        self.current = nil
        return nil, "Đang chờ thế giới game"
    end

    local flow = engine:read(engine:read(engine.environment, "Facade"), "GameFlowManager")
    if engine:methodValue(flow, "IsLoading") == true then
        self.current = nil
        return nil, "Đang chuyển cảnh"
    end

    local gameplay = engine:resolve("GameplayStatics") or engine:resolve("UGameplayStatics")
    local controller = engine:staticValue(gameplay, "GetPlayerController", world, 0)
    local pawn = engine:methodValue(controller, "GetPawn") or engine:read(controller, "Pawn")
    local player = engine:staticValue(gameplay, "GetPlayerCharacter", world, 0)
    local flowCharacter = engine:methodValue(flow, "GetCharacter")
    local frontEnd = engine:methodValue(flow, "CheckIsInFrontEnd") == true
    local range = self:inTrainingRange()

    -- nil trong danh sách không được làm ipairs dừng trước các nguồn phía sau.
    local candidates, seen = {}, {}
    local function add(character, source)
        if engine:isValid(character) and not seen[character] then
            seen[character] = true
            candidates[#candidates + 1] = { character = character, source = source }
        end
    end
    add(pawn, "controller_pawn")
    add(player, "gameplay_character")
    if not engine:isValid(pawn)and not engine:isValid(player)then
        local inGame=engine:resolve("InGameController")
        inGame=engine:methodValue(inGame,"Get")or engine:staticValue(inGame,"Get")
        add(engine:methodValue(inGame,"GetGPCharacter"),"ingame_character")
    end
    add(flowCharacter, "gameflow_character")

    local selected
    for _, candidate in ipairs(candidates) do
        local weapon, weaponId, weaponSource = self:heldWeapon(candidate.character)
        local locallyControlled = candidate.source ~= "gameflow_character"
        if not frontEnd or range or (locallyControlled and weapon) then
            local snapshot = {
                world = world, controller = controller, character = candidate.character,
                weapon = weapon, weaponId = weaponId,
                actorSource = candidate.source, weaponSource = weaponSource,
                inRange = range, frontEnd = frontEnd,
            }
            if weapon then selected = snapshot; break end
            selected = selected or snapshot
        end
    end
    if not selected then
        self.current = nil
        return nil, "Chưa có nhân vật local có thể điều khiển"
    end

    local changed = not previous or previous.world ~= selected.world
        or previous.character ~= selected.character or previous.weapon ~= selected.weapon
        or previous.weaponId ~= selected.weaponId
    if changed then self.revision = self.revision + 1 end
    selected.fashion=engine:read(selected.character,"CharacterFashionComponent")
        or engine:component(selected.character,"DFMCharacterFashionComponent")
    selected.heroId=engine:id(engine:read(selected.fashion,"currentCharacterHeroID"))
        or engine:id(engine:methodValue(selected.fashion,"GetCurrentCharacterHeroID"))
        or engine:id(engine:methodValue(engine:read(engine:read(engine.environment,"Server"),"HeroServer"),"GetCurUsedHeroId"))
    selected.revision = self.revision
    self.current = selected
    return selected, nil, changed
end

return Context

end

-- ===== MODULE: nvhmod.engine.entities =====
loaders["nvhmod.engine.entities"]=function(require)
local _ENV=environment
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

end

-- ===== MODULE: nvhmod.engine.math3d =====
loaders["nvhmod.engine.math3d"]=function(require)
local _ENV=environment
local Math={}
function Math.point(value)
    if value==nil then return nil end
    local ok,x,y,z=pcall(function()return value.X,value.Y,value.Z end)
    if not ok then return nil end
    for _,number in ipairs({x,y,z}) do
        if type(number)~="number" or number~=number or math.abs(number)>1e12 then return nil end
    end
    if x==nil or y==nil or z==nil then return nil end
    return {X=x,Y=y,Z=z}
end
function Math.distance(first,second)
    return math.sqrt((first.X-second.X)^2+(first.Y-second.Y)^2+(first.Z-second.Z)^2)
end
function Math.angle(value) return (value+180)%360-180 end
function Math.lookAt(origin,target)
    local x,y,z=target.X-origin.X,target.Y-origin.Y,target.Z-origin.Z
    return math.deg(math.atan(z,math.sqrt(x*x+y*y))),math.deg(math.atan(y,x))
end
function Math.smooth(current,target,amount)
    return current+Math.angle(target-current)*math.max(0,math.min(1,amount))
end
return Math

end

-- ===== MODULE: nvhmod.engine.projection =====
loaders["nvhmod.engine.projection"]=function(require)
local _ENV=environment
local Math=require("nvhmod.engine.math3d")
local Projection={}
Projection.__index=Projection
local function xy(engine,value)
    local x,y=engine:read(value,"X"),engine:read(value,"Y")
    if type(x)=="number"and type(y)=="number"and x==x and y==y and math.abs(x)<1e8 and math.abs(y)<1e8 then return x,y end
end
function Projection.new(engine)return setmetatable({engine=engine,width=1280,height=720,scale=1,originX=0,originY=0,centerX=640,centerY=360,measureAt=0},Projection)end
function Projection:map(x,y)
    local m=self.matrix
    if m then return{x=m[1]*x+m[3]*y+m[5],y=m[2]*x+m[4]*y+m[6]}end
    return{x=x,y=y}
end
function Projection:update(snapshot,clock)
    self.snapshot=snapshot
    if clock and self.measuredWorld==snapshot.world and clock<self.measureAt then return end
    self.measuredWorld=snapshot.world;self.measureAt=(clock or 0)+.25
    local engine=self.engine;local library=engine:resolve("WidgetLayoutLibrary")
    local x,y=xy(engine,engine:staticValue(library,"GetViewportSize",snapshot.world))
    local dpi=engine:staticValue(library,"GetViewportScale",snapshot.world)
    if type(dpi)~="number"or dpi<=0 then dpi=1 end;self.scale=dpi
    if not x or x<=0 or y<=0 then return end
    self.pixelWidth,self.pixelHeight=x,y
    local width,height=x/dpi,y/dpi
    self.rootGeometry=engine:methodValue(self.root,"GetCachedGeometry")
    self.viewportGeometry=engine:staticValue(library,"GetViewportWidgetGeometry",snapshot.world)
    self.rootWidth,self.rootHeight=xy(engine,engine:methodValue(self.rootGeometry,"GetLocalSize"))
    self.matrix=nil;self.mode="widget_dpi"
    if self.rootGeometry and self.viewportGeometry then
        local function probe(a,b)
            local absolute=engine:methodValue(self.viewportGeometry,"LocalToAbsolute",engine:vector2(a,b))
            return xy(engine,absolute and engine:methodValue(self.rootGeometry,"AbsoluteToLocal",absolute))
        end
        local ox,oy=probe(0,0);local xx,yx=probe(256,0);local xyValue,yy=probe(0,256)
        if ox and xx and xyValue then
            local a,b,c,d=(xx-ox)/256,(yx-oy)/256,(xyValue-ox)/256,(yy-oy)/256
            if math.abs(a*d-b*c)>1e-8 then self.matrix={a,b,c,d,ox,oy};self.mode="widget_geometry_affine"end
        end
    end
    local first,last=self:map(0,0),self:map(width,height)
    self.originX,self.originY=first.x,first.y
    self.width,self.height=math.abs(last.x-first.x),math.abs(last.y-first.y)
    local center=self:map(width/2,height/2);self.centerX,self.centerY=center.x,center.y
    -- Use the full viewport mapped into Canvas, not a template's constrained
    -- GetLocalSize(). The reported phone Canvas was 1011 high for a 1440 viewport.
end
function Projection:widgetPoint(value)
    local x,y=xy(self.engine,value);if x then return self:map(x,y)end
end
function Projection:pixelPoint(x,y)return self:map(x/self.scale,y/self.scale)end
function Projection:project(position,output,variant)
    local engine=self.engine;local pc=self.snapshot.controller
    local library=self.widgetLayoutLib
    if not library then library=engine:resolve("WidgetLayoutLibrary");self.widgetLayoutLib=library end
    if variant==3 then return engine:static(library,"ProjectWorldLocationToWidgetPosition",pc,position,output)
    elseif variant==2 then return engine:static(library,"ProjectWorldLocationToWidgetPosition",pc,position)
    elseif variant==4 then return engine:static(library,"ProjectWorldLocationToWidgetPosition",pc,position,output,false)
    else return engine:method(pc,"ProjectWorldLocationToScreen",position,output,false)end
end
function Projection:fastWorld(x,y,z)
    if type(x)~="number"or type(y)~="number"or type(z)~="number"then return end
    local vec=self.scratchVec3
    if not vec then
        vec=self.engine:vector(x,y,z)
        self.scratchVec3=vec
    else
        local ok=self.engine:write(vec,"X",x) and self.engine:write(vec,"Y",y) and self.engine:write(vec,"Z",z)
        if not ok then vec=self.engine:vector(x,y,z);self.scratchVec3=nil end
    end
    return self:world(vec)
end
function Projection:worldFast(x,y,z)
    if type(x)~="number" or type(y)~="number" or type(z)~="number" then return nil end
    local v=self.scratchVec3
    if not v then
        v=self.engine:vector(x,y,z)
        self.scratchVec3=v
    else
        local okX=self.engine:write(v,"X",x)
        local okY=okX and self.engine:write(v,"Y",y)
        local okZ=okY and self.engine:write(v,"Z",z)
        if not okZ then v=self.engine:vector(x,y,z);self.scratchVec3=nil end
    end
    return self:world(v)
end
function Projection:world(position)
    if not self.snapshot or not Math.point(position)then return end
    local output=self.scratchVec2
    if not output then
        output=self.engine:vector2(-1e8,-1e8)
        self.scratchVec2=output
    else
        local okX=self.engine:write(output,"X",-1e8)
        local okY=okX and self.engine:write(output,"Y",-1e8)
        if not okY then output=self.engine:vector2(-1e8,-1e8);self.scratchVec2=nil end
    end
    local ok,success,returned
    if self.variant then ok,success,returned=self:project(position,output,self.variant)end
    if not ok then
        self.variant=nil;self.widgetLayoutLib=nil
        for _,variant in ipairs({3,2,4,1})do
            ok,success,returned=self:project(position,output,variant)
            if ok then self.variant=variant;break end
        end
    end
    if not ok then self.error="PROJECT_API_UNAVAILABLE";return end
    if type(returned)=="boolean"and type(success)~="boolean"then success,returned=returned,success end
    if success~=true then return end
    local x,y=xy(self.engine,returned or output)
    if not x then self.error="PROJECT_OUTPUT_MISSING";return end
    self.error=nil
    if self.variant==1 then return self:pixelPoint(x,y)end
    return self:map(x,y)
end
return Projection

end

-- ===== MODULE: nvhmod.engine.skin_catalog =====
loaders["nvhmod.engine.skin_catalog"]=function(require)
local _ENV=environment
-- Dữ liệu skin được đọc từ bảng game, giữ nguyên quan hệ skin -> vũ khí/nhân vật và phân loại thường/đặc biệt.
local Catalog = {}
Catalog.__index = Catalog

local TABLES = {
    gun = { path = "WeaponSkin/WeaponSkinDataTable", ownerField = "BaseWeaponId" },
    knife = { path = "WeaponSkin/MeleeWeaponSkinDataTable", ownerField = "MeleeWeaponID" },
    character = { path = "Hero/HeroFashionData", ownerField = "BelongedHeroID" },
}

function Catalog.new(engine)
    return setmetatable({ engine = engine, cache = {}, revision = 0 }, Catalog)
end

function Catalog:clear()
    self.cache = {};self.nameCache={};self.qualityCache={};self.variantMap=nil;self.itemData=nil
    self.revision = self.revision + 1
end

function Catalog:setWorld(world)
    if world ~= self.world then
        self.world = world
        self:clear()
    end
end

function Catalog:itemName(itemId)
    local engine = self.engine
    self.nameCache=self.nameCache or{}
    local saved=self.nameCache[itemId];local clock=engine.clock or 0
    if saved and clock-saved.time<1 then return saved.value end
    local loaded = engine:read(engine:read(engine.environment, "package"), "loaded")
    local helper = engine:read(loaded, "DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
    local name=engine:text(engine:staticValue(helper,"GetItemName",itemId))
    if name==""then
        self.itemData=self.itemData or engine:gameTable("GameItem")
        name=engine:text(engine:rowField(self.itemData,itemId,"Name")or engine:rowField(self.itemData,itemId,"ShortName"))
    end
    if name~=""then self.nameCache[itemId]={value=name,time=clock}end
    return name
end

function Catalog:itemQuality(itemId)
    local engine = self.engine
    self.qualityCache=self.qualityCache or{}
    local saved=self.qualityCache[itemId];local clock=engine.clock or 0
    if saved and clock-saved.time<1 then return saved.value end
    local loaded = engine:read(engine:read(engine.environment, "package"), "loaded")
    local helper = engine:read(loaded, "DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
    local quality=tonumber(engine:staticValue(helper,"GetItemQuality",itemId))
    if not quality or quality<=0 then
        self.itemData=self.itemData or engine:gameTable("GameItem")
        quality=tonumber(engine:rowField(self.itemData,itemId,"Quality"))
    end
    if quality and quality>=1 and quality<=6 then
        quality=math.floor(quality+.5)
        self.qualityCache[itemId]={value=quality,time=clock}
        return quality
    end
    self.qualityCache[itemId]={value=false,time=clock}
    return nil
end

function Catalog:variantIndex()
    if self.variantMap then return self.variantMap end
    local map = {}
    local engine = self.engine
    local function bucket(skinId)
        local entry = map[skinId]
        if not entry then
            entry = { color = {}, mystical = {}, all = {}, seenColor = {}, seenMystical = {} }
            map[skinId] = entry
        end
        return entry
    end
    -- 1. Skin màu đặc biệt (WeaponFancyColorSkinTable)
    local colorTable = engine:gameTable("WeaponSkin/WeaponFancyColorSkinTable")
    if type(colorTable) == "table" then
        local fancyEnum = engine:resolve("EWeaponSkinFancyItemType")
        local colorType = engine:read(fancyEnum, "Color")
        for key, row in pairs(colorTable) do
            local parent = engine:id(engine:read(row, "SkinId")) or engine:id(engine:read(row, "SkinID"))
            local id = engine:id(engine:read(row, "FancyColorID")) or engine:id(key)
            local funcType = engine:read(row, "FuncType")
            local isColor = colorType == nil or funcType == nil or funcType == colorType
            if parent and parent > 0 and id and id > 0 and isColor then
                local b = bucket(parent)
                if not b.seenColor[id] then
                    b.seenColor[id] = true
                    local name = engine:text(engine:read(row, "ColorName"))
                    if name == "" then name = engine:text(engine:read(row, "Name")) end
                    if name == "" then name = engine:text(engine:read(row, "SkinName")) end
                    local item = { kind = "color", id = id, name = name ~= "" and name or ("Màu #" .. tostring(id)) }
                    b.color[#b.color + 1] = item
                    b.all[#b.all + 1] = item
                end
            end
        end
    end
    -- 2. Skin riêng / biến thể đổi màu thực sự (MysticalSkinColorMaterial)
    -- Chỉ giữ các biến thể thực sự đổi màu (c1/c2 khác bản mặc định, mỗi tổ hợp màu giữ 1 đại diện đẹp nhất; bỏ biến thể chỉ khác độ xước/chất liệu).
    local mysticalTable = engine:gameTable("WeaponSkin/MysticalSkinColorMaterial")
    if type(mysticalTable) == "table" then
        local itemHelper = engine:module("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
        local assemblyTool = engine:module("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
        local rawByParent = {}
        for key, row in pairs(mysticalTable) do
            local parent = engine:id(engine:read(row, "SkinID")) or engine:id(engine:read(row, "SkinId"))
            local id = engine:id(engine:read(row, "AppearanceID")) or engine:id(engine:read(row, "MysticalId")) or engine:id(key)
            if parent and parent > 0 and id and id > 0 then
                local list = rawByParent[parent]
                if not list then list = {}; rawByParent[parent] = list end
                local isDefault = engine:read(row, "IsDefault") == 1 or engine:read(row, "IsDefault") == true
                local name = engine:text(engine:read(row, "Name"))
                if name == "" then name = engine:text(engine:read(row, "ColorName")) end
                local rowC1 = tonumber(engine:read(row, "ColorId1") or engine:read(row, "ColorID1") or engine:read(row, "ColorID") or engine:read(row, "ColorId"))
                local rowC2 = tonumber(engine:read(row, "ColorId2") or engine:read(row, "ColorID2"))
                list[#list + 1] = { id = id, isDefault = isDefault, name = name, rowC1 = rowC1, rowC2 = rowC2 }
            end
        end
        for parent, list in pairs(rawByParent) do
            table.sort(list, function(a, c) return a.id < c.id end)
            local bestId = assemblyTool and engine:id(engine:staticValue(assemblyTool, "GetBestAppearanceID", parent)) or nil
            local enriched = {}
            local hasColorMeta = false
            local defaultColorKey = nil
            for _, row in ipairs(list) do
                local c1, c2, sp = row.rowC1, row.rowC2, 0
                if itemHelper then
                    local ok, r1, r2, r3, r4, r5 = engine:static(itemHelper, "GetMysticalSkinFeatureParams", row.id)
                    if ok and (r3 ~= nil or r4 ~= nil or r5 ~= nil) then
                        c1 = tonumber(r3) or c1
                        c2 = tonumber(r4) or c2
                        sp = tonumber(r5) or 0
                    end
                end
                if (c1 and c1 > 0) or (c2 and c2 > 0) then hasColorMeta = true end
                local colorKey = tostring(c1 or 0) .. ":" .. tostring(c2 or 0)
                if row.isDefault and ((c1 and c1 > 0) or (c2 and c2 > 0)) then defaultColorKey = colorKey end
                enriched[#enriched + 1] = {
                    id = row.id, isDefault = row.isDefault, isBest = bestId ~= nil and row.id == bestId,
                    name = row.name, c1 = c1 or 0, c2 = c2 or 0, sp = sp or 0, colorKey = colorKey,
                }
            end
            local b = bucket(parent)
            if hasColorMeta then
                -- Gom theo đúng cặp màu (c1:c2), bỏ màu mặc định và bỏ các bản chỉ khác xước/chất liệu.
                local byColor = {}
                for _, item in ipairs(enriched) do
                    local lowerName = item.name:lower()
                    local wearOnly = lowerName:find("xước", 1, true) or lowerName:find("mòn", 1, true)
                        or lowerName:find("scratch", 1, true) or lowerName:find("wear", 1, true)
                    local realColor = (item.c1 > 0 or item.c2 > 0) and (not defaultColorKey or item.colorKey ~= defaultColorKey)
                    if realColor and not wearOnly and not item.isDefault then
                        local prev = byColor[item.colorKey]
                        local better = not prev
                            or (item.isBest and not prev.isBest)
                            or (item.isBest == prev.isBest and item.sp > prev.sp)
                            or (item.isBest == prev.isBest and item.sp == prev.sp and item.id < prev.id)
                        if better then byColor[item.colorKey] = item end
                    end
                end
                local colorIndex = 0
                local picked = {}
                for _, item in pairs(byColor) do picked[#picked + 1] = item end
                table.sort(picked, function(a, c)
                    if a.isBest ~= c.isBest then return a.isBest == true end
                    if a.c1 ~= c.c1 then return a.c1 < c.c1 end
                    if a.c2 ~= c.c2 then return a.c2 < c.c2 end
                    return a.id < c.id
                end)
                for _, item in ipairs(picked) do
                    if not b.seenMystical[item.id] then
                        b.seenMystical[item.id] = true
                        colorIndex = colorIndex + 1
                        local label = item.name
                        if label == "" then
                            local colorTag = item.c2 > 0 and ("Màu " .. tostring(item.c1) .. "/" .. tostring(item.c2)) or ("Màu " .. tostring(item.c1))
                            label = item.isBest and ("Cực phẩm • " .. colorTag) or ("Đổi màu " .. tostring(colorIndex) .. " • " .. colorTag)
                        end
                        local entry = { kind = "mystical", id = item.id, name = label, isDefault = false, isBest = item.isBest }
                        b.mystical[#b.mystical + 1] = entry
                        b.all[#b.all + 1] = entry
                    end
                end
            else
                -- Bảng rút gọn không có metadata màu: giữ các biến thể hợp lệ không gắn nhãn xước/mòn.
                for _, item in ipairs(enriched) do
                    local lowerName = item.name:lower()
                    local wearOnly = lowerName:find("xước", 1, true) or lowerName:find("mòn", 1, true)
                        or lowerName:find("scratch", 1, true) or lowerName:find("wear", 1, true)
                    if not wearOnly and not b.seenMystical[item.id] then
                        b.seenMystical[item.id] = true
                        local label = item.name ~= "" and item.name or (item.isBest and ("Cực phẩm #" .. tostring(item.id)) or ("Biến thể #" .. tostring(item.id)))
                        local entry = { kind = "mystical", id = item.id, name = label, isDefault = item.isDefault, isBest = item.isBest }
                        b.mystical[#b.mystical + 1] = entry
                        b.all[#b.all + 1] = entry
                    end
                end
            end
        end
    end
    for _, b in pairs(map) do
        table.sort(b.color, function(a, c) return a.id < c.id end)
        table.sort(b.mystical, function(a, c)
            if a.isBest ~= c.isBest then return a.isBest == true end
            if a.isDefault ~= c.isDefault then return a.isDefault == true end
            return a.id < c.id
        end)
        table.sort(b.all, function(a, c)
            if a.kind ~= c.kind then return a.kind == "color" end
            if a.isBest ~= c.isBest then return a.isBest == true end
            if a.isDefault ~= c.isDefault then return a.isDefault == true end
            return a.id < c.id
        end)
    end
    self.variantMap = map
    return map
end

function Catalog:isSpecialSkin(skinId)
    local id = self.engine:id(skinId)
    if not id or id <= 0 then return false end
    -- Chỉ xếp vào SKIN ĐẶC BIỆT khi skin đó thực sự có ít nhất 1 skin riêng / lớp biến thể gắn đúng SkinId của nó.
    local entry = self:variantIndex()[id]
    return entry ~= nil and #entry.all > 0
end

function Catalog:read(category)
    local specification = TABLES[category]
    if not specification then return nil, "Danh mục không hợp lệ" end
    if self.cache[category] then return self.cache[category] end

    local engine = self.engine
    local data = engine:gameTable(specification.path)
    if type(data) ~= "table" then
        return nil, "Chưa đọc được bảng " .. specification.path
    end
    local variantMap = category ~= "character" and self:variantIndex() or nil
    local records, byId, byOwner = {}, {}, {}
    for key, row in pairs(data) do
        local skinId = category=="character"and engine:id(engine:read(row,"FashionID"))or engine:id(engine:read(row, "ID"))
            or engine:id(engine:read(row, "Id")) or engine:id(key)
        local ownerId = engine:id(engine:read(row, specification.ownerField))
        if skinId and ownerId and not byId[skinId] then
            local name = engine:text(engine:read(row, "Name"))
            if name == "" then name = self:itemName(skinId) end
            if name ~= "" and name:find("[Term#", 1, true) then
                name = name:gsub("%[Term#(%d+)_Name%]", function(refId)
                    local resolved = self:itemName(tonumber(refId))
                    if resolved ~= "" then
                        resolved = resolved:gsub("%s+[Aa]ssault%s+[Rr]ifle$",""):gsub("%s+[Ss]ubmachine%s+[Gg]un$",""):gsub("%s+[Ss]niper%s+[Rr]ifle$",""):gsub("%s+[Mm]arksman%s+[Rr]ifle$","")
                        return resolved
                    end
                    return ""
                end):gsub("^%s*%-+%s*", ""):gsub("%s+", " "):match("^%s*(.-)%s*$") or name
            end
            if name == "" then name = "Skin " .. tostring(skinId) end
            local variants = variantMap and variantMap[skinId] and variantMap[skinId].all or nil
            local special = category ~= "character" and self:isSpecialSkin(skinId) or false
            local record = { id = skinId, ownerId = ownerId, name = name,
                category = category, sourceTable = specification.path,
                special = special, variantCount = variants and #variants or 0 }
            records[#records + 1] = record
            byId[skinId] = record
            local ownerRecords = byOwner[ownerId] or {}
            byOwner[ownerId] = ownerRecords
            ownerRecords[#ownerRecords + 1] = record
        end
    end
    local function byIdentifier(first, second) return first.id < second.id end
    table.sort(records, byIdentifier)
    for _, ownerRecords in pairs(byOwner) do table.sort(ownerRecords, byIdentifier) end
    local result = { records = records, byId = byId, byOwner = byOwner }
    self.cache[category] = result
    return result
end

function Catalog:variants(kind, skinId)
    local id = self.engine:id(skinId)
    if not id then return {}, "ID skin không hợp lệ" end
    local entry = self:variantIndex()[id]
    if kind == "all" or kind == nil then
        return entry and entry.all or {}
    end
    if kind ~= "color" and kind ~= "mystical" then return nil, "Mẫu không hợp lệ" end
    return entry and entry[kind] or {}
end

function Catalog:isKnife(owner)
    local id = self.engine:id(owner)
    if not id then return false end
    local data = self:read("knife")
    if data and data.byOwner[id] then return true end
    local helper = self.engine:module("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
        or self.engine:module("DFM.StandaloneLua.BusinessTool.StructTool.ItemHelperTool")
    local config = self.engine:read(self.engine.environment, "ItemConfig")
    local kind = self.engine:read(self.engine:read(config, "EWeaponItemType"), "Melee")
    return kind ~= nil and self.engine:staticValue(helper, "GetSubTypeById", id) == kind
end

function Catalog:weaponCategory(ownerId)
    return self:isKnife(ownerId) and "knife" or "gun"
end

function Catalog:forOwner(category, ownerId)
    local id = self.engine:id(ownerId)
    if not id then return nil, "ID chủ sở hữu không hợp lệ" end
    local data, errorMessage = self:read(category)
    if not data then return nil, errorMessage end
    if category == "knife" and self:isKnife(id) then return data.records end
    return data.byOwner[id] or {}
end

function Catalog:weaponSkinsForHeld(ownerId, tier)
    local id = self.engine:id(ownerId)
    if not id then return {}, "gun", 0, 0, "Chưa cầm súng hoặc dao" end
    local category = self:weaponCategory(id)
    local list, errorMessage = self:forOwner(category, id)
    if not list then return {}, category, 0, 0, errorMessage end
    local normal, special = {}, {}
    for _, record in ipairs(list) do
        if record.special then special[#special + 1] = record
        else normal[#normal + 1] = record end
    end
    local selected = tier == "special" and special or (tier == "normal" and normal or list)
    return selected, category, #normal, #special, nil
end

function Catalog:find(category, skinId, ownerId)
    local id = self.engine:id(skinId)
    if not id then return nil, "ID skin phải là số nguyên dương" end
    local data, errorMessage = self:read(category)
    if not data then return nil, errorMessage end
    local record = data.byId[id]
    if not record then return nil, "Không tìm thấy ID skin trong danh mục game" end
    if ownerId and category ~= "knife" and record.ownerId ~= self.engine:id(ownerId) then
        return nil, "Skin này không thuộc vật phẩm đang chọn"
    end
    return record
end

return Catalog

end

-- ===== MODULE: nvhmod.features.aim =====
loaders["nvhmod.features.aim"]=function(require)
local _ENV=environment
local Math=require("nvhmod.engine.math3d")
local Aim={}
Aim.__index=Aim
local REGIONS={
    legs={"leftCalf","rightCalf","leftThigh","rightThigh","leftFoot","rightFoot"},
    exposed={"head","neck","chest","abdomen","pelvis","leftUpperArm","rightUpperArm",
        "leftForearm","rightForearm","leftHand","rightHand","leftThigh","rightThigh",
        "leftCalf","rightCalf","leftFoot","rightFoot"},
}
local PART_LABELS={head="Đầu",neck="Cổ",chest="Ngực",abdomen="Bụng",pelvis="Hông",
    leftUpperArm="Cánh tay trái",rightUpperArm="Cánh tay phải",leftForearm="Cẳng tay trái",rightForearm="Cẳng tay phải",
    leftHand="Bàn tay trái",rightHand="Bàn tay phải",leftThigh="Đùi trái",rightThigh="Đùi phải",
    leftCalf="Cẳng chân trái",rightCalf="Cẳng chân phải",leftFoot="Bàn chân trái",rightFoot="Bàn chân phải"}
function Aim.new(engine,entities,projection,renderer)
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,
        status="Đã tắt",homingStatus="Đã tắt",projectiles=setmetatable({}, {__mode="k"}),
        aimCircleColor=engine:color(1,.16,.24,.78),homingCircleColor=engine:color(1,.74,.14,.78),
        lastAmmo=nil,lastFireTime=nil,baseFov=nil,clock=0,recoilStatus="Đã tắt",predictionStatus="Đã tắt",
        regionStatus="Chưa chọn vùng",regionCursor=0,regionQueries=0,regionProjects=0},Aim)
end
function Aim:targetPoint(record,part)
    local point=self.entities:part(record.actor,part)
    if point then return point end
    -- Cổ/chân/vùng tự động phải có xương thật, không đoán bằng chiều cao capsule.
    if part~="head"then return nil end
    local p=record.position
    if not p then return nil end
    local half=record.halfHeight or 90
    return {X=p.X,Y=p.Y,Z=p.Z+half*.72}
end
function Aim:candidate(record,part,settings,exact)
    if record.teammate or (settings.aim_ignore_bots and record.bot==true)or record.distance>settings.aim_distance then return nil end
    local point=exact and self.entities:part(record.actor,part)or nil
    if not exact then point=self:targetPoint(record,part)end
    if not point then return nil end
    local screen=self.projection:world(self.engine:vector(point.X,point.Y,point.Z))
    self.regionProjects=self.regionProjects+1
    if not screen then return nil end
    local distance=math.sqrt((screen.x-self.projection.centerX)^2+(screen.y-self.projection.centerY)^2)
    if distance>settings.aim_radius then return nil end
    local rank=distance
    if settings.aim_priority=="distance"then rank=record.distance
    elseif settings.aim_priority=="health"then rank=record.health or math.huge end
    if record.knocked then rank=rank+10000 end
    return{record=record,point=point,part=part,screenDistance=distance,rank=rank}
end
function Aim:regionVisible(snapshot,target,settings,strict,origin)
    if strict then
        if not origin or self.regionQueries>=8 then return false end
        self.regionQueries=self.regionQueries+1
        -- Không dùng LineOfSightTo(actor) để kết luận một xương cụ thể đang hở.
        local seen=self.entities:traceLine(snapshot,target.record.actor,origin,target.point)
        if seen==nil then self.regionTraceMissing=true end
        return seen==true
    end
    if not settings.aim_visible then return true end
    if self.regionQueries>=8 then return false end
    self.regionQueries=self.regionQueries+1
    return self.entities:visible(snapshot,target.record.actor,target.point)~=false
end
local function better(a,b)
    return not b or a.rank<b.rank or (a.rank==b.rank and a.screenDistance<b.screenDistance)
end
function Aim:selectRegions(snapshot,records,settings,parts)
    local strict=settings.aim_part=="exposed"
    local origin=strict and self.entities:cameraOrigin(snapshot)or nil
    local saved=self.regionTarget;local best
    -- Giữ vùng 0,12 giây để tránh đổi liên tục, nhưng kiểm tra tia lại mỗi tick.
    if saved then
        for _,record in ipairs(records)do if record.actor==saved.actor then
            local candidate=self:candidate(record,saved.part,settings,true)
            if candidate and self:regionVisible(snapshot,candidate,settings,strict,origin)then
                best=candidate
                if self.clock<saved.untilAt then return best end
            end
            break
        end end
    end
    local total=#records*#parts
    -- Quét xoay vòng, tối đa 64 cặp actor/xương, 32 phép chiếu và 8 check tường.
    -- Vùng chân/tay ở cuối danh sách vẫn được xét ở các tick tiếp theo.
    local walked=0
    while total>0 and walked<math.min(total,64)and self.regionProjects<32 and self.regionQueries<8 do
        local index=self.regionCursor%total
        self.regionCursor=index+1;walked=walked+1
        local record=records[math.floor(index/#parts)+1];local part=parts[index%#parts+1]
        if not(saved and record.actor==saved.actor and part==saved.part)then
            local candidate=self:candidate(record,part,settings,true)
            if candidate and self:regionVisible(snapshot,candidate,settings,strict,origin)and better(candidate,best)then best=candidate end
        end
    end
    if best then self.regionTarget={actor=best.record.actor,part=best.part,untilAt=self.clock+.12}
    else self.regionTarget=nil end
    return best
end
function Aim:select(snapshot,records,settings)
    self.regionQueries=0;self.regionProjects=0;self.regionTraceMissing=false
    -- Không giữ vùng đã chọn qua đổi chế độ/bộ lọc hoặc đổi native context.
    local key=table.concat({tostring(settings.aim_part),tostring(settings.aim_priority),tostring(settings.aim_visible),
        tostring(settings.aim_ignore_bots),tostring(settings.aim_radius),tostring(settings.aim_distance)},":")
    if self.regionKey~=key or self.regionWorld~=snapshot.world or self.regionPawn~=snapshot.character or self.regionController~=snapshot.controller or self.regionWeapon~=snapshot.weapon then
        self.regionKey=key;self.regionWorld=snapshot.world;self.regionPawn=snapshot.character
        self.regionController=snapshot.controller;self.regionWeapon=snapshot.weapon
        self.regionTarget=nil;self.regionCursor=0
    end
    local best
    local parts=REGIONS[settings.aim_part]
    if parts then best=self:selectRegions(snapshot,records,settings,parts)
    else
        for _,record in ipairs(records)do
            local candidate=self:candidate(record,settings.aim_part,settings,false)
            if candidate and (not settings.aim_visible or self.entities:visible(snapshot,record.actor,candidate.point)~=false)and better(candidate,best)then best=candidate end
        end
    end
    self.regionStatus=best and ("Đang chọn: "..(PART_LABELS[best.part]or best.part))or
        (settings.aim_part=="exposed" and (self.regionTraceMissing and "Chưa có API check tường từng vùng"or "Chưa xác nhận vùng nào không bị che")or "Chưa có vùng hợp lệ trong FOV")
    return best
end
function Aim:stop()
    self.regionTarget=nil;self.regionKey=nil;self.regionCursor=0
    self.regionWorld=nil;self.regionPawn=nil;self.regionController=nil;self.regionWeapon=nil
    self.regionStatus="Đã tắt";self.regionQueries=0;self.regionProjects=0
    self.world=nil;self.character=nil;self.controller=nil
    self.lastWeapon=nil;self.lastAmmo=nil;self.lastFireTime=nil;self.baseFov=nil;self.firing=nil
    self.projectiles=setmetatable({}, {__mode="k"})
end
function Aim:camera(snapshot)
    local camera=self.engine:read(snapshot.controller,"PlayerCameraManager")
    return Math.point(self.engine:methodValue(camera,"GetCameraLocation"))
        or Math.point(self.engine:methodValue(snapshot.controller,"GetFocalLocation"))
end
function Aim:trigger(snapshot,settings)
    local e=self.engine
    local weapon,character=snapshot.weapon,snapshot.character
    local bb=e:read(character,"Blackboard")
    -- Đọc trạng thái bắn từ nhiều ABI có thể có trên DFVN
    local firing=e:methodValue(weapon,"IsFiring")
    if type(firing)~="boolean" then firing=e:read(weapon,"bIsFiring") end
    if type(firing)~="boolean" then firing=e:methodValue(weapon,"GetIsFiring") end
    if type(firing)~="boolean" then firing=e:methodValue(weapon,"IsShooting") end
    if type(firing)~="boolean" then firing=e:methodValue(character,"IsFiring") end
    if type(firing)~="boolean" then firing=e:read(character,"bIsFiring") end
    if type(firing)~="boolean" then firing=e:read(bb,"bIsFiring") end
    self.fireSource=type(firing)=="boolean" and "native_or_field" or "unavailable"
    -- GetCurAmmoCount có lời gọi trong dump WeaponHelperTool. Mẫu đầu tiên
    -- chỉ làm mốc; nạp đạn/đổi súng không được coi là một phát bắn.
    if self.lastWeapon~=weapon then self.lastAmmo=nil;self.lastFireTime=nil end
    self.lastWeapon=weapon
    if type(firing)~="boolean" then
        local ammo=tonumber(e:methodValue(weapon,"GetCurAmmoCount") or e:methodValue(weapon,"GetCurrentAmmo") or e:read(weapon,"CurrentAmmo"))
        if ammo and ammo==ammo and ammo>=0 and ammo<math.huge then
            if self.lastAmmo and ammo<self.lastAmmo then self.lastFireTime=self.clock
            elseif self.lastAmmo and ammo>self.lastAmmo then self.lastFireTime=nil end
            self.lastAmmo=ammo
            firing=self.lastFireTime~=nil and self.clock-self.lastFireTime<=.22
            self.fireSource="ammo_delta"
        else self.lastAmmo=nil;self.lastFireTime=nil end
    else self.lastAmmo=nil;self.lastFireTime=nil end
    -- Đọc trạng thái mở kính (ADS / Zoom) từ nhiều ABI có thể có trên DFVN
    local aiming=e:methodValue(character,"IsAiming")
    if type(aiming)~="boolean" then aiming=e:methodValue(character,"IsZooming") end
    if type(aiming)~="boolean" then aiming=e:methodValue(character,"GetIsZooming") end
    if type(aiming)~="boolean" then aiming=e:methodValue(character,"IsInADS") end
    if type(aiming)~="boolean" then aiming=e:read(character,"bIsAiming") end
    if type(aiming)~="boolean" then aiming=e:read(character,"bIsZooming") end
    if type(aiming)~="boolean" then aiming=e:methodValue(weapon,"IsADS") end
    if type(aiming)~="boolean" then aiming=e:read(weapon,"bIsADS") end
    if type(aiming)~="boolean" then aiming=e:methodValue(weapon,"IsAiming") end
    if type(aiming)~="boolean" then aiming=e:read(bb,"bIsAiming") end
    if type(aiming)~="boolean" then aiming=e:read(bb,"bIsZooming") end
    -- Dự phòng phát hiện mở kính qua góc FOV camera giảm đột ngột
    if type(aiming)~="boolean" then
        local cam=e:read(snapshot.controller,"PlayerCameraManager")
        local fov=tonumber(e:methodValue(cam,"GetFOVAngle"))
        if fov and fov>10 then
            if not self.baseFov or fov>self.baseFov then self.baseFov=fov end
            if self.baseFov and fov<self.baseFov-6 then aiming=true end
        end
    end
    self.adsSource=type(aiming)=="boolean"and "native_or_field"or "unavailable"
    self.firing,self.aiming=firing,aiming
    -- Nếu không bật điều kiện giới hạn (tắt cả Ngắm khi bắn & Ngắm khi mở kính)
    -- hoặc bản game không mở API bắn/ADS, Hỗ trợ ngắm vẫn chủ động khóa mục tiêu trong FOV.
    if not settings.aim_fire and not settings.aim_ads then return true,firing,aiming end
    if firing==nil and aiming==nil then return true,firing,aiming end
    return (settings.aim_fire and firing==true) or (settings.aim_ads and aiming==true),firing,aiming
end
function Aim:recoilOffset(settings)
    if not settings.aim_recoil then self.recoilStatus="Đã tắt";return 0 end
    if settings.no_recoil or settings.anti_shake then
        self.recoilStatus="Tạm ngưng: Không giật/Chống rung đang bật";return 0
    end
    if self.firing~=true then
        self.recoilStatus=self.fireSource=="unavailable" and "Chưa xác định được trạng thái bắn" or "Chờ bắn";return 0
    end
    local degrees=tonumber(settings.aim_recoil_degrees)
    if not degrees or degrees~=degrees or degrees==math.huge or degrees==-math.huge then
        self.recoilStatus="Góc bù không hợp lệ";return 0
    end
    degrees=math.max(0,math.min(1.5,degrees))
    self.recoilStatus="Đang bù "..string.format("%.1f",degrees).." độ ("..tostring(self.fireSource)..")"
    return degrees
end
function Aim:predictPoint(snapshot,target,settings,origin,bulletSpeed)
    local point={X=target.point.X,Y=target.point.Y,Z=target.point.Z}
    if not settings.prediction then self.predictionStatus="Đã tắt";return point end
    local strength=tonumber(settings.prediction_strength)
    if strength==nil then strength=100 end
    if strength~=strength or math.abs(strength)==math.huge then
        self.predictionStatus="Mức dự đoán không hợp lệ";return point
    end
    strength=math.max(0,math.min(200,strength))
    if strength==0 then self.predictionStatus="Mức dự đoán 0%";return point end
    local velocity=Math.point(self.engine:methodValue(target.record.actor,"GetVelocity"))
    if not velocity then self.predictionStatus="Chưa đọc được vận tốc mục tiêu";return point end
    local speed=tonumber(bulletSpeed or self.engine:methodValue(snapshot.weapon,"GetBulletSpeed"))
    if not speed or speed~=speed or speed<=1 or speed==math.huge then
        self.predictionStatus="Chưa đọc được tốc độ đạn";return point
    end
    -- Dùng cùng đơn vị world cho khoảng cách, vận tốc và tốc độ đạn;
    -- không lấy hệ số tốc độ dự phòng từ game khác. Giới hạn thời gian 2 giây.
    local travel=math.min(2,Math.distance(origin,point)/speed*strength/100)
    point.X=point.X+velocity.X*travel;point.Y=point.Y+velocity.Y*travel;point.Z=point.Z+velocity.Z*travel
    self.predictionStatus="Đang dự đoán "..string.format("%.0f%% / %.3fs",strength,travel)
    return point
end
function Aim:steer(snapshot,target,settings,delta)
    local origin=self:camera(snapshot)
    local rotation=self.engine:methodValue(snapshot.controller,"GetControlRotation")
    if not origin or not rotation then return false,"Chưa đọc được camera local" end
    local point=self:predictPoint(snapshot,target,settings,origin)
    local pitch,yaw=Math.lookAt(origin,point)
    -- Bù vào góc đích trước khi làm mượt, không cộng dồn theo frame.
    -- Đây là góc bù do người dùng chỉnh, không phải phần trăm recoil đo được.
    pitch=pitch-self:recoilOffset(settings)
    pitch=math.max(-85,math.min(85,pitch))
    local rawPitch,rawYaw=self.engine:read(rotation,"Pitch"),self.engine:read(rotation,"Yaw")
    if type(rawPitch)~="number" or type(rawYaw)~="number" then return false,"Không đọc được hướng camera" end
    -- QUAN TRỌNG: UE4 lưu Pitch trong [0..360] (vd: nhìn xuống -5° là 355°). Phải chuẩn hóa về [-180..180] trước khi smooth/clamp để không chổng lên +85°!
    local previousPitch,previousYaw=Math.angle(rawPitch),Math.angle(rawYaw)
    local speed=math.max(1,math.min(100,tonumber(settings.aim_speed)or 50))
    local amount=speed>=100 and 1 or (1-math.exp(-speed*math.max(.004,delta or .016)*.25))
    local nextPitch=math.max(-85,math.min(85,Math.smooth(previousPitch,pitch,amount)))
    local nextYaw=Math.angle(Math.smooth(previousYaw,yaw,amount))
    local desired,errorMessage=self.engine:construct("Rotator",nextPitch,nextYaw,0)
    if not desired then return false,errorMessage end
    local ok,result=self.engine:method(snapshot.controller,"SetControlRotation",desired)
    if ok and result~=false then return true,nil end
    -- Dự phòng khi SetControlRotation bị chặn: xoay trực tiếp qua AddYawInput / AddPitchInput
    local dy=Math.angle(nextYaw-previousYaw)
    local dp=Math.angle(nextPitch-previousPitch)
    local okY=self.engine:method(snapshot.controller,"AddYawInput",dy)
    local okP=self.engine:method(snapshot.controller,"AddPitchInput",-dp)
    if okY or okP then return true,nil end
    return false,tostring(result)
end
function Aim:homing(snapshot,records,settings)
    local target=self:select(snapshot,records,settings)
    if not target then self.homingStatus=self.regionStatus or "Chưa có mục tiêu hợp lệ";return end
    local bullets,supported=self.engine:actors(snapshot.world,{"GPWeaponBulletProjectile"},192)
    if not supported then self.homingStatus="API danh sách đạn chưa khả dụng";return end
    local redirected=0
    for _,bullet in ipairs(bullets) do
        local owner=self.engine:methodValue(bullet,"GetCharacterOwner") or self.engine:read(bullet,"CharacterOwner")
            or self.engine:methodValue(bullet,"GetInstigator")
        if owner==snapshot.character then
            local accepted=self.projectiles[bullet]
            if accepted==nil then accepted=math.random(1,100)<=settings.homing_probability;self.projectiles[bullet]=accepted end
            if accepted then
                local movement=self.engine:read(bullet,"BulletMovementComp") or self.engine:methodValue(bullet,"GetProjectileMovementComponent")
                    or self.engine:component(bullet,"GPWeaponProjectileMovementComponent")
                local velocity=Math.point(self.engine:read(movement,"Velocity"))
                local origin=self.entities:position(bullet)
                if velocity and origin then
                    local speed=math.sqrt(velocity.X^2+velocity.Y^2+velocity.Z^2)
                    local aimPoint=self:predictPoint(snapshot,target,settings,origin,speed)
                    local distance=Math.distance(origin,aimPoint)
                    if speed>1 and distance>1 then
                        local desired=self.engine:vector((aimPoint.X-origin.X)/distance*speed,
                            (aimPoint.Y-origin.Y)/distance*speed,(aimPoint.Z-origin.Z)/distance*speed)
                        if desired and self.engine:write(movement,"Velocity",desired) then redirected=redirected+1 end
                    end
                end
            end
        end
    end
    self.homingStatus="Đã cập nhật "..redirected.." viên đạn local"
end
function Aim:update(snapshot,records,settings,delta)
    self.clock=self.clock+(delta or 0)
    if self.world~=snapshot.world or self.character~=snapshot.character or self.controller~=snapshot.controller then
        self.world=snapshot.world;self.projectiles=setmetatable({}, {__mode="k"})
        self.character=snapshot.character;self.controller=snapshot.controller
        self.baseFov=nil;self.lastAmmo=nil;self.lastWeapon=nil;self.lastFireTime=nil;self.firing=nil
        self.regionTarget=nil;self.regionCursor=0
    end
    self.recoilStatus=settings.aim_recoil and "Chờ AIM và mục tiêu hợp lệ" or "Đã tắt"
    self.predictionStatus=settings.prediction and "Chờ AIM/đạn local và mục tiêu hợp lệ" or "Đã tắt"
    -- Đảm bảo loại trừ lẫn nhau: chỉ chạy 1 trong 2 chế độ (Hỗ trợ ngắm HOẶC Theo dõi đạn)
    if settings.aim and not settings.homing then
        self.homingStatus="Đã tắt"
        self.renderer:circle(self.projection.centerX,self.projection.centerY,settings.aim_radius,self.aimCircleColor)
        local triggered=self:trigger(snapshot,settings)
        if triggered then
            local target=self:select(snapshot,records,settings)
            if target then
                local ok,message=self:steer(snapshot,target,settings,delta)
                self.status=ok and "Đang hỗ trợ ngắm" or message
                if not ok and settings.aim_recoil then self.recoilStatus="Không áp dụng: "..tostring(message) end
            else
                self.status=self.regionStatus or "Chưa có mục tiêu trong FOV"
            end
        else
            self.status="Đang chờ thao tác bắn/mở kính"
        end
    elseif settings.homing then
        self.lastAmmo=nil;self.lastFireTime=nil;self.firing=nil
        self.recoilStatus="Không áp dụng cho Theo dõi đạn"
        self.status="Đã tắt"
        self.renderer:circle(self.projection.centerX,self.projection.centerY,settings.aim_radius,self.homingCircleColor)
        self:homing(snapshot,records,settings)
    else
        self.lastAmmo=nil;self.lastFireTime=nil;self.firing=nil
        self.regionTarget=nil;self.regionStatus="Đã tắt"
        self.status="Đã tắt";self.homingStatus="Đã tắt"
    end
end
return Aim

end

-- ===== MODULE: nvhmod.features.camera =====
loaders["nvhmod.features.camera"]=function(require)
local _ENV=environment
-- CameraMode is a Blackboard object in DFVN; FPS also works without a pawn.
local Camera={};Camera.__index=Camera
function Camera.new(engine)return setmetatable({engine=engine,status="Sẵn sàng",elapsed=1,hands={},hiddenSmokes={},smokeElapsed=.6,clock=0},Camera)end
function Camera:system()return self.engine:resolve("KismetSystemLibrary")end
function Camera:fpsCap()
    local value=self.engine:staticValue(self:system(),"GetConsoleVariableFloatValue","t.maxFPS")
    if type(value)~="number"then value=self.engine:staticValue(self:system(),"GetConsoleVariableFloatValue","t.MaxFPS")end
    return tonumber(value)
end
function Camera:fpsLevelFor(fps)
    local enum=self.engine:resolve("EPerfGearQualityLevel")
    if not enum then return nil end
    local key
    if fps>=165 then key="EQuality_Custom165"
    elseif fps>=144 then key="EQuality_Custom144"
    elseif fps>=120 then key="EQuality_Custom120"
    elseif fps>=90 then key="EQuality_Custom90"
    elseif fps>=60 then key="EQuality_VeryHigh"
    else key="EQuality_Low" end
    return self.engine:read(enum,key) or self.engine:read(enum,"EQuality_Custom144") or self.engine:read(enum,"EQuality_Custom120")
end
function Camera:applyEngineFps(snapshot,fps)
    local e=self.engine
    -- 1. Nâng mức FPS trong PerfGearPipeline / DisplaySettingLogic để game không tự kéo t.maxFPS về 60.
    local level=self:fpsLevelFor(fps)
    if level~=nil then
        local pipeline=e:read(e.environment,"PerfGearPipelineInst") or e:read(e.environment,"perfGearPipeline")
        if pipeline then
            if self.originalFpsLevel==nil then self.originalFpsLevel=e:methodValue(pipeline,"GetFPSLevel") end
            e:method(pipeline,"SetFPSLevel",level)
        end
        local displayLogic=e:module("DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic")
        if displayLogic and type(e:read(displayLogic,"ProcessFrameQuity"))=="function" then
            e:static(displayLogic,"ProcessFrameQuity",level)
        end
    end
    -- 2. Cập nhật UGameUserSettings:SetFrameRateLimit (dùng khi engine khóa khung hình theo user settings).
    local gusClass=e:resolve("UGameUserSettings") or e:resolve("GameUserSettings")
    local gus=gusClass and e:staticValue(gusClass,"GetGameUserSettings")
    if gus then
        if self.originalUserFps==nil then self.originalUserFps=tonumber(e:methodValue(gus,"GetFrameRateLimit")) end
        e:method(gus,"SetFrameRateLimit",fps)
        local ok=e:method(gus,"ApplyNonResolutionSettings")
        if not ok then e:method(gus,"ApplySettings",false) end
    end
    -- 3. Ghi CVar t.maxFPS / t.MaxFPS (luôn chạy cuối cùng để thắng mức trần 165 của PerfGear khi chọn 180/240).
    return self:command(snapshot,fps)
end
function Camera:command(snapshot,fps)
    local e=self.engine;local context=e:staticValue(e.environment,"GetGameInstance")
    local ok,result=e:static(self:system(),"ExecuteConsoleCommand",context or snapshot.world,"t.maxFPS "..fps,nil)
    if not ok or result==false then ok,result=e:static(self:system(),"ExecuteConsoleCommand",snapshot.world,"t.MaxFPS "..fps,snapshot.controller)end
    return ok and result~=false
end
function Camera:modeObject(actor)
    local e=self.engine
    local object=e:read(e:read(actor,"Blackboard"),"CameraMode")or e:read(actor,"GPCameraMode")
    if type(object)=="table"or type(object)=="userdata"then return object end
    return actor
end
function Camera:readMode(object)
    local e=self.engine;local fpp=e:methodValue(object,"GetbUnderFPPMode",true)
    if type(fpp)~="boolean"then fpp=e:read(object,"bUnderFPPMode")end
    local modes=e:resolve("EGPCharacterCameraModeType")
    if type(fpp)=="boolean"then return e:read(modes,fpp and "ECameraMode_FPP"or "ECameraMode_TPP")or(fpp and 1 or 2)end
    return e:methodValue(object,"GetGPCameraMode")
end
function Camera:setMode(object,mode)
    local reason=self.engine:read(self.engine:resolve("EGPCharacterCameraModeReason"),"ECameraModeReason_UserXppChange")or 8
    local ok,result=self.engine:method(object,"SetGPCameraMode",reason,mode,false,0.0)
    return ok and result~=false
end
function Camera:restoreView()
    local e=self.engine;local good=true
    if self.camera and self.originalFov then
        local ok,result=true,nil
        if e:isValid(self.camera)then
            if self.originalLocked and self.originalLocked>0 then ok,result=e:method(self.camera,"SetFOV",self.originalLocked)
            elseif self.usedLock then ok,result=e:method(self.camera,"UnlockFOV")
            else ok,result=e:method(self.camera,"SetFOV",self.originalFov)end
        end
        if ok and result~=false then self.camera,self.originalFov,self.originalLocked,self.usedLock,self.fov=nil,nil,nil,nil,nil
        else good=false end
    end
    if self.modeOwner and self.originalMode~=nil then
        local restored=not e:isValid(self.modeOwner)or self:readMode(self.modeOwner)==self.originalMode or self:setMode(self.modeOwner,self.originalMode)
        if restored then self.modeOwner,self.originalMode,self.thirdPerson=nil,nil,nil else good=false end
    end
    if not good then self.status="Chưa khôi phục được camera; giữ giá trị gốc để thử lại"end
    return good
end
local function isSmokeKeyword(low)
    return low:find("smoke",1,true) or low:find("yanwu",1,true) or low:find("fog",1,true)
        or low:find("gas",1,true) or low:find("smog",1,true) or low:find("mist",1,true)
end
function Camera:restoreSmoke()
    local e=self.engine
    for obj,info in pairs(self.hiddenSmokes or {})do
        if e:isValid(obj)then
            if info.kind=="actor"then
                e:method(obj,"SetActorHiddenInGame",false)
                if info.scale then e:method(obj,"SetActorScale3D",info.scale) end
                local root=e:methodValue(obj,"K2_GetRootComponent") or e:read(obj,"RootComponent")
                if e:isValid(root) then
                    e:method(root,"SetHiddenInGame",false,true)
                    e:method(root,"SetVisibility",true,true)
                end
            else
                e:method(obj,"SetHiddenInGame",false,true)
                e:method(obj,"SetVisibility",true,true)
                e:method(obj,"Activate",false)
            end
        end
        self.hiddenSmokes[obj]=nil
    end
    self.smokeChecked=setmetatable({},{__mode="k"})
end
function Camera:hideSmokeActor(actor)
    local e=self.engine
    local origScale=e:methodValue(actor,"GetActorScale3D")
    local hid=e:method(actor,"SetActorHiddenInGame",true)
    e:method(actor,"SetActorScale3D",e:vector(0.001,0.001,0.001))
    local root=e:methodValue(actor,"K2_GetRootComponent") or e:read(actor,"RootComponent")
    if e:isValid(root) then
        e:method(root,"SetHiddenInGame",true,true)
        e:method(root,"SetVisibility",false,true)
        e:method(root,"Deactivate")
    end
    for _,cls in ipairs({"ParticleSystemComponent","NiagaraComponent","StaticMeshComponent"})do
        local comp=e:component(actor,cls)
        if e:isValid(comp) then
            e:method(comp,"SetHiddenInGame",true,true)
            e:method(comp,"SetVisibility",false,true)
            e:method(comp,"DeactivateSystem")
            e:method(comp,"DeactivateImmediate")
            e:method(comp,"Deactivate")
            self.hiddenSmokes[comp]={kind="comp"}
        end
    end
    if hid or e:isValid(root) then
        self.hiddenSmokes[actor]={kind="actor",scale=origScale}
    end
end
function Camera:isSmokeEffectActor(actor)
    local e=self.engine
    local cname=e:name(e:methodValue(actor,"GetName"))
    local clsObj=e:methodValue(actor,"GetClass")
    local clsName=clsObj and e:name(e:methodValue(clsObj,"GetName")) or ""
    local low=(cname.." "..clsName):lower()
    if low:find("pickup",1,true) or low:find("character",1,true) or low:find("pawn",1,true) or low:find("controller",1,true) then
        return false,true
    end
    if isSmokeKeyword(low) then return true,false end
    -- Kiểm tra tên asset bên trong ParticleSystemComponent / NiagaraComponent / StaticMeshComponent
    -- vì nhiều smoke trong UE4 dùng class Emitter/NiagaraActor chung không chứa chữ "smoke" ở tên Actor.
    local pComp=e:component(actor,"ParticleSystemComponent")
    if e:isValid(pComp) then
        local tpl=e:read(pComp,"Template")
        local tname=tpl and e:name(e:methodValue(tpl,"GetName")):lower() or ""
        if tname~="" and isSmokeKeyword(tname) then return true,false end
    end
    local nComp=e:component(actor,"NiagaraComponent")
    if e:isValid(nComp) then
        local asset=e:read(nComp,"Asset")
        local aname=asset and e:name(e:methodValue(asset,"GetName")):lower() or ""
        if aname~="" and isSmokeKeyword(aname) then return true,false end
    end
    return false,false
end
function Camera:updateSmoke(snapshot,settings,delta)
    if not settings.no_smoke then
        if next(self.hiddenSmokes or {})then self:restoreSmoke()end
        return
    end
    self.smokeElapsed=(self.smokeElapsed or 0)+delta
    if self.smokeElapsed<.30 then return end
    self.smokeElapsed=0
    local e=self.engine;local world=snapshot and snapshot.world
    if not world then return end
    if self.smokeWorld~=world then
        self.smokeWorld=world;self.smokeChecked=setmetatable({},{__mode="k"});self.smokeCursor=0
    end
    local actors=e:actors(world,{"Emitter","NiagaraActor","SmokeGrenade","SmokeArea","SmokeActor"},192)
    local seen={}
    for _,a in ipairs(actors or {})do seen[a]=true end
    if e.actorSlice then
        local slice,nextCur=e:actorSlice(world,"Actor",self.smokeCursor or 0,180,150)
        self.smokeCursor=nextCur
        for _,a in ipairs(slice)do if not seen[a]then seen[a]=true;actors[#actors+1]=a end end
    elseif e.recentActors then
        for _,a in ipairs(e:recentActors(world,"Actor",250)or{})do if not seen[a]then seen[a]=true;actors[#actors+1]=a end end
    end
    local checked=self.smokeChecked
    for _,actor in ipairs(actors or {})do
        if not self.hiddenSmokes[actor] and checked[actor]~=false then
            if e:isValid(actor) and actor~=snapshot.character then
                local hidden=e:methodValue(actor,"IsHidden") or e:read(actor,"bHidden")
                if not hidden then
                    local isSmoke,permanentSkip=self:isSmokeEffectActor(actor)
                    if isSmoke then
                        self:hideSmokeActor(actor)
                    elseif permanentSkip then
                        checked[actor]=false
                    end
                end
            else
                checked[actor]=false
            end
        end
    end
end
function Camera:restoreHands()
    local e=self.engine
    for mesh,original in pairs(self.hands)do
        local ok,result=true,nil
        if e:isValid(mesh)then ok,result=e:method(mesh,"SetOwnerNoSee",original)end
        if ok and result~=false then self.hands[mesh]=nil;e:release(mesh)end
    end
end
function Camera:update(snapshot,settings,delta)
    local e=self.engine;self.clock=self.clock+delta;self.elapsed=self.elapsed+delta
    if self.elapsed>=.5 or self.wantedFps~=settings.fps then
        self.elapsed=0;self.wantedFps=settings.fps
        local actual=self:fpsCap();if self.originalFps==nil then self.originalFps=actual end
        if actual and math.abs(actual-settings.fps)<.1 then self.appliedFps=settings.fps;self.status="Giới hạn FPS: "..actual
        else self:applyEngineFps(snapshot,settings.fps);self.actualFps=self:fpsCap()
            if self.actualFps and math.abs(self.actualFps-settings.fps)<.1 then self.appliedFps=settings.fps;self.status="Giới hạn FPS: "..self.actualFps
            else self.appliedFps=nil;self.status="Đang chờ xác nhận giới hạn FPS"end
        end
    end
    if self.world~=snapshot.world or self.character~=snapshot.character then
        if not self:restoreView()then return end
        self:restoreHands();self:restoreSmoke();self.world,self.character=snapshot.world,snapshot.character
    end
    self.snapshot=snapshot
    if not snapshot.character then return end
    local owner=self:modeObject(snapshot.character)
    if self.modeOwner and self.modeOwner~=owner and not self:restoreView()then return end
    if settings.third_person then
        local actual=self:readMode(owner)
        local target=e:read(e:resolve("EGPCharacterCameraModeType"),"ECameraMode_TPP")or 2
        if actual==nil then self.status="Chưa đọc được trạng thái camera"
        else
            if not self.modeOwner then self.modeOwner=owner;self.originalMode=actual end
            if actual~=target and self.clock>=(self.nextModeAt or 0)then
                self:setMode(owner,target);self.nextModeAt=self.clock+.5;actual=self:readMode(owner)
            end
            self.thirdPerson=actual==target;self.status=self.thirdPerson and "Góc nhìn thứ ba đã xác nhận"or "Đang chờ camera đổi góc nhìn"
        end
    elseif self.modeOwner or self.camera then self:restoreView()end
    local camera=e:read(snapshot.controller,"PlayerCameraManager")
    if settings.third_person and self.thirdPerson and camera then
        if self.camera~=camera then
            self.camera=camera;self.originalFov=tonumber(e:methodValue(camera,"GetFOVAngle"));self.originalLocked=tonumber(e:methodValue(camera,"GetLockedFOV"))
        end
        local actual=tonumber(e:methodValue(camera,"GetFOVAngle"))
        if actual and self.originalFov and math.abs(actual-settings.fov)>.15 and self.clock>=(self.nextFovAt or 0)then
            local ok,result=e:method(camera,"SetFOV",settings.fov)
            if not ok or result==false then e:method(snapshot.controller,"FOV",settings.fov)end
            self.usedLock=type(e:read(camera,"UnlockFOV"))=="function";self.nextFovAt=self.clock+.25
        end
        self.fov=tonumber(e:methodValue(camera,"GetFOVAngle"))
    end
    if settings.hand_mode and snapshot.weapon then
        local mesh=e:methodValue(snapshot.weapon,"GetWeaponMesh")or e:read(snapshot.weapon,"Mesh")
        local original=e:read(mesh,"bOwnerNoSee")
        if type(original)=="boolean"and self.hands[mesh]==nil then local ok=e:method(mesh,"SetOwnerNoSee",false);if ok then self.engine:retain(mesh);self.hands[mesh]=original end end
    elseif next(self.hands)then self:restoreHands()end
    self:updateSmoke(snapshot,settings,delta)
end
function Camera:stop()
    if self.originalFpsLevel~=nil then
        local pipeline=self.engine:read(self.engine.environment,"PerfGearPipelineInst") or self.engine:read(self.engine.environment,"perfGearPipeline")
        if pipeline then self.engine:method(pipeline,"SetFPSLevel",self.originalFpsLevel) end
    end
    if self.originalUserFps~=nil then
        local gusClass=self.engine:resolve("UGameUserSettings") or self.engine:resolve("GameUserSettings")
        local gus=gusClass and self.engine:staticValue(gusClass,"GetGameUserSettings")
        if gus then self.engine:method(gus,"SetFrameRateLimit",self.originalUserFps);self.engine:method(gus,"ApplyNonResolutionSettings") end
    end
    if self.snapshot and self.originalFps then self:command(self.snapshot,self.originalFps)end
    self:restoreView();self:restoreHands();self:restoreSmoke();self.appliedFps=nil
end
return Camera

end

-- ===== MODULE: nvhmod.features.characters =====
loaders["nvhmod.features.characters"]=function(require)
local _ENV=environment
local Characters={}
Characters.__index=Characters
local COLORS={{1,.05,.1},{.08,1,.28},{.1,.5,1},{1,.8,.05},{.85,.1,1},{.1,1,1}}
local MATERIAL_BASE="/Engine/EngineDebugMaterials/VolumeTranslucenceMaterial.VolumeTranslucenceMaterial"
local MATERIAL_XRAY="/Engine/EngineMaterials/Widget3DPassThrough_Translucent.Widget3DPassThrough_Translucent"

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
    if xray then
        local passThrough=self:ensureMaterial(MATERIAL_XRAY)
        if passThrough and passThrough~=base then
            return passThrough,"Widget3DPassThrough"
        end
    end
    if base then return base,"VolumeTranslucence" end
    return nil,nil
end

function Characters:restoreMeshXray(mesh,record)
    if not self.engine:isValid(mesh) then return end
    if record.customDepthChanged then
        self.engine:method(mesh,"SetRenderCustomDepth",record.origCustomDepth==true)
        if type(record.origStencil)=="number" then
            self.engine:method(mesh,"SetCustomDepthStencilValue",record.origStencil)
        end
        record.customDepthChanged=nil
    end
    if record.boundsChanged then
        local origBounds=type(record.origBounds)=="number" and record.origBounds or 1
        local ok=self.engine:method(mesh,"SetBoundsScale",origBounds)
        if not ok then self.engine:write(mesh,"BoundsScale",origBounds) end
        record.boundsChanged=nil
    end
    if record.dirtyXray then
        self.engine:method(mesh,"MarkRenderStateDirty")
        record.dirtyXray=nil
    end
end

function Characters:restoreMesh(mesh,record)
    if self.engine:isValid(mesh)then
        self:restoreMeshXray(mesh,record)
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
    for _,instance in pairs(record.instances)do self.engine:release(instance)end
    record.instances={}
    for index in pairs(record.originals)do
        local instance=self.engine:methodValue(mesh,"CreateDynamicMaterialInstance",index,material)
        if not instance then instance=self.engine:methodValue(mesh,"CreateDynamicMaterialInstance",index,material,"None")end
        if not instance then instance=self.engine:staticValue(self.engine:resolve("KismetMaterialLibrary"),"CreateDynamicMaterialInstance",self.world,material) end
        if instance then
            self.engine:retain(instance);record.instances[index]=instance
            self.engine:method(mesh,"SetMaterial",index,instance)
        end
    end
    record.material=material;record.signature=nil
end

function Characters:applyXrayFlags(mesh,record,material,xray,visible)
    local flags={}
    -- 1. Đặt bDisableDepthTest trên vật liệu gốc trước khi đánh dấu dirty render state.
    if material and type(self.engine:read(material,"bDisableDepthTest"))=="boolean" then
        self.patches:set("xray",material,"bDisableDepthTest",xray==true)
        flags[#flags+1]="depth"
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
            if settings.highlight and record.mesh then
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
    if settings.highlight and (self.resources.loaded[MATERIAL_BASE] or self.resources.loaded[MATERIAL_XRAY]) then
        if settings.chams_wall_check then
            self.status=coloredCount>0 and ("Đã tô màu (lộ: "..exposedCount.." | nấp: "..coveredCount..")") or "Chưa tạo được vật liệu động"
        else
            self.status=coloredCount>0 and "Đã cập nhật màu nhân vật" or "Chưa tạo được vật liệu động"
        end
    elseif not settings.highlight and not settings.scale then
        self.status=(next(self.meshes)or next(self.scales))and "Đang chờ khôi phục giá trị gốc"or "Đã tắt"
    end
end
function Characters:stop() self:restoreMaterials();self:restoreScales() end
return Characters

end

-- ===== MODULE: nvhmod.features.esp =====
loaders["nvhmod.features.esp"]=function(require)
local _ENV=environment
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

end

-- ===== MODULE: nvhmod.features.items =====
loaders["nvhmod.features.items"]=function(require)
local _ENV=environment
local Math=require("nvhmod.engine.math3d")
local Items={}
Items.__index=Items
local QUALITY={"white","green","blue","purple","gold","red"}
local COLORS={{.95,.96,.98},{.18,.96,.36},{.20,.66,1},{.78,.32,1},{1,.80,.14},{1,.16,.20}}
function Items.new(engine,entities,projection,renderer,catalog)
    local qualityColors={}
    for i,rgb in ipairs(COLORS)do qualityColors[i]=engine:color(rgb[1],rgb[2],rgb[3],1) end
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,catalog=catalog,
        actors={},corpseActors={},elapsed=2.5,clock=0,cache=setmetatable({}, {__mode="k"}),
        qualityColors=qualityColors,corpseColor=engine:color(1,.62,.14,1),
        status="Đã tắt",visible={}},Items)
end
function Items:scan(snapshot,settings)
    local classes={}
    if settings.loot then
        if settings.loot_full_map then classes[#classes+1]="PickupBase" end
        classes[#classes+1]="InventoryPickup"
    end
    if settings.corpse or settings.loot then
        classes[#classes+1]="InventoryPickup_DeadBody"
        classes[#classes+1]="InventoryPickup_OpenBox"
    end
    local actors,supported=self.engine:actors(snapshot.world,classes,512)
    local seen={};for _,actor in ipairs(actors) do seen[actor]=true end
    local server=self.engine:read(self.engine.environment,"Server")
    local looting=self.engine:read(server,"LootingServer") or self.engine:read(server,"Looting")
    for _,mapKey in ipairs({"_nearbyPickupMapping","_nearbyDeadBodyMapping","_deadBodyMapping"})do
        local nearby=self.engine:read(looting,mapKey)
        if type(nearby)=="table" then
            for _,actor in pairs(nearby) do
                if #actors>=512 then break end
                if not seen[actor] and self.engine:isValid(actor) then actors[#actors+1]=actor;seen[actor]=true end
            end
        end
    end
    -- Tái sử dụng danh sách nhân vật đã chết từ Entities (0 lần GetAllActorsOfClass thừa).
    self.corpseActors=settings.corpse and (self.entities.deadActors or {}) or {}
    self.actors=actors
    self.itemTable=self.engine:gameTable("GameItem");self.priceTable=self.engine:gameTable("ItemPriceTable")
    self.status=(supported or #actors>0 or #self.corpseActors>0) and ("Đã quét "..(#actors+#self.corpseActors).." vật thể") or "API vật phẩm chưa khả dụng"
end
function Items:describe(actor,info)
    local e=self.engine
    info=info or e:methodValue(actor,"GetPickupItemInfo")or e:read(actor,"PickupItemInfo")
    local id=e:id(e:read(info,"ItemId"))or e:id(e:read(info,"ItemID"))or e:id(e:read(actor,"InventoryIdName"))
    local helper=e:module("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
    local row=id and(e:staticValue(helper,"GetItemConfigById",id)or e:read(self.itemTable,tostring(id))or e:read(self.itemTable,id))
    local name=id and self.catalog:itemName(id)or ""
    if name==""then name=e:text(e:read(row,"Name")or e:read(info,"Name"))end
    local price=tonumber(e:read(info,"Price")or e:read(info,"Value"))
    -- Ưu tiên đọc độ hiếm chuẩn (1..6) qua catalog/ItemConfigTool; không để info.Quality=0 chặn bước tra bảng!
    local quality=id and self.catalog:itemQuality(id) or nil
    if not quality or quality<=0 then
        for _,cand in ipairs({e:read(row,"Quality"),e:read(info,"Quality"),e:read(info,"Rare"),id and e:staticValue(helper,"GetItemQuality",id) or nil})do
            local q=tonumber(cand)
            if q and q>=1 and q<=6 then quality=math.floor(q+.5);break end
        end
    end
    local server=e:read(e.environment,"Server");local looting=e:read(server,"LootingServer")
    local gid=e:read(info,"ItemGid")or e:read(actor,"InventoryGID")
    local item=gid and(e:methodValue(looting,"GetItemDataByGid",gid)or e:read(e:read(looting,"_slotItemMap"),gid))
    if item and (not id or e:id(e:read(item,"id"))==id)then
        price=tonumber(e:methodValue(item,"GetSingleSellPrice"))or price
        if not quality or quality<=0 then
            local iq=tonumber(e:read(item,"quality") or e:read(item,"Quality") or e:methodValue(item,"GetQuality"))
            if iq and iq>=1 and iq<=6 then quality=math.floor(iq+.5) end
        end
    end
    if not price and id then
        price=tonumber(e:methodValue(e:read(server,"ShopServer"),"GetShopDynamicGuidePrice",id))
            or tonumber(e:rowField(self.itemTable,id,"InitialGuidePrice"))
            or tonumber(e:rowField(self.priceTable,id,"Price"))
            or tonumber(e:staticValue(helper,"GetItemValueById",id))
    end
    local class=e:name(e:methodValue(actor,"GetName")):lower()
    local isCorpse=class:find("deadbody",1,true)~=nil or class:find("deathbox",1,true)~=nil or class:find("deadbox",1,true)~=nil or class:find("openbox",1,true)~=nil
    local boxState,boxOwner,boxRank=nil,nil,nil
    if isCorpse then
        local rawState=e:read(actor,"BoxState") or e:read(actor,"OpenState") or e:methodValue(actor,"GetBoxState")
        local opened=e:read(actor,"bIsOpened") or e:read(actor,"bOpened") or e:methodValue(actor,"IsOpened")
        if type(opened)=="boolean" then boxState=opened and "ĐÃ MỞ" or "CHƯA MỞ"
        elseif type(rawState)=="number" then boxState=(rawState>0) and "ĐÃ MỞ" or "CHƯA MỞ"
        elseif type(rawState)=="string" and rawState~="" then
            local low=rawState:lower()
            boxState=(low:find("open",1,true) or low:find("loot",1,true)) and "ĐÃ MỞ" or "CHƯA MỞ"
        end
        local ps=e:read(actor,"PlayerState") or e:methodValue(actor,"GetPlayerState")
        boxOwner=e:text(e:methodValue(ps,"GetPlayerName") or e:read(ps,"PlayerName") or e:read(actor,"OwnerName"))
        if boxOwner=="" then boxOwner=nil end
        local rawRank=tonumber(e:read(actor,"Rank") or e:read(actor,"BoxRank") or e:read(actor,"MaxQuality") or e:read(info,"Quality") or e:read(actor,"Quality"))
        if rawRank and rawRank>=1 and rawRank<=6 then boxRank=math.floor(rawRank+.5);quality=boxRank end
        price=tonumber(e:read(actor,"TotalValue") or e:read(actor,"BoxValue") or e:read(actor,"Worth") or e:methodValue(actor,"GetTotalValue")) or price
    end
    return{id=id,name=name,price=price,quality=quality,corpse=isCorpse,boxState=boxState,boxOwner=boxOwner,boxRank=boxRank}
end
function Items:describeActor(actor)
    local first=self:describe(actor)
    local result={first}
    -- Không giải mã 24 sub-item bên trong hòm xác mỗi lần quét (tránh khựng khi đứng gần / mở balo địch).
    if first.corpse then return result end
    local output={}
    local subs=self.engine:methodValue(actor,"GetSubPickups",output)or output
    for _,info in ipairs(self.engine:arrayValues(subs,16))do
        local item=self:describe(actor,info);if item.id then result[#result+1]=item end
    end
    return result
end
function Items:update(snapshot,settings,delta)
    self.clock=self.clock+delta;self.metadataUpdates=0
    self.visible={}
    if not settings.loot and not settings.corpse then self.status="Đã tắt";return end
    if self.world~=snapshot.world then self.world=snapshot.world;self.actors={};self.corpseActors={};self.elapsed=2.5;self.cache=setmetatable({}, {__mode="k"});self.cursor=1 end
    self.elapsed=self.elapsed+delta
    if self.elapsed>=2.5 then self.elapsed=0;self:scan(snapshot,settings) end
    local origin=self.entities:position(snapshot.character)
    if not origin then return end
    local total=#self.actors;local inspected=0;local refreshes=0
    while total>0 and inspected<total and self.metadataUpdates<8 do
        local index=((self.cursor or 1)-1)%total+1;local actor=self.actors[index]
        self.cursor=index%total+1;inspected=inspected+1
        local record=self.cache[actor]
        if self.engine:isValid(actor)then
            if not record then
                self.cache[actor]={time=self.clock,items=self:describeActor(actor),position=self.entities:position(actor)}
                self.metadataUpdates=self.metadataUpdates+1
            elseif refreshes<2 and self.clock-record.time>=6 then
                self.cache[actor]={time=self.clock,items=self:describeActor(actor),position=self.entities:position(actor)}
                self.metadataUpdates=self.metadataUpdates+1;refreshes=refreshes+1
            end
        end
    end
    local unknownPrices=0
    local drawnCorpses={}
    for _,actor in ipairs(self.actors) do
        if self.engine:isValid(actor) then
            local cached=self.cache[actor]
            local position=cached and cached.position
            if position then
                local distance=Math.distance(origin,position)/100
                for _,item in ipairs(cached.items)do
                    local maxDist=item.corpse and math.max(settings.loot_range,settings.draw_range or 300) or settings.loot_range
                    if distance<=maxDist then
                        if not item.price and not item.corpse then unknownPrices=unknownPrices+1 end
                        local rawQ=item.quality and math.tointeger(item.quality) or nil
                        local quality=rawQ and math.max(1,math.min(6,rawQ==0 and 1 or rawQ)) or 1
                        local allowed=item.corpse and settings.corpse or (not item.corpse and settings.loot and
                            (item.id~=nil or item.name~="") and
                            settings["loot_"..QUALITY[quality]]==true and
                            ((item.price~=nil and item.price>=settings.loot_min_value) or settings.loot_min_value<=0))
                        if allowed then
                            local screen=self.projection.worldFast and self.projection:worldFast(position.X,position.Y,position.Z) or self.projection:world(self.engine:vector(position.X,position.Y,position.Z))
                            if screen then
                                local name
                                if item.corpse then
                                    name="HỘP XÁC"
                                    if item.boxState then name=name.." ["..item.boxState.."]" end
                                    if item.boxOwner then name=name.." "..item.boxOwner end
                                else
                                    name=item.name~="" and item.name or ("VP "..tostring(item.id or "?"))
                                end
                                if utf8 and utf8.len and utf8.offset then
                                    local len=utf8.len(name)
                                    if len and len>24 then local stop=utf8.offset(name,24);if stop and stop>1 then name=name:sub(1,stop-1).."…" end end
                                elseif #name>24 then name=name:sub(1,23).."…" end
                                local priceTag=""
                                if item.price and item.price>0 then
                                    if item.price>=1000000 then priceTag=string.format(" • %.1fM",item.price/1000000)
                                    elseif item.price>=1000 then priceTag=string.format(" • %.0fk",item.price/1000)
                                    else priceTag=" • "..tostring(item.price) end
                                end
                                local text=string.format("%s • %.0fm%s",name,distance,priceTag)
                                local color=(item.corpse and not item.boxRank) and self.corpseColor or self.qualityColors[quality]
                                self.renderer:label(text,screen.x,screen.y,color,settings.font_size,420,1)
                                self.visible[#self.visible+1]={name=name,id=item.id,price=item.price,distance=distance,quality=quality,corpse=item.corpse,boxState=item.boxState,boxRank=item.boxRank}
                                if item.corpse then drawnCorpses[#drawnCorpses+1]=position end
                                if #self.visible>=32 then break end
                            end
                        end
                    end
                end
            end
        end
        if #self.visible>=32 then break end
    end
    -- Vẽ thêm xác nhân vật đã chết (nếu chưa trùng vị trí Hộp xác đã vẽ)
    if settings.corpse and #self.visible<32 then
        local corpseMax=math.max(settings.loot_range,settings.draw_range or 300)
        for _,actor in ipairs(self.corpseActors or {}) do
            if #self.visible>=32 then break end
            if self.engine:isValid(actor) then
                local position=self.entities:position(actor)
                if position then
                    local distance=Math.distance(origin,position)/100
                    if distance<=corpseMax then
                        local dup=false
                        for _,p in ipairs(drawnCorpses)do
                            if Math.distance(p,position)<160 then dup=true;break end
                        end
                        if not dup then
                            local screen=self.projection.worldFast and self.projection:worldFast(position.X,position.Y,position.Z+18) or self.projection:world(self.engine:vector(position.X,position.Y,position.Z+18))
                            if screen then
                                local text=string.format("HỘP XÁC • %.0fm",distance)
                                self.renderer:label(text,screen.x,screen.y,self.corpseColor,settings.font_size,420,1)
                                self.visible[#self.visible+1]={name="HỘP XÁC",distance=distance,corpse=true}
                                drawnCorpses[#drawnCorpses+1]=position
                            end
                        end
                    end
                end
            end
        end
    end
    self.status="Đã vẽ "..#self.visible.." vật phẩm"..(unknownPrices>0 and ("; chưa đọc được giá "..unknownPrices.." vật thể") or "")
end
return Items

end

-- ===== MODULE: nvhmod.features.skins =====
loaders["nvhmod.features.skins"]=function(require)
local _ENV=environment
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

end

-- ===== MODULE: nvhmod.features.weapons =====
loaders["nvhmod.features.weapons"]=function(require)
local _ENV=environment
-- Không giật, gom đạn, chống rung: áp dụng đồng thời lên vũ khí local, component chức năng, GAS attributes và bảng dữ liệu.
local Weapons={}
Weapons.__index=Weapons
local GROUPS={
    no_recoil={paths={"WeaponBase/WeaponRecoilTable","weaponBase/weaponrecoiltable","/Game/DataTables/WeaponBase/WeaponRecoilTable"},fields={
        FireRecoilVerticalScale=0,FireRecoilHorizontalScale=0,RecoilScale=0,
        RecoilPitch=0,RecoilYaw=0,VerticalRecoil=0,HorizontalRecoil=0,
        VerticalRecoilSpeed=0,HorizontalRecoilSpeed=0,VerticalRecoilSpeedForZoomIn=0,HorizontalRecoilSpeedForZoomIn=0,
        RecoilShakePitch=0,RecoilShakeYaw=0,bEnableRecoil=false,
        CameraRecoilScale=0,GunRecoilScale=0,RecoilUp=0,RecoilSide=0}},
    no_spread={paths={"WeaponBase/WeaponSpreadTable","weaponBase/weaponspreadtable","/Game/DataTables/WeaponBase/WeaponSpreadTable"},fields={
        Spread=0,SpreadMax=0,SpreadMaxFinal=0,ExtraSpread=0,
        FireSpreadFactor=0,LuaDisplaySpreadFactor=0,LuaDisplaySpreadUIFactor=0,
        BaseSpread=0,AimSpread=0,HipSpread=0,MoveSpread=0,JumpSpread=0}},
    anti_shake={paths={"WeaponBase/WeaponRecoilTable","weaponBase/weaponrecoiltable","/Game/DataTables/WeaponBase/WeaponRecoilTable"},fields={
        EnableSpringGunKick=false,RecoilShakePitch=0,RecoilShakeYaw=0,
        SideAimingRecoilShakeFactor=0,SpringGunKick=0,CameraShakeScale=0,
        GunSwayScale=0,SwayScale=0,BreathSwayScale=0,bEnableCameraShake=false}},
}
function Weapons.new(engine,patches)
    return setmetatable({engine=engine,patches=patches,states={},retryAt={},clock=0,status="Đã tắt",direct={}},Weapons)
end
function Weapons:zeroStruct(scope,object)
    local changed=0
    for _,axis in ipairs({"X","Y","Z","W","Min","Max"})do
        if type(self.engine:read(object,axis))=="number"then
            if self.patches:set(scope,object,axis,0)then changed=changed+1 end
        end
    end
    return changed
end
local RECOIL_CHANNEL={
    RecoilShakePitch=true,RecoilShakeYaw=true,RecoilShakePitchWithCurve=true,RecoilShakeYawWithCurve=true,
    SideAimingRecoilShakeFactor=true,SpringGunKick=true,
    HorizontalRecoilSpeed=true,VerticalRecoilSpeed=true,
    HorizontalRecoilSpeedForZoomIn=true,VerticalRecoilSpeedForZoomIn=true,
    FireRecoilVerticalScale=true,FireRecoilHorizontalScale=true,RecoilScale=true,
    RecoilPitch=true,RecoilYaw=true,VerticalRecoil=true,HorizontalRecoil=true,
    CameraRecoilScale=true,GunRecoilScale=true,RecoilUp=true,RecoilSide=true,
    WeaponDataSpringGunKick=true,WeaponRecoilShake=true,WeaponRecoilShakeElementConfig=true,
    WeaponRecoilShakeManualCurveConfigs=true,WeaponRecoilShakeWithCurve=true,
}
local SPREAD_CHANNEL={
    Spread=true,SpreadMax=true,SpreadMaxFinal=true,ExtraSpread=true,FireSpreadFactor=true,
    LuaDisplaySpreadFactor=true,LuaDisplaySpreadUIFactor=true,
    BaseSpread=true,AimSpread=true,HipSpread=true,MoveSpread=true,JumpSpread=true,
}
local USERDATA_KEYS={
    "EnableSpringGunKick","bEnableRecoil","bEnableCameraShake",
    "RecoilShakePitch","RecoilShakeYaw","RecoilShakePitchWithCurve","RecoilShakeYawWithCurve",
    "SideAimingRecoilShakeFactor","SpringGunKick",
    "WeaponDataSpringGunKick","WeaponRecoilShake","WeaponRecoilShakeElementConfig",
    "WeaponRecoilShakeManualCurveConfigs","WeaponRecoilShakeWithCurve",
    "HorizontalRecoilSpeed","VerticalRecoilSpeed","HorizontalRecoilSpeedForZoomIn","VerticalRecoilSpeedForZoomIn",
    "FireRecoilVerticalScale","FireRecoilHorizontalScale","RecoilScale","CameraShakeScale",
    "Spread","SpreadMax","SpreadMaxFinal","ExtraSpread","FireSpreadFactor","FireSpreadItems",
    "X","Y","Z","W","Min","Max",
}
function Weapons:extendObject(obj,parent,key)
    if type(obj)~="userdata" then return obj end
    local ext=self.engine:methodValue(obj,"TableExtend")
    if type(ext)=="table" then
        if type(parent)=="table" and key~=nil then
            pcall(function() parent[key]=ext end)
        end
        return ext
    end
    return obj
end
function Weapons:applyTable(scope,specification)
    local data
    for _,path in ipairs(specification.paths or {})do
        data=self.engine:gameTable(path)
        if type(data)=="table" or type(data)=="userdata" then break end
    end
    data=self:extendObject(data)
    if type(data)~="table" then return 0,"Chưa đọc được bảng vũ khí" end
    local channelMap=(scope=="no_spread") and SPREAD_CHANNEL or RECOIL_CHANNEL
    local updated=0
    local seen={}
    local budget=6000
    local function walk(obj,depth,inChannel)
        if budget<=0 or depth>8 or obj==nil or seen[obj] then return end
        local t=type(obj)
        if t~="table" and t~="userdata" then return end
        seen[obj]=true
        if t=="table" then
            local ok,iter,st,k=pcall(pairs,obj)
            if not ok then return end
            for key,val in iter,st,k do
                budget=budget-1
                if budget<=0 then return end
                local targetVal
                if (scope=="no_recoil" or scope=="anti_shake") and (key=="EnableSpringGunKick" or key=="bEnableRecoil" or key=="bEnableCameraShake") and type(val)=="boolean" then
                    targetVal=false
                elseif channelMap[key] and type(val)=="number" then
                    targetVal=0
                elseif inChannel and (key=="X" or key=="Y" or key=="Z" or key=="W" or key=="Min" or key=="Max") and type(val)=="number" then
                    targetVal=0
                end
                if targetVal~=nil then
                    if self.patches:set(scope,obj,key,targetVal) then updated=updated+1 end
                elseif type(val)=="table" or type(val)=="userdata" then
                    local child=self:extendObject(val,obj,key)
                    walk(child,depth+1,inChannel or channelMap[key]==true)
                end
            end
        else
            for _,key in ipairs(USERDATA_KEYS) do
                budget=budget-1
                if budget<=0 then return end
                local val=self.engine:read(obj,key)
                if val~=nil then
                    local targetVal
                    if (scope=="no_recoil" or scope=="anti_shake") and (key=="EnableSpringGunKick" or key=="bEnableRecoil" or key=="bEnableCameraShake") and type(val)=="boolean" then
                        targetVal=false
                    elseif channelMap[key] and type(val)=="number" then
                        targetVal=0
                    elseif inChannel and (key=="X" or key=="Y" or key=="Z" or key=="W" or key=="Min" or key=="Max") and type(val)=="number" then
                        targetVal=0
                    end
                    if targetVal~=nil then
                        if self.patches:set(scope,obj,key,targetVal) then updated=updated+1 end
                    elseif type(val)=="table" or type(val)=="userdata" then
                        local child=self:extendObject(val)
                        walk(child,depth+1,inChannel or channelMap[key]==true)
                    end
                end
            end
        end
    end
    walk(data,0,false)
    return updated
end
function Weapons:restoreDirect()
    local pending={}
    for object,values in pairs(self.direct)do
        local failed=false
        if self.engine:isValid(object)then
            for _,entry in ipairs(values)do
                local ok,result
                if entry.setter then ok,result=self.engine:method(object,entry.setter,entry.value)
                else
                    local value=self.engine:read(object,entry.field)
                    ok=value and self.engine:write(value,"BaseValue",entry.base)
                    if ok then ok=self.engine:write(value,"CurrentValue",entry.current)end
                    if ok then ok=self.engine:write(object,entry.field,value)end
                end
                if not ok or result==false then failed=true end
            end
        end
        if failed then pending[object]=values else self.engine:release(object)end
    end
    self.direct=pending
end
function Weapons:applyLocal(scope,specification)
    local seen,count,nodes={},0,0
    local function visit(object,depth)
        if not object or seen[object]or depth>4 or nodes>=96 then return end
        if type(object)~="table"and type(object)~="userdata"then return end
        seen[object]=true;nodes=nodes+1
        for field,value in pairs(specification.fields)do
            local orig=self.engine:read(object,field)
            if type(orig)==type(value)then
                if self.patches:set(scope,object,field,value)then count=count+1 end
            elseif value==0 and (type(orig)=="table"or type(orig)=="userdata")then
                count=count+self:zeroStruct(scope,orig)
            end
        end
        for _,field in ipairs({"WeaponData","WeaponRecoil","WeaponSpread","WeaponDataSpringGunKick",
            "WeaponRecoilShake","WeaponRecoilShakeElementConfig","WeaponRecoilShakeWithCurve",
            "CurWaistDataRecoil","CurAimDataRecoil","RecoilModifierConfig",
            "RecoilModifierConfigForAiming","WeaponCameraShake","RecoilConfig","SpreadConfig","RecoilBase"})do
            visit(self.engine:read(object,field),depth+1)
        end
    end
    visit(self.nativeWeapon,0)
    visit(self.proxy,0)
    visit(self.dataCore,0)
    visit(self.dataFiring,0)
    visit(self.recoilComp,0)
    visit(self.fireShakeComp,0)
    visit(self.gunKickComp,0)
    visit(self.spread,0)
    visit(self.cameraComp,0)
    return count
end
function Weapons:nativeContext(snapshot)
    if self.nativeWeapon==snapshot.weapon and self.nativeActor==snapshot.character and self.clock<(self.nativeAt or 0)then return end
    self.nativeWeapon=snapshot.weapon;self.nativeActor=snapshot.character;self.nativeAt=self.clock+.5
    local e=self.engine;local board=e:read(snapshot.character,"Blackboard")
    local asc=e:read(board,"GPASC")or e:methodValue(snapshot.character,"GetGPASC")
    local center=e:read(board,"AttributesCenter")or e:methodValue(snapshot.character,"GetAttributeCenter")
    local class=e:resolve("GPAttributeSetOther")
    self.attributes=e:methodValue(asc,"FindAttributeSetByClass",class)or e:methodValue(asc,"GP_FindAttributeSetByClass",class)
        or e:methodValue(center,"FindAttributeSetByClass",class)
    self.spread=e:methodValue(snapshot.weapon,"GetWeaponFuncComponentFireSpreadCache")
        or e:component(snapshot.weapon,"WeaponFuncComponentSpread")
    self.proxy=e:component(snapshot.weapon,"WeaponDataComponentProxy")
    self.dataCore=e:methodValue(snapshot.weapon,"GetWeaponDataComponentCoreCache")
        or e:methodValue(snapshot.weapon,"GetGPWeaponDataComponentCoreCache")
        or e:component(snapshot.weapon,"WeaponDataComponentCore")
    self.dataFiring=e:component(snapshot.weapon,"WeaponDataComponentFiring")
        or e:component(snapshot.weapon,"WeaponFuncComponentFiring")
    self.recoilComp=e:component(snapshot.weapon,"WeaponFuncComponentRecoil")
        or e:component(snapshot.weapon,"WeaponDataComponentRecoil")
    self.fireShakeComp=e:methodValue(snapshot.weapon,"GetWeaponFuncComponentFireShakeCache")
        or e:component(snapshot.weapon,"WeaponFuncComponentFireShake")
    self.gunKickComp=e:component(snapshot.weapon,"WeaponFuncComponentGunKick")
    self.cameraComp=e:component(snapshot.weapon,"WeaponFuncComponentCamera")
        or e:component(snapshot.weapon,"WeaponFuncComponentShake")
end
function Weapons:restoreSpread()
    local pending={}
    for component,method in pairs(self.spreadOriginal or{})do
        local ok=true
        if self.engine:isValid(component)and self.engine:read(component,"FireSpreadMethod")==nil then
            ok=self.engine:write(component,"FireSpreadMethod",method)
        end
        if ok then self.engine:release(method)else pending[component]=method end
    end
    self.spreadOriginal=pending
end
function Weapons:enforceDirectRecoil(object)
    if not object or not self.engine:isValid(object) then return 0 end
    local applied=0
    local saved=self.direct[object]
    if not saved then
        saved={}
        for _,axis in ipairs({"Vertical","Horizontal"}) do
            local getter="GetFireRecoil"..axis.."Scale"
            local setter="SetFireRecoil"..axis.."ScaleSimple"
            local value=self.engine:methodValue(object,getter)
            if type(value)=="number" then
                local ok,result=self.engine:method(object,setter,0)
                if ok and result~=false then saved[#saved+1]={setter=setter,value=value};applied=applied+1 end
            end
        end
        for _,field in ipairs({"FireRecoilVerticalScale","FireRecoilHorizontalScale","RecoilShakeScale","CameraShakeScale"})do
            local value=self.engine:read(object,field)
            if type(value)=="table"or type(value)=="userdata"then
                if type(self.engine:read(value,"BaseValue"))=="number"and type(self.engine:read(value,"CurrentValue"))=="number"then
                    local originalBase,originalCurrent=value.BaseValue,value.CurrentValue
                    local ok=self.engine:write(value,"BaseValue",0)
                    if ok then ok=self.engine:write(value,"CurrentValue",0)end
                    if ok then ok=self.engine:write(object,field,value)end
                    if ok then saved[#saved+1]={field=field,base=originalBase,current=originalCurrent};applied=applied+1
                    else
                        self.engine:write(value,"BaseValue",originalBase);self.engine:write(value,"CurrentValue",originalCurrent)
                        self.engine:write(object,field,value)
                    end
                end
            end
        end
        self.engine:retain(object);self.direct[object]=saved
        return applied
    end
    -- Giữ chặt giá trị 0 mỗi frame phòng trường hợp GAS/ADS/bắn tự reset CurrentValue về 1.
    for _,entry in ipairs(saved)do
        if entry.setter then
            local ok,result=self.engine:method(object,entry.setter,0)
            if ok and result~=false then applied=applied+1 end
        elseif entry.field then
            local value=self.engine:read(object,entry.field)
            if value and (self.engine:read(value,"CurrentValue")~=0 or self.engine:read(value,"BaseValue")~=0) then
                self.engine:write(value,"BaseValue",0)
                self.engine:write(value,"CurrentValue",0)
                self.engine:write(object,entry.field,value)
                applied=applied+1
            end
        end
    end
    return applied
end
function Weapons:update(snapshot,settings,delta)
    if self.world~=snapshot.world then self:stop();self.world=snapshot.world end
    self.clock=self.clock+delta
    if self.nativeWeapon and(self.nativeWeapon~=snapshot.weapon or self.nativeActor~=snapshot.character)then
        self:restoreDirect();self:restoreSpread()
        for scope in pairs(GROUPS)do self.patches:restore(scope);self.retryAt[scope]=nil end
    end
    self:nativeContext(snapshot)
    self.spreadOriginal=self.spreadOriginal or{}
    if settings.no_spread and self.spread then
        local method=self.engine:read(self.spread,"FireSpreadMethod")
        if method and not self.spreadOriginal[self.spread]then self.engine:retain(method);self.spreadOriginal[self.spread]=method end
        if self.spreadOriginal[self.spread]then self.engine:write(self.spread,"FireSpreadMethod",nil)end
    elseif next(self.spreadOriginal)then self:restoreSpread()end
    local count=0
    for scope,specification in pairs(GROUPS) do
        if not settings[scope] and self.retryAt[scope] then self.patches:restore(scope);self.states[scope]=nil;self.retryAt[scope]=nil end
        if settings[scope] and (not self.retryAt[scope] or self.clock>=self.retryAt[scope]) then
            -- Áp dụng CẢ local component lẫn DataTable (không bỏ qua DataTable khi local > 0).
            local localChanged=self:applyLocal(scope,specification)
            local tableChanged,message=self:applyTable(scope,specification)
            local totalChanged=localChanged+(tableChanged or 0)
            self.retryAt[scope]=self.clock+1.5
            self.states[scope]=totalChanged>0
            self.status=totalChanged>0 and ("Đã áp dụng "..totalChanged.." thuộc tính vũ khí") or (message or "Chưa có thuộc tính vũ khí phù hợp")
        end
        if settings[scope] then count=count+1 end
    end
    if (settings.no_recoil or settings.anti_shake) and snapshot.weapon then
        local directApplied=0
        for _,target in ipairs({snapshot.weapon,self.attributes,self.recoilComp,self.fireShakeComp,self.gunKickComp,self.dataCore})do
            if target then directApplied=directApplied+self:enforceDirectRecoil(target) end
        end
        if settings.no_recoil and self.recoilComp then self.engine:method(self.recoilComp,"ResetRecoilValues") end
        if settings.anti_shake and self.fireShakeComp then self.engine:method(self.fireShakeComp,"ResetRecoilValues") end
        if directApplied>0 then self.status="Đã áp dụng chống giật/rung vũ khí" end
    elseif next(self.direct) then self:restoreDirect() end
    if count==0 then self.status=(next(self.direct)or next(self.spreadOriginal))and "Đang chờ khôi phục vũ khí"or "Đã tắt"end
end
function Weapons:stop()
    self:restoreDirect();self:restoreSpread()
    self.nativeWeapon=nil;self.nativeActor=nil;self.recoilComp=nil;self.fireShakeComp=nil;self.gunKickComp=nil
    self.dataCore=nil;self.dataFiring=nil;self.cameraComp=nil
    for scope in pairs(GROUPS) do self.patches:restore(scope) end
    self.states={};self.retryAt={}
end
return Weapons

end

-- ===== MODULE: nvhmod.json =====
loaders["nvhmod.json"]=function(require)
local _ENV=environment
-- Bounded JSON parser/encoder; rejects duplicate object keys and executable syntax.
local J={};local null={};J.null=null
function J.decode(source)
 assert(type(source)=='string'and #source<=32768,'JSON_SIZE');local pos=1
 local function skip()local _,last=source:find('^[ \r\n\t]*',pos);pos=(last or pos-1)+1 end
 local function utf(code)
  if code<128 then return string.char(code)elseif code<2048 then return string.char(192|(code>>6),128|(code&63))elseif code<65536 then return string.char(224|(code>>12),128|((code>>6)&63),128|(code&63))end
  return string.char(240|(code>>18),128|((code>>12)&63),128|((code>>6)&63),128|(code&63))
 end
 local function stringValue()
  assert(source:sub(pos,pos)=='"','JSON_STRING');pos=pos+1;local out={}
  while pos<=#source do
   local c=source:sub(pos,pos);pos=pos+1
   if c=='"'then return table.concat(out)end
   if c=='\\'then
    local e=source:sub(pos,pos);pos=pos+1;local map={['"']='"',['\\']='\\',['/']='/',b='\b',f='\f',n='\n',r='\r',t='\t'}
    if e=='u'then
     local h=source:sub(pos,pos+3);assert(h:match('^%x%x%x%x$'),'JSON_UNICODE');local cp=tonumber(h,16);pos=pos+4
     if cp>=0xd800 and cp<=0xdbff then assert(source:sub(pos,pos+1)=='\\u','JSON_SURROGATE');local low=tonumber(source:sub(pos+2,pos+5),16);assert(low and low>=0xdc00 and low<=0xdfff,'JSON_SURROGATE');cp=0x10000+((cp-0xd800)<<10)+(low-0xdc00);pos=pos+6
     else assert(cp<0xdc00 or cp>0xdfff,'JSON_SURROGATE')end
     out[#out+1]=utf(cp)
    else assert(map[e],'JSON_ESCAPE');out[#out+1]=map[e]end
   else assert(c:byte()>=32,'JSON_CONTROL');out[#out+1]=c end
  end;error('JSON_UNCLOSED_STRING')
 end
 local value
 value=function(depth)
  assert(depth<=20,'JSON_DEPTH');skip();local c=source:sub(pos,pos)
  if c=='"'then return stringValue()end
  if c=='{'then
   pos=pos+1;skip();local result={};if source:sub(pos,pos)=='}'then pos=pos+1;return result end
   while true do skip();local key=stringValue();assert(result[key]==nil,'JSON_DUPLICATE_KEY');skip();assert(source:sub(pos,pos)==':','JSON_COLON');pos=pos+1;result[key]=value(depth+1);skip();local nextc=source:sub(pos,pos);pos=pos+1;if nextc=='}'then return result end;assert(nextc==',','JSON_COMMA')end
  elseif c=='['then
   pos=pos+1;skip();local result={};if source:sub(pos,pos)==']'then pos=pos+1;return result end
   while true do result[#result+1]=value(depth+1);skip();local nextc=source:sub(pos,pos);pos=pos+1;if nextc==']'then return result end;assert(nextc==',','JSON_COMMA')end
  end
  for literal,result in pairs({['true']=true,['false']=false,['null']=null})do if source:sub(pos,pos+#literal-1)==literal then pos=pos+#literal;return result end end
  local start=pos;if source:sub(pos,pos)=='-'then pos=pos+1 end
  local digit=source:sub(pos,pos)
  if digit=='0'then pos=pos+1;assert(not source:sub(pos,pos):match('%d'),'JSON_NUMBER')
  else assert(digit:match('[1-9]'),'JSON_VALUE');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  if source:sub(pos,pos)=='.'then pos=pos+1;assert(source:sub(pos,pos):match('%d'),'JSON_NUMBER');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  if source:sub(pos,pos):match('[eE]')then pos=pos+1;if source:sub(pos,pos):match('[+-]')then pos=pos+1 end;assert(source:sub(pos,pos):match('%d'),'JSON_NUMBER');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  local result=tonumber(source:sub(start,pos-1));assert(result and result==result and result~=math.huge and result~=-math.huge,'JSON_NUMBER');return result
 end
 local result=value(0);skip();assert(pos>#source,'JSON_TRAILING');return result
end
local function quote(value)return '"'..value:gsub('[%z\1-\31\\"]',function(c)local simple={['"']='\\"',['\\']='\\\\',['\n']='\\n',['\r']='\\r',['\t']='\\t'};return simple[c]or string.format('\\u%04x',c:byte())end)..'"'end
function J.encode(value)
 local function encode(v,depth)
  assert(depth<20,'JSON_DEPTH');local kind=type(v)
  if v==null or kind=='nil'then return 'null'elseif kind=='boolean'then return v and 'true'or 'false'elseif kind=='number'then assert(v==v and v~=math.huge and v~=-math.huge);return tostring(v)elseif kind=='string'then return quote(v)end
  assert(kind=='table','JSON_TYPE');local out={};local array=#v>0
  if array then for i=1,#v do out[i]=encode(v[i],depth+1)end;return '['..table.concat(out,',')..']'end
  for k,val in pairs(v)do assert(type(k)=='string','JSON_KEY');out[#out+1]=quote(k)..':'..encode(val,depth+1)end;table.sort(out);return '{'..table.concat(out,',')..'}'
 end;return encode(value,0)
end
return J

end

-- ===== MODULE: nvhmod.runtime.config =====
loaders["nvhmod.runtime.config"]=function(require)
local _ENV=environment
local Settings=require("nvhmod.settings")
local JSON=require("nvhmod.json")
local Config={}
Config.__index=Config

function Config.new(engine,root)
    local scope=engine:read(engine.environment,"NVHMOD_CONFIG_SCOPE")
    local filename="NVHMOD_ENGINE_CONFIG.json"
    local kvFilename="NVHMOD_CONFIG.ini"
    if type(scope)=="string" and scope:match("^[A-Za-z0-9]+$") and #scope>=6 then
        filename="NVHMOD_CFG_"..scope..".json"
        kvFilename="NVHMOD_CFG_"..scope..".ini"
    end
    return setmetatable({engine=engine,path=root..filename,kvPath=root..kvFilename,scope=scope,values=Settings.new(),revision=0,
        skins={gun={},knife={},character={}},status="Chưa lưu cấu hình"},Config)
end

local function encodeKeyValue(values)
    local keys={}
    for k in pairs(Settings.defaults) do keys[#keys+1]=k end
    table.sort(keys)
    local lines={"# NVHMOD Config (key=value) — 0/false = tat, 1/true = bat"}
    for _,k in ipairs(keys) do
        local v=values[k]
        if type(v)=="boolean" then lines[#lines+1]=k.."="..(v and "1" or "0")
        elseif type(v)=="number" or type(v)=="string" then lines[#lines+1]=k.."="..tostring(v) end
    end
    return table.concat(lines,"\n").."\n"
end

local function applyKeyValueText(values,text)
    local applied=0
    for line in (text.."\n"):gmatch("([^\r\n]*)\r?\n") do
        local trimmed=line:match("^%s*(.-)%s*$")
        if trimmed~="" and trimmed:sub(1,1)~="#" and trimmed:sub(1,2)~="//" then
            local key,raw=trimmed:match("^([%w_]+)%s*=%s*(.-)%s*$")
            if key and raw and Settings.defaults[key]~=nil then
                local defType=type(Settings.defaults[key])
                local parsed
                if defType=="boolean" then
                    local low=raw:lower()
                    if low=="1" or low=="true" or low=="on" then parsed=true
                    elseif low=="0" or low=="false" or low=="off" then parsed=false end
                elseif defType=="number" then
                    parsed=tonumber(raw)
                elseif defType=="string" then
                    parsed=raw
                end
                if parsed~=nil and Settings.assign(values,key,parsed) then applied=applied+1 end
            end
        end
    end
    return applied
end

function Config:applyPayload(payload)
    if type(payload)~="table" or payload.schema~=1 then return false,"Sai phiên bản cấu hình" end
    local values=Settings.new()
    for key,value in pairs(type(payload.values)=="table" and payload.values or {}) do Settings.assign(values,key,value) end
    -- Chỉ nhận cấu trúc ID đã biết, không nạp code hay dùng load() để đọc cấu hình.
    local skins={gun={},knife={},character={}}
    for category,records in pairs(type(payload.skins)=="table" and payload.skins or {}) do
        if skins[category] and type(records)=="table" then
            for owner,selection in pairs(records) do
                if self.engine:id(owner) and type(selection)=="table" and self.engine:id(selection.id) then
                    skins[category][tostring(self.engine:id(owner))]={id=self.engine:id(selection.id),
                        color=math.max(0,math.tointeger(tonumber(selection.color)) or 0),
                        mystical=math.max(0,math.tointeger(tonumber(selection.mystical)) or 0),
                        seed=math.max(0,math.min(2147483647,math.tointeger(tonumber(selection.seed))or 0)),
                        wear=math.max(0,math.min(1,tonumber(selection.wear) or 0))}
                end
            end
        end
    end
    for key,value in pairs(values) do self.values[key]=value end
    self.skins=skins;self.revision=self.revision+1;return true
end

function Config:save()
    local ioLibrary=self.engine:read(self.engine.environment,"io")
    local open=self.engine:read(ioLibrary,"open")
    if type(open)~="function" then return false,"Không có API lưu file" end
    local data=JSON.encode({schema=1,values=self.values,skins=self.skins})
    local file=open(self.path..".tmp","wb")
    if not file then return false,"Không mở được file cấu hình" end
    local ok,err=pcall(function()assert(file:write(data));file:close()end)
    if not ok then pcall(function()file:close()end);return false,tostring(err) end
    local renamed,result=self.engine:static(self.engine:read(self.engine.environment,"os"),"rename",self.path..".tmp",self.path)
    if not renamed or not result then return false,"Không hoàn tất ghi cấu hình" end
    -- Đồng thời xuất file text thuần key=value tại Saved/LuaDebug/LuaSource/DFM/ để người dùng có thể chỉnh tay.
    pcall(function()
        local kv=open(self.kvPath,"wb")
        if kv then kv:write(encodeKeyValue(self.values));kv:close() end
    end)
    self.revision=self.revision+1;self.status="Đã lưu cấu hình riêng của key";return true,self.status
end

function Config:load()
    local ioLibrary=self.engine:read(self.engine.environment,"io")
    local open=self.engine:read(ioLibrary,"open")
    if type(open)~="function" then return false,"Không có API đọc file" end
    local loadedAny=false
    local file=open(self.path,"rb")
    if file then
        local ok,data=pcall(function()local content=file:read(32769);file:close();return content end)
        if not ok or type(data)~="string" or #data>32768 then return false,"Cấu hình lỗi hoặc quá lớn" end
        local decoded,payload=pcall(JSON.decode,data)
        if not decoded then return false,"Sai phiên bản cấu hình" end
        local applied,err=self:applyPayload(payload)
        if not applied then return false,err end
        loadedAny=true
    end
    local kvFile=open(self.kvPath,"rb")
    if kvFile then
        local ok,kvData=pcall(function()local content=kvFile:read(16385);kvFile:close();return content end)
        if ok and type(kvData)=="string" and #kvData<=16384 then
            if applyKeyValueText(self.values,kvData)>0 then
                self.revision=self.revision+1
                loadedAny=true
            end
        end
    end
    if not loadedAny then return false,"Chưa có cấu hình đã lưu" end
    self.status="Đã tải cấu hình riêng của key";return true,self.status
end
return Config

end

-- ===== MODULE: nvhmod.runtime.defense =====
loaders["nvhmod.runtime.defense"]=function(require)
local _ENV=environment
-- Vô hiệu hoá các kênh báo cáo, telemetry và kiểm tra bảo mật phía client (TSS/ACE/Safe/Report).
local Defense = {}
Defense.__index = Defense

local BLOCKED_PACKETS = {
    report_unrealnet_exception = true,
    report_dh_calc_key_error = true,
    report_client_net_continuous_saturate = true,
    report_player_ip = true,
    report_unrealnet_clientstats = true,
    shutdown_after_error = true,
    CSAceAntiDataTransferNtf = true,
    CSASendAntiDataNtf = true,
    CSASendLightFeatureDataNtf = true,
    CSAqNotifyNtf = true,
}

local BLOCKED_NTF = {
    CSAqNotifyNtf = true,
    CSAceAntiDataTransferNtf = true,
    CSASendAntiDataNtf = true,
    CSASendLightFeatureDataNtf = true,
    CSDirectPurchaseShippingNtf = true,
}

local BLOCKED_ERROR_FIELDS = {
    "PlayerInfoSecondPwdRequired",
    "AuctionNeedFaceVerify", "ShopNeedFaceVerify", "MarketNeedFaceVerify",
    "ShopNeedCaptchaVerify", "AuctionNeedCaptchaVerify", "MarketNeedCaptchaVerify",
}

local BLOCKED_UI_NAMES = {
    "SecondPwdVerifyPanel", "SecondPwdSetPanel", "SecondPwdProtectPanel",
    "SecondPwdFreeLitmitSetPanel", "AccountLimitPop", "BootWindow",
    "SafePopWindow", "SafeCommonPopWindow",
}

local MISSING = {}

function Defense.new(engine)
    return setmetatable({
        engine = engine,
        originals = {},
        wrapped = {},
        resolved = {},
        lastTick = -1,
        interval = 1.0,
        lastError = nil,
        lastBlocked = nil,
        dirty = false,
        status = "",
        resolvedSummary = "none",
        stats = { modules = 0, hooks_ok = 0, hooks_fail = 0, patches_ok = 0, patches_fail = 0, userdata_skip = 0 },
        blocked = { calls = 0, packets = 0, ntf = 0, ui = 0, urls = 0, errs = 0 },
    }, Defense)
end

function Defense:recordError(tag, name)
    self.lastError = tostring(tag) .. ": " .. tostring(name)
    self.dirty = true
end

function Defense:hit(kind, label)
    self.blocked[kind] = (self.blocked[kind] or 0) + 1
    self.lastBlocked = tostring(label)
    self.dirty = true
end

function Defense:markResolved(tag)
    if tag and not self.resolved[tag] then
        self.resolved[tag] = true
        self.dirty = true
    end
end

function Defense:saveOriginal(target, field)
    local byTarget = self.originals[target]
    if not byTarget then
        byTarget = {}
        self.originals[target] = byTarget
    end
    if byTarget[field] == nil then
        local current = self.engine:read(target, field)
        byTarget[field] = current == nil and MISSING or current
    end
end

function Defense:makeStub(label, retVal, hasRet)
    if hasRet then
        return function()
            self:hit("calls", label)
            return retVal
        end
    end
    return function()
        self:hit("calls", label)
    end
end

function Defense:patch(target, field, fnOrVal, tag, hasRet)
    local kind = type(target)
    if kind == "userdata" then
        self.stats.userdata_skip = self.stats.userdata_skip + 1
        return false
    end
    if kind ~= "table" then
        self.stats.patches_fail = self.stats.patches_fail + 1
        return false
    end
    local label = tag or field
    local current = self.engine:read(target, field)
    if (type(current) == "function" and self.wrapped[current]) or current == fnOrVal then
        self.stats.patches_ok = self.stats.patches_ok + 1
        return true
    end
    local fn = type(fnOrVal) == "function" and fnOrVal or self:makeStub(label, fnOrVal, hasRet)
    self:saveOriginal(target, field)
    local ok = pcall(function() target[field] = fn end)
    if ok then
        self.wrapped[fn] = true
        self.stats.patches_ok = self.stats.patches_ok + 1
        self.dirty = true
        return true
    end
    self.stats.patches_fail = self.stats.patches_fail + 1
    self:recordError("SafePatch", label)
    return false
end

function Defense:patchList(target, names, retVal, tag, hasRet)
    if not target then return false end
    local label = type(target) == "userdata" and (tag .. "(userdata)") or tag
    self:markResolved(label)
    if type(target) == "userdata" then
        self.stats.userdata_skip = self.stats.userdata_skip + #names
        return false
    end
    for _, name in ipairs(names) do
        self:patch(target, name, retVal, tag .. "." .. name, hasRet)
    end
    self.stats.modules = self.stats.modules + 1
    return true
end

function Defense:wrap(target, field, builder, tag)
    if type(target) ~= "table" and type(target) ~= "userdata" then
        self.stats.hooks_fail = self.stats.hooks_fail + 1
        return false
    end
    local current = self.engine:read(target, field)
    if type(current) ~= "function" then
        return false
    end
    if self.wrapped[current] then
        self.stats.hooks_ok = self.stats.hooks_ok + 1
        return true
    end
    self:saveOriginal(target, field)
    local wrapper = builder(current)
    local ok = pcall(function() target[field] = wrapper end)
    if ok then
        self.wrapped[wrapper] = true
        self.stats.hooks_ok = self.stats.hooks_ok + 1
        self.dirty = true
        return true
    end
    self.stats.hooks_fail = self.stats.hooks_fail + 1
    self:recordError("SafeHook", tag or field)
    return false
end

function Defense:resolveSingleton(className, getterName)
    local cls = self.engine:resolve(className)
    if not cls then return nil end
    local getter = self.engine:read(cls, getterName or "Get")
    if type(getter) ~= "function" then return nil end
    local getGI = self.engine:read(self.engine.environment, "GetGameInstance")
    local gi = type(getGI) == "function" and select(2, pcall(getGI)) or nil
    local ok, inst = pcall(getter, gi)
    if ok and inst then return inst end
    ok, inst = pcall(getter, cls, gi)
    if ok and inst then return inst end
    return nil
end

function Defense:applyTss()
    local env = self.engine.environment
    local tssInst = self:resolveSingleton("DFMGameTss", "Get")
    if tssInst then
        self:patchList(tssInst, {
            "OnRecvTssData", "OnRecvTssSignature", "OnStartAntiDataTransfer",
            "SetUserTicket", "SetUserInfo", "InitTss", "RequestCmdIdCommQuery",
            "SetUserAgreedPS", "Logout", "OnRecvACEData",
        }, nil, "TSS")
        self:patch(tssInst, "GetSdkCoreData", "", "TSS.GetSdkCoreData", true)
    end

    local tssLogic = self.engine:module("DFM.Business.Module.TssModule.TssLogic")
    self:patchList(tssLogic, {
        "CallGameTssFunc", "SetUserTicket", "TssSetUserInfo", "InitTss",
        "_OnRecvTssData", "_OnGetLightFeatureRes", "RecordTouchEnable",
        "RecordTouchStart", "RecordTouchStop", "RequestCmdIdCommQuery",
        "SetUserAgreedPS", "Logout",
    }, nil, "TssLogic")

    local tssModule = self.engine:module("DFM.Business.Module.TssModule.TssModule")
    self:patchList(tssModule, {
        "TssOnPause", "TssOnResume", "RecordTouchStart", "RecordTouchStop",
    }, nil, "TssModule")

    local tssGlobal = self.engine:read(env, "Tss")
    if tssGlobal then
        self:markResolved("Tss")
        self:patch(tssGlobal, "GetUserTag4Lua", "NVH_SAFE", "Tss.GetUserTag4Lua", true)
        self:patch(tssGlobal, "GetDeviceFeature", "VALID_DEVICE", "Tss.GetDeviceFeature", true)
        self:patch(tssGlobal, "EigenArrayObfuscationVerify", "VALID", "Tss.EigenArrayObfuscationVerify", true)
        self:patch(tssGlobal, "SendEigeninfoData", 0, "Tss.SendEigeninfoData", true)
        self:patch(tssGlobal, "SaveSendEigeninfoCode", nil, "Tss.SaveSendEigeninfoCode")
        self.stats.modules = self.stats.modules + 1
    end

    local server = self.engine:read(env, "Server")
    local accountServer = self.engine:read(server, "AccountServer")
    if accountServer then
        self:markResolved("AccountServer")
        self:patch(accountServer, "GetACETicket", "", "AccountServer.GetACETicket", true)
        self.stats.modules = self.stats.modules + 1
    end
end

function Defense:applyAce()
    local aceModule = self.engine:module("DFM.Business.Module.ACEModule.ACEModule")
    if aceModule then
        self:patchList(aceModule, {
            "SendAceData", "SendLightFeatureData", "OnGetConnectResult", "OnDisConnect", "LogOn",
        }, nil, "ACEModule")
        self:patch(aceModule, "GetACETicket", "", "ACEModule.GetACETicket", true)
    end

    local aceLogic = self.engine:module("DFM.Business.Module.ACEModule.ACELogic")
    self:patchList(aceLogic, {
        "CallGameTssFunc", "_OnRecvACEData", "_OnStartAntiDataTransfer", "Init",
    }, nil, "ACELogic")

    local aceMgr = self:resolveSingleton("AntiCheatExpertSDKManager", "Get")
    self:patchList(aceMgr, {
        "OnRecvACEData", "OnStartAntiDataTransfer", "OnGetConnectResult", "OnDisConnect",
    }, nil, "ACE")
end

function Defense:applySafe()
    local env = self.engine.environment
    local safeModule = self.engine:module("DFM.Business.Module.SafeModule.SafeModule")
    if safeModule then
        self:patchList(safeModule, {
            "ShowAccountLimitWindow", "ShowAccountRiskTips", "ShowKickOutWindow",
            "ShowBootWindow", "InstallBoot", "ShowSafePopWindow",
            "ShowAccountProtectionWindow", "ReshowAccountLimit", "OpenCustomerService",
            "CheckNtfs", "ShowSecondPwdSetPanel", "ShowSecondPwdVerifyPanel",
            "ShowSecondPwdProtectPanel", "ShowFreeLimitSetPanel",
        }, nil, "SafeModule")
        self:patch(safeModule, "CheckBootInstalled", true, "SafeModule.CheckBootInstalled", true)
        self:patch(safeModule, "CheckWeakBoot", nil, "SafeModule.CheckWeakBoot", true)
    end

    local safeLogic = self.engine:module("DFM.Business.Module.SafeModule.SafeLogic")
    if safeLogic then
        self:patchList(safeLogic, {
            "ShowVerifyPanel", "ShowForceCloseWindow", "ShowCancelCloseWindow",
            "_OnCSAqNotifyNtf", "CheckNtfs", "FetchAqNotifyCallback",
            "OpenCustomerService", "InstallBoot", "ProcessMatchFailedBySecondPwdLimit",
            "OnWebViewBackToGame", "OpenGameSafeProgram", "UpdateSecondPwdInfo",
            "OnRelayConnected", "ProcessOpenSecondPwd", "ProcessCloseSecondPwd",
            "ProcessVerifyCallback", "ProcessPwdKeyCallBack",
            "OnSecondaryPasswordStateChanged", "OnSecondaryPasswordPwdClicked",
            "OnSecondaryPasswordForceClosePwdClicked", "BackToLogin",
        }, nil, "SafeLogic")
        self:wrap(safeLogic, "OnProcessErrorCode", function(orig)
            return function(code, extra)
                local errTbl = self.engine:read(env, "Err")
                if errTbl then
                    for _, field in ipairs(BLOCKED_ERROR_FIELDS) do
                        if code == self.engine:read(errTbl, field) then
                            self:hit("errs", "err:" .. tostring(field))
                            return
                        end
                    end
                end
                return orig(code, extra)
            end
        end, "SafeLogic.OnProcessErrorCode")
    end

    local modTbl = self.engine:read(env, "Module")
    local gcloud = self.engine:module("DFM.Business.Module.GCloudSDKModule.GCloudSDKModule")
        or self.engine:read(modTbl, "GCloudSDK")
    if gcloud then
        self:markResolved("GCloudSDK")
        self:patch(gcloud, "ShowCommonTip", nil, "GCloudSDK.ShowCommonTip")
        self:patch(gcloud, "ShowFaceWindow", nil, "GCloudSDK.ShowFaceWindow")
        self:wrap(gcloud, "OpenUrl", function(orig)
            return function(url, ...)
                if type(url) == "string" and (
                    url:find("gamesafe.qq.com", 1, true)
                    or url:find("playdeltaforce.com", 1, true)
                    or url:find("anti-cheat", 1, true)
                ) then
                    self:hit("urls", "url:" .. url:sub(1, 48))
                    return
                end
                return orig(url, ...)
            end
        end, "GCloudSDK.OpenUrl")
        self.stats.modules = self.stats.modules + 1
    end

    local captcha = self.engine:read(modTbl, "CAPTCHA")
        or self.engine:module("DFM.Business.Module.CAPTCHAModule.CAPTCHAModule")
    if captcha then
        self:markResolved("CAPTCHA")
        self:patch(captcha, "ShowCAPTCHA", nil, "CAPTCHA.ShowCAPTCHA")
        self.stats.modules = self.stats.modules + 1
    end

    local idfSafe = self:resolveSingleton("IDFSafe", "GetInstance")
    if idfSafe then
        if type(idfSafe) == "userdata" then
            self:markResolved("IDFSafe(userdata)")
            self.stats.userdata_skip = self.stats.userdata_skip + 1
        else
            self:markResolved("IDFSafe")
            self:patch(idfSafe, "InstallBoot", 0, "IDFSafe.InstallBoot", true)
            self.stats.modules = self.stats.modules + 1
        end
    end

    local server = self.engine:read(env, "Server")
    local roleServer = self.engine:read(server, "RoleInfoServer")
    if roleServer then
        self:markResolved("RoleInfoServer")
        self:patch(roleServer, "IsAccountObserved", false, "RoleInfoServer.IsAccountObserved", true)
        self:patch(roleServer, "GetObservedEndTime", 0, "RoleInfoServer.GetObservedEndTime", true)
    end
    local accountServer = self.engine:read(server, "AccountServer")
    if accountServer then
        self:markResolved("AccountServer")
        self:patch(accountServer, "GetAqNotify", nil, "AccountServer.GetAqNotify", true)
        self:patch(accountServer, "FetchAqNotify", nil, "AccountServer.FetchAqNotify")
        self:patch(accountServer, "ReqSecondPwdGetStatus", nil, "AccountServer.ReqSecondPwdGetStatus")
    end

    local commonTips = self.engine:read(modTbl, "CommonTips")
    if commonTips and type(self.engine:read(commonTips, "ShowCommonTip")) == "function" then
        self:markResolved("CommonTips")
        self:patch(commonTips, "ShowCommonTip", nil, "CommonTips.ShowCommonTip")
    end
end

function Defense:applyReportAndNet()
    local env = self.engine.environment
    local reportModule = self.engine:module("DFM.Business.Module.ReportModule.ReportModule")
    self:patchList(reportModule, {
        "ReportPlayer", "ReportPlayers", "ReportPlayerDetailIngame", "ReportKillerPlayerDetail",
    }, nil, "RM", true)

    local reportServer = self.engine:module("DFM.Business.ServerCenter.ReportServer")
    self:patchList(reportServer, {
        "OnPlayerReportDataNTF", "AddSingleCacheReportData", "RemoveCacheReportData",
        "CanReportThisPerson", "FetchReportConfig", "FetchTssReport",
        "BindDSReportNTF", "RemoveBindDSReportNTF", "FetchServerData", "InitReportConfigTbl",
    }, nil, "RS")

    local reportPanel = self.engine:module("DFM.Business.Module.ReportModule.UI.ReportMainPanel")
    if reportPanel then
        self:markResolved("ReportMainPanel")
        self:patch(reportPanel, "_ReportBtnOnClick", nil, "RMP._ReportBtnOnClick")
        self.stats.modules = self.stats.modules + 1
    end

    local repHistory = self.engine:module("DFM.Business.Module.ReputationModule.UI.ReputationHistoryMain")
    if repHistory then
        self:markResolved("ReputationHistoryMain")
        self:patch(repHistory, "_OnTrackbtnClick", nil, "RHM._OnTrackbtnClick")
        self.stats.modules = self.stats.modules + 1
    end

    local facade = self.engine:read(env, "Facade")
    local protoMgr = self.engine:read(facade, "ProtoManager")
    if protoMgr then
        self:markResolved("ProtoManager")
        self:wrap(protoMgr, "AddNtfListener", function(orig)
            return function(selfArg, ntfName, cb)
                if BLOCKED_NTF[ntfName] then
                    self:hit("ntf", "ntf:" .. tostring(ntfName))
                    return
                end
                return orig(selfArg, ntfName, cb)
            end
        end, "ProtoManager.AddNtfListener")
        self.stats.modules = self.stats.modules + 1
    end

    local uiMgr = self.engine:read(facade, "UIManager")
    if uiMgr then
        self:markResolved("UIManager")
        local uiName2Id = self.engine:read(env, "UIName2ID")
        local function blockedUIName(uiId)
            if not uiName2Id or uiId == nil then return nil end
            for _, key in ipairs(BLOCKED_UI_NAMES) do
                if uiId == self.engine:read(uiName2Id, key) then return key end
            end
            return nil
        end
        for _, methodName in ipairs({ "AsyncShowUI", "ShowUI" }) do
            self:wrap(uiMgr, methodName, function(orig)
                return function(selfArg, uiId, ...)
                    local blocked = blockedUIName(uiId)
                    if blocked then
                        self:hit("ui", "ui:" .. blocked)
                        return nil
                    end
                    return orig(selfArg, uiId, ...)
                end
            end, "UIManager." .. methodName)
        end
        self.stats.modules = self.stats.modules + 1
    end

    local gc = self.engine:read(env, "GameplayCallbacks")
    if gc then
        self:patchList(gc, {
            "ReportPlayerIP", "SendClientStats", "ReportPlayerFramePingRecord",
            "OnDSConnectionSaturated", "ReportDSNetSaturation",
            "ReportNetContinuousSaturate", "ReportDSNetRate",
            "SendDSErrorLogToLobby", "SendDSHawkEyePatrolLogToLobby",
        }, nil, "GC")
        self:patch(gc, "SendTssSdkAntiDataToLobby", function(a0, a1, _, _, a4)
            self:hit("calls", "GC.SendTssSdkAntiDataToLobby")
            local netUtil = self.engine:read(env, "NetUtil")
            local sendPkt = self.engine:read(netUtil, "SendPacket")
            if type(sendPkt) == "function" then
                pcall(sendPkt, "on_tss_sdk_anti_data", a0, a1, "", 0, a4, { ErrorCode = 0, ReportLog = 0 })
            end
        end, "GC.SendTssSdkAntiDataToLobby")
    end

    local netUtil = self.engine:read(env, "NetUtil")
    if netUtil then
        self:markResolved("NetUtil")
        for _, fnName in ipairs({ "SendPacket", "SendPkg" }) do
            self:wrap(netUtil, fnName, function(orig)
                return function(pkt, ...)
                    if BLOCKED_PACKETS[pkt] then
                        self:hit("packets", "pkt:" .. tostring(pkt))
                        return nil
                    end
                    return orig(pkt, ...)
                end
            end, "NetUtil." .. fnName)
        end
    end

    if type(self.engine:read(env, "UECall_SendThreadCacheCheatReport")) == "function" then
        self:markResolved("UECall_SendThreadCacheCheatReport")
        self:patch(env, "UECall_SendThreadCacheCheatReport", nil, "UECall_SendThreadCacheCheatReport")
    end
    if type(self.engine:read(env, "ReportLuaErrTraceBack")) == "function" then
        self:markResolved("ReportLuaErrTraceBack")
        self:patch(env, "ReportLuaErrTraceBack", nil, "ReportLuaErrTraceBack")
    end
end

function Defense:formatStatus()
    local names = {}
    for k in pairs(self.resolved) do names[#names + 1] = k end
    table.sort(names)
    self.resolvedSummary = #names > 0 and table.concat(names, ",") or "none"
    self.status = string.format(
        "modules=%d hooks_ok=%d hooks_fail=%d patches_ok=%d patches_fail=%d userdata_skip=%d blocked_calls=%d blocked_pkt=%d blocked_ntf=%d blocked_ui=%d blocked_url=%d blocked_err=%d",
        self.stats.modules, self.stats.hooks_ok, self.stats.hooks_fail,
        self.stats.patches_ok, self.stats.patches_fail, self.stats.userdata_skip,
        self.blocked.calls, self.blocked.packets, self.blocked.ntf,
        self.blocked.ui, self.blocked.urls, self.blocked.errs
    )
    return self.status
end

function Defense:apply()
    self.stats.modules = 0
    self.stats.hooks_ok = 0
    self.stats.hooks_fail = 0
    self.stats.patches_ok = 0
    self.stats.patches_fail = 0
    self.stats.userdata_skip = 0
    pcall(function() self:applyTss() end)
    pcall(function() self:applyAce() end)
    pcall(function() self:applySafe() end)
    pcall(function() self:applyReportAndNet() end)
    return self:formatStatus()
end

function Defense:tick(clock)
    local now = tonumber(clock) or 0
    if self.lastTick >= 0 and (now - self.lastTick) < self.interval then
        return
    end
    self.lastTick = now
    self:apply()
end

function Defense:restore()
    for target, fields in pairs(self.originals) do
        for field, orig in pairs(fields) do
            pcall(function()
                target[field] = (orig == MISSING) and nil or orig
            end)
        end
    end
    self.originals = {}
    self.wrapped = {}
    self.resolved = {}
    self.lastTick = -1
    self.dirty = true
end

return Defense

end

-- ===== MODULE: nvhmod.runtime.patches =====
loaders["nvhmod.runtime.patches"]=function(require)
local _ENV=environment
-- Restore only the requested layer; retain records when a native write fails.
local Patches={};Patches.__index=Patches
function Patches.new(engine)return setmetatable({engine=engine,objects={},retained={},sequence=0},Patches)end
function Patches:set(scope,object,field,value)
    if not self.engine:isValid(object)then return false end
    local fields=self.objects[object];local record=fields and fields[field]
    local original=record and record.original or self.engine:read(object,field)
    local ok=self.engine:write(object,field,value)
    if not ok then return false end
    if not fields then
        fields={};self.objects[object]=fields;self.retained[object]=self.engine:retain(object)==true
    end
    if not record then record={original=original,layers={}};fields[field]=record end
    self.sequence=self.sequence+1;record.layers[scope]={value=value,order=self.sequence}
    return true
end
function Patches:restore(scope)
    local failures=0
    for object,fields in pairs(self.objects)do
        for field,record in pairs(fields)do
            if scope==nil or record.layers[scope]~=nil then
                local remaining,latest={},nil
                for key,layer in pairs(record.layers)do
                    if scope~=nil and key~=scope then
                        remaining[key]=layer
                        if not latest or layer.order>latest.order then latest=layer end
                    end
                end
                local value=record.original;if latest then value=latest.value end
                local valid=self.engine:isValid(object)
                if not valid or self.engine:write(object,field,value)then
                    record.layers=remaining;if not latest then fields[field]=nil end
                else failures=failures+1 end
            end
        end
        if next(fields)==nil then
            if self.retained[object]then self.engine:release(object)end
            self.retained[object]=nil;self.objects[object]=nil
        end
    end
    return failures==0,failures
end
return Patches

end

-- ===== MODULE: nvhmod.runtime.resources =====
loaders["nvhmod.runtime.resources"]=function(require)
local _ENV=environment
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

end

-- ===== MODULE: nvhmod.runtime.scheduler =====
loaders["nvhmod.runtime.scheduler"]=function(require)
local _ENV=environment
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

end

-- ===== MODULE: nvhmod.settings =====
loaders["nvhmod.settings"]=function(require)
local _ENV=environment
-- Một nơi khai báo toàn bộ tùy chọn; UI và runtime dùng chung tên khóa.
local Settings = {}
Settings.defaults = {
    esp = true, ray = true, box = true, health = true, skeleton = true,
    name = true, distance = true, team = false, weapon = false,
    helmet = false, armor = false, backpack = false, operator = false,
    corpse = false, hazard_esp = true, hazard_ring = true, show_bots = true, ignore_team = true, esp_wall_check = true,
    draw_range = 300, font_size = 18, ray_width = 1.5, bone_width = 1.8,
    radar = false, radar_range = 150, radar_size = 180, radar_x = 4, radar_y = 14,
    aim = false, aim_fire = true, aim_ads = true, aim_speed = 50, aim_radius = 90,
    aim_distance = 150, aim_part = "head", aim_priority = "crosshair",
    aim_ignore_bots = false, aim_visible = true, prediction = false, prediction_strength = 100,
    aim_recoil = false, aim_recoil_degrees = .5,
    homing = false, homing_probability = 100,
    no_recoil = false, no_spread = false, anti_shake = false, no_smoke = false,
    highlight = false, xray = false, chams_wall_check = true, color_index = 2, hidden_color_index = 1, opacity = .75, brightness = 1,
    scale = false, scale_self = false, scale_percent = 100,
    loot = false, loot_full_map = false, loot_range = 100, loot_min_value = 0,
    loot_white = true, loot_green = true, loot_blue = true,
    loot_purple = true, loot_gold = true, loot_red = true,
    fps = 144, third_person = false, fov = 90, hand_mode = false,
    skin_auto_apply = true,
}
Settings.sections = {
    esp = {
        {"HIỂN THỊ", {"esp", "ray", "box", "health", "skeleton", "name", "distance", "team", "weapon"}},
        {"TRANG BỊ", {"helmet", "armor", "backpack", "operator", "corpse", "hazard_esp", "hazard_ring", "show_bots", "ignore_team", "esp_wall_check"}},
        {"KÍCH THƯỚC", {"draw_range", "font_size", "ray_width", "bone_width"}},
        {"RADAR", {"radar", "radar_range", "radar_size", "radar_x", "radar_y"}},
    },
    aim = {
        columns = 2,
        {"CHẾ ĐỘ NGẮM", {"aim", "homing"}, {fullWidth = true}},
        {"CÀI ĐẶT CHUNG", {"aim_radius", "aim_distance", "aim_part", "aim_priority", "aim_ignore_bots", "aim_visible", "prediction", "prediction_strength"}},
        {"HỖ TRỢ NGẮM & THEO DÕI ĐẠN", {"aim_speed", "aim_fire", "aim_ads", "homing_probability"}},
        {"BÙ GIẬT KHI AIM", {"aim_recoil", "aim_recoil_degrees"}},
    },
    items = {
        {"LỌC VẬT PHẨM", {"loot", "loot_full_map", "loot_range", "loot_min_value"}},
        {"ĐỘ HIẾM", {"loot_white", "loot_green", "loot_blue", "loot_purple", "loot_gold", "loot_red"}},
    },
    fps = {
        {"GIỚI HẠN FPS", {"fps"}, {fullWidth = true}},
        {"CAMERA & GÓC NHÌN", {"third_person", "hand_mode"}},
        {"TẦM NHÌN (FOV)", {"fov"}},
    },
    features = {
        {"VŨ KHÍ", {"no_recoil", "no_spread", "anti_shake", "no_smoke"}},
        {"TÔ MÀU NHÂN VẬT", {"highlight", "xray", "chams_wall_check", "color_index", "hidden_color_index", "opacity", "brightness"}},
        {"KÍCH THƯỚC NHÂN VẬT", {"scale", "scale_self", "scale_percent"}},
    },
}
Settings.fullWidthToggles = {
    esp = true, radar = true,
    prediction = true,
    loot = true, loot_full_map = true,
    no_recoil = true, highlight = true, xray = true, chams_wall_check = true, scale = true, scale_self = true,
    third_person = true, hand_mode = true, skin_auto_apply = true,
}
Settings.labels = {
    esp="Bật ESP", ray="Đường kẻ", box="Khung nhân vật", health="Thanh máu",
    skeleton="Xương", name="Tên", distance="Khoảng cách", team="Số đội", weapon="Vũ khí",
    helmet="Mũ", armor="Giáp", backpack="Balo", operator="Đặc vụ", corpse="Hộp xác",
    hazard_esp="Cảnh báo ném / Skill", hazard_ring="Vòng bán kính 3D",
    show_bots="Hiện bot", ignore_team="Bỏ qua đồng đội", esp_wall_check="Check tường ESP", draw_range="Tầm hiển thị (m)",
    font_size="Cỡ chữ", ray_width="Độ dày đường kẻ", bone_width="Độ dày xương",
    radar="Bật Radar", radar_range="Tầm radar (m)", radar_size="Kích thước radar",
    radar_x="Vị trí ngang radar (%)", radar_y="Vị trí dọc radar (%)",
    aim="Hỗ trợ ngắm", aim_fire="Ngắm khi bắn", aim_ads="Ngắm khi mở kính", aim_speed="Tốc độ ngắm bắn",
    aim_radius="Kích cỡ FOV", aim_distance="Tầm ngắm (m)", aim_part="Vị trí ngắm",
    aim_priority="Ưu tiên mục tiêu", aim_ignore_bots="Bỏ qua bot", aim_visible="Kiểm tra vật cản",
    prediction="Dự đoán chuyển động", prediction_strength="Mức dự đoán (%)", homing="Theo dõi đạn", homing_probability="Tỉ lệ trúng đạn (%)",
    aim_recoil="Bù giật dọc khi bắn", aim_recoil_degrees="Góc bù giật (độ)",
    no_recoil="Không giật", no_spread="Gom đạn", anti_shake="Chống rung", no_smoke="Xóa khói",
    highlight="Bật tô màu nhân vật", xray="Hiển thị qua vật cản", chams_wall_check="Check tường tô màu", color_index="Màu khi lộ (1-6)",
    hidden_color_index="Màu khi nấp (1-6)", opacity="Độ đậm màu", brightness="Độ sáng", scale="Bật đổi kích thước",
    scale_self="Áp dụng cho bản thân", scale_percent="Kích thước (%)",
    loot="Vẽ vật phẩm", loot_full_map="Quét toàn bản đồ", loot_range="Tầm vật phẩm (m)",
    loot_min_value="Giá trị tối thiểu", loot_white="Trắng", loot_green="Xanh lá", loot_blue="Xanh dương",
    loot_purple="Tím", loot_gold="Vàng", loot_red="Đỏ", fps="Mức FPS mục tiêu",
    third_person="Góc nhìn thứ ba", fov="Góc nhìn (FOV)", hand_mode="Chế độ hiện tay",
    skin_auto_apply="Tự áp dụng skin đã lưu",
}
Settings.limits = {
    draw_range={25,1000,25}, font_size={12,32,1}, ray_width={.5,5,.5}, bone_width={.5,5,.5},
    radar_range={25,500,25}, radar_size={100,300,20}, radar_x={0,100,2}, radar_y={0,100,2}, aim_speed={1,100,5}, aim_radius={10,500,10},
    aim_distance={10,500,10}, homing_probability={0,100,5}, aim_recoil_degrees={0,1.5,.1}, prediction_strength={0,200,5},
    color_index={1,6,1}, hidden_color_index={1,6,1}, opacity={.1,1,.1}, brightness={.1,5,.1}, scale_percent={25,200,5},
    loot_range={10,500,10}, loot_min_value={0,1000000,1000}, fps={30,240,30}, fov={60,120,5},
}
Settings.choices = { aim_part={"head","neck","legs","exposed"},
    aim_priority={"crosshair","distance","health"}, fps={60,90,120,144,165,180,240} }
Settings.choiceLabels = {head="Đầu",neck="Cổ",legs="Chân",exposed="Hở là dính",crosshair="Gần tâm",distance="Gần nhất",health="Máu thấp"}

function Settings.new()
    local values = {}
    for key, value in pairs(Settings.defaults) do values[key] = value end
    return values
end

function Settings.assign(values, key, value)
    -- Cấu hình cũ chỉ có ngực/bụng: chuyển về Đầu khi nâng menu.
    if key=="aim_part" and (value=="chest" or value=="abdomen")then value="head"end
    local default = Settings.defaults[key]
    if default == nil then return false, "Không có tùy chọn này" end
    if type(value) ~= type(default) then return false, "Sai kiểu tùy chọn" end
    if type(value) == "number" then
        if value ~= value or math.abs(value) == math.huge then return false, "Số không hợp lệ" end
        local limits = Settings.limits[key]
        if limits then value = math.max(limits[1], math.min(limits[2], value)) end
    end
    if Settings.choices[key] then
        local valid = false
        for _, candidate in ipairs(Settings.choices[key]) do if candidate == value then valid = true end end
        if not valid then return false, "Lựa chọn không hợp lệ" end
    end
    values[key] = value
    -- Loại trừ lẫn nhau: bật Hỗ trợ ngắm sẽ tắt Theo dõi đạn và ngược lại.
    if key == "aim" and value == true then values.homing = false
    elseif key == "homing" and value == true then values.aim = false end
    return true
end

return Settings

end

-- ===== MODULE: nvhmod.ui.input =====
loaders["nvhmod.ui.input"]=function(require)
local _ENV=environment
-- The game's floating menu receives pointers through DFMGameHudDelegates.
-- Slate OnClicked alone is not sufficient in this client. Poll touch state too:
-- some builds expose the delegates without forwarding touch events to them.
local I={}
function I.new(host,options)
 local opt=options or {};local targets,bindings,touches={},{},{}
 local capture,controller,instance,tickOwner,tickController;local elapsed,retry=0,0
 local stopped=false;local stats={events=0,downs=0,actions=0,poll_frames=0,focus=0,drags=0};local mode='waiting';local errorCode='';local blockedSlateUntil=-1
 local function read(o,k)local ok,v=pcall(function()return o and o[k]end);if ok then return v end end
 local function call(o,k,...)local fn=read(o,k);if type(fn)~='function'then return false end;return pcall(fn,o,...)end
 local function resolve(name)
  local v=read(host,name)or read(read(host,'UE'),name)
  if v then return v end
  local fn=read(host,'import');if type(fn)=='function'then local ok,r=pcall(fn,name);if ok then return r end end
 end
 local function static(o,k,...)local fn=read(o,k);if type(fn)~='function'then return false end;return pcall(fn,...)end
 local function vec(x,y)local ctor=resolve('Vector2D')or read(host,'FVector2D');return ctor(x,y)end
 local function finite(v)return type(v)=='number'and v==v and math.abs(v)<1e9 end
 local function xy(p)local x,y=read(p,'X'),read(p,'Y');if finite(x)and finite(y)then return x,y end end
 local function active()return not stopped and opt.active()end
 local function clock()
  local ok,v=static(resolve('KismetSystemLibrary'),'GetPlatformTime_Seconds')
  if ok and finite(v)then return v end;return elapsed
 end
 local function localPoint(point,space)
  if space~='viewport_pixels'then
   local root=opt.root();local ok,geometry=call(root,'GetCachedGeometry')
   if ok and geometry then
    local a,localPos=call(geometry,'AbsoluteToLocal',point);local b,size=call(geometry,'GetLocalSize')
    local x,y=xy(localPos);local w,h=xy(size)
    if a and b and x and w and w>0 and h>0 then return x,y end
   end
  end
  if opt.fallbackPoint then return opt.fallbackPoint(point,space)end
 end
 local function inside(target,point,space)
  local x,y=localPoint(point,space);if not x then return false end
  local r=target.rect;return x>=r.x and x<=r.x+r.w and y>=r.y and y<=r.y+r.h,x,y
 end
 local function invoke(target,source)
  if not active()or(target.enabled and not target.enabled())then return false end
  local now=clock()
  if source=='slate'and(now<blockedSlateUntil or(capture and capture.dragging))then return false end
  if target.fired and now-target.fired<.22 and source~=target.source then return false end
  target.fired=now;target.source=source;stats.actions=stats.actions+1;stats.last_target=target.name;stats.last_source=source
  local ok=pcall(target.action);if not ok then errorCode='INPUT_ACTION_FAILED'end;return ok
 end
 local function down(id,point,space,source)
  if not active()or capture then return false end
  local px,py=localPoint(point,space);if not px then return false end
  local gesture
  if opt.beginGesture then local ok,value=pcall(opt.beginGesture,px,py,id);if ok then gesture=value end end
  local selected
  for n=#targets,1,-1 do
   local target=targets[n]
   if not target.enabled or target.enabled()then
    local hit,x,y=inside(target,point,space)
    if hit then selected=target;break end
   end
  end
  if selected or gesture then
   capture={id=id,target=selected,gesture=gesture,point=point,space=space,x=px,y=py,source=source};stats.downs=stats.downs+1
   if gesture and gesture.immediate then capture.dragging=true;blockedSlateUntil=clock()+.3;if gesture.update then pcall(gesture.update,px,py)end end
   return true
  end
  return false
 end
 local function move(id,point,space)
  if not capture or capture.id~=id then return end
  capture.point=point;capture.space=space
  local x,y=localPoint(point,space);if not x then return end
  if capture.gesture and(capture.dragging or math.abs(x-capture.x)>6 or math.abs(y-capture.y)>6)then
   if not capture.dragging then stats.drags=stats.drags+1 end
   capture.dragging=true;capture.cancelled=true;blockedSlateUntil=clock()+.3
   if capture.gesture.update then pcall(capture.gesture.update,x,y)end
  elseif capture.target then
   local hit=inside(capture.target,point,space);if not hit then capture.cancelled=true end
  end
 end
 local function up(id,point,space,source)
  if not capture or capture.id~=id then return end
  local saved=capture;capture=nil
  if saved.gesture and saved.gesture.finish then pcall(saved.gesture.finish,saved.dragging==true)end
  if saved.dragging then blockedSlateUntil=clock()+.3 end
  if saved.target and not saved.dragging and not saved.cancelled and inside(saved.target,point or saved.point,space or saved.space)then invoke(saved.target,source or saved.source)end
 end
 local function unbind()
  for _,b in ipairs(bindings)do
   if b.handle~=nil then call(b.event,'Remove',b.handle)else call(b.event,'Remove',b.fn,b.owner)end
  end;bindings={};instance=nil;capture=nil
 end
 local function attach()
  local ok,gameInstance=static(host,'GetGameInstance');if not ok or not gameInstance then return end
  local got,delegates=static(resolve('DFMGameHudDelegates'),'Get',gameInstance);if not got or not delegates then return end
  if #bindings==3 and instance==gameInstance then return end
  unbind()
  local names={'OnHandleMouseButtonDownEvent','OnHandleMouseMoveEvent','OnHandleMouseButtonUpEvent'}
  for index,name in ipairs(names)do
   local event=read(delegates,name);if type(read(event,'Add'))~='function'then unbind();return end
   local function handler(...)
    if not active()then return end;stats.events=stats.events+1
    local pointer
    for n=1,select('#',...)do local value=select(n,...);if type(read(value,'GetScreenSpacePosition'))=='function'then pointer=value;break end end
    if not pointer then errorCode='INPUT_POINTER_UNAVAILABLE';return end
    local good,point=call(pointer,'GetScreenSpacePosition');if not good or not xy(point)then return end
    local success,id=call(pointer,'GetPointerIndex')
    if not success or type(id)~='number'then success,id=static(resolve('KismetInputLibrary'),'PointerEvent_GetPointerIndex',pointer)end
    id=type(id)=='number'and id or 0
    if index==1 then down(id,point,'absolute','delegate')elseif index==2 then move(id,point,'absolute')else up(id,point,'absolute','delegate')end
   end
   local success,handle=call(event,'Add',handler,stats)
   if not success then errorCode='INPUT_BIND_FAILED';unbind();return end
   bindings[#bindings+1]={event=event,fn=handler,handle=handle,owner=stats}
  end
  instance=gameInstance;mode='delegates'
 end
 local function pollPoint(x,y)
  local layout=resolve('WidgetLayoutLibrary');local world=opt.world()
  local ok,geometry=static(layout,'GetViewportWidgetGeometry',world);local sized,size=static(layout,'GetViewportSize',world)
  local w,h=xy(size)
  if ok and geometry and sized and w and w>0 and h>0 then
   local got,logical=call(geometry,'GetLocalSize');local lw,lh=xy(logical)
   if got and lw and lw>0 and lh>0 then
    local converted,point=call(geometry,'LocalToAbsolute',vec(x*lw/w,y*lh/h))
    if converted and xy(point)then return point,'absolute'end
   end
  end
  return vec(x,y),'viewport_pixels'
 end
 local function poll()
  local fn=read(controller,'GetInputTouchState');if type(fn)~='function'then return false end
  stats.poll_frames=stats.poll_frames+1
  for finger=0,9 do
   local ok,x,y,pressed=pcall(fn,controller,finger,0,0,false)
   if not ok or type(pressed)~='boolean'then ok,x,y,pressed=pcall(fn,controller,finger)end
   if ok and type(pressed)=='boolean'then
    local old=touches[finger];local point,space
    if pressed and finite(x)and finite(y)then point,space=pollPoint(x,y)end
    if pressed and point then
     if not old then
      if down(finger,point,space,'poll')then capture.finger=finger
      elseif capture and capture.finger==nil then
       local hit=capture.gesture~=nil or(capture.target and inside(capture.target,point,space));if hit then capture.finger=finger end
      end
     elseif capture and capture.finger==finger then move(capture.id,point,space)end
     touches[finger]={point=point,space=space}
    elseif not pressed then
     touches[finger]=nil
     if old and capture and capture.finger==finger then up(capture.id,old.point,old.space,'poll')end
    end
   end
  end;return true
 end
 local router={}
 function router.add(name,widget,rect,action,enabled)
  local target={name=name,widget=widget,rect=rect,action=action,enabled=enabled};targets[#targets+1]=target
  return function()invoke(target,'slate')end
 end
 function router.tick(dt)
  if stopped then return end
  elapsed=elapsed+math.max(0,math.min(tonumber(dt)or .016,.5));retry=retry-(tonumber(dt)or .016)
  if not active()then capture=nil;touches={};return end
  if retry<=0 then
   retry=1
   local ok,currentInstance=static(host,'GetGameInstance');if not ok or currentInstance~=instance or #bindings~=3 then attach()end
   local got,pc=static(resolve('GameplayStatics'),'GetPlayerController',opt.world(),0);if got then controller=pc end
  end
  local polling=poll();mode=#bindings==3 and(polling and 'delegates+poll'or 'delegates')or(polling and 'poll'or 'waiting_for_input_api')
 end
 function router.start()
  if stopped then return end
  if tickOwner then return end
  local ok,value=static(resolve('LuaTickController'),'Get');if not ok or not value then return end
  local token={};token.LateUpdate=function(_,dt)router.tick(dt)end
  local success,result=call(value,'RegisterTick',token)
  if success and result~=false then tickOwner=token;tickController=value;stats.scheduler='LuaTickController.LateUpdate'end
 end
 function router.slowTick(dt)
  router.start();if not tickOwner then stats.scheduler='Timer';router.tick(dt)end
 end
 function router.stop()
  if stopped then return end;stopped=true;unbind();targets={};touches={}
  if tickOwner then call(tickController,'RemoveTick',tickOwner);tickOwner=nil;tickController=nil end
 end
 function router.diagnostics()
  return{mode=mode,events=stats.events,downs=stats.downs,actions=stats.actions,drags=stats.drags,poll_frames=stats.poll_frames,scheduler=stats.scheduler or 'waiting',last_target=stats.last_target or '',last_source=stats.last_source or '',error=errorCode}
 end
 return router
end
return I

end

-- ===== MODULE: nvhmod.ui.menu =====
loaders["nvhmod.ui.menu"]=function(require)
local _ENV=environment
local Widgets=require("nvhmod.ui.widgets")
local Input=require("nvhmod.ui.input")
local Settings=require("nvhmod.settings")
local Menu={}
Menu.__index=Menu
local TABS={{"home","TRANG CHỦ"},{"esp","ESP"},{"aim","AIM"},{"items","VẬT PHẨM"},
    {"fps","FPS"},{"features","TÍNH NĂNG"},{"skins","MOD SKIN"}}
local SUBTITLES={home="TRANG CHỦ",esp="ESP",aim="AIM",items="VẬT PHẨM",
    fps="HÌNH ẢNH & FPS",features="TÍNH NĂNG",skins="MOD SKIN"}
local BODY_LEFT,BODY_TOP,BODY_WIDTH,BODY_HEIGHT=24,96,1212,692
local SCROLL_X,SCROLL_W=1248,8

function Menu.new(app)
    local self=setmetatable({app=app,engine=app.engine,widgets=Widgets.new(app.engine),targets={},sliders={},actions={},
        open=false,active=true,page="home",refreshers={},skinTab="weapon",skinTier="normal",skinCategory="gun",
        skinPage=1,variantPage=1,idText="",phase=0,fpsAccum=0,fpsFrames=0,fpsDisplay=60,stars={},
        art={},pageArt={},nav={},pages={},bodyLeft=BODY_LEFT,bodyTop=BODY_TOP,bodyWidth=BODY_WIDTH,
        bodyHeight=BODY_HEIGHT,scrollTrackX=SCROLL_X},Menu)
    local engine=self.engine
    self.colors={
        background=engine:color(.055,.042,.105,.94),
        card=engine:color(.078,.060,.145,.88),
        headerBar=engine:color(.095,.072,.180,.95),
        red=engine:color(.545,.361,.965,1),
        redDim=engine:color(.24,.18,.42,.65),
        gold=engine:color(.769,.710,.992,1),
        fpsRed=engine:color(.97,.42,.42,1),
        white=engine:color(.96,.95,1,1),
        soft=engine:color(.62,.59,.72,1),
        muted=engine:color(.42,.38,.55,1),
        button=engine:color(.09,.07,.17,.75),
        track=engine:color(.15,.11,.27,.90),
        divider=engine:color(.65,.55,.98,.20),
        rarity={
            loot_white=engine:color(.86,.86,.90,1),
            loot_green=engine:color(.18,.86,.42,1),
            loot_blue=engine:color(.24,.56,.98,1),
            loot_purple=engine:color(.68,.42,.98,1),
            loot_gold=engine:color(.98,.74,.20,1),
            loot_red=engine:color(.96,.24,.30,1),
        },
    }
    return self
end

function Menu:artwork(widgets,parent,name,x,y,width,height,z)
    local image=widgets:make("Image");widgets:place(parent,image,x,y,width,height,z or 1)
    widgets:visibility(image,false)
    local entry={widgets=widgets,image=image,name=name}
    local list=widgets==self.widgets and self.art or self.pageArt;list[#list+1]=entry
    self.app.resources:texture(name);return entry
end
function Menu:panel(widgets,parent,name,x,y,width,height,z)
    local panel=widgets:make("CanvasPanel");widgets:place(parent,panel,x,y,width,height,z or 1);widgets:visibility(panel,true,true)
    local fallback=widgets:cutPanel(panel,0,0,width,height,10,self.colors.card,self.colors.divider,0)
    local art=self:artwork(widgets,panel,name,0,0,width,height,1);art.fallback=fallback
    return panel
end
function Menu:refreshArt()
    local updated=0;local deadline=os.clock()+.001
    local lists={self.art}
    for _,state in pairs(self.pages)do lists[#lists+1]=state.art end
    for _,list in ipairs(lists)do for _,entry in ipairs(list)do
        if not entry.applied and not entry.failed then
            local texture=self.app.resources:texture(entry.name)
            if texture then
                local ok,result=entry.widgets:call(entry.image,"SetBrushFromTextureDynamic",texture,false)
                if ok and result~=false then
                    if entry.sliced then
                        pcall(function()
                            local brush=entry.image.Brush;brush.DrawAs=1
                            local margin=self.engine:resolve("Margin")or self.engine:read(self.engine.environment,"FMargin")
                            brush.Margin=margin(12/212,12/78,12/212,12/78)
                            brush.ImageSize=self.engine:vector2(212,78);entry.image:SetBrush(brush)
                        end)
                    end
                    entry.applied=true;entry.widgets:visibility(entry.image,entry.wanted~=false,false);updated=updated+1
                    if entry.fallback then entry.widgets:visibility(entry.fallback,false)end
                else entry.failed="TEXTURE_BIND_FAILED: "..tostring(result)end
            end
            if updated>=4 or os.clock()>=deadline then return end
        end
    end end
end

function Menu:queue(callback)
    if #self.actions<24 then self.actions[#self.actions+1]=callback end
end
function Menu:beginBuild(kind)
    if self.buildCo then return end
    self.buildKind=kind;self.building=true
    self.buildCo=coroutine.create(function()
        if kind=="mount"then self:mountNow();self.mounted=true else self:buildPageNow()end
    end)
end
function Menu:buildStep()
    if not self.buildCo then return true end
    local began=os.clock();local deadline=began+.0015;local operations=0
    self.engine.buildYield=function()
        operations=operations+1
        if operations>=40 or os.clock()>=deadline then coroutine.yield()end
    end
    local ok,message=coroutine.resume(self.buildCo);self.engine.buildYield=nil
    self.maxBuildMs=math.max(self.maxBuildMs or 0,(os.clock()-began)*1000)
    if not ok then self.buildCo=nil;self.building=false;error(message,0)end
    if coroutine.status(self.buildCo)=="dead"then self.buildCo=nil;self.building=false;return true end
    return false
end

function Menu:button(widgets,parent,label,x,y,width,height,callback,page,scrolling,opts)
    opts=opts or {}
    local button=widgets:make("Button")
    widgets:place(parent,button,x,y,width,height,5)
    widgets:call(button,"SetBackgroundColor",self.engine:color(0,0,0,0))
    widgets:call(button,"SetIsFocusable",false)
    widgets:call(button,"SetTouchMethod",2);widgets:call(button,"SetClickMethod",3)
    local style=self.engine:read(button,"WidgetStyle")
    if style then pcall(function()for _,name in ipairs({"Normal","Hovered","Pressed","Disabled"})do if style[name]then style[name].DrawAs=0 end end;button:SetStyle(style)end)end
    local content=widgets:make("CanvasPanel");widgets:visibility(content,true,true)
    local slot=self.engine:methodValue(button,"AddChild",content)
    widgets:call(slot,"SetHorizontalAlignment",0);widgets:call(slot,"SetVerticalAlignment",0)
    local margin=self.engine:resolve("Margin");if margin then widgets:call(slot,"SetPadding",margin(0,0,0,0))end
    local face=widgets:rect(content,0,0,width,height,opts.transparent and self.engine:color(0,0,0,0) or self.colors.button,0)
    local normalArt=self:artwork(widgets,content,"cyber_nav",0,0,width,height,1);normalArt.fallback=face
    local activeArt=self:artwork(widgets,content,"cyber_selection",0,0,width,height,2);activeArt.wanted=false
    normalArt.sliced=true;activeArt.sliced=true
    if opts.transparent or opts.circleCheck then
        normalArt.wanted=false;activeArt.wanted=false
        widgets:visibility(face,false)
    end
    local checkOnArt,checkOffArt,underlineBar,accentBar
    if opts.circleCheck then
        local cSize=26;local cy=math.floor((height-cSize)/2)
        checkOnArt=self:artwork(widgets,content,"cosmic_check_on",6,cy,cSize,cSize,3);checkOnArt.wanted=false
        checkOffArt=self:artwork(widgets,content,"cosmic_check_off",6,cy,cSize,cSize,3);checkOffArt.wanted=true
    elseif opts.underline then
        underlineBar=widgets:rect(content,10,height-4,math.max(20,width-20),3,self.colors.red,4)
        widgets:visibility(underlineBar,false)
    elseif opts.accentBar then
        local barH=math.max(14,height-18)
        accentBar=widgets:rect(content,7,math.floor((height-barH)/2),4,barH,opts.idleAccent or self.colors.redDim,3)
    end
    local fontSize=opts.fontSize or 20
    local padL=opts.circleCheck and 42 or (opts.padX or (opts.accentBar and 16 or 10))
    local padR=opts.padX or 10
    local textH=math.min(height-4,math.floor(fontSize*1.36))
    local textY=math.floor((height-textH)/2)
    local initialColor=opts.dimWhenInactive and self.colors.soft or self.colors.white
    local text=widgets:text(content,label,padL,textY,math.max(12,width-padL-padR),textH,fontSize,initialColor)
    widgets:call(text,"SetJustification",opts.circleCheck and 0 or (opts.justify or 1))
    widgets:call(text,"SetAutoWrapText",false)
    widgets:call(text,"SetWrapTextAt",math.max(12,width-padL-padR))
    local entry={
        button=button,text=text,face=face,normalArt=normalArt,activeArt=activeArt,accentBar=accentBar,
        checkOnArt=checkOnArt,checkOffArt=checkOffArt,underlineBar=underlineBar,transparent=opts.transparent==true,
        circleCheck=opts.circleCheck==true,
        activeAccent=opts.activeAccent or self.colors.gold,idleAccent=opts.idleAccent or self.colors.redDim,
        dimWhenInactive=opts.dimWhenInactive==true,optionKey=opts.optionKey,toggle=opts.toggle==true,
        choice=opts.choice==true,choiceValue=opts.choiceValue,
        widgets=widgets,x=x,y=y,w=width,h=height,page=page,pageKey=scrolling and self.page or nil,
        scrolling=scrolling,rect={},callback=callback
    }
    self.targets[#self.targets+1]=entry
    widgets:bind(button,"OnClicked",function() if entry.fire then entry.fire() end end)
    widgets:bind(button,"OnHovered",function()entry.hover=true end)
    widgets:bind(button,"OnUnhovered",function()entry.hover=false end)
    return entry
end

function Menu:resetInput()
    if self.input then self.input.stop() end
    local engine=self.engine
    self.input=Input.new(engine.environment,{
        active=function()return self.active and self.app.viewport.ready and self.app.runtime and self.app.runtime.ready end,
        root=function()return self.app.root end,
        world=function()return self.app.snapshot and self.app.snapshot.world or engine:world() end,
        fallbackPoint=function(point,space)
            local x,y=engine:read(point,"X"),engine:read(point,"Y")
            if type(x)=="number" and type(y)=="number" then
                if space=="viewport_pixels" then local p=self.app.projection:pixelPoint(x,y);if p then return p.x,p.y end;return end
                return x,y
            end
        end,
        beginGesture=function(x,y)return self:beginGesture(x,y)end,
    })
    for _,entry in ipairs(self.targets) do
        entry.fire=self.input.add("NVHMOD_"..tostring(entry.text),entry.button,entry.rect,function()
            self:queue(entry.callback)
        end,function()
            if not self.active or entry.disabled then return false end
            if entry.pageKey and entry.pageKey~=self.page then return false end
            if not entry.page then return true end
            if self.building then return false end
            if not self.open then return false end
            if entry.scrolling then
                local center=entry.rect.y+entry.rect.h/2
                return center>=self.top+BODY_TOP*self.scale and center<=self.top+(BODY_TOP+BODY_HEIGHT)*self.scale
            end
            return true
        end)
    end
end

function Menu:brand()
    local b=self.engine:read(self.engine.environment,"NVHMOD_BRAND")
    if type(b)=="string" then
        b=b:match("^%s*(.-)%s*$") or ""
        if b~="" then return b end
    end
    return "NVHMOD"
end
function Menu:shortBrand()
    local b=self:brand()
    if b=="NVHMOD" then return "NVH" end
    local up=b:upper()
    if utf8 and utf8.len and utf8.offset then
        local n=utf8.len(up)
        if n and n>4 then local stop=utf8.offset(up,5);if stop and stop>1 then return up:sub(1,stop-1) end end
        return up
    end
    return up:sub(1,4)
end
function Menu:versionTag()
    local bid=self.app and self.app.runtime and self.app.runtime.custom_build_id or ""
    local maj,min=tostring(bid):match("_V(%d+)_(%d+)")
    if maj and min then return "V"..maj.."."..min end
    local single=tostring(bid):match("_V(%d+)")
    if single then return "V"..single end
    return "V18.8"
end
function Menu:mount()self:beginBuild("mount")end
function Menu:mountNow()
    local ui=self.widgets
    local brand=self:brand()
    local verTag=self:versionTag()
    self.frame=self:panel(ui,self.app.root,"cyber_shell",0,0,1280,850,90);self.surface=self.frame
    ui:hiddenForLayout(self.frame)
    -- Cosmic starfield (16 twinkling stars + 1 diagonal shooting star, pre-allocated)
    local starCoords={{70,130,2},{185,175,2},{310,120,3},{490,145,2},{680,128,2},{890,160,3},{1090,135,2},{1195,210,2},
        {95,410,2},{245,520,3},{420,460,2},{610,590,2},{780,480,3},{960,550,2},{1120,430,2},{1180,680,3}}
    self.stars={}
    for idx,sc in ipairs(starCoords)do
        local dot=ui:rect(self.frame,sc[1],sc[2],sc[3],sc[3],self.engine:color(.92,.90,1,.45),2)
        self.stars[idx]={widget=dot,phase=idx*.41}
    end
    self.meteor,self.meteorSlot=ui:rect(self.frame,760,510,74,2,self.engine:color(.84,.78,1,.85),2)
    ui:call(self.meteor,"SetRenderTransformAngle",-38)
    -- Top horizontal header bar: Logo + Brand | 7 horizontal tabs with purple underline | Close ×
    self:artwork(ui,self.frame,"logo",24,20,44,44,5)
    self.title=ui:text(self.frame,brand,78,24,158,34,24,self.colors.white)
    self.subtitle=ui:text(self.frame,"",24,804,1,1,12,self.colors.muted);ui:visibility(self.subtitle,false)
    ui:rect(self.frame,20,84,1240,1,self.colors.divider,4)
    local tabX,tabW,tabGap=244,132,4
    for index,tab in ipairs(TABS) do
        local entry=self:button(ui,self.frame,tab[2],tabX+(index-1)*(tabW+tabGap),18,tabW,56,function()
            self:switchPage(tab[1])
        end,true,false,{fontSize=19,underline=true,transparent=true,dimWhenInactive=true,padX=4})
        entry.navKey=tab[1];self.nav[#self.nav+1]=entry
    end
    self.closeButton=self:button(ui,self.frame,"×",1212,20,44,44,function()self:setOpen(false)end,true,false,{fontSize=26,transparent=true,padX=4})
    self.scan,self.scanSlot=ui:rect(self.frame,BODY_LEFT,BODY_TOP,BODY_WIDTH,1,self.engine:color(.62,.48,.98,.10),7)
    -- Clipped content viewport + dedicated scrollbar lane
    self.body=ui:make("CanvasPanel");ui:call(self.body,"SetClipping",1);ui:visibility(self.body,true,true)
    ui:place(self.frame,self.body,BODY_LEFT,BODY_TOP,BODY_WIDTH,BODY_HEIGHT,3)
    self.scrollTrack,self.scrollTrackSlot=ui:rect(self.frame,SCROLL_X,BODY_TOP+4,SCROLL_W,BODY_HEIGHT-8,self.colors.track,8)
    self.scrollThumb,self.scrollThumbSlot=ui:rect(self.frame,SCROLL_X,BODY_TOP+4,SCROLL_W,80,self.colors.red,9)
    -- Footer status strip + bottom branding strip
    self.footer=ui:text(self.frame,"Sẵn sàng",28,798,740,24,16,self.colors.soft)
    local channel=ui:text(self.frame,brand.." • "..verTag.." • VN",820,798,432,24,16,self.colors.gold)
    ui:call(channel,"SetJustification",2)
    -- Top-left live FPS HUD (red, matching demo image)
    self.fpsHud=ui:text(self.app.root,"FPS: 60",20,14,160,28,18,self.colors.fpsRed)
    self.fpsHud.Slot:SetZOrder(100);ui:hiddenForLayout(self.fpsHud)
    -- Top-left glowing purple hexagonal floating launcher (84x84, matching demo image)
    self.launcher=ui:make("CanvasPanel");ui:place(self.app.root,self.launcher,24,52,84,84,100);ui:visibility(self.launcher,true,true)
    self.hexArt=self:artwork(ui,self.launcher,"cosmic_hex",0,0,84,84,1)
    self.launchButton=self:button(ui,self.launcher,"",0,0,84,84,function()self:setOpen(not self.open)end,false,false,{transparent=true})
    self.logoPlaceholder=ui:text(self.launcher,self:shortBrand(),16,28,52,28,18,self.colors.gold)
    ui:call(self.logoPlaceholder,"SetJustification",1)
    self.launchLogo=self:artwork(ui,self.launcher,"logo",20,20,44,44,8);self.launchLogo.fallback=self.logoPlaceholder
    ui:hiddenForLayout(self.launcher)
    -- Top-center compact player/bot counter pill (matching demo image)
    self.hudPill=ui:make("CanvasPanel");ui:place(self.app.root,self.hudPill,0,12,248,42,100);ui:visibility(self.hudPill,true,true)
    self.hudPillArt=self:artwork(ui,self.hudPill,"cosmic_hud_pill",0,0,248,42,1)
    self.counts=ui:text(self.hudPill,"NGƯỜI: 0  •  BOT: 0",10,9,228,26,18,self.colors.white)
    ui:call(self.counts,"SetJustification",1);self.counts.Slot:SetZOrder(4)
    ui:hiddenForLayout(self.hudPill)
    -- Bottom-right watermark (matching demo image)
    self.watermark=ui:text(self.app.root,brand.." • "..verTag.." • VN • ESP",0,0,360,28,17,self.colors.gold)
    ui:call(self.watermark,"SetJustification",2);self.watermark.Slot:SetZOrder(100);ui:hiddenForLayout(self.watermark)
    for _,tab in ipairs(TABS)do self.page=tab[1];self:buildPageNow()end
    self:switchPage("home");self:resetInput()
    self.prepared=true
end

function Menu:setOpen(value)
    self.open=value==true and self.ready==true
    self.widgets:visibility(self.frame,self.open,true)
end

function Menu:text(value,x,y,width,height,size,color)
    return self.pageWidgets:text(self.content,value,x,y,width,height,size or 19,color or self.colors.white)
end

function Menu:pageButton(label,x,y,width,height,callback,opts)
    -- x/y trong Canvas nội dung; hit rect được cập nhật cùng scroll offset.
    return self:button(self.pageWidgets,self.content,label,x,y,width,height,callback,true,true,opts)
end

local function formatNumber(value)
    return string.format("%.2f",value):gsub("0+$",""):gsub("%.$","")
end

function Menu:toggleTile(key,x,y,width,height,labelOverride)
    local settings=self.app.config.values
    local rarity=self.colors.rarity[key]
    local tile=self:pageButton(labelOverride or Settings.labels[key] or key,x,y,width,height or 44,function()
        Settings.assign(settings,key,not settings[key])
    end,{
        fontSize=19,circleCheck=true,transparent=true,dimWhenInactive=true,toggle=true,optionKey=key,
        activeAccent=rarity or self.colors.gold,idleAccent=rarity and self.colors.muted or self.colors.redDim,
        padX=10,
    })
    self.refreshers[#self.refreshers+1]=function()
        tile.optionActive=settings[key]==true
    end
    return tile
end

function Menu:choiceControl(key,x,y,width)
    local settings=self.app.config.values
    local ui=self.pageWidgets
    local label=self:text(Settings.labels[key] or key,x,y,width,24,18,self.colors.soft)
    ui:call(label,"SetAutoWrapText",false)
    local choices=Settings.choices[key]
    local gap=8
    local count=#choices
    local chipW=math.floor((width-gap*(count-1))/count)
    local chips={}
    for index,value in ipairs(choices)do
        local cx=x+(index-1)*(chipW+gap)
        local w=index==count and (x+width-cx) or chipW
        local caption=Settings.choiceLabels[value] or tostring(value)
        local chip=self:pageButton(caption,cx,y+28,w,40,function()
            Settings.assign(settings,key,value)
        end,{fontSize=count>5 and 18 or 19,dimWhenInactive=true,choice=true,optionKey=key,choiceValue=value,padX=6})
        chips[index]=chip
    end
    self.refreshers[#self.refreshers+1]=function()
        local current=settings[key]
        for _,chip in ipairs(chips)do chip.optionActive=chip.choiceValue==current end
    end
end

function Menu:numberControl(key,x,y,width)
    local settings=self.app.config.values
    local ui=self.pageWidgets
    local bounds=Settings.limits[key]
    local label=self:text(Settings.labels[key] or key,x,y,width-110,24,18,self.colors.soft)
    ui:call(label,"SetAutoWrapText",false)
    local valueText=self:text(formatNumber(settings[key]),x+width-110,y,110,24,19,self.colors.gold)
    ui:call(valueText,"SetJustification",2)
    local btnW,btnH=46,36
    self:pageButton("−",x,y+28,btnW,btnH,function()Settings.assign(settings,key,settings[key]-bounds[3])end,{fontSize=22,padX=4})
    self:pageButton("+",x+width-btnW,y+28,btnW,btnH,function()Settings.assign(settings,key,settings[key]+bounds[3])end,{fontSize=22,padX=4})
    local trackX,trackY,trackW,trackH=x+btnW+10,y+41,math.max(24,width-btnW*2-20),10
    -- Vùng kéo dùng cùng tọa độ nội dung như vạch vẽ; được tạo sẵn cho mọi tab.
    self.sliders[#self.sliders+1]={key=key,pageKey=self.page,x=trackX,y=trackY-13,w=trackW,h=36}
    ui:rect(self.content,trackX,trackY,trackW,trackH,self.colors.track,2)
    local _,fillSlot=ui:rect(self.content,trackX,trackY,4,trackH,self.colors.red,3)
    local _,pipSlot=ui:rect(self.content,trackX,trackY-2,5,trackH+4,self.colors.gold,4)
    local lastValue
    self.refreshers[#self.refreshers+1]=function()
        local current=settings[key]
        if current==lastValue then return end
        lastValue=current
        ui:setText(valueText,formatNumber(current))
        local span=math.max(1e-6,bounds[2]-bounds[1])
        local ratio=math.max(0,math.min(1,(current-bounds[1])/span))
        local fillW=math.max(4,math.floor(trackW*ratio+.5))
        ui:call(fillSlot,"SetSize",self.engine:vector2(fillW,trackH))
        ui:call(pipSlot,"SetPosition",self.engine:vector2(trackX+math.max(0,math.min(trackW-5,fillW-3)),trackY-2))
    end
end

function Menu:control(key,x,y,width)
    local settings=self.app.config.values
    if type(settings[key])=="boolean"then
        return self:toggleTile(key,x,y,width,44)
    elseif Settings.choices[key]then
        self:choiceControl(key,x,y,width)
    else
        self:numberControl(key,x,y,width)
    end
end

function Menu:sectionRows(keys,singleColumn)
    local settings=self.app.config.values
    local rows={};local index=1
    while index<=#keys do
        local key=keys[index]
        if type(settings[key])=="boolean"then
            local full=singleColumn or Settings.fullWidthToggles[key]==true
            local nextKey=keys[index+1]
            if not full and nextKey and type(settings[nextKey])=="boolean"and not Settings.fullWidthToggles[nextKey]then
                rows[#rows+1]={kind="pair",keys={key,nextKey},height=50}
                index=index+2
            else
                rows[#rows+1]={kind="toggle",key=key,height=48}
                index=index+1
            end
        elseif Settings.choices[key]then
            rows[#rows+1]={kind="choice",key=key,height=78}
            index=index+1
        else
            rows[#rows+1]={kind="number",key=key,height=74}
            index=index+1
        end
    end
    return rows
end

function Menu:sections(specifications)
    local gridCount=0
    for _,section in ipairs(specifications) do
        local opts=section[3] or {}
        if opts.fullWidth~=true then gridCount=gridCount+1 end
    end
    local colCount=specifications.columns or (gridCount>=3 and 3 or (gridCount==2 and 2 or 1))
    local columns={}
    for c=1,colCount do columns[c]=10 end
    local colX=colCount==3 and {6,410,814} or (colCount==2 and {6,610} or {6})
    local colW=colCount==3 and 392 or (colCount==2 and 590 or 1196)
    local firstGridY,lastGridY
    for _,section in ipairs(specifications) do
        local opts=section[3] or {}
        local fullWidth=colCount==1 or opts.fullWidth==true
        local column=1
        if not fullWidth then
            for c=2,colCount do if columns[c]<columns[column] then column=c end end
        end
        local x=fullWidth and 6 or colX[column]
        local width=fullWidth and 1196 or colW
        local y=columns[column]
        if fullWidth then
            y=columns[1]
            for c=2,colCount do if columns[c]>y then y=columns[c] end end
        end
        local rows=self:sectionRows(section[2],colCount==3 and not fullWidth)
        local height=54
        for _,item in ipairs(rows)do height=height+item.height end
        if fullWidth or colCount==1 then
            self:panel(self.pageWidgets,self.content,"cyber_card",x,y,width,height,0)
        end
        self:text(section[1],x+12,y+10,width-24,28,20,self.colors.white)
        self.pageWidgets:rect(self.content,x+12,y+40,42,2,self.colors.red,2)
        local cursor=y+50
        local innerX,innerW=x+8,width-16
        for _,item in ipairs(rows)do
            if item.kind=="pair"then
                local half=math.floor((innerW-10)/2)
                self:toggleTile(item.keys[1],innerX,cursor,half,42)
                self:toggleTile(item.keys[2],innerX+half+10,cursor,innerW-half-10,42)
            elseif item.kind=="toggle"then
                self:toggleTile(item.key,innerX,cursor,innerW,42)
            elseif item.kind=="choice"then
                self:choiceControl(item.key,innerX+4,cursor,innerW-8)
            else
                self:numberControl(item.key,innerX+4,cursor,innerW-8)
            end
            cursor=cursor+item.height
        end
        if fullWidth then
            local nextY=y+height+14
            for c=1,colCount do columns[c]=nextY end
        else
            if not firstGridY or y<firstGridY then firstGridY=y end
            if not lastGridY or (y+height)>lastGridY then lastGridY=y+height end
            columns[column]=y+height+14
        end
    end
    local maxH=columns[1]
    for c=2,colCount do if columns[c]>maxH then maxH=columns[c] end end
    if firstGridY and lastGridY and colCount>=2 then
        local divTop=firstGridY+4
        local divH=math.max(40,lastGridY-firstGridY-8)
        if colCount==3 then
            self.pageWidgets:rect(self.content,404,divTop,1,divH,self.colors.divider,1)
            self.pageWidgets:rect(self.content,808,divTop,1,divH,self.colors.divider,1)
        elseif colCount==2 then
            self.pageWidgets:rect(self.content,603,divTop,1,divH,self.colors.divider,1)
        end
    end
    return maxH+8
end

function Menu:home()
    self:panel(self.pageWidgets,self.content,"cyber_overview",6,6,1196,162,0)
    self.pageWidgets:rect(self.content,20,18,4,22,self.colors.red,2)
    self:text("TỔNG QUAN TRANG CHỦ",34,17,560,28,22,self.colors.white)
    local brand=self:brand()
    local ver=self:text(brand.." • "..self:versionTag(),820,19,362,24,17,self.colors.gold)
    self.pageWidgets:call(ver,"SetJustification",2)
    local cards={}
    for index,label in ipairs({"ESP","AIM","VẬT PHẨM","FPS"})do
        local x=20+(index-1)*294
        self:panel(self.pageWidgets,self.content,"cyber_stat",x,56,282,96,1)
        self:text(label,x+18,68,246,24,18,self.colors.soft)
        cards[index]=self:text("",x+18,102,246,34,22,self.colors.white)
    end
    self:artwork(self.pageWidgets,self.content,"cyber_core",6,182,586,412,1)
    self:artwork(self.pageWidgets,self.content,"logo",199,288,200,200,5)
    self:text(brand,26,196,520,30,24,self.colors.white)
    self:text("GIAO DIỆN ĐIỀU KHIỂN • COSMIC UI",26,558,520,24,16,self.colors.gold)
    self:panel(self.pageWidgets,self.content,"cyber_actions_panel",606,182,596,412,0)
    self.pageWidgets:rect(self.content,620,196,4,22,self.colors.red,2)
    self:text("THAO TÁC NHANH",634,195,520,28,22,self.colors.white)
    self.pageWidgets:rect(self.content,620,230,568,1,self.colors.divider,2)
    local function route(page)self:switchPage(page)end
    self:pageButton("CÀI ĐẶT VẼ",624,246,560,54,function()route("esp")end,{fontSize=20,accentBar=true})
    self:pageButton("CÀI ĐẶT VẬT PHẨM",624,312,560,54,function()route("items")end,{fontSize=20,accentBar=true})
    self:pageButton("QUẢN LÝ CẤU HÌNH",624,378,560,54,function()route("features")end,{fontSize=20,accentBar=true})
    self:toggleTile("hand_mode",624,444,560,54,"CHẾ ĐỘ HIỆN TAY")
    self:pageButton("ẨN CỬA SỔ NỔI",624,510,560,54,function()self:setOpen(false)end,{fontSize=20,accentBar=true})
    self:pageButton("LƯU CẤU HÌNH",6,608,388,48,function()
        self.app.config.onSync=function(_,msg)self.message=msg;self.messageAt=self.app.clock end
        local ok,message=self.app.config:save();self.message=message or (ok and "Đã lưu cấu hình"or "Lưu thất bại")
    end,{fontSize=19})
    self:pageButton("TẢI CẤU HÌNH",410,608,388,48,function()
        self.app.config.onSync=function(_,msg)self.message=msg;self.messageAt=self.app.clock end
        local ok,message=self.app.config:load();self.message=message or (ok and "Đã tải cấu hình"or "Tải thất bại")
    end,{fontSize=19})
    self:pageButton("KHÔI PHỤC SKIN",814,608,388,48,function()
        local _,message=self.app.skins:restore(self.app.snapshot,true,false);self.message=message
    end,{fontSize=19})
    self.refreshers[#self.refreshers+1]=function()
        local settings=self.app.config.values;local enabled=0
        for _,key in ipairs({"ray","box","health","skeleton","name","distance","team","weapon","helmet","armor","backpack","operator","corpse","radar"})do
            if settings[key]then enabled=enabled+1 end
        end
        self.pageWidgets:setText(cards[1],settings.esp and(enabled.." MỤC BẬT")or "ĐÃ TẮT")
        self.pageWidgets:textColor(cards[1],settings.esp and self.colors.gold or self.colors.muted)
        local aimOn=settings.aim or settings.homing
        self.pageWidgets:setText(cards[2],aimOn and "ĐANG BẬT"or "ĐÃ TẮT")
        self.pageWidgets:textColor(cards[2],aimOn and self.colors.gold or self.colors.muted)
        self.pageWidgets:setText(cards[3],settings.loot and "ĐANG BẬT"or "ĐÃ TẮT")
        self.pageWidgets:textColor(cards[3],settings.loot and self.colors.gold or self.colors.muted)
        self.pageWidgets:setText(cards[4],settings.fps.." FPS")
        self.pageWidgets:textColor(cards[4],self.colors.gold)
    end
    return 668
end

function Menu:pasteId()
    local clipboard=self.engine:resolve("ULuaExtension") or self.engine:resolve("LuaExtension")
    local text=self.engine:staticValue(clipboard,"GetFromClipboard")
    if type(text)~="string"then text=self.engine:text(text)end
    if type(text)=="string" then
        text=text:match("^%s*(.-)%s*$")
        if text:match("^%d+$") and #text<=19 then self.idText=text;return end
    end
    self.message="Clipboard chưa có ID hợp lệ"
end

function Menu:skinsPage()
    local ui=self.pageWidgets;local rows={};local tabButtons={};local tierButtons={};local variantRows={};local patternButtons={}
    -- 2 tab chính: VŨ KHÍ (gộp Súng + Dao tự nhận theo đồ đang cầm) và NHÂN VẬT tách riêng
    for i,entry in ipairs({{"weapon","VŨ KHÍ (SÚNG & DAO)"},{"character","NHÂN VẬT"}})do
        tabButtons[i]=self:pageButton(entry[2],6+(i-1)*606,8,590,48,function()
            self.skinTab=entry[1];self.skinPage=1;self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=20,accentBar=true,dimWhenInactive=true})
        tabButtons[i].tabKey=entry[1]
    end
    -- Cột trái: Danh mục skin + tab chia Skin thường / Skin đặc biệt
    self:panel(ui,self.content,"cyber_card",6,68,600,590,0)
    ui:rect(self.content,22,81,4,22,self.colors.red,2)
    ui:rect(self.content,20,112,572,1,self.colors.divider,2)
    self:text("DANH MỤC SKIN",36,80,540,28,20,self.colors.white)
    local contextText=self:text("Đang chờ nhân vật/vũ khí",22,120,568,24,15,self.colors.gold)
    for i,entry in ipairs({{"normal","SKIN THƯỜNG"},{"special","SKIN ĐẶC BIỆT"}})do
        tierButtons[i]=self:pageButton(entry[2],22+(i-1)*290,150,278,38,function()
            if self.skinTab~="weapon"then return end
            self.skinTier=entry[1];self.skinPage=1;self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=16,accentBar=true,dimWhenInactive=true,padX=8})
        tierButtons[i].tierKey=entry[1]
    end
    for i=1,6 do
        local row={}
        local ry=198+(i-1)*64
        row.button=self:pageButton("CHỌN SKIN",22,ry,568,40,function()
            if not row.record then return end
            local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,row.record.id)
            self.message=result
            if ok then self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)end
        end,{fontSize=17,accentBar=true,dimWhenInactive=true,padX=12})
        row.id=self:text("",32,ry+42,548,18,14,self.colors.muted)
        rows[i]=row
    end
    self:pageButton("TRANG TRƯỚC",22,596,192,44,function()
        self.skinPage=math.max(1,self.skinPage-1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=16,padX=6})
    local pager=self:text("1 / 1",224,606,164,26,19,self.colors.gold)
    ui:call(pager,"SetJustification",1)
    self:pageButton("TRANG SAU",398,596,192,44,function()
        self.skinPage=math.min(self.skinPages or 1,self.skinPage+1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=16,padX=6})
    -- Cột phải (ngang hàng chọn skin): Skin riêng / Biến thể của đúng skin đang chọn + Seed / Độ mòn
    self:panel(ui,self.content,"cyber_card",618,68,584,590,0)
    ui:rect(self.content,634,81,4,22,self.colors.red,2)
    ui:rect(self.content,632,112,556,1,self.colors.divider,2)
    self:text("SKIN RIÊNG / BIẾN THỂ",648,80,520,28,20,self.colors.white)
    local variantStatus=self:text("Chọn 1 skin đặc biệt để chọn skin riêng",634,120,552,24,15,self.colors.gold)
    for i=1,6 do
        local vrow={}
        vrow.button=self:pageButton("—",634,150+(i-1)*50,552,42,function()
            if not vrow.entry then return end
            self:selectSpecialVariant(vrow.entry)
            self.skinRefreshKey=nil;self.skinRefresher(true)
        end,{fontSize=17,accentBar=true,dimWhenInactive=true,padX=12})
        variantRows[i]=vrow
    end
    local variantPrev=self:pageButton("MẪU TRƯỚC",634,456,184,38,function()
        self.variantPage=math.max(1,(self.variantPage or 1)-1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=15,padX=6})
    local variantPager=self:text("1 / 1",826,464,168,24,18,self.colors.gold)
    ui:call(variantPager,"SetJustification",1)
    local variantNext=self:pageButton("MẪU SAU",1002,456,184,38,function()
        self.variantPage=math.min(self.variantPages or 1,(self.variantPage or 1)+1);self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=15,padX=6})
    patternButtons[#patternButtons+1]=variantPrev
    patternButtons[#patternButtons+1]=variantNext
    patternButtons[#patternButtons+1]=self:pageButton("MẪU MÀU TIẾP",634,504,270,38,function()
        if self.skinCategory~="character"then self:nextVariant("color");self.skinRefreshKey=nil;self.skinRefresher(true)end
    end,{fontSize=15,padX=6})
    patternButtons[#patternButtons+1]=self:pageButton("MẪU GẠCH TIẾP",916,504,270,38,function()
        if self.skinCategory~="character"then self:nextVariant("mystical");self.skinRefreshKey=nil;self.skinRefresher(true)end
    end,{fontSize=15,padX=6})
    for i,entry in ipairs({{"SEED −","seed",-1},{"SEED +","seed",1},{"ĐỘ MÒN −","wear",-.1},{"ĐỘ MÒN +","wear",.1}})do
        patternButtons[#patternButtons+1]=self:pageButton(entry[1],634+(i-1)*140,554,132,40,function()
            if self.skinCategory~="character"then self:adjustSkin(entry[2],entry[3]);self.skinRefreshKey=nil;self.skinRefresher(true)end
        end,{fontSize=14,padX=4})
    end
    -- Khung dưới: Điều khiển nhập ID, khôi phục, bàn phím số và tự áp dụng
    self:panel(ui,self.content,"cyber_card",6,672,1196,308,0)
    ui:rect(self.content,22,685,4,22,self.colors.red,2)
    ui:rect(self.content,20,714,1168,1,self.colors.divider,2)
    self:text("ĐIỀU KHIỂN & NHẬP ID",36,684,560,26,19,self.colors.white)
    ui:rect(self.content,22,726,568,44,self.colors.track,2)
    local idLabel=self:text("ID nhập: ",34,736,544,26,18,self.colors.gold)
    self.refreshers[#self.refreshers+1]=function()ui:setText(idLabel,"ID nhập: "..self.idText)end
    self:pageButton("DÁN ID",22,780,278,42,function()self:pasteId()end,{fontSize=17})
    self:pageButton("ÁP DỤNG ID",312,780,278,42,function()
        local ok,result=self.app.skins:select(self.app.snapshot,self.skinCategory,self.idText)
        self.message=result;if ok then self.variantPage=1;self.skinRefreshKey=nil;self.skinRefresher(true)end
    end,{fontSize=17})
    self:pageButton("KHÔI PHỤC",22,832,278,42,function()
        local _,result=self.app.skins:restore(self.app.snapshot,false,false,self.skinCategory)
        self.message=result;self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=17})
    self:pageButton("KHÔI PHỤC TẤT CẢ",312,832,278,42,function()
        local _,result=self.app.skins:restore(self.app.snapshot,true,false)
        self.message=result;self.skinRefreshKey=nil;self.skinRefresher(true)
    end,{fontSize=17})
    self:toggleTile("skin_auto_apply",22,886,568,46)
    for i,key in ipairs({"1","2","3","4","5","6","7","8","9","XÓA","0","⌫"})do
        self:pageButton(key,618+((i-1)%3)*192,726+math.floor((i-1)/3)*54,182,46,function()
            if key=="XÓA"then self.idText=""elseif key=="⌫"then self.idText=self.idText:sub(1,-2)
            elseif #self.idText<19 then self.idText=self.idText..key end
        end,{fontSize=19,padX=4})
    end
    self.skinRefresher=function(force)
        local snapshot=self.app.skins:menuContext(self.app.snapshot)
        local isCharacter=self.skinTab=="character"
        local owner=snapshot and(isCharacter and snapshot.heroId or snapshot.weaponId)
        local category=isCharacter and "character" or (owner and self.app.catalog:weaponCategory(owner) or "gun")
        self.skinCategory=category
        local saved=owner and self.app.config.skins[category][tostring(owner)]
        local savedSig=saved and(tostring(saved.id)..":"..tostring(saved.color or 0)..":"..tostring(saved.mystical or 0)) or "none"
        local key=table.concat({self.skinTab,self.skinTier,category,tostring(owner),tostring(self.app.catalog.revision),
            tostring(self.app.config.revision),tostring(self.skinPage),tostring(self.variantPage),savedSig},":")
        if not force and self.skinRefreshKey==key then return end
        self.skinRefreshKey=key
        local list,message,normalCount,specialCount={},nil,0,0
        if isCharacter then
            if owner then list,message=self.app.catalog:forOwner("character",owner)end
            list=list or {}
        else
            list,category,normalCount,specialCount,message=self.app.catalog:weaponSkinsForHeld(owner,self.skinTier)
            self.skinCategory=category
            saved=owner and self.app.config.skins[category][tostring(owner)]
        end
        self.skinOwner=owner
        self.skinPages=math.max(1,math.ceil(#list/6));self.skinPage=math.max(1,math.min(self.skinPages,self.skinPage))
        if isCharacter then
            ui:setText(contextText,message or("Nhân vật ID "..tostring(owner or "Đang chờ").." • "..#list.." skin"))
        else
            local heldKind=category=="knife" and "Dao / Cận chiến" or "Súng"
            local heldName=owner and self.app.catalog:itemName(owner) or ""
            local prefix=heldName~="" and (heldName.." ("..heldKind..")") or (heldKind.." "..tostring(owner or "Chưa cầm"))
            ui:setText(contextText,message or("Đang cầm: "..prefix.." • "..normalCount.." thường | "..specialCount.." đặc biệt"))
        end
        ui:setText(pager,self.skinPage.." / "..self.skinPages)
        for _,button in ipairs(tabButtons)do button.optionActive=button.tabKey==self.skinTab end
        for _,button in ipairs(tierButtons)do
            button.disabled=isCharacter
            ui:call(button.button,"SetIsEnabled",not isCharacter)
            ui:visibility(button.button,not isCharacter,true)
            button.optionActive=not isCharacter and button.tierKey==self.skinTier
        end
        for _,button in ipairs(patternButtons)do
            button.disabled=isCharacter;ui:call(button.button,"SetIsEnabled",not isCharacter)
        end
        for i,row in ipairs(rows)do
            local record=list[(self.skinPage-1)*6+i];row.record=record
            row.button.disabled=record==nil
            ui:call(row.button.button,"SetIsEnabled",record~=nil)
            row.button.optionActive=record~=nil and saved~=nil and saved.id==record.id
            ui:setText(row.button.text,record and((row.button.optionActive and "ĐÃ CHỌN | "or "CHỌN | ")..record.name)or "—")
            local sub=""
            if record then
                sub="ID "..record.id
                if record.special and (record.variantCount or 0)>0 then sub=sub.." • "..record.variantCount.." skin riêng"
                elseif record.special then sub=sub.." • Skin đặc biệt" end
            end
            ui:setText(row.id,sub)
        end
        -- Nạp danh sách skin riêng chỉ của đúng skin thuộc vũ khí đang cầm (không hiển thị tổng)
        local subList={}
        local activeRecord=not isCharacter and owner and saved and self.app.catalog:find(category,saved.id,owner) or nil
        if activeRecord then
            local rawVariants=self.app.catalog:variants("all",activeRecord.id) or {}
            if #rawVariants>0 then
                subList[1]={kind="default",id=0,name="MẶC ĐỊNH (Bản gốc skin)"}
                for _,v in ipairs(rawVariants)do subList[#subList+1]=v end
            end
        end
        self.variantPages=math.max(1,math.ceil(#subList/6))
        self.variantPage=math.max(1,math.min(self.variantPages,self.variantPage or 1))
        ui:setText(variantPager,self.variantPage.." / "..self.variantPages)
        if isCharacter then
            ui:setText(variantStatus,"Tab NHÂN VẬT không có skin riêng vũ khí")
        elseif not saved then
            ui:setText(variantStatus,"Chọn 1 skin ở mục SKIN ĐẶC BIỆT để hiển thị các skin riêng")
        elseif #subList==0 then
            ui:setText(variantStatus,(activeRecord and activeRecord.name or ("Skin "..saved.id)).." • Không có skin riêng đi kèm")
        else
            ui:setText(variantStatus,(activeRecord and activeRecord.name or ("Skin "..saved.id)).." • "..(#subList-1).." skin riêng (chạm để đổi ngay)")
        end
        for i,vrow in ipairs(variantRows)do
            local entry=subList[(self.variantPage-1)*6+i]
            vrow.entry=entry
            vrow.button.disabled=isCharacter or entry==nil
            ui:call(vrow.button.button,"SetIsEnabled",not vrow.button.disabled)
            local isActive=false
            if entry and saved then
                if entry.kind=="default" then isActive=(saved.color or 0)==0 and (saved.mystical or 0)==0
                elseif entry.kind=="color" then isActive=(saved.color or 0)==entry.id
                elseif entry.kind=="mystical" then isActive=(saved.mystical or 0)==entry.id end
            end
            vrow.button.optionActive=isActive
            local label="—"
            if entry then
                if entry.kind=="default" then label=entry.name
                elseif entry.kind=="color" then label="MÀU | "..entry.name
                else label="ĐẶC BIỆT | "..entry.name end
            end
            ui:setText(vrow.button.text,label)
        end
        ui:flushFits(32)
    end
    self.skinRefresher(true)
    return 994
end

function Menu:selectSpecialVariant(entry)
    local snapshot=self.app.skins:menuContext(self.app.snapshot)
    local owner=snapshot and snapshot.weaponId
    local category=self.skinCategory
    local selected=owner and self.app.config.skins[category][tostring(owner)]
    if not selected then self.message="Chọn skin đặc biệt trước khi chọn skin riêng";return end
    local parameters={color=0,mystical=0,seed=selected.seed,wear=selected.wear}
    if entry.kind=="color" then parameters.color=entry.id
    elseif entry.kind=="mystical" then parameters.mystical=entry.id end
    local _,message=self.app.skins:select(snapshot,category,selected.id,parameters)
    self.message=message
end

function Menu:adjustSkin(field,delta)
    local snapshot=self.app.snapshot
    local owner=snapshot and snapshot.weaponId
    local selected=owner and self.app.config.skins[self.skinCategory][tostring(owner)]
    if not selected then self.message="Chọn skin trước khi sửa tham số";return end
    local parameters={color=selected.color,mystical=selected.mystical,seed=selected.seed,wear=selected.wear}
    parameters[field]=(parameters[field] or 0)+delta
    local _,message=self.app.skins:select(snapshot,self.skinCategory,selected.id,parameters)
    self.message=message
end

function Menu:nextVariant(kind)
    local snapshot=self.app.snapshot
    local owner=snapshot and snapshot.weaponId
    local selected=owner and self.app.config.skins[self.skinCategory][tostring(owner)]
    if not selected then self.message="Chọn skin trước khi chọn mẫu";return end
    local list=self.app.catalog:variants(kind,selected.id) or {}
    if #list==0 then self.message="Chưa có danh mục mẫu của skin này";return end
    local nextIndex=1
    for index,entry in ipairs(list) do if entry.id==selected[kind] then nextIndex=index%#list+1 end end
    local parameters={color=0,mystical=0,seed=selected.seed,wear=selected.wear}
    parameters[kind]=list[nextIndex].id
    local _,message=self.app.skins:select(snapshot,self.skinCategory,selected.id,parameters)
    self.message=message
end

function Menu:buildPage()
    self.pendingRebuild=false
    self:switchPage(self.page)
end
function Menu:switchPage(key)
    local previous=self.pages[self.visiblePage or self.page]
    if previous then previous.scrollOffset=self.scrollOffset or 0 end
    for name,state in pairs(self.pages)do
        if name~=key then
            if self.ready then state.widgets:visibility(state.content,false)else state.widgets:hiddenForLayout(state.content)end
        end
    end
    self.page=key;self.visiblePage=key
    local state=self.pages[key];if not state then return end
    self.pageWidgets,self.content,self.contentSlot=state.widgets,state.content,state.slot
    self.refreshers,self.pageArt=state.refreshers,state.art
    self.contentHeight,self.scrollMax=state.height,state.max
    self.scrollOffset=state.scrollOffset or 0;self.pendingScroll=self.scrollOffset;self.scrollApplied=nil
    if self.ready then state.widgets:visibility(state.content,true,true)
    else state.widgets:hiddenForLayout(state.content)end
    self.widgets:setText(self.subtitle,SUBTITLES[key] or "TRANG CHỦ")
    if state.refreshSkin then state.refreshSkin(true)end
    for _,refresh in ipairs(state.refreshers)do refresh()end
end
function Menu:buildPageNow()
    self.pendingRebuild=false
    if self.pages[self.page]then self:switchPage(self.page);return end
    self.refreshers={};self.pageArt={};self.pageWidgets=Widgets.new(self.engine);self.buildingPageWidgets=self.pageWidgets
    self.content=self.pageWidgets:make("CanvasPanel")
    self.contentSlot=self.pageWidgets:place(self.body,self.content,0,0,BODY_WIDTH,1,1)
    self.pageWidgets:hiddenForLayout(self.content)
    local height
    if self.page=="home"then height=self:home()
    elseif self.page=="skins"then height=self:skinsPage()
    else height=self:sections(Settings.sections[self.page]or{})end
    self.contentHeight=height or BODY_HEIGHT
    self.pageWidgets:call(self.contentSlot,"SetSize",self.engine:vector2(BODY_WIDTH,self.contentHeight))
    self.pages[self.page]={widgets=self.pageWidgets,content=self.content,slot=self.contentSlot,
        height=self.contentHeight,max=math.max(0,self.contentHeight-BODY_HEIGHT),scrollOffset=0,
        refreshers=self.refreshers,art=self.pageArt,refreshSkin=self.page=="skins"and self.skinRefresher or nil}
    self.buildingPageWidgets=nil
end
function Menu:preflight()
    self:refreshArt();self.widgets:flushFits(32)
    assert(not self.widgets.textError,self.widgets.textError)
    local complete=next(self.widgets.fitRequests)==nil
    for _,state in pairs(self.pages)do
        state.widgets:flushFits(24)
        assert(not state.widgets.textError,state.widgets.textError)
        if next(state.widgets.fitRequests)then complete=false end
        for _,entry in ipairs(state.art)do if not entry.applied and not entry.failed and not self.app.resources.errors[entry.name]then complete=false end end
    end
    for _,entry in ipairs(self.art)do if not entry.applied and not entry.failed and not self.app.resources.errors[entry.name]then complete=false end end
    if not complete then return false end
    self.ready=true
    self.app.widgets:visibility(self.app.root,true,true)
    self.widgets:visibility(self.launcher,true,true)
    self.widgets:visibility(self.fpsHud,true,false)
    self.widgets:visibility(self.hudPill,true,false)
    self.widgets:visibility(self.watermark,true,false)
    self:switchPage(self.page)
    return true
end

function Menu:setScroll(value)
    self.pendingScroll=math.max(0,math.min(self.scrollMax or 0,tonumber(value)or 0))
end
function Menu:applyScroll()
    local value=self.pendingScroll or self.scrollOffset or 0;self.pendingScroll=nil;self.scrollOffset=value
    if self.scrollApplied~=value or self.scrollAppliedMax~=self.scrollMax then
        self.scrollApplied=value;self.scrollAppliedMax=self.scrollMax
        self.pageWidgets:call(self.contentSlot,"SetPosition",self.engine:vector2(0,-value))
        local trackH=BODY_HEIGHT-8
        local max=self.scrollMax or 0;local height=math.max(48,trackH*BODY_HEIGHT/math.max(BODY_HEIGHT,self.contentHeight or BODY_HEIGHT))
        local offset=max>0 and value/max*(trackH-height)or 0
        self.thumbHeight=height
        self.widgets:call(self.scrollThumbSlot,"SetPosition",self.engine:vector2(SCROLL_X,BODY_TOP+4+offset))
        self.widgets:call(self.scrollThumbSlot,"SetSize",self.engine:vector2(SCROLL_W,height))
        self.widgets:visibility(self.scrollTrack,max>0,false);self.widgets:visibility(self.scrollThumb,max>0,false)
    end
end
function Menu:beginGesture(x,y)
    if self.building or not self.scale then return end
    local lb=self.launchButton
    if lb and lb.rect and lb.rect.w and lb.rect.w>0 then
        local r=lb.rect
        if x>=r.x and x<=r.x+r.w and y>=r.y and y<=r.y+r.h then
            local offsetX,offsetY=x-r.x,y-r.y
            return{update=function(px,py)
                local proj=self.app.projection
                local minX=proj.originX+4*self.scale
                local minY=proj.originY+4*self.scale
                local maxX=math.max(minX,proj.originX+proj.width-r.w-4*self.scale)
                local maxY=math.max(minY,proj.originY+proj.height-r.h-4*self.scale)
                self.launchLeft=math.max(minX,math.min(maxX,px-offsetX))
                self.launchTop=math.max(minY,math.min(maxY,py-offsetY))
                self.launchDragged=true
                r.x=self.launchLeft;r.y=self.launchTop
                self.widgets:call(self.launcher.Slot,"SetPosition",self.engine:vector2(self.launchLeft,self.launchTop))
            end}
        end
    end
    if not self.open then return end
    local left=self.left+BODY_LEFT*self.scale;local top=self.top+BODY_TOP*self.scale
    local width,height=BODY_WIDTH*self.scale,BODY_HEIGHT*self.scale
    if x<left or x>self.left+(SCROLL_X+SCROLL_W+10)*self.scale or y<top or y>top+height then return end
    -- Thanh chỉnh bắt ngang trước thao tác cuộn dọc, kể cả trang không cần cuộn.
    for _,slider in ipairs(self.sliders)do
        if slider.pageKey==self.page then
            local sx=self.left+(BODY_LEFT+slider.x)*self.scale
            local sy=self.top+(BODY_TOP+slider.y-(self.scrollOffset or 0))*self.scale
            if x>=sx and x<=sx+slider.w*self.scale and y>=sy and y<=sy+slider.h*self.scale then
                local page=self.page;local bounds=Settings.limits[slider.key]
                return{immediate=true,update=function(px)
                    if not self.open or self.page~=page or self.building then return end
                    local ratio=math.max(0,math.min(1,(px-sx)/(slider.w*self.scale)))
                    local raw=bounds[1]+ratio*(bounds[2]-bounds[1])
                    local value=bounds[1]+math.floor((raw-bounds[1])/bounds[3]+.5+1e-9)*bounds[3]
                    Settings.assign(self.app.config.values,slider.key,value)
                end}
            end
        end
    end
    if (self.scrollMax or 0)<=0 then return end
    local start=self.pendingScroll or self.scrollOffset or 0
    if x>=self.left+(SCROLL_X-14)*self.scale then
        local thumb=(self.thumbHeight or 48)*self.scale
        return{immediate=true,update=function(_,py)
            self:setScroll((py-top-thumb/2)/math.max(1,height-thumb)*self.scrollMax)
        end}
    end
    return{update=function(_,py)self:setScroll(start+(y-py)/self.scale)end}
end

function Menu:resize()
    local projection=self.app.projection
    self.scale=math.min(projection.width*.56/1280,projection.height*.78/850)
    self.left=projection.originX+(projection.width-1280*self.scale)/2
    self.top=projection.originY+(projection.height-850*self.scale)/2
    if self.layoutScale==self.scale and self.layoutLeft==self.left and self.layoutTop==self.top then return end
    self.layoutScale,self.layoutLeft,self.layoutTop=self.scale,self.left,self.top
    self.widgets:call(self.frame,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.frame,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.frame.Slot,"SetPosition",self.engine:vector2(self.left,self.top))
    -- Top-left live FPS HUD
    self.widgets:call(self.fpsHud,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.fpsHud,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.fpsHud.Slot,"SetPosition",self.engine:vector2(projection.originX+20*self.scale,projection.originY+14*self.scale))
    -- Draggable glowing purple hexagonal launcher (defaults top-left below FPS)
    if self.launchDragged and self.launchLeft and self.launchTop then
        local w=84*self.scale
        local minX=projection.originX+4*self.scale
        local minY=projection.originY+4*self.scale
        local maxX=math.max(minX,projection.originX+projection.width-w-4*self.scale)
        local maxY=math.max(minY,projection.originY+projection.height-w-4*self.scale)
        self.launchLeft=math.max(minX,math.min(maxX,self.launchLeft))
        self.launchTop=math.max(minY,math.min(maxY,self.launchTop))
    else
        self.launchLeft=projection.originX+24*self.scale;self.launchTop=projection.originY+48*self.scale
    end
    self.widgets:call(self.launcher,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.launcher,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.launcher.Slot,"SetPosition",self.engine:vector2(self.launchLeft,self.launchTop))
    -- Top-center player/bot counter pill
    local pillLeft=projection.originX+(projection.width-248*self.scale)/2
    self.widgets:call(self.hudPill,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.hudPill,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.hudPill.Slot,"SetPosition",self.engine:vector2(pillLeft,projection.originY+12*self.scale))
    -- Bottom-right brand watermark
    self.widgets:call(self.watermark,"SetRenderTransformPivot",self.engine:vector2(0,0))
    self.widgets:call(self.watermark,"SetRenderScale",self.engine:vector2(self.scale,self.scale))
    self.widgets:call(self.watermark.Slot,"SetPosition",self.engine:vector2(
        projection.originX+projection.width-376*self.scale,
        projection.originY+projection.height-36*self.scale))
end

function Menu:updateHud(delta)
    self.fpsAccum=(self.fpsAccum or 0)+(delta>0 and delta or 0)
    self.fpsFrames=(self.fpsFrames or 0)+1
    if self.fpsAccum>=.25 then
        local fps=math.max(1,math.min(999,math.floor(self.fpsFrames/self.fpsAccum+.5)))
        if self.lastFpsShown~=fps then
            self.lastFpsShown=fps
            self.widgets:setText(self.fpsHud,"FPS: "..fps)
        end
        self.fpsAccum,self.fpsFrames=0,0
    end
    local counts="NGƯỜI: "..self.app.esp.humans.."  •  BOT: "..self.app.esp.bots
    if self.lastCountsShown~=counts then
        self.lastCountsShown=counts
        self.widgets:setText(self.counts,counts)
    end
    local cfg=self.app.config.values
    local modeTag=(cfg.aim or cfg.homing) and "AIM" or (cfg.esp and "ESP" or "VN")
    local wm=self:brand().." • "..self:versionTag().." • VN • "..modeTag
    if self.lastWatermarkShown~=wm then
        self.lastWatermarkShown=wm
        self.widgets:setText(self.watermark,wm)
    end
end

function Menu:tick(delta)
    if not self.active then return end
    if self.buildCo then if not self:buildStep()then return end end
    if not self.ready and not self:preflight()then return end
    local pending=self.actions;self.actions={}
    for index=1,math.min(4,#pending) do
        local ok,message=pcall(pending[index])
        if not ok then self.message=tostring(message);self.app.lastError=tostring(message) end
    end
    if #pending>0 and self.message then self.messageAt=self.app.clock end
    if self.messageAt and self.app.clock-self.messageAt>5 then self.message=nil;self.messageAt=nil end
    if #pending>4 then for index=5,#pending do self.actions[#self.actions+1]=pending[index] end end
    if self.open and self.page=="skins"then self.skinRefresher()end
    if self.pendingRebuild then self:buildPage()end
    self:resize()
    self:updateHud(delta)
    if not self.open then
        -- Tối ưu hiệu năng khi đóng menu: chỉ cập nhật nút nổi + HUD ngoài, bỏ qua 150+ widget đang ẩn.
        local lb=self.launchButton
        if lb then
            lb.rect.x=self.launchLeft;lb.rect.y=self.launchTop
            lb.rect.w=lb.w*self.scale;lb.rect.h=lb.h*self.scale
        end
        if self.input then self.input.tick(delta) end
        if self.launchLogo.applied then self.logo=self.launchLogo.image end
        return
    end
    self:applyScroll();local scroll=self.scrollOffset or 0
    for _,entry in ipairs(self.targets) do
        if entry==self.launchButton then
            entry.rect.x=self.launchLeft;entry.rect.y=self.launchTop
        elseif entry.scrolling then
            entry.rect.x=self.left+(BODY_LEFT+entry.x)*self.scale
            entry.rect.y=self.top+(BODY_TOP+entry.y-scroll)*self.scale
        else
            entry.rect.x=self.left+entry.x*self.scale
            entry.rect.y=self.top+entry.y*self.scale
        end
        entry.rect.w=entry.w*self.scale;entry.rect.h=entry.h*self.scale
    end
    if self.input then self.input.tick(delta) end
    self.phase=(self.phase+delta*.35)%1
    for _,entry in ipairs(self.targets)do
        if entry~=self.launchButton then
            local active=(entry.navKey==self.page or entry.hover or entry.optionActive)==true
            if entry.lit~=active then
                if not entry.transparent and not entry.circleCheck then
                    entry.widgets:tintPanel(entry.face,active and self.colors.red or self.colors.button)
                end
                if entry.accentBar then
                    entry.widgets:call(entry.accentBar,"SetBrushColor",active and entry.activeAccent or entry.idleAccent)
                end
                if entry.underlineBar then
                    entry.widgets:visibility(entry.underlineBar,active,false)
                end
                if entry.dimWhenInactive then
                    local onColor=(entry.circleCheck and entry.activeAccent and entry.activeAccent~=self.colors.gold) and entry.activeAccent or self.colors.white
                    entry.widgets:textColor(entry.text,active and onColor or self.colors.soft)
                end
                entry.lit=active
            end
            if entry.circleCheck then
                entry.checkOnArt.wanted=active==true
                entry.checkOffArt.wanted=not active
                entry.widgets:visibility(entry.checkOnArt.image,entry.checkOnArt.applied and active,false)
                entry.widgets:visibility(entry.checkOffArt.image,entry.checkOffArt.applied and not active,false)
            elseif not entry.transparent then
                entry.normalArt.wanted=not active or not entry.activeArt.applied;entry.activeArt.wanted=active==true
                entry.widgets:visibility(entry.normalArt.image,entry.normalArt.applied and entry.normalArt.wanted,false)
                entry.widgets:visibility(entry.activeArt.image,entry.activeArt.applied and entry.activeArt.wanted,false)
            end
        end
    end
    -- Twinkle cosmic starfield & animate subtle diagonal shooting star
    local t=self.app.clock or 0
    if self.stars then
        for _,star in ipairs(self.stars)do
            local a=.20+.55*(.5+.5*math.sin(t*2.1+star.phase*6.28))
            self.widgets:call(star.widget,"SetRenderOpacity",a)
        end
    end
    if self.meteorSlot then
        local mp=(t*.18)%1
        self.widgets:call(self.meteorSlot,"SetPosition",self.engine:vector2(790-mp*130,490+mp*105))
        self.widgets:call(self.meteor,"SetRenderOpacity",math.sin(mp*math.pi)*.80)
    end
    self.widgets:call(self.scanSlot,"SetPosition",self.engine:vector2(BODY_LEFT,BODY_TOP+(BODY_HEIGHT-4)*self.phase))
    for _,refresh in ipairs(self.refreshers) do refresh() end
    local status="SẴN SÀNG // "..self:brand().." "..self:versionTag()
    if self.page=="skins"then status=self.app.skins.status
    elseif self.page=="fps"then status=self.app.camera.status
    elseif not self.app.snapshot and self.page~="home"then status=self.app.contextError or "Đang chờ nhân vật"
    elseif self.page=="esp"then status=self.app.esp.status
    elseif self.page=="items"then status=self.app.items.status
    elseif self.page=="aim"then status=self.app.config.values.homing and self.app.aim.homingStatus or self.app.aim.status
    elseif self.page=="features"then status=self.app.weapons.status.." | "..self.app.characters.status end
    self.widgets:setText(self.footer,self.message or status)
    self:refreshArt()
    self.widgets:flushFits(8);if self.pageWidgets then self.pageWidgets:flushFits(10)end
    if self.launchLogo.applied then self.logo=self.launchLogo.image end
end

function Menu:stop()
    self.active=false;self.buildCo=nil;self.engine.buildYield=nil
    if self.input then self.input.stop() end
    if self.buildingPageWidgets then self.buildingPageWidgets:destroy();self.buildingPageWidgets=nil end
    for _,state in pairs(self.pages)do state.widgets:destroy()end
    self.pages={}
    self.widgets:destroy();self.actions={};self.targets={};self.sliders={}
end
return Menu

end

-- ===== MODULE: nvhmod.ui.renderer =====
loaders["nvhmod.ui.renderer"]=function(require)
local _ENV=environment
local Renderer={}
Renderer.__index=Renderer
function Renderer.new(widgets,root)
    return setmetatable({widgets=widgets,engine=widgets.engine,root=root,pools={line={},text={},rect={}},used={},created=0,labelRects={}},Renderer)
end
function Renderer:beginFrame()
    self.used={line=0,text=0,rect=0};self.created=0;self.labelRects={};self.labelsSkipped=0
end
function Renderer:acquire(kind)
    local index=self.used[kind]+1;self.used[kind]=index
    if index>1400 then return nil end
    local pool=self.pools[kind]
    local item=pool[index]
    if not item then
        if self.created>=8 then return nil end
        self.created=self.created+1
        local widget=self.widgets:make(kind=="text" and "TextBlock" or "Border")
        local slot=self.widgets:place(self.root,widget,0,0,1,1,kind=="text" and 4 or 2)
        self.widgets:visibility(widget,true,false)
        if kind~="text"then
            local margin=self.engine:resolve("Margin")or self.engine:read(self.engine.environment,"FMargin")
            if margin then local ok,value=pcall(margin,0,0,0,0);if ok then self.widgets:call(widget,"SetPadding",value) end end
        else
            self.widgets:call(widget,"SetAutoWrapText",false)
            self.widgets:call(widget,"SetClipping",1)
            self.widgets:call(widget,"SetRenderTransformPivot",self.engine:vector2(.5,0))
            self.widgets:call(widget,"SetRenderScale",self.engine:vector2(1,1))
            self.widgets:call(widget,"SetShadowColorAndOpacity",self.engine:color(0,0,0,1))
            self.widgets:call(widget,"SetShadowOffset",self.engine:vector2(1.5,1.5))
        end
        item={widget=widget,slot=slot,scaleLocked=true};pool[index]=item
    end
    self.widgets:visibility(item.widget,true,false)
    return item
end
function Renderer:rect(x,y,width,height,color)
    if width<=0 or height<=0 then return end
    local item=self:acquire("rect");if not item then return end
    if item.x~=x or item.y~=y then self.widgets:call(item.slot,"SetPosition",self.engine:vector2(x,y));item.x,item.y=x,y end
    if item.w~=width or item.h~=height then self.widgets:call(item.slot,"SetSize",self.engine:vector2(width,height));item.w,item.h=width,height end
    if item.color~=color then self.widgets:call(item.widget,"SetBrushColor",color);item.color=color end
end
function Renderer:line(x1,y1,x2,y2,color,thickness)
    local length=math.sqrt((x2-x1)^2+(y2-y1)^2)
    if length<.01 then return end
    local item=self:acquire("line");if not item then return end
    thickness=thickness or 1
    if item.x1~=x1 or item.y1~=y1 or item.x2~=x2 or item.y2~=y2 or item.thickness~=thickness then
        self.widgets:transformSegment(item.widget,item.slot,x1,y1,x2,y2,thickness)
        item.x1,item.y1,item.x2,item.y2,item.thickness=x1,y1,x2,y2,thickness
    end
    self.lineAPI="SetRenderTransformAngle"
    if item.color~=color then self.widgets:call(item.widget,"SetBrushColor",color);item.color=color end
end
function Renderer:text(value,x,y,color,size)
    local item=self:acquire("text");if not item then return end
    local fixed=math.floor((tonumber(size)or 18)+.5)
    local height=math.ceil(fixed*1.45)+4
    local sizeKey="440:"..height..":"..fixed
    if item.cached_text~=value then self.widgets:setText(item.widget,value,true);item.cached_text=value end
    if item.cached_size_key~=sizeKey then self.widgets:font(item.widget,fixed,true);item.cached_size_key=sizeKey end
    if item.justify~=0 then self.widgets:call(item.widget,"SetJustification",0);item.justify=0 end
    if item.cached_color~=color then self.widgets:textColor(item.widget,color);item.cached_color=color end
    if item.x~=x or item.y~=y then self.widgets:call(item.slot,"SetPosition",self.engine:vector2(x,y));item.x,item.y=x,y end
    if item.w~=440 or item.h~=height then self.widgets:call(item.slot,"SetSize",self.engine:vector2(440,height));item.w,item.h=440,height end
end
function Renderer:label(value,center,y,color,size,maxWidth,direction)
    local fixed=math.floor((tonumber(size)or 18)+.5)
    local count=(utf8 and utf8.len and utf8.len(value))or #value
    -- Khóa cố định cỡ chữ, chiều cao dòng và RenderScale=(1,1) để nhãn xa/gần đều rõ và to bằng nhau.
    local width=math.min(maxWidth or 420,math.max(56,math.ceil(count*fixed*.72)+28))
    local height=math.ceil(fixed*1.45)+4
    local step=direction==-1 and -height or height
    local x=center-width/2
    for attempt=0,4 do
        local top=y+attempt*step;local clear=true
        for _,rect in ipairs(self.labelRects)do
            if x<rect.x+rect.w and x+width>rect.x and top<rect.y+rect.h and top+height>rect.y then clear=false;break end
        end
        if clear then
            self.labelRects[#self.labelRects+1]={x=x,y=top,w=width,h=height}
            local item=self:acquire("text");if not item then return end
            local sizeKey=width..":"..height..":"..fixed
            if item.cached_text~=value then self.widgets:setText(item.widget,value,true);item.cached_text=value end
            if item.cached_size_key~=sizeKey then self.widgets:font(item.widget,fixed,true);item.cached_size_key=sizeKey end
            if item.cached_color~=color then self.widgets:textColor(item.widget,color);item.cached_color=color end
            if item.justify~=1 then self.widgets:call(item.widget,"SetJustification",1);item.justify=1 end
            if item.cached_scale~=1 then self.widgets:call(item.widget,"SetRenderScale",self.engine:vector2(1,1));item.cached_scale=1;item.scaleLocked=true end
            if item.x~=x or item.y~=top then self.widgets:call(item.slot,"SetPosition",self.engine:vector2(x,top));item.x,item.y=x,top end
            if item.w~=width or item.h~=height then self.widgets:call(item.slot,"SetSize",self.engine:vector2(width,height));item.w,item.h=width,height end
            return true,top,height
        end
    end
    self.labelsSkipped=self.labelsSkipped+1;return false
end
function Renderer:box(x,y,width,height,color,thickness)
    local t=thickness or 1
    self:rect(x,y,width,t,color);self:rect(x+width-t,y,t,height,color)
    self:rect(x,y+height-t,width,t,color);self:rect(x,y,t,height,color)
end
function Renderer:ring(x,y,radius,color,thickness,segments)
    local firstLine=self.used.line
    local count=segments or math.max(24,math.min(64,math.ceil(radius*.55)))
    local step=2*math.pi/count
    local prevX,prevY=x+radius,y
    for index=1,count do
        local angle=index*step
        local nx,ny=x+math.cos(angle)*radius,y+math.sin(angle)*radius
        self:line(prevX,prevY,nx,ny,color,thickness or 1)
        prevX,prevY=nx,ny
    end
    local complete=true
    for i=firstLine+1,self.used.line do if not self.pools.line[i]then complete=false;break end end
    if not complete then for i=firstLine+1,self.used.line do local item=self.pools.line[i];if item then self.widgets:visibility(item.widget,false)end end end
end
function Renderer:circle(x,y,radius,color)
    local segments=math.max(48,math.min(84,math.ceil(radius*.55)))
    self:ring(x,y,radius,color,1,segments)
end
function Renderer:endFrame()
    for kind,pool in pairs(self.pools) do
        for index,item in pairs(pool) do if index>self.used[kind] then self.widgets:visibility(item.widget,false) end end
    end
    self.widgets:flushFits(8)
end
function Renderer:clear()
    self:beginFrame();self:endFrame()
end
return Renderer

end

-- ===== MODULE: nvhmod.ui.viewport =====
loaders["nvhmod.ui.viewport"]=function(require)
local _ENV=environment
-- CanvasPanel là UWidget, không có AddToViewport. Một UserWidget của game sở hữu cây UI.
local Viewport={}
Viewport.__index=Viewport
local HOST_CLASS="/Game/BluePrints/UI/UMG/Common/Library/WBP_TitleWithLine.WBP_TitleWithLine_C"

function Viewport.new(engine,resources,canvas)
    return setmetatable({engine=engine,resources=resources,canvas=canvas,active=true,ready=false,
        clock=0,retryAt=0,ticket=0,phase="waiting_class",mounts=0},Viewport)
end

function Viewport:detach()
    local engine=self.engine
    if self.owner then
        if engine:isValid(self.canvas) then engine:method(self.canvas,"RemoveFromParent") end
        if engine:isValid(self.owner) then engine:method(self.owner,"RemoveFromParent") end
        engine:release(self.owner)
    end
    self.owner=nil;self.world=nil;self.ready=false;self.layoutKey=nil
end

function Viewport:requestClass()
    if self.class or self.pending or self.clock<self.retryAt then return end
    self.pending=true;self.requestedAt=self.clock;self.ticket=self.ticket+1
    local ticket=self.ticket
    local ok=self.resources:load(HOST_CLASS,function(class)
        -- Native resource completion only supplies the class. Mount on the app tick.
        if not self.active or ticket~=self.ticket then return end
        self.class=class;self.pending=false
    end)
    if not ok then self.pending=false;self.retryAt=self.clock+2;self.error="VIEWPORT_CLASS_REQUEST_FAILED" end
end

function Viewport:fit(world)
    local engine=self.engine;local library=engine:resolve("WidgetLayoutLibrary")
    local size=engine:staticValue(library,"GetViewportSize",world)
    local dpi=engine:staticValue(library,"GetViewportScale",world)
    if type(dpi)~="number" or dpi<=0 then dpi=1 end
    local width,height=engine:read(size,"X"),engine:read(size,"Y")
    assert(type(width)=="number" and type(height)=="number" and width>0 and height>0,"VIEWPORT_SIZE_UNAVAILABLE")
    local key=width..":"..height..":"..dpi
    if self.layoutKey==key then return end
    width,height=width/dpi,height/dpi
    local function required(object,name,...)
        local ok,result=engine:method(object,name,...);assert(ok and result~=false,"VIEWPORT_"..name.."_FAILED")
    end
    required(self.owner,"SetDesiredSizeInViewport",engine:vector2(width,height))
    required(self.owner,"SetAlignmentInViewport",engine:vector2(0,0))
    required(self.owner,"SetPositionInViewport",engine:vector2(0,0),false)
    engine:method(self.owner,"SetRenderTransformPivot",engine:vector2(0,0))
    engine:method(self.owner,"SetRenderScale",engine:vector2(1,1))
    engine:method(self.container,"SetWidthOverride",width)
    engine:method(self.container,"SetHeightOverride",height)
    self.layoutKey=key;self.width=width;self.height=height
end

function Viewport:mount(world)
    local engine=self.engine
    local ok,owner=engine:static(engine:resolve("WidgetBlueprintLibrary"),"Create",world,self.class,nil)
    assert(ok and engine:isValid(owner),"VIEWPORT_OWNER_CREATE_FAILED")
    self.owner=owner;engine:retain(owner)
    local container=engine:methodValue(owner,"GetRootWidget")
        or engine:read(engine:read(owner,"WidgetTree"),"RootWidget")
    assert(container,"VIEWPORT_OWNER_ROOT_MISSING")
    -- Lấy FontObject đa ngôn ngữ (Việt/Trung/Hàn/Thái/Latin) từ DFTextBlock gốc của game trước khi ClearChildren.
    if not self.fontObject then
        local sample=engine:read(owner,"wtDFTextBlockTitle") or engine:methodValue(owner,"GetWidgetFromName","wtDFTextBlockTitle")
        local sampleFont=sample and engine:read(sample,"Font")
        local fontObj=sampleFont and engine:read(sampleFont,"FontObject")
        if fontObj then
            self.fontObject=fontObj;self.fontSource="host_title"
            engine:retain(fontObj)
        end
    end
    local cleared,result=engine:method(container,"ClearChildren")
    assert(cleared and result~=false,"VIEWPORT_OWNER_ROOT_NOT_WRITABLE")
    self.container=container
    engine:method(container,"SetBrushColor",engine:color(0,0,0,0))
    local padding=engine:resolve("Margin") or engine:read(engine.environment,"FMargin")
    if padding then local good,value=pcall(padding,0,0,0,0);if good then engine:method(container,"SetPadding",value) end end
    local attached,slot=engine:method(container,"AddChild",self.canvas)
    assert(attached and slot,"VIEWPORT_CANVAS_ATTACH_FAILED")
    engine:method(slot,"SetHorizontalAlignment",0);engine:method(slot,"SetVerticalAlignment",0)
    for _,widget in ipairs({owner,container,self.canvas}) do
        engine:method(widget,"SetClipping",0)
        local visibility=widget==self.canvas and engine:read(widget,"Visibility") or 4
        if widget==self.canvas then visibility=engine:methodValue(widget,"GetVisibility")or visibility or 4 end
        local shown,value=engine:method(widget,"SetVisibility",visibility)
        assert(shown and value~=false,"VIEWPORT_VISIBILITY_FAILED")
    end
    self:fit(world)
    local shown,value=engine:method(owner,"AddToViewport",2147482000)
    assert(shown and value~=false,"VIEWPORT_ADD_FAILED")
    local checked,present=engine:method(owner,"IsInViewport")
    assert(not checked or present~=false,"VIEWPORT_NOT_ATTACHED")
    self.world=world;self.ready=true;self.phase="visible";self.error=nil;self.mounts=self.mounts+1
end

function Viewport:tick(delta)
    if not self.active then return false end
    self.clock=self.clock+(delta or .016)
    local world=self.engine:world()
    if self.owner then
        local checked,present=self.engine:method(self.owner,"IsInViewport")
        if world~=self.world or not self.engine:isValid(self.owner) or (checked and present==false) then self:detach() end
    end
    if not world then self.phase="waiting_world";return false end
    if self.pending and self.clock-self.requestedAt>=10 then
        self.pending=false;self.ticket=self.ticket+1;self.retryAt=self.clock+1;self.error="VIEWPORT_CLASS_TIMEOUT"
    end
    if not self.class then self.phase="waiting_class";self:requestClass() end
    if not self.class or self.clock<self.retryAt then return false end
    local ok,message=pcall(function()if self.owner then self:fit(world) else self:mount(world) end end)
    if not ok then
        self:detach();self.phase="retrying";self.error=tostring(message);self.retryAt=self.clock+1
    end
    return self.ready
end

function Viewport:stop()
    self.active=false;self.ticket=self.ticket+1;self.pending=false;self:detach();self.phase="stopped"
    if self.fontObject then self.engine:release(self.fontObject);self.fontObject=nil end
end
return Viewport

end

-- ===== MODULE: nvhmod.ui.widgets =====
loaders["nvhmod.ui.widgets"]=function(require)
local _ENV=environment
-- Chỉ lớp này tạo widget UE. Các tính năng vẽ gọi Renderer thay vì tự tạo UI mỗi frame.
local Widgets={}
Widgets.__index=Widgets
function Widgets.new(engine) return setmetatable({engine=engine,bindings={},owned={},textValues={},fontSizes={},appliedFontSizes={},fontObjects={},visibilityValues={},visEnum={},linePivots={},panels={},slateColors={},colorValues={},fitRequests={},fitSizes={},justifications={},bounds={}},Widgets) end
function Widgets:setCompositeFont(fontObject)
    if fontObject and self.compositeFont~=fontObject then self.compositeFont=fontObject end
end
function Widgets:make(class)
    if self.engine.buildYield then self.engine.buildYield() end
    local widget,errorMessage=self.engine:construct(class)
    assert(widget,errorMessage)
    self.owned[#self.owned+1]=widget
    return widget
end
function Widgets:call(object,name,...)
    if name=="SetJustification"then self.justifications[object]=... end
    return self.engine:method(object,name,...)
end
function Widgets:visibility(widget,visible,interactive)
    local key=visible and (interactive and "SelfHitTestInvisible" or "HitTestInvisible") or "Collapsed"
    local value=self.visEnum[key]
    if value==nil then
        local enum=self.visEnum._enum or self.engine:resolve("ESlateVisibility")
        self.visEnum._enum=enum
        value=self.engine:read(enum,key)
        if value~=nil then self.visEnum[key]=value end
    end
    if value~=nil and self.visibilityValues[widget]~=value then
        local ok,result=self:call(widget,"SetVisibility",value)
        if ok and result~=false then self.visibilityValues[widget]=value end
    end
end
function Widgets:hiddenForLayout(widget)
    local value=self.engine:read(self.engine:resolve("ESlateVisibility"),"Hidden")
    if value~=nil then
        local ok,result=self:call(widget,"SetVisibility",value)
        if ok and result~=false then self.visibilityValues[widget]=value end
    else self:visibility(widget,false)end
end
function Widgets:place(parent,widget,x,y,width,height,z)
    local slot=self.engine:methodValue(parent,"AddChildToCanvas",widget)
    assert(slot,"Không thêm được widget vào Canvas")
    self:call(slot,"SetPosition",self.engine:vector2(x,y))
    self:call(slot,"SetSize",self.engine:vector2(width,height))
    self:call(slot,"SetZOrder",z or 0)
    self.bounds[widget]={width=width,height=height}
    return slot
end
function Widgets:applyFont(widget,size,useComposite)
    local ok,result=false,nil
    if useComposite and self.compositeFont then
        ok=pcall(function()
            local font=widget.Font
            if font then
                font.FontObject=self.compositeFont
                font.Size=size
                widget:SetFont(font)
            else error("no_font") end
        end)
        if ok then self.fontObjects[widget]=self.compositeFont end
    end
    if not ok then
        ok,result=self:call(widget,"SetFontSize",size)
        if not ok or result==false then ok=pcall(function()local font=widget.Font;font.Size=size;widget:SetFont(font)end)end
    end
    if ok then self.appliedFontSizes[widget]=size else self.fontError="FONT_SET_FAILED"end
    return ok
end
function Widgets:font(widget,size,useComposite)
    size=math.floor((tonumber(size)or 20)+.5)
    local needsComposite=useComposite and self.compositeFont~=nil and self.fontObjects[widget]~=self.compositeFont
    if self.fontSizes[widget]==size and self.appliedFontSizes[widget]==size and not needsComposite then return end
    self:applyFont(widget,size,useComposite)
    self.fontSizes[widget]=size
    self.fitSizes[widget]=nil
end
function Widgets:setText(widget,value,skipFit)
    value=tostring(value or "")
    if self.textValues[widget]==value then return end
    local converted=self.engine:staticValue(self.engine:resolve("KismetTextLibrary"),"Conv_StringToText",value) or value
    local ok,result=self:call(widget,"SetText",converted)
    if ok and result~=false then
        self.textValues[widget]=value;self.fitSizes[widget]=nil
        if self.fontSizes[widget]and self.appliedFontSizes[widget]~=self.fontSizes[widget]then
            self:applyFont(widget,self.fontSizes[widget])
        end
        if not skipFit then
            local bounds=self.bounds[widget];if bounds then self:fitText(widget,bounds.width,bounds.height)end
        end
    else self.textError="TEXT_SET_FAILED"end
end
function Widgets:textColor(widget,color)
    if self.colorValues[widget]==color then return end
    local engine=self.engine
    local r,g,b,a=engine:read(color,"R"),engine:read(color,"G"),engine:read(color,"B"),engine:read(color,"A")
    local key=table.concat({r or 1,g or 1,b or 1,a or 1},":")
    if self.colorValues[widget]==key then return end
    local slate=self.slateColors[key]
    if not slate then
        slate=engine:construct("SlateColor")
        if slate then
            local good=engine:write(slate,"SpecifiedColor",color);local mode=engine:write(slate,"ColorUseRule",0)
            if not good or not mode then slate=nil end
        end
        if slate then self.slateColors[key]=slate end
    end
    -- UTextBlock takes FSlateColor. A successful pcall with FLinearColor can
    -- still produce invalid magenta in this binding, so never send that type.
    local ok,result;local mode="SlateColor"
    if slate then ok,result=self:call(widget,"SetColorAndOpacity",slate)end
    if not ok or result==false then mode="SetTextColor";ok,result=self:call(widget,"SetTextColor",color)end
    if ok and result~=false then self.colorValues[widget]=key;self.colorMode=mode;self.colorError=nil
    else self.colorError="TEXT_COLOR_BINDING_UNAVAILABLE"end
end
function Widgets:fitText(widget,width,height)
    local previous=self.fitSizes[widget]
    if previous and previous.width==width and previous.height==height then return end
    local queued=self.fitRequests[widget];if queued and queued.width==width and queued.height==height then return end
    self.fitRequests[widget]={width=width,height=height,tries=0}
end
function Widgets:flushFits(limit)
    local done=0
    for widget,request in pairs(self.fitRequests)do
        if done>=(limit or 8)then break end;done=done+1
        local desired=self.engine:methodValue(widget,"GetDesiredSize")
        local width,height=self.engine:read(desired,"X"),self.engine:read(desired,"Y")
        if type(width)=="number"and type(height)=="number"and width>0 and height>0 then
            local scale=math.min(1,request.width/width,request.height/height)
            local justify=self.justifications[widget]
            local pivotX=justify==1 and .5 or (justify==2 and 1 or 0)
            self:call(widget,"SetRenderTransformPivot",self.engine:vector2(pivotX,0))
            local current=self.engine:read(self.engine:read(widget,"Font"),"Size")or self.fontSizes[widget]
            if scale<.99 and current then
                local reduced=math.max(8,math.floor(current*scale))
                if self:applyFont(widget,reduced)then scale=1 end
            end
            self:call(widget,"SetRenderScale",self.engine:vector2(scale,scale))
            self.fitSizes[widget]=request;self.fitRequests[widget]=nil
        else
            request.tries=request.tries+1
            if request.tries==1 then self:call(widget,"ForceLayoutPrepass")end
            if request.tries>=4 then self.fitRequests[widget]=nil;self.fontError="TEXT_MEASURE_UNAVAILABLE"end
        end
    end
end
function Widgets:text(parent,value,x,y,width,height,size,color)
    local widget=self:make("TextBlock")
    self:setText(widget,value);self:font(widget,size or 18)
    self:textColor(widget,color)
    self:call(widget,"SetAutoWrapText",false)
    self:call(widget,"SetClipping",1)
    self:visibility(widget,true,false)
    local slot=self:place(parent,widget,x,y,width,height,3)
    self:fitText(widget,width,height)
    return widget,slot
end
function Widgets:transformSegment(widget,slot,x1,y1,x2,y2,thickness)
    thickness=math.max(.5,thickness or 1)
    local dx,dy=x2-x1,y2-y1;local length=math.sqrt(dx*dx+dy*dy)
    local function required(object,name,...)
        local ok,result=self:call(object,name,...);assert(ok and result~=false,"DRAW_"..name.."_FAILED")
    end
    required(slot,"SetPosition",self.engine:vector2(x1,y1-thickness/2))
    required(slot,"SetSize",self.engine:vector2(length,thickness))
    if not self.linePivots[widget] then
        required(widget,"SetRenderTransformPivot",self.engine:vector2(0,.5))
        self.linePivots[widget]=true
    end
    -- This is UWidget's real API. SetRenderAngle does not exist in the game.
    required(widget,"SetRenderTransformAngle",math.deg(math.atan(dy,dx)))
end
function Widgets:segment(parent,x1,y1,x2,y2,color,thickness,z)
    local widget,slot=self:rect(parent,0,0,1,1,color,z)
    self:transformSegment(widget,slot,x1,y1,x2,y2,thickness)
    return widget
end
function Widgets:cutPanel(parent,x,y,width,height,cut,color,stroke,z)
    local panel=self:make("CanvasPanel");self:visibility(panel,true,true)
    self:place(parent,panel,x,y,width,height,z or 0)
    cut=math.min(cut or 12,width/2,height/2)
    local fills={}
    local function fill(a,b,w,h)if w>0 and h>0 then fills[#fills+1]=self:rect(panel,a,b,w,h,color,0) end end
    fill(cut,0,width-2*cut,height);fill(0,cut,cut,height-2*cut);fill(width-cut,cut,cut,height-2*cut)
    for i=0,5 do
        local top=i*cut/6;local inset=cut-top;local band=cut/6+.1
        fill(inset,top,cut-inset,band);fill(width-cut,top,cut-inset,band)
        fill(inset,height-top-band,cut-inset,band);fill(width-cut,height-top-band,cut-inset,band)
    end
    if stroke then
        local points={{cut,0},{width-cut,0},{width,cut},{width,height-cut},{width-cut,height},{cut,height},{0,height-cut},{0,cut}}
        for i,a in ipairs(points)do local b=points[i%#points+1];self:segment(panel,a[1],a[2],b[1],b[2],stroke,1,1) end
    end
    self.panels[panel]=fills;return panel
end
function Widgets:tintPanel(panel,color)
    if not self.panels[panel]then self:call(panel,"SetBrushColor",color);return end
    for _,widget in ipairs(self.panels[panel])do self:call(widget,"SetBrushColor",color)end
end
function Widgets:rect(parent,x,y,width,height,color,z)
    local widget=self:make("Border")
    self:call(widget,"SetBrushColor",color)
    local margin=self.engine:resolve("Margin") or self.engine:read(self.engine.environment,"FMargin")
    if margin then local ok,value=pcall(margin,0,0,0,0);if ok then self:call(widget,"SetPadding",value) end end
    self:visibility(widget,true,false)
    return widget,self:place(parent,widget,x,y,width,height,z or 0)
end
function Widgets:rounded(parent,x,y,width,height,radius,color,z)
    local root=self:make("CanvasPanel")
    self:visibility(root,true,true)
    self:place(parent,root,x,y,width,height,z or 0)
    radius=math.min(radius,width/2,height/2)
    self:rect(root,radius,0,width-2*radius,height,color)
    self:rect(root,0,radius,radius,height-2*radius,color)
    self:rect(root,width-radius,radius,radius,height-2*radius,color)
    local steps=6
    for index=0,steps-1 do
        local yOffset=index*radius/steps
        local inset=radius-math.sqrt(math.max(0,radius^2-(radius-yOffset-radius/(2*steps))^2))
        local band=radius/steps+.15
        self:rect(root,inset,yOffset,radius-inset,band,color)
        self:rect(root,width-radius,yOffset,radius-inset,band,color)
        self:rect(root,inset,height-yOffset-band,radius-inset,band,color)
        self:rect(root,width-radius,height-yOffset-band,radius-inset,band,color)
    end
    return root
end
function Widgets:bind(widget,eventName,callback)
    local event=self.engine:read(widget,eventName)
    local ok,handle=self.engine:method(event,"Add",callback,self)
    if ok then self.bindings[#self.bindings+1]={event=event,callback=callback,handle=handle} end
    return ok
end
function Widgets:clearBindings()
    for _,entry in ipairs(self.bindings) do
        if entry.handle~=nil then self.engine:method(entry.event,"Remove",entry.handle)
        else self.engine:method(entry.event,"Remove",entry.callback,self) end
        if self.engine.buildYield then self.engine.buildYield()end
    end
    self.bindings={}
end
function Widgets:destroy()
    self:clearBindings()
    for index=#self.owned,1,-1 do self:call(self.owned[index],"RemoveFromParent");if self.engine.buildYield then self.engine.buildYield()end end
    self.owned={};self.textValues={};self.fontSizes={};self.appliedFontSizes={};self.fontObjects={};self.visibilityValues={};self.panels={};self.colorValues={};self.slateColors={};self.fitRequests={};self.fitSizes={};self.bounds={};self.justifications={}
end
return Widgets

end

    local function requireModule(name)
        if cache[name] ~= nil then return cache[name] end
        assert(not loading[name], "Phụ thuộc vòng: " .. name)
        local loader = assert(loaders[name], "Thiếu module: " .. name)
        loading[name] = true
        local result = loader(requireModule)
        loading[name] = nil
        cache[name] = result
        return result
    end
    local assets = {}
-- PNG asset: cosmic_check_off.png (ảnh, không phải mã chương trình)
assets["cosmic_check_off"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\048\000\000\000\048\008\006\000\000\000\087\002\249\135\000\000\003\018\073\068\065\084\120\218\237\153\063\108\018\113\020\199\079\099\160\030\164\181\045\130\116\104\137\073\141\164\046\042\206\038\174\221\076\007\038\247\046\142\076\142\078\140\046\236\078\029\136\091\023\007\019\007\023\069\093\218\096\052\049\208\161\120\072\091\219\208\179\016\007\223\247\242\046\121\049\112\253\157\061\238\126\004\126\201\227\122\144\222\251\126\238\247\231\222\239\123\134\049\109\211\054\217\237\082\080\023\218\124\082\190\079\135\002\197\026\069\142\034\077\097\242\207\054\069\155\162\065\177\075\081\171\188\044\125\140\028\128\068\047\211\097\131\098\157\034\227\243\223\045\138\109\138\042\193\236\133\010\064\194\023\113\160\040\186\223\217\191\187\118\231\240\199\209\193\097\251\228\215\113\199\238\158\030\247\122\253\179\063\248\045\030\155\185\146\076\204\197\175\205\165\204\197\133\244\108\106\225\198\188\121\053\105\138\075\110\081\084\008\228\096\228\000\036\254\049\029\074\020\073\156\183\172\061\235\123\163\222\218\183\154\039\126\174\179\148\089\153\189\153\203\103\179\153\101\183\231\186\020\101\130\120\053\050\000\018\255\204\189\235\063\059\251\157\157\047\181\038\221\245\211\139\012\067\234\141\196\157\219\133\149\235\169\165\148\219\027\004\241\060\112\000\018\255\130\014\143\240\055\009\255\086\255\250\169\021\228\106\146\191\117\047\075\032\171\124\250\134\032\158\006\006\224\138\239\247\207\122\031\062\191\173\251\029\046\126\134\213\131\187\015\243\177\216\076\092\021\226\178\226\176\113\196\191\123\255\122\103\084\226\209\112\109\228\064\046\228\228\220\255\015\192\019\214\025\243\184\243\023\029\239\042\013\057\144\139\079\139\172\193\063\000\047\149\037\119\204\143\242\206\015\234\009\228\228\211\018\107\241\221\003\088\231\147\088\109\130\158\176\042\013\057\145\155\151\235\077\095\000\252\132\045\242\221\111\070\085\231\136\220\069\214\164\220\003\027\238\067\042\140\113\239\053\031\160\065\106\082\005\064\109\099\224\009\027\117\181\041\052\172\043\001\112\085\153\065\109\019\230\196\245\154\208\208\002\077\172\237\220\030\040\112\247\029\233\082\243\011\045\005\021\000\212\243\006\170\074\093\000\132\150\053\021\000\108\070\012\148\196\186\000\008\045\057\021\128\180\083\219\082\061\175\011\128\208\146\086\001\112\054\026\238\102\068\135\038\180\152\190\139\057\221\219\032\000\219\221\006\234\034\082\104\177\085\000\224\030\024\216\195\234\002\032\180\180\085\000\096\125\024\216\128\235\002\032\180\052\084\000\224\219\024\112\015\116\001\016\090\118\085\000\106\188\217\158\215\005\064\104\169\157\011\192\142\153\005\223\006\123\212\168\197\067\003\123\072\214\032\055\111\216\050\010\199\204\128\111\019\053\128\208\176\237\167\156\174\226\003\166\019\124\155\008\135\078\066\024\095\085\101\000\246\042\097\247\025\048\157\162\002\016\185\183\134\249\167\094\079\226\010\202\016\056\102\048\157\194\022\143\156\236\214\117\089\139\191\077\061\027\173\101\190\019\171\097\078\104\228\018\046\093\217\203\244\245\172\133\216\104\117\134\018\028\179\048\230\003\114\032\151\024\058\158\102\239\216\091\139\147\097\238\010\136\241\181\215\005\196\248\190\224\016\016\227\251\138\233\031\144\241\124\201\055\004\038\146\215\172\211\054\109\147\222\254\002\093\014\185\184\255\236\247\092\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cosmic_check_on.png (ảnh, không phải mã chương trình)
assets["cosmic_check_on"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\048\000\000\000\048\008\006\000\000\000\087\002\249\135\000\000\003\189\073\068\065\084\120\218\237\153\207\079\019\065\020\199\103\186\187\254\032\054\141\063\008\006\074\136\073\001\241\128\028\056\010\004\061\248\019\219\224\013\227\079\170\017\174\028\060\018\254\000\015\122\128\024\036\234\065\060\232\001\076\036\209\027\130\055\098\082\140\137\252\138\033\212\198\042\154\052\077\140\161\165\235\123\179\219\080\097\187\059\067\119\183\036\246\101\051\111\127\101\246\243\186\051\059\239\125\075\072\201\074\246\127\027\181\171\163\151\015\082\045\208\091\027\116\216\012\190\014\124\037\120\047\062\001\182\036\052\049\184\109\158\082\050\003\126\050\116\071\153\042\122\000\047\238\175\005\000\232\022\116\211\005\061\249\169\222\099\214\255\179\143\142\110\060\021\182\040\052\163\224\135\047\222\086\022\093\013\000\192\043\192\245\003\080\079\150\070\016\126\243\245\033\184\062\208\017\086\226\142\007\000\240\221\224\238\193\003\125\054\193\103\175\039\224\184\175\163\091\025\113\044\000\128\031\004\215\067\115\040\108\130\207\061\063\116\225\166\210\107\123\000\000\063\006\046\232\048\124\246\252\248\249\027\074\136\135\203\179\003\225\209\130\019\079\210\099\182\004\160\015\027\055\225\193\179\011\193\137\167\233\193\130\134\144\062\097\031\021\001\062\247\092\248\236\085\121\068\056\000\253\083\057\231\192\215\070\004\030\143\019\176\091\127\230\138\028\023\029\066\253\059\000\030\055\031\052\253\066\111\064\095\097\023\220\128\247\030\160\036\208\232\033\101\251\008\249\017\083\201\098\068\205\119\111\237\233\203\242\150\021\091\054\140\074\075\015\028\135\247\029\162\164\249\148\068\118\239\213\206\225\177\036\103\200\220\007\213\168\015\096\034\119\057\135\016\203\109\092\133\207\218\225\026\079\190\062\186\184\230\128\158\085\250\139\001\143\182\246\071\205\215\135\255\237\243\116\139\245\027\208\082\226\162\192\163\125\249\164\154\061\163\205\050\000\061\159\047\010\124\100\058\067\226\043\170\217\051\154\173\039\177\086\140\088\194\043\187\180\227\244\154\125\240\223\150\085\171\031\168\206\050\000\189\146\050\133\111\106\241\144\154\006\237\229\045\127\206\144\089\120\184\011\240\120\189\146\103\014\120\205\224\143\028\219\128\071\171\057\234\033\077\109\146\027\240\104\094\158\000\076\199\180\239\224\086\136\234\090\074\154\090\037\167\225\013\151\093\163\073\156\052\027\211\137\159\198\048\126\008\226\120\171\228\040\060\236\039\121\038\049\170\007\190\124\029\227\152\223\095\065\217\175\190\037\136\000\158\147\216\061\014\192\163\197\120\082\009\148\062\026\204\058\142\188\091\103\160\249\130\040\175\114\004\030\247\231\173\135\144\166\219\088\118\028\153\090\039\209\005\213\016\210\033\120\220\102\120\114\161\073\222\069\042\050\013\065\044\170\092\053\181\013\240\216\076\114\165\211\227\015\083\043\185\249\144\213\034\213\120\066\210\199\191\163\240\209\147\151\228\106\190\108\084\083\204\184\139\145\143\239\051\228\235\146\234\036\060\110\163\220\021\025\202\125\162\149\212\172\065\016\054\194\099\051\044\084\019\191\026\078\013\106\210\161\088\025\088\094\069\201\158\050\066\126\125\087\201\239\036\177\011\126\168\189\083\238\021\170\137\081\171\212\229\062\161\026\118\021\202\194\232\146\173\240\009\104\006\132\117\033\038\180\082\210\039\088\128\111\047\237\054\189\151\246\181\119\074\241\109\009\091\076\104\133\215\087\068\120\024\058\210\072\193\218\232\235\199\041\093\090\116\021\126\028\224\045\245\081\110\113\151\105\149\148\004\119\018\060\183\184\139\118\238\186\028\210\255\136\112\099\216\132\120\185\184\003\096\065\092\099\159\178\176\046\247\217\013\143\095\155\048\192\247\138\048\009\005\128\134\066\043\106\149\155\039\119\161\223\121\104\234\173\038\172\237\127\242\189\121\150\014\048\197\140\146\046\212\109\068\115\027\150\030\192\010\011\139\148\187\127\242\025\025\138\078\076\183\209\164\143\058\189\000\247\230\084\082\049\204\231\089\074\012\089\037\036\102\083\164\100\037\043\089\193\246\023\112\242\042\130\070\076\244\055\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cosmic_hex.png (ảnh, không phải mã chương trình)
assets["cosmic_hex"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\128\000\000\000\128\008\006\000\000\000\195\062\097\203\000\000\027\151\073\068\065\084\120\218\237\093\107\140\028\069\126\175\170\158\049\158\181\141\205\174\241\011\108\048\022\143\024\002\248\002\228\014\056\012\199\069\009\209\009\184\203\075\138\080\020\238\056\146\143\081\164\124\142\238\115\164\040\031\019\240\029\081\132\034\093\162\220\001\058\157\019\005\206\152\215\093\048\137\129\128\003\070\182\049\198\111\239\098\099\123\199\120\103\186\211\191\238\174\158\234\234\127\061\122\182\103\102\089\111\089\037\247\246\187\126\191\255\187\171\167\025\091\104\011\109\161\045\180\133\182\208\022\218\066\091\104\151\092\227\115\233\102\254\230\177\233\214\165\000\250\095\061\059\214\094\016\000\063\210\231\139\064\180\231\170\048\240\057\070\252\037\097\001\040\129\024\149\032\240\057\064\126\235\018\023\128\246\040\133\128\207\017\242\047\037\033\160\200\031\153\016\240\057\066\190\092\030\155\199\130\160\018\059\173\172\027\169\016\240\017\144\079\253\063\102\177\008\243\081\008\218\138\032\180\169\109\195\018\002\062\034\205\215\201\111\025\044\194\124\020\128\182\182\060\077\172\027\154\037\104\012\025\000\027\249\122\159\207\002\208\054\108\107\185\210\198\047\157\005\048\152\126\157\252\113\131\000\140\205\019\226\167\009\001\064\159\034\044\193\080\093\001\031\018\249\076\035\215\068\254\184\220\054\190\058\186\113\241\024\155\016\001\107\126\153\153\015\187\108\230\194\052\155\156\058\206\063\084\136\158\242\016\130\161\184\130\097\185\128\022\145\234\181\008\033\152\088\183\049\186\103\197\202\104\075\076\252\124\209\254\164\173\217\016\077\159\062\197\119\031\057\192\095\087\052\124\074\195\101\090\179\150\003\119\005\124\008\218\111\050\253\227\010\241\248\127\098\211\045\225\239\181\150\178\077\243\186\008\112\142\237\219\247\158\248\183\120\113\082\209\254\041\101\121\168\174\096\216\022\192\020\244\141\109\220\028\062\044\201\063\116\236\163\112\251\107\207\118\222\221\251\122\120\118\250\116\228\058\185\224\065\089\178\121\131\009\033\234\049\227\097\200\162\168\083\094\031\117\157\199\046\027\091\193\111\189\225\030\241\208\189\143\053\214\175\185\094\096\140\024\235\129\061\226\199\010\201\166\192\247\203\105\001\028\218\063\174\089\128\137\043\215\069\119\173\222\016\061\132\029\119\127\240\074\247\239\158\253\203\139\085\073\007\225\201\122\133\116\193\235\145\239\080\033\031\194\128\166\011\132\143\048\252\197\099\127\187\104\203\077\247\037\055\126\252\019\190\253\228\017\254\166\098\009\084\107\048\052\043\032\230\128\246\183\038\214\068\191\137\029\207\183\207\070\219\126\242\131\025\023\241\146\124\144\046\059\136\111\004\139\018\210\101\207\205\092\188\190\159\174\010\146\236\201\053\226\107\169\215\214\239\203\212\048\054\140\017\203\217\152\077\041\240\216\176\210\097\049\004\237\055\213\000\146\129\094\117\093\116\111\099\081\098\009\216\243\059\158\238\156\155\062\019\249\018\175\146\043\052\034\040\034\211\099\003\107\047\248\071\229\028\234\245\165\032\200\115\251\010\002\198\134\049\038\231\142\199\140\177\123\022\194\090\068\086\053\247\004\128\184\065\085\162\075\209\127\156\230\093\185\226\202\084\251\063\062\242\065\248\031\111\252\115\199\151\120\073\178\186\079\210\069\218\085\082\003\177\040\239\133\125\137\174\238\171\158\067\158\087\221\087\010\137\233\254\040\065\192\024\049\086\044\099\236\192\192\082\003\041\009\067\221\066\032\006\108\246\153\045\240\091\115\077\180\149\115\150\160\244\220\047\158\234\084\033\094\037\003\045\136\215\161\231\132\073\075\160\145\222\008\154\214\046\012\199\230\194\148\093\167\032\120\034\168\036\008\114\172\024\059\048\176\097\228\008\018\231\142\000\024\076\127\203\144\247\183\226\092\255\150\165\203\163\155\177\113\215\251\047\117\017\252\233\001\030\005\164\110\142\085\066\018\141\140\073\043\144\030\251\107\217\131\152\096\151\011\192\062\234\049\170\048\160\203\070\009\130\126\111\250\253\203\134\177\098\204\088\006\006\192\194\082\014\111\013\210\021\012\218\002\140\017\066\144\070\254\087\069\119\201\157\127\250\210\063\204\080\228\235\026\164\250\115\169\141\185\085\040\017\212\044\016\030\239\203\099\077\245\234\216\087\021\008\116\074\192\164\032\168\177\131\238\150\244\177\080\099\206\176\152\208\170\162\108\024\001\161\024\160\246\155\170\126\099\171\214\071\091\046\107\177\245\216\248\243\087\255\169\115\248\196\254\168\103\106\179\168\190\016\116\005\074\192\165\248\100\205\031\235\132\129\204\248\184\164\083\062\158\234\138\054\167\199\197\231\208\005\138\138\059\212\032\082\117\007\166\113\097\204\024\059\246\001\022\192\196\224\010\216\032\003\066\081\035\249\126\105\031\143\211\190\213\105\224\119\250\236\201\232\039\047\253\253\140\073\083\040\128\085\127\043\009\045\152\110\149\060\094\014\006\125\130\192\066\240\167\157\079\117\037\154\192\148\238\083\023\098\125\140\024\059\048\072\210\066\096\194\171\165\133\117\008\129\024\128\217\183\166\125\087\111\138\238\015\026\236\242\052\024\218\214\233\118\187\070\242\117\019\171\106\150\036\074\022\127\036\081\185\198\150\052\090\243\237\150\174\006\131\242\060\170\069\145\130\144\091\029\177\136\180\084\170\139\162\132\000\099\007\006\201\253\198\152\000\027\143\180\176\086\119\032\006\096\250\141\105\223\216\050\182\054\014\120\018\223\255\209\193\119\194\157\111\061\215\113\145\095\246\167\061\192\011\145\123\076\014\047\017\038\074\026\235\211\245\096\080\021\168\076\187\185\154\081\148\004\082\011\082\109\066\000\012\128\069\146\022\198\216\000\035\071\090\088\171\043\024\132\005\048\166\052\171\215\135\091\243\084\104\199\182\153\188\102\207\105\127\078\089\002\085\163\149\136\156\243\002\232\077\210\076\231\131\054\104\190\158\130\170\194\144\199\021\074\080\217\011\252\154\133\116\081\039\157\140\027\178\184\064\197\002\045\195\104\108\088\021\066\081\179\246\155\002\191\214\248\170\232\246\037\151\179\027\177\241\141\183\183\119\247\236\123\051\148\228\235\096\169\062\148\178\004\061\243\219\200\137\016\074\212\078\129\045\073\180\165\130\234\062\148\080\202\099\149\251\226\234\051\008\147\230\235\065\162\058\102\028\015\044\128\009\214\001\035\096\197\252\102\073\205\218\010\136\001\105\127\041\237\091\185\046\053\253\081\020\197\126\239\233\025\019\249\037\095\111\072\171\178\250\063\143\013\188\098\154\069\158\170\073\210\057\234\246\217\122\236\141\222\016\077\178\203\237\201\053\178\227\164\048\052\020\183\146\091\022\150\092\147\155\010\063\133\052\085\137\013\040\033\000\038\192\006\045\195\106\040\105\161\024\130\246\163\226\119\231\162\197\137\111\099\047\188\252\195\153\083\167\143\071\038\242\101\077\095\215\152\146\121\205\200\231\034\040\152\097\073\084\143\244\064\033\056\059\143\160\123\175\232\211\219\095\061\151\020\044\233\126\146\099\050\033\160\220\084\121\028\013\163\016\000\019\096\131\191\129\021\048\027\070\090\040\102\065\190\151\239\071\116\027\155\180\036\237\059\049\117\056\122\126\199\051\157\114\209\167\007\144\212\176\044\234\046\144\047\036\217\162\153\147\159\071\248\154\169\150\068\246\052\090\037\090\144\093\221\071\090\012\041\008\186\107\145\215\148\066\128\123\146\247\204\181\026\129\028\099\234\038\104\033\072\031\134\061\211\001\070\088\006\102\089\182\052\208\180\080\212\096\246\141\126\063\123\218\183\085\078\239\122\225\229\031\205\080\081\061\173\029\013\050\136\146\064\231\026\155\199\003\066\011\214\068\033\032\148\036\007\194\018\003\040\110\192\118\046\158\253\045\253\062\087\005\147\012\252\026\142\177\246\240\200\049\010\082\236\044\001\097\045\105\161\168\193\244\155\094\236\104\045\091\017\173\191\124\060\250\010\086\236\217\183\043\014\116\254\189\171\074\188\014\072\015\240\070\033\253\210\203\192\129\044\004\229\254\184\169\068\240\061\146\229\249\244\199\189\121\044\016\052\057\122\193\247\107\251\246\178\137\158\053\073\239\171\169\104\117\080\124\030\145\045\023\210\081\098\140\042\006\082\016\128\017\176\194\223\192\014\024\026\158\013\212\146\022\138\026\003\191\114\201\247\234\104\107\207\188\253\112\070\016\102\079\148\106\000\229\096\170\247\191\224\106\241\039\053\181\130\169\166\087\221\046\137\042\017\158\213\252\123\105\097\250\183\046\016\082\176\212\162\143\234\138\018\183\161\021\133\112\143\084\053\211\054\086\125\127\096\037\215\103\024\014\044\045\020\179\212\126\202\252\039\081\255\196\218\232\014\057\199\111\231\091\207\119\246\029\218\019\082\126\159\002\164\161\104\046\085\010\238\149\105\133\086\035\016\037\173\085\009\046\078\012\017\133\094\000\069\217\095\183\038\146\244\094\132\047\232\123\019\189\216\069\029\147\032\030\012\233\241\000\176\002\102\009\176\049\134\192\146\200\010\106\009\008\069\077\218\095\138\001\086\174\073\211\190\139\051\023\242\114\167\201\239\171\145\182\062\039\064\215\044\093\227\116\034\116\191\157\084\008\227\097\162\131\076\217\203\207\000\122\219\228\254\082\008\116\193\210\005\079\181\072\037\075\069\077\088\037\230\045\234\251\003\051\096\151\164\133\041\150\166\071\197\179\178\002\098\150\218\079\154\165\117\027\163\175\053\047\075\102\186\196\065\205\051\051\103\207\247\166\121\113\135\057\212\075\165\129\230\251\085\031\172\010\138\042\024\185\048\196\065\025\103\061\023\225\013\138\140\220\083\161\225\069\087\035\010\197\032\253\094\168\251\229\142\177\082\241\000\048\003\118\088\006\150\192\212\035\032\172\108\005\068\005\242\041\237\047\009\065\156\195\142\095\145\077\243\058\124\098\127\248\243\087\159\237\184\252\126\033\026\206\038\092\166\126\184\236\038\168\101\078\005\103\153\197\040\016\202\139\086\128\234\156\151\005\070\106\180\074\052\175\112\127\169\064\054\242\128\145\174\005\148\227\001\096\007\012\177\012\076\129\045\171\121\250\152\232\195\236\051\091\080\178\246\218\104\107\060\222\068\244\095\216\241\163\014\229\235\076\228\155\038\079\200\212\079\245\165\165\204\032\049\221\101\045\151\105\155\078\152\017\144\076\160\100\090\089\050\223\172\040\008\141\066\244\223\036\239\217\052\054\202\077\232\024\001\195\212\109\176\069\192\150\213\060\125\076\244\153\246\145\046\096\249\068\116\093\156\182\220\138\013\111\127\248\090\119\215\251\059\186\038\237\087\155\094\038\165\226\128\194\131\033\181\074\071\016\155\107\108\208\036\207\227\035\004\069\001\042\090\020\221\242\008\053\224\052\088\002\157\096\125\182\178\201\010\000\067\096\137\101\096\011\140\029\053\129\074\174\160\031\011\096\146\064\188\224\113\159\146\246\117\168\130\143\041\019\160\008\032\253\041\011\204\002\034\011\051\060\048\106\117\079\187\027\133\174\111\047\191\120\082\044\060\081\004\203\123\163\238\219\036\128\054\043\032\241\003\150\114\091\134\241\068\093\105\161\168\169\222\143\057\126\183\045\094\194\174\193\198\255\252\229\191\116\014\030\217\027\218\036\156\027\159\005\148\133\131\083\066\132\148\139\137\130\021\048\105\092\057\205\035\050\014\109\029\231\194\104\145\084\237\207\178\005\235\189\086\025\043\101\033\129\037\048\197\050\048\006\214\006\033\168\156\022\138\058\234\253\044\125\187\039\073\251\240\242\195\115\059\182\057\125\191\111\051\089\009\206\132\245\156\234\252\061\023\249\182\109\186\043\161\174\201\013\122\196\043\142\213\134\025\048\149\047\205\076\208\105\097\095\207\009\132\135\217\055\005\130\189\122\255\166\232\235\141\038\187\034\075\251\058\237\011\231\035\155\239\247\213\008\110\000\164\184\092\028\066\160\212\227\073\107\192\028\221\226\150\002\037\176\211\175\237\186\215\126\173\128\220\014\076\129\109\018\063\196\088\003\115\086\225\173\034\111\011\080\053\237\107\045\097\171\086\172\076\211\190\003\135\255\047\124\241\087\255\090\073\251\133\104\056\227\002\159\116\203\106\045\120\080\073\027\109\251\083\241\133\207\189\145\169\159\104\084\178\002\192\022\024\227\111\096\014\236\103\155\022\010\143\160\207\062\205\107\067\242\118\143\072\003\191\109\029\026\012\251\064\109\230\176\120\030\075\000\150\109\011\163\048\210\253\117\223\117\114\237\120\121\238\082\076\225\184\071\223\177\186\050\002\021\099\096\014\236\061\159\019\248\197\000\085\167\121\197\082\248\235\075\151\071\155\177\241\205\247\094\236\190\187\247\087\093\151\070\218\052\220\006\148\015\249\133\191\013\191\042\016\147\104\188\134\113\091\100\184\134\135\016\084\025\171\015\094\192\024\088\099\025\216\131\003\054\139\233\099\062\022\192\235\237\030\076\105\178\145\072\153\071\202\004\250\010\132\036\011\251\068\010\113\156\011\135\121\023\137\108\232\105\095\228\121\108\046\019\241\053\229\253\217\132\202\053\022\221\005\250\096\040\177\078\210\194\089\190\085\036\250\212\254\177\213\235\163\175\092\214\098\087\099\227\207\094\249\199\206\209\147\031\071\046\243\095\053\042\150\063\198\128\227\212\101\227\249\076\191\037\018\177\210\083\063\144\166\118\253\041\161\237\092\038\013\149\203\184\087\117\185\223\172\199\228\006\128\053\048\199\050\056\000\023\172\207\233\099\162\159\180\047\198\103\108\060\123\187\103\234\204\137\072\149\072\255\007\046\189\007\032\161\162\077\122\217\212\038\024\234\050\229\171\195\176\155\167\104\081\005\034\228\190\056\022\231\160\098\011\211\125\208\164\150\223\123\192\152\185\195\018\218\026\048\007\246\088\006\023\224\164\159\180\080\088\210\060\099\218\119\245\117\201\219\061\203\210\160\228\233\153\110\183\083\034\140\087\136\142\093\001\082\148\129\159\046\119\011\130\099\243\223\250\062\062\066\160\238\163\146\100\138\021\212\125\112\111\034\095\014\035\049\139\058\128\176\088\058\096\013\204\129\125\146\250\198\092\128\019\214\199\091\069\162\234\219\061\075\046\103\235\150\175\076\102\172\178\015\063\222\029\190\252\214\079\187\253\146\107\211\238\200\227\055\119\122\254\152\151\009\140\120\068\017\134\237\182\078\010\084\118\046\117\187\122\077\247\253\117\251\114\007\046\033\001\246\224\000\203\224\004\220\176\138\111\021\137\138\021\191\226\219\061\191\120\202\241\123\062\013\175\008\215\246\036\080\053\241\234\050\165\205\057\105\025\057\241\062\145\201\066\216\126\026\070\019\152\072\061\039\101\105\112\047\170\091\160\092\132\235\137\160\079\028\064\187\130\167\102\245\086\145\240\012\252\146\008\051\246\053\091\198\150\177\027\176\241\181\221\063\235\238\217\191\043\172\154\223\155\124\030\005\044\229\215\211\229\110\161\040\092\176\028\172\072\084\089\008\056\163\127\028\045\093\079\145\159\159\075\187\150\122\030\245\158\168\120\193\057\086\143\056\128\058\023\056\000\023\137\154\199\220\128\035\070\255\252\046\025\016\010\207\180\047\121\224\179\114\109\154\246\033\048\146\063\112\080\135\217\055\185\129\144\048\157\148\185\151\105\096\239\184\176\036\004\232\234\189\226\024\181\023\098\142\108\127\234\092\161\118\077\147\091\176\141\161\174\038\199\003\046\100\176\154\113\052\193\060\167\143\009\143\042\160\124\187\231\174\069\139\217\154\196\236\236\216\054\115\234\244\209\168\170\207\234\087\088\120\047\223\046\088\001\053\061\140\052\173\210\137\203\246\141\212\174\144\085\088\207\181\252\094\215\088\085\224\210\064\179\075\084\011\131\089\145\090\005\047\112\033\095\048\005\071\224\202\051\045\036\005\160\164\253\065\192\150\202\183\123\142\079\126\146\255\212\153\158\230\244\155\239\147\102\212\162\065\122\160\168\199\006\145\102\009\162\204\180\235\068\234\130\160\214\007\008\087\082\242\245\166\000\207\122\239\021\130\091\027\166\058\230\224\004\220\036\105\033\222\042\138\057\099\246\223\027\202\005\064\093\057\070\236\136\249\253\191\033\130\116\093\063\057\191\143\196\115\207\186\121\148\231\248\229\108\065\037\089\021\002\061\186\183\117\213\189\080\231\042\236\163\017\028\069\097\084\231\088\251\169\013\036\231\141\185\002\103\140\254\004\079\097\157\048\229\135\234\186\177\101\209\134\196\212\124\118\036\122\227\157\237\093\054\192\086\200\177\013\090\070\009\065\242\123\190\189\162\077\143\184\094\070\080\074\245\168\104\190\176\079\124\108\201\154\132\217\181\060\238\169\172\253\225\032\161\099\224\006\028\169\156\185\184\245\153\018\214\106\044\098\203\177\240\201\177\143\006\059\130\010\185\180\009\112\093\008\072\205\245\168\001\080\069\038\121\110\223\123\025\069\147\028\101\156\057\167\134\053\216\028\108\105\105\088\244\242\234\032\048\237\023\097\178\102\178\143\016\249\113\032\010\047\108\038\127\027\170\130\222\002\167\145\031\150\051\142\200\171\100\029\133\115\017\106\047\011\208\238\092\100\103\176\176\097\205\245\098\152\066\224\114\005\197\186\127\217\084\075\210\228\177\178\219\072\215\247\081\207\099\035\127\148\166\095\109\146\163\140\179\182\175\000\080\031\050\202\215\077\159\229\159\036\057\230\021\235\248\221\183\061\020\140\196\042\132\116\062\110\018\002\185\095\183\059\147\172\047\214\018\186\100\087\175\133\142\099\245\243\217\200\167\238\109\152\013\220\128\035\149\051\023\183\130\153\063\104\152\175\059\241\041\255\239\088\009\146\117\143\126\227\251\205\122\053\093\243\171\202\239\240\071\006\205\209\083\051\093\008\116\065\080\243\118\159\046\175\173\019\175\147\079\165\156\068\214\162\220\119\071\027\107\189\177\130\228\006\092\129\051\133\079\149\211\194\058\202\164\235\223\176\107\119\187\236\220\212\009\254\095\073\189\121\098\003\127\228\129\239\055\138\131\236\144\254\179\158\224\047\116\250\084\073\066\055\196\207\236\080\130\208\045\085\254\092\093\205\225\213\096\015\215\208\043\128\161\225\030\163\026\077\191\142\169\142\057\056\001\055\088\006\087\224\140\149\063\064\213\246\141\001\244\207\155\077\031\059\200\223\188\120\129\029\075\036\237\129\039\154\043\087\172\229\085\052\124\054\018\031\131\078\250\228\078\188\158\178\006\032\074\023\132\078\230\010\124\092\077\071\115\027\234\249\116\173\239\100\247\166\199\028\234\061\247\093\012\243\196\011\092\128\019\044\131\035\112\197\202\095\032\107\187\130\064\219\151\044\209\039\079\029\077\078\156\188\008\241\237\007\255\172\057\008\051\230\010\010\067\045\221\163\052\080\039\046\023\134\172\094\096\237\185\075\210\142\213\226\136\162\005\042\154\244\097\005\125\242\122\224\066\190\156\146\113\052\105\208\126\253\083\052\133\032\208\102\005\146\239\217\076\029\231\187\167\207\178\189\216\120\239\150\111\005\155\175\187\083\216\036\216\172\101\157\202\218\064\214\228\081\148\081\064\079\253\125\217\116\171\132\194\132\163\135\218\063\185\094\037\189\044\080\221\098\092\016\021\181\158\186\071\095\005\241\193\132\058\023\056\000\023\105\224\199\246\130\035\086\254\030\161\137\223\146\011\048\125\192\048\095\127\252\144\216\217\011\058\158\108\218\111\184\099\141\011\244\096\136\010\004\169\188\060\212\210\052\093\051\085\243\075\005\120\084\038\224\218\191\171\184\027\185\095\209\010\117\123\238\136\024\171\041\000\180\225\098\194\162\024\248\245\056\200\184\049\114\071\009\131\080\190\068\165\127\215\158\252\220\233\249\207\217\145\051\167\248\046\108\184\241\218\045\226\254\059\190\029\204\214\199\247\227\014\138\053\249\014\073\152\254\168\215\039\019\208\003\208\200\032\080\106\016\070\061\104\026\180\217\071\003\246\224\000\203\224\004\220\024\252\254\052\193\111\242\021\050\147\005\160\254\206\037\233\211\253\252\229\110\135\157\205\162\207\038\222\174\181\101\002\179\009\004\011\218\030\209\026\071\017\092\212\178\176\175\094\240\235\132\128\144\022\169\166\177\154\206\041\005\030\152\003\251\068\216\099\046\192\009\163\063\055\215\182\240\155\186\000\226\123\116\086\087\016\143\121\058\246\053\073\090\056\190\124\021\239\167\054\032\125\094\021\055\096\179\006\165\239\248\041\209\127\191\173\067\020\145\114\139\083\065\235\093\230\223\055\038\210\115\126\096\159\164\125\049\023\224\164\138\233\151\156\011\125\133\071\064\152\197\002\252\127\190\104\179\079\177\241\091\247\253\105\099\237\149\215\114\090\146\059\179\174\015\248\104\088\234\251\047\026\137\148\221\229\002\212\125\233\148\244\162\246\160\168\030\237\119\249\127\245\124\192\026\152\099\025\028\128\011\207\180\175\244\001\074\091\109\223\150\022\034\194\156\060\121\056\077\011\011\085\040\195\192\041\243\102\146\252\042\086\064\191\030\008\162\124\127\209\117\152\187\169\024\021\017\002\230\149\241\104\218\111\178\132\062\110\082\174\087\045\110\198\193\164\022\245\051\155\246\027\011\065\021\173\064\251\244\041\254\191\231\206\240\061\216\120\215\045\223\012\110\189\225\171\129\171\034\232\147\013\084\177\002\116\186\216\073\186\105\222\159\079\245\177\088\021\236\148\132\049\044\249\101\063\237\247\141\254\077\235\128\049\176\198\050\176\007\007\006\211\239\212\126\095\011\096\079\011\063\225\059\163\136\133\105\064\248\068\195\229\006\124\181\135\178\002\085\132\064\021\004\019\177\182\224\143\058\190\042\249\046\237\119\221\059\181\093\098\012\204\129\189\103\218\231\103\001\060\002\194\146\037\104\159\103\039\098\041\076\002\194\141\087\253\154\248\230\087\255\160\081\197\047\154\130\065\031\048\124\132\192\070\164\205\108\155\246\175\074\190\245\193\087\216\169\020\239\000\091\096\140\191\129\057\176\119\164\125\109\007\183\206\249\000\109\075\154\152\011\198\225\125\252\213\206\012\251\012\043\031\190\255\241\070\107\241\018\238\019\012\234\177\128\173\072\082\069\008\092\130\224\234\182\216\161\042\249\174\200\223\119\172\192\020\216\038\065\109\140\053\048\247\072\251\024\115\204\009\032\005\160\106\090\136\062\121\044\013\008\151\142\045\199\131\137\070\093\209\113\228\017\084\210\149\183\110\045\133\041\211\121\124\198\020\213\088\243\000\166\192\022\127\103\088\183\251\073\251\188\045\064\197\128\016\025\193\059\023\206\179\131\216\248\091\095\251\195\198\053\235\110\016\062\165\097\151\021\176\101\005\250\062\117\010\130\141\120\027\249\148\223\239\087\251\101\003\150\192\020\203\192\024\088\019\015\124\188\003\191\042\046\160\138\021\152\060\121\132\191\210\011\086\190\215\080\065\180\001\226\147\021\248\008\129\143\032\248\118\023\241\253\146\095\109\172\233\189\000\203\060\237\075\049\158\172\162\253\149\093\128\195\010\180\077\150\224\204\036\223\127\246\052\127\023\027\110\191\241\222\224\206\155\031\008\170\004\071\190\065\145\238\171\125\009\235\183\048\099\018\040\042\104\244\013\122\125\131\093\096\008\044\177\012\108\129\177\069\243\219\085\180\191\095\011\192\108\169\199\209\143\227\180\048\100\073\197\228\225\007\190\235\140\005\092\174\192\238\027\059\222\038\187\218\235\230\093\111\151\098\170\116\146\130\107\048\253\054\140\128\097\178\062\198\020\216\058\210\062\086\171\005\232\039\045\188\120\129\077\125\118\050\077\011\175\090\117\157\248\221\175\063\214\048\089\129\186\133\192\229\243\077\147\065\077\143\134\093\231\173\147\124\074\251\129\029\048\196\050\048\005\182\179\077\251\250\178\000\150\128\144\148\196\035\007\248\047\103\190\096\039\179\180\176\185\108\201\114\110\242\229\117\009\129\073\016\102\147\009\152\206\081\046\048\213\067\190\122\030\096\006\236\176\012\044\129\169\069\251\089\085\211\223\143\011\240\125\078\144\244\083\089\090\184\168\185\152\061\250\141\039\026\052\000\246\226\140\143\016\184\004\161\159\000\208\036\056\020\241\190\228\251\062\043\232\213\251\159\104\000\059\180\083\116\218\231\093\239\175\069\000\042\164\133\201\131\162\201\163\252\173\246\057\182\015\027\183\222\241\072\099\211\250\205\194\156\250\152\125\162\042\004\122\116\236\018\132\042\213\063\087\085\208\069\188\058\006\138\124\031\191\047\215\001\043\096\150\000\027\099\008\044\137\007\062\125\165\125\117\089\000\159\180\016\239\019\236\084\210\194\102\072\017\108\113\005\084\118\096\139\178\233\084\205\175\210\231\179\175\043\021\140\008\193\165\082\097\155\223\207\210\190\252\105\095\134\097\165\103\253\003\177\000\142\180\080\127\161\036\185\169\056\109\057\244\249\084\242\172\154\109\222\116\167\184\251\246\223\009\108\185\189\205\058\232\066\096\178\006\062\145\127\149\018\176\233\092\038\173\055\165\122\062\126\031\219\128\017\176\194\223\192\014\024\050\122\110\255\116\063\105\223\032\044\128\053\032\060\188\159\239\012\187\169\128\060\124\255\119\155\102\173\040\011\001\021\024\218\172\129\075\024\170\188\027\104\035\221\166\245\084\192\231\034\095\061\103\142\081\055\197\206\035\240\027\158\005\232\231\057\065\183\019\011\114\246\086\209\170\241\171\248\035\015\060\222\048\251\069\183\230\232\064\251\018\229\147\014\086\201\004\116\095\111\243\247\046\242\123\110\242\241\006\048\194\114\242\118\079\140\093\029\245\254\218\045\064\213\233\099\199\014\242\093\113\014\123\052\149\240\239\053\087\174\088\205\067\199\092\064\147\239\164\002\068\031\083\237\147\022\186\246\165\167\145\119\140\110\161\020\203\024\200\199\255\192\004\216\224\111\096\005\204\088\159\211\188\134\229\002\124\211\194\036\043\056\117\036\077\011\057\231\201\148\166\116\098\165\089\008\092\046\065\119\011\062\194\224\074\011\125\099\000\253\154\198\044\128\024\015\069\062\176\000\038\192\038\073\251\142\204\110\154\215\080\004\160\234\244\177\216\164\189\125\254\115\246\033\054\222\125\251\067\113\160\115\151\048\009\129\143\075\048\089\004\061\239\246\173\254\249\184\005\202\212\187\074\221\042\241\038\242\129\005\048\193\058\096\004\172\216\044\166\121\141\194\002\120\165\133\133\183\138\178\151\025\165\016\232\154\232\114\009\062\130\064\009\068\165\026\128\225\060\182\058\132\203\228\171\093\078\101\151\088\160\245\243\118\207\072\044\064\133\180\048\239\211\103\217\209\211\167\082\087\112\253\053\183\137\173\119\060\218\144\066\160\107\134\205\037\232\130\064\001\108\035\210\183\219\130\065\211\181\125\076\190\058\102\096\000\044\176\012\108\128\017\171\248\118\207\200\004\192\051\045\044\088\135\079\247\037\111\021\125\046\203\157\065\016\048\151\016\184\004\193\102\021\250\121\038\096\059\214\102\125\116\226\093\228\099\236\178\076\014\076\128\013\235\227\237\158\145\010\064\229\233\099\017\107\079\102\111\021\173\088\118\037\255\206\131\127\222\212\129\009\009\173\114\009\002\165\153\062\025\065\149\200\223\100\105\108\196\155\200\199\223\024\059\048\192\223\009\038\081\061\211\188\134\110\001\170\166\133\039\014\241\221\095\180\217\161\244\145\231\159\224\145\039\087\253\162\026\023\248\010\130\173\080\083\071\016\072\157\219\151\120\106\092\024\051\198\142\125\128\005\048\025\070\218\055\072\023\080\041\045\084\223\042\146\063\054\097\210\148\208\240\000\069\023\004\147\048\212\233\002\244\107\153\158\008\022\133\182\156\205\168\099\158\237\219\061\115\066\000\028\211\199\168\183\138\222\059\119\134\191\143\141\119\222\252\096\176\229\166\251\002\074\008\034\194\212\219\051\002\115\125\191\031\023\096\058\159\201\037\232\196\083\228\099\172\024\051\150\129\001\176\176\164\125\237\065\105\255\048\044\000\179\165\052\199\014\038\111\021\117\211\128\240\201\134\249\097\075\199\104\017\092\190\223\247\093\000\215\003\034\091\044\224\123\191\121\010\156\141\021\099\007\006\172\230\105\094\035\019\128\170\211\199\046\076\179\147\167\179\233\099\215\174\187\073\252\246\221\127\220\048\153\099\031\065\240\241\253\174\086\053\022\168\066\060\026\198\136\177\038\105\095\060\118\096\192\106\158\230\053\082\011\224\049\125\140\105\079\011\095\235\092\076\124\095\242\083\103\242\229\135\170\130\016\058\204\177\111\080\232\019\011\184\076\189\041\222\192\216\228\079\236\097\204\024\059\171\240\118\079\221\228\015\210\005\084\169\016\226\173\162\196\010\044\105\045\227\079\124\231\175\155\062\001\154\010\188\041\078\168\234\251\125\143\183\093\219\214\048\054\140\049\073\251\210\049\087\074\251\006\209\248\160\078\172\125\141\140\250\112\209\056\235\125\215\102\098\227\230\240\143\150\092\206\110\194\001\135\142\125\020\110\127\237\217\206\187\123\095\015\207\078\159\118\126\153\132\254\012\107\189\191\131\029\245\241\134\051\218\178\177\021\252\214\027\238\017\015\221\251\088\099\125\246\059\190\231\063\103\031\028\216\035\126\204\122\047\120\076\105\025\064\233\205\222\065\104\063\218\176\126\045\188\237\010\020\099\064\094\216\116\075\216\108\045\101\155\000\212\147\191\255\131\069\108\030\054\204\241\195\088\135\089\239\031\137\005\048\088\001\185\060\097\178\004\235\054\070\247\172\088\025\109\017\065\225\203\022\095\250\134\025\062\113\186\183\251\200\001\254\186\069\243\039\169\088\096\080\218\063\010\011\208\050\228\182\083\114\091\012\208\139\000\105\124\117\116\227\226\049\054\017\011\066\243\075\078\252\076\028\233\079\078\029\231\031\042\026\062\197\006\056\205\107\206\088\000\194\010\048\075\060\096\250\226\229\124\104\211\134\130\216\148\197\244\015\092\251\135\034\000\014\087\096\250\202\101\139\205\207\230\138\250\135\102\250\135\237\002\040\087\096\010\012\047\005\001\096\046\242\135\213\248\176\046\100\112\005\170\037\160\182\205\071\001\096\140\158\228\049\084\211\063\116\001\208\132\128\138\009\116\159\223\154\167\228\083\049\065\097\251\176\200\031\186\000\056\132\128\205\115\237\103\134\012\104\100\228\143\068\000\044\066\112\041\144\111\019\130\161\147\063\050\001\032\132\224\082\022\128\145\145\063\082\001\112\008\194\124\019\008\035\185\163\034\126\206\008\064\005\097\152\055\109\212\164\047\180\133\182\208\022\218\066\091\104\011\109\161\045\180\075\188\253\063\043\210\003\244\056\185\057\083\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cosmic_hud_pill.png (ảnh, không phải mã chương trình)
assets["cosmic_hud_pill"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\240\000\000\000\044\008\006\000\000\000\091\169\053\198\000\000\004\108\073\068\065\084\120\218\237\157\075\107\083\081\020\070\239\077\210\104\027\003\062\161\042\062\139\003\065\090\005\065\058\018\029\101\162\003\029\022\252\001\237\204\129\224\047\016\028\116\102\127\128\208\097\029\232\036\035\197\081\016\004\109\017\028\072\125\162\022\124\066\076\171\105\030\238\207\156\214\235\181\169\198\166\233\169\172\005\187\225\166\218\193\014\139\115\114\030\123\007\001\000\172\091\194\149\254\129\051\199\175\158\182\151\065\139\126\139\062\139\094\139\140\069\130\244\002\044\082\179\040\089\204\088\076\091\076\089\020\110\221\191\116\187\227\002\155\180\039\236\101\200\226\156\069\086\239\149\190\189\175\206\149\063\215\202\149\082\189\090\155\175\027\124\100\000\011\162\133\097\144\076\116\133\233\084\038\236\078\111\078\100\054\108\079\186\095\021\045\110\088\140\155\204\247\086\085\096\039\238\069\139\092\173\086\169\191\043\062\169\124\040\062\171\124\158\125\089\173\218\051\031\019\192\223\145\076\164\194\205\061\123\147\219\178\007\082\059\178\135\082\009\123\182\183\243\022\163\173\136\028\182\032\239\021\123\025\158\175\206\213\095\127\124\080\126\243\105\106\030\105\001\218\035\243\174\045\253\093\187\183\030\075\119\037\187\229\228\152\073\124\185\045\002\155\184\071\236\229\154\197\209\055\159\038\203\207\223\021\202\136\011\176\058\034\239\223\049\152\222\181\101\032\109\143\015\045\070\076\228\071\255\044\176\091\160\186\110\163\238\166\039\111\239\124\253\240\229\105\133\052\003\172\046\219\054\029\076\029\218\121\106\163\141\198\095\236\241\194\114\011\093\225\031\228\157\040\125\123\095\127\252\058\255\085\011\084\164\022\160\051\104\161\235\240\238\220\198\204\134\237\114\244\124\051\137\195\101\166\205\121\147\183\231\209\171\155\115\229\202\044\083\102\128\014\147\078\245\132\071\246\156\237\054\137\103\237\049\183\212\116\186\217\094\237\053\077\155\053\242\034\047\192\218\032\247\228\160\092\012\026\235\080\193\031\005\118\171\205\071\245\157\151\105\051\192\218\034\007\229\162\156\116\110\054\023\216\237\243\014\107\181\153\005\043\000\063\144\139\114\082\110\058\071\155\142\192\023\181\207\171\173\034\210\006\224\015\114\082\110\006\141\131\084\191\011\236\204\206\233\144\006\251\188\000\126\033\039\229\166\028\141\142\194\209\017\120\072\199\035\117\194\138\116\001\248\135\220\172\053\006\215\161\165\004\062\167\179\205\140\190\000\254\142\194\114\052\104\092\034\250\041\176\059\180\145\213\197\004\210\004\224\047\206\209\172\115\118\113\004\214\125\222\064\183\138\072\017\128\191\068\028\029\140\010\220\175\251\188\076\159\001\252\159\070\203\213\160\081\064\099\081\224\062\014\109\000\172\015\156\171\125\081\129\123\085\073\131\212\000\248\143\115\181\055\042\112\070\101\112\072\013\192\122\152\070\255\112\053\019\021\024\000\214\033\011\002\151\084\112\139\116\000\248\143\115\181\020\021\120\070\213\242\072\013\128\255\056\087\103\162\002\079\171\002\000\169\001\240\031\231\234\116\084\224\041\213\169\077\054\074\091\002\128\183\211\231\084\232\106\074\079\069\005\046\232\135\234\212\146\034\000\127\137\056\090\088\020\216\021\204\042\170\200\052\041\002\240\023\231\104\113\161\200\093\244\123\239\013\085\136\103\026\013\224\239\244\089\142\006\141\086\044\065\092\224\241\132\171\016\079\170\000\252\067\110\186\022\044\227\191\009\236\250\177\228\213\222\129\081\024\192\191\209\087\110\202\209\104\239\164\248\214\209\168\122\179\168\189\003\041\003\240\007\057\233\250\038\141\070\223\255\069\096\103\246\152\122\179\168\189\003\105\003\088\123\228\162\235\151\052\022\239\092\216\172\051\195\221\249\234\220\192\228\139\137\089\174\025\002\172\029\058\180\049\176\239\124\143\141\190\147\038\239\201\248\239\155\157\190\026\081\099\037\245\102\081\123\007\210\008\208\121\228\158\028\116\077\206\070\150\250\055\052\055\003\240\116\228\253\231\230\102\049\137\105\047\010\208\225\239\188\043\110\047\026\145\152\006\223\000\029\160\237\013\190\099\034\171\177\210\176\218\059\168\066\188\138\076\035\050\064\123\196\213\033\013\237\243\186\173\034\173\054\095\254\155\255\219\210\002\149\107\233\160\222\044\185\154\043\050\173\058\181\042\117\137\204\000\173\073\171\139\009\058\219\172\227\145\238\132\085\222\098\052\190\085\212\054\129\099\034\171\189\131\042\196\103\245\158\074\093\106\161\075\005\183\084\179\199\224\083\002\088\016\045\012\127\084\210\208\101\124\045\080\185\043\129\162\024\052\206\054\143\183\034\238\138\004\142\201\172\133\046\021\153\086\157\090\149\186\084\181\060\021\220\162\064\000\192\079\180\139\163\050\056\170\164\161\203\248\186\207\091\088\110\129\010\000\254\115\190\003\126\074\017\151\057\065\199\213\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_actions_panel.png (ảnh, không phải mã chương trình)
assets["cyber_actions_panel"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\001\004\000\000\000\200\008\006\000\000\000\014\085\159\113\000\000\004\160\073\068\065\084\120\218\237\219\193\106\019\121\028\192\241\036\109\146\134\006\026\091\017\065\040\230\038\130\152\203\158\244\208\007\240\224\003\244\208\171\151\245\017\138\143\224\094\188\246\224\003\236\193\007\232\065\079\123\169\008\226\045\082\088\016\177\053\133\148\054\073\155\236\255\167\099\118\172\046\022\217\067\205\124\062\048\076\219\120\250\195\239\235\204\228\063\165\018\064\166\124\222\127\120\231\198\131\187\233\180\150\142\078\058\218\233\104\165\163\098\009\225\194\025\167\163\151\142\110\058\118\210\177\253\226\205\147\231\255\075\016\082\008\214\211\105\227\104\116\112\189\127\252\254\228\104\216\059\029\140\250\227\147\241\112\082\042\077\044\061\092\192\255\231\231\043\181\114\189\218\172\052\106\173\185\230\194\149\249\070\117\233\109\250\096\043\133\225\233\079\005\033\133\224\086\058\109\246\007\031\110\239\247\187\195\195\193\222\169\133\134\095\211\098\125\101\110\185\217\174\053\235\151\095\166\095\031\165\048\188\058\119\016\082\012\238\165\211\227\119\007\175\135\031\015\119\071\150\019\102\195\165\197\213\234\213\165\155\181\244\227\195\020\133\103\063\012\066\196\224\116\050\250\227\239\253\157\035\087\005\048\155\087\011\215\150\059\141\185\114\245\247\179\081\040\127\231\054\225\207\221\189\191\142\197\000\102\059\010\171\043\191\045\164\031\239\231\111\031\206\126\075\176\025\183\009\098\000\179\045\102\060\102\061\102\062\255\247\074\238\234\096\061\030\032\122\102\000\197\016\179\030\051\159\125\147\248\205\021\194\070\124\155\096\153\160\056\178\153\223\248\042\008\177\233\040\246\025\184\085\128\226\221\058\196\236\103\027\015\167\087\008\107\177\233\200\242\064\241\100\179\191\150\015\066\039\118\032\090\026\040\158\108\246\059\249\032\180\099\059\178\165\129\226\201\102\191\157\015\066\235\243\187\009\064\209\100\179\223\202\007\161\226\069\037\040\170\201\180\005\094\095\006\166\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\016\004\064\016\000\065\000\004\001\040\070\016\198\165\082\217\106\064\033\149\179\006\252\027\132\222\124\165\166\008\080\064\217\236\247\242\065\232\214\171\077\183\015\080\064\217\236\119\243\065\216\105\212\090\115\150\006\138\039\155\253\157\124\016\182\155\011\087\230\045\013\020\079\054\251\219\211\032\188\120\243\228\121\163\186\244\118\177\190\226\042\001\010\036\102\062\102\063\026\144\191\066\008\091\203\205\118\205\018\065\113\100\051\191\245\229\247\105\016\082\033\158\054\235\151\095\094\090\092\173\090\038\152\125\049\235\049\243\049\251\223\004\033\243\232\234\210\205\154\091\007\152\253\091\133\152\245\152\249\252\223\191\010\066\042\197\171\116\122\120\109\185\211\016\005\152\221\024\196\140\199\172\103\051\063\245\221\205\072\119\110\060\184\151\078\143\223\029\188\030\126\060\220\029\089\066\152\157\219\132\236\202\032\098\240\236\236\231\255\185\059\049\069\225\086\058\109\246\007\031\110\239\247\187\195\195\193\222\169\229\132\095\247\170\032\030\032\198\051\131\184\077\056\123\101\240\195\032\228\194\176\158\078\027\071\163\131\235\253\227\247\039\071\195\222\233\096\212\031\159\140\135\147\082\105\098\165\225\194\041\127\218\142\028\059\016\099\211\081\236\051\136\175\022\211\007\091\249\007\136\063\021\132\092\024\238\166\211\090\058\058\233\104\167\163\085\242\182\036\092\068\241\162\082\188\155\016\219\145\099\007\226\246\151\125\006\000\231\246\015\115\151\032\154\022\038\248\186\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_card.png (ảnh, không phải mã chương trình)
assets["cyber_card"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\001\004\000\000\000\100\008\006\000\000\000\096\139\078\228\000\000\003\122\073\068\065\084\120\218\237\219\191\111\019\103\028\192\225\179\125\182\019\048\040\063\020\164\072\069\130\197\076\012\157\200\095\128\148\037\051\115\198\014\025\058\055\083\152\025\024\024\153\153\089\034\245\047\008\083\135\078\245\002\018\149\042\129\146\084\197\144\216\062\219\125\095\124\054\071\138\005\234\068\124\207\035\189\050\036\153\078\250\126\242\222\123\151\036\001\200\085\190\246\003\247\218\187\183\195\199\118\088\091\097\181\195\090\015\171\234\210\193\119\111\020\214\113\088\157\176\142\194\058\124\209\121\250\242\127\005\033\015\193\222\112\052\216\233\158\191\205\206\250\167\089\047\235\142\178\097\127\156\036\099\151\026\046\193\239\251\180\214\168\052\211\086\117\185\177\154\182\150\054\210\090\181\254\060\124\227\241\188\048\084\230\196\224\065\248\056\056\233\190\202\078\223\191\030\008\000\044\070\032\086\175\222\172\175\181\110\165\225\063\251\033\010\207\190\026\132\016\131\159\250\217\135\159\223\252\243\199\121\111\240\110\228\034\194\098\105\214\175\085\111\092\191\179\212\072\175\060\010\081\120\050\055\008\113\103\016\098\240\240\175\191\127\063\203\134\061\219\002\088\080\105\173\089\217\092\185\187\028\162\240\075\113\167\080\185\112\102\240\235\159\039\191\245\236\012\160\028\059\133\031\214\126\108\134\127\222\159\158\041\020\159\022\236\197\051\003\049\128\114\136\179\030\103\062\206\254\244\107\213\233\238\032\062\077\152\028\032\002\101\017\103\062\206\126\126\135\048\219\033\108\199\071\139\158\038\064\217\140\147\201\236\127\124\215\104\022\132\173\248\158\129\139\003\229\147\207\254\086\049\008\237\248\210\145\075\003\037\060\075\152\204\126\187\024\132\245\201\027\136\064\217\228\179\191\094\012\066\213\249\001\148\247\028\097\218\002\127\164\004\204\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\128\032\000\130\000\008\002\032\008\192\247\020\132\081\146\084\092\013\040\165\074\222\128\079\065\056\078\107\013\069\128\018\202\103\255\184\024\132\078\051\109\185\125\128\018\202\103\191\083\012\194\209\114\099\053\117\105\160\124\242\217\063\042\006\225\176\181\180\145\058\071\128\242\157\031\076\102\063\057\156\005\225\069\231\233\203\090\181\254\124\245\234\205\186\011\004\229\017\103\062\206\126\108\064\113\135\016\061\094\107\221\074\155\245\107\206\018\160\012\103\007\097\214\227\204\199\217\159\126\109\054\252\121\033\246\111\092\191\179\148\214\154\238\029\096\129\197\025\143\179\030\103\126\186\059\184\184\067\136\081\120\214\072\175\060\218\092\185\187\108\167\000\139\187\051\136\051\030\103\061\206\252\231\039\010\095\112\175\189\251\032\124\028\156\116\095\101\167\239\095\015\146\100\236\042\194\165\087\249\120\102\144\223\038\236\095\140\193\220\032\228\081\184\029\062\246\134\163\193\078\247\252\109\118\214\063\205\122\089\119\148\013\251\099\129\128\203\017\128\248\210\081\124\207\032\062\090\140\079\019\226\001\098\060\051\040\222\038\124\083\016\046\132\097\059\172\173\176\218\097\173\039\254\006\002\046\131\248\058\114\124\003\049\190\116\020\223\051\056\156\023\002\128\255\248\023\094\069\247\196\176\215\169\146\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_core.png (ảnh, không phải mã chương trình)
assets["cyber_core"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\001\024\000\000\000\240\008\006\000\000\000\219\238\123\215\000\000\026\171\073\068\065\084\120\218\237\157\077\175\037\069\029\198\111\247\189\131\003\162\232\068\003\049\241\045\024\054\196\004\066\064\086\068\023\108\072\088\185\098\103\002\049\225\003\248\041\248\000\036\006\019\119\172\092\153\184\097\129\113\133\018\034\137\113\067\032\010\036\070\035\025\229\069\025\025\111\183\093\206\153\225\208\183\171\234\255\090\093\093\253\060\201\201\229\229\156\062\167\187\171\126\253\060\255\170\174\062\057\129\032\008\114\082\071\125\227\051\079\190\248\131\233\207\227\211\235\225\233\117\239\244\186\050\189\078\113\008\033\168\121\157\079\175\171\211\235\173\233\245\234\244\122\233\133\095\062\245\178\009\096\038\176\060\051\253\121\118\122\221\055\140\195\120\245\131\119\174\127\248\239\191\255\247\147\235\255\026\131\112\236\033\168\113\023\050\233\182\075\159\239\190\112\199\087\207\174\124\241\027\151\250\174\015\220\120\099\122\061\063\129\230\005\017\096\038\176\060\048\253\121\110\122\061\250\222\251\127\254\228\079\127\249\221\199\239\254\237\245\107\195\120\142\035\014\065\059\085\223\157\158\124\253\238\007\046\127\251\107\143\220\254\149\187\190\117\219\244\159\094\153\094\063\153\064\243\058\025\048\019\092\126\056\253\249\217\181\235\031\157\252\225\205\095\125\244\246\095\095\187\134\067\011\065\208\177\190\121\207\067\151\191\251\157\039\238\188\124\233\206\240\175\079\079\144\249\069\022\048\007\184\252\060\184\150\223\254\241\197\247\063\254\207\063\007\028\074\008\130\150\116\251\231\190\212\127\239\254\167\238\058\184\153\031\205\033\211\045\196\162\095\079\112\057\255\205\239\127\250\015\196\033\008\130\040\177\233\177\007\127\252\229\009\050\097\208\231\251\199\113\169\159\189\247\185\016\139\130\115\001\092\032\008\162\040\176\034\048\035\176\227\228\070\221\246\228\002\096\014\163\069\143\134\154\011\098\017\004\065\028\005\102\004\118\004\134\028\088\114\193\193\060\027\234\046\040\232\066\016\036\081\096\071\096\200\201\141\105\045\159\002\230\048\137\238\190\048\020\141\195\004\065\144\084\007\134\220\119\096\202\045\007\243\120\152\068\023\230\185\224\016\065\016\036\213\141\185\114\067\152\128\251\248\049\096\030\014\051\116\081\216\133\032\072\163\192\144\192\146\147\027\183\020\221\002\204\189\097\250\063\014\015\004\065\090\029\088\114\239\049\096\174\132\123\139\112\104\032\008\210\234\192\146\043\199\128\057\197\141\139\016\004\089\232\192\146\211\099\192\064\016\004\153\011\128\129\032\008\128\129\032\008\128\129\032\008\002\096\032\008\002\096\032\008\002\096\032\008\130\046\234\012\135\000\138\094\125\058\250\067\035\112\155\009\004\192\064\044\104\000\070\016\000\003\021\005\137\231\111\003\120\000\024\008\064\041\182\015\000\014\000\003\001\040\000\014\004\192\000\040\000\014\004\192\064\128\138\232\248\000\054\000\012\084\017\088\186\238\180\043\189\095\227\120\062\122\031\051\128\006\128\129\010\066\101\013\144\112\127\139\037\120\224\106\000\024\200\009\042\053\193\068\251\187\045\160\003\216\000\048\000\203\078\161\194\217\047\075\216\000\052\000\012\192\178\018\080\250\206\238\214\180\097\180\123\056\232\124\159\053\192\001\104\000\024\128\197\009\042\150\000\209\126\151\006\064\022\238\006\160\001\096\118\013\022\045\084\074\194\196\234\247\073\160\163\133\013\064\003\192\000\044\013\000\069\178\015\092\224\220\060\118\000\013\000\003\176\084\006\021\143\218\142\182\056\123\188\127\028\216\104\092\013\064\003\192\052\003\023\073\167\214\064\165\244\136\083\234\251\248\029\095\007\027\009\104\000\025\000\102\023\096\145\064\165\246\225\107\205\220\023\009\108\036\160\129\155\001\096\054\005\023\078\167\231\066\197\119\248\058\190\159\150\157\079\050\028\205\133\141\020\052\128\012\000\179\059\176\104\160\098\053\217\207\115\037\059\110\045\229\230\177\243\000\013\220\012\000\179\105\184\080\193\034\171\219\156\086\123\236\168\029\150\003\027\046\104\224\102\000\152\038\193\226\005\149\045\045\243\032\089\227\133\010\027\106\124\130\155\001\096\054\003\151\053\192\162\156\119\227\126\252\070\070\071\228\002\135\010\007\138\171\145\128\006\144\001\096\054\005\023\047\168\116\043\186\154\216\119\083\192\067\189\035\154\227\106\114\209\137\019\155\000\025\000\166\025\176\048\127\083\245\199\120\254\027\115\192\225\194\038\006\009\107\055\131\200\004\192\172\006\151\146\096\145\066\101\250\141\110\067\220\083\039\030\025\199\146\013\155\018\160\129\155\001\096\138\195\069\235\090\242\096\058\053\007\138\039\072\184\223\153\003\015\213\221\080\092\013\005\052\150\110\006\144\001\096\092\225\162\113\045\150\096\089\003\040\082\240\080\129\147\114\054\057\087\147\114\035\150\110\006\144\001\096\086\129\139\006\044\020\168\104\128\226\081\179\225\141\030\209\128\067\137\081\041\208\088\184\025\064\006\128\049\135\075\173\096\225\066\165\100\241\087\055\122\244\233\126\229\096\099\013\154\156\155\161\015\141\003\050\103\000\075\157\174\197\002\044\181\142\036\045\253\174\116\244\185\177\175\026\208\072\099\147\214\205\236\125\132\233\012\112\145\195\165\052\088\188\160\210\059\222\040\057\016\071\096\104\209\039\237\106\082\160\241\116\051\136\076\000\076\021\112\241\002\011\007\042\125\225\101\028\150\190\047\007\029\014\108\172\065\035\113\051\128\012\000\083\004\046\018\215\034\005\011\173\232\091\231\154\048\028\232\228\096\163\001\141\196\205\000\050\000\140\069\141\192\012\046\165\193\210\023\094\037\047\031\145\006\054\116\114\176\177\002\141\196\205\088\064\006\014\102\199\238\101\077\184\072\193\210\027\047\009\097\123\204\123\054\120\114\176\209\128\134\235\102\060\032\179\039\023\115\006\184\080\064\193\171\183\212\004\022\011\168\164\126\195\040\236\040\212\165\020\110\238\163\021\104\184\110\038\005\153\216\111\007\100\118\006\024\015\184\120\187\150\248\251\117\179\136\037\181\028\237\231\243\247\021\229\031\087\146\114\053\057\208\104\221\140\164\046\003\200\236\004\048\107\195\165\038\176\172\053\047\070\048\239\037\233\108\098\174\038\238\078\248\110\198\034\050\001\050\141\003\166\070\184\088\130\133\112\207\147\246\248\145\011\198\003\179\184\073\185\153\049\023\163\044\065\003\200\000\048\085\194\133\019\137\056\112\233\229\115\112\092\000\162\221\150\118\238\075\202\213\164\064\067\141\077\049\200\112\235\050\128\204\014\107\048\181\194\133\235\090\180\096\089\115\094\204\252\187\083\192\201\212\084\146\160\225\184\025\010\100\082\117\025\107\200\192\193\052\226\094\184\139\104\083\225\226\229\090\018\208\115\001\074\167\024\121\026\005\243\094\098\192\073\185\154\024\104\056\110\102\041\050\113\234\050\092\104\228\222\223\162\139\057\003\092\210\029\217\026\046\053\129\165\115\152\023\019\219\102\014\060\169\225\232\140\019\033\131\070\235\102\168\144\209\204\147\105\013\050\103\123\130\075\250\179\245\192\069\002\022\010\084\186\021\038\218\197\190\123\204\140\016\229\092\013\007\052\084\055\083\010\050\148\118\220\010\100\118\085\131\225\212\093\106\130\139\006\044\018\168\104\064\077\127\144\090\079\134\013\023\052\181\067\102\079\245\152\102\000\035\141\070\222\112\241\114\045\041\176\080\161\226\241\128\182\216\054\211\139\115\167\097\147\003\013\197\205\080\035\083\045\144\105\197\197\156\001\046\178\237\123\195\133\011\022\010\084\214\124\226\035\245\129\106\041\216\008\230\189\136\220\140\006\050\177\118\182\087\200\224\110\106\034\140\214\134\139\020\044\094\207\210\078\137\243\044\033\010\108\070\221\072\145\043\100\246\028\127\118\001\152\210\209\200\010\046\158\096\177\124\244\138\021\164\115\087\234\020\108\056\160\137\196\158\197\200\100\001\025\068\165\076\255\004\092\124\225\018\026\178\037\092\066\103\139\193\037\252\222\204\170\121\221\241\171\180\051\164\124\119\106\031\098\251\190\124\156\078\179\231\125\233\220\092\060\127\249\130\125\036\066\115\234\108\234\103\100\193\193\084\003\037\121\081\087\002\151\220\247\091\184\150\028\084\044\142\017\085\212\161\217\220\179\164\211\139\065\245\042\055\147\139\076\020\039\067\113\026\214\195\215\112\048\027\112\047\210\109\231\174\108\158\112\073\092\185\083\183\043\116\212\167\079\206\095\090\128\115\183\151\250\173\177\125\212\184\153\158\240\057\238\249\214\058\141\086\093\204\166\035\146\087\052\170\013\046\150\096\177\132\137\020\058\214\160\169\009\050\158\081\009\017\169\018\247\226\089\119\241\128\011\021\044\169\125\239\020\203\058\088\053\118\250\067\226\211\203\048\164\023\120\090\138\034\023\139\192\177\200\100\029\151\172\139\190\220\024\006\192\084\226\094\036\224\162\020\252\184\096\147\194\197\019\044\086\087\078\238\232\209\241\111\228\128\038\190\140\194\114\109\134\011\025\074\237\141\011\025\206\049\108\105\152\123\115\017\201\203\189\072\182\155\131\133\039\092\098\113\130\019\069\074\140\038\209\071\143\226\191\059\190\175\178\200\148\139\075\185\247\011\047\086\228\168\212\082\045\166\041\007\211\145\239\034\246\175\187\088\192\133\058\252\073\105\172\214\069\239\079\035\206\185\248\028\165\030\114\182\228\106\150\028\205\146\155\177\112\050\218\168\164\113\039\045\185\152\077\001\198\202\189\120\215\093\184\112\225\184\022\238\062\118\228\071\154\156\022\135\079\238\033\242\156\201\105\243\088\018\171\203\148\132\012\037\042\181\094\139\105\102\020\201\210\189\148\140\069\026\184\164\162\016\117\066\091\110\114\158\246\130\064\249\142\244\232\081\175\188\033\149\023\127\060\226\210\026\237\020\128\217\168\123\225\124\159\005\092\082\181\022\126\103\245\005\010\007\056\018\208\080\222\239\001\153\204\057\207\185\091\147\118\186\213\090\076\019\014\166\163\223\068\216\121\070\035\015\184\112\174\232\220\057\036\241\223\222\139\095\092\216\112\064\067\117\051\022\144\097\002\137\005\025\105\123\133\131\169\200\189\056\064\140\021\141\114\029\088\010\023\107\176\104\032\097\177\061\041\104\044\032\195\113\021\214\081\169\149\126\209\188\131\041\229\094\044\163\145\037\092\036\096\177\130\137\004\058\082\208\088\065\166\150\168\180\023\023\083\061\096\182\224\094\052\209\200\178\225\081\193\178\238\177\148\129\198\238\066\226\023\149\224\098\046\106\211\243\096\164\021\121\141\123\073\069\163\018\112\225\062\019\155\031\013\244\087\204\129\052\215\099\121\141\151\227\253\161\060\035\122\105\152\119\062\140\189\052\132\077\029\190\206\013\093\207\219\013\103\216\122\015\243\098\154\187\217\209\224\110\096\198\021\173\103\092\237\120\112\089\042\104\114\225\066\172\129\116\199\047\163\171\042\121\155\185\245\109\104\023\140\252\177\226\058\025\234\121\182\184\157\196\178\253\002\048\070\246\207\203\189\072\175\238\029\195\065\080\156\139\038\018\113\192\082\232\060\138\065\195\137\076\218\184\036\141\074\204\120\109\210\142\183\018\147\154\194\101\173\238\133\015\142\158\004\023\110\028\178\118\042\026\103\195\141\115\020\200\104\139\164\112\049\168\193\152\214\104\106\112\047\037\224\210\179\031\149\091\238\209\177\203\143\034\233\099\143\047\201\046\133\144\155\122\159\171\199\204\207\107\236\254\162\084\045\134\179\157\173\215\088\054\235\096\172\151\129\228\090\073\170\123\225\140\048\081\234\046\018\184\100\234\024\164\039\062\122\205\131\145\130\059\021\153\184\078\134\051\124\157\026\041\234\133\145\202\042\210\108\049\038\053\227\197\172\227\145\196\001\080\102\235\122\192\197\186\238\097\235\034\117\245\032\047\200\100\092\166\232\124\035\038\053\094\131\225\092\181\210\177\070\230\094\052\209\072\114\213\147\186\150\053\230\195\080\065\163\129\140\230\120\082\011\190\082\023\099\085\236\005\096\042\141\071\165\221\139\101\052\178\130\139\004\044\243\033\231\165\151\037\104\052\144\241\140\074\107\184\152\022\098\082\019\014\134\107\039\045\220\075\174\019\089\069\035\011\184\112\192\034\129\135\228\051\146\186\145\007\100\168\231\141\218\014\164\109\171\213\152\180\139\167\010\040\022\083\034\141\028\245\005\175\042\022\157\050\005\008\035\007\074\222\158\199\254\088\185\229\227\223\096\053\047\102\111\049\169\217\026\140\069\060\170\209\189\088\118\198\018\115\098\168\197\102\101\076\169\202\197\120\199\036\000\166\096\253\165\084\060\146\188\175\103\196\045\105\052\018\062\187\186\248\100\059\197\004\059\209\194\232\029\099\057\141\222\248\188\123\199\164\045\213\097\154\119\048\030\241\072\242\062\253\082\157\118\112\089\249\124\184\065\070\019\163\075\181\131\218\129\000\192\024\118\100\207\120\196\156\212\199\190\103\166\004\092\060\086\178\243\132\140\166\166\113\252\217\053\099\082\107\117\152\221\215\096\052\246\087\126\213\234\157\246\065\062\233\110\009\042\082\024\105\035\147\215\028\029\233\113\167\022\123\053\081\008\014\166\066\103\098\089\127\209\218\221\078\248\232\016\043\247\162\045\148\090\078\190\227\130\070\019\009\053\046\198\162\216\043\140\203\174\117\024\000\166\080\030\181\216\158\245\138\239\250\091\026\108\235\017\158\179\122\181\219\230\068\067\139\243\233\245\228\138\045\182\123\068\164\066\245\023\173\237\149\214\001\044\162\130\116\120\184\084\116\179\130\134\230\182\140\078\228\086\069\032\218\101\029\006\053\024\113\131\209\055\002\110\067\178\140\070\107\220\139\228\025\149\188\059\108\095\008\068\168\193\064\226\206\090\106\234\119\109\112\041\229\100\172\099\077\215\161\123\000\048\198\087\019\125\198\183\121\198\051\101\009\001\073\007\168\225\169\002\022\159\225\174\121\092\170\126\225\085\232\005\096\074\255\240\002\029\133\186\052\131\196\154\123\229\236\222\120\100\036\236\119\238\101\009\025\047\023\099\125\046\168\075\056\108\169\189\239\022\048\146\006\144\025\201\233\188\058\113\205\078\064\002\022\235\247\214\186\191\101\220\109\111\058\197\127\011\197\224\106\000\179\213\041\211\022\245\023\205\035\053\060\220\075\039\095\210\177\168\139\209\196\164\214\235\048\181\244\167\102\106\048\173\174\008\086\250\234\175\117\034\086\144\193\057\107\163\061\247\056\145\118\164\103\220\149\219\181\124\044\106\045\096\118\194\229\031\090\060\022\000\012\196\186\242\235\039\171\089\047\140\101\063\026\003\199\003\192\108\251\096\024\058\139\090\092\074\237\157\178\150\223\103\121\190\122\196\117\000\006\029\206\223\198\175\017\015\224\114\000\152\102\058\208\214\092\021\092\039\218\037\000\083\077\195\197\161\129\208\094\000\024\008\130\000\024\008\130\000\024\232\160\097\028\112\016\032\180\023\000\038\175\113\060\223\112\195\061\031\209\076\219\060\062\091\110\151\000\204\102\027\221\208\076\067\095\163\003\141\112\018\000\204\030\174\134\099\037\087\214\218\059\092\045\191\207\242\124\193\117\002\048\205\185\028\109\163\182\118\027\218\237\045\237\015\220\009\000\179\235\028\060\016\183\053\086\122\133\179\058\022\181\214\022\168\199\125\048\252\253\123\168\179\236\002\048\035\108\169\073\012\209\118\008\206\231\225\072\218\111\207\213\000\102\216\040\233\169\157\036\053\140\057\223\247\249\054\007\250\149\119\092\019\050\086\112\145\238\239\194\113\019\157\143\022\032\088\075\127\234\183\209\137\249\052\207\052\174\081\121\242\198\245\143\201\224\125\204\201\192\224\188\183\214\253\045\113\222\083\237\078\002\132\045\184\156\179\173\090\175\112\005\242\190\255\227\248\059\066\007\226\222\156\022\026\064\108\025\128\212\255\211\118\130\062\250\157\003\251\110\099\015\112\088\184\023\203\206\040\233\168\199\199\165\196\036\187\173\078\228\219\077\145\151\218\081\244\087\169\115\147\207\081\098\146\228\170\190\182\019\176\250\205\154\120\228\025\045\168\237\103\047\197\095\012\083\023\236\052\165\174\066\185\070\190\022\100\114\223\091\042\122\182\094\127\001\096\054\234\110\172\059\003\215\154\115\092\076\109\144\145\194\197\098\206\143\069\173\098\080\198\040\000\166\013\080\140\244\006\051\020\105\048\188\223\116\110\010\129\090\032\227\237\092\052\241\104\044\004\014\078\123\107\105\202\069\085\128\177\030\090\179\216\158\036\214\088\012\143\090\184\024\106\231\244\002\141\118\219\030\051\150\057\211\005\074\197\222\026\219\253\238\028\204\018\213\185\039\215\179\208\155\234\072\156\017\012\138\139\177\140\074\030\160\225\108\075\027\141\114\238\069\058\122\052\202\046\044\046\005\222\165\118\190\021\151\131\026\012\243\164\127\118\120\082\118\146\007\071\199\016\107\248\092\208\140\108\120\015\108\176\112\224\098\115\101\031\132\159\251\244\119\074\218\009\106\048\168\195\152\052\204\227\142\161\169\003\072\093\076\174\115\242\139\163\003\249\101\117\165\231\056\049\141\123\073\197\010\235\081\193\189\214\095\118\225\096\020\243\033\070\203\247\141\198\133\204\082\144\113\056\031\046\112\241\186\016\089\183\131\154\235\037\187\000\076\234\128\123\215\097\172\237\047\167\216\155\115\049\214\144\041\013\154\220\119\106\225\146\115\047\022\197\093\139\246\225\093\127\169\013\088\187\175\193\120\198\164\124\020\226\067\134\115\245\164\012\015\123\131\134\242\029\218\002\053\023\046\022\197\093\143\120\004\007\179\209\058\140\071\076\162\022\123\007\243\133\156\006\083\200\028\067\192\010\054\156\237\121\236\143\149\099\166\022\119\173\226\081\139\075\142\052\001\152\082\049\169\022\023\035\233\148\220\209\029\014\112\036\159\073\253\038\230\208\117\085\238\197\059\030\001\048\043\212\097\060\099\146\069\145\079\219\009\044\032\195\005\077\012\030\075\047\174\003\147\020\161\061\224\050\024\184\146\244\121\183\143\071\091\170\191\052\093\131\201\015\253\234\093\076\122\027\131\233\201\183\130\140\020\052\022\209\206\248\126\036\211\227\057\018\093\137\149\123\217\067\060\106\010\048\250\041\248\246\046\198\050\042\073\032\083\003\104\168\096\209\194\197\050\026\213\224\094\090\121\144\091\095\047\048\236\099\018\115\242\155\200\197\120\070\165\020\100\052\035\049\154\073\115\218\109\113\235\070\022\112\225\068\035\011\247\098\229\190\182\022\143\130\054\187\162\029\245\132\164\086\141\227\172\082\151\094\041\046\190\157\249\042\114\161\033\244\137\239\156\175\212\183\180\015\177\109\196\086\172\187\217\105\122\226\010\122\099\145\021\218\068\115\098\216\112\177\138\070\082\087\075\129\079\203\011\214\055\085\131\177\142\073\210\017\037\102\227\203\078\030\164\058\153\092\135\177\030\142\150\064\069\049\225\078\004\023\230\237\002\163\228\124\095\116\177\136\071\155\000\140\069\076\210\020\123\121\087\093\121\193\119\036\197\152\101\200\112\035\019\167\070\099\013\022\073\173\038\190\143\252\099\086\131\123\145\022\119\183\024\143\154\115\048\053\187\024\046\100\194\182\169\133\202\148\155\161\130\198\107\162\157\166\208\028\223\047\254\177\210\060\026\006\238\101\167\053\024\234\202\252\243\247\205\107\024\243\026\074\104\036\125\215\119\148\090\076\234\201\003\243\247\230\234\049\203\245\150\139\053\153\240\151\090\151\057\238\076\148\039\010\148\114\053\035\179\086\066\141\147\022\112\073\021\118\057\035\071\037\220\011\034\146\099\076\042\008\050\113\084\210\058\025\078\109\033\022\039\056\142\166\004\088\050\117\162\106\224\146\119\165\231\232\031\173\071\036\187\134\039\183\186\011\246\156\229\010\044\033\195\001\077\201\053\121\165\096\177\060\199\092\096\112\226\138\133\123\217\242\202\117\155\006\204\022\092\204\192\122\052\235\096\010\025\041\104\230\157\223\099\030\012\037\010\165\192\098\009\151\145\007\012\184\023\056\152\178\046\198\051\042\113\032\227\001\154\028\036\172\087\182\147\130\197\010\046\150\209\008\238\165\001\192\120\173\248\190\102\084\162\066\134\179\208\022\005\052\107\093\249\114\223\159\254\237\052\168\090\192\197\051\026\073\219\233\022\221\075\051\014\134\067\123\253\210\149\188\168\100\001\025\174\155\201\117\214\121\103\247\106\172\212\239\200\129\133\083\228\182\134\139\117\052\218\195\200\209\177\054\053\076\157\155\102\031\107\160\125\102\120\150\059\108\157\027\142\094\024\090\206\014\095\007\229\110\041\136\013\203\167\246\049\054\172\205\185\034\166\111\109\056\119\235\108\041\120\230\157\031\229\121\214\058\184\192\189\052\006\024\074\131\149\204\139\137\057\149\146\144\185\217\041\230\144\153\119\240\248\060\152\225\240\222\062\219\041\059\226\061\073\030\013\154\114\101\214\128\165\022\184\192\189\108\052\034\089\213\098\044\150\213\180\142\075\220\200\148\138\077\153\217\167\227\241\203\027\250\148\239\074\253\238\248\190\174\003\023\073\059\181\088\176\126\107\238\165\057\007\195\113\049\022\081\073\018\209\036\078\038\230\102\114\017\040\231\106\082\141\095\114\012\037\176\026\004\079\196\228\220\232\105\089\208\181\140\070\123\112\047\155\005\140\085\045\134\178\020\130\054\042\081\033\115\128\071\178\046\147\218\119\010\104\040\176\041\209\208\115\157\154\123\099\031\253\049\179\121\184\120\212\093\246\234\094\054\025\145\052\157\067\058\215\192\098\126\076\046\046\113\035\147\100\168\119\030\069\074\221\088\071\253\078\201\092\158\154\224\066\175\027\013\172\118\139\026\076\133\181\024\205\201\138\092\133\086\133\140\053\104\098\157\223\224\110\116\246\246\164\096\169\013\046\190\035\106\219\124\002\100\211\043\218\089\070\165\088\022\183\136\075\135\104\147\140\076\177\218\076\170\062\051\111\184\212\186\074\009\103\163\233\080\082\176\088\193\133\113\081\026\215\056\182\112\048\043\187\024\233\196\173\072\131\205\058\153\129\182\242\154\202\205\228\028\205\177\083\040\049\122\036\253\238\180\043\027\076\225\178\116\110\040\112\177\174\187\180\234\094\154\112\048\057\167\193\153\156\038\041\250\082\156\204\146\155\089\026\225\225\186\153\027\239\237\147\013\050\119\108\230\255\077\058\002\167\137\167\148\027\050\035\159\051\115\045\128\011\000\083\236\074\203\157\132\039\133\076\002\116\139\159\229\130\134\003\027\139\218\149\037\084\184\096\089\003\046\107\030\063\000\102\163\046\134\186\253\018\144\153\187\025\010\104\168\176\161\002\167\036\080\082\080\225\130\165\004\092\168\251\180\087\247\210\148\131\041\029\149\056\144\161\196\158\216\164\184\216\035\081\082\143\034\161\192\038\213\128\053\224\145\205\136\150\061\241\209\218\181\104\225\130\104\180\243\136\180\022\100\188\220\076\014\052\028\216\148\110\220\154\135\178\121\184\150\154\224\130\136\180\081\023\147\179\177\053\065\038\230\102\114\160\161\194\134\003\156\082\064\201\065\133\011\150\026\225\082\011\224\001\152\194\081\169\036\100\040\145\073\010\026\138\171\201\117\122\013\120\164\075\110\174\005\150\210\112\217\075\052\106\058\034\105\032\067\125\127\012\050\023\225\049\028\058\059\205\205\072\064\067\113\053\020\224\104\033\097\009\148\020\016\184\096\209\186\022\014\092\114\237\104\079\112\217\093\013\070\090\143\225\064\070\235\102\098\177\041\005\026\138\171\209\000\167\020\080\052\096\241\114\045\092\184\160\238\178\019\192\080\234\049\086\144\057\116\086\017\100\184\110\134\010\154\028\108\040\157\158\003\160\193\120\041\082\045\088\188\034\145\023\092\090\116\047\205\059\152\082\144\225\214\101\098\145\041\230\102\114\160\161\192\134\002\028\107\104\104\128\146\131\138\021\088\000\023\000\102\243\144\089\006\135\029\104\114\174\038\213\145\186\002\147\237\184\043\194\173\009\022\192\005\128\169\006\050\135\014\042\174\203\228\098\083\010\052\020\087\147\003\014\181\243\119\233\130\185\193\249\241\153\019\099\005\151\220\250\058\128\203\206\001\099\001\153\068\012\097\213\101\056\110\038\245\025\138\171\161\196\040\015\007\098\005\149\181\193\034\113\045\128\203\078\001\163\133\140\085\100\202\185\025\013\104\056\176\225\184\156\018\032\225\212\126\036\096\001\092\000\152\106\100\013\025\142\155\209\128\134\003\027\045\004\028\224\175\157\023\099\006\022\079\184\236\077\059\092\209\238\156\188\108\129\004\050\075\117\153\156\155\209\128\134\010\027\046\116\214\134\009\053\158\073\192\034\113\045\086\112\217\147\123\217\173\131\241\132\140\196\205\104\064\067\133\205\090\208\145\012\117\019\135\176\077\193\002\184\000\048\085\066\038\086\195\200\185\025\013\104\172\096\163\129\128\067\044\085\065\101\013\176\000\046\000\012\233\164\107\010\191\082\055\147\131\092\190\214\146\118\053\177\014\215\021\092\100\074\003\019\043\176\172\013\151\189\130\005\128\097\186\153\220\067\228\061\220\012\007\052\057\216\228\058\163\007\120\052\195\219\148\149\252\107\006\011\224\002\192\152\071\038\138\155\209\130\134\010\027\042\112\044\096\096\115\252\135\209\234\119\074\193\002\184\000\048\155\129\076\204\205\080\098\083\046\182\081\238\156\214\002\167\022\160\088\129\069\235\090\000\023\000\166\056\100\082\145\073\227\102\230\141\148\226\106\036\192\041\001\030\046\072\184\142\106\048\088\233\223\202\181\000\046\000\140\041\100\172\220\076\030\084\228\098\180\168\166\034\133\192\154\053\155\018\096\001\092\000\024\087\200\080\058\053\199\205\088\129\134\011\027\046\112\106\004\010\167\003\003\044\000\204\046\221\076\046\054\205\027\182\021\108\082\157\185\198\229\026\060\160\002\184\000\048\205\064\070\235\102\056\219\090\106\228\156\039\043\140\149\117\016\110\135\093\011\044\128\011\000\179\090\100\226\130\038\007\027\170\171\177\000\078\237\064\177\134\010\192\002\192\108\214\205\080\099\147\196\213\080\097\019\235\016\107\064\071\211\049\121\177\101\112\217\046\224\002\192\108\214\205\112\065\035\133\141\164\163\244\233\039\021\184\029\103\126\231\007\088\000\152\157\187\025\046\104\036\176\145\000\167\134\206\037\089\079\133\187\150\141\236\059\000\023\000\102\035\110\134\011\026\009\108\098\029\169\171\096\045\024\077\071\151\066\005\096\001\096\118\231\102\036\160\145\194\134\210\201\060\224\099\185\194\155\116\213\061\233\111\000\092\000\152\038\220\204\188\019\148\130\141\039\012\182\010\021\128\005\128\105\026\052\082\087\179\212\025\061\023\242\174\013\040\000\011\000\003\208\040\058\139\036\190\044\117\214\154\160\099\181\208\184\214\121\001\044\000\204\174\065\099\001\027\106\167\182\004\144\231\147\010\044\226\028\192\002\192\000\052\132\206\101\059\028\061\084\121\220\108\139\197\000\011\000\003\208\020\119\055\045\067\005\096\001\096\118\013\026\015\216\108\009\058\094\035\088\128\010\000\003\057\193\038\215\121\215\000\079\137\161\112\064\005\128\129\010\070\168\053\059\251\090\128\134\000\024\104\069\087\003\168\064\000\012\148\236\076\123\004\014\128\002\192\064\000\014\128\002\001\048\000\014\128\002\001\048\144\113\103\173\001\060\000\009\000\003\237\012\060\090\024\001\026\016\000\003\193\105\064\069\213\227\016\064\016\004\192\064\016\004\192\064\016\004\001\048\016\004\001\048\016\004\001\048\016\004\065\081\192\156\119\147\112\056\032\008\210\234\192\146\243\099\192\092\189\237\210\231\001\024\008\130\212\058\176\228\234\049\096\222\250\194\029\095\197\164\059\008\130\212\058\176\228\173\099\192\188\122\229\139\223\184\132\053\071\032\008\210\040\048\036\176\036\048\229\024\048\047\245\093\223\125\253\238\007\046\227\016\065\016\036\085\096\072\096\073\096\202\045\192\188\240\203\167\094\158\254\188\241\237\175\061\114\059\014\017\004\065\082\029\024\242\198\129\041\159\025\166\126\254\043\119\125\235\182\111\222\243\016\092\012\004\065\108\005\118\004\134\004\150\220\138\076\055\255\097\034\206\011\211\159\087\190\251\157\039\238\188\253\115\095\194\252\024\008\130\200\010\204\008\236\008\012\057\176\228\100\238\096\130\126\114\249\210\157\039\223\187\255\169\187\080\240\133\032\136\162\192\138\192\140\192\142\192\144\207\252\191\227\127\153\200\243\250\244\231\233\096\115\030\123\240\199\095\134\147\129\032\040\231\092\002\043\014\209\232\233\003\067\110\105\113\114\221\051\079\190\248\195\233\207\207\174\093\255\232\228\015\111\254\234\163\183\255\250\218\053\028\074\008\130\142\021\106\046\033\022\029\156\075\128\203\047\230\239\137\206\222\157\032\243\192\244\231\185\233\245\232\123\239\255\249\147\063\253\229\119\031\191\251\183\215\175\097\149\051\008\218\119\028\010\067\209\097\180\232\224\090\094\009\177\104\238\092\178\128\057\002\205\051\211\159\103\167\215\125\195\056\140\087\063\120\231\250\135\255\254\251\127\063\185\254\175\049\008\135\028\130\218\086\184\183\040\076\255\015\051\116\111\076\200\253\255\060\151\055\166\215\243\199\005\093\017\096\142\064\243\131\233\207\227\211\235\225\233\117\239\244\186\050\189\080\009\134\160\246\021\098\075\184\183\040\076\255\015\051\116\095\186\057\207\005\130\032\104\053\253\015\103\251\094\191\098\060\219\129\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_nav.png (ảnh, không phải mã chương trình)
assets["cyber_nav"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\180\000\000\000\044\008\006\000\000\000\204\248\146\028\000\000\003\098\073\068\065\084\120\218\237\157\077\111\018\065\028\198\103\089\192\242\086\108\237\042\017\109\052\154\052\033\122\240\232\073\239\038\094\252\016\126\038\063\132\023\019\239\122\242\232\065\067\066\098\163\105\197\096\169\173\188\087\096\089\231\033\083\050\197\093\044\045\047\059\228\249\037\019\040\077\056\252\249\101\050\059\047\207\008\065\200\010\097\093\246\011\222\188\234\109\200\151\172\108\105\217\018\178\197\101\179\103\241\221\100\165\241\100\115\101\235\202\214\145\173\041\091\237\249\203\216\241\194\133\150\018\175\203\151\156\108\078\052\038\058\241\132\104\036\051\086\043\187\101\157\056\121\171\183\153\179\092\059\202\095\140\004\227\246\133\056\170\120\118\181\236\197\106\135\222\090\187\225\165\186\029\145\233\247\134\157\098\085\182\138\148\187\062\087\161\149\200\219\017\091\164\146\025\081\189\083\136\028\221\125\016\233\242\231\033\179\226\235\231\065\252\091\113\176\217\110\008\103\224\138\150\252\104\111\026\177\173\041\100\190\103\069\196\141\204\134\248\241\228\069\244\128\165\039\243\230\253\235\254\245\198\177\184\233\013\196\079\041\245\238\076\132\150\034\167\228\203\206\149\164\056\121\244\212\222\119\110\089\046\075\077\022\069\245\187\103\127\124\231\222\254\211\022\107\242\207\146\020\187\117\097\161\213\003\095\097\253\154\040\179\087\038\203\238\173\235\191\068\094\190\045\078\122\112\180\254\035\243\195\173\188\245\229\241\051\251\055\075\074\150\205\135\183\238\213\195\178\119\095\190\253\020\036\117\100\194\048\163\064\153\073\152\128\139\112\018\110\042\071\207\039\052\198\204\024\102\080\102\018\070\169\225\038\028\061\151\208\152\205\192\003\032\199\204\036\172\192\077\056\010\087\039\010\141\121\102\076\205\097\054\131\101\035\097\006\142\194\085\181\054\018\216\067\111\099\158\153\083\115\036\236\192\081\184\010\103\125\133\134\233\088\001\228\080\131\152\052\244\128\179\122\047\173\247\208\057\044\103\179\076\196\036\148\179\057\063\161\029\236\205\096\137\136\073\040\103\157\051\066\099\017\005\187\230\184\209\136\152\006\156\133\187\106\033\112\212\067\103\177\005\148\229\033\038\162\220\205\234\066\167\177\159\153\165\033\102\142\163\135\238\166\117\161\019\216\156\207\210\016\019\081\238\038\116\161\227\056\105\194\210\016\019\081\238\198\117\161\109\028\155\098\105\136\137\040\119\109\093\104\066\086\130\083\161\093\028\088\100\057\136\137\040\119\093\093\232\046\078\223\178\052\196\068\148\187\093\093\232\014\142\146\179\052\196\068\148\187\029\093\232\038\114\017\088\026\098\034\202\221\166\046\116\013\033\031\044\013\049\017\229\110\109\036\052\014\028\034\177\006\033\031\044\015\049\009\056\011\119\079\015\205\234\211\118\085\036\214\176\068\196\036\148\179\163\109\207\186\208\021\196\047\177\068\196\172\241\243\208\217\202\063\066\035\063\012\089\098\008\244\096\153\136\009\192\085\056\171\103\223\141\175\020\238\033\075\012\241\075\044\023\009\051\112\020\174\194\089\253\243\051\066\195\116\004\227\033\075\140\037\035\097\006\142\170\016\199\122\160\208\074\234\093\004\227\113\232\065\194\060\212\128\163\126\137\164\065\155\147\074\008\198\067\150\024\203\071\194\004\156\084\161\141\037\191\255\251\010\173\034\075\139\008\198\163\212\036\076\050\171\176\198\098\080\172\046\227\116\137\049\195\140\075\197\233\106\082\051\240\156\044\141\153\006\158\143\137\205\043\041\200\194\123\229\153\095\073\049\038\053\047\013\034\115\101\097\151\006\249\136\205\107\221\200\133\009\197\181\110\019\030\028\121\241\038\153\150\185\092\188\073\200\074\241\023\136\009\171\087\127\146\184\065\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_nav_active.png (ảnh, không phải mã chương trình)
assets["cyber_nav_active"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\180\000\000\000\044\008\006\000\000\000\204\248\146\028\000\000\010\084\073\068\065\084\120\218\237\093\075\112\020\069\024\238\221\157\221\236\131\132\128\001\162\073\120\069\016\043\018\082\193\018\169\002\021\068\081\202\071\073\009\007\189\232\081\075\015\234\209\179\122\211\131\069\225\085\171\240\224\187\172\178\074\060\000\074\041\136\032\129\136\016\145\024\073\130\001\005\099\066\118\147\221\217\253\237\222\076\054\179\051\253\156\071\178\155\204\020\205\078\118\119\250\159\199\215\223\126\127\247\255\119\035\020\108\193\054\135\182\144\219\010\206\124\146\223\142\095\054\227\210\142\075\043\046\141\184\164\112\009\251\116\206\048\131\071\205\166\017\168\070\064\129\252\135\005\092\110\226\114\021\151\094\092\206\226\114\188\099\175\118\104\198\001\141\065\188\009\191\060\139\203\110\092\106\201\123\153\049\248\055\147\134\209\236\004\100\116\029\114\248\228\129\117\081\236\139\006\112\248\104\129\085\029\168\030\007\082\166\028\092\027\255\060\029\227\004\056\039\035\058\029\112\130\075\176\125\003\028\052\066\002\060\045\026\138\213\036\195\201\228\130\072\125\178\054\114\139\241\209\040\046\095\224\114\000\131\251\132\175\128\054\128\252\026\046\059\011\005\148\191\126\045\223\119\237\074\126\240\175\254\252\213\092\022\116\198\117\003\243\174\091\063\004\030\038\153\119\016\168\207\014\044\207\155\006\026\171\113\016\181\009\224\216\167\159\227\180\125\250\057\130\189\054\023\246\237\223\041\171\017\104\007\091\044\002\008\056\129\113\198\192\123\176\214\219\003\182\186\099\241\176\182\234\206\068\083\083\107\124\229\210\230\216\154\112\056\164\225\183\191\193\229\109\021\096\135\020\192\252\022\126\121\081\207\161\241\193\063\245\011\023\207\229\046\230\114\072\183\001\005\132\151\101\007\059\023\204\236\246\063\249\048\069\246\189\000\051\112\234\022\000\153\001\102\027\080\000\040\215\166\002\036\014\080\041\223\177\219\183\124\142\104\191\177\192\104\168\188\007\171\098\127\114\135\128\187\099\107\093\219\202\117\137\014\045\022\078\224\055\247\099\080\191\238\009\160\049\144\239\194\047\251\112\233\024\026\200\247\252\114\042\123\150\010\100\101\086\166\003\197\083\086\102\052\038\111\089\081\004\102\183\172\172\000\102\175\088\153\006\102\000\041\086\166\219\231\128\157\211\152\008\176\055\063\090\191\169\185\053\065\252\179\051\184\188\132\129\125\206\049\160\013\135\239\003\204\202\209\158\238\220\137\254\094\253\138\028\043\186\149\024\034\086\158\009\137\001\002\251\030\072\012\202\057\186\145\024\202\172\072\003\170\087\172\044\144\024\052\048\211\237\035\180\174\051\181\098\195\150\186\109\152\173\137\172\125\014\131\250\176\050\160\013\048\127\134\157\189\225\174\031\179\223\255\119\163\112\019\000\184\078\148\043\137\001\116\242\018\202\007\175\088\145\006\084\199\018\067\100\223\067\137\225\088\226\072\072\012\025\086\246\083\226\152\190\179\164\169\102\225\150\199\023\063\108\056\143\079\179\064\029\226\200\140\175\049\152\245\159\190\155\248\118\108\012\050\238\037\070\133\056\126\092\137\083\009\142\031\003\204\021\234\248\137\036\134\020\043\083\009\014\108\117\215\045\214\146\059\246\046\121\012\131\186\006\255\185\139\038\063\088\125\197\251\136\204\232\058\158\253\158\010\102\144\000\051\168\074\012\176\213\205\004\051\184\144\024\092\189\014\002\251\106\096\134\073\113\086\206\220\150\186\109\141\009\202\207\216\222\152\202\111\124\153\125\176\179\162\013\108\022\214\229\129\185\204\062\208\031\044\221\190\162\196\016\129\217\248\206\200\117\061\125\244\203\235\007\245\108\129\244\128\188\075\003\110\152\209\155\209\209\211\157\061\049\124\035\063\202\251\137\007\251\045\163\220\108\054\043\242\244\114\233\102\003\027\072\101\183\213\106\031\172\208\096\217\103\179\050\175\049\149\063\076\160\029\108\175\205\218\144\156\074\012\096\177\050\048\236\219\207\145\041\049\064\130\149\157\074\012\211\057\048\037\006\240\153\251\239\193\137\255\186\142\142\144\193\151\142\174\143\244\055\184\128\054\250\153\095\036\189\025\151\047\233\131\202\172\108\251\080\134\021\037\089\153\037\049\064\196\202\032\102\101\150\196\016\233\101\240\162\023\003\216\018\067\164\151\065\093\098\076\019\133\157\001\148\089\153\033\049\120\122\153\110\127\026\236\054\214\183\179\020\156\063\057\218\055\240\123\134\244\122\188\128\065\125\015\143\161\095\037\253\204\191\156\204\158\117\228\248\129\132\227\071\147\024\212\190\101\069\137\033\195\202\136\193\202\192\098\101\144\103\101\199\018\003\137\037\006\048\036\134\133\009\100\036\134\035\086\102\057\126\034\137\001\114\189\024\044\137\193\067\221\015\095\221\056\142\165\071\006\239\190\066\005\180\193\206\143\012\246\233\023\114\057\211\168\159\146\196\000\224\177\178\168\023\099\090\098\032\182\196\000\016\176\034\176\089\081\212\139\033\195\202\156\198\228\090\098\200\176\050\203\241\019\073\012\014\043\187\150\024\192\235\197\000\065\099\226\177\050\162\163\014\239\077\100\010\250\031\191\166\079\227\191\118\154\089\218\204\208\207\146\225\108\050\002\024\056\126\046\036\134\012\043\163\106\119\252\044\018\003\057\149\024\034\086\006\110\223\246\207\071\134\187\011\133\034\249\062\067\003\244\238\235\087\243\125\069\118\046\187\253\000\188\017\183\249\238\248\241\152\155\217\183\012\213\238\248\129\175\142\031\149\066\041\141\009\179\116\238\090\255\196\111\120\247\169\050\064\027\131\040\181\087\175\228\007\237\018\067\052\008\018\056\126\098\137\001\222\075\012\153\190\101\037\199\015\085\148\227\071\183\095\162\216\146\253\129\139\025\018\122\090\139\101\199\054\051\067\147\120\102\244\215\101\125\200\055\137\225\145\227\039\026\190\246\214\241\243\170\111\025\185\144\024\224\094\098\072\057\126\080\113\142\031\077\006\089\237\095\234\030\027\048\099\088\051\254\104\039\241\204\197\160\163\074\008\042\154\237\017\063\167\195\231\065\080\145\003\251\072\160\149\081\137\213\105\004\075\156\195\244\136\254\119\178\078\091\111\006\116\107\038\093\024\009\130\138\036\135\175\021\131\138\060\015\245\068\018\221\113\174\067\061\021\135\175\101\089\089\164\149\025\018\131\110\127\114\039\061\154\031\198\128\110\053\003\186\113\098\028\006\103\055\168\200\199\080\079\228\162\059\046\008\042\114\021\084\164\236\248\137\026\147\085\207\227\127\227\233\252\024\154\076\255\043\001\058\149\215\081\206\025\043\207\001\137\017\100\147\120\022\234\073\011\042\114\036\049\004\172\108\190\182\092\014\178\104\050\143\181\004\104\053\086\150\150\024\179\147\077\194\237\219\118\196\138\065\054\137\149\021\061\147\024\074\018\135\161\167\077\251\083\128\030\139\104\040\026\100\147\204\115\199\207\079\137\033\100\110\224\212\109\103\101\243\022\141\133\162\004\195\102\064\015\213\212\132\018\085\231\248\249\041\049\060\206\038\017\049\119\181\102\147\204\148\227\199\182\143\080\077\050\178\000\077\078\135\080\234\135\190\148\072\133\234\228\130\138\068\018\067\102\196\077\113\196\207\207\160\034\201\017\063\191\131\138\088\163\105\174\070\252\088\018\195\207\190\101\229\017\063\016\216\231\131\153\252\151\170\141\212\227\215\075\102\064\159\077\164\194\139\162\209\144\230\071\080\209\244\003\168\192\160\034\165\017\063\228\253\136\095\005\007\021\217\027\170\185\049\057\011\042\098\141\248\177\088\153\055\124\078\014\143\037\194\090\178\046\178\004\191\211\109\006\244\049\242\223\109\203\181\101\194\017\191\057\018\084\052\063\179\073\202\037\134\040\168\072\037\155\132\255\115\046\193\202\044\137\193\208\235\083\245\223\222\190\160\217\140\225\034\160\055\060\029\033\025\000\035\075\155\034\205\165\139\157\055\217\036\030\247\045\007\065\069\194\160\034\071\018\003\166\117\173\217\126\203\154\196\106\188\055\218\177\055\122\216\204\208\100\251\188\161\081\091\169\069\081\132\165\085\149\029\191\249\028\084\052\099\217\036\008\085\099\080\145\178\196\064\022\093\075\156\065\044\055\150\182\196\215\018\236\078\189\109\006\244\129\112\024\105\119\172\175\089\091\253\217\036\244\190\229\025\013\042\154\177\108\146\234\012\042\114\042\049\204\223\217\248\224\162\246\112\004\145\046\187\015\109\128\198\178\227\071\252\242\117\243\106\237\078\171\115\088\125\217\036\149\144\176\234\198\241\067\168\154\179\073\172\125\203\188\198\084\146\016\028\199\143\102\159\176\243\234\182\084\039\222\061\136\229\198\009\026\067\147\237\109\045\026\138\183\111\138\111\168\060\199\207\003\137\225\038\155\004\102\210\241\115\144\176\090\097\217\036\037\086\006\015\088\153\210\152\182\060\209\176\089\139\133\200\188\119\239\152\223\047\003\180\193\210\251\111\093\174\173\091\177\038\218\084\089\142\159\247\125\203\190\101\147\056\030\113\155\231\142\159\064\098\076\109\109\155\234\086\181\172\077\116\224\221\247\204\236\076\054\214\204\073\071\244\044\172\059\126\040\125\240\223\127\242\163\254\141\248\185\028\190\158\131\065\069\206\071\220\252\014\042\242\112\196\015\057\099\101\082\249\178\229\241\133\015\061\179\108\015\102\231\223\048\152\183\091\077\177\102\078\122\009\031\144\235\220\146\184\047\085\027\142\123\149\077\034\146\024\243\050\155\004\005\142\159\012\043\147\202\023\054\068\147\247\239\094\178\011\099\147\036\198\190\076\003\174\104\178\198\079\211\055\011\195\167\142\102\190\195\076\061\194\004\106\016\084\052\167\179\073\068\204\237\052\168\072\138\149\139\167\000\208\184\060\094\079\192\156\172\043\078\214\184\103\170\223\089\026\208\037\080\003\122\095\207\065\244\215\211\227\199\250\122\178\003\238\036\070\053\076\081\091\193\217\036\126\074\140\089\008\042\146\145\024\228\243\182\123\023\174\234\124\160\126\135\193\204\207\179\192\044\004\116\017\212\031\231\219\144\049\225\249\149\203\185\243\103\142\101\186\138\203\079\004\083\212\006\217\036\142\227\166\005\204\109\084\030\075\068\180\173\079\054\108\054\028\064\050\245\215\203\024\204\206\039\060\183\000\251\077\084\092\146\002\198\251\123\179\231\206\159\158\232\153\092\087\037\200\038\081\117\252\220\074\140\106\202\038\113\194\202\004\200\119\239\088\180\126\117\091\106\163\209\053\071\122\051\188\089\146\194\002\106\050\093\216\171\168\184\104\016\228\255\025\210\123\135\250\245\254\129\222\236\144\121\209\160\032\155\196\035\137\033\045\113\124\146\024\094\100\147\072\178\050\025\040\185\189\125\065\075\243\218\196\170\101\045\241\059\194\017\052\181\104\208\059\214\174\057\207\000\109\001\054\089\214\141\204\088\083\092\214\045\061\086\184\145\185\089\024\153\024\047\164\117\146\159\008\252\037\218\196\235\134\177\031\138\242\113\108\121\047\172\148\083\179\220\010\110\160\114\233\092\043\078\086\079\099\253\014\201\024\004\164\118\160\196\243\051\125\028\010\033\204\190\177\120\050\146\074\213\070\022\097\103\175\193\248\214\212\178\110\031\170\000\217\021\160\045\224\054\047\188\073\034\159\024\011\111\006\139\082\130\231\141\166\170\175\158\044\188\073\210\166\200\228\070\100\246\035\018\207\124\140\231\240\005\091\176\205\187\237\127\019\118\148\143\123\073\141\108\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_overview.png (ảnh, không phải mã chương trình)
assets["cyber_overview"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\001\144\000\000\000\100\008\006\000\000\000\168\203\102\119\000\000\015\170\073\068\065\084\120\218\237\157\075\142\221\198\021\134\047\217\173\150\101\117\224\150\148\024\009\016\192\144\134\050\012\068\158\203\134\022\224\045\104\160\105\002\103\005\241\192\089\065\012\033\067\013\188\005\047\064\136\061\074\006\086\000\067\206\076\134\128\000\134\101\061\225\150\090\253\184\100\088\206\109\153\146\110\021\235\188\170\138\228\255\003\196\069\063\046\089\044\178\206\199\255\212\131\139\005\004\065\016\004\049\084\197\254\227\135\239\254\249\114\247\113\165\219\222\239\182\243\221\118\166\219\234\151\255\171\030\062\096\085\005\010\227\255\099\085\213\161\239\121\254\080\147\142\227\043\091\181\238\188\188\255\235\219\119\029\093\118\127\029\213\021\181\094\171\192\037\014\213\105\240\036\035\174\101\176\238\004\251\147\148\183\044\181\173\236\219\241\095\111\023\141\194\254\194\255\208\182\077\224\248\045\227\152\077\027\251\029\255\254\027\095\121\218\216\083\244\213\157\175\236\254\125\055\164\186\137\168\211\086\118\111\052\175\254\240\168\219\190\235\182\175\187\237\230\063\110\255\237\043\021\128\116\224\184\218\125\092\219\059\120\114\126\247\249\189\163\103\007\143\150\251\135\187\205\178\057\104\095\061\249\186\218\168\036\001\037\008\137\202\031\060\187\227\146\190\227\015\230\181\103\255\175\239\167\242\031\147\084\150\122\081\171\236\199\087\158\058\080\111\067\193\125\008\048\161\107\018\015\169\184\250\136\071\200\070\241\016\105\219\165\008\030\077\004\016\098\003\081\239\127\090\201\062\066\144\106\090\031\012\150\164\178\248\202\208\120\131\060\109\063\235\202\227\045\187\255\152\164\178\052\158\058\024\186\038\097\184\012\095\239\166\119\015\186\135\204\141\122\171\058\121\098\187\126\115\235\204\198\246\027\111\111\158\218\122\203\193\228\070\007\146\207\089\000\233\192\241\094\247\241\215\221\231\247\255\240\096\247\206\193\211\253\007\203\193\198\047\004\008\023\034\057\000\226\011\218\165\001\068\002\017\013\128\080\033\034\005\072\233\016\145\194\131\010\144\024\120\072\001\194\129\071\105\000\241\149\037\023\064\184\240\224\000\100\157\078\159\060\183\113\110\251\194\214\246\027\191\254\119\247\227\095\058\144\124\019\013\144\015\046\126\252\081\247\113\253\135\039\255\057\124\248\244\238\097\116\227\047\012\032\084\136\104\000\196\187\239\017\002\100\172\046\164\084\136\164\134\071\201\238\035\023\064\040\238\131\010\016\042\060\074\006\200\177\206\158\126\231\196\111\119\046\110\181\109\251\199\047\191\253\236\139\215\219\234\026\120\044\155\195\191\223\189\255\207\125\010\060\114\042\100\003\073\141\141\216\056\137\013\185\085\010\008\164\116\192\096\035\022\158\243\080\240\161\060\005\115\235\196\023\172\143\183\220\208\208\042\071\014\120\072\218\140\038\060\168\117\034\061\175\020\113\066\043\110\089\202\049\224\238\253\127\061\119\076\088\025\011\063\064\186\127\112\105\171\235\255\125\248\245\094\076\202\170\180\032\109\007\040\122\208\086\000\078\033\079\205\077\150\253\052\138\247\073\106\152\088\028\207\002\030\115\188\015\053\220\071\201\178\136\175\142\005\142\009\142\013\043\070\120\029\200\167\223\063\190\125\200\133\071\163\208\096\130\185\086\198\005\165\218\097\203\155\157\234\066\168\251\177\114\033\131\150\057\242\186\112\032\210\040\055\136\126\112\151\006\122\205\125\105\214\065\138\126\143\148\238\195\186\243\060\071\155\231\094\023\141\115\224\196\105\199\004\199\006\199\136\181\000\233\200\114\117\119\255\199\075\143\122\105\171\082\158\062\082\218\065\095\163\200\225\066\052\159\166\082\064\036\054\157\085\002\072\098\097\016\218\076\239\103\038\056\098\211\086\165\193\163\180\246\066\237\060\207\021\175\082\186\063\199\006\199\008\199\138\117\014\228\218\131\159\238\028\164\160\155\228\034\104\230\054\167\232\066\114\066\132\234\070\184\032\105\070\152\006\181\060\063\074\093\106\244\089\089\192\099\138\238\035\117\124\211\236\060\247\105\197\136\107\047\001\164\035\202\229\189\195\039\231\173\250\061\082\093\144\070\169\099\078\203\133\204\025\034\150\032\153\018\076\036\231\065\005\007\224\145\214\125\112\230\126\228\122\224\141\149\099\132\099\133\099\070\223\129\092\217\221\187\119\148\178\208\146\064\149\162\047\196\026\034\161\128\082\002\068\066\215\135\146\042\177\008\134\161\032\092\058\080\052\202\074\173\043\141\212\226\208\061\145\027\030\244\076\064\158\121\031\220\235\164\049\116\087\011\090\043\086\184\085\073\022\155\171\223\093\122\118\240\080\205\125\056\155\084\103\026\135\239\232\030\154\023\226\171\164\117\115\021\220\069\169\020\230\036\248\110\022\223\028\010\215\072\214\205\133\240\150\051\176\047\215\080\124\115\068\092\099\009\205\017\025\058\255\227\155\043\052\207\227\184\081\196\078\058\236\223\176\212\249\035\067\065\166\054\186\150\026\129\206\226\233\083\107\136\245\080\112\042\001\030\057\134\237\178\156\115\198\190\143\070\169\223\110\197\138\075\125\128\092\216\063\218\109\168\001\086\010\145\152\000\229\059\110\048\000\123\032\018\250\014\237\220\214\007\094\095\176\230\004\126\014\068\124\129\122\008\034\063\007\087\031\128\086\141\071\011\036\169\097\098\025\212\173\101\005\141\020\224\024\112\229\228\039\109\014\060\180\220\135\214\053\176\088\182\036\214\125\112\224\225\059\238\138\021\023\250\041\172\157\163\229\065\171\125\051\035\149\021\103\117\181\250\068\194\231\183\100\167\180\098\082\024\212\212\022\165\159\164\191\111\073\170\107\012\192\224\156\035\165\062\099\246\029\115\173\135\092\071\010\120\132\206\025\169\043\187\135\151\021\043\118\250\014\100\099\177\208\119\128\041\082\089\190\167\248\080\042\203\247\029\106\042\139\227\068\124\079\211\222\243\008\056\017\234\190\250\013\104\093\249\134\220\136\166\035\145\056\019\223\013\174\225\082\074\118\023\146\064\165\225\056\036\233\042\206\195\219\016\060\232\015\087\249\224\161\053\192\039\103\234\170\095\051\255\103\198\047\000\137\190\009\075\075\101\013\028\059\043\068\124\129\154\154\210\242\065\132\155\210\146\166\181\168\032\177\134\073\108\144\076\009\024\011\151\100\001\013\013\112\012\193\131\251\132\109\061\218\042\055\060\164\215\047\117\234\106\157\054\057\059\159\066\127\136\054\068\124\001\087\171\095\228\184\049\113\220\136\047\032\135\032\167\009\018\041\076\036\080\177\014\234\150\206\218\250\028\199\006\014\077\120\112\134\178\107\195\099\076\253\030\106\000\049\109\052\035\129\136\047\096\106\118\174\251\002\230\016\072\066\245\035\005\073\008\038\253\027\154\002\019\138\051\176\128\202\152\097\193\105\240\026\208\144\128\035\084\102\238\040\171\020\243\060\198\006\143\084\218\228\222\180\022\046\164\068\136\120\159\236\149\082\090\092\247\192\233\027\137\005\137\150\043\137\129\137\004\040\049\193\170\004\192\228\094\061\033\054\224\072\220\134\004\028\156\116\085\238\148\085\233\240\072\225\062\068\014\164\100\136\120\131\238\234\162\082\135\248\166\074\105\133\064\162\153\214\026\170\039\045\087\178\238\134\231\000\133\010\021\171\224\157\001\060\108\039\031\223\038\101\110\195\010\028\156\116\085\170\148\085\168\108\141\129\051\043\021\030\226\020\086\169\016\225\186\145\240\211\185\110\074\203\023\156\045\210\090\161\032\028\011\146\088\152\088\000\037\116\131\143\105\228\149\118\227\181\002\070\012\052\164\079\210\169\210\085\099\072\089\141\021\030\098\128\076\017\034\022\041\173\144\027\209\078\107\249\064\018\187\095\041\076\040\238\196\215\048\040\179\255\099\110\254\156\144\209\238\184\231\228\191\083\065\099\044\224\040\041\101\053\102\120\168\000\164\004\136\012\165\106\066\016\209\078\105\133\220\136\118\090\107\008\036\082\087\162\013\147\024\160\132\026\012\119\089\153\049\078\060\148\116\148\054\164\009\154\121\161\033\113\050\154\233\042\139\148\149\212\165\149\014\015\053\128\072\032\178\010\224\162\033\190\067\199\031\074\211\112\083\090\033\055\162\157\214\226\006\123\137\043\225\192\132\010\148\088\168\196\052\166\106\049\162\137\132\106\239\149\160\206\013\089\198\182\103\241\058\090\146\181\171\056\224\208\078\087\229\116\029\177\247\072\195\126\025\154\206\253\167\058\140\087\048\225\047\106\158\200\080\144\144\166\180\066\110\068\019\036\156\180\022\197\057\088\184\146\117\141\066\003\040\161\070\095\019\071\080\113\130\178\006\116\082\012\171\108\216\243\066\244\128\145\211\109\140\005\028\165\167\172\180\029\185\250\060\016\202\050\022\185\082\090\028\055\194\077\107\133\202\028\234\043\024\074\017\105\184\146\024\152\088\000\037\006\042\067\065\179\086\026\158\091\210\152\122\233\098\126\148\183\253\105\046\186\040\129\134\133\219\152\186\235\200\153\178\050\007\072\170\148\214\088\221\072\040\181\101\233\074\184\048\137\117\039\020\160\132\002\067\021\185\020\063\037\216\214\025\231\130\052\006\195\136\057\175\133\165\046\092\153\019\026\018\112\088\045\206\010\215\145\024\032\214\041\173\084\110\068\027\036\067\000\140\001\009\199\149\080\097\034\117\039\190\070\053\052\177\047\020\056\042\226\123\094\044\131\184\181\036\239\014\183\088\051\043\102\041\124\105\191\201\208\057\079\017\028\099\134\135\057\064\164\041\045\077\055\146\019\036\067\174\132\154\222\146\186\146\024\152\112\220\009\023\042\049\096\161\004\085\046\104\074\007\131\020\020\212\096\146\002\026\185\210\084\000\199\072\000\082\138\027\137\077\107\089\128\036\069\122\043\006\038\049\105\046\137\059\225\066\101\168\065\082\151\035\105\051\190\245\205\160\221\036\091\039\043\021\048\114\186\013\107\112\204\009\030\073\001\050\022\055\162\005\018\203\244\022\023\038\086\238\132\011\149\216\123\033\166\209\142\113\081\197\086\239\013\120\244\007\179\133\254\059\213\045\161\097\153\166\002\056\070\002\144\148\110\036\055\072\180\210\091\026\048\209\116\039\154\080\025\186\225\053\023\085\156\128\019\097\127\087\027\022\090\192\176\134\198\024\193\049\038\120\100\003\072\010\055\050\022\144\164\128\009\199\157\196\058\020\014\084\052\224\194\005\205\148\192\192\133\004\007\186\209\047\167\042\000\026\000\199\012\000\162\225\070\074\005\009\055\189\069\073\113\197\192\068\226\078\040\064\161\066\069\003\046\165\052\160\148\106\004\115\086\204\222\102\168\000\140\216\064\107\237\054\198\006\142\018\238\253\034\094\040\197\117\035\150\032\137\125\002\151\186\018\223\062\162\202\017\241\222\013\170\059\161\000\133\003\149\024\176\080\130\101\189\024\255\106\188\141\226\100\070\235\145\089\177\003\020\074\129\070\074\183\049\039\112\020\005\144\018\065\146\202\149\080\097\226\043\079\204\050\233\177\011\027\082\102\142\115\058\199\053\095\002\213\024\207\036\119\128\106\010\154\173\158\244\237\133\132\209\108\169\128\161\005\013\128\099\130\000\201\005\146\212\174\068\002\019\142\059\137\005\138\022\084\134\110\116\201\144\094\046\104\074\112\007\086\096\208\008\048\218\176\160\004\213\057\064\099\106\224\040\026\032\169\065\098\229\074\082\195\068\010\020\013\168\012\129\037\166\049\072\222\145\062\117\137\095\062\069\156\035\067\090\026\094\017\024\169\161\001\112\076\016\032\154\032\161\186\146\138\048\066\040\053\076\082\002\133\010\149\161\032\021\051\075\124\014\163\175\044\003\005\119\034\037\121\105\248\012\192\200\005\013\042\056\036\208\024\003\056\070\005\016\013\144\080\093\073\108\122\203\018\038\057\129\194\129\202\016\088\098\130\027\101\025\146\185\140\190\210\002\004\023\020\212\224\153\003\024\037\064\099\078\224\024\037\064\114\128\036\039\076\098\221\137\004\040\084\168\112\193\018\003\023\106\112\044\121\205\171\212\080\208\128\004\039\096\210\070\112\197\151\105\076\208\152\035\056\070\013\016\106\176\142\185\232\165\192\068\195\157\080\246\073\133\010\023\044\177\065\141\178\244\250\148\214\188\074\001\007\105\144\164\143\226\202\007\012\064\003\000\201\226\074\114\195\132\235\078\168\064\225\064\133\011\150\152\250\225\004\199\122\132\235\095\089\066\065\035\040\114\003\027\117\064\067\099\240\242\171\049\064\099\042\224\152\028\064\180\092\073\106\152\104\185\019\095\163\212\132\010\023\044\177\141\149\250\122\217\102\134\163\176\164\112\208\008\100\150\176\176\004\006\160\001\128\036\117\037\041\096\034\113\039\049\001\095\003\042\018\176\080\234\159\218\184\171\197\132\070\097\025\205\055\145\004\046\206\048\233\198\248\109\137\099\130\198\148\193\049\011\128\104\186\018\013\152\104\187\019\174\139\160\066\069\002\150\216\070\196\185\046\037\189\207\060\247\125\045\220\079\203\108\015\073\142\149\002\024\128\006\000\082\060\076\164\238\036\182\204\090\080\145\128\133\002\024\110\163\195\060\016\091\064\072\064\033\057\046\171\015\006\208\000\064\230\012\019\046\080\044\161\034\001\011\037\136\112\151\036\153\107\163\213\132\131\006\040\082\195\066\234\062\001\013\000\100\020\048\073\001\020\109\168\072\193\066\005\012\055\248\084\019\026\129\101\001\003\109\064\104\148\081\212\031\083\000\048\000\013\000\036\041\076\180\129\146\002\042\082\176\080\130\085\045\152\008\216\206\120\004\150\021\028\052\235\055\023\044\180\129\001\104\000\032\170\055\079\078\160\088\064\069\003\044\092\087\064\013\122\245\132\102\158\167\006\130\021\128\197\139\059\042\012\132\000\048\000\144\089\186\019\013\160\072\161\162\001\022\074\080\146\164\158\154\153\206\060\047\193\157\105\004\085\173\081\115\218\192\000\052\000\144\073\184\019\095\227\200\001\149\152\070\197\026\122\075\008\110\083\236\231\040\009\010\150\001\180\100\088\000\024\000\200\108\128\098\013\021\014\088\044\001\099\021\052\115\192\168\164\126\026\171\128\169\057\023\199\010\022\000\006\000\002\160\024\065\101\040\008\072\102\123\151\244\094\143\169\118\186\167\008\140\022\019\054\045\097\001\096\000\032\000\138\098\163\228\130\037\038\120\104\044\039\034\105\236\083\152\076\152\059\216\089\206\232\183\006\005\128\001\128\000\040\198\001\209\002\044\148\224\099\185\102\021\002\071\062\056\228\000\005\174\057\000\002\021\000\149\161\070\175\001\023\110\016\155\210\034\137\099\005\066\110\072\000\022\000\008\052\066\168\196\006\011\077\192\088\007\201\156\064\026\211\130\143\057\000\001\088\000\032\080\065\141\045\085\159\064\076\176\177\132\204\084\131\248\084\225\000\080\000\032\208\136\193\146\018\046\220\160\085\010\112\000\004\064\002\002\064\160\130\225\098\025\020\075\006\081\233\129\031\144\128\000\016\104\114\112\153\107\144\006\036\032\000\004\154\069\016\153\210\011\158\112\077\033\008\000\129\010\013\074\128\013\160\000\001\032\016\148\037\216\077\017\064\000\000\004\128\064\016\130\045\004\205\066\200\035\064\016\004\065\000\008\004\065\016\004\128\064\016\004\065\000\008\004\065\016\004\128\064\016\004\065\016\000\002\065\016\004\001\032\016\004\065\016\000\002\065\016\004\001\032\016\004\065\016\000\002\065\016\004\065\000\008\004\065\016\004\128\064\016\004\065\000\008\004\065\016\004\128\064\016\004\065\000\008\004\065\016\004\001\032\016\004\065\016\000\002\065\016\004\021\002\144\229\098\081\161\054\032\008\130\160\001\085\043\102\252\002\144\199\155\027\091\032\008\004\065\016\020\212\138\021\143\251\000\185\115\114\115\027\233\044\008\130\032\040\168\021\043\238\244\001\114\235\205\173\179\027\168\026\008\130\032\040\164\021\043\110\245\001\114\115\251\212\219\155\168\026\008\130\032\040\164\021\043\110\190\000\200\151\223\126\246\213\169\019\111\125\119\250\228\057\184\016\008\130\032\104\173\028\035\028\043\028\051\250\014\196\233\198\185\095\093\216\066\021\065\016\004\065\235\180\098\196\141\227\159\095\000\164\035\202\231\219\039\127\115\235\204\233\119\078\160\154\032\008\130\160\190\028\027\028\035\028\043\094\003\200\074\159\252\110\231\221\019\072\101\065\016\004\065\199\114\076\112\108\112\140\232\255\254\037\128\116\100\249\166\251\248\211\239\207\190\127\010\016\129\032\008\130\028\011\028\019\028\027\086\140\120\161\181\147\007\063\184\248\241\071\221\199\245\239\031\223\062\124\244\244\238\033\170\016\130\032\104\126\114\105\171\149\243\112\240\248\226\213\191\123\103\159\119\016\121\175\251\248\116\119\255\199\075\015\126\186\115\240\116\255\193\018\213\009\065\016\052\015\215\225\058\204\093\159\071\247\227\039\175\058\143\065\128\244\064\114\181\251\184\182\119\248\228\252\238\222\189\163\103\007\015\151\251\071\187\205\209\242\160\093\044\090\212\052\004\065\208\168\085\253\188\060\137\155\097\238\038\009\186\121\030\110\168\110\247\135\027\253\014\115\022\064\122\032\185\220\125\092\233\182\075\221\118\161\219\118\186\013\253\036\016\004\065\227\150\203\046\185\181\173\220\242\036\206\113\220\060\158\231\001\065\016\004\065\038\250\031\180\102\160\248\207\227\084\005\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_selection.png (ảnh, không phải mã chương trình)
assets["cyber_selection"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\001\004\000\000\000\056\008\006\000\000\000\027\199\134\104\000\000\003\058\073\068\065\084\120\218\237\219\189\075\091\081\024\199\241\123\146\038\033\190\064\019\034\130\032\130\067\016\055\023\197\110\193\165\184\072\006\007\215\206\014\046\066\241\015\144\130\139\131\115\087\135\014\193\037\116\145\108\021\187\184\073\200\032\136\032\136\018\011\190\132\036\077\110\159\039\057\134\211\180\193\210\073\239\253\126\224\120\018\019\021\030\120\126\057\247\220\163\231\001\128\101\158\123\067\169\208\156\150\105\089\198\162\140\172\140\140\140\008\165\003\094\188\182\140\027\025\021\025\071\050\138\185\124\236\236\191\002\193\006\193\134\140\021\125\222\168\251\023\245\090\235\178\217\240\239\060\191\243\135\000\188\236\143\251\072\044\110\070\019\201\232\068\060\097\038\237\119\015\100\236\014\010\006\051\032\012\214\100\218\150\198\247\171\215\205\210\121\229\241\184\122\213\184\165\194\192\235\148\030\143\167\166\178\067\011\233\177\088\078\186\094\251\126\075\066\097\255\217\064\144\048\088\151\105\179\246\208\058\045\159\220\023\008\002\032\088\193\048\051\055\146\079\014\071\103\229\233\142\132\194\222\192\064\176\043\131\079\119\063\126\030\127\063\188\253\066\249\128\096\154\095\074\173\142\190\125\179\032\015\063\186\043\005\211\183\103\112\040\043\131\242\183\175\213\207\148\012\008\182\119\239\211\031\100\165\048\035\015\151\158\246\020\220\187\005\027\186\103\160\151\009\148\010\008\190\078\175\075\207\123\221\155\007\094\047\016\236\234\096\069\055\016\217\051\000\194\065\123\093\123\094\123\223\102\064\111\133\160\231\012\060\189\155\064\153\128\240\112\122\126\217\013\132\069\061\103\192\234\000\008\223\042\065\123\223\235\030\060\236\005\066\086\015\029\081\030\032\124\108\239\103\221\064\200\116\078\032\002\008\029\219\251\025\055\016\034\028\071\006\066\170\219\251\017\055\016\000\128\064\000\064\032\000\032\016\000\016\008\000\008\004\000\004\002\000\002\001\000\129\000\128\064\000\064\032\000\032\016\000\016\008\000\008\004\000\004\002\000\002\001\000\129\000\128\064\000\064\032\000\032\016\000\016\008\000\008\004\000\004\002\000\002\001\000\129\000\128\064\000\064\032\000\032\016\000\016\008\000\008\004\209\246\012\225\000\132\082\183\247\219\110\032\220\196\226\102\148\202\000\225\099\123\255\198\013\132\074\034\025\157\160\052\064\248\216\222\175\184\129\112\020\079\152\201\244\120\060\069\121\128\240\208\158\215\222\215\012\112\003\161\168\095\166\178\067\011\148\008\008\015\167\231\139\189\064\200\229\099\103\050\029\164\199\098\057\086\009\064\120\086\007\218\243\218\251\054\003\126\187\179\176\235\025\207\204\204\141\228\041\021\016\124\157\094\151\158\239\244\190\213\011\004\155\016\091\201\225\232\236\252\082\106\149\114\001\193\165\061\174\189\174\061\255\180\058\080\166\255\141\165\066\115\093\166\205\218\067\235\180\124\114\095\168\094\053\110\041\031\016\156\203\004\093\025\216\048\216\145\048\216\115\095\055\127\251\033\009\133\053\153\182\061\223\243\171\215\205\210\121\229\241\152\096\000\094\119\016\232\006\098\103\207\160\123\153\160\043\131\253\254\247\153\065\191\064\066\097\090\166\013\025\043\250\188\081\247\047\234\181\214\101\179\225\223\073\080\180\041\049\240\194\025\047\162\135\142\244\156\129\189\181\168\014\116\207\192\189\076\248\167\064\232\011\134\101\025\139\050\178\050\050\030\255\003\001\188\006\250\193\173\039\016\245\208\145\158\051\040\014\010\002\000\248\195\047\154\227\000\144\146\222\022\126\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_shell.png (ảnh, không phải mã chương trình)
assets["cyber_shell"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\002\128\000\000\001\169\008\006\000\000\000\029\134\135\064\000\000\060\209\073\068\065\084\120\218\237\157\073\140\045\215\121\152\171\234\222\158\222\196\073\226\032\129\020\103\210\164\200\088\112\004\071\017\133\064\073\076\121\149\133\129\068\171\000\182\181\144\023\002\178\210\034\064\128\040\107\173\012\104\097\045\148\024\200\074\009\032\004\089\089\010\018\059\016\029\057\145\013\026\164\040\115\166\068\090\226\164\199\225\013\221\119\172\147\170\126\221\098\179\217\125\111\213\057\255\127\166\250\190\135\226\125\239\241\117\213\169\083\117\235\255\234\063\083\089\000\012\148\167\190\111\138\051\215\021\163\230\183\027\133\041\182\141\041\206\054\219\249\230\247\215\151\163\226\227\055\126\178\248\194\206\249\226\051\123\151\139\039\223\249\069\241\067\179\044\222\046\202\226\189\178\044\046\055\219\213\230\247\147\230\103\231\187\239\023\203\071\191\084\082\161\000\000\144\012\086\081\235\155\095\123\227\193\230\227\241\102\251\092\179\061\220\108\183\055\219\133\102\171\168\082\072\137\170\185\099\199\027\101\179\085\197\230\086\089\108\237\084\197\118\179\125\236\182\113\113\247\067\155\197\029\247\111\020\175\062\063\047\094\254\233\172\248\213\235\139\098\178\087\023\211\102\155\077\077\177\152\215\205\102\138\186\166\030\001\000\192\011\109\196\185\212\108\175\053\219\051\205\246\163\102\251\193\215\191\117\235\179\170\002\216\136\223\239\055\031\095\105\182\199\218\063\191\127\229\245\229\091\239\190\184\188\116\245\141\122\050\187\098\140\025\102\036\044\075\123\239\045\123\092\130\178\236\250\111\043\231\253\172\044\215\154\159\047\087\028\191\092\113\240\213\199\172\172\202\186\122\159\141\252\141\198\197\198\230\184\220\222\222\040\118\206\108\021\103\207\109\151\231\207\239\148\183\223\121\083\249\232\063\252\100\245\192\163\031\175\158\123\234\237\250\169\191\254\101\253\218\207\046\154\043\151\247\204\213\043\147\098\119\111\106\102\147\069\049\155\045\204\114\089\219\093\215\053\023\162\236\248\062\213\245\190\040\251\190\239\121\186\175\251\125\215\226\207\180\054\015\066\157\253\022\014\251\237\249\108\238\122\172\174\231\106\138\218\121\071\171\202\180\254\199\107\235\159\093\121\220\085\245\180\162\206\215\156\139\113\168\071\167\107\234\082\143\182\223\001\151\251\122\136\206\209\250\198\246\230\185\242\194\217\091\171\155\111\184\119\116\221\185\219\070\007\255\235\137\102\251\078\035\130\127\042\042\128\141\248\253\094\243\241\141\102\123\228\173\119\094\088\252\228\229\063\155\062\247\234\159\207\047\190\255\243\037\050\222\232\086\057\114\184\152\163\030\199\169\074\137\125\174\043\239\250\159\095\093\142\085\251\095\181\239\213\063\087\173\250\185\210\246\120\085\085\021\227\241\184\220\220\220\044\182\183\182\203\051\103\206\150\231\206\158\043\175\187\238\250\242\183\063\247\015\198\159\254\205\123\070\063\249\219\151\150\255\239\175\158\094\188\255\254\123\230\202\213\043\102\119\119\215\204\102\179\070\254\102\102\177\088\020\245\009\041\192\014\117\040\114\111\244\185\247\202\142\247\143\207\123\186\223\247\044\157\006\134\090\041\048\025\179\116\040\211\178\199\113\106\035\185\223\046\229\094\087\103\235\246\209\148\195\216\255\108\109\117\220\213\199\172\173\234\108\205\241\214\157\135\113\172\067\145\251\175\238\113\255\248\186\167\115\229\166\235\062\053\122\224\142\047\110\124\250\238\223\221\186\249\198\251\198\205\095\061\221\250\090\035\130\223\115\022\192\070\254\254\164\249\248\106\043\126\079\060\245\031\247\126\250\202\015\102\040\159\076\160\204\081\000\093\246\029\066\000\219\140\082\053\106\036\112\180\081\110\110\108\022\091\091\091\229\246\214\078\185\189\189\083\220\126\251\039\170\059\238\188\173\122\245\103\175\215\127\255\247\111\214\147\201\094\049\153\238\153\233\116\210\136\223\178\184\038\127\203\019\223\118\099\019\192\062\242\231\114\095\035\127\241\074\096\223\096\217\085\002\017\064\127\002\184\238\103\135\038\128\072\224\135\121\232\174\199\055\031\123\244\015\119\014\068\240\219\141\004\254\145\149\000\054\226\247\137\230\227\187\205\246\216\095\062\245\159\246\254\252\111\190\181\075\245\198\047\128\018\210\048\028\001\172\246\155\179\219\207\209\104\084\142\199\027\069\043\129\155\155\155\229\214\230\078\249\241\155\111\042\111\185\245\166\234\205\055\046\214\111\191\117\209\204\230\051\051\155\077\139\249\124\190\223\236\187\092\054\002\216\202\159\130\000\118\189\047\134\032\128\041\202\159\166\004\166\040\128\174\018\230\042\128\235\069\014\001\020\150\121\004\048\032\095\252\173\175\157\249\252\163\127\176\083\092\107\022\254\114\035\130\191\060\241\217\186\066\254\254\172\169\216\199\190\247\023\255\246\050\242\007\018\104\101\135\220\162\233\181\254\042\117\221\220\237\141\208\205\023\243\098\058\157\154\189\201\158\185\124\249\146\185\120\241\157\186\253\108\255\060\155\078\219\255\191\255\239\126\157\249\083\234\239\149\226\075\013\242\231\167\252\182\245\092\197\248\253\131\052\158\147\144\020\173\179\181\238\214\058\092\235\114\007\078\247\017\198\167\252\252\119\155\031\124\228\187\255\227\223\092\122\233\023\063\154\083\157\016\082\058\074\085\009\184\214\005\121\063\003\080\055\191\093\020\165\169\235\054\179\103\174\092\105\051\132\166\184\114\229\170\153\206\038\166\110\179\126\141\248\213\203\070\254\138\242\212\206\203\190\030\224\090\217\191\156\229\041\212\121\212\009\118\086\111\239\155\046\089\192\246\062\244\145\133\105\191\087\038\161\108\079\251\220\058\045\011\232\171\206\096\184\180\221\245\166\179\203\151\190\252\059\127\252\072\115\191\181\173\185\095\248\200\125\120\252\047\014\250\252\061\246\223\254\247\191\187\140\252\241\166\151\128\056\186\203\205\007\089\192\098\185\092\154\054\011\056\159\207\139\221\189\061\115\233\210\101\211\126\182\127\094\052\127\223\102\255\218\136\184\255\096\055\182\101\102\182\036\000\233\239\133\200\179\032\129\099\018\007\161\043\173\195\181\046\215\058\221\129\219\157\046\128\007\163\125\191\218\246\249\099\176\007\012\231\193\098\062\036\129\117\189\220\111\230\157\078\167\197\213\171\087\077\251\217\254\121\063\251\087\215\215\102\105\048\212\175\230\067\060\055\073\150\062\031\130\038\130\002\208\133\214\229\090\167\107\221\238\192\241\078\022\192\134\111\180\163\125\233\243\007\043\002\089\166\111\188\215\250\243\237\075\224\065\159\192\197\098\097\166\147\105\059\218\215\028\136\095\246\242\071\063\177\220\191\191\092\095\158\207\048\052\090\167\107\221\174\184\054\157\223\071\005\240\096\146\231\071\218\169\094\168\046\024\046\071\068\176\109\018\110\196\175\253\052\007\127\007\000\000\144\026\007\110\247\200\129\235\125\088\000\027\190\210\026\034\077\191\048\144\055\101\042\001\000\120\030\192\032\104\221\238\032\011\248\149\015\009\224\193\218\190\143\181\043\124\080\077\048\004\106\195\002\190\000\192\243\000\134\195\129\227\061\118\224\124\191\206\000\062\222\254\167\093\222\141\042\002\000\000\000\200\139\035\142\247\248\081\001\252\220\251\087\094\095\178\182\047\116\120\083\166\035\092\214\215\151\071\000\215\023\120\062\067\142\180\142\215\186\094\235\124\071\005\240\225\183\222\125\145\039\003\100\133\033\216\037\091\215\185\053\201\073\159\015\247\054\207\017\000\027\014\092\239\225\163\002\120\251\165\171\111\208\009\130\007\075\130\129\117\105\082\059\038\253\141\000\228\191\023\041\062\011\128\056\232\155\003\215\187\253\168\000\094\152\204\174\112\035\067\072\145\091\241\128\072\075\152\124\061\208\186\054\231\153\068\155\133\114\017\229\084\207\163\235\125\227\171\089\057\053\081\088\245\220\162\041\030\066\113\224\122\023\142\010\096\101\200\074\000\015\112\112\008\078\026\215\055\117\009\212\040\191\109\061\035\029\060\039\001\014\092\175\058\042\128\192\195\003\034\170\071\174\099\250\018\072\083\063\223\039\174\035\196\012\002\232\252\144\231\011\065\125\036\241\214\103\252\028\103\169\116\095\213\137\125\015\234\164\234\055\212\253\002\060\095\169\015\004\016\120\203\075\042\072\199\050\016\164\086\019\174\101\116\247\079\042\018\024\163\252\197\120\159\072\214\153\203\247\113\040\153\090\178\119\128\000\066\118\111\077\171\030\254\161\030\122\018\199\149\046\123\014\089\157\054\088\199\026\176\099\046\091\200\251\036\198\239\130\196\113\115\027\001\076\054\013\001\132\184\131\159\201\185\028\177\141\004\078\229\141\121\072\089\192\024\101\203\071\089\114\206\254\229\248\061\014\049\002\056\247\248\000\008\032\036\159\093\200\231\045\211\071\051\112\232\044\096\204\018\024\090\004\125\029\219\167\252\133\200\254\165\056\255\031\207\071\064\000\033\202\047\124\232\135\072\074\077\009\154\001\220\231\117\136\181\206\253\205\137\088\127\104\075\245\024\169\008\129\207\251\077\179\014\082\106\178\175\051\028\073\141\240\034\128\192\155\168\196\195\081\165\031\160\143\166\076\255\215\214\095\022\048\212\189\116\092\214\250\214\179\235\207\199\240\029\012\157\253\139\225\254\215\250\238\167\150\117\068\180\000\001\204\244\205\044\068\153\135\210\015\208\069\060\165\030\188\093\247\209\231\154\014\065\002\187\072\221\105\091\234\001\091\083\254\186\175\064\163\127\239\199\040\098\041\246\255\027\098\012\003\004\048\193\155\062\253\014\182\097\058\101\047\131\101\033\186\136\073\026\002\229\046\129\100\034\244\235\040\134\192\232\163\239\159\230\247\046\182\103\020\241\009\016\192\140\031\250\249\137\106\136\102\063\157\108\128\107\022\034\214\190\128\054\077\126\117\194\083\122\012\225\057\096\115\125\052\178\127\057\127\239\066\100\029\115\204\118\241\028\064\000\033\232\027\248\050\202\047\104\136\102\224\156\178\128\169\072\032\001\064\182\046\098\145\191\212\179\127\110\215\210\127\243\175\128\072\035\107\008\032\240\134\214\251\033\106\253\038\156\090\019\075\044\217\136\156\036\112\232\034\040\121\238\041\201\095\236\223\183\212\158\077\067\108\118\165\255\031\002\056\096\217\076\227\011\175\245\037\093\243\150\157\236\146\080\033\143\111\043\129\136\096\120\241\211\150\191\156\238\115\215\227\175\158\109\064\171\117\034\149\009\233\233\255\135\000\066\052\111\157\126\070\225\233\100\001\245\228\049\238\044\096\168\166\096\023\041\144\188\086\057\139\160\244\185\217\214\187\214\008\112\095\247\119\138\217\191\213\221\090\244\178\127\177\046\195\071\147\050\002\008\081\188\181\045\147\220\127\170\089\192\152\155\130\099\145\192\163\178\148\122\160\208\058\143\020\229\047\006\049\032\251\231\119\255\128\000\034\083\058\015\050\067\125\250\015\050\062\230\037\235\026\164\098\148\192\090\041\091\144\146\012\106\150\215\165\142\067\203\159\196\203\085\110\217\191\124\158\213\254\226\017\210\138\000\102\073\168\084\187\235\104\224\080\131\065\066\101\001\099\105\010\214\150\192\216\068\240\184\092\197\034\132\062\202\228\042\126\041\200\159\246\247\042\198\236\095\200\230\223\080\163\127\105\254\141\135\049\085\000\062\222\216\170\114\228\253\103\215\061\132\202\021\251\109\131\069\085\234\189\031\173\059\126\159\050\116\217\151\109\093\182\226\080\150\085\233\242\166\174\113\253\214\005\147\082\233\158\009\241\221\113\043\179\222\008\111\159\242\231\094\143\117\144\227\215\078\130\135\040\001\002\056\024\217\177\121\003\172\058\004\231\174\130\224\040\076\157\202\034\093\190\246\237\187\060\069\146\218\183\246\230\090\148\058\199\093\087\031\171\143\029\082\002\251\074\153\139\004\250\018\193\220\178\012\050\115\045\234\045\247\231\091\254\066\054\253\230\152\253\019\190\198\052\255\038\010\077\192\145\017\227\228\203\041\191\009\199\220\020\220\061\248\213\226\247\142\207\038\225\163\199\228\001\174\095\071\154\077\190\041\202\159\086\211\111\172\207\188\152\069\138\230\095\004\016\068\191\200\254\222\190\082\236\011\040\112\078\072\032\034\152\173\248\013\093\254\098\125\238\184\060\103\013\131\017\001\001\012\251\048\143\013\137\193\032\033\235\069\051\011\168\223\255\072\102\237\080\045\009\012\053\145\240\225\177\135\042\131\146\231\239\099\034\111\159\163\125\037\191\055\154\047\111\177\061\235\164\246\031\099\166\142\151\070\004\112\016\196\156\038\015\153\005\116\089\035\056\100\083\176\164\132\106\072\160\237\195\085\034\027\056\052\025\148\062\079\031\089\191\016\247\167\068\230\092\179\233\215\101\205\223\092\178\127\057\197\053\004\016\018\014\042\221\002\064\010\089\192\092\155\130\067\073\160\175\108\160\228\210\098\071\037\169\206\096\048\135\198\185\184\136\095\223\172\095\142\242\023\239\115\038\157\236\031\205\191\008\032\040\125\145\115\206\002\166\218\020\236\099\042\137\174\001\183\079\118\195\071\054\080\067\004\079\147\168\088\165\208\071\057\093\231\103\212\122\006\117\237\243\231\105\121\074\117\001\013\241\108\027\114\246\143\230\095\029\152\006\038\027\225\148\155\018\198\231\084\054\054\101\092\085\190\085\211\194\028\062\220\093\166\134\089\055\045\075\151\233\097\246\223\188\060\078\017\211\117\127\039\061\112\247\235\185\108\126\153\194\116\191\126\031\004\042\151\233\099\108\002\130\143\251\214\119\048\146\024\116\163\025\176\125\013\248\136\065\254\066\053\253\250\186\111\201\254\033\128\032\248\133\115\009\072\018\243\247\133\147\180\213\066\186\174\110\180\230\006\236\034\129\093\002\158\139\004\118\045\067\087\009\188\038\062\221\230\010\188\038\101\221\235\117\115\107\092\238\236\108\023\147\201\172\156\078\102\198\226\090\168\203\096\142\153\002\169\065\054\161\197\047\038\249\115\045\067\200\166\095\178\127\160\001\077\192\089\009\103\092\125\001\067\054\005\135\154\162\193\119\208\179\009\126\093\155\226\202\070\215\090\249\123\224\193\123\071\219\219\155\133\041\194\076\083\050\036\066\077\179\211\191\191\104\029\229\247\064\107\031\029\006\153\169\061\203\106\079\047\003\100\255\016\064\136\044\035\017\242\205\046\116\147\134\102\135\105\031\147\203\134\144\064\201\190\129\166\041\217\222\222\164\120\238\217\023\151\237\103\251\103\201\249\234\016\066\217\186\176\031\196\211\079\252\098\148\191\152\251\253\165\252\156\012\041\221\161\203\062\004\104\002\206\078\056\253\045\015\215\101\063\218\077\193\049\247\007\236\090\207\093\155\131\091\186\045\247\214\175\111\224\170\253\078\038\083\051\157\078\247\229\239\164\007\115\037\114\015\249\109\038\142\065\250\098\120\201\236\063\056\072\118\010\162\084\228\079\179\223\095\044\077\191\100\255\134\009\025\064\047\082\022\103\022\048\149\166\096\229\166\155\100\050\129\061\031\212\098\205\194\198\172\190\118\026\243\218\229\146\033\212\058\031\151\122\183\105\238\069\254\228\159\175\177\054\253\110\108\108\020\023\046\092\087\182\159\033\227\022\217\063\004\016\020\132\043\132\072\134\020\108\031\018\232\099\158\064\155\250\238\219\049\222\101\170\014\237\169\079\098\022\067\095\101\116\169\099\155\107\171\049\221\144\212\128\143\208\242\023\090\080\180\158\187\059\059\103\202\135\031\122\120\212\126\134\140\043\160\015\077\192\030\037\197\231\136\096\223\211\194\196\220\020\124\248\048\215\108\014\062\012\074\018\163\131\247\223\204\132\155\132\175\237\179\234\117\191\117\221\255\170\192\168\057\045\075\023\193\146\104\082\014\045\155\033\090\016\066\137\095\087\249\115\223\135\174\252\197\208\244\107\059\240\099\111\111\215\060\243\211\103\150\237\167\173\252\145\253\067\000\001\129\069\002\045\197\170\235\084\053\125\094\012\124\139\224\073\015\114\223\243\075\166\216\132\092\123\238\215\101\043\126\210\242\039\053\001\122\238\242\167\125\015\205\231\243\102\123\159\108\223\000\160\009\216\002\219\062\018\190\223\228\037\167\133\145\218\143\118\127\192\208\205\193\082\065\234\176\044\093\003\167\086\159\174\227\199\144\120\179\031\194\154\191\161\234\197\246\058\073\246\025\181\189\135\145\191\110\207\236\216\007\126\144\253\067\000\179\166\237\027\241\208\131\015\143\143\247\145\240\147\209\008\039\129\146\115\073\033\129\058\077\103\218\034\104\115\156\046\210\051\180\135\190\244\185\219\094\019\045\241\235\123\223\034\127\146\047\217\225\230\252\051\200\091\082\208\004\108\065\219\055\226\167\207\062\179\056\218\071\162\207\131\191\074\116\117\143\174\229\119\237\015\040\081\086\031\205\193\045\018\211\196\172\219\207\209\224\213\181\089\184\203\062\143\007\215\062\077\195\199\031\246\018\083\010\157\020\184\098\253\174\196\144\209\048\078\243\096\214\106\199\210\024\209\046\032\069\065\229\079\066\182\098\122\073\079\237\187\002\008\160\024\174\125\036\098\029\016\034\089\126\237\065\033\049\072\096\199\243\236\036\087\093\175\105\159\101\236\044\238\019\043\017\212\144\193\046\001\033\038\057\244\021\184\220\155\215\106\213\099\198\150\245\139\069\254\098\025\244\033\041\164\242\247\038\242\135\000\066\080\009\244\185\254\240\080\036\240\048\152\165\144\013\060\030\120\099\146\065\215\128\081\245\170\131\101\084\223\117\223\210\023\082\252\144\191\240\247\018\077\191\008\032\040\103\012\134\222\020\156\146\004\174\019\174\174\018\216\069\170\250\100\003\053\069\176\079\153\187\006\134\050\224\061\159\074\134\065\042\152\198\036\126\221\101\073\102\194\233\110\003\079\210\144\063\154\126\001\001\004\107\081\232\042\091\072\096\181\054\168\184\246\011\060\012\114\082\217\064\091\017\236\043\099\174\089\193\024\133\048\055\225\243\037\125\026\226\215\181\236\114\235\011\035\127\046\229\074\069\044\001\001\140\250\173\199\053\011\152\067\127\192\152\036\240\154\148\248\105\018\238\034\083\090\034\216\119\223\026\050\120\090\240\200\089\010\053\130\101\173\184\092\089\044\226\039\037\127\093\150\118\203\077\254\122\222\075\222\229\143\236\031\002\136\004\122\061\166\108\127\192\156\036\240\048\072\072\052\009\119\145\153\046\217\192\190\162\239\075\004\165\101\176\075\080\073\065\014\125\100\068\092\164\079\091\252\164\229\207\087\214\047\087\249\211\234\247\039\021\255\000\001\068\002\061\142\010\214\216\247\208\036\240\048\232\196\154\013\116\017\065\009\025\148\020\194\190\193\172\084\093\126\110\025\232\025\081\007\041\123\072\241\067\254\252\201\095\136\239\002\242\135\000\130\103\081\235\042\090\067\144\192\003\057\242\034\129\093\196\036\022\017\148\144\065\095\066\024\147\164\197\038\124\046\117\145\130\248\073\201\159\084\031\186\148\229\143\126\127\195\132\149\064\162\121\224\251\153\037\222\246\075\223\227\129\044\244\048\117\091\050\078\234\097\218\006\143\046\043\135\072\045\119\213\055\072\246\029\177\217\055\176\031\061\142\196\116\036\071\055\208\169\027\151\235\213\247\030\233\183\050\136\108\214\175\075\127\063\228\047\078\249\035\251\023\007\100\000\035\147\192\152\007\133\196\152\009\220\127\139\089\153\197\147\026\205\028\103\054\176\207\062\079\202\154\244\201\010\030\127\248\187\054\181\158\036\004\190\178\132\161\101\079\026\183\085\065\078\022\169\170\170\202\173\173\173\098\058\157\022\117\253\097\073\232\187\228\160\240\075\166\151\038\223\046\101\170\005\094\102\145\063\008\005\025\064\080\201\004\202\189\233\175\047\091\151\190\059\018\015\242\142\065\165\115\054\176\235\188\104\090\025\193\062\229\093\117\060\233\105\076\078\219\082\147\060\237\243\112\173\255\117\215\190\149\191\251\238\187\123\212\126\218\220\099\093\207\183\251\119\161\235\119\075\166\191\095\076\242\167\241\124\014\049\232\003\226\130\012\096\116\129\195\127\022\240\240\097\224\123\142\192\238\251\090\095\054\159\253\002\091\036\178\129\125\174\149\077\070\240\090\057\245\179\130\039\005\030\141\129\024\125\228\073\035\147\024\090\066\133\178\047\157\131\126\155\249\123\225\133\151\151\147\201\158\209\200\248\245\057\167\152\178\126\033\228\047\244\092\127\130\247\031\065\030\001\132\161\072\224\058\161\138\077\002\187\239\167\091\147\112\023\161\234\055\215\095\191\149\057\236\150\130\115\147\193\211\130\133\207\041\092\082\239\099\040\155\085\181\203\240\046\151\115\179\187\059\143\094\252\114\150\191\024\154\125\145\063\004\016\144\064\235\253\251\234\019\040\045\129\235\228\181\079\054\048\022\017\012\033\131\167\005\017\086\001\209\017\062\023\233\179\027\056\146\190\248\033\127\200\031\002\008\072\096\002\018\120\032\062\206\131\067\186\072\072\215\108\096\042\034\216\119\255\171\130\178\180\016\014\065\012\181\166\207\176\021\190\156\197\175\171\120\248\020\063\228\015\016\064\240\030\116\180\039\199\245\041\129\093\037\213\103\054\240\048\040\149\029\068\172\079\255\192\190\034\216\071\006\221\039\126\150\021\194\174\065\039\102\065\244\053\063\154\171\240\249\144\190\254\130\146\119\214\047\164\252\197\124\047\003\002\008\014\018\163\033\129\125\215\012\150\150\192\046\129\094\082\002\187\029\207\127\054\176\175\008\030\013\210\054\089\065\023\193\210\018\066\002\147\140\240\185\212\093\042\226\215\085\160\036\007\095\248\030\236\097\115\029\067\077\244\076\246\015\001\004\036\208\234\124\036\251\005\030\008\137\192\241\186\103\003\099\017\065\023\025\148\020\066\077\041\068\246\228\003\185\205\064\154\216\197\175\107\025\107\193\245\115\145\063\064\000\033\089\009\060\016\008\239\125\002\251\072\096\151\050\074\103\003\067\139\160\015\025\180\061\030\082\232\095\246\082\144\190\216\197\175\235\254\036\155\124\181\228\047\084\159\063\228\015\001\132\140\036\240\240\097\018\179\004\118\045\163\100\054\176\223\057\200\139\096\031\097\213\144\065\009\033\092\039\004\057\200\161\134\228\073\006\109\219\041\115\066\139\159\180\056\073\102\253\144\063\064\000\001\009\236\248\176\240\217\047\176\107\061\074\103\003\109\068\176\171\004\217\079\243\098\047\131\090\066\104\043\079\062\101\081\091\234\180\003\117\108\210\023\082\252\164\229\079\250\152\200\031\032\128\144\173\004\246\057\039\233\038\097\089\249\148\023\193\163\065\180\111\086\208\183\012\158\022\072\124\141\218\013\041\101\049\203\158\111\233\027\170\248\033\127\200\031\002\008\072\096\004\018\216\167\156\242\199\141\067\004\251\200\235\058\089\112\089\090\045\244\170\032\067\148\061\023\225\075\089\252\144\063\228\015\016\064\036\048\050\009\236\026\244\053\154\132\015\004\198\107\054\208\135\008\246\145\065\247\057\255\228\132\112\093\224\097\034\232\048\194\231\067\250\016\063\157\235\128\252\001\002\136\004\070\043\129\125\143\017\050\027\152\138\008\030\013\190\054\089\193\152\132\176\111\096\138\081\018\125\207\079\024\074\248\114\023\063\228\015\249\067\000\001\009\076\072\002\187\072\065\159\041\109\164\143\109\043\130\093\101\208\101\205\094\153\073\160\063\026\220\037\165\048\180\108\133\255\142\215\081\212\157\166\244\105\138\082\168\172\031\242\007\008\032\100\047\129\093\197\074\087\154\186\103\003\187\148\183\239\177\053\206\233\104\016\237\155\021\116\149\065\023\033\012\033\133\200\158\078\192\183\025\092\147\171\248\245\057\126\108\226\135\252\001\002\136\004\170\072\224\225\067\041\149\108\096\159\242\198\038\130\190\100\080\090\008\215\201\205\144\228\080\090\242\164\131\188\015\233\139\065\252\250\200\084\202\089\063\228\015\016\064\036\048\121\009\236\035\098\146\217\064\031\034\104\035\131\101\015\105\146\088\171\087\115\222\191\117\082\148\146\032\106\010\094\044\194\103\043\126\125\005\034\180\248\245\041\131\230\185\033\127\128\000\130\087\009\180\009\242\154\077\194\125\206\175\111\054\048\180\008\246\221\247\241\224\091\246\020\036\215\236\224\105\129\069\107\128\134\134\084\181\082\233\083\214\098\144\189\016\210\151\187\248\245\045\067\106\226\135\252\033\128\048\064\009\060\124\136\164\158\013\076\085\004\067\200\160\139\016\250\150\194\024\165\050\070\217\115\021\062\095\210\151\187\248\033\127\128\000\002\018\040\040\074\221\005\169\143\096\234\138\160\141\012\246\185\150\046\050\040\045\132\235\130\209\144\039\133\214\157\023\208\125\101\020\099\041\200\250\082\164\055\065\114\044\089\063\228\015\016\064\016\249\242\134\238\023\216\085\166\236\100\077\051\019\167\035\130\182\178\123\068\200\172\131\120\012\066\216\039\088\165\044\136\062\167\171\009\041\124\182\162\048\004\241\179\059\207\218\132\190\231\016\063\004\016\050\018\065\141\126\129\101\163\001\027\027\155\229\124\062\051\198\172\127\168\105\103\003\083\022\065\031\050\120\060\200\151\150\003\043\078\146\013\073\041\148\012\104\046\002\025\235\124\131\146\235\030\199\046\125\067\018\063\023\249\035\235\007\008\032\168\075\224\225\195\166\013\172\173\252\221\123\207\189\163\023\095\122\113\057\155\205\204\250\050\232\102\003\251\158\167\015\017\180\145\193\190\231\043\033\131\046\066\184\074\074\180\196\048\117\137\243\045\122\018\194\231\034\007\154\217\062\109\241\243\033\127\049\100\253\144\063\004\016\144\192\206\015\157\054\243\215\202\095\251\217\247\097\023\075\054\080\091\004\093\202\227\083\006\165\133\048\118\049\204\093\244\164\132\207\167\244\013\081\252\144\063\064\000\033\073\009\172\235\101\049\157\238\025\159\125\003\135\036\130\082\050\040\037\132\082\082\216\085\122\114\144\068\077\185\211\144\061\087\017\176\021\018\196\047\156\248\033\127\008\032\012\076\002\109\165\224\180\135\145\195\058\178\189\178\129\054\199\139\085\004\125\201\160\203\049\125\074\161\148\060\105\136\163\079\145\243\041\123\041\073\095\140\226\151\186\252\033\126\008\032\012\088\004\037\037\208\070\076\108\004\202\246\120\190\068\048\037\025\148\120\017\240\041\133\041\202\090\108\178\039\017\248\099\150\062\196\015\249\003\004\016\060\075\224\225\067\202\119\054\048\054\017\180\149\090\219\204\172\139\012\158\022\008\052\164\048\006\057\028\146\228\073\007\122\023\001\025\186\248\033\127\128\000\066\180\018\040\017\244\093\132\201\069\156\082\016\193\062\231\228\054\178\087\102\189\094\233\044\097\095\217\201\073\018\141\231\021\071\098\016\062\159\210\135\248\033\126\128\000\130\192\195\033\166\108\160\173\008\218\054\137\234\143\210\181\207\010\218\074\152\107\118\112\085\224\168\020\039\105\182\145\038\031\210\104\034\091\062\078\058\160\135\144\062\091\073\242\049\202\216\237\088\181\009\121\045\144\063\064\000\065\085\134\186\062\196\098\111\022\182\061\119\095\089\193\147\030\224\161\178\131\235\002\074\021\104\245\014\019\241\218\190\177\006\239\080\194\231\034\072\177\139\159\171\252\033\126\128\000\066\240\128\147\067\054\208\183\008\250\146\193\227\015\118\215\236\160\148\020\174\011\056\213\128\215\254\013\029\168\099\088\038\204\247\074\023\041\137\031\242\007\008\032\100\045\129\046\146\145\130\008\186\029\079\070\006\093\068\075\058\075\216\055\032\229\044\136\190\131\113\044\235\194\134\200\134\013\093\252\144\063\064\000\065\236\033\130\008\246\023\020\183\169\090\236\101\208\165\204\093\003\083\169\036\106\182\065\203\167\056\198\022\088\099\148\135\148\164\015\241\003\004\016\096\205\067\069\058\200\134\022\065\023\025\244\149\021\148\150\065\041\089\210\106\062\038\232\249\023\006\169\250\011\037\067\190\179\125\177\138\031\242\007\008\032\168\007\089\013\017\116\027\161\106\039\130\046\098\022\110\206\062\055\025\060\045\072\104\073\097\012\114\136\228\233\073\066\072\017\074\081\252\180\174\047\226\007\008\032\036\043\130\174\217\192\208\034\024\090\006\093\132\240\164\000\162\149\237\093\197\016\036\209\004\008\212\049\009\095\040\233\067\252\000\016\064\016\126\248\196\214\044\028\074\004\067\203\160\182\016\106\137\161\107\128\012\041\141\038\178\224\091\171\008\070\109\066\215\085\168\101\235\098\022\063\228\015\016\064\136\038\232\228\042\130\174\050\040\049\061\075\012\066\184\042\232\084\072\088\022\178\023\139\240\073\156\163\009\056\136\005\241\003\004\016\016\193\012\068\208\181\012\018\163\113\229\086\243\144\023\194\117\001\137\121\255\226\014\244\082\194\023\131\244\033\126\000\008\032\004\014\090\026\065\063\038\017\140\069\006\165\133\080\082\010\251\004\173\033\074\098\029\164\047\160\156\236\073\138\078\104\233\139\093\252\144\063\064\000\033\185\224\022\187\008\074\200\160\125\243\172\252\060\125\050\171\120\232\075\161\075\112\139\089\022\099\010\210\210\178\023\155\244\073\148\037\166\230\110\196\015\016\064\064\004\061\138\224\209\032\016\042\043\168\037\131\082\066\184\042\080\106\139\033\001\049\156\232\105\200\077\012\210\135\248\001\032\128\128\008\138\138\160\134\012\074\011\161\164\020\198\038\134\136\094\124\066\035\037\049\114\089\071\196\015\000\001\132\096\034\168\213\132\039\045\130\049\200\224\241\128\160\049\089\179\198\052\042\235\002\045\130\024\070\240\124\136\076\174\210\167\045\126\200\031\032\128\048\008\009\148\146\025\077\017\140\093\006\181\132\080\075\010\109\131\114\202\178\024\066\234\124\203\139\164\180\196\040\125\136\031\032\128\000\137\138\160\180\012\186\010\137\100\185\180\086\239\056\045\224\133\152\116\057\038\137\074\129\212\100\197\068\182\074\137\175\122\068\252\000\001\004\068\080\089\004\143\062\204\099\202\010\234\072\106\184\229\220\088\235\055\031\201\211\150\148\088\165\015\241\003\004\016\000\017\012\042\131\090\066\168\089\191\200\097\186\146\167\045\038\242\131\075\228\179\194\136\031\032\128\000\003\018\193\088\101\080\075\008\125\075\097\159\224\058\036\073\140\097\249\058\077\025\049\017\175\073\028\226\058\032\126\128\000\002\088\062\052\083\202\010\106\200\160\150\180\134\148\066\233\096\236\083\032\083\091\127\216\135\128\164\034\125\190\174\031\210\007\008\032\128\224\195\052\181\172\160\015\025\212\146\159\211\002\088\172\043\113\024\002\174\087\233\208\027\085\156\174\244\033\126\128\000\002\036\044\130\169\201\224\105\193\077\043\035\182\042\192\085\244\245\203\082\048\244\071\022\167\045\125\136\031\032\128\000\153\137\160\047\025\148\022\194\147\130\159\143\038\210\117\065\016\065\076\067\036\082\021\062\223\210\135\248\165\067\089\150\197\198\198\102\057\159\207\076\003\021\130\000\066\078\193\210\167\012\250\088\061\067\091\008\125\073\161\109\176\204\073\022\099\150\004\063\253\225\210\091\198\014\233\203\139\086\254\238\191\239\129\209\243\047\060\183\156\205\166\024\032\002\008\057\202\096\202\089\193\211\130\166\214\106\024\049\077\248\076\144\205\071\144\114\148\062\238\201\180\105\051\127\173\252\181\159\212\006\002\008\136\160\074\016\074\049\059\152\146\024\066\092\082\148\179\240\033\126\057\125\047\076\065\230\015\001\132\129\137\160\079\025\060\030\164\124\100\007\125\073\225\186\000\140\028\230\047\121\062\101\015\233\003\064\000\001\144\065\139\160\236\067\008\251\006\106\036\049\126\185\011\045\124\072\031\000\002\008\160\250\144\015\061\209\177\111\033\012\033\133\046\129\061\039\089\076\105\142\066\223\178\023\067\253\032\126\128\000\002\012\080\004\067\200\224\241\160\231\075\118\078\011\238\161\197\048\117\105\074\243\254\175\205\144\175\047\210\007\008\032\000\068\037\131\062\133\048\069\049\132\180\068\047\038\161\071\250\000\016\064\128\104\101\048\006\033\068\012\017\189\028\132\015\233\003\064\000\001\146\149\193\211\130\105\200\062\114\235\100\003\065\204\095\240\098\148\061\164\015\000\001\004\200\086\006\079\011\186\049\013\154\232\042\043\136\098\220\098\151\138\240\033\125\000\008\032\192\032\101\240\180\160\028\251\072\090\091\249\137\081\028\083\020\185\084\101\015\233\003\064\000\001\162\011\066\049\173\097\155\162\020\014\089\182\144\061\132\015\000\001\004\200\064\008\171\008\101\139\101\222\032\173\121\009\145\062\000\004\016\032\097\025\140\085\008\187\072\001\114\136\228\033\124\000\008\032\000\012\064\008\145\067\036\015\225\003\064\000\001\000\033\180\150\016\036\113\152\114\135\240\001\032\128\000\048\016\033\148\144\153\028\133\113\168\075\219\033\124\000\008\032\000\032\132\200\018\194\007\000\008\032\000\184\006\215\138\230\085\064\246\000\000\001\004\032\008\035\133\128\236\001\000\002\008\064\176\070\012\001\209\003\000\004\016\128\224\142\024\114\047\000\000\002\008\000\200\000\114\136\228\001\000\002\008\000\176\078\034\016\068\004\015\000\016\064\000\064\066\144\068\228\014\000\016\064\000\064\102\250\203\076\078\210\136\204\001\000\002\008\000\128\052\001\000\004\165\162\010\000\000\000\000\016\064\000\000\000\000\064\000\001\032\036\227\049\189\053\000\000\000\001\004\024\148\252\221\125\215\061\035\036\016\000\000\016\064\128\129\176\088\044\138\151\095\121\105\217\126\002\000\000\032\128\000\003\146\064\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\064\000\001\000\000\000\000\001\004\000\000\000\064\000\001\000\000\000\000\001\004\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\064\000\001\000\000\000\000\001\004\000\000\200\155\241\120\163\056\127\254\124\217\126\002\032\128\000\000\000\003\096\103\103\187\188\255\190\007\071\237\039\181\001\008\032\000\000\192\000\216\219\155\152\231\095\120\118\217\126\082\027\144\002\099\170\000\000\000\192\141\197\098\094\092\190\060\071\254\032\025\200\000\002\000\000\000\032\128\000\000\000\000\128\000\002\000\000\000\000\002\008\000\000\000\000\008\032\000\000\000\000\032\128\000\000\000\000\128\000\194\007\149\095\085\197\206\206\153\178\253\004\000\000\000\064\000\007\192\214\086\059\115\252\253\163\246\147\218\000\000\000\000\004\112\000\076\167\237\204\241\207\047\219\079\106\003\000\000\000\124\193\074\032\001\169\235\186\216\219\219\069\254\000\000\000\192\043\100\000\001\000\000\000\016\064\000\000\000\000\064\000\001\000\000\000\000\001\004\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\064\000\001\000\000\000\000\001\004\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\064\000\001\000\000\000\000\001\004\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\064\000\001\000\000\000\000\001\004\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\064\000\001\000\000\000\000\001\004\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\064\000\001\000\000\000\000\001\004\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\004\016\000\000\000\000\016\064\000\000\000\000\200\074\000\159\250\190\217\255\077\089\150\212\006\000\000\000\192\016\004\240\204\117\197\168\170\138\098\052\170\154\223\140\026\017\172\144\065\000\000\000\128\156\005\176\217\054\198\027\101\177\185\185\081\140\155\223\140\070\163\162\218\151\192\102\043\016\065\000\000\000\128\252\004\208\020\219\227\141\170\216\222\222\044\183\182\182\246\109\112\052\030\151\109\090\176\172\074\178\129\000\000\000\000\153\049\054\166\056\187\185\085\022\103\206\110\023\059\219\103\027\221\219\051\139\229\162\088\148\139\178\088\046\076\093\047\011\099\012\053\005\000\000\000\144\145\000\158\223\218\169\138\115\231\206\148\103\207\156\043\011\083\022\179\249\180\109\254\053\141\249\149\141\252\153\114\255\183\072\032\000\000\000\064\022\002\088\152\226\250\237\070\000\207\095\056\091\158\063\119\093\089\215\251\035\130\027\221\051\069\109\234\253\205\236\111\008\032\000\000\000\064\022\002\088\142\138\143\127\236\182\113\049\029\223\092\222\248\244\077\213\124\182\104\156\175\046\150\245\162\088\046\022\102\089\086\101\221\008\097\219\023\016\009\004\000\000\000\200\064\000\111\252\100\241\133\141\243\155\197\205\123\159\026\189\241\206\111\143\255\250\199\079\046\222\125\239\162\121\239\210\102\125\249\242\251\197\213\221\210\076\038\166\156\155\185\065\000\001\000\000\000\050\016\192\157\243\197\103\110\184\117\163\048\197\109\213\027\111\063\060\190\120\241\162\217\126\099\092\143\054\218\017\192\166\174\205\178\088\044\231\102\177\088\080\091\000\000\000\000\057\008\224\222\229\226\201\183\126\049\255\231\087\246\222\174\159\252\155\103\022\175\188\252\234\242\090\006\240\221\250\242\229\075\102\111\111\098\022\243\069\209\246\009\004\000\000\000\128\012\004\240\157\095\020\063\124\237\181\217\215\127\241\246\207\151\127\249\196\255\093\188\249\230\155\245\213\221\203\102\119\114\197\076\038\123\166\029\017\188\088\046\104\254\005\000\000\000\200\069\000\205\178\120\251\087\175\047\138\159\191\246\150\121\231\221\139\245\238\228\170\153\206\038\102\190\152\155\101\189\108\071\001\239\203\031\002\008\000\000\000\144\137\000\022\101\241\222\100\175\046\046\095\186\106\046\095\121\223\236\237\093\189\150\245\155\207\139\229\114\081\212\053\083\192\000\000\000\000\100\037\128\101\089\092\158\054\002\120\229\202\174\185\186\123\197\076\166\007\043\129\052\219\178\094\026\230\000\004\000\000\000\200\079\000\175\206\166\166\216\189\058\041\246\038\087\205\188\205\252\181\077\191\203\165\169\145\063\000\000\000\128\252\004\176\040\139\201\098\094\023\147\201\204\076\167\211\107\089\191\186\093\001\164\017\191\253\245\064\016\064\000\000\000\128\188\004\176\040\218\241\030\197\108\054\047\022\205\111\246\197\175\136\115\208\071\217\252\210\006\225\005\000\000\128\236\005\112\247\253\098\217\174\255\187\092\214\251\077\191\185\136\156\239\178\033\142\000\000\000\144\010\213\163\095\186\038\060\082\025\191\178\195\175\028\025\234\121\003\000\000\064\122\140\109\068\007\236\037\113\021\100\017\001\000\000\032\168\000\034\122\241\008\034\098\008\000\000\000\042\002\072\051\101\090\098\136\020\002\000\000\128\179\000\002\082\008\000\000\000\008\032\036\046\133\008\033\000\000\000\032\128\003\023\066\164\016\000\000\000\016\192\129\075\033\050\008\000\000\128\000\038\068\165\176\207\122\208\050\136\016\002\000\000\032\128\137\074\092\168\242\228\033\143\008\033\000\000\000\002\152\145\220\197\032\143\233\073\034\205\197\000\000\000\008\224\192\037\079\083\018\227\151\067\100\016\000\000\096\080\002\136\232\133\147\195\056\197\016\025\004\000\000\200\074\000\145\189\248\197\048\046\041\068\006\001\000\000\082\054\140\146\101\224\210\185\100\199\183\120\100\144\037\005\001\000\032\055\202\198\145\182\182\182\203\050\035\087\034\229\151\165\020\198\035\131\000\000\000\169\179\185\185\085\222\115\247\189\085\251\153\203\057\069\051\015\096\074\086\109\076\236\077\157\199\037\048\092\179\049\077\196\000\000\144\058\179\217\212\188\244\242\139\117\251\137\000\102\040\118\210\231\020\143\040\198\033\132\200\032\000\000\164\072\027\207\167\211\073\086\129\075\068\000\075\250\015\246\174\151\176\114\088\069\035\131\136\032\000\000\064\228\002\136\232\233\203\161\127\049\012\155\029\068\004\001\000\000\034\018\064\100\047\030\049\244\043\133\097\178\131\052\015\003\000\000\004\018\064\164\015\041\140\073\006\017\065\000\000\000\015\002\024\149\244\068\052\133\072\140\034\114\092\010\245\133\208\191\012\034\130\000\000\000\025\008\096\170\243\194\245\041\119\040\089\241\043\132\126\101\016\017\004\000\000\136\092\000\135\062\249\239\170\243\247\041\048\254\132\176\066\004\001\000\000\134\034\128\172\242\032\087\103\062\132\230\168\016\234\200\160\191\172\032\034\008\000\000\160\044\128\136\094\126\098\168\159\029\244\147\021\068\004\001\000\000\004\004\048\047\217\171\142\156\076\157\164\033\156\116\061\052\100\071\047\059\232\039\043\136\008\002\000\000\088\010\096\120\249\171\202\116\246\029\078\040\143\095\039\105\233\209\151\065\068\016\000\000\032\026\001\076\087\238\098\149\085\063\146\168\041\132\058\050\168\159\021\068\004\001\000\000\188\009\096\069\103\193\206\245\161\039\135\090\066\168\043\131\136\032\000\000\064\002\002\136\236\201\203\161\142\020\106\044\177\118\040\131\041\137\032\018\008\000\000\208\075\000\145\189\092\164\080\090\006\229\179\130\122\034\072\054\016\000\000\224\084\001\140\067\246\098\028\141\028\070\028\244\164\080\075\006\017\065\000\000\128\164\004\208\143\116\229\188\028\156\031\169\056\046\133\238\066\040\041\131\178\089\065\093\017\068\002\001\000\000\001\068\242\084\207\091\079\054\100\133\080\067\006\099\021\065\178\129\000\000\128\000\034\122\065\228\080\094\062\228\038\192\150\146\065\068\016\000\000\032\081\001\068\246\252\137\161\156\136\200\101\007\037\036\041\005\017\068\002\001\000\096\176\002\024\131\236\197\036\156\190\165\064\079\010\221\179\131\018\089\065\089\017\036\027\008\000\000\224\036\128\062\164\043\197\076\098\215\050\107\074\131\252\004\207\114\050\024\086\004\201\006\002\000\000\056\009\224\144\037\079\251\188\197\215\236\021\021\066\055\025\116\205\010\198\042\130\100\003\001\000\000\001\068\246\196\235\073\116\221\094\177\209\187\135\050\232\063\043\024\179\008\034\129\000\000\048\088\001\068\246\210\144\066\025\025\148\201\010\134\021\065\036\016\000\000\160\151\000\006\147\189\178\138\183\182\076\173\127\250\194\082\040\043\131\169\137\160\108\054\144\038\097\000\000\200\078\000\203\131\095\131\022\060\215\178\043\009\162\084\127\063\119\025\180\207\010\134\023\065\178\129\000\000\000\031\017\064\036\079\249\188\141\252\224\132\056\100\208\175\008\146\013\004\000\000\136\065\000\135\042\123\018\245\036\032\133\018\217\065\055\025\244\043\130\100\003\001\000\000\124\011\096\100\178\039\209\100\029\052\120\043\072\161\243\148\044\214\153\173\148\068\080\062\027\136\004\002\000\064\062\002\232\081\248\066\013\058\177\057\174\106\176\063\094\231\014\066\232\034\131\246\063\107\215\079\208\069\004\099\200\006\034\129\000\000\144\174\000\042\010\095\078\083\200\172\059\023\081\017\016\018\066\009\025\244\145\021\180\057\086\044\217\064\250\005\002\000\064\154\002\136\232\169\214\129\136\024\008\008\161\173\012\250\022\065\255\205\194\100\003\001\000\000\001\068\246\060\136\161\179\040\028\021\066\007\025\180\017\193\254\229\111\069\048\230\102\097\036\016\000\000\016\192\104\132\047\196\113\125\005\111\209\053\125\029\100\208\095\086\048\246\102\097\217\038\097\036\016\000\000\146\019\064\031\226\021\107\022\177\075\185\052\130\187\152\016\010\200\096\140\034\152\090\054\016\009\004\000\128\232\005\080\075\198\114\109\042\094\117\094\082\065\095\068\008\045\101\048\070\017\180\205\006\134\150\064\173\023\006\000\000\000\071\001\116\151\052\250\004\174\175\011\087\009\112\094\193\227\080\006\045\068\176\207\049\125\136\032\077\194\176\174\190\199\027\027\197\098\062\167\222\001\000\078\137\110\214\015\216\163\191\192\111\157\057\237\167\021\193\195\205\226\152\090\255\254\195\243\008\074\239\251\003\017\244\252\085\225\037\041\196\219\109\035\127\119\221\121\215\168\253\004\000\128\099\207\200\056\003\087\140\203\203\213\042\123\149\026\025\236\148\025\116\200\010\246\201\008\230\145\013\036\019\152\010\109\230\239\149\159\189\178\108\063\001\000\160\135\000\234\073\095\138\235\007\175\043\179\236\250\178\065\100\208\162\175\096\031\017\212\108\022\246\215\055\016\009\076\133\182\126\231\243\025\021\001\000\176\078\000\229\133\175\026\080\085\086\042\098\232\058\008\196\089\006\163\017\065\189\108\096\168\126\129\072\032\000\000\068\032\128\174\242\087\081\155\157\235\037\236\250\190\105\138\160\094\054\048\228\040\097\036\016\000\000\002\011\096\058\194\167\209\052\237\055\008\087\034\066\232\058\121\115\175\159\179\016\065\189\254\129\242\217\192\144\253\002\145\064\000\000\136\088\000\117\133\047\244\232\200\062\199\151\015\214\238\066\232\109\037\143\030\034\024\075\054\048\133\126\129\072\032\000\000\068\034\128\242\194\151\203\020\024\250\019\064\187\009\161\151\121\251\020\069\080\058\027\232\167\073\024\009\004\000\128\100\005\080\078\250\134\058\223\153\212\180\046\167\095\023\221\101\221\122\203\163\130\008\246\207\006\234\052\009\035\129\000\000\144\189\000\186\232\026\147\219\250\148\066\059\025\084\207\010\246\020\065\217\108\160\078\147\048\018\008\000\000\217\011\096\204\194\087\218\047\223\096\141\177\027\022\106\093\135\118\001\223\077\006\213\068\048\242\108\160\254\224\016\036\016\000\000\050\017\064\045\233\011\033\119\082\229\146\148\068\231\053\126\045\100\080\077\004\131\103\003\099\232\023\136\004\002\000\064\130\002\040\045\124\177\138\158\198\057\185\138\161\123\118\176\223\068\197\106\203\186\117\020\065\249\108\096\044\077\194\072\032\000\000\036\032\128\082\210\151\163\236\185\158\191\139\020\218\103\007\251\101\005\213\166\109\233\209\044\028\042\027\136\004\002\000\192\064\005\208\222\217\226\021\062\153\117\091\053\164\208\086\008\221\101\048\144\008\042\100\003\135\036\129\000\000\000\074\002\024\155\240\085\017\237\071\062\120\075\008\161\157\012\166\035\130\178\077\194\105\075\032\089\064\000\000\008\034\128\058\210\151\202\250\193\149\186\028\030\173\095\023\025\140\065\004\165\154\133\101\155\132\145\064\000\000\128\181\002\040\043\124\085\198\085\088\137\139\161\075\118\176\127\086\080\094\004\123\101\003\189\054\009\035\129\000\000\000\031\017\064\057\233\171\168\089\129\245\125\079\186\046\054\050\024\082\004\125\055\009\075\141\016\070\002\001\000\096\048\002\152\154\240\073\140\090\246\023\072\101\132\240\080\006\099\017\065\223\217\064\159\131\067\144\064\000\000\064\000\061\010\159\207\149\070\186\030\075\062\216\186\009\161\077\086\080\067\004\125\103\003\187\028\079\114\112\008\163\131\001\000\096\224\002\040\043\125\169\173\031\188\170\188\050\114\104\183\172\219\081\025\140\093\004\227\204\006\134\150\064\183\123\146\044\032\000\000\040\008\160\140\244\165\038\123\018\231\231\022\152\045\215\248\237\153\021\212\018\065\177\108\224\032\036\144\166\096\000\000\240\079\117\242\095\085\078\242\087\030\251\053\068\228\234\192\238\122\148\007\244\041\171\245\045\099\177\191\078\199\044\187\029\075\230\005\164\042\101\246\035\244\053\228\005\011\000\000\020\025\031\017\006\235\064\020\034\000\073\030\211\071\006\197\125\125\223\227\162\208\113\157\223\030\205\195\251\101\044\139\014\217\043\143\217\192\142\253\002\099\203\004\210\031\016\000\000\146\016\192\088\164\047\102\153\148\020\069\251\037\221\250\073\088\031\017\220\220\220\044\119\118\118\202\189\189\061\051\155\205\076\007\097\042\098\105\018\030\186\004\210\020\012\000\000\054\022\209\041\192\072\054\235\150\167\252\138\025\173\050\187\237\175\095\243\240\169\077\195\205\223\180\242\247\192\003\015\140\218\207\107\201\192\082\228\248\093\155\132\215\023\190\114\222\135\239\230\096\159\203\100\211\020\012\000\000\098\002\024\135\228\196\141\150\016\218\137\096\055\025\252\136\008\154\162\104\051\127\207\061\247\220\178\253\060\076\038\117\047\139\123\127\061\137\126\129\098\178\025\076\002\233\015\008\000\000\250\140\053\130\200\208\131\144\212\168\096\251\102\226\030\147\057\031\105\026\110\155\125\103\243\217\137\135\234\216\124\186\246\184\098\253\002\029\071\008\199\221\028\076\127\064\000\000\240\038\128\110\217\171\048\210\039\049\077\141\159\064\235\218\231\207\238\231\251\137\224\126\255\064\179\190\012\174\125\003\187\206\025\024\135\004\118\187\054\058\019\133\211\031\016\000\000\212\005\048\054\233\243\181\188\092\151\227\200\074\162\148\012\074\139\096\215\017\195\221\179\129\202\130\230\069\002\215\103\001\059\095\055\038\137\006\000\128\084\005\080\094\250\170\004\170\169\082\019\067\023\025\012\041\130\221\142\237\222\036\156\138\004\210\020\012\000\000\041\209\201\190\228\006\056\084\039\108\169\087\159\220\249\216\214\115\255\159\233\062\080\068\230\133\192\109\244\174\196\132\209\238\231\145\222\160\016\006\132\000\000\064\239\232\034\191\138\069\053\160\042\149\093\077\069\071\004\187\149\175\203\138\034\221\142\027\086\002\101\166\136\009\181\090\008\018\008\000\000\202\145\197\077\250\134\040\124\250\117\018\139\008\010\008\148\083\185\125\072\096\135\250\018\145\064\159\243\003\002\000\000\028\103\236\030\032\117\069\047\100\160\212\233\176\223\127\057\183\227\215\167\107\159\191\126\255\190\195\160\141\142\125\003\053\251\005\186\246\009\244\053\050\184\235\189\237\163\063\032\003\066\000\000\096\165\000\134\148\190\024\051\034\167\149\073\078\012\237\100\080\079\004\187\015\018\113\147\192\245\066\019\183\004\050\040\004\000\000\210\166\234\255\207\005\058\220\055\065\239\248\150\018\058\229\239\095\183\054\077\195\082\183\069\232\126\129\218\205\193\241\246\007\180\188\103\233\011\008\000\000\253\004\080\096\064\067\194\178\231\255\028\251\215\119\031\017\236\183\180\091\229\036\129\029\069\042\107\009\236\122\239\168\189\179\033\129\000\000\208\047\154\200\073\223\016\145\149\193\208\034\184\090\002\187\100\003\083\149\064\231\251\000\233\002\000\128\052\004\208\097\180\170\087\233\043\005\183\216\101\080\087\004\093\037\240\080\004\083\149\064\199\114\007\024\021\076\022\016\000\000\132\004\176\213\019\155\192\162\039\125\062\165\205\223\177\220\234\075\071\004\125\053\009\199\042\129\067\107\010\006\000\000\176\138\034\242\210\231\063\043\023\067\249\236\235\177\191\008\074\201\098\104\009\116\023\217\048\018\200\128\016\000\000\072\086\000\229\164\047\102\217\011\115\014\218\034\040\159\013\012\035\129\078\162\150\064\127\064\178\128\000\000\016\141\000\186\139\095\014\194\231\231\028\125\136\160\140\044\230\041\129\142\101\014\208\020\172\039\163\000\000\048\080\001\116\019\191\220\133\079\247\252\237\069\176\091\240\023\090\027\055\090\009\092\093\176\112\253\001\229\197\139\044\032\000\000\244\103\124\154\124\216\075\143\079\197\114\015\126\198\203\202\010\229\135\142\216\087\004\247\127\170\215\106\017\045\117\135\082\173\095\173\162\219\210\110\245\074\009\116\095\053\164\255\207\106\237\087\230\110\232\080\239\189\086\008\041\162\060\079\000\000\072\068\000\099\019\191\210\067\118\099\221\049\228\005\177\244\040\130\057\072\160\210\146\113\107\150\139\115\172\143\181\075\197\201\194\018\113\000\000\208\063\114\088\074\156\240\136\216\166\040\199\183\024\208\043\151\093\253\245\107\026\238\214\055\176\075\147\112\183\230\218\106\165\004\218\239\095\169\223\158\106\083\112\225\252\243\244\005\004\000\000\015\002\216\087\092\100\197\042\037\228\203\238\067\004\221\101\192\089\122\148\036\176\084\203\064\059\173\226\082\070\255\085\006\128\100\025\141\198\197\185\179\231\202\246\019\064\057\106\184\139\095\170\194\231\239\188\236\068\176\251\165\238\150\013\116\147\034\205\129\033\118\018\024\110\084\176\251\207\147\005\004\128\147\216\217\222\046\031\120\224\055\070\237\039\181\001\074\002\232\056\173\073\166\210\167\123\190\253\234\092\058\027\024\090\002\109\247\173\033\129\100\001\001\032\070\246\038\019\243\220\115\127\183\108\063\169\013\016\142\024\014\083\152\012\076\250\244\234\161\191\008\230\032\129\177\101\164\156\150\160\019\152\022\134\044\032\000\028\103\185\092\020\087\174\094\049\237\039\128\013\227\211\197\195\078\120\060\004\042\181\072\101\010\189\121\055\014\235\198\110\084\113\089\116\029\053\220\125\180\240\250\145\163\235\070\187\106\142\014\182\029\025\028\098\084\112\124\239\116\140\008\006\000\128\245\209\226\152\104\244\247\043\141\108\095\249\161\149\114\063\216\180\229\082\251\152\246\117\165\145\013\092\223\047\080\059\019\104\191\239\120\154\130\115\201\002\002\000\192\096\005\048\156\248\249\020\189\024\202\230\038\130\146\018\184\254\054\208\148\192\050\019\179\137\171\009\181\202\224\028\000\000\032\186\072\033\037\126\177\010\159\207\114\219\213\101\247\108\096\234\018\152\074\022\176\067\253\146\005\004\000\128\052\005\080\066\252\082\149\062\237\243\177\023\193\110\018\216\189\073\088\083\002\139\104\036\080\233\094\200\225\126\230\169\008\000\128\000\202\136\095\110\210\167\121\158\253\235\090\058\027\168\041\129\085\076\215\106\197\255\140\055\011\168\244\110\007\000\000\008\224\071\133\196\085\136\134\088\177\018\034\216\247\039\082\151\192\028\178\128\234\247\021\205\192\000\000\160\041\128\182\089\191\048\217\190\210\098\243\043\130\054\245\097\151\013\140\067\002\109\247\237\115\126\192\048\035\130\163\122\191\027\132\052\003\000\064\199\008\081\218\007\014\197\200\033\045\115\254\229\208\182\126\194\073\160\189\040\248\151\136\084\132\141\193\032\000\000\016\153\000\186\102\253\116\101\207\039\122\199\247\147\013\148\146\064\231\001\063\118\194\166\208\020\108\119\002\057\100\001\001\000\000\086\070\076\155\009\160\037\197\047\148\236\133\041\159\139\008\198\036\129\033\250\003\074\203\104\138\089\064\203\119\060\033\121\007\000\128\140\004\048\132\248\197\046\125\250\229\182\169\203\212\036\080\190\246\201\002\210\012\012\000\000\094\005\080\086\252\114\064\078\004\067\074\160\210\187\130\147\176\073\015\008\033\171\005\000\000\096\017\213\221\229\047\039\241\147\063\183\144\018\232\154\081\074\125\244\171\237\136\096\135\050\210\012\012\000\000\113\071\074\247\038\223\156\197\079\246\092\251\214\181\095\009\180\111\010\206\053\011\072\051\048\000\000\100\041\128\136\095\056\017\076\081\002\237\229\171\242\125\107\123\023\182\019\202\136\193\001\000\064\016\198\058\242\231\063\174\245\201\134\024\099\060\139\224\254\081\173\036\208\020\221\010\219\074\160\041\234\142\229\049\138\103\091\054\123\055\210\215\182\052\130\023\205\170\140\109\051\176\169\123\239\207\165\062\100\235\178\021\226\186\000\000\000\088\041\128\177\202\159\200\004\198\167\236\067\087\012\237\196\043\132\004\182\245\179\186\046\086\203\132\189\016\245\151\020\013\225\076\137\245\215\042\062\161\007\000\128\240\084\114\242\167\211\220\251\193\066\106\165\122\159\039\253\099\217\213\145\078\115\176\171\104\087\094\111\084\187\121\001\083\104\006\006\000\000\136\064\000\237\229\079\071\196\066\162\087\142\024\036\080\089\166\021\006\132\072\074\155\149\232\089\206\009\184\230\043\232\113\052\048\000\000\192\009\209\054\164\252\197\034\125\254\202\023\191\004\146\005\212\151\225\192\239\123\000\000\048\116\001\180\209\017\145\009\144\035\150\062\253\050\247\175\067\217\053\151\187\157\171\134\248\228\043\089\097\238\071\213\253\147\133\004\000\200\087\000\251\139\203\240\196\079\087\004\229\037\208\079\083\112\021\207\109\233\067\108\002\076\010\013\000\000\016\065\164\213\027\133\155\178\008\230\044\129\090\089\064\203\186\142\182\025\088\043\227\073\006\014\000\000\002\011\160\227\114\097\025\100\253\116\207\173\028\198\109\212\073\108\024\193\011\000\000\016\087\228\182\020\164\033\224\243\060\083\201\002\070\125\189\162\105\006\246\117\223\049\016\004\000\000\122\069\003\135\038\172\129\173\089\234\118\190\113\015\010\177\185\149\164\155\070\125\053\003\123\174\191\168\191\036\100\087\001\000\006\041\128\200\095\204\018\216\109\143\041\102\001\195\074\091\076\253\000\001\000\000\060\071\088\228\047\118\009\140\039\011\024\065\157\023\052\085\003\000\000\172\099\028\167\252\216\006\201\245\062\107\122\174\053\043\081\015\186\107\012\247\171\031\221\243\063\125\045\095\251\245\129\079\173\215\210\008\085\044\235\221\002\000\192\208\168\214\133\198\088\229\175\149\153\227\155\230\207\133\145\225\016\089\192\156\007\131\008\094\107\006\130\000\000\064\158\017\049\078\249\211\144\054\031\034\232\067\002\187\158\235\096\165\013\000\000\000\228\163\171\166\252\121\145\052\229\099\120\088\178\203\075\022\208\246\150\242\213\143\077\242\056\210\003\065\214\212\029\029\253\000\000\032\164\000\090\077\205\145\172\248\249\060\166\093\061\197\149\005\212\184\214\254\166\131\009\075\202\131\057\024\136\002\000\144\189\000\198\016\108\170\224\205\149\049\148\193\034\072\019\165\051\149\027\004\012\000\000\020\005\048\124\246\047\054\233\018\239\115\024\065\022\144\247\020\137\011\073\255\068\000\000\032\178\102\041\127\177\151\075\243\140\053\110\171\240\089\044\164\013\000\000\192\057\026\074\102\255\098\151\044\201\242\233\014\152\089\191\243\024\251\001\010\215\001\223\110\000\000\128\110\002\072\208\140\155\050\243\179\227\254\003\000\000\008\032\128\033\131\127\026\077\115\037\077\136\003\212\238\116\196\180\100\012\016\000\000\104\011\160\084\176\073\111\164\173\076\121\009\214\034\117\088\198\121\143\148\057\127\245\001\000\096\200\002\008\217\235\021\085\224\255\043\073\165\003\000\000\002\008\182\234\166\063\016\004\000\000\032\072\140\107\066\220\246\246\118\073\075\154\136\000\134\169\196\084\037\036\092\185\185\217\021\165\057\171\227\000\000\228\202\214\214\086\249\192\253\015\142\218\079\106\195\089\000\001\184\181\000\000\032\126\166\211\169\121\238\249\103\151\237\039\181\097\199\152\042\000\000\000\128\148\048\198\020\147\201\004\249\115\128\052\013\112\171\002\000\000\016\085\001\098\164\166\010\000\000\000\016\064\000\000\000\000\064\000\033\034\200\216\001\000\000\036\032\128\097\250\082\154\068\069\033\092\185\233\243\170\087\179\038\171\227\000\000\000\116\016\064\200\076\102\204\250\127\067\150\014\000\000\000\001\004\056\166\136\224\155\154\074\007\000\128\184\005\208\024\153\088\149\090\038\074\170\188\082\245\055\104\069\141\180\018\227\111\230\037\251\011\000\128\000\102\036\085\148\019\134\039\115\188\084\000\000\128\147\000\018\060\098\087\017\068\011\000\000\000\132\005\208\034\104\011\102\028\098\207\174\073\150\079\051\083\227\099\000\072\236\153\038\100\018\000\000\064\081\000\099\150\172\033\148\075\243\140\237\169\035\022\051\154\240\001\000\000\042\137\192\047\157\013\138\077\182\164\203\099\087\095\067\206\104\069\042\109\006\153\004\000\128\052\025\199\090\176\067\233\042\003\038\041\083\204\250\117\105\254\133\019\235\141\050\002\000\192\096\168\078\011\053\189\131\147\146\119\180\018\230\091\196\052\143\025\067\246\047\198\254\127\198\238\158\075\206\136\082\150\056\004\020\000\032\123\001\140\071\012\124\138\160\246\049\180\125\069\046\251\151\118\255\063\201\227\088\137\169\245\241\153\004\026\000\000\130\011\160\093\044\210\151\028\121\073\243\034\151\214\245\146\119\255\074\023\161\004\000\000\000\059\198\235\229\163\180\146\157\178\044\085\011\126\146\200\116\233\047\024\066\128\124\200\159\175\236\095\218\019\013\011\094\251\008\007\128\116\191\054\072\053\000\000\002\168\024\140\180\037\048\006\185\211\147\191\020\235\199\174\249\055\116\255\063\250\182\001\000\192\208\232\208\007\208\062\056\014\125\089\042\183\243\015\145\253\203\160\206\051\149\057\036\021\000\000\060\011\032\018\024\179\252\117\223\099\237\124\092\255\215\050\108\070\087\122\000\008\018\007\000\000\177\009\096\093\150\235\092\016\009\140\081\254\226\201\254\197\222\252\027\123\191\183\184\071\000\035\175\000\000\233\115\224\122\245\081\001\188\180\185\113\070\181\195\222\080\036\208\231\121\118\149\191\052\179\127\017\139\013\003\064\000\000\032\065\182\055\207\181\174\119\233\168\000\190\118\254\236\199\085\251\003\030\006\169\108\069\066\228\220\082\173\155\218\242\108\141\232\062\201\082\001\000\000\156\206\133\179\183\182\174\247\218\081\001\124\230\166\235\063\053\242\037\041\185\073\160\204\249\232\052\253\134\206\254\073\075\153\175\230\223\152\250\255\033\182\000\000\032\193\205\055\220\219\186\222\051\071\005\240\071\023\206\221\092\093\127\225\019\234\131\066\142\074\069\234\034\040\119\014\241\202\159\134\092\133\217\167\144\088\169\052\255\178\002\008\000\000\232\114\211\117\159\026\093\119\238\182\086\000\127\116\084\000\127\208\254\231\158\219\255\209\070\063\105\025\166\008\202\138\095\220\131\062\180\178\127\226\153\193\001\103\201\060\044\049\200\147\019\000\032\113\030\184\227\139\027\071\157\111\095\000\191\254\173\091\159\109\062\158\120\224\174\127\178\105\039\049\114\082\021\171\012\202\151\207\170\137\209\116\255\183\062\154\126\107\223\215\032\218\230\223\052\004\138\001\032\000\000\067\229\211\119\255\238\086\235\122\007\206\247\161\121\000\191\243\177\027\238\028\221\119\231\231\055\250\239\086\188\159\087\020\050\168\087\142\248\229\079\083\122\098\024\252\033\221\252\107\047\121\171\155\127\201\190\001\000\128\043\015\221\245\248\230\205\055\222\215\174\254\246\157\195\191\251\181\000\054\070\248\167\205\199\211\159\253\244\191\218\182\107\102\148\105\018\094\037\097\234\077\093\234\199\178\171\035\121\249\235\086\023\107\196\197\183\140\039\153\253\003\000\000\008\205\099\143\254\225\078\235\120\007\174\247\097\001\060\224\027\109\022\240\031\127\230\095\239\216\247\053\243\043\105\054\178\038\177\015\095\245\162\035\127\186\077\191\177\103\255\114\130\254\127\000\031\165\093\135\190\170\170\098\084\141\246\063\125\175\075\015\016\019\095\252\173\175\157\057\200\254\125\227\232\223\127\072\000\027\051\252\094\243\241\237\207\126\250\095\110\223\127\231\099\155\110\018\232\055\112\156\038\117\254\069\079\174\046\066\200\095\140\194\096\132\047\154\207\230\223\120\166\127\161\255\031\012\071\252\218\109\099\188\081\110\239\108\151\237\231\225\223\033\130\048\052\218\166\223\207\063\250\007\109\246\239\219\007\142\247\193\247\229\164\031\248\230\215\222\248\097\109\234\199\254\251\255\250\015\087\126\254\203\039\231\101\225\250\173\025\226\151\206\113\210\236\064\242\023\099\246\111\149\000\158\190\207\254\194\182\178\124\042\002\232\222\255\079\123\005\016\050\128\144\138\248\093\219\174\137\094\085\086\229\246\246\118\177\211\008\224\222\222\196\076\038\147\230\219\214\252\170\235\230\059\083\103\189\040\001\192\033\247\124\242\115\027\095\254\157\063\190\080\149\163\118\224\199\023\142\255\255\211\230\253\251\114\243\005\122\250\095\252\211\127\127\238\048\019\232\054\253\136\255\140\096\088\241\115\202\250\024\228\207\085\254\252\009\141\207\169\110\236\229\015\032\099\249\043\202\131\204\223\168\024\143\198\229\198\120\179\220\220\216\042\206\158\057\091\094\127\221\013\101\251\217\254\185\253\251\246\255\183\255\110\095\022\011\178\129\144\047\109\230\239\064\254\158\110\157\238\228\239\206\041\124\243\107\111\124\162\249\248\110\179\061\246\227\159\252\215\201\255\121\242\063\239\029\124\217\074\137\175\108\158\226\231\044\019\166\223\191\247\041\127\107\068\109\093\191\066\178\127\199\203\072\246\015\064\066\000\203\182\175\095\179\141\055\202\141\209\070\049\222\216\216\111\254\189\241\198\027\203\155\110\186\177\186\120\241\157\250\157\119\222\049\243\197\220\044\230\243\098\190\156\023\203\230\247\203\131\108\032\064\110\180\125\254\014\154\125\159\104\229\239\235\223\186\245\151\086\038\214\136\224\159\052\031\095\253\213\187\063\091\254\248\039\255\101\242\252\207\158\152\201\072\096\046\034\040\052\015\098\064\249\235\038\019\041\101\255\106\217\050\034\128\000\145\202\095\217\054\247\054\242\183\159\249\043\054\055\182\202\173\205\237\162\217\202\091\111\189\165\186\237\019\183\084\175\255\242\205\250\141\055\222\172\167\179\137\105\182\098\054\159\054\050\056\107\036\112\209\054\010\147\073\135\108\104\179\126\237\104\223\131\001\031\109\159\191\063\114\054\176\070\002\127\175\184\054\122\228\145\086\004\159\123\229\047\102\047\189\246\087\243\247\046\189\046\248\250\148\146\012\026\193\061\245\127\250\164\036\127\026\002\104\189\063\027\089\083\027\252\225\038\128\253\130\022\002\008\185\010\096\035\127\163\209\126\198\175\109\230\221\222\058\083\238\236\156\045\207\108\159\045\239\184\227\246\234\174\187\239\024\189\242\242\171\203\087\095\125\173\222\157\092\053\123\123\087\205\100\186\107\026\009\044\218\140\224\114\185\036\011\008\073\211\046\239\214\174\240\209\078\242\124\032\126\109\147\239\055\142\015\248\112\182\174\070\004\127\191\249\248\074\179\061\214\254\249\210\149\183\234\139\239\253\124\121\249\234\219\245\108\190\107\228\190\072\049\202\160\137\100\111\126\039\165\118\095\122\206\008\073\076\199\125\090\157\167\245\040\109\173\058\023\188\188\190\207\013\192\151\252\093\235\251\055\026\181\035\126\199\197\230\230\102\177\181\181\089\182\003\063\206\157\059\083\060\252\155\183\143\238\251\141\091\202\023\254\238\077\243\204\223\190\182\188\114\101\183\104\007\132\076\167\051\051\155\205\026\001\092\020\203\037\003\066\032\189\151\158\237\205\115\229\133\179\183\086\055\223\112\239\225\218\190\045\109\115\239\119\142\206\243\167\098\090\141\008\062\216\124\060\222\108\159\107\182\135\155\237\246\102\187\080\156\062\168\004\000\000\064\148\170\137\056\227\141\178\217\170\098\115\171\044\182\118\154\224\216\108\031\187\109\092\220\253\208\102\113\199\253\027\197\171\207\207\139\151\127\058\043\126\245\250\162\152\236\213\197\180\217\102\083\083\044\230\117\179\153\162\038\001\008\105\209\222\177\151\154\237\181\102\123\166\217\126\212\108\063\056\092\222\173\151\076\082\151\000\000\144\026\079\125\223\020\183\220\083\108\148\101\113\166\048\197\121\099\138\027\154\237\166\230\247\183\108\158\041\030\221\185\080\252\179\237\179\197\103\039\087\139\031\239\093\042\254\231\108\183\120\170\137\120\111\054\255\254\098\179\189\219\252\254\114\243\239\119\223\124\169\152\063\250\037\066\033\012\143\255\015\021\120\155\135\068\095\089\011\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: cyber_stat.png (ảnh, không phải mã chương trình)
assets["cyber_stat"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\180\000\000\000\084\008\006\000\000\000\043\137\029\176\000\000\003\030\073\068\065\084\120\218\237\218\063\079\026\097\028\192\241\187\227\206\195\063\023\019\068\226\064\141\218\129\056\057\116\048\172\141\019\139\187\175\129\129\161\019\047\128\201\193\129\215\224\238\194\100\186\018\135\014\157\026\135\106\099\029\026\068\018\131\182\032\199\209\231\151\222\145\147\148\216\116\032\247\144\239\039\121\130\162\211\147\111\158\252\120\014\195\000\230\136\249\218\063\028\236\151\119\212\075\073\173\162\090\005\181\178\106\089\108\029\102\032\080\171\173\214\165\090\077\181\026\231\023\245\171\255\010\058\012\185\050\012\006\135\015\221\150\223\125\234\012\123\253\199\192\247\159\071\035\099\196\086\099\006\167\173\105\216\246\130\153\118\087\044\111\057\147\090\245\114\118\202\114\206\212\159\078\166\133\109\078\137\249\072\189\212\090\247\215\254\093\231\102\064\192\072\074\224\235\153\077\039\183\182\109\171\095\171\042\234\211\087\131\086\049\151\251\131\159\031\110\127\124\233\255\234\117\003\182\017\073\179\152\246\172\252\198\174\235\058\075\199\042\234\250\212\160\229\100\086\049\215\190\221\126\238\013\252\062\199\050\018\203\177\093\115\043\191\151\086\081\191\056\169\205\137\153\249\227\215\239\159\056\153\161\205\073\253\246\205\059\087\253\248\062\154\169\227\183\021\021\153\153\137\025\186\144\086\165\089\105\055\122\207\138\078\103\185\205\144\015\128\108\019\116\034\205\074\187\225\132\049\062\161\075\114\053\199\109\006\116\035\205\074\187\198\159\103\037\227\160\139\114\207\204\246\064\071\097\187\197\120\208\005\121\104\194\214\064\071\097\187\133\120\208\089\121\002\200\214\064\071\097\187\217\120\208\022\243\051\116\158\163\163\150\249\146\017\230\010\065\131\160\001\130\006\008\026\032\104\016\052\064\208\000\065\003\004\013\016\052\008\026\032\104\128\160\001\130\006\008\026\004\013\016\052\064\208\000\065\003\004\013\130\006\008\026\032\104\128\160\001\130\006\065\003\004\013\016\052\064\208\000\065\131\160\001\130\006\008\026\032\104\128\160\065\208\000\065\003\004\013\016\052\008\026\032\104\128\160\001\130\006\008\026\004\013\016\052\064\208\000\065\003\004\013\130\006\008\026\032\104\128\160\001\130\006\065\003\004\013\036\037\232\192\052\076\118\003\090\010\219\013\226\065\183\109\123\129\162\161\165\176\221\118\060\232\203\180\187\194\248\001\045\133\237\094\198\131\110\122\203\153\020\091\003\029\133\237\054\227\065\055\086\189\156\205\028\013\029\231\103\105\087\026\030\007\125\126\081\191\074\089\206\217\122\102\211\097\139\160\019\105\086\218\149\134\227\039\180\056\201\173\109\219\139\105\143\089\026\090\144\086\165\089\105\055\122\111\028\111\088\120\053\191\177\235\058\182\203\236\129\068\147\070\165\085\105\054\058\157\039\079\104\137\250\212\117\150\142\183\242\123\105\078\106\036\249\100\150\070\165\085\105\246\229\076\253\023\007\251\229\035\245\082\107\221\095\251\119\157\155\193\200\024\177\139\072\196\007\064\153\153\195\049\163\058\025\243\212\160\195\168\119\212\075\101\024\012\014\031\186\045\191\251\212\025\246\250\143\129\239\063\143\008\028\179\010\088\030\154\200\061\179\092\205\201\109\134\124\000\148\153\057\062\102\252\083\208\019\097\151\212\042\170\085\080\043\107\240\029\016\204\134\060\206\150\039\128\242\208\068\238\153\027\211\066\006\230\210\111\090\212\255\080\154\065\027\034\000\000\000\000\073\069\078\068\174\066\096\130"
-- PNG asset: logo.png (ảnh, không phải mã chương trình)
assets["logo"]="\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\192\000\000\000\192\008\006\000\000\000\082\220\108\007\000\000\128\000\073\068\065\084\120\218\236\189\119\128\101\089\085\239\255\089\123\159\115\110\172\220\085\093\093\093\157\227\116\247\244\244\228\060\003\204\016\135\060\136\136\130\034\130\132\135\008\188\231\211\031\234\051\060\125\038\048\139\162\224\083\017\065\065\016\144\060\048\051\076\238\073\061\161\123\066\231\080\029\042\167\027\207\217\235\247\199\062\231\222\091\221\003\162\079\005\149\051\161\170\110\056\097\239\021\191\043\193\247\142\239\029\223\059\190\119\124\239\248\222\241\189\227\123\199\127\185\067\190\211\055\240\159\233\056\249\176\001\193\138\144\019\145\046\133\001\069\135\005\086\136\145\081\085\086\226\116\016\101\016\161\011\213\000\007\098\164\134\104\069\029\051\008\167\080\078\041\156\000\057\142\200\105\085\153\082\097\078\160\234\156\198\149\090\196\230\043\171\223\233\199\253\079\113\124\143\001\254\005\199\216\035\022\099\212\026\161\199\088\214\162\092\166\078\095\136\114\001\066\175\024\242\034\018\032\024\085\021\016\068\080\085\255\125\117\218\058\151\000\170\128\034\146\238\134\170\127\067\065\005\156\034\137\160\085\081\230\084\024\067\229\008\202\125\170\114\187\042\007\157\147\217\166\147\120\245\197\205\239\244\210\252\135\059\190\199\000\223\198\113\122\159\005\165\036\232\038\224\038\017\253\065\017\150\003\093\002\129\024\004\069\001\021\035\072\074\188\217\191\041\053\171\024\021\004\212\129\115\096\012\136\128\075\252\107\198\166\023\108\051\000\070\044\170\142\196\057\004\068\004\065\017\117\162\234\164\161\232\156\170\140\057\199\062\224\033\117\124\081\019\158\110\054\168\174\185\202\125\167\151\238\187\254\248\030\003\060\195\113\252\033\075\020\017\024\171\235\196\242\106\017\126\088\157\172\004\087\016\016\049\168\008\078\157\039\092\049\032\070\032\251\087\132\140\248\069\064\213\075\127\049\094\242\171\067\080\129\148\001\252\121\020\193\159\011\064\020\141\109\137\135\226\043\201\081\103\179\121\144\208\045\248\247\093\202\097\010\170\042\234\016\151\032\128\083\149\005\148\099\032\015\057\228\014\148\047\197\077\142\142\094\154\124\143\027\158\225\248\030\003\164\199\145\007\003\002\171\249\032\208\139\173\213\159\055\134\157\034\044\019\033\016\065\021\113\136\039\096\017\001\073\165\187\103\000\021\227\013\024\005\241\196\169\088\235\057\066\029\128\170\182\204\156\108\217\197\155\067\217\233\028\096\020\017\255\193\135\185\134\119\076\253\132\058\041\240\246\238\127\224\165\193\231\164\148\156\004\197\091\086\138\168\170\058\133\244\111\207\105\078\012\130\160\018\171\227\084\162\178\091\149\175\198\009\183\053\099\121\098\221\101\113\242\157\094\239\239\150\227\191\052\003\236\191\055\164\084\082\107\173\110\023\244\151\064\175\052\134\101\214\168\136\017\069\080\028\094\082\027\065\068\165\045\205\193\100\070\187\180\036\061\170\136\122\154\198\088\207\044\170\224\082\187\095\240\159\149\212\041\080\245\146\063\053\160\080\081\140\129\089\134\248\185\250\255\224\067\149\087\162\113\158\161\220\052\111\043\126\129\215\135\127\206\080\243\009\028\014\069\016\231\127\130\055\194\212\165\231\162\237\091\056\197\056\071\236\148\083\170\114\023\106\254\062\078\184\117\190\038\167\207\187\234\191\182\223\240\095\146\001\142\060\020\144\207\233\050\027\232\091\005\094\035\176\017\209\200\024\156\120\026\004\035\164\182\061\136\032\070\017\163\168\138\170\243\175\154\148\049\188\115\171\158\009\018\175\039\196\100\154\194\095\179\101\046\165\204\130\104\139\088\061\083\104\203\172\017\019\240\069\253\062\222\090\125\023\167\154\043\089\025\027\162\124\200\164\204\242\124\251\053\222\025\253\025\231\243\032\162\013\140\243\210\095\000\117\041\083\165\151\004\127\110\231\080\117\136\243\204\105\112\084\156\202\094\167\124\062\073\248\251\202\162\060\190\233\154\036\254\078\239\203\119\226\248\047\197\000\199\030\177\038\023\113\161\177\250\115\070\244\026\035\244\167\038\137\019\001\049\158\102\053\133\097\188\061\238\137\011\163\136\073\201\213\121\037\032\038\035\060\197\037\032\214\059\182\173\117\149\246\242\042\169\054\073\079\041\158\080\021\039\094\101\100\012\131\202\041\217\200\079\212\126\129\207\232\013\012\053\044\239\254\228\231\216\112\226\040\127\243\125\175\224\243\043\202\092\028\062\196\207\228\254\154\171\185\133\136\025\156\019\140\003\146\212\161\182\138\004\162\146\249\009\169\193\163\217\223\254\126\141\170\168\115\140\169\242\021\231\228\175\026\013\189\103\205\229\250\095\010\095\253\047\193\000\039\247\004\065\016\186\023\072\192\079\025\203\037\198\144\023\201\172\230\054\209\122\233\155\162\056\154\250\178\094\098\183\204\158\014\019\094\069\060\119\104\162\184\004\053\022\017\003\169\253\221\146\248\217\231\065\081\151\169\004\239\076\103\082\031\085\140\017\154\166\139\015\199\111\150\159\169\254\024\149\096\144\055\239\061\192\059\223\249\030\122\246\063\205\145\203\174\228\115\239\120\043\127\121\229\054\034\057\204\091\236\103\120\109\244\055\012\036\071\082\194\022\127\126\207\172\104\122\015\234\080\018\255\064\098\188\011\225\018\112\049\168\083\081\016\151\048\237\018\185\045\081\249\011\151\200\087\086\093\154\084\190\211\251\246\239\113\252\167\102\128\099\123\130\048\010\244\053\097\168\063\110\172\094\036\150\188\136\056\004\077\133\055\168\074\042\253\073\253\215\022\012\153\074\120\077\141\154\150\179\010\029\074\032\240\156\147\186\196\034\030\168\004\245\210\024\050\148\200\107\128\076\010\227\016\239\035\164\126\176\042\006\216\099\159\195\143\085\126\078\030\078\182\115\097\035\230\055\127\249\183\217\245\215\127\067\128\144\016\051\183\118\061\119\191\243\109\252\206\243\175\097\095\184\192\171\115\183\240\174\232\175\216\164\015\162\052\081\053\222\180\114\109\027\200\057\109\221\183\102\143\237\080\215\212\052\230\160\222\116\115\098\028\050\231\018\249\106\051\230\255\054\099\119\203\186\203\245\063\053\035\252\167\100\128\195\015\150\076\161\208\120\137\053\201\059\173\213\043\141\033\039\022\103\076\203\063\244\014\172\199\212\061\176\110\240\212\152\045\140\100\193\043\205\172\032\021\143\112\010\130\170\243\254\107\134\221\103\166\147\071\122\082\073\155\017\123\250\149\214\201\091\151\200\220\095\239\189\086\101\025\191\028\255\172\188\063\121\053\229\056\207\207\126\233\118\094\251\211\063\075\239\244\044\096\083\159\060\166\210\213\205\190\087\221\204\239\191\233\007\249\242\104\153\203\228\097\126\054\252\075\046\051\255\168\134\042\052\193\036\042\014\143\152\162\109\120\085\051\038\076\253\015\231\255\214\212\184\083\231\068\092\130\073\156\206\037\009\255\024\039\252\097\035\150\251\054\092\238\254\083\250\008\246\255\253\020\223\061\199\061\119\175\230\023\222\221\188\172\088\104\188\047\010\221\255\176\086\183\024\139\049\006\053\070\192\010\038\149\246\146\153\249\086\048\070\090\097\088\241\209\087\207\000\070\069\076\199\203\042\222\089\245\014\178\247\025\076\202\055\146\170\136\036\181\146\140\104\026\031\104\105\132\236\076\098\192\024\241\231\246\026\072\068\172\220\206\139\229\215\146\031\097\198\014\242\226\051\211\252\216\251\255\136\193\125\143\017\016\097\179\251\019\075\084\119\044\123\244\049\118\029\060\070\207\234\141\124\113\217\249\124\069\207\035\071\200\150\240\056\121\153\197\101\128\171\120\211\042\139\162\225\025\187\211\052\075\215\193\191\102\172\136\008\078\044\057\129\157\214\240\226\040\144\145\119\254\152\028\252\237\015\234\228\119\122\143\255\181\143\255\052\012\048\245\228\138\193\222\242\248\255\202\069\205\223\008\067\189\084\044\161\181\162\198\130\216\212\154\049\029\012\224\141\021\031\192\002\239\132\034\169\228\207\028\095\050\094\104\193\153\041\225\123\058\146\204\054\002\080\017\075\006\159\146\105\129\150\210\072\079\236\063\147\074\127\105\195\162\147\102\003\191\214\252\113\238\052\023\050\162\134\247\124\250\139\236\252\200\199\040\196\032\105\196\204\096\048\098\049\034\088\133\174\067\135\216\114\207\189\108\044\015\112\223\250\139\248\007\182\203\066\220\207\214\232\012\061\076\136\138\034\065\219\031\023\004\154\233\053\173\164\193\059\209\022\255\139\103\074\049\254\206\012\168\017\074\034\092\110\013\055\190\231\045\018\191\243\199\204\083\191\253\065\109\124\167\247\251\095\235\248\015\207\000\091\062\247\037\059\248\174\183\191\166\090\094\246\071\235\115\167\094\209\027\076\151\002\019\171\024\008\076\070\120\032\214\227\148\169\180\023\099\192\004\166\133\212\100\209\092\047\157\001\211\066\017\091\239\025\035\233\103\036\139\001\072\134\253\123\130\023\079\220\054\229\144\212\118\202\204\171\148\005\064\208\150\064\087\037\150\018\127\239\126\136\063\210\155\169\107\023\175\061\120\148\087\253\234\239\208\119\226\004\086\002\050\053\004\025\165\122\251\197\138\033\063\051\203\234\123\239\231\130\134\227\244\230\011\248\219\104\187\028\048\231\201\154\096\145\097\123\012\043\077\090\194\062\099\108\049\096\051\102\247\231\213\056\213\012\134\118\068\207\008\198\160\034\138\181\012\137\112\131\049\108\255\201\055\219\163\111\249\001\059\246\251\255\215\233\183\177\069\223\213\199\127\104\006\184\253\013\111\223\113\244\202\107\127\245\190\190\145\159\186\083\055\173\125\076\119\104\041\044\179\050\154\164\040\011\136\120\047\084\004\201\136\051\205\191\201\126\182\003\083\105\030\143\049\153\189\236\077\030\072\165\165\224\077\162\022\017\101\040\081\234\086\154\148\001\178\247\193\135\166\140\072\102\034\153\078\088\021\111\158\008\142\195\114\145\252\082\242\019\060\041\235\057\191\017\243\174\015\126\132\013\159\251\034\161\024\012\214\075\254\212\072\111\025\106\041\123\025\009\200\213\107\012\063\188\135\139\246\159\032\216\186\141\207\013\237\228\235\186\141\229\065\196\038\123\140\208\204\123\059\045\181\125\050\115\135\150\054\164\109\006\153\084\017\102\113\014\050\109\041\078\068\002\129\109\086\244\249\065\168\249\255\246\163\230\137\223\253\179\255\216\078\242\127\072\006\120\050\090\101\223\069\247\171\075\007\199\254\112\243\124\253\185\133\209\209\232\216\192\176\123\200\174\146\219\146\139\228\168\219\036\067\065\192\144\153\032\052\139\146\069\106\091\142\111\075\240\167\078\111\038\096\219\175\183\128\075\080\140\165\101\214\248\047\121\163\094\050\019\201\164\012\214\226\040\210\136\150\180\096\209\086\208\088\192\219\097\168\128\052\076\191\124\056\121\051\031\145\027\009\036\226\173\119\237\225\134\223\250\093\186\230\023\049\098\211\239\248\144\174\166\193\054\147\254\147\177\131\017\033\112\142\222\067\079\177\245\190\007\088\057\060\202\061\027\047\224\139\108\194\186\001\214\051\070\201\140\251\011\102\065\189\244\249\090\004\239\053\156\055\225\210\188\165\020\025\075\031\214\063\158\177\168\136\118\139\112\125\016\114\241\187\126\220\028\248\129\155\228\248\159\254\205\127\076\101\240\031\142\001\014\134\235\070\075\137\252\082\094\205\123\011\181\120\229\208\099\251\220\206\187\119\115\081\165\041\118\197\040\079\119\015\113\175\091\203\237\201\069\050\205\042\025\009\027\012\152\009\068\234\104\007\225\103\088\063\100\038\142\102\086\185\116\218\240\098\179\087\051\009\156\202\115\211\178\155\059\099\007\234\009\071\090\210\117\073\224\192\007\194\084\050\203\072\044\015\240\060\126\049\126\051\103\194\229\242\236\217\010\111\125\223\007\088\113\223\189\026\016\138\017\139\065\240\120\014\024\140\010\054\227\054\178\051\103\255\025\012\197\201\113\054\063\240\024\059\092\129\039\054\238\226\019\185\237\028\108\172\101\067\052\207\114\051\134\165\073\043\213\180\035\078\209\074\235\080\015\016\180\172\174\244\077\049\168\177\034\098\083\211\072\016\107\217\032\194\141\165\050\213\183\255\168\221\247\187\127\170\255\225\242\042\254\195\048\192\125\249\081\126\081\251\175\207\057\249\131\064\237\205\022\147\183\098\053\068\164\048\053\205\202\251\118\203\165\015\239\097\075\088\102\114\116\021\251\202\203\185\051\222\196\238\248\066\048\125\172\010\103\040\155\089\132\152\022\157\167\073\103\153\147\219\070\127\090\214\130\180\131\095\146\057\202\217\159\138\164\196\158\034\069\210\105\083\181\176\150\204\025\144\022\008\003\222\121\152\051\107\248\205\228\191\241\229\228\018\250\177\188\231\243\183\115\225\007\254\148\098\221\097\061\241\075\086\040\032\153\157\034\022\175\066\156\055\191\090\140\224\085\155\145\128\252\220\012\203\239\185\135\011\198\038\169\108\187\128\191\047\111\229\126\183\131\209\064\088\037\039\008\088\036\209\014\064\032\141\066\043\032\078\209\036\003\007\050\191\166\173\046\083\179\072\068\082\255\000\122\068\120\078\016\200\202\159\124\147\060\252\254\063\209\185\239\052\173\252\115\142\255\016\012\112\036\092\155\095\150\132\111\137\212\252\182\085\217\017\098\212\203\070\191\023\070\140\132\014\186\078\158\100\221\029\119\113\241\083\135\025\029\088\198\196\208\048\123\194\097\190\030\239\224\009\221\069\142\094\086\152\009\034\153\247\073\059\098\090\014\106\043\041\199\072\139\216\083\020\168\131\150\253\095\169\184\037\139\014\180\094\109\027\247\158\066\052\005\085\179\207\166\118\135\015\074\005\124\069\095\205\251\244\135\088\160\091\190\255\212\004\175\251\149\223\098\224\233\131\132\018\210\225\055\123\117\147\230\074\072\042\186\021\039\138\067\084\058\046\173\089\096\131\032\142\233\123\226\073\206\123\104\031\067\155\054\113\231\232\054\190\036\023\082\119\131\172\179\039\232\210\009\140\073\090\202\032\211\008\168\166\008\081\139\143\069\004\081\215\161\025\090\064\089\234\060\067\096\172\094\100\068\118\253\247\183\200\099\191\245\199\122\242\059\077\051\223\238\241\093\207\000\199\236\250\145\162\179\191\018\034\255\195\168\244\025\172\243\110\097\075\168\098\000\043\130\017\067\212\104\208\191\255\105\118\220\122\039\087\157\156\096\104\197\048\071\150\143\112\087\176\138\091\154\231\115\076\119\048\104\035\134\236\056\145\169\248\204\055\237\176\205\141\128\081\015\243\008\024\107\016\155\075\077\002\007\041\062\216\034\118\133\140\062\051\107\189\101\159\064\167\141\162\045\030\018\101\082\054\200\175\039\239\148\123\237\054\217\160\134\255\249\209\207\176\233\163\127\071\046\241\182\149\105\123\169\025\053\102\006\027\158\208\059\066\206\210\102\001\255\138\015\075\132\106\233\025\059\201\182\251\031\225\060\039\028\220\188\147\143\178\133\167\027\107\217\018\085\025\182\039\081\173\131\075\153\200\043\023\105\001\001\210\126\024\049\136\181\025\175\045\249\145\194\203\130\008\235\197\202\179\223\253\086\051\253\230\031\210\039\126\255\067\124\215\215\032\124\087\051\192\073\187\238\146\156\202\031\134\042\055\027\033\016\140\166\166\183\024\161\229\026\122\038\104\163\051\022\161\080\089\096\240\145\061\108\191\253\110\046\158\111\080\024\030\230\096\239\114\238\144\117\220\174\187\088\212\117\172\176\117\186\101\010\067\181\211\057\077\233\213\082\117\171\120\248\216\053\250\181\125\215\049\054\183\157\158\114\094\010\209\004\066\066\022\250\242\154\162\005\234\171\184\204\201\128\014\070\209\236\255\030\196\044\202\039\147\215\243\001\110\166\105\138\188\237\233\163\188\240\151\127\067\186\198\206\072\032\182\035\135\046\213\032\162\146\145\182\055\158\098\105\074\067\018\018\044\025\076\154\074\127\092\203\010\243\177\063\067\126\234\052\163\247\236\230\194\019\147\052\214\109\225\031\007\047\096\055\023\179\076\044\163\114\068\035\089\068\002\145\044\080\136\128\107\042\056\031\024\107\131\003\180\031\040\149\005\054\020\196\166\250\192\160\070\100\153\136\222\016\136\004\239\124\147\125\240\187\061\102\240\093\201\000\143\005\107\229\127\201\192\075\115\042\127\016\169\189\076\020\085\077\008\196\138\017\139\195\209\210\195\075\132\173\207\109\240\116\103\017\160\048\059\195\200\125\247\114\213\221\015\115\081\035\071\188\122\037\123\123\087\242\213\100\019\119\212\206\039\054\043\089\029\046\210\101\038\084\105\130\120\031\117\170\185\131\095\250\220\015\235\207\253\197\171\249\216\215\175\231\031\238\185\152\251\143\172\150\205\235\171\172\044\031\005\241\177\134\165\033\085\127\023\169\086\240\132\155\217\232\170\169\211\041\028\050\215\202\207\199\063\201\083\172\226\210\070\204\187\255\248\035\186\242\115\095\036\036\104\193\070\157\167\107\219\100\002\026\075\179\187\073\242\214\085\226\046\042\162\123\103\009\026\109\060\211\235\005\239\148\036\218\072\215\041\032\106\038\244\236\219\199\101\143\031\100\229\232\122\110\089\121\030\159\088\220\068\051\024\097\071\110\134\146\156\022\213\052\219\065\218\078\140\177\180\132\130\170\162\013\015\030\164\144\105\010\000\180\098\028\162\168\026\033\111\045\087\091\203\234\119\189\217\060\240\190\063\254\238\245\011\190\235\024\096\204\174\139\074\216\183\230\212\252\086\160\102\141\168\186\100\004\220\174\110\225\076\141\032\054\128\195\034\088\009\051\144\037\173\039\076\043\064\064\192\191\023\096\201\057\067\233\204\056\043\239\252\006\087\236\121\132\157\133\050\019\131\043\121\040\055\194\173\178\139\189\241\069\132\068\140\152\073\138\102\129\166\233\151\015\222\241\035\252\198\199\094\042\051\115\091\196\201\050\169\215\186\229\192\209\018\211\244\243\220\157\079\082\176\167\082\020\169\195\019\205\238\037\203\008\133\022\170\066\026\088\104\152\033\254\032\121\187\124\076\175\163\040\057\222\117\231\003\092\245\107\191\077\105\174\130\233\240\056\091\071\086\092\208\226\036\135\011\028\238\130\097\145\181\195\232\189\199\009\043\062\210\007\001\222\083\119\036\054\038\190\040\064\235\117\130\074\160\136\033\080\164\052\118\130\173\119\223\203\058\023\240\248\230\157\124\169\188\075\198\220\122\089\197\044\067\238\056\198\122\148\200\024\084\050\226\207\050\232\004\072\082\118\140\218\233\226\056\197\053\193\088\109\185\075\169\085\116\129\129\237\239\122\147\121\240\125\127\162\227\223\105\218\122\166\227\187\138\001\078\216\117\165\060\246\221\057\053\063\111\145\094\079\058\009\092\214\043\225\142\065\116\207\052\166\105\090\018\222\164\170\063\179\071\188\207\026\147\132\139\082\031\172\160\113\147\048\177\173\199\012\147\006\221\071\143\178\250\171\119\112\217\211\071\217\050\048\192\228\138\053\220\170\203\249\074\101\007\039\205\197\140\004\101\230\022\046\150\247\254\229\115\056\057\113\030\068\249\246\042\005\037\166\234\150\231\095\176\159\209\242\094\058\018\229\252\209\137\073\118\138\241\044\158\032\129\220\167\047\146\095\078\222\192\036\003\188\100\124\150\183\188\239\003\244\239\126\128\080\002\058\019\135\210\034\151\054\138\228\061\084\065\140\216\166\136\060\112\006\190\113\156\104\062\064\036\194\175\149\055\185\069\085\154\221\085\236\255\236\069\167\106\200\065\175\033\076\138\104\218\185\089\070\238\219\205\229\115\085\162\077\059\249\059\187\129\219\022\054\208\021\246\178\046\060\069\094\103\189\111\148\214\031\103\089\020\034\105\080\048\141\034\155\212\042\203\146\235\140\127\079\090\097\016\005\098\054\026\203\021\239\126\139\125\252\183\062\224\142\125\167\105\236\236\227\187\134\001\142\006\027\134\242\216\095\015\085\222\097\048\069\163\070\061\172\103\068\078\046\160\123\038\177\213\032\075\084\233\048\175\051\181\239\141\030\065\105\244\085\036\252\233\016\185\060\166\126\160\134\153\203\112\020\239\062\071\205\006\203\158\122\146\243\111\187\135\075\142\157\164\060\176\140\227\163\235\184\053\218\194\109\141\157\178\247\200\249\236\254\198\010\154\073\047\089\139\135\052\063\130\128\025\110\190\226\126\214\246\063\226\189\210\012\009\082\001\043\157\017\182\118\158\144\135\092\101\086\215\242\235\241\059\249\154\092\036\067\088\253\153\207\124\133\029\127\252\097\242\205\068\068\082\099\027\032\115\041\091\057\019\062\191\217\051\135\103\104\163\017\065\051\072\097\081\160\243\114\168\196\249\038\122\105\055\178\167\138\061\097\125\119\137\044\110\039\066\062\142\025\126\124\047\091\238\217\195\178\176\135\059\182\094\202\023\011\023\177\168\027\088\031\141\211\109\199\124\037\077\106\069\097\083\188\171\157\063\001\089\101\177\209\086\249\103\043\206\066\011\060\083\049\172\052\150\107\223\253\022\123\232\183\254\200\061\245\157\166\181\206\227\187\130\001\198\236\134\193\130\154\247\007\200\235\045\198\102\089\235\146\010\017\027\091\108\051\244\196\175\237\196\075\127\180\227\086\066\040\034\129\036\213\038\205\222\121\202\239\112\152\157\049\245\099\049\114\210\146\118\037\193\072\128\149\128\096\097\142\222\135\031\224\226\187\238\229\138\166\074\115\229\074\217\211\189\140\061\079\119\083\223\083\004\194\037\081\098\180\206\250\145\035\188\233\134\047\210\095\058\176\148\024\124\094\067\150\049\173\029\138\041\061\186\248\130\251\081\222\031\191\156\138\233\146\215\141\157\225\213\191\242\187\244\028\056\132\053\166\195\134\234\104\011\145\098\154\217\090\044\193\083\059\066\012\217\058\116\124\087\164\017\160\015\087\176\071\005\227\130\244\075\105\037\061\062\161\206\104\066\241\244\049\214\062\242\056\185\013\059\185\181\184\137\187\031\028\230\208\137\205\140\118\071\050\082\060\037\086\170\130\069\201\080\135\212\067\208\006\104\067\145\096\073\196\003\146\148\077\108\154\110\104\069\196\138\003\029\016\244\186\119\253\184\029\123\237\043\010\123\255\228\175\190\059\098\102\223\113\006\056\110\055\174\206\171\249\237\000\121\181\241\203\236\003\143\173\200\020\100\121\044\190\114\080\206\178\045\050\074\083\036\149\114\198\057\226\211\117\204\021\117\114\055\052\009\046\135\250\098\076\099\127\131\032\054\024\049\154\230\034\072\032\134\242\244\052\195\119\221\195\197\247\238\099\103\212\197\105\183\156\163\079\004\222\174\182\169\100\087\005\153\230\007\111\188\159\087\093\248\025\140\204\100\055\145\221\103\075\234\183\239\060\163\024\056\046\087\240\011\241\187\228\081\214\202\142\164\201\079\125\248\227\172\251\248\223\147\107\163\248\173\128\066\039\119\183\101\105\246\188\009\109\220\054\051\252\082\099\061\051\147\176\024\002\108\197\096\146\176\035\070\208\070\046\253\097\176\098\041\212\148\187\199\214\241\181\131\235\169\062\036\236\123\116\144\187\079\109\035\092\179\158\117\189\227\020\229\036\170\174\141\192\102\245\065\065\059\094\144\133\082\092\205\063\131\009\180\189\016\030\186\083\129\030\107\244\186\174\110\119\250\117\063\218\255\232\007\062\248\157\175\190\252\142\050\192\009\179\126\101\078\204\007\066\228\229\153\116\110\163\251\254\104\083\023\029\086\133\118\048\065\198\002\025\113\120\024\208\213\099\116\107\076\120\089\140\233\143\009\175\016\146\033\072\142\058\130\233\044\202\101\196\164\004\036\078\040\143\029\099\244\206\007\056\084\089\207\061\209\006\192\120\044\049\000\098\232\030\154\231\061\175\186\159\237\061\095\198\081\077\233\048\213\064\174\125\187\089\109\175\039\022\149\068\122\229\047\226\055\203\135\245\006\034\027\241\182\071\158\226\057\191\242\155\116\077\076\099\037\004\093\034\217\037\147\230\029\028\209\126\082\073\243\050\210\222\044\114\238\178\138\255\110\059\106\149\221\088\043\127\067\082\020\141\000\003\140\151\054\243\225\225\087\242\104\126\021\004\069\072\074\076\156\046\112\143\091\203\161\245\091\025\013\231\100\133\156\017\145\134\164\193\012\095\254\217\010\151\075\231\195\099\002\239\043\248\124\041\047\184\180\009\024\212\004\148\173\225\234\136\230\233\155\094\186\226\177\191\248\200\252\119\052\137\200\252\191\159\226\095\118\028\183\107\071\115\152\223\014\213\188\080\200\018\113\218\180\223\238\108\208\006\210\059\043\075\058\093\095\131\047\245\114\154\160\196\126\019\092\128\046\164\004\108\064\194\004\187\202\098\046\201\225\076\067\160\153\074\104\139\138\193\136\016\137\033\174\026\078\078\228\032\012\032\076\173\014\167\096\018\106\231\117\243\103\165\027\248\098\227\117\212\088\157\094\215\151\021\106\167\096\077\091\156\144\178\216\163\238\058\062\148\188\136\058\005\174\090\172\242\130\143\124\082\203\007\142\096\197\102\046\100\250\069\105\063\090\199\179\251\223\012\169\253\159\233\193\212\181\206\202\185\050\225\032\169\157\211\102\031\079\248\022\223\153\075\148\150\198\072\112\146\231\137\174\029\060\218\051\010\054\181\103\044\224\114\076\061\145\231\111\102\175\230\237\181\095\228\179\201\143\083\055\035\105\250\131\103\068\077\043\236\124\115\048\065\002\048\017\222\044\234\104\022\150\037\178\090\011\054\020\135\209\193\092\016\191\111\231\186\217\031\025\123\224\237\223\049\026\132\239\016\003\028\009\055\172\138\008\255\056\196\222\108\090\055\033\169\209\176\052\223\032\109\179\147\110\102\043\195\158\118\238\065\042\045\197\116\048\136\224\114\142\096\139\182\058\169\105\221\178\248\231\013\244\111\235\216\036\236\048\004\028\089\065\151\096\168\069\067\156\046\142\248\187\178\248\186\000\007\182\232\040\093\080\228\115\193\121\188\177\241\211\252\159\248\119\121\074\095\142\163\143\172\049\138\180\247\059\125\006\199\034\163\124\036\249\126\246\005\107\232\053\194\107\238\121\144\149\255\240\143\020\052\196\103\023\119\008\250\044\191\186\109\059\105\246\122\026\221\205\244\164\162\169\065\159\018\188\208\246\201\211\067\197\151\197\195\082\046\107\095\075\028\137\137\024\047\174\102\050\215\213\142\105\008\016\006\148\043\194\179\171\194\145\252\054\222\081\127\035\031\168\255\119\198\217\033\098\076\235\006\072\128\172\088\210\118\016\191\087\198\190\244\032\084\130\066\026\084\243\249\068\026\230\010\003\143\231\095\242\235\063\046\047\124\029\207\249\157\103\080\100\255\062\199\191\187\009\116\220\174\237\045\058\251\155\001\246\085\166\181\105\029\120\078\171\079\078\167\056\093\234\238\181\178\212\090\239\183\187\203\250\058\038\071\099\116\129\232\045\009\110\209\178\248\025\037\191\211\096\186\114\232\173\001\097\045\143\183\107\178\029\244\040\139\081\225\088\223\133\124\116\221\243\057\029\150\218\126\165\042\155\107\167\248\031\253\135\137\070\186\121\162\216\199\237\102\003\247\055\047\034\100\216\199\015\100\018\193\181\243\106\020\017\114\124\157\239\231\215\221\015\050\039\061\188\114\122\134\215\255\242\239\048\240\240\195\132\018\210\202\169\072\205\154\182\071\077\250\122\246\208\173\250\153\037\236\066\203\067\090\018\140\104\165\173\182\013\198\214\058\182\078\238\223\243\226\103\172\176\158\175\044\223\197\108\174\224\021\076\250\241\243\039\078\241\211\223\248\091\046\206\199\236\089\185\158\207\200\102\142\213\087\179\033\092\096\208\140\033\026\123\072\052\076\047\153\102\197\146\153\060\128\004\218\017\043\020\069\021\013\186\217\109\127\080\127\174\254\166\210\227\201\186\043\094\249\156\101\199\239\250\204\159\238\253\213\133\127\111\106\252\119\102\128\099\209\250\238\162\218\095\009\049\063\108\084\058\214\197\111\093\086\094\219\050\123\050\017\159\217\218\234\053\068\039\102\162\045\175\044\221\080\085\098\042\240\125\077\162\151\068\084\127\079\209\063\086\204\078\033\119\067\147\230\049\144\135\003\031\068\075\155\191\073\139\024\224\241\161\203\248\216\234\107\153\011\115\089\159\007\068\149\087\029\188\155\183\253\245\047\242\236\039\015\178\185\127\128\241\229\131\220\023\013\242\229\120\007\079\038\231\051\032\037\134\101\090\034\230\004\077\068\128\073\217\193\175\036\063\201\061\230\060\086\057\248\233\079\126\158\243\062\248\127\201\197\154\038\052\167\017\220\052\245\173\237\012\183\234\197\090\020\047\109\013\065\246\033\200\130\108\210\254\086\122\026\213\206\023\151\174\086\107\217\001\212\097\108\015\143\013\093\202\147\229\238\150\198\035\118\092\117\234\081\094\123\247\135\184\228\235\095\224\066\205\051\126\222\054\254\177\188\149\221\141\237\012\153\144\117\246\024\129\153\075\211\204\165\173\187\178\012\083\219\097\212\001\162\138\011\250\185\211\190\158\247\214\127\076\014\185\085\250\252\028\093\087\204\156\184\178\056\180\098\239\031\127\237\206\253\255\158\244\008\255\142\012\112\032\092\025\150\092\248\222\072\237\059\172\026\219\025\051\202\144\159\078\124\167\141\239\183\152\164\157\176\159\022\237\101\146\205\160\098\210\212\007\037\033\222\188\064\248\058\161\126\155\034\031\142\136\198\139\212\231\235\068\207\075\144\117\066\253\118\008\167\115\222\087\144\140\248\003\077\076\094\110\091\113\061\255\048\114\049\141\048\104\017\079\169\209\224\013\071\110\229\202\099\095\163\231\137\199\217\122\203\173\092\115\106\154\174\161\017\142\044\031\226\110\187\138\091\221\037\156\118\219\100\133\169\177\076\078\227\164\192\039\146\055\242\199\188\132\186\205\243\198\253\199\121\249\207\191\143\238\099\199\008\036\068\058\074\177\218\171\208\025\070\091\066\185\233\161\030\016\075\147\238\090\032\105\102\122\105\043\012\238\023\112\041\162\148\189\152\030\153\233\135\228\085\152\041\109\225\206\222\081\026\129\128\051\004\010\055\076\237\231\198\051\119\209\055\119\146\193\251\238\226\178\099\099\020\054\109\225\150\161\077\124\197\157\015\218\207\102\123\156\146\076\128\115\153\111\221\081\065\071\059\134\007\052\205\136\124\094\222\044\239\173\253\144\076\048\042\063\026\037\242\178\201\131\122\217\231\190\216\211\245\167\095\188\232\157\213\226\238\223\113\051\099\255\094\052\009\255\078\012\176\183\052\104\250\026\133\031\203\169\121\111\128\201\155\182\118\238\068\177\211\186\113\211\202\241\233\196\047\090\154\061\203\078\164\141\064\100\136\056\064\034\117\220\043\099\204\249\101\146\095\109\146\031\043\099\008\112\099\142\100\052\033\247\188\132\164\097\072\238\082\130\036\164\109\231\008\141\160\095\062\183\230\133\220\186\124\011\106\082\103\080\097\100\110\150\055\239\255\007\214\044\062\133\000\193\226\034\125\015\238\097\199\055\238\225\234\070\172\118\100\084\246\014\044\151\219\100\029\119\055\047\065\204\090\102\101\023\191\028\223\204\017\187\156\011\155\049\255\243\079\254\134\085\159\250\012\145\063\131\135\046\133\214\181\211\120\091\155\236\091\086\140\243\063\218\041\219\089\104\174\229\113\100\160\019\075\032\216\244\116\146\125\101\169\234\104\127\044\017\131\080\137\070\184\101\096\059\051\081\004\098\176\034\092\058\127\138\235\079\127\067\243\201\044\038\118\082\126\226\009\182\063\244\024\235\250\150\177\103\205\086\254\065\183\114\034\222\204\218\160\194\160\140\097\164\129\218\084\043\185\118\139\025\020\234\193\058\062\037\239\228\189\149\087\227\100\057\063\022\053\121\241\216\094\054\254\197\199\200\255\217\231\181\120\166\050\020\138\061\255\029\097\255\157\239\079\166\039\254\083\049\192\207\051\248\138\156\179\239\179\106\251\178\098\242\236\189\014\249\039\029\061\072\150\200\174\108\183\083\226\215\054\099\120\004\168\237\027\251\098\113\119\034\033\185\181\078\254\088\009\075\228\063\215\052\212\079\054\008\158\237\008\047\113\084\031\078\008\014\071\024\009\211\075\052\164\158\091\193\103\054\188\130\221\061\195\237\155\003\046\156\061\205\107\014\125\154\254\250\105\016\223\103\197\138\161\048\057\201\200\029\119\115\197\238\135\101\103\152\163\057\186\146\221\165\021\250\197\100\139\124\141\011\057\032\131\228\197\242\147\015\236\227\250\095\249\109\202\211\051\024\137\104\047\065\167\089\147\250\058\034\207\032\197\219\198\254\210\223\058\221\254\204\096\211\179\150\183\229\081\117\058\001\109\063\061\077\191\168\068\067\124\117\249\037\140\149\186\192\250\126\066\043\231\167\120\206\233\123\165\167\049\129\072\128\069\040\158\060\041\235\239\184\155\093\213\006\211\091\182\243\233\210\102\238\079\118\049\016\228\088\099\142\016\177\136\138\034\014\069\069\156\083\102\217\196\071\121\015\191\088\123\057\221\166\151\119\023\029\207\063\186\143\145\223\249\083\130\143\124\089\010\011\096\137\212\192\106\163\186\250\039\130\222\175\188\223\205\252\187\004\009\254\205\025\224\232\142\190\203\162\009\251\007\145\179\171\141\248\012\023\205\242\230\219\255\180\074\063\058\035\000\153\163\214\210\012\157\024\139\207\012\022\069\125\097\072\235\107\022\059\111\137\166\242\024\013\105\135\047\045\050\225\072\074\009\209\243\099\116\064\104\220\170\132\139\081\106\231\195\108\113\181\124\098\195\075\216\087\238\245\116\019\120\108\229\249\083\135\185\233\200\231\040\196\051\136\100\070\178\067\004\177\078\165\120\252\040\171\191\126\027\087\239\063\206\154\193\229\114\122\100\005\079\070\037\156\010\047\156\091\228\109\191\245\135\044\187\253\046\002\137\210\252\037\090\247\197\089\150\142\072\214\136\046\013\108\169\019\071\044\104\220\150\218\094\115\044\137\051\103\053\002\237\117\101\009\205\183\153\039\003\132\218\065\102\065\105\228\215\113\219\242\203\120\186\220\211\242\003\006\231\023\120\222\153\221\012\212\143\183\120\202\136\033\095\169\050\244\192\067\114\241\145\099\148\054\109\228\107\195\231\241\197\250\054\042\201\114\054\202\020\061\114\202\087\203\073\036\167\228\066\126\059\126\015\191\093\123\049\035\182\139\247\150\149\231\237\223\075\233\127\255\014\209\167\111\039\215\008\176\068\146\170\043\053\034\027\013\098\222\018\246\126\227\119\147\153\127\243\054\238\255\166\012\048\253\064\247\154\252\080\238\015\147\123\155\151\216\074\228\124\061\147\105\009\055\147\005\078\068\100\041\241\047\097\014\090\021\081\126\163\133\172\098\241\044\061\098\060\110\233\137\076\058\100\099\106\203\088\103\072\078\052\144\075\029\185\043\028\141\083\022\030\020\172\134\002\070\142\117\159\199\095\175\189\129\019\197\178\007\137\172\016\053\019\094\126\244\126\174\025\187\005\235\042\169\177\149\225\232\158\232\140\009\136\026\137\118\237\221\043\091\111\185\131\043\199\231\233\095\057\076\216\087\230\029\095\189\157\237\191\251\199\228\170\049\198\004\237\071\104\123\175\210\066\050\207\066\180\148\152\120\125\067\146\155\045\205\190\024\057\030\099\092\150\106\218\010\024\118\152\147\157\081\148\172\196\171\035\158\208\185\088\173\144\139\001\084\106\225\042\190\054\124\057\123\203\061\254\083\014\150\053\154\188\120\098\015\067\149\167\083\124\075\212\171\225\128\192\057\233\122\242\073\118\222\247\048\235\006\150\179\103\237\102\062\211\092\207\097\182\176\057\088\148\001\051\206\169\224\058\249\077\247\030\254\188\249\028\046\011\138\252\092\151\114\197\158\007\144\247\254\058\209\151\239\162\224\074\024\137\208\180\192\201\235\034\017\129\093\002\139\175\143\074\247\125\032\158\251\055\013\148\253\155\049\192\169\091\242\229\176\092\251\205\104\184\252\210\198\221\168\029\051\130\068\173\224\085\011\252\108\085\150\211\161\247\091\086\106\171\224\080\059\137\131\044\085\012\124\010\092\103\130\068\102\036\103\251\222\070\136\140\008\050\103\104\212\154\216\027\020\187\214\210\252\134\018\078\006\040\033\123\122\047\226\099\107\159\205\108\062\215\162\161\158\184\193\027\014\221\202\182\201\187\017\117\248\196\152\148\066\090\185\064\010\024\049\098\008\231\231\088\182\123\055\023\222\117\055\047\152\159\101\211\071\063\078\233\169\035\233\070\103\233\104\054\131\182\064\130\012\243\162\253\184\254\111\037\033\025\080\225\089\061\104\016\137\060\086\019\219\176\041\241\046\113\156\051\237\040\157\107\208\242\074\207\058\127\043\094\225\161\124\241\254\207\050\249\198\224\197\060\212\061\212\098\169\130\058\158\063\177\151\213\243\123\073\035\236\045\219\203\135\016\013\249\241\211\172\187\227\014\118\053\133\137\237\059\249\114\113\003\187\227\029\204\186\141\242\231\201\171\248\036\087\240\202\124\158\095\042\195\182\111\220\142\123\247\047\146\187\231\049\114\020\177\018\121\161\213\178\234\090\113\144\072\144\075\242\078\246\252\150\206\252\155\034\067\193\191\197\073\031\254\224\000\249\225\153\031\179\129\123\181\020\154\202\197\101\154\187\107\146\035\223\038\214\148\056\059\171\089\219\040\158\069\073\155\111\182\136\190\189\141\089\226\179\102\133\049\062\092\139\102\121\050\154\158\067\019\218\041\058\089\040\169\000\095\170\209\120\174\146\191\057\038\121\099\064\227\127\053\008\106\221\076\135\093\204\133\097\171\230\156\088\233\111\212\089\093\059\142\036\139\064\152\146\080\026\059\104\209\091\155\123\141\088\066\085\250\031\125\138\222\125\079\098\156\193\072\158\182\197\046\056\012\078\066\084\114\096\034\127\154\184\230\251\253\019\011\154\168\224\016\017\194\167\013\238\023\038\048\010\065\092\072\243\157\092\026\134\114\089\079\094\213\206\162\229\014\029\171\103\153\066\144\118\184\075\087\208\175\077\064\208\156\099\160\185\128\065\112\129\215\080\139\161\101\042\136\210\025\033\045\141\135\170\098\124\087\000\172\132\116\079\205\114\249\239\255\062\191\246\212\065\062\246\142\031\231\255\238\220\206\047\212\214\048\026\134\188\044\039\188\043\114\172\249\202\087\169\255\207\095\164\184\239\040\134\162\247\133\218\221\004\178\104\122\022\234\083\171\058\144\195\252\236\041\187\238\201\225\228\208\161\255\080\012\048\122\213\204\179\077\206\253\119\107\052\103\162\138\218\075\187\165\250\087\009\209\098\226\059\157\117\002\025\153\210\195\227\102\045\237\160\153\100\237\204\251\233\084\020\217\111\113\007\083\180\217\068\048\169\010\072\104\025\028\233\097\103\011\212\254\162\078\116\189\018\189\082\089\248\186\035\249\114\131\197\158\101\196\229\176\029\012\138\149\158\112\129\242\085\039\169\046\095\032\120\034\032\152\047\034\154\085\130\164\063\150\100\228\120\194\053\228\176\177\067\037\076\043\100\012\077\201\211\140\150\051\087\090\197\201\124\063\051\185\001\106\081\063\042\074\185\062\079\087\237\012\229\250\041\186\155\115\082\104\206\019\037\139\024\109\098\226\010\162\137\103\240\214\008\024\069\113\089\116\068\218\125\076\050\244\037\038\049\117\076\018\138\016\104\155\132\017\090\003\043\051\225\227\008\146\069\250\155\021\066\129\186\245\159\106\132\033\011\081\143\103\084\077\104\141\133\130\044\208\224\153\076\002\242\117\199\186\127\248\052\111\122\234\041\118\253\244\155\184\251\121\151\242\146\254\033\054\054\106\020\063\241\025\234\191\240\062\010\007\079\098\165\012\041\048\161\146\117\230\149\180\107\124\106\003\041\106\048\014\220\149\017\230\255\028\178\171\222\178\046\057\054\243\031\130\001\078\063\108\086\154\208\253\130\088\070\048\226\048\117\242\187\026\084\055\132\240\072\171\062\176\019\134\200\044\218\150\177\146\141\014\050\018\248\045\211\152\086\177\071\071\246\134\151\112\222\033\245\091\154\054\232\207\124\061\105\215\100\103\123\039\002\033\057\146\007\114\212\191\210\164\240\003\053\138\255\043\162\190\173\143\233\153\101\212\002\133\130\066\085\160\238\040\015\047\048\248\150\042\005\151\208\248\072\064\242\091\085\009\022\203\044\205\034\113\029\063\013\078\242\084\109\153\133\160\155\074\216\135\011\186\105\230\086\050\089\094\201\211\221\107\121\178\119\021\123\243\069\014\071\017\051\024\140\058\186\048\020\027\085\250\026\139\172\119\117\250\234\115\012\215\023\008\042\227\004\181\083\172\138\155\172\116\021\122\235\083\020\023\143\080\108\078\016\196\139\024\031\007\065\053\201\098\225\138\038\052\138\011\034\223\095\036\185\167\070\184\047\039\098\034\150\042\003\109\221\179\000\054\169\050\020\047\144\035\161\046\214\067\151\098\153\013\123\081\201\033\084\252\222\116\170\226\078\080\002\095\131\215\115\240\062\158\253\232\062\094\116\197\117\004\115\175\163\254\224\056\181\247\254\026\093\199\166\017\041\210\182\186\093\135\009\236\253\110\109\137\041\175\105\172\138\162\188\162\044\193\003\192\111\126\215\051\192\225\187\194\040\204\039\255\221\006\092\045\006\103\172\039\102\059\024\035\151\148\104\062\018\019\016\181\007\230\118\202\230\172\073\019\073\199\251\169\115\032\182\149\092\006\033\222\004\073\240\120\122\222\051\128\212\189\148\074\229\146\046\105\072\144\233\140\012\080\053\132\213\144\250\199\234\184\231\020\176\155\067\186\255\191\033\134\119\023\144\079\215\032\040\065\025\048\194\200\202\136\124\189\064\253\203\192\045\049\166\158\091\242\204\153\033\145\072\158\106\126\057\147\165\013\156\232\221\202\163\093\035\060\149\235\103\050\223\071\051\087\096\214\150\152\044\116\115\050\140\152\048\001\013\099\209\040\165\166\044\159\070\251\124\007\107\163\216\036\033\074\028\214\053\009\053\097\064\097\185\214\024\090\156\101\115\125\146\171\006\207\176\246\204\033\250\246\060\037\061\139\199\176\141\049\172\214\016\084\018\085\154\057\071\116\081\023\250\116\221\207\071\194\161\218\153\121\229\125\130\214\188\039\105\048\208\152\162\024\055\153\115\030\052\104\036\142\241\068\072\036\148\016\159\197\208\174\247\201\184\032\213\034\026\083\239\170\098\223\172\148\191\127\142\202\031\124\146\198\045\187\049\051\001\093\099\115\004\166\144\094\095\188\038\243\128\072\219\019\148\076\072\249\254\119\198\195\072\168\186\048\082\249\137\113\187\230\158\193\228\200\055\190\171\025\160\212\147\188\212\090\222\096\012\098\140\248\154\082\068\008\170\020\046\238\161\241\055\139\036\213\028\089\199\179\044\158\155\213\144\123\035\208\122\092\034\181\179\219\078\115\150\187\163\064\068\098\202\036\082\064\201\129\091\036\208\121\012\011\254\051\026\227\043\051\178\066\114\191\089\046\213\175\130\003\002\226\186\005\237\069\100\144\230\068\015\211\199\066\018\021\079\140\037\129\188\161\114\170\200\216\187\151\051\114\219\042\114\181\004\113\009\072\130\107\005\207\250\056\093\218\200\019\189\091\217\061\114\049\143\012\172\231\169\098\047\099\081\158\197\032\160\129\005\035\104\236\139\072\136\212\243\112\051\189\078\218\121\014\235\099\094\008\056\107\112\086\104\146\248\084\105\053\076\058\195\083\182\027\186\151\081\176\235\249\104\020\179\044\183\192\206\252\012\087\085\078\179\234\196\035\108\156\126\132\238\249\039\201\055\166\136\102\193\253\218\012\193\084\128\049\097\186\006\105\175\084\050\248\040\051\049\029\070\235\116\045\158\161\024\055\064\242\254\158\085\105\074\000\146\106\015\156\095\083\109\231\235\145\154\101\181\158\042\250\246\058\165\151\071\084\255\178\129\249\080\068\190\050\141\016\033\146\079\195\114\217\119\059\119\037\213\041\186\212\176\149\044\164\225\103\222\140\006\202\123\143\005\195\175\091\021\159\250\087\173\045\254\087\099\128\177\135\237\250\032\112\063\099\140\116\027\035\174\213\087\082\064\168\080\188\016\173\173\014\072\158\076\016\108\171\208\052\027\015\164\173\034\192\000\036\000\154\160\141\084\214\088\132\066\122\037\071\098\006\168\230\071\153\041\175\100\177\216\079\210\152\103\112\254\036\221\139\251\009\146\211\088\113\008\065\135\114\110\169\151\150\243\023\007\117\130\023\010\210\051\079\114\106\053\181\137\075\216\247\240\074\146\032\239\055\195\040\148\149\189\179\061\060\149\188\158\213\133\033\180\126\023\202\073\028\049\011\209\048\039\250\182\114\215\242\139\249\218\208\005\060\212\055\196\088\185\139\074\107\018\005\144\166\021\224\084\049\041\225\219\212\089\053\064\162\208\084\239\116\135\198\251\180\009\016\167\245\184\065\246\154\161\229\243\006\066\085\133\035\139\057\142\104\196\067\203\250\249\123\089\195\192\178\237\156\191\120\035\235\038\158\230\250\153\125\092\048\189\151\193\083\079\017\048\215\034\082\047\113\028\075\204\055\159\046\139\209\038\133\250\044\081\165\002\221\221\190\217\111\016\080\042\150\211\217\004\233\216\153\076\130\103\191\107\147\234\192\034\242\158\038\133\231\089\042\031\168\019\252\117\158\168\094\066\140\073\027\007\100\034\206\015\102\144\180\152\090\091\014\124\007\007\100\098\078\018\156\039\014\177\104\210\212\250\115\156\169\190\227\225\181\230\023\119\029\118\255\106\241\129\127\021\006\120\250\174\048\012\163\248\039\141\097\023\006\151\154\225\146\225\217\160\216\209\005\204\133\001\201\147\077\002\194\086\010\091\123\043\210\141\081\127\091\062\127\221\122\105\173\033\080\000\044\074\072\098\055\048\213\115\001\119\172\061\159\251\007\135\168\184\038\087\156\025\231\234\195\187\025\157\184\131\188\059\130\176\208\146\054\233\026\139\143\019\056\018\215\160\185\173\065\241\037\016\031\133\233\223\155\162\231\237\069\202\027\011\240\180\182\009\049\111\056\154\203\241\233\011\055\048\058\251\074\054\060\190\142\056\060\205\211\125\037\190\058\184\142\175\012\173\229\161\174\094\102\162\002\132\105\108\160\145\166\219\163\080\039\203\115\107\175\182\207\062\240\239\007\029\121\015\089\061\079\150\219\031\167\218\203\154\054\156\159\125\206\163\174\128\224\098\152\181\048\091\234\230\096\169\155\112\217\090\062\055\119\037\023\206\141\241\226\153\039\184\252\196\221\044\159\217\067\169\121\010\180\217\234\033\212\246\194\060\003\136\038\216\102\012\243\139\048\008\004\168\036\142\016\035\034\089\064\081\081\109\102\011\042\170\013\170\253\139\152\255\209\032\255\034\075\237\015\021\243\145\136\168\222\229\091\075\183\139\166\219\247\046\157\254\030\029\125\099\104\077\184\116\126\104\178\122\061\043\162\218\128\077\073\208\247\234\238\055\247\111\181\095\225\117\083\255\106\166\208\191\010\003\116\149\220\243\003\195\015\074\187\003\119\039\172\239\129\173\194\044\249\103\143\080\251\135\121\162\170\095\076\047\067\076\139\073\084\157\151\250\162\136\134\040\005\144\144\150\004\145\094\208\034\149\112\057\015\140\094\192\239\110\222\192\035\093\017\106\012\095\025\090\206\205\165\126\222\184\087\216\112\166\130\113\013\160\150\110\112\132\023\171\137\056\109\082\235\090\036\124\179\193\174\204\177\240\171\017\230\083\005\184\202\178\101\141\033\216\023\019\231\002\079\140\013\168\151\225\083\035\033\179\087\172\224\218\229\061\156\044\008\095\045\132\060\110\242\084\008\032\201\122\006\166\140\227\119\050\141\067\165\082\059\236\008\092\164\240\042\070\219\229\150\130\146\180\082\093\253\002\054\181\045\020\131\244\123\013\109\117\062\033\200\162\185\066\011\001\178\074\051\008\216\095\236\225\096\190\139\059\151\175\099\251\192\249\188\104\252\081\174\060\241\117\214\206\061\068\111\060\135\213\056\061\073\091\146\251\157\104\096\243\065\202\164\014\117\014\108\136\216\200\095\171\149\235\013\170\177\214\250\022\196\254\180\035\247\188\144\234\239\198\216\191\206\017\053\010\105\031\248\116\002\032\103\199\034\076\187\066\129\206\056\074\246\137\116\184\153\102\033\083\245\005\198\083\170\058\081\095\030\056\222\085\249\208\200\195\197\055\142\205\127\087\048\192\177\007\195\161\040\140\223\099\173\246\137\021\103\108\043\015\183\227\083\010\210\036\220\174\050\063\152\160\071\029\217\246\042\138\193\166\182\101\198\050\113\250\107\030\180\132\183\029\114\064\047\042\005\042\185\065\190\190\124\144\071\251\139\196\001\128\112\212\010\031\219\178\146\013\181\203\089\049\115\148\238\090\140\112\026\037\065\052\016\095\083\092\167\017\085\209\215\009\209\075\251\073\110\029\064\063\230\232\170\093\132\126\102\152\252\247\021\136\002\227\133\111\003\168\056\232\022\038\075\134\079\174\009\249\226\234\030\026\010\245\134\064\085\084\022\064\023\016\092\010\133\198\041\081\038\120\194\014\051\190\083\034\081\194\216\017\197\009\129\166\093\020\106\009\054\113\132\046\033\052\016\170\034\206\097\003\065\109\200\098\093\089\168\007\212\163\136\134\053\084\081\136\083\006\201\006\028\216\244\094\093\202\084\034\080\016\156\179\140\145\103\108\120\045\247\244\174\096\125\215\022\094\058\243\040\047\027\191\159\077\083\015\080\136\231\128\042\066\162\094\211\170\068\210\032\138\210\225\001\137\138\088\241\188\231\098\140\102\232\077\019\213\088\026\221\021\228\039\148\220\011\242\212\127\175\070\240\145\072\195\102\057\045\242\209\020\111\205\056\055\101\004\105\053\091\077\021\067\010\084\164\003\059\059\116\082\090\201\020\164\010\175\065\110\178\168\181\063\155\079\026\095\111\060\095\250\234\223\007\124\248\187\130\001\242\005\247\250\032\208\171\141\021\039\237\193\011\045\240\190\197\006\046\038\088\057\079\176\051\071\114\180\137\213\092\135\077\026\032\068\173\178\143\140\105\132\024\212\160\012\128\012\129\090\012\069\002\187\138\169\066\129\102\224\121\004\117\016\010\103\130\144\135\123\007\121\121\110\011\221\181\169\212\237\109\162\036\056\231\104\228\023\072\094\211\069\249\039\250\136\143\247\211\124\095\064\113\122\051\152\157\212\015\156\071\229\233\018\082\012\219\149\135\057\200\096\118\023\024\230\035\124\213\083\226\119\075\103\029\068\040\011\034\044\056\168\036\072\032\116\027\037\215\108\178\172\089\099\180\090\101\085\125\145\013\139\083\012\084\167\233\107\204\147\119\013\108\082\195\196\021\130\184\074\228\234\098\221\034\161\214\177\170\024\043\016\149\088\052\069\166\130\110\038\138\131\204\020\135\121\056\151\099\247\202\002\227\225\048\083\181\126\052\008\082\115\043\101\134\036\213\056\226\082\237\003\024\203\124\169\200\158\117\219\056\024\111\228\174\201\075\248\129\177\221\092\119\228\171\172\090\120\080\131\084\062\169\090\066\137\040\135\161\255\222\130\067\098\071\024\167\154\077\188\141\230\052\161\214\085\193\188\035\033\119\083\142\234\111\053\008\063\030\016\054\202\169\239\150\081\178\180\234\216\082\066\072\197\091\011\169\203\224\163\037\096\234\210\202\082\223\094\207\091\178\134\092\210\133\062\021\023\106\182\250\206\195\214\221\182\054\169\030\248\142\050\192\233\071\131\109\129\077\222\036\086\172\088\180\157\194\220\089\005\148\166\175\171\098\203\085\130\107\122\168\127\105\158\176\153\019\147\230\196\156\021\011\038\173\069\004\141\064\114\032\203\065\182\130\006\160\221\228\205\090\070\053\071\206\041\117\021\136\188\041\225\042\074\189\187\007\250\046\240\027\200\106\160\070\018\047\210\092\105\049\063\060\074\254\007\011\036\149\060\213\191\044\098\247\069\072\247\070\172\012\208\136\122\057\049\038\052\071\241\022\083\148\074\112\197\255\044\009\089\231\101\175\172\020\122\210\207\245\010\156\110\050\082\158\229\089\093\085\174\122\244\056\067\099\079\049\052\121\136\161\197\073\250\155\243\020\027\147\088\055\079\144\212\017\215\196\225\029\252\172\184\199\185\024\037\193\138\245\203\005\032\006\167\001\117\009\136\141\176\248\220\110\170\239\220\200\129\071\183\113\203\135\206\099\095\223\078\246\150\187\057\109\066\170\018\162\041\124\153\130\234\176\232\160\096\160\224\215\117\062\200\241\181\229\235\121\180\056\200\013\093\107\121\211\177\207\115\209\248\125\020\027\039\001\075\066\068\162\153\080\074\048\137\195\198\073\042\207\020\036\166\089\174\161\111\086\114\175\042\210\248\195\058\193\223\004\132\113\201\035\069\103\161\067\254\055\131\248\218\231\116\151\051\103\186\035\011\039\205\004\051\233\071\028\014\167\014\164\222\130\179\021\065\069\073\084\093\051\031\239\136\174\112\111\171\125\117\232\167\242\114\230\255\201\033\254\023\051\192\117\159\250\120\112\048\248\131\255\182\041\120\124\099\078\166\029\070\069\172\136\170\168\005\159\014\107\083\004\083\241\029\255\076\157\252\046\171\051\125\224\206\036\018\072\148\246\047\136\129\044\219\049\007\020\065\243\032\061\040\131\158\001\236\070\208\094\008\202\020\194\060\059\099\195\074\163\028\204\137\127\138\192\023\167\159\094\150\227\232\170\117\244\215\251\008\170\179\096\099\116\160\073\244\238\050\139\047\204\241\192\009\229\224\215\010\116\085\138\044\187\050\071\169\022\048\018\011\115\037\056\080\208\182\086\201\209\234\064\226\195\015\190\111\190\239\143\147\114\110\014\036\016\180\164\058\208\143\252\230\213\150\023\039\007\105\030\254\040\242\216\029\228\155\013\044\057\015\249\026\047\065\053\181\163\045\210\118\072\053\241\005\246\146\075\157\254\056\077\015\176\136\042\057\055\143\203\077\211\255\050\161\176\230\041\006\255\224\075\092\177\123\037\243\061\023\115\160\103\059\015\023\070\121\178\127\043\015\244\044\231\137\048\098\177\024\250\116\134\146\245\133\253\073\022\020\052\104\162\156\105\070\124\098\116\023\007\151\175\148\215\030\056\143\155\142\124\158\149\011\039\169\219\126\095\222\027\009\244\135\072\077\104\030\155\039\073\230\064\133\070\088\199\252\112\158\210\235\122\168\253\233\004\242\209\060\081\179\043\141\211\132\169\227\034\120\155\172\153\057\189\170\190\254\065\084\157\079\051\021\252\004\111\226\012\242\241\057\081\098\210\088\078\187\180\076\082\228\040\214\134\052\204\060\241\121\077\045\124\095\034\197\103\203\235\146\175\047\126\006\184\237\059\194\000\011\195\003\087\191\189\250\211\055\191\048\122\146\023\132\183\203\054\243\032\069\078\131\054\150\058\255\042\126\216\150\010\184\152\104\253\060\246\252\000\189\197\063\168\102\112\152\198\158\048\036\074\111\171\023\101\004\024\132\164\031\130\046\232\026\132\098\200\248\048\156\232\129\114\089\008\186\032\078\021\006\057\097\055\150\063\137\035\158\215\191\140\225\106\031\148\133\241\213\176\048\228\184\243\129\038\095\057\021\177\216\157\163\247\018\203\138\069\165\048\173\108\170\067\051\007\183\117\089\052\047\158\248\163\052\050\227\065\146\022\138\215\202\036\206\154\052\008\224\148\138\040\015\206\088\046\025\094\198\232\059\110\164\209\007\245\207\061\072\126\108\001\073\018\192\166\096\084\154\188\151\162\092\234\172\119\244\141\065\157\243\237\202\169\227\052\198\081\037\049\053\220\096\003\094\006\193\115\154\036\179\001\230\241\006\081\099\156\194\248\125\012\078\236\097\151\237\165\081\190\128\163\061\107\216\221\179\154\061\067\155\184\181\123\144\003\081\145\216\006\126\057\021\168\039\254\025\186\044\205\174\128\123\195\085\028\048\207\099\095\121\148\231\158\120\130\251\154\121\014\076\157\134\181\253\208\019\162\147\001\179\189\125\044\230\087\035\046\135\187\041\161\247\230\065\026\031\105\162\127\209\139\173\118\147\216\034\104\045\213\248\129\056\215\164\201\060\026\056\008\242\144\212\009\018\197\184\192\251\007\098\016\173\035\084\016\022\083\173\209\036\131\089\149\068\012\217\100\241\196\007\216\168\081\091\094\033\255\010\232\186\025\009\134\141\054\159\150\193\133\143\037\111\217\071\241\190\243\168\252\139\107\007\228\095\242\165\143\254\253\079\228\190\177\241\251\062\244\121\051\250\131\199\108\057\089\167\135\121\073\126\159\188\050\119\023\219\229\046\045\203\081\068\230\081\201\090\117\251\098\119\021\005\089\166\115\191\055\136\253\149\057\066\045\138\106\076\066\131\100\048\193\196\121\010\051\195\024\086\002\195\096\054\128\012\035\178\022\237\219\066\125\168\192\177\126\195\167\054\042\031\091\003\007\151\089\042\249\012\054\019\196\136\106\162\020\022\018\134\107\042\189\014\226\008\078\027\101\054\082\026\121\219\001\083\165\174\122\172\004\141\004\077\132\056\177\169\249\067\058\026\073\219\192\071\086\191\030\167\018\213\226\171\159\016\143\150\168\035\148\152\173\178\200\075\187\149\151\172\090\096\229\169\067\148\110\191\015\115\223\062\116\239\012\118\193\018\104\025\171\081\090\232\037\196\118\008\010\203\073\130\000\045\084\208\161\009\068\014\163\185\113\226\190\042\102\147\080\120\086\055\193\249\243\104\241\016\044\244\176\248\063\067\248\244\010\162\096\061\142\060\137\051\068\182\011\165\065\205\068\076\116\173\226\142\193\077\124\105\100\061\095\031\238\229\076\098\189\025\087\054\030\122\077\012\132\234\181\067\195\081\106\054\232\157\158\102\242\232\073\234\091\087\162\219\150\041\161\193\140\197\236\184\107\159\188\121\102\140\231\093\083\102\248\013\093\204\126\249\048\225\135\231\048\181\126\156\075\008\196\079\176\215\000\012\017\113\092\101\060\088\224\088\087\192\120\239\032\209\194\012\219\230\167\089\062\179\064\209\021\009\212\064\253\036\054\062\131\196\103\128\010\070\043\168\052\016\157\071\169\227\082\024\220\185\005\026\133\069\154\087\037\020\126\068\201\095\030\147\156\054\084\063\101\104\126\010\244\104\180\016\007\252\208\072\125\234\179\255\174\012\112\236\150\237\047\057\188\250\217\127\249\231\188\184\251\147\241\078\102\077\132\177\142\053\238\012\047\014\142\232\171\075\007\216\110\238\161\204\125\160\099\034\090\243\098\210\088\196\246\208\184\111\043\139\063\122\012\025\075\104\022\043\098\158\149\080\254\209\030\226\187\071\008\255\160\076\208\216\012\186\018\177\059\161\107\035\174\107\128\202\064\055\015\175\016\062\190\090\248\194\026\195\209\126\065\139\002\038\109\204\019\119\096\175\190\147\155\159\134\212\066\101\240\216\121\146\165\067\164\129\041\151\162\055\138\143\206\090\032\215\130\189\189\131\216\169\001\178\230\107\226\090\243\004\080\133\122\186\148\214\017\137\099\133\052\089\109\029\151\013\196\156\023\207\178\226\241\005\236\083\142\096\044\161\107\046\161\084\115\004\177\146\020\250\152\047\023\056\029\088\194\243\012\165\171\018\237\031\060\077\247\208\012\065\001\201\229\042\052\154\134\156\155\161\171\180\159\122\210\141\123\172\159\185\063\233\163\049\214\207\108\179\140\054\114\148\073\168\198\049\097\216\160\034\009\039\243\069\026\087\173\226\019\027\202\124\226\214\105\226\190\016\182\117\121\213\085\019\072\018\100\172\238\037\253\112\224\181\090\172\072\151\193\165\041\086\114\166\006\095\122\092\006\203\121\094\112\211\106\006\251\148\185\251\019\206\059\225\152\155\169\209\200\007\116\015\228\169\006\142\154\133\156\179\052\084\089\008\154\220\041\142\099\213\038\166\218\224\242\092\192\179\231\234\108\170\008\093\245\038\073\109\150\254\218\034\189\181\057\164\054\071\084\159\070\106\019\068\181\049\242\205\019\184\100\002\039\211\036\171\231\009\126\088\201\191\074\144\160\065\253\014\161\242\097\176\015\088\130\102\094\149\192\214\236\252\103\023\010\115\175\221\184\160\255\162\158\018\255\108\006\248\060\133\210\005\239\110\124\108\232\071\242\047\030\155\191\060\249\234\225\155\229\161\213\215\112\247\232\042\246\058\161\022\024\029\053\085\110\180\227\188\177\112\072\046\228\033\162\228\001\084\015\170\152\041\196\150\072\102\055\115\244\071\031\067\166\078\211\255\198\072\202\047\016\116\177\143\234\111\012\017\253\237\010\130\100\023\152\243\145\238\243\089\092\177\140\067\067\017\015\172\012\249\252\168\240\181\033\097\166\108\188\164\182\074\230\096\183\050\221\208\212\078\071\052\206\228\119\058\200\215\130\102\065\168\236\233\019\060\190\030\165\196\175\030\172\023\035\237\196\203\196\191\039\002\154\141\198\085\237\096\054\124\208\011\124\188\174\101\006\059\144\132\048\072\232\198\080\104\090\114\117\232\173\042\253\117\008\023\160\032\066\053\080\078\006\194\124\065\169\133\013\045\119\053\040\229\193\198\077\041\247\066\117\022\029\045\059\217\050\210\228\169\019\009\125\081\129\218\088\129\133\009\195\177\195\077\092\108\232\239\015\088\104\056\086\148\004\147\056\198\022\132\252\150\028\199\251\172\062\117\038\065\067\017\074\129\215\108\010\058\027\195\215\198\144\193\018\092\059\128\138\042\177\067\026\002\147\077\180\055\068\010\006\198\107\066\222\098\114\062\042\109\196\080\152\110\080\223\059\133\150\066\194\093\003\168\021\156\005\169\057\220\148\035\232\183\084\162\052\201\193\009\097\002\189\245\132\238\068\009\027\009\141\133\166\174\002\214\008\210\051\095\167\127\166\074\215\244\060\193\196\025\206\175\207\178\202\028\103\224\218\041\186\094\082\197\172\125\130\228\196\049\026\127\049\070\252\025\037\152\046\164\146\200\170\163\065\045\154\090\116\231\243\134\021\015\044\254\253\191\011\003\060\086\200\221\052\240\138\248\175\135\126\070\202\147\031\009\025\255\131\046\009\070\214\051\121\213\229\060\116\229\085\220\119\201\165\236\030\090\198\033\171\140\152\038\047\213\057\126\048\127\138\243\237\113\012\071\080\051\137\054\199\116\241\145\135\201\245\029\146\176\028\210\248\124\030\253\139\097\244\225\149\132\122\025\065\238\082\154\189\091\152\092\061\196\253\171\012\159\026\065\239\088\110\056\182\204\208\204\101\193\034\109\167\007\100\136\153\077\019\171\052\117\088\227\086\186\187\231\013\035\105\076\088\051\084\207\067\208\113\170\013\082\216\058\171\035\209\204\065\075\217\072\050\226\023\245\046\011\226\025\017\218\241\030\147\006\194\146\142\229\205\130\086\042\237\090\003\015\180\032\105\058\132\230\210\160\088\146\058\129\205\052\184\021\184\118\045\144\077\160\142\159\078\017\216\084\243\128\132\130\090\160\230\060\109\204\039\048\014\140\006\080\200\208\068\065\234\030\246\215\130\103\002\057\083\067\242\022\150\069\056\081\037\086\228\080\013\189\111\082\228\252\030\116\107\057\141\053\008\082\003\141\213\231\050\169\122\006\183\062\095\170\165\121\039\098\120\112\030\217\090\068\071\002\037\072\251\165\056\241\254\071\008\036\162\052\189\240\050\145\072\152\040\209\066\066\048\231\224\177\041\054\023\012\087\093\016\112\221\013\001\027\251\234\216\175\062\068\207\135\191\066\223\035\251\177\213\005\084\043\036\076\225\112\170\036\084\115\019\214\190\068\191\084\126\107\249\213\249\027\206\252\179\007\113\252\179\042\194\030\095\189\060\044\044\052\127\177\244\044\189\056\119\149\113\213\047\004\018\238\142\164\056\053\079\223\158\125\108\186\229\118\174\186\253\118\158\117\248\008\023\153\000\074\061\124\093\075\220\147\116\051\018\172\100\109\184\022\145\085\032\189\018\045\067\244\169\041\170\255\039\066\255\100\007\249\035\055\098\204\085\084\123\174\228\248\154\243\184\109\107\047\159\217\030\242\055\155\012\183\012\027\198\187\012\046\079\214\210\115\137\180\111\181\188\244\096\071\059\245\211\019\100\171\234\070\072\243\224\178\026\132\012\225\009\178\055\211\163\041\045\199\087\058\243\053\082\192\077\068\082\056\091\218\142\048\234\157\145\106\074\172\254\156\233\189\044\245\059\112\032\077\245\008\082\144\238\130\077\057\206\100\076\036\072\152\006\188\072\145\046\019\192\156\008\053\188\061\159\058\254\100\204\099\141\207\041\178\002\069\129\146\241\185\071\214\155\126\242\228\130\232\254\089\024\202\067\193\066\119\232\063\147\164\207\099\125\055\008\084\068\086\149\060\032\224\082\255\234\112\029\158\094\132\254\200\095\047\050\094\107\058\241\209\112\003\018\164\215\239\015\061\177\131\151\048\115\049\028\173\067\079\144\106\110\163\018\248\146\143\068\068\026\145\082\047\091\234\003\005\142\175\042\112\095\062\224\115\007\224\179\251\115\124\227\200\016\071\103\183\018\118\239\098\048\041\019\084\166\065\103\241\028\104\072\092\021\179\179\062\028\158\023\063\248\043\127\019\063\249\207\101\128\127\022\010\084\058\029\095\105\034\121\078\116\030\206\045\026\113\079\065\068\168\001\094\044\231\170\142\242\099\079\209\251\216\147\108\252\216\231\184\097\195\006\198\174\185\136\217\151\093\071\215\154\001\226\161\060\161\093\001\193\074\180\182\147\133\079\134\068\159\061\077\100\111\162\062\114\025\167\122\250\120\104\125\153\127\088\019\112\231\050\225\076\191\080\043\137\106\026\040\110\021\170\164\104\026\054\211\004\089\053\017\030\126\062\107\042\099\070\116\234\218\145\025\063\028\079\253\057\213\248\054\030\046\253\108\214\134\196\169\151\122\166\003\013\178\105\040\063\139\186\198\029\140\152\073\246\204\116\050\105\044\046\078\053\078\144\074\234\076\187\100\223\019\241\230\210\156\131\156\040\005\227\097\093\207\176\034\190\155\128\138\083\209\156\040\049\130\211\118\038\169\042\204\166\102\096\057\141\139\228\179\247\104\213\020\169\081\036\050\233\125\164\159\175\162\178\127\014\141\128\013\221\036\061\001\092\216\141\006\006\105\056\111\006\006\233\249\178\115\102\189\057\026\009\140\053\189\006\093\147\243\233\221\107\114\089\148\215\223\163\164\040\105\057\104\079\241\009\210\246\162\051\049\082\117\232\096\232\247\099\121\000\014\156\011\089\112\202\130\036\028\092\019\114\071\087\196\151\078\012\243\043\185\126\158\053\191\064\176\112\006\067\077\084\028\129\230\053\169\215\187\200\233\143\156\250\063\189\183\012\255\204\204\226\191\009\003\220\189\169\071\236\126\121\141\093\167\003\225\022\092\227\032\036\251\133\040\155\216\232\069\029\066\014\011\132\179\115\228\030\124\144\222\135\030\068\254\246\239\104\140\012\048\127\243\013\116\253\192\139\008\071\086\099\122\006\233\122\219\127\163\158\236\099\250\209\205\060\050\184\134\079\015\091\110\093\043\028\236\134\102\152\046\184\159\218\008\237\225\041\169\024\206\036\012\089\074\140\128\168\026\109\191\142\007\162\052\195\091\091\205\146\157\135\172\147\056\149\184\105\127\160\132\014\184\051\227\042\079\133\171\123\107\116\037\139\204\086\067\166\106\202\098\061\128\032\007\026\250\220\151\080\124\106\111\132\102\237\124\128\118\214\103\061\189\249\076\163\132\089\248\195\065\096\124\148\045\117\212\037\245\047\124\048\076\125\155\065\245\168\019\165\078\140\217\127\158\216\193\098\226\053\064\169\131\240\099\133\153\004\138\198\155\042\091\187\211\192\158\066\146\102\158\213\020\119\120\006\233\138\208\213\101\008\144\156\204\177\186\219\112\244\193\006\117\035\048\026\193\160\064\127\206\007\214\036\125\166\004\152\105\120\031\106\036\242\168\018\014\106\014\057\025\067\159\133\001\011\221\086\165\020\164\038\165\143\044\171\100\249\160\169\130\054\094\147\132\214\177\042\170\160\052\152\118\194\140\043\018\012\041\154\171\208\148\034\246\224\106\204\098\025\152\074\131\137\033\113\053\112\166\160\215\119\109\075\046\225\159\025\023\248\182\025\096\248\084\097\155\104\242\194\232\066\209\096\068\168\220\034\098\038\243\042\068\062\138\039\180\154\117\043\074\032\130\197\226\084\088\060\061\079\229\204\020\115\227\083\172\088\191\146\129\151\173\246\133\031\195\061\216\215\236\226\208\115\251\249\213\199\068\239\235\182\212\123\068\176\046\027\113\216\182\171\069\213\087\055\210\138\198\118\148\232\101\153\181\180\082\206\059\235\097\090\173\097\083\105\171\138\080\231\186\181\021\106\149\038\247\143\229\073\194\018\161\077\016\077\104\196\033\144\166\068\056\208\056\230\101\107\224\029\091\250\088\168\057\158\154\089\100\255\076\131\189\115\053\238\060\040\028\169\149\211\178\065\148\032\221\204\070\154\015\147\151\118\151\105\037\115\216\061\051\054\129\170\131\110\241\223\043\075\171\062\034\027\131\169\025\003\057\145\086\034\028\169\223\210\208\084\042\139\039\052\147\094\203\105\202\116\010\039\235\048\028\121\038\008\210\122\224\004\100\193\161\145\160\037\163\114\233\114\033\178\105\118\170\227\154\213\009\063\123\081\158\159\122\096\031\131\163\189\156\183\171\135\254\124\192\029\039\026\124\229\120\015\113\189\144\070\202\005\054\151\061\183\021\058\218\189\196\138\238\159\131\181\069\100\089\169\181\230\036\032\117\133\188\241\249\013\221\001\244\248\046\211\032\104\077\025\208\089\126\255\121\037\214\151\114\252\227\209\121\221\059\062\043\087\141\020\184\122\104\128\229\183\158\196\125\242\004\070\227\052\175\040\084\067\140\057\035\042\137\233\075\198\221\203\047\130\219\031\236\204\174\251\215\098\128\176\161\047\151\098\188\058\119\077\172\218\020\154\119\005\004\073\046\139\104\250\018\105\241\041\173\038\077\103\072\084\089\024\234\067\126\228\085\228\182\174\102\116\245\010\122\047\219\137\004\005\064\049\125\061\052\054\151\184\235\233\006\015\173\048\212\109\228\243\159\076\182\251\046\157\012\116\118\098\017\217\223\025\249\119\210\122\022\061\247\010\087\178\074\193\214\039\032\081\122\165\202\207\236\040\178\181\059\224\055\238\159\226\190\051\011\188\118\103\015\221\086\248\252\161\121\190\126\220\048\221\040\121\127\064\098\114\205\038\235\243\037\200\193\206\158\008\214\066\053\081\030\223\090\229\047\247\047\242\087\123\023\153\107\246\128\013\189\125\213\084\161\238\177\246\172\016\074\082\194\086\005\018\039\018\008\154\055\136\193\007\073\179\231\116\136\038\041\078\111\188\038\108\153\080\105\017\133\052\065\199\019\100\072\188\173\158\165\109\052\083\014\178\064\209\008\155\010\222\094\247\001\059\111\134\204\037\194\222\005\100\115\025\093\102\069\151\133\064\234\172\186\132\243\122\013\023\245\004\188\242\090\195\043\047\093\193\134\101\093\008\112\104\067\141\031\254\216\004\119\238\142\144\029\253\232\096\144\214\060\056\175\181\026\064\036\104\217\194\165\125\222\207\240\123\226\007\100\204\167\190\192\186\002\148\210\138\047\167\072\156\006\129\173\097\214\005\236\159\174\242\236\161\030\186\039\199\248\137\173\171\184\096\164\151\068\148\074\190\066\179\058\067\040\005\060\220\022\123\023\111\127\068\245\043\033\241\033\125\225\223\194\239\111\100\241\224\183\075\215\223\150\019\252\244\064\127\127\180\192\047\135\023\213\087\150\223\234\180\177\055\160\254\225\130\228\170\005\201\154\090\101\066\216\171\054\223\155\167\138\195\189\233\213\012\253\239\159\164\251\146\029\020\215\174\130\032\076\179\096\125\036\052\044\007\084\034\199\157\051\021\153\172\071\002\042\070\106\172\235\090\160\063\172\048\091\051\104\096\219\152\123\139\180\207\033\126\149\172\078\219\165\073\142\034\062\155\058\245\091\073\196\255\022\055\185\098\168\198\219\182\151\025\045\132\092\189\034\207\075\214\022\120\238\138\060\023\247\231\120\225\234\060\023\014\193\092\109\150\241\217\010\053\091\192\218\038\207\089\105\232\014\109\054\029\146\064\096\180\020\114\221\072\158\048\168\113\223\132\074\067\114\224\210\030\063\161\064\208\209\171\071\005\234\234\251\064\167\145\100\137\058\185\058\245\213\171\014\170\014\041\024\210\073\141\066\214\026\181\211\249\014\005\201\251\000\096\150\193\201\100\012\021\133\046\235\193\129\116\088\133\056\218\077\036\018\021\018\021\233\011\132\072\068\108\186\184\039\023\225\177\099\220\176\221\242\220\181\037\182\012\119\179\162\219\023\196\056\151\208\023\025\230\022\042\124\253\164\197\045\043\123\198\210\004\002\131\028\175\163\143\207\035\003\057\111\110\165\206\121\171\105\110\043\117\027\180\059\016\130\172\112\072\097\166\041\156\138\145\222\136\166\083\186\116\150\155\054\116\113\199\211\039\101\227\080\047\203\187\138\036\046\065\023\106\176\251\012\225\216\056\202\044\177\058\137\113\098\235\150\248\161\134\154\039\077\111\062\041\236\255\013\157\223\253\237\050\192\183\053\031\192\046\152\107\146\048\222\030\221\148\168\233\017\042\159\051\004\147\033\217\132\144\204\203\106\015\251\081\098\117\196\189\101\138\207\191\022\114\033\154\184\212\031\149\118\239\207\084\192\061\123\069\158\015\092\091\224\226\158\073\168\205\114\211\232\060\127\119\099\145\063\187\190\200\170\082\021\212\181\019\209\050\071\170\253\183\175\010\247\126\153\138\239\148\139\088\209\108\136\181\072\234\160\038\234\237\101\215\228\210\001\024\140\132\216\041\093\129\101\077\057\135\168\193\041\148\003\203\077\035\121\062\252\156\126\254\242\197\037\158\061\050\195\211\071\078\115\124\190\129\145\172\126\193\119\223\079\084\040\026\195\219\182\247\243\162\245\009\196\011\082\212\089\025\136\102\068\108\195\083\119\022\124\083\133\138\067\027\218\066\119\212\169\183\200\156\072\107\014\094\222\032\158\128\125\026\102\058\228\067\043\169\163\156\057\192\101\065\173\106\139\176\173\064\217\250\028\032\211\070\148\052\086\056\217\064\102\019\191\240\093\001\108\044\160\133\212\057\087\065\018\207\116\144\199\053\064\197\050\054\091\097\182\090\243\142\176\024\140\004\092\179\115\025\131\231\231\209\208\209\101\230\184\118\100\142\046\230\208\036\125\038\049\029\048\175\162\227\049\058\025\163\078\068\115\070\116\036\130\124\106\187\198\233\204\213\114\168\218\019\162\046\129\234\002\185\036\033\050\150\176\171\007\103\003\223\222\070\133\112\251\008\201\181\107\168\107\153\026\033\179\027\086\082\123\222\181\104\177\151\252\066\023\185\133\114\104\053\122\229\241\194\242\238\127\053\006\120\124\103\015\097\147\151\200\246\184\084\120\190\211\230\094\017\247\117\043\001\001\126\142\099\218\101\094\061\167\027\245\020\089\001\022\182\108\037\191\243\188\182\253\221\145\239\217\121\004\098\184\126\089\158\223\188\186\200\171\070\199\249\249\011\202\092\212\149\227\210\222\028\055\044\087\136\235\169\212\237\144\148\153\070\072\039\028\101\029\020\145\052\013\061\242\149\151\041\034\035\105\233\165\016\059\114\090\099\231\064\072\144\022\146\180\128\146\020\026\085\231\093\179\254\048\224\252\066\192\079\095\084\226\183\158\051\192\249\003\165\180\076\047\149\092\180\210\191\233\014\012\175\093\031\114\081\121\130\247\095\111\249\232\011\114\092\212\095\133\070\162\052\156\226\060\236\073\183\245\118\123\071\254\059\206\193\108\002\245\180\108\049\003\000\178\142\185\078\189\183\104\069\051\115\038\053\167\084\018\208\201\038\082\137\145\064\048\093\022\041\165\142\049\158\041\196\161\090\073\084\099\084\178\056\133\164\165\231\083\014\051\086\245\254\194\234\046\130\043\150\211\053\084\096\177\017\243\225\251\014\112\122\161\158\002\085\006\021\097\077\193\050\154\044\192\248\002\175\221\156\240\055\055\116\241\154\117\053\232\087\184\176\023\205\042\087\051\084\108\188\006\227\245\214\189\032\222\063\146\169\038\146\040\182\009\054\048\072\151\193\186\026\047\219\166\188\114\075\009\117\142\243\006\010\012\022\109\186\206\006\019\134\196\107\186\088\140\002\230\086\174\162\244\007\255\031\189\031\250\101\022\046\216\156\150\105\146\136\202\197\182\201\101\255\106\012\144\223\039\027\180\171\118\125\215\015\170\154\158\064\170\031\049\068\039\010\088\137\252\077\041\024\223\032\030\039\066\034\150\196\228\153\150\018\179\023\236\192\014\244\166\025\209\217\194\119\160\024\041\099\120\218\052\092\187\188\200\007\158\187\150\157\125\121\018\231\209\192\239\223\152\099\032\104\182\211\021\188\123\209\110\171\239\019\225\218\195\006\090\237\246\083\174\084\021\234\049\102\124\065\068\019\008\173\142\244\025\221\053\148\111\223\078\202\006\089\073\158\031\008\167\124\250\171\123\121\201\015\125\128\207\254\223\091\185\121\227\032\229\192\180\106\152\105\043\063\210\161\065\092\214\027\114\221\226\126\094\178\204\112\227\138\050\151\244\054\161\214\128\133\052\216\165\138\068\030\022\244\133\050\094\178\098\141\119\034\195\179\166\196\039\010\011\206\167\116\056\188\089\081\244\026\046\003\185\050\097\160\041\193\169\243\189\068\036\006\153\119\208\080\015\079\174\203\195\050\011\206\121\117\029\024\143\076\221\177\031\247\149\251\048\051\053\228\244\044\043\023\015\243\236\209\128\088\149\217\176\140\006\161\098\082\035\070\161\055\050\220\180\186\201\181\189\039\248\190\213\150\149\081\192\085\043\242\004\081\012\057\175\081\164\145\065\204\032\107\011\222\230\111\205\255\086\152\143\225\177\105\236\169\006\250\185\135\225\019\183\032\007\079\169\093\088\228\021\171\067\094\177\117\144\007\078\076\112\114\174\202\080\041\151\170\119\047\003\186\095\121\033\245\231\110\096\126\235\040\133\043\207\199\116\023\169\151\010\105\049\157\226\180\214\027\083\125\249\231\086\125\123\065\222\127\146\001\092\216\184\062\255\210\120\077\233\069\078\235\183\009\238\139\057\066\138\100\253\049\053\173\131\020\044\137\228\120\056\236\227\195\081\063\247\244\175\162\251\218\203\049\097\154\163\222\121\104\059\123\161\243\016\049\244\231\035\108\038\153\085\216\217\151\099\091\119\226\213\101\162\157\126\064\214\003\214\187\151\237\246\162\075\109\044\001\153\156\131\079\254\035\230\142\061\004\019\051\108\147\089\134\243\166\045\205\105\009\116\068\124\065\202\161\163\019\252\250\251\062\197\099\247\238\101\113\124\162\085\189\212\057\135\165\165\012\210\239\247\229\003\222\112\253\121\244\022\034\112\202\249\043\066\162\098\067\232\178\222\078\038\147\220\120\168\112\209\181\153\186\128\119\100\059\225\221\056\117\164\093\154\222\145\077\096\105\042\084\018\052\086\052\000\025\008\161\096\252\223\177\135\140\181\234\132\177\134\151\236\034\034\161\105\153\099\146\164\201\126\161\129\120\022\153\059\073\110\177\134\126\236\083\044\187\237\179\172\181\190\009\110\119\040\020\130\044\066\231\037\150\005\222\125\237\074\062\249\166\141\092\061\092\240\161\012\175\166\032\050\200\153\038\220\055\161\050\211\240\166\105\230\015\136\122\077\007\066\087\032\178\173\079\204\080\065\204\194\024\060\249\000\037\028\114\203\189\200\145\049\064\056\061\081\225\244\233\005\130\172\159\106\122\138\096\121\023\165\159\187\137\101\239\253\001\130\114\129\100\118\129\112\124\014\139\085\167\049\110\168\170\229\183\134\207\186\242\045\003\035\255\207\012\240\036\035\038\236\145\231\023\174\011\162\198\190\064\171\191\023\016\205\020\145\086\063\203\182\052\087\049\250\068\056\168\191\106\203\250\211\010\127\061\218\079\207\085\059\218\038\123\250\241\076\202\126\179\163\253\158\039\222\193\124\192\141\171\004\113\021\150\214\164\066\182\238\237\076\083\210\174\129\041\218\225\145\021\149\137\105\213\195\143\170\251\202\167\112\127\254\039\114\225\169\167\164\055\023\180\124\206\165\178\194\231\233\079\079\205\179\056\055\073\255\178\060\223\255\178\075\201\133\086\091\211\209\059\238\179\211\019\015\173\097\199\198\149\068\081\000\234\184\118\069\158\149\165\006\132\137\151\250\129\207\047\106\033\060\025\097\116\154\085\013\031\228\083\005\013\004\237\049\168\111\037\042\170\254\041\181\170\200\180\075\075\122\157\104\226\036\117\108\219\123\082\180\048\028\121\233\159\010\028\140\136\078\036\162\079\086\160\146\064\228\144\254\060\036\001\201\225\211\048\117\128\205\195\221\244\151\138\052\023\171\228\158\220\167\221\038\203\054\105\175\079\033\176\058\016\069\132\198\226\212\049\159\042\090\137\253\179\104\146\180\176\145\044\224\039\147\049\114\160\234\091\193\020\012\058\018\146\148\129\129\178\104\174\228\231\226\158\057\168\065\179\002\024\204\204\060\133\185\133\103\020\158\125\151\108\100\217\117\059\081\148\120\110\001\051\061\151\010\100\131\052\069\163\081\179\190\235\242\252\037\223\014\003\124\075\024\180\016\005\231\133\227\229\043\023\126\189\226\168\027\242\199\074\105\159\203\014\034\197\211\221\025\155\227\003\097\158\175\074\072\236\028\241\242\094\162\190\082\231\199\254\201\163\037\133\059\206\111\068\184\097\164\192\031\239\091\228\100\035\005\198\083\042\108\053\212\072\149\036\224\083\202\021\209\192\255\052\078\049\135\143\225\026\051\168\107\210\099\079\114\237\246\155\008\076\160\073\146\072\071\019\174\150\116\119\078\217\185\099\013\031\254\163\183\115\247\061\079\112\249\037\155\064\140\060\242\240\083\196\205\038\023\094\180\181\213\207\114\201\029\183\094\243\127\015\069\150\021\093\194\161\070\074\013\139\153\141\015\146\247\163\215\037\241\045\091\148\084\210\047\168\071\081\074\166\035\197\130\118\173\137\193\099\250\133\116\018\069\051\245\056\085\096\049\077\018\044\248\232\181\118\073\251\187\089\186\133\077\253\039\231\064\002\108\152\039\110\008\205\003\147\228\067\184\233\249\023\146\207\133\232\076\147\225\124\066\104\059\085\082\123\169\178\252\146\122\220\228\129\071\167\072\102\006\144\101\224\086\228\084\006\151\067\078\208\150\227\038\048\219\068\199\170\200\202\130\247\177\146\180\220\053\049\072\247\074\154\211\053\181\245\089\250\122\138\010\200\153\177\147\148\243\121\223\090\037\113\173\220\195\236\086\084\189\211\045\167\102\212\044\052\082\172\059\036\156\046\104\253\247\230\010\245\043\023\159\011\252\195\063\069\115\223\082\003\004\049\087\132\073\126\056\191\191\087\011\199\186\049\146\215\206\112\087\138\055\226\196\240\152\237\230\054\132\196\004\152\032\228\178\043\206\167\084\138\050\211\173\157\208\245\045\142\037\075\157\138\015\231\096\103\127\196\179\086\056\208\102\075\192\073\203\134\074\205\211\012\131\109\239\144\055\027\170\013\244\200\126\072\170\224\154\186\122\085\063\155\055\142\116\108\078\251\114\153\168\084\133\032\008\184\252\194\077\250\142\031\191\137\174\114\158\153\217\069\126\254\127\255\021\239\251\253\079\082\111\196\231\112\181\116\156\077\240\026\169\047\023\112\213\234\060\146\084\209\068\209\154\107\245\246\105\069\172\083\214\021\188\137\067\151\241\014\112\214\024\056\243\051\230\020\169\182\145\048\013\129\184\078\193\077\145\011\235\254\006\066\135\072\021\042\213\180\064\063\101\128\137\004\089\072\175\189\044\128\077\005\052\180\080\135\248\204\020\152\058\102\089\072\079\119\192\246\205\203\001\165\167\187\200\143\190\246\165\082\042\068\173\048\227\089\226\010\016\230\022\099\030\251\220\099\112\104\177\029\240\202\167\022\105\069\145\134\207\172\101\117\030\046\238\247\154\175\169\016\027\228\208\002\114\122\002\233\235\166\057\095\021\109\052\017\141\069\147\132\201\133\069\134\006\187\207\053\053\207\226\197\218\035\079\073\056\059\151\218\193\078\068\034\130\019\221\090\255\172\185\234\096\185\048\244\047\102\128\071\010\163\088\013\174\022\194\208\072\001\043\005\076\171\177\077\054\177\221\091\026\137\068\060\028\148\228\148\201\009\138\020\114\134\107\175\218\065\020\006\041\248\221\057\251\179\077\116\157\132\047\103\253\174\041\082\129\040\037\107\185\113\052\034\111\026\094\114\169\182\029\191\044\234\235\210\181\178\226\187\237\167\221\203\205\228\060\122\250\104\107\249\150\013\116\105\111\079\001\231\178\206\210\100\012\164\075\178\170\145\212\095\244\238\196\248\248\012\251\158\062\195\238\061\199\056\120\248\100\054\165\235\028\226\239\092\218\156\049\236\044\043\161\038\030\149\041\025\111\146\100\054\069\214\153\100\209\121\169\104\164\149\150\237\199\012\101\185\002\226\147\223\242\233\243\038\064\163\206\174\193\057\254\236\005\057\222\180\211\033\201\028\155\150\077\242\063\175\105\240\138\245\051\020\168\120\237\080\119\208\032\205\142\077\175\027\121\036\065\142\215\224\216\065\200\055\048\203\074\244\047\239\161\171\171\068\146\036\124\237\246\251\152\158\156\038\048\126\208\087\203\228\204\204\198\244\129\039\099\101\098\205\022\088\211\159\022\017\164\091\094\085\244\161\041\024\171\122\006\010\069\041\160\217\034\027\013\112\015\063\073\124\228\049\092\193\160\001\060\251\198\157\114\254\182\053\236\063\114\130\189\079\030\100\243\186\145\206\054\153\231\072\075\077\018\022\014\029\086\151\084\085\068\052\141\166\161\146\119\065\163\123\067\080\207\159\255\047\102\128\254\122\208\047\152\075\012\070\253\032\162\032\037\121\143\151\116\226\254\053\137\120\080\099\106\036\168\107\050\052\084\096\205\170\033\237\048\076\150\016\120\039\205\044\089\207\014\046\239\052\131\080\229\186\229\037\054\148\235\016\059\036\145\182\019\208\194\019\061\248\225\219\228\164\103\077\020\014\159\018\093\156\073\167\047\052\184\120\215\070\074\197\014\051\174\141\031\181\249\176\051\157\072\004\099\012\123\030\059\172\039\079\207\233\241\227\019\186\231\145\003\045\115\169\147\248\117\201\179\248\095\182\244\132\012\022\210\153\161\089\122\135\147\180\023\168\122\124\063\039\173\032\145\100\078\070\195\161\051\073\154\159\148\194\162\081\202\236\113\141\093\203\230\249\163\235\123\184\122\089\145\039\199\102\217\062\176\200\159\061\167\155\095\222\209\205\007\159\211\207\127\191\044\161\216\152\242\249\078\131\129\143\013\116\166\118\159\108\192\125\167\113\019\167\177\197\018\084\023\217\178\169\151\161\161\046\146\196\241\212\193\049\154\241\210\033\052\153\179\159\237\144\000\079\045\054\025\095\061\012\195\121\191\196\042\162\138\168\065\088\094\134\174\156\106\211\161\077\151\198\027\068\057\214\132\249\004\169\077\002\049\166\167\031\055\057\077\104\013\071\143\158\230\244\153\105\146\133\057\006\251\202\100\093\035\058\143\236\234\218\136\213\157\056\133\037\073\037\069\038\009\021\171\166\075\018\174\250\023\051\128\197\094\098\144\181\146\102\193\107\043\187\171\229\246\166\055\035\028\052\005\030\207\166\036\035\092\126\197\014\214\175\027\022\117\078\206\186\251\165\134\011\231\170\180\206\135\204\126\083\085\086\022\013\207\094\001\036\245\118\034\086\039\209\137\102\033\199\204\065\064\154\014\061\118\012\117\049\136\165\016\194\021\151\172\039\012\077\139\100\245\092\017\147\241\184\102\009\020\073\146\112\239\003\143\177\088\105\208\072\034\030\221\123\130\036\113\045\019\253\155\029\078\149\245\093\033\155\123\155\094\004\103\205\046\022\212\071\107\125\191\090\223\052\008\210\102\214\029\186\178\133\076\249\167\082\241\042\099\069\097\130\159\191\036\098\036\103\121\247\093\051\236\095\084\126\243\218\001\174\029\204\131\042\253\097\200\123\182\151\121\247\069\142\098\084\005\227\032\105\128\139\179\027\003\155\032\058\007\073\021\009\139\176\048\069\119\084\039\031\090\166\102\023\008\010\005\070\134\007\151\032\101\075\055\199\083\192\019\083\013\022\171\013\149\036\086\057\092\081\121\100\074\165\150\066\175\027\242\104\127\208\126\136\064\124\176\235\232\012\156\089\064\023\103\033\042\098\123\186\097\242\024\015\063\114\144\125\251\079\210\104\052\089\062\208\071\177\016\241\205\020\128\002\052\154\018\076\207\016\226\080\109\144\104\157\038\011\212\237\036\141\129\009\049\023\085\175\058\241\238\158\002\223\226\048\223\252\013\185\202\032\169\023\171\045\081\046\075\126\042\042\001\079\154\060\099\038\143\072\008\214\114\222\230\081\010\185\176\037\164\059\182\244\153\226\096\207\228\030\100\224\065\038\221\201\139\225\166\085\121\122\164\234\213\121\090\083\219\026\165\043\128\047\061\110\153\207\182\026\195\233\049\032\065\093\131\114\201\200\240\242\190\204\119\150\111\065\188\237\160\054\048\055\095\229\209\189\199\032\237\245\191\231\209\131\186\176\080\091\002\137\158\003\038\165\104\087\151\053\108\237\139\124\005\077\154\164\038\129\071\120\090\105\211\154\114\075\045\045\074\017\065\115\006\122\173\096\104\059\234\206\115\201\181\219\122\088\086\014\121\235\109\083\220\059\169\252\202\085\003\220\048\148\243\214\033\062\028\222\101\133\159\186\120\128\183\093\232\008\154\019\092\058\052\201\203\054\204\019\053\043\144\056\164\063\135\020\235\224\154\152\098\009\146\026\165\124\017\035\134\167\015\030\227\244\201\083\020\011\057\232\208\226\029\171\003\248\219\221\051\009\106\010\222\095\059\060\131\219\055\230\051\083\085\193\249\138\035\169\167\073\112\010\228\084\228\130\110\180\219\160\181\024\041\118\033\061\069\180\049\203\011\175\089\197\235\095\253\028\102\103\023\009\194\144\192\218\214\245\090\022\067\134\120\027\161\121\234\012\193\241\067\162\204\202\098\105\074\042\027\102\136\111\170\072\244\094\039\221\191\039\058\248\062\115\222\192\011\025\253\086\012\240\140\040\208\145\096\157\177\206\092\146\102\172\036\153\153\237\113\137\172\053\130\191\169\138\201\177\219\088\042\056\072\106\116\119\091\046\220\185\017\035\210\234\012\211\065\231\255\036\030\212\142\083\046\165\041\085\101\231\064\129\093\003\021\110\155\104\162\018\182\186\074\102\132\152\033\005\222\062\019\220\212\044\058\117\028\193\161\046\102\211\198\017\214\173\027\089\034\085\036\187\150\112\014\210\144\153\036\007\014\157\096\239\222\019\226\163\161\170\007\014\142\113\102\124\134\238\238\226\082\014\206\044\179\054\141\016\025\097\107\073\016\215\084\117\062\161\094\011\254\066\234\090\157\099\125\138\112\085\017\107\210\242\075\001\171\062\252\144\104\106\191\027\176\033\187\039\148\183\157\168\114\124\178\198\255\121\086\047\175\024\201\101\237\079\201\162\013\170\190\061\112\119\088\229\165\027\027\252\194\085\043\168\213\029\187\015\077\051\150\012\066\003\220\169\083\224\028\241\193\083\036\011\007\057\053\212\077\181\214\228\248\241\083\036\213\058\198\044\221\235\206\221\019\096\110\161\201\161\187\198\193\150\096\165\133\093\067\200\098\063\244\006\233\066\136\055\087\247\205\138\230\004\182\119\131\181\104\111\128\109\044\162\245\069\052\012\105\186\000\040\178\098\184\159\192\160\083\115\243\178\102\205\010\172\053\036\173\020\154\054\230\152\029\245\185\227\044\172\057\076\116\109\141\226\229\134\096\107\130\029\082\036\007\058\035\218\124\210\045\111\060\158\108\003\158\254\103\049\064\164\118\153\192\150\052\121\182\069\032\146\002\210\041\192\142\160\156\048\145\220\139\037\017\015\024\175\095\183\130\011\118\172\195\105\182\002\180\145\145\111\077\248\153\178\232\068\231\059\001\000\025\202\089\158\179\210\240\141\051\053\156\011\211\248\023\029\200\080\102\018\041\056\193\157\026\135\197\249\052\035\044\228\252\109\107\089\214\095\076\061\222\165\220\152\101\033\103\146\191\229\131\163\028\059\062\206\212\076\003\140\239\219\051\061\091\099\114\114\150\077\027\071\178\125\094\218\019\234\044\238\090\063\080\148\114\216\096\062\209\118\179\220\236\226\053\077\083\139\013\244\226\179\043\211\139\171\015\134\121\103\054\142\041\230\154\052\163\028\071\038\114\228\226\010\063\117\073\129\215\175\045\017\116\138\010\205\098\045\202\039\014\206\240\196\196\002\191\126\205\026\054\020\067\022\011\240\163\023\230\248\141\199\028\205\083\021\056\115\024\194\200\079\106\169\077\113\249\165\231\083\046\021\136\085\232\233\235\195\026\131\115\174\253\088\154\185\076\094\075\029\056\060\206\225\127\188\011\214\000\203\183\161\125\214\215\000\004\248\066\033\147\070\169\151\229\084\242\006\077\107\058\196\025\152\172\162\181\042\012\015\227\172\101\104\245\032\087\095\183\147\102\156\200\222\167\014\243\220\235\047\093\178\160\045\204\172\165\013\149\174\245\021\074\191\157\195\118\249\077\075\078\010\213\187\161\249\096\066\252\160\133\167\201\083\211\093\124\011\056\244\025\077\032\081\046\068\117\088\005\167\105\162\097\122\213\022\077\042\162\014\195\065\041\234\017\009\210\133\113\108\088\059\196\064\095\009\117\046\195\073\052\075\105\249\022\244\127\054\237\100\204\158\073\247\148\253\148\151\172\041\179\174\220\004\167\029\208\146\118\072\117\205\158\001\057\049\006\113\003\072\176\166\193\202\145\126\172\177\075\047\214\182\160\058\026\051\102\067\230\132\056\081\030\219\119\130\090\035\086\140\085\196\080\173\053\057\113\114\138\086\133\205\051\221\124\135\117\180\177\059\096\121\177\146\154\004\029\203\232\020\170\042\089\033\142\216\244\245\038\062\181\056\073\019\153\146\006\151\014\077\243\179\207\082\070\203\117\066\093\228\039\046\050\252\228\182\126\242\045\102\106\223\135\049\194\173\199\231\249\200\035\167\120\251\005\171\104\206\204\243\240\161\083\148\140\240\218\205\061\172\237\022\244\240\036\090\153\037\088\057\074\110\231\122\214\110\044\115\213\085\091\000\152\156\153\038\087\140\058\016\139\206\108\242\182\138\123\226\116\133\073\233\067\070\250\178\084\012\065\085\100\222\033\143\046\034\179\009\026\040\172\206\163\203\067\143\224\197\105\063\168\137\038\004\067\200\178\085\132\170\108\092\095\212\243\054\245\051\059\187\192\196\248\004\171\071\007\091\241\076\057\075\102\248\219\136\113\011\147\036\135\067\042\031\207\051\247\030\088\120\003\212\222\097\209\063\044\097\239\042\019\142\247\096\171\249\237\251\071\204\055\141\119\125\019\031\064\046\080\164\152\014\083\083\201\112\246\204\238\199\059\197\013\009\216\035\033\179\070\016\028\198\052\216\185\115\003\249\092\142\108\240\035\089\031\244\111\139\238\151\108\101\075\248\103\251\224\020\182\116\071\092\051\212\132\184\222\042\068\111\057\212\217\183\157\064\165\001\099\071\064\027\168\058\186\187\067\046\189\116\059\198\216\054\181\159\165\150\050\148\067\091\222\181\178\088\169\115\215\221\079\168\139\125\116\023\077\168\084\106\060\244\200\001\146\172\077\125\059\220\211\209\018\050\053\069\128\161\016\086\119\075\187\252\049\187\174\053\072\159\069\114\070\082\137\034\218\084\180\238\208\070\154\038\145\044\114\237\202\057\222\119\067\031\139\083\085\038\199\078\241\166\077\085\126\106\091\055\221\214\248\037\200\108\198\244\170\135\231\171\124\224\193\035\188\108\115\063\027\075\202\167\246\060\069\061\109\068\094\008\029\221\243\085\120\124\204\015\230\235\095\070\156\036\236\216\058\204\005\219\086\225\146\038\231\111\091\195\181\087\094\208\210\110\103\039\254\165\049\059\061\150\047\107\252\162\103\043\219\134\197\103\067\250\103\162\146\160\199\166\097\190\145\057\246\030\077\110\128\212\124\205\114\048\220\069\180\106\004\025\232\035\062\062\198\236\222\135\164\049\191\192\194\252\130\046\206\206\083\204\119\006\092\059\041\036\219\060\195\212\223\157\096\238\141\083\240\179\001\225\039\187\040\060\209\071\105\177\143\002\061\068\148\128\136\132\120\115\190\026\244\127\219\012\240\148\093\133\248\057\173\070\178\153\125\180\230\249\181\064\041\131\082\049\001\015\139\149\134\088\084\013\253\125\093\092\123\229\249\088\155\117\145\122\102\042\063\155\224\191\005\087\180\067\048\041\117\229\141\225\121\107\203\148\108\195\211\099\043\014\176\052\098\098\166\023\144\137\113\223\113\077\133\117\107\071\217\182\117\149\239\057\153\157\092\219\150\075\071\088\170\067\130\043\179\011\021\206\076\054\064\114\045\042\080\141\056\116\100\156\102\051\110\157\228\172\176\216\146\219\239\010\003\206\239\179\160\105\174\126\189\227\009\003\241\051\175\179\231\064\124\138\068\030\112\053\046\095\054\199\251\175\239\230\248\092\194\007\031\089\224\181\091\243\252\175\011\123\233\053\217\210\152\037\186\011\224\228\204\002\175\220\060\192\143\108\095\065\041\016\126\248\234\237\092\186\126\005\179\014\254\240\177\057\030\159\142\161\087\129\038\046\095\162\121\250\052\043\007\123\040\228\114\044\214\026\092\121\209\014\046\218\190\057\237\084\119\206\035\001\080\079\028\007\171\010\125\121\212\057\100\172\134\204\037\190\178\165\047\132\107\086\192\138\066\011\234\021\049\240\120\005\125\104\026\230\099\226\039\246\209\056\244\008\234\028\238\248\083\116\185\073\138\081\072\179\217\148\101\253\061\244\246\116\161\042\173\189\057\155\025\093\181\137\121\100\138\242\153\002\081\179\140\161\136\146\135\116\244\170\017\131\069\156\244\198\171\138\215\231\214\127\219\012\144\039\138\004\054\166\111\250\234\163\182\042\106\045\181\065\057\069\078\158\204\090\252\169\176\122\116\132\045\235\071\112\089\107\143\111\065\252\157\170\205\026\115\246\030\250\103\238\196\076\059\086\226\178\129\028\107\074\117\095\137\212\137\164\180\212\129\096\078\079\066\101\214\191\161\009\043\134\074\244\247\020\218\039\237\240\237\206\097\190\014\248\113\247\169\026\007\038\029\146\213\021\224\071\054\077\077\087\180\222\136\191\057\011\119\080\078\032\112\213\202\028\197\160\150\154\053\168\004\169\199\146\248\140\077\178\220\158\172\018\046\174\179\185\123\142\247\093\215\079\236\044\191\116\239\036\207\093\155\227\157\219\187\200\199\141\150\150\234\092\199\140\229\046\029\233\231\007\206\027\033\111\032\031\228\088\081\046\051\211\104\242\127\030\152\226\143\246\132\084\203\125\152\145\046\149\160\168\244\015\106\119\190\193\011\095\176\139\048\008\120\240\169\163\220\245\216\193\182\050\236\124\170\012\024\016\168\038\112\100\049\015\038\130\217\088\245\142\147\240\216\172\047\135\068\161\203\162\129\073\163\223\105\245\111\092\133\034\062\077\099\226\056\218\172\019\148\251\096\102\146\238\082\064\169\144\103\174\082\167\111\089\063\249\092\244\012\102\079\059\054\083\059\060\070\253\238\199\048\228\048\146\195\138\033\203\143\204\120\037\161\162\178\053\238\042\220\204\230\111\155\001\044\210\015\178\066\196\027\255\178\052\244\151\094\094\197\097\229\176\041\114\210\004\173\075\238\216\190\134\254\254\242\082\066\127\006\002\233\012\040\052\027\077\238\191\255\017\022\022\022\219\176\226\055\129\075\061\125\011\171\138\001\047\090\019\032\090\063\123\139\060\006\234\020\061\122\028\087\155\071\052\006\173\178\101\211\048\249\124\238\172\015\063\243\161\233\106\199\010\223\152\016\230\202\027\001\219\014\002\137\227\204\153\009\201\160\080\057\091\211\045\009\118\040\066\194\234\162\165\020\198\208\099\053\139\232\138\145\118\006\071\062\109\091\040\158\064\250\237\044\063\125\097\068\079\160\252\204\087\143\051\226\154\188\105\084\249\216\071\254\158\099\167\198\125\126\126\026\035\105\038\142\195\167\166\104\196\177\015\220\101\117\013\128\136\101\050\134\095\186\123\130\223\189\019\042\218\141\052\129\227\199\193\085\176\083\139\148\106\167\117\205\242\034\224\232\043\231\116\113\126\193\015\132\095\218\134\160\237\152\033\140\087\019\078\204\138\119\092\138\001\172\239\069\086\149\065\192\214\019\086\157\169\176\246\209\035\012\253\227\093\092\178\112\136\231\174\056\202\027\094\060\195\219\174\083\046\154\155\085\091\153\199\228\115\216\068\225\204\024\097\020\097\172\225\201\131\199\057\255\130\109\228\050\024\093\150\018\131\164\068\213\060\122\082\057\053\161\190\053\096\078\133\080\141\152\022\010\230\091\239\058\130\173\038\176\107\146\045\223\054\003\136\202\006\148\222\078\148\125\233\013\120\141\208\192\178\087\002\230\211\129\201\133\066\192\115\111\184\136\163\199\199\120\224\161\199\105\075\227\165\097\214\078\018\055\198\112\228\232\105\126\242\221\239\231\206\059\030\245\154\224\044\234\060\199\138\018\071\036\240\130\209\060\253\161\207\177\201\228\114\150\199\096\154\049\156\026\003\141\081\133\098\033\226\202\203\182\017\088\067\135\002\248\166\078\121\026\082\096\190\145\240\072\037\064\134\055\182\106\015\189\042\048\178\184\216\160\082\109\046\185\187\115\002\099\045\104\203\208\099\133\110\147\164\169\205\248\180\229\186\210\106\150\085\020\031\009\139\019\114\167\079\243\174\029\017\175\088\219\203\239\223\055\193\109\159\121\156\173\071\030\103\238\196\113\174\191\250\018\054\173\091\141\182\001\043\030\061\053\205\023\031\059\074\211\037\041\195\165\043\162\048\213\140\249\133\007\102\248\224\254\110\106\221\253\126\055\199\023\225\216\017\008\034\146\217\026\101\137\041\230\067\212\041\155\087\013\115\195\101\059\091\177\148\014\062\238\120\046\225\137\253\227\114\234\150\099\194\092\034\228\084\056\191\007\029\201\161\019\013\046\156\153\229\119\146\251\248\096\241\111\249\235\157\095\226\147\151\127\130\143\237\248\032\127\112\222\111\240\190\157\095\212\023\031\255\026\201\211\015\208\149\212\025\062\061\075\078\022\216\177\125\020\167\142\071\247\236\167\043\159\107\065\113\157\106\168\211\052\149\163\039\041\214\107\024\028\202\034\190\099\130\143\006\167\041\193\184\048\145\096\157\138\020\227\245\167\127\188\240\140\142\240\057\047\026\216\100\032\239\007\215\181\002\190\210\169\090\068\160\046\005\246\098\136\213\065\210\164\024\197\108\222\048\204\035\079\028\096\106\114\134\075\046\218\129\235\192\199\151\098\156\041\148\006\220\187\251\041\030\126\100\138\143\254\205\173\092\119\253\133\020\010\233\004\241\165\033\064\105\237\068\058\095\106\071\111\142\011\250\022\248\218\233\024\194\168\237\005\026\065\102\043\232\153\049\252\248\084\075\185\084\096\213\202\101\044\029\157\122\238\109\117\046\178\136\048\217\128\019\141\000\205\089\144\056\067\037\020\177\044\086\029\051\115\021\017\017\063\203\050\227\084\109\175\081\118\066\167\194\080\041\199\154\030\195\129\133\068\200\007\016\059\213\169\004\250\034\037\167\062\096\148\128\062\114\132\235\204\017\222\184\249\042\238\060\081\231\243\095\155\101\205\216\009\094\254\214\235\185\246\178\141\132\054\092\018\172\152\168\054\184\237\240\056\207\191\096\003\165\092\068\086\035\131\042\179\177\227\055\030\153\225\067\123\115\052\040\249\070\091\137\032\167\038\112\051\167\176\093\093\228\214\246\113\195\005\087\176\114\100\025\138\018\133\017\065\168\025\044\252\140\135\010\236\059\056\205\226\201\042\178\205\120\004\072\082\166\062\188\192\101\155\102\120\209\043\079\147\107\124\025\077\022\112\213\069\116\114\002\233\079\072\142\031\148\230\019\035\170\205\152\171\231\067\134\031\248\002\159\181\011\220\244\252\075\112\073\204\225\067\071\184\254\154\011\206\181\191\164\189\099\174\222\032\222\243\004\097\082\071\124\177\179\116\132\102\211\145\106\010\005\135\025\017\008\116\052\119\165\148\248\019\102\159\129\222\207\146\126\170\235\072\187\100\102\173\113\058\208\087\124\149\131\101\194\022\057\104\195\180\167\014\148\138\017\197\098\200\220\066\133\222\190\110\159\211\210\129\026\060\147\049\217\136\019\238\217\189\151\074\195\112\199\189\079\242\196\019\071\048\178\228\150\150\184\000\217\034\040\194\064\104\120\214\202\016\035\094\202\047\169\015\056\051\135\046\204\225\235\083\235\012\015\022\024\030\234\059\171\002\108\169\224\062\107\021\000\184\127\162\206\137\106\014\211\183\220\183\250\214\004\073\157\232\185\249\010\199\199\038\082\233\208\166\246\037\137\113\045\209\037\148\067\203\150\161\208\167\037\052\005\002\043\244\132\105\047\029\252\044\223\147\139\044\123\236\017\222\252\162\085\156\137\019\254\247\159\061\198\236\231\239\224\127\253\248\229\060\235\202\045\132\214\044\033\254\070\028\243\249\199\014\178\113\089\023\231\013\117\167\215\247\011\094\087\229\247\030\159\226\143\246\008\117\083\246\177\129\186\067\038\018\228\196\036\160\226\146\130\232\147\251\229\134\093\043\164\152\207\177\119\223\001\246\062\113\160\157\198\255\140\235\163\056\231\152\234\239\131\171\054\120\236\063\203\241\168\039\112\102\129\219\191\113\134\221\123\123\153\255\122\145\249\159\063\197\220\207\029\033\153\091\192\141\199\204\252\210\227\044\222\177\095\122\116\129\215\212\079\178\115\122\015\082\063\225\003\114\137\210\211\091\098\213\232\242\206\165\059\139\249\004\055\051\079\178\231\009\177\126\218\160\072\214\153\042\205\187\148\172\210\057\016\164\128\106\172\043\112\238\025\145\160\037\212\118\192\172\064\097\029\233\204\238\014\059\182\003\153\084\028\134\039\141\229\176\001\063\236\042\100\215\069\059\025\025\233\227\154\043\119\114\237\149\187\124\004\175\101\150\060\179\036\169\084\106\060\181\255\008\024\229\232\201\113\062\243\185\059\058\146\173\218\102\074\203\025\106\113\129\098\005\094\188\186\192\170\066\021\226\164\109\094\037\010\039\207\064\179\006\056\072\022\217\185\099\053\067\131\221\075\114\245\179\223\150\056\055\075\222\022\246\077\213\089\108\128\233\043\033\065\216\194\191\068\044\181\122\034\135\143\156\233\128\161\160\019\035\063\155\203\034\129\141\033\200\124\019\234\169\221\150\039\213\193\006\025\111\226\190\124\023\175\185\174\159\011\047\089\205\255\247\059\143\113\207\199\030\224\053\055\044\227\251\094\190\211\199\047\196\046\097\046\085\184\114\245\016\055\108\024\034\171\088\083\117\056\133\079\030\157\231\015\030\049\044\186\030\104\184\020\050\022\152\173\170\030\220\167\132\121\181\219\175\214\192\076\081\076\252\124\229\207\126\225\110\238\184\251\049\172\177\089\173\221\051\030\077\007\103\194\016\070\187\193\197\200\076\019\022\018\008\005\179\107\144\167\214\111\229\221\119\108\229\235\223\248\097\154\247\221\136\116\175\071\206\244\019\191\079\041\124\053\228\098\013\216\156\204\177\057\158\038\118\085\143\014\027\056\122\242\012\091\118\108\097\205\170\229\094\219\118\122\032\105\128\079\068\104\078\076\163\199\143\098\091\072\134\039\250\108\248\164\000\022\147\034\107\170\212\233\073\078\039\203\254\073\006\136\036\020\065\134\178\076\244\054\106\221\169\094\124\087\215\227\002\243\128\184\024\092\141\139\206\095\075\095\087\023\027\070\071\024\234\239\091\186\251\157\116\209\001\039\157\062\061\195\177\177\058\216\028\074\196\087\190\254\024\099\039\039\090\249\061\075\072\053\115\041\082\014\113\192\166\082\200\021\125\053\159\032\007\105\161\135\162\167\143\067\115\001\112\088\011\087\094\182\153\124\062\108\017\233\018\188\094\218\015\218\073\181\149\036\225\072\205\059\121\206\024\084\034\210\104\149\008\086\226\088\153\156\154\065\196\176\184\088\229\243\095\184\157\106\173\118\022\055\181\207\039\192\080\222\018\074\146\153\107\190\219\067\077\197\086\084\244\206\039\088\030\044\112\195\171\047\224\195\143\085\248\242\035\049\091\159\179\142\055\188\225\114\111\159\159\029\175\064\200\069\017\155\135\007\040\004\157\105\234\202\253\083\085\126\229\190\010\019\245\110\047\160\102\213\195\054\033\152\168\042\084\198\016\109\224\186\203\172\188\114\051\235\182\172\160\082\169\240\224\158\253\216\032\108\243\242\051\068\105\140\008\199\230\235\220\063\230\032\151\243\253\137\238\056\010\143\079\120\115\111\101\129\198\214\030\125\104\245\042\125\255\101\047\226\043\047\120\059\250\156\183\082\253\220\038\226\191\053\228\154\017\215\071\037\174\013\019\038\181\202\147\174\070\185\183\135\229\067\203\152\156\156\101\237\232\032\229\098\097\009\209\100\124\144\121\164\122\106\156\096\097\190\221\150\181\227\006\013\045\125\128\105\008\058\015\096\139\166\041\203\159\137\001\206\242\001\108\128\208\047\109\005\152\174\131\074\059\026\224\080\049\108\021\203\091\138\037\254\188\086\099\054\104\178\114\164\203\155\061\073\071\097\119\103\181\213\089\068\097\140\097\255\129\049\198\078\047\034\065\014\113\001\143\236\061\193\055\238\124\132\031\248\254\027\073\146\164\253\228\170\075\021\073\106\138\023\003\225\166\245\093\124\246\148\243\029\061\196\033\149\058\238\244\073\084\019\048\150\048\202\235\200\112\111\203\237\080\206\034\246\103\008\000\024\224\196\066\131\221\199\234\160\061\152\168\012\165\065\092\101\060\117\176\124\218\247\236\244\180\023\048\113\194\215\238\125\136\157\187\182\178\170\080\160\157\041\155\158\058\189\249\225\162\144\043\054\104\180\018\248\196\059\194\123\142\195\209\113\026\047\187\130\247\079\150\120\248\222\057\114\091\007\121\215\235\119\112\201\214\110\226\036\237\028\149\158\180\211\025\092\154\114\238\056\081\075\248\213\221\243\060\057\219\007\217\124\223\126\139\216\052\232\049\062\141\214\106\126\246\239\083\123\184\226\234\053\172\089\217\071\125\177\070\020\041\155\055\172\164\181\070\169\020\092\146\059\037\194\145\211\243\028\125\106\026\250\034\242\081\014\086\196\116\229\039\232\041\058\048\202\080\111\072\101\094\152\173\045\242\245\117\049\187\122\182\051\114\049\212\103\086\081\157\174\208\044\012\176\106\124\156\074\080\096\126\182\194\011\158\179\131\209\145\101\156\058\115\154\229\003\189\075\208\180\108\157\090\150\165\083\226\167\143\096\022\171\109\138\200\238\181\237\042\138\010\072\195\226\198\081\201\073\020\116\127\027\012\032\074\014\165\187\109\250\211\170\251\107\213\160\035\140\219\028\167\220\002\047\210\110\190\234\018\092\127\153\045\155\215\044\149\024\103\019\109\139\141\219\239\031\059\049\073\181\214\192\079\101\086\042\213\038\127\247\169\059\185\233\133\087\082\046\229\151\004\097\058\234\079\082\152\067\016\017\189\126\164\040\219\250\230\184\127\182\128\036\130\076\205\226\166\039\080\019\128\038\218\211\091\148\229\043\006\151\056\085\154\113\180\102\207\216\185\224\254\143\099\243\077\078\206\005\080\052\216\065\011\057\067\130\111\232\229\124\085\057\245\122\147\056\078\052\010\003\138\229\156\156\157\089\221\249\236\170\080\046\069\090\232\134\249\009\017\105\056\180\075\144\133\005\220\253\119\144\219\185\137\185\077\171\248\198\093\227\200\167\190\204\027\095\181\150\087\111\218\228\103\168\117\192\154\103\201\145\022\155\041\142\170\042\191\255\232\028\095\120\060\132\105\069\086\056\180\203\032\057\207\112\166\033\232\177\049\052\174\099\250\055\146\156\124\146\225\169\038\057\185\140\160\080\224\109\111\186\153\205\027\086\183\139\080\068\090\191\103\075\163\170\244\230\012\047\218\172\044\091\185\192\229\171\034\010\047\026\097\052\167\044\043\121\051\177\156\179\082\175\057\212\149\040\134\195\116\091\033\112\023\082\122\253\015\145\052\154\116\091\195\015\205\087\008\140\225\138\070\147\114\079\153\040\178\092\122\225\054\076\154\127\212\009\037\119\198\056\104\198\212\238\127\156\168\217\192\207\084\123\038\105\150\214\197\054\133\228\040\072\128\053\195\012\254\147\012\096\196\020\064\138\162\120\071\162\035\159\205\155\105\222\174\058\041\150\007\213\209\156\061\205\188\088\182\109\094\205\166\013\043\210\220\113\089\114\043\223\236\104\198\049\251\158\026\035\073\140\111\023\136\130\045\112\215\238\003\060\250\248\033\174\186\098\155\047\030\063\247\232\096\123\145\149\005\203\139\215\042\015\220\063\011\249\126\204\212\188\186\234\130\055\042\147\042\235\215\014\179\126\205\112\103\101\145\138\044\241\234\207\117\180\112\236\093\112\044\230\187\252\244\201\208\064\020\122\116\217\100\179\082\235\212\234\074\146\036\228\162\128\215\221\252\066\150\015\246\183\164\255\217\011\160\040\003\069\043\067\101\195\153\227\070\181\025\139\036\049\220\249\056\151\108\008\185\240\071\215\240\183\135\103\153\253\242\087\216\236\158\230\039\094\124\035\189\145\037\113\174\147\249\059\181\096\091\056\164\204\252\217\163\139\252\217\019\134\036\236\130\092\226\115\242\241\133\248\002\152\185\186\234\137\003\160\053\137\054\111\033\062\080\101\197\208\050\159\030\162\142\043\047\059\223\059\203\029\115\016\150\056\245\002\137\083\221\181\186\159\015\173\234\150\064\032\020\211\006\046\180\205\236\173\246\232\103\101\194\216\098\001\011\244\117\251\120\081\119\170\098\084\149\048\012\150\062\168\046\125\088\017\033\094\168\210\060\112\152\098\007\233\139\102\115\053\219\176\037\128\033\036\121\090\132\166\017\059\244\109\248\000\014\202\162\154\147\086\067\101\015\048\181\215\218\175\228\132\201\049\111\138\080\092\198\156\038\236\220\182\150\101\253\189\075\028\216\037\120\254\089\076\042\008\139\139\013\158\124\242\088\154\095\131\239\052\097\066\206\140\047\240\247\159\185\221\059\209\029\040\210\185\092\160\076\044\086\088\168\053\120\254\138\028\163\197\134\151\114\083\115\104\220\076\067\033\078\046\060\127\061\253\189\165\022\002\116\014\086\127\246\223\170\036\042\060\049\229\210\222\082\105\169\162\001\146\024\147\235\199\020\086\130\228\152\095\104\018\199\137\132\065\032\155\215\175\038\010\219\182\248\089\241\057\085\096\200\192\136\091\132\062\007\253\006\217\253\036\133\035\123\120\199\155\046\226\061\023\117\179\250\214\207\016\062\113\023\111\253\241\235\216\182\121\144\196\117\076\089\151\103\088\211\142\044\195\199\231\099\126\243\129\038\083\205\046\164\219\034\107\115\072\222\144\213\021\107\003\220\225\113\116\252\008\166\216\171\174\212\199\232\250\053\092\243\236\139\201\250\198\123\063\218\044\093\247\014\095\032\107\135\100\064\010\098\008\241\113\021\231\020\231\058\050\082\150\124\053\253\127\171\230\052\245\048\083\149\236\211\045\218\066\163\019\209\091\178\063\233\067\039\083\051\112\226\020\214\119\165\093\066\032\154\221\165\111\062\169\134\016\119\204\226\166\005\041\235\051\118\139\091\010\131\170\118\251\090\158\150\081\169\162\089\249\163\095\166\068\044\135\008\249\170\088\062\152\052\153\177\005\242\249\002\198\158\155\087\247\173\034\077\051\179\243\028\027\155\036\075\131\020\009\145\020\098\189\229\235\123\057\112\232\100\187\151\210\057\161\064\191\247\119\158\152\228\195\143\028\103\107\079\158\027\214\150\009\053\065\079\028\131\164\130\031\115\100\089\214\223\141\181\045\044\118\201\218\102\207\213\102\041\255\194\116\083\121\116\010\144\000\081\191\185\090\232\067\037\071\113\199\165\068\203\071\064\149\090\163\129\055\197\012\046\105\111\112\235\054\151\198\002\177\098\200\025\005\227\091\253\185\121\199\165\175\220\201\013\215\172\066\079\077\051\123\223\110\094\246\220\173\250\067\055\095\209\049\163\076\091\189\184\058\098\125\075\214\114\062\113\252\206\195\011\060\116\058\151\045\142\146\105\240\004\095\143\108\128\185\073\116\113\006\041\117\033\081\196\142\213\121\054\175\238\039\073\018\226\184\121\078\080\189\227\254\151\254\148\148\013\210\222\128\109\201\210\241\133\206\221\111\091\084\231\154\111\029\204\117\054\096\120\014\056\097\132\228\244\036\225\212\028\182\227\147\157\065\065\077\019\229\090\187\123\034\160\241\136\067\034\202\099\047\043\159\211\011\215\044\253\067\202\064\144\202\003\109\173\182\120\226\007\180\129\229\105\034\142\006\061\220\067\009\151\235\097\205\218\209\180\106\224\092\204\179\229\068\117\072\006\001\078\087\018\038\107\033\152\008\049\070\053\045\151\054\054\199\222\039\078\241\233\207\220\121\150\046\233\088\100\060\220\183\101\168\159\187\079\045\050\094\073\184\121\077\068\095\101\154\228\228\081\017\215\016\156\147\092\036\108\088\055\226\027\241\178\036\250\155\209\212\082\055\069\124\177\255\116\045\230\232\076\156\078\078\081\052\050\072\255\000\096\253\128\012\087\003\215\160\090\093\192\169\111\232\121\251\055\238\103\108\236\076\187\166\183\147\106\210\151\130\064\116\176\215\042\073\085\136\029\114\213\086\006\046\089\131\214\023\249\211\063\255\060\097\216\228\093\255\237\185\210\223\093\056\187\104\103\169\230\058\043\194\254\143\199\022\249\212\129\000\162\066\043\080\168\234\187\080\232\129\058\204\059\140\021\204\252\188\168\138\152\254\101\018\087\206\208\165\167\136\172\097\114\118\145\079\124\254\054\026\205\102\007\151\181\175\113\174\002\238\088\185\179\208\174\022\179\118\126\224\108\170\110\237\064\155\248\207\094\178\103\114\132\085\149\120\255\081\130\133\197\078\146\079\175\219\214\002\046\109\131\045\098\213\084\035\173\221\161\184\025\041\151\110\074\190\053\003\056\213\162\250\084\037\032\203\178\077\187\030\165\023\090\148\136\039\140\193\073\014\200\049\050\050\204\181\215\092\112\086\228\086\059\096\203\165\139\152\090\165\156\137\186\088\092\123\041\152\040\085\173\190\205\058\018\209\116\033\159\249\199\123\024\059\057\213\129\005\119\024\152\234\163\171\107\202\017\171\122\011\250\165\195\083\122\221\080\142\027\227\131\036\227\135\080\099\081\023\211\223\005\219\207\027\109\145\075\086\078\215\177\117\029\098\164\189\169\071\023\027\204\054\037\029\137\100\032\192\059\213\038\196\137\034\185\000\036\160\153\024\156\083\018\151\112\239\131\079\048\057\189\184\116\244\210\089\042\048\000\233\023\223\159\084\187\018\134\215\055\120\205\206\094\062\250\177\111\240\039\127\246\041\222\244\134\027\185\116\215\006\095\076\244\076\018\165\147\150\210\053\057\184\216\224\119\030\090\100\038\041\096\162\000\099\109\218\072\058\005\048\066\129\000\076\146\192\196\020\136\197\104\164\122\240\017\045\229\106\160\142\040\012\088\183\102\020\107\131\165\059\117\022\163\181\086\074\121\006\105\247\012\250\126\073\207\165\165\036\222\169\040\206\213\012\075\249\044\179\237\053\113\212\159\216\079\208\104\166\026\232\156\143\167\172\224\219\067\042\130\165\064\243\110\075\253\046\194\238\171\139\231\092\230\172\179\072\094\058\202\031\178\188\031\031\024\083\001\149\089\019\113\074\210\112\188\171\051\058\082\100\229\112\127\187\121\109\134\026\156\037\054\206\126\200\113\039\052\047\185\026\211\059\236\179\058\069\016\241\211\228\196\004\060\244\232\009\190\118\219\195\237\246\035\029\112\104\182\114\005\043\188\120\195\032\247\156\152\166\026\199\122\117\079\141\192\045\248\128\145\107\178\114\184\155\149\043\250\165\029\210\238\108\214\244\204\135\042\060\050\094\215\217\166\081\201\091\197\055\216\066\115\037\176\121\036\086\223\028\204\068\204\045\038\076\205\087\211\132\180\179\159\089\206\113\176\141\064\112\124\022\169\058\242\193\060\111\063\095\025\154\026\231\119\255\232\139\108\223\190\133\087\189\236\106\172\175\131\149\172\241\198\018\137\120\150\141\210\116\142\191\216\055\207\253\039\243\160\022\231\020\029\139\225\120\163\221\075\116\109\008\061\022\230\170\184\051\039\017\003\141\067\143\195\201\003\108\059\111\021\129\021\186\075\069\174\216\117\158\111\129\146\145\245\051\004\245\178\240\076\010\202\073\182\094\045\027\237\153\048\139\206\236\219\014\251\094\206\126\166\111\178\043\105\191\038\047\239\171\013\056\120\220\143\144\104\125\169\173\101\028\157\101\125\226\187\229\139\037\152\204\177\248\009\167\011\183\214\206\057\255\018\006\176\098\114\103\039\038\251\135\205\064\080\203\033\027\113\170\085\043\042\044\235\043\082\046\068\075\188\239\115\003\040\178\132\056\018\132\167\103\235\052\150\247\034\091\182\165\110\085\218\182\067\021\049\150\090\035\226\111\063\113\027\051\051\139\075\076\203\182\065\164\056\021\046\028\234\194\216\128\063\127\236\052\215\093\183\067\047\189\114\131\146\120\219\124\096\089\031\229\098\148\245\024\058\155\060\151\222\106\186\142\117\167\236\153\001\013\139\126\142\022\032\137\085\083\044\171\024\213\234\083\007\169\158\154\007\017\102\102\170\076\077\087\048\070\136\027\013\234\213\142\005\126\134\100\026\069\112\135\078\160\143\030\226\185\035\001\175\024\180\124\232\131\159\099\118\114\145\119\190\253\102\214\173\026\076\251\021\157\117\159\231\090\013\024\017\238\155\108\240\023\079\008\046\044\183\166\233\168\115\089\155\072\095\156\018\248\182\046\193\108\005\089\056\009\110\001\173\079\203\064\175\145\043\046\217\236\039\234\208\002\252\218\028\219\089\184\243\205\068\198\089\060\114\022\150\112\150\051\220\254\236\051\025\203\122\150\182\233\084\024\045\031\217\197\104\161\074\211\086\072\180\217\150\245\045\226\087\080\239\182\186\014\254\009\146\002\250\104\081\159\248\249\197\115\088\244\028\061\178\212\238\238\068\224\004\039\033\143\097\153\073\147\078\017\067\111\111\047\065\104\207\250\254\217\039\093\170\246\026\137\227\240\084\029\013\045\122\201\101\072\223\040\062\199\008\016\035\066\064\032\150\123\119\239\231\161\061\007\219\089\162\029\094\107\150\003\218\019\090\185\126\085\191\124\116\207\004\081\087\183\188\243\141\207\150\082\161\161\104\141\101\203\007\008\162\232\172\157\253\038\076\208\097\143\206\213\241\173\213\211\182\013\058\239\208\138\207\050\116\245\025\255\089\019\080\169\059\234\245\006\042\066\083\029\137\166\173\082\058\068\101\231\230\058\021\170\213\025\056\188\159\229\165\060\031\255\212\253\124\252\099\095\230\133\055\238\224\197\207\191\184\157\060\216\065\060\231\026\225\254\157\005\167\252\201\019\085\142\085\202\152\057\227\203\040\001\086\132\200\104\212\030\125\146\014\168\112\199\199\113\245\121\076\190\135\160\119\148\092\224\232\233\042\208\209\240\099\233\205\118\152\042\103\189\180\132\144\165\099\079\254\169\227\108\112\231\236\075\046\073\059\062\103\159\018\076\209\208\255\063\158\139\249\239\187\168\109\128\186\173\147\104\141\216\045\210\112\085\098\173\209\212\026\013\173\208\212\005\154\058\079\172\115\036\090\067\085\037\104\247\121\108\029\075\226\000\190\077\077\167\255\161\154\150\024\136\002\021\019\112\208\228\136\037\231\165\182\137\217\176\126\132\048\012\124\075\113\164\173\178\058\089\092\059\023\076\168\054\019\078\204\058\063\078\104\221\040\178\225\124\209\007\078\165\100\237\163\205\014\101\114\070\249\232\199\190\193\149\151\111\037\023\069\045\073\213\150\138\130\170\227\234\145\018\159\204\009\007\015\079\112\195\213\219\184\246\242\245\124\241\171\143\178\253\188\213\228\162\000\231\218\059\216\250\238\051\096\235\162\048\157\040\227\077\011\198\122\112\217\057\180\104\160\059\068\016\076\100\180\107\195\058\153\221\243\056\141\218\034\139\011\213\116\104\134\193\185\103\154\217\212\190\138\053\066\079\079\014\187\101\128\191\123\176\074\252\161\007\233\046\247\240\150\031\123\062\229\082\216\042\025\078\137\097\137\189\039\029\020\039\170\124\249\248\002\095\060\036\208\176\232\241\026\178\042\066\243\001\088\081\172\034\137\008\013\069\243\138\198\130\155\060\133\054\235\042\043\047\150\096\104\061\114\242\243\180\019\094\104\115\093\199\061\183\182\176\115\209\206\218\215\246\013\046\061\197\146\181\149\022\132\218\098\154\103\182\152\206\134\052\059\222\081\033\033\096\113\244\060\074\063\113\051\230\185\007\169\127\099\047\201\137\199\160\089\193\213\107\196\141\006\046\113\136\073\135\240\229\240\193\112\171\228\115\034\203\038\011\240\119\075\007\202\047\077\133\080\173\119\216\010\218\038\103\111\115\085\196\234\097\009\178\072\146\004\054\102\245\170\001\140\017\063\223\121\073\116\070\151\252\073\007\106\091\073\148\025\231\123\206\184\156\096\207\223\009\143\239\134\218\084\106\046\165\077\088\076\196\173\119\062\206\254\003\099\236\216\190\174\029\160\105\237\151\167\145\205\189\005\158\157\204\202\031\255\198\045\250\225\223\127\019\055\191\236\106\185\237\027\251\088\057\088\078\227\001\103\133\084\058\213\109\171\011\132\098\068\120\100\182\193\190\217\196\247\206\207\011\026\168\031\099\084\052\040\009\038\140\009\087\245\192\035\134\184\025\083\089\172\248\002\020\009\153\095\172\119\060\176\158\069\016\094\199\141\110\024\160\111\070\153\249\210\045\196\007\246\115\243\107\174\228\210\139\054\145\065\254\162\029\100\214\233\162\107\038\032\149\233\216\241\167\143\215\153\108\244\032\101\011\155\115\144\183\109\042\068\096\214\161\147\013\088\147\246\092\095\152\001\012\218\213\165\141\066\094\086\173\025\166\175\183\156\174\245\051\192\171\169\064\104\153\095\233\250\072\006\041\119\180\199\001\124\107\071\073\063\179\100\022\068\039\125\165\207\136\224\156\107\053\221\234\004\052\207\054\171\058\037\192\163\103\106\252\210\023\022\089\211\127\001\047\091\127\001\087\189\240\060\130\197\008\059\124\010\242\071\065\103\241\003\022\051\150\001\141\029\090\115\184\121\137\205\167\194\115\120\110\041\003\136\086\083\131\185\243\030\068\082\185\124\070\034\142\073\054\112\087\180\088\200\051\178\124\153\156\131\099\101\065\228\179\031\046\253\235\116\221\049\021\167\237\201\147\004\214\175\068\086\159\143\062\121\007\126\118\040\030\173\048\134\195\199\103\248\244\103\239\097\251\121\107\179\155\105\047\100\250\211\136\112\227\174\085\124\252\143\062\046\247\221\183\151\027\159\189\139\029\091\251\040\228\035\077\051\228\218\054\093\039\035\100\220\157\158\214\001\123\206\084\153\089\052\062\131\050\023\136\004\070\005\176\185\064\018\227\112\046\161\161\128\250\102\091\113\211\219\162\034\194\204\220\194\018\226\239\220\060\080\018\023\115\229\229\027\248\241\202\001\126\227\067\095\096\100\185\240\214\031\123\062\093\165\034\113\146\060\051\228\216\185\142\233\121\062\243\228\002\119\062\153\131\174\212\067\047\024\063\239\216\207\035\022\066\065\075\130\004\033\228\012\058\211\192\077\205\130\083\076\101\129\164\182\151\157\055\044\167\191\175\220\114\098\229\236\197\105\163\120\045\232\127\114\114\086\078\158\153\193\006\001\073\051\038\142\019\084\019\242\133\060\131\131\125\116\117\229\168\044\054\057\057\054\073\179\025\167\223\215\116\048\160\035\113\074\163\153\176\111\223\126\118\238\088\199\197\023\109\235\120\206\014\237\162\231\050\164\032\060\058\227\248\194\220\058\226\073\225\051\199\018\126\109\058\207\243\191\252\052\097\239\044\050\098\160\032\234\034\080\017\209\006\184\170\067\027\136\140\003\139\026\215\022\235\255\004\003\032\085\032\029\114\212\190\176\164\216\242\049\019\048\158\166\003\043\066\169\152\103\249\080\119\091\087\235\185\018\118\009\181\165\118\241\129\249\152\169\154\164\237\186\193\245\230\008\046\190\136\248\224\195\208\156\242\137\095\006\080\135\035\199\103\191\240\008\175\251\129\027\088\179\102\208\155\051\075\130\098\130\075\028\091\055\173\096\243\230\229\252\253\167\239\224\055\126\109\007\187\118\174\100\112\176\251\153\000\054\241\145\066\109\009\169\140\000\098\117\236\159\108\162\174\228\123\105\090\032\118\130\181\062\076\033\002\038\039\065\080\004\155\199\213\154\084\043\053\004\195\064\217\210\093\008\091\058\115\041\017\107\075\180\175\236\041\113\240\158\061\052\231\167\121\245\235\095\192\133\231\175\193\105\114\118\210\153\180\004\168\208\026\238\045\040\071\171\049\127\246\104\157\133\197\046\164\071\211\129\104\190\012\148\067\013\095\109\182\046\015\057\208\188\069\172\096\042\053\220\244\036\000\201\241\253\136\027\103\219\198\087\016\006\182\213\226\241\028\203\070\091\102\152\100\166\235\095\125\244\075\250\254\063\250\156\216\092\047\113\173\066\018\055\080\028\133\124\145\053\027\086\179\124\176\192\228\153\121\014\060\237\219\027\162\177\015\076\137\065\137\081\181\056\066\166\167\199\245\231\126\230\102\185\244\146\237\196\205\152\122\189\065\161\144\123\102\141\145\238\115\130\099\223\156\035\142\074\016\006\028\109\192\223\078\229\185\230\228\149\012\221\117\016\229\000\154\146\179\239\149\224\103\101\025\172\026\012\137\149\106\117\235\220\082\132\225\108\006\112\154\204\161\065\220\106\185\070\091\018\056\012\199\009\089\076\237\093\085\071\161\016\072\177\208\110\129\248\077\132\087\199\002\251\121\110\007\230\154\084\099\235\187\033\088\131\034\234\054\173\194\012\142\138\059\049\221\082\147\136\197\008\060\186\239\008\183\223\249\040\175\095\251\156\115\047\032\222\178\207\229\034\158\119\227\021\188\239\125\031\231\208\161\147\188\228\037\207\098\243\166\081\175\102\083\020\180\005\166\180\168\075\219\080\165\042\245\004\102\146\192\079\178\012\240\131\253\012\160\049\137\026\144\000\076\128\132\017\098\242\056\076\154\204\167\188\226\037\207\166\187\187\156\214\065\116\114\091\251\055\107\045\099\071\079\112\231\173\187\217\184\097\005\063\240\170\235\136\002\063\075\121\233\138\045\249\179\085\153\171\170\124\252\233\121\238\157\203\249\142\011\086\090\205\152\081\252\024\166\148\091\052\027\146\131\096\022\022\113\181\089\160\142\214\038\037\010\023\025\030\232\098\073\160\074\245\028\232\122\137\098\087\229\204\084\077\078\156\172\131\157\073\161\102\188\145\173\049\071\078\236\039\157\216\209\010\060\250\187\079\219\201\032\128\065\117\145\013\107\150\203\243\111\188\028\017\101\223\147\135\217\125\255\035\188\254\135\094\234\161\149\111\018\071\156\109\058\030\062\217\128\137\130\143\109\148\045\057\242\228\194\229\004\118\020\151\012\163\098\196\016\103\109\197\082\039\054\203\223\117\051\027\031\095\072\206\166\209\165\145\096\177\179\034\082\163\197\139\153\211\169\196\098\057\038\001\013\009\252\141\037\053\006\250\139\116\117\149\206\217\240\103\194\092\050\193\216\116\202\211\179\137\119\128\189\083\238\147\029\151\021\145\029\059\145\044\239\062\253\079\085\168\055\132\079\254\195\221\076\207\084\218\129\166\078\206\074\095\120\238\013\023\049\208\223\205\071\062\250\053\189\250\178\093\012\045\235\241\054\174\255\092\011\237\107\221\083\231\169\196\048\217\072\120\122\209\039\190\121\137\000\084\028\036\042\018\089\017\027\010\146\057\252\014\069\090\102\192\154\181\043\233\235\235\161\173\006\207\229\002\069\169\045\086\169\206\158\230\005\055\158\199\069\187\054\165\012\234\255\059\167\011\066\007\037\138\040\079\207\055\248\232\211\142\196\150\125\028\168\154\192\209\042\230\255\111\239\191\227\044\187\174\050\127\248\187\246\009\055\085\014\093\093\157\163\186\149\115\180\108\201\017\103\131\113\002\227\025\060\216\192\144\007\006\134\248\155\025\024\024\134\248\050\006\140\205\000\227\136\193\006\227\036\089\150\108\203\086\178\178\212\173\086\231\220\085\093\185\234\086\221\120\194\094\239\031\251\156\091\183\091\050\056\129\012\227\237\143\228\238\170\210\061\167\206\089\107\239\181\158\245\172\103\213\173\107\168\223\089\068\118\150\193\239\026\139\042\160\211\211\208\094\001\016\077\235\012\246\023\217\186\101\125\078\208\129\213\074\231\057\135\107\230\067\154\191\075\099\060\240\179\217\112\128\152\000\049\033\226\005\024\223\199\120\062\198\011\016\099\192\248\184\129\104\057\085\194\021\015\177\041\215\092\181\153\043\046\221\014\024\062\255\165\071\216\127\240\148\203\163\242\043\203\185\118\100\128\197\102\194\177\153\216\217\076\232\166\172\142\198\130\159\150\081\198\016\169\228\185\054\142\007\228\117\009\127\027\084\100\153\103\089\231\056\128\008\053\132\058\116\207\154\206\012\023\159\121\241\036\021\113\030\109\099\217\176\097\152\190\190\202\057\250\133\231\102\155\207\052\130\182\085\166\235\214\053\106\248\226\186\012\019\197\122\022\123\241\110\232\031\239\168\178\185\023\099\020\019\232\131\143\156\096\223\254\211\093\109\250\093\215\200\118\199\241\241\033\222\250\214\151\243\127\223\127\167\188\239\125\183\159\115\055\025\026\232\092\161\035\055\035\157\131\065\128\233\102\202\217\090\038\054\148\135\090\034\110\018\073\224\185\121\104\054\037\141\019\167\114\044\033\098\124\004\211\145\035\236\134\048\059\207\227\028\152\209\178\126\172\151\055\191\254\150\172\232\037\124\149\003\244\028\145\173\084\149\191\057\210\224\169\197\162\226\025\119\181\133\008\125\186\138\206\100\133\175\080\160\224\028\134\056\251\029\162\020\102\103\193\198\121\199\148\142\142\012\232\218\209\126\177\122\190\189\159\119\027\171\120\179\058\236\073\157\194\180\024\084\002\048\065\199\123\213\090\213\212\098\083\139\090\001\245\001\015\210\084\017\079\049\126\118\181\002\065\080\194\100\212\134\249\249\229\236\212\236\148\214\158\065\042\000\088\104\167\172\036\158\211\028\234\243\080\079\220\225\066\136\106\063\074\031\066\232\058\193\232\238\199\021\020\107\099\105\047\060\155\003\156\019\002\169\208\068\089\198\181\026\235\170\135\040\077\060\166\243\120\067\092\087\216\150\141\163\090\040\248\217\243\089\189\217\175\134\009\139\064\035\177\204\182\020\242\081\135\038\179\115\085\116\221\008\102\219\037\232\147\103\065\211\206\174\104\036\100\110\177\197\223\125\252\030\174\191\102\167\019\109\061\103\043\119\255\018\017\110\188\113\023\035\131\037\078\156\152\005\053\218\049\249\174\031\059\231\046\187\076\224\240\178\165\218\200\232\000\006\197\019\164\098\032\048\034\065\214\146\152\052\177\081\003\180\237\030\175\241\206\113\200\103\020\120\232\224\002\168\194\232\200\000\063\251\083\223\199\149\151\111\239\020\189\186\249\082\207\048\064\113\105\252\254\106\204\071\014\090\108\092\116\134\029\026\101\040\020\046\031\130\033\191\019\210\169\130\084\173\155\200\190\037\004\095\097\126\014\205\242\012\048\108\217\058\046\125\189\229\014\222\113\014\096\241\172\073\168\067\132\027\237\038\120\030\020\134\080\045\032\226\033\166\233\154\143\194\018\132\021\076\169\008\097\063\166\088\070\154\022\211\087\033\061\123\140\116\106\063\138\104\161\167\034\087\094\181\011\207\192\242\114\141\003\251\079\240\188\155\174\112\137\117\186\186\237\158\255\028\247\047\182\088\146\050\004\030\096\073\045\156\016\203\114\169\072\127\184\014\162\113\224\132\003\051\180\141\085\139\138\138\197\106\226\183\082\187\182\053\199\233\127\194\001\018\147\198\190\154\121\093\221\025\058\127\088\017\225\108\119\068\107\124\029\025\238\021\207\228\195\255\190\074\225\176\019\191\186\007\090\077\148\197\036\163\013\167\186\058\187\074\128\094\131\092\114\033\118\223\189\208\094\194\120\126\014\000\138\085\225\011\119\239\227\248\137\025\118\108\095\075\119\046\156\047\107\149\011\118\174\231\071\223\241\106\154\205\022\154\205\175\092\133\242\086\067\177\243\223\184\042\156\169\070\068\077\223\057\101\054\163\171\195\165\015\003\119\228\219\054\190\113\073\161\106\138\077\147\103\060\212\175\182\001\168\042\027\055\174\225\173\223\255\010\158\057\150\224\171\021\017\161\173\202\223\028\109\114\104\185\012\211\214\077\190\222\228\038\178\203\122\111\213\187\016\021\163\136\039\162\005\131\250\130\052\099\116\105\105\245\156\177\109\182\110\028\160\084\012\242\227\170\027\171\144\243\247\133\252\059\177\085\106\151\094\007\063\112\057\065\101\013\052\020\181\034\244\026\172\167\074\169\040\166\088\065\074\001\169\100\039\226\254\101\188\209\050\124\252\195\168\077\241\215\095\042\227\195\030\047\127\233\053\024\227\242\182\031\249\225\239\102\124\237\240\051\042\224\093\254\143\021\120\122\078\137\226\000\252\020\196\194\108\202\209\169\136\147\189\001\235\043\035\152\120\008\116\032\083\147\139\176\098\093\050\172\041\241\104\051\241\111\049\243\124\240\159\112\128\182\214\210\080\007\206\066\046\179\157\215\091\013\139\018\050\047\249\153\232\129\241\041\020\195\238\059\237\216\254\057\136\130\174\030\070\006\097\170\158\176\208\052\157\254\221\012\078\086\017\065\141\010\023\110\198\091\183\147\244\216\035\029\142\137\160\120\126\200\145\099\139\124\226\083\015\240\179\063\253\221\171\149\161\243\098\046\207\051\188\243\071\095\067\187\021\229\183\228\254\117\062\044\125\158\247\180\173\229\080\181\013\133\208\025\086\062\080\069\064\082\072\235\217\181\162\038\209\153\169\236\114\062\105\098\181\195\047\114\021\067\057\255\112\058\231\020\232\012\249\061\007\202\234\036\226\122\222\237\009\041\143\047\069\188\255\128\197\250\069\055\144\090\053\155\082\155\065\075\109\139\156\104\059\228\106\067\136\246\026\184\160\136\120\032\243\045\181\043\085\119\242\169\069\036\101\116\168\023\099\060\209\085\153\200\103\108\009\221\095\021\129\249\086\204\030\127\028\174\094\067\108\092\016\160\177\186\198\151\192\113\093\052\086\072\112\243\203\000\046\031\038\154\088\064\231\038\193\020\008\182\093\074\169\048\071\232\059\101\143\192\247\121\201\011\175\071\109\074\231\086\158\165\018\220\078\148\099\053\092\051\146\226\102\028\247\194\236\166\034\039\155\009\215\158\237\213\194\242\008\036\061\002\203\093\005\020\037\150\054\254\053\210\044\191\178\240\172\014\112\078\014\112\065\060\135\042\167\180\107\114\131\197\098\017\038\141\207\082\134\204\032\006\049\038\163\025\116\191\173\174\151\041\231\026\064\254\151\133\102\074\035\202\162\077\039\022\171\185\038\166\168\162\131\005\204\149\215\064\088\001\181\072\086\143\083\068\219\049\124\234\246\135\152\155\091\062\071\119\231\220\038\010\161\088\012\025\024\232\161\155\049\216\237\144\231\188\242\204\201\219\169\112\106\081\093\242\230\231\065\157\136\024\068\177\216\130\075\142\109\187\078\253\192\067\174\233\094\087\155\057\158\065\254\227\092\135\235\014\047\206\093\093\055\212\021\185\230\144\113\061\181\252\213\131\043\156\154\042\057\184\115\200\032\195\094\046\092\227\012\167\101\177\039\087\208\201\166\104\172\146\119\210\137\017\188\168\005\081\013\108\164\216\152\048\052\172\095\055\122\206\243\163\235\178\207\184\051\247\020\152\095\136\152\122\114\209\245\022\228\177\190\239\138\095\164\046\037\177\115\137\218\163\045\071\203\200\231\157\205\046\010\173\154\224\007\018\245\245\176\118\247\058\006\007\043\008\176\092\171\211\106\181\187\015\161\115\235\039\217\063\011\073\202\137\090\004\103\090\200\116\236\054\191\001\067\125\179\207\233\065\067\195\075\192\198\160\053\160\157\161\206\046\233\075\122\034\241\174\208\101\042\209\052\207\178\158\141\011\116\204\237\121\238\250\041\016\035\204\035\180\197\100\016\151\187\097\207\203\051\237\046\099\058\031\209\059\047\103\157\143\148\248\089\189\195\125\193\026\037\221\189\021\025\024\119\086\101\178\235\089\139\024\163\079\237\159\230\145\199\143\098\204\234\127\211\025\144\001\029\237\207\046\067\151\078\098\170\231\058\103\247\125\206\071\041\083\090\114\058\071\057\088\214\072\029\010\164\022\010\214\013\172\080\160\049\135\218\008\072\208\012\132\148\243\162\191\252\122\231\187\133\208\229\172\231\156\094\066\173\222\162\090\171\119\229\052\240\216\092\202\039\247\170\131\027\189\012\081\049\130\180\021\057\019\137\180\020\122\002\228\134\097\184\172\207\133\061\233\042\192\099\103\022\033\170\003\138\218\068\139\069\079\055\109\026\125\102\141\230\089\092\114\245\047\074\077\033\026\236\203\014\018\205\171\173\208\082\213\150\027\242\071\191\135\172\015\029\076\105\221\136\042\038\103\208\180\141\152\034\169\004\236\188\105\059\149\108\250\187\237\142\073\207\243\129\238\061\245\076\051\225\116\148\169\085\164\218\025\050\152\020\132\233\001\088\246\227\108\171\022\156\160\101\218\137\230\188\013\137\132\219\211\217\116\177\241\172\073\240\179\180\113\201\113\144\134\130\027\061\166\206\161\023\048\164\038\111\249\203\194\141\060\025\061\231\101\174\098\009\231\217\054\010\076\214\045\169\122\171\087\094\013\077\220\254\103\065\199\250\049\023\092\142\072\193\253\128\181\078\059\220\008\203\043\049\159\252\204\195\212\235\237\110\128\252\153\054\253\236\155\202\185\247\218\149\180\078\053\018\102\091\198\077\104\233\170\074\169\123\016\104\140\027\203\100\147\108\214\150\000\254\170\090\195\249\187\253\179\218\151\118\095\250\025\063\116\046\163\086\089\142\045\127\190\119\153\233\222\001\024\088\149\043\081\085\168\043\122\170\013\077\043\042\042\218\227\009\037\065\082\048\013\117\059\096\162\202\204\172\155\015\150\213\186\215\140\244\177\126\124\120\117\246\087\182\195\255\099\078\032\010\205\192\039\026\234\065\109\062\221\062\123\070\243\054\019\246\085\149\162\129\254\044\166\085\069\218\022\153\058\013\054\066\006\183\106\040\021\189\124\077\248\048\150\126\000\000\093\211\073\068\065\084\069\067\207\033\064\003\125\189\174\141\244\089\078\207\046\123\228\224\116\147\133\122\000\219\043\176\062\200\174\045\196\137\101\082\012\203\149\162\168\087\022\145\074\078\122\071\177\164\068\120\059\085\252\049\078\054\191\146\174\124\077\014\144\138\030\087\088\212\142\125\040\034\030\043\198\039\201\179\066\071\089\022\227\251\221\119\043\057\028\073\247\118\216\101\112\086\149\217\122\186\090\149\114\255\172\074\250\230\134\080\048\232\197\187\161\212\047\088\219\001\048\157\144\142\199\103\110\127\152\253\007\078\099\178\049\169\231\099\251\249\117\159\141\112\213\029\143\031\171\214\121\100\122\001\017\167\082\023\053\218\104\212\005\127\150\220\104\082\085\092\113\044\168\224\056\157\086\243\226\142\017\163\172\254\054\207\064\061\159\109\061\091\157\068\213\210\091\041\051\144\053\139\011\202\061\083\053\110\059\153\093\155\108\039\106\102\042\210\253\030\230\138\010\050\236\187\029\049\182\046\006\063\220\032\253\194\025\152\109\187\221\178\221\202\172\220\000\062\027\055\140\176\102\180\255\220\036\092\255\241\059\086\224\216\098\147\149\070\226\078\033\196\193\172\224\230\152\245\101\051\157\052\179\125\020\169\011\102\162\005\243\083\136\166\120\253\003\210\179\114\134\011\252\102\006\032\172\090\216\179\135\134\217\181\173\229\216\092\068\028\249\171\083\054\179\050\145\250\176\224\011\213\176\064\234\151\049\018\034\004\157\141\049\149\022\222\070\148\050\251\070\255\044\137\190\054\007\064\167\085\116\146\172\059\218\032\088\012\085\227\103\177\090\054\181\196\248\004\097\054\068\077\186\189\224\217\013\014\092\017\108\033\049\089\113\132\213\122\087\230\056\174\039\050\163\065\110\089\139\108\190\024\183\203\102\231\062\168\024\163\051\243\013\253\252\151\247\100\077\227\171\215\233\126\151\221\089\221\051\055\056\023\184\124\126\170\202\193\186\083\084\110\096\072\037\192\245\253\011\221\114\135\136\193\152\000\233\012\109\051\056\245\108\171\114\078\252\117\110\018\121\254\181\159\129\111\139\162\154\146\164\238\068\089\029\221\036\044\167\150\255\187\191\201\098\218\151\133\062\192\108\012\103\099\072\044\234\001\125\030\120\234\194\161\054\136\231\078\048\041\250\174\048\022\167\098\171\203\172\022\053\148\222\158\128\176\155\190\174\207\110\123\221\143\044\182\202\147\243\049\169\087\116\250\162\043\138\184\093\031\041\129\148\050\045\105\151\203\137\024\129\058\232\196\018\118\105\026\049\016\175\164\020\163\154\012\087\178\040\226\031\049\250\174\205\145\166\090\014\182\012\248\097\054\173\078\096\049\133\153\196\025\079\104\072\131\032\067\210\075\002\003\056\241\050\065\002\021\127\093\016\137\241\159\250\042\087\122\166\003\044\249\113\019\244\192\234\219\020\098\012\115\029\096\184\235\225\101\199\127\187\029\017\039\233\185\097\064\087\152\159\111\244\173\084\057\187\146\156\115\089\033\243\169\124\164\064\126\090\244\023\048\151\094\012\065\193\053\121\116\125\112\146\006\220\113\231\030\022\151\106\078\176\249\089\144\131\243\029\227\252\103\059\215\078\248\228\241\024\241\139\160\150\125\011\109\026\041\016\102\005\045\155\073\195\136\184\065\211\043\146\221\227\042\064\032\136\024\099\058\215\233\218\211\190\106\140\221\141\047\139\192\221\247\063\193\167\062\123\079\039\167\201\119\198\207\159\110\113\231\233\034\110\226\091\246\216\007\124\024\246\221\100\025\171\174\003\108\049\065\063\127\028\238\157\064\090\138\110\047\193\139\215\193\104\136\111\021\083\111\116\189\013\075\165\092\202\187\206\254\201\163\042\119\224\150\085\078\076\091\176\190\155\103\224\043\026\174\254\018\106\112\108\208\186\227\131\139\039\200\026\003\166\010\113\019\211\059\074\105\203\118\182\094\062\194\250\013\131\146\067\203\093\096\205\051\095\090\150\102\156\169\165\060\062\025\175\142\149\018\129\101\011\115\041\088\007\066\057\020\061\175\206\167\046\086\000\240\082\145\128\042\158\119\228\107\118\128\043\219\167\064\101\175\168\088\087\240\070\091\198\103\169\243\072\178\109\219\043\018\101\219\247\063\124\234\030\062\117\219\125\042\089\023\218\051\222\118\022\147\052\146\148\133\102\186\026\167\228\157\098\121\132\147\119\155\010\224\091\236\133\091\096\205\086\087\109\205\243\015\049\024\047\100\207\190\051\060\250\248\209\078\009\189\155\070\208\029\147\060\219\003\054\034\028\174\089\014\173\132\140\022\066\018\133\099\043\041\214\047\144\031\114\154\228\250\056\025\212\215\039\016\230\052\141\204\122\213\106\167\152\213\125\205\175\150\127\112\238\201\116\234\204\060\191\255\191\255\158\168\157\118\140\077\128\149\068\249\235\195\041\203\073\025\022\034\100\033\113\097\099\175\129\062\207\065\180\046\026\116\195\053\230\026\232\092\003\090\234\006\222\133\025\007\104\037\129\102\053\247\092\069\140\134\197\114\167\113\191\115\047\114\238\134\117\206\047\004\044\212\218\156\120\104\014\150\082\055\162\182\148\221\139\183\234\176\036\022\166\098\180\165\216\084\017\044\058\059\137\218\008\077\083\146\165\009\118\132\139\244\133\222\087\125\038\231\222\128\091\167\087\218\076\055\067\080\207\137\146\090\069\215\006\176\189\136\241\160\039\074\145\168\153\181\206\214\017\150\200\192\009\215\058\177\040\019\054\045\076\124\205\014\224\150\125\010\161\158\223\081\019\163\237\206\001\110\028\176\082\172\096\011\069\192\112\102\098\086\247\237\063\046\228\051\109\186\127\179\174\007\187\028\043\043\169\071\167\082\157\159\042\217\236\172\078\047\114\246\070\236\072\031\102\199\165\168\250\185\126\076\039\093\094\092\106\241\233\219\031\038\138\187\010\081\249\181\228\025\151\063\231\103\044\240\229\179\013\086\218\202\096\000\177\181\156\109\226\098\109\131\123\153\053\043\018\101\246\236\011\166\036\072\224\192\119\151\179\100\195\088\205\057\087\200\103\213\159\087\098\226\025\016\103\156\036\252\225\187\254\134\019\199\231\184\225\186\203\058\119\106\068\121\096\186\205\023\167\060\008\061\008\221\049\223\249\133\020\104\041\114\172\137\084\045\050\018\034\175\216\141\188\108\059\012\228\206\169\176\004\201\067\139\164\075\115\160\009\249\253\246\247\085\028\120\209\101\227\093\106\046\231\134\146\089\224\180\152\066\117\205\000\244\117\230\006\187\006\241\024\164\230\132\187\164\224\193\134\192\245\033\171\064\035\134\169\083\014\158\180\009\190\073\217\181\190\159\130\119\094\031\193\249\078\144\219\132\184\113\012\135\087\132\026\021\151\104\207\167\171\039\129\167\024\011\189\145\165\210\104\034\201\018\104\077\093\018\151\253\058\137\071\244\112\242\084\248\188\093\243\095\151\003\168\232\065\072\207\138\235\175\036\209\188\083\203\100\187\148\133\180\141\070\045\000\245\002\149\209\053\125\078\027\200\189\225\103\052\196\186\129\019\150\090\036\171\086\104\117\245\046\076\054\137\041\205\242\075\011\106\020\187\123\059\090\025\233\220\174\170\136\136\017\021\159\251\190\114\136\051\019\115\093\068\170\174\152\091\158\105\252\249\011\175\167\150\251\038\218\012\021\125\214\148\060\090\169\178\020\235\170\053\136\186\023\025\172\014\226\206\050\159\204\000\036\067\175\140\131\130\093\157\045\235\220\238\036\003\210\093\004\060\199\017\068\152\158\169\242\165\047\061\198\205\055\236\098\253\248\072\070\138\179\044\070\041\239\221\019\177\208\042\186\141\097\036\064\135\188\115\062\072\107\041\122\120\005\157\143\093\248\177\054\068\071\124\116\046\194\028\168\035\053\205\154\121\034\072\098\114\086\027\192\064\127\079\087\079\133\156\179\065\157\255\172\242\123\061\220\072\153\031\234\117\184\126\030\231\165\138\086\083\213\211\109\055\049\091\085\041\138\226\169\138\017\076\035\066\171\203\136\008\182\221\132\149\147\108\218\190\102\021\024\121\182\037\208\142\098\030\126\236\000\237\118\068\162\202\241\229\212\053\091\013\122\200\088\144\077\209\113\047\196\111\042\193\217\026\229\106\021\210\026\224\163\148\176\042\168\136\154\164\156\182\031\144\007\069\238\182\095\229\138\207\238\000\137\196\019\150\248\169\132\200\064\074\064\034\253\170\184\254\105\199\031\151\214\010\126\219\181\015\180\090\077\234\245\026\029\009\173\115\188\105\245\143\205\196\186\026\192\051\105\087\171\187\091\234\028\067\157\035\162\155\215\034\027\046\112\004\043\232\108\087\198\120\028\058\058\203\035\143\029\062\087\033\067\207\251\163\156\235\012\034\194\233\166\178\111\201\103\247\112\129\241\114\200\124\034\204\181\124\104\103\072\189\049\080\016\212\056\041\014\077\045\154\000\158\227\191\056\050\152\211\196\119\249\137\118\182\253\238\060\166\115\016\117\255\190\185\207\123\194\027\191\247\022\126\226\063\190\142\048\244\058\063\127\215\233\136\059\143\027\048\030\226\027\196\207\220\171\105\221\004\118\081\024\244\145\235\071\144\245\153\016\086\106\221\188\225\047\029\199\254\221\253\176\103\014\045\042\012\181\064\035\069\140\107\029\183\169\156\056\053\033\209\057\179\205\190\058\128\001\110\076\241\019\019\013\154\045\220\108\131\068\017\235\208\024\233\053\200\198\034\004\178\154\026\089\144\006\048\189\002\245\121\048\169\106\218\210\013\195\049\151\094\176\214\013\041\252\042\057\155\136\048\059\183\196\223\252\195\221\052\219\049\139\173\132\007\079\197\110\054\067\209\064\097\245\036\044\182\225\154\169\132\155\038\230\025\092\062\141\232\146\187\188\040\086\208\212\141\222\089\242\226\202\195\252\035\235\089\029\096\115\122\058\073\072\239\117\035\011\082\250\104\235\005\218\192\179\241\106\245\211\042\126\167\015\216\163\217\074\114\109\043\242\058\234\249\219\095\061\078\137\173\210\041\052\103\006\221\097\082\138\102\096\079\174\137\035\074\079\136\236\220\001\094\232\018\208\028\066\083\104\052\219\124\230\142\135\169\215\163\110\023\234\248\201\234\255\119\035\085\202\195\179\013\038\107\150\075\134\061\074\158\112\108\177\205\153\089\235\134\059\139\184\090\064\071\014\017\135\118\120\096\076\246\134\059\227\041\019\124\223\116\016\192\243\087\199\001\207\019\005\080\085\198\199\134\248\197\255\252\054\046\189\104\027\214\042\070\012\011\177\240\231\251\018\106\126\193\145\084\086\227\018\229\084\083\229\104\195\085\038\013\232\128\231\010\078\145\034\145\056\103\041\135\016\138\067\210\044\104\189\174\170\025\236\108\083\072\035\022\231\231\179\251\016\146\036\193\209\035\120\230\073\144\157\018\205\036\229\192\146\005\207\133\187\028\107\193\084\228\222\080\032\208\035\104\198\229\234\000\098\075\150\244\232\036\218\090\238\124\226\238\245\037\182\012\151\087\041\015\093\155\068\158\255\024\017\102\151\086\040\244\150\040\021\003\154\109\101\118\041\059\113\147\212\193\186\010\065\093\185\254\116\147\183\157\092\225\166\185\121\006\090\199\065\143\170\101\134\068\087\072\073\069\084\196\138\061\020\249\246\171\078\137\255\170\014\000\144\008\247\039\194\162\010\082\210\152\098\218\192\016\209\183\121\043\226\135\157\044\221\253\050\134\070\051\205\084\020\159\229\004\200\118\237\190\098\064\033\135\224\076\151\081\090\113\219\189\072\071\028\034\023\037\181\158\069\119\109\067\134\054\144\147\115\086\033\202\144\187\239\125\154\253\007\079\171\089\029\225\216\093\092\235\190\009\064\137\210\148\199\151\044\177\087\098\077\209\197\163\139\173\148\182\205\112\255\252\101\026\028\089\186\174\142\223\034\138\077\218\104\174\145\135\224\121\001\165\074\041\051\162\174\120\039\175\198\056\091\095\029\096\191\122\059\157\215\175\054\199\196\083\062\121\052\230\190\153\130\226\123\138\170\106\138\230\047\157\145\016\214\021\021\191\171\231\182\158\194\125\147\240\133\083\174\106\253\252\205\240\230\155\208\075\134\220\046\093\173\185\024\060\143\206\188\128\195\071\102\056\112\240\020\031\254\200\029\252\252\127\249\035\038\038\102\179\016\050\219\128\100\213\103\197\249\023\011\145\135\139\181\092\181\087\123\140\019\077\179\042\106\085\036\082\145\197\020\073\172\099\202\140\008\146\084\179\193\224\169\160\077\025\236\243\041\060\139\248\109\119\236\111\085\249\202\163\007\217\185\117\003\229\082\192\108\156\178\032\234\218\102\051\121\006\154\074\177\186\194\235\055\204\240\138\045\007\025\235\191\031\181\247\171\234\049\044\139\088\220\040\043\149\148\020\123\207\250\198\244\226\055\228\000\045\095\014\034\122\072\053\053\177\141\165\110\091\226\153\150\108\191\120\029\197\098\136\077\083\170\213\090\231\099\078\156\152\165\217\138\232\008\175\229\071\189\184\226\244\098\156\178\127\037\161\157\154\206\068\157\115\028\132\243\227\039\093\069\213\199\135\048\155\119\103\142\148\117\029\033\024\047\208\233\153\186\062\252\216\161\142\081\118\206\160\243\235\060\217\199\045\039\194\019\011\006\227\011\229\192\061\245\217\054\026\007\037\200\119\248\188\220\046\010\101\003\069\147\017\182\029\010\230\242\002\163\024\079\141\017\005\203\074\181\074\171\153\107\214\119\126\248\028\028\236\156\151\223\245\103\035\014\238\251\192\097\075\051\111\020\178\010\019\177\155\182\110\112\148\231\097\191\099\164\238\037\041\122\106\017\061\062\131\044\039\216\030\129\077\069\196\019\053\143\158\084\057\122\080\132\072\036\219\229\141\087\224\232\169\058\095\190\127\031\239\251\224\237\252\249\095\221\198\190\003\039\153\056\187\192\103\238\120\128\052\077\207\105\205\021\129\195\039\150\057\116\223\010\216\172\077\117\109\136\012\005\171\053\028\020\141\172\050\023\067\172\162\006\145\036\065\102\167\200\183\123\049\009\091\183\172\197\095\029\241\116\078\193\048\223\029\162\040\225\200\129\147\172\027\236\007\124\014\047\039\172\168\015\190\135\036\142\004\043\086\185\117\147\229\245\175\108\178\238\109\015\211\243\063\031\196\252\183\105\226\151\045\080\031\089\164\237\175\096\089\033\213\086\061\049\241\221\252\019\235\171\058\192\238\232\204\082\090\168\127\057\090\191\136\094\186\172\107\011\045\130\164\206\205\059\203\172\031\046\145\038\150\015\255\245\023\249\210\061\123\056\121\106\142\035\135\039\168\086\235\093\252\001\136\083\203\131\211\117\126\249\222\041\190\251\182\105\126\237\209\148\154\084\220\011\126\054\012\174\059\134\206\251\144\020\108\032\216\221\059\209\066\063\171\122\033\025\137\045\082\238\252\226\163\210\104\182\087\189\232\089\018\224\252\228\056\093\139\056\050\147\082\052\150\053\037\067\106\085\038\019\196\006\158\011\235\219\022\157\074\160\141\235\172\042\072\007\148\016\223\003\177\014\004\208\136\066\208\160\167\108\064\002\062\249\233\187\217\247\244\081\087\157\230\220\019\072\086\127\173\028\025\058\039\095\080\224\067\135\098\190\124\214\144\201\042\172\086\197\037\139\183\189\236\057\037\192\124\236\048\255\126\015\121\193\054\228\165\023\194\218\208\221\164\239\035\115\045\210\207\222\129\061\189\199\229\043\089\247\154\138\079\088\040\048\182\214\205\075\184\249\121\087\112\253\181\023\115\240\200\105\062\250\015\095\032\138\045\198\172\038\254\010\236\159\110\051\223\008\032\175\250\139\171\090\075\130\027\183\042\174\090\206\230\002\084\060\021\017\164\030\161\139\103\065\219\168\166\148\074\129\094\126\233\054\060\115\078\046\164\029\052\060\251\082\146\166\120\001\186\121\243\026\181\040\247\079\197\052\076\005\179\160\232\195\203\132\051\017\087\207\040\255\254\137\136\161\119\031\035\254\252\017\168\044\016\190\049\145\194\175\198\082\121\087\139\226\239\068\232\219\091\166\125\069\253\072\059\136\030\255\167\028\192\255\199\190\217\251\163\114\071\233\070\253\209\164\073\095\253\151\219\176\232\179\126\041\097\164\045\028\018\143\199\246\078\240\230\183\253\119\086\234\009\107\070\006\105\212\155\002\067\128\082\075\149\063\219\179\192\187\159\106\113\178\222\003\133\030\008\012\226\155\172\007\210\197\251\093\061\223\156\035\079\112\014\150\174\176\105\061\050\178\005\206\062\217\101\057\006\240\088\089\110\105\154\216\103\236\178\221\202\044\249\147\062\093\143\089\170\182\168\148\068\199\010\003\082\075\225\137\179\043\096\115\132\193\064\104\179\023\237\254\138\069\156\246\079\140\181\145\019\079\074\155\114\195\117\059\185\241\134\139\081\077\153\089\172\179\185\021\119\238\248\156\068\120\053\044\059\103\244\104\142\000\063\189\016\243\254\131\137\090\045\032\139\008\125\136\134\070\025\207\224\074\085\193\019\037\117\201\176\030\106\194\120\008\027\011\232\230\146\203\169\150\019\204\145\058\186\182\132\246\135\034\151\095\010\079\086\209\249\035\024\171\096\220\115\079\147\038\181\122\003\145\144\029\219\055\048\052\212\075\181\186\066\179\217\038\087\000\204\105\210\022\229\100\165\068\114\197\144\083\157\032\207\209\128\106\138\046\165\200\198\080\213\019\008\179\154\064\108\048\011\117\146\250\010\046\095\074\025\026\232\149\109\027\199\186\114\162\014\226\173\221\052\024\017\225\154\107\046\146\145\225\001\218\169\229\108\059\132\212\199\054\082\006\234\150\215\079\037\188\233\076\141\171\142\076\099\078\158\036\149\147\036\219\206\144\092\178\132\217\209\032\188\076\041\222\162\020\095\108\165\052\085\252\114\233\187\150\167\190\041\007\008\094\212\243\164\206\039\251\219\095\140\110\012\086\072\141\245\132\039\061\074\043\003\192\025\080\152\153\087\148\144\197\229\136\125\251\079\177\115\231\122\090\086\248\095\247\077\240\191\143\086\168\135\235\160\199\116\042\189\171\042\096\231\067\151\157\134\002\081\211\101\068\226\010\062\058\214\139\217\186\013\059\249\068\167\066\173\154\186\127\091\253\071\027\076\242\043\089\096\095\053\165\145\250\172\041\067\080\240\056\092\079\120\122\078\032\241\092\147\090\032\048\228\185\207\075\112\137\158\128\109\089\036\178\032\174\053\018\083\098\234\108\157\133\185\042\035\131\189\078\028\044\047\003\116\025\120\183\255\157\083\023\201\094\186\005\062\116\040\097\255\074\224\190\092\077\144\178\143\020\140\096\178\103\144\160\196\234\252\061\020\216\090\130\138\183\106\069\169\194\067\019\232\087\158\068\119\109\069\094\127\041\242\186\027\144\114\128\253\204\036\020\203\110\152\093\188\076\028\197\172\084\087\008\194\034\245\070\076\028\167\004\097\145\211\019\053\038\167\230\185\096\235\056\138\179\243\229\072\185\231\068\029\107\203\206\082\108\118\002\249\226\118\253\001\159\108\040\023\046\236\022\088\068\211\035\179\104\212\116\076\094\139\020\139\101\074\197\208\017\233\186\095\072\246\060\114\136\160\088\008\248\222\087\222\140\039\112\096\177\205\153\083\202\120\077\025\086\120\101\111\129\119\028\169\177\241\192\033\204\204\035\104\124\128\064\235\216\167\012\250\084\064\018\020\104\012\036\098\055\196\152\221\166\038\023\235\103\255\041\227\255\039\029\160\239\053\167\023\207\140\021\191\024\206\135\055\092\100\003\134\189\152\218\100\128\141\075\184\108\039\219\214\212\080\173\054\249\131\119\125\130\222\190\062\022\212\227\175\159\044\105\189\210\135\096\068\115\246\068\007\253\233\250\205\187\177\232\175\086\018\084\193\250\130\236\216\129\062\210\131\180\170\168\100\173\139\106\037\181\182\083\082\200\119\238\103\124\138\058\078\203\161\249\020\074\189\076\166\200\207\220\095\163\161\202\025\029\130\216\136\077\053\155\220\040\142\249\153\021\080\049\010\141\004\109\123\096\138\136\198\128\225\224\193\073\030\121\244\032\187\046\216\204\205\055\092\206\200\240\000\214\166\093\078\189\122\023\138\098\140\210\110\039\142\139\147\077\122\127\112\038\226\111\143\123\032\161\136\175\232\070\031\245\197\229\033\198\165\026\084\045\156\141\145\205\005\180\044\176\198\119\155\107\172\174\059\213\019\180\224\131\039\152\192\053\173\091\081\116\112\029\172\121\062\229\075\054\065\090\163\113\239\167\008\007\199\105\013\108\098\165\241\008\251\190\188\151\187\239\217\139\103\002\142\028\153\225\203\247\238\097\231\214\181\157\168\116\182\149\112\114\025\242\188\071\207\182\093\145\112\083\001\045\102\161\143\181\136\174\014\081\020\015\116\121\001\146\022\238\023\080\045\148\060\201\228\051\207\175\128\073\231\089\009\236\125\242\008\253\003\061\108\217\058\142\030\152\226\013\159\169\178\198\012\049\178\212\102\215\169\005\054\076\159\196\212\246\161\233\147\008\103\065\150\049\106\008\233\193\143\139\164\179\169\038\179\177\073\159\072\014\172\132\205\071\191\105\007\000\176\075\195\159\245\077\225\071\119\150\070\006\198\154\069\202\244\179\190\020\065\203\067\077\062\075\198\034\018\112\223\067\211\188\249\029\031\032\014\123\168\125\247\219\048\067\190\147\022\033\219\082\242\145\059\054\179\118\195\185\053\129\174\049\151\249\246\182\106\204\022\054\173\199\027\217\129\061\253\024\104\234\228\089\080\052\071\058\228\220\040\170\147\208\101\040\135\227\034\001\158\079\100\013\095\062\099\032\016\053\094\128\132\234\058\164\092\141\211\157\006\043\214\149\223\007\196\077\036\143\092\155\165\087\024\194\198\203\104\178\220\041\194\093\116\225\118\030\120\224\113\122\042\069\006\007\007\186\202\192\249\224\012\203\125\247\239\227\175\063\122\055\175\249\190\151\241\226\235\118\177\216\086\253\189\007\026\028\157\238\193\244\027\087\061\204\067\141\140\193\172\033\080\048\072\191\035\184\229\144\171\036\138\236\089\066\103\087\144\235\199\209\171\214\193\088\031\058\092\116\049\127\011\188\245\107\208\181\023\209\056\190\064\113\215\070\188\145\157\196\131\189\252\241\189\176\244\244\034\205\149\054\063\253\095\062\192\216\200\000\011\011\045\246\031\157\194\002\158\017\068\045\251\170\017\051\113\201\133\079\088\008\204\121\239\043\123\192\203\214\117\133\021\064\074\170\210\170\162\154\168\104\138\166\077\233\169\024\045\022\011\231\037\123\093\142\096\132\120\174\206\137\143\063\201\174\151\095\006\091\055\176\238\209\195\252\192\093\095\161\144\064\152\164\004\073\003\236\004\202\052\066\021\168\003\185\013\088\199\209\197\000\033\024\255\206\045\237\217\153\111\137\003\180\252\145\071\075\062\015\172\075\010\175\122\167\092\156\174\211\157\082\013\074\024\093\045\228\170\042\166\178\150\240\178\151\178\188\099\023\073\165\128\108\024\117\173\110\198\116\118\118\245\051\116\195\066\103\198\165\106\103\204\110\167\201\162\251\225\116\133\013\058\090\198\219\186\019\123\230\241\172\201\219\121\147\160\207\152\083\213\237\085\226\094\031\119\030\156\229\137\105\179\154\132\135\062\120\226\058\168\060\093\013\202\173\131\061\041\138\051\062\207\096\146\054\105\099\026\052\166\231\242\027\136\231\166\104\030\094\228\174\187\247\113\221\245\151\112\231\093\015\240\174\063\250\048\127\242\174\095\226\214\023\014\163\086\093\209\007\087\063\216\183\239\056\063\254\051\239\102\239\068\202\103\135\110\226\053\173\005\078\167\161\220\062\095\081\074\190\203\222\115\237\214\068\097\042\134\020\100\115\136\022\017\198\051\057\154\108\006\145\198\010\083\075\048\185\004\023\175\129\141\033\236\236\069\219\138\060\058\011\181\022\108\028\065\227\042\172\031\034\142\003\146\150\197\020\074\044\122\021\218\145\007\094\153\253\135\102\057\120\096\026\138\227\220\197\005\252\234\035\011\244\068\049\090\240\248\212\041\088\057\083\129\017\171\132\006\089\027\144\169\047\119\087\022\209\217\024\233\049\176\046\128\102\132\046\079\129\070\184\163\059\097\168\191\066\111\079\081\001\105\052\026\020\066\063\027\199\186\186\099\213\158\056\193\218\207\238\099\228\085\087\146\166\017\060\253\024\125\213\047\099\104\099\164\158\189\199\024\104\185\119\171\033\072\000\180\157\146\172\008\070\061\081\177\051\137\036\159\248\090\140\255\107\114\128\011\234\079\054\166\175\254\254\143\123\019\188\236\213\243\219\189\164\061\204\222\074\147\130\148\104\106\029\076\137\190\117\151\179\246\170\151\019\237\222\206\244\128\033\045\225\072\089\049\072\152\073\227\101\155\120\039\059\205\109\116\181\023\180\027\021\235\116\113\229\075\196\081\019\116\120\008\076\128\081\235\164\073\172\165\080\040\227\229\035\154\242\132\211\136\154\012\078\106\182\019\062\242\137\251\249\245\143\031\101\230\230\215\035\003\142\207\148\059\159\230\164\023\113\097\143\230\077\230\065\086\096\002\116\177\137\182\106\152\066\137\194\150\237\180\167\166\081\074\124\240\111\031\228\129\135\246\049\053\189\076\181\026\235\175\255\246\071\016\207\151\029\219\199\025\025\233\039\012\003\068\132\201\217\042\039\038\170\152\043\094\207\201\161\203\248\223\079\198\080\246\033\012\005\015\213\124\194\096\078\149\009\077\007\029\238\108\186\169\194\108\226\156\116\200\131\027\214\067\125\012\198\010\014\043\055\030\178\208\130\123\247\192\242\028\092\114\045\096\049\215\108\196\062\126\010\093\153\066\194\049\040\100\170\177\029\164\089\145\222\081\158\046\093\192\222\167\122\161\222\116\187\189\087\132\138\032\097\206\049\002\068\148\088\133\102\070\023\241\065\214\057\232\086\016\100\165\137\093\154\001\077\050\137\254\128\053\099\163\082\008\060\234\205\022\127\252\158\015\241\150\055\188\146\205\155\214\117\094\118\218\106\097\246\239\101\211\110\075\255\174\053\036\103\039\052\218\251\016\037\038\240\080\113\070\031\056\115\021\199\070\080\137\197\037\071\169\147\070\119\208\160\103\209\187\235\068\079\124\203\028\000\160\029\094\124\103\101\104\224\048\245\242\069\225\114\045\221\062\188\081\070\010\027\056\221\062\064\239\218\043\184\252\230\183\210\211\063\196\108\035\165\030\088\082\031\098\079\004\223\025\150\102\021\085\233\086\129\232\020\200\088\069\022\114\194\077\078\187\207\097\067\211\021\014\021\202\096\010\144\182\157\083\152\002\043\053\101\177\090\167\088\008\092\081\202\008\015\159\094\145\175\044\182\041\248\134\007\062\183\135\079\253\193\039\088\218\249\002\164\212\227\238\039\063\137\242\120\201\115\247\168\117\235\216\142\005\055\127\220\053\123\131\214\018\212\006\080\240\105\218\148\104\241\012\042\041\177\013\056\112\184\154\037\235\101\238\190\255\024\251\222\246\063\025\095\059\192\139\095\116\057\059\182\111\160\191\191\143\207\222\245\036\241\232\197\112\195\243\209\066\001\145\000\140\205\160\081\129\118\138\084\083\213\001\015\074\070\088\147\119\074\233\234\255\199\192\153\150\163\004\012\151\209\209\016\134\066\215\121\053\217\132\158\192\217\201\160\235\167\246\250\139\104\093\145\138\143\210\114\069\177\102\068\032\005\218\126\031\018\045\129\241\029\235\181\111\008\091\046\065\205\040\243\005\100\188\128\250\008\099\116\184\055\168\186\252\104\037\133\067\077\101\071\009\029\246\161\034\121\079\063\178\180\040\212\022\212\009\097\001\226\073\028\199\088\155\074\163\217\230\233\003\167\136\019\048\098\072\173\131\103\237\210\050\245\207\127\140\222\239\218\140\055\016\208\126\106\018\115\248\024\198\113\083\016\060\114\125\027\231\001\130\051\126\193\137\214\171\090\084\044\090\075\177\031\217\158\204\182\249\026\215\215\228\000\155\030\248\149\083\039\047\189\243\019\149\001\115\097\180\212\148\162\029\099\247\224\117\212\117\045\023\092\254\058\070\188\033\204\162\197\012\186\062\079\027\129\150\112\176\167\213\172\069\083\207\005\232\187\144\159\060\033\234\024\124\254\123\042\171\221\063\121\202\224\135\238\182\021\021\099\240\188\064\158\124\234\012\063\252\147\127\196\216\112\153\231\093\127\041\223\247\150\151\232\187\255\250\097\249\144\183\011\233\045\145\212\183\041\047\251\065\145\221\023\160\069\191\051\045\091\253\044\137\212\172\128\096\128\178\083\132\032\219\025\213\042\166\001\158\045\096\131\002\154\172\016\183\065\138\003\200\210\201\044\108\010\233\028\111\166\196\204\124\194\204\252\050\079\030\184\007\099\044\190\177\196\102\028\243\186\031\068\199\071\128\020\013\076\086\093\197\149\130\045\104\205\034\021\035\090\166\211\040\036\017\206\224\074\198\033\082\059\074\249\214\144\197\160\130\028\169\163\119\060\002\099\101\244\229\087\192\043\175\066\026\074\154\180\225\108\140\021\197\236\218\132\060\190\150\116\102\030\235\023\048\003\107\177\205\083\110\023\022\031\179\113\027\218\083\196\204\167\216\249\182\171\060\007\217\190\099\186\136\173\086\133\064\096\052\116\044\213\172\249\220\057\168\194\220\018\146\180\178\049\163\010\154\048\051\189\032\205\150\099\237\182\035\187\218\060\230\078\106\116\185\138\077\142\083\188\120\007\016\097\207\158\149\160\086\237\114\255\124\135\076\058\135\150\051\126\072\197\137\114\088\081\019\163\015\183\197\222\253\085\201\118\223\168\003\000\212\210\194\223\088\083\249\129\086\165\180\097\037\016\123\197\248\045\082\026\076\137\203\021\074\139\041\021\011\139\101\161\100\133\101\112\003\230\090\234\004\194\202\138\248\226\138\075\029\201\190\220\210\157\221\100\074\207\142\079\041\170\146\183\153\187\093\090\197\115\048\058\190\239\096\209\004\212\042\034\104\020\035\119\220\121\000\052\225\182\207\029\226\240\169\005\030\223\215\196\222\112\053\084\134\145\226\048\186\126\179\219\249\117\181\002\035\100\072\010\032\153\084\135\100\098\103\218\194\157\084\190\184\129\214\091\139\072\168\232\252\050\209\201\105\252\205\151\097\167\246\161\026\225\036\202\178\211\002\133\096\016\239\242\231\097\054\236\032\221\247\020\113\115\009\239\202\027\209\107\046\118\188\153\140\113\042\145\162\077\133\138\056\168\120\115\193\073\138\232\234\163\209\149\004\158\174\033\219\202\176\190\224\084\209\172\066\162\074\010\020\016\037\069\219\117\100\197\119\021\219\225\016\045\088\244\201\008\086\066\244\169\179\164\087\110\064\094\244\066\180\217\034\218\216\143\183\121\011\058\249\024\106\091\072\056\138\025\218\138\245\060\024\049\208\223\235\140\059\159\121\154\130\046\039\072\195\010\107\067\231\140\027\243\222\137\124\186\140\034\075\138\158\170\162\137\227\140\185\114\189\207\087\030\058\205\207\253\242\251\248\174\023\095\194\233\147\211\076\158\154\202\134\023\058\187\174\127\254\094\074\054\198\027\222\142\141\021\251\216\019\248\173\022\066\057\115\060\171\116\205\253\202\247\204\236\145\147\098\073\072\226\088\236\199\054\216\137\165\175\221\252\191\014\007\088\028\060\188\055\093\190\254\239\227\114\225\167\231\251\144\217\114\129\130\064\255\138\178\125\089\009\124\152\110\131\105\009\082\004\124\069\210\212\209\114\123\029\135\131\056\115\228\156\104\150\133\063\114\046\069\028\201\108\061\091\218\245\111\167\059\137\135\043\141\170\106\070\026\018\175\236\228\059\170\240\007\127\249\164\240\194\087\041\131\189\032\022\124\004\107\029\203\115\085\194\199\125\102\032\171\097\080\246\080\081\160\102\157\017\244\008\120\074\050\084\068\046\186\012\153\089\135\092\181\003\059\058\008\083\079\194\241\199\092\228\153\013\246\192\010\102\247\245\240\138\215\160\163\189\152\235\046\199\182\083\236\080\136\205\126\196\041\107\101\225\214\124\012\133\130\219\085\011\154\191\107\007\176\100\039\018\155\074\104\175\159\077\038\005\073\004\057\025\097\143\045\033\151\014\042\059\250\133\239\185\017\041\021\161\047\068\083\139\088\065\079\205\161\103\158\134\149\019\200\230\087\098\111\186\004\177\066\226\129\127\243\141\152\146\065\027\117\108\053\036\053\125\174\175\216\032\132\040\070\197\157\142\146\231\068\162\185\150\162\123\127\110\027\111\103\097\109\000\210\103\048\101\037\085\011\126\143\016\244\034\205\105\106\245\136\247\125\240\094\062\246\119\095\196\175\206\115\250\125\159\199\094\122\001\012\084\072\023\106\068\159\185\159\074\212\068\250\075\164\011\211\036\247\063\070\177\243\070\178\135\038\093\108\243\236\049\230\197\031\199\219\077\031\143\073\062\249\245\024\255\215\229\000\055\223\247\067\246\193\205\007\222\111\122\194\055\249\070\214\250\177\234\112\012\107\219\048\024\193\082\143\107\157\107\036\144\036\002\054\097\120\083\074\203\051\212\140\223\041\130\137\228\012\177\220\016\115\043\119\006\217\177\252\060\036\233\170\149\091\148\052\137\178\144\202\003\155\072\119\021\089\189\034\178\249\018\252\091\191\139\228\130\077\130\047\014\081\049\142\177\218\081\121\077\187\004\221\115\240\200\102\113\145\201\190\211\227\148\043\220\097\033\216\114\001\094\247\042\164\101\073\203\033\132\032\175\121\061\220\094\128\169\019\072\179\230\246\167\254\181\200\213\207\071\011\061\216\118\010\131\001\170\133\140\141\153\189\185\252\020\232\245\092\060\031\152\172\223\053\123\006\147\017\212\083\100\107\009\045\120\176\201\091\069\127\212\197\207\204\055\225\208\052\140\085\096\077\001\118\143\184\131\245\068\013\153\111\032\059\070\096\067\017\061\089\132\181\227\080\009\093\252\174\138\206\180\072\015\085\241\046\191\025\187\166\136\214\082\151\208\230\028\036\043\206\216\039\098\071\205\088\027\064\127\000\253\217\137\158\111\086\169\194\100\038\200\053\230\187\078\180\114\001\149\000\127\237\078\130\205\023\211\188\255\111\156\222\147\120\172\052\132\235\077\063\087\124\250\065\238\095\153\227\182\013\099\092\113\178\202\075\238\121\018\185\117\010\169\191\151\214\063\220\133\121\098\063\066\144\069\074\171\207\165\155\072\170\249\255\084\177\162\105\010\031\220\108\103\206\252\179\057\000\064\024\046\238\089\050\003\159\046\214\146\119\238\106\123\182\108\069\138\137\018\007\194\148\129\041\129\102\106\033\180\248\235\082\118\175\087\014\079\165\212\098\015\245\077\110\167\046\166\055\172\198\143\185\014\079\135\133\213\229\025\185\124\189\143\034\042\186\109\012\217\121\049\122\234\016\090\159\067\194\000\134\055\064\207\040\178\243\082\184\106\055\241\104\047\106\108\030\079\173\086\027\187\199\152\003\098\050\063\020\081\137\021\026\022\173\100\200\070\065\058\056\175\102\117\011\045\123\104\219\056\230\165\047\232\133\091\145\241\255\128\076\047\192\201\089\076\027\116\221\040\233\150\049\164\207\121\177\067\066\179\250\130\005\022\098\231\092\069\055\126\149\208\100\066\182\056\003\205\147\188\238\103\225\101\247\060\019\187\147\097\077\008\059\123\144\202\022\100\099\089\172\218\085\030\254\151\159\070\143\030\128\091\095\128\094\189\017\214\189\018\233\047\065\201\071\150\083\180\100\144\179\085\236\189\143\194\210\133\232\203\119\185\078\178\110\032\194\203\160\224\086\138\004\093\026\174\121\168\154\193\216\106\112\141\249\161\089\133\143\235\045\072\019\172\031\147\140\013\129\095\129\056\114\047\089\020\149\057\116\203\028\095\121\224\041\222\051\051\204\047\104\137\130\212\240\174\017\180\249\024\241\251\159\160\184\060\008\020\051\165\159\085\110\076\062\005\178\243\010\213\195\074\098\098\236\222\088\236\039\190\158\216\255\027\114\128\043\015\223\152\124\124\247\201\191\168\212\189\087\111\013\131\177\080\156\182\253\161\094\143\211\120\180\053\230\121\027\018\102\046\052\060\157\166\108\042\004\156\182\056\056\084\221\196\177\115\202\224\185\067\116\044\082\206\221\249\213\253\183\196\042\148\050\190\201\186\062\228\109\111\194\155\088\128\061\007\176\147\211\200\247\188\156\116\176\007\045\023\156\024\172\100\225\078\166\031\163\046\080\092\053\170\046\010\224\057\183\147\025\092\071\118\049\047\218\181\044\090\192\193\162\189\153\083\249\153\138\195\096\009\029\216\000\003\235\048\214\160\107\004\076\186\090\036\201\063\060\103\079\102\121\005\070\156\103\229\111\115\201\186\216\186\172\176\049\068\164\224\078\202\052\231\216\040\250\232\162\147\068\127\241\024\244\251\048\208\239\242\163\197\196\009\232\005\006\045\134\142\130\016\167\014\205\218\222\239\146\235\123\143\195\212\002\114\253\078\100\227\016\230\249\087\160\107\250\156\154\052\153\179\215\083\056\213\130\181\005\199\062\221\154\117\165\101\008\025\214\117\028\202\076\004\195\161\211\079\029\246\093\255\068\086\215\209\030\023\170\169\245\097\104\045\082\030\087\170\203\238\112\077\234\114\221\213\037\182\255\183\062\094\240\120\155\059\255\071\204\141\085\159\098\161\065\186\086\176\161\069\197\100\123\094\158\166\105\086\224\090\125\148\025\118\166\078\012\075\019\043\252\213\070\059\117\226\235\055\255\175\211\001\000\108\058\241\200\154\246\134\191\247\082\249\177\212\098\167\011\158\052\213\082\073\091\188\242\146\148\043\174\176\124\082\067\142\044\135\076\206\011\173\068\092\236\159\205\236\080\089\125\152\171\197\048\058\177\121\231\239\249\242\186\028\035\201\144\211\129\018\118\112\003\178\110\020\221\055\009\099\189\104\201\035\087\147\198\051\116\039\017\231\127\100\238\107\121\130\135\167\014\178\237\205\185\246\238\126\148\012\193\106\144\013\249\197\057\152\226\146\252\024\103\064\162\208\227\094\135\011\142\221\206\047\157\074\119\230\121\190\133\033\031\241\178\147\033\082\202\073\202\186\149\152\242\209\021\038\215\245\051\183\193\133\042\106\096\172\154\018\084\035\038\134\066\052\244\240\055\246\082\168\165\180\084\072\173\186\250\193\098\140\124\246\176\139\223\095\114\001\188\232\066\228\210\205\176\161\047\123\014\160\011\109\244\241\167\096\254\052\066\130\190\249\070\244\249\219\050\158\061\072\146\061\159\166\194\177\101\048\061\048\208\179\186\017\229\170\029\038\003\059\029\132\156\181\037\100\207\043\081\071\087\190\230\114\076\169\136\218\018\118\160\199\105\173\166\145\219\051\084\216\185\230\018\076\058\071\101\219\052\233\192\020\186\171\072\251\108\011\078\039\020\066\129\177\204\064\092\178\065\022\028\119\158\044\128\205\138\038\022\053\009\201\158\132\244\099\223\136\241\231\230\245\117\173\191\093\248\011\253\145\177\119\158\044\180\210\151\069\081\058\060\087\048\004\253\139\092\251\061\085\174\120\126\011\049\017\095\089\012\088\169\135\220\056\042\156\076\148\037\005\009\004\109\117\241\127\242\135\154\247\006\152\085\007\144\052\251\158\160\234\145\073\003\229\047\098\117\166\173\022\061\088\055\224\040\203\153\096\083\110\116\121\015\192\057\094\208\077\254\246\004\073\156\017\118\118\228\204\088\037\102\181\090\237\073\167\063\184\099\012\042\072\093\097\058\113\199\127\144\125\223\095\069\151\058\052\143\150\230\111\047\187\110\054\137\057\178\012\047\199\252\080\107\142\031\059\240\040\175\188\255\011\052\215\175\101\223\186\081\076\051\230\230\019\147\188\230\193\067\156\122\240\036\051\133\094\202\195\069\222\056\053\193\171\231\103\136\252\010\103\251\066\108\032\194\082\036\060\120\016\102\023\145\237\227\232\134\018\140\150\144\056\069\158\154\065\154\238\148\098\201\066\171\133\236\218\138\110\029\118\097\094\043\069\030\057\011\007\102\145\053\253\078\125\110\180\128\140\021\093\241\043\063\157\086\044\156\110\065\201\133\110\210\023\064\209\008\153\036\141\090\133\229\020\057\188\130\142\246\160\059\055\033\235\071\145\158\000\153\089\194\046\047\034\197\094\040\244\200\182\197\117\108\124\184\135\007\238\089\224\201\230\034\111\249\157\033\006\110\057\073\162\009\197\139\012\058\233\097\239\003\079\029\223\044\135\059\243\055\105\179\009\162\022\072\068\163\068\244\055\214\219\137\187\191\081\007\248\186\079\000\128\027\014\093\180\239\137\161\207\127\160\175\045\255\109\227\072\147\225\183\012\080\121\065\153\073\012\107\010\134\107\147\034\005\009\185\178\207\176\087\045\039\188\002\052\187\056\036\137\093\101\064\229\172\075\209\078\046\160\105\215\254\157\115\168\058\225\139\144\079\143\087\200\048\251\092\113\185\035\136\126\078\172\015\093\027\113\190\084\029\053\163\043\209\117\095\086\180\225\052\232\008\061\183\255\228\152\124\062\198\212\136\227\232\244\120\014\062\181\093\124\141\182\059\049\164\223\073\132\135\117\197\079\021\219\035\068\129\096\067\208\068\041\077\180\121\235\236\065\126\230\242\211\012\124\241\247\104\076\122\108\158\191\129\114\178\139\155\207\204\243\243\031\121\055\163\181\148\071\182\191\138\125\229\128\075\231\023\248\169\219\222\195\150\153\035\108\185\226\007\057\116\100\051\179\023\175\101\235\165\021\094\240\211\187\248\220\147\013\206\110\042\117\080\036\158\152\134\059\063\141\014\173\133\239\121\009\242\146\011\145\107\183\161\131\033\180\173\131\075\235\041\060\186\031\022\230\097\172\023\174\024\117\161\143\103\058\177\190\230\167\116\156\186\206\038\165\051\118\193\193\218\138\020\005\060\131\230\122\067\214\186\034\159\047\200\043\094\036\114\195\245\024\171\216\070\155\207\045\089\054\069\041\215\239\223\195\239\111\249\044\235\167\238\193\187\182\078\241\038\007\065\135\047\008\168\126\056\194\063\030\131\230\197\052\023\046\166\157\212\215\089\134\197\126\190\253\077\236\254\029\243\250\070\214\059\194\171\206\020\055\060\250\162\109\255\185\186\118\236\149\214\214\037\148\070\002\107\122\044\115\081\129\178\039\020\053\225\112\172\156\072\066\036\018\042\213\132\029\105\196\181\054\165\178\162\072\077\089\219\132\205\139\150\209\069\101\116\201\082\169\089\060\207\016\027\176\126\150\017\166\218\073\102\037\191\235\108\228\075\183\196\138\100\126\212\017\159\237\142\233\179\175\073\059\251\070\190\067\027\086\095\054\025\208\236\009\218\149\216\117\062\171\106\161\137\067\110\012\046\198\246\243\023\148\093\107\201\162\071\098\122\067\184\102\102\133\151\157\154\230\197\103\206\114\213\066\202\100\059\100\169\215\113\145\110\154\158\227\023\062\247\039\172\127\242\227\132\135\143\035\210\207\193\205\183\112\064\135\249\143\079\029\224\101\251\062\138\073\150\185\235\005\223\205\129\011\055\112\213\212\004\223\127\255\135\025\174\029\224\204\098\149\079\159\158\163\110\010\188\245\149\030\191\247\093\143\176\251\130\089\180\220\203\209\185\016\027\249\048\215\066\143\029\067\172\133\237\059\096\093\009\233\015\145\169\058\124\097\015\050\211\128\245\131\224\135\174\050\189\107\029\012\228\114\247\010\071\107\112\180\138\012\057\234\053\253\225\106\178\011\174\047\232\112\013\078\055\208\145\162\203\095\006\003\117\168\150\208\081\204\139\012\084\125\116\164\130\014\149\089\024\173\112\100\205\000\131\225\016\215\029\122\132\248\222\187\137\099\075\113\187\193\244\164\152\017\139\246\249\052\158\106\035\203\032\226\248\214\210\169\250\186\116\199\138\046\037\162\191\184\201\158\217\243\205\056\192\055\116\002\000\092\083\253\153\099\211\239\123\227\031\086\174\056\245\167\202\076\161\108\170\140\151\250\040\121\253\204\085\013\235\074\150\203\042\033\119\054\065\010\069\174\181\194\027\102\219\092\183\036\108\093\020\206\172\008\039\235\150\178\103\024\016\067\059\001\027\024\150\002\229\216\160\242\240\176\114\112\064\152\040\195\074\069\092\129\168\171\033\254\220\033\207\089\049\055\031\126\004\029\088\191\019\014\229\001\171\135\163\055\107\023\039\041\006\154\170\206\160\069\241\113\083\118\180\187\068\157\085\058\243\190\027\017\188\084\145\196\109\140\180\021\233\053\104\191\199\186\254\148\055\061\118\156\239\062\248\004\155\038\031\163\210\158\102\170\103\007\015\190\224\077\156\216\190\003\035\112\213\228\017\182\030\125\148\098\251\036\030\030\205\130\207\114\177\072\218\180\148\206\078\017\068\203\068\149\030\150\135\156\036\160\057\056\065\208\094\070\072\025\242\045\149\139\111\096\224\134\075\120\197\134\175\208\019\253\034\175\095\031\115\101\249\251\057\248\238\011\217\211\188\018\115\253\133\232\171\095\237\082\171\181\125\072\156\013\251\122\234\044\250\196\195\080\040\099\214\244\099\111\216\010\209\006\052\244\220\239\144\157\178\156\089\070\143\207\033\155\251\145\130\231\224\079\155\157\214\190\059\025\164\104\208\200\065\184\130\172\210\184\179\077\071\179\157\091\091\017\146\136\082\240\208\178\039\199\045\252\205\198\018\183\236\220\198\245\187\119\193\224\025\132\042\182\161\016\166\084\222\024\225\111\013\105\254\197\010\237\059\091\132\141\050\134\064\173\227\002\161\168\137\068\063\182\226\055\239\036\250\167\109\245\159\197\001\000\146\181\075\127\031\197\179\175\245\101\230\123\042\225\098\218\227\173\019\024\227\229\035\022\073\070\024\014\075\188\120\243\024\095\172\042\183\212\219\188\233\147\167\024\057\093\033\072\002\214\133\033\215\182\113\253\158\234\164\014\052\044\096\139\069\234\189\194\203\215\008\079\140\193\067\163\194\167\199\097\098\144\213\243\042\055\232\078\001\077\114\041\021\237\238\186\202\147\051\151\129\225\244\060\179\097\014\221\076\211\014\013\002\086\203\139\089\072\038\245\172\082\235\227\016\015\001\063\085\054\086\035\110\056\179\076\079\154\240\072\165\196\147\082\036\045\022\024\110\091\222\121\248\056\223\127\247\007\216\184\120\031\129\157\066\180\069\218\156\097\091\243\229\220\023\011\097\059\097\236\248\097\130\116\193\013\158\179\066\091\224\104\033\096\098\091\153\153\065\136\102\103\104\014\109\100\121\141\007\139\109\204\193\195\004\113\013\065\105\013\014\018\191\232\026\130\141\134\177\112\063\164\103\080\147\048\182\252\030\110\153\191\140\189\213\159\071\131\139\096\247\136\131\071\207\054\145\227\179\232\214\033\088\055\130\172\217\002\105\011\202\161\227\014\025\131\044\180\145\123\015\163\195\101\184\126\043\092\054\134\108\025\130\129\016\181\025\001\193\042\156\108\186\092\096\083\001\054\151\051\192\043\219\148\242\040\247\068\027\077\044\108\047\161\021\003\059\202\217\051\206\030\178\133\195\041\028\091\127\013\055\214\039\073\143\060\068\123\223\030\162\233\026\102\107\074\225\022\040\094\157\082\248\093\097\249\163\109\154\031\072\241\014\021\240\108\081\061\245\189\084\236\145\216\164\239\218\021\205\126\147\230\255\077\058\192\250\027\238\092\158\127\106\203\239\024\127\233\090\227\085\215\163\243\086\100\094\046\030\169\099\117\020\047\236\099\220\246\017\046\014\176\049\142\040\079\237\035\156\051\064\063\152\038\198\008\170\001\216\058\072\128\152\017\060\111\035\125\075\107\184\164\030\176\163\106\184\108\081\049\045\248\132\017\038\189\012\057\082\113\177\118\152\025\102\234\084\202\092\210\074\023\178\228\254\036\249\188\219\206\169\128\067\049\018\242\174\074\164\034\153\221\107\038\243\225\016\032\157\183\136\163\077\119\144\172\027\143\047\240\067\015\238\231\218\099\079\209\215\092\224\142\205\023\241\011\223\243\010\230\125\225\069\123\038\120\211\125\031\100\211\194\109\248\186\220\241\195\178\174\176\133\004\105\165\244\215\098\118\180\023\208\215\014\081\127\096\153\210\089\031\235\151\180\085\040\072\075\219\212\095\020\016\220\168\012\087\138\012\076\165\240\084\066\079\201\096\072\073\129\185\158\094\086\006\066\006\237\010\225\029\167\104\158\016\010\111\245\040\173\095\225\251\254\135\199\199\110\027\231\108\224\018\123\169\041\220\179\031\123\228\017\152\188\004\243\154\155\224\013\047\066\147\024\029\043\035\245\024\013\060\152\170\163\079\236\129\193\126\244\130\117\048\090\128\001\223\169\149\037\042\248\198\105\193\046\053\161\025\032\027\138\168\233\130\138\029\160\033\185\144\175\166\089\078\103\232\212\055\028\172\237\170\221\234\135\212\238\218\066\242\133\171\048\103\103\049\205\042\005\157\195\154\021\090\031\104\210\124\097\074\241\077\150\190\239\131\242\011\044\139\127\217\160\245\169\072\138\243\061\237\196\240\135\155\147\137\189\223\172\241\127\211\014\000\240\228\151\094\242\224\149\047\253\135\191\008\205\202\175\138\172\008\084\017\111\017\159\030\060\025\160\157\108\002\187\134\254\184\142\105\222\235\166\021\154\053\096\155\162\026\131\006\008\205\204\017\070\033\217\164\196\187\196\196\155\041\173\244\113\097\051\228\141\034\204\246\192\039\124\136\251\220\117\053\205\208\034\015\093\157\232\072\087\181\149\174\034\146\102\193\078\087\034\110\113\066\088\197\206\083\112\185\117\108\033\054\174\051\012\024\041\025\006\023\098\078\246\120\068\069\232\109\037\188\241\145\199\121\237\189\127\073\079\235\048\216\132\093\149\215\049\104\094\074\051\014\120\254\222\007\216\048\117\059\001\203\056\141\151\180\019\191\054\066\197\150\125\006\154\045\070\154\179\112\101\139\122\043\197\063\155\058\116\216\088\164\000\158\105\097\214\133\196\247\078\195\108\021\233\223\196\150\141\003\152\253\041\074\129\149\190\205\036\166\072\233\240\060\237\059\103\105\047\129\255\002\193\091\111\041\141\011\193\104\000\203\022\169\037\144\006\014\041\240\075\032\161\131\106\215\151\032\045\035\251\167\209\167\079\033\151\238\128\145\030\184\246\114\100\160\023\122\195\085\192\160\169\240\244\018\140\020\097\083\009\046\025\164\123\034\162\042\072\042\112\184\238\104\027\155\203\176\161\176\090\251\232\208\076\084\088\072\160\110\097\157\207\112\191\199\166\041\139\119\090\048\105\001\197\007\233\197\215\000\127\046\034\250\104\157\250\151\234\068\223\175\148\222\208\102\232\063\033\209\173\169\169\189\047\253\100\237\011\197\015\125\043\140\255\091\226\000\047\250\241\255\163\103\159\024\120\175\231\055\110\053\166\113\139\049\181\020\166\196\077\237\094\135\145\023\147\070\049\081\173\142\151\030\119\086\167\051\064\019\199\056\011\028\228\142\065\245\140\008\019\144\078\041\141\107\133\120\007\097\050\200\149\126\200\117\131\062\247\246\193\084\001\135\197\251\089\208\031\103\033\140\159\061\112\055\184\101\213\248\201\190\111\113\204\084\196\033\027\030\206\200\179\010\167\026\039\075\196\178\186\002\085\193\080\105\010\223\115\096\138\177\189\135\248\155\023\092\204\225\075\214\176\126\190\198\085\071\238\163\220\120\216\093\068\010\164\227\253\068\069\159\178\052\216\177\099\015\222\125\083\164\081\001\215\177\100\017\049\152\160\064\210\083\002\031\074\113\157\112\246\012\156\158\165\231\149\021\162\047\044\010\038\192\239\171\080\150\128\210\123\206\208\124\060\034\153\014\232\121\173\143\185\206\016\014\149\049\038\196\074\129\229\165\128\248\209\179\140\155\132\194\088\129\210\127\025\193\191\100\022\036\228\241\083\155\153\062\083\064\014\158\066\159\124\012\217\121\025\122\241\069\048\190\017\134\074\074\042\066\004\164\041\186\231\036\060\253\180\163\066\188\238\010\120\209\069\046\036\202\106\046\120\234\118\242\217\166\251\251\134\018\082\050\153\050\141\205\186\177\156\047\104\156\066\059\043\168\249\121\024\009\146\100\168\141\168\131\156\091\041\104\192\214\193\054\059\174\062\073\116\102\047\233\211\015\225\181\039\240\156\214\051\136\143\079\047\050\083\036\250\227\058\115\119\165\090\121\139\053\229\023\123\019\253\191\082\248\157\241\047\204\045\127\219\056\000\192\248\021\075\147\179\251\195\255\030\208\254\080\088\088\092\139\046\090\049\158\168\052\177\058\133\162\217\104\209\101\156\230\238\002\025\208\175\034\005\020\039\153\238\222\076\029\136\005\173\032\177\162\203\219\040\206\141\114\205\180\199\171\006\224\014\096\182\004\081\175\228\051\042\028\145\044\155\203\224\048\125\061\055\012\202\041\228\177\187\036\190\168\011\151\050\140\062\167\068\043\208\239\117\078\018\255\076\204\208\222\069\118\045\027\214\213\061\014\175\088\134\023\235\058\176\112\196\001\082\226\097\131\054\213\221\134\069\105\179\182\052\207\246\159\057\131\006\077\090\127\153\080\104\021\221\007\105\128\250\033\081\185\012\137\082\090\170\209\219\088\065\030\107\019\190\105\144\214\117\013\218\079\132\180\151\082\182\020\027\092\180\103\030\255\144\193\171\244\081\018\215\122\058\071\145\152\094\124\021\022\079\029\194\211\141\220\178\101\152\209\189\211\168\053\072\159\033\145\139\120\120\246\101\180\131\117\152\218\041\180\058\135\046\173\192\206\016\214\142\184\103\112\112\014\169\159\069\046\092\203\150\027\122\041\150\061\166\194\121\150\138\045\108\033\064\045\152\233\024\142\207\162\219\134\097\180\008\055\173\205\222\180\058\248\084\212\245\168\076\183\144\177\016\045\010\236\234\237\074\002\220\198\034\045\133\035\077\087\053\030\246\096\196\087\070\092\056\233\247\036\050\248\246\026\225\075\143\082\187\099\154\248\043\117\252\199\193\204\005\160\033\054\019\097\246\147\138\202\083\158\052\254\087\051\110\220\155\190\107\221\237\023\061\008\247\124\171\236\255\091\227\000\000\007\247\175\255\210\037\151\159\249\099\108\252\095\021\245\017\163\170\139\210\138\167\193\040\210\172\163\073\029\164\045\231\246\064\230\219\181\017\100\005\087\045\019\023\227\080\071\172\193\091\233\227\138\201\002\069\035\092\052\163\028\236\087\158\092\047\060\061\000\043\101\147\239\054\066\202\234\073\144\146\161\068\238\123\146\143\037\112\205\048\034\070\092\024\213\006\154\138\052\044\218\159\177\063\005\164\014\181\057\248\200\224\006\070\215\111\229\112\043\133\102\066\041\244\041\025\193\136\113\195\045\118\197\052\094\091\164\117\214\178\125\120\153\209\205\135\040\254\074\076\099\192\016\189\187\069\097\049\004\148\037\148\147\089\133\121\184\186\194\064\106\241\015\010\233\221\049\094\205\163\024\132\172\155\169\051\062\145\176\109\126\025\031\143\098\123\146\029\203\011\132\053\203\108\171\066\100\122\193\088\022\119\093\065\101\253\118\054\052\231\096\210\210\252\220\016\193\075\047\226\031\030\188\142\219\063\209\003\027\003\244\250\237\152\117\067\168\244\187\004\200\019\116\057\133\135\014\160\083\095\097\044\221\194\159\252\222\046\118\021\230\056\217\152\227\174\165\181\252\217\254\173\204\047\247\099\015\204\193\125\015\064\227\114\120\225\078\183\041\036\217\014\145\023\245\090\022\157\104\032\189\062\148\124\119\042\119\215\075\188\140\067\213\074\144\216\003\207\119\069\077\071\229\102\062\129\070\121\154\209\173\015\082\122\253\028\193\015\248\036\071\160\117\087\139\246\231\027\216\067\062\065\051\064\048\034\018\026\211\146\207\214\239\169\191\071\228\158\111\128\241\243\047\224\000\055\191\254\184\157\122\186\252\110\067\122\173\231\233\235\060\082\133\024\223\051\024\099\072\023\107\164\113\140\205\098\098\201\071\112\107\226\248\244\008\174\019\156\236\164\016\160\031\213\035\072\115\156\202\124\153\043\218\030\023\022\096\182\034\028\154\084\238\189\218\242\241\082\155\195\073\128\245\252\085\204\190\155\110\013\157\211\160\083\026\136\112\047\115\069\097\065\161\134\131\055\151\020\070\212\113\226\023\192\122\001\039\055\250\156\012\021\182\000\035\062\203\117\159\051\061\155\232\093\153\032\148\147\132\111\243\152\221\092\036\153\245\216\222\191\068\073\102\097\168\073\229\231\045\237\237\037\090\191\213\194\063\234\177\228\123\076\249\006\172\101\163\070\148\109\130\215\172\144\254\255\150\008\155\066\165\176\200\015\157\093\166\216\178\012\086\079\128\081\202\182\193\173\167\023\249\068\176\068\117\046\036\042\172\165\201\010\199\174\185\138\104\243\022\218\119\156\197\200\058\150\239\046\243\232\223\189\134\255\242\158\003\156\152\056\134\124\111\019\118\244\161\189\099\112\006\100\170\138\144\096\250\202\226\109\040\017\165\227\236\190\032\230\186\225\063\098\200\251\123\182\150\096\244\161\235\185\227\011\223\069\229\186\215\033\151\251\076\044\140\145\140\015\208\233\219\054\138\044\088\056\091\135\205\037\071\232\187\188\223\213\068\020\167\247\164\234\134\116\207\068\174\071\185\108\144\075\251\178\119\033\171\125\032\010\083\039\099\078\092\212\100\219\104\027\217\208\066\124\075\048\006\193\053\030\229\127\087\164\249\160\208\254\187\150\166\143\096\116\037\056\152\022\248\255\118\212\106\075\223\074\227\255\150\058\000\192\218\139\026\139\179\079\135\255\189\088\142\047\050\170\059\085\061\043\082\017\172\144\204\085\177\169\197\230\211\223\073\081\205\039\012\217\142\212\008\036\008\205\172\196\059\003\156\133\116\018\169\246\226\215\132\176\224\081\014\044\195\189\203\220\116\117\047\223\221\215\195\123\030\076\185\205\042\075\195\062\237\028\030\021\240\087\156\007\036\197\108\055\178\234\226\212\133\012\211\111\131\054\065\162\012\195\110\040\044\056\132\073\231\051\207\241\005\140\117\047\216\192\158\180\036\255\101\247\191\227\229\059\095\198\181\107\030\228\146\151\079\115\124\121\012\137\090\236\234\155\036\244\170\174\196\080\142\041\126\063\052\199\075\084\127\037\162\117\214\071\250\122\240\016\250\235\085\036\173\034\248\004\245\030\144\008\191\085\229\162\003\143\034\038\197\036\243\008\062\198\054\217\114\230\049\158\055\116\057\103\074\131\212\138\131\212\195\034\147\131\061\180\073\057\085\092\195\039\070\095\194\060\101\190\112\251\021\028\247\119\098\174\092\131\140\245\146\034\144\128\076\087\209\007\063\007\058\033\111\249\149\151\083\124\227\006\254\234\203\195\108\188\121\130\162\247\021\082\169\162\141\002\165\247\127\129\159\185\251\113\214\061\111\015\003\255\225\022\222\119\195\069\188\239\136\178\212\138\016\009\220\064\142\249\008\061\176\232\136\120\027\138\224\231\249\000\217\064\045\133\122\130\078\180\144\225\000\173\128\006\089\185\037\205\120\085\153\194\093\099\033\097\174\086\132\241\049\176\147\040\078\251\095\253\004\179\169\174\149\053\001\197\043\003\137\015\165\043\139\031\142\126\107\211\109\237\039\191\213\198\255\045\119\000\128\209\139\162\039\022\142\006\255\205\120\201\031\011\012\044\037\130\135\165\212\092\066\109\156\041\162\228\101\211\012\155\209\238\094\159\092\043\046\207\021\150\064\039\144\040\066\237\018\237\086\021\251\093\066\229\231\122\241\074\107\184\252\195\235\248\249\039\070\185\105\109\153\167\055\166\060\084\177\156\233\053\088\035\236\092\180\044\043\060\214\111\176\205\140\081\217\080\152\207\184\059\101\119\015\174\103\057\123\057\043\064\021\130\090\202\134\102\139\196\131\201\160\064\218\000\134\013\205\129\034\015\172\221\201\147\233\038\070\042\059\089\243\055\011\076\141\015\016\244\150\169\020\055\145\200\165\004\242\056\104\011\149\136\194\173\009\067\127\222\199\019\031\044\051\051\224\206\181\116\097\017\177\013\132\036\123\012\062\062\085\146\218\007\017\041\003\041\009\005\218\038\097\185\061\197\182\000\086\198\070\120\108\237\165\028\028\170\112\122\112\152\040\021\062\092\024\160\110\067\090\225\056\113\207\086\184\108\043\058\102\208\064\144\249\020\218\006\093\110\067\123\129\139\046\156\227\151\094\120\031\247\181\119\241\151\227\023\016\213\132\197\015\037\012\092\224\081\188\082\025\249\001\159\023\012\044\050\180\235\175\041\251\255\192\174\043\111\225\146\177\183\243\043\031\220\160\051\181\117\176\109\068\116\077\000\215\143\194\096\152\021\018\197\149\132\023\018\168\198\176\185\232\036\026\043\158\059\033\242\097\187\070\209\197\020\089\073\097\093\017\245\044\189\227\049\027\135\002\028\055\196\056\058\073\154\145\008\125\069\053\134\193\056\245\111\050\127\058\124\081\241\035\220\246\053\183\249\062\183\014\000\048\181\048\248\183\235\135\022\047\020\207\251\165\249\212\051\190\040\131\073\035\019\126\206\192\120\001\233\250\074\198\243\203\159\024\110\139\110\002\167\192\182\004\025\032\149\037\226\023\159\161\244\107\195\016\012\019\255\214\026\228\246\089\118\004\023\176\233\196\048\245\061\030\103\251\010\156\030\080\090\198\050\018\165\220\215\087\228\208\088\015\203\161\071\071\091\051\039\227\197\093\213\100\197\125\207\066\216\182\188\124\102\137\087\157\126\154\086\104\249\224\142\075\121\164\061\232\102\020\100\194\185\141\066\200\169\198\008\167\106\195\208\111\144\033\143\255\121\239\014\238\143\127\148\155\118\030\100\227\208\010\099\125\167\217\048\060\077\239\229\010\195\207\103\241\011\030\133\133\152\161\164\143\118\097\019\068\051\196\018\032\094\136\231\151\176\097\063\085\122\056\229\247\051\081\030\098\174\056\078\171\119\007\123\074\189\060\238\005\028\189\244\101\028\075\013\075\075\006\214\120\156\026\044\193\198\171\049\027\214\160\189\094\038\033\014\230\068\013\125\112\063\090\025\132\117\155\144\075\110\229\013\111\250\034\023\141\127\132\251\142\188\014\019\092\197\196\151\155\044\126\056\194\223\045\248\239\085\202\175\137\040\191\216\096\042\009\086\087\040\218\219\121\219\218\073\061\176\176\153\119\125\254\133\068\111\124\179\227\011\245\020\245\028\185\010\001\093\104\193\254\005\100\112\029\058\018\064\159\201\026\156\204\234\232\165\070\042\058\031\033\107\066\144\148\129\001\097\208\095\192\038\115\096\018\172\021\052\018\108\091\241\123\020\245\212\075\124\115\091\107\206\252\254\200\181\181\111\186\224\245\047\234\000\023\093\059\147\158\124\184\231\093\003\227\131\087\070\148\094\061\028\199\118\184\186\128\135\102\134\159\203\032\186\201\051\029\254\125\135\140\147\203\157\213\028\233\065\151\072\189\038\246\053\013\074\191\182\130\070\030\201\175\142\225\127\110\035\038\061\134\152\195\020\106\107\040\104\133\097\207\231\018\111\005\107\155\216\160\132\191\233\098\062\090\184\152\039\135\123\086\033\190\172\157\085\059\059\084\238\115\128\085\046\154\175\242\099\071\031\229\234\211\119\017\007\077\250\204\034\127\210\127\061\251\007\215\082\095\140\093\220\164\069\167\039\026\136\027\026\023\089\142\028\239\231\200\211\047\228\253\119\063\143\162\087\103\116\112\133\011\054\071\140\247\180\153\235\089\071\075\122\241\125\195\221\107\046\230\236\037\063\075\177\181\130\134\037\210\032\196\020\203\180\164\196\164\087\225\104\161\196\089\241\105\006\101\252\048\160\033\030\081\044\208\051\140\158\092\068\246\204\097\094\058\134\221\092\065\217\238\084\218\172\083\078\070\005\093\168\161\051\135\161\188\030\054\108\193\091\051\196\214\109\069\210\006\028\251\066\013\123\102\138\117\067\009\149\205\142\009\168\009\136\177\104\089\073\022\060\234\127\047\120\195\208\243\202\039\249\201\055\030\096\221\184\199\189\023\221\204\103\167\071\104\218\033\032\016\153\108\067\193\067\071\124\087\087\040\172\065\203\190\075\150\037\043\002\044\038\110\195\024\241\093\019\253\096\152\041\114\164\092\053\150\050\022\076\098\211\042\098\029\183\090\124\212\120\134\052\181\158\077\216\019\183\248\149\145\107\163\185\127\046\227\255\103\115\000\128\205\215\214\102\103\142\061\255\023\247\047\012\111\024\073\218\087\140\217\070\234\097\133\076\226\098\053\071\061\095\215\211\005\148\046\040\106\073\060\016\211\018\139\189\113\142\254\223\080\052\054\180\126\035\161\240\217\004\099\219\238\087\176\135\065\134\064\011\174\201\059\089\070\240\048\081\137\045\211\045\046\217\188\131\061\061\061\046\200\178\089\013\065\113\125\010\057\114\148\213\006\054\086\091\252\251\147\123\185\250\244\103\233\111\063\161\180\151\248\174\189\007\101\077\115\154\071\154\183\178\167\183\193\166\151\087\057\052\209\228\201\019\099\076\054\215\097\131\017\072\012\052\003\008\071\136\017\226\084\089\089\182\028\219\155\058\145\170\053\006\046\243\073\002\229\206\241\049\238\042\141\225\069\142\092\102\125\103\052\233\098\086\133\238\203\090\230\114\228\042\182\029\092\157\209\050\020\098\055\008\163\165\206\249\026\009\114\232\000\090\157\133\203\047\134\077\067\208\184\217\037\063\061\030\130\143\095\232\229\240\087\054\242\015\191\191\031\042\127\199\198\095\089\195\248\255\009\000\067\176\057\037\167\054\199\123\012\237\223\086\076\031\132\059\149\013\087\213\249\153\043\191\040\063\232\143\241\235\095\121\003\239\218\083\020\075\063\250\200\089\068\091\200\139\119\162\101\015\054\250\142\005\154\247\060\167\192\153\022\186\028\067\169\223\209\073\060\129\040\197\215\006\207\027\058\065\175\183\135\164\182\068\090\131\194\026\085\241\004\155\170\177\009\039\227\182\249\185\193\011\211\111\073\181\247\057\113\000\128\053\219\110\223\183\254\099\255\233\087\111\025\077\254\170\152\052\070\004\107\053\035\205\231\161\143\226\000\152\156\151\038\121\207\143\066\162\049\233\205\224\189\054\162\116\085\029\077\012\245\255\207\224\223\094\192\088\031\168\101\108\193\005\208\101\148\000\180\013\212\017\241\016\134\168\180\167\217\086\093\161\048\050\068\043\231\018\229\100\184\078\163\135\187\025\047\181\060\111\105\145\151\076\221\079\095\251\001\117\250\022\041\195\241\113\110\061\243\000\215\214\014\081\127\253\009\198\095\085\165\065\204\177\249\221\124\228\192\139\249\243\234\171\168\214\003\252\214\050\137\241\092\245\213\090\055\116\079\003\167\140\093\113\206\173\054\043\074\120\062\105\069\032\114\083\090\008\060\232\151\142\230\126\167\079\162\214\068\038\103\241\251\011\132\197\050\108\046\018\245\149\072\037\163\131\136\032\043\013\116\242\105\168\079\192\209\010\092\112\013\092\187\001\206\040\052\098\210\070\157\169\249\062\026\165\113\106\156\129\086\157\114\184\168\225\133\013\052\141\073\078\250\018\239\021\010\215\065\112\129\193\092\111\097\201\034\069\017\107\021\177\179\012\044\254\037\091\111\059\068\112\226\135\217\241\186\155\153\220\018\177\184\044\171\180\118\113\161\161\044\088\087\023\232\053\238\100\024\044\056\084\046\134\092\131\102\168\024\113\233\224\097\060\239\048\090\116\209\141\027\253\160\146\036\044\039\137\252\247\129\157\233\093\255\220\198\255\207\238\000\000\019\159\249\228\237\047\121\195\091\126\093\231\103\126\043\129\030\095\177\006\021\043\210\233\240\089\229\237\175\146\248\045\041\049\017\073\223\010\253\175\078\208\196\082\253\093\072\239\003\068\049\212\240\009\240\008\178\206\246\038\174\058\019\163\154\224\100\244\026\004\233\050\155\163\058\149\068\105\165\089\145\044\191\076\094\017\246\001\011\189\077\203\213\139\083\140\053\014\099\100\017\119\058\089\032\065\086\238\071\054\181\024\127\091\066\088\090\036\072\019\174\030\127\144\082\127\196\199\238\125\062\190\248\252\244\155\030\064\218\019\156\154\170\048\057\063\200\129\051\021\022\022\070\104\203\032\173\161\033\180\208\131\068\049\070\103\049\081\140\009\012\018\213\193\047\067\123\136\032\133\162\077\040\039\150\094\141\233\247\044\163\043\075\172\107\156\101\164\109\241\207\084\153\026\223\198\167\111\190\140\147\013\015\153\109\066\203\096\250\203\216\173\087\160\103\135\097\227\122\215\111\028\187\121\094\236\063\136\157\250\010\143\236\024\224\109\191\112\005\175\254\241\065\254\252\200\213\026\174\063\037\216\006\026\041\141\015\170\038\127\170\018\255\144\071\239\047\167\012\252\190\162\013\240\183\228\167\177\165\061\211\096\226\139\199\144\233\047\242\179\239\076\024\252\089\195\187\247\236\224\203\147\053\218\105\133\206\060\229\189\243\142\244\118\221\144\171\169\100\226\002\036\110\196\041\070\105\156\158\228\224\189\119\113\211\139\038\177\190\197\020\084\109\002\054\037\078\172\252\225\202\146\124\240\095\194\248\255\069\028\128\191\250\099\123\205\149\187\222\171\079\239\095\107\241\126\193\233\007\187\003\160\235\020\208\124\044\158\228\205\136\170\068\149\134\020\110\181\110\034\090\011\042\111\009\072\095\164\036\251\154\196\123\218\180\031\134\224\084\137\048\233\069\164\157\245\078\056\018\144\027\010\081\039\074\206\210\142\150\051\250\052\121\091\031\171\074\091\057\165\090\232\177\202\198\198\060\133\104\214\117\087\118\054\055\067\171\178\072\240\099\037\130\075\235\217\152\036\007\223\070\081\149\102\171\205\120\079\204\191\191\244\111\217\088\184\155\200\086\104\038\067\076\174\140\178\080\219\204\124\123\051\239\061\245\042\110\155\216\206\197\227\085\126\230\186\135\232\073\159\196\243\155\148\188\002\081\163\194\169\015\172\080\250\188\097\060\049\012\199\117\042\073\139\098\178\066\049\109\081\178\049\161\109\018\199\017\095\138\222\204\157\151\095\004\139\109\244\145\039\192\250\232\085\151\035\023\094\128\110\219\130\172\015\092\005\189\233\016\039\187\050\007\173\121\238\191\191\197\244\210\016\215\190\230\098\254\242\179\187\209\201\227\052\031\073\040\238\022\188\017\067\020\199\068\007\112\205\064\099\078\119\053\157\010\104\220\097\009\047\130\194\046\143\190\231\247\035\183\027\134\188\199\249\238\181\183\115\253\192\149\124\232\232\107\248\157\059\182\051\023\110\131\158\018\178\185\023\109\100\013\079\121\142\165\234\078\128\020\042\189\049\239\184\098\129\043\134\038\177\090\067\172\043\014\088\043\026\181\229\125\173\150\252\193\134\043\147\248\235\180\178\111\099\007\000\046\251\169\159\140\014\134\155\127\215\026\179\065\085\223\150\209\246\085\208\142\188\076\142\005\101\242\084\088\018\100\007\020\174\241\208\134\135\206\130\049\049\222\078\067\241\026\207\073\084\030\087\090\159\109\082\251\187\152\224\128\079\081\203\089\167\134\201\026\114\125\106\065\047\251\011\005\170\057\191\063\167\079\119\218\198\232\208\033\234\042\044\023\202\164\094\009\098\131\106\130\138\146\208\196\190\196\167\231\245\041\174\120\224\026\053\092\187\065\008\008\131\065\131\178\057\133\218\105\124\160\207\059\070\255\176\032\067\030\009\023\114\219\194\053\016\111\101\076\207\240\198\075\222\079\159\255\069\212\070\238\119\182\037\090\125\005\106\237\136\210\223\064\216\244\017\194\236\089\248\089\175\113\140\210\195\166\197\051\172\095\170\161\149\094\054\106\157\233\084\153\106\054\169\246\133\216\094\223\077\184\249\210\017\104\054\208\237\187\097\235\005\224\181\025\027\159\096\176\119\010\019\015\032\117\149\217\063\120\156\133\102\139\161\223\018\202\223\155\138\246\120\004\219\061\076\095\102\123\106\168\127\070\168\255\170\226\221\036\140\253\137\176\251\141\027\040\133\223\133\172\121\024\210\067\172\101\047\239\028\184\143\167\239\223\197\029\235\223\193\232\203\175\227\136\245\105\216\062\215\060\019\101\021\255\068\225\120\019\105\052\121\217\107\099\254\243\141\079\051\102\166\080\107\221\024\134\004\073\018\062\222\142\229\215\198\047\075\086\254\165\140\255\095\204\001\000\118\069\039\171\103\252\109\191\228\089\250\080\094\135\083\220\035\107\240\233\238\098\236\048\169\204\156\209\214\031\037\216\105\031\123\002\161\238\099\070\004\217\109\241\111\178\004\215\167\244\252\068\074\252\010\075\243\143\035\090\255\016\019\054\043\120\082\064\008\073\101\144\147\189\219\121\120\112\152\056\200\227\213\085\187\095\213\188\116\095\111\021\012\103\138\033\045\191\064\047\185\124\095\155\104\123\076\229\103\135\048\035\147\168\213\076\094\200\041\070\041\158\040\066\040\013\124\211\204\154\065\028\005\201\253\122\009\173\180\205\076\093\193\015\024\027\104\169\175\199\177\233\202\170\166\145\180\008\182\251\012\254\118\129\218\102\168\191\043\162\208\076\240\197\035\108\106\214\151\024\096\072\024\092\122\154\203\030\127\152\127\087\232\229\250\197\135\152\047\111\225\137\234\028\255\183\088\226\209\158\016\022\090\232\137\003\208\094\132\222\053\176\105\029\210\087\225\085\175\217\207\168\124\142\201\211\030\182\089\103\196\044\082\153\076\053\061\036\034\183\164\244\188\025\208\148\116\218\016\077\249\020\119\040\193\040\200\096\246\028\108\074\026\042\182\191\151\052\133\246\041\240\134\160\119\224\024\191\240\250\009\094\027\213\217\253\130\119\240\241\195\235\249\147\061\235\152\140\215\035\137\231\036\032\013\224\091\214\014\078\243\083\151\157\098\148\123\073\147\057\055\126\086\049\073\034\119\053\027\242\115\107\047\073\190\038\073\243\127\149\014\000\176\033\057\118\246\172\183\253\103\085\181\223\168\190\048\227\103\230\227\029\187\198\060\186\238\246\096\178\162\252\223\000\015\139\016\056\100\231\148\146\060\214\038\254\088\068\099\071\155\194\091\083\202\223\155\208\247\155\134\218\150\132\214\159\054\169\084\067\148\144\150\041\114\184\056\200\201\098\111\038\147\146\053\110\100\050\061\093\002\051\016\008\017\194\241\176\076\213\235\101\024\131\072\074\082\138\008\222\217\075\112\109\021\108\068\174\082\128\230\138\152\005\197\136\148\252\008\079\090\089\123\178\100\167\132\187\072\012\212\034\005\082\214\015\044\019\202\066\071\023\211\209\158\132\248\184\226\245\181\168\252\039\129\011\002\056\026\018\063\025\032\031\111\016\104\057\011\021\019\198\218\135\120\231\177\187\217\208\092\162\082\127\128\237\166\159\117\245\099\220\062\255\066\232\187\026\070\074\176\099\039\204\172\064\255\160\163\042\212\010\148\167\123\121\240\079\066\062\114\199\147\148\046\235\229\234\255\186\139\194\161\064\130\091\109\070\222\081\180\225\177\248\123\066\251\054\075\255\047\250\084\190\215\194\159\010\254\144\224\141\038\068\075\069\108\156\208\060\034\156\253\011\165\239\053\030\125\111\073\217\249\186\022\187\244\126\240\102\249\169\157\087\115\245\218\155\248\195\123\174\229\206\143\183\208\109\059\096\099\129\241\075\151\249\145\139\107\092\210\055\001\241\089\108\210\032\077\140\073\170\250\197\068\248\241\181\087\164\039\255\165\141\255\095\220\001\000\198\211\163\039\038\205\150\159\013\144\191\004\174\020\212\174\042\251\059\227\119\047\091\016\066\140\172\138\217\074\054\143\199\168\071\016\021\009\158\078\073\126\163\078\243\238\136\194\079\091\202\111\047\080\127\076\072\239\136\048\068\180\253\010\199\134\047\100\165\220\219\073\192\220\198\205\042\004\213\169\003\040\105\040\028\239\029\097\062\028\100\051\022\213\022\201\011\013\149\183\198\224\087\207\213\250\113\062\171\098\010\168\077\089\083\088\033\052\045\247\229\172\154\173\089\035\085\156\026\026\169\019\208\237\147\009\052\093\238\052\227\231\055\098\134\065\010\138\020\045\189\111\080\210\099\117\150\247\024\098\004\143\020\131\065\241\040\081\099\215\252\103\179\048\047\193\099\129\234\242\030\038\226\004\122\042\240\178\171\224\166\011\224\148\133\196\135\102\138\248\033\135\238\245\089\156\024\210\131\199\230\025\044\030\148\161\109\103\041\221\020\057\063\110\155\078\003\139\044\064\097\066\137\030\086\042\111\178\020\159\159\186\019\173\021\178\112\114\000\219\246\040\150\013\161\239\211\154\136\233\075\212\209\166\077\027\244\105\138\246\056\047\233\127\140\205\055\127\031\191\114\102\132\199\067\225\214\203\138\188\126\253\041\094\048\114\152\162\158\036\077\079\144\166\177\177\169\124\185\089\053\063\182\238\214\244\240\215\098\059\255\028\235\095\220\001\000\214\217\019\079\078\120\219\126\034\080\249\063\158\114\161\118\152\250\171\057\106\166\147\043\096\178\102\223\044\172\080\087\069\048\040\042\033\197\182\143\189\051\162\117\188\142\092\157\098\158\020\004\215\077\223\008\122\057\213\051\066\203\207\244\252\114\245\137\092\107\040\183\191\188\145\006\161\042\074\098\092\085\172\053\214\166\248\163\101\100\108\017\052\151\168\091\021\172\080\069\124\187\196\006\123\144\231\013\238\037\144\069\086\155\110\086\139\123\137\045\016\197\069\124\027\179\165\060\037\158\023\161\042\216\006\016\168\026\095\240\006\181\123\062\014\222\214\022\149\095\043\179\140\197\126\178\073\041\042\097\058\010\085\085\114\008\043\165\151\211\097\063\211\197\062\072\045\154\164\048\040\096\125\216\215\134\051\039\176\195\003\060\084\236\229\245\087\142\074\177\185\066\113\235\090\045\021\034\049\190\146\044\123\044\255\153\144\206\041\253\063\001\125\063\033\212\214\249\148\095\098\144\032\201\056\084\162\181\079\090\166\255\236\016\140\060\037\197\087\207\049\242\219\010\197\156\199\232\222\084\251\152\176\116\091\139\254\091\143\178\099\215\255\225\143\126\224\026\230\237\044\027\042\045\122\210\039\161\125\002\141\022\104\029\159\049\050\204\189\073\209\251\143\235\110\141\015\062\023\054\152\175\231\196\001\000\214\167\199\030\056\107\182\253\184\192\123\020\118\026\076\042\057\077\008\178\112\069\058\161\138\211\003\232\168\049\145\187\136\059\037\002\010\071\124\244\072\140\184\230\095\020\159\106\113\027\051\133\222\085\148\213\102\124\031\100\085\142\209\099\181\030\096\045\107\091\043\244\183\103\137\130\021\188\255\016\016\222\178\146\017\245\228\156\062\122\231\140\176\165\242\056\239\125\126\015\023\012\236\069\181\006\040\218\050\110\182\087\152\161\131\090\166\209\242\009\226\026\067\193\018\198\075\073\083\193\054\068\077\069\179\185\015\153\016\151\010\142\023\152\016\238\170\049\248\123\069\234\151\024\234\239\170\083\158\047\225\103\229\236\076\031\001\072\040\014\108\161\112\217\155\096\253\152\227\055\005\078\039\073\039\039\224\196\125\202\092\031\201\139\046\145\087\254\220\016\015\092\090\228\169\120\003\065\224\129\066\058\175\180\062\011\230\048\068\047\022\202\047\075\024\188\072\156\136\023\110\254\155\040\180\078\027\162\179\077\104\156\196\164\009\193\250\020\155\218\213\237\192\130\046\248\180\062\031\019\014\196\020\119\029\103\204\159\100\173\119\119\054\117\170\174\074\083\108\021\089\185\075\191\156\140\120\063\186\253\231\226\253\207\149\253\229\203\124\243\031\241\141\175\113\123\236\238\068\244\199\044\122\088\221\076\248\124\224\129\003\108\132\172\145\087\051\065\164\076\022\073\212\117\089\225\173\114\137\036\196\147\010\030\001\070\149\084\042\172\020\055\177\028\148\093\247\065\174\108\214\221\051\108\187\254\223\066\169\157\112\235\210\041\214\212\159\034\185\213\082\250\081\197\020\091\171\185\130\237\052\124\168\136\107\180\044\251\167\184\122\228\099\084\188\061\100\218\020\238\151\019\151\213\136\008\045\027\208\210\128\074\169\069\095\113\198\077\182\017\193\027\004\009\243\030\125\135\187\106\091\168\063\164\196\019\130\138\197\027\111\210\251\159\218\132\191\007\141\221\013\098\077\178\102\017\178\106\121\195\233\218\246\247\067\033\064\090\138\153\136\032\074\161\191\002\061\035\016\183\185\121\247\172\094\180\125\090\215\093\092\033\178\190\076\127\096\145\234\039\012\166\087\168\188\221\016\188\094\008\182\224\054\151\032\133\068\105\126\198\176\252\094\067\060\139\244\190\193\082\121\107\063\178\115\051\082\046\103\191\027\196\211\080\127\220\096\027\066\225\194\148\053\191\232\211\115\107\182\065\072\027\213\025\104\207\106\124\186\041\073\221\098\043\250\185\242\117\222\015\111\255\185\228\057\055\126\120\142\029\000\096\220\030\255\188\133\119\090\097\191\069\061\155\033\064\206\038\221\000\028\039\062\110\242\176\136\060\110\081\020\075\130\147\076\202\220\067\004\161\068\066\192\089\047\098\033\040\100\020\092\200\181\066\059\253\170\089\001\140\196\053\105\108\090\094\228\218\233\199\181\048\058\169\165\159\054\248\227\043\025\077\117\021\065\210\174\063\075\214\109\156\182\090\216\086\070\228\051\078\030\094\194\252\062\161\017\023\105\198\134\161\082\194\088\113\009\107\087\235\016\210\025\009\155\161\070\006\164\039\251\012\007\067\033\197\054\229\183\180\040\253\158\079\237\194\021\098\105\176\154\140\091\122\091\139\012\053\170\128\032\123\230\177\031\255\018\122\255\097\088\059\002\215\191\148\202\181\087\243\252\203\014\227\115\015\109\045\178\114\214\231\200\031\076\083\251\109\197\078\026\122\223\156\210\255\027\022\127\171\163\036\139\017\108\195\176\242\126\165\254\223\045\141\187\032\092\167\178\230\229\107\196\187\104\019\166\080\195\193\178\080\123\200\048\243\155\150\230\147\006\041\041\165\171\019\252\053\078\136\213\184\065\162\218\060\104\100\234\119\148\229\047\153\079\037\129\247\035\163\223\147\060\167\097\079\247\122\206\029\000\096\173\030\251\114\130\254\136\138\062\014\024\117\115\102\072\213\025\191\227\141\250\248\004\024\167\068\149\069\045\054\251\179\102\098\121\206\178\085\060\154\126\015\039\202\067\076\007\065\166\235\153\237\204\153\188\098\167\103\216\090\136\083\250\026\077\094\059\181\135\157\243\183\019\188\037\162\112\107\012\054\113\020\234\124\099\207\124\160\003\030\101\142\096\035\197\102\081\018\171\209\017\106\021\077\133\086\082\161\021\025\070\011\117\006\195\229\076\190\209\237\145\010\098\035\036\089\116\078\072\096\041\095\170\248\035\249\069\178\011\218\132\104\126\005\239\213\134\232\007\082\026\197\026\054\147\147\089\095\059\206\181\019\007\240\073\129\004\106\011\176\216\128\162\079\080\009\229\229\058\037\215\214\015\202\210\156\047\167\039\250\040\149\133\145\075\011\132\189\138\136\117\074\218\037\011\041\180\158\242\104\239\245\144\064\009\110\053\216\203\005\127\141\193\120\226\226\125\015\140\090\108\093\176\049\084\046\133\222\023\027\076\175\187\081\077\093\222\099\087\132\248\052\154\182\068\076\159\181\193\090\249\219\197\191\230\199\007\182\038\207\009\218\243\213\214\115\150\003\156\191\198\237\177\123\167\204\246\255\000\246\079\065\110\144\142\205\229\148\009\205\084\131\087\119\255\124\031\150\172\092\223\209\065\081\143\086\184\150\211\253\059\169\133\225\170\155\119\067\159\073\078\137\016\138\237\152\087\077\062\205\155\014\125\148\190\139\015\075\241\237\006\130\186\099\139\166\138\248\089\229\058\175\217\169\130\117\141\244\032\120\061\093\159\157\179\171\213\177\184\163\121\069\233\001\191\192\154\242\105\138\222\116\039\215\205\073\128\218\050\068\083\138\041\041\198\239\254\140\252\041\168\019\146\030\134\224\069\109\074\151\010\245\237\134\149\119\053\041\205\249\244\054\247\115\243\241\059\248\216\229\087\049\123\229\024\164\047\001\045\067\004\023\207\156\225\063\060\246\105\198\075\011\220\243\248\122\246\236\221\199\238\151\238\228\154\223\010\233\139\012\102\155\237\052\180\196\167\012\213\095\112\213\224\193\223\053\012\252\251\132\222\087\027\188\017\183\013\165\110\078\005\201\241\002\051\127\001\125\111\052\132\059\045\035\063\232\092\089\211\172\176\099\133\229\079\137\086\255\054\053\067\255\145\086\120\035\127\214\247\035\242\063\054\095\154\046\060\215\118\118\254\250\182\056\001\242\181\214\030\125\034\017\253\033\139\189\043\087\128\212\140\120\160\217\046\159\102\117\081\237\250\071\232\118\021\183\181\011\006\137\034\072\114\093\244\252\135\117\181\103\056\086\076\162\188\168\058\193\059\014\125\132\113\189\157\240\039\019\188\029\075\238\109\027\160\176\170\149\069\167\109\033\067\112\028\170\228\106\097\029\073\247\140\046\143\032\158\224\149\013\253\197\038\035\197\073\118\012\156\036\148\172\208\105\243\034\156\170\215\131\150\183\025\053\005\233\186\138\160\109\104\031\135\180\038\136\177\244\222\098\169\060\063\198\027\174\209\251\211\017\133\223\075\105\093\080\005\109\112\089\227\048\155\166\079\058\165\139\109\163\048\088\098\112\165\193\191\155\062\192\141\075\007\241\110\059\201\161\015\183\169\061\248\056\055\152\189\172\189\112\022\255\082\235\166\059\213\061\052\114\049\189\137\064\015\042\237\131\096\074\138\191\222\186\177\081\109\143\180\209\135\177\010\141\022\245\071\044\173\003\154\021\220\109\166\189\148\133\135\086\084\099\049\122\074\150\023\255\142\223\052\091\204\175\014\126\027\026\063\124\027\157\000\249\026\183\039\246\079\203\150\183\171\166\255\075\069\222\108\240\140\040\106\165\051\223\165\187\173\134\188\151\172\227\016\106\017\169\083\136\166\088\095\155\166\018\039\084\083\127\085\234\195\151\172\113\094\145\070\202\181\213\041\126\228\216\167\185\112\241\083\152\031\076\040\190\170\013\210\100\021\222\032\059\088\186\032\032\147\197\248\231\078\102\117\062\155\141\089\021\003\018\128\055\008\219\210\007\249\195\155\199\117\123\223\052\190\046\128\138\180\103\029\247\221\031\118\066\178\029\157\126\036\155\249\169\098\155\066\109\175\210\115\133\224\245\010\198\077\149\116\039\071\216\160\252\038\159\096\075\129\246\175\055\136\239\159\134\100\057\211\044\181\120\237\054\091\142\061\200\053\103\238\160\039\173\145\214\098\182\022\034\046\222\177\150\155\182\031\194\215\051\128\016\031\243\089\250\019\165\112\161\079\207\155\045\061\191\036\180\030\052\020\175\179\110\071\023\032\017\150\063\010\179\095\152\194\027\158\167\103\219\012\035\063\015\225\022\065\115\089\068\148\232\172\175\237\163\086\202\151\088\175\242\082\057\213\156\049\191\122\242\143\147\143\108\015\210\127\049\110\207\215\187\190\237\028\000\096\076\079\076\156\097\195\079\133\152\089\193\254\176\021\041\001\214\096\048\078\180\019\178\228\056\111\170\049\217\044\041\215\116\159\082\072\022\217\025\085\217\028\053\121\042\042\096\115\010\094\066\103\247\221\093\157\231\199\015\252\003\055\156\249\000\222\037\051\084\126\034\068\122\026\153\254\103\119\165\204\245\238\163\110\186\041\226\208\155\156\195\167\104\198\060\131\100\078\144\162\138\215\167\157\028\161\104\038\121\197\134\015\058\110\145\198\032\070\165\083\135\232\026\193\232\144\166\012\111\181\106\122\084\250\095\096\240\042\234\046\032\153\172\099\010\205\039\192\132\150\194\245\045\188\119\065\237\207\042\044\122\163\144\024\214\239\063\206\139\078\028\228\165\019\119\178\123\233\126\212\054\017\021\174\239\153\227\143\127\242\058\118\095\122\027\054\157\193\248\066\123\175\144\252\053\216\017\040\092\237\081\188\037\166\120\003\078\229\033\115\122\141\133\230\253\104\253\158\051\194\246\071\009\189\038\253\207\135\184\109\087\095\154\133\149\187\149\165\191\180\050\244\227\230\169\202\203\248\185\205\191\151\124\238\185\182\165\127\106\125\091\058\000\192\006\206\044\156\098\253\047\023\208\163\062\252\146\096\198\045\198\074\094\032\096\181\179\044\031\038\108\179\097\106\030\066\168\013\118\044\061\197\243\022\046\100\170\112\033\051\133\130\251\109\085\032\081\134\235\053\222\126\230\043\220\122\246\019\072\249\004\133\159\042\016\094\088\115\187\171\116\237\254\110\192\149\104\164\096\081\009\242\111\116\085\173\058\127\005\083\066\036\056\183\100\166\006\052\169\162\109\065\066\016\095\053\088\147\119\192\117\168\032\040\066\050\171\026\029\071\138\023\009\166\087\241\007\044\025\087\170\163\192\169\009\180\191\012\146\064\184\211\018\108\173\209\247\083\107\104\253\093\145\141\039\167\248\185\061\127\207\171\102\190\194\120\251\040\005\091\239\108\020\061\103\031\229\170\179\074\049\062\065\251\176\079\176\081\008\046\080\236\165\022\022\065\173\151\169\234\041\088\136\079\123\104\172\004\155\044\165\055\043\178\018\034\213\000\207\115\005\073\099\148\100\222\144\174\008\193\090\043\229\139\197\174\108\049\159\158\251\052\191\188\230\063\166\079\061\215\054\244\181\172\111\091\007\000\216\164\019\205\035\178\229\079\250\072\015\027\244\119\012\122\169\205\166\201\173\018\014\192\170\138\145\213\080\072\212\034\052\024\171\237\229\150\217\139\056\086\030\228\193\193\245\212\253\128\088\021\191\213\230\133\147\007\120\197\169\219\232\137\015\195\247\249\020\095\147\160\036\221\141\249\121\018\226\190\082\036\247\180\174\037\110\190\111\164\072\224\216\009\166\055\255\214\057\002\130\216\058\082\063\136\086\118\009\094\095\022\083\173\034\075\157\134\080\048\164\013\069\147\078\073\025\151\004\203\106\203\116\000\061\111\116\093\087\018\186\106\237\074\210\166\157\010\183\030\063\160\223\059\121\155\172\137\078\097\036\069\009\179\154\122\138\223\110\081\255\251\099\164\233\054\026\127\126\022\239\229\202\192\207\088\134\127\087\176\085\033\220\101\059\119\145\206\120\044\252\026\036\211\194\240\111\010\061\215\170\244\206\141\081\124\100\027\097\113\015\105\108\177\013\195\194\187\069\163\135\213\012\254\130\212\195\171\236\123\134\127\062\252\237\161\091\154\255\172\109\140\223\202\245\109\237\000\000\059\244\132\002\119\076\155\205\167\085\237\127\085\120\157\193\011\021\177\006\065\053\069\069\243\233\191\174\163\088\044\070\091\244\036\211\220\056\183\015\245\251\216\212\110\177\175\060\064\053\008\216\082\157\225\173\167\063\207\134\218\035\232\197\117\202\063\021\170\244\047\103\186\053\198\069\250\105\198\073\245\016\036\043\082\229\114\022\186\026\179\104\034\036\203\224\247\129\020\088\101\090\147\161\056\217\050\037\165\188\013\049\165\115\166\162\105\094\149\086\087\219\195\027\182\244\220\072\054\175\056\187\134\010\182\009\181\135\133\226\086\008\054\042\254\134\180\067\225\112\074\010\005\196\247\152\156\153\165\102\151\180\119\164\042\082\085\138\113\143\075\070\000\131\071\248\232\028\233\218\043\049\173\073\162\219\143\144\190\197\080\188\040\237\032\078\154\024\055\220\162\173\216\041\224\073\104\062\042\132\151\128\246\026\045\174\235\163\156\009\222\145\008\166\033\030\039\244\248\252\039\228\055\071\095\017\124\104\104\091\179\245\092\219\204\215\179\190\237\029\032\095\099\246\228\211\103\205\230\119\248\042\079\128\253\025\193\027\117\096\164\051\251\052\083\155\115\096\140\231\100\204\181\198\232\242\099\188\168\181\164\023\205\030\226\116\105\084\146\192\048\086\059\204\214\197\123\160\050\069\240\227\001\254\238\021\055\047\171\147\206\010\182\045\130\085\149\018\157\054\197\140\230\156\149\198\028\067\079\060\085\127\096\245\103\242\098\000\153\209\106\162\152\204\006\253\225\046\050\157\102\209\143\021\218\167\220\124\173\226\214\172\048\086\232\218\253\179\146\175\038\016\077\131\055\160\004\027\180\043\061\017\140\008\066\001\235\055\048\055\021\164\177\005\013\191\207\167\249\229\026\245\247\167\020\170\101\060\041\130\120\248\237\148\116\223\113\188\107\054\098\203\039\048\125\185\200\131\037\062\227\081\253\040\132\059\012\125\047\084\250\127\216\167\246\089\075\233\074\200\042\134\120\105\131\246\163\150\229\025\164\231\005\054\045\189\065\190\184\050\195\255\183\243\003\233\003\124\032\229\095\219\250\087\227\000\000\227\246\228\202\132\217\252\059\006\030\245\052\253\175\030\220\144\215\166\132\213\186\128\203\119\125\068\020\163\103\232\109\159\145\074\251\081\221\034\061\160\077\060\173\098\169\146\190\038\161\240\058\011\026\119\122\037\157\241\058\060\190\019\197\107\007\124\017\080\180\225\014\001\083\114\172\061\241\187\016\162\014\173\079\073\107\130\141\160\080\198\205\036\147\206\199\119\128\085\069\197\020\165\075\017\035\255\207\005\141\192\182\012\094\143\098\042\202\208\043\012\018\128\184\065\203\025\062\043\068\007\068\086\014\213\177\071\015\243\138\087\158\228\146\011\027\226\015\044\018\092\015\141\245\074\251\143\086\040\156\005\035\005\119\146\029\221\143\188\246\098\134\255\253\008\102\112\170\019\090\069\079\011\233\159\065\125\072\041\172\243\041\191\058\165\248\066\065\042\105\198\094\245\008\196\080\251\088\221\204\221\203\124\179\097\222\093\126\061\127\178\243\051\233\244\115\109\027\223\232\250\182\170\003\124\045\107\189\061\153\142\219\019\159\139\196\190\057\033\253\195\084\108\213\058\073\097\004\163\171\053\097\081\085\085\212\170\065\241\180\042\129\061\069\192\020\080\035\218\217\166\248\019\030\102\160\142\099\133\169\104\011\033\206\000\085\047\107\222\204\086\062\128\082\178\102\176\108\230\128\099\061\119\058\058\089\229\023\161\248\131\074\184\134\156\250\156\025\191\051\118\219\066\052\027\142\029\140\090\130\053\182\051\251\044\255\172\232\132\097\246\195\150\248\044\206\153\043\041\018\228\195\139\037\043\035\027\154\079\160\051\031\127\156\077\209\189\092\190\230\033\188\190\083\174\047\186\055\165\242\246\136\240\055\045\141\029\043\196\218\192\170\197\079\044\201\151\078\130\221\006\137\033\157\241\209\182\033\220\108\144\117\160\103\149\232\024\088\099\161\156\077\012\108\138\074\051\144\130\023\018\108\031\124\160\157\242\131\143\254\015\249\245\161\237\255\122\141\031\190\137\025\097\207\245\250\003\173\046\255\164\233\249\162\032\079\011\178\201\195\172\019\197\211\078\170\170\142\110\032\154\179\171\129\020\005\090\165\038\254\207\010\165\087\054\113\250\234\064\234\138\091\226\103\124\156\174\006\178\044\177\232\196\246\098\100\085\206\084\058\108\109\052\081\073\170\226\190\239\101\186\081\221\051\143\243\067\162\013\141\019\224\133\136\023\118\149\143\207\205\123\177\013\033\153\023\138\091\192\148\053\107\194\201\220\208\193\000\162\040\222\176\199\200\150\150\188\234\021\053\174\094\191\031\159\037\020\033\126\218\163\181\023\074\055\043\114\037\212\143\197\048\009\062\033\118\177\133\110\234\039\173\054\168\254\070\011\187\226\081\184\094\209\081\067\050\040\244\190\074\048\125\169\170\130\109\026\230\062\100\204\131\119\021\023\247\233\218\247\190\226\045\253\063\119\205\031\221\255\232\071\218\214\242\175\124\201\055\255\017\207\253\154\048\155\215\134\042\111\055\240\078\065\182\024\196\010\170\198\241\038\197\042\034\098\016\077\136\105\016\191\054\162\255\143\020\051\210\114\133\156\076\164\104\117\182\111\254\079\022\001\197\104\180\168\004\125\096\156\216\179\011\245\189\204\180\029\055\020\077\144\100\197\224\085\212\253\092\247\192\109\093\141\108\052\133\180\134\120\037\016\191\147\023\040\010\182\237\014\101\041\088\167\118\157\138\251\153\028\242\066\208\004\109\060\037\226\245\067\113\075\054\037\062\155\075\103\045\104\106\177\053\143\165\095\129\228\094\075\239\239\248\148\095\146\144\028\045\178\242\251\006\243\073\015\175\029\210\186\102\128\224\134\081\244\189\143\144\108\084\250\254\092\240\183\089\213\134\098\074\046\230\179\086\077\188\098\162\051\191\043\095\184\231\243\133\063\252\221\045\235\239\062\252\224\161\111\219\194\214\215\187\254\213\158\000\221\235\015\180\090\251\033\211\115\095\040\242\101\017\122\005\221\162\080\202\025\111\046\077\180\164\180\105\109\105\210\243\063\002\252\157\077\136\193\054\197\133\058\153\225\119\239\008\174\198\217\081\044\082\227\078\135\206\065\128\010\106\069\136\201\119\123\049\005\084\188\243\062\074\193\054\161\061\139\122\033\136\007\038\084\055\095\098\021\119\069\083\180\246\004\210\058\006\133\245\034\198\147\236\052\090\189\036\010\218\018\089\190\091\209\038\082\216\138\171\156\117\250\253\179\138\130\053\068\007\012\241\017\075\225\070\067\184\205\098\134\083\194\027\012\145\133\120\175\096\207\068\036\189\131\216\040\066\163\021\194\087\010\140\088\212\128\093\022\169\221\037\146\194\065\059\224\253\086\050\234\255\183\151\252\085\115\223\194\196\252\191\250\093\191\123\253\171\074\130\255\177\181\219\158\081\224\241\211\222\250\119\134\152\151\026\213\159\012\240\158\135\082\084\172\085\044\173\032\146\224\007\002\194\043\218\216\036\117\211\222\085\080\021\055\011\139\188\207\023\052\034\163\076\187\047\121\037\145\115\142\075\215\095\172\182\133\180\103\160\184\070\068\074\186\026\199\187\026\065\094\195\194\198\016\173\064\216\047\136\231\116\000\178\130\111\199\085\004\036\024\006\091\022\145\142\130\069\086\111\118\205\251\130\168\074\160\244\191\212\184\147\193\106\087\089\080\104\063\045\164\181\128\242\229\150\222\127\103\009\111\049\020\119\088\215\217\165\096\250\034\130\155\138\052\191\146\034\071\045\205\227\039\040\127\111\025\175\199\168\191\193\098\213\209\125\146\195\050\049\247\183\250\209\120\019\239\185\244\195\241\065\167\107\242\111\111\253\155\113\128\124\109\076\039\154\192\039\079\249\107\239\017\229\149\170\246\135\068\237\141\177\182\011\233\013\145\246\191\073\080\211\114\069\036\081\087\224\194\053\202\119\150\064\092\085\240\208\176\143\044\131\232\130\048\141\104\062\137\094\012\004\189\038\031\188\065\142\229\116\100\046\140\235\013\246\203\208\187\037\235\020\203\160\086\081\068\083\033\170\130\087\081\241\066\040\109\234\086\202\166\179\173\199\115\194\202\163\074\207\101\034\193\168\018\012\167\121\081\162\195\241\211\182\176\244\126\165\253\068\194\218\063\048\004\219\082\202\131\160\106\178\166\031\011\169\208\122\042\038\158\177\020\095\060\128\086\023\041\092\085\165\114\141\026\245\044\054\146\073\155\202\071\227\030\121\095\173\224\237\189\230\195\237\127\125\216\230\215\177\254\205\057\064\190\054\037\083\139\192\135\166\138\107\110\151\068\095\211\030\110\188\099\240\157\122\053\163\173\082\218\086\043\146\141\049\067\201\120\214\157\126\025\084\240\043\002\198\065\073\157\010\108\150\018\164\053\149\044\140\065\068\240\123\181\243\031\231\045\157\106\033\089\082\036\004\147\211\165\141\230\013\110\228\049\139\109\065\253\160\080\217\044\120\099\186\234\102\025\183\040\251\052\108\203\163\121\200\082\220\168\248\035\057\223\020\085\233\148\036\144\000\138\151\123\068\011\041\120\174\170\107\053\151\100\055\026\207\066\097\051\148\159\039\082\253\076\091\227\165\005\025\255\101\017\134\219\026\169\158\074\091\222\039\108\155\015\172\156\212\199\183\124\111\252\111\218\240\187\031\243\255\019\235\228\059\074\035\195\063\105\094\036\253\237\183\168\216\023\024\095\135\196\083\117\145\136\064\234\198\021\075\152\017\063\069\084\197\129\169\174\250\149\225\248\170\210\094\020\188\000\241\123\178\242\115\214\030\152\227\147\224\018\221\100\009\145\192\021\194\076\054\024\162\051\102\040\075\018\108\010\105\221\195\043\042\018\116\048\084\247\003\022\215\147\224\131\164\198\145\061\203\138\004\217\064\005\016\141\145\230\030\193\132\030\165\139\083\108\075\209\186\224\245\091\087\038\176\064\234\083\253\115\209\218\039\044\067\063\237\083\126\105\034\141\167\049\182\041\237\226\197\250\084\164\246\019\081\093\062\190\060\225\237\223\241\061\209\255\019\134\159\175\255\103\028\032\095\243\015\149\075\193\080\114\149\004\201\155\068\236\043\068\216\098\060\002\219\022\155\214\069\131\001\205\138\077\184\120\219\069\227\146\183\166\137\017\039\016\209\233\144\084\004\199\232\084\171\162\113\071\044\206\025\048\128\167\106\058\162\092\034\105\011\162\037\040\014\169\147\108\199\228\029\098\228\077\011\170\066\235\056\172\236\085\025\186\025\188\129\252\116\209\108\000\187\243\032\173\010\083\191\163\098\155\048\254\043\032\189\118\053\113\086\020\171\098\035\195\210\187\060\026\239\077\037\120\131\048\242\171\058\159\010\015\218\216\251\088\218\054\183\015\094\213\250\087\141\229\127\051\235\223\108\008\244\213\214\240\117\141\038\112\223\153\007\188\007\202\131\230\127\155\128\151\026\143\215\136\225\106\175\151\017\068\060\155\168\053\078\119\197\213\182\218\144\054\145\160\087\192\151\174\108\056\235\212\018\021\081\072\154\074\107\014\074\107\012\094\033\235\109\201\141\177\075\129\078\019\136\235\066\216\015\158\159\109\230\154\021\201\242\132\088\213\073\167\043\216\084\092\102\154\201\102\104\234\238\203\024\160\012\189\175\244\136\151\020\041\088\021\117\196\057\107\193\206\026\104\136\200\218\148\202\107\181\022\157\245\246\233\120\250\249\164\101\110\111\213\121\098\244\166\168\254\092\191\143\231\122\253\063\119\002\060\219\154\218\227\151\195\178\238\246\003\110\017\225\197\034\122\149\017\029\005\124\085\181\054\022\213\022\248\189\121\040\003\100\013\058\121\003\152\171\179\009\105\027\241\010\089\065\045\159\082\009\138\237\238\115\236\024\187\074\158\096\103\014\096\219\089\051\141\175\170\234\102\112\137\231\090\008\080\148\052\227\231\031\021\252\062\240\215\218\085\231\242\000\181\098\017\209\186\176\248\046\234\237\227\028\028\252\079\230\243\193\102\238\146\102\240\104\239\085\205\111\203\206\172\231\106\125\199\001\206\091\083\007\130\114\232\167\187\060\195\077\098\120\062\194\149\130\110\016\040\137\027\102\227\232\216\046\246\215\180\169\216\004\130\010\157\074\087\094\073\006\200\245\071\091\083\174\232\085\024\161\067\064\209\092\086\071\144\076\133\157\234\094\064\148\254\075\069\213\100\190\102\220\174\174\170\162\022\213\154\209\169\063\083\241\134\096\244\173\024\124\205\220\072\034\181\058\151\038\028\149\166\220\051\251\046\238\173\223\099\031\123\236\016\051\111\063\007\198\250\206\202\215\119\028\224\031\089\083\251\195\048\008\116\189\049\246\098\193\094\041\070\046\023\216\001\172\019\097\064\192\143\087\084\108\140\022\007\209\156\035\036\230\188\062\025\139\182\167\000\163\020\198\092\008\037\014\095\202\021\116\157\003\164\208\058\235\184\027\197\117\218\113\036\171\160\137\136\166\136\122\042\098\133\246\041\073\083\104\022\055\050\171\098\143\041\242\148\170\060\150\198\242\068\123\069\079\053\079\105\117\251\027\237\119\140\254\159\088\223\113\128\175\099\157\217\227\007\097\168\131\158\103\054\137\209\139\068\237\037\164\186\221\243\216\136\199\026\132\062\129\178\113\154\230\070\155\136\041\129\026\205\004\121\037\119\018\212\042\098\220\124\174\120\025\241\123\092\179\190\234\106\255\151\136\168\117\195\078\163\246\073\173\215\247\050\223\115\147\076\073\143\028\055\062\251\212\202\062\027\203\209\052\209\179\163\151\037\255\207\199\243\223\200\250\142\003\124\147\235\204\147\038\044\132\244\098\024\018\097\204\008\107\141\097\084\155\058\214\060\165\035\229\141\050\076\073\250\141\161\034\066\168\086\195\172\106\032\136\120\201\010\182\246\148\218\158\011\104\155\065\154\034\166\142\234\138\042\243\170\076\091\043\019\130\078\173\236\213\233\169\191\213\233\145\215\155\106\186\073\026\023\060\047\253\055\069\073\120\174\214\119\028\224\159\121\029\125\032\240\130\130\006\229\030\227\219\212\250\081\164\190\241\192\119\184\168\216\166\210\056\132\045\172\211\196\012\074\162\098\226\036\149\116\211\021\081\242\092\223\251\119\214\119\214\119\214\119\214\119\214\119\214\119\214\119\214\119\214\119\214\119\214\119\214\191\181\245\255\007\146\106\026\191\112\129\211\202\000\000\000\000\073\069\078\068\174\066\096\130"

    return function()
        local App = requireModule("nvhmod.app")
        local app = App.new(environment, assets)
        return app:start()
    end
end
