-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick
-- Debug sources: @GuideDataBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataHDPopDescAndWeakClick = {}

-- Original source @GuideDataBase.lua, lines 38-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:StartGuide]
GuideDataHDPopDescAndWeakClick.StartGuide = function(self)
  if Module.Guide.Field:IsStatePause() then
    self._bPause = true
  end
  self.bOverrideTimerOperate = false
  self:OnPreStartGuide()
  self:_RegisterEvents()
  self:AddLuaEvent(GuideConfig.EGuideEvent.evtStepAutoTimeEnd, self.EndGuide, self)
  self:_TryStartTimer()
  self:OnStartGuide()
  if self._bEnd then
    return
  end
  if self._bPause then
    self:Pause()
  end
end

-- Original source @GuideDataBase.lua, lines 64-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:EndGuide]
GuideDataHDPopDescAndWeakClick.EndGuide = function(self, idx)
  if self._bEnd then
    return
  end
  self._bEnd = true
  self:RemoveAllLuaEvent()
  self:ReleaseTimer()
  idx = setdefault(idx, 1)
  self:OnEndGuide(idx)
  local nextGuideId = self._guideCfg.NextGuideId[idx]
  GuideLogic.DoEndGuide(nextGuideId, idx)
end

-- Original source @GuideDataBase.lua, lines 76-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:ReleaseTimer]
GuideDataHDPopDescAndWeakClick.ReleaseTimer = function(self)
  if self._delayTimer then
    Timer.CancelDelay(self._delayTimer)
    self._delayTimer = nil
  end
end

-- Original source @GuideDataBase.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:GetGuideId]
GuideDataHDPopDescAndWeakClick.GetGuideId = function(self)
  return self._guideId
end

-- Original source @GuideDataBase.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:GetGuideCfg]
GuideDataHDPopDescAndWeakClick.GetGuideCfg = function(self)
  return self._guideCfg
end

-- Original source @GuideDataBase.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:GetGuideType]
GuideDataHDPopDescAndWeakClick.GetGuideType = function(self)
  return self._guideType
end

-- Original source @GuideDataBase.lua, lines 95-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:Pause]
GuideDataHDPopDescAndWeakClick.Pause = function(self, ...)
  loginfo("GuideDataBase Pause, guide id:", self._guideId)
  self._bPause = true
  self:OnPause(...)
end

-- Original source @GuideDataBase.lua, lines 103-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:Restart]
GuideDataHDPopDescAndWeakClick.Restart = function(self)
  loginfo("GuideDataBase Restart, guide id:", self._guideId)
  self._bPause = false
  self:OnRestart()
  GuideConfig.EGuideEvent.evtGuideStart:Invoke(self._guideId)
end

-- Original source @GuideDataBase.lua, lines 125-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:_RegisterEvents].<upvalue:matchExpectArguments>
GuideDataHDPopDescAndWeakClick.RegisterEvents = function(expectArgs, arguments)
  if not expectArgs or #expectArgs == 0 then
    return true
  end
  local expectCount = #expectArgs
  if expectCount > #arguments then
    return false
  end
  for i, expectArg in ipairs(expectArgs) do
    if string.sub(expectArg, 1, 1) == "*" then
    elseif GuideLogic.IsVariablePath(expectArg) then
      local evaluatedArg = GuideLogic.GetValueByPath(expectArg)
      if evaluatedArg ~= arguments[i] then
        return false
      end
    elseif expectArg ~= tostring(arguments[i]) then
      return false
    end
  end
  return true
end

