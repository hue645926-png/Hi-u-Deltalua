-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel
-- Debug sources: @SystemSettingResetPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingResetPanel = {}

-- Original source @SystemSettingResetPanel.lua, lines 28-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:Ctor]
SystemSettingResetPanel.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt,
      fClickCallback = self._OnResetBtnClick,
      caller = self,
      bNeedClose = true
    }
  })
  self._wtBtnResetAll = self:Wnd("WBP_AllOption", UIWidgetBase)
  self._wtBtnResetAll:Event("OnCheckStateChanged", self._OnResetAll, self)
  self._wtBtnResetBase = self:Wnd("WBP_BaseOption", UIWidgetBase)
  self._wtBtnResetBase:Event("OnCheckStateChanged", self._OnResetBase, self)
  self._wtBtnResetControl = self:Wnd("WBP_ControlOption", UIWidgetBase)
  self._wtBtnResetControl:Event("OnCheckStateChanged", self._OnResetControl, self)
  self._wtBtnResetHeroPreference = self:Wnd("WBP_HeroPreferenceOption", UIWidgetBase)
  self._wtBtnResetHeroPreference:Event("OnCheckStateChanged", self._OnResetHeroPreference, self)
  self._wtBtnResetDisplay = self:Wnd("WBP_DisplayOption", UIWidgetBase)
  self._wtBtnResetDisplay:Event("OnCheckStateChanged", self._OnResetDisplay, self)
  self._wtBtnResetSensitivity = self:Wnd("WBP_SensitivityOption", UIWidgetBase)
  self._wtBtnResetSensitivity:Event("OnCheckStateChanged", self._OnResetSensitivity, self)
  self._wtBtnResetSol = self:Wnd("WBP_SpecialOperationsOption", UIWidgetBase)
  self._wtBtnResetSol:Event("OnCheckStateChanged", self._OnResetSol, self)
  self._wtBtnResetCommunication = self:Wnd("WBP_CommunicationOption", UIWidgetBase)
  self._wtBtnResetCommunication:Event("OnCheckStateChanged", self._OnResetCommunication, self)
  self._wtBtnResetVehicle = self:Wnd("WBP_VehicleOption", UIWidgetBase)
  self._wtBtnResetVehicle:Event("OnCheckStateChanged", self._OnResetVeHicle, self)
  self._resetList = {
    [ESettingType.Base] = {
      false,
      "Base",
      SystemConfig.Loc.BaseSettingTxt
    },
    [ESettingType.Control] = {
      false,
      "Control",
      SystemConfig.Loc.ControlSettingTxt
    },
    [ESettingType.HeroPreference] = {
      false,
      "HeroPreference",
      SystemConfig.Loc.HeroPreferenceTxt
    },
    [ESettingType.Sensitivity] = {
      false,
      "Sensitivity",
      SystemConfig.Loc.SensititySettingTxt
    },
    [ESettingType.Sol] = {
      false,
      "Sol",
      SystemConfig.Loc.SystemSettingTxt
    },
    [ESettingType.Comminicate] = {
      false,
      "Comminicate",
      SystemConfig.Loc.ComminicateSettingTxt
    },
    [ESettingType.Display] = {
      false,
      "Display",
      SystemConfig.Loc.DisplaySettingTxt
    },
    [ESettingType.VeHicle] = {
      false,
      "VeHicle",
      SystemConfig.Loc.VeHicleSettingTxt
    }
  }
  self._checkTable = {
    self._wtBtnResetBase,
    self._wtBtnResetControl,
    self._wtBtnResetHeroPreference,
    self._wtBtnResetDisplay,
    self._wtBtnResetSensitivity,
    self._wtBtnResetSol,
    self._wtBtnResetCommunication,
    self._wtBtnResetVehicle
  }
  for _, widget in ipairs(self._checkTable) do
    widget:SetIsChecked(false, false)
  end
  self._wtBtnResetAll:SetIsChecked(false, false)
end

-- Original source @SystemSettingResetPanel.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:OnShow]
SystemSettingResetPanel.OnShow = function(self)
  Module.SystemSetting.Config.Event.evtCloseTips:Invoke()
end

-- Original source @SystemSettingResetPanel.lua, lines 120-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetBase]
SystemSettingResetPanel.OnResetBase = function(self, bIsChecked)
  self._resetList[ESettingType.Base][1] = bIsChecked
  self:_IsResetAll()
end

-- Original source @SystemSettingResetPanel.lua, lines 125-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetControl]
SystemSettingResetPanel.OnResetControl = function(self, bIsChecked)
  self._resetList[ESettingType.Control][1] = bIsChecked
  self:_IsResetAll()
end

-- Original source @SystemSettingResetPanel.lua, lines 130-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetHeroPreference]
SystemSettingResetPanel.OnResetHeroPreference = function(self, bIsChecked)
  self._resetList[ESettingType.HeroPreference][1] = bIsChecked
  self:_IsResetAll()
end

-- Original source @SystemSettingResetPanel.lua, lines 135-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetDisplay]
SystemSettingResetPanel.OnResetDisplay = function(self, bIsChecked)
  self._resetList[ESettingType.Display][1] = bIsChecked
  self:_IsResetAll()
end

-- Original source @SystemSettingResetPanel.lua, lines 140-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetSensitivity]
SystemSettingResetPanel.OnResetSensitivity = function(self, bIsChecked)
  self._resetList[ESettingType.Sensitivity][1] = bIsChecked
  self:_IsResetAll()
end

