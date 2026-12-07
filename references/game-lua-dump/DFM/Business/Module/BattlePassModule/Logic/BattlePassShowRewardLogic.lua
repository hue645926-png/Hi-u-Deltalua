-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic
-- Debug sources: @BattlePassShowRewardLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassShowRewardLogic = {}

-- Original source @BattlePassShowRewardLogic.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetDisplayTypeByConfig].<upvalue:logInfo>
BattlePassShowRewardLogic.GetDisplayTypeByConfig = function(...)
  loginfo(string.format("[BattlePassShowRewardLogic] %s", string.format(...)))
end

-- Original source @BattlePassShowRewardLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:Reset].<upvalue:logError>
BattlePassShowRewardLogic.Reset = function(...)
  logerror(string.format("[BattlePassShowRewardLogic] %s", string.format(...)))
end

-- Original source @BattlePassShowRewardLogic.lua, lines 24-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetShowType]
BattlePassShowRewardLogic.GetShowType = function(tItem)
  if tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType ~= ItemConfig.EWeaponItemType.HeroProp then
    return BattlePassShowRewardLogic.WeaponSkinShowConfig
  elseif tItem.itemMainType == EItemType.Adapter and tItem.itemSubType == ItemConfig.EAdapterItemType.Pendant then
    return BattlePassShowRewardLogic.PendantShowConfig
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.SparyPaint then
    return BattlePassShowRewardLogic.SparyPaintShowConfig
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Gesture then
    return BattlePassShowRewardLogic.GestureShowConfig
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialAvatarTab then
    return BattlePassShowRewardLogic.SocialAvatarTabShowConfig
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.Title then
    return BattlePassShowRewardLogic.SocialTitleTabShowConfig
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialMilitaryTab then
    return BattlePassShowRewardLogic.SocialMilitaryTabShowConfig
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card then
    return BattlePassShowRewardLogic.CardShowConfig
  elseif tItem.itemMainType == EItemType.Hero then
    return BattlePassShowRewardLogic.HeroShowConfig
  elseif tItem.itemMainType == EItemType.Fashion then
    return BattlePassShowRewardLogic.FashionShowConfig
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.AnimShow then
    return BattlePassShowRewardLogic.AnimShowShowConfig
  elseif tItem.itemMainType == EItemType.VehicleSkin then
    return BattlePassShowRewardLogic.VehicleSkinShowConfig
  elseif tItem.itemMainType == EItemType.CollectionProp then
    return BattlePassShowRewardLogic.CollectionPropShowConfig
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Helmet then
    return BattlePassShowRewardLogic.HelmetShowConfig
  elseif tItem.itemMainType == EItemType.Medicine then
    return BattlePassShowRewardLogic.MedicineShowConfig
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.BreastPlate then
    return BattlePassShowRewardLogic.BreastPlateShowConfig
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.ChestHanging then
    return BattlePassShowRewardLogic.ChestHangingShowConfig
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Bag then
    return BattlePassShowRewardLogic.BagShowConfig
  elseif tItem.id == 17888808889 then
    return BattlePassShowRewardLogic.CashShowConfig
  elseif StoreLogic.IsActivityMandelBrick(tItem.id) then
    return BattlePassShowRewardLogic.MandelActivityShowConfig
  elseif tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType == ItemConfig.EWeaponItemType.HeroProp then
    return BattlePassShowRewardLogic.HeroPropShowConfig
  elseif tItem.id == 35010000001 then
    return BattlePassShowRewardLogic.LogisticsDocumentShowConfig
  else
    return BattlePassShowRewardLogic.OthersShowConfig
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:defaultFunc]
BattlePassShowRewardLogic.defaultFunc = function()
  return nil
end

-- Original source @BattlePassShowRewardLogic.lua, lines 103-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:createShowConfig]
BattlePassShowRewardLogic.createShowConfig = function(config)
  return {
    getSubStage = config.getSubStage or BattlePassShowRewardLogic.defaultFunc,
    showFunc = config.showFunc or BattlePassShowRewardLogic.defaultFunc,
    showFuncBeforeEnterSubStage = config.showFuncBeforeEnterSubStage or BattlePassShowRewardLogic.defaultFunc,
    getLightGroupHD = config.getLightGroupHD or BattlePassShowRewardLogic.defaultFunc,
    getLightGroupMobile = config.getLightGroupMobile or BattlePassShowRewardLogic.defaultFunc,
    bpCameraAfterShowFunc = config.bpCameraAfterShowFunc or BattlePassShowRewardLogic.defaultFunc,
    getBPDisplayTypeFunc = config.getBPDisplayTypeFunc or BattlePassShowRewardLogic.defaultFunc,
    getBPSceneZoneFunc = config.getBPSceneZoneFunc or BattlePassShowRewardLogic.defaultFunc
  }
end

-- Original source @BattlePassShowRewardLogic.lua, lines 137-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:WeaponSkinShowConfig][string:showFunc]
BattlePassShowRewardLogic.WeaponSkinShowConfig_showFunc = function(showStruct)
  local NameIDParam = 0
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    NameIDParam = 1
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    NameIDParam = 2
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(showStruct:getSubStage(), "SetDisplayWeapon", showStruct.item:GetRawDescObj(), true, NameIDParam)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 148-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:WeaponSkinShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.WeaponSkinShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "WeaponSkin"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "WeaponSkin_Reward"
  else
    return "WeaponSkin"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:PendantShowConfig][string:showFunc]
BattlePassShowRewardLogic.PendantShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayItemPendant", tostring(showStruct.itemID))
end

-- Original source @BattlePassShowRewardLogic.lua, lines 172-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:PendantShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.PendantShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "Pendant"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "Pendant_Reward"
  else
    return "Pendant"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:PendantShowConfig][string:getBPSceneZoneFunc]
BattlePassShowRewardLogic.PendantShowConfig_getBPSceneZoneFunc = function()
  return BattlePassShowRewardLogic.BPSceneZoneFunc.Pendant
