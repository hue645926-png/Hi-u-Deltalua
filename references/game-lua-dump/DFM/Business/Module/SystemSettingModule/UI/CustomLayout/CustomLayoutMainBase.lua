-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase
-- Debug sources: @CustomLayoutMainBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutMainBase = {}

-- Original source @CustomLayoutMainBase.lua, lines 13-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:Ctor]
CustomLayoutMainBase.Ctor = function(self)
  self._checkOutOfViewportTimerHandle = nil
end

-- Original source @CustomLayoutMainBase.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnRevokeBtnClick]
CustomLayoutMainBase.OnRevokeBtnClick = function(self)
  self._wtCustomLayout:SetAllDragBtnsSkipSaveConfig(false)
  self._wtCustomLayout:PopCustomLayout()
  self._wtAttachPanel:AttachDragBtnPress(nil)
end

-- Original source @CustomLayoutMainBase.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnRestoreBtnClick]
CustomLayoutMainBase.OnRestoreBtnClick = function(self)
  self._wtCustomLayout:SetAllDragBtnsSkipSaveConfig(false)
  self._wtCustomLayout:PushOldCustomLayout()
  self._wtAttachPanel:AttachDragBtnPress(nil)
end

-- Original source @CustomLayoutMainBase.lua, lines 68-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:ShareCustomLayout]
CustomLayoutMainBase.ShareCustomLayout = function(self)
  local function fOnConfirmCallbackIns()
    Server.SystemSettingServer:ShareCustomLayoutInfo(self._curLayoutName)
  end

  if Server.SystemSettingServer:GetHasShared() then
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.NewShareCode, fOnConfirmCallbackIns, nil, Module.SystemSetting.Config.Loc.CancelShare, Module.SystemSetting.Config.Loc.GanerateNewShareCode)
  else
    fOnConfirmCallbackIns()
  end
end

-- Original source @CustomLayoutMainBase.lua, lines 80-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnCusmtomButtonChange]
CustomLayoutMainBase.OnCusmtomButtonChange = function(self)
  self._wtCustomLayout:SetAllDragBtnsSkipSaveConfig(false)
  if not self._isSharedLayout then
    self._wtBtnStore:Visible()
    self._wtBtnManager:Collapsed()
    self._wtShare:HitTestInvisible()
    self._wtShareImage:Collapsed()
    self._bIsChange = true
  end
end

-- Original source @CustomLayoutMainBase.lua, lines 91-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnManagerBtnClick]
CustomLayoutMainBase.OnManagerBtnClick = function(self)
  if self._isSharedLayout then
    Facade.UIManager:AsyncShowUI(UIName2ID.CustomLayoutApplyLayout, nil, nil, self.ApplyShareLayout, self, self._shareName, self._curLayoutName)
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.CustomLayoutScheme, nil, nil, self._curLayoutName)
  self._isSharedLayout = false
  self._wtAttachPanel:AttachDragBtnPress(nil)
end

-- Original source @CustomLayoutMainBase.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnBGBtnClick]
CustomLayoutMainBase.OnBGBtnClick = function(self)
  self._wtAttachPanel:AttachDragBtnPress(nil)
end

-- Original source @CustomLayoutMainBase.lua, lines 106-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnQuitBtnClick]
CustomLayoutMainBase.OnQuitBtnClick = function(self)
  if self._bIsChange then
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.DefaultSaveCustomLayoutTips, CreateCallBack(self._OnClosePanelAndSave, self), CreateCallBack(self._OnClosePanel, self), Module.CommonWidget.Config.Loc.NoSaveTextDefault, Module.CommonWidget.Config.Loc.SaveTextDefault)
  else
    self:_OnClosePanel()
  end
end

-- Original source @CustomLayoutMainBase.lua, lines 117-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnClosePanel]
CustomLayoutMainBase.OnClosePanel = function(self)
  if self._isSharedLayout then
    self:QuitShareLayout()
    return
  end
  self._wtCustomLayout:ResetConfig(self._curLayoutName)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutMainBase.lua, lines 126-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnClosePanelAndSave]
