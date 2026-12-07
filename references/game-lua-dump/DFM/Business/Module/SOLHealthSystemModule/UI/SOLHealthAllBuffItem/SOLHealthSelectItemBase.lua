-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAllBuffItem
-- Debug sources: @SOLHealthSelectItemBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthAllBuffItem = {}

-- Original source @SOLHealthSelectItemBase.lua, lines 18-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAllBuffItem][string:SetCheck]
SOLHealthAllBuffItem.SetCheck = function(self, bSelect)
  self._bCheck = bSelect
  if not self._WBP_SlotCompSelected then
    self._WBP_SlotCompSelected = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.IVItemSelectedComponent)
    if self._WBP_SlotCompSelected then
      local canvasSlot = self._wtRoot:AddChild(self._WBP_SlotCompSelected)
      local commonOffset = FMargin(0, 0, 0, 0)
      local commonAnchor = FAnchors()
      local commonAlighment = LuaGlobalConst.TOP_LEFT_VECTOR
      commonAnchor.Minimum = LuaGlobalConst.TOP_LEFT_VECTOR
      commonAnchor.Maximum = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
      canvasSlot:SetAnchors(commonAnchor)
      canvasSlot:SetOffsets(commonOffset)
    end
  end
  if self._WBP_SlotCompSelected then
    if bSelect then
      self._WBP_SlotCompSelected:SetVisibility(ESlateVisibility.HitTestInvisible)
    else
      self._WBP_SlotCompSelected:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

return SOLHealthAllBuffItem
