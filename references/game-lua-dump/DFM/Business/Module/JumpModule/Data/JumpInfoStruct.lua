-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpModule.Data.JumpInfoStruct
-- Debug sources: @JumpInfoStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpInfoStruct = {}

-- Original source @JumpInfoStruct.lua, lines 12-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpInfoStruct][string:Ctor]
JumpInfoStruct.Ctor = function(self, jumpToModule, beginStackDepth, uiNavIdList, jumpType, backType)
  self.beginStackUIDepth = 0
  self.endStackUIDepth = 0
  self.uiNum = 0
  self.uiNavIdList = {}
  self.jumpToModule = "None"
  self.jumpType = 0
  self.backType = 0
  self:InitInfo(jumpToModule, beginStackDepth, uiNavIdList, jumpType, backType)
end

-- Original source @JumpInfoStruct.lua, lines 24-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpInfoStruct][string:InitInfo]
JumpInfoStruct.InitInfo = function(self, jumpToModule, beginStackDepth, uiNavIdList, jumpType, backType)
  uiNavIdList = setdefault(uiNavIdList, {})
  self.uiNum = #uiNavIdList
  self.uiNavIdList = uiNavIdList
  self.beginStackUIDepth = beginStackDepth
  self.endStackUIDepth = beginStackDepth + self.uiNum
  self.jumpToModule = jumpToModule or "None"
  self.jumpType = jumpType or Module.Jump.Config.EJumpType.KeepModuleSingle
  self.backType = backType or Module.Jump.Config.EJumpBackType.CloseThisModule
end

-- Original source @JumpInfoStruct.lua, lines 35-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpInfoStruct][string:SetUINavList]
JumpInfoStruct.SetUINavList = function(self, uiNavIdList)
  if not uiNavIdList or #uiNavIdList == 0 then
    return
  end
  self.uiNum = #uiNavIdList
  self.uiNavIdList = uiNavIdList
  self.endStackUIDepth = self.beginStackUIDepth + self.uiNum
end

-- Original source @JumpInfoStruct.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.Data.JumpInfoStruct][string:SetBeginStackDepth]
JumpInfoStruct.SetBeginStackDepth = function(self, beginStackDepth)
  self.uiNum = #self.uiNavIdList
  self.beginStackUIDepth = beginStackDepth
  self.endStackUIDepth = self.beginStackUIDepth + self.uiNum
end

return JumpInfoStruct
