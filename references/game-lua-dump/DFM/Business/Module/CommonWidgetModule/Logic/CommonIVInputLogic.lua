-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic
-- Debug sources: @CommonIVInputLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonIVInputLogic = {}

-- Original source @CommonIVInputLogic.lua, lines 54-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ProcessOperate].<upvalue:fCheckEnableInput>
CommonIVInputLogic.ProcessOperate = function()
  local bEnable = not Module.CommonWidget.Field.bDisableHover
  if not bEnable then
    return false
  end
  if Facade.GameFlowManager:IsInOBMode() then
    return false
  end
  return true
end

-- Original source @CommonIVInputLogic.lua, lines 68-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:BindEvents]
CommonIVInputLogic.BindEvents = function()
  CommonWidgetConfig.Events.evtIVMouseEnter:AddListener(CommonIVInputLogic.OnIVMouseEnter)
  CommonWidgetConfig.Events.evtIVMouseLeave:AddListener(CommonIVInputLogic.OnIVMouseLeave)
  CommonWidgetConfig.Events.evtIVShowHoverTips:AddListener(CommonIVInputLogic.OnShowHoverTips)
  CommonWidgetConfig.Events.evtIVHideHoverTips:AddListener(CommonIVInputLogic.OnHideHoverTips)
  CommonWidgetConfig.Events.evtIVTextIconMouseEnter:AddListener(CommonIVInputLogic.OnIVTextIconMouseEnter)
  CommonWidgetConfig.Events.evtIVTextIconMouseLeave:AddListener(CommonIVInputLogic.OnIVTextIconMouseLeave)
  CommonWidgetConfig.Events.evtIVImmediateClicked:Bind(CommonIVInputLogic.OnIVImmediateClicked)
  Server.InventoryServer.Events.evtItemMove:AddListener(CommonIVInputLogic._OnItemMove)
  Module.Inventory.Config.Events.evtProcessItemMoveResultFrontEnd:AddListener(CommonIVInputLogic._OnProcessItemMoveResult)
  Server.LootingServer.Events.evtLootingItemMove:AddListener(CommonIVInputLogic._OnItemMove)
  Server.ShopServer.Events.evtSellRes:AddListener(CommonIVInputLogic._OnSellRes)
  Server.AuctionServer.Events.evtSellGoodSucceed:AddListener(CommonIVInputLogic._OnSellGoodSucceed)
  UGPGameplayDelegates.Get(GetWorld()).OnMarkLogicInputKey:Add(CommonIVInputLogic.ProcessMark)
end

-- Original source @CommonIVInputLogic.lua, lines 89-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:UnbindEvents]
CommonIVInputLogic.UnbindEvents = function()
  CommonWidgetConfig.Events.evtIVMouseEnter:RemoveListener(CommonIVInputLogic.OnIVMouseEnter)
  CommonWidgetConfig.Events.evtIVMouseLeave:RemoveListener(CommonIVInputLogic.OnIVMouseLeave)
  CommonWidgetConfig.Events.evtIVShowHoverTips:RemoveListener(CommonIVInputLogic.OnShowHoverTips)
  CommonWidgetConfig.Events.evtIVHideHoverTips:RemoveListener(CommonIVInputLogic.OnHideHoverTips)
  CommonWidgetConfig.Events.evtIVTextIconMouseEnter:RemoveListener(CommonIVInputLogic.OnIVTextIconMouseEnter)
  CommonWidgetConfig.Events.evtIVTextIconMouseLeave:RemoveListener(CommonIVInputLogic.OnIVTextIconMouseLeave)
  CommonWidgetConfig.Events.evtIVImmediateClicked:Unbind(CommonIVInputLogic.OnIVImmediateClicked)
  Server.InventoryServer.Events.evtItemMove:RemoveListener(CommonIVInputLogic._OnItemMove)
  Server.LootingServer.Events.evtLootingItemMove:RemoveListener(CommonIVInputLogic._OnItemMove)
  Server.ShopServer.Events.evtSellRes:RemoveListener(CommonIVInputLogic._OnSellRes)
  Server.AuctionServer.Events.evtSellGoodSucceed:RemoveListener(CommonIVInputLogic._OnSellGoodSucceed)
  UGPGameplayDelegates.Get(GetWorld()).OnMarkLogicInputKey:Remove(CommonIVInputLogic.ProcessMark)
  if CommonIVInputLogic.bBindDisplayAction then
    CommonIVInputLogic.UnbindDisplayInputs()
  end
  CommonIVInputLogic.SetHoverView(nil)
  CommonIVInputLogic.SetLastHoverView(nil)
  CommonIVInputLogic.CloseCommonHoverTipsHD()
  CommonIVInputLogic.ReleaseHoverTimer()
  CommonIVInputLogic.CurrEnterTextIcon = nil
end

