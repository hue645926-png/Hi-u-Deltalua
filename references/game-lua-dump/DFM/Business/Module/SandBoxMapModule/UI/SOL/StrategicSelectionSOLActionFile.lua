-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile
-- Debug sources: @StrategicSelectionSOLActionFile.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StrategicSelectionSOLActionFile = {}

-- Original source @StrategicSelectionSOLActionFile.lua, lines 27-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:Ctor]
StrategicSelectionSOLActionFile.Ctor = function(self)
  self._wtTopPanel = self:Wnd("Panel_Top", UIWidgetBase)
  self._wtBottomPanel = self:Wnd("Panel_Bottom", UIWidgetBase)
  self._wtFullCanvas = self:Wnd("DFCanvasPanel_2", UIWidgetBase)
  self._wtFullCanvas:Visible()
  self._wtLowValueBtn = self:Wnd("WBP_StrategicSelectionDetail_RAID_Item_2", SandBoxMapRaidButton)
  self._wtLowValueBtn:Event("OnClicked", self.OnLowValueBtnClicked, self)
  self._wtMiddleValueBtn = self:Wnd("WBP_StrategicSelectionDetail_RAID_Item_3", SandBoxMapRaidButton)
  self._wtMiddleValueBtn:Event("OnClicked", self.OnMiddleValueBtnClicked, self)
  self._wtHighValueBtn = self:Wnd("WBP_StrategicSelectionDetail_RAID_Item_4", SandBoxMapRaidButton)
  self._wtHighValueBtn:Event("OnClicked", self.OnHighValueBtnClicked, self)
  self._wtForGuide = self:Wnd("wtForGuide", UIWidgetBase)
  self._wtLeftBtnText = self:Wnd("DFTextBlock_86", UITextBlock)
  self._wtRightBtnText = self:Wnd("DFTextBlock_8", UITextBlock)
  self._wtTitleText = self:Wnd("DFTextBlock_7", UITextBlock)
  self._wtTabImage = self:Wnd("DFImage_3", UIImage)
  self._wtBigImage = self:Wnd("ImageBig", UIImage)
  self._wtBigImageFx = self:Wnd("ImageBig_FX", UIImage)
  self._wtBGEffectImage = self:Wnd("MI_UI_WBP_StrategicSelection_SOL_ActionFile", UIWidgetBase)
  self._wtOpenDayText = self:Wnd("DFTextBlock_101", UITextBlock)
  self._wtOpenTimeCanvas = self:Wnd("DFCanvasPanel_213", UIWidgetBase)
  self._wtSOLSkuCost = self:Wnd("DFSizeBox_2", UIWidgetBase)
  self._wtSkuBtn = self:Wnd("DFButton_1", UIButton)
  self._wtSkuImage = self:Wnd("DFImage_105", UIImage)
  self._wtSkuPurchaseCheckBox = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtSkuPurchaseCheckBox:Event("OnCheckStateChanged", self._OnSkuPurchaseCheckStateChanged, self)
  self._wtSkuPurchaseInstruction = self:Wnd("wtCommonCheckInstruction_1", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtSkuTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_DFButton_1", self._OnSkuHovered, self._OnSkuUnhovered)
    self._wtSkuPurchaseTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_Check", self._OnSkuPurchaseInstructionHovered, self._OnSkuPurchaseInstructionUnhovered)
    self._wtSkuPurchaseInstruction:ClearSound()
  else
    self._wtSkuTipsAnchor = self:Wnd("DFTipsAnchor_DFButton_1", UIWidgetBase)
    self._wtSkuBtn:Event("OnClicked", self._OnSkuClicked, self)
    self._wtSkuPurchaseTipsAnchor = self:Wnd("DFTipsAnchor_Check", UIWidgetBase)
    self._wtSkuPurchaseInstruction:SetCallback(self._OnSkuPurchaseInstructionCheckStateChanged, self)
  end
  self._wtSOLDifficulty = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLDifficulty:SetTitle(Module.SandBoxMap.Config.Loc.DifficultyText .. ":")
  self._wtSOLMoneyCost = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem_1", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLMoneyCost:SetTitle(Module.SandBoxMap.Config.Loc.SOLMoneyCostText .. ":")
  self._wtSOLValueLimit = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem_2", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLValueLimit:SetTitle(Module.SandBoxMap.Config.Loc.LoadoutValue .. ":")
  self._wtSOLLevelLimit = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem_3", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLLevelLimit:SetTitle(Module.SandBoxMap.Config.Loc.LevelLimitText .. ":")
  self._wtSOLExploreTime = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem_4", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLExploreTime:SetTitle(Module.SandBoxMap.Config.Loc.ExploreTimeTitle .. ":")
  self._wtSOLExploreTime:SelfHitTestInvisible()
  self._wtConfirmText = self:Wnd("DFTextBlock_83", UITextBlock)
  self._wtConfirmBtn = self:Wnd("WBP_CommonButtonV2S1", UIButton)
  self._wtConfirmBtn:Event("OnClicked", self.OnConfirmBtnClicked, self)
  self._wtConfirmKey = self:Wnd("KeyIconBox_StartAction", HDKeyIconBox)
  self._wtDownloadRoot = self:Wnd("WBP_StrategicSelection_DownloadButton", UIWidgetBase)
  self._wtDownloadBtn = self._wtDownloadRoot:Wnd("Button_Download", UIButton)
  self._wtDownloadBtn:Event("OnClicked", self.OnDownloadBtnClick, self)
  self._wtDownloadProgressBar = self._wtDownloadRoot:Wnd("ProgressBar_Download", UIButton)
  self._wtDownloadInfo = self._wtDownloadRoot:Wnd("TextBlock_DownloadInfo", UITextBlock)
  self._wtDownloadKey = self._wtDownloadRoot:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  if self._wtDownloadKey then
    self._wtDownloadKey:InitByDisplayInputActionName("StartAction_Gamepad", true, 0, false)
  end
  self._wtUnlockTipPanel = self:Wnd("DFHorizontalBox_203", UIWidgetBase)
  self._wtUnlockTipText = self:Wnd("DFTextBlock_3", UITextBlock)
  self._wtMultiPersonPanel = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtMutilPersonBtn = self:Wnd("DFButton_237", UIButton)
  self._wtMutilPersonBtn:Event("OnClicked", self._OnMutilPersonBtnClick, self)
  self._wtMutilPersonCheckBox = self:Wnd("DFCheckBox_91", UICheckBox)
  self._wtMutilPersonCheckBox:SetCallback(self._OnMutilPersonCheckStateChanged, self)
  self._wtMutilPersonImage = self:Wnd("DFImage_115", UIImage)
  self._wtJumpBrickBtn = self:Wnd("DFButton_0", UIButton)
  self._wtJumpBrickBtn:Event("OnClicked", self._OnJumpBrickBtnClick, self)
  self._wtJumpBrickKey = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  self._wtMandelBrickText = self:Wnd("DFTextBlock_122", UITextBlock)
  if DFHD_LUA == 1 then
    self._wtMutilPersonBtnTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor", self._OnMutilPersonBtnHovered, self._OnMutilPersonBtnUnhover)
    self._wtMutilPersonCheckBoxTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_1", self._OnMutilPersonHovered, self._OnMutilPersonUnhovered)
  else
    self._wtMutilPersonBtnTipsAnchor = self:Wnd("DFTipsAnchor", UIWidgetBase)
    self._wtMutilPersonCheckBoxTipsAnchor = self:Wnd("DFTipsAnchor_1", UIWidgetBase)
  end
  self._wtBossPanel = self:Wnd("Panel_SYD", UIWidgetBase)
  self._wtBossItem = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_Item", SandBoxMapBossItem)
  self._wtBossItem:BindClickEvent(self.OnClickBossItem, self)
  self._wtBossItem1 = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_Item_1", SandBoxMapBossItem)
  self._wtBossItem1:BindClickEvent(self.OnClickBossItem, self)
  self._wtCommonCheckInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_114", self._OnHovered, self._OnUnhovered)
    self._wtCommonCheckInstruction:ClearSound()
  else
    self._wtDFTipsAnchor = self:Wnd("DFTipsAnchor_114", UIWidgetBase)
    self._wtCommonCheckInstruction:SetCallback(self._OnCheckStateChanged, self)
  end
  self._wtLowValueBtnAction = self:Wnd("KeyIconBox_ToggleLowValueAction", UIWidgetBase)
  self._wtHighValueBtnAction = self:Wnd("KeyIconBox_ToggleHighValueAction", UIWidgetBase)
  self.allowDrawLine = false
  self.bIsShow = false
  self.showTab = true
  self.bUpdateCountTime = false
  self._wtTipHandle = nil
  self._bShowTeamChangeTip = false
  self._bLocked = false
  self._bAlreadyClickDownload = false
  self._skuItemId = 0
  self._skuPrice = 0
  self.tickTime = 0
  self._bDrawRedLine = false
  self._bossType = 0
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 183-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshText]
StrategicSelectionSOLActionFile.RefreshText = function(self)
  self._wtSOLDifficulty:SetTitle(Module.SandBoxMap.Config.Loc.DifficultyText .. ":")
  self._wtSOLMoneyCost:SetTitle(Module.SandBoxMap.Config.Loc.SOLMoneyCostText .. ":")
  self._wtSOLValueLimit:SetTitle(Module.SandBoxMap.Config.Loc.LoadoutValue .. ":")
  self._wtSOLLevelLimit:SetTitle(Module.SandBoxMap.Config.Loc.LevelLimitText .. ":")
  self._wtSOLExploreTime:SetTitle(Module.SandBoxMap.Config.Loc.ExploreTimeTitle .. ":")
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 191-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:Init]
StrategicSelectionSOLActionFile.Init = function(self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtMapDownloadState, self.OnMapDownloadStateChanged, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtUnlockLevelTip, self._CheckLockState, self)
  if IsHD() then
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
    self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
  self:RefreshText()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 203-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_HandleInputTypeChanged]
StrategicSelectionSOLActionFile.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType == EGPInputType.Gamepad then
    self._wtConfirmKey:SelfHitTestInvisible()
  else
    self._wtConfirmKey:Collapsed()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 215-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:UnInit]
StrategicSelectionSOLActionFile.UnInit = function(self)
  if IsHD() and self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  self:RemoveAllLuaEvent()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 225-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnClickBossItem]
