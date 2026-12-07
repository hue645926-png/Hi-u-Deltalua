-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.Equipment.CheckEquipLogic
-- Debug source: =?
-- Virtual source path: C:/Delta Force/Delta Force/DeltaForce/Saved/LuaSource/»¹²ñ½ª¬¶±º¬¬ñ²°»ª³ºñ¾­²º»¹°­¼º²°»ª³ºñ³°¸¶¼ñº®ª¶¯²º±«ñ¼·º¼´º®ª¶¯³°¸¶¼ñ³ª¾
-- Native chunk: module_bytecode/000199__.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = GenLocalLogFunc
L1_1 = ELuaLogCategory
L1_1 = L1_1.LuaMArmedForce
L0_1, L1_1, L2_1 = L0_1(L1_1)
L3_1 = {}
L4_1 = require
L5_1 = "DFM.StandaloneLua.BusinessTool.ItemHelperTool"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "DFM.StandaloneLua.BusinessTool.WeaponHelperTool"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic"
L9_1 = L9_1(L10_1)
L10_1 = import
L11_1 = "AmmoDataManager"
L10_1 = L10_1(L11_1)
L11_1 = L10_1.Get
L11_1 = L11_1()

function L12_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = Facade
  L0_2 = L0_2.GameFlowManager
  L1_2 = L0_2
  L0_2 = L0_2.CheckMainFlowSOL
  L2_2 = Facade
  L2_2 = L2_2.GameFlowManager
  L3_2 = L2_2
  L2_2 = L2_2.GetCurrentGameFlow
  L2_2, L3_2 = L2_2(L3_2)
  L0_2 = L0_2(L1_2, L2_2, L3_2)
  if not L0_2 then
    L0_2 = Facade
    L0_2 = L0_2.GameFlowManager
    L1_2 = L0_2
    L0_2 = L0_2.GetCurrentGameFlow
    L0_2 = L0_2(L1_2)
    L1_2 = EGameFlowStageType
    L1_2 = L1_2.Lobby
    if L0_2 ~= L1_2 then
      goto lbl_32
    end
  end
  L0_2 = Module
  L0_2 = L0_2.ArmedForce
  L0_2 = L0_2.Field
  L1_2 = L0_2
  L0_2 = L0_2.ResetEquipAbnormalDatas
  L0_2(L1_2)
  L0_2 = _UPVALUE1_._CheckProcess
  L0_2()
  L0_2 = Module
  L0_2 = L0_2.ArmedForce
  L0_2 = L0_2.Config
  L0_2 = L0_2.evtEquipAbnormalChanged
  L1_2 = L0_2
  L0_2 = L0_2.Invoke
  L0_2(L1_2)
  ::lbl_32::
end

L3_1.CheckEquipmentBeforEnterGameProcess = L12_1

function L12_1()
  local L0_2, L1_2
  L0_2 = _UPVALUE0_._CheckBullet
  L0_2()
  L0_2 = _UPVALUE0_._CheckDurabulity
  L0_2()
  L0_2 = _UPVALUE0_._CheckContainer
  L0_2()
  L0_2 = _UPVALUE0_._CheckMedicine
  L0_2()
  L0_2 = _UPVALUE0_._CheckEquipmentValue
  L0_2()
  L0_2 = _UPVALUE0_._CheckNightFight
  L0_2()
  L0_2 = _UPVALUE0_.CheckRentalConsumableID
  L0_2()
  L0_2 = _UPVALUE0_._CheckSafeBoxExpiredStatus
  L0_2()
  L0_2 = _UPVALUE0_._CheckKeyChainExpiredStatus
  L0_2()
  L0_2 = _UPVALUE0_._CheckPropExpiredStatus
  L0_2()
  L0_2 = Module
  L0_2 = L0_2.ArmedForce
  L0_2 = L0_2.Field
  L1_2 = L0_2
  L0_2 = L0_2.SortEquipAbnormal
  L0_2(L1_2)
end

L3_1._CheckProcess = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = _UPVALUE0_.GetAllEquipmentValue
  L0_2 = L0_2()
  L1_2 = Server
  L1_2 = L1_2.GameModeServer
  L2_2 = L1_2
  L1_2 = L1_2.GetMapNeedValue
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Field
  L4_2 = L3_2
  L3_2 = L3_2.GetEquipmentCheckData
  L5_2 = Module
  L5_2 = L5_2.ArmedForce
  L5_2 = L5_2.Config
  L5_2 = L5_2.EAbnormalType
  L5_2 = L5_2.EquipmentAllValueNotEnough
  L6_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = L3_2.switch
    if L4_2 and L1_2 ~= 0 and L0_2 < L1_2 then
      L4_2 = Module
      L4_2 = L4_2.ArmedForce
      L4_2 = L4_2.Field
      L5_2 = L4_2
      L4_2 = L4_2.AddEquipAbnormal
      L6_2 = {}
      L7_2 = L3_2.key
      L6_2.key = L7_2
      L7_2 = Module
      L7_2 = L7_2.ArmedForce
      L7_2 = L7_2.Config
      L7_2 = L7_2.EAbnormalType
      L7_2 = L7_2.EquipmentAllValueNotEnough
      L6_2.abnormalType = L7_2
      L7_2 = L3_2.abnormalDesc
      L6_2.loc = L7_2
      L7_2 = {}
      L7_2.needValue = L1_2
      L7_2.curAllValue = L0_2
      L6_2.param = L7_2
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = Module
  L4_2 = L4_2.ArmedForce
  L4_2 = L4_2.Field
  L5_2 = L4_2
  L4_2 = L4_2.GetEquipmentCheckData
  L6_2 = Module
  L6_2 = L6_2.ArmedForce
  L6_2 = L6_2.Config
  L6_2 = L6_2.EAbnormalType
  L6_2 = L6_2.EquipmentAllValueExceeds
  L7_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = L4_2.switch
    if L5_2 and L2_2 ~= 0 and L0_2 > L2_2 then
      L5_2 = Module
      L5_2 = L5_2.ArmedForce
      L5_2 = L5_2.Field
      L6_2 = L5_2
      L5_2 = L5_2.AddEquipAbnormal
      L7_2 = {}
      L8_2 = L4_2.key
      L7_2.key = L8_2
      L8_2 = Module
      L8_2 = L8_2.ArmedForce
      L8_2 = L8_2.Config
      L8_2 = L8_2.EAbnormalType
      L8_2 = L8_2.EquipmentAllValueExceeds
      L7_2.abnormalType = L8_2
      L8_2 = L4_2.abnormalDesc
      L7_2.loc = L8_2
      L8_2 = {}
      L8_2.needValue = L2_2
      L8_2.curAllValue = L0_2
      L7_2.param = L8_2
      L5_2(L6_2, L7_2)
    end
  end
end

L3_1._CheckEquipmentValue = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_2 = _UPVALUE0_
  L1_2 = "CheckEquipLogic.GetAllEquipmentValue ============================= START ============================="
  L0_2(L1_2)
  L0_2 = 0
  L1_2 = Module
  L1_2 = L1_2.LobbySOLChallenge
  L2_2 = L1_2
  L1_2 = L1_2.CheckInSOLChallengeMode
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = ECurrencyClientType
    L1_2 = L1_2.SOLChallengeCoin
    if L1_2 then
      goto lbl_17
    end
  end
  L1_2 = ECurrencyClientType
  L1_2 = L1_2.OnlyUnBind
  ::lbl_17::
  L2_2 = Server
  L2_2 = L2_2.ArmedForceServer
  L3_2 = L2_2
  L2_2 = L2_2.CheckIsRentalStatus
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = Server
    L2_2 = L2_2.ArmedForceServer
    L3_2 = L2_2
    L2_2 = L2_2.GetCurRentalPlan
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L0_2 = L2_2.preset_price
      L3_2 = _UPVALUE0_
      L4_2 = string
      L4_2 = L4_2.format
      L5_2 = "CheckEquipLogic.GetAllEquipmentValue 【IsRentalStatus】result ==> consumable_id = %s, type_id = %s, preset_id = %s, equipValue = %s"
      L6_2 = L2_2.consumable_id
      L7_2 = L2_2.type_id
      L8_2 = L2_2.preset_id
      L9_2 = L0_2
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    else
      L3_2 = _UPVALUE2_
      L4_2 = "CheckEquipLogic.GetAllEquipmentValue IsRentalStatus but curRentalPlan is nil!!!"
      L3_2(L4_2)
      L0_2 = 0
    end
  else
    L2_2 = {}
    L3_2 = ESlotType
    L3_2 = L3_2.Helmet
    L4_2 = ESlotType
    L4_2 = L4_2.BreastPlate
    L5_2 = ESlotType
    L5_2 = L5_2.ChestHanging
    L6_2 = ESlotType
    L6_2 = L6_2.Bag
    L7_2 = ESlotType
    L7_2 = L7_2.MainWeaponLeft
    L8_2 = ESlotType
    L8_2 = L8_2.MainWeaponRight
    L9_2 = ESlotType
    L9_2 = L9_2.Pistrol
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L2_2[3] = L5_2
    L2_2[4] = L6_2
    L2_2[5] = L7_2
    L2_2[6] = L8_2
    L2_2[7] = L9_2
    L3_2 = pairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = _UPVALUE3_.CheckEquipSlotValue
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L0_2 = L0_2 + L8_2
    end
    L3_2 = Server
    L3_2 = L3_2.ArmedForceServer
    L4_2 = L3_2
    L3_2 = L3_2.GetCurSlotGroupId
    L3_2 = L3_2(L4_2)
    L4_2 = _UPVALUE0_
    L5_2 = string
    L5_2 = L5_2.format
    L6_2 = "CheckEquipLogic.GetAllEquipmentValue 【%s】result ==> equipValue = %s"
    L7_2 = L3_2
    L8_2 = L0_2
    L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  end
  L2_2 = 0
  L3_2 = Server
  L3_2 = L3_2.GameModeServer
  L4_2 = L3_2
  L3_2 = L3_2.CheckMatchModeIsPeakRank
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = _UPVALUE3_.GetCarryPropsValue
    L3_2 = L3_2()
    L2_2 = L3_2
    L3_2 = _UPVALUE0_
    L4_2 = string
    L4_2 = L4_2.format
    L5_2 = "CheckEquipLogic.GetAllEquipmentValue 【PeakRank】carryPropsValue = %s"
    L6_2 = L2_2
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  end
  L3_2 = _UPVALUE0_
  L4_2 = "CheckEquipLogic.GetAllEquipmentValue ============================= END ============================="
  L3_2(L4_2)
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtAllEquipmentValueChanged
  L4_2 = L3_2
  L3_2 = L3_2.Invoke
  L5_2 = L0_2
  L6_2 = L1_2
  L7_2 = L2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L0_2
  L4_2 = L1_2
  return L3_2, L4_2
end

