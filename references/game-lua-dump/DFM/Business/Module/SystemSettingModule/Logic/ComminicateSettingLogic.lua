-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic
-- Debug sources: @ComminicateSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ComminicateSettingLogic = {}

-- Original source @ComminicateSettingLogic.lua, lines 14-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessAddSolChat]
ComminicateSettingLogic.ProcessAddSolChat = function(value, index)
  if clientComminicateSetting then
    local solChatArray = clientComminicateSetting.SolChatArray
    if index then
      solChatArray:Insert(index, value)
    else
      solChatArray:Add(value)
    end
    clientComminicateSetting.SolChatArray = solChatArray
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 27-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessAddRaidChat]
ComminicateSettingLogic.ProcessAddRaidChat = function(value, index)
  if clientComminicateSetting then
    if index then
      clientComminicateSetting.RaidChatArray:Insert(index, value)
    else
      clientComminicateSetting.RaidChatArray:Add(value)
    end
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 38-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessAddBattleChat]
ComminicateSettingLogic.ProcessAddBattleChat = function(value, index)
  if clientComminicateSetting then
    if index then
      clientComminicateSetting.BattleChatArray:Insert(index, value)
    else
      clientComminicateSetting.BattleChatArray:Add(value)
    end
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 49-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessMinusSolChat]
ComminicateSettingLogic.ProcessMinusSolChat = function(index)
  if clientComminicateSetting then
    local solChatArray = clientComminicateSetting.SolChatArray
    solChatArray:Remove(index)
    clientComminicateSetting.SolChatArray = solChatArray
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 58-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessMinusBattleChat]
ComminicateSettingLogic.ProcessMinusBattleChat = function(index)
  if clientComminicateSetting then
    clientComminicateSetting.BattleChatArray:Remove(index)
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 66-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessMinusRaidChat]
ComminicateSettingLogic.ProcessMinusRaidChat = function(index)
  if clientComminicateSetting then
    clientComminicateSetting.RaidChatArray:Remove(index)
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 73-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessbOpenFlag]
ComminicateSettingLogic.ProcessbOpenFlag = function(index, bOpen)
  if clientComminicateSetting then
    clientComminicateSetting.bOpenFlag:Add(index, bOpen)
    clientComminicateSetting:SaveDataConfig()
    if DFMSystemSettingHelper then
      DFMSystemSettingHelper:MarkingButtonChangeBroadcast()
    end
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessSceneOption]
ComminicateSettingLogic.ProcessSceneOption = function(bOpen)
  if clientComminicateSetting then
    clientComminicateSetting.bMPSingleClickCreateLocMark = bOpen
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 90-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessbOpenFlagVoice]
ComminicateSettingLogic.ProcessbOpenFlagVoice = function(index, bOpen)
  if clientComminicateSetting then
    clientComminicateSetting.bOpenFlagVoice:Add(index, bOpen)
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 98-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessbOpenTextChatInGame]
ComminicateSettingLogic.ProcessbOpenTextChatInGame = function(bOpen)
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if clientComminicateSetting then
    clientComminicateSetting.bOpenTextChatInGame = bOpen
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 110-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessRouletteColorA]
ComminicateSettingLogic.ProcessRouletteColorA = function(index, value)
  if clientComminicateSetting then
    clientComminicateSetting.RouletteColorA:Add(index, value)
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 117-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessFlagColorA]
ComminicateSettingLogic.ProcessFlagColorA = function(index, value)
  if clientComminicateSetting then
    clientComminicateSetting.FlagColorA:Add(index, value)
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 124-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessMPSingleClickCreateLocMark]
ComminicateSettingLogic.ProcessMPSingleClickCreateLocMark = function(value)
  if clientComminicateSetting then
    clientComminicateSetting.bMPSingleClickCreateLocMark = value
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 131-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessBattleFlagSize]
ComminicateSettingLogic.ProcessBattleFlagSize = function(value)
  if clientComminicateSetting then
    clientComminicateSetting.BattleFlagSize = value
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 138-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessBattleFlagColorA]
ComminicateSettingLogic.ProcessBattleFlagColorA = function(value)
  if clientComminicateSetting then
    clientComminicateSetting.BattleFlagColorA = value
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 145-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessAutoMarkingTeammateWishItem]
ComminicateSettingLogic.ProcessAutoMarkingTeammateWishItem = function(bOpen)
  if clientComminicateSetting then
    clientComminicateSetting.bAutoMarkingTeammateWishItem = bOpen
    clientComminicateSetting:SaveDataConfig()
  end
end

-- Original source @ComminicateSettingLogic.lua, lines 152-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ComminicateSettingLogic][string:ProcessSecondLanguage]
ComminicateSettingLogic.ProcessSecondLanguage = function(secondLanguage)
  if clientComminicateSetting then
    clientComminicateSetting.SecondLanguage = secondLanguage
    clientComminicateSetting:SaveDataConfig()
  end
end

return ComminicateSettingLogic
