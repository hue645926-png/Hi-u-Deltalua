-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.CommonTipsModule
-- Debug sources: @CommonTipsModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsModule = {}

-- Original source @CommonTipsModule.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:Ctor]
CommonTipsModule.Ctor = function(self)
end

-- Original source @CommonTipsModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:OnInitModule]
CommonTipsModule.OnInitModule = function(self)
  CommonTipsLogic.AddEventListener()
end

-- Original source @CommonTipsModule.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:OnDestroyModule]
CommonTipsModule.OnDestroyModule = function(self)
  CommonTipsLogic.RemoveEventListener()
end

-- Original source @CommonTipsModule.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:OnGameFlowChangeLeave]
CommonTipsModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  CommonTipsLogic.DoCommonPopTipClose()
end

-- Original source @CommonTipsModule.lua, lines 37-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:CreateCommonPanelUI]
CommonTipsModule.CreateCommonPanelUI = function(self, msg, hopeType)
  if hopeType == 2 then
    local function confirmHandle()
      local var
      
      loginfo("QuitGameTips")
      local UICacheList = {
        UIUtil.CreateCacheInfo(UIName2ID.LoginInterface)
      }
      UIManager:BatchShowStackUI(UICacheList)
      Facade.UIManager:CloseUI(self)
      Facade.ProtoManager:TryDisConnectServer(true)
    end
    
    Module.CommonTips:ShowConfirmWindow(msg, confirmHandle, confirmHandle, Module.VersionUpdate.Config.Loc.UpdateConfirmWindowConfirm, "-1")
  else
    Module.CommonTips:ShowConfirmWindow(msg, nil, nil, Module.VersionUpdate.Config.Loc.UpdateConfirmWindowConfirm, "-1")
  end
end

-- Original source @CommonTipsModule.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:OnLoadingLogin2Frontend]
CommonTipsModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  CommonTipsLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @CommonTipsModule.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:OnLoadingGame2Frontend]
CommonTipsModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  CommonTipsLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @CommonTipsModule.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:OnLoadingFrontend2Game]
CommonTipsModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  CommonTipsLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @CommonTipsModule.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowSimpleTip]
CommonTipsModule.ShowSimpleTip = function(self, text, duration, bPositive, bDFMShow, bDFHDShow)
  CommonTipsLogic.DoCommonPopTipShow(text, duration, bPositive, bDFMShow, bDFHDShow)
end

-- Original source @CommonTipsModule.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:HideActiveTips]
CommonTipsModule.HideActiveTips = function(self)
  CommonTipsLogic.HideActiveTips()
end

-- Original source @CommonTipsModule.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowTipWithGrid]
CommonTipsModule.ShowTipWithGrid = function(self, text, duration, length, width, bPositive, bDFMShow, bDFHDShow)
  CommonTipsLogic.DoCommonPopTipShowWithGrid(text, duration, true, length, width, bPositive, bDFMShow, bDFHDShow)
end

-- Original source @CommonTipsModule.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:CloseSimpleTip]
CommonTipsModule.CloseSimpleTip = function(self)
  CommonTipsLogic.DoCommonPopTipClose()
end

-- Original source @CommonTipsModule.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:AssignNextTipType_HD]
CommonTipsModule.AssignNextTipType_HD = function(self, bPopTips, bPopCenter)
  CommonTipsLogic.AssignNextTipType_HD(bPopTips, bPopCenter)
end

-- Original source @CommonTipsModule.lua, lines 103-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowStrongTip]
CommonTipsModule.ShowStrongTip = function(self, text, caller, bCloseByCaller, delayTime, delayCheckFunc)
  local function fShowFunc()
    if not caller or hasdestroy(caller) then
      logwarning("CommonTipsModule:ShowStrongTip caller is nil!!!")
      
      return
    end
    if delayCheckFunc ~= nil and not delayCheckFunc then
      logwarning("CommonTipsModule:ShowStrongTip delayCheckFunc is nil or delayCheckFunc return false")
      return
    end
    bCloseByCaller = setdefault(bCloseByCaller, true)
    Module.CommonTips.Field:CheckAndClearStrongTipHandle()
    local strongTipText = Module.CommonTips.Field:GetStrongTipText() or ""
    local strongTipHandle = CommonTipsLogic.DoCommonStrongPopTipShow(strongTipText, caller, bCloseByCaller)
    Module.CommonTips.Field:SetStrongTipHandle(strongTipHandle)
  end

  Module.CommonTips.Field:SetStrongTipText(text)
  if delayTime then
    Timer.DelayCall(delayTime, fShowFunc, self)
  else
    fShowFunc()
  end
