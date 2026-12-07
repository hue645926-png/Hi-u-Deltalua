-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>
-- Debug sources: @SystemSettingMarkRoulette_sol.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingMarkRoulette_s_truncated = {}

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 12-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:Ctor]
SystemSettingMarkRoulette_s_truncated.Ctor = function(self)
  self._wtPanelToAdd = self:Wnd("DFCanvasPanel_41", UIWidgetBase)
  self._wtHoverEffectImage = self:Wnd("HoverEffect", UIImage)
  self._wtHoverEffectImage:Collapsed()
  self._RouletteItems = {}
  self._lineInstanceIDs = {}
  self._itemInstanceIDs = {}
  self.Count = 0
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:OnOpen]
SystemSettingMarkRoulette_s_truncated.OnOpen = function(self)
  self:Init()
  self:BindEvent()
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:BindEvent]
SystemSettingMarkRoulette_s_truncated.BindEvent = function(self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtOnMarkRoletteNumChanged, self.Init, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtOnMarkRoletteChanged, self.RefreshRouletteIcons, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtOnMarkIconHovered, self.OnRouletteHovered, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtOnMarkIconUnHovered, self.OnRouletteUnHovered, self)
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:OnClose]
SystemSettingMarkRoulette_s_truncated.OnClose = function(self)
  self._RouletteItems = {}
  self:RemoveAllLuaEvent()
  self._lineInstanceIDs = {}
  self._itemInstanceIDs = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtPanelToAdd)
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:OnShow]
SystemSettingMarkRoulette_s_truncated.OnShow = function(self)
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:Init]
SystemSettingMarkRoulette_s_truncated.Init = function(self)
  self._playerRoletteItems = Module.SystemSetting:GetMarkingItems()
  local rouletteNum = self:CheckItemNum()
  self:SetRouletteDisplayInfo(rouletteNum)
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 57-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:SetRouletteDisplayInfo]
SystemSettingMarkRoulette_s_truncated.SetRouletteDisplayInfo = function(self, count)
  self.Count = count
  self:BP_SetRouletteDisplayInfo(count)
  self:CreateSubWidgets()
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 63-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:CreateSubWidgets]
SystemSettingMarkRoulette_s_truncated.CreateSubWidgets = function(self)
  self:RemoveSubFromRoulette()
  for i = 1, self.Count do
    local weakRouletteLineIns, lineInstanceID = Facade.UIManager:AddSubUI(self, UIName2ID.MarkRouletteLine, self._wtPanelToAdd, nil, {})
    local RouletteLineIns = getfromweak(weakRouletteLineIns)
    if RouletteLineIns then
      RouletteLineIns:SetType(self.Count, i - 1)
      local LineCanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(RouletteLineIns)
      if LineCanvasSlot then
        local commonAnchor = FAnchors()
        commonAnchor.Minimum = FVector2D(0, 0)
        commonAnchor.Maximum = FVector2D(1, 1)
        LineCanvasSlot:SetAnchors(commonAnchor)
        LineCanvasSlot:SetAlignment(FVector2D(0.5, 0.5))
        LineCanvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
      end
      table.insert(self._lineInstanceIDs, lineInstanceID)
    end
    local weakRouletteItemIns, itemInstanceID = Facade.UIManager:AddSubUI(self, UIName2ID.MarkRouletteItem, self._wtPanelToAdd)
    local RouletteItemIns = getfromweak(weakRouletteItemIns)
    local ItemIns
    if RouletteItemIns then
      RouletteItemIns:BP_SetType(self.Count, i - 1)
      local itemData = self:GetMarkingByType(self._playerRoletteItems[i])
      if itemData then
        ItemIns = RouletteItemIns:CreateChild(i, itemData.MarkerIconPath, itemData.MarkerName, itemData.MarkingLocationType)
      else
        ItemIns = RouletteItemIns:CreateChild(i, nil, nil, 0)
      end
      table.insert(self._RouletteItems, ItemIns)
      local ItemCanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(RouletteItemIns)
      if ItemCanvasSlot then
        local commonAnchor = FAnchors()
        commonAnchor.Minimum = FVector2D(0, 0)
        commonAnchor.Maximum = FVector2D(1, 1)
        ItemCanvasSlot:SetAnchors(commonAnchor)
        ItemCanvasSlot:SetAlignment(FVector2D(0.5, 0.5))
        ItemCanvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
      end
      table.insert(self._itemInstanceIDs, itemInstanceID)
    end
  end
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 113-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:GetMarkingByType]
SystemSettingMarkRoulette_s_truncated.GetMarkingByType = function(self, type)
  for _, markingItem in pairs(MarkingLocationTypeDataTable) do
    if markingItem.MarkingLocationType == type then
      return markingItem
    end
  end
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 121-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:CheckItemNum]
SystemSettingMarkRoulette_s_truncated.CheckItemNum = function(self)
  local num = Module.SystemSetting:GetMarkingItemNum()
  if num == ERoletteItemNums.EightNum then
    return 8
  elseif num == ERoletteItemNums.FourNum then
    return 4
  end
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 131-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:RemoveSubFromRoulette]
SystemSettingMarkRoulette_s_truncated.RemoveSubFromRoulette = function(self)
  for _, lineInstanceID in pairs(self._lineInstanceIDs) do
    Facade.UIManager:RemoveSubUI(self, UIName2ID.MarkRouletteLine, lineInstanceID)
  end
  self._lineInstanceIDs = {}
  for _, itemInstanceID in pairs(self._itemInstanceIDs) do
    Facade.UIManager:RemoveSubUI(self, UIName2ID.MarkRouletteItem, itemInstanceID)
  end
  self._itemInstanceIDs = {}
  self._RouletteItems = {}
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 147-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:RefreshRouletteIcons]
SystemSettingMarkRoulette_s_truncated.RefreshRouletteIcons = function(self)
  self._playerRoletteItems = Module.SystemSetting:GetMarkingItems()
  if not self._playerRoletteItems then
    return
  end
  if not self._RouletteItems or #self._RouletteItems ~= (self.Count or 0) then
    self:Init()
    return
  end
  for i = 1, self.Count do
    local markIconItem = self._RouletteItems[i]
    if markIconItem and markIconItem._SetStyle then
      local itemData = self:GetMarkingByType(self._playerRoletteItems[i])
      if itemData then
        markIconItem:_SetStyle(itemData.MarkerIconPath, itemData.MarkerName)
        markIconItem:SetLocationType(itemData.MarkingLocationType)
      else
        markIconItem:_SetStyle()
        markIconItem:SetLocationType(0)
      end
    end
  end
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 174-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:OnRouletteHovered]
SystemSettingMarkRoulette_s_truncated.OnRouletteHovered = function(self, uiIns)
  if not uiIns then
    return
  end
  self:PlayHoverAnim(uiIns._index - 2)
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 182-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:OnRouletteUnHovered]
SystemSettingMarkRoulette_s_truncated.OnRouletteUnHovered = function(self, uiIns)
  if not uiIns then
    return
  end
  self:PlayUnhoverAnim(uiIns._index - 2)
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 189-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:PlayHoverAnim]
SystemSettingMarkRoulette_s_truncated.PlayHoverAnim = function(self, index)
  local angle = index * (360 / self.Count) + 360 / self.Count
  self._wtHoverEffectImage:SelfHitTestInvisible()
  self:SetRouletteHoverAndSliderAngle(angle, angle)
  self:PlayAnimation(self.Hover, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SystemSettingMarkRoulette_sol.lua, lines 196-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkRoulette_s<truncated>][string:PlayUnhoverAnim]
SystemSettingMarkRoulette_s_truncated.PlayUnhoverAnim = function(self, index)
  local angle = index * (360 / self.Count) + 360 / self.Count
  self._wtHoverEffectImage:Collapsed()
  self:SetRouletteHoverAndSliderAngle(angle, angle)
  self:PlayAnimation(self.Unhover, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

return SystemSettingMarkRoulette_s_truncated