-- Original source @CommonIVInputLogic.lua, lines 119-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:BindDisplayInputs]
CommonIVInputLogic.BindDisplayInputs = function(itemView)
  if CommonIVInputLogic.bBindDisplayAction then
    CommonIVInputLogic.UnbindDisplayInputs()
  end
  CommonIVInputLogic.bBindDisplayAction = true
  if (Module.CommonWidget:GetOpenedPopItemView() ~= nil or Module.ItemDetail:GetIsSplitPanelOpened()) and WidgetUtil.IsGamepad() then
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local handle
  handle = inputMonitor:AddDisplayActionBinding("LootingPanel_Operate", EInputEvent.IE_Pressed, CommonIVInputLogic.ProcessOperate, nil, EDisplayInputActionPriority.UI_Stack)
  table.insert(CommonIVInputLogic.DisplayInputHandles, handle)
  handle = inputMonitor:AddDisplayActionBinding("LootingPanel_Discard", EInputEvent.IE_Pressed, CommonIVInputLogic.ProcessDiscard, nil, EDisplayInputActionPriority.UI_Stack)
  table.insert(CommonIVInputLogic.DisplayInputHandles, handle)
  if IsHD() and Module.CommonWidget:IsEnableGamepadItemShortcutKey() and WidgetUtil.IsStopSimulatedMouseDrag() and WidgetUtil.IsGamepad() and not Module.CommonWidget:IsInMultiSelectedMode() and itemView and not ItemOperaTool.CheckIsDIYCabinetPanel() and not ItemOperaTool.CheckIsWeaponRackPanel() then
    local InvSlotViewType = Module.Inventory:GetInvSlotViewType()
    if ItemOperaTool.CheckRunWarehouseLogic() == true and InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Default then
      local gamepadAction_Discard = "WarehouseSellItem_Gamepad"
      handle = inputMonitor:AddDisplayActionBinding(gamepadAction_Discard, EInputEvent.IE_Pressed, CommonIVInputLogic.ProcessDiscard, itemView, EDisplayInputActionPriority.UI_Stack)
      table.insert(CommonIVInputLogic.DisplayInputHandles, handle)
    elseif InvSlotViewType ~= Module.Inventory.Config.EInvSlotViewType.Assembly_Preset and InvSlotViewType ~= Module.Inventory.Config.EInvSlotViewType.Assembly_QuickOperation then
      local gamepadAction_Discard = "LootingDropItem_Gamepad"
      handle = inputMonitor:AddDisplayActionBinding(gamepadAction_Discard, EInputEvent.IE_Pressed, CommonIVInputLogic.ProcessDiscard, itemView, EDisplayInputActionPriority.UI_Stack)
      loginfo("CommonIVInputLogic.BindDisplayInputs: " .. gamepadAction_Discard)
      table.insert(CommonIVInputLogic.DisplayInputHandles, handle)
    end
    if CommonIVInputLogic.IsExtendItem() == false and InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Default then
      handle = inputMonitor:AddDisplayActionBinding("CarryItem", EInputEvent.IE_Pressed, CommonIVInputLogic.ProcessOperate, nil, EDisplayInputActionPriority.UI_Stack)
      table.insert(CommonIVInputLogic.DisplayInputHandles, handle)
      if CommonIVInputLogic.CanBeQuickEquipped() == true and InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Default then
        handle = inputMonitor:AddHoldDisplayActionBinding("FastEquipItem_Gamepad", CommonIVInputLogic.FastDoEquipItem, itemView, EDisplayInputActionPriority.UI_Stack)
        if handle then
          CommonWidgetConfig.Events.evtGlobalItemBindLongPressedAction:Invoke("FastEquipItem_Gamepad", true, handle)
        end
        table.insert(CommonIVInputLogic.LongPressDisplayInputHandles, {
          inputHandle = handle,
          actionName = "FastEquipItem_Gamepad"
        })
      end
    end
    if ItemOperaTool.CheckRunWarehouseLogic() == false and CommonIVInputLogic.IsItemEnableUse() == true then
      local actionName_UseItem = "LootingUseItem_Gamepad"
      handle = inputMonitor:AddDisplayActionBinding(actionName_UseItem, EInputEvent.IE_Pressed, CommonIVInputLogic.ProcessUseItem, nil, EDisplayInputActionPriority.UI_Stack)
      if handle then
        CommonWidgetConfig.Events.evtGlobalItemBindLongPressedAction:Invoke(actionName_UseItem, true, handle)
      end
      table.insert(CommonIVInputLogic.LongPressDisplayInputHandles, {inputHandle = handle, actionName = actionName_UseItem})
      local viewPanel = itemView:Wnd("ItemViewPanel", UIWidgetBase)
      local currentItem = CommonIVInputLogic.GetHoverItem()
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(itemView, UIName2ID.CommonKeyIconTipsItem, viewPanel)
      local subUI = getfromweak(weakUIIns)
      if subUI then
        local locText = CommonWidgetConfig.Loc.UseStr
        subUI:Init(itemView, actionName_UseItem, locText, handle)
        subUI.Slot:SetZOrder(6)
      end
    end
    if CommonIVInputLogic:IsSafeBox() and InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Default then
      local bChecked = Facade.ConfigManager:GetUserBoolean("SafeBoxbFixed", true)
      local actionName_SafeBoxPin = bChecked and "WarehousUnPinSafebox_Gamepad" or "WarehousPinSafebox_Gamepad"
      handle = inputMonitor:AddHoldDisplayActionBinding(actionName_SafeBoxPin, CommonIVInputLogic.FlipFlopSafeBoxPin, itemView, EDisplayInputActionPriority.UI_Stack)
      table.insert(CommonIVInputLogic.LongPressDisplayInputHandles, {inputHandle = handle, actionName = actionName_SafeBoxPin})
    end
    if ItemOperaTool.CheckRunWarehouseLogic() == false then
      handle = inputMonitor:AddHoldDisplayActionBinding("LootingMarkItem_Gamepad", CommonIVInputLogic.SimProcessMark, itemView, EDisplayInputActionPriority.UI_Stack)
      if handle then
        CommonWidgetConfig.Events.evtGlobalItemBindLongPressedAction:Invoke("LootingMarkItem_Gamepad", true, handle)
      end
      table.insert(CommonIVInputLogic.LongPressDisplayInputHandles, {
        inputHandle = handle,
        actionName = "LootingMarkItem_Gamepad"
      })
    end
    if CommonIVInputLogic.IsKeyChainItem() and not ItemOperaTool.CheckRunSolChallengeMode() then
      handle = inputMonitor:AddHoldDisplayActionBinding("KeyChainManager", CommonIVInputLogic.ProcessOpenKeyChainManager, itemView, EDisplayInputActionPriority.UI_Stack)
      table.insert(CommonIVInputLogic.LongPressDisplayInputHandles, {
        inputHandle = handle,
        actionName = "KeyChainManager"
      })
    end
  end
  if IsHD() and Module.CommonWidget:IsEnableGamepadItemShortcutKey() and WidgetUtil.IsStopSimulatedMouseDrag() and WidgetUtil.IsGamepad() and not Module.CommonWidget:IsInMultiSelectedMode() and itemView and (ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel()) and CommonIVInputLogic.IsExtendItem() == false then
    handle = inputMonitor:AddDisplayActionBinding("CarryItem", EInputEvent.IE_Pressed, CommonIVInputLogic.ProcessOperate, nil, EDisplayInputActionPriority.UI_Stack)
    table.insert(CommonIVInputLogic.DisplayInputHandles, handle)
  end
end

-- Original source @CommonIVInputLogic.lua, lines 311-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:UnbindDisplayInputs]
CommonIVInputLogic.UnbindDisplayInputs = function()
  CommonIVInputLogic.bBindDisplayAction = false
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  for _, handle in ipairs(CommonIVInputLogic.DisplayInputHandles) do
    inputMonitor:RemoveDisplayActoinBingingForHandle(handle)
  end
  CommonIVInputLogic.DisplayInputHandles = {}
  if IsHD() then
    for _, LongPressHandle in ipairs(CommonIVInputLogic.LongPressDisplayInputHandles) do
      if LongPressHandle.inputHandle then
        inputMonitor:RemoveHoldDisplayActoinBingingForHandle(LongPressHandle.inputHandle)
        if LongPressHandle.actionName then
          CommonWidgetConfig.Events.evtGlobalItemUnBindLongPressedAction:Invoke(LongPressHandle.actionName, true)
        end
      end
    end
    CommonIVInputLogic.LongPressDisplayInputHandles = {}
  end
