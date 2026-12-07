-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.BattleField.ArmPropSkinSelectionMPMain
-- Debug source: @ArmPropSkinSelectionMPMain.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/BattleField/ArmPropSkinSelectionMPMain.lua
-- Native chunk: module_bytecode/000207_ArmPropSkinSelectionMPMain.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmPropSkinSelectionMPMain = ui("ArmPropSkinSelectionMPMain")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local EGPUINavWidgetFocusedAction = import("EGPUINavWidgetFocusedAction")
local EGPUINavGroupTransSimpleStrategy = import("EGPUINavGroupTransSimpleStrategy")
local AHallMainDisplayCtrl = import("HallMainDisplayCtrl")
local UWidgetLayoutLibrary = import("WidgetLayoutLibrary")
local ArmedForceConfig = Module.ArmedForce.Config
local ItemDetailView = require("DFM.Business.Module.ItemDetailModule.UI.ItemDetailView")
local IVCommonItemTemplate = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ECompLockReason = WeaponAssemblyTool.ECompLockReason
local FAnchors = import("Anchors")
local FMargin = import("Margin")
local FVector2D = import("Vector2D")

local function log(...)
  loginfo("[ArmPropSkinSelectionMPMain]", ...)
end

function ArmPropSkinSelectionMPMain:Ctor()
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "wtWaterFallList", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtItemViewStreamline = self:Wnd("WBP_ItemDetailView_Streamline", ItemDetailView)
  self._wtBtnPan1 = self:Wnd("DFVerticalBox_Process", UIWidgetBase)
  if self._wtItemViewStreamline then
    self._wtItemViewStreamline:SetWeaponDetailIsHideBtn(true)
    self._wtItemViewStreamline:SetShowWeaponDetailCheckBox(false)
  end
  self._wtOperaBtn = self:Wnd("WBP_CommonButtonV1S1", DFCommonButtonOnly)
  self._wtOperaBtn:Event("OnClicked", self.OnProcessBtnClicked, self)
  self._wtOperaBtn:Event("OnDeClicked", self.OnProcessBtnClicked, self)
  self._wtUnLockTips = self:Wnd("WBP_AssemblyMapNeed", UIWidgetBase)
  self._wtDownloadPanel = self:Wnd("Download_Panel", UIWidgetBase)
  self._wtDownloadPanel:Collapsed()
  self._redDotInsMap = {}
  if IsHD() then
    self:_InitHallMainDisplayCtrl()
    self._bCameraStartRotation = false
    self._RotationVec = FVector2D(0, 0)
    if WidgetUtil.IsGamepad() then
      self:SetCppValue("WantedInputMode", EGPInputModeType.UIOnly)
    else
      self:SetCppValue("WantedInputMode", EGPInputModeType.GameAndUI)
    end
  end
  self._bFocusWaterFallNavGroup = false
end

function ArmPropSkinSelectionMPMain:OnNavGroupFocusReceivedEvent(navGroup)
  if navGroup and navGroup == self._wtNavGroup then
    self._bFocusWaterFallNavGroup = true
  end
end

function ArmPropSkinSelectionMPMain:OnNavGroupFocusLostEvent(navGroup)
  if navGroup and navGroup == self._wtNavGroup then
    self._bFocusWaterFallNavGroup = false
  end
end

function ArmPropSkinSelectionMPMain:RegisterEventListeners()
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._OnDownloadeFinishedCheck, self)
  self:AddLuaEvent(ArmedForceConfig.evtArmPropSkinDataListGenerated, self._OnArmPropSkinDataListGenerated, self)
  self:AddLuaEvent(Module.Reward.Config.Events.evtShowReward, self._OnShowReward, self)
  if IsHD() then
    self:AddLuaEvent(self._wtItemViewStreamline.evtOnMouseEnter, self._OnMouseEnterItemView, self)
  end
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if isvalid(ctrl) then
    self.activeHandle = ctrl.OnWindowActive:Add(CreateCPlusCallBack(self.OnGameFronted, self))
  end
end

