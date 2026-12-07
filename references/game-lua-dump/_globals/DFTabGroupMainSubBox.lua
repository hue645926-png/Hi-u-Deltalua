-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFTabGroupMainSubBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFTabGroupMainSubBox = {}

-- Original source @DFTabGroupMainSubBox.lua, lines 30-38.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:Ctor]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_Ctor = function(self)
  logwarning("DFTabGroupMainSubBox:Ctor()")
  self._wtDFTabGroupMainSubBox = UIUtil.WndTabGroupBox(self, "wtDFTabGroupMainSubBox", self.OnGetTabItemCount, self.OnProcessTabItemWidget, self.OnCheckedTabIndexChanged)
  self.wtCommonCheckBtn = self._wtDFTabGroupMainSubBox:Wnd("DFCommonCheckButton", UIWidgetBase)
  self._curSelectedIndex = DefaultIdx
  self.subTabDataList = {}
  self._idxChangedCallbackIns = nil
end

-- Original source @DFTabGroupMainSubBox.lua, lines 40-42.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:Destroy]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_Destroy = function(self)
  self._idxChangedCallbackIns = nil
end

-- Original source @DFTabGroupMainSubBox.lua, lines 44-48.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:OnInitExtraData]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_OnInitExtraData = function(self, mainSubTabGroupData)
  if mainSubTabGroupData then
    self:InitTabGroupData(mainSubTabGroupData)
  end
end

-- Original source @DFTabGroupMainSubBox.lua, lines 50-54.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:AddMainTabCallback]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_AddMainTabCallback = function(self, evtName, fCallback, caller)
  if self.wtCommonCheckBtn then
    self.wtCommonCheckBtn:Event(evtName, fCallback, caller, self.mainTabIdx)
  end
end

-- Original source @DFTabGroupMainSubBox.lua, lines 56-60.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:SetCallback]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_SetCallback = function(self, fCallback, caller, ...)
  if fCallback then
    self._idxChangedCallbackIns = CreateCallBack(fCallback, caller, ...)
  end
end

-- Original source @DFTabGroupMainSubBox.lua, lines 62-66.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:InitTabGroupData]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_InitTabGroupData = function(self, mainSubTabGroupData)
  self.mainTabText = mainSubTabGroupData.mainTabText
  self.mainTabIdx = mainSubTabGroupData.mainTabIdx
  self.subTabDataList = mainSubTabGroupData.subTabDataList
end

-- Original source @DFTabGroupMainSubBox.lua, lines 68-71.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:OnOpen]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_OnOpen = function(self)
  self:FreshMainTab(self.mainTabText, self.mainTabIdx)
  self:FreshSubTabByDataList(self.subTabDataList)
end

-- Original source @DFTabGroupMainSubBox.lua, lines 73-81.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:FreshMainTab]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_FreshMainTab = function(self, mainTabText, mainTabIdx)
  if self.mainTabText ~= mainTabText then
    self.mainTabText = mainTabText
  end
  if self.mainTabIdx ~= mainTabIdx then
    self.mainTabIdx = mainTabIdx
  end
  self.wtCommonCheckBtn:SetMainTitleText4AllState(self.mainTabText or Module.CommonUILibrary.Config.Loc.NoParam)
end

-- Original source @DFTabGroupMainSubBox.lua, lines 83-87.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:FreshSubTabByDataList]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_FreshSubTabByDataList = function(self, subTabDataList)
  if self.subTabDataList ~= subTabDataList then
    self.subTabDataList = subTabDataList
  end
end

-- Original source @DFTabGroupMainSubBox.lua, lines 89-95.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:SetMainTabIsChecked]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_SetMainTabIsChecked = function(self, bChecked)
  if bChecked then
    self.wtCommonCheckBtn:ManuelSetCheckButtonState(ECheckButtonState.Checked)
  else
    self.wtCommonCheckBtn:ManuelSetCheckButtonState(ECheckButtonState.Unchecked)
  end
end

-- Original source @DFTabGroupMainSubBox.lua, lines 105-107.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:GetSelectedSubIdx]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_GetSelectedSubIdx = function(self)
  return self._curSelectedIndex
end

-- Original source @DFTabGroupMainSubBox.lua, lines 109-111.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:OnGetTabItemCount]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_OnGetTabItemCount = function(self)
  return #self.subTabDataList or 0
end

-- Original source @DFTabGroupMainSubBox.lua, lines 113-122.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:OnProcessTabItemWidget]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_OnProcessTabItemWidget = function(self, position, subTabItem)
  logwarning("DFTabGroupMainSubBox:OnUserProcessItemWidget(position, subTabItem)", position, subTabItem)
  local dataIdx = position + 1
  local subTabData = self.subTabDataList[dataIdx]
  if not subTabData then
    return
  end
  subTabItem:BP_SetMainTitle(subTabData.subTabText)
end

-- Original source @DFTabGroupMainSubBox.lua, lines 124-130.
-- First live path: PRIMARY._G[string:DFTabGroupMainSubBox][string:OnCheckedTabIndexChanged]
DFTabGroupMainSubBox.DFTabGroupMainSubBox_OnCheckedTabIndexChanged = function(self, idx)
  logwarning("DFTabGroupMainSubBox:OnTabIndexChanged(tabItemIdx)", idx)
  self._curSelectedIndex = idx
  if self._idxChangedCallbackIns then
    self._idxChangedCallbackIns(self.mainTabIdx, idx)
  end
end

return DFTabGroupMainSubBox
