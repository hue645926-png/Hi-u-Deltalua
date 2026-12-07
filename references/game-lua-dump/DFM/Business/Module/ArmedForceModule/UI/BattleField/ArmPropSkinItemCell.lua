-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.BattleField.ArmPropSkinItemCell
-- Debug source: @ArmPropSkinItemCell.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/BattleField/ArmPropSkinItemCell.lua
-- Native chunk: module_bytecode/000206_ArmPropSkinItemCell.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
local MergeDataStruct = require("DFM.Business.Module.ArmedForceModule.Data.MergeDataStruct")
local IVCommonItemTemplate = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local CurrencyHelperTool = require("DFM.StandaloneLua.BusinessTool.CurrencyHelperTool")
local EIVItemViewMode = Module.CommonWidget.Config.EIVItemViewMode
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ArmPropSkinItemCell = ui("ArmPropSkinItemCell")
local EComp = CommonWidgetConfig.EIVWarehouseTempComponent
local EIVSlotPos = CommonWidgetConfig.EIVSlotPos
local EIVCompOrder = CommonWidgetConfig.EIVCompOrder
local ArmedForceConfig = Module.ArmedForce.Config

local function log(...)
  loginfo("[ArmPropSkinItemCell]", ...)
end

function ArmPropSkinItemCell:Ctor()
  self._position = nil
  self._fOnItemViewdClicked = nil
  self._wtItemView = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtItemView:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self._wtItemView:FindOrAdd(EComp.ItemSelected, UIName2ID.IVItemSelectedComponent, EIVSlotPos.BgLayer)
  if not IsHD() then
    self._wtItemView:SetCppValue("bPreciseClick", true)
  end
  self.mouseHandle = nil
end

function ArmPropSkinItemCell:OnActivate()
  self:RegisterEventListeners()
end

function ArmPropSkinItemCell:OnDeactivate()
  self:RemoveAllLuaEvent()
end

function ArmPropSkinItemCell:OnOpen()
  self:RegisterEventListeners()
end

function ArmPropSkinItemCell:OnClose()
  if UDFMGameHudDelegates.Get(GetGameInstance()) and UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent and self.mouseHandle ~= nil then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self.mouseHandle)
    self.mouseHandle = nil
  end
  self:RemoveAllLuaEvent()
end

function ArmPropSkinItemCell:OnShowBegin()
  self:AddLuaEvent(Module.ArmedForce.Config.evtArmPropItemClicked, self.OnSelectionCellClicked, self)
end

function ArmPropSkinItemCell:OnHideBegin()
  self:RemoveLuaEvent(Module.ArmedForce.Config.evtArmPropItemClicked)
end

function ArmPropSkinItemCell:OnInitExtraData()
end

function ArmPropSkinItemCell:RegisterEventListeners()
end

function ArmPropSkinItemCell:UnRegisterEventListeners()
end

function ArmPropSkinItemCell:InitSelectionSkinID(skinID, position, fOnItemViewdClicked)
  self:_ResetSpecialComp()
  self._curSkinID = skinID
  self._position = position
  self._fOnItemViewdClicked = fOnItemViewdClicked
  self:RefreshSkinData(skinID)
end

function ArmPropSkinItemCell:SetSelected(bSelected)
  self._wtItemView:EnableComponent(EComp.ItemSelected, bSelected)
end

function ArmPropSkinItemCell:RefreshSkinData(skinID)
  if skinID then
    local armedPropItem = Module.ArmedForce.Field:GetArmPropSkinItemBySkinID(skinID)
    if armedPropItem then
      self:SetItemViewOperationLogic()
      self:InitItemView(armedPropItem)
      self:RefreshUsingState(skinID)
      self:_FreshCellMaskShow(armedPropItem)
      self:OnSelectionCellClicked(nil, false)
    end
  end
end

function ArmPropSkinItemCell:RefreshUsingState(skinID)
  local curProcessArmPropId = Module.ArmedForce.Field:GetCurSelectArmPropId()
  if curProcessArmPropId then
    local equipItem = Server.InventoryServer:GetMPItemByID(curProcessArmPropId)
    if equipItem then
      local armPropSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(equipItem:GetRawPropInfo())
      if armPropSkinId == skinID then
        local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
        self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
      else
        self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
      end
    else
      self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
    end
  end
end