function ArmPropSkinSelectionMPMain:UnRegisterEventListeners()
  self:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult)
  self:RemoveLuaEvent(ArmedForceConfig.evtArmPropSkinDataListGenerated)
  self:RemoveLuaEvent(Module.Reward.Config.Events.evtShowReward)
  if IsHD() then
    self:RemoveLuaEvent(self._wtItemViewStreamline.evtOnMouseEnter)
  end
end

function ArmPropSkinSelectionMPMain:OnOpen()
end

function ArmPropSkinSelectionMPMain:OnClose()
  for k, redDotIns in pairs(self._redDotInsMap) do
    Module.ReddotTrie:UnRegisterDynamicReddot(EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin, redDotIns)
  end
  table.empty(self._redDotInsMap)
end

function ArmPropSkinSelectionMPMain:OnActivate()
  self:InitData_OnActivate()
end

function ArmPropSkinSelectionMPMain:OnShowBegin()
  self:InitData_OnShowBegin()
  if IsHD() then
    self:_EnableNavigation(true)
    self:_InitShortcuts()
  end
end

function ArmPropSkinSelectionMPMain:OnDeactivate()
  self._wtWaterFallList:RecycleAllItem()
  self:RestoreData_OnDeactivate()
end

function ArmPropSkinSelectionMPMain:OnHideBegin()
  self:RestoreData_OnHideBegin()
  if IsHD() then
    self:_EnableNavigation(false)
    self:_RemoveShortcuts()
  end
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if isvalid(ctrl) and self.activeHandle then
    ctrl.OnWindowActive:Remove(self.activeHandle)
    self.activeHandle = nil
  end
end

function ArmPropSkinSelectionMPMain:InitData_OnShowBegin()
  self:RegisterEventListeners()
  self:InitByArmPropId(self._curProcessArmPropId)
  local equipItem = Server.InventoryServer:GetMPItemByID(self._curProcessArmPropId)
  local armPropSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(equipItem:GetRawPropInfo())
  local posIdx = Module.ArmedForce.Field:GetPosIdxBySkinID(armPropSkinId)
  if posIdx then
    self:DoSelectCommonItem(posIdx)
  end
  Module.CommonBar:SetTopBarVisible(true)
  Module.CommonBar:SetCurrencyVisible(true)
end

function ArmPropSkinSelectionMPMain:InitData_OnActivate()
end

function ArmPropSkinSelectionMPMain:RestoreData_OnHideBegin()
  self:UnRegisterEventListeners()
end

function ArmPropSkinSelectionMPMain:RestoreData_OnDeactivate()
  Module.ArmedForce.Field:ClearArmPropSkinItemList()
end

function ArmPropSkinSelectionMPMain:OnShow()
end

function ArmPropSkinSelectionMPMain:OnHide()
end

function ArmPropSkinSelectionMPMain:OnInitExtraData(armPropId)
  self._curProcessArmPropId = armPropId
  Module.CommonBar:RegStackUITopBarTitle(self, ArmedForceConfig.Loc.CustomArmPropTitle)
end

function ArmPropSkinSelectionMPMain:InitByArmPropId(armPropId)
  Module.ArmedForce.Field:SetArmPropSkinItemList(armPropId)
  if IsHD() then
    Timer.DelayCall(0, function()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
    end)
  end
end

function ArmPropSkinSelectionMPMain:OnAnimFinished(anim)
end

function ArmPropSkinSelectionMPMain:OnGameFronted()
  logerror("ArmPropSkinSelectionMPMain:OnGameFronted 应用被激活（回到前台）")
end

function ArmPropSkinSelectionMPMain:_OnArmPropSkinDataListGenerated()
  self._wtOperaBtn:SetRenderOpacity(0)
  local armPropSkinItemList = Module.ArmedForce.Field:GetArmPropSkinItemList()
  if armPropSkinItemList and next(armPropSkinItemList) then
    self._wtWaterFallList:RemoveEvent("OnProcessItemsUpdateFinished")
    self._wtWaterFallList:Event("OnProcessItemsUpdateFinished", self._OnProcessItemsUpdateFinished, self)
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ResetDisplayItem")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ResetDisplayWeapon")
    self._wtBtnPan1:Collapsed()
    self._wtItemViewStreamline:Collapsed()
  end
  Timer.DelayCall(0, function()
    self._wtWaterFallList:RefreshAllItems()
  end, self)
  Timer.DelayCall(0.02, function(self)
    self:SelectFirstItem()
  end, self)
