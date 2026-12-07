-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2
-- Debug sources: @TopBarHD2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDIrisSafeHouseUINavLogic2 = {}

-- Original source @TopBarHD2.lua, lines 1082-1091.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.HDIrisSafeHouseUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:3][string:reddotTrieTabRegItem][string:reddotDataConfigWithStyleList][number:1][string:reddotStyle][string:fPlaceOperation]
HDIrisSafeHouseUINavLogic2.reddotDataConfigWithStyleList_reddotStyle_fPlaceOperation = function(reddot)
  local anchors = FAnchors()
  anchors.Minimum = FVector2D(1, 0)
  anchors.Maximum = FVector2D(1, 0)
  local canvasSlot = reddot.Slot
  canvasSlot:SetAnchors(anchors)
  canvasSlot:SetPosition(FVector2D(0, -8))
  canvasSlot:SetAlignment(FVector2D(1, 0))
end

return HDIrisSafeHouseUINavLogic2
