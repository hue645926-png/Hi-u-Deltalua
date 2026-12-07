-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.DFUtil.AnimManager
-- Debug source: @AnimManager.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/DFUtil/AnimManager.lua
-- Native chunk: module_bytecode/000023_AnimManager.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Default = require("DFM.Business.DataStruct.Common.Base.Default")
local Promise = require("DFM.Business.DataStruct.Common.Base.Promise")
local AnimManager = {}
AnimManager._AnimParamDefaults = {
  pos = 0,
  loopCnt = 1,
  playMode = EUMGSequencePlayMode.Forward,
  speed = 1,
  bRestoreState = false
}

function AnimManager.Create(ownerUI)
  local obj = {
    owner = ownerUI,
    animCallbackTable = {}
  }
  
  function obj:PlayAnimThen(anim, params, thenCallback)
    if params == nil then
      params = {}
    end
    if anim == nil then
      if thenCallback then
        thenCallback()
      end
      local p = Promise:NewIns(function()
      end)
      p:Resolve()
      return p
    end
    Default.FillDefault(params, AnimManager._AnimParamDefaults)
    self.owner:PlayAnimation(anim, params.pos, params.loopCnt, params.playMode, params.speed, params.bRestoreState)
    local p = Promise:NewIns(function()
    end)
    self.animCallbackTable[anim] = function()
      if thenCallback then
        thenCallback()
      end
      p:Resolve()
    end
    return p
  end
  
  function ownerUI:PlayAnimThen(anim, params, thenCallback)
    return obj:PlayAnimThen(anim, params, thenCallback)
  end
  
  function ownerUI:OnAnimFinished(anim)
    if obj and obj.animCallbackTable and obj.animCallbackTable[anim] then
      obj.animCallbackTable[anim]()
      obj.animCallbackTable[anim] = nil
    end
  end
  
  return obj
end

return AnimManager
