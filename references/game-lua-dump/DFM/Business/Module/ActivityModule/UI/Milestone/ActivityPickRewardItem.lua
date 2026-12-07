-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.UI.Milestone.ActivityPickRewardItem
-- Debug source: =?
-- Virtual source path: C:/Delta Force/Delta Force/DeltaForce/Saved/LuaSource/»¹²ñ½ª¬¶±º¬¬ñ²°»ª³ºñ¾¼«¶©¶«¦²°»ª³ºñª¶ñ²¶³º¬«°±ºñ¾¼«¶©¶«¦¯¶¼´­º¨¾­»¶«º²ñ³ª¾
-- Native chunk: module_bytecode/000164__.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = GenLocalLogFunc
L1_1 = ELuaLogCategory
L1_1 = L1_1.LuaMActivity
L0_1, L1_1, L2_1 = L0_1(L1_1)
L3_1 = require
L4_1 = "DFM.Business.Module.PlayerReturnModule.PlayerReturnConfig"
L3_1 = L3_1(L4_1)
L4_1 = ui
L5_1 = "ActivityPickRewardItem"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "DFM.Business.Module.ActivityModule.Logic.ActivityLogic"
L5_1 = L5_1(L6_1)

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.itemMainType
  L2_2 = EItemType
  L2_2 = L2_2.WeaponSkin
  if L1_2 == L2_2 then
    L1_2 = Server
    L1_2 = L1_2.CollectionServer
    L2_2 = L1_2
    L1_2 = L1_2.IsOwnedWeaponSkin
    L3_2 = A0_2.id
    L4_2 = A0_2.gid
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    if not L1_2 then
      L1_2 = Server
      L1_2 = L1_2.CollectionServer
      L2_2 = L1_2
      L1_2 = L1_2.IsOwnedMeleeSkin
      L3_2 = A0_2.id
      L4_2 = A0_2.gid
      L1_2 = L1_2(L2_2, L3_2, L4_2)
    end
    return L1_2
  end
  L1_2 = A0_2.itemMainType
  L2_2 = EItemType
  L2_2 = L2_2.VehicleSkin
  if L1_2 == L2_2 then
    L1_2 = Server
    L1_2 = L1_2.CollectionServer
    L2_2 = L1_2
    L1_2 = L1_2.GetCollectionItemById
    L3_2 = A0_2.id
    L4_2 = A0_2.gid
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    L1_2 = L1_2 ~= nil
    return L1_2
  end
  L1_2 = nil
  return L1_2
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_SlotCompGet"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtOwnedMask = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_SlotCompUsing"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtSelectedMark = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_CommonHoverBg_V2"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtCommonHoverBg = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "Image_bg"
  L4_2 = DFCDNImage
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtItemImage = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_CommonButtonV2S2_37"
  L4_2 = DFCommonButtonOnly
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtSelectButton = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFButton_219"
  L4_2 = UIButton
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtImageButton = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "QualityIcon"
  L4_2 = UIImage
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtQualityIcon = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFTextBlock_185"
  L4_2 = UITextBlock
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtItemName = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFTextBlock_128"
  L4_2 = UITextBlock
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtItemQuantity = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFImage_Select"
  L4_2 = UIImage
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtSelectedBorder = L1_2
  L1_2 = A0_2._wtImageButton
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnClicked"
  L4_2 = A0_2._OnImageButtonClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtSelectButton
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnClicked"
  L4_2 = A0_2._OnSelectButtonClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2._state = "default"
  A0_2._item = nil
  A0_2._imageURL = ""
  A0_2._selectCallback = nil
  A0_2._itemClickedCallback = nil
  A0_2._fTrySelectHandler = nil
  L2_2 = A0_2
  L1_2 = A0_2._SetState
  L3_2 = "default"
  L1_2(L2_2, L3_2)
end

