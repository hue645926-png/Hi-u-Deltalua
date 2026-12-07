-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreloadModule.Logic.PreCreateLogic
-- Debug sources: @PreCreateLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreCreateLogic = {}

-- Original source @PreCreateLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_Frontend].<upvalue:log>
PreCreateLogic.PreCreateUI_Frontend = function(...)
  loginfo("[PreloadLogic - PreCreateLogic]", ...)
end

-- Original source @PreCreateLogic.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_Frontend_ItemView].<upvalue:sublog>
PreCreateLogic.PreCreateUI_Frontend_ItemView = function(...)
  loginfo("[PreloadLogic -PreCreateLogic]    ", ...)
end

-- Original source @PreCreateLogic.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_Frontend]
PreCreateLogic.PreCreateUI_Frontend__L39_43 = function()
  log("PreCreateLogic.PreCreateUI_Frontend() 预加载完成开始分帧创建")
  PreCreateLogic.PreCreateUI_Frontend_ItemView()
end

-- Original source @PreCreateLogic.lua, lines 45-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_Frontend_ItemView]
PreCreateLogic.PreCreateUI_Frontend_ItemView__L45_90 = function()
  sublog("PreCreateLogic.PreCreateUI_Frontend_ItemView() ItemView开始分帧创建")

  local function fPreloadItemViews(task)
    Module.CommonWidget:PreloadWarehouseIV(PreloadConfig.WarehouseIVPreloadNum_Frontend, true, task)
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadItemViews", EGameFlowStageType.SafeHouse, fPreloadItemViews, true)
  PreloadTaskRegLogic.RegisterPreloadTask("PreloadItemViews", EGameFlowStageType.LobbySOLChallenge, fPreloadItemViews, true)

  local function fCleanItemViews()
    Module.CommonWidget:CleanWarehouseIVPool()
  end

  PreloadTaskRegLogic.RegisterUnloadTask("CleanItemViews", EGameFlowStageType.SafeHouse, fCleanItemViews)
  PreloadTaskRegLogic.RegisterUnloadTask("CleanItemViews", EGameFlowStageType.LobbySOLChallenge, fCleanItemViews)
  if Module.CommonWidget.Config.bUseIVCompPool then
    local total = table.nums(PreloadConfig.IVCompPreloadNum_Frontend)
    if 0 < total then
      local function fPreloadIVComps(task)
        for navID, num in pairs(PreloadConfig.IVCompPreloadNum_Frontend) do
          Module.CommonWidget:PreloadIVComponent(navID, num, true, task)
        end
      end
      
      local taskId = PreloadTaskRegLogic.RegisterPreloadTask("PreloadIVComps", EGameFlowStageType.SafeHouse, fPreloadIVComps, true)
      PreloadTaskRegLogic.MarkSubTask(taskId, total)
      
      local function fCleanIVComps()
        Module.CommonWidget:CleanAllIVCompPools()
      end
      
      PreloadTaskRegLogic.RegisterUnloadTask("CleanIVComps", EGameFlowStageType.SafeHouse, fCleanIVComps)
      local challengeTaskId = PreloadTaskRegLogic.RegisterPreloadTask("PreloadIVComps", EGameFlowStageType.LobbySOLChallenge, fPreloadIVComps, true)
      PreloadTaskRegLogic.MarkSubTask(challengeTaskId, total)
      PreloadTaskRegLogic.RegisterUnloadTask("CleanIVComps", EGameFlowStageType.LobbySOLChallenge, fCleanIVComps)
    end
  end
end

-- Original source @PreCreateLogic.lua, lines 92-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_Frontend_Warehouse]
PreCreateLogic.PreCreateUI_Frontend_Warehouse = function()
  sublog("PreCreateLogic.PreCreateUI_Frontend_ItemView() Warehouse开始分帧创建")

  local function fPreloadWarehouseDT(task)
    Module.Inventory:PreloadWarehouseDepositTab(PreloadConfig.WarehouseDTPreloadNum_Frontend)
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadWarehouseDT", EGameFlowStageType.SafeHouse, fPreloadWarehouseDT)

  local function fCleanWarehouseDT()
    Module.Inventory:CleanWarehouseDepositTabPool()
  end

  PreloadTaskRegLogic.RegisterUnloadTask("CleanWarehouseDT", EGameFlowStageType.SafeHouse, fCleanWarehouseDT)
end

-- Original source @PreCreateLogic.lua, lines 112-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_GameSOL]
PreCreateLogic.PreCreateUI_GameSOL = function()
  log("PreCreateLogic.PreCreateUI_GameSOL() 预加载完成开始分帧创建")
  PreCreateLogic.PreCreateUI_GameSOL_ItemView()
  PreCreateLogic.PreCreateUI_GameSOL_ItemViewComponent()
  PreCreateLogic.PreCreateUI_SOLSettlement_ItemViewComponent()
  PreCreateLogic.PreCreateUI_GameSOL_Looting()
  PreCreateLogic.PreCreateUI_GameSOL_ItemDetail()
  PreCreateLogic.PreCreateUI_GameSOL_Rental()
