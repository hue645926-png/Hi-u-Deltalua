-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC
-- Debug sources: @TipsReload_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TipsReload_PC = {}

-- Original source @TipsReload_PC.lua, lines 18-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:Ctor]
TipsReload_PC.Ctor = function(self)
  self.currentCarriedAmmoCount = -1
  self.currentAmmoCount = -1
  self.curWarnLevel = 0
  self._wtKeyIconBoxText = self:Wnd("WBP_CommonKeyIconBoxText", HDKeyIconBoxText)
  self._wtKeyIconBox = self._wtKeyIconBoxText._wtKeyIcon
  self._wtTipsText = self._wtKeyIconBoxText._wtRightText
  if UGPGameplayDelegates ~= nil then
    self.fOnProcessReload = CreateCallBack(self.OnProcessReload, self)
    self.onTryReloadHandle = UGPGameplayDelegates.Get(GetGameInstance()).OnTryReloadDelegate:Add(self.fOnProcessReload)
  end
  self.localCharacter = UGameplayStatics.GetPlayerCharacter(GetGameInstance(), 0)
  if isvalid(self.localCharacter) then
    self.fOnCharacterReload = CreateCallBack(self.OnCharacterReload, self)
    self.onCharacterReloadHandle = self.localCharacter.OnCharacterReloadAmmo:Add(self.fOnCharacterReload)
  end
end

-- Original source @TipsReload_PC.lua, lines 74-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnOpen]
TipsReload_PC.OnOpen = function(self)
  self:GetWeaponSwitchViewModel()
  self.callbacks = {
    {
      nil,
      self.viewModel.OnDelegateGunHashChanged,
      self.RefreshReloadTips
    },
    {
      nil,
      self.viewModel.OnDelegateAmmoCountChanged,
      self.RefreshReloadTips
    },
    {
      nil,
      self.viewModel.OnDelegateActiveWeaponChanged,
      self.OnActiveWeaponChanged
    }
  }
  self:_InitCallbacks()
  loginfo("TipsReload_PC:OnOpen")
end

-- Original source @TipsReload_PC.lua, lines 89-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnShow]
TipsReload_PC.OnShow = function(self)
  self:RefreshReloadTips()
  loginfo("TipsReload_PC:OnShow")
end

-- Original source @TipsReload_PC.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnHide]
TipsReload_PC.OnHide = function(self)
  loginfo("TipsReload_PC:OnHide")
end

-- Original source @TipsReload_PC.lua, lines 99-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnClose]
TipsReload_PC.OnClose = function(self)
  loginfo("TipsReload_PC:OnClose", self._curUIState, "hasdestory:", hasdestroy(self), "_bInLayer:", self._bInLayer, "selfTable:", self, "self.callbacks:", self.callbacks)
  self:_RemoveCallbacks()
  if self.onTryReloadHandle and UGPGameplayDelegates ~= nil then
    local gameInstance = GetGameInstance()
    if gameInstance then
      UGPGameplayDelegates.Get(gameInstance).OnTryReloadDelegate:Remove(self.onTryReloadHandle)
    end
    self.onTryReloadHandle = nil
    self.fOnProcessReload = nil
  end
  if self.onCharacterReloadHandle and isvalid(self.localCharacter) then
    self.localCharacter.OnCharacterReloadAmmo:Remove(self.onCharacterReloadHandle)
  end
  self.onCharacterReloadHandle = nil
  self.fOnCharacterReload = nil
  self.localCharacter = nil
  self:_RemoveWeaponDelegates()
  if isvalid(self.viewModel) then
    self.viewModel:OnDestroy()
    RefUtil.RemoveRef(self.viewModel)
    self.viewModel = nil
    self.callbacks = nil
  end
end

-- Original source @TipsReload_PC.lua, lines 135-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnDestroy]
TipsReload_PC.OnDestroy = function(self)
  if self.onTryReloadHandle and UGPGameplayDelegates ~= nil then
    local gameInstance = GetGameInstance()
    if gameInstance then
      UGPGameplayDelegates.Get(gameInstance).OnTryReloadDelegate:Remove(self.onTryReloadHandle)
    end
    self.onTryReloadHandle = nil
    self.fOnProcessReload = nil
  end
  if self.onCharacterReloadHandle and isvalid(self.localCharacter) then
    self.localCharacter.OnCharacterReloadAmmo:Remove(self.onCharacterReloadHandle)
  end
  self.onCharacterReloadHandle = nil
  self.fOnCharacterReload = nil
  self.localCharacter = nil
  self:_RemoveWeaponDelegates()
  if isvalid(self.viewModel) then
    loginfo("TipsReload_PC:Destroy rm ref viewmodel")
    RefUtil.RemoveRef(self.viewModel)
    self.viewModel = nil
    self.callbacks = nil
  end
end

-- Original source @TipsReload_PC.lua, lines 162-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:GetWeaponSwitchViewModel]
TipsReload_PC.GetWeaponSwitchViewModel = function(self)
  if not isvalid(self.viewModel) then
    self.viewModel = UWeaponSwitchViewModel.CreateViewModel(self)
  end
  return self.viewModel
