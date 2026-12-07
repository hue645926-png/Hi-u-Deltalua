-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows
-- Debug sources: @CommonRenamePopWindows.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonRenamePopWindows = {}

-- Original source @CommonRenamePopWindows.lua, lines 16-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:Ctor]
CommonRenamePopWindows.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fOnCloseButtonClicked = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fOnCloseButtonClicked)
  self._wtCommonInputBoxWithBtn = UIUtil.WndInputBoxWithBtn(self, "WBP_InputBoxWithBtn", INPUT_MAX_LENGTH, nil, CreateCallBack(self._OnCommonInputBoxTextChanged, self), CreateCallBack(self._OnCommonInputBoxTextCommitted, self), nil, nil, nil)
  self._wt_WBP_inputBox = self._wtCommonInputBoxWithBtn.wtEditableTextBox
  self.wtContent = self:Wnd("DFTextBlock_74", UITextBlock)
  self._renameUIParam = nil
end

-- Original source @CommonRenamePopWindows.lua, lines 36-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:Destroy]
CommonRenamePopWindows.Destroy = function(self)
  self._wt_WBP_inputBox = nil
  self._renameUIParam = nil
end

-- Original source @CommonRenamePopWindows.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:OnInitExtraData]
CommonRenamePopWindows.OnInitExtraData = function(self, renameUIParam)
  logwarning("CommonRenamePopWindows:OnInitExtraData")
  self._renameUIParam = renameUIParam
end

-- Original source @CommonRenamePopWindows.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:OnShowBegin]
CommonRenamePopWindows.OnShowBegin = function(self)
  self:OnProcessUI()
end

-- Original source @CommonRenamePopWindows.lua, lines 60-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:OnHide]
CommonRenamePopWindows.OnHide = function(self)
end

-- Original source @CommonRenamePopWindows.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_OnCommonInputBoxTextChanged]
CommonRenamePopWindows.OnCommonInputBoxTextChanged = function(self, text)
  logerror("CommonRenamePopWindows:_OnCommonInputBoxTextChanged -- text: ", text)
  self:_OnCommonInputBoxTextCheck()
end

-- Original source @CommonRenamePopWindows.lua, lines 68-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_OnCommonInputBoxTextCommitted]
CommonRenamePopWindows.OnCommonInputBoxTextCommitted = function(self, fixText, commitType)
  self:_OnCommonInputBoxTextCheck()
end

-- Original source @CommonRenamePopWindows.lua, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_OnInputCommonBtnClicked]
CommonRenamePopWindows.OnInputCommonBtnClicked = function(self, curText)
  logerror("CommonRenamePopWindows:_OnInputCommonBtnClicked -- curText: ", curText)
  self:_OnCommonInputBoxTextCheck()
end

-- Original source @CommonRenamePopWindows.lua, lines 78-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_OnCommonInputBoxTextCheck]
CommonRenamePopWindows.OnCommonInputBoxTextCheck = function(self)
  local importText = self._wt_WBP_inputBox:GetText()
  local bIsValid = self:_InteralIsValidString(importText)
  if not bIsValid then
    importText = nil
  end
end

-- Original source @CommonRenamePopWindows.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_InteralIsValidString]
CommonRenamePopWindows.InteralIsValidString = function(self, str)
  return str ~= nil and string.len(str) ~= 0
end

-- Original source @CommonRenamePopWindows.lua, lines 91-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:OnProcessUI]
CommonRenamePopWindows.OnProcessUI = function(self)
  local bIsValid = isvalid(self._renameUIParam)
  if not bIsValid then
    self:_InternalUpdateDefault()
    return
  end
  self:_InternalUpdateUI()
end

-- Original source @CommonRenamePopWindows.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_InternalUpdateUI]
CommonRenamePopWindows.InternalUpdateUI = function(self)
  self:_InternalSetTitleUI()
  self:_InternalSetContentUI()
  self:_InternalSetInputBoxUI()
  self:_InternalSetBtnUI()
end

-- Original source @CommonRenamePopWindows.lua, lines 110-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_InternalSetTitleUI]
CommonRenamePopWindows.InternalSetTitleUI = function(self)
  local title = self._renameUIParam:SetTitle()
  local bIsValid = self:_InteralIsValidString(title)
  if not bIsValid then
    return
  end
  self._wtCommonPopWinV2:SetTitle(title)
end

-- Original source @CommonRenamePopWindows.lua, lines 119-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_InternalSetContentUI]
CommonRenamePopWindows.InternalSetContentUI = function(self)
  local content = self._renameUIParam:GetContent()
  local bIsValid = self:_InteralIsValidString(content)
  if not bIsValid then
    return
  end
  self.wtContent:SetText(content)
end

-- Original source @CommonRenamePopWindows.lua, lines 128-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_InternalSetInputBoxUI]
CommonRenamePopWindows.InternalSetInputBoxUI = function(self)
  local inputHintText = self._renameUIParam:GetInputBoxHintText()
  local bIsValid = self:_InteralIsValidString(inputHintText)
  if bIsValid then
    self._wt_WBP_inputBox:SetHintText(inputHintText)
  end
  local inputText = self._renameUIParam:GetInputBoxText()
  bIsValid = self:_InteralIsValidString(inputText)
  if bIsValid then
    self._wt_WBP_inputBox:SetText(inputText)
  end
end

-- Original source @CommonRenamePopWindows.lua, lines 142-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_InternalSetBtnUI]
CommonRenamePopWindows.InternalSetBtnUI = function(self)
  local eEConfirmBtnType = self._renameUIParam:GetConfirmBtnType()
  local fCallback = self._renameUIParam:GetCallback()
  local caller = self._renameUIParam:GetCaller()
  local mapHandleType2BindData = {}
  if fCallback then
    self._fClickCallback = CreateCallBack(fCallback, caller)
    mapHandleType2BindData = {
      {
        fClickCallback = self.OnHandleCallBack,
        caller = self
      }
    }
  end
  self._wtCommonPopWinV2:SetConfirmBtnType(eEConfirmBtnType, mapHandleType2BindData)
end

-- Original source @CommonRenamePopWindows.lua, lines 159-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:OnHandleCallBack]
CommonRenamePopWindows.OnHandleCallBack = function(self)
  local importText = self._wt_WBP_inputBox:GetText()
  if self._fClickCallback then
    self._fClickCallback(importText)
  end
end

-- Original source @CommonRenamePopWindows.lua, lines 166-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_InternalGetConfirmBtnType]
CommonRenamePopWindows.InternalGetConfirmBtnType = function(self)
  local eEConfirmBtnType = self._renameUIParam:GetConfirmBtnType()
  local mapHandleType2BindData = self._renameUIParam:GetMapHandleType2BindData()
  local bNeedBlock = self._renameUIParam:GetNeedBlock()
  local bIsValid = isvalid(eEConfirmBtnType) and isvalid(mapHandleType2BindData)
  if bIsValid then
    return eEConfirmBtnType, mapHandleType2BindData, bNeedBlock
  end
  return CommonPopWindows.EConfirmBtnType.None, nil, nil
end

-- Original source @CommonRenamePopWindows.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:_OnCloseBtnClick]
CommonRenamePopWindows.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonRenamePopWindows.lua, lines 182-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRenamePopWindows][string:OnNavBack]
CommonRenamePopWindows.OnNavBack = function(self)
  self:_OnCloseBtnClick()
  return true
end

return CommonRenamePopWindows
