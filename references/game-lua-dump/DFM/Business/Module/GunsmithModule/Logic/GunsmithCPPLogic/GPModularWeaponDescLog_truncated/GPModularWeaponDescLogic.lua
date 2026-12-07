-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>
-- Debug sources: @GPModularWeaponDescLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GPModularWeaponDescLog_truncated = {}

-- Original source @GPModularWeaponDescLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:Malloc]
GPModularWeaponDescLog_truncated.Malloc = function()
  return UGPModularWeaponDesc()
end

-- Original source @GPModularWeaponDescLogic.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:ClearTree]
GPModularWeaponDescLog_truncated.ClearTree = function(desc)
  if isinvalid(desc) then
    return
  end
  desc:CleanTree()
end

-- Original source @GPModularWeaponDescLogic.lua, lines 27-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:BuildFromModularWeaponDesc]
GPModularWeaponDescLog_truncated.BuildFromModularWeaponDesc = function(src, dest)
  if src == nil then
    return
  end
  if dest == nil then
    GPModularWeaponDescLogic.ClearTree(src)
  end
  src:BuildFromModularWeaponDesc(dest)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:DecodeParentSocketGUIDFromSocketGUID]
GPModularWeaponDescLog_truncated.DecodeParentSocketGUIDFromSocketGUID = function(guid)
  return UGPModularWeaponDesc.DecodeParentSocketGUIDFromSocketGUID(guid)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:DecodeSocketIDFromSocketGUID]
GPModularWeaponDescLog_truncated.DecodeSocketIDFromSocketGUID = function(guid)
  return UGPModularWeaponDesc.DecodeSocketIDFromSocketGUID(guid)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:SetPartNodeGUID]
GPModularWeaponDescLog_truncated.SetPartNodeGUID = function(desc, socketGUID, guid)
  if isinvalid(desc) then
    return
  end
  desc:SetPartNodeGUIDFromSocketGUID(socketGUID, guid)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 54-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:SetPartNodeBindType]
GPModularWeaponDescLog_truncated.SetPartNodeBindType = function(desc, socketGUID, BindType)
  if isinvalid(desc) then
    return
  end
  desc:SetPartNodeBindTypeFromSocketGUID(socketGUID, BindType)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 61-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:SetPartNodeBindPlayerId]
GPModularWeaponDescLog_truncated.SetPartNodeBindPlayerId = function(desc, socketGUID, BindPlayerId)
  if isinvalid(desc) then
    return
  end
  desc:SetPartNodeBindPlayerIdFromSocketGUID(socketGUID, BindPlayerId)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 68-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:SetSocketFlagFromSocketGUID]
GPModularWeaponDescLog_truncated.SetSocketFlagFromSocketGUID = function(desc, socketGUID, flag)
  if isinvalid(desc) then
    return
  end
  desc:SetSocketFlagFromSocketGUID(socketGUID, flag)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 75-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetWeaponPartNodeFromSocketGUID]
GPModularWeaponDescLog_truncated.GetWeaponPartNodeFromSocketGUID = function(desc, socketGUID)
  if isinvalid(desc) then
    return nil
  end
  return desc:GetWeaponPartNodeFromSocketGUID(socketGUID)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 82-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetWeaponDescriptionSocketItemIDs]
GPModularWeaponDescLog_truncated.GetWeaponDescriptionSocketItemIDs = function(desc, socketGUID)
  local itemID = 0
  local itemGUID = 0
  local flag = 0

  local function fcallback()
    return itemID, itemGUID, flag
  end

  local node = GPModularWeaponDescLogic.GetWeaponPartNodeFromSocketGUID(desc, socketGUID)
  if node == nil then
    return fcallback()
  end
  itemID = node.ItemId
  itemGUID = node.GUID
  flag = node.Flag
  return fcallback()
end

-- Original source @GPModularWeaponDescLogic.lua, lines 101-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetWeaponPartNodeIDFromSocketGUID]
GPModularWeaponDescLog_truncated.GetWeaponPartNodeIDFromSocketGUID = function(desc, socketGUID)
  local node = GPModularWeaponDescLogic.GetWeaponPartNodeFromSocketGUID(desc, socketGUID)
  if node == nil then
    return 0
  end
  local itemID = node.ItemId
  local guid = node.GUID
  return itemID, guid
end

-- Original source @GPModularWeaponDescLogic.lua, lines 111-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetWeaponPartNodeFlagFromSocketGUID]
GPModularWeaponDescLog_truncated.GetWeaponPartNodeFlagFromSocketGUID = function(desc, socketGUID)
  local node = GPModularWeaponDescLogic.GetWeaponPartNodeFromSocketGUID(desc, socketGUID)
  if node == nil then
    return 0
  end
  return node.Flag
end

-- Original source @GPModularWeaponDescLogic.lua, lines 120-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:SetSkinFromPbWeaponSkinInfoParam]
GPModularWeaponDescLog_truncated.SetSkinFromPbWeaponSkinInfoParam = function(desc, skinInfoParam)
  if isinvalid(skinInfoParam) then
    skinInfoParam = WeaponAssemblyTool.GetNewPbWeaponSkinInfoParam()
  end
  WeaponAssemblyTool.SetPbWeaponSkinInfoParam2WeaponDescription(desc, skinInfoParam)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 128-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:SetSkinFromPendantInfo]
GPModularWeaponDescLog_truncated.SetSkinFromPendantInfo = function(desc, pendantInfo)
  if isinvalid(pendantInfo) then
    pendantInfo = WeaponAssemblyTool.GetNewPendantInfo()
  end
  WeaponAssemblyTool.SetSkinInfoFromPendantInfo(desc, pendantInfo)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 136-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetSkinID]