end

-- Original source @BattlePassShowRewardLogic.lua, lines 193-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:SparyPaintShowConfig][string:showFunc]
BattlePassShowRewardLogic.SparyPaintShowConfig_showFunc = function(showStruct)
  local headIconTbl = Facade.TableManager:GetTable("SocialAvatarDataTable")
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray01", true)
  local SprayPaintData = HeroHelperTool.GetAllSprayPaintData()
  local sSprayPaint = SprayPaintData[showStruct.itemID].SprayPaintImage
  Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, "BPSpray01", "Texture_Flipbook", sSprayPaint)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 201-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:SparyPaintShowConfig][string:bpCameraAfterShowFunc]
BattlePassShowRewardLogic.SparyPaintShowConfig_bpCameraAfterShowFunc = function(showStruct)
  Module.BattlePass.Field:StartSprayTick()
end

-- Original source @BattlePassShowRewardLogic.lua, lines 207-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:SparyPaintShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.SparyPaintShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "Plat"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    if IsHD() then
      return "Plat_Reward"
    else
      return "Spray_Reward"
    end
  else
    return "Plat"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 229-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GestureShowConfig][string:showFunc]
BattlePassShowRewardLogic.GestureShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "PlayVideo", tostring(showStruct.itemID) .. "_BP")
end

-- Original source @BattlePassShowRewardLogic.lua, lines 233-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GestureShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.GestureShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "Computer"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "Computer_Reward"
  else
    return "Computer"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GestureShowConfig][string:getBPSceneZoneFunc]
BattlePassShowRewardLogic.GestureShowConfig_getBPSceneZoneFunc = function()
  return BattlePassShowRewardLogic.BPSceneZoneFunc.Computer
end

-- Original source @BattlePassShowRewardLogic.lua, lines 254-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:SocialAvatarTabShowConfig][string:showFunc]
BattlePassShowRewardLogic.SocialAvatarTabShowConfig_showFunc = function(showStruct)
  local headIconTbl = Facade.TableManager:GetTable("SocialAvatarDataTable")
  if headIconTbl == nil then
    logError("[SocialMilitaryTabShowConfig.showFunc] SocialAvatarDataTable not found, cannot show military tab reward, this should not happen.")
    return
  end
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray04", true)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray05", true)
  local res = headIconTbl[showStruct.itemID] and headIconTbl[showStruct.itemID].ResourceName
  if res then
    Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, "BPSpray05", "Texture_Flipbook", res)
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 290-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:SocialTitleTabShowConfig][string:showFunc]
BattlePassShowRewardLogic.SocialTitleTabShowConfig_showFunc = function(showStruct)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray02", true)
  local texturePath = showStruct.itemID == 42030050036 and "Texture2D'/Game/UI/UIAtlas/System/SOLChallenge/SP/SOLChallenge_Sp_18.SOLChallenge_Sp_18'" or ""
  local textureObj = FSoftObjectPath()
  textureObj:SetPath(texturePath)
  local res = textureObj
  if res then
    Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(1, "BPSpray02", "Texture_Flipbook", res)
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 321-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:SocialMilitaryTabShowConfig][string:showFunc]
BattlePassShowRewardLogic.SocialMilitaryTabShowConfig_showFunc = function(showStruct)
  local headIconTbl = Facade.TableManager:GetTable("SocialAvatarDataTable")
  if headIconTbl == nil then
    logError("[SocialMilitaryTabShowConfig.showFunc] SocialAvatarDataTable not found, cannot show military tab reward, this should not happen.")
    return
  end
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray02", true)
  local res = headIconTbl[showStruct.itemID] and headIconTbl[showStruct.itemID].ResourceName
  if res then
    Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(1, "BPSpray02", "Texture_Flipbook", res)
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 354-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CardShowConfig][string:getSubStage]
BattlePassShowRewardLogic.CardShowConfig_getSubStage = function()
  return ESubStage.HallBattlePass
end

-- Original source @BattlePassShowRewardLogic.lua, lines 357-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CardShowConfig][string:showFunc]
BattlePassShowRewardLogic.CardShowConfig_showFunc = function(showStruct)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray03", true)
  local CardData = HeroHelperTool.GetHeroCardData()
  local res = CardData and CardData[showStruct.itemID] and CardData[showStruct.itemID].CardPath
  Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(1, "BPSpray03", "Texture_Flipbook", res)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 363-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CardShowConfig][string:getLightGroupMobile]
BattlePassShowRewardLogic.CardShowConfig_getLightGroupMobile = function()
  return "BattlePassDisplay_Main"
end

-- Original source @BattlePassShowRewardLogic.lua, lines 366-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CardShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.CardShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "Plat"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "Plat_Reward"
  else
    return "Plat"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 375-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CardShowConfig][string:getBPSceneZoneFunc]
BattlePassShowRewardLogic.CardShowConfig_getBPSceneZoneFunc = function()
  return BattlePassShowRewardLogic.BPSceneZoneFunc.Plane
end

-- Original source @BattlePassShowRewardLogic.lua, lines 381-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:HeroShowConfig][string:getSubStage]
BattlePassShowRewardLogic.HeroShowConfig_getSubStage = function()
  return ESubStage.HallHero
end

-- Original source @BattlePassShowRewardLogic.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:HeroShowConfig][string:showFunc]
BattlePassShowRewardLogic.HeroShowConfig_showFunc = function(showStruct)
  Module.Hero:PlayCharacterAnimSeq(tostring(showStruct.itemID), false, "None")
end

-- Original source @BattlePassShowRewardLogic.lua, lines 393-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:FashionShowConfig][string:showFunc]
BattlePassShowRewardLogic.FashionShowConfig_showFunc = function(showStruct)
  local HeroId = Server.HeroServer:GetBelongedHeroIdByHeroFashionId(tostring(showStruct.itemID))
  Module.Hero:SetCurShowHeroById(HeroId)
  Module.Hero:PlayCharacterAnimSeqByFashionId(tostring(HeroId), showStruct.itemID, false, "None", true)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 405-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:AnimShowShowConfig][string:showFunc]
