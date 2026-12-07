-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter
-- Debug sources: @ItemDetailContentAdapter.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentAdapter = {}

-- Original source @ItemDetailContentAdapter.lua, lines 14-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:Ctor]
ItemDetailContentAdapter.Ctor = function(self)
  self._wtName = self:Wnd("NameTxt", UITextBlock)
  self._wtName:Collapsed()
  self._wDesc = self:Wnd("wDesc", UITextBlock)
  self._wDesc:Collapsed()
  self._wtBufferWBP = self:Wnd("WBP_BufferWidget", UIWidgetBase)
  self._wtBufferBox = self:Wnd("wAdapterBufferBox", UIWidgetBase)
  self._wtFinetuneWBP = self:Wnd("WBP_BufferWidget_1", UIWidgetBase)
  self._wtFinetuneBufferBox = self:Wnd("wAdapterBufferBox_1", UIWidgetBase)
  self._itemInfo = nil
  self._listAdapterBuffInstanceID = {}
  self._listFinetuneBuffInstanceID = {}
  self.hasBuff = false
end

-- Original source @ItemDetailContentAdapter.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:OnOpen]
ItemDetailContentAdapter.OnOpen = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBufferBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtFinetuneBufferBox)
end

-- Original source @ItemDetailContentAdapter.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:OnHide]
ItemDetailContentAdapter.OnHide = function(self)
  itemDetailField:ClearCacheItemStruct()
end

-- Original source @ItemDetailContentAdapter.lua, lines 40-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:SetItem]
ItemDetailContentAdapter.SetItem = function(self, item)
  self._itemInfo = item
  self.hasBuff = false
  self:UpdateAdapterInfos(item)
  itemDetailField:SetCacheItemStruct(item)
end

-- Original source @ItemDetailContentAdapter.lua, lines 47-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:UpdateAdapterInfos]
ItemDetailContentAdapter.UpdateAdapterInfos = function(self, itemStruct)
  self:_ResetBuffInfo()
  self:_InternaUpdateBuffs()
  self:_InternaUpdateFinetuneBuffs()
end

-- Original source @ItemDetailContentAdapter.lua, lines 57-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:_GetBuffUIByInstanceID]
ItemDetailContentAdapter.GetBuffUIByInstanceID = function(self, instanceID)
  if instanceID == nil then
    return nil
  end
  local getWeakUiIns = Facade.UIManager:GetSubUI(self, UIName2ID.CommonBuffDesc, instanceID)
  local widget = getfromweak(getWeakUiIns)
  if widget then
    return widget
  end
  return nil
end

-- Original source @ItemDetailContentAdapter.lua, lines 69-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:_ResetBuffInfo]
ItemDetailContentAdapter.ResetBuffInfo = function(self)
  local waitRemoveInstanceIDList = {}
  for _, instanceID in ipairs(self._listAdapterBuffInstanceID) do
    local widget = self:_GetBuffUIByInstanceID(instanceID)
    if widget then
      widget:Hide(true, true)
    end
  end
  for _, instanceID in ipairs(self._listFinetuneBuffInstanceID) do
    local widget = self:_GetBuffUIByInstanceID(instanceID)
    if widget then
      widget:Hide(true, true)
    end
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 85-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:_InternaUpdateBuffs]
ItemDetailContentAdapter.InternaUpdateBuffs = function(self)
  local outInfo = WeaponHelperTool.GetProsAndConsByPartsIdType4(self._itemInfo.id)
  self._wtBufferWBP:Collapsed()
  local buffInfo = outInfo.buffInfo
  local debuffInfo = outInfo.debuffInfo
  if 0 < #buffInfo or 0 < #debuffInfo then
    self._wtBufferWBP:HitTestInvisible()
    self.hasBuff = True
  end
  self:_InternaBuffProcess(buffInfo, debuffInfo, self._listAdapterBuffInstanceID, self._wtBufferBox)
end