CustomLayoutMainBase.OnClosePanelAndSave = function(self)
  if self._isSharedLayout then
    self:QuitShareLayout()
    return
  end
  self._wtCustomLayout:SaveConfig(self._curLayoutName)
  Server.SystemSettingServer:SendCustomLayoutInfo(self._curLayoutName, "CloseAndSave")
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutMainBase.lua, lines 136-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_ChangeTopPanelStyle]
CustomLayoutMainBase.ChangeTopPanelStyle = function(self, bIsShareLayout)
  self._isSharedLayout = bIsShareLayout
  if bIsShareLayout then
    self._wtBtnStore:Collapsed()
    self._wtBtnManager:Visible()
    self._wtShare:HitTestInvisible()
    self._wtShareImage:Collapsed()
    self._wtTxtManager:SetText(Module.SystemSetting.Config.Loc.ApplyLayout)
  else
    self._wtBtnStore:Visible()
    self._wtBtnManager:Collapsed()
    self._wtShare:Visible()
    self._wtShareImage:Visible()
    self._wtTxtManager:SetText(Module.SystemSetting.Config.Loc.ManagerLayout)
    if Module.SystemSetting.Config.Loc.LayoutImageTxtTbl[self._curLayoutName] then
      self._wtTxtLayoutName:SetText(Module.SystemSetting.Config.Loc.LayoutImageTxtTbl[self._curLayoutName] .. Module.SystemSetting.Config.Loc.LocalCustomTitle)
    else
      self._wtTxtLayoutName:SetText(Module.SystemSetting.Config.Loc.LocalCustomTitle)
    end
  end
  self._wtCustomLayout:SetAllDragBtnsSkipSaveConfig(false)
end

-- Original source @CustomLayoutMainBase.lua, lines 159-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnRecvSearchShareLayout]
CustomLayoutMainBase.OnRecvSearchShareLayout = function(self, key, value)
  self._keyTable = StringUtil.StringSplit(key, "_")
  if self._curLayoutName ~= self._keyTable[1] then
    local LayoutName = ""
    local CustomLayout = Facade.TableManager:GetTable("CustomLayout")
    for rowName, info in pairs(CustomLayout) do
      if rowName == key then
        LayoutName = info.LayoutText
      end
    end
    Module.CommonTips:ShowSimpleTip(string.format(Module.SystemSetting.Config.Loc.UnableLoad, LayoutName), 5)
    return
  end
  self._sharedLayoutName = key
  local ExtraKeys = {"NickName"}
  local ExtraData = {}
  local LayoutName = ""
  LayoutName, ExtraData = self._wtCustomLayout:PreviewShareCustomLayout(key, value, ExtraKeys, ExtraData)
  self._wtCustomLayout:ClearCustomLayoutStack()
  self._wtCustomLayout:ApplyPreviewShareCustomLayout(key, value)
  self._bIsChange = true
  self._shareName = ExtraData:Get("NickName")
  self:_ChangeTopPanelStyle(true)
  if Module.SystemSetting.Config.Loc.LayoutImageTxtTbl[self._curLayoutName] then
    self._wtTxtLayoutName:SetText(Module.SystemSetting.Config.Loc.LayoutImageTxtTbl[self._curLayoutName] .. string.format(Module.SystemSetting.Config.Loc.OtherSharedLayout, self._shareName))
  else
    self._wtTxtLayoutName:SetText(string.format(Module.SystemSetting.Config.Loc.OtherSharedLayout, self._shareName))
  end
end

-- Original source @CustomLayoutMainBase.lua, lines 189-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnRecvSchemeShareLayout]
CustomLayoutMainBase.OnRecvSchemeShareLayout = function(self, key, customInfo)
  if not customInfo then
    return
  end
  self._bIsChange = true
  Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.LoadCustomLayoutSuccess)
  self._sharedLayoutName = key
  local ExtraKeys = {"NickName"}
  local ExtraData = {}
  local LayoutName = ""
  LayoutName, ExtraData = self._wtCustomLayout:PreviewShareCustomLayout(key, customInfo.value, ExtraKeys, ExtraData)
  self._wtCustomLayout:ClearCustomLayoutStack()
  self._wtCustomLayout:ApplyPreviewShareCustomLayout(key, customInfo.value)
  self:_OnCusmtomButtonChange()
