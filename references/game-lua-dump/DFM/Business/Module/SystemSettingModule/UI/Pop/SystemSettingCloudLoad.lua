-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad
-- Debug sources: @SystemSettingCloudLoad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCloudLoad = {}

-- Original source @SystemSettingCloudLoad.lua, lines 16-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad][string:Ctor]
SystemSettingCloudLoad.Ctor = function(self)
  self._clientBaseSetting = UClientBaseSetting.Get(GetWorld())
  self._clientControlSetting = UClientControlSetting.Get(GetWorld())
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", UIWidgetBase)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtGIdTxt = self:Wnd("EditableTextBox_157", UITextBlock)
  self._wtCloudTitleTxt = self:Wnd("DFTextBlock_83", UITextBlock)
  self._wtCloudLoadBtn = self:Wnd("wtCloudLoadBtn", CommonButton)
  self._wtCloudLoadBtn:Event("OnClicked", self._OnLoadCloudClick, self)
  self._wtCloudLoadBtn:SetIsEnabled(false)
  self._wtSenLoadBtn = self:Wnd("wtSenLoadBtn", CommonButton)
  self._wtSenLoadBtn:Event("OnClicked", self._OnLoadShareClick, self)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtPlayerCloudSetting, self._SetPlayerCloud, self)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtRecvSearchShareBase, self._SetBaseSetting, self)
end

-- Original source @SystemSettingCloudLoad.lua, lines 37-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad][string:OnInitExtraData]
SystemSettingCloudLoad.OnInitExtraData = function(self, settingType)
  self._settingType = settingType
  if self._settingType == SystemConfig.ESystemSettingPanel.SensititySetting then
    Server.SystemSettingServer:GetPlayerSensitityCloud()
  elseif self._settingType == SystemConfig.ESystemSettingPanel.BaseSetting then
    Server.SystemSettingServer:GetPlayerBaseCloud()
  end
end

-- Original source @SystemSettingCloudLoad.lua, lines 46-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad][string:_OnLoadCloudClick]
SystemSettingCloudLoad.OnLoadCloudClick = function(self)
  if self._clouTbl then
    if self._settingType == SystemConfig.ESystemSettingPanel.SensititySetting then
      Server.SystemSettingServer.Events.evtRecvSearchShareSensitity:Invoke(self._clouTbl)
    elseif self._settingType == SystemConfig.ESystemSettingPanel.BaseSetting then
      self:_SetBaseSetting(self._clouTbl)
    end
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingCloudLoad.lua, lines 57-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad][string:_OnLoadShareClick]
SystemSettingCloudLoad.OnLoadShareClick = function(self)
  if self._wtGIdTxt:GetText() ~= "" then
    if self._settingType == SystemConfig.ESystemSettingPanel.SensititySetting then
      Server.SystemSettingServer:SendSearchSensitityGUID(self._wtGIdTxt:GetText())
      Facade.UIManager:CloseUI(self)
    elseif self._settingType == SystemConfig.ESystemSettingPanel.BaseSetting then
      Server.SystemSettingServer:SendSearchBaseGUID(self._wtGIdTxt:GetText())
    end
  end
end

-- Original source @SystemSettingCloudLoad.lua, lines 68-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad][string:_SetPlayerCloud]
SystemSettingCloudLoad.SetPlayerCloud = function(self, cloudTbl, title)
  self._clouTbl = cloudTbl
  self._title = title
  self._wtCloudTitleTxt:SetText(string.format(Module.SystemSetting.Config.Loc.CloudTxt, title))
  self._wtCloudLoadBtn:SetIsEnabled(true)
end

-- Original source @SystemSettingCloudLoad.lua, lines 75-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad][string:_SetSettingByName]
SystemSettingCloudLoad.SetSettingByName = function(self, settingClass, settingTbl, settingNameTbl)
  for i, name in ipairs(settingNameTbl) do
    if type(settingClass[name]) == "userdata" then
      if settingClass[name].__name == "LuaMap" then
        local tbl = Json.decode(settingTbl[i])
        for index, _ in pairs(settingClass[name]) do
          settingClass[name]:Add(index, tbl[index])
        end
      end
    else
      settingClass[name] = settingTbl[i]
    end
  end
  settingClass:SaveDataConfig()
end

-- Original source @SystemSettingCloudLoad.lua, lines 91-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad][string:_SetBaseSetting]
SystemSettingCloudLoad.SetBaseSetting = function(self, cloudTbl)
  local baseTbl = Json.decode(cloudTbl[1])
  local controlTbl = Json.decode(cloudTbl[2])
  self:_SetSettingByName(self._clientBaseSetting, baseTbl, Server.SystemSettingServer.BaseSettingName)
  self:_SetSettingByName(self._clientControlSetting, controlTbl, Server.SystemSettingServer.ControlSettingName)
  SystemSettingLogic.ResetCurrentPanel()
  Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.LoadSuccess)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingCloudLoad.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudLoad][string:_OnCloseBtnClicked]
SystemSettingCloudLoad.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

return SystemSettingCloudLoad
