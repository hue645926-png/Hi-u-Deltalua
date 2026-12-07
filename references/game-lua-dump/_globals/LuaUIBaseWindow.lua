-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaUIBaseWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaUIBaseWindow = {}

-- Original source @LuaUIBaseWindow.lua, lines 10-15.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:Ctor]
LuaUIBaseWindow.LuaUIBaseWindow_Ctor = function(self)
  self._activeUINavID = nil
  self._activeUIInstance = nil
  self._childrenUINavIDs = nil
  self._mapInsId2OriVisibility = {}
end

-- Original source @LuaUIBaseWindow.lua, lines 17-19.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:Destroy]
LuaUIBaseWindow.LuaUIBaseWindow_Destroy = function(self)
  self._activeUIInstance = nil
end

-- Original source @LuaUIBaseWindow.lua, lines 21-23.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:_OnGetBreakChildRecursiveLifeToggle]
LuaUIBaseWindow.LuaUIBaseWindow_OnGetBreakChildRecursiveLifeToggle = function(self, uiState, ...)
  return true
end

-- Original source @LuaUIBaseWindow.lua, lines 25-29.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:OnShowBegin]
LuaUIBaseWindow.LuaUIBaseWindow_OnShowBegin = function(self)
end

-- Original source @LuaUIBaseWindow.lua, lines 49-53.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:OnClose]
LuaUIBaseWindow.LuaUIBaseWindow_OnClose = function(self)
  self._activeUINavID = nil
  self._activeUIInstance = nil
end

-- Original source @LuaUIBaseWindow.lua, lines 55-57.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:RegisterUIWindows]
LuaUIBaseWindow.LuaUIBaseWindow_RegisterUIWindows = function(self, uiNavIDs)
  self._childrenUINavIDs = uiNavIDs
end

-- Original source @LuaUIBaseWindow.lua, lines 59-61.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:UnRegisterUIWindows]
LuaUIBaseWindow.LuaUIBaseWindow_UnRegisterUIWindows = function(self)
  self._childrenUINavIDs = nil
end

-- Original source @LuaUIBaseWindow.lua, lines 66-78.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:ShowUIWindowFromIndex]
LuaUIBaseWindow.LuaUIBaseWindow_ShowUIWindowFromIndex = function(self, index, parent, ...)
  if self._childrenUINavIDs == nil then
    return nil
  end
  local uiNavID = self._childrenUINavIDs[index]
  if uiNavID == nil then
    return nil
  end
  local instance = self:ShowUIWindow(uiNavID, parent, ...)
  return instance
end

-- Original source @LuaUIBaseWindow.lua, lines 83-123.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:ShowUIWindow]
LuaUIBaseWindow.LuaUIBaseWindow_ShowUIWindow = function(self, uiNavID, parent, ...)
  local bIsValid = isvalid(self._activeUIInstance)
  if bIsValid and self._activeUINavID and self._activeUINavID == uiNavID then
    trycall(self._activeUIInstance.InitExtraData, self._activeUIInstance, ...)
    return self._activeUIInstance
  end
  if self._activeUIInstance ~= nil then
    self._activeUIInstance:Hide(true, true)
  end
  local instance, bCached = self:_InternalGetChild(uiNavID, 0, true, ...)
  if instance == nil then
    return nil
  end
  self._activeUINavID = uiNavID
  self._activeUIInstance = instance
  if bCached then
    trycall(instance.InitExtraData, instance, ...)
    local oriVisibility = self._mapInsId2OriVisibility[instance.InstanceID]
    if UIUtil.CheckVisibilityIsVisible(oriVisibility) then
      instance:SetVisibility(oriVisibility)
    end
    instance:Show()
    return instance
  end
  if isvalid(parent) then
    parent:AddChild(instance)
  end
  return instance
end

-- Original source @LuaUIBaseWindow.lua, lines 125-133.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:PrintLog]
LuaUIBaseWindow.LuaUIBaseWindow_PrintLog = function(self, instance, logStr)
  local bIsValid = isvalid(instance) and instance.ClassName
  if bIsValid then
    local name = instance:ClassName()
    logwarning("LuaUIBaseWindow:", name, logStr)
  else
    logwarning("LuaUIBaseWindow:", logStr)
  end
end

