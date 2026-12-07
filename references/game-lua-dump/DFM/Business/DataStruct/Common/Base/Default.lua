-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Default
-- Debug source: @Default.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Default.lua
-- Native chunk: module_bytecode/000029_Default.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Default = {}

function Default.FillDefault(receiver, template)
  for k, v in pairs(template) do
    if receiver[k] == nil then
      receiver[k] = v
    end
  end
end

return Default
