-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.ReddotTrieField
-- Debug sources: @ReddotTrieField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotTrieField = {}

-- Original source @ReddotTrieField.lua, lines 78-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:Ctor]
ReddotTrieField.Ctor = function(self)
  self._reddotList = {}
  self._dynamicReddotMap = {}
  self._observersMap = {}
  self.mainPanelStackTasks = {}
end

-- Original source @ReddotTrieField.lua, lines 105-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:OnDeclareField]
ReddotTrieField.OnDeclareField = function(self)
  self:UpdateGlobalReddotFlag()
  self:InitFiletrObType()
end

-- Original source @ReddotTrieField.lua, lines 111-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:InitObserver]
ReddotTrieField.InitObserver = function(self, observerType)
  loginfo("ReddotTrieField:InitObserver(observerType) ", observerType)
  setdefault(self._observersMap, {})

  local function fInitObserverFunc(obType, class)
    self._observersMap[obType] = class:NewIns()
    self._observersMap[obType]:Init()
    return self._observersMap[obType]
  end

  local class = MapObserverType2Class[observerType]
  if class then
    return fInitObserverFunc(observerType, class)
  end
  return nil
end

-- Original source @ReddotTrieField.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:AddReddot]
ReddotTrieField.AddReddot = function(self, reddot)
  if table.keyof(self._reddotList, reddot) == 0 then
    table.insert(self._reddotList, reddot)
  else
    logerror("ReddotTrieField:AddReddot(reddot) 重复添加reddot")
  end
end

-- Original source @ReddotTrieField.lua, lines 136-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:RemoveReddot]
ReddotTrieField.RemoveReddot = function(self, reddot)
  if reddot == nil then
    return
  end
  declare_if_nil(self._reddotList, {})
  local idx = table.keyof(self._reddotList, reddot)
  if idx ~= 0 then
    table.remove(self._reddotList, idx)
  else
    logerror("ReddotTrieField:RemoveReddot(reddot) 不存在reddot，移除失败")
  end
  reddot:DestroyReddot()
end

-- Original source @ReddotTrieField.lua, lines 151-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:AddDynamicDot]
ReddotTrieField.AddDynamicDot = function(self, dynamicType, reddot)
  declare_if_nil(self._dynamicReddotMap, dynamicType, {})
  if table.indexof(self._dynamicReddotMap[dynamicType], reddot) == 0 then
    table.insert(self._dynamicReddotMap[dynamicType], reddot)
  end
end

-- Original source @ReddotTrieField.lua, lines 159-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:RemoveDynamicDot]
ReddotTrieField.RemoveDynamicDot = function(self, dynamicType, reddoDot)
  if self._dynamicReddotMap[dynamicType] ~= nil then
    local key = table.keyof(self._dynamicReddotMap[dynamicType], reddoDot)
    if key ~= 0 then
      table.remove(self._dynamicReddotMap[dynamicType], key)
      reddoDot:DestroyReddot()
    end
  end
end

-- Original source @ReddotTrieField.lua, lines 170-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:RemoveDynamicDots]
ReddotTrieField.RemoveDynamicDots = function(self, dynamicType)
  if self._dynamicReddotMap[dynamicType] ~= nil then
    for _, dot in pairs(self._dynamicReddotMap[dynamicType]) do
      dot:DestroyReddot()
    end
    self._dynamicReddotMap[dynamicType] = nil
  end
end

-- Original source @ReddotTrieField.lua, lines 179-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:GetObserverByType]
ReddotTrieField.GetObserverByType = function(self, obType)
  if not self._observersMap[obType] then
    return self:InitObserver(obType)
  end
  return self._observersMap[obType]
end

-- Original source @ReddotTrieField.lua, lines 189-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:ClearReddots]
ReddotTrieField.ClearReddots = function(self)
  if self._reddotList then
    for _, dot in pairs(self._reddotList) do
      dot:DestroyReddot()
    end
  end
  self._reddotList = {}
  if self._dynamicReddotMap then
    for type, reddots in pairs(self._dynamicReddotMap) do
      self:RemoveDynamicDots(type)
    end
    self._dynamicReddotMap = {}
  end
  self._dynamicReddotMap = {}