end

-- Original source @TipsReload_PC.lua, lines 169-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnCharacterReload]
TipsReload_PC.OnCharacterReload = function(self, bIsEnter)
  if bIsEnter then
    self:Collapsed()
  else
    self:RefreshReloadTips()
  end
end

-- Original source @TipsReload_PC.lua, lines 177-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnProcessReload]
TipsReload_PC.OnProcessReload = function(self, CanReload)
  if not self:CheckCurWeaponValidForReloadTips() then
    self:Collapsed()
    return
  end
  if CanReload == true then
    self:Collapsed()
  elseif self.currentCarriedAmmoCount == 0 then
    self.showText = HUDConfig.Loc.NoAmmo
    self._wtTipsText:SetText(string.format(self.showText))
    self._wtKeyIconBox:Collapsed()
    self:SelfHitTestInvisible()
    Timer.DelayCall(3.0, function()
      self:RefreshReloadTips()
    end, self)
  end
end

-- Original source @TipsReload_PC.lua, lines 200-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:RefreshReloadTips]
TipsReload_PC.RefreshReloadTips = function(self)
  if not self:GetWeaponSwitchViewModel() then
    logerror("[george] RefreshReloadTips(), viewModel not valid")
    return
  end
  local EUIState = LuaUIBaseView.EUIState
  if self._curUIState == EUIState.Hide or self._curUIState == EUIState.HideBegin then
    self:Collapsed()
    return
  end
  local stackUICount = Facade.UIManager:GetStackUICount()
  if 0 < stackUICount then
    if self:GetVisibility() ~= ESlateVisibility.Collapsed then
      self:Collapsed()
    end
    return
  end
  if not self:CheckCurWeaponValidForReloadTips() then
    if self:GetVisibility() ~= ESlateVisibility.Collapsed then
      self:Collapsed()
    end
    return
  end
  if self.viewModel.CurActiveWeapon == self.viewModel.FirstGun then
    self.currentAmmoCount = self.viewModel.AmmoCount
    self.currentCarriedAmmoCount = self.viewModel.CarriedAmmoCount
  elseif self.viewModel.CurActiveWeapon == self.viewModel.SecondGun then
    self.currentAmmoCount = self.viewModel.AmmoCountSub
    self.currentCarriedAmmoCount = self.viewModel.CarriedAmmoCountSub
  elseif self.viewModel.CurActiveWeaponType == ECurActiveWeaponType.AbilityItem then
    self.currentAmmoCount = self.viewModel.AmmoCountAbilityItem
    self.currentCarriedAmmoCount = self.viewModel.CarriedAmmoCountAbilityItem
  elseif isvalid(self.viewModel.CurActiveWeapon) then
    self.currentAmmoCount = self.viewModel.CurActiveWeapon:GetCurAmmoNum()
    self.currentCarriedAmmoCount = self.viewModel.CurActiveWeapon:GetCarrieAmmoNum()
  else
    logerror("[george] RefreshReloadTips(), Curweapon not valid")
    if self:GetVisibility() ~= ESlateVisibility.Collapsed then
      self:Collapsed()
    end
    self.currentAmmoCount = -1
    self.currentCarriedAmmoCount = -1
    return
  end
  local lastWarnLevel = self.curWarnLevel
  if self.currentAmmoCount > self.viewModel.ClipAmmoSize * self.LowWarningThresholdRatio then
    self.curWarnLevel = 0
    if self:GetVisibility() ~= ESlateVisibility.Collapsed then
      self:Collapsed()
    end
  else
    if self:GetVisibility() ~= ESlateVisibility.SelfHitTestInvisible then
      self:SelfHitTestInvisible()
    end
    if self.currentAmmoCount > self.viewModel.ClipAmmoSize * self.SuperLowWarningThresholdRatio then
      self.curWarnLevel = 1
      self.showText = HUDConfig.Loc.LowAmmo
    elseif 0 < self.currentAmmoCount then
      self.curWarnLevel = 2
      self.showText = HUDConfig.Loc.LowAmmo
    else
      self.curWarnLevel = 3
      self.showText = HUDConfig.Loc.NeedAmmo
    end
    if self.currentCarriedAmmoCount == 0 then
      if self._wtKeyIconBox:GetVisibility() ~= ESlateVisibility.Collapsed then
        self._wtKeyIconBox:Collapsed()
      end
    else
      if self._wtKeyIconBox:GetVisibility() ~= ESlateVisibility.SelfHitTestInvisible then
        self._wtKeyIconBox:SelfHitTestInvisible()
      end
      self.showText = HUDConfig.Loc.Reload
    end
    self._wtTipsText:SetText(self.showText)
    self:BP_SetType(self.curWarnLevel)
  end
  if lastWarnLevel ~= self.curWarnLevel then
    loginfo("[george] RefreshReloadTips(), Warn level switchs from " .. lastWarnLevel .. " to " .. self.curWarnLevel)
  end