StrategicSelectionSOLActionFile.OnClickBossItem = function(self, bossType, bIsLocked)
  if self._bLocked then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotMeetCondition)
  end
  if bossType == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapSoliderItem)
    Module.SandBoxMap.Field:SetBossType(2)
    self._wtBossItem:SetSelect(false)
    self._wtBossItem1:SetSelect(true, not self._bLocked)
  else
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapBossItem)
    Module.SandBoxMap.Field:SetBossType(1)
    self._wtBossItem:SetSelect(true, not self._bLocked)
    self._wtBossItem1:SetSelect(false)
  end
  Module.SandBoxMap.Config.evtOnSwitchBossType:Invoke(bossType, self.multiType)
  self:_CheckLockState(self.worldEntranceCfg, self.subMode, self.multiType)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 244-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnCheckStateChanged]
StrategicSelectionSOLActionFile.OnCheckStateChanged = function(self, bChecked)
  Module.SandBoxMap.Config.evtSOLModeTip:Invoke(bChecked)
  if bChecked then
    self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.SandBoxMap.Config.Loc.TipText, self._wtDFTipsAnchor)
  elseif self._wtTipHandle then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 256-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_changeSkuAutoPurchaseState]
StrategicSelectionSOLActionFile.changeSkuAutoPurchaseState = function(self)
  local bChecked = self._wtSkuPurchaseCheckBox:GetIsChecked()
  self._wtSkuPurchaseCheckBox:SetIsChecked(not bChecked, false)
  self:_OnSkuPurchaseCheckStateChanged(not bChecked)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 262-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnSkuPurchaseCheckStateChanged]
StrategicSelectionSOLActionFile.OnSkuPurchaseCheckStateChanged = function(self, bChecked)
  if self._bIsBoss and not Server.RebornGrowthLineServer:IsPrerequestFinished() and Module.SandBoxMap.Field:GetBossType() == 1 then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.UnlockBossTipText)
    self._wtSkuPurchaseCheckBox:SetIsChecked(not bChecked, false)
    self._wtSkuPurchaseCheckBox:SetCheckedState(ECheckBoxState.Undetermined)
  else
    Module.SandBoxMap.Field:SetSkuAutoPurchaseState(bChecked)
    local tipText = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ItemNumText, ItemConfigTool.GetItemName(self._skuItemId), 1)
    if bChecked then
      Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SkuPurchaseTipText, tipText))
    else
      Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.CancelSkuPurchaseTipText, tipText))
    end
    LogAnalysisTool.DoSendAutoPurchaseSkuLog(1, bChecked, self._skuItemId, Module.SandBoxMap.Field:GetSelectedMapId(), Server.GameModeServer:GetMatchModeBossType(Module.SandBoxMap.Field:GetSelectedMatchMode()))
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 279-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnSkuPurchaseInstructionCheckStateChanged]
StrategicSelectionSOLActionFile.OnSkuPurchaseInstructionCheckStateChanged = function(self, bChecked)
  if bChecked then
    self._wtSkuPurchaseTipHandle = self:ShowAssembledTips(self:_GetSkuPurchaseInstructionData(), self._wtSkuPurchaseTipsAnchor)
  elseif self._wtSkuPurchaseTipHandle then
    self:RemoveAssembledTips(self._wtSkuPurchaseTipHandle, self._wtSkuPurchaseTipsAnchor)
    self._wtSkuPurchaseTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 290-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_changeTeamModeState]
StrategicSelectionSOLActionFile.changeTeamModeState = function(self)
  if self._wtMutilPersonBtn:IsVisible() then
    self:_OnMutilPersonBtnClick()
  else
    local bChecked = self._wtMutilPersonCheckBox:GetIsChecked()
    self._wtMutilPersonCheckBox:SetIsChecked(not bChecked, false)
    self:_OnMutilPersonCheckStateChanged(not bChecked)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 300-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnMutilPersonBtnClick]
StrategicSelectionSOLActionFile.OnMutilPersonBtnClick = function(self)
  if Server.TeamServer:IsMember() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.OnlyCaptaionCanOperate)
  elseif Server.TeamServer:IsInTeamAndMultiPerson() then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.InTeamText)
  else
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.TeamModeDisableText)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 310-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnMutilPersonCheckStateChanged]
StrategicSelectionSOLActionFile.OnMutilPersonCheckStateChanged = function(self, bChecked)
  if not self._bShowTeamChangeTip then
    self._bShowTeamChangeTip = true
  elseif bChecked then
    loginfo("click team")
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MutilPersonText)
  else
    loginfo("click not team")
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.SinglePersonText)
  end
  Module.SandBoxMap.Field:SetMutilPerson(bChecked)
  Module.SandBoxMap.Config.evtChangeMultiPersonState:Invoke(bChecked and 3 or 1)
  self:_CheckLockState(self.worldEntranceCfg, self.subMode, bChecked and 3 or 1)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 327-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnJumpBrickBtnClick]
StrategicSelectionSOLActionFile.OnJumpBrickBtnClick = function(self)
  loginfo("click jumpbrick")
  if Module.SandBoxMap.Field.bGuideDisableJumpToMandel then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.CantJumpToMandelText)
    return
  end
  if self.brickItemId then
    SandBoxMapField.idleTime = 0
    Module.SandBoxMap.Config.evtConversationInsert:Invoke(5, 1)
    SandBoxMapField:ClickReward()
    LogAnalysisTool.SignButtonClicked(10040011)
    Module.Store:ShowStoreMandelOnlyPanle(self.brickItemId)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 343-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:ShowAssembledTips]
StrategicSelectionSOLActionFile.ShowAssembledTips = function(self, content, tipsAnchor)
  return Module.CommonTips:ShowAssembledTips(content, tipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 347-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RemoveAssembledTips]
StrategicSelectionSOLActionFile.RemoveAssembledTips = function(self, handle, tipsAnchor)
  Module.CommonTips:RemoveAssembledTips(handle, tipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 351-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:ShowCommonMessageWithAnchor]
StrategicSelectionSOLActionFile.ShowCommonMessageWithAnchor = function(self, content, tipsAnchor)
  return Module.CommonTips:ShowCommonMessageWithAnchor(content, tipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RemoveCommonMessageWithAnchor]
StrategicSelectionSOLActionFile.RemoveCommonMessageWithAnchor = function(self, handle, tipsAnchor)
  Module.CommonTips:RemoveCommonMessageWithAnchor(handle, tipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 359-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnHovered]
StrategicSelectionSOLActionFile.OnHovered = function(self)
  self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.SandBoxMap.Config.Loc.TipText, self._wtDFTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 364-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnUnhovered]
StrategicSelectionSOLActionFile.OnUnhovered = function(self)
  if self._wtTipHandle then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 371-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:GetSkuItemValue]
StrategicSelectionSOLActionFile.GetSkuItemValue = function(self)
  return self._skuPrice
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 375-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnSkuClicked]
StrategicSelectionSOLActionFile.OnSkuClicked = function(self)
  if self._wtSkuTipHandle then
    self:RemoveAssembledTips(self._wtSkuTipHandle, self._wtSkuTipsAnchor)
    self._wtSkuTipHandle = nil
  else
    self._wtSkuTipHandle = self:ShowAssembledTips(self:_GetSkuItemData(), self._wtSkuTipsAnchor)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnSkuHovered]
StrategicSelectionSOLActionFile.OnSkuHovered = function(self)
  self._wtSkuTipHandle = self:ShowAssembledTips(self:_GetSkuItemData(), self._wtSkuTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 388-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnSkuUnhovered]
StrategicSelectionSOLActionFile.OnSkuUnhovered = function(self)
  if self._wtSkuTipHandle then
    self:RemoveAssembledTips(self._wtSkuTipHandle, self._wtSkuTipsAnchor)
    self._wtSkuTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 395-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_GetSkuItemData]
StrategicSelectionSOLActionFile.GetSkuItemData = function(self)
  local data = {
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = Module.BlackSite.Config.Loc.BlackSiteReferencePrice
      }
    },
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SkuCostMoneyText, StringUtil.NumberWithThousandBit(self:GetSkuItemValue()))
      }
    }
  }
  return data
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 413-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_GetSkuPurchaseInstructionData]
StrategicSelectionSOLActionFile.GetSkuPurchaseInstructionData = function(self)
  local data = {
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = Module.SandBoxMap.Config.Loc.SkuAutoPurchaseTipText
      }
    },
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SkuPurchaseCostTipText, StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SkuCostMoneyText, StringUtil.NumberWithThousandBit(self:GetSkuItemValue())))
      }
    }
  }
  return data
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 431-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnSkuPurchaseInstructionHovered]
StrategicSelectionSOLActionFile.OnSkuPurchaseInstructionHovered = function(self)
  self._wtSkuPurchaseTipHandle = self:ShowAssembledTips(self:_GetSkuPurchaseInstructionData(), self._wtSkuPurchaseTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 435-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnSkuPurchaseInstructionUnhovered]
StrategicSelectionSOLActionFile.OnSkuPurchaseInstructionUnhovered = function(self)
  if self._wtSkuPurchaseTipHandle then
    self:RemoveAssembledTips(self._wtSkuPurchaseTipHandle, self._wtSkuPurchaseTipsAnchor)
    self._wtSkuPurchaseTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 442-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnMutilPersonHovered]
StrategicSelectionSOLActionFile.OnMutilPersonHovered = function(self)
  self._wtMutilPersonCheckBoxTipHandle = self:ShowCommonMessageWithAnchor(Module.SandBoxMap.Config.Loc.TeamModeHoverText, self._wtMutilPersonCheckBoxTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 447-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnMutilPersonUnhovered]
StrategicSelectionSOLActionFile.OnMutilPersonUnhovered = function(self)
  self:RemoveCommonMessageWithAnchor(self._wtMutilPersonCheckBoxTipHandle, self._wtMutilPersonCheckBoxTipsAnchor)
  self._wtMutilPersonCheckBoxTipHandle = nil
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 452-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnMutilPersonBtnHovered]
StrategicSelectionSOLActionFile.OnMutilPersonBtnHovered = function(self)
  self._wtMutilPersonTipHandle = self:ShowCommonMessageWithAnchor(Module.SandBoxMap.Config.Loc.TeamModeHoverText, self._wtMutilPersonBtnTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 457-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_OnMutilPersonBtnUnhover]