end

-- Original source @ReddotTrieField.lua, lines 207-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:SetReddotTrieMainPanelHandle]
ReddotTrieField.SetReddotTrieMainPanelHandle = function(self, mainPanel)
  if mainPanel and self.reddotMainPanelHandle then
    Facade.UIManager:CloseUIByHandle(self.reddotMainPanelHandle)
  end
  self.reddotMainPanelHandle = mainPanel
end

-- Original source @ReddotTrieField.lua, lines 214-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:PushMainPanelStackTasks]
ReddotTrieField.PushMainPanelStackTasks = function(self, createTask)
  self.mainPanelStackTasks = setdefault(self.mainPanelStackTasks, {})
  table.insert(self.mainPanelStackTasks, createTask)
end

-- Original source @ReddotTrieField.lua, lines 219-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:PopMainPanelStackTasks]
ReddotTrieField.PopMainPanelStackTasks = function(self)
  self.mainPanelStackTasks = setdefault(self.mainPanelStackTasks, {})
  if #self.mainPanelStackTasks > 0 then
    local task = self.mainPanelStackTasks[1]
    table.remove(self.mainPanelStackTasks, 1)
    return task
  end
  return nil
end

-- Original source @ReddotTrieField.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:GetReddotTrieMainPanelHandle]
ReddotTrieField.GetReddotTrieMainPanelHandle = function(self)
  return self.reddotMainPanelHandle
end

-- Original source @ReddotTrieField.lua, lines 233-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:ClearReddotMainPanelHandle]
ReddotTrieField.ClearReddotMainPanelHandle = function(self)
  self.mainPanelStackTasks = {}
  if self.reddotMainPanelHandle then
    Facade.UIManager:CloseUIByHandle(self.reddotMainPanelHandle)
  end
  self.reddotMainPanelHandle = nil
end

-- Original source @ReddotTrieField.lua, lines 241-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:UpdateGlobalReddotFlag]
ReddotTrieField.UpdateGlobalReddotFlag = function(self)
  local targetSOLLevel = DFMGlobalConst.GetGlobalConstNumber("SOLReddotMinLv", 0)
  local targetMPLevel = DFMGlobalConst.GetGlobalConstNumber("MPReddotMinLv", 0)
  local oldSOLFlag = self._globalSOLReddotFlag
  local oldMPFlag = self._globalMPReddotFlag
  local curSeasonLev = Server.RoleInfoServer.seasonLevel
  local curAccountLev = Server.RoleInfoServer.accountLevel
  if targetSOLLevel and curSeasonLev and targetSOLLevel > curSeasonLev then
    loginfo("ReddotTrieField:UpdateGlobalReddotFlag() curLev = ", curSeasonLev, "targetSOLLevel = ", targetSOLLevel)
    self._globalSOLReddotFlag = false
  else
    self._globalSOLReddotFlag = true
    if oldSOLFlag ~= self._globalSOLReddotFlag then
      Module.ReddotTrie.Config.Events.evtGlobalReddotFlagChanged:Invoke()
    end
  end
  if targetMPLevel and curAccountLev and targetMPLevel > curAccountLev then
    loginfo("ReddotTrieField:UpdateGlobalReddotFlag() curLev = ", curAccountLev, "targetMPLevel = ", targetMPLevel)
    self._globalMPReddotFlag = false
  else
    self._globalMPReddotFlag = true
    if oldMPFlag ~= self._globalMPReddotFlag then
      Module.ReddotTrie.Config.Events.evtGlobalReddotFlagChanged:Invoke()
    end
  end
end

