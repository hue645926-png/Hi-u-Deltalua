-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewReloadSubView
-- Debug sources: @ItemViewReloadSubView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemViewReloadSubView = {}

-- Original source @ItemViewReloadSubView.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewReloadSubView][string:Ctor]
ItemViewReloadSubView.Ctor = function(self)
  self._wtReloadText = self:Wnd("wtReloadText", UITextBlock)
  self._wtReloadProgressBar = self:Wnd("wtReloadProgressBar", UIWidgetBase)
  self._reloadMaterial = self._wtReloadProgressBar:GetDynamicMaterial()
end

-- Original source @ItemViewReloadSubView.lua, lines 24-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewReloadSubView][string:StartReloadAnim]
ItemViewReloadSubView.StartReloadAnim = function(self, weaponGid)
  local weaponWrapper = WeaponHelperTool.GetWeaponWrapper(weaponGid)
  local reloadTime = weaponWrapper:GetChangeClipTime()
  self:PlayReloadAnim(reloadTime, reloadTime)
end

-- Original source @ItemViewReloadSubView.lua, lines 31-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewReloadSubView][string:PlayReloadAnim]
ItemViewReloadSubView.PlayReloadAnim = function(self, reloadTime, startTime)
  self._reloadTime = reloadTime
  self._reloadCountDown = startTime
  self._reloadFinishTime = Facade.ClockManager:GetLocalTimestamp() + self._reloadCountDown
  self:SelfHitTestInvisible()
  local interval = 0.03
  self:ClearTimerHandle()
  self._reloadTimer = Timer:NewIns(interval, 0)
  self._reloadTimer:AddListener(self._UpdateReload, self)
  self._reloadTimer:Start(false)
end

-- Original source @ItemViewReloadSubView.lua, lines 46-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewReloadSubView][string:PlayReloadAnimNew]
ItemViewReloadSubView.PlayReloadAnimNew = function(self, lenght, endTime)
  self._reloadTime = lenght
  local serverTimestamp = UGameplayBlueprintHelper.GetServerTimeSeconds(GetGameInstance())
  self._reloadCountDown = endTime - (lenght + serverTimestamp)
  self._reloadFinishTime = endTime
  self:SelfHitTestInvisible()
  local interval = 0.03
  self:ClearTimerHandle()
  self._reloadTimer = Timer:NewIns(interval, 0)
  self._reloadTimer:AddListener(self._UpdateReloadTimeNew, self)
  self._reloadTimer:Start(false)
end

-- Original source @ItemViewReloadSubView.lua, lines 62-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewReloadSubView][string:_UpdateReloadTimeNew]
ItemViewReloadSubView.UpdateReloadTimeNew = function(self)
  local serverTimestamp = UGameplayBlueprintHelper.GetServerTimeSeconds(GetGameInstance())
  local remainSceonds = self._reloadFinishTime - serverTimestamp
  local percent = remainSceonds / self._reloadTime + 1.0E-6
  self._reloadMaterial:SetScalarParameterValue("process", 1 - percent)
  self._wtReloadText:SetText(string.format("%0.1fs", remainSceonds))
  if remainSceonds < 0 then
    self:Collapsed()
    self:ClearTimerHandle()
  end
end

-- Original source @ItemViewReloadSubView.lua, lines 77-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewReloadSubView][string:_UpdateReload]
ItemViewReloadSubView.UpdateReload = function(self)
  local percent = 1 - self._reloadCountDown / self._reloadTime + 1.0E-6
  self._reloadMaterial:SetScalarParameterValue("process", percent)
  self._wtReloadText:SetText(string.format("%0.1fs", self._reloadCountDown))
  self._reloadCountDown = self._reloadCountDown - 0.03
  if self._reloadCountDown < 0 then
    self._reloadCountDown = 0
    self:Collapsed()
    self:ClearTimerHandle()
  end
end

-- Original source @ItemViewReloadSubView.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewReloadSubView][string:ClearTimerHandle]
ItemViewReloadSubView.ClearTimerHandle = function(self)
  if self._reloadTimer then
    self._reloadTimer:Release()
    self._reloadTimer = nil
  end
end

return ItemViewReloadSubView