end

function ArmPropSkinSelectionMPMain:SelectFirstItem(bForceFirst)
  bForceFirst = setdefault(bForceFirst, false)
  local curArmedForcePropId = self._curProcessArmPropId
  if curArmedForcePropId == nil then
    return
  end
  local armPropSkinItemList = Module.ArmedForce.Field:GetArmPropSkinItemList()
  if armPropSkinItemList then
    if #armPropSkinItemList == 0 then
      self:DoSelectCommonItem(-1)
    else
      local equipItem = Server.InventoryServer:GetMPItemByID(curArmedForcePropId)
      local armPropSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(equipItem:GetRawPropInfo())
      if not armPropSkinId and 1 <= #armPropSkinItemList then
        self:DoSelectCommonItem(1)
      else
        local curSelectedSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
        if curSelectedSkinID then
          local posIdx = Module.ArmedForce.Field:GetPosIdxBySkinID(curSelectedSkinID)
          if not bForceFirst and posIdx and 0 < posIdx and posIdx <= #armPropSkinItemList then
            self:DoSelectCommonItem(posIdx)
            return
          end
        end
        self:DoSelectCommonItem(1)
      end
    end
  else
    self:DoSelectCommonItem(-1)
  end
end

function ArmPropSkinSelectionMPMain:_OnDownloadeFinishedCheck()
  self:InitByArmPropId(self._curProcessArmPropId)
  local curSelectedSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
  if curSelectedSkinID then
    local posIdx = Module.ArmedForce.Field:GetPosIdxBySkinID(curSelectedSkinID)
    if posIdx then
      self:DoSelectCommonItem(posIdx)
    end
  end
end

function ArmPropSkinSelectionMPMain:_OnShowReward(bIsShowing)
  if bIsShowing then
    self:InitData_OnShowBegin()
  end
end

function ArmPropSkinSelectionMPMain:_OnMouseEnterItemView(bIsMouseEnter)
  if not IsHD() then
    return
  end
  if bIsMouseEnter == true then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self._wtItemViewStreamline)
  else
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self._wtItemViewStreamline)
  end
end

function ArmPropSkinSelectionMPMain:_OnGetItemCount()
  local armPropSkinItemList = Module.ArmedForce.Field:GetArmPropSkinItemList()
  return #armPropSkinItemList or 0
end

function ArmPropSkinSelectionMPMain:_OnProcessItemWidget(position, itemWidget)
  local curIdx = position
  local armPropSkinItemList = Module.ArmedForce.Field:GetArmPropSkinItemList()
  local armPropSkinItem = armPropSkinItemList[curIdx]
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(armPropSkinItem:GetRawPropInfo())
  if armPropSkinItem and itemWidget then
    itemWidget:Visible()
    local fItemViewClickedCallbackIns = CreateCallBack(self.OnWidgetClicked, self)
    itemWidget:InitSelectionSkinID(skinID, position, fItemViewClickedCallbackIns)
    if IsHD() and self._bFocusWaterFallNavGroup then
      local selectSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
      if selectSkinID and skinID == selectSkinID then
        WidgetUtil.SetUserFocusToWidget(itemWidget, true)
      end
    end
    local armPropId = armPropSkinItem.id
    local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(armPropSkinItem:GetRawPropInfo())
    local itemType = ItemHelperTool.GetMainTypeById(skinID)
    local itemSubType = ItemHelperTool.GetSubTypeById(skinID)
    if itemType == EItemType.WeaponSkin and itemSubType == ItemConfig.EWeaponItemType.HeroProp then
      do
        local fCheckFunc = CreateCallBack(function(self, curUpdateReddotObType)
          if skinID == 0 then
            return false
          else
            return Server.CollectionServer:IsPropWithRedDot(skinID)
          end
        end, self)
        if isvalid(self._redDotInsMap[itemWidget]) and self._redDotInsMap[itemWidget]:GetIsValid() then
          Module.ReddotTrie:UpdateDynamicReddot(itemWidget, EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin, self._redDotInsMap[itemWidget], fCheckFunc, nil)
        else
          self._redDotInsMap[itemWidget] = Module.ReddotTrie:RegisterDynamicReddot(EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin, fCheckFunc, nil, itemWidget, {
            EReddotType.Normal
          })
        end
      end
    end
  else
    itemWidget:Collapsed()
  end
