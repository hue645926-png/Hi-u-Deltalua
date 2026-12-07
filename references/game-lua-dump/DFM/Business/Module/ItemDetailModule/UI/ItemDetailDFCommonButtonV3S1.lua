-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1
-- Debug sources: @ItemDetailDFCommonButtonV3S1.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailDFCommonButtonV3S1 = {}

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 15-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:Ctor]
ItemDetailDFCommonButtonV3S1.Ctor = function(self)
  self._wtInfo = self:Wnd("WBP_DFCommonButtonV3S1_1", DFCommonButtonOnly)
  self._wtInfo:SetCppValue("bSetImgByBP", false)
  if IsHD() then
    UHDKeyIconBoxWidget.RemoveKeyIcons(self)
  end
end

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 29-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:OnInitExtraData]
ItemDetailDFCommonButtonV3S1.OnInitExtraData = function(self, itemStruct, btnTypeCfg, addtionPanelSlot, itemWidget)
  if not itemStruct or not btnTypeCfg then
    return
  end
  if addtionPanelSlot then
    self._wtAddtionPanelSlot = addtionPanelSlot
  else
    self._wtAddtionPanelSlot = self.addtionPanelSlot
  end
  self._btnTypeCfg = btnTypeCfg
  self._itemStruct = itemStruct
  self._itemWidget = itemWidget
end

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 43-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:OnOpen]
ItemDetailDFCommonButtonV3S1.OnOpen = function(self)
  if not self._itemStruct or not self._btnTypeCfg then
    return
  end
  self:InitCommonBtns(self._itemStruct, self._btnTypeCfg, self._itemWidget)
end

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 50-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:OnClose]
ItemDetailDFCommonButtonV3S1.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtAddtionPanelSlot)
  if self._OnNotifyInputTypeChangedHandle and IsHD() then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:ReInit]
ItemDetailDFCommonButtonV3S1.ReInit = function(self, itemStruct, btnTypeCfg, addtionPanelSlot, itemWidget)
  self:OnInitExtraData(itemStruct, btnTypeCfg, addtionPanelSlot, itemWidget)
