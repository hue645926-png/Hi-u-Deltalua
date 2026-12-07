-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarHDBtnLogic
-- Debug sources: @CommonBarHDBtnLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarHDBtnLogic = {}

-- Original source @CommonBarHDBtnLogic.lua, lines 17-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDBtnLogic][string:_OnShowTips4Anchor]
CommonBarHDBtnLogic.OnShowTips4Anchor = function(topBarBtnCaller, tipAnchorUIID, ...)
  CommonBarHDBtnLogic._OnHideTips4Anchor(topBarBtnCaller)
  if tipAnchorUIID == nil or UITable[tipAnchorUIID] == nil then
    logerror("TopBarHDRightBtn:_ProcessShowTips4Anchor: tipAnchorUIID is nil, please check the config.")
    return
  end

  local function onTipLoaded(caller, uiIns)
    local tipsAnchor = topBarBtnCaller:GetTipsAnchor()
    if tipsAnchor == nil then
      logerror("TopBarHDRightBtn:_OnShowHoverTips: tipsAnchor is nil, please check the config.")
      return
    end
    tipsAnchor:BindTipsWidget(uiIns)
    if uiIns.CheckShowRecoverDetail then
      uiIns:CheckShowRecoverDetail()
    end
  end

  local curTipHandle = Facade.UIManager:AsyncShowUI(tipAnchorUIID, onTipLoaded, topBarBtnCaller, ...)
  topBarBtnCaller:SetTipsHandle(curTipHandle)
  return curTipHandle
end

-- Original source @CommonBarHDBtnLogic.lua, lines 40-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDBtnLogic][string:_OnHideTips4Anchor]
CommonBarHDBtnLogic.OnHideTips4Anchor = function(topBarBtnCaller)
  local tipsAnchor = topBarBtnCaller:GetTipsAnchor()
  if tipsAnchor == nil then
    logerror("TopBarHDRightBtn:_OnHideTips4Anchor: tipsAnchor is nil, please check the config.")
    return
  end
  tipsAnchor:UnBindTipsWidget()
  local curTipsHandle = topBarBtnCaller:GetTipsHandle()
  if curTipsHandle then
    Facade.UIManager:CloseUIByHandle(curTipsHandle)
    topBarBtnCaller:SetTipsHandle(nil)
  end
end

-- Original source @CommonBarHDBtnLogic.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDBtnLogic][string:CustomShowTipsAnchorHandler][string:Cybercafe]
CommonBarHDBtnLogic.CustomShowTipsAnchorHandler_Cybercafe = function(topBarBtnCaller)
  return CommonBarHDBtnLogic._OnShowCybercafeTips(topBarBtnCaller)
end

-- Original source @CommonBarHDBtnLogic.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDBtnLogic][string:CustomHideTipsAnchorHandler][string:Cybercafe]
CommonBarHDBtnLogic.CustomHideTipsAnchorHandler_Cybercafe = function(topBarBtnCaller)
  return CommonBarHDBtnLogic._OnHideCybercafeTips(topBarBtnCaller)
end

