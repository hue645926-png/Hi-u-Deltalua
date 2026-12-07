-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips
-- Debug sources: @CommonStrongPopTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonStrongPopTips = {}

-- Original source @CommonStrongPopTips.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips][string:Ctor]
CommonStrongPopTips.Ctor = function(self)
  self._weakCallerUIIns = nil
  self._wtContent = self:Wnd("wtContent", UITextBlock)
end

-- Original source @CommonStrongPopTips.lua, lines 20-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips][string:OnClose]
CommonStrongPopTips.OnClose = function(self)
  Module.CommonTips.Field:SetStrongTipText(nil)
  local caller = getfromweak(self._weakCallerUIIns)
  caller:RemoveHideCallBack(self._OnCallerHideCallBack, self)
end

-- Original source @CommonStrongPopTips.lua, lines 26-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips][string:OnInitExtraData]
CommonStrongPopTips.OnInitExtraData = function(self, text, weakCallerUIIns, bCloseByCaller)
  self:SetContentText(text)
  if weakCallerUIIns and bCloseByCaller then
    self._weakCallerUIIns = weakCallerUIIns
    local caller = getfromweak(weakCallerUIIns)
    caller:AddHideCallBack(self._OnCallerHideCallBack, self)
  end
end

-- Original source @CommonStrongPopTips.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips][string:OnShowBegin]
CommonStrongPopTips.OnShowBegin = function(self)
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Message_Popup)
  end
end

-- Original source @CommonStrongPopTips.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips][string:OnHide]
CommonStrongPopTips.OnHide = function(self)
end

-- Original source @CommonStrongPopTips.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips][string:OnAnimFinished]
CommonStrongPopTips.OnAnimFinished = function(self, anim)
  if anim == self.WBP_CommonStrongPopTips_in then
    self:PlayAnimation(self.WBP_CommonStrongPopTips_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @CommonStrongPopTips.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips][string:_OnCallerHideCallBack]
CommonStrongPopTips.OnCallerHideCallBack = function(self)
  Module.CommonTips:CloseStrongTip()
end

-- Original source @CommonStrongPopTips.lua, lines 64-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonStrongPopTips][string:SetContentText]
CommonStrongPopTips.SetContentText = function(self, text)
  if text then
    self._wtContent:SetText(text)
  end
end

return CommonStrongPopTips