end

-- Original source @CommonIVInputLogic.lua, lines 340-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:_OnItemMove]
CommonIVInputLogic.OnItemMove = function(moveItemInfo)
  local bHideTips
  local hoverItem = CommonIVInputLogic.GetHoverItem()
  if not hoverItem then
    bHideTips = true
  elseif moveItemInfo.item == hoverItem and moveItemInfo.Reason ~= PropChangeType.Modify then
    bHideTips = true
  end
  if bHideTips then
    CommonIVInputLogic.OnIVMouseLeave(CommonIVInputLogic.GetHoverView())
  end
end

-- Original source @CommonIVInputLogic.lua, lines 355-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:SetInputSummary]
CommonIVInputLogic.SetInputSummary = function(bAdd, itemview)
  if (Module.CommonWidget:GetOpenedPopItemView() ~= nil or Module.ItemDetail:GetIsSplitPanelOpened()) and WidgetUtil.IsGamepad() then
    if not bAdd then
      Module.Inventory.Config.Events.evtBottomBarSetting:Invoke()
    end
    return
  end
  if Module.CommonWidget:GetItemOperMode() == EItemOperaMode.SellMode then
    Module.Inventory.Config.Events.evtBottomBarSetting:Invoke()
    return
  end
  local item = itemview and itemview.item
  local itemSlot = item and item.InSlot
  local itemFeature = item and item:GetFeature(EFeatureType.Equipment)
  local isExtItem = itemFeature and itemFeature:IsExtendItem()
  local CanBeEquip = CommonIVInputLogic.CanBeQuickEquipped()
  if bAdd and (not (not itemSlot or Module.Inventory.Config.SlotsNotResponseR[itemSlot.SlotType]) or not itemSlot) then
    local summaryList = {}
    local InvSlotViewType = Module.Inventory:GetInvSlotViewType()
    local bIsCHDIY = ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel()
    local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    if InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Default then
      if curInputType == EGPInputType.MouseAndKeyboard then
        if isExtItem then
          return
        end
        table.insert(summaryList, {
          actionName = "TransferItem",
          func = nil,
          caller = nil,
          bUIOnly = false,
          bHideIcon = false
        })
      elseif curInputType == EGPInputType.Gamepad then
        local bUseDefaultSettings = not Module.CommonWidget:IsInMultiSelectedMode() and not Module.Inventory:GetWHExtManageMode() and not Module.Inventory:GetWHExtManageMode()
        if bUseDefaultSettings then
          table.insert(summaryList, {
            actionName = "SelectAndCheckItem",
            func = nil,
            caller = nil,
            bUIOnly = true,
            bHideIcon = false
          })
          if not isExtItem then
            table.insert(summaryList, {
              actionName = "CarryItem",
              func = nil,
              caller = nil,
              bUIOnly = true,
              bHideIcon = false
            })
            if CanBeEquip then
              table.insert(summaryList, {
                actionName = "FastEquipItem_Gamepad",
                func = nil,
                caller = nil,
                bUIOnly = true,
                bHideIcon = false
              })
            end
          end
          if CommonIVInputLogic.IsKeyChainItem() and not ItemOperaTool.CheckRunSolChallengeMode() then
            table.insert(summaryList, {
              actionName = "KeyChainManager",
              func = nil,
              caller = nil,
              bUIOnly = true,
              bHideIcon = false
            })
          end
          if itemSlot then
            table.insert(summaryList, {
              actionName = "BeginSwapItem",
              func = nil,
              caller = nil,
              bUIOnly = true,
              bHideIcon = false
            })
          end
          if not bIsCHDIY then
            table.insert(summaryList, {
              actionName = "WarehouseSellItem_Gamepad",
              func = nil,
              caller = nil,
              bUIOnly = true,
              bHideIcon = false
            })
          end
        end
      end
    end
    if InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Auciton and curInputType == EGPInputType.Gamepad then
      table.insert(summaryList, {
        actionName = "Transfer_Gamepad",
        func = nil,
        caller = nil,
        bUIOnly = true,
        bHideIcon = false
      })
      table.insert(summaryList, {
        actionName = "BeginSwapItem",
        func = nil,
        caller = nil,
        bUIOnly = true,
        bHideIcon = false
      })
    end
    if InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Assembly_QuickOperation and curInputType == EGPInputType.Gamepad then
      table.insert(summaryList, {
        actionName = "BeginSwapItem",
        func = nil,
        caller = nil,
        bUIOnly = true,
        bHideIcon = false
      })
    end
    if InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Assembly_Preset and curInputType == EGPInputType.Gamepad then
      table.insert(summaryList, {
        actionName = "BeginSwapItem",
        func = nil,
        caller = nil,
        bUIOnly = true,
        bHideIcon = false
      })
    end
    if InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Assembly_QuickOperation or InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Assembly_Preset then
      Module.Inventory.Config.Events.evtBottomBarSetting:Invoke(summaryList, itemview)
    else
      Module.Inventory.Config.Events.evtBottomBarSetting:Invoke(summaryList)
    end
  else
    local InvSlotViewType = Module.Inventory:GetInvSlotViewType()
    if CommonIVInputLogic:IsSafeBox() and InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Default then
      local summaryList = {}
      local bChecked = Facade.ConfigManager:GetUserBoolean("SafeBoxbFixed", true)
      local actionName_SafeBoxPin = bChecked and "WarehousUnPinSafebox_Gamepad" or "WarehousPinSafebox_Gamepad"
      table.insert(summaryList, {
        actionName = actionName_SafeBoxPin,
        func = nil,
        caller = nil,
        bUIOnly = true,
        bHideIcon = false
      })
      if not ItemOperaTool.CheckRunSolChallengeMode() then
        table.insert(summaryList, {
          actionName = "WarehouseCommonChange_Gamepad",
          func = nil,
          caller = nil,
          bUIOnly = true,
          bHideIcon = false
        })
      end
      Module.Inventory.Config.Events.evtBottomBarSetting:Invoke(summaryList)
      return
    end
    if itemSlot and (itemSlot.SlotType == ESlotType.MeleeWeapon or itemSlot.SlotType == ESlotType.KeyChain) then
      local summaryList = {}
      if not ItemOperaTool.CheckRunSolChallengeMode() then
        table.insert(summaryList, {
          actionName = "WarehouseCommonChange_Gamepad",
          func = nil,
          caller = nil,
          bUIOnly = true,
          bHideIcon = false
        })
      end
      if CommonIVInputLogic.IsKeyChainItem() and not ItemOperaTool.CheckRunSolChallengeMode() then
        table.insert(summaryList, {
          actionName = "KeyChainManager",
          func = nil,
          caller = nil,
          bUIOnly = true,
          bHideIcon = false
        })
      end
      Module.Inventory.Config.Events.evtBottomBarSetting:Invoke(summaryList)
      return
    end
    Module.Inventory.Config.Events.evtBottomBarSetting:Invoke()
  end