BattlePassShowRewardLogic.AnimShowShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterSequence")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopCameraFade")
  local HeroActionAnimData = HeroHelperTool.GetAllAnimShowData()
  if HeroActionAnimData[showStruct.itemID] then
    local belongedHeorIds = HeroActionAnimData[showStruct.itemID].BelongedHeroIDs
    local defFashionId = Server.HeroServer:GetHeroDefFashionID(belongedHeorIds[1])
    if defFashionId == 0 then
      defFashionId = 30000020002
    end
    local HeroId = Server.HeroServer:GetBelongedHeroIdByHeroFashionId(tostring(defFashionId))
    Module.Hero:PlayActionShowAnim(tostring(HeroId), showStruct.itemID)
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 423-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:VehicleSkinShowConfig][string:getSubStage]
BattlePassShowRewardLogic.VehicleSkinShowConfig_getSubStage = function()
  return ESubStage.HallVehicle
end

-- Original source @BattlePassShowRewardLogic.lua, lines 426-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:VehicleSkinShowConfig][string:showFunc]
BattlePassShowRewardLogic.VehicleSkinShowConfig_showFunc = function(showStruct)
  local vehicleId = VehicleHelperTool.GetItemIdBySkinID(showStruct.itemID)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "SetVehicleDisplayType", vehicleId, 2)
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "SetVehicleDisplayType", vehicleId, 1)
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "LoadVehicleLevel", showStruct.itemID, vehicleId)
  Module.Vehicle:ProcessDisposeByActorID(1)
  Module.Vehicle:SetQualityEnv(showStruct.itemID)
  Module.Vehicle:LoadVehicleFromSkinID(showStruct.itemID, 1)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 441-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CollectionPropShowConfig][string:getSubStage]
BattlePassShowRewardLogic.CollectionPropShowConfig_getSubStage = function()
  return ESubStage.HallCollectionNew
end

-- Original source @BattlePassShowRewardLogic.lua, lines 444-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CollectionPropShowConfig][string:showFuncBeforeEnterSubStage]
BattlePassShowRewardLogic.CollectionPropShowConfig_showFuncBeforeEnterSubStage = function()
  local showStruct = Module.BattlePass.Field:GetCurrShowStruct()
  if showStruct == nil then
    logError("[CollectionPropShowConfig.showFunc] No current show struct found, cannot show reward, this should not happen.")
    return
  end
  local gameItemRow = ItemConfigTool.GetItemConfigById(showStruct.itemID)
  if not gameItemRow then
    logError("[CollectionPropShowConfig.showFunc] No item config found for item, cannot show collection prop reward, this should not happen - itemID: %d", showStruct.itemID)
    return
  end
  local wtImg1 = showStruct.ui:GetCollectionImage1()
  local wtImg2 = showStruct.ui:GetCollectionImage2()
  local wtImg3 = showStruct.ui:GetCollectionImage3()
  local wtImg2Box = showStruct.ui:GetCollectionImage2Box()
  local wtImgPanel = showStruct.ui:GetCollectionPanel()
  wtImgPanel:SelfHitTestInvisible()
  Module.Collection:SetBackgroundImg({
    wtImg1,
    wtImg2,
    wtImg3
  }, true, Module.CDNIcon.Config.ECdnTagEnum.BattlePass, nil, gameItemRow.Pictures, wtImg2Box, gameItemRow.PictureTransforms)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:HelmetShowConfig][string:showFunc]
BattlePassShowRewardLogic.HelmetShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayItemHelmet", tostring(showStruct.itemID))
end

-- Original source @BattlePassShowRewardLogic.lua, lines 477-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:HelmetShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.HelmetShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "Helmet"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "Helmet_Reward"
  else
    return "Helmet"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 498-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:MedicineShowConfig][string:showFunc]
BattlePassShowRewardLogic.MedicineShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayItemMedicinel", tostring(showStruct.itemID))
end

-- Original source @BattlePassShowRewardLogic.lua, lines 522-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:BreastPlateShowConfig][string:showFunc]
BattlePassShowRewardLogic.BreastPlateShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayBreastPlate", tostring(showStruct.itemID))
end

-- Original source @BattlePassShowRewardLogic.lua, lines 525-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:BreastPlateShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.BreastPlateShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "BreastPlate"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "BreastPlate_Reward"
  else
    return "BreastPlate"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 546-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:ChestHangingShowConfig][string:showFunc]
BattlePassShowRewardLogic.ChestHangingShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayChestHanging", tostring(showStruct.itemID))
end

-- Original source @BattlePassShowRewardLogic.lua, lines 549-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:ChestHangingShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.ChestHangingShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "ChestHanging"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "ChestHanging_Reward"
  else
    return "ChestHanging"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 561-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:ChestHangingShowConfig][string:getBPSceneZoneFunc]
BattlePassShowRewardLogic.ChestHangingShowConfig_getBPSceneZoneFunc = function()
  return BattlePassShowRewardLogic.BPSceneZoneFunc.Weapon
end

-- Original source @BattlePassShowRewardLogic.lua, lines 570-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:BagShowConfig][string:showFunc]
BattlePassShowRewardLogic.BagShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayBag", tostring(showStruct.itemID))
end

-- Original source @BattlePassShowRewardLogic.lua, lines 573-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:BagShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.BagShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "Bag"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "Bag_Reward"
  else
    return "Bag"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 594-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CashShowConfig][string:showFunc]
BattlePassShowRewardLogic.CashShowConfig_showFunc = function(showStruct)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray06", true)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 597-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CashShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.CashShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "Cash"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "Cash_Reward"
  else
    return "Cash"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 618-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:MandelActivityShowConfig][string:showFunc]
