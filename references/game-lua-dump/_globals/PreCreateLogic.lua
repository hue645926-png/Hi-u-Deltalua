-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PreCreateLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreCreateLogic = {}

-- Original source @PreCreateLogic.lua, lines 48-50.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:19][string:fTask]
PreCreateLogic.Field_allPreloadTasks_fTask = function(task)
  Module.CommonWidget:PreloadWarehouseIV(PreloadConfig.WarehouseIVPreloadNum_Frontend, true, task)
end

-- Original source @PreCreateLogic.lua, lines 125-127.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:52][string:fTask]
PreCreateLogic.Field_allPreloadTasks_fTask__L125_127 = function(task)
  Module.CommonWidget:PreloadWarehouseIV(PreloadConfig.WarehouseIVPreloadNum_SOL, true, task)
end

-- Original source @PreCreateLogic.lua, lines 130-132.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allUnloadTasks][number:53][string:fTask]
PreCreateLogic.Field_allUnloadTasks_fTask = function()
  Module.CommonWidget:CleanWarehouseIVPool()
end

-- Original source @PreCreateLogic.lua, lines 142-146.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:54][string:fTask]
PreCreateLogic.Field_allPreloadTasks_fTask__L142_146 = function(task)
  for navID, num in pairs(PreloadConfig.IVCompPreloadNum_SOL) do
    Module.CommonWidget:PreloadIVComponent(navID, num, true, task)
  end
end

-- Original source @PreCreateLogic.lua, lines 174-176.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allUnloadTasks][number:57][string:fTask]
PreCreateLogic.Field_allUnloadTasks_fTask__L174_176 = function()
  Module.CommonWidget:CleanAllIVCompPools()
end

-- Original source @PreCreateLogic.lua, lines 186-188.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:58][string:fTask]
PreCreateLogic.Field_allPreloadTasks_fTask__L186_188 = function(task)
  Module.Looting:PreCreateUIs(task)
end

-- Original source @PreCreateLogic.lua, lines 197-199.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:59][string:fTask]
PreCreateLogic.Field_allPreloadTasks_fTask__L197_199 = function(task)
  Module.ItemDetail:PreCreateSolUIs(task)
end

-- Original source @PreCreateLogic.lua, lines 207-209.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:60][string:fTask]
PreCreateLogic.Field_allPreloadTasks_fTask__L207_209 = function(task)
  Module.HUD:PreCreateArenaEquipRentalUI(task)
end

return PreCreateLogic
