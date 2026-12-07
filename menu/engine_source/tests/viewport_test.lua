package.path="./?.lua;"..package.path
local fixture=dofile("tests/game_fixture.lua")
local App=require("nvhmod.app")
local checks=0;local function check(value,message)checks=checks+1;assert(value,message)end
local function noReferences(e)
    local total=0;for _,count in pairs(e.refs)do total=total+count end
    check(total==0,"viewport teardown releases all retained objects")
end
local HOST="/Game/BluePrints/UI/UMG/Common/Library/WBP_TitleWithLine.WBP_TitleWithLine_C"
local e=fixture();local callback;local requests=0;local inside=false
local nativeCreate=e.import("WidgetBlueprintLibrary").Create
e.classes.WidgetBlueprintLibrary={Create=function(...)
    check(not inside,"UMG construction never runs inside resource completion")
    return nativeCreate(...)
end}
e.Facade.ResourceManager.AsyncLoadResource=function(_,owner,path,done,extra)
    check(owner==nil and path==HOST and extra==nil,"viewport class uses the verified AsyncLoadResource signature")
    requests=requests+1;callback=done
end
local app=App.new(e,{});local runtime=app:start()
e.frames(5)
check(not runtime.ready and not app.viewport.owner,"pending class load cannot claim a visible menu")
check(requests==1,"pending resource load does not flood requests")
inside=true;callback({[HOST]=e.viewportClass});inside=false
check(not app.viewport.owner,"native resource completion only queues the class")
e.waitReady(app)
check(runtime.ready and app.viewport.owner:IsInViewport(),"next app tick mounts a real viewport owner")
check(app.menu.open and app.menu.launcher~=nil,"first mount shows both menu and launcher without a pawn")
check(app.root.AddToViewport==nil and app.root.parent==app.viewport.owner.root,"CanvasPanel is attached through UserWidget")
local first=app.viewport.owner;e.world={};e.frames(1)
check(first.removed and app.viewport.owner~=first and runtime.ready,"world change replaces the viewport owner")
check(app.viewport.mounts==2 and app.root.parent==app.viewport.owner.root,"existing Canvas tree survives a scene change")
e.world=nil;e.frames(1)
check(not runtime.ready and not app.viewport.owner,"missing world removes stale viewport and readiness")
e.world={};e.frames(1);check(runtime.ready and app.viewport.mounts==3,"viewport returns after world becomes valid")
app:stop();noReferences(e);check(next(e.owners)==nil,"stop removes all tick/input registrations")

local late=fixture();local finish
late.Facade.ResourceManager.AsyncLoadResource=function(_,_,_,done)finish=done end
local stopped=App.new(late,{});stopped:start();late.frames(1);stopped:stop();finish({[HOST]=late.viewportClass})
late.frames(3);check(not stopped.viewport.owner and not stopped.runtime.ready,"late resource callback cannot revive stopped menu")
noReferences(late)

local failed=fixture();local create=failed.import("WidgetBlueprintLibrary").Create
failed.classes.WidgetBlueprintLibrary={Create=function(...)
    local owner=create(...);owner.AddToViewport=function()return false end;return owner
end}
local broken=App.new(failed,{});broken:start();failed.frames(3)
check(not broken.runtime.ready and broken.viewport.error:find("VIEWPORT_ADD_FAILED",1,true),"failed native viewport attachment records an error instead of success")
check(broken.viewport.owner==nil,"failed owner is released before retry")
failed.classes.WidgetBlueprintLibrary.Create=create;failed.waitReady(broken)
check(broken.runtime.ready and broken.viewport.ready,"transient viewport failure retries and recovers")
broken:stop();noReferences(failed)

local lobby=fixture();lobby.GameplayStatics.GetPlayerController=function()return nil end
lobby.GameplayStatics.GetPlayerCharacter=function()return nil end;lobby.Facade.GameFlowManager.GetCharacter=function()return nil end
local front=App.new(lobby,{});front:start();lobby.waitReady(front)
check(front.runtime.ready and not front.snapshot and front.menu.open,"lobby without local pawn still displays the menu")
front:stop();noReferences(lobby)

local silent=fixture();silent.LuaTickController.Get=function()return{RegisterTick=function()return true end,RemoveTick=function()end}end
local watchdog=App.new(silent,{});watchdog:start();for _=1,600 do silent.runJobs(.05);if watchdog.runtime.ready then break end end
check(watchdog.runtime.ready and watchdog.scheduler.mode=="Timer watchdog","silent LateUpdate cannot leave the menu permanently unmounted")
watchdog:stop();silent.runJobs(.05);noReferences(silent)
local invalid=fixture();local importer=invalid.import
invalid.import=function(name)if name=="Image" then return nil end;return importer(name) end
local incomplete=App.new(invalid,{});incomplete:start();invalid.frames(100);local good=false
check(not good and not incomplete.runtime.ready and incomplete.stopped,"UI construction failure never leaves a ready or active runtime")
check(invalid.ASGA8_20260926_ERROR~=nil,"initializer failure is visible to the license loader")
noReferences(invalid)
print("Readable viewport PASS: "..checks.." assertions; UserWidget ownership, async class, readiness, scenes, failures, late callbacks, lobby and silent native tick")