StrategicSelectionSOLActionFile.OnMutilPersonBtnUnhover = function(self)
  self:RemoveCommonMessageWithAnchor(self._wtMutilPersonTipHandle, self._wtMutilPersonBtnTipsAnchor)
  self._wtMutilPersonTipHandle = nil
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 465-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:CheckTipIsOnOpen]
StrategicSelectionSOLActionFile.CheckTipIsOnOpen = function(self, bCloseTip)
  bCloseTip = setdefault(bCloseTip, false)
  if self._wtSOLValueLimit:CheckTipIsOnOpen(bCloseTip) then
    return true
  end
  if self._wtTipHandle then
    if bCloseTip then
      if IsHD() then
        self:_OnUnhovered()
      else
        self._wtCommonCheckInstruction:SetIsChecked(false)
      end
    end
    return true
  elseif self._wtSkuTipHandle then
    if bCloseTip then
      self:RemoveCommonMessageWithAnchor(self._wtSkuTipHandle, self._wtSkuPurchaseTipsAnchor)
      self._wtSkuTipHandle = nil
    end
    return true
  elseif self._wtSkuPurchaseTipHandle then
    if bCloseTip then
      self._wtSkuPurchaseInstruction:SetIsChecked(false)
    end
    return true
  elseif self._wtMutilPersonTipHandle then
    if bCloseTip then
      self:RemoveCommonMessageWithAnchor(self._wtMutilPersonTipHandle, self._wtMutilPersonBtnTipsAnchor)
      self._wtMutilPersonTipHandle = nil
    end
    return true
  else
    return false
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 502-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:CheckNeedHideTipUI]
StrategicSelectionSOLActionFile.CheckNeedHideTipUI = function(self, absolutePoint)
  if self._wtSOLValueLimit:CheckNeedHideTipUI(absolutePoint) then
    return true
  end
  if self._wtTipHandle then
    local bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtCommonCheckInstruction, absolutePoint)
    if not bInsideTipBtn then
      bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtTipHandle:GetUIIns(), absolutePoint)
      if not bInsideTipBtn then
        if IsHD() then
          self:_OnUnhovered()
        else
          self._wtCommonCheckInstruction:SetIsChecked(false)
        end
      end
    end
    return true
  elseif self._wtSkuTipHandle then
    local bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtSkuBtn, absolutePoint)
    if not bInsideTipBtn then
      bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtSkuTipHandle:GetUIIns(), absolutePoint)
      if not bInsideTipBtn then
        self:RemoveCommonMessageWithAnchor(self._wtSkuTipHandle, self._wtSkuPurchaseTipsAnchor)
        self._wtSkuTipHandle = nil
      end
    end
    return true
  elseif self._wtSkuPurchaseTipHandle then
    local bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtSkuPurchaseInstruction, absolutePoint)
    if not bInsideTipBtn then
      bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtSkuPurchaseTipHandle:GetUIIns(), absolutePoint)
      if not bInsideTipBtn then
        self._wtSkuPurchaseInstruction:SetIsChecked(false)
      end
    end
    return true
  elseif self._wtMutilPersonTipHandle then
    local bInsideTipBtn = false
    if self._wtMutilPersonCheckBox:IsVisible() then
      bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtMutilPersonCheckBox, absolutePoint)
    elseif self._wtMutilPersonBtn:IsVisible() then
      bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtMutilPersonBtn, absolutePoint)
    end
    if not bInsideTipBtn then
      bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtMutilPersonTipHandle:GetUIIns(), absolutePoint)
      if not bInsideTipBtn then
        self:RemoveCommonMessageWithAnchor(self._wtMutilPersonTipHandle, self._wtMutilPersonBtnTipsAnchor)
        self._wtMutilPersonTipHandle = nil
      end
    end
    return true
  end
  return false
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 557-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnMapDownloadStateChanged]
StrategicSelectionSOLActionFile.OnMapDownloadStateChanged = function(self, state)
  local Config = Module.SandBoxMap.Config
  if state == Config.EDownloadState.Finished then
  elseif state == Config.EDownloadState.Downloading or state == Config.EDownloadState.Start then
  elseif state == Config.EDownloadState.None or state == Config.EDownloadState.Waiting then
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 573-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:BindClickEvent]
StrategicSelectionSOLActionFile.BindClickEvent = function(self, type, fClickEvent, callIns)
  type = setdefault(type, 1)
  if type == 3 then
    self._fHighClickEvent = fClickEvent
    self._highCallIns = callIns
  elseif type == 2 then
    self._fMiddleClickEvent = fClickEvent
    self._middleCallIns = callIns
  else
    self._fLowClickEvent = fClickEvent
    self._lowCallIns = callIns
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 587-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:BindPrevEvent]
StrategicSelectionSOLActionFile.BindPrevEvent = function(self, fPrevEvent, callIns)
  self._fPrevEvent = fPrevEvent
  self._prevCallIns = callIns
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 592-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:BindNextEvent]
StrategicSelectionSOLActionFile.BindNextEvent = function(self, fNextEvent, callIns)
  self._fNextEvent = fNextEvent
  self._nextCallIns = callIns
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 597-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnShowBegin]
StrategicSelectionSOLActionFile.OnShowBegin = function(self)
  Module.SandBoxMap.Config.evtStrategicSelectionSOLActionFileOnShowBegin:Invoke()
  self:ProcessGuideProxy(true)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 603-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnHideBegin]
StrategicSelectionSOLActionFile.OnHideBegin = function(self)
  loginfo("StrategicSelectionSOLActionFile:OnHideBegin")
  self:ProcessGuideProxy(false)
  Module.SandBoxMap.Config.evtStrategicSelectionSOLActionFileOnHideBegin:Invoke()
  self:ClearTip()
  self:StopDrawLine()
  LuaTickController:Get():RemoveTick(self)
  self._tipCount = 0
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 613-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:ClearTip]
StrategicSelectionSOLActionFile.ClearTip = function(self)
  if self._wtTipHandle then
    if IsHD() then
      self:_OnCheckStateChanged(false)
    else
      self._wtCommonCheckInstruction:SetIsChecked(false)
    end
  end
  if self._wtSkuTipHandle and self._wtSkuTipsAnchor then
    self:RemoveCommonMessageWithAnchor(self._wtSkuTipHandle, self._wtSkuTipsAnchor)
    self._wtSkuTipHandle = nil
  end
  if self._wtSkuPurchaseTipHandle and self._wtSkuPurchaseTipsAnchor then
    self:RemoveAssembledTips(self._wtSkuPurchaseTipHandle, self._wtSkuPurchaseTipsAnchor)
    self._wtSkuPurchaseTipHandle = nil
  end
  if self._wtMutilPersonTipHandle and self._wtMutilPersonBtnTipsAnchor then
    self:RemoveCommonMessageWithAnchor(self._wtMutilPersonTipHandle, self._wtMutilPersonBtnTipsAnchor)
    self._wtMutilPersonTipHandle = nil
  end
  self._wtSOLValueLimit:ClearTip()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 636-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:ProcessGuideProxy]
StrategicSelectionSOLActionFile.ProcessGuideProxy = function(self, bAdd)
  if bAdd then
    Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyStrategicActionFileHighValueBtn, self._wtForGuide)
    Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyStrategicActionFileConfirmBtn, self._wtConfirmBtn)
    Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyStrategicActionFileDownloadBtn, self._wtDownloadBtn)
  else
    Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyStrategicActionFileHighValueBtn)
    Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyStrategicActionFileConfirmBtn)
    Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyStrategicActionFileDownloadBtn)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 648-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnPrevModeClicked]
StrategicSelectionSOLActionFile.OnPrevModeClicked = function(self)
  if not self.showTab then
    return
  end
  if self._fPrevEvent and self._prevCallIns then
    self._fPrevEvent(self._prevCallIns)
  end
  self:RefreshTabLockState()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 658-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnNextModeClicked]
StrategicSelectionSOLActionFile.OnNextModeClicked = function(self)
  if not self.showTab then
    return
  end
  if self._fNextEvent and self._nextCallIns then
    self._fNextEvent(self._nextCallIns)
  end
  self:RefreshTabLockState()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 668-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnLowValueBtnClicked]
StrategicSelectionSOLActionFile.OnLowValueBtnClicked = function(self)
  if not self.showTab then
    return
  end
  if self._fLowClickEvent and self._lowCallIns then
    self._fLowClickEvent(self._lowCallIns)
  end
  self:RefreshTabLockState()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 679-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnMiddleValueBtnClicked]
StrategicSelectionSOLActionFile.OnMiddleValueBtnClicked = function(self)
  if not self.showTab then
    return
  end
  if self._fMiddleClickEvent and self._middleCallIns then
    self._fMiddleClickEvent(self._middleCallIns)
  end
  self:RefreshTabLockState()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 690-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnHighValueBtnClicked]
StrategicSelectionSOLActionFile.OnHighValueBtnClicked = function(self)
  if not self.showTab then
    return
  end
  if self._fHighClickEvent and self._highCallIns then
    self._fHighClickEvent(self._highCallIns)
  end
  self:RefreshTabLockState()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 704-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SelectBtn]
StrategicSelectionSOLActionFile.SelectBtn = function(self, type)
  if type == 1 then
    self._wtLowValueBtn:Select()
    self._wtMiddleValueBtn:Unselect()
    self._wtHighValueBtn:Unselect()
  elseif type == 2 then
    self._wtLowValueBtn:Unselect()
    self._wtMiddleValueBtn:Select()
    self._wtHighValueBtn:Unselect()
  else
    self._wtLowValueBtn:Unselect()
    self._wtMiddleValueBtn:Unselect()
    self._wtHighValueBtn:Select()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 721-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetImage]
StrategicSelectionSOLActionFile.SetImage = function(self, path)
  if self.group == 1 and not self.bSOLHighValue and not Server.GuideServer:IsNewPlayerMatchFinished() then
    self._wtBigImage:AsyncSetImagePath(Module.SandBoxMap.Config.GuideMapIcon[1], false)
    self:SetImageFX(Module.SandBoxMap.Config.GuideMapIcon[1])
    return
  end
  if not path or path == "" then
    local pointId = Module.SandBoxMap.Field:GetPointIdByGroup(self.group)
    local data = Module.SandBoxMap.Config.SolValuePointIdIcon[pointId]
    if data then
      local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
      path = data[matchMode.sub_mode]
    end
  end
  if path and path ~= "" then
    self._wtBigImage:AsyncSetImagePath(path, false)
    self:SetImageFX(path)
    self._wtBigImage:SelfHitTestInvisible()
    self._wtBigImageFx:SelfHitTestInvisible()
  else
    self._wtBigImage:Collapsed()
    self._wtBigImageFx:Collapsed()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 758-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetImageFX]