BattlePassShowRewardLogic.MandelActivityShowConfig_showFunc = function(showStruct)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetActorHiddenInGameByTag", "BattlePassMandelActivity", false)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 621-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:MandelActivityShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.MandelActivityShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "Medicine"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "Medicine_Reward"
  else
    return "Medicine"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 642-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:HeroPropShowConfig][string:showFunc]
BattlePassShowRewardLogic.HeroPropShowConfig_showFunc = function(showStruct)
  local NameIDParam = 0
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    NameIDParam = 1
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    NameIDParam = 2
  end
  local ItemSkin = ItemHelperTool.MPSkinItemToItemSkin(showStruct.item)
  if ItemSkin == nil then
    logInfo("[HeroPropShowConfig.showFunc] Failed to convert MP skin item to item skin, cannot show hero prop reward - itemID: %d", showStruct.itemID)
    return
  end
  local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(ItemSkin.rawPropInfo)
  if not weaponDesc then
    logInfo("[HeroPropShowConfig.showFunc] Failed to get weapon description, cannot show hero prop reward - itemID: %d", showStruct.itemID)
    return
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayHeroWeapon", weaponDesc, true, NameIDParam)
  Module.BattlePass.Field:SetCurrShowWeaponSkinID(showStruct.itemID)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 663-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:HeroPropShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.HeroPropShowConfig_getBPDisplayTypeFunc = function(showStruct)
  if showStruct.UINameID == UIName2ID.BattlePassMain then
    return "HeroProp"
  elseif showStruct.UINameID == UIName2ID.BattlePassReward then
    return "HeroProp_Reward"
  else
    return "HeroProp"
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 672-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:HeroPropShowConfig][string:getLightGroupMobile]
BattlePassShowRewardLogic.HeroPropShowConfig_getLightGroupMobile = function()
  return "BattlePassDisplay_Equipment"
end

-- Original source @BattlePassShowRewardLogic.lua, lines 675-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:HeroPropShowConfig][string:getBPSceneZoneFunc]
BattlePassShowRewardLogic.HeroPropShowConfig_getBPSceneZoneFunc = function()
  return BattlePassShowRewardLogic.BPSceneZoneFunc.Plat
end

-- Original source @BattlePassShowRewardLogic.lua, lines 684-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:LogisticsDocumentShowConfig][string:showFunc]
BattlePassShowRewardLogic.LogisticsDocumentShowConfig_showFunc = function(showStruct)
  BattlePassShowRewardLogic.SetBGActorShow("BPSprayLogisticsDocument", true)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 708-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:OthersShowConfig][string:getBPDisplayTypeFunc]
BattlePassShowRewardLogic.OthersShowConfig_getBPDisplayTypeFunc = function(showStruct)
  return "Main"
end

-- Original source @BattlePassShowRewardLogic.lua, lines 714-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetShowStructDebugString]
BattlePassShowRewardLogic.GetShowStructDebugString = function(showStruct)
  local debugString = string.format("itemID: %d, UINameID: %d, isPlayerClick: %s, isBPDisplayTypeImediately: %s", showStruct.itemID, showStruct.UINameID, tostring(showStruct.isPlayerClick), tostring(showStruct.isBPDisplayTypeImediately))
  return debugString
end

-- Original source @BattlePassShowRewardLogic.lua, lines 721-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:MakeShowStruct]
BattlePassShowRewardLogic.MakeShowStruct = function(itemID, UINameID, ui, isPlayerClick)
  local showStruct = {}
  showStruct.itemID = itemID
  showStruct.UINameID = UINameID
  showStruct.ui = ui
  showStruct.isPlayerClick = isPlayerClick
  showStruct.item = ItemBase:NewIns(itemID)
  showStruct.showTypeConfig = BattlePassShowRewardLogic.GetShowType(showStruct.item)
  showStruct.isBPDisplayTypeImediately = false
  setmetatable(showStruct, {
    __index = showStruct.showTypeConfig
  })
  return showStruct
end

