-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GPMModule.GPMModule
-- Debug sources: @GPMModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GPMModule = {}

-- Original source @GPMModule.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:MarkLevelLoad].<upvalue:log>
GPMModule.MarkLevelLoad = function(...)
  print("lyl", "[GPMModule]", ...)
end

-- Original source @GPMModule.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:Ctor]
GPMModule.Ctor = function(self)
  self:AddLuaEvent(LoginConfig.Events.evtOnLoginSuccess, self.GPMSetOpenId, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPostValue, self.OnUIPostValue, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPostStringValue, self.OnUIPostStringValue, self)
  GPMLogic.Init()
end

-- Original source @GPMModule.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:Update]
GPMModule.Update = function(self, dt)
  print("GPMModule:Update")
end

-- Original source @GPMModule.lua, lines 31-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:GPMSetOpenId]
GPMModule.GPMSetOpenId = function(self)
  log("GPMModule:GPMSetOpenId")
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  local channelId = tostring(Server.SDKInfoServer:GetChannel())
  local appId = Server.SDKInfoServer:GetAppId()
  self:SetOpenId(openId, channelId, appId)
end

-- Original source @GPMModule.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:MarkLevelLoad]
GPMModule.MarkLevelLoad__L39_42 = function(self, sceneName)
  log("GPMModule:MarkLevelLoad", sceneName)
  GPMLogic.CallGameGPMFunc("MarkLevelLoad", sceneName)
end

-- Original source @GPMModule.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:MarkLevelFin]
GPMModule.MarkLevelFin = function(self)
  log("GPMModule:MarkLevelFin")
  GPMLogic.CallGameGPMFunc("MarkLevelFin")
end

-- Original source @GPMModule.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:SetOpenId]
GPMModule.SetOpenId = function(self, eventCategory, stepId, status, code, msg, extraKey, authorize, finish)
  log("GPMModule:SetOpenId", eventCategory, stepId, status, code, msg, extraKey, authorize, finish)
  GPMLogic.CallGameGPMFunc("SetOpenId", eventCategory, stepId, status, code, msg, extraKey, authorize, finish)
end

-- Original source @GPMModule.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:PostStepEvent]
GPMModule.PostStepEvent = function(self, openId)
  log("GPMModule:PostStepEvent", openId)
  GPMLogic.CallGameGPMFunc("PostStepEvent", openId)
end

-- Original source @GPMModule.lua, lines 59-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:OnUIPostValue]
GPMModule.OnUIPostValue = function(self, category, key, floatValueA)
  log("GPMModule:PostValue", category, key, floatValueA)
  GPMLogic.CallGameGPMFunc("ReportOneParam", category, key, floatValueA)
end

-- Original source @GPMModule.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:OnUIPostStringValue]
GPMModule.OnUIPostStringValue = function(self, category, key, value)
  log("GPMModule:OnUIPostStringValue", category, key, value)
  GPMLogic.CallGameGPMFunc("ReportStringParam", category, key, value)
end

-- Original source @GPMModule.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMModule][string:OnDestroyModule]
GPMModule.OnDestroyModule = function(self)
  log("GPMModule:OnDestroyModule")
  self:RemoveAllLuaEvent()
end

return GPMModule