L3_1.GetAllEquipmentValue = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = Module
  L0_2 = L0_2.ArmedForce
  L0_2 = L0_2.Field
  L1_2 = L0_2
  L0_2 = L0_2.GetMedicineType
  L0_2 = L0_2(L1_2)
  L1_2 = _UPVALUE1_._CheckUnCarryMedicine
  L2_2 = table
  L2_2 = L2_2.values
  L3_2 = EDispensingMedicineType
  L2_2 = L2_2(L3_2)
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.unCarryMedicinesTypeList
    L2_2 = #L2_2
    if 0 < L2_2 then
      L2_2 = table
      L2_2 = L2_2.concat
      L3_2 = L1_2.unCarryMedicinesTypeStrList
      L4_2 = CommonConfig
      L4_2 = L4_2.Loc
      L4_2 = L4_2.Comma
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = Module
      L3_2 = L3_2.ArmedForce
      L3_2 = L3_2.Field
      L4_2 = L3_2
      L3_2 = L3_2.AddEquipAbnormal
      L5_2 = {}
      L6_2 = L1_2.key
      L5_2.key = L6_2
      L6_2 = Module
      L6_2 = L6_2.ArmedForce
      L6_2 = L6_2.Config
      L6_2 = L6_2.EAbnormalType
      L6_2 = L6_2.LackMedicine
      L5_2.abnormalType = L6_2
      L6_2 = string
      L6_2 = L6_2.format
      L7_2 = Module
      L7_2 = L7_2.ArmedForce
      L7_2 = L7_2.Config
      L7_2 = L7_2.Loc
      L7_2 = L7_2.UnableToResolveTheState
      L8_2 = L2_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.loc = L6_2
      L6_2 = {}
      L7_2 = L1_2.unCarryMedicinesTypeList
      L6_2.abnormalTypeList = L7_2
      L5_2.param = L6_2
      L3_2(L4_2, L5_2)
    end
  end
end

L3_1._CheckMedicine = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L2_2.key = 0
  L3_2 = {}
  L2_2.unCarryMedicinesTypeList = L3_2
  L3_2 = {}
  L2_2.unCarryMedicinesTypeStrList = L3_2
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = Module
    L8_2 = L8_2.ArmedForce
    L8_2 = L8_2.Field
    L9_2 = L8_2
    L8_2 = L8_2.GetEquipmentCheckData
    L10_2 = Module
    L10_2 = L10_2.ArmedForce
    L10_2 = L10_2.Config
    L10_2 = L10_2.EAbnormalType
    L10_2 = L10_2.LackMedicine
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L9_2 = L8_2.switch
      if L9_2 then
        L9_2 = table
        L9_2 = L9_2.contains
        L10_2 = A1_2
        L11_2 = L7_2
        L9_2 = L9_2(L10_2, L11_2)
        if not L9_2 then
          L9_2 = math
          L9_2 = L9_2.max
          L10_2 = L2_2.key
          L11_2 = L8_2.key
          L9_2 = L9_2(L10_2, L11_2)
          L2_2.key = L9_2
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L2_2.unCarryMedicinesTypeList
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L2_2.unCarryMedicinesTypeStrList
          L11_2 = L8_2.abnormalDesc
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  return L2_2
end

L3_1._CheckUnCarryMedicine = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  
  function L0_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    if A0_3 then
      L1_3 = pairs
      L2_3 = A0_3
      L1_3, L2_3, L3_3 = L1_3(L2_3)
      for L4_3, L5_3 in L1_3, L2_3, L3_3 do
        L6_3 = L5_3.itemMainType
        L7_3 = EItemType
        L7_3 = L7_3.Medicine
        if L6_3 == L7_3 then
          L7_3 = L5_3
          L6_3 = L5_3.GetFeature
          L8_3 = EFeatureType
          L8_3 = L8_3.Health
          L6_3 = L6_3(L7_3, L8_3)
          if L6_3 then
            L7_3 = L6_3.medicineType
            if L7_3 then
              L7_3 = Module
              L7_3 = L7_3.ArmedForce
              L7_3 = L7_3.Field
              L8_3 = L7_3
              L7_3 = L7_3.AddMedicineType
              L9_3 = L6_3.medicineType
              L7_3(L8_3, L9_3)
            end
          end
        end
      end
    end
  end
  
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetEquipmentCheckData
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.EAbnormalType
  L3_2 = L3_2.StorageSpaceIsTight
  L4_2 = 0
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = 0
  L3_2 = 0
  L4_2 = Server
  L4_2 = L4_2.ArmedForceServer
  L5_2 = L4_2
  L4_2 = L4_2.GetCurSlotGroupId
  L4_2 = L4_2(L5_2)
  L5_2 = Server
  L5_2 = L5_2.InventoryServer
  L6_2 = L5_2
  L5_2 = L5_2.GetSlot
  L7_2 = ESlotType
  L7_2 = L7_2.ChestHangingContainer
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.GetTotalCapacity
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 + 1.0E-6
  L2_2 = L2_2 + L6_2
  L7_2 = L5_2
  L6_2 = L5_2.GetRemainingSpaceSize
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 + 1.0E-6
  L3_2 = L3_2 + L6_2
  L7_2 = L5_2
  L6_2 = L5_2.GetItems
  L6_2 = L6_2(L7_2)
  L7_2 = L0_2
  L8_2 = L6_2
  L7_2(L8_2)
  L7_2 = Server
  L7_2 = L7_2.InventoryServer
  L8_2 = L7_2
  L7_2 = L7_2.GetSlot
  L9_2 = ESlotType
  L9_2 = L9_2.BagContainer
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L5_2 = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.GetTotalCapacity
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 + 1.0E-6
  L2_2 = L2_2 + L7_2
  L8_2 = L5_2
  L7_2 = L5_2.GetRemainingSpaceSize
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 + 1.0E-6
  L3_2 = L3_2 + L7_2
  L8_2 = L5_2
  L7_2 = L5_2.GetItems
  L7_2 = L7_2(L8_2)
  L6_2 = L7_2
  L7_2 = L0_2
  L8_2 = L6_2
  L7_2(L8_2)
  L7_2 = Server
  L7_2 = L7_2.InventoryServer
  L8_2 = L7_2
  L7_2 = L7_2.GetSlot
  L9_2 = ESlotType
  L9_2 = L9_2.Pocket
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L5_2 = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.GetTotalCapacity
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 + 1.0E-6
  L2_2 = L2_2 + L7_2
  L8_2 = L5_2
  L7_2 = L5_2.GetRemainingSpaceSize
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 + 1.0E-6
  L3_2 = L3_2 + L7_2
  L8_2 = L5_2
  L7_2 = L5_2.GetItems
  L7_2 = L7_2(L8_2)
  L6_2 = L7_2
  L7_2 = L0_2
  L8_2 = L6_2
  L7_2(L8_2)
  if L1_2 then
    L7_2 = L1_2.switch
    if L7_2 then
      L7_2 = L1_2.checkValue
      if 0 <= L7_2 then
        L7_2 = MathUtil
        L7_2 = L7_2.GetTheSecondDecimal
        L8_2 = L3_2 / L2_2
        L7_2 = L7_2(L8_2)
        L8_2 = MathUtil
        L8_2 = L8_2.GetTheSecondDecimal
        L9_2 = L1_2.checkValue
        L8_2 = L8_2(L9_2)
        if L7_2 < L8_2 then
          L7_2 = Module
          L7_2 = L7_2.ArmedForce
          L7_2 = L7_2.Field
          L8_2 = L7_2
          L7_2 = L7_2.AddEquipAbnormal
          L9_2 = {}
          L10_2 = L1_2.key
          L9_2.key = L10_2
          L10_2 = Module
          L10_2 = L10_2.ArmedForce
          L10_2 = L10_2.Config
          L10_2 = L10_2.EAbnormalType
          L10_2 = L10_2.StorageSpaceIsTight
          L9_2.abnormalType = L10_2
          L10_2 = string
          L10_2 = L10_2.format
          L11_2 = L1_2.abnormalDesc
          L12_2 = MathUtil
          L12_2 = L12_2.GetRoundingNum
          L13_2 = L1_2.checkValue
          L13_2 = L13_2 * 100
          L12_2, L13_2 = L12_2(L13_2)
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L9_2.loc = L10_2
          L10_2 = {}
          L9_2.param = L10_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  L7_2 = Module
  L7_2 = L7_2.LobbySOLChallenge
  L8_2 = L7_2
  L7_2 = L7_2.CheckInSOLChallengeMode
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = ESlotGroup
    L7_2 = L7_2.SOLChallenge
    if L7_2 then
      goto lbl_139
    end
  end
  L7_2 = ESlotGroup
  L7_2 = L7_2.Player
  ::lbl_139::
  L8_2 = Server
  L8_2 = L8_2.InventoryServer
  L9_2 = L8_2
  L8_2 = L8_2.GetSlot
  L10_2 = ESlotType
  L10_2 = L10_2.SafeBoxContainer
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L5_2 = L8_2
  L9_2 = L5_2
  L8_2 = L5_2.GetUsedCapacity
  L8_2 = L8_2(L9_2)
  L9_2 = Module
  L9_2 = L9_2.ArmedForce
  L9_2 = L9_2.Field
  L10_2 = L9_2
  L9_2 = L9_2.GetEquipmentCheckData
  L11_2 = Module
  L11_2 = L11_2.ArmedForce
  L11_2 = L11_2.Config
  L11_2 = L11_2.EAbnormalType
  L11_2 = L11_2.HasUnnecessaryItems
  L12_2 = 0
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L1_2 = L9_2
  if L1_2 then
    L9_2 = L1_2.switch
    if L9_2 then
      L9_2 = L1_2.checkValue
      if 0 <= L9_2 then
        L9_2 = MathUtil
        L9_2 = L9_2.GetRoundingNum
        L10_2 = L1_2.checkValue
        L9_2 = L9_2(L10_2)
        if L8_2 > L9_2 then
          L9_2 = Module
          L9_2 = L9_2.ArmedForce
          L9_2 = L9_2.Field
          L10_2 = L9_2
          L9_2 = L9_2.AddEquipAbnormal
          L11_2 = {}
          L12_2 = L1_2.key
          L11_2.key = L12_2
          L12_2 = Module
          L12_2 = L12_2.ArmedForce
          L12_2 = L12_2.Config
          L12_2 = L12_2.EAbnormalType
          L12_2 = L12_2.HasUnnecessaryItems
          L11_2.abnormalType = L12_2
          L12_2 = L1_2.abnormalDesc
          L11_2.loc = L12_2
          L12_2 = {}
          L11_2.param = L12_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  L10_2 = L5_2
  L9_2 = L5_2.GetItems
  L9_2 = L9_2(L10_2)
  L6_2 = L9_2
  L9_2 = L0_2
  L10_2 = L6_2
  L9_2(L10_2)
end

