-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFTabGroupDroDownBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFTabGroupDroDownBox = {}

-- Original source @DFTabGroupDroDownBox.lua, lines 23-35.
-- First live path: PRIMARY._G[string:DFTabGroupDroDownBox][string:Ctor]
DFTabGroupDroDownBox.DFTabGroupDroDownBox_Ctor = function(self)
  logwarning("DFTabGroupDroDownBox:Ctor()")
  self:Event("OnUserGetItemCount", self.OnGetTabItemCount, self)
  self:Event("OnUserProcessItemWidget", self.OnProcessTabItemWidget, self)
  self:Event("OnTabIndexChanged", self.OnCheckedTabIndexChanged, self)
  self._curSelectedIndex = DefaultIdx
  self.droDownDataList = {
    {keyText = "A"},
    {keyText = "B"}
  }
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
end

-- Original source @DFTabGroupDroDownBox.lua, lines 37-40.
-- First live path: PRIMARY._G[string:DFTabGroupDroDownBox][string:InitDroSubDataList]
DFTabGroupDroDownBox.DFTabGroupDroDownBox_InitDroSubDataList = function(self, droDownDataList)
  self.droDownDataList = droDownDataList
  self:RefreshTab()
end

-- Original source @DFTabGroupDroDownBox.lua, lines 42-46.
-- First live path: PRIMARY._G[string:DFTabGroupDroDownBox][string:OnClose]
DFTabGroupDroDownBox.DFTabGroupDroDownBox_OnClose = function(self)
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
  end
end

-- Original source @DFTabGroupDroDownBox.lua, lines 48-55.
-- First live path: PRIMARY._G[string:DFTabGroupDroDownBox][string:_OnHandleMouseButtonUpEvent]
DFTabGroupDroDownBox.DFTabGroupDroDownBox_OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  logwarning("DFTabGroupDroDownBox:_OnHandleMouseButtonUpEvent(mouseEvent)", mouseEvent)
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self, absolutePoint)
  if not bInside then
    self:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
  end
end

-- Original source @DFTabGroupDroDownBox.lua, lines 57-59.
-- First live path: PRIMARY._G[string:DFTabGroupDroDownBox][string:OnGetTabItemCount]
DFTabGroupDroDownBox.DFTabGroupDroDownBox_OnGetTabItemCount = function(self)
  return #self.droDownDataList or 0
end

-- Original source @DFTabGroupDroDownBox.lua, lines 61-70.
-- First live path: PRIMARY._G[string:DFTabGroupDroDownBox][string:OnProcessTabItemWidget]
DFTabGroupDroDownBox.DFTabGroupDroDownBox_OnProcessTabItemWidget = function(self, position, droItem)
  logwarning("DFTabGroupDroDownBox:OnUserProcessItemWidget(position, droItem)", position, droItem)
  local dataIdx = position + 1
  local droDownData = self.droDownDataList[dataIdx]
  if not droDownData then
    return
  end
  droItem:InitDroItem(droDownData, dataIdx)
end

-- Original source @DFTabGroupDroDownBox.lua, lines 72-75.
-- First live path: PRIMARY._G[string:DFTabGroupDroDownBox][string:OnCheckedTabIndexChanged]
DFTabGroupDroDownBox.DFTabGroupDroDownBox_OnCheckedTabIndexChanged = function(self, idx)
  logwarning("DFTabGroupDroDownBox:OnTabIndexChanged(dropItem)", idx)
  self._curSelectedIndex = idx
end

return DFTabGroupDroDownBox