end

-- Original source @CommonIVInputLogic.lua, lines 486-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:GetHoverView]
CommonIVInputLogic.GetHoverView = function()
  return CommonIVInputLogic.CurrentHoverView[1]
end

-- Original source @CommonIVInputLogic.lua, lines 490-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:GetLastHoverView]
CommonIVInputLogic.GetLastHoverView = function()
  return CommonIVInputLogic.LastHoverView[1]
end

-- Original source @CommonIVInputLogic.lua, lines 494-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:SetHoverView]
CommonIVInputLogic.SetHoverView = function(view)
  local lastHoverView = CommonIVInputLogic.GetHoverView()
  if lastHoverView then
    CommonIVInputLogic.SetLastHoverView(lastHoverView)
  end
  CommonIVInputLogic.CurrentHoverView[1] = view
end

-- Original source @CommonIVInputLogic.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:SetLastHoverView]
CommonIVInputLogic.SetLastHoverView = function(view)
  CommonIVInputLogic.LastHoverView[1] = view
end

-- Original source @CommonIVInputLogic.lua, lines 506-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:GetHoverItem]
CommonIVInputLogic.GetHoverItem = function()
  local hoverView = CommonIVInputLogic.GetHoverView()
  if hoverView then
    return hoverView.item
  end
  return nil
end

-- Original source @CommonIVInputLogic.lua, lines 515-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:SetAndStartHoverTimer]
CommonIVInputLogic.SetAndStartHoverTimer = function(Time, Callback)
  CommonIVInputLogic.ReleaseHoverTimer()
  if Time <= 0 then
    Callback()
    return
  end
  CommonIVInputLogic.HoverTimer = Timer:NewIns(Time)

  local function NewCallback()
    Callback()
    CommonIVInputLogic.ReleaseHoverTimer()
  end

  CommonIVInputLogic.HoverTimer:AddListener(NewCallback, CommonIVInputLogic)
  CommonIVInputLogic.HoverTimer:Start()
end

-- Original source @CommonIVInputLogic.lua, lines 530-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ReleaseHoverTimer]
CommonIVInputLogic.ReleaseHoverTimer = function()
  if CommonIVInputLogic.HoverTimer then
    CommonIVInputLogic.HoverTimer:Release()
    CommonIVInputLogic.HoverTimer = nil
  end
end

-- Original source @CommonIVInputLogic.lua, lines 538-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OpenHoverTips]
CommonIVInputLogic.OpenHoverTips = function(itemView)
  local data
  if itemView and itemView.item then
    local item = itemView.item
    local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
    local bIsInSolTrophyView = Facade.UIManager:GetCurrentStackUIId() == UIName2ID.EvacuatePrivateTrophyInfoViewHD
    if item then
      if item:CheckItemBeingUsed() then
        return
      end
      if CommonIVInputLogic.CurrEnterTextIcon then
        local IconImagePath = CommonIVInputLogic.CurrEnterTextIcon:GetIconImagePath()
        if IconImagePath == CommonWidgetConfig.ITEM_VIEW_LOCK_ICON_PATH then
          data = {
            {
              tips = LootingConfig.Loc.BindItemHoverTip
            }
          }
        end
      end
      if not data then
        local inSlot = item.InSlot
        local price = item:GetTotalSellPrice()
        if price == 0 and IsInEditor() and item.GetSingleSellPrice then
          price = item:GetSingleSellPrice()
        end
        local defaultFeature = item:GetFeature(EFeatureType.Default)
        local bRedEnvelope = defaultFeature and defaultFeature:IsRedEnvelope()
        local overLoadPrice
        if bRedEnvelope then
          overLoadPrice = item:GetRedEnvelopeLeftPrice()
        end
        local bIsWishHongBao = defaultFeature and defaultFeature:IsHongBao() and ItemConfigTool.GetCannotRecycle(item.id)
        local txt = ShopHelperTool.GetDynamicGuidePriceRichTextByItemV3(item, item.num, false, false, nil, false, nil, overLoadPrice)
        if inSlot then
          if inSlot.SlotType == ESlotType.KeyChain then
            if bRunWarehouseLogic then
              if bIsInSolTrophyView then
                return
              end
              data = {}
              if not ItemOperaTool.CheckRunSolChallengeMode() then
                table.insert(data, {
                  tips = Module.Inventory.Config.Loc.KeyChainHoverTips,
                  styleID = "C001"
                })
              end
              table.insert(data, {
                tips = Module.Inventory.Config.Loc.KeyChainHoverTipsDesc
              })
            else
              data = {
                {
                  tips = LootingConfig.Loc.KeyChainHoverTip
                }
              }
            end
          elseif inSlot.SlotType == ESlotType.SafeBox then
            if bRunWarehouseLogic then
              data = {}
              if not ItemOperaTool.CheckRunSolChallengeMode() then
                table.insert(data, {
                  tips = Module.Inventory.Config.Loc.SafeBoxHoverTips,
                  styleID = "C001"
                })
              end
              table.insert(data, {
                tips = Module.Inventory.Config.Loc.SafeBoxHoverTipsDesc
              })
            else
              data = {
                {
                  tips = LootingConfig.Loc.SafeBoxHoverTip
                }
              }
            end
          elseif inSlot.SlotType == ESlotType.MeleeWeapon then
            data = {
              {
                tips = item.name
              }
            }
          elseif bIsWishHongBao then
            data = {
              {
                tips = item.name
              }
            }
          elseif 0 < price then
            data = {
              {
                tips = item.name
              },
              {tips = txt}
            }
          end
        elseif 0 < price then
          data = {
            {
              tips = item.name
            },
            {tips = txt}
          }
        end
      end
    end
  end
  if data then
    CommonIVInputLogic.ShowCommonHoverTipsHD(data, itemView)
  else
    CommonIVInputLogic.CloseCommonHoverTipsHD()
  end
end

