-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>
-- Debug sources: @SystemSettingHDHeroDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDHeroD_truncated = {}

-- Original source @SystemSettingHDHeroDesc.lua, lines 13-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>][string:Ctor]
SystemSettingHDHeroD_truncated.Ctor = function(self)
  self._wtNickName = self:Wnd("wtNickName", UITextBlock)
  self._wtArmedForceIcon = self:Wnd("wtArmedForceIcon", UIImage)
  self._wtNameOrDes = self:Wnd("wtNameOrDes", UITextBlock)
  self._wtHeadIcon = self:Wnd("wtHeadIcon", UIImage)
  self._wChangeHeroBtn = self:Wnd("wChangeHeroBtn", UIButton)
  self._wHasConfigTips = self:Wnd("DFCanvasPanel_HasConfig", UIWidgetBase)
  self._wChangeHeroBtn:Event("OnClicked", self._OnClickChangeHeroBtn, self)
  self._HeroListWidgetHandle = nil
  self._lastHeroId = nil
end

-- Original source @SystemSettingHDHeroDesc.lua, lines 29-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>][string:Init]
SystemSettingHDHeroD_truncated.Init = function(self, reset)
  self._lastHeroId = nil
  self:_OnChangeHero(Module.SystemSetting.Field:GetCurrentHero())
  if reset then
    self.ParentWidget:SetRenderOpacity(0.1)
  else
    self.ParentWidget:SetRenderOpacity(1.0)
  end
end

-- Original source @SystemSettingHDHeroDesc.lua, lines 43-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>][string:OnShow]
SystemSettingHDHeroD_truncated.OnShow = function(self)
  self:Init()
  Module.SystemSetting.Field:SetHeroDesc(self)
  if not self.DFHDKeySettingMgr then
    local UDFHDKeySettingManager = import("DFHDKeySettingManager")
    self.DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  end
  self.DFHDKeySettingMgr.NotifyKeyMappingsFullUpdated:Add(self.OnNotifyKeyMappingsFullUpdated, self)
end

-- Original source @SystemSettingHDHeroDesc.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>][string:OnOpen]
SystemSettingHDHeroD_truncated.OnOpen = function(self)
  if self.DFHDKeySettingMgr then
    self.DFHDKeySettingMgr.NotifyKeyMappingsFullUpdated:Remove(self.OnNotifyKeyMappingsFullUpdated, self)
  end
end

-- Original source @SystemSettingHDHeroDesc.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>][string:OnNotifyKeyMappingsFullUpdated]
SystemSettingHDHeroD_truncated.OnNotifyKeyMappingsFullUpdated = function(self)
  self:Init()
end

-- Original source @SystemSettingHDHeroDesc.lua, lines 64-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>][string:_OnClickChangeHeroBtn]
SystemSettingHDHeroD_truncated.OnClickChangeHeroBtn = function(self)
  local function onSelectedHero(Id)
    Id = setdefault(Id, self._lastHeroId)
    
    self:_OnChangeHero(Id)
  end

  self.ParentWidget:SetRenderOpacity(0.1)
  self._HeroListWidgetHandle = Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDHeroListTopPanel, nil, nil, self, onSelectedHero)
end

-- Original source @SystemSettingHDHeroDesc.lua, lines 74-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>][string:_UpdateHasConfigTips]
SystemSettingHDHeroD_truncated.UpdateHasConfigTips = function(self)
  if SystemSettingLogic.HDIsHeroHasSetting(self._lastHeroId) then
    self._wHasConfigTips:SelfHitTestInvisible()
  else
    self._wHasConfigTips:Collapsed()
  end
end

-- Original source @SystemSettingHDHeroDesc.lua, lines 83-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHeroD<truncated>][string:_OnChangeHero]
SystemSettingHDHeroD_truncated.OnChangeHero = function(self, heroId)
  if heroId == nil then
    heroId = SystemSettingLogic.HDGetCurHeroID()
    if not SystemSettingLogic.HDIsHeroHasSetting(heroId) then
      heroId = nil
    end
  end
  heroId = setdefault(heroId, "0")
  heroId = tostring(heroId)
  self.ParentWidget:SetRenderOpacity(1.0)
  if self._lastHeroId == heroId then
    return
  end
  self._lastHeroId = heroId
  Module.SystemSetting.Field:SetCurrentHero(heroId)
  SystemSettingLogic.HDRefreshCurSettingPanel(heroId)
  self:_UpdateHasConfigTips()
  if heroId == "0" then
    self:BP_SetDefault()
    self._wtNickName:SetText(Module.SystemSetting.Config.Loc.HDSetting.HeroSpecificInput.GlobalNickName)
    self._wtNameOrDes:SetText(Module.SystemSetting.Config.Loc.HDSetting.HeroSpecificInput.GlobalTitle)
  else
    local heroInfo = HeroDataTable[heroId]
    if heroInfo then
      self._wtNickName:SetText(heroInfo.Name)
      self._wtNameOrDes:SetText(heroInfo.Title)
      self._wtHeadIcon:AsyncSetImagePath(heroInfo.Icon)
      local armedForceInfo = ArmedForceDataTable[tostring(heroInfo.armedForceId)]
      self._wtArmedForceIcon:AsyncSetImagePath(armedForceInfo.Icon)
      self._wtArmedForceIcon:SetColorAndOpacity(armedForceInfo.RedeployHeroViewColor)
      local textColor = Facade.ColorManager:GetSlateColorByRowName(armedForceInfo.RedeployHeroViewColorType)
    else
      logerror("SystemSettingHDHeroDesc:_OnChangeHero, heroId", heroId)
    end
  end
end

return SystemSettingHDHeroD_truncated
