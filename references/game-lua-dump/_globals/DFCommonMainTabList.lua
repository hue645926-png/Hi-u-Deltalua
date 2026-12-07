-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonMainTabList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonMainTabList = {}

-- Original source @DFCommonMainTabList.lua, lines 24-35.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:Ctor]
DFCommonMainTabList.DFCommonMainTabList_Ctor = function(self)
  self._wtTabGroupMainBox = UIUtil.WndTabGroupBox(self, "wtDFTabGroupMainBox", self._OnGetMainTabItemCount, self._OnProcessMainTabItemWidget, self.OnCheckedTabIndexChanged)
  self.mainTabDataList = {}
  self.curSelectedMainIdx = DefaultIdx
  self.curSelectedSubIdx = -1
  self._bDefaultFocus = true
  self._idxChangedCallbackIns = nil
end

-- Original source @DFCommonMainTabList.lua, lines 37-41.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:OnInitExtraData]
DFCommonMainTabList.DFCommonMainTabList_OnInitExtraData = function(self, mainTabDataList)
  if mainTabDataList then
    self:InitTabGroupData(mainTabDataList)
  end
end

-- Original source @DFCommonMainTabList.lua, lines 43-45.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:OnOpen]
DFCommonMainTabList.DFCommonMainTabList_OnOpen = function(self)
  self:FreshMainTabByDataList(self.mainTabDataList)
end

-- Original source @DFCommonMainTabList.lua, lines 48-52.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:OnShowBegin]
DFCommonMainTabList.DFCommonMainTabList_OnShowBegin = function(self)
  if IsHD() then
    self:_EnableGamepadFeature()
  end
end

-- Original source @DFCommonMainTabList.lua, lines 54-73.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:_EnableGamepadFeature]
DFCommonMainTabList.DFCommonMainTabList_EnableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._wtNavGroup then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtTabGroupMainBox, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self._wtTabGroupMainBox)
      self._wtNavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
    end
    if self._bDefaultFocus then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
    end
  end
end

-- Original source @DFCommonMainTabList.lua, lines 75-79.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:OnHideBegin]
DFCommonMainTabList.DFCommonMainTabList_OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @DFCommonMainTabList.lua, lines 81-89.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:_DisableGamepadFeature]
DFCommonMainTabList.DFCommonMainTabList_DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtNavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
  end
end

-- Original source @DFCommonMainTabList.lua, lines 92-96.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:SetCallback]
DFCommonMainTabList.DFCommonMainTabList_SetCallback = function(self, fCallback, caller, ...)
  if fCallback then
    self._idxChangedCallbackIns = CreateCallBack(fCallback, caller, ...)
  end
end

-- Original source @DFCommonMainTabList.lua, lines 99-101.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:InitTabGroupData]
DFCommonMainTabList.DFCommonMainTabList_InitTabGroupData = function(self, mainTabDataList)
  self.mainTabDataList = mainTabDataList
end

-- Original source @DFCommonMainTabList.lua, lines 103-109.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:FreshMainTabByDataList]
DFCommonMainTabList.DFCommonMainTabList_FreshMainTabByDataList = function(self, mainTabDataList, fProcessMainTabCallback)
  if self.mainTabDataList ~= mainTabDataList then
    self.mainTabDataList = mainTabDataList
  end
  self._fProcessMainTabCallback = fProcessMainTabCallback
  self._wtTabGroupMainBox:RefreshTab()
end

-- Original source @DFCommonMainTabList.lua, lines 111-113.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:OnClose]
DFCommonMainTabList.DFCommonMainTabList_OnClose = function(self)
  self._idxChangedCallbackIns = nil
end

-- Original source @DFCommonMainTabList.lua, lines 115-117.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:_OnGetMainTabItemCount]
DFCommonMainTabList.DFCommonMainTabList_OnGetMainTabItemCount = function(self)
  return #self.mainTabDataList or 0
end

-- Original source @DFCommonMainTabList.lua, lines 119-139.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:_OnProcessMainTabItemWidget]
DFCommonMainTabList.DFCommonMainTabList_OnProcessMainTabItemWidget = function(self, position, mainTabItem)
  logframe("DFCommonMainTabList:_OnProcessMainTabItemWidget(position, topTabItem)", position, mainTabItem)
  local dataIdx = position + 1
  local mainTabData = self.mainTabDataList[dataIdx]
  if not mainTabData then
    return
  end
  mainTabItem.DFCommonCheckButton:SetMainTitleText4AllState(mainTabData.keyText or Module.CommonUILibrary.Config.Loc.NoParam)
  if mainTabData.moduleUnlockData then
    Module.ModuleUnlock:SetCheckButtonModuleUnlock(mainTabItem.DFCommonCheckButton, mainTabData.moduleUnlockData)
  end
  if self._fProcessMainTabCallback then
    self._fProcessMainTabCallback(position, mainTabItem)
  end
  Module.Guide:AddGuideWidgetProxy(string.format(Module.Guide.Config.EGuideProxyWidget.guideProxyDFCommonMainTabListFormat, dataIdx), mainTabItem.DFCommonCheckButton)
end

-- Original source @DFCommonMainTabList.lua, lines 141-147.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:OnCheckedTabIndexChanged]
DFCommonMainTabList.DFCommonMainTabList_OnCheckedTabIndexChanged = function(self, idx)
  logwarning("DFCommonMainTabList:OnTabIndexChanged(tabItem)", idx)
  self.curSelectedMainIdx = idx
  if self._idxChangedCallbackIns then
    self._idxChangedCallbackIns(idx, self.curSelectedSubIdx)
  end
end

-- Original source @DFCommonMainTabList.lua, lines 149-151.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:SetTabIndex]
DFCommonMainTabList.DFCommonMainTabList_SetTabIndex = function(self, idx, bCallUserDelegate)
  self._wtTabGroupMainBox:SetTabIndex(idx, bCallUserDelegate)
end

-- Original source @DFCommonMainTabList.lua, lines 153-155.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:GetCurSelectedIndex]
DFCommonMainTabList.DFCommonMainTabList_GetCurSelectedIndex = function(self)
  return self._wtTabGroupMainBox:GetCurSelectedIndex()
end

-- Original source @DFCommonMainTabList.lua, lines 166-168.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:SetDefaultFocus]
DFCommonMainTabList.DFCommonMainTabList_SetDefaultFocus = function(self, bDefaultFocus)
  self._bDefaultFocus = bDefaultFocus
end

-- Original source @DFCommonMainTabList.lua, lines 170-172.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:GetTabGroupMainBox]
DFCommonMainTabList.DFCommonMainTabList_GetTabGroupMainBox = function(self)
  return self._wtTabGroupMainBox
end

-- Original source @DFCommonMainTabList.lua, lines 174-176.
-- First live path: PRIMARY._G[string:DFCommonMainTabList][string:GetNavGroup]
DFCommonMainTabList.DFCommonMainTabList_GetNavGroup = function(self)
  return self._wtNavGroup
end

return DFCommonMainTabList