-- Original source @CommonIVInputLogic.lua, lines 620-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OnShowHoverTips]
CommonIVInputLogic.OnShowHoverTips = function(itemView)
  local item = itemView.item
  if not item or not item:CheckShouldTriggerHoverLogic() then
    return
  end
  if Module.CommonWidget:IsInMultiSelectedMode() then
    return
  end
  CommonIVInputLogic.SetAndStartHoverTimer(CommonWidgetConfig.MOUSE_ENTER_SHOW_TIPS_INTERVAL, function()
    CommonIVInputLogic.OpenHoverTips(itemView)
  end)
end

-- Original source @CommonIVInputLogic.lua, lines 635-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OnHideHoverTips]
CommonIVInputLogic.OnHideHoverTips = function(itemView)
  CommonIVInputLogic.ReleaseHoverTimer()
  CommonIVInputLogic.CloseCommonHoverTipsHD()
end

-- Original source @CommonIVInputLogic.lua, lines 640-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OnIVMouseEnter]
CommonIVInputLogic.OnIVMouseEnter = function(itemView)
  CommonIVInputLogic.SetHoverView(itemView)
  if Module.CommonWidget:IsInMultiSelectedMode() then
    return
  end
  CommonIVInputLogic.BindDisplayInputs(itemView)
  CommonIVInputLogic.SetInputSummary(true, itemView)
end

-- Original source @CommonIVInputLogic.lua, lines 652-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OnIVMouseLeave]
CommonIVInputLogic.OnIVMouseLeave = function(itemView)
  CommonIVInputLogic.UnbindDisplayInputs()
  CommonIVInputLogic.SetHoverView(nil)
  CommonIVInputLogic.SetInputSummary(false)
  if itemView then
    itemView:ClearGamepadKeyTip()
  end
end

-- Original source @CommonIVInputLogic.lua, lines 662-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OnIVTextIconMouseEnter]
CommonIVInputLogic.OnIVTextIconMouseEnter = function(itemTextIcon)
  CommonIVInputLogic.CurrEnterTextIcon = itemTextIcon
  if not itemTextIcon then
    return
  end
  local itemView = itemTextIcon:GetAssignedItemView()
  if CommonIVInputLogic.HoverTipHandle then
    CommonIVInputLogic.OpenHoverTips(itemView)
  end
end

-- Original source @CommonIVInputLogic.lua, lines 676-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OnIVTextIconMouseLeave]
CommonIVInputLogic.OnIVTextIconMouseLeave = function(itemTextIcon)
  CommonIVInputLogic.CurrEnterTextIcon = nil
  if CommonIVInputLogic.HoverTipHandle then
    CommonIVInputLogic.OpenHoverTips(itemTextIcon:GetAssignedItemView())
  end
end

-- Original source @CommonIVInputLogic.lua, lines 684-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OnItemMove]
CommonIVInputLogic.OnItemMove__L684_694 = function(moveItemInfo)
  local hoverItem = CommonIVInputLogic.GetHoverItem()
  if not hoverItem then
    return false
  end
  local item = moveItemInfo.item
  if hoverItem == item then
    CommonIVInputLogic.OnIVMouseLeave(CommonIVInputLogic.GetHoverView())
  end
end

-- Original source @CommonIVInputLogic.lua, lines 696-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OnIVImmediateClicked]
CommonIVInputLogic.OnIVImmediateClicked = function(itemView)
  if not fCheckEnableInput() then
    return true
  end
  local item = itemView.item
  if not item then
    return true
  end
  if Module.CommonWidget:IsInMultiSelectedMode() then
    return true
  end
  if Facade.GameFlowManager:IsInOBMode() then
    return true
  end
  Module.ItemDetail:CloseAllPopUI()
  if item and item.InSlot then
    local slotType = item.InSlot.SlotType
    local SlotsNotAllowOperate = ItemOperaTool.CheckRunWarehouseLogic() and Module.Inventory.Config.SlotsNotAllowOperate or Module.Looting.Config.SlotsNotAllowOperate
    if SlotsNotAllowOperate[slotType] then
      logwarning("CommonIVInputLogic:OnImmediateClicked blocked", item.id, slotType)
      return true
    end
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if inputMonitor:IsKeyPressedByName("LeftAlt") then
    return CommonIVInputLogic.DoEquipItemByView(itemView)
  elseif inputMonitor:IsKeyPressedByName("LeftControl") then
    return CommonIVInputLogic.DoCarryOrPlaceItemByView(itemView)
  elseif inputMonitor:IsKeyPressedByName("LeftShift") then
    loginfo("CommonIVInputLogic.OnIVImmediateClicked", "LeftShift", item.id, item.num)
    if ItemOperaTool.CheckRunWarehouseLogic() then
      Module.Inventory:DoSelectItemInWH(itemView, true)
    else
      Module.Looting:DoSelectItem(itemView, true, false)
    end
    return false
  end
  return true
end

-- Original source @CommonIVInputLogic.lua, lines 751-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:DoEquipItemByView]
CommonIVInputLogic.DoEquipItemByView = function(itemView)
  local item = itemView.item
  if not item then
    return true
  end
  loginfo("CommonIVInputLogic.OnIVImmediateClicked", "LeftAlt", item.id)
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_AltClickL)
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemViewAltClickL)
  if bRunWarehouseLogic then
    ItemOperaTool.DoEquipItem(item)
  elseif item and item.InSlot and (item.InSlot:GetSlotGroup() ~= ESlotGroup.Player or item.InSlot.SlotType ~= ESlotType.MainWeaponLeft) then
    Module.Looting:DoEquipItem(item, true)
  end
  return false
end

-- Original source @CommonIVInputLogic.lua, lines 772-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:DoCarryOrPlaceItemByView]
CommonIVInputLogic.DoCarryOrPlaceItemByView = function(itemView)
  local item = itemView.item
  if not item then
    return true
  end
  loginfo("CommonIVInputLogic.OnIVImmediateClicked", "LeftControl", item.id)
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_CtrlClickL)
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemViewCtrlClickL)
  if bRunWarehouseLogic then
    if item:IsInDepository() then
      ItemOperaTool.DoCarryItem(item)
      return true
    else
      CommonWidgetConfig.Events.evtItemDoubleClicked:Invoke(itemView)
      return true
    end
  elseif item and item.InSlot then
    local itemSlot = item.InSlot
    if itemSlot:GetSlotGroup() == Server.LootingServer:GetSelfSlotGroup() then
      if Server.LootingServer:GetCurrentInteractingBox() then
        local targetInteractingSlot = Module.Looting:GetCurrentInteractingSlot(item)
        if targetInteractingSlot then
          ItemOperaTool.DoPlaceItem(item, targetInteractingSlot, true)
          return true
        end
      elseif Server.LootingServer:GetCurrentInteractorType() == EGamePickupType.NearbyPickups then
        local discardSlot = Server.InventoryServer:GetSlot(ESlotType.NearbyPickups, ESlotGroup.Nearby)
        if ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, discardSlot) then
          ItemOperaTool.DoPlaceContainerItems(item, discardSlot, true)
          return true
        else
          ItemOperaTool.DoPlaceItem(item, discardSlot, true)
          return true
        end
      else
        Module.Looting:DoQuickLootItem(item, ESlotGroup.Player, true, false, true)
        return true
      end
    else
      Module.Looting:DoQuickLootItem(item, ESlotGroup.Player, true, false, true)
      return true
    end
  end
  return false
