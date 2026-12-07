-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingAudioLogic
-- Debug sources: @LootingAudioLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingAudioLogic = {}

-- Original source @LootingAudioLogic.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:Play_LootOpen]
LootingAudioLogic.Play_LootOpen = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILootOpen)
end

-- Original source @LootingAudioLogic.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:Play_LootBoxSearchStart]
LootingAudioLogic.Play_LootBoxSearchStart = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILootSearchStart)
end

-- Original source @LootingAudioLogic.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:Play_LootItemSearchStart]
LootingAudioLogic.Play_LootItemSearchStart = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILootItemSearch)
end

-- Original source @LootingAudioLogic.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:Play_LootItemSearchStop]
LootingAudioLogic.Play_LootItemSearchStop = function()
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UILootItemSearch)
end

-- Original source @LootingAudioLogic.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:Play_LootItemOpen]
LootingAudioLogic.Play_LootItemOpen = function(itemQuality)
  local evt = mapItemQuality2ItemOpenEvt[itemQuality]
  Facade.SoundManager:PlayUIAudioEvent(evt)
end

-- Original source @LootingAudioLogic.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:Play_LootItemShow]
LootingAudioLogic.Play_LootItemShow = function(itemQuality)
  local evt = mapItemQuality2ItemShowEvt[itemQuality]
  Facade.SoundManager:PlayUIAudioEvent(evt)
end

-- Original source @LootingAudioLogic.lua, lines 62-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:Play_ItemDrop]
LootingAudioLogic.Play_ItemDrop = function(item)
  local targetAudioEvt
  local itemMainType = item.itemMainType
  if itemMainType == EItemType.Bullet then
    targetAudioEvt = DFMAudioRes.UIItemDropAmmo
  elseif itemMainType == EItemType.Equipment then
    targetAudioEvt = DFMAudioRes.UIItemDropEquipment
  elseif itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver then
    targetAudioEvt = DFMAudioRes.UIItemDropWeapon
  elseif itemMainType == EItemType.Medicine then
    targetAudioEvt = DFMAudioRes.UIItemDropConsumable
  else
    targetAudioEvt = DFMAudioRes.UIItemDropCommon
  end
  if targetAudioEvt then
    Facade.SoundManager:PlayUIAudioEvent(targetAudioEvt)
  end
end

-- Original source @LootingAudioLogic.lua, lines 84-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:PlaySoundByMoveCmd]
LootingAudioLogic.PlaySoundByMoveCmd = function(moveCmd)
  local oldLoc = moveCmd.originLoc
  local newLoc = moveCmd.targetLoc
  local item = moveCmd.item
  if not item then
    return
  end
  local targetAudioEvent
  if oldLoc and newLoc then
    local oldSlot = oldLoc.ItemSlot
    local newSlot = newLoc.ItemSlot
    if newSlot.SlotType == ESlotType.SafeBoxContainer then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveSafetyBox)
    elseif newSlot.SlotType == ESlotType.NearbyPickups then
      LootingAudioLogic.Play_ItemDrop(item)
    else
      LootingAudioLogic.Play_LootItemShow(item.quality)
    end
  end
end

-- Original source @LootingAudioLogic.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:PlayDragAudio]
LootingAudioLogic.PlayDragAudio = function(itemID)
  local SoftObjectPtr = LootingAudioLogic.GetLootingAudioSoftObjectPtr(itemID, "DragItemView1PAudio")
  if SoftObjectPtr then
    LootingAudioLogic.Play1PLootingAudio(SoftObjectPtr)
  end
end

-- Original source @LootingAudioLogic.lua, lines 120-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:PlayDropAudio]
LootingAudioLogic.PlayDropAudio = function(itemID)
  local SoftObjectPtr = LootingAudioLogic.GetLootingAudioSoftObjectPtr(itemID, "DropItemView1PAudio")
  if SoftObjectPtr then
    LootingAudioLogic.Play1PLootingAudio(SoftObjectPtr)
  end
end

-- Original source @LootingAudioLogic.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:MarkIgnoreNextDropAudio]
LootingAudioLogic.MarkIgnoreNextDropAudio = function()
  bIgnoreNextDropAudio = true
end