end

-- Original source @CustomLayoutMainBase.lua, lines 206-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:RefreshVisibleLayoutName]
CustomLayoutMainBase.RefreshVisibleLayoutName = function(self)
  if Module.SystemSetting.Config.Loc.LayoutImageTxtTbl[self._curLayoutName] then
    self._wtTxtLayoutName:SetText(Module.SystemSetting.Config.Loc.LayoutImageTxtTbl[self._curLayoutName] .. Module.SystemSetting.Config.Loc.LocalCustomTitle)
  else
    self._wtTxtLayoutName:SetText(Module.SystemSetting.Config.Loc.LocalCustomTitle)
  end
end

-- Original source @CustomLayoutMainBase.lua, lines 214-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:ApplyShareLayout]
CustomLayoutMainBase.ApplyShareLayout = function(self)
  self._wtCustomLayout:SaveConfig(self._sharedLayoutName)
  self._wtCustomLayout:ClearCustomLayoutStack()
  self:_ChangeTopPanelStyle(false)
end

-- Original source @CustomLayoutMainBase.lua, lines 220-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:QuitShareLayout]
CustomLayoutMainBase.QuitShareLayout = function(self)
  self._wtCustomLayout:ClearCustomLayoutStack()
  self._wtCustomLayout:BackPreviewShareCustomLayout()
  self:_ChangeTopPanelStyle(false)
end

-- Original source @CustomLayoutMainBase.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_OnSyncClick]
CustomLayoutMainBase.OnSyncClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.CustomLayoutSynchronization, nil, nil, self._curLayoutName)
end

-- Original source @CustomLayoutMainBase.lua, lines 230-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_TopPanelChange]
CustomLayoutMainBase.TopPanelChange = function(self, bIsChecked)
  if bIsChecked then
    self._wtTopPanel:Visible()
  else
    self._wtTopPanel:Collapsed()
  end
end

-- Original source @CustomLayoutMainBase.lua, lines 238-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:OnClose]
CustomLayoutMainBase.OnClose = function(self)
  if self._wtCustomLayout and self._wtCustomLayout.ClearCachedOutOfViewportHudKeys then
    self._wtCustomLayout:ClearCachedOutOfViewportHudKeys()
  end
end

-- Original source @CustomLayoutMainBase.lua, lines 244-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:_ClearCheckOutOfViewportTimer]
CustomLayoutMainBase.ClearCheckOutOfViewportTimer = function(self)
  Timer.CancelDelay(self._checkOutOfViewportTimerHandle)
  self._checkOutOfViewportTimerHandle = nil
end

-- Original source @CustomLayoutMainBase.lua, lines 249-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:CheckOutOfViewport]
CustomLayoutMainBase.CheckOutOfViewport = function(self)
  if not self._wtCustomLayout then
    return
  end
  if self._wtCustomLayout.ClearCachedOutOfViewportHudKeys then
    self._wtCustomLayout:ClearCachedOutOfViewportHudKeys()
  end
  if self._wtCustomLayout.CheckCustomPanelHudOutOfViewport and self._wtCustomLayout:CheckCustomPanelHudOutOfViewport() then
    local function loadFinCall(uiIns)
      if uiIns then
        uiIns:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
          {
            btnText = Module.SystemSetting.Config.Loc.Language.Confirm,
            
            fClickCallback = self.OutOfViewportResetConfig,
            bNeedClose = true,
            caller = self
          }
        })
      end
    end
    
    Module.CommonWidget:ShowCommonPopWindowV2Scroll(loadFinCall, nil, Module.SystemSetting.Config.Loc.Tip, Module.SystemSetting.Config.Loc.AutoResetAllBtnReq)
  end
end

-- Original source @CustomLayoutMainBase.lua, lines 271-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMainBase][string:OutOfViewportResetConfig]
CustomLayoutMainBase.OutOfViewportResetConfig = function(self)
end

return CustomLayoutMainBase