L4_1.Ctor = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 == "owned_disabled" then
    L2_2 = A0_2._wtOwnedMask
    L3_2 = L2_2
    L2_2 = L2_2.SelfHitTestInvisible
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectButton
    L3_2 = L2_2
    L2_2 = L2_2.SetIsEnabled
    L4_2 = false
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtSelectedBorder
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectedMark
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectButton
    L3_2 = L2_2
    L2_2 = L2_2.SetMainTitle
    L4_2 = _UPVALUE0_.Localization
    L4_2 = L4_2.TaskPanel
    L4_2 = L4_2.AlreadyOwned
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.SetFontDisabled
    L4_2 = true
    L2_2(L3_2, L4_2)
  elseif A1_2 == "selected" then
    L2_2 = A0_2._wtOwnedMask
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectButton
    L3_2 = L2_2
    L2_2 = L2_2.SetIsEnabled
    L4_2 = false
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtSelectedBorder
    L3_2 = L2_2
    L2_2 = L2_2.SelfHitTestInvisible
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectedMark
    L3_2 = L2_2
    L2_2 = L2_2.SelfHitTestInvisible
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectButton
    L3_2 = L2_2
    L2_2 = L2_2.SetMainTitle
    L4_2 = _UPVALUE0_.Localization
    L4_2 = L4_2.TaskPanel
    L4_2 = L4_2.Picked
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.SetFontDisabled
    L4_2 = false
    L2_2(L3_2, L4_2)
  elseif A1_2 == "default" then
    L2_2 = A0_2._wtOwnedMask
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectButton
    L3_2 = L2_2
    L2_2 = L2_2.SetIsEnabled
    L4_2 = true
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtSelectedBorder
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectedMark
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtSelectButton
    L3_2 = L2_2
    L2_2 = L2_2.SetMainTitle
    L4_2 = _UPVALUE0_.Localization
    L4_2 = L4_2.TaskPanel
    L4_2 = L4_2.Pick
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.SetFontDisabled
    L4_2 = false
    L2_2(L3_2, L4_2)
  else
    L2_2 = _UPVALUE1_
    L3_2 = false
    L4_2 = "ActivityPickRewardItem:_SetState: Unexpected parameter "
    L5_2 = A1_2
    L4_2 = L4_2 .. L5_2
    L2_2(L3_2, L4_2)
  end
  A0_2._state = A1_2
end

L4_1._SetState = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._fTrySelectHandler
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.Then
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2._fOnSelected
    if L0_3 then
      L0_3 = A0_2._fOnSelected
      L1_3 = A0_2
      L0_3(L1_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L4_1._OnSelectButtonClicked = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._itemClickedCallback
  if L1_2 then
    L1_2 = A0_2._itemClickedCallback
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L4_1._OnImageButtonClicked = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.SetQualityIconType
    L6_2 = A1_2.quality
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._wtItemName
    L5_2 = L4_2
    L4_2 = L4_2.SetText
    L6_2 = A1_2.name
    if not L6_2 then
      L6_2 = ""
    end
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._wtItemQuantity
    L5_2 = L4_2
    L4_2 = L4_2.SetText
    L6_2 = A1_2.num
    if L6_2 ~= nil then
      L6_2 = A1_2.num
      if not (L6_2 <= 1) then
        goto lbl_24
      end
    end
    L6_2 = ""
    ::lbl_24::
    if not L6_2 then
      L6_2 = "x"
      L7_2 = tostring
      L8_2 = A1_2.num
      L7_2 = L7_2(L8_2)
      L6_2 = L6_2 .. L7_2
    end
    L4_2(L5_2, L6_2)
    L4_2 = _UPVALUE1_
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2._SetState
      L7_2 = "owned_disabled"
      L5_2(L6_2, L7_2)
    end
  end
  A0_2._item = A1_2
  if A2_2 then
    L4_2 = A0_2._wtItemImage
    L5_2 = L4_2
    L4_2 = L4_2.SetCDNImage
    L6_2 = _UPVALUE2_.GetActivityCDNUrl
    L7_2 = A2_2
    L6_2 = L6_2(L7_2)
    L7_2 = false
    L8_2 = Module
    L8_2 = L8_2.CDNIcon
    L8_2 = L8_2.Config
    L8_2 = L8_2.ECdnTagEnum
    L8_2 = L8_2.Activity
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  A0_2._imageURL = A2_2
  L5_2 = A0_2
  L4_2 = A0_2.TrySetSelectionState
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
end

L4_1.Update = L7_1

function L7_1(A0_2, A1_2)
  A0_2._fTrySelectHandler = A1_2
end

L4_1.SetTrySelectHandler = L7_1

function L7_1(A0_2, A1_2)
  A0_2._fOnSelected = A1_2
end

L4_1.SetOnSelected = L7_1

function L7_1(A0_2, A1_2)
  A0_2._itemClickedCallback = A1_2
end

L4_1.SetItemClickedCallback = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._state
  if L2_2 == "owned_disabled" and A1_2 == true then
    return
  end
  L2_2 = A0_2._state
  if L2_2 == "selected" and A1_2 == false then
    L3_2 = A0_2
    L2_2 = A0_2._SetState
    L4_2 = "default"
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._state
    if L2_2 == "default" and A1_2 == true then
      L3_2 = A0_2
      L2_2 = A0_2._SetState
      L4_2 = "selected"
      L2_2(L3_2, L4_2)
    end
  end
end

L4_1.TrySetSelectionState = L7_1
return L4_1
