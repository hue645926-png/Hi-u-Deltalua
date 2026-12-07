-- Xác nhận giao kèo với adapter cấp phép thực, gồm thu hồi phiên và dọn callback.
local source=assert(arg[1],"Thiếu core stock đã biên dịch")
local adapter=assert(arg[2],"Thiếu source adapter")
local e=dofile("tests/game_fixture.lua")()
local authorized=true
local originalGet=e.LuaTickController.Get
function e.LuaTickController:Get()assert(self==e.LuaTickController,"adapter must preserve singleton self");return originalGet()end
local bridge=assert(loadfile(adapter,"t",e))()
local factory=assert(loadfile(source,"b",e))()
local state=bridge.new({host=e,root="/DFM/",factory=factory,isAuthorized=function()return authorized end})
assert(e.waitReady(state.runtime.app),state.runtime.app.lastError);state.report()
assert(state.runtime and state.runtime.ready,"compiled factory starts under real adapter")
assert(state.runtime.app.lastError==nil,state.runtime.app.lastError)
assert(state.networkCalls==0,"menu never performs license HTTP itself")
authorized=false;state.stop("test_expired")
assert(state.phase=="license_revoked" and not state.runtime.app.active,"lease revocation stops app")
assert(next(e.owners)==nil,"adapter and app unregister tick owners")
for _,widget in ipairs(e.widgets)do if widget.OnClicked then assert(next(widget.OnClicked.handlers)==nil,"button delegate leak")end end
print("Readable engine adapter PASS: compiled factory, real license adapter, zero menu HTTP, revocation and callback cleanup.")
