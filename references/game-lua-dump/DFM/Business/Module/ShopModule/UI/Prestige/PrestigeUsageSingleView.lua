-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView
-- Debug sources: @PrestigeUsageSingleView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrestigeUsageSingleView = {}

-- Original source @PrestigeUsageSingleView.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:Ctor]
PrestigeUsageSingleView.Ctor = function(self)
  self._wtJumpBtn = self:Wnd("wtWBP_DFCommonButtonV2S2", DFCommonButtonOnly)
  self._wtJumpBtn:Event("OnClicked", self._OnBtnJumpClick, self)
  self._wtTbDes = self:Wnd("wtTextBlock_Des", UITextBlock)
end

-- Original source @PrestigeUsageSingleView.lua, lines 17-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:FreshUsageView]
PrestigeUsageSingleView.FreshUsageView = function(self, usageInfo, instanceID)
  self._wtTbDes:SetText(usageInfo.desStr)
  local show = setdefault(usageInfo.jumpState, true)
  self:SetJumpBtnState(show)
  self._fOnJumpCallbackIns = usageInfo.fBtnCallback
  self.instanceID = instanceID
  if usageInfo.type == "SafeHouse" then
    Module.ModuleUnlock:SetButtonModuleUnlock(self._wtJumpBtn, {
      moduleID = SwitchModuleID.ModuleSafehouse,
      fOnClickCallback = self._OnBtnJumpClick,
      caller = self,
      bGrey = true,
      bShowUnlockTips = true
    })
  end
end

-- Original source @PrestigeUsageSingleView.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:OnOpen]
PrestigeUsageSingleView.OnOpen = function(self)
end

-- Original source @PrestigeUsageSingleView.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:_OnBtnJumpClick]
PrestigeUsageSingleView.OnBtnJumpClick = function(self)
  if self._fOnJumpCallbackIns then
    self._fOnJumpCallbackIns()
  end
end

-- Original source @PrestigeUsageSingleView.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:SetJumpBtnState]
PrestigeUsageSingleView.SetJumpBtnState = function(self, show)
  if show then
    self._wtJumpBtn:Visible()
  else
    self._wtJumpBtn:Collapsed()
  end
end

-- Original source @PrestigeUsageSingleView.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:OnClose]
PrestigeUsageSingleView.OnClose = function(self)
  if self._fOnJumpCallbackIns then
    self._fOnJumpCallbackIns = nil
  end
end

-- Original source @PrestigeUsageSingleView.lua, lines 53-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:_InitShortcuts]
PrestigeUsageSingleView.InitShortcuts = function(self)
  if IsHD() then
    self._PrestigeTrainJump = self:AddInputActionBinding("PrestigeTrain_Jump", EInputEvent.IE_Pressed, self._OnBtnJumpClick, self, EDisplayInputActionPriority.UI_Pop)
    self._wtJumpBtn:SetDisplayInputAction("PrestigeTrain_Jump", true, nil, true)
  end
end

-- Original source @PrestigeUsageSingleView.lua, lines 61-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:_RemoveShortcuts]
PrestigeUsageSingleView.RemoveShortcuts = function(self)
  if IsHD() and self._PrestigeTrainJump then
    self:RemoveInputActionBinding(self._PrestigeTrainJump)
    self._PrestigeTrainJump = nil
  end
end

-- Original source @PrestigeUsageSingleView.lua, lines 70-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:OnShow]
PrestigeUsageSingleView.OnShow = function(self)
  if IsHD() then
    self:_InitShortcuts()
  end
end

-- Original source @PrestigeUsageSingleView.lua, lines 76-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsageSingleView][string:OnHide]
PrestigeUsageSingleView.OnHide = function(self)
  if IsHD() then
    self:_RemoveShortcuts()
  end
end

return PrestigeUsageSingleView
