-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn
-- Debug sources: @WarehouseWithTabBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseWithTabBtn = {}

-- Original source @WarehouseWithTabBtn.lua, lines 15-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:Ctor]
WarehouseWithTabBtn.Ctor = function(self)
  self._wtBtn = self:Wnd("wtButton", UIButton)
  self._wtBtn:Event("OnClicked", self._OnClickedBtn, self)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtTipsAnchor", self._ShowBtnTips, self._HideBtnTips)
  self.hoverHandle = nil
  self.hoverDelayHandle = nil
  self.fClickedCallBack = nil
end

-- Original source @WarehouseWithTabBtn.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:OnShow]
WarehouseWithTabBtn.OnShow = function(self)
end

-- Original source @WarehouseWithTabBtn.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:OnHide]
WarehouseWithTabBtn.OnHide = function(self)
  self:FlushBtnTips()
end

-- Original source @WarehouseWithTabBtn.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:OnInitExtraData]
WarehouseWithTabBtn.OnInitExtraData = function(self, mapId)
end

-- Original source @WarehouseWithTabBtn.lua, lines 57-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:_OnClickedBtn]
WarehouseWithTabBtn.OnClickedBtn = function(self)
  if self.fClickedCallBack then
    self.fClickedCallBack()
  end
end

-- Original source @WarehouseWithTabBtn.lua, lines 63-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:ClearDelayTipsTimer]
WarehouseWithTabBtn.ClearDelayTipsTimer = function(self)
  if self.hoverDelayHandle then
    Timer.CancelDelay(self.hoverDelayHandle)
    self.hoverDelayHandle = nil
  end
end

-- Original source @WarehouseWithTabBtn.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:FlushBtnTips]
WarehouseWithTabBtn.FlushBtnTips = function(self)
  self:_HideBtnTips()
end

-- Original source @WarehouseWithTabBtn.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:_ShowBtnTips]
WarehouseWithTabBtn.ShowBtnTips = function(self)
  self:ClearDelayTipsTimer()
  self.hoverDelayHandle = Timer.DelayCall(0.1, self._InternalShowBtnTips, self)
end

-- Original source @WarehouseWithTabBtn.lua, lines 79-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:_InternalShowBtnTips]
WarehouseWithTabBtn.InternalShowBtnTips = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
  if self._wtDFTipsAnchor then
    if self._btnType and self._btnType == InventoryConfig.WarehouseBtnType.ExtArrangeBtn then
      local contents = {}
      table.insert(contents, {
        id = UIName2ID.Assembled_CommonMessageTips_V1,
        data = {
          textContent = self.hoverDescription
        }
      })
      table.insert(contents, {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {
          textContent = InventoryConfig.Loc.ExtBtnClickedText
        }
      })
      table.insert(contents, {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {
          textContent = InventoryConfig.Loc.ExtBtnDoubleText
        }
      })
      self.hoverHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtTipsAnchor)
    else
      self.hoverHandle = Module.CommonTips:ShowAssembledTips({
        {
          id = UIName2ID.Assembled_CommonMessageTips_V2,
          data = {
            textContent = self.hoverDescription
          }
        }
      }, self._wtDFTipsAnchor)
    end
  end
end

-- Original source @WarehouseWithTabBtn.lua, lines 102-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:_HideBtnTips]
WarehouseWithTabBtn.HideBtnTips = function(self)
  self:ClearDelayTipsTimer()
  self:_InternalHideBtnTips()
end

-- Original source @WarehouseWithTabBtn.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:_InternalHideBtnTips]
WarehouseWithTabBtn.InternalHideBtnTips = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @WarehouseWithTabBtn.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:BindBtnClickedCallBack]
WarehouseWithTabBtn.BindBtnClickedCallBack = function(self, fClickedCallback, caller)
  self.fClickedCallBack = CreateCallBack(fClickedCallback, caller)
end

-- Original source @WarehouseWithTabBtn.lua, lines 125-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:ChangeState]
WarehouseWithTabBtn.ChangeState = function(self, bChange)
  local type = bChange and 1 or 0
  self:SetType(type)
end

-- Original source @WarehouseWithTabBtn.lua, lines 130-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseWithTabBtn][string:SetBtnType]
WarehouseWithTabBtn.SetBtnType = function(self, type)
  self._btnType = type
  self.hoverDescription = WarehouseWithTabBtn.MapBtnHoverDescription[type]
end

return WarehouseWithTabBtn