end

-- Original source @CommonIVInputLogic.lua, lines 824-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ProcessOperate]
CommonIVInputLogic.ProcessOperate__L824_885 = function()
  if not fCheckEnableInput() then
    return false
  end
  local hoverView = CommonIVInputLogic.GetHoverView()
  if not hoverView then
    return false
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    local openBagTime = Module.Looting:GetOpenBagTime()
    local nowTime = UGameplayBlueprintHelper.GetServerTimeSeconds(GetGameInstance())
    local openBagFCoolDown = Module.Looting.Config.F_COOL_DOWN
    if 0 < openBagFCoolDown and openBagFCoolDown > nowTime - openBagTime then
      logwarning("CommonIVInputLogic.ProcessOperate F not cool down", openBagTime, nowTime, openBagFCoolDown)
      return false
    end
  end
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ShortKey)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    local item = hoverView and hoverView.item
    local slot = item and item.InSlot
    if slot and slot.SlotType and Module.Looting.Config.SlotsNotAllowOperate[slot.SlotType] then
      loginfo("CommonIVInputLogic.ProcessOperate F blocked because item is in slot not allowed to operate", item.name, item.gid)
      return
    end
  end
  if ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    local item = hoverView and hoverView.item
    local slot = item and item.InSlot
    if slot and slot.SlotType then
      local slotType = slot.SlotType
      if not Module.Inventory.Config.SlotsAllowOperateInCollectionRoom[slotType] then
        return
      end
    end
  end
  if not ItemOperaTool.CheckIsDIYCabinetPanel() and not ItemOperaTool.CheckIsWeaponRackPanel() and IsHD() and WidgetUtil.IsGamepad() then
    local item = hoverView and hoverView.item
    if item:IsEquipped() then
      InventoryNavManager.nextTargetItem = item
    else
      InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(item)
      InventoryNavManager.bEnableScrollToItem = false
    end
    InventoryNavManager.bIsQuickCarry = true
  end
  CommonWidgetConfig.Events.evtItemDoubleClicked:Invoke(hoverView)
  return true
end

-- Original source @CommonIVInputLogic.lua, lines 888-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ProcessDiscard]
CommonIVInputLogic.ProcessDiscard = function()
  loginfo("CommonIVInputLogic.ProcessDiscard")
  LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_AltD)
  if not fCheckEnableInput() then
    return false
  end
  local item = CommonIVInputLogic.GetHoverItem()
  if not item then
    return false
  end
  local inSlot = item and item.InSlot
  if not inSlot then
    return false
  end
  loginfo("CommonIVInputLogic.ProcessDiscard", item.id)
  local bOpera = Module.Inventory.Config.SlotsNotAllowOperate[inSlot.SlotType]
  InventoryNavManager.bIsQuickCarry = true
  if not item then
    logerror("CommonIVInputLogic.Process Discard Hovered Item is Empty")
  end
  InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(item)
  if InventoryNavManager.nextTargetItem then
    loginfo("CommonIVInputLogic.Process Discard GetNavNextTarget Got Result", InventoryNavManager.nextTargetItem.shortName, InventoryNavManager.nextTargetItem.gid)
  else
    logwarning("CommonIVInputLogic.Process Discard GetNavNextTarget Got Empty")
  end
  if ItemOperaTool.CheckRunWarehouseLogic() and Server.ArmedForceServer:CheckIsRentalStatus() and inSlot and Server.ArmedForceServer:IsRentalReferenceSlot(inSlot.SlotType) then
    bOpera = true
  end
  if bOpera then
    return false
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if not ItemOperaTool.bInSettlement and not ItemOperaTool.CheckIsDIYCabinetPanel() and not ItemOperaTool.CheckIsWeaponRackPanel() and Server.ShopServer:CheckIsCanRecycle(item) then
      ItemOperaTool.DoSellItems({item})
    end
  else
    Module.Looting:DoDiscardItem(item)
  end
  if ItemOperaTool.CheckRunCollectionRoomLootingLogic() and inSlot and inSlot.SlotType then
    local slotType = inSlot.SlotType
    if not Module.Inventory.Config.SlotsAllowOperateInCollectionRoom[slotType] then
      return
    end
  end
  return true
end

-- Original source @CommonIVInputLogic.lua, lines 948-961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ProcessSimClick]
CommonIVInputLogic.ProcessSimClick = function()
  loginfo("CommonIVInputLogic.ProcessProcessSimClick")
  local itemView = CommonIVInputLogic.GetHoverView()
  if not itemView then
    return false
  end
  if itemView.bHandleClick then
    WidgetUtil.TrySimulateMouseClick()
  else
    return false
  end
  return true
end

-- Original source @CommonIVInputLogic.lua, lines 963-966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:SimProcessMark]
CommonIVInputLogic.SimProcessMark = function()
  CommonIVInputLogic.ProcessMark(true)
end

-- Original source @CommonIVInputLogic.lua, lines 969-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ProcessMark]
CommonIVInputLogic.ProcessMark = function(bDown)
  if not fCheckEnableInput() then
    return false
  end
  if not bDown then
    return
  end
  local item = CommonIVInputLogic.GetHoverItem()
  if not item then
    local lastHoverItemView = CommonIVInputLogic.GetLastHoverView()
    if lastHoverItemView and lastHoverItemView:IsVisible() then
      local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
      if UIUtil.CheckAbsolutePointInsideWidget(lastHoverItemView, mousePos) then
        item = lastHoverItemView.item
      end
    end
  end
  if not item then
    return false
  end
  if Module.Looting:CheckItemMarkable(item) then
    Module.Looting:ToggleItemMarkedByLooting(item)
  end
  return true
end

