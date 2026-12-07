-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @InventoryModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryModule = {}

-- Original source @InventoryModule.lua, lines 26-28.
-- First live path: PRIMARY.debug.registry[number:2327].<upvalue:log>
InventoryModule.log = function(...)
  loginfo("[InventoryModule]", ...)
end

-- Original source @InventoryModule.lua, lines 250-285.
-- First live path: PRIMARY.debug.registry[number:2327]
InventoryModule.InventoryModule = function(self, ViewportSizeX, ViewportSizeY)
  log("[InventorySize]_OnNotifyResolutionResized_V4====ViewportSize:", ViewportSizeX, ViewportSizeY)
  if IsHD() then
    log("Target size(HD)", ITEM_UNIT_SIZE_HD_CONSTANT)
    self:UpdateItemUnitSize(ITEM_UNIT_SIZE_HD_CONSTANT)
    return
  end
  if self.Config.bUseSpecialItemViewSizeRuleForMobileWarehouse then
    local currentStackUIId = Facade.UIManager:GetCurrentStackUIId()
    if currentStackUIId == UIName2ID.WarehouseMain or currentStackUIId == UIName2ID.EvacuatePrivateTrophyInfoView then
      return
    end
  end
  local DPI = UWidgetLayoutLibrary.GetViewportScale(GetWorld())
  log("[InventorySize]DPI:", DPI)
  local SafePadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  log("[InventorySize]SafePadding:", SafePadding.X, SafePadding.Y, SafePadding.Z, SafePadding.W)
  local ScreenWidth = ViewportSizeX / DPI - SafePadding.X - SafePadding.Z
  local CompareWidth = 2560
  local MinSize = 140
  local MaxSize = 150
  local RowCount = 15
  local TargetSize = MinSize + (ScreenWidth - CompareWidth) / RowCount
  TargetSize = math.min(TargetSize, MaxSize)
  self:UpdateItemUnitSize(TargetSize)
end

return InventoryModule