StrategicSelectionSOLActionFile.SetImageFX = function(self, imagePath)
  local imageAssetCache = Facade.UIManager.stubUIImageRes:TryGetResByPath(imagePath)
  if imageAssetCache == nil or not isvalid(imageAssetCache) then
    local function fOnImageLoadFinished(mapPath2ResIns)
      local _, asset = next(mapPath2ResIns)
      
      if asset and isvalid(asset) then
        local MatIns = self._wtBigImageFx:GetDynamicMaterial()
        if MatIns then
          MatIns:SetTextureParameterValue("Texture_Main", asset)
        end
      end
    end
    
    Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath, fOnImageLoadFinished)
  else
    local MatIns = self._wtBigImageFx:GetDynamicMaterial()
    if MatIns then
      MatIns:SetTextureParameterValue("Texture_Main", imageAssetCache)
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 780-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:GetTabPanel]
StrategicSelectionSOLActionFile.GetTabPanel = function(self)
  return self._wtTopPanel
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 784-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:GetFullPanel]
StrategicSelectionSOLActionFile.GetFullPanel = function(self)
  return self._wtFullCanvas
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 788-791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:BindConfirmEvent]
StrategicSelectionSOLActionFile.BindConfirmEvent = function(self, callback, caller)
  self.onConfirmClick = callback
  self.confirmCaller = caller
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 793-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetMapName]
StrategicSelectionSOLActionFile.SetMapName = function(self, bLocked, subMode, mapName, subTitle, diffculty, actionLevel, imagePath, bIsConfig)
  self._curSubMode = subMode
  self._bLocked = bLocked
  self._wtSOLDifficulty:SetTextStyle(bLocked, subMode ~= MatchSubMode.SOLPMC and subMode ~= MatchSubMode.SOLNight)
  self._wtSOLValueLimit:SetTextStyle(bLocked)
  self._wtSOLLevelLimit:SetTextStyle(bLocked)
  self._wtSOLExploreTime:SetTextStyle(bLocked)
  self:SetImage(imagePath)
  if bIsConfig then
    self._wtTitleText:SetText(mapName)
    if subMode ~= MatchSubMode.SOLPMC and subMode ~= MatchSubMode.SOLNight then
      self._wtSOLDifficulty:SetValue(diffculty)
    else
      self._wtSOLDifficulty:SetValue(StringUtil.SequentialFormat("<customstyle color=\"Color_Highlight02\">{0}</>", diffculty))
    end
  elseif self.bSOLHighValue == true then
    self._wtTitleText:SetText(string.format(Module.SandBoxMap.Config.Loc.SOLHighValueTitle, mapName))
    self._wtSOLDifficulty:SetValue(Module.SandBoxMap.Config.Loc.HardText)
  else
    self._wtTitleText:SetText(string.format(Module.SandBoxMap.Config.Loc.SOLLowValueTitle, mapName))
    self._wtSOLDifficulty:SetValue(StringUtil.SequentialFormat("<customstyle color=\"Color_Highlight02\">{0}</>", Module.SandBoxMap.Config.Loc.NormalText))
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 819-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnGamePadStartClicked]
StrategicSelectionSOLActionFile.OnGamePadStartClicked = function(self)
  loginfo("StrategicSelectionSOLActionFile:OnGamePadStartClicked")
  if self.needDownload then
    self:OnDownloadBtnClick()
  elseif self._bLocked then
    loginfo("StrategicSelectionSOLActionFile:OnGamePadStartClicked", self._lockTip)
    Module.CommonTips:ShowSimpleTip(self._lockTip)
  else
    self:OnConfirmBtnClicked()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 833-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnConfirmBtnClicked]
StrategicSelectionSOLActionFile.OnConfirmBtnClicked = function(self)
  loginfo("StrategicSelectionSOLActionFile:OnConfirmBtnClicked")
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SandBox_StartGame)
  SandBoxMapField.idleTime = 0
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    logerror("StrategicSelectionSOLActionFile:OnConfirmBtnClicked return by is started")
    return
  end
  if self._bIsBoss then
    if Server.TeamServer:IsMember() and not Server.GameModeServer:CheckSameMatchMode(Server.GameModeServer:GetMatchMode(), Module.SandBoxMap.Field:GetSelectedMatchMode()) then
      Module.CommonTips:ShowSimpleTip(Module.GameMode.Config.Loc.OnlyTeamLeaderCanChoseMode)
      return
    end
    if Server.TeamServer:IsMember() and Server.TeamServer:IsReady() then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
      return
    end
    if Server.RebornGrowthLineServer:IsPrerequestFinished() then
      if Server.TeamServer:IsInTeam() and Module.SandBoxMap.Field:GetBossType() == 1 then
        local bTeamHasBoss, bBossIsMe = Server.TeamServer:GetHeroPickInfoOfBossMode()
        if bTeamHasBoss and not bBossIsMe then
          Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.AlreadyPlayBossText)
          return
        end
      end
    elseif Module.SandBoxMap.Field:GetBossType() == 1 then
      local rebirthline = Server.RebornGrowthLineServer:FetchRebornQuestLine()
      if rebirthline then
        Module.Jump:JumpByID(Module.Quest.Config.QuestRebirthPrerequestJumpID, {
          rebirthline.rebirthLineId
        })
      else
        logerror("StrategicSelectionSOLActionFile:OnConfirmBtnClicked gettask failed")
        Module.RebornGrowthLine:ShowMainPanel()
      end
      return
    end
  end
  if not self._bIsBoss and Server.TeamServer:IsInTeam() and Server.TeamServer:IsCaptial() == false then
    logwarning("myId", Server.AccountServer:GetPlayerId())
    logwarning("captainId", Server.TeamServer:GetCapitalID())
    for k, v in pairs(Server.TeamServer:GetMembers()) do
      logwarning("allMemberId", v.PlayerID)
    end
    LuaGlobalEvents.evtServerShowTip:Invoke(Module.GameMode.Config.Loc.OnlyTeamLeaderCanChoseMode)
    return
  elseif Server.MatchServer:GetIsMatching() then
    LuaGlobalEvents.evtServerShowTip:Invoke(NSLOCTEXT("SandBoxMapModule", "Lua_SandBoxMapView_CantSwitch", "匹配中，不能选择地图"))
    return
  end
  if Module.SandBoxMap.Field.flagInGuideOnlyUnlockOneMap then
    local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.canSelectMap)
    if specGuideItemInfo then
      local bCanSelect = false
      local targetMatchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
      local mapId = targetMatchMode.map_id
      for _, matchModeId in ipairs(specGuideItemInfo) do
        if tonumber(matchModeId) == mapId then
          bCanSelect = true
          break
        end
      end
      if not bCanSelect then
        Module.CommonTips:ShowSimpleTip(Module.Guide.Config.Loc.onlyCanSelectOneMap)
        return
      end
    end
  end
  self:OnConfirmConversation()
  if self._bIsBoss then
    Server.GameModeServer:SetBossType(Module.SandBoxMap.Field:GetBossType())
    Module.Hero:UseHeroByBossType(self._bossType, Module.SandBoxMap.Field:GetBossType() == 1)
  end
  if not Server.TeamServer:IsMember() then
    Module.SandBoxMap.Field:SyncMultiTypeToServer()
  end
  Module.SandBoxMap.Config.evtSOLConfirmBtnClicked:Invoke()
  Module.SandBoxMap.Field:SetStartGame(true)
  self:PlayOutAnim()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 918-920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:ReturnMainView]
StrategicSelectionSOLActionFile.ReturnMainView = function(self)
  Module.SandBoxMap.Config.evtOnReturnMainViewClicked:Invoke()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 923-937.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:PlayFirstEnterAnim]
StrategicSelectionSOLActionFile.PlayFirstEnterAnim = function(self)
  loginfo("StrategicSelectionSOLActionFile:PlayFirstEnterAnim")
  self:StopAnim()
  self:Show(true, true)
  if self.isHighValue then
    self:PlayAnimation(self.type_0, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:PlayAnimation(self.type_0, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self:StartDrawLine()
  LuaTickController:Get():RegisterTick(self)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 939-941.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:PlayChangeAnim]
StrategicSelectionSOLActionFile.PlayChangeAnim = function(self)
  self:PlayAnimation(self.type_Change, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 943-955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:PlayOutAnim]
StrategicSelectionSOLActionFile.PlayOutAnim = function(self)
  loginfo("StrategicSelectionSOLActionFile:PlayOutAnim")
  LuaTickController:Get():RemoveTick(self)
  self:StopDrawLine()
  if self.bIsShow then
    self.bIsShow = false
    self:StopAnim()
    loginfo("StrategicSelectionSOLActionFile:PlayOutAnim WBP_StrategicSelection_SOL_ActionFile_out")
    self:PlayAnimation(self.WBP_StrategicSelection_SOL_ActionFile_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    self:_EnableNavigation(false)
    self:FocusPanel(false)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 957-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnAnimFinished]
StrategicSelectionSOLActionFile.OnAnimFinished = function(self, anim)
  loginfo("StrategicSelectionSOLActionFile:OnAnimFinished")
  if anim == self.WBP_StrategicSelection_SOL_ActionFile_out then
    loginfo("StrategicSelectionSOLActionFile:OnAnimFinished WBP_StrategicSelection_SOL_ActionFile_out")
    if Module.SandBoxMap.Field:CheckIsStartGame(false) then
      logerror("StrategicSelectionSOLActionFile:Startgame start")
      safecall(self.onConfirmClick, self.confirmCaller)
      logerror("StrategicSelectionSOLActionFile:Startgame end")
    end
    self:Hide(true, true)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 970-975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:Refresh]
StrategicSelectionSOLActionFile.Refresh = function(self, worldEntranceCfg, group)
  self.worldEntranceCfg = worldEntranceCfg
  self.group = group
  self.bIsShow = true
  self:_EnableNavigation(true)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 978-981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetBossType]
StrategicSelectionSOLActionFile.SetBossType = function(self, bossType)
  self._bossType = bossType
  self._wtBossItem:SetBossType(bossType)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 984-989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetHighValue]
StrategicSelectionSOLActionFile.SetHighValue = function(self, type)
  self.bSOLHighValue = not Module.SandBoxMap:CheckIsNormal(self._tabMode, type)
  self:SetDrawRedLine(self.bSOLHighValue)
  self:RefreshTabImage(type)
  self:SelectBtn(type)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 992-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetDrawRedLine]