end

function ArmPropSkinSelectionMPMain:_OnProcessItemsUpdateFinished()
  self._wtWaterFallList:RemoveEvent("OnProcessItemsUpdateFinished")
end

function ArmPropSkinSelectionMPMain:RefreshAllItems()
  self._wtWaterFallList:RefreshAllItems()
end

function ArmPropSkinSelectionMPMain:OnWidgetClicked(position)
  local curIdx = position
  local armPropSkinItemList = Module.ArmedForce.Field:GetArmPropSkinItemList()
  local armPropSkinItem = armPropSkinItemList[curIdx]
  if armPropSkinItem then
    local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(armPropSkinItem:GetRawPropInfo())
    local curSelectSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
    if curSelectSkinID and curSelectSkinID ~= skinID then
      self:DoSelectCommonItem(position)
    end
  end
end

function ArmPropSkinSelectionMPMain:DoSelectCommonItem(position)
  local curIdx = position
  local armPropSkinItemList = Module.ArmedForce.Field:GetArmPropSkinItemList()
  local armPropSkinItem = armPropSkinItemList[curIdx]
  if armPropSkinItem and 0 < position and position <= #armPropSkinItemList then
    local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(armPropSkinItem:GetRawPropInfo())
    Module.ArmedForce.Field:SetCurSelectSkinID(skinID)
    if skinID then
      local skinItem = Module.ArmedForce.Field:GetPreviewSkinItemBySkinID(skinID)
      if isvalid(skinItem) then
        local items = {skinItem}
        if items and 0 < #items and Server.CollectionServer:IsPropWithRedDot(items[1].id) then
          Timer.DelayCall(1, function()
            Module.Collection:RemoveRedDots(items)
          end, self)
        end
      end
    end
    self._wtItemViewStreamline:SetShowWeaponDetailCheckBox(false)
    self:_OnCommonItemClicked(skinID)
  else
    logwarning("ArmPropSkinSelectionMPMain:DoSelectCommonItem 数组越界,未刷新选中", position)
  end
end

function ArmPropSkinSelectionMPMain:_OnCommonItemClicked(skinID)
  local armedPropItem = Module.ArmedForce.Field:GetArmPropSkinItemBySkinID(skinID)
  if armedPropItem then
    self._wtItemViewStreamline:SelfHitTestInvisible()
    self._wtItemViewStreamline:PlayAnimation(self._wtItemViewStreamline.WBP_ItemDetailView_Streamline_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    self._wtOperaBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtOperaBtn:SetRenderOpacity(1)
    if skinID ~= 0 then
      local skinItem = Module.ArmedForce.Field:GetPreviewSkinItemBySkinID(skinID)
      self._wtItemViewStreamline:UpdateItem(skinItem)
      self:FreshItemUIDownloadMask(skinItem)
      logwarning("ArmPropSkinSelectionMPMain:_OnCommonItemClicked UpdateItem", skinID)
    else
      self._wtItemViewStreamline:UpdateItem(armedPropItem)
      self:FreshItemUIDownloadMask(armedPropItem)
      logwarning("ArmPropSkinSelectionMPMain:_OnCommonItemClicked UpdateItem", skinID)
    end
    ArmedForceConfig.evtArmPropItemClicked:Invoke(armedPropItem)
    self:OnFreshBtnState()
  end
end

function ArmPropSkinSelectionMPMain:OnProcessBtnClicked()
  if not self._bClose then
    ArmedForceConfig.evtProcessBtnClicked:Invoke()
    local curSelectedSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
    if not curSelectedSkinID then
      logerror("ArmPropSkinSelectionMPMain:OnProcessBtnClicked curSelectedSkinID is nil!")
      return
    end
    self:_DoProcessSingle(curSelectedSkinID)
  end
end

function ArmPropSkinSelectionMPMain:_OnProcessMPLockTips(assemblySelectionData)
  local eCompLockReason = assemblySelectionData:GetWeaponPresetCompLockReason()
  if eCompLockReason == ECompLockReason.LevelLock then
    Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.PlanMissingParts)
  elseif eCompLockReason == ECompLockReason.SkinLock then
    Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.PlanMissingSkinParts)
  elseif eCompLockReason == ECompLockReason.NotInTable and not VersionUtil.IsShipping() then
    Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.PlanMissingTableParts)
  end