-- Original source @ReddotTrieField.lua, lines 272-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:InitFiletrObType]
ReddotTrieField.InitFiletrObType = function(self)
  self.filterdObTypeList = {}
  local filterTypeVal = DFMGlobalConst.GetGlobalConst("ReddotMinLvNonEffectFunc", "")
  if filterTypeVal then
    local filterTypeList = string.split(filterTypeVal, ",")
    if filterTypeList then
      for _, filterType in pairs(filterTypeList) do
        table.insert(self.filterdObTypeList, tonumber(filterType))
      end
    end
  end
end

-- Original source @ReddotTrieField.lua, lines 285-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:GetGlobalReddotFlag]
ReddotTrieField.GetGlobalReddotFlag = function(self, obType)
  local flag = true
  self._globalSOLReddotFlag = setdefault(self._globalSOLReddotFlag, true)
  self._globalMPReddotFlag = setdefault(self._globalMPReddotFlag, true)
  local gameMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if gameMode == EArmedForceMode.SOL then
    flag = flag and self._globalSOLReddotFlag
  elseif gameMode == EArmedForceMode.MP and flag then
    flag = self._globalMPReddotFlag
  end
  if obType and self.filterdObTypeList then
    for _, filterType in pairs(self.filterdObTypeList) do
      if obType == filterType then
        flag = true
        break
      end
    end
  end
  if not flag and obType then
    local targetSOLLevel = DFMGlobalConst.GetGlobalConstNumber("SOLReddotMinLv", 0)
    local targetMPLevel = DFMGlobalConst.GetGlobalConstNumber("MPReddotMinLv", 0)
    local curSeasonLev = Server.RoleInfoServer.seasonLevel
    local curAccountLev = Server.RoleInfoServer.accountLevel
    logwarning("[ReddotTrieField] GetGlobalReddotFlag=false", "obType=", obType, "gameMode=", gameMode, "globalSOLFlag=", self._globalSOLReddotFlag, "globalMPFlag=", self._globalMPReddotFlag, "seasonLevel=", curSeasonLev, "SOLReddotMinLv=", targetSOLLevel, "accountLevel=", curAccountLev, "MPReddotMinLv=", targetMPLevel, "ReddotMinLvNonEffectFunc=", DFMGlobalConst.GetGlobalConst("ReddotMinLvNonEffectFunc", ""), "| hint: player level below reddot unlock threshold, or obType not in whitelist")
  end
  return flag
end

-- Original source @ReddotTrieField.lua, lines 326-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:UpdateReddotDotsVisibility]
ReddotTrieField.UpdateReddotDotsVisibility = function(self)
  if self._reddotList then
    for _, reddot in pairs(self._reddotList) do
      if reddot.UpdateDotVisibility then
        reddot:UpdateDotVisibility()
      end
    end
  end
  if self._dynamicReddotMap then
    for _, reddotList in pairs(self._dynamicReddotMap) do
      if reddotList then
        for _, dynamicDot in pairs(reddotList) do
          if dynamicDot.UpdateDotVisibility then
            dynamicDot:UpdateDotVisibility()
          end
        end
      end
    end
  end
end

-- Original source @ReddotTrieField.lua, lines 360-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:OnClearField]
ReddotTrieField.OnClearField = function(self)
  loginfo("ReddotTrieField:OnClearField")
  self:ClearReddots()
  self:ClearReddotMainPanelHandle()
end

-- Original source @ReddotTrieField.lua, lines 366-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:ClearObserverMap]
ReddotTrieField.ClearObserverMap = function(self)
  if self._observersMap then
    for _, observer in pairs(self._observersMap) do
      observer:DestroyObserver()
    end
  end
  self._observersMap = {}
  loginfo("ReddotTrieField:ClearObserverMap")
end

-- Original source @ReddotTrieField.lua, lines 377-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieField][string:OnDestroyField]
ReddotTrieField.OnDestroyField = function(self)
  loginfo("ReddotTrieField:OnDestroyField()")
  self:ClearReddots()
  self:ClearObserverMap()
  self:ClearReddotMainPanelHandle()
end

return ReddotTrieField