-- Original source @BattlePassShowRewardLogic.lua, lines 738-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:ShowReward]
BattlePassShowRewardLogic.ShowReward = function(itemID, UINameID, ui, isPlayerClick)
  local showStruct = BattlePassShowRewardLogic.MakeShowStruct(itemID, UINameID, ui, isPlayerClick)
  if showStruct == nil then
    logError("[BattlePassShowRewardLogic.ShowReward] Failed to create show struct for itemID. - itemID %d, UINameID: %d", itemID, UINameID)
    return
  end
  logInfo("[BattlePassShowRewardLogic.ShowReward] ShowReward called - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
  Module.BattlePass.Field:SetWillShowStruct(showStruct)
  if isPlayerClick then
    logInfo("[BattlePassShow.ShowReward] Player click detected, checking click frequency.")
    local nowClcikTime = Facade.ClockManager:GetLocalTimestamp()
    local timeSpan = nowClcikTime - Module.BattlePass.Field:GetLastClickItemTime()
    if timeSpan < 0.5 then
      logInfo("[BattlePassShow.ShowReward] Click frequency too high, delaying reward display - timeSpan: %d, nowClcikTime: %d, LastClickItemTime %d", timeSpan, nowClcikTime, Module.BattlePass.Field:GetLastClickItemTime())
      Timer.DelayCall(0.6, function()
        if Module.BattlePass.Field:GetWillShowStruct() == nil then
          logInfo("[BattlePassShow.ShowReward] Reward already cleared, skipping display.")
          return
        end
        logInfo("[BattlePassShow.ShowReward] Displaying reward after delay.")
        if (Module.BattlePass.Field:GetWillShowStruct().UINameID == UIName2ID.BattlePassReward or Module.BattlePass.Field:GetWillShowStruct().UINameID == UIName2ID.BattlePassMain) and not Module.BattlePass.Field:GetStackShowReward() then
          logError("[BattlePassShowRewardLogic.ShowReward] delay call, stack ui isn't BP - itemID: %d, UINameID %d", Module.BattlePass.Field:GetWillShowStruct().itemID, Module.BattlePass.Field:GetWillShowStruct().UINameID)
          return
        end
        BattlePassShowRewardLogic.ShowReward(Module.BattlePass.Field:GetWillShowStruct().itemID, Module.BattlePass.Field:GetWillShowStruct().UINameID, Module.BattlePass.Field:GetWillShowStruct().ui, true)
      end)
      return
    end
    logInfo("[BattlePassShow.ShowReward] Click frequency acceptable, displaying reward immediately.")
    Module.BattlePass.Field:SetLastClickItemTime(nowClcikTime)
    Module.BattlePass.Field:SetWillShowStruct(nil)
  end
  local lastShowStruct = Module.BattlePass.Field:GetCurrShowStruct()
  if lastShowStruct then
    logInfo("[BattlePassShow.ShowReward] Last show struct exists. Setting as last show struct. - lastShowStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(lastShowStruct))
    Module.BattlePass.Field:SetLastShowStruct(lastShowStruct)
  else
    logInfo("[BattlePassShow.ShowReward] No last show struct exists.")
  end
  Module.BattlePass.Field:SetCurrShowStruct(showStruct)
  Module.BattlePass.Field:SetCurrShowItem(showStruct.itemID)
  Module.BattlePass.Field:SetCurrShowUI(showStruct.ui)
  Module.BattlePass.Field:SetCurrUINameID(showStruct.UINameID)
  BattlePassShowRewardLogic.Reset()
  BattlePassLogic.RefreshDownload(showStruct.itemID, showStruct.UINameID, showStruct.ui)
  if showStruct.showFuncBeforeEnterSubStage then
    logInfo("[BattlePassShowRewardLogic.ShowReward] Calling showFuncBeforeEnterSubStage before entering substage - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
    showStruct:showFuncBeforeEnterSubStage()
  else
    logInfo("[BattlePassShowRewardLogic.ShowReward] No showFuncBeforeEnterSubStage defined, skipping - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
  end

  local function fAllLevelFinishCallback()
    if showStruct.UINameID == UIName2ID.BattlePassReward or showStruct.UINameID == UIName2ID.BattlePassMain then
      if not Module.BattlePass.Field:GetStackShowReward() then
        logError("[BattlePassShowRewardLogic.ShowReward] stack ui isn't BP - itemID: %d, UINameID %d", showStruct.itemID, showStruct.UINameID)
        return
      else
        logInfo("[BattlePassShowRewardLogic.ShowReward] stack ui is BP, proceeding to show reward - itemID: %d, UINameID %d", showStruct.itemID, showStruct.UINameID)
      end
    end
    logInfo("[BattlePassShowRewardLogic.ShowReward] All level load finished, entering substage - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
    Facade.GameFlowManager:EnterSubStage(showStruct:getSubStage())
    if showStruct.getBPSceneZoneFunc and showStruct:getBPSceneZoneFunc() == BattlePassShowRewardLogic.BPSceneZoneFunc.Weapon then
      logInfo("[BattlePassShowRewardLogic.ShowReward] This is a BP platform display, setting up BP Weapon - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
      BattlePassShowRewardLogic.ResetBPWeapon()
    end
    if showStruct.getBPSceneZoneFunc and showStruct:getBPSceneZoneFunc() == BattlePassShowRewardLogic.BPSceneZoneFunc.Plat then
      logInfo("[BattlePassShowRewardLogic.ShowReward] This is a BP platform display, setting up BP platform - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
      BattlePassShowRewardLogic.ResetBPPlat()
    end
    if showStruct.getBPSceneZoneFunc and showStruct:getBPSceneZoneFunc() == BattlePassShowRewardLogic.BPSceneZoneFunc.Plane then
      logInfo("[BattlePassShowRewardLogic.ShowReward] This is a BP plane display, setting up BP plane - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
      BattlePassShowRewardLogic.ResetBPPlane()
    end
    BattlePassShowRewardLogic.RefreshLight()
    if showStruct.showFunc then
      logInfo("[BattlePassShowRewardLogic.ShowReward] Calling show function for the reward - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
      showStruct:showFunc()
      local displayTypeConfig = BattlePassShowRewardLogic.GetDisplayTypeByConfig(showStruct.itemID, showStruct.UINameID)
      if displayTypeConfig then
        logInfo("[BattlePassShowRewardLogic.ShowReward] Found BP display type in config, setting camera - displayTypeConfig: %s, showStruct: %s", displayTypeConfig, BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
        BattlePassShowRewardLogic.BPSetCamera(displayTypeConfig)
      elseif showStruct.getBPDisplayTypeFunc and showStruct:getBPDisplayTypeFunc() then
        logInfo("[BattlePassShowRewardLogic.ShowReward] This reward has a BP display type, setting camera - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
        BattlePassShowRewardLogic.BPSetCamera(showStruct:getBPDisplayTypeFunc())
      else
        logInfo("[BattlePassShowRewardLogic.ShowReward] No BP display type for this reward, skipping camera setup - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
      end
    else
      logError("[BattlePassShowRewardLogic.ShowReward] No show function defined for this reward type - itemID: %d, UINameID: %d", showStruct.itemID, showStruct.UINameID)
    end
  end

  if showStruct.getSubStage and showStruct:getSubStage() then
    Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(showStruct:getSubStage(), true, nil, fAllLevelFinishCallback, false, 30)
  else
    logInfo("[BattlePassShowRewardLogic.ShowReward] No substage defined for this reward, calling all level finish callback directly - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 902-919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:Reset]
BattlePassShowRewardLogic.Reset__L902_919 = function()
  local currShowStruct = Module.BattlePass.Field:GetCurrShowStruct()
  if currShowStruct == nil then
    logError("[BattlePassShowRewardLogic.Reset] No current show struct found, cannot reset, this should not happen.")
    return
  end
  local ui = currShowStruct.ui
  local wtImg1 = ui:GetCollectionImage1()
  local wtImg2 = ui:GetCollectionImage2()
  local wtImg3 = ui:GetCollectionImage3()
  local wtImgPanel = ui:GetCollectionPanel()
  wtImg1:Collapsed()
  wtImg2:Collapsed()
  wtImg3:Collapsed()
  wtImgPanel:Collapsed()
end

-- Original source @BattlePassShowRewardLogic.lua, lines 921-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:ResetBPWeapon]
BattlePassShowRewardLogic.ResetBPWeapon = function()
  logInfo("[BattlePassShowRewardLogic.ResetBPWeapon] ResetBPWeapon called")
  Module.BattlePass.Field:SetCurrShowWeaponSkinID(-1)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 927-938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:ResetBPPlat]
BattlePassShowRewardLogic.ResetBPPlat = function()
  logInfo("[BattlePassShowRewardLogic.ResetBPPlat] ResetBPPlat called")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "DestroyItemHelmet")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "DestroyItemMedicine")
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray06", false)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetActorHiddenInGameByTag", "BattlePassMandelActivity", true)
  BattlePassShowRewardLogic.SetBGActorShow("BPSprayLogisticsDocument", false)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "DestroyItemHeroProp")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "ResetDisplayHeroWeapon")
end

-- Original source @BattlePassShowRewardLogic.lua, lines 940-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:ResetBPPlane]
BattlePassShowRewardLogic.ResetBPPlane = function()
  logInfo("[BattlePassShowRewardLogic.ResetBPPlane] ResetBPPlane called")
  Module.BattlePass.Field:SetSprayDissolve(0)
  Module.BattlePass.Field:StopSprayTick()
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray01", false)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray02", false)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray02", false)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray03", false)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray03", false)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray04", false)
  BattlePassShowRewardLogic.SetBGActorShow("BPSpray05", false)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 961-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:RefreshLight]
BattlePassShowRewardLogic.RefreshLight = function()
  local showStruct = Module.BattlePass.Field:GetCurrShowStruct()
  if showStruct == nil then
    logError("[BattlePassShowRewardLogic.RefreshLight] No current show struct found, cannot refresh light, this should not happen.")
    return
  end
  logInfo("[BattlePassShowRewardLogic.RefreshLight] RefreshLight called - showStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(showStruct))
  if IsHD() then
    local lightGroup = showStruct.getLightGroupHD and showStruct.getLightGroupHD() or nil
    if lightGroup then
      LightUtil.ActiveLightGroupOnly(lightGroup)
      logInfo("[BattlePassShowRewardLogic.RefreshLight] PC Active light group - group: %s", lightGroup)
    else
      logInfo("[BattlePassShowRewardLogic.RefreshLight] PC No HD light group for this item.")
    end
  else
    local lightGroup = showStruct.getLightGroupMobile and showStruct.getLightGroupMobile() or nil
    if lightGroup then
      LightUtil.ActiveLightGroupOnly(lightGroup)
      logInfo("[BattlePassShowRewardLogic.RefreshLight] Mobile Active light group - group: %s", lightGroup)
    else
      logInfo("[BattlePassShowRewardLogic.RefreshLight] Mobile No mobile light group for this item.")
    end
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 990-1021.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:BPSetCamera]
BattlePassShowRewardLogic.BPSetCamera = function(displayType)
  logInfo("[BattlePassShowRewardLogic.BPSetCamera] BPSetCamera called - displayType: %s", displayType)
  local currShowStruct = Module.BattlePass.Field:GetCurrShowStruct()
  if currShowStruct == nil then
    logError("[BattlePassShowRewardLogic.BPSetCamera] No current show struct, setting camera directly.")
    BattlePassShowRewardLogic.SetBPCameraSub(displayType)
    return
  end
  local lastShowStruct = Module.BattlePass.Field:GetLastShowStruct()
  if lastShowStruct == nil then
    logInfo("[BattlePassShowRewardLogic.BPSetCamera] No last show struct, setting camera directly.")
    BattlePassShowRewardLogic.SetBPCameraSub(displayType)
    return
  end
  if lastShowStruct.getBPDisplayTypeFunc and lastShowStruct:getBPDisplayTypeFunc() == nil or currShowStruct.UINameID == UIName2ID.BattlePassReward or lastShowStruct.UINameID == UIName2ID.BattlePassReward then
    logInfo("[BattlePassShowRewardLogic.BPSetCamera] Current or last show struct is BattlePassReward or no BP display type function, setting camera immediately - currShowStruct: %s, lastShowStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(currShowStruct), BattlePassShowRewardLogic.GetShowStructDebugString(lastShowStruct))
    BattlePassShowRewardLogic.SetBPCameraSub(displayType, true)
  else
    logInfo("[BattlePassShowRewardLogic.BPSetCamera] Setting camera - currShowStruct: %s, lastShowStruct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(currShowStruct), BattlePassShowRewardLogic.GetShowStructDebugString(lastShowStruct))
    BattlePassShowRewardLogic.SetBPCameraSub(displayType)
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1023-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:SetBPCameraSub]
BattlePassShowRewardLogic.SetBPCameraSub = function(displayType, isImmediately)
  logInfo("[BattlePassShowRewardLogic.SetBPCameraSub] SetBPCameraSub called - displayType: %s, isImmediately: %s", displayType, tostring(isImmediately))
  if isImmediately == nil then
    isImmediately = false
  end
  local currShowStruct = Module.BattlePass.Field:GetCurrShowStruct()
  if currShowStruct then
    currShowStruct.isBPDisplayTypeImediately = isImmediately
    logInfo("[BattlePassShowRewardLogic.SetBPCameraSub] Set current show struct's isBPDisplayTypeImediately - struct: %s, isImmediately: %s", BattlePassShowRewardLogic.GetShowStructDebugString(currShowStruct), tostring(isImmediately))
  end
  local transform, isIdentity, dofSensorWidth, dofFocalDistance, hasDoFOverride = BattlePassShowRewardLogic.GetDisplayTransform(currShowStruct.itemID, currShowStruct.UINameID)
  logInfo("[BattlePassShowRewardLogic.SetBPCameraSub] Got display transform and identity flag - transform: %s, isIdentity: %s, dofSensorWidth: %s, dofFocalDistance: %s", tostring(transform), tostring(isIdentity), tostring(dofSensorWidth), tostring(dofFocalDistance))
  local currDisplayType = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "GetDisplayType")
  if currDisplayType == displayType and isIdentity and not hasDoFOverride then
    logInfo("[BattlePassShowRewardLogic.SetBPCameraSub] Current display type is the same as the requested one. No camera change needed - displayType: %s", displayType)
    Module.BattlePass.Field:SetCameraMovingOptmz(true)
    BattlePassShowRewardLogic.OnCameraMoveDone()
    return
  end
  Module.BattlePass.Field:SetCameraMovingOptmz(true)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayTypeByParam", displayType, isImmediately, transform, dofSensorWidth or 0, dofFocalDistance or 0)
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1064-1084.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:OnCameraMoveDone]
BattlePassShowRewardLogic.OnCameraMoveDone = function()
  logInfo("[BattlePassShowRewardLogic.OnCameraMoveDone] OnCameraMoveDone called")
  if not Module.BattlePass.Field:IsCameraMovingOptmz() then
    logInfo("[BattlePassShowRewardLogic.OnCameraMoveDone] Camera is not marked as moving, ignoring - this may be a redundant call.")
    return
  end
  Module.BattlePass.Field:SetCameraMovingOptmz(false)
  local currShowStruct = Module.BattlePass.Field:GetCurrShowStruct()
  if currShowStruct and currShowStruct.bpCameraAfterShowFunc then
    logInfo("[BattlePassShowRewardLogic.OnCameraMoveDone] Calling BP camera after show function - struct: %s", BattlePassShowRewardLogic.GetShowStructDebugString(currShowStruct))
    currShowStruct.bpCameraAfterShowFunc(currShowStruct)
  else
    logInfo("[BattlePassShowRewardLogic.OnCameraMoveDone] No current show struct or no BP camera after show function to call.")
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1086-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:SetBGActorShow]
BattlePassShowRewardLogic.SetBGActorShow = function(key, isShow)
  local HallSceneBGManager = UHallSceneBGManager.Get(GetWorld())
  if not HallSceneBGManager then
    logError("[BattlePassShowRewardLogic.SetBGActorShow] Failed to get HallSceneBGManager, cannot set BG actor show - key: %s, isShow: %s", key, tostring(isShow))
    return
  end
  local bgActor = HallSceneBGManager:GetRegisteredSceneBGActor(key)
  if bgActor then
    bgActor:SetActorHiddenInGame(not isShow)
    logInfo("[BattlePassShowRewardLogic.SetBGActorShow] Set BG actor show - sKey: %s, bShow: %s", key, tostring(isShow))
  else
    logError("[BattlePassShowRewardLogic.SetBGActorShow] No BG actor found for key: %s, cannot set show to %s", key, tostring(isShow))
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1106-1115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetSubStageByItemID]
BattlePassShowRewardLogic.GetSubStageByItemID = function(itemID)
  local showStruct = BattlePassShowRewardLogic.MakeShowStruct(itemID, nil, nil, false)
  if showStruct and showStruct.getSubStage and showStruct:getSubStage() then
    logInfo("[BattlePassShowRewardLogic.GetSubStageByItemID] Got substage from show struct - itemID: %d, subStage: %s", itemID, tostring(showStruct:getSubStage()))
    return showStruct:getSubStage()
  else
    logInfo("[BattlePassShowRewardLogic.GetSubStageByItemID] No substage function or value for this item, returning nil - itemID: %d", itemID)
    return nil
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1117-1131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetDisplayTypeByItemID]
BattlePassShowRewardLogic.GetDisplayTypeByItemID = function(itemID, UINameID)
  local showStruct = BattlePassShowRewardLogic.MakeShowStruct(itemID, UINameID, nil, false)
  if not showStruct then
    logError("[BattlePassShowRewardLogic.GetDisplayTypeByItemID] Failed to create show struct for itemID, cannot get display type - itemID: %d, UINameID: %d", itemID, UINameID)
    return nil
  end
  if showStruct.getBPDisplayTypeFunc and showStruct:getBPDisplayTypeFunc() then
    logInfo("[BattlePassShowRewardLogic.GetDisplayTypeByItemID] Got BP display type from show struct - itemID: %d, UINameID: %d, displayType: %s", itemID, UINameID, showStruct:getBPDisplayTypeFunc())
    return showStruct:getBPDisplayTypeFunc()
  else
    logInfo("[BattlePassShowRewardLogic.GetDisplayTypeByItemID] No BP display type function for this item, returning nil - itemID: %d, UINameID: %d", itemID, UINameID)
    return nil
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1133-1178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetTransformConfigRow]
BattlePassShowRewardLogic.GetTransformConfigRow = function(itemID, UINameID)
  local config = Facade.TableManager:GetTable("BattlePassItemTransformData")
  if not config then
    logError("[BattlePassShowRewardLogic.GetTransformConfigRow] Failed to get BattlePassItemTransformData table, cannot get display transform - itemID: %d, UINameID: %d", itemID, UINameID)
    return BattlePassShowRewardLogic.GetIdentityTransform()
  end

  local function getParamByUINameID(UINameID)
    if UINameID == UIName2ID.BattlePassMain then
      return 1
    elseif UINameID == UIName2ID.BattlePassReward then
      return 2
    else
      return 0
    end
  end

  local row
  for _, v in pairs(config) do
    if v.Type == EBattlePassItemTransformType.Camera then
      local ParamConfig = tonumber(v.Param)
      local ParamIn = getParamByUINameID(UINameID)
      if BattlePassShowRewardLogic.IsPreMatch(itemID, v.ItemID) and (ParamConfig == 0 or ParamConfig == ParamIn) then
        if row == nil then
          row = v
          logInfo("[BattlePassShowRewardLogic.GetTransformConfigRow] Found a matching transform config row for itemID: %d, UINameID: %d - row: {ItemID: %d, UINameID: %d}", itemID, UINameID, v.ItemID, v.Param)
        else
          logInfo("[BattlePassShowRewardLogic.GetTransformConfigRow] Found another matching transform config row for itemID: %d, UINameID: %d - new row: {ItemID: %d, UINameID: %d}, current row: {ItemID: %d, UINameID: %d}", itemID, UINameID, v.ItemID, v.Param, row.ItemID, row.Param)
          if BattlePassShowRewardLogic.CheckRowMoreSpecific(v, row) then
            row = v
            logInfo("[BattlePassShowRewardLogic.GetTransformConfigRow] New row is more specific, updating chosen row for itemID: %d, UINameID: %d - new row: {ItemID: %d, UINameID: %d}", itemID, UINameID, v.ItemID, v.Param)
          end
        end
      end
    end
  end
  return row
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1180-1197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetDisplayTypeByConfig]
BattlePassShowRewardLogic.GetDisplayTypeByConfig__L1180_1197 = function(itemID, UINameID)
  local row = BattlePassShowRewardLogic.GetTransformConfigRow(itemID, UINameID)
  if not row then
    logInfo("[BattlePassShowRewardLogic.GetDisplayTypeByConfig] No matching transform config row found for itemID: %d, UINameID: %d, cannot get display type.", itemID, UINameID)
    return nil
  end
  if not string.isempty(row.DisplayType) then
    logInfo("[BattlePassShowRewardLogic.GetDisplayTypeByConfig] Found display type in transform config for itemID: %d, UINameID: %d - displayType: %s", itemID, UINameID, row.DisplayType)
    return row.DisplayType
  else
    logInfo("[BattlePassShowRewardLogic.GetDisplayTypeByConfig] No display type specified in transform config for itemID: %d, UINameID: %d, returning nil.", itemID, UINameID)
    return nil
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1199-1218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetDisplayTransform]
BattlePassShowRewardLogic.GetDisplayTransform = function(itemID, UINameID)
  local row = BattlePassShowRewardLogic.GetTransformConfigRow(itemID, UINameID)
  if row then
    logInfo("[BattlePassShowRewardLogic.GetDisplayTransform] Final chosen transform config row for itemID: %d, UINameID: %d - row: {ItemID: %d, UINameID: %d}", itemID, UINameID, row.ItemID, row.Param)
    local location = row.Location
    local rotation = row.Rotation
    local scale = row.Scale
    local transform = UKismetMathLibrary.MakeTransform(location, rotation, scale)
    local sensorWidth = tonumber(row.DepthOfFieldSensorWidth) or 0
    local focalDistance = tonumber(row.DepthOfFieldFocalDistance) or 0
    local hasDoFOverride = 0 < sensorWidth or 0 < focalDistance
    return transform, false, sensorWidth, focalDistance, hasDoFOverride
  else
    logInfo("[BattlePassShowRewardLogic.GetDisplayTransform] No matching transform config found for itemID: %d, UINameID: %d, returning identity transform.", itemID, UINameID)
    return BattlePassShowRewardLogic.GetIdentityTransform(), true, 0, 0, false
  end
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1220-1234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:IsPreMatch]
BattlePassShowRewardLogic.IsPreMatch = function(itemID, pre)
  if itemID == nil or pre == nil then
    return false
  end
  local itemIDStr = tostring(itemID)
  local preStr = tostring(pre)
  logInfo("[BattlePassShowRewardLogic.IsPreMatch] Checking if itemID starts with pre - itemID: %s, pre: %s", itemIDStr, preStr)
  local isMatch = string.sub(itemIDStr, 1, string.len(preStr)) == preStr
  logInfo("[BattlePassShowRewardLogic.IsPreMatch] Result - itemID: %s, pre: %s, isMatch: %s", itemIDStr, preStr, tostring(isMatch))
  return isMatch
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1236-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:CheckRowMoreSpecific]
BattlePassShowRewardLogic.CheckRowMoreSpecific = function(rowA, rowB)
  local function checkItemIDFunc(itemIDA, itemIDB)
    local itemIDAStr = tostring(itemIDA)
    
    local itemIDBStr = tostring(itemIDB)
    if string.len(itemIDAStr) > string.len(itemIDBStr) then
      return true
    else
      return false
    end
  end

  local function checkUINameIDFunc(UINameIDA, UINameIDB)
    if UINameIDA ~= 0 and UINameIDB == 0 then
      return true
    else
      return false
    end
  end

  local itemIDResult = checkItemIDFunc(rowA.ItemID, rowB.ItemID)
  local UINameIDResult = checkUINameIDFunc(tonumber(rowA.Param), tonumber(rowB.Param))
  logInfo("[BattlePassShowRewardLogic.CheckRowMoreSpecific] Check result - rowA: {ItemID: %d, UINameID: %d}, rowB: {ItemID: %d, UINameID: %d}, itemIDResult: %s, UINameIDResult: %s", rowA.ItemID, rowA.Param, rowB.ItemID, rowB.Param, tostring(itemIDResult), tostring(UINameIDResult))
  return itemIDResult or UINameIDResult
end

-- Original source @BattlePassShowRewardLogic.lua, lines 1266-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassShowRewardLogic][string:GetIdentityTransform]
BattlePassShowRewardLogic.GetIdentityTransform = function()
  local location = FVector(0, 0, 0)
  local rotation = FRotator(0, 0, 0)
  local scale = FVector(1, 1, 1)
  local transform = UKismetMathLibrary.MakeTransform(location, rotation, scale)
  return transform
end

return BattlePassShowRewardLogic
