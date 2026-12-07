-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIRegister.GlobalUIRegister
-- Debug sources: @GlobalUIRegister.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GlobalUIRegister = {}

-- Original source @GlobalUIRegister.lua, lines 15-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:Ctor]
GlobalUIRegister.Ctor = function(self)
  self._uiOwner = ui("GlobalUIRegisterView"):NewIns()
  self._uiOwner.UINavID = UIName2ID.GlobalUIRegisterView
  self._uiOwner:SetIsIgnoreWorldForceGc(true)
  self._wt_Canvas_Root = UDFCanvasPanel()
  self._wt_Canvas_Root:SetVisibility(ESlateVisibility.Hidden)
  self._map4RefrenceToken = RecycleMap:NewIns(GlobalUIRegisterRefrenceTocken)
end

-- Original source @GlobalUIRegister.lua, lines 26-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:Destroy]
GlobalUIRegister.Destroy = function(self)
  self:UnLoad(true)
  releaseobject(self._map4RefrenceToken)
  self._map4RefrenceToken = nil
  self._uiOwner = nil
  self._wt_Canvas_Root = nil
end

-- Original source @GlobalUIRegister.lua, lines 36-53.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:PreLoad]
GlobalUIRegister.PreLoad = function(self)
  local bIsWorking = self:GetIsWorking()
  if not bIsWorking then
    logerror("[GlobalUIRegister] PreLoad is not working")
    return
  end
  local scene = self:GetScene()
  local config = GlobalUIRegisterConfig.GetConfig(scene)
  if config == nil then
    return
  end
  loginfo("[GlobalUIRegister] PreLoad")
  for key, value in pairs(config) do
    self:_InternalPreLoad(key, value)
  end
end

-- Original source @GlobalUIRegister.lua, lines 55-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:UnLoad]
GlobalUIRegister.UnLoad = function(self, bReleaseResources)
  local count = self._map4RefrenceToken:GetCount()
  loginfo("[GlobalUIRegister] UnLoad", bReleaseResources, count)
  self:_InternalUnLoad()
  if bReleaseResources then
    self:_InternalUnLoadResources()
  end
end

-- Original source @GlobalUIRegister.lua, lines 66-74.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:Add]
GlobalUIRegister.Add = function(self, uiNavID, owner, parent, ...)
  local workOwner, bRefrence = self:GetWorkedOwner(owner)
  local instanceWrapper, instanceID = Facade.UIManager:AddSubUI(workOwner, uiNavID, parent, ...)
  local guid = 0
  if bRefrence then
    guid = self:_InternalAddRefrenceToken(instanceWrapper, uiNavID, instanceID, owner, parent)
  end
  return instanceWrapper, guid
end

-- Original source @GlobalUIRegister.lua, lines 76-91.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:Remove]
GlobalUIRegister.Remove = function(self, guid, inOwner)
  local owner, bRefrence = self:GetWorkedOwnerFromGUID(guid, inOwner)
  local uiNavID = SubUIHelper.DecodeTokenID2UINavID(guid)
  local instanceID = SubUIHelper.DecodeTokenIDInstanceID(guid)
  Facade.UIManager:RemoveSubUI(owner, uiNavID, instanceID, false)
  local bRemoved = true
  if bRefrence then
    bRemoved = self:_InternalRemoveRefrenceTokenFromGUID(guid)
  end
  if bRemoved then
    return 0
  end
  return guid
end

-- Original source @GlobalUIRegister.lua, lines 93-101.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:GetSubUI]
GlobalUIRegister.GetSubUI = function(self, guid)
  if isinvalid(self._uiOwner) then
    return
  end
  local inUINavID = SubUIHelper.DecodeTokenID2UINavID(guid)
  local inInstanceID = SubUIHelper.DecodeTokenIDInstanceID(guid)
  local instanceWrapper, instanceID = Facade.UIManager:GetSubUI(self._uiOwner, inUINavID, inInstanceID)
  return instanceWrapper, instanceID
end

-- Original source @GlobalUIRegister.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:GetIsWorking]
GlobalUIRegister.GetIsWorking = function(self)
  return isvalid(self._uiOwner)
end

-- Original source @GlobalUIRegister.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:GetUIOwner]
GlobalUIRegister.GetUIOwner = function(self)
  return self._uiOwner
end

-- Original source @GlobalUIRegister.lua, lines 111-119.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:GetWorkedOwner]
GlobalUIRegister.GetWorkedOwner = function(self, owner)
  local bRefrence = false
  local bWorked = self:GetIsWorking()
  if bWorked then
    bRefrence = true
    return self._uiOwner, bRefrence
  end
  return owner, bRefrence
end

-- Original source @GlobalUIRegister.lua, lines 121-134.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:GetWorkedOwnerFromGUID]
GlobalUIRegister.GetWorkedOwnerFromGUID = function(self, guid, owner)
  local bRefrence = false
  local token = self._map4RefrenceToken:Get(guid)
  if token == nil then
    return owner, bRefrence
  end
  local bMatchOwner = token:MatchOwner(owner)
  if bMatchOwner then
    bRefrence = true
    return self._uiOwner, bRefrence
  end
  return owner, bRefrence
end

-- Original source @GlobalUIRegister.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:GetScene]
GlobalUIRegister.GetScene = function(self)
  return 1
end