end

-- Original source @TipsReload_PC.lua, lines 304-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:CheckCurWeaponValidForReloadTips]
TipsReload_PC.CheckCurWeaponValidForReloadTips = function(self)
  if not self:GetWeaponSwitchViewModel() then
    logerror("[george] CheckCurWeaponValidForReloadTips(), viewModel not valid")
    return
  end
  if self.viewModel.ClipAmmoSize == 0 then
    loginfo("[george] CheckCurWeaponValidForReloadTips(), ClipAmmoSize == 0")
    return false
  end
  if not self.viewModel.bCurWeaponEnableAmmoTip then
    local curWeaponId = 0
    if isvalid(self.viewModel.CurActiveWeapon) then
      curWeaponId = self.viewModel.CurActiveWeapon:GetWeaponId()
    end
    loginfo("[george] CheckCurWeaponValidForReloadTips(), bCurWeaponEnableAmmoTip == false, WeaponId", curWeaponId)
    return false
  end
  if self.viewModel.CurActiveWeaponType == ECurActiveWeaponType.EmptyHand or self.viewModel.CurActiveWeaponType == ECurActiveWeaponType.MeleeWeapon or self.viewModel.CurActiveWeaponType == ECurActiveWeaponType.ThrowableWeapon then
    loginfo("[george] CheckCurWeaponValidForReloadTips(), Hand, melee or throwable weapon")
    return false
  end
  if isvalid(self.viewModel.CurActiveWeapon) and self.viewModel.CurActiveWeapon:IsSceneWeapon() then
    loginfo("CheckCurWeaponValidForReloadTips(), SceneWeapon is invalid")
    return false
  end
  return true
end

-- Original source @TipsReload_PC.lua, lines 341-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnActiveWeaponChanged]
TipsReload_PC.OnActiveWeaponChanged = function(self)
  self:_RemoveWeaponDelegates()
  local curActiveWeapon = self.viewModel.CurActiveWeapon
  if isvalid(curActiveWeapon) then
    local ammoDataComponent = curActiveWeapon:GetWeaponDataComponentAmmo()
    if ammoDataComponent then
      self.boundAmmoComponent = ammoDataComponent
      self.onAmmoChangeHandle = ammoDataComponent.OnAmmoChangedDynamicDelegate:Add(CreateCPlusCallBack(self.OnAmmoCountChanged, self))
    end
    self.boundFireWeapon = curActiveWeapon
    self.onFireFailedHandle = curActiveWeapon.OnStartFireFailed:Add(CreateCPlusCallBack(self.OnFireFailed, self))
  end
  self:RefreshReloadTips()
end

-- Original source @TipsReload_PC.lua, lines 359-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:_RemoveWeaponDelegates]
TipsReload_PC.RemoveWeaponDelegates = function(self)
  if self.onAmmoChangeHandle and isvalid(self.boundAmmoComponent) then
    self.boundAmmoComponent.OnAmmoChangedDynamicDelegate:Remove(self.onAmmoChangeHandle)
  end
  self.onAmmoChangeHandle = nil
  self.boundAmmoComponent = nil
  if self.onFireFailedHandle and isvalid(self.boundFireWeapon) then
    self.boundFireWeapon.OnStartFireFailed:Remove(self.onFireFailedHandle)
  end
  self.onFireFailedHandle = nil
  self.boundFireWeapon = nil
end

-- Original source @TipsReload_PC.lua, lines 373-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnAmmoCountChanged]
TipsReload_PC.OnAmmoCountChanged = function(self)
  self:RefreshReloadTips()
end

-- Original source @TipsReload_PC.lua, lines 377-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:OnFireFailed]
TipsReload_PC.OnFireFailed = function(self, ret)
  if ret == 4 then
    self.showText = HUDConfig.Loc.NoTarget
    self._wtTipsText:SetText(self.showText)
    self._wtTipsText:SetDefaultColorAndOpacity(FSlateColor(FLinearColor("#FF0000FF")))
    self._wtKeyIconBox:Collapsed()
    self:SelfHitTestInvisible()
    Timer.DelayCall(1, function()
      self:RefreshReloadTips()
    end, self)
  end
end

-- Original source @TipsReload_PC.lua, lines 391-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:_InitCallbacks]
TipsReload_PC.InitCallbacks = function(self)
  for i = 1, #self.callbacks do
    local callback = self.callbacks[i]
    callback[1] = callback[2]:Add(CreateCallBack(callback[3], self))
  end
end

-- Original source @TipsReload_PC.lua, lines 398-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SOLTips.TipsReload_PC][string:_RemoveCallbacks]
TipsReload_PC.RemoveCallbacks = function(self)
  if self.callbacks == nil then
    return
  end
  for i = 1, #self.callbacks do
    local callback = self.callbacks[i]
    callback[2]:Remove(callback[1])
  end
end

return TipsReload_PC