end

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 62-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:InitCommonBtns]
ItemDetailDFCommonButtonV3S1.InitCommonBtns = function(self, itemStruct, btnTypeCfg, itemWidget)
  self._itemStruct = itemStruct
  local btn = self._wtInfo
  local btnText = ""
  if type(btnTypeCfg.txt) == GlobalStr.FUNCTION then
    btnText = btnTypeCfg.txt(self._itemStruct)
    if btnTypeCfg.txtStyle then
      btnText = string.format(btnTypeCfg.txtStyle, btnText)
    end
    if btn.SetMainTitle then
      btn:SetMainTitle(btnText)
    else
      btn:SetText(btnText)
    end
  elseif btnTypeCfg.txt and btnTypeCfg.txt ~= "" then
    local btnText = btnTypeCfg.txt
    if btnTypeCfg.txtStyle then
      btnText = string.format(btnTypeCfg.txtStyle, btnText)
    end
    if btn.SetMainTitle then
      btn:SetMainTitle(btnText)
    else
      btn:SetText(btnText)
    end
  end
  btn.usingImagePath = nil
  btn.loadingImagePath = nil
  btn:AsyncSetImageIconPathAllState(btnTypeCfg.pcRightIcon or Module.ItemDetail.Config.pcRightIconList.Use)
  local bEnable = true
  if btnTypeCfg.bEnable == false or type(btnTypeCfg.bEnable) == GlobalStr.FUNCTION and not btnTypeCfg.bEnable(self._itemStruct) then
    bEnable = false
  end
  if btn.SetIsEnabled then
    btn:SetIsEnabled(bEnable)
  end
  if btnTypeCfg.bBtnGrey then
    if btn.SetDisadled then
      btn:SetCppValue("Disabled", true)
      btn:SetDisadled()
    end
    btn.wtCommonBtn:SetIsEnabledStyle(false)
  else
    if btn.SetDisadled then
      btn:SetCppValue("Disabled", false)
      btn:SetDisadled()
    end
    btn.wtCommonBtn:SetIsEnabledStyle(bEnable)
  end
  if btnTypeCfg.styleIndex then
    if btn.DFCommonButton then
      btn.DFCommonButton:SetIsEnabledStyle(btnTypeCfg.styleIndex == 0)
    elseif btn.SetBtnStyle then
      btn:SetBtnStyle(btnTypeCfg.styleIndex)
    end
  elseif btn.SetBtnStyle then
    btn:SetBtnStyle(0)
  end
  if btnTypeCfg.fOnClick then
    local OnBtnClicked = self._wtAddtionPanelSlot == nil and btnTypeCfg.fOnClick or function()
      LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_DetailPanel)
      btnTypeCfg.fOnClick(self._itemStruct, self, self._wtAddtionPanelSlot, itemWidget)
    end
    if btnTypeCfg.moduleID then
      local moduleData = {
        moduleID = btnTypeCfg.moduleID,
        fOnClickCallback = OnBtnClicked,
        caller = self,
        bGrey = btnTypeCfg.bGrey,
        bShowUnlockTips = btnTypeCfg.bShowUnlockTips,
        bShowUnlockBtnTxt = btnTypeCfg.bShowUnlockBtnTxt,
        bIntercept = btnTypeCfg.bIntercept,
        originalEnable = bEnable,
        originalBtnTxt = btnText
      }
      Module.ModuleUnlock:SetButtonModuleUnlock(btn, moduleData)
    else
      btn:RemoveEvent("OnClicked")
      btn:RemoveEvent("OnDeClicked")
      btn:Event("OnClicked", OnBtnClicked, self)
      btn:Event("OnDeClicked", OnBtnClicked, self)
    end
  elseif btnTypeCfg.fOnClickWithSelf then
    local function OnBtnClicked()
      btnTypeCfg.fOnClickWithSelf()
    end
    
    btn:RemoveEvent("OnClicked")
    btn:RemoveEvent("OnDeClicked")
    btn:Event("OnClicked", OnBtnClicked, self)
    btn:Event("OnDeClicked", OnBtnClicked, self)
  else
    btn:RemoveEvent("OnClicked")
    btn:RemoveEvent("OnDeClicked")
  end
  if self._BGImg then
    if btnTypeCfg.hideBG then
      self._BGImg:SetVisibility(ESlateVisibility.Collapsed)
    else
      self._BGImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
  Timer.DelayCall(0, function()
    if btnTypeCfg.PressedSoundNameAudioRes and btn.SetPressedSoundName then
      btn:SetPressedSoundName(btnTypeCfg.PressedSoundNameAudioRes)
    end
    if btnTypeCfg.HoveredSoundNameAudioRes and btn.SetHoveredSoundName then
      btn:SetHoveredSoundName(btnTypeCfg.HoveredSoundNameAudioRes)
    end
  end, self)
end

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 182-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:AddGamepadStyleListen]
ItemDetailDFCommonButtonV3S1.AddGamepadStyleListen = function(self)
  if IsHD() then
    self:_GamepadStyle(WidgetUtil.IsGamepad())
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    end
  end
end

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 191-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:_OnInputTypeChanged]
ItemDetailDFCommonButtonV3S1.OnInputTypeChanged = function(self, InputType)
  if not IsHD() then
    return
  end
  self:_GamepadStyle(InputType == EGPInputType.Gamepad)
end

-- Original source @ItemDetailDFCommonButtonV3S1.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDFCommonButtonV3S1][string:_GamepadStyle]
ItemDetailDFCommonButtonV3S1.GamepadStyle = function(self, bGamepad)
  self:SetBtnGamepadStyle(bGamepad)
end

return ItemDetailDFCommonButtonV3S1
