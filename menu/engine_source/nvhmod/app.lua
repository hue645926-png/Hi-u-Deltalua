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
local BUILD_ID="NVHMOD_READABLE_ENGINE_V20_18"
local FRAME_SAMPLES=120
local App={}
App.__index=App

function App.new(environment,assets,options)
    options=options or {}
    local engine=Engine.new(environment)
    local root=options.root or engine:read(environment,"NVHMOD_RUNTIME_ROOT")
    assert(type(root)=="string","Chưa có thư mục DFM")
    if root:sub(-1)~="/" then root=root.."/" end
    local self=setmetatable({engine=engine,rootPath=root,active=false,clock=0,frames=0,maxFrameMs=0,failures={},lastReport=0,
        renderHz=60,tickAccum=0,pendingDelta=0,profile={},frameSamples={},sampleIndex=0},App)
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
    self.aim.weapons=self.weapons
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

function App:weaponReportKey()
    return tostring(self.config.values.no_recoil)..":"..tostring(self.config.values.anti_shake)..":"..
        tostring(self.snapshot and self.snapshot.weaponId)..":"..tostring(self.snapshot and self.snapshot.weaponSource)
end

-- Chi phí CPU Lua của 120 tick gần nhất. Chỉ tính phân vị khi xuất báo cáo.
function App:frameStats()
    local sorted,sum={},0
    for i,ms in ipairs(self.frameSamples)do sorted[i]=ms;sum=sum+ms end
    local n=#sorted
    if n==0 then return 0,0,0,0,0 end
    table.sort(sorted)
    return n,sum/n,sorted[n],sorted[math.ceil(n*.95)],sorted[math.ceil(n*.99)]
end

