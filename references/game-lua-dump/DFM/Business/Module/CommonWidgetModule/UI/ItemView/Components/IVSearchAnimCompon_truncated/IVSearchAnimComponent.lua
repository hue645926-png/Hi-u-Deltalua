-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSearchAnimCompon<truncated>
-- Debug sources: @IVSearchAnimComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVSearchAnimCompon_truncated = {}

-- Original source @IVSearchAnimComponent.lua, lines 19-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSearchAnimCompon<truncated>][string:Ctor]
IVSearchAnimCompon_truncated.Ctor = function(self)
  self._defaultVisibility = ESlateVisibility.Visible
  self._wtWaitingBg = self:Wnd("wtWaitingBg", UIImage)
  self._wtSearchingImg = self:Wnd("wtTriIcon1", UIImage)
  self._wtTeamInfoRoot = self:Wnd("wtTeamInfoRoot", UIWidgetBase)
  self._wtTeamInfoRoot:Collapsed()
  self._wtTeamIndex = self:Wnd("wtTeamIndex", UITextBlock)
  self._wtTeamIcon = self:Wnd("wtTeamIcon", UIImage)
end

-- Original source @IVSearchAnimComponent.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSearchAnimCompon<truncated>][string:OnHideBegin]
IVSearchAnimCompon_truncated.OnHideBegin = function(self)
end

-- Original source @IVSearchAnimComponent.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSearchAnimCompon<truncated>][string:SetWaitingStatus]
IVSearchAnimCompon_truncated.SetWaitingStatus = function(self)
  self._wtSearchingImg:Collapsed()
  self._wtTeamInfoRoot:Collapsed()
end

-- Original source @IVSearchAnimComponent.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSearchAnimCompon<truncated>][string:SetSearchingStatus]
IVSearchAnimCompon_truncated.SetSearchingStatus = function(self)
  self._wtSearchingImg:SelfHitTestInvisible()
  self._wtTeamInfoRoot:SelfHitTestInvisible()
end

-- Original source @IVSearchAnimComponent.lua, lines 53-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSearchAnimCompon<truncated>][string:PlaySerachAnim]
IVSearchAnimCompon_truncated.PlaySerachAnim = function(self, fullSearchTime)
  local innerTeamIndex = self._item:GetTeamSearchingIndex()
  if 0 <= innerTeamIndex then
    self._wtTeamInfoRoot:SelfHitTestInvisible()
    self._wtTeamIndex:SetText(tostring(innerTeamIndex + 1))
    local teamColor = UDFMGameplayBlueprintHelper.GetCharacterIconColor(self, innerTeamIndex, true)
    self._wtTeamIcon:SetColorAndOpacity(teamColor)
  else
    self._wtTeamInfoRoot:Collapsed()
  end
  self:PlayWidgetAnim(self.Ani_looting_loop, 0)
end

-- Original source @IVSearchAnimComponent.lua, lines 68-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSearchAnimCompon<truncated>][string:FinishSearchAnim]
IVSearchAnimCompon_truncated.FinishSearchAnim = function(self)
  self._wtTeamInfoRoot:Collapsed()
  self:StopWidgetAnim(self.Ani_looting_loop)
end

-- Original source @IVSearchAnimComponent.lua, lines 74-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSearchAnimCompon<truncated>][string:_GetInnerIndexByPlayerUin]
IVSearchAnimCompon_truncated.GetInnerIndexByPlayerUin = function(self, playerUin)
  local interactor = Server.LootingServer:GetCurrentInteractingBox()
  if not interactor then
    return -1
  end
  local playerState = InGameController:Get():GetPlayerState()
  if playerState == nil then
    return -1
  end
  if playerState.Uin == playerUin then
    return -1
  end
  local memberInfoList = playerState.MemberInfoList
  for _, memberInfo in ipairs(memberInfoList) do
    if memberInfo.PlayerUin == playerUin then
      return memberInfo.InnerTeamIndex
    end
  end
  return -1
end

return IVSearchAnimCompon_truncated