L3_1._CheckContainer = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L0_2 = 0
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.GetCurSlotGroupId
  L1_2 = L1_2(L2_2)
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = Server
    L1_3 = L1_3.InventoryServer
    L2_3 = L1_3
    L1_3 = L1_3.GetSlot
    L3_3 = A0_3
    L4_3 = _UPVALUE1_
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    L3_3 = L1_3
    L2_3 = L1_3.GetEquipItem
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L3_3 = _UPVALUE2_.GetSubTypeById
      L4_3 = L2_3.id
      L3_3 = L3_3(L4_3)
      L4_3 = Module
      L4_3 = L4_3.ArmedForce
      L4_3 = L4_3.Field
      L5_3 = L4_3
      L4_3 = L4_3.GetEquipmentCheckData
      L6_3 = Module
      L6_3 = L6_3.ArmedForce
      L6_3 = L6_3.Config
      L6_3 = L6_3.EAbnormalType
      L6_3 = L6_3.LackBullet
      L7_3 = L3_3
      L4_3 = L4_3(L5_3, L6_3, L7_3)
      if L4_3 then
        L5_3 = L4_3.switch
        if L5_3 then
          L5_3 = MathUtil
          L5_3 = L5_3.GetRoundingNum
          L6_3 = L4_3.checkValue
          L5_3 = L5_3(L6_3)
          if 0 <= L5_3 then
            L6_3 = L0_1
            L7_3 = "[Debug] Get Value = "
            L8_3 = L5_3
            L9_3 = "checkValue = "
            L10_3 = L4_3.checkValue
            L6_3(L7_3, L8_3, L9_3, L10_3)
            L6_3 = _UPVALUE4_.GetMatchBulletNumByWeaponItem
            L7_3 = L2_3
            L8_3 = _UPVALUE1_
            L6_3 = L6_3(L7_3, L8_3)
            if L5_3 > L6_3 then
              L7_3 = {}
              L8_3 = ItemConfig
              L8_3 = L8_3.MapWeaponItemType2Name
              L8_3 = L8_3[L3_3]
              L7_3.BulletName = L8_3
              L7_3.BulletNum = L5_3
              L8_3 = StringUtil
              L8_3 = L8_3.PluralTextFormat
              L9_3 = L4_3.abnormalDesc
              L10_3 = L7_3
              L8_3 = L8_3(L9_3, L10_3)
              L9_3 = math
              L9_3 = L9_3.max
              L10_3 = L0_2
              L11_3 = L4_3.key
              L9_3 = L9_3(L10_3, L11_3)
              L0_2 = L9_3
              L9_3 = false
              L10_3 = L3_3
              L11_3 = L6_3 - L5_3
              L12_3 = L8_3
              return L9_3, L10_3, L11_3, L12_3
            else
              L7_3 = true
              return L7_3
            end
          else
            L6_3 = _UPVALUE6_
            L7_3 = "CheckEquipLogic._CheckBullet checkValue 小于0！！！"
            L8_3 = L3_3
            L6_3(L7_3, L8_3)
            L6_3 = true
            return L6_3
          end
      end
      else
        L5_3 = true
        return L5_3
      end
    else
      L3_3 = true
      return L3_3
    end
  end
  
  L3_2 = L2_2
  L4_2 = ESlotType
  L4_2 = L4_2.MainWeaponLeft
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L7_2 = L2_2
  L8_2 = ESlotType
  L8_2 = L8_2.MainWeaponRight
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L11_2 = L2_2
  L12_2 = ESlotType
  L12_2 = L12_2.Pistrol
  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
  L15_2 = nil
  L16_2 = {}
  L17_2 = {}
  if not L3_2 and not L7_2 then
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L16_2
    L20_2 = ESlotType
    L20_2 = L20_2.MainWeaponLeft
    L18_2(L19_2, L20_2)
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L16_2
    L20_2 = ESlotType
    L20_2 = L20_2.MainWeaponRight
    L18_2(L19_2, L20_2)
    if L4_2 == L8_2 then
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L17_2
      L20_2 = tostring
      L21_2 = L6_2
      L20_2, L21_2 = L20_2(L21_2)
      L18_2(L19_2, L20_2, L21_2)
    else
      if not L3_2 then
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L17_2
        L20_2 = tostring
        L21_2 = L6_2
        L20_2, L21_2 = L20_2(L21_2)
        L18_2(L19_2, L20_2, L21_2)
      end
      if not L7_2 then
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L17_2
        L20_2 = tostring
        L21_2 = L10_2
        L20_2, L21_2 = L20_2(L21_2)
        L18_2(L19_2, L20_2, L21_2)
      end
    end
  elseif not L3_2 then
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L16_2
    L20_2 = ESlotType
    L20_2 = L20_2.MainWeaponLeft
    L18_2(L19_2, L20_2)
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L17_2
    L20_2 = tostring
    L21_2 = L6_2
    L20_2, L21_2 = L20_2(L21_2)
    L18_2(L19_2, L20_2, L21_2)
  elseif not L7_2 then
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L16_2
    L20_2 = ESlotType
    L20_2 = L20_2.MainWeaponRight
    L18_2(L19_2, L20_2)
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L17_2
    L20_2 = tostring
    L21_2 = L10_2
    L20_2, L21_2 = L20_2(L21_2)
    L18_2(L19_2, L20_2, L21_2)
  end
  if not L11_2 then
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L16_2
    L20_2 = ESlotType
    L20_2 = L20_2.Pistrol
    L18_2(L19_2, L20_2)
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L17_2
    L20_2 = tostring
    L21_2 = L14_2
    L20_2, L21_2 = L20_2(L21_2)
    L18_2(L19_2, L20_2, L21_2)
  end
  L18_2 = table
  L18_2 = L18_2.isempty
  L19_2 = L16_2
  L18_2 = L18_2(L19_2)
  if not L18_2 then
    L18_2 = table
    L18_2 = L18_2.concat
    L19_2 = L17_2
    L20_2 = CommonConfig
    L20_2 = L20_2.Loc
    L20_2 = L20_2.Comma
    L18_2 = L18_2(L19_2, L20_2)
    L15_2 = L18_2
  end
  if L15_2 then
    L18_2 = Module
    L18_2 = L18_2.ArmedForce
    L18_2 = L18_2.Field
    L19_2 = L18_2
    L18_2 = L18_2.AddEquipAbnormal
    L20_2 = {}
    L20_2.key = L0_2
    L21_2 = Module
    L21_2 = L21_2.ArmedForce
    L21_2 = L21_2.Config
    L21_2 = L21_2.EAbnormalType
    L21_2 = L21_2.LackBullet
    L20_2.abnormalType = L21_2
    L20_2.loc = L15_2
    L21_2 = {}
    L21_2.abnormalTypeList = L16_2
    L20_2.param = L21_2
    L18_2(L19_2, L20_2)
  end
end

L3_1._CheckBullet = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = 0
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.GetCurSlotGroupId
  L1_2 = L1_2(L2_2)
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = Server
    L1_3 = L1_3.InventoryServer
    L2_3 = L1_3
    L1_3 = L1_3.GetSlot
    L3_3 = A0_3
    L4_3 = _UPVALUE1_
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    L3_3 = L1_3
    L2_3 = L1_3.GetEquipItem
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L4_3 = L2_3
      L3_3 = L2_3.GetFeature
      L5_3 = EFeatureType
      L5_3 = L5_3.Equipment
      L3_3 = L3_3(L4_3, L5_3)
      if L3_3 then
        L5_3 = L3_3
        L4_3 = L3_3.IsHelmet
        L4_3 = L4_3(L5_3)
        if not L4_3 then
          L5_3 = L3_3
          L4_3 = L3_3.IsBreastPlate
          L4_3 = L4_3(L5_3)
        end
        if L4_3 then
          L4_3 = Module
          L4_3 = L4_3.ArmedForce
          L4_3 = L4_3.Field
          L5_3 = L4_3
          L4_3 = L4_3.GetEquipmentCheckData
          L6_3 = Module
          L6_3 = L6_3.ArmedForce
          L6_3 = L6_3.Config
          L6_3 = L6_3.EAbnormalType
          L6_3 = L6_3.InsufficientDurability
          L7_3 = A0_3
          L4_3 = L4_3(L5_3, L6_3, L7_3)
          if L4_3 then
            L5_3 = L4_3.switch
            if L5_3 then
              L5_3 = L4_3.checkValue
              if 0 <= L5_3 then
                if L5_3 then
                  L6_3 = MathUtil
                  L6_3 = L6_3.GetTheSecondDecimal
                  L8_3 = L3_3
                  L7_3 = L3_3.GetDurabilityPercent
                  L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3)
                  L6_3 = L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
                  L7_3 = MathUtil
                  L7_3 = L7_3.GetTheSecondDecimal
                  L8_3 = L5_3
                  L7_3 = L7_3(L8_3)
                  if L6_3 <= L7_3 then
                    L6_3 = math
                    L6_3 = L6_3.max
                    L7_3 = L0_2
                    L8_3 = L4_3.key
                    L6_3 = L6_3(L7_3, L8_3)
                    L0_2 = L6_3
                    L6_3 = false
                    L7_3 = string
                    L7_3 = L7_3.format
                    L8_3 = L4_3.abnormalDesc
                    L9_3 = Module
                    L9_3 = L9_3.Inventory
                    L9_3 = L9_3.Config
                    L9_3 = L9_3.SlotNameMapping
                    L9_3 = L9_3[A0_3]
                    L10_3 = MathUtil
                    L10_3 = L10_3.GetRoundingNum
                    L11_3 = L5_3 * 100
                    L10_3, L11_3 = L10_3(L11_3)
                    L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
                    return L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
                end
                else
                  L6_3 = true
                  return L6_3
                end
              else
                L6_3 = _UPVALUE3_
                L7_3 = "CheckEquipLogic._CheckDurabulity checkValue 小于0！！！"
                L8_3 = A0_3
                L6_3(L7_3, L8_3)
                L6_3 = true
                return L6_3
              end
          end
          else
            L5_3 = true
            return L5_3
          end
        end
      end
    else
      L3_3 = true
      return L3_3
    end
  end
  
  L3_2 = L2_2
  L4_2 = ESlotType
  L4_2 = L4_2.Helmet
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L2_2
  L6_2 = ESlotType
  L6_2 = L6_2.BreastPlate
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = nil
  L8_2 = {}
  L9_2 = {}
  if not L3_2 then
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L9_2
    L12_2 = ESlotType
    L12_2 = L12_2.Helmet
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L8_2
    L12_2 = tostring
    L13_2 = L4_2
    L12_2, L13_2 = L12_2(L13_2)
    L10_2(L11_2, L12_2, L13_2)
  end
  if not L5_2 then
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L9_2
    L12_2 = ESlotType
    L12_2 = L12_2.BreastPlate
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L8_2
    L12_2 = tostring
    L13_2 = L6_2
    L12_2, L13_2 = L12_2(L13_2)
    L10_2(L11_2, L12_2, L13_2)
  end
  if not L3_2 or not L5_2 then
    L10_2 = table
    L10_2 = L10_2.concat
    L11_2 = L8_2
    L12_2 = CommonConfig
    L12_2 = L12_2.Loc
    L12_2 = L12_2.Comma
    L10_2 = L10_2(L11_2, L12_2)
    L7_2 = L10_2
  end
  if L7_2 then
    L10_2 = Module
    L10_2 = L10_2.ArmedForce
    L10_2 = L10_2.Field
    L11_2 = L10_2
    L10_2 = L10_2.AddEquipAbnormal
    L12_2 = {}
    L12_2.key = L0_2
    L13_2 = Module
    L13_2 = L13_2.ArmedForce
    L13_2 = L13_2.Config
    L13_2 = L13_2.EAbnormalType
    L13_2 = L13_2.InsufficientDurability
    L12_2.abnormalType = L13_2
    L12_2.loc = L7_2
    L13_2 = {}
    L13_2.abnormalTypeList = L9_2
    L12_2.param = L13_2
    L10_2(L11_2, L12_2)
  end