end

function ArmPropSkinSelectionMPMain:_DoProcessSingle(curSelectedSkinID)
  if not curSelectedSkinID then
    return
  end
  local bLocked = curSelectedSkinID ~= 0 and not Server.CollectionServer:IsOwnedArmedSkin(curSelectedSkinID)
  local equipItem = Server.InventoryServer:GetMPItemByID(self._curProcessArmPropId)
  local armPropSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(equipItem:GetRawPropInfo())
  local bHasEquipped = armPropSkinId == curSelectedSkinID
  if bHasEquipped then
    Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.UsingMPEquipTip)
  elseif not bLocked then
    local fCustomCallback = CreateCallBack(function(self)
      self:_DoOperateCallback()
    end, self)
    Server.InventoryServer:DoUseMPTDMArmPropSkinID(self._curProcessArmPropId, curSelectedSkinID, fCustomCallback)
  else
    local itemConfigRow = ItemConfigTool.GetItemConfigById(curSelectedSkinID)
    if itemConfigRow and itemConfigRow.JumpID ~= nil and itemConfigRow.JumpID ~= 0 then
      local bHasTipInConfig = itemConfigRow.UnlockTip ~= nil and itemConfigRow.UnlockTip ~= ""
      local bCanJump = Module.Jump:CheckCanJumpByID(itemConfigRow.JumpID)
      if bCanJump then
        Module.Jump:JumpByID(itemConfigRow.JumpID)
      elseif bHasTipInConfig then
        Module.CommonTips:ShowSimpleTip(itemConfigRow.UnlockTip)
      else
        Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.NotUnlockSelectionDepos)
      end
    else
      local itemName = ItemConfigTool.GetItemName(curSelectedSkinID)
      local unlockTipStr = string.format(Module.Shop.Config.Loc.NotUnlockTip, itemName)
      Module.CommonTips:ShowSimpleTip(unlockTipStr)
    end
  end
end

function ArmPropSkinSelectionMPMain:_DoOperateCallback(bSuccess)
  self._wtBtnPan1:HitTestInvisible()
  local curView = Facade.UIManager:GetCurrentStackUI()
  if curView and curView.UINavID == UIName2ID.ArmPropSkinSelectionMPMain then
    Facade.UIManager:CloseUI(self)
  end
end

function ArmPropSkinSelectionMPMain:OnFreshBtnState()
  local curSelectedSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
  local armPropSkinItemList = Module.ArmedForce.Field:GetArmPropSkinItemList()
  local curSelectedSelectionData = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  if not (curSelectedSkinID and armPropSkinItemList) or next(armPropSkinItemList) == nil then
    self._wtBtnPan1:Collapsed()
    self._wtItemViewStreamline:Collapsed()
    logerror("ArmPropSkinSelectionMPMain:OnFreshBtnState curSelectedSkinID is nil! armPropSkinItemList===>", armPropSkinItemList)
    return
  end
  self._wtBtnPan1:SelfHitTestInvisible()
  self._wtOperaBtn:SetMainTitle(ArmedForceConfig.Loc.SelectionUseSkinBtnText)
  self._wtOperaBtn:SetIsEnabledStyle(true)
  self._wtUnLockTips:Collapsed()
  self:OnFreshArmPropSkinBtnState()
  self:OnFreshUnlockTips()
end