end

-- Original source @CommonTipsModule.lua, lines 128-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ModifyStrongTipText]
CommonTipsModule.ModifyStrongTipText = function(self, text)
  Module.CommonTips.Field:SetStrongTipText(text)
  local strongTipHandle = Module.CommonTips.Field:GetStrongTipHandle()
  if strongTipHandle then
    local uiIns = strongTipHandle:GetUIIns()
    uiIns:SetContentText(text)
    uiIns:StopAllAnimations()
    uiIns:PlayAnimation(uiIns.WBP_CommonStrongPopTips_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @CommonTipsModule.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:CloseStrongTip]
CommonTipsModule.CloseStrongTip = function(self)
  CommonTipsLogic.DoCommonStrongPopTipClose()
end

-- Original source @CommonTipsModule.lua, lines 156-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowConfirmWindow]
CommonTipsModule.ShowConfirmWindow = function(self, text, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, checkBoxText, fFinishCallback, bIsRecharge, detailText)
  logerror("ShowConfirmWindow:", text)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, fFinishCallback, nil, text, nil, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, checkBoxText, nil, nil, bIsRecharge, nil, detailText)
end

-- Original source @CommonTipsModule.lua, lines 201-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowConfirmWindowWithNotice]
CommonTipsModule.ShowConfirmWindowWithNotice = function(self, text, noticeText, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound)
  logerror("ShowConfirmWindowWithNotice:", text)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, nil, nil, text, noticeText, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound)
end

-- Original source @CommonTipsModule.lua, lines 226-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowConfirmWindowWithSingleBtn]
CommonTipsModule.ShowConfirmWindowWithSingleBtn = function(self, text, confirmHandle, confirmText, confirmSound, ignoreGc, bIsBlock)
  logerror("ShowConfirmWindowWithSingleBtn:", text)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, nil, nil, text, nil, confirmHandle, nil, "-1", confirmText, confirmSound, nil, nil, nil, ignoreGc, bIsBlock)
end

-- Original source @CommonTipsModule.lua, lines 253-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowConfirmWindowWithSingleBtnAlwaysCallback]
CommonTipsModule.ShowConfirmWindowWithSingleBtnAlwaysCallback = function(self, text, confirmHandle, confirmText, confirmSound, ignoreGc)
  logerror("ShowConfirmWindowWithSingleBtnAlwaysCallback:", text)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, nil, nil, text, nil, confirmHandle, confirmHandle, "-1", confirmText, confirmSound, nil, nil, nil, ignoreGc)
end

-- Original source @CommonTipsModule.lua, lines 278-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowConfirmWindowByCpp]
CommonTipsModule.ShowConfirmWindowByCpp = function(self, text, obj, confirmFuncName, cancelFuncName, cancelText, confirmText, confirmSound)
  local function confirmHandle(...)
    obj[confirmFuncName](...)
  end

  local function cancelHandle(...)
    obj[cancelFuncName](...)
  end

  logerror("ShowConfirmWindowByCpp:", text)
  Module.CommonTips:ShowConfirmWindow(text, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound)
end

-- Original source @CommonTipsModule.lua, lines 312-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowConfirmBasicWindow]
CommonTipsModule.ShowConfirmBasicWindow = function(self, text, confirmHandle, cancelHandle, cancelText, confirmText, onlyConfirmBtn)
  logerror("ShowConfirmBasicWindow:", text)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmBasicWindows, nil, nil, text, confirmHandle, cancelHandle, cancelText, confirmText, onlyConfirmBtn)
