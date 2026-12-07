-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.UI.CommonUI.ActivityClaimAllBtn
-- Debug source: @ActivityClaimAllBtn.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/UI/CommonUI/ActivityClaimAllBtn.lua
-- Native chunk: module_bytecode/000159_ActivityClaimAllBtn.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local ActivityClaimAllBtn = ui("ActivityClaimAllBtn")
local ActivityLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLogic")

function ActivityClaimAllBtn:Ctor()
  self._activityID = 0
  self._taskLine = 0
  self._fCallBack = nil
  self._wtAllClaimBtn = self:Wnd("WBP_DFCommonButtonV2S2", DFCommonButtonOnly)
  self._wtAllClaimBtn:Event("OnClicked", self._OnAllClaimBtnClick, self)
  self._wtAllClaimBtn2 = self:Wnd("WBP_DFCommonButtonV2S2_42", DFCommonButtonOnly)
  self._wtAllClaimBtn2:Event("OnClicked", self._OnAllClaimBtnClick, self)
  self._wtCurrencyImg = self:Wnd("DFImage_70", UIImage)
  self._wtCurrencyTxt = self:Wnd("DFTextBlock_292", UITextBlock)
  self._wtJumpBtn = self:Wnd("WBP_DFCommonButtonV2S2_113", DFCommonButtonOnly)
  self._wtJumpBtn:Event("OnClicked", self._OnJumpBtnClick, self)
end

function ActivityClaimAllBtn:OnHideBegin()
  self._fCallBack = nil
  self._bRewardClaim = nil
end

function ActivityClaimAllBtn:_OnAllClaimBtnClick()
  if self._fCallBack then
    self._fCallBack()
  elseif self._activityID ~= 0 and self._bRewardClaim then
    Server.ActivityServer:SendOneClickRewardClaimReq(self._activityID, self._taskLine)
  end
end

function ActivityClaimAllBtn:_OnJumpBtnClick()
  if self._fCallBack then
    self._fCallBack()
  end
end

function ActivityClaimAllBtn:_OnSetCurrencyTxt(text)
  self._wtCurrencyTxt:SetText(tostring(text))
end

function ActivityClaimAllBtn:_OnSetCurrencyImg(image)
  self._wtCurrencyImg:AsyncSetImagePath(tostring(image))
end

function ActivityClaimAllBtn:_OnSetJumpBtnTxt(text)
  self._wtJumpBtn:BP_SetMainTitle(tostring(text))
end

function ActivityClaimAllBtn:SetClaimBtnType(activityID, bReceive, taskLine)
  self._activityID = activityID or 0
  self._taskLine = taskLine or 0
  self._bRewardClaim = ActivityLogic.SetClaimBtnType(self._activityID, self._wtAllClaimBtn, bReceive)
end

function ActivityClaimAllBtn:SetJumpBtnType(currencyTxt, currencyImg, btnTxt, fCallBack)
  self._fCallBack = fCallBack
  self:_OnSetCurrencyTxt(currencyTxt)
  self:_OnSetCurrencyImg(currencyImg)
  self:_OnSetJumpBtnTxt(btnTxt)
end

function ActivityClaimAllBtn:SetWidgetType(widgetType)
  if widgetType and type(widgetType) == "number" then
    self:SetStyle(widgetType)
  end
end

function ActivityClaimAllBtn:SetBtnVisible(isBool)
  if isBool then
    self._wtJumpBtn:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtJumpBtn:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function ActivityClaimAllBtn:SetFinishType(iType)
  self._wtAllClaimBtn:SetFinishType(iType)
end

function ActivityClaimAllBtn:SetMainTitle(sTxt)
  self._wtAllClaimBtn:SetMainTitle(sTxt)
  self._wtJumpBtn:SetMainTitle(sTxt)
  self._wtAllClaimBtn2:SetMainTitle(sTxt)
end

function ActivityClaimAllBtn:SetCallBack(fCallBack)
  self._fCallBack = fCallBack
end

function ActivityClaimAllBtn:SetBtnEnable(bEnable)
  if self._wtAllClaimBtn then
    self._wtAllClaimBtn:SetBtnEnable(bEnable)
  end
  if self._wtAllClaimBtn2 then
    self._wtAllClaimBtn2:SetBtnEnable(bEnable)
  end
  if self._wtJumpBtn then
    self._wtJumpBtn:SetBtnEnable(bEnable)
  end
end

return ActivityClaimAllBtn