-- Original source @GuideDataBase.lua, lines 164-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:_RegisterEvents]
GuideDataHDPopDescAndWeakClick.RegisterEvents__L164_280 = function(self)
  local evtInfos = {}
  local guideMsgIds = {}
  local bShipping = VersionUtil.IsShipping()
  for idx, eventStr in ipairs(self._guideCfg.EndEvent) do
    local evtInfo = {
      type = EGuideDataEventType.Normal
    }
    if string.sub(eventStr, #eventStr) == ")" then
      local evtName, argStr = string.match(eventStr, "^(.-)%((.*)%)$")
      if not evtName or not argStr then
        assert(false, "Failed to parse end event", eventStr)
      end
      if string.sub(evtName, 1, 1) == "@" then
        local spec = string.sub(evtName, 2)
        if spec == "Msg" then
          evtInfo.type = EGuideDataEventType.GuideMessage1
          table.insert(guideMsgIds, idx)
        end
      else
        evtInfo.name = evtName
        if evtName == "gdEvtOnGuideMsg" then
          evtInfo.type = EGuideDataEventType.GuideMessage2
          table.insert(guideMsgIds, idx)
        end
      end
      local expectArgs = {}
      for arg in string.gmatch(argStr, "[^, ]+") do
        table.insert(expectArgs, arg)
      end
      if evtInfo.type == EGuideDataEventType.GuideMessage1 then
        expectArgs[1] = "EGuideMsgSig." .. expectArgs[1]
      end
      evtInfo.expectArgs = expectArgs
    else
      evtInfo.name = eventStr
    end
    evtInfos[idx] = evtInfo
  end
  do
    local evtName2Matches = {}
    for idx, evtInfo in ipairs(evtInfos) do
      if evtInfo.type == EGuideDataEventType.Normal then
        local eventName = evtInfo.name
        evtName2Matches[eventName] = evtName2Matches[eventName] or {}
        table.insert(evtName2Matches[eventName], {
          idx = idx,
          expectArgs = evtInfo.expectArgs
        })
      end
    end
    for eventName, matchInfos in pairs(evtName2Matches) do
      local function fCB(guideData, ...)
        local arguments = {
          ...
        }
        for _, matchInfo in ipairs(matchInfos) do
          if matchExpectArguments(matchInfo.expectArgs, arguments) then
            self:EndGuide(matchInfo.idx)
          end
        end
      end
      
      self:AddLuaEvent(GuideConfig.EGuideEvent[eventName], fCB, self)
    end
  end
  if 0 < #guideMsgIds then
    local function _onGuideMsg(guideData, ...)
      local arguments = {
        ...
      }
      for _, idx in ipairs(guideMsgIds) do
        local evtInfo = evtInfos[idx]
        if matchExpectArguments(evtInfo.expectArgs, arguments) then
          self:EndGuide(idx)
        end
      end
    end
    
    self:AddLuaEvent(GuideConfig.EGuideEvent.gdEvtOnGuideMsg, _onGuideMsg, self)
  end
end

-- Original source @GuideDataBase.lua, lines 282-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:_TryStartTimer]
GuideDataHDPopDescAndWeakClick.TryStartTimer = function(self)
  if self._bPause then
  end
  if self._guideCfg.AutoNextGuideTime and self._guideCfg.AutoNextGuideTime > 0 then
    if self.bOverrideTimerOperate == true then
      Facade.LuaFramingManager:RegisterFrameTask(self.EndGuide, self)
    else
      self:ReleaseTimer()
      
      local function onAutoTimeEnd()
        GuideConfig.EGuideEvent.evtStepAutoTimeEnd:Invoke()
        self._delayTimer = nil
      end
      
      self._delayTimer = Timer.DelayCall(self._guideCfg.AutoNextGuideTime, onAutoTimeEnd)
    end
  end
end

-- Original source @GuideDataBase.lua, lines 305-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:Resize]
GuideDataHDPopDescAndWeakClick.Resize = function(self, x, y)
end

-- Original source @GuideDataBase.lua, lines 309-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:OnPreStartGuide]
GuideDataHDPopDescAndWeakClick.OnPreStartGuide = function(self)
end

-- Original source @GuideDataBase.lua, lines 334-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataHDPopDescAndWeakClick][string:OnFoldStatusChanged]
GuideDataHDPopDescAndWeakClick.OnFoldStatusChanged = function(self, foldState, expandScreenCount)
end

return GuideDataHDPopDescAndWeakClick