function ArmPropSkinSelectionMPMain:OnFreshArmPropSkinBtnState()
  local curSelectedSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
  if curSelectedSkinID then
    local bLocked = curSelectedSkinID ~= 0 and not Server.CollectionServer:IsOwnedArmedSkin(curSelectedSkinID)
    local equipItem = Server.InventoryServer:GetMPItemByID(self._curProcessArmPropId)
    local armPropSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(equipItem:GetRawPropInfo())
    local bHasEquipped = armPropSkinId == curSelectedSkinID
    if not bLocked then
      if bHasEquipped then
        self._wtOperaBtn:SetIsEnabledStyle(false)
        self._wtOperaBtn:SetMainTitle(ArmedForceConfig.Loc.SelectionMPUsingBtnText)
      else
        self._wtOperaBtn:SetIsEnabledStyle(true)
        self._wtOperaBtn:SetMainTitle(ArmedForceConfig.Loc.SelectionUseSkinBtnText)
      end
    else
      local btnText = self:GetUnlockPathBtnText(curSelectedSkinID)
      self._wtOperaBtn:SetMainTitle(btnText)
      local bLocked = curSelectedSkinID ~= 0 and not Server.CollectionServer:IsOwnedArmedSkin(curSelectedSkinID)
      if bLocked then
        self._wtOperaBtn:SetIsEnabledStyle(true)
      else
        self._wtOperaBtn:SetIsEnabledStyle(false)
      end
    end
  end
end

function ArmPropSkinSelectionMPMain:OnFreshUnlockTips()
  local curSelectedSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
  if not curSelectedSkinID then
    logerror("ArmPropSkinSelectionMPMain:OnFreshUnlockTips curSelectedSkinID is nil!")
    return
  end
  local str = self:GetUnlockPathTipsText(curSelectedSkinID)
  local bLocked = curSelectedSkinID ~= 0 and not Server.CollectionServer:IsOwnedArmedSkin(curSelectedSkinID)
  if bLocked and str ~= "" then
    self._wtUnLockTips:SetMainTitle(str)
    self._wtUnLockTips:Collapsed()
  else
    self._wtUnLockTips:Collapsed()
  end
end

function ArmPropSkinSelectionMPMain:GetUnlockPathBtnText(itemId)
  local itemConfigRow = ItemConfigTool.GetItemConfigById(itemId)
  if itemConfigRow and itemConfigRow.ButtonDes ~= nil and itemConfigRow.ButtonDes ~= "" then
    logwarning("ArmPropSkinSelectionMPMain:GetUnlockPathBtnText itemConfigRow.ButtonDes=", itemConfigRow.ButtonDes)
    return itemConfigRow.ButtonDes
  else
    local itemName = ItemConfigTool.GetItemName(itemId)
    local unlockTipStr = Module.ArmedForce.Config.Loc.NotUnlockFallbackButtonDes
    logwarning("ArmPropSkinSelectionMPMain:GetUnlockPathBtnText unlockTipStr=", unlockTipStr)
    return unlockTipStr
  end
end

function ArmPropSkinSelectionMPMain:GetUnlockPathTipsText(itemId)
  local itemConfigRow = ItemConfigTool.GetItemConfigById(itemId)
  if itemConfigRow and itemConfigRow.UnlockTip ~= nil then
    return itemConfigRow.UnlockTip
  else
    local itemName = ItemConfigTool.GetItemName(itemId)
    local unlockTipStr = string.format(Module.Shop.Config.Loc.NotUnlockTip, itemName)
    return unlockTipStr
  end
end

function ArmPropSkinSelectionMPMain:_WaterfallFocusProxyMaker(inWidget)
  local row = WidgetUtil.GetParentWidgetByClassName(inWidget, "WBP_SelectionAssemblyDeposCell_V1_C")
  local rowIndex = self._wtWaterFallList:GetIndexByItem(row)
  return {rowIndex}
end

function ArmPropSkinSelectionMPMain:_WaterfallFocusProxyResolver(inProxyHandle)
  local rowIndex = inProxyHandle[1]
  local row = self._wtWaterFallList:GetItemByIndex(rowIndex)
  if row then
    return row
  end
  return nil
end

function ArmPropSkinSelectionMPMain:_CustomBoundaryRule(direction)
  if direction == EUINavigation.Down then
    self._wtWaterFallList:ScrollToIndex(1)
    local itemWidget = self._wtWaterFallList:GetItemByIndex(1)
    return itemWidget
  elseif direction == EUINavigation.Up then
    local lastIdx = self:_OnGetItemCount()
    self._wtWaterFallList:ScrollToIndex(lastIdx)
    local itemWidget = self._wtWaterFallList:GetItemByIndex(lastIdx)
    return itemWidget
  else
    return nil
  end