-- Original source @GlobalUIRegister.lua, lines 141-162.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:GetIdcleCount]
GlobalUIRegister.GetIdcleCount = function(self, uiNavID)
  if self._uiOwner == nil or uiNavID == nil or uiNavID == 0 then
    return 0
  end
  local subUIPackIns = Facade.UIManager:TryGetOwnerPack(self._uiOwner)
  if subUIPackIns == nil then
    return 0
  end
  local mapList = subUIPackIns.mapUIId2PoolInstanceIdList
  if mapList == nil then
    return 0
  end
  for key, value in pairs(mapList) do
    if uiNavID == key then
      return table.nums(value)
    end
  end
  return 0
end

-- Original source @GlobalUIRegister.lua, lines 164-188.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:Dump]
GlobalUIRegister.Dump = function(self)
  local count = self._map4RefrenceToken:GetCount()
  logwarning("[GlobalUIRegister] Dump nums:", count)
  local maps = self._map4RefrenceToken:GetAlloced()
  for key, value in pairs(maps) do
    value:Dump()
  end
  logwarning("[GlobalUIRegister] ==============:")
  local subUIPackIns = Facade.UIManager:TryGetOwnerPack(self._uiOwner)
  if subUIPackIns == nil then
    return
  end
  local mapList = subUIPackIns.mapUIId2PoolInstanceIdList
  if mapList == nil then
    return
  end
  for key, value in pairs(mapList) do
    logwarning("[GlobalUIRegister] sub pak:", key, table.nums(value))
  end
end

-- Original source @GlobalUIRegister.lua, lines 190-217.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:_InternalPreLoad]
GlobalUIRegister.InternalPreLoad = function(self, uiNavID, count)
  local idleCount = self:GetIdcleCount(uiNavID)
  local preLoadCount = count - idleCount
  loginfo("[GlobalUIRegister] _InternalPreLoad", uiNavID, count, idleCount, preLoadCount)
  if preLoadCount <= 0 then
    return
  end
  if not Facade.UIManager:CheckUIHasBeenLoaded(uiNavID) then
    logerror("[GlobalUIRegister] _InternalPreLoad Failed, sub ui res isnt ready!!!", uiNavID, count, idleCount, preLoadCount)
    return
  end
  local owner = self:GetUIOwner()
  local parent = self._wt_Canvas_Root
  local tempInstanceIDs = {}
  for i = 1, preLoadCount do
    local instanceWrapper, instanceID = Facade.UIManager:AddSubUI(owner, uiNavID, parent)
    if 0 < instanceID then
      tempInstanceIDs[i] = instanceID
    end
  end
  for index, value in ipairs(tempInstanceIDs) do
    Facade.UIManager:RemoveSubUI(owner, uiNavID, value, false)
  end
end

-- Original source @GlobalUIRegister.lua, lines 219-229.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:_InternalAddRefrenceToken]
GlobalUIRegister.InternalAddRefrenceToken = function(self, instanceWrapper, uiNavID, instanceID, owner, parent)
  if isinvalid(instanceWrapper) then
    return 0
  end
  local guid = SubUIHelper.Encode2TokenId(uiNavID, instanceID)
  local token = self._map4RefrenceToken:Add(guid)
  token:SetGUID(guid)
  token:SetOwner(owner)
  token:SetParent(parent)
  return guid
end

-- Original source @GlobalUIRegister.lua, lines 231-234.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:_InternalRemoveRefrenceToken]
GlobalUIRegister.InternalRemoveRefrenceToken = function(self, uiNavID, instanceID)
  local guid = SubUIHelper.Encode2TokenId(uiNavID, instanceID)
  self:_InternalRemoveRefrenceTokenFromGUID(guid)
end

-- Original source @GlobalUIRegister.lua, lines 236-244.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:_InternalRemoveRefrenceTokenFromGUID]
GlobalUIRegister.InternalRemoveRefrenceTokenFromGUID = function(self, guid)
  local token = self._map4RefrenceToken:Get(guid)
  if token == nil then
    return false
  end
  token:UnBind()
  local bRemoved = self._map4RefrenceToken:Remove(guid)
  return bRemoved
end

-- Original source @GlobalUIRegister.lua, lines 246-266.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:_InternalUnLoad]
GlobalUIRegister.InternalUnLoad = function(self)
  local bReleased = self._map4RefrenceToken:GetReleased()
  if bReleased then
    return
  end
  local maps = self._map4RefrenceToken:GetAlloced()
  for key, value in pairs(maps) do
    local bRefrenced = value:GetIsRefrenced()
    if bRefrenced then
      value:Dump("Error, instance had refrenced ")
    end
    local owner = value:GetOwner()
    safecall(owner.ClearGlobalRegisterComponents, owner)
    local uiNavID = SubUIHelper.DecodeTokenID2UINavID(key)
    local instanceID = SubUIHelper.DecodeTokenIDInstanceID(key)
    Facade.UIManager:RemoveSubUI(self._uiOwner, uiNavID, instanceID, false)
    self:_InternalRemoveRefrenceTokenFromGUID(key)
  end
end

-- Original source @GlobalUIRegister.lua, lines 268-273.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegister][string:_InternalUnLoadResources]
GlobalUIRegister.InternalUnLoadResources = function(self)
  if isinvalid(self._uiOwner) then
    return
  end
  Facade.UIManager:ClearAllSubUI(self._uiOwner)
end

return GlobalUIRegister
