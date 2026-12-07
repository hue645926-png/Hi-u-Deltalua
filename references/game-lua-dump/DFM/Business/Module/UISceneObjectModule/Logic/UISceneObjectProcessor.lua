-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor
-- Debug sources: @UISceneObjectProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectProcessor = {}

-- Original source @UISceneObjectProcessor.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:Ctor]
UISceneObjectProcessor.Ctor = function(self)
  self._service = nil
  self._state = EUISceneObjectState.Idle
  self._taskID = 0
  self._id = 0
end

-- Original source @UISceneObjectProcessor.lua, lines 17-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:Destroy]
UISceneObjectProcessor.Destroy = function(self)
end

-- Original source @UISceneObjectProcessor.lua, lines 20-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:Invoke]
UISceneObjectProcessor.Invoke = function(self)
  local param = self:GetParam()
  local code = self:OnParam2InvokeCode(param)
  local valid = self:OnValideInvokeCode()
  if code > valid then
    self:TraceErrorCode("Invoke Error:", code)
    return EUISceneObjectInvokeState.Finish
  end
  local state = self:OnInvoke()
  return state
end

-- Original source @UISceneObjectProcessor.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:Revoke]
UISceneObjectProcessor.Revoke = function(self)
  self:OnRevoke()
end

-- Original source @UISceneObjectProcessor.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:SetID]
UISceneObjectProcessor.SetID = function(self, id)
  self._id = id
end

-- Original source @UISceneObjectProcessor.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:SetState]
UISceneObjectProcessor.SetState = function(self, state)
  self._state = state
end

-- Original source @UISceneObjectProcessor.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:SetTaskID]
UISceneObjectProcessor.SetTaskID = function(self, id)
  self._taskID = id
end

-- Original source @UISceneObjectProcessor.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:SetService]
UISceneObjectProcessor.SetService = function(self, service)
  self._service = service
end

-- Original source @UISceneObjectProcessor.lua, lines 52-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:GetParam]
UISceneObjectProcessor.GetParam = function(self)
  if self._service == nil then
    return nil
  end
  local param = self._service:GetParam()
  return param
end

-- Original source @UISceneObjectProcessor.lua, lines 60-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:GetLastParam]
UISceneObjectProcessor.GetLastParam = function(self)
  if self._service == nil then
    return nil
  end
  local param = self._service:GetLastParam()
  return param
end

-- Original source @UISceneObjectProcessor.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:GetID]
UISceneObjectProcessor.GetID = function(self)
  return self._id
end

-- Original source @UISceneObjectProcessor.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:GetTaskID]
UISceneObjectProcessor.GetTaskID = function(self)
  return self._taskID
end

-- Original source @UISceneObjectProcessor.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:GetState]
UISceneObjectProcessor.GetState = function(self)
  return self._state
end

-- Original source @UISceneObjectProcessor.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:IsFinish]
UISceneObjectProcessor.IsFinish = function(self)
  local bFinish = self._state == EUISceneObjectState.Idle
  return bFinish
end

-- Original source @UISceneObjectProcessor.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:OnInvoke]
UISceneObjectProcessor.OnInvoke = function(self)
  return EUISceneObjectInvokeState.Finish
end

-- Original source @UISceneObjectProcessor.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:OnParam2InvokeCode]
UISceneObjectProcessor.OnParam2InvokeCode = function(self, param)
  return 0
end

-- Original source @UISceneObjectProcessor.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:OnValideInvokeCode]
UISceneObjectProcessor.OnValideInvokeCode = function(self)
  return 0
end

-- Original source @UISceneObjectProcessor.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:OnFinish]
UISceneObjectProcessor.OnFinish = function(self)
  self._service:ProcessFinish(self)
end

-- Original source @UISceneObjectProcessor.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessor][string:TraceErrorCode]
UISceneObjectProcessor.TraceErrorCode = function(self, header, code)
  logerror(self:ToString(), header, code)
end

return UISceneObjectProcessor
