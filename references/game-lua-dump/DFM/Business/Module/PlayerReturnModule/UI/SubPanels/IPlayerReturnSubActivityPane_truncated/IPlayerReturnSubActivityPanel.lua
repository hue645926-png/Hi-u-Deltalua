-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.SubPanels.IPlayerReturnSubActivityPane<truncated>
-- Debug sources: @IPlayerReturnSubActivityPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IPlayerReturnSubActivityPane_truncated = {}

-- Original source @IPlayerReturnSubActivityPanel.lua, lines 10-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.SubPanels.IPlayerReturnSubActivityPane<truncated>][string:Ctor]
IPlayerReturnSubActivityPane_truncated.Ctor = function(self)
  self._parent = nil
  self._bActive = false
  self._wtTitle = self:Wnd("DFTextBlock_47", UITextBlock)
  self._wtPrevSectionButton = self:Wnd("DFButton_Left", UIButton)
  self._wtNextSectionButton = self:Wnd("DFButton_Right", UIButton)
  self._wtPrevSectionKeyIcon = self:Wnd("KeyIcon_Left")
  self._wtNextSectionKeyIcon = self:Wnd("KeyIcon_Right")
  if self._wtPrevSectionButton and self._wtNextSectionButton then
    self._wtPrevSectionButton:Event("OnClicked", CreateCallBack(function()
      self:GetParent():_PrevOrNextSection(-1)
    end, self))
    self._wtNextSectionButton:Event("OnClicked", CreateCallBack(function()
      self:GetParent():_PrevOrNextSection(1)
    end, self))
  end
end

-- Original source @IPlayerReturnSubActivityPanel.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.SubPanels.IPlayerReturnSubActivityPane<truncated>][string:SetParent]
IPlayerReturnSubActivityPane_truncated.SetParent = function(self, parent)
  self._parent = makeweak(parent)
end

-- Original source @IPlayerReturnSubActivityPanel.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.SubPanels.IPlayerReturnSubActivityPane<truncated>][string:GetParent]
IPlayerReturnSubActivityPane_truncated.GetParent = function(self)
  return getfromweak(self._parent)
end

-- Original source @IPlayerReturnSubActivityPanel.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.SubPanels.IPlayerReturnSubActivityPane<truncated>][string:OnPlayerReturnEnter]
IPlayerReturnSubActivityPane_truncated.OnPlayerReturnEnter = function(self, from)
  self._bActive = true
end

-- Original source @IPlayerReturnSubActivityPanel.lua, lines 44-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.SubPanels.IPlayerReturnSubActivityPane<truncated>][string:OnPlayerReturnLeave]
IPlayerReturnSubActivityPane_truncated.OnPlayerReturnLeave = function(self, to)
  self._bActive = false
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @IPlayerReturnSubActivityPanel.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.SubPanels.IPlayerReturnSubActivityPane<truncated>][string:IsUIActive]
IPlayerReturnSubActivityPane_truncated.IsUIActive = function(self)
  return self._bActive
end

-- Original source @IPlayerReturnSubActivityPanel.lua, lines 71-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.SubPanels.IPlayerReturnSubActivityPane<truncated>][string:_GetBreakChildRecursiveLife]
IPlayerReturnSubActivityPane_truncated.GetBreakChildRecursiveLife = function(self, uiState)
  if uiState == EUIState.ShowBegin or uiState == EUIState.Show then
    return not self._bActive
  end
  return LuaUIBaseView._GetBreakChildRecursiveLife(self, uiState)
end

return IPlayerReturnSubActivityPane_truncated
