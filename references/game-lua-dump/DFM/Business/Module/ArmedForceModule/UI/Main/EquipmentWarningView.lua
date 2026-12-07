-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Main.EquipmentWarningView
-- Debug source: @EquipmentWarningView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Main/EquipmentWarningView.lua
-- Native chunk: module_bytecode/000230_EquipmentWarningView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local EquipmentWarningView = ui("EquipmentWarningView")
local CommonPopWindows = require("DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows")

local function log(...)
  loginfo("[EquipmentWarningView]", ...)
end

function EquipmentWarningView:Ctor()
  self.equipAbnormalList = {}
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtSetBtn = self:Wnd("WBP_CommonButtonV1S2", CommonButton)
  self._wtSetBtn:BindClickEvent(self._OnSetBtnClicked, self)
  self:InitScrollGridBox()
end

function EquipmentWarningView:OnOpen()
  self._wtScrollGridBox:RefreshVisibleItems()
end

function EquipmentWarningView:OnClose()
end

function EquipmentWarningView:OnShow()
end

function EquipmentWarningView:OnHide()
end

function EquipmentWarningView:OnInitExtraData()
  local equipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
  self.errorTips = {}
  for _, abnormal in ipairs(equipAbnormalList) do
    local inset = true
    for _, value in ipairs(self.errorTips) do
      if value.loc == abnormal.loc then
        inset = false
        break
      end
    end
    if inset then
      table.insert(self.errorTips, abnormal)
    end
  end
end

function EquipmentWarningView:InitScrollGridBox()
  self._wtScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox_249", self._OnGetItemCount, self._OnProcessItemWidget)
end

function EquipmentWarningView:_OnGetItemCount()
  local count = #self.errorTips or 0
  return count
end

function EquipmentWarningView:_OnProcessItemWidget(position, itemWidget)
  local Item = self.errorTips[position + 1]
  if Item then
    itemWidget:Wnd("TextBlock_79", UITextBlock):SetText(Item.loc)
  else
    logerror("Missing type info for position", position)
  end
end

function EquipmentWarningView:_OnCloseBtnClicked()
  if not self._needClose then
    self._needClose = true
    Timer.DelayCall(0.2, function()
      Facade.UIManager:CloseUI(self)
    end)
  end
end

function EquipmentWarningView:_OnSetBtnClicked()
  Facade.UIManager:AsyncShowUI(UIName2ID.EquipmentCheckMainView, nil, nil, true)
  self:_OnCloseBtnClicked()
end

return EquipmentWarningView