end

L3_1._CheckDurabulity = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.GetCurSlotGroupId
  L1_2 = L1_2(L2_2)
  L2_2 = Server
  L2_2 = L2_2.InventoryServer
  L3_2 = L2_2
  L2_2 = L2_2.GetSlot
  L4_2 = A0_2
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.GetEquipItem
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = true
    return L4_2
  else
    L4_2 = false
    L5_2 = L3_2
    return L4_2, L5_2
  end
end

L3_1.CheckEquipSlotEmpty = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.GetCurSlotGroupId
  L1_2 = L1_2(L2_2)
  L2_2 = Server
  L2_2 = L2_2.InventoryServer
  L3_2 = L2_2
  L2_2 = L2_2.GetSlot
  L4_2 = A0_2
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.GetEquipItem
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = _UPVALUE1_
    L5_2 = string
    L5_2 = L5_2.format
    L6_2 = "CheckEquipLogic.GetAllEquipmentValue Equip ==> slot = %s, equipName = nil, price = 0"
    L7_2 = A0_2
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2 = 0
    return L4_2
  else
    L4_2 = Server
    L4_2 = L4_2.ShopServer
    L5_2 = L4_2
    L4_2 = L4_2.GetShopSingleDynamicGuidePriceByItem
    L6_2 = L3_2
    L7_2 = nil
    L8_2 = nil
    L9_2 = false
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    L5_2 = _UPVALUE1_
    L6_2 = string
    L6_2 = L6_2.format
    L7_2 = "CheckEquipLogic.GetAllEquipmentValue Equip ==> slot = %s, equipName = %s, price = %s"
    L8_2 = A0_2
    L9_2 = L3_2.name
    L10_2 = L4_2
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = L4_2 or L5_2
    if not L4_2 then
      L5_2 = 0
    end
    return L5_2
  end
end

L3_1.CheckEquipSlotValue = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Facade
  L1_2 = L1_2.GameFlowManager
  L2_2 = L1_2
  L1_2 = L1_2.CheckMainFlowSOL
  L3_2 = Facade
  L3_2 = L3_2.GameFlowManager
  L4_2 = L3_2
  L3_2 = L3_2.GetCurrentGameFlow
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    L1_2 = Facade
    L1_2 = L1_2.GameFlowManager
    L2_2 = L1_2
    L1_2 = L1_2.GetCurrentGameFlow
    L1_2 = L1_2(L2_2)
    L2_2 = EGameFlowStageType
    L2_2 = L2_2.Lobby
  end
  if L1_2 == L2_2 and A0_2 then
    L1_2 = _UPVALUE1_._CheckEquipmentValue
    L1_2()
  end
end

L3_1.DynamicGuidPriceFinishFetch = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A0_2 then
    L1_2 = _UPVALUE0_
    L2_2 = "CheckEquipLogic.CheckRaidBulletEnough matchModeID is nil"
    L1_2(L2_2)
    return
  end
  L1_2 = {}
  L2_2 = ESlotType
  L2_2 = L2_2.MainWeaponLeft
  L3_2 = ESlotType
  L3_2 = L3_2.MainWeaponRight
  L4_2 = ESlotType
  L4_2 = L4_2.Pistrol
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L2_2 = false
  L3_2 = {}
  L4_2 = Server
  L4_2 = L4_2.ArmedForceServer
  L5_2 = L4_2
  L4_2 = L4_2.GetCurSlotGroupId
  L4_2 = L4_2(L5_2)
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L1_3 = Server
    L1_3 = L1_3.InventoryServer
    L2_3 = L1_3
    L1_3 = L1_3.GetSlot
    L3_3 = A0_3
    L4_3 = _UPVALUE1_
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    L3_3 = L1_3
    L2_3 = L1_3.GetEquipItem
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L3_3 = tonumber
      L4_3 = string
      L4_3 = L4_3.sub
      L5_3 = tostring
      L6_3 = L2_3.id
      L5_3 = L5_3(L6_3)
      L6_3 = 1
      L7_3 = 4
      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L4_3(L5_3, L6_3, L7_3)
      L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
      L4_3 = Module
      L4_3 = L4_3.ArmedForce
      L4_3 = L4_3.Field
      L5_3 = L4_3
      L4_3 = L4_3.GetRaidBulletCheckNum
      L6_3 = A0_2
      L7_3 = L3_3
      L4_3 = L4_3(L5_3, L6_3, L7_3)
      L5_3 = _UPVALUE3_.GetMatchBulletNumByWeaponItem
      L6_3 = L2_3
      L7_3 = _UPVALUE1_
      L5_3 = L5_3(L6_3, L7_3)
      if 0 < L4_3 then
        if L4_3 < L5_3 then
          L6_3 = true
          _UPVALUE4_ = L6_3
          L6_3 = _UPVALUE5_
          L7_3 = string
          L7_3 = L7_3.format
          L8_3 = "CheckEquipLogic.CheckRaidBulletEnough raid子弹检查结果 matchModeID = %s, weaponPrefixID = %s, 槽位 = %s, 子弹足够 携带num = %s"
          L9_3 = A0_2
          L10_3 = L3_3
          L11_3 = A0_3
          L12_3 = L5_3
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
        else
          L6_3 = {}
          L7_3 = L2_3.id
          L6_3.id = L7_3
          L6_3.checkBulletNum = L4_3
          L7_3 = L4_3 - L5_3
          L6_3.needNum = L7_3
          _UPVALUE6_[A0_3] = L6_3
          L6_3 = _UPVALUE5_
          L7_3 = string
          L7_3 = L7_3.format
          L8_3 = "CheckEquipLogic.CheckRaidBulletEnough raid子弹检查结果 matchModeID = %s, weaponPrefixID = %s, 槽位 = %s, id = %s, checkBulletNum = %s, needNum = %s"
          L9_3 = A0_2
          L10_3 = L3_3
          L11_3 = A0_3
          L12_3 = L2_3.id
          L13_3 = L4_3
          L14_3 = L4_3 - L5_3
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
        end
      else
        L6_3 = _UPVALUE7_
        L7_3 = "CheckEquipLogic.CheckRaidBulletEnough Not configured "
        L8_3 = A0_2
        L9_3 = L3_3
        L6_3(L7_3, L8_3, L9_3)
      end
    else
      L3_3 = _UPVALUE5_
      L4_3 = string
      L4_3 = L4_3.format
      L5_3 = "CheckEquipLogic.CheckRaidBulletEnough raid子弹检查结果 matchModeID = %s, weaponPrefixID = %s, 槽位 = %s, 没带武器"
      L6_3 = A0_2
      L7_3 = weaponPrefixID
      L8_3 = A0_3
      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
    end
  end
  
  L6_2 = ipairs
  L7_2 = L1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L5_2
    L12_2 = L10_2
    L11_2(L12_2)
  end
  L6_2 = _UPVALUE3_
  L7_2 = string
  L7_2 = L7_2.format
  L8_2 = "CheckEquipLogic.CheckRaidBulletEnough raid子弹检查结果 ==> bEnough = %s"
  L9_2 = L2_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2, L9_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = L2_2
  L7_2 = L3_2
  return L6_2, L7_2
end

L3_1.CheckRaidBulletEnough = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = 0
  if A0_2 then
    L4_2 = A0_2
    L3_2 = A0_2.IsWeapon
    L3_2 = L3_2(L4_2)
    if L3_2 then
      function L3_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
        
        L2_3 = ESlotType
        L2_3 = L2_3.SafeBoxContainer
        if A0_3 == L2_3 then
          L2_3 = ESlotGroup
          L2_3 = L2_3.Player
          if L2_3 then
            goto lbl_10
          end
        end
        L2_3 = _UPVALUE1_
        ::lbl_10::
        L3_3 = Server
        L3_3 = L3_3.InventoryServer
        L4_3 = L3_3
        L3_3 = L3_3.GetSlot
        L5_3 = A0_3
        L6_3 = L2_3
        L3_3 = L3_3(L4_3, L5_3, L6_3)
        if L3_3 then
          L5_3 = L3_3
          L4_3 = L3_3.GetItems
          L4_3 = L4_3(L5_3)
          L5_3 = ipairs
          L6_3 = L4_3
          L5_3, L6_3, L7_3 = L5_3(L6_3)
          for L8_3, L9_3 in L5_3, L6_3, L7_3 do
            L11_3 = L9_3
            L10_3 = L9_3.IsBullet
            L10_3 = L10_3(L11_3)
            if L10_3 then
              L10_3 = _UPVALUE2_
              L11_3 = L10_3
              L10_3 = L10_3.IsMatchWeapon
              L12_3 = A1_3
              L13_3 = L9_3.id
              L10_3 = L10_3(L11_3, L12_3, L13_3)
              if L10_3 then
                L10_3 = _UPVALUE3_
                L11_3 = L9_3.num
                L10_3 = L10_3 + L11_3
                _UPVALUE3_ = L10_3
              end
            end
          end
        end
      end
      
      L4_2 = _UPVALUE2_.GetWeaponBulletNumAndCapacity
      L6_2 = A0_2
      L5_2 = A0_2.GetRawPropInfo
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
      L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L2_2 = L2_2 + L4_2
      L6_2 = {}
      L7_2 = ESlotType
      L7_2 = L7_2.ChestHangingContainer
      L8_2 = ESlotType
      L8_2 = L8_2.BagContainer
      L9_2 = ESlotType
      L9_2 = L9_2.Pocket
      L10_2 = ESlotType
      L10_2 = L10_2.SafeBoxContainer
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L6_2[3] = L9_2
      L6_2[4] = L10_2
      L7_2 = ipairs
      L8_2 = L6_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L3_2
        L13_2 = L11_2
        L14_2 = A0_2.id
        L12_2(L13_2, L14_2)
      end
    end
  end
  return L2_2
