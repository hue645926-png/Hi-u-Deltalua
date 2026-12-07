-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionOverview
-- Debug sources: @CommonWeaponSkinMissionOverview.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonWeaponSkinMissionOverview = {}

-- Original source @CommonWeaponSkinMissionOverview.lua, lines 11-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionOverview][string:Ctor]
CommonWeaponSkinMissionOverview.Ctor = function(self)
  self._wtCommonPopWin = self:Wnd("wtCommonPopWin", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWin:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWin:SetBackgroudClickable(true)
  self._wtMissionDetailTitleText = self:Wnd("wtMissionDetailTitleText", UITextBlock)
  self._wtSOLSkinUnlockPreConditionIcon = self:Wnd("wtSOLSkinUnlockPreConditionIcon", UIImage)
  self._wtSOLSkinUnlockConditionIcon = self:Wnd("wtSOLSkinUnlockConditionIcon", UIImage)
  self._wtMPSkinUnlockPreConditionIcon = self:Wnd("wtMPSkinUnlockPreConditionIcon", UIImage)
  self._wtMPSkinUnlockConditionIcon = self:Wnd("wtMPSkinUnlockConditionIcon", UIImage)
  self._wtSOLSkinUnlockPreConditionBox = self:Wnd("wtSOLSkinUnlockPreConditionBox", UIWidgetBase)
  self._wtSOLSkinUnlockConditionBox = self:Wnd("wtSOLSkinUnlockConditionBox", UIWidgetBase)
  self._wtMPSkinUnlockPreConditionBox = self:Wnd("wtMPSkinUnlockPreConditionBox", UIWidgetBase)
  self._wtMPSkinUnlockConditionBox = self:Wnd("wtMPSkinUnlockConditionBox", UIWidgetBase)
end

-- Original source @CommonWeaponSkinMissionOverview.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionOverview][string:OnInitExtraData]
CommonWeaponSkinMissionOverview.OnInitExtraData = function(self, skinTaskInfo)
  self._skinTaskInfo = skinTaskInfo
end

-- Original source @CommonWeaponSkinMissionOverview.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionOverview][string:OnOpen]
CommonWeaponSkinMissionOverview.OnOpen = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSOLSkinUnlockPreConditionBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSOLSkinUnlockConditionBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtMPSkinUnlockPreConditionBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtMPSkinUnlockConditionBox)
end