StrategicSelectionSOLActionFile.SetDrawRedLine = function(self, bRed)
  self._bDrawRedLine = bRed
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 996-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetShowTab]
StrategicSelectionSOLActionFile.SetShowTab = function(self, showTab, bPlay)
  bPlay = setdefault(bPlay, false)
  self.showTab = showTab
  if showTab then
    self:SetType(0)
    self._wtTopPanel:SelfHitTestInvisible()
  else
    self:SetType(1)
    if bPlay then
      self._wtTopPanel:Collapsed()
    else
      self._wtTopPanel:SelfHitTestInvisible()
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1015-1103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshTabTitle]
StrategicSelectionSOLActionFile.RefreshTabTitle = function(self, mode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  self._tabMode = mode
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  self._bIsNight = bIsNight
  self._bIsFlood = bIsFlood
  self._bIsPoison = bIsPoison
  self._bIsBoss = bIsBoss
  if bIsBoss then
    self._wtBossPanel:SelfHitTestInvisible()
    self._wtBGEffectImage:Collapsed()
    self._wtSOLValueLimit:ShowInstruction(false)
  else
    self._wtBossPanel:Collapsed()
    self._wtBGEffectImage:SelfHitTestInvisible()
    self._wtSOLValueLimit:ShowInstruction(false)
  end
  local lowSubMode = MatchSubMode.SOLPMC
  local middleSubMode = MatchSubMode.HighYieldSOLPMC
  local highSubMode = MatchSubMode.ExtremeHighYieldSOLPMC
  if bIsNight then
    lowSubMode = MatchSubMode.SOLNight
    if Server.GameModeServer:CheckNightHasVeryHighMode(self.worldEntranceCfg.EntranceIdx) then
      middleSubMode = MatchSubMode.VeryHighYieldSOLNight
    else
      middleSubMode = MatchSubMode.HighYieldSOLNight
    end
    highSubMode = MatchSubMode.ExtremeHighYieldSOLNight
  elseif bIsFlood then
    lowSubMode = MatchSubMode.InvalidSubMode
    middleSubMode = MatchSubMode.HighYieldSOLFlood
    highSubMode = MatchSubMode.InvalidSubMode
  end
  self._wtLowValueBtn:SetSubMode(lowSubMode)
  self._wtMiddleValueBtn:SetSubMode(middleSubMode)
  self._wtHighValueBtn:SetSubMode(highSubMode)
  self._wtLowValueBtn:SetText(Module.GameMode:GetMatchSubModeName(lowSubMode, true))
  if bIsPoison then
    self._wtMiddleValueBtn:SetText(Module.SandBoxMap.Config.Loc.PoisonSubModeFullText)
  else
    self._wtMiddleValueBtn:SetText(Module.GameMode:GetMatchSubModeName(middleSubMode, true))
  end
  self._wtHighValueBtn:SetText(Module.GameMode:GetMatchSubModeName(highSubMode, true))
  local config = Module.SandBoxMap.Config
  local ESOLTabType = config.ESOLTabType
  if mode == config.ESOLTabType.LowOnly then
    self._wtLowValueBtn:Visible()
    self._wtMiddleValueBtn:Collapsed()
    self._wtHighValueBtn:Collapsed()
  elseif mode == config.ESOLTabType.MidOnly then
    self._wtLowValueBtn:Collapsed()
    self._wtMiddleValueBtn:Visible()
    self._wtHighValueBtn:Collapsed()
  elseif mode == config.ESOLTabType.HighOnly then
    self._wtLowValueBtn:Collapsed()
    self._wtMiddleValueBtn:Collapsed()
    self._wtHighValueBtn:Visible()
  elseif mode == config.ESOLTabType.LowAndMid then
    self._wtLowValueBtn:Visible()
    self._wtMiddleValueBtn:Visible()
    self._wtHighValueBtn:Collapsed()
  elseif mode == config.ESOLTabType.LowAndHigh then
    self._wtLowValueBtn:Visible()
    self._wtMiddleValueBtn:Collapsed()
    self._wtHighValueBtn:Visible()
  elseif mode == config.ESOLTabType.MidAndHigh then
    self._wtLowValueBtn:Collapsed()
    self._wtMiddleValueBtn:Visible()
    self._wtHighValueBtn:Visible()
  elseif mode == config.ESOLTabType.All then
    self._wtLowValueBtn:Visible()
    self._wtMiddleValueBtn:Visible()
    self._wtHighValueBtn:Visible()
  end
  if mode <= config.ESOLTabType.HighOnly then
    if self._wtLowValueBtnAction then
      self._wtLowValueBtnAction:Collapsed()
      self._wtHighValueBtnAction:Collapsed()
    end
  elseif self._wtLowValueBtnAction then
    self._wtLowValueBtnAction:SelfHitTestInvisible()
    self._wtHighValueBtnAction:SelfHitTestInvisible()
  end
  self:RefreshTabLockState()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1105-1134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshTabImage]
StrategicSelectionSOLActionFile.RefreshTabImage = function(self, type)
  local ESOLTabType = Module.SandBoxMap.Config.ESOLTabType
  if self._tabMode <= ESOLTabType.HighOnly then
    self:SetBg(0)
  elseif type == 1 then
    if self._tabMode == ESOLTabType.All then
      self:SetBg(6)
    elseif self._tabMode == ESOLTabType.LowAndMid then
      self:SetBg(1)
    elseif self._tabMode == ESOLTabType.LowAndHigh then
      self:SetBg(3)
    end
  elseif type == 2 then
    if self._tabMode == ESOLTabType.All then
      self:SetBg(5)
    elseif self._tabMode == ESOLTabType.LowAndMid then
      self:SetBg(2)
    elseif self._tabMode == ESOLTabType.MidAndHigh then
      self:SetBg(1)
    end
  elseif type == 3 then
    if self._tabMode == ESOLTabType.All then
      self:SetBg(4)
    else
      self:SetBg(3)
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1136-1140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshTabLockState]
StrategicSelectionSOLActionFile.RefreshTabLockState = function(self)
  self._wtLowValueBtn:SetIsLocked(SandBoxMapUtil.CheckTargetModeIsLocked(self.worldEntranceCfg, self._wtLowValueBtn:GetSubMode(), nil, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss))
  self._wtMiddleValueBtn:SetIsLocked(SandBoxMapUtil.CheckTargetModeIsLocked(self.worldEntranceCfg, self._wtMiddleValueBtn:GetSubMode(), nil, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss))
  self._wtHighValueBtn:SetIsLocked(SandBoxMapUtil.CheckTargetModeIsLocked(self.worldEntranceCfg, self._wtHighValueBtn:GetSubMode(), nil, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss))
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1142-1151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshBossState]
StrategicSelectionSOLActionFile.RefreshBossState = function(self)
  local bossType = Module.SandBoxMap.Field:GetBossType()
  if bossType == 1 then
    self._wtBossItem:SetSelect(true, not self._bLocked)
    self._wtBossItem1:SetSelect(false)
  else
    self._wtBossItem:SetSelect(false)
    self._wtBossItem1:SetSelect(true, not self._bLocked)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1153-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:StopAnim]
StrategicSelectionSOLActionFile.StopAnim = function(self)
  loginfo("StrategicSelectionSOLActionFile:StopAnim")
  if self:IsAnimationPlaying(self.type_0) then
    self:StopAnimation(self.type_0)
  end
  if self:IsAnimationPlaying(self.WBP_StrategicSelection_SOL_ActionFile_out) and not Module.SandBoxMap.Field:CheckIsStartGame(false) then
    self:StopAnimation(self.WBP_StrategicSelection_SOL_ActionFile_out)
  end
  if self:IsAnimationPlaying(self.type_Change) then
    self:StopAnimation(self.type_Change)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1167-1170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:DrawLine]
StrategicSelectionSOLActionFile.DrawLine = function(self, context, pointWiget)
  self._pointWiget = pointWiget
  self:PaintLine(context)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1172-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetDrawLineWidget]
StrategicSelectionSOLActionFile.SetDrawLineWidget = function(self, widget)
  self._cacheDrawLineWidget = widget
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1176-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:StartDrawLine]
StrategicSelectionSOLActionFile.StartDrawLine = function(self)
  self.allowDrawLine = true
  Module.SandBoxMap.Config.evtChangeInvalidate:Invoke(2)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1182-1185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:StopDrawLine]
StrategicSelectionSOLActionFile.StopDrawLine = function(self)
  self.allowDrawLine = false
  Module.SandBoxMap.Config.evtChangeInvalidate:Invoke(2)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1187-1228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:CalculateLine]
StrategicSelectionSOLActionFile.CalculateLine = function(self, context)
  if not self._pointWiget then
    return
  end
  local mainGeo = self._cacheDrawLineWidget:GetCachedGeometry()
  local relativeAbsPos = mainGeo:GetAbsolutePosition()
  local startWidgetGeom = self._pointWiget:GetCachedGeometry()
  local scale = startWidgetGeom.Scale
  local size = startWidgetGeom.Size
  size = size * 0.4 * 0.9
  local absStartLoc = USlateBlueprintLibrary.LocalToAbsolute(startWidgetGeom, FVector2D(0, 0))
  local startLoc = absStartLoc - relativeAbsPos
  startLoc = startLoc / scale + size
  local endWidgetGeom = self._wtFullCanvas:GetCachedGeometry()
  local absLoc = USlateBlueprintLibrary.LocalToAbsolute(endWidgetGeom, FVector2D(0, 0))
  local endLoc = absLoc - relativeAbsPos
  endLoc = endLoc / scale - FVector2D(20, -120)
  if self._bDrawRedLine then
    UWidgetBlueprintLibrary.DrawLine(context, startLoc, endLoc, ColorUtil.GetLinearColorByHex("#ee678b77"), true, 1)
  else
    UWidgetBlueprintLibrary.DrawLine(context, startLoc, endLoc, FLinearColor(1, 1, 1, 0.3), true, 1)
  end
  Module.SandBoxMap.Config.evtChangeInvalidate:Invoke(2)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1230-1244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:PaintLine]
StrategicSelectionSOLActionFile.PaintLine = function(self, context)
  if not self.allowDrawLine then
    return
  end
  self:CalculateLine(context)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1246-1283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:Update]