end

-- Original source @CommonTipsModule.lua, lines 341-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowConfirmItemsWindow]
CommonTipsModule.ShowConfirmItemsWindow = function(self, text, confirmHandle, cancelHandle, cancelText, confirmText, itemIdNumList, bNeedClose)
  Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmItemsWindow, nil, nil, text, confirmHandle, cancelHandle, cancelText, confirmText, itemIdNumList, bNeedClose)
end

-- Original source @CommonTipsModule.lua, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowNetworkLoading]
CommonTipsModule.ShowNetworkLoading = function(self, bShow, delay)
  CommonTipsLogic.NetworkLoading(bShow, delay)
end

-- Original source @CommonTipsModule.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowDelayWindow]
CommonTipsModule.ShowDelayWindow = function(self, delay)
  CommonTipsLogic.DelayWindow(delay)
end

-- Original source @CommonTipsModule.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:CloseDelayWindow]
CommonTipsModule.CloseDelayWindow = function(self)
  CommonTipsLogic.CloseDelayWindow()
end

-- Original source @CommonTipsModule.lua, lines 382-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:GetErrCode2String]
CommonTipsModule.GetErrCode2String = function(self, errorCode)
  return self.Field:GetErrCode2String(errorCode)
end

-- Original source @CommonTipsModule.lua, lines 392-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowDescriptionWindow]
CommonTipsModule.ShowDescriptionWindow = function(self, parentWidget, title, content, dataList, alignWidget, subtitle, bAlignBorder, loadCallBack, bSourceOrUsePlace)
  return CommonTipsLogic.ShowDescriptionWindow(parentWidget, title, subtitle, content, dataList, alignWidget, bAlignBorder, loadCallBack, bSourceOrUsePlace)
end

-- Original source @CommonTipsModule.lua, lines 396-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:CloseDescriptionWindow]
CommonTipsModule.CloseDescriptionWindow = function(self)
  CommonTipsLogic.CloseDescriptionWindow()
end

-- Original source @CommonTipsModule.lua, lines 400-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowReplayPurchaseView]
CommonTipsModule.ShowReplayPurchaseView = function(self, Desc, StartTimestamp, TimeLimit, PurchaseConfirmTips, GiveupConfirmTips, OnGiveupReplyDelegate, OnConfirmReplayDelegate)
  CommonTipsLogic.ShowReplayPurchaseView(Desc, StartTimestamp, TimeLimit, PurchaseConfirmTips, GiveupConfirmTips, OnGiveupReplyDelegate, OnConfirmReplayDelegate)
end

-- Original source @CommonTipsModule.lua, lines 408-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowCommonMessagesView]
CommonTipsModule.ShowCommonMessagesView = function(self, parentWidget, datas, alignWidget)
  return CommonTipsLogic.ShowCommonMessagesView(parentWidget, datas, alignWidget)
end

-- Original source @CommonTipsModule.lua, lines 412-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowCommonMessageWithAnchor]
CommonTipsModule.ShowCommonMessageWithAnchor = function(self, content, tipsAnchor)
  return CommonTipsLogic.ShowCommonMessageWithAnchor(content, tipsAnchor)
end

-- Original source @CommonTipsModule.lua, lines 416-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowCommonMessagesWithAnchor]
CommonTipsModule.ShowCommonMessagesWithAnchor = function(self, datas, tipsAnchor)
  return CommonTipsLogic.ShowCommonMessagesWithAnchor(datas, tipsAnchor)
end

-- Original source @CommonTipsModule.lua, lines 420-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowCommonLoadTipsWithAnchor]
CommonTipsModule.ShowCommonLoadTipsWithAnchor = function(self, tipsAnchor)
  return CommonTipsLogic.ShowCommonLoadTipsWithAnchor(tipsAnchor)
end

-- Original source @CommonTipsModule.lua, lines 424-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:RemoveCommonMessageWithAnchor]
CommonTipsModule.RemoveCommonMessageWithAnchor = function(self, handle, tipsAnchor)
  return CommonTipsLogic.RemoveCommonMessageWithAnchor(handle, tipsAnchor)