-- Original source @CommonBarHDBtnLogic.lua, lines 73-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDBtnLogic][string:_OnShowCybercafeTips]
CommonBarHDBtnLogic.OnShowCybercafeTips = function(topBarBtnCaller)
  if isinvalid(PriorityTipsTable) then
    return
  end
  if debugNetbar then
    local debugNetbarLogic = require("DFM.Business.Module.CommonBarModule.Debug.DebugNetbar")
    debugNetbarLogic.Begin()
  end
  local data = {}
  table.insert(data, {
    id = UIName2ID.Assembled_CommonMessageTips_V1,
    data = {
      textContent = Module.CommonBar.Config.Loc.Priority,
      styleRowId = "C001",
      fontStyleId = "Header3_28pt"
    }
  })
  local tips = {}
  local tipsCollege = {}
  local keyOrder = {}
  local bCollegePrivilege = Server.RoleInfoServer:IsCollegePrivilegeValid()
  local bNetbarPrivilege = Server.RoleInfoServer:IsNetBarPrivilegeValid()
  for _, v in pairs(PriorityTipsTable) do
    if v.bNetbar and CommonBarHDBtnLogic._CheckNetbarPrivilegeLevel(v.NetbarLevel) then
      local key = tostring(v.PriorityText)
      if not tips[key] then
        tips[key] = {
          text = v.PriorityText,
          ID = v.ID,
          value = v.NetbarValue
        }
        table.insert(keyOrder, key)
      end
    end
    if v.bCollege and bCollegePrivilege then
      local key = tostring(v.PriorityText)
      if not tipsCollege[key] then
        tipsCollege[key] = v
      end
    end
  end
  table.sort(keyOrder, function(a, b)
    return tips[a].ID < tips[b].ID
  end)
  local keyOrderCollege = {}
  for k, v in pairs(tipsCollege) do
    if not tips[k] then
      tips[k] = {
        text = v.PriorityText,
        ID = v.ID,
        value = v.CollegeValue
      }
      table.insert(keyOrderCollege, tostring(v.PriorityText))
    else
      tips[k].value = tips[k].value + v.CollegeValue
    end
  end
  table.sort(keyOrderCollege, function(a, b)
    return tipsCollege[a].ID < tipsCollege[b].ID
  end)
  if bCollegePrivilege and bNetbarPrivilege and keyOrderCollege[1] and keyOrder[1] then
    tips[keyOrder[1]].text = tips[keyOrder[1]].text .. tips[keyOrderCollege[1]].text
    table.remove(keyOrderCollege, 1)
  end
  for _, v in ipairs(keyOrderCollege) do
    table.insert(keyOrder, v)
  end
  for i, v in ipairs(keyOrder) do
    local text = StringUtil.Key2StrFormat(tips[v].text, {
      value = tips[v].value
    })
    table.insert(data, {
      id = UIName2ID.Assembled_CommonMessageTips_V5,
      data = {textContent = text}
    })
  end
  local tipsAnchor = topBarBtnCaller:GetTipsAnchor()
  local curTipsHandle = Module.CommonTips:ShowAssembledTips(data, tipsAnchor)
  topBarBtnCaller:SetTipsHandle(curTipsHandle)
  if debugNetbar then
    local debugNetbarLogic = require("DFM.Business.Module.CommonBarModule.Debug.DebugNetbar")
    debugNetbarLogic.End()
  end
  return curTipsHandle
end

-- Original source @CommonBarHDBtnLogic.lua, lines 157-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDBtnLogic][string:_OnHideCybercafeTips]
CommonBarHDBtnLogic.OnHideCybercafeTips = function(topBarBtnCaller)
  local tipsAnchor = topBarBtnCaller:GetTipsAnchor()
  local curTipsHandle = topBarBtnCaller:GetTipsHandle()
  if curTipsHandle then
    Module.CommonTips:RemoveAssembledTips(curTipsHandle, tipsAnchor)
    curTipsHandle = nil
  end
end

-- Original source @CommonBarHDBtnLogic.lua, lines 167-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDBtnLogic][string:_CheckNetbarPrivilegeLevel]
CommonBarHDBtnLogic.CheckNetbarPrivilegeLevel = function(level)
  local bNetbarPrivilege = Server.RoleInfoServer:IsNetBarPrivilegeValid()
  if not bNetbarPrivilege then
    return false
  end
  local netbarPrivilegeLevel = Server.RoleInfoServer:GetNetBarPrivilegeLevel()
  if netbarPrivilegeLevel == level then
    return true
  elseif level == nil then
    logerror("[TopBarHD] leonhxzhao PriorityTipsTable struct need update")
    return 0 < netbarPrivilegeLevel
  end
  return false
end

return CommonBarHDBtnLogic