end

L3_1.GetMatchBulletNumByWeaponItem = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = Server
  L0_2 = L0_2.GameModeServer
  L1_2 = L0_2
  L0_2 = L0_2.GetMatchModeID
  L0_2 = L0_2(L1_2)
  if L0_2 and 0 < L0_2 then
    L1_2 = pairs
    L2_2 = _UPVALUE1_.EItemSpeicalType
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = Module
      L6_2 = L6_2.ArmedForce
      L6_2 = L6_2.Field
      L7_2 = L6_2
      L6_2 = L6_2.GetEquipmentCheckData
      L8_2 = Module
      L8_2 = L8_2.ArmedForce
      L8_2 = L8_2.Config
      L8_2 = L8_2.EAbnormalType
      L8_2 = L8_2.LackNight
      L9_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if L6_2 then
        L7_2 = L6_2.switch
        if L7_2 then
          L7_2 = L6_2.matchModeIDList
          if L7_2 then
            L7_2 = L6_2.matchModeIDList
            if L7_2 then
              L8_2 = table
              L8_2 = L8_2.contains
              L9_2 = L7_2
              L10_2 = L0_2
              L8_2 = L8_2(L9_2, L10_2)
              if L8_2 then
                L9_2 = _UPVALUE2_._CheckPlayerSuppliesForNightSpeicalType
                L10_2 = L6_2.checkSubType
                L9_2 = L9_2(L10_2)
                if not L9_2 then
                  L9_2 = Module
                  L9_2 = L9_2.ArmedForce
                  L9_2 = L9_2.Field
                  L10_2 = L9_2
                  L9_2 = L9_2.AddEquipAbnormal
                  L11_2 = {}
                  L12_2 = L6_2.key
                  L11_2.key = L12_2
                  L12_2 = Module
                  L12_2 = L12_2.ArmedForce
                  L12_2 = L12_2.Config
                  L12_2 = L12_2.EAbnormalType
                  L12_2 = L12_2.LackNight
                  L11_2.abnormalType = L12_2
                  L12_2 = L6_2.abnormalDesc
                  L11_2.loc = L12_2
                  L12_2 = {}
                  L13_2 = L6_2.checkSubType
                  L12_2.abnormalSubType = L13_2
                  L11_2.param = L12_2
                  L9_2(L10_2, L11_2)
                end
              end
            end
          end
        end
      end
    end
  end
end

L3_1._CheckNightFight = L12_1
L12_1 = {}
L13_1 = ESlotType
L13_1 = L13_1.MainWeaponLeft
L14_1 = ESlotType
L14_1 = L14_1.MainWeaponRight
L15_1 = ESlotType
L15_1 = L15_1.Pistrol
L16_1 = ESlotType
L16_1 = L16_1.BreastPlate
L17_1 = ESlotType
L17_1 = L17_1.Helmet
L18_1 = ESlotType
L18_1 = L18_1.ChestHanging
L19_1 = ESlotType
L19_1 = L19_1.Bag
L12_1[1] = L13_1
L12_1[2] = L14_1
L12_1[3] = L15_1
L12_1[4] = L16_1
L12_1[5] = L17_1
L12_1[6] = L18_1
L12_1[7] = L19_1
L3_1.EquipTypeList = L12_1
L12_1 = {}
L13_1 = ESlotType
L13_1 = L13_1.ChestHangingContainer
L14_1 = ESlotType
L14_1 = L14_1.Pocket
L15_1 = ESlotType
L15_1 = L15_1.BagContainer
L16_1 = ESlotType
L16_1 = L16_1.SafeBoxContainer
L12_1[1] = L13_1
L12_1[2] = L14_1
L12_1[3] = L15_1
L12_1[4] = L16_1
L3_1.ContainerTypeList = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.GetCurSlotGroupId
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = _UPVALUE1_.EquipTypeList
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = Server
    L7_2 = L7_2.InventoryServer
    L8_2 = L7_2
    L7_2 = L7_2.GetSlot
    L9_2 = L6_2
    L10_2 = L1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.GetEquipItem
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = _UPVALUE2_.CheckSupportNightBattleBySpeicalType
        L10_2 = L8_2
        L11_2 = A0_2
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L9_2 = true
          return L9_2
        end
      end
    end
  end
  L2_2 = ipairs
  L3_2 = _UPVALUE1_.ContainerTypeList
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ESlotType
    L7_2 = L7_2.SafeBoxContainer
    if L6_2 == L7_2 then
      L7_2 = ESlotGroup
      L7_2 = L7_2.Player
      if L7_2 then
        goto lbl_44
      end
    end
    L7_2 = L1_2
    ::lbl_44::
    L8_2 = Server
    L8_2 = L8_2.InventoryServer
    L9_2 = L8_2
    L8_2 = L8_2.GetSlot
    L10_2 = L6_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L10_2 = L8_2
      L9_2 = L8_2.GetItems
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L10_2 = table
        L10_2 = L10_2.isempty
        L11_2 = L9_2
        L10_2 = L10_2(L11_2)
        if not L10_2 then
          L10_2 = ipairs
          L11_2 = L9_2
          L10_2, L11_2, L12_2 = L10_2(L11_2)
          for L13_2, L14_2 in L10_2, L11_2, L12_2 do
            if L14_2 then
              L15_2 = _UPVALUE2_.CheckSupportNightBattleBySpeicalType
              L16_2 = L14_2
              L17_2 = A0_2
              L15_2 = L15_2(L16_2, L17_2)
              if L15_2 then
                L15_2 = true
                return L15_2
              end
            end
          end
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

L3_1._CheckPlayerSuppliesForNightSpeicalType = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = Module
  L0_2 = L0_2.ArmedForce
  L0_2 = L0_2.Field
  L1_2 = L0_2
  L0_2 = L0_2.GetEquipmentCheckData
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Config
  L2_2 = L2_2.EAbnormalType
  L2_2 = L2_2.ExpiredStatus
  L3_2 = ESlotType
  L3_2 = L3_2.SafeBox
  L0_2 = L0_2(L1_2, L2_2, L3_2)
  if L0_2 then
    L1_2 = L0_2.switch
    if L1_2 then
      L1_2 = Module
      L1_2 = L1_2.Inventory
      L2_2 = L1_2
      L1_2 = L1_2.CheckSafeBoxExpiredStatus
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = Module
        L1_2 = L1_2.ArmedForce
        L1_2 = L1_2.Field
        L2_2 = L1_2
        L1_2 = L1_2.AddEquipAbnormal
        L3_2 = {}
        L4_2 = L0_2.key
        L3_2.key = L4_2
        L4_2 = Module
        L4_2 = L4_2.ArmedForce
        L4_2 = L4_2.Config
        L4_2 = L4_2.EAbnormalType
        L4_2 = L4_2.ExpiredStatus
        L3_2.abnormalType = L4_2
        L4_2 = L0_2.abnormalDesc
        L3_2.loc = L4_2
        L4_2 = {}
        L5_2 = ESlotType
        L5_2 = L5_2.SafeBox
        L4_2.abnormalSubType = L5_2
        L3_2.param = L4_2
        L1_2(L2_2, L3_2)
      end
    end
  end
end

L3_1._CheckSafeBoxExpiredStatus = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = Module
  L0_2 = L0_2.ArmedForce
  L0_2 = L0_2.Field
  L1_2 = L0_2
  L0_2 = L0_2.GetEquipmentCheckData
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Config
  L2_2 = L2_2.EAbnormalType
  L2_2 = L2_2.ExpiredStatus
  L3_2 = ESlotType
  L3_2 = L3_2.KeyChain
  L0_2 = L0_2(L1_2, L2_2, L3_2)
  if L0_2 then
    L1_2 = L0_2.switch
    if L1_2 then
      L1_2 = Module
      L1_2 = L1_2.Inventory
      L2_2 = L1_2
      L1_2 = L1_2.CheckKeyChainExpiredStatus
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = Module
        L1_2 = L1_2.ArmedForce
        L1_2 = L1_2.Field
        L2_2 = L1_2
        L1_2 = L1_2.AddEquipAbnormal
        L3_2 = {}
        L4_2 = L0_2.key
        L3_2.key = L4_2
        L4_2 = Module
        L4_2 = L4_2.ArmedForce
        L4_2 = L4_2.Config
        L4_2 = L4_2.EAbnormalType
        L4_2 = L4_2.ExpiredStatus
        L3_2.abnormalType = L4_2
        L4_2 = L0_2.abnormalDesc
        L3_2.loc = L4_2
        L4_2 = {}
        L5_2 = ESlotType
        L5_2 = L5_2.KeyChain
        L4_2.abnormalSubType = L5_2
        L3_2.param = L4_2
        L1_2(L2_2, L3_2)
      end
    end
  end
end

L3_1._CheckKeyChainExpiredStatus = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L0_2 = Module
  L0_2 = L0_2.ArmedForce
  L0_2 = L0_2.Field
  L1_2 = L0_2
  L0_2 = L0_2.GetEquipmentCheckData
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Config
  L2_2 = L2_2.EAbnormalType
  L2_2 = L2_2.ExpiredProp
  L3_2 = 0
  L0_2 = L0_2(L1_2, L2_2, L3_2)
  if L0_2 then
    L1_2 = L0_2.switch
    if L1_2 then
      goto lbl_18
    end
  end
  do return end
  ::lbl_18::
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.GetCurSlotGroupId
  L1_2 = L1_2(L2_2)
  L2_2 = false
  L3_2 = ipairs
  L4_2 = _UPVALUE1_.EquipTypeList
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = Server
    L8_2 = L8_2.InventoryServer
    L9_2 = L8_2
    L8_2 = L8_2.GetSlot
    L10_2 = L7_2
    L11_2 = L1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L10_2 = L8_2
      L9_2 = L8_2.GetEquipItem
      L9_2 = L9_2(L10_2)
      L10_2 = _UPVALUE2_.CheckExpired
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L2_2 = true
        break
      end
    end
  end
  if not L2_2 then
    L3_2 = ipairs
    L4_2 = _UPVALUE1_.ContainerTypeList
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = ESlotType
      L8_2 = L8_2.SafeBoxContainer
      if L7_2 == L8_2 then
        L8_2 = ESlotGroup
        L8_2 = L8_2.Player
        if L8_2 then
          goto lbl_61
        end
      end
      L8_2 = L1_2
      ::lbl_61::
      L9_2 = Server
      L9_2 = L9_2.InventoryServer
      L10_2 = L9_2
      L9_2 = L9_2.GetSlot
      L11_2 = L7_2
      L12_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L11_2 = L9_2
        L10_2 = L9_2.GetItems
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = table
          L11_2 = L11_2.isempty
          L12_2 = L10_2
          L11_2 = L11_2(L12_2)
          if not L11_2 then
            L11_2 = ipairs
            L12_2 = L10_2
            L11_2, L12_2, L13_2 = L11_2(L12_2)
            for L14_2, L15_2 in L11_2, L12_2, L13_2 do
              L16_2 = _UPVALUE2_.CheckExpired
              L17_2 = L15_2
              L16_2 = L16_2(L17_2)
              if L16_2 then
                L2_2 = true
                break
              end
            end
          end
        end
      end
    end
  end
  if L2_2 then
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L3_2 = L3_2.Field
    L4_2 = L3_2
    L3_2 = L3_2.AddEquipAbnormal
    L5_2 = {}
    L6_2 = L0_2.key
    L5_2.key = L6_2
    L6_2 = Module
    L6_2 = L6_2.ArmedForce
    L6_2 = L6_2.Config
    L6_2 = L6_2.EAbnormalType
    L6_2 = L6_2.ExpiredProp
    L5_2.abnormalType = L6_2
    L6_2 = L0_2.abnormalDesc
    L5_2.loc = L6_2
    L3_2(L4_2, L5_2)
  end
