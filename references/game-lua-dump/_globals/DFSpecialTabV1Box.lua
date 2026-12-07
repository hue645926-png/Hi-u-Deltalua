-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFSpecialTabV1Box.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFSpecialTabV1Box = {}

-- Original source @DFSpecialTabV1Box.lua, lines 19-23.
-- First live path: PRIMARY._G[string:DFSpecialTabV1Box][string:Ctor]
DFSpecialTabV1Box.DFSpecialTabV1Box_Ctor = function(self)
  self._wtSubPanel = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._wtDotLineImg = self:Wnd("Image_177", UIImage)
  self._index = 0
end

-- Original source @DFSpecialTabV1Box.lua, lines 25-39.
-- First live path: PRIMARY._G[string:DFSpecialTabV1Box][string:CreateHightLightComp]
DFSpecialTabV1Box.DFSpecialTabV1Box_CreateHightLightComp = function(self)
  if not self.highlightComponent then
    local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonItemHighlight, self._wtSubPanel)
    self.highlightComponent = getfromweak(weakIns)
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.highlightComponent)
    local commonAnchor = FAnchors()
    local commonOffset = FMargin(0, 0, 0, 0)
    commonAnchor.Minimum = LuaGlobalConst.TOP_LEFT_VECTOR
    commonAnchor.Maximum = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
    canvasSlot:SetAnchors(commonAnchor)
    canvasSlot:SetOffsets(commonOffset)
  end
  return self.highlightComponent
end

-- Original source @DFSpecialTabV1Box.lua, lines 41-65.
-- First live path: PRIMARY._G[string:DFSpecialTabV1Box][string:SetIsShowHighlight]
DFSpecialTabV1Box.DFSpecialTabV1Box_SetIsShowHighlight = function(self, bShow, bIsSnapHint, bPutInAnim)
  if bShow then
    local hightLightComp = self:CreateHightLightComp()
    if not hightLightComp then
      loginfo("[DFSpecialTabV1Box]:CreateHightLightFail, Please Check!")
    else
      hightLightComp:SelfHitTestInvisible()
      if bIsSnapHint then
        hightLightComp:SetPutInIcon()
      else
        hightLightComp:SetPutInIcon()
      end
      if bPutInAnim then
        hightLightComp:PlayNavLightAnim(true)
      end
    end
  elseif self.highlightComponent then
    self.highlightComponent:Collapsed()
  end
end

-- Original source @DFSpecialTabV1Box.lua, lines 67-73.
-- First live path: PRIMARY._G[string:DFSpecialTabV1Box][string:HideDotLine]
DFSpecialTabV1Box.DFSpecialTabV1Box_HideDotLine = function(self, bHide)
  if bHide then
    self._wtDotLineImg:Collapsed()
  else
    self._wtDotLineImg:SelfHitTestInvisible()
  end
end

-- Original source @DFSpecialTabV1Box.lua, lines 75-77.
-- First live path: PRIMARY._G[string:DFSpecialTabV1Box][string:SetBtnIndex]
DFSpecialTabV1Box.DFSpecialTabV1Box_SetBtnIndex = function(self, index)
  self._index = index
end

-- Original source @DFSpecialTabV1Box.lua, lines 79-84.
-- First live path: PRIMARY._G[string:DFSpecialTabV1Box][string:OnDragEnter]
DFSpecialTabV1Box.DFSpecialTabV1Box_OnDragEnter = function(self, inGeometry, inDragDropEvent, operation)
  loginfo("NavTabBtnDragEnter" .. self._index)
  Module.Inventory.Config.Events.evtEquipPanelNavChange:Invoke(self._index - 1)
  Module.Inventory.Config.Events.evtEquipPanelNavDragEnter:Invoke(self._index - 1, operation)
end

return DFSpecialTabV1Box
