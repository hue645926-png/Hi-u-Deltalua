-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonMainSubTabList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonMainSubTabList = {}

-- Original source @DFCommonMainSubTabList.lua, lines 20-31.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:Ctor]
DFCommonMainSubTabList.DFCommonMainSubTabList_Ctor = function(self)
  self._wtDFScrollTabList = self:Wnd("wtDFScrollTabList", UIWidgetBase)
  self._wtDFScrollTabList:ClearChildren()
  self.mainSubTabGroupDataList = {}
  self.mainSubTabInsIdList = {}
  self.curSelectedMainIdx = DefaultIdx
  self.curSelectedSubIdx = DefaultIdx
  self._fOnMainTabCallbackIns = nil
  self._fOnSubTabCallbackIns = nil
end

-- Original source @DFCommonMainSubTabList.lua, lines 33-37.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:Destroy]
DFCommonMainSubTabList.DFCommonMainSubTabList_Destroy = function(self)
  self.mainSubTabInsIdList = {}
  self._fOnMainTabCallbackIns = nil
  self._fOnSubTabCallbackIns = nil
end

-- Original source @DFCommonMainSubTabList.lua, lines 39-40.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:OnOpen]
DFCommonMainSubTabList.DFCommonMainSubTabList_OnOpen = function(self)
end

-- Original source @DFCommonMainSubTabList.lua, lines 42-49.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:SetGroupCallback]
DFCommonMainSubTabList.DFCommonMainSubTabList_SetGroupCallback = function(self, fMainCallback, fSubCallback, caller)
  if fMainCallback then
    self._fOnMainTabCallbackIns = SafeCallBack(fMainCallback, caller)
  end
  if fSubCallback then
    self._fOnSubTabCallbackIns = SafeCallBack(fSubCallback, caller)
  end
end

-- Original source @DFCommonMainSubTabList.lua, lines 51-70.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:FreshMainSubTabByDataList]
DFCommonMainSubTabList.DFCommonMainSubTabList_FreshMainSubTabByDataList = function(self, mainSubTabGroupDataList)
  if self.mainSubTabGroupDataList ~= mainSubTabGroupDataList then
    self.mainSubTabGroupDataList = mainSubTabGroupDataList
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtDFScrollTabList)
  self.mainSubTabInsIdList = {}
  for index, mainSubTabGroupData in ipairs(self.mainSubTabGroupDataList) do
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.DFTabGroupMainSubBox, self._wtDFScrollTabList, nil, mainSubTabGroupData)
    local mainSubTabItem = getfromweak(weakUIIns)
    if mainSubTabItem then
      mainSubTabItem:InitTabGroupData(mainSubTabGroupData)
      mainSubTabItem:AddMainTabCallback("OnCheckedBoxStateChangedNative", self.OnMainTabStateChangedNative, self)
      mainSubTabItem:SetCallback(self.OnSubTabIndexChanged, self)
      table.insert(self.mainSubTabInsIdList, instanceId)
      mainSubTabItem:SetMainTabIsChecked(mainSubTabItem.mainTabIdx == self.curSelectedMainIdx)
    end
  end
end

-- Original source @DFCommonMainSubTabList.lua, lines 72-107.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:OnMainTabStateChangedNative]
DFCommonMainSubTabList.DFCommonMainSubTabList_OnMainTabStateChangedNative = function(self, mainTabIdx, bChecked)
  if bChecked then
    local instanceId = self.mainSubTabInsIdList[self.curSelectedMainIdx + 1]
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.DFTabGroupMainSubBox, instanceId)
    local preMainSubItem = getfromweak(weakUIIns)
    if preMainSubItem then
      preMainSubItem:SetMainTabIsChecked(false)
    end
    self.curSelectedMainIdx = mainTabIdx
    local instanceId = self.mainSubTabInsIdList[self.curSelectedMainIdx + 1]
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.DFTabGroupMainSubBox, instanceId)
    local mainSubTabItem = getfromweak(weakUIIns)
    if mainSubTabItem then
      mainSubTabItem:SetMainTabIsChecked(true)
    end
    if mainSubTabItem:GetLength() > 0 then
      if self._fOnSubTabCallbackIns then
        self._fOnSubTabCallbackIns(mainTabIdx, mainSubTabItem:GetSelectedSubIdx())
      end
    elseif self._fOnMainTabCallbackIns then
      self._fOnMainTabCallbackIns(mainTabIdx, mainSubTabItem.subIdx)
    end
  else
    local instanceId = self.mainSubTabInsIdList[self.curSelectedMainIdx + 1]
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.DFTabGroupMainSubBox, instanceId)
    local preMainSubItem = getfromweak(weakUIIns)
    if preMainSubItem then
      preMainSubItem:SetMainTabIsChecked(false)
    end
    self.curSelectedMainIdx = DefaultIdx
  end
end

-- Original source @DFCommonMainSubTabList.lua, lines 109-115.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:OnSubTabIndexChanged]
DFCommonMainSubTabList.DFCommonMainSubTabList_OnSubTabIndexChanged = function(self, mainTabIdx, subTabIdx)
  logwarning("DFCommonMainSubTabList:OnSubTabIndexChanged(subTabIdx)", subTabIdx)
  self.curSelectedSubIdx = subTabIdx
  if self._fOnSubTabCallbackIns then
    self._fOnSubTabCallbackIns(mainTabIdx, subTabIdx)
  end
end

-- Original source @DFCommonMainSubTabList.lua, lines 118-121.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:OnClose]
DFCommonMainSubTabList.DFCommonMainSubTabList_OnClose = function(self)
  self._fOnMainTabCallbackIns = nil
  self._fOnSubTabCallbackIns = nil
end

-- Original source @DFCommonMainSubTabList.lua, lines 123-125.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:_OnGetMainSubBoxItemCount]
DFCommonMainSubTabList.DFCommonMainSubTabList_OnGetMainSubBoxItemCount = function(self)
  return #self.mainSubTabGroupDataList or 0
end

-- Original source @DFCommonMainSubTabList.lua, lines 127-137.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:_OnProcestMainSubBoxItemWidget]
DFCommonMainSubTabList.DFCommonMainSubTabList_OnProcestMainSubBoxItemWidget = function(self, position, mainSubBoxItem)
  logwarning("DFCommonMainSubTabList:_OnProcestMainSubBoxItemWidget(position, mainSubBoxItem)", position, mainSubBoxItem)
  local dataIdx = position + 1
  local mainSubTabGroupData = self.mainSubTabGroupDataList[dataIdx]
  if not mainSubTabGroupData then
    return
  end
  mainSubBoxItem:InitTabGroupData(mainSubTabGroupData)
  mainSubBoxItem:SetMainTabIsChecked(self.curSelectedMainIdx == position)
end

-- Original source @DFCommonMainSubTabList.lua, lines 139-145.
-- First live path: PRIMARY._G[string:DFCommonMainSubTabList][string:OnCheckedTabIndexChanged]
DFCommonMainSubTabList.DFCommonMainSubTabList_OnCheckedTabIndexChanged = function(self, mainTabIdx)
  logwarning("DFCommonMainSubTabList:OnTabIndexChanged(tabItem)", mainTabIdx)
  self.curSelectedMainIdx = mainTabIdx
  if self._fOnMainTabCallbackIns then
    self._fOnMainTabCallbackIns(mainTabIdx)
  end
end

return DFCommonMainSubTabList