end

L3_1._CheckPropExpiredStatus = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  if not A0_2 then
    L1_2 = _UPVALUE0_
    L2_2 = "CheckEquipLogic.CheckNightVisionLimitByList checkList is nil!!!"
    L1_2(L2_2)
    L1_2 = false
    L2_2 = {}
    return L1_2, L2_2
  end
  L1_2 = {}
  L2_2 = {}
  L3_2 = Server
  L3_2 = L3_2.ArmedForceServer
  L4_2 = L3_2
  L3_2 = L3_2.GetCurSlotGroupId
  L3_2 = L3_2(L4_2)
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = A0_3.id
    L2_3 = _UPVALUE0_.GetMainTypeById
    L3_3 = L1_3
    L2_3 = L2_3(L3_3)
    L3_3 = EItemType
    L3_3 = L3_3.Receiver
    if L2_3 == L3_3 then
      L4_3 = A0_3
      L3_3 = A0_3.GetRawPropInfo
      L3_3 = L3_3(L4_3)
      if L3_3 then
        L4_3 = _UPVALUE2_.GetItemIDsByPropInfo
        L5_3 = L3_3
        L6_3 = false
        L7_3 = false
        L8_3 = true
        L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
        L5_3 = table
        L5_3 = L5_3.isempty
        L6_3 = L4_3
        L5_3 = L5_3(L6_3)
        if not L5_3 then
          L5_3 = ipairs
          L6_3 = L4_3
          L5_3, L6_3, L7_3 = L5_3(L6_3)
          for L8_3, L9_3 in L5_3, L6_3, L7_3 do
            L10_3 = table
            L10_3 = L10_3.isInList
            L11_3 = L9_3
            L12_3 = A0_2
            L10_3 = L10_3(L11_3, L12_3)
            if L10_3 then
              L10_3 = _UPVALUE4_[L9_3]
              if not L10_3 then
                _UPVALUE4_[L9_3] = true
              end
            end
          end
        end
      end
    else
      L3_3 = table
      L3_3 = L3_3.isInList
      L4_3 = L1_3
      L5_3 = A0_2
      L3_3 = L3_3(L4_3, L5_3)
      if L3_3 then
        L3_3 = _UPVALUE4_[L1_3]
        if not L3_3 then
          _UPVALUE4_[L1_3] = true
        end
      end
    end
  end
  
  L5_2 = ipairs
  L6_2 = _UPVALUE4_.EquipTypeList
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Server
    L10_2 = L10_2.InventoryServer
    L11_2 = L10_2
    L10_2 = L10_2.GetSlot
    L12_2 = L9_2
    L13_2 = L3_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L12_2 = L10_2
      L11_2 = L10_2.GetEquipItem
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L12_2 = L4_2
        L13_2 = L11_2
        L12_2(L13_2)
      end
    end
  end
  L5_2 = ipairs
  L6_2 = _UPVALUE4_.ContainerTypeList
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = ESlotType
    L10_2 = L10_2.SafeBoxContainer
    if L9_2 == L10_2 then
      L10_2 = ESlotGroup
      L10_2 = L10_2.Player
      if L10_2 then
        goto lbl_50
      end
    end
    L10_2 = L3_2
    ::lbl_50::
    L11_2 = Server
    L11_2 = L11_2.InventoryServer
    L12_2 = L11_2
    L11_2 = L11_2.GetSlot
    L13_2 = L9_2
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L13_2 = L11_2
      L12_2 = L11_2.GetItems
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L13_2 = table
        L13_2 = L13_2.isempty
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        if not L13_2 then
          L13_2 = ipairs
          L14_2 = L12_2
          L13_2, L14_2, L15_2 = L13_2(L14_2)
          for L16_2, L17_2 in L13_2, L14_2, L15_2 do
            if L17_2 then
              L18_2 = L4_2
              L19_2 = L17_2
              L18_2(L19_2)
            end
          end
        end
      end
    end
  end
  L5_2 = table
  L5_2 = L5_2.keys
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L1_2 = L5_2
  L5_2 = table
  L5_2 = L5_2.isempty
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L5_2 = not L5_2
  L6_2 = L1_2
  return L5_2, L6_2
end

L3_1.CheckPlayerBodyItemsByList = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = _UPVALUE0_.CheckPlayerBodyItemsByList
  L2_2 = A0_2
  return L1_2(L2_2)
end

L3_1.CheckNightVisionLimitByList = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = _UPVALUE0_.CheckPlayerBodyItemsByList
  L2_2 = A0_2
  return L1_2(L2_2)
end