end

function ArmPropSkinSelectionMPMain:_EnableNavigation(bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtWaterFallList, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:SetSimulatedClickIsIgnored(true)
      self._wtNavGroup:AddNavWidgetToArray(self._wtWaterFallList)
      self._wtNavGroup:SetScrollRecipient(self._wtWaterFallList)
      self._wtNavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
      WidgetUtil.BindCustomFocusProxy(self._wtNavGroup, self._WaterfallFocusProxyMaker, self._WaterfallFocusProxyResolver, self)
      WidgetUtil.BindCustomBoundaryNavRule(self._wtNavGroup, self._CustomBoundaryRule, self)
      local navStrategy = self._wtNavGroup:GetOwnerNavStrategy()
      if navStrategy then
        navStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.LastFocusedOrHittestOrDistance)
      end
    end
    local ItemView_RealContentSlot = self._wtItemViewStreamline:Wnd("_wRealContentSlot", UIWidgetBase)
    if not self._wtNavGroup_RealContentSlot then
      self._wtNavGroup_RealContentSlot = WidgetUtil.RegisterNavigationGroup(ItemView_RealContentSlot, self, "Hittest")
      if self._wtNavGroup_RealContentSlot then
        self._wtNavGroup_RealContentSlot:AddNavWidgetToArray(ItemView_RealContentSlot)
        self._wtNavGroup_RealContentSlot:SetScrollRecipient(self._wtItemViewStreamline_ScrollBox)
        local navStrategy = self._wtNavGroup_RealContentSlot:GetOwnerNavStrategy()
        if navStrategy then
          navStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.LastFocusedOrHittestOrDistance)
        end
      end
    end
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  else
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
    self._wtNavGroup_RealContentSlot = nil
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self._wtItemViewStreamline)
  end
end