-- Original source @CommonIVInputLogic.lua, lines 996-1021.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ShowCommonHoverTipsHD]
CommonIVInputLogic.ShowCommonHoverTipsHD = function(data, caller)
  local contents = {}
  for _, dataInfo in ipairs(data) do
    dataInfo.styleID = setdefault(dataInfo.styleID, "C002")
    table.insert(contents, {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = dataInfo.tips,
        styleRowId = dataInfo.styleID
      }
    })
  end
  if 0 < #contents then
    local tipsAnchor
    if caller.GetTipsAnchor then
      tipsAnchor = caller:GetTipsAnchor()
    end
    if isvalid(tipsAnchor) and tipsAnchor.SetCppValue then
      if WidgetUtil.IsGamepad() then
        tipsAnchor:SetCppValue("AttachModeHD", ETipsAttachMode.Static)
      else
        tipsAnchor:SetCppValue("AttachModeHD", ETipsAttachMode.Mouse)
      end
    end
    CommonIVInputLogic.CloseCommonHoverTipsHD()
    local handle = Module.CommonTips:ShowAssembledTips(contents, tipsAnchor)
    CommonIVInputLogic.HoverTipHandle = handle
    CommonIVInputLogic.HoverTipAnchor.Anchor = tipsAnchor
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1023-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:CloseCommonHoverTipsHD]
CommonIVInputLogic.CloseCommonHoverTipsHD = function()
  if CommonIVInputLogic.HoverTipHandle then
    if CommonIVInputLogic.HoverTipAnchor.Anchor then
      Module.CommonTips:RemoveAssembledTips(CommonIVInputLogic.HoverTipHandle, CommonIVInputLogic.HoverTipAnchor.Anchor)
    else
      Facade.UIManager:CloseUIByHandle(CommonIVInputLogic.HoverTipHandle)
    end
    CommonIVInputLogic.HoverTipHandle = nil
    CommonIVInputLogic.HoverTipAnchor.Anchor = nil
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1035-1040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:SetBottomBarInput]
CommonIVInputLogic.SetBottomBarInput = function()
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "TransferAll",
    func = nil,
    caller = nil,
    bUIOnly = false,
    bHideIcon = false
  })
  table.insert(summaryList, {
    actionName = "TransferItem",
    func = nil,
    caller = nil,
    bUIOnly = false,
    bHideIcon = false
  })
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, false)
end

-- Original source @CommonIVInputLogic.lua, lines 1043-1054.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:BindHoverViewDisplayInput]
CommonIVInputLogic.BindHoverViewDisplayInput = function()
  local curHoverView = CommonIVInputLogic.GetHoverView()
  if curHoverView then
    if CommonIVInputLogic.bBindDisplayAction == false then
      CommonIVInputLogic.BindDisplayInputs(itemView)
    end
    CommonIVInputLogic.SetInputSummary(true, curHoverView)
  else
    CommonIVInputLogic.SetInputSummary(false)
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1056-1063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:UnBindHoverViewDisplayInput]
CommonIVInputLogic.UnBindHoverViewDisplayInput = function()
  local curHoverView = CommonIVInputLogic.GetHoverView()
  if curHoverView and CommonIVInputLogic.bBindDisplayAction == true then
    CommonIVInputLogic.UnbindDisplayInputs()
  end
  CommonIVInputLogic.SetInputSummary(false)
end

-- Original source @CommonIVInputLogic.lua, lines 1065-1072.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:IsItemEnableUse]
CommonIVInputLogic.IsItemEnableUse = function()
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil then
    return false
  end
  return Module.CommonWidget:IsItemEnableUse(curHoverItem)
end

-- Original source @CommonIVInputLogic.lua, lines 1074-1080.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:IsItemAmmo]
CommonIVInputLogic.IsItemAmmo = function()
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil then
    return false
  end
  return curHoverItem:IsBullet()
end

-- Original source @CommonIVInputLogic.lua, lines 1083-1094.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:IsExtendItem]
CommonIVInputLogic.IsExtendItem = function()
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil then
    return false
  end
  local equipmentFeature = curHoverItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature ~= nil and equipmentFeature:IsExtendItem() then
    return true
  end
  return false
end

-- Original source @CommonIVInputLogic.lua, lines 1096-1107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:IsEquipment]
CommonIVInputLogic.IsEquipment = function()
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil then
    return false
  end
  local equipmentFeature = curHoverItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature ~= nil and (equipmentFeature:IsHelmet() or equipmentFeature:IsChestHanging() or equipmentFeature:IsBag() or equipmentFeature:IsBreastPlate()) then
    return true
  end
  return false
end

-- Original source @CommonIVInputLogic.lua, lines 1109-1119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:IsWeapon]
CommonIVInputLogic.IsWeapon = function()
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil then
    return false
  end
  local equipmentFeature = curHoverItem:GetFeature(EFeatureType.Weapon)
  if equipmentFeature ~= nil then
    return true
  end
  return false
end

-- Original source @CommonIVInputLogic.lua, lines 1122-1147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:CanBeQuickEquipped]
CommonIVInputLogic.CanBeQuickEquipped = function()
  if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    return false
  end
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil or curHoverItem.InSlot == nil then
    return false
  end
  if not CommonIVInputLogic.IsUnequippedEquipment() then
    return false
  end
  local equipmentFeature = curHoverItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature ~= nil then
    if (equipmentFeature:IsChestHanging() or equipmentFeature:IsBag()) and (curHoverItem.InSlot.SlotType == ESlotType.BagContainer or curHoverItem.InSlot.SlotType == ESlotType.ChestHangingContainer) and ItemOperaTool.CheckRunWarehouseLogic() then
      return false
    else
      return not curHoverItem:IsEquippedByPlayer()
    end
  end
  local equipmentFeatureWeapon = curHoverItem:GetFeature(EFeatureType.Weapon)
  if equipmentFeatureWeapon ~= nil then
    return not curHoverItem:IsEquippedByPlayer()
  end
  return false
end

-- Original source @CommonIVInputLogic.lua, lines 1149-1161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:IsUnequippedEquipment]
CommonIVInputLogic.IsUnequippedEquipment = function()
  if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    return false
  end
  if not CommonIVInputLogic.IsEquipment() and not CommonIVInputLogic.IsWeapon() then
    return false
  end
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil then
    return false
  end
  return not curHoverItem:IsEquippedByPlayer()
end

-- Original source @CommonIVInputLogic.lua, lines 1163-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:IsSafeBox]
CommonIVInputLogic.IsSafeBox = function()
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil then
    return false
  end
  local equipmentFeature = curHoverItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature ~= nil and equipmentFeature:IsSafeBox() then
    return true
  end
  return false
end

