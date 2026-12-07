-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UIDataStruct.ImageOutline
-- Debug source: @ImageOutline.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UIDataStruct/ImageOutline.lua
-- Native chunk: module_bytecode/000117_ImageOutline.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local ImageOutline = {}

function ImageOutline.New(wtImage)
  local obj = setmetatable({}, {__index = ImageOutline})
  obj:Init(wtImage)
  return obj
end

function ImageOutline:Init(wtImage)
  local material = wtImage:GetOverrideMaterial()
  local dynamicMaterial = UKismetMaterialLibrary.CreateDynamicMaterialInstance(wtImage, material, "None")
  wtImage:SetOverrideMaterial(dynamicMaterial)
  self._dynamicMaterial = dynamicMaterial
  self._wtImage = wtImage
end

function ImageOutline:ToggleOutline(bVisible)
  if bVisible then
    self._dynamicMaterial:SetScalarParameterValue("OutLineAlpha", 3)
    self._dynamicMaterial:SetVectorParameterValue("GlowColor", FLinearColor(1, 1, 1, 1))
  else
    self._dynamicMaterial:SetScalarParameterValue("OutLineAlpha", 0)
    self._dynamicMaterial:SetVectorParameterValue("GlowColor", FLinearColor(1, 1, 1, 0))
  end
end

return ImageOutline