function ArmPropSkinSelectionMPMain:_InitShortcuts()
  if not IsHD() then
    return
  end
  if not self._Equip then
    self._Equip = self:AddInputActionBinding("Assembly_Equip_Gamepad", EInputEvent.IE_Pressed, self._ShortcutEventOnProcessBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
    self._wtOperaBtn:SetDisplayInputAction("Assembly_Equip_Gamepad", true, nil, true)
  end
  if not self._WeaponRotation_X then
    self._WeaponRotation_X = self:AddAxisInputActionBinding("Common_Right_X", self._HandleCameraRotation_X, self, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._WeaponRotation_Y then
    self._WeaponRotation_Y = self:AddAxisInputActionBinding("Common_Right_Y", self._HandleCameraRotation_Y, self, EDisplayInputActionPriority.UI_Stack)
  end
end

function ArmPropSkinSelectionMPMain:_RemoveShortcuts()
  if not IsHD() then
    return
  end
  if self._Equip then
    self:RemoveInputActionBinding(self._Equip)
    self._Equip = nil
  end
  if self._WeaponRotation_X then
    self:RemoveInputActionBinding(self._WeaponRotation_X)
    self._WeaponRotation_X = nil
  end
  if self._WeaponRotation_Y then
    self:RemoveInputActionBinding(self._WeaponRotation_Y)
    self._WeaponRotation_Y = nil
  end
end

function ArmPropSkinSelectionMPMain:IsBtnGroupFocus()
  if IsHD() then
    return false
  end
end

function ArmPropSkinSelectionMPMain:_ShortcutEventOnProcessBtnClicked()
  if IsHD() and self._wtOperaBtn and self._wtOperaBtn:IsVisible() and not self:IsBtnGroupFocus() then
    self._wtOperaBtn:ButtonClick()
  end
end

function ArmPropSkinSelectionMPMain:_InitHallMainDisplayCtrl()
  if not IsHD() then
    return
  end
  if not self.HallMainDisplayCtrl then
    self.HallMainDisplayCtrl = AHallMainDisplayCtrl.Get(GetGameInstance())
  end
end

function ArmPropSkinSelectionMPMain:_EnableRotationbyGamepad(bEnable)
  if not IsHD() then
    return
  end
  if not isvalid(self.HallMainDisplayCtrl) or not isvalid(self.HallMainDisplayCtrl.CameraCtrlComponent) then
    logerror("[HallMainDisplayCtrl][_EnableRotationbyGamepad]", "HallMainDisplayCtrl Init Failed!")
    return
  end
  if bEnable then
    self.HallMainDisplayCtrl.CameraCtrlComponent:OnLeftMouseButtonDown()
    self._bCameraStartRotation = true
  else
    self.HallMainDisplayCtrl.CameraCtrlComponent:OnLeftMouseButtonUp()
    self._bCameraStartRotation = false
  end
end

function ArmPropSkinSelectionMPMain:_HandleCameraRotation_X(value)
  self._RotationVec.X = value
  self:_HandleCameraRotation()
end

function ArmPropSkinSelectionMPMain:_HandleCameraRotation_Y(value)
  self._RotationVec.Y = value
  self:_HandleCameraRotation()
end

function ArmPropSkinSelectionMPMain:_HandleCameraRotation()
  if not IsHD() then
    return
  end
  if not WidgetUtil.IsGamepad() or WidgetUtil.IsEquipZero(self._RotationVec.X) and WidgetUtil.IsEquipZero(self._RotationVec.Y) then
    if self._bCameraStartRotation then
      self:_EnableRotationbyGamepad(false)
    end
    return
  end
  if not self._bCameraStartRotation then
    self:_EnableRotationbyGamepad(true)
  end
  if isvalid(self.HallMainDisplayCtrl) and isvalid(self.HallMainDisplayCtrl.CameraCtrlComponent) then
    local RotateZoom = 5
    self.HallMainDisplayCtrl.CameraCtrlComponent:OnRotationByGamepad(self._RotationVec.X * RotateZoom, self._RotationVec.Y * RotateZoom)
  end
end

function ArmPropSkinSelectionMPMain:FreshItemUIDownloadMask(item)
  local bIsDownload = Module.ArmedForce:CheckItemWithCompsDownloaded(item)
  local pakCategory = Module.ArmedForce:GetNeedDownloadCategaryKey(item)
  logwarning("[ArmPropSkinSelectionMPMain:FreshItemUIDownloadMask]", bIsDownload, pakCategory)
  if not bIsDownload and pakCategory then
    if self._commonDownload == nil then
      self:_InternalAddCommonDownloadSubUI()
    end
    local commonDownloadInstance = getfromweak(self._commonDownload)
    if commonDownloadInstance and commonDownloadInstance.InitModuleKey then
      commonDownloadInstance:InitModuleKey(pakCategory)
      logwarning("[ArmPropSkinSelectionMPMain:FreshItemUIDownloadMask] InitModuleKey:", pakCategory)
    end
  end
  local bIsVisible = not bIsDownload
  self:_InternalSetDownloadPanel(bIsVisible)
end

function ArmPropSkinSelectionMPMain:_InternalSetDownloadPanel(bIsVisible)
  if bIsVisible then
    self._wtDownloadPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    logwarning("[ArmPropSkinSelectionMPMain:_InternalSetDownloadPanel] Set Download Panel Visible")
  else
    self._wtDownloadPanel:SetVisibility(ESlateVisibility.Collapsed)
    logwarning("[ArmPropSkinSelectionMPMain:_InternalSetDownloadPanel] Set Download Panel Collapsed")
  end
end

function ArmPropSkinSelectionMPMain:_InternalAddCommonDownloadSubUI()
  if isinvalid(self._commonDownload) then
    self._commonDownload = Facade.UIManager:AddSubUI(self, UIName2ID.LitePackageCommonDownload, self._wtDownloadPanel)
  end
  local commonDownloadInstance = getfromweak(self._commonDownload)
  if isinvalid(commonDownloadInstance) then
    return
  end
  commonDownloadInstance:SetUIPositionType(1)
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(commonDownloadInstance)
  if slot == nil then
    return
  end
  local anchor = FAnchors()
  anchor.Minimum = FVector2D(0, 0)
  anchor.Maximum = FVector2D(1.0, 1.0)
  slot:SetAnchors(anchor)
  slot:SetAlignment(FVector2D(0, 0))
  slot:SetOffsets(FMargin(0, 0, 0, 0))
end

return ArmPropSkinSelectionMPMain
