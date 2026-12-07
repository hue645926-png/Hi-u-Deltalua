-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgressItem
-- Debug sources: @CommonWeaponSkinMissionProgressItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonWeaponSkinMissionProgressItem = {}

-- Original source @CommonWeaponSkinMissionProgressItem.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgressItem][string:Ctor]
CommonWeaponSkinMissionProgressItem.Ctor = function(self)
  self._wtRadialImg = self:Wnd("wtRadialImg", UIWidgetBase)
  self._wtMissionTitleText = self:Wnd("wtMissionTitleText", UITextBlock)
  self._bPlayAnim = false
end

-- Original source @CommonWeaponSkinMissionProgressItem.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgressItem][string:OnInitExtraData]
CommonWeaponSkinMissionProgressItem.OnInitExtraData = function(self, taskInfo, bPlayAnim)
  self:SetInfo(taskInfo, bPlayAnim)
end

-- Original source @CommonWeaponSkinMissionProgressItem.lua, lines 21-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgressItem][string:OnOpen]
CommonWeaponSkinMissionProgressItem.OnOpen = function(self)
end

-- Original source @CommonWeaponSkinMissionProgressItem.lua, lines 24-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgressItem][string:SetInfo]
CommonWeaponSkinMissionProgressItem.SetInfo = function(self, taskInfo, bPlayAnim, bShowMasterPreTask)
  self._bPlayAnim = bPlayAnim or false
  if taskInfo then
    local taskName = ""
    if bShowMasterPreTask then
      local camouflageDataRow = Facade.TableManager:GetRowByKey("WeaponSkin/SkinPattern", taskInfo.patternId)
      if camouflageDataRow then
        taskName = StringUtil.Key2StrFormat(Module.Collection.Config.Loc.MasterCamouflagePreTaskHint, {
          skinNum = taskInfo.maxValue,
          patternName = camouflageDataRow.SkinName
        })
      end
    else
      local activityGoalsDataTable = Facade.TableManager:GetTable("ActivityTaskGoals")
      taskName = activityGoalsDataTable:GetRowField(taskInfo.goalId, "Remark")
      taskName = string.isempty(taskName) and CommonWidgetConfig.Loc.UnknownMission or taskName
    end
    self._wtMissionTitleText:SetText(StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.TaskProgress, {
      currentNum = tostring(taskInfo.curValue),
      maxNum = tostring(taskInfo.maxValue),
      taskName = " " .. taskName
    }))
    self._wtRadialImg:SetPercent(taskInfo.curValue / taskInfo.maxValue)
  else
    self._wtMissionTitleText:SetText("")
    self._wtProgressNumText:SetText("")
    self._wtRadialImg:SetPercent(0)
  end
end

-- Original source @CommonWeaponSkinMissionProgressItem.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonWeaponSkinMissionProgressItem][string:OnShow]
CommonWeaponSkinMissionProgressItem.OnShow = function(self)
  if self._bPlayAnim == true then
    self:PlayAnimation(self.WBP_Collections_MissionUnlocked_unlock, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

return CommonWeaponSkinMissionProgressItem
