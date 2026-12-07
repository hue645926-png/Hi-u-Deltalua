-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ServerConfig.CollectionRoomServerConfig
-- Debug sources: @CollectionRoomServerConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomServerConfig = {}

-- Original source @CollectionRoomServerConfig.lua, lines 7-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ServerConfig.CollectionRoomServerConfig][string:LoadItemIds]
CollectionRoomServerConfig.LoadItemIds = function()
  if VersionUtil.IsShipping() then
    return
  end
  CollectionRoomServerConfig.CollectionItemIds = {
    [EShowCabinetType.Display] = {
      {}
    },
    [EShowCabinetType.Special] = {
      {}
    },
    [EShowCabinetType.DIY] = {
      {
        15010010010,
        15010010011,
        15010010012,
        15010010013,
        15010010014,
        15010010015,
        15010010017,
        15010010018,
        15010040001,
        15010040003,
        15010040004,
        15010040005,
        15010050001,
        15020010001,
        15020010002,
        15020010003,
        15020010004
      }
    }
  }
  local table = Facade.TableManager:GetTable("CollectionRoomCollection")
  if table then
    for _, config in pairs(table) do
      local cabinetType = config.SlotType == 1 and EShowCabinetType.Display or EShowCabinetType.Special
      CollectionRoomServerConfig.CollectionItemIds[cabinetType][1][config.SlotID] = tonumber(config.ItemID)
    end
  end
end

return CollectionRoomServerConfig
