-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker
-- Debug sources: @GunsmithUIContextLogic_Business.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextLogic_Linker = {}

-- Original source @GunsmithUIContextLogic_Business.lua, lines 19-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:PlayUIAudio]
GunsmithUIContextLogic_Linker.PlayUIAudio = function(bIsEquipped, bIsSingle, itemID, socketGUID)
  local audioName
  bIsSingle = setdefault(bIsSingle, false)
  if bIsSingle then
    local socketID = GPModularWeaponDescLogic.DecodeSocketIDFromSocketGUID(socketGUID)
    audioName = WeaponHelperTool.GetUIAudioBySocketID(socketID, bIsEquipped)
  else
    audioName = GunsmithUIContextLogic._InternalGetOperatorAllPartUIAudio(bIsEquipped)
  end
  audioName = GunsmithUIContextLogic._InternalGetDefaultOperatorPartUIAudio(audioName, bIsEquipped)
  GunsmithUIContextLogic._InternalPlayUIAudio(audioName)
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalGetOperatorAllPartUIAudio]
GunsmithUIContextLogic_Linker.InternalGetOperatorAllPartUIAudio = function(bIsEquipped)
  if bIsEquipped then
    return DFMAudioRes.UI_Gunsmith_EquipAllPart
  end
  return DFMAudioRes.UI_Gunsmith_UnEquipAllPart
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 42-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalGetDefaultOperatorPartUIAudio]
GunsmithUIContextLogic_Linker.InternalGetDefaultOperatorPartUIAudio = function(audioName, bIsEquipped)
  local bIsValid = isvalid(audioName) and audioName ~= "None"
  if bIsValid then
    return audioName
  end
  if bIsEquipped then
    return DFMAudioRes.UI_Gunsmith_EquipPart
  end
  return DFMAudioRes.UI_Gunsmith_UnEquipPart
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 54-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalPlayUIAudio]
GunsmithUIContextLogic_Linker.InternalPlayUIAudio = function(audioName)
  if not audioName then
    return
  end
  Facade.SoundManager:PlayUIAudioEvent(audioName)
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 63-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:PlayPendantAnimation]
GunsmithUIContextLogic_Linker.PlayPendantAnimation = function()
  local weaponActor = GunsmithUIContextLogic.GetWeaponAcator()
  if isinvalid(weaponActor) then
    return
  end
  local pendantAnimSequencePath = FSoftObjectPath()
  pendantAnimSequencePath:SetPath(Module.Gunsmith.Config.Const.GUNSMITH_PENDANT_ANIMSEQUENCE_PATH)
  weaponActor:PlayPendantAnimation(pendantAnimSequencePath)
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetShopBuyPriceRichText]
GunsmithUIContextLogic_Linker.GetShopBuyPriceRichText = function(ItemID)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(ItemID)
  local buyPriceRichText = ShopHelperTool.GetShopBuyPriceRichTextByItem(shopItem)
  return buyPriceRichText
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 81-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:DoShopProp]
GunsmithUIContextLogic_Linker.DoShopProp = function(ItemID, buyNum, fCallback)
  buyNum = setdefault(buyNum, 1)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(ItemID)
  Module.Shop:DoShopPropWithCallback(shopItem, buyNum, nil, fCallback)
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 87-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:JumpByJumpID]
GunsmithUIContextLogic_Linker.JumpByJumpID = function(jumpID)
  local function fOnConfimCallback()
    Module.Jump:JumpByID(tonumber(jumpID))
  end

  GunsmithUIContextLogic.SimulateTipsBeforeJump(fOnConfimCallback)
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 95-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:JumpArmoryModule]
GunsmithUIContextLogic_Linker.JumpArmoryModule = function()
  local function fOnConfimCallback()
    Module.Armory:OpenArmoryWindow()
  end

  GunsmithUIContextLogic.SimulateTipsBeforeJump(fOnConfimCallback)
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 103-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SimulateTipsBeforeJump]
GunsmithUIContextLogic_Linker.SimulateTipsBeforeJump = function(fOnConfimCallback, fOnCancelCallbac)
  local function fOnConfim()
    if fOnConfimCallback then
      fOnConfimCallback()
    end
  end

  local function fOnCancel()
    if fOnCancelCallbac then
      fOnCancelCallbac()
    end
  end

  local bSimulate = GunsmithUIContextLogic.GetIsSimulateState()
  local bShowTips = bSimulate
  if not bShowTips then
    fOnConfim()
    return
  end
  Module.CommonTips:ShowConfirmWindow(Module.Gunsmith.Config.Loc.GunsmithPreviewOnCloseWhenSimulatingText, fOnConfim, fOnCancel)
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 127-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsExpired4PartID]
GunsmithUIContextLogic_Linker.IsExpired4PartID = function(itemID)
  local bIsValid = itemID and itemID ~= 0
  if not bIsValid then
    return false
  end
  local bIsExpirationItem = ItemHelperTool.IsExpiredItem4WeaponPartID(itemID)
  if not bIsExpirationItem then
    return false
  end
  return ItemHelperTool.IsExpiredByWeaponPartID(itemID)
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 139-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsExpiredByPropInfo]
GunsmithUIContextLogic_Linker.IsExpiredByPropInfo = function(propInfo)
  local bIsExpired = false

  local function fProcessor(currentPropInfo, slotIndex)
    local itemID = currentPropInfo.id
    local bFiltered = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    bFiltered = bFiltered or WeaponAssemblyTool.IsPendantPart(itemID)
    if bFiltered then
      return
    end
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsReceiver = itemMainType == EItemType.Receiver
    if bIsReceiver then
      bIsExpired = bIsExpired or ItemHelperTool.IsExpiredByPropInfo(currentPropInfo)
    else
      bIsExpired = bIsExpired or GunsmithUIContextLogic.IsExpired4PartID(itemID)
    end
  end

  WeaponAssemblyTool.PropInfoIterator(propInfo, 0, fProcessor)
  return bIsExpired
end

-- Original source @GunsmithUIContextLogic_Business.lua, lines 163-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsExpiredByWeaponDescription]
GunsmithUIContextLogic_Linker.IsExpiredByWeaponDescription = function(weaponDesc)
  local socketGUID2IDs = WeaponAssemblyTool.Desc_To_SocketGUID2IDs(weaponDesc)
  if socketGUID2IDs == nil then
    return false
  end
  local bIsExpired = false
  local invalid_socket_guid = G_GUNSMITH.SOCKET_GUID_INVALID

  local function fProcessor(socketGUID, itemID)
    if socketGUID == invalid_socket_guid or itemID == 0 then
      return
    end
    local bFiltered = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    bFiltered = bFiltered or WeaponAssemblyTool.IsPendantPart(itemID)
    if bFiltered then
      return
    end
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsReceiver = itemMainType == EItemType.Receiver
    if bIsReceiver then
      local propInfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDesc)
      bIsExpired = bIsExpired or ItemHelperTool.IsExpiredByPropInfo(propInfo)
    else
      bIsExpired = bIsExpired or GunsmithUIContextLogic.IsExpired4PartID(itemID)
    end
  end

  for socketGUID, id in pairs(socketGUID2IDs) do
    fProcessor(socketGUID, id)
  end
  return bIsExpired
end

return GunsmithUIContextLogic_Linker