L3_1.CheckThermalImagingLimitByList = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = setdefault
  L2_2 = A0_2
  L3_2 = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2 = L1_2
  L1_2 = {}
  L2_2 = ESlotType
  L2_2 = L2_2.Helmet
  L1_2[L2_2] = -1
  L2_2 = ESlotType
  L2_2 = L2_2.BreastPlate
  L1_2[L2_2] = -1
  L2_2 = ESlotType
  L2_2 = L2_2.BulletLeft
  L1_2[L2_2] = -1
  L2_2 = Server
  L2_2 = L2_2.ArmedForceServer
  L3_2 = L2_2
  L2_2 = L2_2.GetCurSlotGroupId
  L2_2 = L2_2(L3_2)
  if A0_2 then
    function L3_2(A0_3, A1_3)
      local L2_3
      
      L2_3 = A1_3 < A0_3
      return L2_3
    end
    
    if L3_2 then
      goto lbl_26
    end
  end
  
  function L3_2(A0_3, A1_3)
    local L2_3
    L2_3 = A0_3 < A1_3
    return L2_3
  end
  
  ::lbl_26::
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    L1_3 = A0_3.id
    L2_3 = _UPVALUE0_.GetMainTypeById
    L3_3 = L1_3
    L2_3 = L2_3(L3_3)
    L3_3 = _UPVALUE0_.GetSubTypeById
    L4_3 = L1_3
    L3_3 = L3_3(L4_3)
    L4_3 = _UPVALUE1_.GetItemQuality
    L5_3 = L1_3
    L4_3 = L4_3(L5_3)
    L5_3 = EItemType
    L5_3 = L5_3.Receiver
    if L2_3 == L5_3 then
      L6_3 = A0_3
      L5_3 = A0_3.GetRawPropInfo
      L5_3 = L5_3(L6_3)
      L6_3 = _UPVALUE3_.GetWeaponBullets
      L7_3 = L5_3
      L6_3 = L6_3(L7_3)
      if not L6_3 then
        goto lbl_128
      end
      L7_3 = table
      L7_3 = L7_3.isempty
      L8_3 = L6_3
      L7_3 = L7_3(L8_3)
      if L7_3 then
        goto lbl_128
      end
      L7_3 = ipairs
      L8_3 = L6_3
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      for L10_3, L11_3 in L7_3, L8_3, L9_3 do
        L12_3 = L11_3.id
        L13_3 = _UPVALUE0_.GetMainTypeById
        L14_3 = L12_3
        L13_3 = L13_3(L14_3)
        L14_3 = EItemType
        L14_3 = L14_3.Bullet
        if L13_3 == L14_3 then
          L14_3 = _UPVALUE1_.GetItemQuality
          L15_3 = L12_3
          L14_3 = L14_3(L15_3)
          L15_3 = ESlotType
          L15_3 = L15_3.BulletLeft
          L15_3 = _UPVALUE4_[L15_3]
          if L15_3 ~= -1 then
            L15_3 = _UPVALUE5_
            L16_3 = L14_3
            L17_3 = ESlotType
            L17_3 = L17_3.BulletLeft
            L17_3 = _UPVALUE4_[L17_3]
            L15_3 = L15_3(L16_3, L17_3)
            if not L15_3 then
              goto lbl_59
            end
          end
          L15_3 = ESlotType
          L15_3 = L15_3.BulletLeft
          _UPVALUE4_[L15_3] = L14_3
        end
        ::lbl_59::
      end
    else
      L5_3 = EItemType
      L5_3 = L5_3.Equipment
      if L2_3 == L5_3 then
        L5_3 = EEquipmentType
        L5_3 = L5_3.Helmet
        if L3_3 == L5_3 then
          L5_3 = ESlotType
          L5_3 = L5_3.Helmet
          L5_3 = _UPVALUE4_[L5_3]
          if L5_3 ~= -1 then
            L5_3 = _UPVALUE5_
            L6_3 = L4_3
            L7_3 = ESlotType
            L7_3 = L7_3.Helmet
            L7_3 = _UPVALUE4_[L7_3]
            L5_3 = L5_3(L6_3, L7_3)
          end
          if L5_3 then
            L5_3 = ESlotType
            L5_3 = L5_3.Helmet
            _UPVALUE4_[L5_3] = L4_3
          end
        else
          L5_3 = EEquipmentType
          L5_3 = L5_3.BreastPlate
          if L3_3 == L5_3 then
            L5_3 = ESlotType
            L5_3 = L5_3.BreastPlate
            L5_3 = _UPVALUE4_[L5_3]
            if L5_3 ~= -1 then
              L5_3 = _UPVALUE5_
              L6_3 = L4_3
              L7_3 = ESlotType
              L7_3 = L7_3.BreastPlate
              L7_3 = _UPVALUE4_[L7_3]
              L5_3 = L5_3(L6_3, L7_3)
            end
            if L5_3 then
              L5_3 = ESlotType
              L5_3 = L5_3.BreastPlate
              _UPVALUE4_[L5_3] = L4_3
            end
          end
        end
      else
        L5_3 = EItemType
        L5_3 = L5_3.Bullet
        if L2_3 == L5_3 then
          L5_3 = ESlotType
          L5_3 = L5_3.BulletLeft
          L5_3 = _UPVALUE4_[L5_3]
          if L5_3 ~= -1 then
            L5_3 = _UPVALUE5_
            L6_3 = L4_3
            L7_3 = ESlotType
            L7_3 = L7_3.BulletLeft
            L7_3 = _UPVALUE4_[L7_3]
            L5_3 = L5_3(L6_3, L7_3)
            if not L5_3 then
              goto lbl_128
            end
          end
          L5_3 = ESlotType
          L5_3 = L5_3.BulletLeft
          _UPVALUE4_[L5_3] = L4_3
        end
      end
    end
    ::lbl_128::
  end
  
  L5_2 = ipairs
  L6_2 = _UPVALUE4_.EquipTypeList
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Server
    L10_2 = L10_2.InventoryServer
    L11_2 = L10_2
    L10_2 = L10_2.GetSlot
    L12_2 = L9_2
    L13_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L12_2 = L10_2
      L11_2 = L10_2.GetEquipItem
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L12_2 = L4_2
        L13_2 = L11_2
        L12_2(L13_2)
      end
    end
  end
  L5_2 = _UPVALUE5_
  L6_2 = string
  L6_2 = L6_2.format
  L7_2 = "[Hotfix] CheckEquipLogic.CheckPlayerBodyItemsEntryQuality"
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L6_2(L7_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L5_2 = ipairs
  L6_2 = _UPVALUE4_.ContainerTypeList
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = ESlotType
    L10_2 = L10_2.SafeBoxContainer
    if L9_2 == L10_2 then
      L10_2 = ESlotGroup
      L10_2 = L10_2.Player
      if L10_2 then
        goto lbl_67
      end
    end
    L10_2 = L2_2
    ::lbl_67::
    L11_2 = Server
    L11_2 = L11_2.InventoryServer
    L12_2 = L11_2
    L11_2 = L11_2.GetSlot
    L13_2 = L9_2
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L13_2 = L11_2
      L12_2 = L11_2.GetItems
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L13_2 = table
        L13_2 = L13_2.isempty
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        if not L13_2 then
          L13_2 = ipairs
          L14_2 = L12_2
          L13_2, L14_2, L15_2 = L13_2(L14_2)
          for L16_2, L17_2 in L13_2, L14_2, L15_2 do
            if L17_2 then
              L18_2 = L4_2
              L19_2 = L17_2
              L18_2(L19_2)
            end
          end
        end
      end
    end
  end
  L5_2 = _UPVALUE5_
  L6_2 = string
  L6_2 = L6_2.format
  L7_2 = "CheckEquipLogic.CheckPlayerBodyItemsEntryQuality [bLimitMax = %s, 头盔品质 = %s, 护甲品质 = %s, 子弹品质 = %s]"
  L8_2 = A0_2
  L9_2 = ESlotType
  L9_2 = L9_2.Helmet
  L9_2 = L1_2[L9_2]
  L10_2 = ESlotType
  L10_2 = L10_2.BreastPlate
  L10_2 = L1_2[L10_2]
  L11_2 = ESlotType
  L11_2 = L11_2.BulletLeft
  L11_2 = L1_2[L11_2]
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  return L1_2
end

L3_1.CheckPlayerBodyItemsEntryQuality = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L0_2 = Server
  L0_2 = L0_2.ArmedForceServer
  L1_2 = L0_2
  L0_2 = L0_2.GetCurSlotGroupId
  L0_2 = L0_2(L1_2)
  L1_2 = -1
  L2_2 = -1
  L3_2 = {}
  L4_2 = ESlotType
  L4_2 = L4_2.MainWeaponLeft
  L5_2 = ESlotType
  L5_2 = L5_2.MainWeaponRight
  L6_2 = ESlotType
  L6_2 = L6_2.Pistrol
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Server
    L9_2 = L9_2.InventoryServer
    L10_2 = L9_2
    L9_2 = L9_2.GetSlot
    L11_2 = L8_2
    L12_2 = L0_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.GetEquipItem
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L12_2 = L10_2
        L11_2 = L10_2.GetRawPropInfo
        L11_2 = L11_2(L12_2)
        L12_2 = _UPVALUE1_.GetWeaponBullets
        L13_2 = L11_2
        L12_2 = L12_2(L13_2)
        if L12_2 then
          L13_2 = table
          L13_2 = L13_2.isempty
          L14_2 = L12_2
          L13_2 = L13_2(L14_2)
          if not L13_2 then
            L13_2 = ipairs
            L14_2 = L12_2
            L13_2, L14_2, L15_2 = L13_2(L14_2)
            for L16_2, L17_2 in L13_2, L14_2, L15_2 do
              L18_2 = L17_2.id
              L19_2 = _UPVALUE2_.GetMainTypeById
              L20_2 = L18_2
              L19_2 = L19_2(L20_2)
              L20_2 = EItemType
              L20_2 = L20_2.Bullet
              if L19_2 == L20_2 then
                L20_2 = _UPVALUE3_.GetItemQuality
                L21_2 = L18_2
                L20_2 = L20_2(L21_2)
                if L1_2 < L20_2 then
                  L1_2 = L20_2
                end
              end
            end
          end
        end
      end
    end
  end
  L4_2 = {}
  L5_2 = ESlotType
  L5_2 = L5_2.ChestHangingContainer
  L6_2 = ESlotType
  L6_2 = L6_2.BagContainer
  L7_2 = ESlotType
  L7_2 = L7_2.Pocket
  L8_2 = ESlotType
  L8_2 = L8_2.SafeBoxContainer
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = ESlotType
    L10_2 = L10_2.SafeBoxContainer
    if L9_2 == L10_2 then
      L10_2 = ESlotGroup
      L10_2 = L10_2.Player
      if L10_2 then
        goto lbl_89
      end
    end
    L10_2 = L0_2
    ::lbl_89::
    L11_2 = Server
    L11_2 = L11_2.InventoryServer
    L12_2 = L11_2
    L11_2 = L11_2.GetSlot
    L13_2 = L9_2
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L13_2 = L11_2
      L12_2 = L11_2.GetItems
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L13_2 = table
        L13_2 = L13_2.isempty
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        if not L13_2 then
          L13_2 = ipairs
          L14_2 = L12_2
          L13_2, L14_2, L15_2 = L13_2(L14_2)
          for L16_2, L17_2 in L13_2, L14_2, L15_2 do
            if L17_2 then
              L19_2 = L17_2
              L18_2 = L17_2.IsBullet
              L18_2 = L18_2(L19_2)
              if L18_2 then
                L18_2 = _UPVALUE3_.GetItemQuality
                L19_2 = L17_2.id
                L18_2 = L18_2(L19_2)
                if L2_2 < L18_2 then
                  L2_2 = L18_2
                end
              end
            end
          end
        end
      end
    end
  end
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = L1_2
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = -1 < L5_2 and L1_2 >= L5_2
  L7_2 = L0_1
  L8_2 = string
  L8_2 = L8_2.format
  L9_2 = "CheckEquipLogic.CheckHighestQualityBulletInMagazine [弹夹最高品阶 = %s, 容器最高品阶 = %s, 最高品阶在弹夹 = %s]"
  L10_2 = L1_2
  L11_2 = L2_2
  L12_2 = tostring
  L13_2 = L6_2
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L12_2(L13_2)
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L7_2 = L6_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L3_1.CheckHighestQualityBulletInMagazine = L12_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = Module
  L0_2 = L0_2.ArmedForce
  L0_2 = L0_2.Field
  L1_2 = L0_2
  L0_2 = L0_2.GetEquipmentCheckData
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Config
  L2_2 = L2_2.EAbnormalType
  L2_2 = L2_2.RentalVoucherDoNotMeetEntryRequirements
  L3_2 = 0
  L0_2 = L0_2(L1_2, L2_2, L3_2)
  if L0_2 then
    L1_2 = L0_2.switch
    if L1_2 then
      L1_2 = Server
      L1_2 = L1_2.ArmedForceServer
      L2_2 = L1_2
      L1_2 = L1_2.GetCurRentalPlan_ConsumableID
      L1_2 = L1_2(L2_2)
      if 0 < L1_2 then
        L2_2 = Module
        L2_2 = L2_2.ArmedForce
        L3_2 = L2_2
        L2_2 = L2_2.CheckConsumableIDCanBeApply
        L4_2 = L1_2
        L2_2 = L2_2(L3_2, L4_2)
        if not L2_2 then
          L3_2 = Module
          L3_2 = L3_2.ArmedForce
          L3_2 = L3_2.Field
          L4_2 = L3_2
          L3_2 = L3_2.AddEquipAbnormal
          L5_2 = {}
          L6_2 = L0_2.key
          L5_2.key = L6_2
          L6_2 = Module
          L6_2 = L6_2.ArmedForce
          L6_2 = L6_2.Config
          L6_2 = L6_2.EAbnormalType
          L6_2 = L6_2.RentalVoucherDoNotMeetEntryRequirements
          L5_2.abnormalType = L6_2
          L6_2 = L0_2.abnormalDesc
          L5_2.loc = L6_2
          L6_2 = {}
          L5_2.param = L6_2
          L3_2(L4_2, L5_2)
        end
      end
    end
  end
end

L3_1.CheckRentalConsumableID = L12_1
L12_1 = {}

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A0_2 then
    L3_2 = Module
    L3_2 = L3_2.LitePackage
    L4_2 = L3_2
    L3_2 = L3_2.IsDownloadedByModuleName
    L5_2 = A0_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 and A2_2 then
      L4_2 = _UPVALUE1_[A2_2]
      if not L4_2 then
        L4_2 = _UPVALUE2_
        L5_2 = "[ DownloadCheck MA1 ] CheckEquipLogic._CheckItemWithCompsDownloaded(item) 当前道具包含道具/配件/皮肤资源尚未下载"
        L6_2 = A1_2
        L7_2 = A2_2
        L4_2(L5_2, L6_2, L7_2)
        _UPVALUE1_[A2_2] = true
      end
    end
    return L3_2
  end
end

L3_1._CheckPropinfoDownloadWithLog = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = true
  if A0_2 == nil then
    return L1_2
  end
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = A0_3.id
    L2_3 = Module
    L2_3 = L2_3.LitePackage
    L3_3 = L2_3
    L2_3 = L2_3.GetDownloadCategary
    L4_3 = A0_3.id
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = ItemBase
    L3_3 = L3_3.GetWeaponSkinIDFromPropInfo
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    L4_3 = Module
    L4_3 = L4_3.LitePackage
    L5_3 = L4_3
    L4_3 = L4_3.GetDownloadCategary
    L6_3 = L3_3
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = VersionUtil
    L5_3 = L5_3.IsShipping
    L5_3 = L5_3()
    if not L5_3 then
      if L4_3 then
        L5_3 = _UPVALUE1_._CheckPropinfoDownloadWithLog
        L6_3 = L4_3
        L7_3 = L1_3
        L8_3 = L3_3
        L5_3 = L5_3(L6_3, L7_3, L8_3)
        L6_3 = _UPVALUE2_
        if L6_3 then
          L6_3 = L5_3
        end
        _UPVALUE2_ = L6_3
      end
      if L2_3 then
        L5_3 = A0_3.id
        L6_3 = _UPVALUE1_._CheckPropinfoDownloadWithLog
        L7_3 = L2_3
        L8_3 = L1_3
        L9_3 = L5_3
        L6_3 = L6_3(L7_3, L8_3, L9_3)
        L7_3 = _UPVALUE2_
        if L7_3 then
          L7_3 = L6_3
        end
        _UPVALUE2_ = L7_3
      end
      L5_3 = ipairs
      L6_3 = A0_3.components
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L10_3 = _UPVALUE3_
        L11_3 = L9_3.prop_data
        L10_3(L11_3)
      end
    else
      if L4_3 then
        L5_3 = _UPVALUE1_._CheckPropinfoDownloadWithLog
        L6_3 = L4_3
        L7_3 = L1_3
        L8_3 = L3_3
        L5_3 = L5_3(L6_3, L7_3, L8_3)
        if not L5_3 then
          _UPVALUE2_ = L5_3
          return
        end
      end
      if L2_3 then
        L5_3 = A0_3.id
        L6_3 = _UPVALUE1_._CheckPropinfoDownloadWithLog
        L7_3 = L2_3
        L8_3 = L1_3
        L9_3 = L5_3
        L6_3 = L6_3(L7_3, L8_3, L9_3)
        if not L6_3 then
          _UPVALUE2_ = L6_3
          return
        end
      end
      L5_3 = ipairs
      L6_3 = A0_3.components
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L10_3 = _UPVALUE3_
        L11_3 = L9_3.prop_data
        L10_3(L11_3)
      end
    end
  end
  
  L3_2 = A0_2.rawPropInfo
  if L3_2 then
    L4_2 = L2_2
    L5_2 = L3_2
    L4_2(L5_2)
  else
    L4_2 = A0_2.id
    if L4_2 then
      L5_2 = Module
      L5_2 = L5_2.LitePackage
      L6_2 = L5_2
      L5_2 = L5_2.GetDownloadCategary
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = _UPVALUE1_._CheckPropinfoDownloadWithLog
      L7_2 = L5_2
      L8_2 = L4_2
      L9_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L1_2 = L6_2
    end
  end
  return L1_2
end

L3_1._CheckItemWithCompsDownloaded = L13_1
L13_1 = {}

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Module
  L1_2 = L1_2.LitePackage
  L2_2 = L1_2
  L1_2 = L1_2.GetDownloadCategary
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Module
  L2_2 = L2_2.LitePackage
  L3_2 = L2_2
  L2_2 = L2_2.IsDownloadedByModuleName
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 and A0_2 then
    L3_2 = _UPVALUE1_[A0_2]
    if not L3_2 then
      L3_2 = _UPVALUE2_
      L4_2 = "[ DownloadCheck SHE1 ] CheckEquipLogic._CheckItemIdDownloaded(itemId) 当前道具id对应资源尚未下载"
      L5_2 = A0_2
      L3_2(L4_2, L5_2)
      _UPVALUE1_[A0_2] = true
    end
  end
  return L2_2
end

L3_1._CheckItemIdDownloaded = L14_1

function L14_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = Module
  L0_2 = L0_2.ExpansionPackCoordinator
  L1_2 = L0_2
  L0_2 = L0_2.GetWeaponPartItemResDownloaded
  L0_2 = L0_2(L1_2)
  if not L0_2 then
    L1_2 = _UPVALUE1_
    L2_2 = "[ DownloadCheck SHE1 ] CheckEquipLogic._CheckAllWeaponPartDownloaded() 武器大小包资源尚未下载"
    L3_2 = L0_2
    L1_2(L2_2, L3_2)
  end
  return L0_2
end

L3_1._CheckAllWeaponPartDownloaded = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A0_2 then
    L1_2 = A0_2.id
    L2_2 = _UPVALUE0_.GetMainTypeById
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L3_2 = _UPVALUE0_.GetSubTypeById
    L4_2 = L1_2
    L3_2 = L3_2(L4_2)
    L4_2 = _UPVALUE0_.IsArmedForceUniquePropByItem
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = EItemType
      L4_2 = L4_2.Receiver
      if L2_2 ~= L4_2 then
        L4_2 = EItemType
        L4_2 = L4_2.WeaponSkin
        if L2_2 ~= L4_2 then
          goto lbl_50
        end
        L4_2 = ItemConfig
        L4_2 = L4_2.EWeaponItemType
        L4_2 = L4_2.HeroProp
        if L3_2 ~= L4_2 then
          goto lbl_50
        end
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.GetRawPropInfo
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = Module
      L5_2 = L5_2.LitePackage
      L6_2 = L5_2
      L5_2 = L5_2.GetDownloadCategary
      L7_2 = L1_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = _UPVALUE2_
      L7_2 = "[ DownloadCheck UHE1 ] CheckEquipLogic.GetNeedDownloadCategaryKey(item) 道具缺少propInfo，直接返回道具下载分类key"
      L8_2 = L1_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
      return L5_2
    end
    
    function L5_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L1_3 = Module
      L1_3 = L1_3.LitePackage
      L2_3 = L1_3
      L1_3 = L1_3.GetDownloadCategary
      L3_3 = A0_3.id
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = ItemBase
      L2_3 = L2_3.GetWeaponSkinIDFromPropInfo
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      L3_3 = Module
      L3_3 = L3_3.LitePackage
      L4_3 = L3_3
      L3_3 = L3_3.GetDownloadCategary
      L5_3 = L2_3
      L3_3 = L3_3(L4_3, L5_3)
      if L3_3 then
        L4_3 = Module
        L4_3 = L4_3.LitePackage
        L5_3 = L4_3
        L4_3 = L4_3.IsDownloadedByModuleName
        L6_3 = L3_3
        L4_3 = L4_3(L5_3, L6_3)
        if not L4_3 then
          return L3_3
        end
      end
      if L1_3 then
        L4_3 = Module
        L4_3 = L4_3.LitePackage
        L5_3 = L4_3
        L4_3 = L4_3.IsDownloadedByModuleName
        L6_3 = L1_3
        L4_3 = L4_3(L5_3, L6_3)
        if not L4_3 then
          return L1_3
        end
      end
      L4_3 = ipairs
      L5_3 = A0_3.components
      L4_3, L5_3, L6_3 = L4_3(L5_3)
      for L7_3, L8_3 in L4_3, L5_3, L6_3 do
        L9_3 = _UPVALUE1_
        L10_3 = L8_3.prop_data
        return L9_3(L10_3)
      end
    end
    
    L6_2 = L5_2
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    do return L6_2 end
    goto lbl_69
    ::lbl_50::
    L4_2 = EItemType
    L4_2 = L4_2.Equipment
    if L2_2 == L4_2 then
      L4_2 = REGION_OVERSEAS
      if L4_2 then
        L4_2 = Module
        L4_2 = L4_2.LitePackage
        L5_2 = L4_2
        L4_2 = L4_2.GetDownloadCategary
        L6_2 = L1_2
        return L4_2(L5_2, L6_2)
    end
    else
      L4_2 = Module
      L4_2 = L4_2.LitePackage
      L5_2 = L4_2
      L4_2 = L4_2.GetRuntimeWeaponPartModuleKey
      L4_2 = L4_2(L5_2)
      return L4_2
    end
  end
  ::lbl_69::
  L1_2 = Module
  L1_2 = L1_2.LitePackage
  L2_2 = L1_2
  L1_2 = L1_2.GetRuntimeWeaponPartModuleKey
  L1_2 = L1_2(L2_2)
  return L1_2
end

L3_1.GetNeedDownloadCategaryKey = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = {}
  L2_2 = ESlotType
  L2_2 = L2_2.Pocket
  L3_2 = ESlotType
  L3_2 = L3_2.ChestHangingContainer
  L4_2 = ESlotType
  L4_2 = L4_2.BagContainer
  L5_2 = ESlotType
  L5_2 = L5_2.SafeBoxContainer
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L2_2 = 0
  L3_2 = Server
  L3_2 = L3_2.ArmedForceServer
  L4_2 = L3_2
  L3_2 = L3_2.GetCurSlotGroupId
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ESlotType
    L9_2 = L9_2.SafeBoxContainer
    if L8_2 == L9_2 then
      L9_2 = ESlotGroup
      L9_2 = L9_2.Player
      if L9_2 then
        goto lbl_29
      end
    end
    L9_2 = L3_2
    ::lbl_29::
    L10_2 = Server
    L10_2 = L10_2.InventoryServer
    L11_2 = L10_2
    L10_2 = L10_2.GetSlot
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = ipairs
      L13_2 = L10_2
      L12_2 = L10_2.GetItems
      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L12_2(L13_2)
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L15_2.itemMainType
        L17_2 = EItemType
        L17_2 = L17_2.CollectableItem
        if L16_2 ~= L17_2 then
          L17_2 = L15_2
          L16_2 = L15_2.GetTotalSellPrice
          L16_2 = L16_2(L17_2)
          L2_2 = L2_2 + L16_2
        end
      end
    end
  end
  if not A0_2 then
    L4_2 = {}
    L5_2 = ESlotType
    L5_2 = L5_2.MainWeaponLeft
    L6_2 = ESlotType
    L6_2 = L6_2.MainWeaponRight
    L7_2 = ESlotType
    L7_2 = L7_2.Pistrol
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L4_2[3] = L7_2
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = Server
      L10_2 = L10_2.InventoryServer
      L11_2 = L10_2
      L10_2 = L10_2.GetSlot
      L12_2 = L9_2
      L13_2 = L3_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = L10_2
      L11_2 = L10_2.GetEquipItem
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L13_2 = L11_2
        L12_2 = L11_2.GetRawPropInfo
        L12_2 = L12_2(L13_2)
        L13_2 = _UPVALUE1_.GetWeaponBullets
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        if L13_2 then
          L14_2 = table
          L14_2 = L14_2.isempty
          L15_2 = L13_2
          L14_2 = L14_2(L15_2)
          if not L14_2 then
            L14_2 = ipairs
            L15_2 = L13_2
            L14_2, L15_2, L16_2 = L14_2(L15_2)
            for L17_2, L18_2 in L14_2, L15_2, L16_2 do
              L19_2 = Server
              L19_2 = L19_2.ShopServer
              L20_2 = L19_2
              L19_2 = L19_2.GetShopDynamicGuidePrice
              L21_2 = L18_2.id
              L19_2 = L19_2(L20_2, L21_2)
              L20_2 = L18_2.num
              L19_2 = L19_2 * L20_2
              L2_2 = L2_2 + L19_2
            end
          end
        end
      end
    end
  end
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2 + 0.5
  return L4_2(L5_2)
end

L3_1.GetCarryPropsValue = L14_1
return L3_1