-- Original source @LootingAudioLogic.lua, lines 131-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:ConsumeIgnoreNextDropAudio]
LootingAudioLogic.ConsumeIgnoreNextDropAudio = function()
  local bIgnore = bIgnoreNextDropAudio
  bIgnoreNextDropAudio = false
  return bIgnore
end

-- Original source @LootingAudioLogic.lua, lines 137-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:PlayEquipAudio]
LootingAudioLogic.PlayEquipAudio = function(itemID)
  local SoftObjectPtr = LootingAudioLogic.GetLootingAudioSoftObjectPtr(itemID, "Equip1PAudio")
  if SoftObjectPtr then
    LootingAudioLogic.Play1PLootingAudio(SoftObjectPtr)
  end
end

-- Original source @LootingAudioLogic.lua, lines 144-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:PlayUnEquipAudio]
LootingAudioLogic.PlayUnEquipAudio = function(itemID)
  local SoftObjectPtr = LootingAudioLogic.GetLootingAudioSoftObjectPtr(itemID, "UnEquip1PAudio")
  if SoftObjectPtr then
    LootingAudioLogic.Play1PLootingAudio(SoftObjectPtr)
  end
end

-- Original source @LootingAudioLogic.lua, lines 151-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:PlayDiscardFromGridAudio]
LootingAudioLogic.PlayDiscardFromGridAudio = function(itemID)
  local SoftObjectPtr = LootingAudioLogic.GetLootingAudioSoftObjectPtr(itemID, "DiscardFromGrid1PAudio")
  if SoftObjectPtr then
    local Timer = Timer:NewIns(Module.Looting.Config.DISCARD_ITEM_1P_AUDIO_DELAY)
    Timer:AddListener(function()
      LootingAudioLogic.Play1PLootingAudio(SoftObjectPtr)
      Timer:Release()
      Timer = nil
    end, LootingAudioLogic)
    Timer:Start()
  end
end

-- Original source @LootingAudioLogic.lua, lines 165-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:PlayDiscardFromEquipSlotAudio]
LootingAudioLogic.PlayDiscardFromEquipSlotAudio = function(itemID)
  local SoftObjectPtr = LootingAudioLogic.GetLootingAudioSoftObjectPtr(itemID, "DiscardFromEquipSlot1PAudio")
  if SoftObjectPtr then
    LootingAudioLogic.Play1PLootingAudio(SoftObjectPtr)
  end
end

-- Original source @LootingAudioLogic.lua, lines 172-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:GetLootingAudioDataByItemID]
LootingAudioLogic.GetLootingAudioDataByItemID = function(itemID)
  local itemConf = ItemConfigTool.GetItemConfigById(itemID)
  local LootingAudioTable = Facade.TableManager:GetTable("LootingAudio")
  if itemConf and LootingAudioTable then
    return LootingAudioTable[tostring(itemConf.LootingAudioId)]
  end
end

-- Original source @LootingAudioLogic.lua, lines 180-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:Play1PLootingAudio]
LootingAudioLogic.Play1PLootingAudio = function(audioEvent)
  if audioEvent then
    Facade.SoundManager:PlayLootingAudio(audioEvent)
  end
end

-- Original source @LootingAudioLogic.lua, lines 186-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:GetLootingAudioSoftObjectPtr]
LootingAudioLogic.GetLootingAudioSoftObjectPtr = function(itemID, audioType)
  local audioConfig = LootingAudioLogic.GetLootingAudioDataByItemID(itemID)
  if audioConfig and audioConfig[audioType] and FLuaHelper.SoftObjectPtrToString(audioConfig[audioType]) ~= "" then
    return audioConfig[audioType]
  end
end

-- Original source @LootingAudioLogic.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:HasDiscardFromEquipSlot3PAudio]
LootingAudioLogic.HasDiscardFromEquipSlot3PAudio = function(itemID)
  return LootingAudioLogic.GetLootingAudioSoftObjectPtr(itemID, "DiscardFromEquipSlot3PAudio") ~= nil
end

-- Original source @LootingAudioLogic.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingAudioLogic][string:HasInGameEquip3PAudio]
LootingAudioLogic.HasInGameEquip3PAudio = function(itemID)
  return LootingAudioLogic.GetLootingAudioSoftObjectPtr(itemID, "InGameEquip3PAudio") ~= nil
end

return LootingAudioLogic