function App:report()
    local library=self.engine:fileIO()
    local open=self.engine:read(library,"open")
    if type(open)~="function" then return false end
    local count,mean,peak,p95,p99=self:frameStats()
    local heap="unavailable"
    if type(collectgarbage)=="function"then
        local ok,kb=pcall(collectgarbage,"count")
        if ok and type(kb)=="number" then heap=string.format("%.1f",kb) end
    end
    local lines={"build="..BUILD_ID,"runtime_ready="..tostring(self.runtime and self.runtime.ready),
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
        "window_frames="..count,"window_max_ms="..string.format("%.3f",peak),
        "window_average_ms="..string.format("%.3f",mean),
        "window_p95_ms="..string.format("%.3f",p95),"window_p99_ms="..string.format("%.3f",p99),
        "lua_heap_kib="..heap,
        "ui_build_slice_ms="..string.format("%.3f",self.menu.maxBuildMs or 0),
        "texture_slice_ms="..string.format("%.3f",self.resources.maxSliceMs or 0),
        "text_color_mode="..tostring(self.menu.widgets.colorMode or ""),
        "text_color_error="..tostring(self.menu.widgets.colorError or ""),
        "font_error="..tostring(self.menu.widgets.fontError or ""),
        "scroll="..tostring(self.menu.scrollOffset or 0).."/"..tostring(self.menu.scrollMax or 0),
        "scroll_drags="..tostring(self.menu.input and self.menu.input.diagnostics().drags or 0),
        "context="..tostring(self.contextError or "Nhân vật đã sẵn sàng"),
        "held_weapon_id="..tostring(self.snapshot and self.snapshot.weaponId),
        "held_weapon_source="..tostring(self.snapshot and self.snapshot.weaponSource),
        "no_recoil_enabled="..tostring(self.config.values.no_recoil),"anti_shake_enabled="..tostring(self.config.values.anti_shake),
        "hero_id="..tostring(self.snapshot and self.snapshot.heroId),
        "esp="..tostring(self.esp.status),"visibility_mode="..tostring(self.entities.visibilityMode or ""),"aim="..tostring(self.aim.status),
        "aim_fire_api="..tostring(self.aim.fireSource or ""),"aim_ads_api="..tostring(self.aim.adsSource or ""),
        "aim_recoil="..tostring(self.aim.recoilStatus or ""),
        "aim_prediction="..tostring(self.aim.predictionStatus or ""),
        "aim_region="..tostring(self.aim.regionStatus or ""),"aim_region_queries="..tostring(self.aim.regionQueries or 0),
        "homing="..tostring(self.aim.homingStatus),"weapons="..tostring(self.weapons.status),
        "weapons_native="..tostring(self.weapons.nativeSummary or ""),
        "weapons_direct="..tostring(self.weapons.directApplied or 0),
        "weapons_no_recoil="..tostring(self.weapons.diagnostics.no_recoil or ""),
        "weapons_anti_shake="..tostring(self.weapons.diagnostics.anti_shake or ""),
        "weapons_writeback_failed="..tostring(self.weapons.writebackFailed or 0),
        "weapons_probe_active="..tostring(self.weapons.probeActive==true),
        "weapons_probe_clock="..tostring(self.weapons.probeClock or 0),"weapons_probe_serial="..tostring(self.weapons.probeSerial or 0),
        "weapons_components="..tostring(self.weapons.componentInventory or "not collected"),
        "weapons_probe="..tostring(self.weapons.nativeProbe or "not collected"),
        "smoke="..tostring(self.camera.smokeStatus or ""),"smoke_hidden="..tostring(self.camera.smokeHidden or 0),
        "smoke_scanned="..tostring(self.camera.smokeScanned or 0),
        "graphics="..tostring(self.camera.graphics.status),
        "graphics_commands="..tostring(self.camera.graphics.commands),
        "graphics_readback="..tostring(self.camera.graphics.readback).."/"..tostring(self.camera.graphics.desired),
        "graphics_unreadable="..tostring(self.camera.graphics.unreadable),
        "graphics_restore_pending="..tostring(self.camera.graphics.pendingRestore),
        "graphics_error="..tostring(self.camera.graphics.lastError or ""),
        "characters="..tostring(self.characters.status),"chams_xray_mode="..tostring(self.characters.xrayMode or ""),
        "esp_font="..tostring(self.viewport.fontSource or "default"),"items="..tostring(self.items.status),
        "skin="..tostring(self.skins.status),"camera="..tostring(self.camera and self.camera.status),
        "config_status="..tostring(self.config.status),"config_operation="..tostring(self.config.lastOperation or ""),
        "config_ok="..tostring(self.config.lastOK),"config_storage="..tostring(self.config.storageMode),
        "config_io="..tostring(self.config.ioMode),"config_io_code="..tostring(self.config.lastIOCode or ""),
        "config_ini_warning="..tostring(self.config.iniWarning or ""),
        "defense="..tostring(self.defense and self.defense:formatStatus() or ""),
        "defense_targets="..tostring(self.defense and self.defense.resolvedSummary or "none"),
        "defense_last_blocked="..tostring(self.defense and self.defense.lastBlocked or ""),
        "defense_error="..tostring(self.defense and self.defense.lastError or ""),
        "last_error="..tostring(self.lastError or "")}
    for name,stats in pairs(self.profile)do lines[#lines+1]="profile_"..name.."="..string.format("%.3f",stats.mean).."ms,"..stats.calls.."calls"end
    local written=pcall(function()
        local file=assert(open(self.rootPath.."NVHMOD_ENGINE_STATUS.txt","w"))
        local ok,err=pcall(function()assert(file:write(table.concat(lines,"\n").."\n"));assert(file:close())end)
        if not ok then pcall(function()file:close()end);error(err)end
    end)
    if written then self.lastWeaponReportKey=self:weaponReportKey()end
    return written
end

function App:finishTick(started)
    self.renderer:endFrame()
    self.runtime.custom_esp_humans=self.esp.humans
    self.runtime.custom_esp_bots=self.esp.bots
    self.runtime.last_error=self.lastError or self.viewport.error
    self.runtime.feature_context_status=self.contextError
    local ms=(os.clock()-started)*1000;self.lastFrameMs=ms;self.maxFrameMs=math.max(self.maxFrameMs,ms)
    self.sampleIndex=self.sampleIndex%FRAME_SAMPLES+1
    self.frameSamples[self.sampleIndex]=ms
    self.averageMs=(self.averageMs or ms)*.9+ms*.1
    if self.clock-self.lastReport>=2 then
        self.lastReport=self.clock
        local dirty=self.defense and self.defense.dirty
        if self.config.values.no_recoil or self.config.values.anti_shake or self.lastWeaponReportKey~=self:weaponReportKey() or dirty then
            if self:report() and dirty then self.defense.dirty=false end
        end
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
    local runtime={ready=false,custom_build_id=BUILD_ID,app=self}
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

