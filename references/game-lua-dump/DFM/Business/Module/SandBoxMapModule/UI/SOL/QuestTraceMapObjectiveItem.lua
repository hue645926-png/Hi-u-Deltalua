-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem
-- Debug sources: @QuestTraceMapObjectiveItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestTraceMapObjectiveItem = {}

-- Original source @QuestTraceMapObjectiveItem.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:Ctor]
QuestTraceMapObjectiveItem.Ctor = function(self)
  self._wtDescText = self:Wnd("wDescRichText", UITextBlock)
  self._wtNumText = self:Wnd("wNumText", UITextBlock)
  self._wtResetCanvas = self:Wnd("wResetCanvas", UIWidgetBase)
  self._wtTimeLimitBox = self:Wnd("wTimeLimitBox", UIWidgetBase)
  self._objectiveInfo = nil
  self._curMapId = 0
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 22-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:OnInitExtraData]
QuestTraceMapObjectiveItem.OnInitExtraData = function(self, objectiveInfo, mapId)
  if objectiveInfo == nil then
    logwarning(" QuestTraceMapObjectiveItem OnInitExtraData : objectiveInfo is nil ")
    return
  end
  self._objectiveInfo = objectiveInfo
  self._curMapId = mapId
  if self._objectiveInfo then
    local num = ""
    if self._objectiveInfo.numNeeded > 0 then
      self._wtNumText:Visible()
      num = string.format(Module.Quest.Config.Loc.progressText, self._objectiveInfo.num, self._objectiveInfo.numNeeded)
    else
      self._wtNumText:Collapsed()
    end
    self._wtNumText:SetText(num)
    self._wtDescText:SetText(self._objectiveInfo:GetQuestObjectDesc())
    if 0 < self._objectiveInfo.timeLimit then
      self._wtTimeLimitBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtTimeLimitBox:SetVisibility(ESlateVisibility.Collapsed)
    end
    if self._objectiveInfo.bResetWhenQuestFailed then
      self._wtResetCanvas:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtResetCanvas:SetVisibility(ESlateVisibility.Collapsed)
    end
    if self._objectiveInfo.bIsFinsih then
      self:BpSetType(3)
    else
      self:BpSetType(0)
    end
  end
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:OnOpen]
QuestTraceMapObjectiveItem.OnOpen = function(self)
  self:_AddEventListener()
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 68-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:OnClose]
QuestTraceMapObjectiveItem.OnClose = function(self)
  self:_RemoveEventListener()
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 75-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:OnShow]
QuestTraceMapObjectiveItem.OnShow = function(self)
  if isvalid(self._wtDescText) then
    local decoratorIns = self._wtDescText:GetDecoratorByClass(self.BpTextBlockDecorator)
    if decoratorIns then
      decoratorIns.OnClicked:Add(self._OnRichTextClicked, self)
    end
  end
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 87-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:OnHide]
QuestTraceMapObjectiveItem.OnHide = function(self)
  if isvalid(self._wtDescText) then
    local decoratorIns = self._wtDescText:GetDecoratorByClass(self.BpTextBlockDecorator)
    if decoratorIns then
      decoratorIns.OnClicked:Clear()
    end
  end
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 96-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:_OnRichTextClicked]
QuestTraceMapObjectiveItem.OnRichTextClicked = function(self, metadataStruct)
  for key, value in pairs(metadataStruct.Metadata) do
    if key == "itemid" then
      local itemId = tonumber(value)
      local item = ItemBase:New(itemId, 1, nil, false)
      local weaponFeature = item:GetFeature(EFeatureType.Weapon)
      if weaponFeature and weaponFeature:IsWeapon() then
        local gun = WeaponAssemblyTool.GetPresetPreviewGunFromRecId(itemId)
        if gun then
          item:SetRawDescObj(gun:GetModularDesc())
          item:SetRawPropInfo(gun:GetPropInfo())
        end
      end
      Module.ItemDetail:OpenItemDetailPanel(item, self._wtDescText)
    end
    if key == "bindtype" then
      Module.ItemDetail:CloseAllPopUI()
      Module.ItemDetail:OpenItemBindTips(tonumber(value), nil, self._wtDescText)
    end
  end
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 118-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:OnClicked]
QuestTraceMapObjectiveItem.OnClicked = function(self)
  if self._objectiveInfo and self._objectiveInfo.bShowTracking == false then
    return
  end
  if self._objectiveInfo then
    Server.QuestServer:TraceQuestOjection(self._objectiveInfo.ownerQuestInfo.id, self._objectiveInfo.id, not self._objectiveInfo.bTracking)
  end
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:_AddEventListener]
QuestTraceMapObjectiveItem.AddEventListener = function(self)
end

-- Original source @QuestTraceMapObjectiveItem.lua, lines 144-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapObjectiveItem][string:InitByWeeklyTasks]
QuestTraceMapObjectiveItem.InitByWeeklyTasks = function(self, taskInfo)
  self._wtDescText:SetText(taskInfo.desc)
  local objective = taskInfo.objectives[1]
  self._wtNumText:SetText(string.format(Module.Quest.Config.Loc.progressText, objective.progress, objective.progress_max))
  self._wtResetCanvas:Collapsed()
  self._wtTimeLimitBox:Collapsed()
end

return QuestTraceMapObjectiveItem
