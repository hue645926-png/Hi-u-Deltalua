-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem
-- Debug sources: @ModeLobbyViewV1HotScroll_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeHallSmallItem = {}

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 401-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:_GetHoverAnim]
ModeHallSmallItem.GetHoverAnim = function(self)
  return IsHD() and self.WBP_ModeHall_SmallItem_hover or self.WBP_ModeHall_SmallItem_hover_Mobile
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 405-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:_GetHoverOutAnim]
ModeHallSmallItem.GetHoverOutAnim = function(self)
  return IsHD() and self.WBP_ModeHall_SmallItem_hover_out or self.WBP_ModeHall_SmallItem_hover_out_Mobile
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 409-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:_StopAllHoverAnims]
ModeHallSmallItem.StopAllHoverAnims = function(self)
  if not self.StopAnimation then
    return
  end
  local hover = self:_GetHoverAnim()
  local hoverOut = self:_GetHoverOutAnim()
  if hover then
    self:StopAnimation(hover)
  end
  if hoverOut then
    self:StopAnimation(hoverOut)
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 423-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:_SkipToUnselectedEnd]
ModeHallSmallItem.SkipToUnselectedEnd = function(self)
  local hoverOut = self:_GetHoverOutAnim()
  if hoverOut and self.SkipAnimation then
    self:SkipAnimation(hoverOut, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 430-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:_CollapseDetailAndMedia]
ModeHallSmallItem.CollapseDetailAndMedia = function(self)
  if isvalid(self._mediaImage) then
    self._mediaImage:Stop()
  end
  self._wtImage:SelfHitTestInvisible()
  self._wtMediaPanel:Collapsed()
  self._wtDetailPanel:Collapsed()
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 439-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:_InitVisualState]
ModeHallSmallItem.InitVisualState = function(self)
  self._selected = false
  self:_CollapseDetailAndMedia()
  self:_StopAllHoverAnims()
  self:_SkipToUnselectedEnd()
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 446-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:ResetSelectedState]
ModeHallSmallItem.ResetSelectedState = function(self)
  self:_InitVisualState()
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 454-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:OnHide]
ModeHallSmallItem.OnHide = function(self)
  self:ResetSelectedState()
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 459-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:SetData]
ModeHallSmallItem.SetData = function(self, data)
  self:ResetSelectedState()
  trunkSetData(self, data)
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 464-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:Selected]
ModeHallSmallItem.Selected = function(self)
  if self._selected then
    return
  end
  self._selected = true
  self:PlayHoveredAnim()
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 472-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:Unselect]
ModeHallSmallItem.Unselect = function(self)
  if not self._selected then
    return
  end
  self._selected = false
  self:PlayUnhoveredAnim()
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 480-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:PlayHoveredAnim]
ModeHallSmallItem.PlayHoveredAnim = function(self, bRestore)
  bRestore = setdefault(bRestore, false)
  if self._media ~= "" and isvalid(self._mediaImage) and Module.CommonWidget:IsMediaFileValid(self._media) then
    self._wtMediaPanel:SelfHitTestInvisible()
    self._wtImage:Collapsed()
    self._mediaImage:Play(self._media)
  else
    self._wtMediaPanel:Collapsed()
    self._wtImage:SelfHitTestInvisible()
  end
  self._wtDetailPanel:SelfHitTestInvisible()
  local hoverOut = self:_GetHoverOutAnim()
  local hover = self:_GetHoverAnim()
  if hoverOut and self:IsAnimationPlaying(hoverOut) then
    self:StopAnimation(hoverOut)
  end
  if hover then
    self:PlayAnimation(hover, 0, 1, EUMGSequencePlayMode.Forward, 1, bRestore)
  end
end

-- Original source @ModeLobbyViewV1HotScroll_OS.lua, lines 501-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeHallSmallItem][string:PlayUnhoveredAnim]
ModeHallSmallItem.PlayUnhoveredAnim = function(self, bRestore)
  bRestore = setdefault(bRestore, false)
  self:_CollapseDetailAndMedia()
  local hover = self:_GetHoverAnim()
  local hoverOut = self:_GetHoverOutAnim()
  if hover and self:IsAnimationPlaying(hover) then
    self:StopAnimation(hover)
  end
  if hoverOut then
    self:PlayAnimation(hoverOut, 0, 1, EUMGSequencePlayMode.Forward, 1, bRestore)
  end
end

return ModeHallSmallItem
