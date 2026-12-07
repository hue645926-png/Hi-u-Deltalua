-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD
-- Debug sources: @CommonPopTipsHUD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPopTipsHUD = {}

-- Original source @CommonPopTipsHUD.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:Ctor]
CommonPopTipsHUD.Ctor = function(self)
  self:Super().Ctor(self)
end

-- Original source @CommonPopTipsHUD.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:OnInitExtraData]
CommonPopTipsHUD.OnInitExtraData = function(self)
  self:Super().OnInitExtraData(self)
end

-- Original source @CommonPopTipsHUD.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:OnShow]
CommonPopTipsHUD.OnShow = function(self)
  self:Super().OnShow(self)
end

-- Original source @CommonPopTipsHUD.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:OnClose]
CommonPopTipsHUD.OnClose = function(self)
  self:Super().OnClose(self)
end

-- Original source @CommonPopTipsHUD.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:Destroy]
CommonPopTipsHUD.Destroy = function(self)
  if isvalid(self._gameHudOnGameHudStateChangedHandler) then
    UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Remove(self._gameHudOnGameHudStateChangedHandler)
  end
end

-- Original source @CommonPopTipsHUD.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:_SetRichTip]
CommonPopTipsHUD.SetRichTip = function(self, text, duration)
  self:Super()._SetRichTip(self, text, duration)
end

-- Original source @CommonPopTipsHUD.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:_SetNameSlotContent]
CommonPopTipsHUD.SetNameSlotContent = function(self, bShowGrid, length, width)
  self:Super()._SetNameSlotContent(self, bShowGrid, length, width)
end

-- Original source @CommonPopTipsHUD.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:_SetPositive]
CommonPopTipsHUD.SetPositive = function(self, bPositive)
  self:Super()._SetPositive(self, bPositive)
end

-- Original source @CommonPopTipsHUD.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:_ShowNameSlot]
CommonPopTipsHUD.ShowNameSlot = function(self)
  self:Super()._ShowNameSlot(self)
end

-- Original source @CommonPopTipsHUD.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:_ReleaseTimer]
CommonPopTipsHUD.ReleaseTimer = function(self)
  self:Super()._ReleaseTimer(self)
end

-- Original source @CommonPopTipsHUD.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:OnAnimFinished]
CommonPopTipsHUD.OnAnimFinished = function(self, anim)
  self:Super().OnAnimFinished(self, anim)
end

-- Original source @CommonPopTipsHUD.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:FadeOut]
CommonPopTipsHUD.FadeOut = function(self, speed)
  self:Super().FadeOut(self, speed)
end

-- Original source @CommonPopTipsHUD.lua, lines 84-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:FadeIn]
CommonPopTipsHUD.FadeIn = function(self, speed)
  self:Super().FadeIn(self, speed)
end

-- Original source @CommonPopTipsHUD.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTipsHUD][string:SetTipsParams]
CommonPopTipsHUD.SetTipsParams = function(self, tipsParams)
  self:Super().SetTipsParams(self, tipsParams)
end

return CommonPopTipsHUD
