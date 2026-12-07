-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PlayerReturnField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnField = {}

-- Original source @PlayerReturnField.lua, lines 8-28.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:Ctor]
PlayerReturnField.PlayerReturnField_Ctor = function(self)
  self._lobbyPopupUiIns = nil
  self._mainPanelUiIns = nil
  self._lobbyEntranceUiIns = nil
  self._newContentPanel = {}
  self._newContentPanel.LastExpandedTaskGroup = 1
  self._mainPanel = {}
  self._mainPanel.restoreSubPanelSelection = nil
  self._ownerUI = nil
  self._subInstanceId = 0
  self._subUIList = {}
  self._bNeedPlayUnlockAnim = false
  self._bNeedScrollToSecondTask = false
  self._bNeedWaitUnlockAnimFinished = false
end

-- Original source @PlayerReturnField.lua, lines 30-34.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:GetMainPanelLastSubPanel]
PlayerReturnField.PlayerReturnField_GetMainPanelLastSubPanel = function(self)
  self._mainPanel = setdefault(self._mainPanel, {})
  self._mainPanel.restoreSubPanelSelection = setdefault(self._mainPanel.restoreSubPanelSelection, self.mainPanelSubPanelIndex.Main)
  return self._mainPanel.restoreSubPanelSelection
end

-- Original source @PlayerReturnField.lua, lines 36-39.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:SetMainPanelLastSubPanel]
PlayerReturnField.PlayerReturnField_SetMainPanelLastSubPanel = function(self, val)
  self._mainPanel = setdefault(self._mainPanel, {})
  self._mainPanel.restoreSubPanelSelection = val
end

return PlayerReturnField
