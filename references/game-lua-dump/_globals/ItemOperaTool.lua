-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ItemOperaTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemOperaTool = {}

-- Original source @ItemOperaTool.lua, lines 2410-2417.
-- First live path: PRIMARY._G[string:EnableAutoLootOnPC]
ItemOperaTool.EnableAutoLootOnPC = function(bEnable)
  if not IsHD() then
    return
  end
  ItemOperaTool.bAutoLootOnPCEnabled = bEnable
  ItemSlot.bNeedOrderItemsOnPC = bEnable
  DFMGlobalEvents.evtAutoLootOnPCEnabledOrNot:Invoke(bEnable)
end

-- Original source @ItemOperaTool.lua, lines 2419-2425.
-- First live path: PRIMARY._G[string:PreviewRoomTest]
ItemOperaTool.PreviewRoomTest = function(GUID)
  if GUID then
    Module.PreviewRoom:EnterPreviewRoomByGid(GUID, nil)
  else
    Module.PreviewRoom:EnterPreviewRoom(nil, nil)
  end
end

return ItemOperaTool
