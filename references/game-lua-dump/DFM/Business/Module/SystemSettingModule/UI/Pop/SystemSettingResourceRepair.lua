-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepair
-- Debug sources: @SystemSettingResourceRepair.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingResourceRepair = {}

-- Original source @SystemSettingResourceRepair.lua, lines 20-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepair][string:_OnWaterfallWidget].<upvalue:ScrollList>[number:1][string:func]
SystemSettingResourceRepair.OnWaterfallWidget_func = function()
  Module.CommonTips:ShowConfirmWindow(SystemConfig.Loc.RepairConfirm, function()
    LiteDownloadManager:SetAllPakFixDeep(true)
    if PLATFORM_IOS then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPAudio.GMTestCrash")
    else
      UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
    end
  end)
end

-- Original source @SystemSettingResourceRepair.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepair][string:Ctor]
SystemSettingResourceRepair.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2_1", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnBtnCloseUIClick, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtScrollBox = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_96", self._OnWaterfallCount, self._OnWaterfallWidget)
end

-- Original source @SystemSettingResourceRepair.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepair][string:OnShowBegin]
SystemSettingResourceRepair.OnShowBegin = function(self)
  self._wtScrollBox:RefreshAllItems()
end

-- Original source @SystemSettingResourceRepair.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepair][string:_OnWaterfallCount]
SystemSettingResourceRepair.OnWaterfallCount = function(self)
  return #ScrollList
end

-- Original source @SystemSettingResourceRepair.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepair][string:_OnWaterfallWidget]
SystemSettingResourceRepair.OnWaterfallWidget = function(self, position, widget)
  widget:SetInfo(ScrollList[position])
end

-- Original source @SystemSettingResourceRepair.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingResourceRepair][string:_OnBtnCloseUIClick]
SystemSettingResourceRepair.OnBtnCloseUIClick = function(self)
  Facade.UIManager:CloseUI(self)
end

return SystemSettingResourceRepair