StrategicSelectionSOLActionFile.Update = function(self, dt)
  self:UpdateDownloadInfo(dt)
  if self.bUpdateCountTime then
    local delta = 0
    if self.bUpdateOpenTime then
      self:SetUnlockTimeText(self.multiType)
    elseif self.bUpdateCloseTime then
      delta = Server.GameModeServer:GetCloseTimeInfo(self.worldEntranceCfg.entranceIdx, self.subMode, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
      if 0 < delta then
        local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(delta)
        if 0 < day then
          self:SetUnlockTime(Module.SandBoxMap.Config.Loc.CloseTimeText .. string.format(Module.SandBoxMap.Config.Loc.UnlockTimeDayText, day, hour))
        elseif 0 < hour then
          self:SetUnlockTime(Module.SandBoxMap.Config.Loc.CloseTimeText .. string.format(Module.SandBoxMap.Config.Loc.UnlockTimeHourText, hour, min))
        elseif 0 < min then
          self:SetUnlockTime(Module.SandBoxMap.Config.Loc.CloseTimeText .. string.format(Module.SandBoxMap.Config.Loc.UnlockTimeMinuteText, min, sec))
        elseif 0 < sec then
          self:SetUnlockTime(Module.SandBoxMap.Config.Loc.CloseTimeText .. string.format(Module.SandBoxMap.Config.Loc.UnlockTimeSecondText, sec))
        else
          Server.GameModeServer:SendPrepareMapBoard()
        end
      else
        Server.GameModeServer:SendPrepareMapBoard()
      end
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1285-1288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:Reset]
StrategicSelectionSOLActionFile.Reset = function(self)
  self:StopAnim()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1290-1417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshOpentime]
StrategicSelectionSOLActionFile.RefreshOpentime = function(self, subMode, multiType)
  if self._bIsBoss then
    self._wtOpenTimeCanvas:Collapsed()
    return
  end
  local hasFullTime = true
  local openDayTime = ""
  local timeMode = Server.GameModeServer:GetTargetModeTimeLockType(self.worldEntranceCfg.entranceIdx, subMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  if timeMode == 0 then
    self._wtOpenTimeCanvas:Collapsed()
    return
  end
  if timeMode == 2 then
    self._wtOpenTimeCanvas:SelfHitTestInvisible()
    local startTime, endTime = Server.GameModeServer:GetLoopOpenTimeString(self.worldEntranceCfg.entranceIdx, subMode, multiType, "MMDDHHMM", self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
    self._wtOpenDayText:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, startTime, endTime))
    return
  end
  local startTime, endTime = Server.GameModeServer:GetFullUnlockTimeString(self.worldEntranceCfg.entranceIdx, subMode, multiType, "MMDD", self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  self._wtOpenDayText:SelfHitTestInvisible()
  if startTime == "" and endTime == "" then
    hasFullTime = false
  elseif startTime == "" then
    openDayTime = endTime
  elseif endTime == "" then
    openDayTime = startTime
  else
    openDayTime = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, startTime, endTime)
  end
  local hasWeekdayTime = true
  local weekDayTime = ""
  local unlockTime, bCloseTime = Server.GameModeServer:GetWeekdayUnlockTimeString(self.worldEntranceCfg.entranceIdx, subMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  if #unlockTime == 0 then
    local firstStr = Module.SandBoxMap.Config.Loc.WeekdayUnlockTimeText
    local secondStr
    if bCloseTime then
      secondStr = Module.SandBoxMap.Config.Loc.LockTimeText
    else
      hasWeekdayTime = false
      secondStr = Module.SandBoxMap.Config.Loc.UnlimitTimeText
    end
    local map = {firstStr = firstStr, secondStr = secondStr}
    weekDayTime = StringUtil.Key2StrFormat("{firstStr} {secondStr}", map)
  elseif #unlockTime == 1 then
    local timeStr
    if unlockTime[1].bSuperDay then
      timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SuperTimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    else
      timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    end
    local firstStr = Module.SandBoxMap.Config.Loc.WeekdayUnlockTimeText
    local map = {firstStr = firstStr, timeStr = timeStr}
    weekDayTime = StringUtil.Key2StrFormat("{firstStr} {timeStr}", map)
  else
    local timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    local timeStr1
    if unlockTime[2].bSuperDay then
      timeStr1 = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SuperTimeFormatText, unlockTime[2].openTime, unlockTime[2].closeTime)
    else
      timeStr1 = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[2].openTime, unlockTime[2].closeTime)
    end
    local firstStr = Module.SandBoxMap.Config.Loc.WeekdayUnlockTimeText
    local map = {
      firstStr = firstStr,
      timeStr = timeStr,
      timeStr1 = timeStr1
    }
    weekDayTime = StringUtil.Key2StrFormat("{firstStr} {timeStr}，{timeStr1}", map)
  end
  local hasWeekendTime = true
  local weekendtime = ""
  unlockTime, bCloseTime = Server.GameModeServer:GetWeekendUnlockTimeString(self.worldEntranceCfg.entranceIdx, subMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  if #unlockTime == 0 then
    local firstStr = Module.SandBoxMap.Config.Loc.WeekendUnlockTimeText
    local secondStr
    if bCloseTime then
      secondStr = Module.SandBoxMap.Config.Loc.LockTimeText
    else
      hasWeekendTime = false
      secondStr = Module.SandBoxMap.Config.Loc.UnlimitTimeText
    end
    local map = {firstStr = firstStr, secondStr = secondStr}
    weekendtime = StringUtil.Key2StrFormat("{firstStr} {secondStr}", map)
  elseif #unlockTime == 1 then
    local timeStr
    if unlockTime[1].bSuperDay then
      timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SuperTimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    else
      timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    end
    local firstStr = Module.SandBoxMap.Config.Loc.WeekendUnlockTimeText
    local map = {firstStr = firstStr, timeStr = timeStr}
    weekendtime = StringUtil.Key2StrFormat("{firstStr} {timeStr}", map)
  else
    local timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    local timeStr1
    if unlockTime[2].bSuperDay then
      timeStr1 = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SuperTimeFormatText, unlockTime[2].openTime, unlockTime[2].closeTime)
    else
      timeStr1 = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[2].openTime, unlockTime[2].closeTime)
    end
    local firstStr = Module.SandBoxMap.Config.Loc.WeekendUnlockTimeText
    local map = {
      firstStr = firstStr,
      timeStr = timeStr,
      timeStr1 = timeStr1
    }
    weekendtime = StringUtil.Key2StrFormat("{firstStr} {timeStr}，{timeStr1}", map)
  end
  if not hasFullTime and not hasWeekdayTime and not hasWeekendTime then
    self._wtOpenTimeCanvas:Collapsed()
  else
    self._wtOpenTimeCanvas:SelfHitTestInvisible()
    if openDayTime == "" then
      local map = {weekDayTime = weekDayTime, weekendtime = weekendtime}
      self._wtOpenDayText:SetText(StringUtil.Key2StrFormat("{weekDayTime}，{weekendtime}", map))
    else
      local map = {
        openDayTime = openDayTime,
        weekDayTime = weekDayTime,
        weekendtime = weekendtime
      }
      self._wtOpenDayText:SetText(StringUtil.Key2StrFormat("{openDayTime}，{weekDayTime}，{weekendtime}", map))
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1419-1444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetRewardInfo]
StrategicSelectionSOLActionFile.SetRewardInfo = function(self, detail, itemList, brickRateStr)
  if detail then
    self.detail = detail
  else
    self.detail = nil
  end
  local itemId
  if itemList and itemList ~= "" then
    local items = string.split(itemList, ",")
    itemId = tonumber(items[1])
  end
  if itemId then
    self.brickItemId = itemId
    self._wtJumpBrickBtn:Visible()
  else
    self._wtJumpBrickBtn:Collapsed()
  end
  brickRateStr = setdefault(brickRateStr, "")
  self._wtMandelBrickText:SetText(brickRateStr)
  if self._wtMandelBrickText.PlayAnim_ComputeTextBlock then
    self._wtMandelBrickText:PlayAnim_ComputeTextBlock()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1446-1506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshInfo]
StrategicSelectionSOLActionFile.RefreshInfo = function(self, bSOLHighValue, equipPrice, exploreTime, needLevel, addMemberType, costMoney, skuItemId, equipPriceMax)
  if equipPrice == 0 and equipPriceMax == 0 then
    self._wtSOLValueLimit:SetValue(Module.SandBoxMap.Config.Loc.NoLimitText)
  elseif equipPriceMax == 0 then
    self._wtSOLValueLimit:SetValue("<dfmrichtext type=\"img\" id=\"bindBankNote\"/>" .. MathUtil.GetNumberFormatStr(equipPrice))
  else
    self._wtSOLValueLimit:SetValue(string.format("<dfmrichtext type=\"img\" id=\"bindBankNote\"/>%s-%s", MathUtil.GetNumberFormatStr(equipPrice), MathUtil.GetNumberFormatStr(equipPriceMax)))
  end
  self._wtSOLMoneyCost:SetTextStyle(self._bLocked, false)
  if costMoney == 0 then
    self._wtSOLMoneyCost:SetValue(Module.SandBoxMap.Config.Loc.NoCostText)
    self._wtSOLMoneyCost:Collapsed()
  else
    self._wtSOLMoneyCost:SetValue("<dfmrichtext type=\"img\" id=\"bindBankNote\"/>" .. MathUtil.GetNumberFormatStr(costMoney))
    self._wtSOLMoneyCost:SelfHitTestInvisible()
    self._wtSOLMoneyCost:PlayLineAnim()
  end
  self._skuItemId = skuItemId
  if skuItemId == 0 then
    self._wtSOLSkuCost:Collapsed()
  else
    local item = ItemBase:NewIns(skuItemId, 1)
    self._skuPrice = item:GetSingleSellPrice()
    self._wtSOLSkuCost:SelfHitTestInvisible()
    self._wtSkuImage:AsyncSetImagePath(item.itemIconPath)
    local bAutoPurchaseSkuState = Module.SandBoxMap.Field:GetSkuAutoPurchaseState()
    self._wtSkuPurchaseCheckBox:SetIsChecked(bAutoPurchaseSkuState, false)
    if not Server.RebornGrowthLineServer:IsPrerequestFinished() and Module.SandBoxMap.Field:GetBossType() == 1 then
      self._wtSkuPurchaseCheckBox:SetCheckedState(ECheckBoxState.Undetermined)
    end
    self:PlayAnimation(self.WBP_StrategicSelection_SOL_actionFile_Refresh, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  if exploreTime == "" then
    self._wtSOLExploreTime:SetValue(Module.SandBoxMap.Config.Loc.NoLimitText)
  else
    self._wtSOLExploreTime:SetValue(exploreTime)
  end
  if needLevel and 0 < needLevel then
    self._wtSOLLevelLimit:SetValue(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.UnlockLevelText, needLevel))
  else
    self._wtSOLLevelLimit:SetValue(Module.SandBoxMap.Config.Loc.NoLimitText)
  end
  self:RefreshMultiPersonWidget()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1508-1544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshMultiPersonWidget]