end

-- Original source @PreCreateLogic.lua, lines 122-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_GameSOL_ItemView]
PreCreateLogic.PreCreateUI_GameSOL_ItemView = function()
  sublog("PreCreateLogic.PreCreateUI_GameSOL_ItemView() ItemView开始分帧创建")

  local function fPreloadItemViews(task)
    Module.CommonWidget:PreloadWarehouseIV(PreloadConfig.WarehouseIVPreloadNum_SOL, true, task)
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadItemViews", EGameFlowStageType.Game, fPreloadItemViews, true, fIsSOLOrIntro)

  local function fCleanItemViews()
    Module.CommonWidget:CleanWarehouseIVPool()
  end

  PreloadTaskRegLogic.RegisterUnloadTask("CleanItemViews", EGameFlowStageType.Game, fCleanItemViews, fIsSOLOrIntro)
end

-- Original source @PreCreateLogic.lua, lines 137-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_GameSOL_ItemViewComponent]
PreCreateLogic.PreCreateUI_GameSOL_ItemViewComponent = function()
  if Module.CommonWidget.Config.bUseIVCompPool then
    local total = table.nums(PreloadConfig.IVCompPreloadNum_SOL)
    if 0 < total then
      local function fPreloadIVComps(task)
        for navID, num in pairs(PreloadConfig.IVCompPreloadNum_SOL) do
          Module.CommonWidget:PreloadIVComponent(navID, num, true, task)
        end
      end
      
      local taskId = PreloadTaskRegLogic.RegisterPreloadTask("PreloadIVComps", EGameFlowStageType.Game, fPreloadIVComps, true, fIsSOLOrIntro)
      PreloadTaskRegLogic.MarkSubTask(taskId, total)
      
      local function fCleanIVComps()
        Module.CommonWidget:CleanAllIVCompPools()
      end
      
      PreloadTaskRegLogic.RegisterUnloadTask("CleanIVComps", EGameFlowStageType.Game, fCleanIVComps, fIsSOLOrIntro)
    end
  end
end

-- Original source @PreCreateLogic.lua, lines 160-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_SOLSettlement_ItemViewComponent]
PreCreateLogic.PreCreateUI_SOLSettlement_ItemViewComponent = function()
  if Module.CommonWidget.Config.bUseIVCompPool then
    local total = table.nums(PreloadConfig.IVCompPreloadNum_SOL)
    if 0 < total then
      local function fPreloadIVComps(task)
        for navID, num in pairs(PreloadConfig.IVCompPreloadNum_SOL) do
          Module.CommonWidget:PreloadIVComponent(navID, num, true, task)
        end
      end
      
      local taskId = PreloadTaskRegLogic.RegisterPreloadTask("PreloadIVComps", EGameFlowStageType.GameSettlement, fPreloadIVComps, true, fIsSOLSettlement)
      PreloadTaskRegLogic.MarkSubTask(taskId, total)
      
      local function fCleanIVComps()
        Module.CommonWidget:CleanAllIVCompPools()
      end
      
      PreloadTaskRegLogic.RegisterUnloadTask("CleanIVComps", EGameFlowStageType.GameSettlement, fCleanIVComps)
    end
  end
end

-- Original source @PreCreateLogic.lua, lines 183-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_GameSOL_Looting]
PreCreateLogic.PreCreateUI_GameSOL_Looting = function()
  sublog("PreCreateLogic.PreCreateUI_GameSOL_Looting() Looting开始分帧创建")

  local function fPreloadLootingUI(task)
    Module.Looting:PreCreateUIs(task)
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadLootingUI", EGameFlowStageType.Game, fPreloadLootingUI, true, fIsSOLOrIntro)
end

-- Original source @PreCreateLogic.lua, lines 194-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_GameSOL_ItemDetail]
PreCreateLogic.PreCreateUI_GameSOL_ItemDetail = function()
  sublog("PreCreateLogic.PreCreateUI_GameSOL_ItemDetail() ItemDetail开始分帧创建")

  local function fPreloadItemDetailUI(task)
    Module.ItemDetail:PreCreateSolUIs(task)
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadItemDetailUI", EGameFlowStageType.Game, fPreloadItemDetailUI, true, fIsSOLOrIntro)
end

-- Original source @PreCreateLogic.lua, lines 204-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_GameSOL_Rental]
PreCreateLogic.PreCreateUI_GameSOL_Rental = function()
  sublog("PreCreateLogic.PreCreateUI_GameSOL_Rental() Rental开始分帧创建")

  local function fPreloadArenaEquipRentalUI(task)
    Module.HUD:PreCreateArenaEquipRentalUI(task)
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadArenaEquipRentalUI", EGameFlowStageType.Game, fPreloadArenaEquipRentalUI, true, fIsArenaMode)
end

-- Original source @PreCreateLogic.lua, lines 217-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_GameMP]
PreCreateLogic.PreCreateUI_GameMP = function()
  log("PreCreateLogic.PreCreateUI_GameMP() 预加载完成开始分帧创建")
end

return PreCreateLogic
