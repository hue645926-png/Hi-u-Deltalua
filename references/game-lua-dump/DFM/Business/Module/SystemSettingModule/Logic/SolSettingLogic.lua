-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic
-- Debug sources: @SolSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SolSettingLogic = {}

-- Original source @SolSettingLogic.lua, lines 12-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessPreferMarkItem]
SolSettingLogic.ProcessPreferMarkItem = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bSafeBoxPreferMarkItem = bIsOpen
    Module.Looting:SetSafeBoxPreferMarkItem(bIsOpen)
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 20-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessPreferHighValue]
SolSettingLogic.ProcessPreferHighValue = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bSafeBoxPreferHighValueItem = bIsOpen
    Module.Looting:SetSafeBoxPreferHighValueItem(bIsOpen)
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 28-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessLootingShare_Team]
SolSettingLogic.ProcessLootingShare_Team = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bShareSpoilTeam = bIsOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessLootingShare_All]
SolSettingLogic.ProcessLootingShare_All = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bShareSpoilAll = bIsOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessCloseLootPanel]
SolSettingLogic.ProcessCloseLootPanel = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bHurtCloseLootPanel = bIsOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessSprintCloseLootPanel]
SolSettingLogic.ProcessSprintCloseLootPanel = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bSprintCloseLootPanel = bIsOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 57-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessEnableTreat]
SolSettingLogic.ProcessEnableTreat = function(bOpen)
  if clientSolSetting then
    clientSolSetting.bEnableTreat = bOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessSafeBoxPriceThreshold]
SolSettingLogic.ProcessSafeBoxPriceThreshold = function(num)
  if clientSolSetting then
    clientSolSetting.SafeBoxPriceThreshold = num
    Module.Looting:SetSafeBoxPriceThreshold(num)
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 75-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessOpenRouletteTime]
SolSettingLogic.ProcessOpenRouletteTime = function(num)
  if clientSolSetting then
    clientSolSetting.OpenRouletteTime = num
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessDrugDuration]
SolSettingLogic.ProcessDrugDuration = function(num)
  if clientSolSetting then
    clientSolSetting.DrugDuration = num
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessShareSpoils]
SolSettingLogic.ProcessShareSpoils = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bShareSpoils = bIsOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessDisassembleGun]
SolSettingLogic.ProcessDisassembleGun = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bCanDisassembleGun = bIsOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessAuction]
SolSettingLogic.ProcessAuction = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bIsAuctionAutoOrganize = bIsOpen
    clientSolSetting:SaveDataConfig()
    Module.Auction:SwitchAutoSortMode(bIsOpen)
  end
end

-- Original source @SolSettingLogic.lua, lines 114-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessInventoryAutoNewLine]
SolSettingLogic.ProcessInventoryAutoNewLine = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bInventoryAutoNewline = bIsOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 122-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessAutoSort]
SolSettingLogic.ProcessAutoSort = function(bIsOpen)
  if clientSolSetting then
    clientSolSetting.bInventorySortEveryEnter = bIsOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 129-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessInfantryVision]
SolSettingLogic.ProcessInfantryVision = function(num)
  if clientSolSetting then
    clientSolSetting.InfantryVision = num
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 136-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessVehicleVision]
SolSettingLogic.ProcessVehicleVision = function(num)
  if clientSolSetting then
    clientSolSetting.VehicleVision = num
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 143-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessAirPlaneVision]
SolSettingLogic.ProcessAirPlaneVision = function(num)
  if clientSolSetting then
    clientSolSetting.AirPlaneVision = num
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 150-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessMpMapScale]
SolSettingLogic.ProcessMpMapScale = function(num)
  if clientSolSetting then
    clientSolSetting.MpMapScale = num
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 157-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessMapAutoRotateSol]
SolSettingLogic.ProcessMapAutoRotateSol = function(bOpen)
  if clientSolSetting then
    clientSolSetting.bMapAutoRotateSol = bOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 164-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:ProcessMapAutoRotateMp]
SolSettingLogic.ProcessMapAutoRotateMp = function(bOpen)
  if clientSolSetting then
    clientSolSetting.bMapAutoRotateMp = bOpen
    clientSolSetting:SaveDataConfig()
  end
end

-- Original source @SolSettingLogic.lua, lines 172-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:GetDataByID]
SolSettingLogic.GetDataByID = function(id)
  if clientSolSetting then
    return clientSolSetting[id]
  end
end

-- Original source @SolSettingLogic.lua, lines 178-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SolSettingLogic][string:GetDisassembleGun]
SolSettingLogic.GetDisassembleGun = function(id)
  if clientSolSetting then
    return clientSolSetting.bCanDisassembleGun
  end
end

return SolSettingLogic