-- Original source @CommonWeaponSkinMissionOverview.lua, lines 38-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionOverview][string:OnShow]
CommonWeaponSkinMissionOverview.OnShow = function(self)
  self._wtMissionDetailTitleText:SetText(CommonWidgetConfig.Loc.WeaponSkinLocked)
  self._wtSOLSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/CollectionsWarehouse/BakedSprite/Collections_De_21.Collections_De_21'")
  self._wtSOLSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Lock.Common_De_Lock'")
  self._wtMPSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/CollectionsWarehouse/BakedSprite/Collections_De_21.Collections_De_21'")
  self._wtMPSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Lock.Common_De_Lock'")
  if self._skinTaskInfo then
    local bFinished = self._skinTaskInfo.MP_TaskInfo.bFinished == true or self._skinTaskInfo.SOL_TaskInfo.bFinished == true
    self._wtMissionDetailTitleText:SetText(bFinished == true and CommonWidgetConfig.Loc.WeaponSkinUnlocked or CommonWidgetConfig.Loc.WeaponSkinLocked)
    local SOLTaskInfo = self._skinTaskInfo.SOL_TaskInfo
    local MPTaskInfo = self._skinTaskInfo.MP_TaskInfo
    if SOLTaskInfo ~= nil then
      if SOLTaskInfo.bFinished then
        self._wtSOLSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Hook.Common_De_Hook'")
        self._wtSOLSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Hook.Common_De_Hook'")
      elseif MPTaskInfo.bFinished then
        self._wtSOLSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Lock.Common_De_Lock'")
        self._wtSOLSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Lock.Common_De_Lock'")
      elseif SOLTaskInfo.bUnlocked then
        self._wtSOLSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Hook.Common_De_Hook'")
        self._wtSOLSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/CollectionsWarehouse/BakedSprite/Collections_De_21.Collections_De_21'")
      else
        self._wtSOLSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/CollectionsWarehouse/BakedSprite/Collections_De_21.Collections_De_21'")
        self._wtSOLSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Lock.Common_De_Lock'")
      end
      for index, taskInfo in ipairs(SOLTaskInfo.pre_Tasks) do
        local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonWeaponSkinMissionProgressItem, self._wtSOLSkinUnlockPreConditionBox, nil, taskInfo, false)
        local widget = getfromweak(weakUIIns)
        if widget then
          if MPTaskInfo.bFinished then
            widget:SetStyle(2)
          elseif taskInfo.curValue == taskInfo.maxValue then
            widget:SetStyle(1)
          else
            widget:SetStyle(0)
          end
        end
      end
      for index, taskInfo in ipairs(SOLTaskInfo.tasks) do
        local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonWeaponSkinMissionProgressItem, self._wtSOLSkinUnlockConditionBox, nil, taskInfo, false)
        local widget = getfromweak(weakUIIns)
        if widget then
          if MPTaskInfo.bFinished or not SOLTaskInfo.bUnlocked then
            widget:SetStyle(2)
          elseif taskInfo.curValue == taskInfo.maxValue then
            widget:SetStyle(1)
          else
            widget:SetStyle(0)
          end
        end
      end
    end
    if MPTaskInfo ~= nil then
      if MPTaskInfo.bFinished then
        self._wtMPSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Hook.Common_De_Hook'")
        self._wtMPSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Hook.Common_De_Hook'")
      elseif SOLTaskInfo.bFinished then
        self._wtMPSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Lock.Common_De_Lock'")
        self._wtMPSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Lock.Common_De_Lock'")
      elseif MPTaskInfo.bUnlocked then
        self._wtMPSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Hook.Common_De_Hook'")
        self._wtMPSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/CollectionsWarehouse/BakedSprite/Collections_De_21.Collections_De_21'")
      else
        self._wtMPSkinUnlockPreConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/CollectionsWarehouse/BakedSprite/Collections_De_21.Collections_De_21'")
        self._wtMPSkinUnlockConditionIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Lock.Common_De_Lock'")
      end
      for index, taskInfo in ipairs(MPTaskInfo.pre_Tasks) do
        local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonWeaponSkinMissionProgressItem, self._wtMPSkinUnlockPreConditionBox, nil, taskInfo, false)
        local widget = getfromweak(weakUIIns)
        if widget then
          if SOLTaskInfo.bFinished then
            widget:SetStyle(2)
          elseif taskInfo.curValue == taskInfo.maxValue then
            widget:SetStyle(1)
          else
            widget:SetStyle(0)
          end
        end
      end
      for index, taskInfo in ipairs(MPTaskInfo.tasks) do
        local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonWeaponSkinMissionProgressItem, self._wtMPSkinUnlockConditionBox, nil, taskInfo, false)
        local widget = getfromweak(weakUIIns)
        if widget then
          if SOLTaskInfo.bFinished or not MPTaskInfo.bUnlocked then
            widget:SetStyle(2)
          elseif taskInfo.curValue == taskInfo.maxValue then
            widget:SetStyle(1)
          else
            widget:SetStyle(0)
          end
        end
      end
    end
  end
end

-- Original source @CommonWeaponSkinMissionOverview.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionOverview][string:OnClose]
CommonWeaponSkinMissionOverview.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSOLSkinUnlockPreConditionBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSOLSkinUnlockConditionBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtMPSkinUnlockPreConditionBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtMPSkinUnlockConditionBox)
end

-- Original source @CommonWeaponSkinMissionOverview.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionOverview][string:_OnCloseBtnClicked]
CommonWeaponSkinMissionOverview.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonWeaponSkinMissionOverview.lua, lines 154-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionOverview][string:OnNavBack]
CommonWeaponSkinMissionOverview.OnNavBack = function(self)
  self:_OnCloseBtnClicked()
  return true
end

return CommonWeaponSkinMissionOverview