GPModularWeaponDescLog_truncated.GetSkinID = function(desc)
  if isinvalid(desc) then
    return 0
  end
  return desc:GetSkinInfo().SkinId
end

-- Original source @GPModularWeaponDescLogic.lua, lines 144-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetSkinGUID]
GPModularWeaponDescLog_truncated.GetSkinGUID = function(desc)
  if isinvalid(desc) then
    return 0
  end
  return desc:GetSkinInfo().SkinGid
end

-- Original source @GPModularWeaponDescLogic.lua, lines 152-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetSkinFancyColorID]
GPModularWeaponDescLog_truncated.GetSkinFancyColorID = function(desc)
  if isinvalid(desc) then
    return 0
  end
  return desc:GetSkinInfo().FancyColorID
end

-- Original source @GPModularWeaponDescLogic.lua, lines 160-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetSkinLockAllAppearance]
GPModularWeaponDescLog_truncated.GetSkinLockAllAppearance = function(desc)
  if isinvalid(desc) then
    return 0
  end
  return desc:GetSkinInfo().bLockApperance
end

-- Original source @GPModularWeaponDescLogic.lua, lines 168-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetPendantID]
GPModularWeaponDescLog_truncated.GetPendantID = function(desc)
  if isinvalid(desc) then
    return 0
  end
  return desc:GetSkinInfo().PendantInfo.PendantId
end

-- Original source @GPModularWeaponDescLogic.lua, lines 176-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetPendantGUID]
GPModularWeaponDescLog_truncated.GetPendantGUID = function(desc)
  if isinvalid(desc) then
    return 0
  end
  return desc:GetSkinInfo().PendantInfo.PendantGUID
end

-- Original source @GPModularWeaponDescLogic.lua, lines 185-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:SetPendantInfo]
GPModularWeaponDescLog_truncated.SetPendantInfo = function(desc, pendantInfo)
  if isinvalid(desc) then
    return
  end
  return desc:AttachPendantWithParam(pendantInfo)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:IsSimulateState]
GPModularWeaponDescLog_truncated.IsSimulateState = function(socketFlag)
  return UGPModularWeaponDesc.IsSimulateState(socketFlag)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 199-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:IsSimulateStateBySocketGUID]
GPModularWeaponDescLog_truncated.IsSimulateStateBySocketGUID = function(desc, socketGUID)
  if isinvalid(desc) then
    return false
  end
  return desc:IsSimulateStateBySocketGUID(socketGUID)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:IsSelfSimulateState]
GPModularWeaponDescLog_truncated.IsSelfSimulateState = function(socketFlag)
  return UGPModularWeaponDesc.IsSelfSimulateState(socketFlag)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 212-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:IsSelfSimulateStateBySocketGUID]
GPModularWeaponDescLog_truncated.IsSelfSimulateStateBySocketGUID = function(desc, socketGUID)
  if isinvalid(desc) then
    return false
  end
  return desc:IsSelfSimulateStateBySocketGUID(socketGUID)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:IsParentSimulateState]
GPModularWeaponDescLog_truncated.IsParentSimulateState = function(socketFlag)
  return UGPModularWeaponDesc.IsParentSimulateState(socketFlag)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 225-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:IsParentSimulateStateBySocketGUID]
GPModularWeaponDescLog_truncated.IsParentSimulateStateBySocketGUID = function(desc, socketGUID)
  if isinvalid(desc) then
    return false
  end
  return desc:IsParentSimulateStateBySocketGUID(socketGUID)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 233-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:RefreshSocketNodeFlag]
GPModularWeaponDescLog_truncated.RefreshSocketNodeFlag = function(desc)
  if isinvalid(desc) then
    return
  end
  UAssembleWeaponDataLibrary.RefreshSocketNodeFlagFromWeaponDesc(desc, 0, false)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetPartsDefaultItemInfoFromDesc]
GPModularWeaponDescLog_truncated.GetPartsDefaultItemInfoFromDesc = function(itemID, itemGUID, socketGUID, weapinDescription)
  return UModularWeaponUtil.GetPartsDefaultItemInfoFromDesc(itemID, itemGUID, socketGUID, weapinDescription)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 246-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:IsFinetune]
GPModularWeaponDescLog_truncated.IsFinetune = function(desc, socketGUID)
  if isinvalid(desc) then
    return false
  end
  return desc:IsFinetune(socketGUID)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 253-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:Acquire]
GPModularWeaponDescLog_truncated.Acquire = function(bAutoRecycleNextFrame)
  bAutoRecycleNextFrame = setdefault(bAutoRecycleNextFrame, false)
  return UGPModularWeaponDesc.Acquire(GetWorld(), bAutoRecycleNextFrame)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:Recycle]
GPModularWeaponDescLog_truncated.Recycle = function(weaponDesc)
  return UGPModularWeaponDesc.Recycle(weaponDesc)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:RecycleNextFrame]
GPModularWeaponDescLog_truncated.RecycleNextFrame = function(weaponDesc)
  return UGPModularWeaponDesc.RecycleNextFrame(weaponDesc)
end

-- Original source @GPModularWeaponDescLogic.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithCPPLogic.GPModularWeaponDescLog<truncated>][string:GetRootItemIDs]
GPModularWeaponDescLog_truncated.GetRootItemIDs = function(weaponDesc)
  return GPModularWeaponDescLogic.GetWeaponDescriptionSocketItemIDs(weaponDesc, 0)
end

return GPModularWeaponDescLog_truncated