function ArmPropSkinItemCell:SetItemViewOperationLogic()
  local function fOnClickCallback()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
    
    if self._fOnItemViewdClicked and self._position then
      self._fOnItemViewdClicked(self._position)
    end
  end
  
  local defaultLongPressTriggerDuration = DFMGlobalConst.GetDepositConstNumber("LongPressTriggerDuration", 0.25)
  self._wtItemView:SetCppValue("LongPressInterval", defaultLongPressTriggerDuration)
  self._wtItemView:SetCppValue("bHandleLongPress", true)
  
  function self._wtItemView.OnLongPressed(uiIns)
    self._wtItemView:SetIsPressedState(true)
  end
  
  function self._wtItemView.ReleaseLongPress()
    if self._wtItemView._bLongPress then
      self._wtItemView:SetIsPressedState(false)
      self._wtItemView._bLongPress = false
    end
  end
  
  function self._wtItemView.OnNativeOnTouchEnded(uiIns, inGeometry, inGestureEvent)
    self._wtItemView:SetIsPressedState(false)
  end
  
  function self._wtItemView._OnHandleMouseButtonUpEvent(uiIns)
    self._wtItemView:SetIsPressedState(false)
  end
  
  if UDFMGameHudDelegates.Get(GetGameInstance()) and UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent then
    if isvalid(self.mouseHandle) then
      UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self.mouseHandle)
    end
    self.mouseHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._wtItemView._OnHandleMouseButtonUpEvent, self._wtItemView)
  end
  self._wtItemView:BindCustomOnClicked(fOnClickCallback)
end

function ArmPropSkinItemCell:_FreshCellMaskShow(armedPropItem)
  local item = armedPropItem
  local skinID = self._curSkinID
  local bLocked = skinID ~= 0 and not Server.CollectionServer:IsOwnedArmedSkin(skinID)
  if bLocked then
    local maskStr
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    local itemConfigRow = ItemConfigTool.GetItemConfigById(skinID)
    if itemConfigRow and itemConfigRow.JumpID ~= nil and itemConfigRow.JumpID ~= 0 then
      maskStr = Module.ArmedForce.Config.Loc.NotUnlockNoneType
    else
      maskStr = Module.ArmedForce.Config.Loc.NotUnlockNoWays2Get
    end
    local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    maskLockComp:SetDescText(maskStr)
    maskLockComp:SetTextActive(true)
    self._wtItemView:EnableComponent(EComp.GreyMask, true)
  else
    self._wtItemView:EnableComponent(EComp.GreyMask, false)
  end
end

function ArmPropSkinItemCell:InitItemView(armedPropItem)
  if self._curSkinID ~= 0 then
    local skinItem = Module.ArmedForce.Field:GetArmPropSkinItemBySkinID(self._curSkinID)
    self._wtItemView:InitItem(skinItem)
  else
    self._wtItemView:InitItem(armedPropItem)
  end
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  iconTextNameComp:RefreshComponent()
  self._wtItemView:SetAnchorIfOverFlow()
end

function ArmPropSkinItemCell:_ResetSpecialComp()
  self._wtItemView:EnableComponent(EComp.ItemSelected, false)
  self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
  self._wtItemView:EnableComponent(EComp.GreyMask, false)
end

function ArmPropSkinItemCell:OnSelectionCellClicked(clickArmPropItem, bPlayAnim)
  bPlayAnim = setdefault(bPlayAnim, true)
  local selectionSkinID = Module.ArmedForce.Field:GetCurSelectSkinID()
  if selectionSkinID and selectionSkinID == self._curSkinID then
    self._wtItemView:EnableComponent(EComp.ItemSelected, true)
    if bPlayAnim then
      local selectedComponent = self._wtItemView:FindOrAdd(EComp.ItemSelected, UIName2ID.IVItemSelectedComponent, EIVSlotPos.BgLayer)
      if selectedComponent then
        selectedComponent:PlayAnim()
      end
      local mainIconComp = self._wtItemView:GetComponent(EComp.ItemIcon)
      if mainIconComp.PlaySelectedAnim then
        mainIconComp:PlaySelectedAnim()
      end
    end
    if DFHD_LUA == 1 then
      self._wtItemView:SetCppValue("bHandleClick", false)
      self._wtItemView:SetCppValue("bPreciseClick", false)
    end
  else
    self._wtItemView:EnableComponent(EComp.ItemSelected, false)
    if DFHD_LUA == 1 then
      self._wtItemView:SetCppValue("bPreciseClick", true)
      self._wtItemView:SetCppValue("bHandleClick", true)
    end
  end
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.HallMain)
  if isvalid(ctrl) and ctrl.WeaponDisplayComponent and ctrl.WeaponDisplayComponent then
    ctrl.WeaponDisplayComponent:SetCurWeaponDisplayType("")
  end
  if clickArmPropItem then
    loginfo("ArmPropSkinItemCell:OnSelectionCellClicked SetDisplayWeapon name=" .. clickArmPropItem.name)
    local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(clickArmPropItem.rawPropInfo)
    local AbilityItemTableCfg = Facade.TableManager:GetTable("AbilityItem")
    local bIsBasePos = false
    local WeaponFeature = clickArmPropItem:GetFeature(EFeatureType.Weapon)
    if WeaponFeature and WeaponFeature:IsMeleeWeapon() then
      bIsBasePos = true
    end
    if AbilityItemTableCfg[clickArmPropItem.id] then
      bIsBasePos = false
    end
    local bUseBowSpawnPoint = table.contains(Module.LobbyDisplay.Config.BowWeaponSet, clickArmPropItem.id)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetUseBowWeapon", bUseBowSpawnPoint)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayWeapon", weaponDesc, bIsBasePos)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "RefreshDisplayTargetActor")
  end
end

return ArmPropSkinItemCell
