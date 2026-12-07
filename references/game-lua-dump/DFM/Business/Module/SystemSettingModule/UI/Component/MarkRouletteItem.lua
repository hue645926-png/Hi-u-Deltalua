-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.MarkRouletteItem
-- Debug sources: @MarkRouletteItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MarkRouletteItem = {}

-- Original source @MarkRouletteItem.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkRouletteItem][string:Ctor]
MarkRouletteItem.Ctor = function(self)
  self._wtPanelToAdd = self:Wnd("CanvasPanel_32", UIWidgetBase)
  self.MarkIconItemIns = nil
end

-- Original source @MarkRouletteItem.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkRouletteItem][string:OnClose]
MarkRouletteItem.OnClose = function(self)
  self.MarkIconItemIns = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtPanelToAdd)
end

-- Original source @MarkRouletteItem.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkRouletteItem][string:OnHide]
MarkRouletteItem.OnHide = function(self)
end

-- Original source @MarkRouletteItem.lua, lines 34-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkRouletteItem][string:CreateChild]
MarkRouletteItem.CreateChild = function(self, index, image, text, markingLocationType)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtPanelToAdd)
  self:SetAngle()
  local weakMarkIconItemIns = Facade.UIManager:AddSubUI(self, UIName2ID.MarkIconItem, self._wtPanelToAdd, nil, index, markingLocationType)
  self.MarkIconItemIns = getfromweak(weakMarkIconItemIns)
  if self.MarkIconItemIns then
    self.MarkIconItemIns:_SetStyle(image, text)
    local CanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.MarkIconItemIns)
    if CanvasSlot then
      local commonAnchor = FAnchors()
      commonAnchor.Minimum = FVector2D(0.5, 0.5)
      commonAnchor.Maximum = FVector2D(0.5, 0.5)
      CanvasSlot:SetAnchors(commonAnchor)
      CanvasSlot:SetAlignment(FVector2D(0.5, 0.5))
      CanvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
    end
  end
  return self.MarkIconItemIns
end

return MarkRouletteItem
