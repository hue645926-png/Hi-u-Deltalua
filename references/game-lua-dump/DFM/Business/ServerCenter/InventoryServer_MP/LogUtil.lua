-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_MP
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_MP = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:DoApplyMPItemsByProps].<upvalue:loginfo>
InventoryServer_MP.DoApplyMPItemsByProps = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:DoUseMPTDMArmPropSkinID].<upvalue:logwarning>
InventoryServer_MP.DoUseMPTDMArmPropSkinID = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetOldKillCount].<upvalue:logerror>
InventoryServer_MP.GetOldKillCount = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return InventoryServer_MP