-- Original source @SystemSettingResetPanel.lua, lines 145-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetSol]
SystemSettingResetPanel.OnResetSol = function(self, bIsChecked)
  self._resetList[ESettingType.Sol][1] = bIsChecked
  self:_IsResetAll()
end

-- Original source @SystemSettingResetPanel.lua, lines 150-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetCommunication]
SystemSettingResetPanel.OnResetCommunication = function(self, bIsChecked)
  self._resetList[ESettingType.Comminicate][1] = bIsChecked
  self:_IsResetAll()
end

-- Original source @SystemSettingResetPanel.lua, lines 155-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetVeHicle]
SystemSettingResetPanel.OnResetVeHicle = function(self, bIsChecked)
  self._resetList[ESettingType.VeHicle][1] = bIsChecked
  self:_IsResetAll()
end

-- Original source @SystemSettingResetPanel.lua, lines 160-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetAll]
SystemSettingResetPanel.OnResetAll = function(self, bIsChecked)
  for _, widget in ipairs(self._checkTable) do
    widget:SetIsChecked(bIsChecked, false)
  end
  for _, v in pairs(self._resetList) do
    v[1] = bIsChecked
  end
end

-- Original source @SystemSettingResetPanel.lua, lines 169-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_IsResetAll]
SystemSettingResetPanel.IsResetAll = function(self)
  for _, check in ipairs(self._checkTable) do
    if not check:GetIsChecked() then
      self._wtBtnResetAll:SetIsChecked(false, false)
      return
    end
  end
  self._wtBtnResetAll:SetIsChecked(true, false)
end

-- Original source @SystemSettingResetPanel.lua, lines 181-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetBtnClick]
SystemSettingResetPanel.OnResetBtnClick = function(self)
  local haveAnySelected = false
  for _, v in pairs(self._resetList) do
    if v[1] then
      haveAnySelected = true
    end
  end
  if not haveAnySelected then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.NeedSelectResetPanel)
    return
  end
  local content = ""
  for _, v in pairs(self._resetList) do
    if v[1] then
      if content == "" then
        content = v[3]
      else
        content = content .. Module.SystemSetting.Config.Loc.ResetDun .. v[3]
      end
    end
  end

  local function ResetConfirm()
    local resetList = {}
    for _, v in pairs(self._resetList) do
      if v[1] then
        table.insert(resetList, v[2])
      end
    end
    if DFMSystemSettingHelper then
      if table.contains(resetList, "Display") then
        DisplaySettingLogic.ResetSafeZoneValue()
        DisplaySettingLogic.ResetHitEffectColor()
        table.insert(resetList, "Volume")
      end
      if table.contains(resetList, "Base") then
        BaseSettingLogic.ResetMarkRouletteItem()
      end
      DFMSystemSettingHelper:SettingPanelReset(resetList)
      if table.contains(resetList, "Control") then
        local mode = Server.ArmedForceServer:GetCurArmedForceMode()
        if mode == EArmedForceMode.MP then
          Server.SystemSettingServer:SendCurrentUsingLayout("BaseLayout", "BattleLayout", false, "ResetConfirm")
        else
          Server.SystemSettingServer:SendCurrentUsingLayout("BaseLayout", "SOLLayout", false, "ResetConfirm")
        end
        Server.SystemSettingServer:SendCurrentUsingLayout("VehicleLayout", "ButtonStyle", false, "ResetConfirm")
      end
      if table.contains(resetList, "HeroPreference") then
      end
      if table.contains(resetList, "Display") then
        VolumeSettingLogic.SetVolumeSettingData()
      end
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.ResetSuccess)
    end
    SystemSettingLogic.ResetCurrentPanel()
    Facade.UIManager:CloseUI(self)
  end

  Module.CommonTips:ShowConfirmWindow(string.format(Module.SystemSetting.Config.Loc.AskResetTxt, content), ResetConfirm, nil, Module.SystemSetting.Config.Loc.CancleResetTxt, Module.SystemSetting.Config.Loc.ResetTxt)
end

-- Original source @SystemSettingResetPanel.lua, lines 249-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnResetConfirmBtnClick]
SystemSettingResetPanel.OnResetConfirmBtnClick = function(self)
  local resetList = {}
  for _, v in pairs(self._resetList) do
    if v[1] then
      table.insert(resetList, v[2])
    end
  end
  if DFMSystemSettingHelper then
    DFMSystemSettingHelper:SettingPanelReset(resetList)
    if table.contains(resetList, "Control") then
      local mode = Server.ArmedForceServer:GetCurArmedForceMode()
      if mode == EArmedForceMode.MP then
        Server.SystemSettingServer:SendCurrentUsingLayout("BaseLayout", "BattleLayout", false, "ResetConfirmBtnClick")
      else
        Server.SystemSettingServer:SendCurrentUsingLayout("BaseLayout", "SOLLayout", false, "ResetConfirmBtnClick")
      end
      Server.SystemSettingServer:SendCurrentUsingLayout("VehicleLayout", "ButtonStyle", false, "ResetConfirmBtnClick")
    end
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.ResetSuccess)
  end
  SystemSettingLogic.ResetCurrentPanel()
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingResetPanel.lua, lines 274-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnCancelBtnClick]
SystemSettingResetPanel.OnCancelBtnClick = function(self)
  self._wtResetConfirmPanel:Collapsed()
  self._wtSelectPanel:Visible()
end

-- Original source @SystemSettingResetPanel.lua, lines 279-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:_OnCloseBtnClicked]
SystemSettingResetPanel.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
  return {}
end

-- Original source @SystemSettingResetPanel.lua, lines 285-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResetPanel][string:OnNavBack]
SystemSettingResetPanel.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

return SystemSettingResetPanel