end

-- Original source @CommonTipsModule.lua, lines 428-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowTipsFromTemplate]
CommonTipsModule.ShowTipsFromTemplate = function(self, tipsAnchor)
  return CommonTipsLogic.ShowTipsFromTemplate(tipsAnchor)
end

-- Original source @CommonTipsModule.lua, lines 432-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:RemoveTipsFromTemplate]
CommonTipsModule.RemoveTipsFromTemplate = function(self, handle, tipsAnchor)
  CommonTipsLogic.RemoveTipsFromTemplate(handle, tipsAnchor)
end

-- Original source @CommonTipsModule.lua, lines 436-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowAssembledTips]
CommonTipsModule.ShowAssembledTips = function(self, contents, tipsAnchor, maxDesiredWidth, loadCallBack)
  return CommonTipsLogic.ShowAssembledTips(contents, tipsAnchor, maxDesiredWidth, loadCallBack)
end

-- Original source @CommonTipsModule.lua, lines 440-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:RemoveAssembledTips]
CommonTipsModule.RemoveAssembledTips = function(self, handle, tipsAnchor)
  CommonTipsLogic.RemoveAssembledTips(handle, tipsAnchor)
end

-- Original source @CommonTipsModule.lua, lines 444-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:CloseReplayPurchaseView]
CommonTipsModule.CloseReplayPurchaseView = function(self)
  if self.Field.purchaseReplayView then
    self.Field.purchaseReplayView:CloseView()
  end
end

-- Original source @CommonTipsModule.lua, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowTimeAssembledTips]
CommonTipsModule.ShowTimeAssembledTips = function(self, contents, tipsAnchor, callback, maxDesiredWidth)
  return CommonTipsLogic.ShowTimeAssembledTips(contents, tipsAnchor, callback, maxDesiredWidth)
end

-- Original source @CommonTipsModule.lua, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:RemoveTimeAssembledTips]
CommonTipsModule.RemoveTimeAssembledTips = function(self, handle, tipsAnchor)
  CommonTipsLogic.RemoveTimeAssembledTips(handle, tipsAnchor)
end

-- Original source @CommonTipsModule.lua, lines 471-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowAddDecSliderConfirmWindow]
CommonTipsModule.ShowAddDecSliderConfirmWindow = function(self, text, numText, defaultNum, maxNum, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmAddDecSliderWindows, nil, nil, text, numText, defaultNum, maxNum, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound)
end

-- Original source @CommonTipsModule.lua, lines 501-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowReconnectConfirmWindow]
CommonTipsModule.ShowReconnectConfirmWindow = function(self, text, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, checkBoxText, bSkipExcute)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, nil, nil, text, nil, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, checkBoxText, nil, nil, bSkipExcute)
end

-- Original source @CommonTipsModule.lua, lines 583-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowCommonRulePop]
CommonTipsModule.ShowCommonRulePop = function(self, tabInfos, title)
  return Facade.UIManager:AsyncShowUI(UIName2ID.CommonRulePop, nil, nil, tabInfos, title)
end

-- Original source @CommonTipsModule.lua, lines 605-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowCommonHistoryMessagePop]
CommonTipsModule.ShowCommonHistoryMessagePop = function(self, title, historyInfos, bShowMaxHistoryTips, maxShowHistoryCount)
  return Facade.UIManager:AsyncShowUI(UIName2ID.CommonHistoryMessagePop, nil, nil, title, historyInfos, bShowMaxHistoryTips, maxShowHistoryCount)
end

-- Original source @CommonTipsModule.lua, lines 630-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsModule][string:ShowCommonRewardsOverview]
CommonTipsModule.ShowCommonRewardsOverview = function(self, curLevel, receivedLevel, level2RewardIdsMap, fClickCallback, title, desc, tips)
  return Facade.UIManager:AsyncShowUI(UIName2ID.CommonRewardsOverview, nil, nil, curLevel, receivedLevel, level2RewardIdsMap, fClickCallback, title, desc, tips)
end

return CommonTipsModule