-- Original source @LuaUIBaseWindow.lua, lines 138-141.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:ShowUI]
LuaUIBaseWindow.LuaUIBaseWindow_ShowUI = function(self, uiNavID, parent, ...)
  local instance = self:ShowUIWithInstanceID(uiNavID, parent, 0, ...)
  return instance
end

-- Original source @LuaUIBaseWindow.lua, lines 147-171.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:ShowUIWithInstanceID]
LuaUIBaseWindow.LuaUIBaseWindow_ShowUIWithInstanceID = function(self, uiNavID, parent, instanceID, ...)
  local instance, bCached = self:_InternalGetChild(uiNavID, instanceID, true, ...)
  if instance == nil then
    return nil
  end
  if bCached then
    trycall(instance.InitExtraData, instance, ...)
    local oriVisibility = self._mapInsId2OriVisibility[instance.InstanceID]
    if UIUtil.CheckVisibilityIsVisible(oriVisibility) then
      instance:SetVisibility(oriVisibility)
    end
    instance:Show()
    return instance
  end
  if isvalid(parent) then
    parent:AddChild(instance)
  end
  return instance
end

-- Original source @LuaUIBaseWindow.lua, lines 176-184.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:HideUI]
LuaUIBaseWindow.LuaUIBaseWindow_HideUI = function(self, uiNavID, instanceID)
  local instance, bCached = self:_InternalGetChild(uiNavID, instanceID, false)
  if instance == nil then
    return nil
  end
  instance:Hide(true, true)
  return instance
end

-- Original source @LuaUIBaseWindow.lua, lines 187-203.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:HideUIs]
LuaUIBaseWindow.LuaUIBaseWindow_HideUIs = function(self, inUINavID)
  if inUINavID == nil then
    return
  end
  if self._uiInstances == nil then
    return
  end
  for key, value in pairs(self._uiInstances) do
    local uiNavID = self:_DecodeUID2NavID(key)
    if uiNavID == inUINavID then
      local instanceID = self:_DecodeUID2InstanceID(key)
      self:HideUI(uiNavID, instanceID)
    end
  end
end

-- Original source @LuaUIBaseWindow.lua, lines 208-211.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:GetChild]
LuaUIBaseWindow.LuaUIBaseWindow_GetChild = function(self, uiNavID, instanceID)
  local instance = self:_InternalGetChild(uiNavID, instanceID, false)
  return instance
end

-- Original source @LuaUIBaseWindow.lua, lines 218-239.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:_InternalGetChild]
LuaUIBaseWindow.LuaUIBaseWindow_InternalGetChild = function(self, uiNavID, instanceID, bInstanceIfNotCached, ...)
  self._uiInstances = setdefault(self._uiInstances, {})
  local key = self:_EncodeInstanceID(uiNavID, instanceID)
  local instance = self._uiInstances[key]
  if instance ~= nil then
    return instance, true
  end
  if not bInstanceIfNotCached then
    return nil, false
  end
  instance = Facade.UIManager:CreateSubUIBindOwner(self, uiNavID, ...)
  if instance == nil then
    return nil, false
  end
  self._uiInstances[key] = instance
  self._mapInsId2OriVisibility[instanceID] = instance.Visibility
  instance.InstanceID = instanceID
  return instance, false
end

-- Original source @LuaUIBaseWindow.lua, lines 241-247.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:_EncodeInstanceID]
LuaUIBaseWindow.LuaUIBaseWindow_EncodeInstanceID = function(self, uiNavID, instanceID)
  uiNavID = setdefault(uiNavID, 0)
  instanceID = setdefault(instanceID, 0)
  local id = uiNavID << 32
  id = id + instanceID
  return id
end

-- Original source @LuaUIBaseWindow.lua, lines 249-254.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:_DecodeUID2NavID]
LuaUIBaseWindow.LuaUIBaseWindow_DecodeUID2NavID = function(self, uid)
  local mask = -4294967296
  local instanceID = uid & mask
  instanceID = instanceID >> 32
  return instanceID
end

-- Original source @LuaUIBaseWindow.lua, lines 256-260.
-- First live path: PRIMARY._G[string:LuaUIBaseWindow][string:_DecodeUID2InstanceID]
LuaUIBaseWindow.LuaUIBaseWindow_DecodeUID2InstanceID = function(self, uid)
  local mask = 4294967295
  local instanceID = uid & mask
  return instanceID
end

return LuaUIBaseWindow
