-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.PartsDisplayTool
-- Debug sources: @PartsDisplayTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PartsDisplayTool = {}

-- Original source @PartsDisplayTool.lua, lines 10-20.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:ShowDisplayItem].<upvalue:CallPartsDisplay>
PartsDisplayTool.ShowDisplayItem = function(FuncName, ...)
  local actor = APartsDisplay.Get(GetWorld())
  if not actor then
    return
  end
  local func = actor[FuncName]
  if not func then
    return
  end
  return func(actor, ...)
end

-- Original source @PartsDisplayTool.lua, lines 22-36.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:RefreshPartsDisplayObj]
PartsDisplayTool.RefreshPartsDisplayObj = function(Item)
  if Item then
    local itemInfo = ItemConfigTool.GetItemConfigById(Item.id)
    local size = FVector2D(itemInfo.Width, itemInfo.Length)
    local weaponFeature = Item:GetFeature(EFeatureType.Weapon)
    local adapterFeature = Item:GetFeature(EFeatureType.Adapter)
    if weaponFeature and weaponFeature:IsWeapon() or adapterFeature and adapterFeature:IsAdapter() then
      PartsDisplayTool.ShowDisplayWeapon(Item:GetRawDescObj())
    else
      PartsDisplayTool.ShowDisplayItem(Item.id, size)
    end
  else
    logerror("PartsDisplayTool.RefreshPartsDisplayObj item nil!")
  end
end

-- Original source @PartsDisplayTool.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:ShowDisplayItem]
PartsDisplayTool.ShowDisplayItem__L38_40 = function(ItemId, size)
  CallPartsDisplay("ShowDisplayItem", ItemId, size)
end

-- Original source @PartsDisplayTool.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:ShowDisplayWeapon]
PartsDisplayTool.ShowDisplayWeapon = function(desc)
  CallPartsDisplay("ShowDisplayWeapon", desc)
end

-- Original source @PartsDisplayTool.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:RotateDisplayItem]
PartsDisplayTool.RotateDisplayItem = function(DeltaYaw)
  CallPartsDisplay("RotateDisplayItem", DeltaYaw)
end

-- Original source @PartsDisplayTool.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:RotateDisplayItemAllRound]
PartsDisplayTool.RotateDisplayItemAllRound = function(DeltaYaw, DeltaRoll)
  CallPartsDisplay("RotateDisplayItemAllRound", DeltaYaw, DeltaRoll)
end

-- Original source @PartsDisplayTool.lua, lines 59-80.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:CreateSceneCaptureAndChangeDynamicMaterial]
PartsDisplayTool.CreateSceneCaptureAndChangeDynamicMaterial = function(image, bIsHighResolution, bIsFrontEnd, ItemId)
  bIsHighResolution = setdefault(bIsHighResolution, false)
  bIsFrontEnd = setdefault(bIsFrontEnd, true)
  ItemId = setdefault(ItemId, 0)
  PartsDisplayTool.ClearSceneCaptureAndAttachedComp()
  local mat = image:GetDynamicMaterial()
  if not mat then
    logerror("PartsDisplayTool.CreateSceneCaptureAndChangeDynamicMaterial mat nil!")
  end
  local tex
  if bIsFrontEnd then
    tex = PartsDisplayTool._CreateSceneCapture2D(bIsHighResolution, 0, bIsFrontEnd)
  else
    tex = PartsDisplayTool._CreateSceneCapture2D(bIsHighResolution, ItemId, bIsFrontEnd)
  end
  if not tex then
    logerror("PartsDisplayTool.CreateSceneCaptureAndChangeDynamicMaterial tex nil!")
  end
  if mat and tex then
    mat:SetTextureParameterValue("DynamicTex", tex)
  end
end

-- Original source @PartsDisplayTool.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:GetVectorDistance]
PartsDisplayTool.GetVectorDistance = function()
  CallPartsDisplay("GetVectorDistance")
end

-- Original source @PartsDisplayTool.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:ClearSceneCaptureAndAttachedComp]
PartsDisplayTool.ClearSceneCaptureAndAttachedComp = function()
  CallPartsDisplay("ClearSceneCapture")
  CallPartsDisplay("ClearAttachedComp")
end

-- Original source @PartsDisplayTool.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:_CreateSceneCapture2D]
PartsDisplayTool.CreateSceneCapture2D = function(bIsHighResolution, ItemId, bIsFrontEnd)
  return CallPartsDisplay("CreateSceneCapture2D", bIsHighResolution, ItemId, bIsFrontEnd)
end

-- Original source @PartsDisplayTool.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:CloseLookAndMoveInput]
PartsDisplayTool.CloseLookAndMoveInput = function()
  CallPartsDisplay("CloseLookAndMoveInput")
end

-- Original source @PartsDisplayTool.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:OpenLookAndMoveInput]
PartsDisplayTool.OpenLookAndMoveInput = function()
  CallPartsDisplay("OpenLookAndMoveInput")
end

-- Original source @PartsDisplayTool.lua, lines 103-113.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:TickRotateModel]
PartsDisplayTool.TickRotateModel = function()
end

-- Original source @PartsDisplayTool.lua, lines 115-120.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.PartsDisplayTool][string:DestroyTickRotateModel]
PartsDisplayTool.DestroyTickRotateModel = function()
  if tickHandle then
    tickHandle:Release()
    tickHandle = nil
  end
end

return PartsDisplayTool
