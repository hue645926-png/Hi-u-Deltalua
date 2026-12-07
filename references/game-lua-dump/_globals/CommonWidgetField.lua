-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonWidgetField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonWidgetField = {}

-- Original source @CommonWidgetField.lua, lines 167-172.
-- First live path: PRIMARY._G[string:Module][string:CommonWidget][string:Field][string:_warehouseIVPool][string:fPreloadCallback]
CommonWidgetField.Field_warehouseIVPool_fPreloadCallback = function()
  loginfo(string.format("CommonWidgetField:PreloadWarehouseIV Preload done, num=%d, bFraming=%s", num, bFraming and "TRUE" or "FALSE"))
  if task then
    Module.Preload:NotifyAsyncTaskDone(task)
  end
end

return CommonWidgetField