-- Original source @ItemDetailContentAdapter.lua, lines 97-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:_InternaUpdateFinetuneBuffs]
ItemDetailContentAdapter.InternaUpdateFinetuneBuffs = function(self)
  local buffInfo = {}
  local debuffInfo = {}
  self._wtFinetuneWBP:Collapsed()

  local function callback(CacheFinetuneData)
    if not self:IsVisible() then
      logwarning("ItemDetailContentAdapter:_InternaUpdateFinetuneBuffs: 资源加载异常或切换过快，此时不更新微调效果")
      return
    end
    local text = ""
    for _, data in pairs(CacheFinetuneData) do
      if data.Vaule >= 0 then
        text = Module.ItemDetail.Config.Loc.TuneBuffText
      else
        text = Module.ItemDetail.Config.Loc.TuneBuffText2
      end
      local StrVaule = string.format("%.2f", data.Vaule)
      StrVaule = string.gsub(StrVaule, "%.0+$", "")
      if data.IsDebuff then
        table.insert(debuffInfo, {
          txt = StringUtil.SequentialFormat(text, StrVaule, data.AttributeName),
          num = data.num
        })
      else
        table.insert(buffInfo, {
          txt = StringUtil.SequentialFormat(text, StrVaule, data.AttributeName),
          num = data.num
        })
      end
    end
    if 0 < #buffInfo or 0 < #debuffInfo then
      self.hasBuff = True
      self._wtFinetuneWBP:HitTestInvisible()
    else
      return
    end
    self:_InternaBuffProcess(buffInfo, debuffInfo, self._listFinetuneBuffInstanceID, self._wtFinetuneBufferBox)
    buffInfo = {}
    debuffInfo = {}
  end

  GunsmithFinetuneLogic.GetFinetuneData(GunsmithUIContextLogic.GetWeaponDescription4Frontend(), GunsmithUIContextLogic.GetFocusSocketGUID(), callback)
end

-- Original source @ItemDetailContentAdapter.lua, lines 151-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:_InternaBuffProcess]
ItemDetailContentAdapter.InternaBuffProcess = function(self, buffInfo, debuffInfo, buffInstanceID, parentPanel)
  local function processLogic(index, bPositive, info)
    local cacheInstanceID = buffInstanceID[index]
    
    local widget = self:_GetBuffUIByInstanceID(cacheInstanceID)
    if widget then
      widget:OnInitExtraData(info.txt, bPositive, info.num)
      widget:Show()
    else
      local weakUiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CommonBuffDesc, parentPanel, nil, info.txt, bPositive, info.num)
      if instanceID ~= 0 then
        table.insert(buffInstanceID, instanceID)
      else
        logerror("ItemDetailContentAdapter:_InternaBuffProcess: 添加子UI失败!")
      end
    end
  end

  local function fLoadFinLogic()
    local index = 0
    for _, info in ipairs(buffInfo) do
      index = index + 1
      processLogic(index, true, info)
    end
    for _, info in ipairs(debuffInfo) do
      index = index + 1
      processLogic(index, false, info)
    end
  end

  local function fLoadFinCallback(mapPath2ResIns)
    fLoadFinLogic()
  end

  if Facade.UIManager:CheckUIHasBeenLoaded(UIName2ID.CommonBuffDesc) then
    fLoadFinLogic()
  else
    Facade.UIManager:AsyncLoadUIResOnly(UIName2ID.CommonBuffDesc, fLoadFinCallback, nil)
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 201-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:OnClose]
ItemDetailContentAdapter.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBufferBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtFinetuneBufferBox)
  self._listAdapterBuffInstanceID = {}
  self._listFinetuneBuffInstanceID = {}
end

-- Original source @ItemDetailContentAdapter.lua, lines 208-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:_InternaUpdateDesc]
ItemDetailContentAdapter.InternaUpdateDesc = function(self)
  local outStr = self._itemInfo.description
  self._wDesc:SetText(outStr)
end

return ItemDetailContentAdapter