StrategicSelectionSOLActionFile.RefreshMultiPersonWidget = function(self)
  self._bShowTeamChangeTip = false
  local multiPerson = Module.SandBoxMap.Field:GetSelectModeMultiPerson()
  self._MultiPersonState = multiPerson
  if Server.TeamServer:IsInTeamAndMultiPerson() then
    self._wtMutilPersonCheckBox:SetIsChecked(true, false)
    self:SetMutilPersonCanClick(false)
    return
  end
  if multiPerson == 3 then
    self._wtMutilPersonCheckBox:SetIsChecked(true, false)
    self:SetMutilPersonCanClick(false)
  elseif multiPerson == 1 then
    self._wtMutilPersonCheckBox:SetIsChecked(false, false)
    self:SetMutilPersonCanClick(false)
  else
    local selectMultiPerson = Module.SandBoxMap.Field:GetCachedMultiType()
    if selectMultiPerson == 0 then
      if Module.SandBoxMap.Field:GetMutilPerson() then
        self._wtMutilPersonCheckBox:SetIsChecked(true, false)
        Module.SandBoxMap.Field:SetMutilPerson(true)
      else
        self._wtMutilPersonCheckBox:SetIsChecked(false, false)
        Module.SandBoxMap.Field:SetMutilPerson(false)
      end
    elseif selectMultiPerson == 1 then
      self._wtMutilPersonCheckBox:SetIsChecked(false, false)
      Module.SandBoxMap.Field:SetMutilPerson(false)
    else
      self._wtMutilPersonCheckBox:SetIsChecked(true, false)
      Module.SandBoxMap.Field:SetMutilPerson(true)
    end
    self:SetMutilPersonCanClick(true)
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1546-1588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetMutilPersonCanClick]
StrategicSelectionSOLActionFile.SetMutilPersonCanClick = function(self, bCanClick)
  if bCanClick then
    self._wtMutilPersonCheckBox:Visible()
    self._wtMutilPersonBtn:Collapsed()
    self._wtMultiPersonPanel:SelfHitTestInvisible()
    self._wtSOLExploreTime:ShowLine(true)
  else
    local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
    if self._MultiPersonState == 0 or Server.GameModeServer:CheckShowMultiPersonBtn(matchMode and matchMode.match_mode_id or 0) then
      self._wtMutilPersonCheckBox:Collapsed()
      self._wtMutilPersonBtn:Visible()
      self._wtMultiPersonPanel:SelfHitTestInvisible()
      self._wtSOLExploreTime:ShowLine(true)
    else
      self._wtMutilPersonCheckBox:Collapsed()
      self._wtMutilPersonBtn:Collapsed()
      self._wtMultiPersonPanel:Collapsed()
      if IsHD() and self._SwitchTeamModeAction then
        self:RemoveInputActionBinding(self._SwitchTeamModeAction)
        self._SwitchTeamModeAction = nil
        Module.SandBoxMap:RemoveInputSummary("SwitchTeamMode")
        Module.SandBoxMap:UpdateInputSummary()
      end
      self._wtSOLExploreTime:ShowLine(false)
    end
    if self._wtMutilPersonCheckBox:GetIsChecked() then
      self._wtMutilPersonImage:AsyncSetImagePath(Module.SandBoxMap.Config.MutilPersonIcon.Mutil, false)
    else
      self._wtMutilPersonImage:AsyncSetImagePath(Module.SandBoxMap.Config.MutilPersonIcon.Single, false)
    end
  end
  Module.SandBoxMap.Field:SetMutilPersonCanChange(bCanClick)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1590-1674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_CheckLockState]
StrategicSelectionSOLActionFile.CheckLockState = function(self, worldEntranceCfg, subMode, multiType, needDownload)
  loginfo("StrategicSelectionSOLActionFile:_CheckLockState", "subMode", subMode, "multiType", multiType, "needDownload", needDownload)
  local state = Server.GameModeServer:GetTargetSubModeMultiPersonState(worldEntranceCfg.EntranceIdx, subMode, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  if state == 0 then
    if Module.SandBoxMap.Field:GetCachedMultiType() == 1 then
      multiType = 1
    else
      multiType = 3
    end
  else
    multiType = state
  end
  self.multiType = multiType
  self.worldEntranceCfg = worldEntranceCfg
  self.subMode = subMode
  self.bUpdateCountTime = false
  self.bUpdateOpenTime = false
  self.bUpdateCloseTime = false
  local bLocked = SandBoxMapUtil.CheckTargetModeIsLocked(worldEntranceCfg, subMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  self._bLocked = bLocked
  self._wtBossItem1:SetLocked(bLocked)
  if bLocked then
    self._wtBossItem:SetLocked(true)
    self._wtConfirmBtn:Collapsed()
    self._wtUnlockTipPanel:Visible()
    self._wtDownloadRoot:Collapsed()
    local level = SandBoxMapUtil.GetTargetPointUnlockLevel(worldEntranceCfg, subMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
    local lockReason = SandBoxMapUtil.GetTargetPointLockReason(worldEntranceCfg, subMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
    self._lockTip = ""
    if lockReason == MapBoardLockReason.MapLockByLevel then
      self._lockTip = string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, level)
      self._wtUnlockTipText:SetText(self._lockTip)
    elseif lockReason == MapBoardLockReason.MapLockByOpenTime then
      local startTime, endTime = Server.GameModeServer:GetUnlockTimeString(self.worldEntranceCfg.entranceIdx, self.subMode, self.multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
      if startTime == "" then
        self._lockTip = Module.SandBoxMap.Config.Loc.MapNotInOpenTime
        self._wtUnlockTipText:SetText(self._lockTip)
      else
        self:SetUnlockTimeText(multiType)
        self.bUpdateOpenTime = true
      end
    else
      self._lockTip = Module.SandBoxMap.Config.Loc.MapNotOpen
      self._wtUnlockTipText:SetText(self._lockTip)
    end
  else
    self._wtBossItem:SetLocked(not Server.RebornGrowthLineServer:IsPrerequestFinished())
    self:SetMutilPersonCanClick(Module.SandBoxMap.Field:GetMutilPersonCanChange())
    self:RefreshMultiPersonWidget()
    if Server.GameModeServer:CheckNeedUpdateCloseTime(self.worldEntranceCfg.EntranceIdx, self.subMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss) then
      self.bUpdateCloseTime = true
    end
    self:_CheckShowDownloadInfo()
    if needDownload then
      self:TryDownload()
    end
    if self.needDownload == true or worldEntranceCfg.GameRuleType == MatchGameRule.SafehouseGameRule then
      self._wtUnlockTipPanel:Collapsed()
      self._wtConfirmBtn:Collapsed()
    else
      self._wtConfirmBtn:Visible()
      self._wtUnlockTipPanel:Collapsed()
    end
    self:SetIconType(false)
    if self._bIsBoss and not Server.RebornGrowthLineServer:IsPrerequestFinished() and Module.SandBoxMap.Field:GetBossType() == 1 then
      self._wtConfirmText:SetText(Module.SandBoxMap.Config.Loc.UnlockBossText)
    else
      self._wtConfirmText:SetText(Module.SandBoxMap.Config.Loc.StartActionText)
      if self._bIsBoss and Module.SandBoxMap.Field:GetBossType() == 1 and Server.TeamServer:IsInTeam() then
        local bTeamHasBoss, bBossIsMe = Server.TeamServer:GetHeroPickInfoOfBossMode()
        if bTeamHasBoss and not bBossIsMe then
          self:SetIconType(true)
        end
      end
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1676-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetUnlockTime]
StrategicSelectionSOLActionFile.SetUnlockTime = function(self, time)
  self._lockTip = time
  self._wtUnlockTipText:SetText(time)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1681-1706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_CheckShowDownloadInfo]
StrategicSelectionSOLActionFile.CheckShowDownloadInfo = function(self)
  self.needDownload = false
  local matchMod = Module.SandBoxMap.Field:GetSelectedMatchMode()
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() and matchMod ~= nil then
    local mapid = matchMod.map_id
    local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(tostring(mapid))
    local bDownloaded = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(moduleName) == 1
    if bDownloaded == false then
      self.needDownload = true
      self.ModuleKey = moduleName
      self.bNeedUpdateDownload = true
      self:RefreshDownloadState()
    else
      self.ModuleKey = nil
      self.bNeedUpdateDownload = false
      Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Finished)
    end
  end
  if self.needDownload == true then
    self._wtDownloadRoot:Visible()
  else
    self._wtDownloadRoot:Collapsed()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1708-1744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnDownloadBtnClick]
StrategicSelectionSOLActionFile.OnDownloadBtnClick = function(self)
  loginfo("StrategicSelectionSOLActionFile:OnDownloadBtnClick")
  if self._bAlreadyClickDownload then
    return
  end
  loginfo("StrategicSelectionSOLActionFile:OnDownloadBtnClick 1")
  self._bAlreadyClickDownload = true

  local function fClickCallback()
    if isvalid(self) then
      self._bAlreadyClickDownload = false
    end
  end

  Timer.DelayCall(0.2, fClickCallback)
  Module.SandBoxMap.Config.evtOnStrategicSelectionMapDownloadBtnClicked:Invoke()
  loginfo("StrategicSelectionSOLActionFile:OnDownloadBtnClick 2")
  local bDownloaded = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(self.ModuleKey) == 1
  if bDownloaded == true then
    self.bNeedUpdateDownload = false
    self._wtDownloadRoot:Collapsed()
    return
  end
  loginfo("StrategicSelectionSOLActionFile:OnDownloadBtnClick 3")
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  if isDownloading == true then
    Module.ExpansionPackCoordinator:PauseByModuleName(self.ModuleKey)
    LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 2, 2)
  else
    Module.ExpansionPackCoordinator:DownloadByModuleName(self.ModuleKey)
    LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 1, 2)
  end
  self:RefreshDownloadState()
  Module.SandBoxMap.Config.evtMapDownloadStateMaybeChanged:Invoke()
  Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Start)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1746-1768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:TryDownload]
