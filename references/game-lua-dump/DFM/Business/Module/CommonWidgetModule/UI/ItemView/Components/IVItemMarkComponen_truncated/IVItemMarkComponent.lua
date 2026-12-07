-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVItemMarkComponen<truncated>
-- Debug sources: @IVItemMarkComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVItemMarkComponen_truncated = {}

-- Original source @IVItemMarkComponent.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVItemMarkComponen<truncated>][string:Ctor]
IVItemMarkComponen_truncated.Ctor = function(self)
  self._wtIcon = self:Wnd("wtIcon", UIImage)
end

-- Original source @IVItemMarkComponent.lua, lines 24-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVItemMarkComponen<truncated>][string:RefreshComponent]
IVItemMarkComponen_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  local result, markInfo = LootingMarkItemLogic.CheckItemMarked(self._item.gid)
  if not result then
    return
  end
  local playerState = markInfo.OwnerCharacter and markInfo.OwnerCharacter.PlayerState
  local index = playerState and playerState.InnerTeamIndex or 0
  local teamColor = UDFMGameplayBlueprintHelper.GetCharacterIconColor(self, index, true)
  self._wtIcon:SetColorAndOpacity(teamColor)
end

-- Original source @IVItemMarkComponent.lua, lines 40-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVItemMarkComponen<truncated>][string:EnableComponent]
IVItemMarkComponen_truncated.EnableComponent = function(self, bEnable)
  IVComponentBase.EnableComponent(self, bEnable)
  if bEnable then
    self:PlayLoopAnim()
  else
    self:StopAllAnimations()
  end
end

-- Original source @IVItemMarkComponent.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVItemMarkComponen<truncated>][string:PlayLoopAnim]
IVItemMarkComponen_truncated.PlayLoopAnim = function(self)
  self:PlayWidgetAnim(self.WBP_Itemview_Mark_loop, 0)
end

return IVItemMarkComponen_truncated
