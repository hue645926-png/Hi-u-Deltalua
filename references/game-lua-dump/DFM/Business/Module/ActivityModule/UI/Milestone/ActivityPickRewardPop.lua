-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.UI.Milestone.ActivityPickRewardPop
-- Debug source: @ActivityPickRewardPop.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/UI/Milestone/ActivityPickRewardPop.lua
-- Native chunk: module_bytecode/000165_ActivityPickRewardPop.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local NavigationAgent = require("DFM.Business.DataStruct.Common.Agent.NavigationAgent")
local WaterfallBase = require("DFM.Business.DataStruct.UIDataStruct.WaterfallBase")
local CommonPopWindows = require("DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows")
local Promise = require("DFM.Business.DataStruct.Common.Base.Promise")
local ActivityLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLogic")
local ActivityPickRewardPop = ui("ActivityPickRewardPop")

function ActivityPickRewardPop:Ctor()
  self._wtCommonPop = self:Wnd("wtCommonPopWin", CommonPopWindows)
  self._wtCommonPop:BindCloseCallBack(CreateCallBack(Facade.UIManager.CloseUI, Facade.UIManager, self))
  self._wtScrollGridBox = WaterfallBase:Wnd(self, "DFScrollGridBox_216", 0)
  self._activityID = nil
  self._fTrySelectHandler = nil
  
  function self._wtScrollGridBox.defProcessWidgetFunc(widget, data)
    widget:Update(data.item, data.imageURL, data.desiredSelectionState)
    widget:SetTrySelectHandler(CreateCallBack(self._OnTrySelectItem, self))
    widget:SetItemClickedCallback(CreateCallBack(self._OnItemClicked, self))
  end
  
  if IsHD() then
    self._navMgr = NavigationAgent.Create(self)
  end
end

function ActivityPickRewardPop:OnShowBegin()
  self._wtScrollGridBox:RefreshAllItems()
  self:AddLuaEvent(Server.CollectionServer.Events.evtUpdateCollectionData, self.OnCollectionDataUpdate, self)
  Module.PlayerReturn:CheckIsPlayerReturnTaskAndDoStatisticsReport(self._activityID)
  if IsHD() then
    logwarning("[finnywxu] ActivityPickRewardPop create navgroups")
    self._navMgr:CreateGroup({
      id = "MainNavGroup",
      rootWidget = self._wtScrollGridBox,
      members = {
        self._wtScrollGridBox
      },
      scrollRecipient = self._wtScrollGridBox,
      bStack = true
    })
    self._navMgr:BuildGroupTree()
    logwarning("[finnywxu] ActivityPickRewardPop try focus")
    self._navMgr:FocusGroup("MainNavGroup")
  end
end

function ActivityPickRewardPop:OnCollectionDataUpdate()
  Server.ActivityServer:CheckMilestoneFinalRewardFallback(self._activityID, CreateCallBack(function()
    local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(self._activityID)
    if not activityInfo then
      return
    end
    local choiceInfo = Server.ActivityServer:GetMilestoneFinalRewardChoiceInfo(activityInfo.milestone_award)
    if not choiceInfo then
      return
    end
    self:Update(self._activityID, choiceInfo, self._fTrySelectHandler)
  end, self))
end

function ActivityPickRewardPop:OnHideBegin()
  self:RemoveLuaEvent(Server.CollectionServer.Events.evtUpdateCollectionData, true)
  if IsHD() then
    self._navMgr:RemoveAllGroups()
  end
end

function ActivityPickRewardPop:_OnTrySelectItem(source)
  local p = Promise.New()
  local data = self._wtScrollGridBox:WidgetToData(source)
  if not self._fTrySelectHandler then
    return p:Reject()
  end
  if not data then
    p:Reject()
  end
  local pTrySelect = self._fTrySelectHandler(data.item.id)
  if not pTrySelect then
    return p:Reject()
  end
  pTrySelect:Then(function()
    CreateCallBack(self._OnItemSelected, self, data.item.id)()
    local msg = ""
    if tostring(Module.Activity.Config.Loc.RewardSelectedFmt):find("%%s") then
      msg = string.format(Module.Activity.Config.Loc.RewardSelectedFmt, data.item.name)
      logerror("[ActivityPickRewardPop] RewardSelectedFmt contains %s, which should be updated to use FTextFormat")
    else
      msg = StringUtil.FTextFormat(Module.Activity.Config.Loc.RewardSelectedFmt, {
        rewardText = data.item.name
      })
    end
    Module.CommonTips:ShowSimpleTip(msg)
    p:Resolve()
  end, function()
    p:Reject()
  end)
  return p
end

function ActivityPickRewardPop:_OnItemSelected(selPropID)
  for idx, _ in pairs(self._wtScrollGridBox.itemsInfo) do
    local widget = self._wtScrollGridBox:GetWidgetAt(idx)
    local data = self._wtScrollGridBox:DataAt(idx)
    local bSel = data.item.id == selPropID
    data.desiredSelectionState = bSel
    if widget then
      widget:TrySetSelectionState(bSel)
    end
  end
end

function ActivityPickRewardPop:_OnItemClicked(source)
  local idx = self._wtScrollGridBox:WidgetToIndex(source)
  if not idx then
    return
  end
  local itemData = self._wtScrollGridBox:DataAt(idx)
  if itemData.item then
    Module.ItemDetail:CloseItemDetailPanel()
    
    local function fVisibilityControl(_self, bVisible)
      if bVisible then
        self:Show(true, true)
      else
        self:Hide(true, true)
      end
    end
    
    ActivityLogic.ShowItemDetail3D(ActivityLogic.GetWeaponSkinItem({
      id = itemData.item.id
    }), source, CreateCallBack(fVisibilityControl, self))
  end
end

function ActivityPickRewardPop:_AddItem(item, imageURL, desiredSelectionState)
  local itemData = {
    item = item,
    imageURL = imageURL,
    desiredSelectionState = desiredSelectionState
  }
  self._wtScrollGridBox:InsertItem(itemData)
end

function ActivityPickRewardPop:OnNavBack()
  return false
end

function ActivityPickRewardPop:OnInitExtraData(activityID, choiceInfo, fTrySelectHandler)
  self._activityID = activityID
  self:Update(activityID, choiceInfo, fTrySelectHandler)
end

function ActivityPickRewardPop:SetTrySelectHandler(fTrySelectHandler)
  self._fTrySelectHandler = fTrySelectHandler
end

function ActivityPickRewardPop:Update(activityID, choiceInfo, fTrySelectHandler)
  self._activityID = activityID
  self._wtScrollGridBox:ClearItems()
  for idx, info in ipairs(choiceInfo.sortedAwards) do
    self:_AddItem(info.item, info.awardInfo.image, info.awardInfo.prop.id == choiceInfo.selectedProp)
  end
  self._fTrySelectHandler = fTrySelectHandler
end

return ActivityPickRewardPop