StrategicSelectionSOLActionFile.TryDownload = function(self)
  loginfo("StrategicSelectionSOLActionFile:TryDownload")
  local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
  if matchMode then
    local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(matchMode.map_id)
    if moduleName then
      if Module.ExpansionPackCoordinator:GetModuleStateByModuleName(moduleName) ~= 1 and not Module.ExpansionPackCoordinator:IsDownloadingByModuleName(moduleName) then
        Module.ExpansionPackCoordinator:DownloadByModuleName(moduleName)
        self.ModuleKey = moduleName
        self.bNeedUpdateDownload = true
        self:RefreshDownloadState()
        Module.SandBoxMap.Config.evtMapDownloadStateMaybeChanged:Invoke()
        LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 1, 2)
      end
    else
      logerror("StrategicSelectionSOLActionFile:TryDownload, moduleName is nil!!!")
    end
  else
    logerror("StrategicSelectionSOLActionFile:TryDownload, matchMode is nil!!!")
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1770-1781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:UpdateDownloadInfo]
StrategicSelectionSOLActionFile.UpdateDownloadInfo = function(self, dt)
  if self.bNeedUpdateDownload == false then
    return
  end
  self.tickTime = self.tickTime + dt
  if self.tickTime > 0.5 then
    self.tickTime = 0
    self:RefreshDownloadState()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1783-1830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:RefreshDownloadState]
StrategicSelectionSOLActionFile.RefreshDownloadState = function(self)
  if self.ModuleKey == nil then
    self.bNeedUpdateDownload = false
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Finished)
    return
  end
  local bDownloaded = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(self.ModuleKey) == 1
  if bDownloaded == true then
    self.bNeedUpdateDownload = false
    self._wtDownloadRoot:Collapsed()
    self:_CheckLockState(self.worldEntranceCfg, self.subMode, self.multiType)
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Finished)
    return
  end
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  local isWaiting = Module.ExpansionPackCoordinator:IsWaitingByModuleName(self.ModuleKey)
  if isDownloading then
    self._wtDownloadRoot:SetCppValue("Type", 1)
    self._wtDownloadRoot:Set_Type()
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Downloading)
  elseif isWaiting then
    self._wtDownloadRoot:SetCppValue("Type", 2)
    self._wtDownloadRoot:Set_Type()
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Waiting)
  else
    self._wtDownloadRoot:SetCppValue("Type", 0)
    self._wtDownloadRoot:Set_Type()
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.None)
  end
  local downloadInfo = Module.ExpansionPackCoordinator:GetDownloadProgressInfoByModuleName(self.ModuleKey)
  if downloadInfo then
    self._wtDownloadProgressBar:SetPercent(downloadInfo.PercentValue and downloadInfo.PercentValue / 100 or 0)
  end
  if Module.ExpansionPackCoordinator:IsInitiatingInstallByModuleName(self.ModuleKey) then
    self._wtDownloadInfo:SetText(Module.ExpansionPackCoordinator.Config.Loc.ExpansionPackInitiatingInstall)
  else
    local remainderSize = Module.ExpansionPackCoordinator:GetRemainderSizeByModuleName(self.ModuleKey)
    if remainderSize then
      self._wtDownloadInfo:SetText(string.format("%.1fMB", remainderSize / LiteDownloadMBNum))
    else
      self._wtDownloadInfo:SetText(Module.ExpansionPackCoordinator.Config.Loc.ExpansionPackClickToInstall)
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1832-1860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnConfirmConversation]
StrategicSelectionSOLActionFile.OnConfirmConversation = function(self)
  local _data = Server.SettlementServer:GetCachedSOLData()
  local _solTimestamp = _data and _data:Timestamp()
  if Server.SettlementServer:GetSettlementMatchInfo() == nil or _solTimestamp == nil or os.time() - _solTimestamp > 300 then
    if self.bSOLHighValue == true then
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 6)
    else
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 5)
    end
    return
  end
  local mapId = SandBoxMapField:GetSelectedMatchMode().map_id
  local prevMapId = Server.SettlementServer:GetSettlementMatchInfo().map_id
  local timePassed = os.time() - _solTimestamp
  if timePassed < 300 and mapId == prevMapId then
    Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 1)
  elseif timePassed < 300 then
    if string.sub(tostring(mapId), 1, 2) == string.sub(tostring(prevMapId), 1, 2) then
      if string.sub(tostring(mapId), 3, 4) > string.sub(tostring(prevMapId), 3, 4) then
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 2)
      else
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 3)
      end
    else
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 4)
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1862-1884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:SetUnlockTimeText]
StrategicSelectionSOLActionFile.SetUnlockTimeText = function(self, multiType)
  local delta = Server.GameModeServer:GetUnlockTimeInfo(self.worldEntranceCfg.entranceIdx, self.subMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  if 0 < delta then
    local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(delta)
    if 0 < day then
      self:SetUnlockTime(string.format(Module.SandBoxMap.Config.Loc.UnlockTimeDayText, day, hour))
    elseif 0 < hour then
      self:SetUnlockTime(string.format(Module.SandBoxMap.Config.Loc.UnlockTimeHourText, hour))
    elseif 0 < min then
      self:SetUnlockTime(string.format(Module.SandBoxMap.Config.Loc.UnlockTimeMinuteText, min))
      self.bUpdateCountTime = true
      self.bUpdateOpenTime = true
    elseif 0 < sec then
      self:SetUnlockTime(string.format(Module.SandBoxMap.Config.Loc.UnlockTimeSecondText, sec))
      self.bUpdateCountTime = true
      self.bUpdateOpenTime = true
    else
      Server.GameModeServer:SendPrepareMapBoard()
    end
  else
    Server.GameModeServer:SendPrepareMapBoard()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1886-1891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:OnMapBoardInfoUpdated]
StrategicSelectionSOLActionFile.OnMapBoardInfoUpdated = function(self)
  loginfo("StrategicSelectionSOLActionFile:OnMapBoardInfoUpdated()")
  self:_CheckLockState(self.worldEntranceCfg, self.subMode, self.multiType)
  self:RefreshTabLockState()
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1894-1914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_EnableNavigation]
StrategicSelectionSOLActionFile.EnableNavigation = function(self, bEnable)
  if not IsHD() then
    return
  end
  loginfo("StrategicSelectionSOLActionFile:_EnableNavigation", bEnable)
  if bEnable then
  else
    if self._SwitchTeamModeAction then
      self:RemoveInputActionBinding(self._SwitchTeamModeAction)
      Module.SandBoxMap:RemoveInputSummary("SwitchTeamMode")
      self._SwitchTeamModeAction = nil
    end
    if self._AutoPurchaseSkuAction then
      self:RemoveHoldInputActionBinding(self._AutoPurchaseSkuAction)
      self._AutoPurchaseSkuAction = nil
      Module.SandBoxMap:RemoveInputSummary("AutoPurchaseSku")
    end
    Module.SandBoxMap:UpdateInputSummary()
  end
  self:_EnableGamepadInput(bEnable)
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1916-1967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:FocusPanel]
StrategicSelectionSOLActionFile.FocusPanel = function(self, bFocus)
  if not IsHD() then
    return
  end
  loginfo("StrategicSelectionSOLActionFile:FocusPanel", bFocus)
  if bFocus then
    self._rootNavGroup = WidgetUtil.RegisterNavigationGroup(self, self, "Hittest")
    if self._rootNavGroup then
      self._rootNavGroup:MarkIsStackControlGroup()
    end
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtJumpBrickBtn, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self._wtJumpBrickBtn)
    end
    self._wtNavGroup2 = WidgetUtil.RegisterNavigationGroup(self._wtBossPanel, self, "Hittest")
    if self._wtNavGroup2 then
      self._wtNavGroup2:AddNavWidgetToArray(self._wtCommonCheckInstruction)
      self._wtNavGroup2:AddNavWidgetToArray(self._wtBossItem)
      self._wtNavGroup2:AddNavWidgetToArray(self._wtBossItem1)
    end
    self._wtNavGroup1 = WidgetUtil.RegisterNavigationGroup(self._wtBottomPanel, self, "Hittest")
    if self._wtNavGroup1 then
      self._wtNavGroup1:AddNavWidgetToArray(self._wtSkuPurchaseCheckBox)
      self._wtNavGroup1:AddNavWidgetToArray(self._wtSkuPurchaseInstruction)
      self._wtNavGroup1:AddNavWidgetToArray(self._wtMutilPersonCheckBox)
      self._wtNavGroup1:AddNavWidgetToArray(self._wtMutilPersonBtn)
      self._wtNavGroup1:AddNavWidgetToArray(self._wtConfirmBtn)
      self._wtNavGroup1:AddNavWidgetToArray(self._wtDownloadBtn)
    end
    if self._bLocked then
      WidgetUtil.SetUserFocusToWidget(self._wtJumpBrickBtn, true)
    elseif self.needDownload then
      WidgetUtil.SetUserFocusToWidget(self._wtDownloadBtn, true)
    else
      WidgetUtil.SetUserFocusToWidget(self._wtConfirmBtn, true)
    end
    WidgetUtil.BuildGroupTree(self)
  elseif self._wtNavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
    self._wtNavGroup1 = nil
    self._wtNavGroup2 = nil
    self._rootNavGroup = nil
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 1969-2041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:_EnableGamepadInput]
StrategicSelectionSOLActionFile.EnableGamepadInput = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._ToggleLowValueAction then
      self._ToggleLowValueAction = self:AddInputActionBinding("ToggleLowValueAction_Gamepad", EInputEvent.IE_Pressed, self.OnPrevModeClicked, self, EDisplayInputActionPriority.UI_Stack)
    end
    if not self._ToggleHighValueAction then
      self._ToggleHighValueAction = self:AddInputActionBinding("ToggleHighValueAction_Gamepad", EInputEvent.IE_Pressed, self.OnNextModeClicked, self, EDisplayInputActionPriority.UI_Stack)
    end
  else
    if self._ToggleLowValueAction then
      self:RemoveInputActionBinding(self._ToggleLowValueAction)
      self._ToggleLowValueAction = nil
    end
    if self._ToggleHighValueAction then
      self:RemoveInputActionBinding(self._ToggleHighValueAction)
      self._ToggleHighValueAction = nil
    end
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 2043-2050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:CheckBoxSelfClick]
StrategicSelectionSOLActionFile.CheckBoxSelfClick = function(self)
  if not IsHD() then
    return
  end
  if self._wtMutilPersonCheckBox then
    self._wtMutilPersonCheckBox:SelfClick()
  end
end

-- Original source @StrategicSelectionSOLActionFile.lua, lines 2052-2067.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFile][string:ShowTip]
StrategicSelectionSOLActionFile.ShowTip = function(self)
  if not IsHD() then
    return
  end
  self._tipCount = self._tipCount or 0
  self._tipCount = self._tipCount + 1
  if self._tipCount == 1 then
    self:_OnCheckStateChanged(true)
  elseif self._tipCount == 2 then
    self:_OnCheckStateChanged(false)
    self._wtSOLValueLimit:ShowTip()
  else
    self._tipCount = 0
    self._wtSOLValueLimit:ClearTip()
  end
end

return StrategicSelectionSOLActionFile
