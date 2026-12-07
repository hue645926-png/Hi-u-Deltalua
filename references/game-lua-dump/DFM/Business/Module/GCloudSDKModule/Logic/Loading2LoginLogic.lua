-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic
-- Debug sources: @Loading2LoginLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Loading2LoginLogic = {}

-- Original source @Loading2LoginLogic.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:GetSDKManager]
Loading2LoginLogic.GetSDKManager = function()
  return UGameSDKManager.Get(GetGameInstance())
end

-- Original source @Loading2LoginLogic.lua, lines 27-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:GetLoadingPanel]
Loading2LoginLogic.GetLoadingPanel = function()
  if cachedLoaingPanel and isvalid(cachedLoaingPanel) then
    return cachedLoaingPanel
  end
  local gameSDKManager = Loading2LoginLogic.GetSDKManager()
  if gameSDKManager and gameSDKManager.GetDefaultBackground then
    cachedLoaingPanel = gameSDKManager:GetDefaultBackground()
    if not cachedLoaingPanel and bEnableDebugMode then
      logerror("gameSDKManager:ShowDefaultBackground()\n" .. debug.traceback())
    end
    return cachedLoaingPanel
  else
    logerror("Get Game SDK Manager Failed!")
  end
  return nil
end

-- Original source @Loading2LoginLogic.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:PauseMovie]
Loading2LoginLogic.PauseMovie = function()
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:PauseMovie(inPercent)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 56-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:ResumeMovie]
Loading2LoginLogic.ResumeMovie = function()
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:ResumeMovie(inPercent)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:UpdateBaseInfo]
Loading2LoginLogic.UpdateBaseInfo = function(inTipText, inPercent)
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:UpdateLoadingPercent(inPercent)
    panel:UpdateLoadingTips(inTipText)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 74-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:UpdatePercent]
Loading2LoginLogic.UpdatePercent = function(inPercent)
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:UpdateLoadingPercent(inPercent)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 81-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:UpdatePercentFloat]
Loading2LoginLogic.UpdatePercentFloat = function(inPercent)
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:UpdateLoadingPercentFloat(inPercent)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 88-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:UpdatePercentTextVisibility]
Loading2LoginLogic.UpdatePercentTextVisibility = function(inIsVisible)
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:SetLoadingPercentTextVisibility(inIsVisible)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 95-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:UpdateLoadingTips]
Loading2LoginLogic.UpdateLoadingTips = function(inTipText)
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:UpdateLoadingTips(inTipText)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:UpdateLeftTimeVisibility]
Loading2LoginLogic.UpdateLeftTimeVisibility = function(leftTimeVisible)
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:SetLeftTimeVisibility(leftTimeVisible)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 111-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:UpdateLeftTimeText]
Loading2LoginLogic.UpdateLeftTimeText = function(leftTimeText)
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel then
    panel:UpdateLeftTimeText(leftTimeText)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 118-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:SetLoadingPanleVisibility]
Loading2LoginLogic.SetLoadingPanleVisibility = function(bIsVisible)
  local panel = Loading2LoginLogic.GetLoadingPanel()
  if panel and panel.SetLoadingPanelVisibility then
    panel:SetLoadingPanelVisibility(bIsVisible)
  end
end

-- Original source @Loading2LoginLogic.lua, lines 135-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:ShowCommonTip]
Loading2LoginLogic.ShowCommonTip = function(showText, confirmText, cancelText, bIsOnlyOneBtn, fOnConfirmCb, fOnCancelCb, bCloseAfterConfirm, bPauseGuideWhenShow, bIgnoreCache)
  bPauseGuideWhenShow = setdefault(bPauseGuideWhenShow, true)
  confirmText = confirmText or GCloudSDKConfig.Loc.DefaultConfirmBtnText
  if bIsOnlyOneBtn == nil then
    bIsOnlyOneBtn = false
  end
  bIgnoreCache = bIgnoreCache or false
  local gameSDKManager = Loading2LoginLogic.GetSDKManager()
  if gameSDKManager.ShowCommonTip then
    local tipView = gameSDKManager:ShowCommonTip(bIgnoreCache)
    Module.GCloudSDK.Field:SetCurTipView(tipView)
    GCloudSDKConfig.Events.evtSDKCommonTipClose:Invoke()
    if tipView then
      if bCloseAfterConfirm == nil then
        bCloseAfterConfirm = true
      end
      if bPauseGuideWhenShow then
        GCloudSDKConfig.Events.evtSDKCommonTipOpen:Invoke()
        if fOnConfirmCb and bCloseAfterConfirm then
          local oldConfirmCb = fOnConfirmCb
          
          function fOnConfirmCb()
            logwarning("[CommonTipView] bPauseGuideWhenShow OnConfirmBtnClicked!")
            Module.GCloudSDK.Field:ClearTipView()
            GCloudSDKConfig.Events.evtSDKCommonTipClose:Invoke()
            oldConfirmCb()
          end
        end
        if fOnCancelCb then
          local oldCancelCb = fOnCancelCb
          
          function fOnCancelCb()
            logwarning("[CommonTipView] bPauseGuideWhenShow fOnCancelCb!")
            Module.GCloudSDK.Field:ClearTipView()
            GCloudSDKConfig.Events.evtSDKCommonTipClose:Invoke()
            oldCancelCb()
          end
        end
      else
        if fOnConfirmCb then
          local oldConfirmCb = fOnConfirmCb
          
          function fOnConfirmCb()
            logwarning("[CommonTipView] OnConfirmBtnClicked!")
            Module.GCloudSDK.Field:ClearTipView()
            oldConfirmCb()
          end
        end
        if fOnCancelCb then
          local oldCancelCb = fOnCancelCb
          
          function fOnCancelCb()
            logwarning("[CommonTipView] OnCancelBtnClicked!")
            Module.GCloudSDK.Field:ClearTipView()
            oldCancelCb()
          end
        end
      end
      tipView:InitDataWithBtn(showText, confirmText, cancelText, bIsOnlyOneBtn)
      if fOnConfirmCb then
        tipView.OnConfirmBtnClicked:Clear()
        tipView.OnConfirmBtnClicked:Add(fOnConfirmCb)
      end
      if fOnCancelCb then
        tipView.OnCancelBtnClicked:Clear()
        tipView.OnCancelBtnClicked:Add(fOnCancelCb)
      end
      if bPauseGuideWhenShow then
        tipView.OnWidgetHide:Clear()
        tipView.OnWidgetHide:Add(function()
          GCloudSDKConfig.Events.evtSDKCommonTipClose:Invoke()
        end)
      end
      return tipView
    end
  end
  return nil
end

-- Original source @Loading2LoginLogic.lua, lines 222-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.Loading2LoginLogic][string:ReleaseCommonTipView]
Loading2LoginLogic.ReleaseCommonTipView = function()
  logwarning("Loading2LoginLogic.ReleaseCommonTipView()")
  local gameSDKManager = Loading2LoginLogic.GetSDKManager()
  if gameSDKManager.ClearCommonTipViewCache then
    gameSDKManager:ClearCommonTipViewCache()
  end
end

return Loading2LoginLogic