-- Original source @CommonIVInputLogic.lua, lines 1176-1192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:IsKeyChainItem]
CommonIVInputLogic.IsKeyChainItem = function()
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem == nil then
    return false
  end
  local itemSlot = curHoverItem.InSlot
  if itemSlot and (itemSlot.SlotType == ESlotType.KeyChain or itemSlot.SlotType == ESlotType.KeyChainContainer) then
    local keyChainItem = Server.InventoryServer:GetSlot(ESlotType.KeyChain):GetEquipItem()
    if keyChainItem then
      local keyChainFeature = keyChainItem:GetFeature(EFeatureType.Equipment)
      if keyChainFeature and keyChainFeature:PermissionCanUse() then
        return true
      end
    end
  end
  return false
end

-- Original source @CommonIVInputLogic.lua, lines 1194-1218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ProcessUseItem]
CommonIVInputLogic.ProcessUseItem = function()
  if not IsHD() then
    return
  end
  if CommonIVInputLogic.IsItemEnableUse() == false then
    return
  end
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem then
    local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
    local bClientUseResult = true
    if bFrontEnd then
      bClientUseResult = Server.InventoryServer:DoUseItem(curHoverItem)
      if not bClientUseResult then
        Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errItemUsedFailed)
      end
    else
      bClientUseResult = Module.Looting:DoReqUseItem(curHoverItem)
    end
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1220-1241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ProcessSplitAmmo]
CommonIVInputLogic.ProcessSplitAmmo = function()
  loginfo("CommonIVInputLogic.ProcessSplitAmmo")
  if not IsHD() then
    return
  end
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  local curHoverView = CommonIVInputLogic.GetHoverView()
  if curHoverItem and curHoverView then
    local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
    local bSplittedSuccess = false
    if bRunWarehouseLogic == true then
      bSplittedSuccess = Module.Inventory:OpenItemSplitPanel(curHoverItem, curHoverView)
    else
      bSplittedSuccess = Module.Looting:OpenItemSplitPanel(curHoverItem, curHoverView)
    end
    if bSplittedSuccess then
      Module.CommonWidget:BeginToFocusItemView(curHoverItem)
    end
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1244-1263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:FastDoEquipItem]
CommonIVInputLogic.FastDoEquipItem = function()
  if not IsHD() then
    return
  end
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem then
    local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
    local bEquippedSuccess = false
    local targetSlot = Server.InventoryServer:GetEquipmentAvailableSlot(curHoverItem, ESlotGroup.Player)
    if bRunWarehouseLogic == true then
      bEquippedSuccess = ItemOperaTool.DoEquipItem(curHoverItem)
    else
      bEquippedSuccess = Module.Looting:DoEquipItem(curHoverItem, true)
    end
    if bEquippedSuccess then
      InventoryNavManager.FocusEquipSlot(targetSlot, 0.2)
    end
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1265-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:FastDoCarryItem]
CommonIVInputLogic.FastDoCarryItem = function()
  if not IsHD() then
    return
  end
  local curHoverItem = CommonIVInputLogic.GetHoverItem()
  if curHoverItem then
    local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
    local bEquippedSuccess = false
    if bRunWarehouseLogic == true then
      bEquippedSuccess = ItemOperaTool.DoCarryItem(curHoverItem)
    else
      bEquippedSuccess = Module.Looting:DoCarryItem(curHoverItem, true)
    end
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1288-1316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:OpenTransferItemBtnListPanel]
CommonIVInputLogic.OpenTransferItemBtnListPanel = function()
  if not IsHD() then
    return
  end
  if not WidgetUtil.IsGamepad() then
    return
  end
  local curHoverView = CommonIVInputLogic.GetHoverView()
  if curHoverView then
    local widgetGeo = curHoverView:GetCachedGeometry()
    local curPos = widgetGeo:GetAbsolutePosition()
    local widgetSize = widgetGeo:GetAbsoluteSize()
    curPos.X = curPos.X + widgetSize.X * 0.5
    curPos.Y = curPos.Y + widgetSize.Y * 0.5
    Module.CommonWidget:SetOpenedPopItemView(curHoverView, curHoverView.item)
    if ItemOperaTool.CheckRunWarehouseLogic() then
      local InventoryLogic = require("DFM.Business.Module.InventoryModule.InventoryLogic")
      InventoryLogic.OpenTransferItemBtnListPanelInWH(curHoverView, curPos)
    else
      local LootingLogic = require("DFM.Business.Module.LootingModule.LootingLogic")
      LootingLogic.OpenTransferItemBtnListPanel(curHoverView, curPos)
    end
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1318-1320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:FlipFlopSafeBoxPin]
CommonIVInputLogic.FlipFlopSafeBoxPin = function()
  Module.Inventory.Config.Events.evtFlipFlopSafeBoxPinState:Invoke()
end

-- Original source @CommonIVInputLogic.lua, lines 1322-1336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:_OnProcessItemMoveResult]
CommonIVInputLogic.OnProcessItemMoveResult = function(bSuccess, item)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if bSuccess and item and InventoryNavManager.bIsQuickCarry then
    if InventoryNavManager.nextTargetItem ~= nil then
      InventoryNavManager.FocusByItemWithTimer(InventoryNavManager.nextTargetItem, 0.032, 0.1)
    else
      InventoryNavManager.FocusToDefaultFocusPoint(true)
    end
    InventoryNavManager.nextTargetItem = nil
    InventoryNavManager.bIsQuickCarry = false
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1338-1352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:_OnSellRes]
CommonIVInputLogic.OnSellRes = function(res)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if res.result == 0 and InventoryNavManager.bIsQuickCarry then
    if InventoryNavManager.nextTargetItem ~= nil then
      InventoryNavManager.FocusByItemWithTimer(InventoryNavManager.nextTargetItem, 0.032, 0.1)
    else
      InventoryNavManager.FocusToDefaultFocusPoint()
    end
    InventoryNavManager.nextTargetItem = nil
    InventoryNavManager.bIsQuickCarry = false
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1354-1368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:_OnSellGoodSucceed]
CommonIVInputLogic.OnSellGoodSucceed = function(orders)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if InventoryNavManager.bIsQuickCarry then
    if InventoryNavManager.nextTargetItem ~= nil then
      InventoryNavManager.FocusByItemWithTimer(InventoryNavManager.nextTargetItem, 0.032, 0.1)
    else
      InventoryNavManager.FocusToDefaultFocusPoint()
    end
    InventoryNavManager.nextTargetItem = nil
    InventoryNavManager.bIsQuickCarry = false
  end
end

-- Original source @CommonIVInputLogic.lua, lines 1370-1372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonIVInputLogic][string:ProcessOpenKeyChainManager]
CommonIVInputLogic.ProcessOpenKeyChainManager = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseKeyChainManager, nil, nil)
end

return CommonIVInputLogic
