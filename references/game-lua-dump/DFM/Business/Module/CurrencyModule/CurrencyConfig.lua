-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CurrencyModule.CurrencyConfig
-- Debug sources: @CurrencyConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CurrencyConfig = {}

-- Original source @CurrencyConfig.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:28]
CurrencyConfig.OverrideGetNumFunc = function()
  local ret = Server.CollectionServer:GetCollectionItemsNumById(ECurrencyItemId.Reinvention)
  return ret
end

-- Original source @CurrencyConfig.lua, lines 33-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:36]
CurrencyConfig.OverrideGetNumFunc__L33_39 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.ActivityMandel1)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:37]
CurrencyConfig.OverrideGetNumFunc__L40_46 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.ActivityMandel2)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:38]
CurrencyConfig.OverrideGetNumFunc__L47_53 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.ActivityMandel3)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 54-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:65]
CurrencyConfig.OverrideGetNumFunc__L54_60 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.ActivityMandel4)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 61-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:79]
CurrencyConfig.OverrideGetNumFunc__L61_67 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.ActivityMandel5)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 68-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:105]
CurrencyConfig.OverrideGetNumFunc__L68_74 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.ActivityMandel6)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 75-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:131]
CurrencyConfig.OverrideGetNumFunc__L75_81 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.ActivityMandel7)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 82-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:154]
CurrencyConfig.OverrideGetNumFunc__L82_88 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.ActivityMandel8)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 89-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:39]
CurrencyConfig.OverrideGetNumFunc__L89_95 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel1)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 96-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:40]
CurrencyConfig.OverrideGetNumFunc__L96_102 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel2)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 103-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:41]
CurrencyConfig.OverrideGetNumFunc__L103_109 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel3)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 110-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:46]
CurrencyConfig.OverrideGetNumFunc__L110_116 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel4)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 117-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:54]
CurrencyConfig.OverrideGetNumFunc__L117_123 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel5)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 124-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:64]
CurrencyConfig.OverrideGetNumFunc__L124_130 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel6)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 131-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:78]
CurrencyConfig.OverrideGetNumFunc__L131_137 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel7)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 138-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:106]
CurrencyConfig.OverrideGetNumFunc__L138_144 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel8)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 145-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:130]
CurrencyConfig.OverrideGetNumFunc__L145_151 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel9)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 152-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:153]
CurrencyConfig.OverrideGetNumFunc__L152_158 = function()
  local mandel = Server.CollectionServer:GetCollectionPropById(ECurrencyItemId.Mandel10)
  if mandel == nil then
    return 0
  end
  return mandel.num
end

-- Original source @CurrencyConfig.lua, lines 161-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:133]
CurrencyConfig.OverrideGetNumFunc__L161_166 = function()
  if rawget(Server, "EsportsServer") then
    return Server.EsportsServer:GetCurrencyNumByItemId(ECurrencyItemId.EsportsTeamSupportToken)
  end
  return 0
end

-- Original source @CurrencyConfig.lua, lines 168-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyConfig][string:OverrideGetNumFunc][number:134]
CurrencyConfig.OverrideGetNumFunc__L168_173 = function()
  if rawget(Server, "EsportsServer") then
    return Server.EsportsServer:GetCurrencyNumByItemId(ECurrencyItemId.EsportsBettingToken)
  end
  return 0
end

return CurrencyConfig
