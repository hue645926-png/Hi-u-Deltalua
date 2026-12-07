-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIGlobalConst.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIGlobalConst = {}

-- Original source @UIGlobalConst.lua, lines 17-49.
-- First live path: PRIMARY._G[string:UIName2ID][string:RevertToPlanB].<upvalue:GetLuaBpCfgTable>
UIGlobalConst.UIName2ID_RevertToPlanB = function()
  if not LuaBpCfgTable then
    LuaBpCfgTable = Facade.TableManager:GetTable("LuaAsset/LuaBpAssetConfig")
    if not LuaBpCfgTable then
      logwarning("GetLuaBpCfgTable: Failed to get LuaAsset/LuaBpAssetConfig table")
      LuaBpCfgTable = {}
    end
    local osTable = Facade.TableManager:GetTable("LuaAsset/LuaBpAssetConfig_OS")
    if osTable then
      do
        local mainTable = LuaBpCfgTable
        LuaBpCfgTable = setmetatable({}, {
          __index = function(_, k)
            local v = mainTable[k]
            if v ~= nil then
              return v
            end
            return osTable[k]
          end
        })
      end
    end
  end
  return LuaBpCfgTable
end

-- Original source @UIGlobalConst.lua, lines 39-43.
-- First live path: PRIMARY._G[string:UIName2ID][string:RevertToPlanB].<upvalue:GetLuaBpCfgTable>.<upvalue:LuaBpCfgTable>.<metatable>[string:__index]
UIGlobalConst.UIName2ID_RevertToPlanB_index = function(_, k)
  local v = mainTable[k]
  if v ~= nil then
    return v
  end
  return osTable[k]
end

-- Original source @UIGlobalConst.lua, lines 52-61.
-- First live path: PRIMARY._G[string:UITable].<metatable>[string:__newindex].<upvalue:GetLuaBpCfgDebugTable>
UIGlobalConst.UITable_newindex = function()
  if not LuaBpCfgDebugTable and IsInEditor() then
    LuaBpCfgDebugTable = Facade.TableManager:GetTable("LuaAsset/LuaBpAssetConfigDebug")
    if not LuaBpCfgDebugTable then
      logwarning("GetLuaBpCfgDebugTable: Failed to get LuaAsset/LuaBpAssetConfigDebug table")
      LuaBpCfgDebugTable = {}
    end
  end
  return LuaBpCfgDebugTable or {}
end

-- Original source @UIGlobalConst.lua, lines 64-79.
-- First live path: PRIMARY._G[string:UITable].<metatable>[string:__newindex].<upvalue:GetLuaBpAssetConfigPCSplit>
UIGlobalConst.UITable_newindex__L64_79 = function()
  if not LuaBpAssetConfigPCSplit then
    if DFHD_LUA == 1 then
      LuaBpAssetConfigPCSplit = Facade.TableManager:GetTable("LuaAsset/LuaBpAssetConfigPCSplit")
      if not LuaBpAssetConfigPCSplit then
        logwarning("GetLuaBpAssetConfigPCSplit: Failed to get LuaAsset/LuaBpAssetConfigPCSplit table")
        LuaBpAssetConfigPCSplit = {}
      end
    else
      LuaBpAssetConfigPCSplit = {}
    end
  end
  return LuaBpAssetConfigPCSplit
end

-- Original source @UIGlobalConst.lua, lines 118-133.
-- First live path: PRIMARY._G[string:UIName2ID][string:GetBPPathByID]
UIGlobalConst.UIName2ID_GetBPPathByID = function(id)
  local uiSettings = UITable[id]
  if uiSettings then
    if uiSettings.BPPath then
      return uiSettings.BPPath
    else
      logbox(string.format("No found of BPPath. Check whether multiple UITable objects with the same UIName2ID are defined, causing data loss. BPkey:[%s] LuaPath:[%s]", uiSettings.BPKey, uiSettings.LuaPath))
      return nil
    end
  else
    logerror("ERROR:UISettings is nil, Not found BPPath for " .. id, UIName2ID.GetNameByID(id))
    return nil
  end
end

-- Original source @UIGlobalConst.lua, lines 134-153.
-- First live path: PRIMARY._G[string:UIName2ID][string:GetBPFullPathByID]
UIGlobalConst.UIName2ID_GetBPFullPathByID = function(id)
  if id == nil then
    logerror("ERROR:UISettings is nil, id is nil")
    return nil
  end
  local uiSettings = UITable[id]
  if uiSettings then
    if uiSettings.FullPath then
      return uiSettings.FullPath
    else
      logbox(string.format("No found of FullPath. Check whether multiple UITable objects with the same UIName2ID are defined, causing data loss. BPkey:[%s] LuaPath:[%s]", uiSettings.BPKey, uiSettings.LuaPath))
      return nil
    end
  else
    logerror("ERROR:UISettings is nil, Not found FullPath for " .. id, UIName2ID.GetNameByID(id))
    return nil
  end
end

-- Original source @UIGlobalConst.lua, lines 154-158.
-- First live path: PRIMARY._G[string:UIName2ID][string:GetNameByID]
UIGlobalConst.UIName2ID_GetNameByID = function(id)
  if id and UIMapId2Name then
    return UIMapId2Name[id]
  end
end

-- Original source @UIGlobalConst.lua, lines 159-172.
-- First live path: PRIMARY._G[string:UIName2ID][string:GetBPKeyByID]
UIGlobalConst.UIName2ID_GetBPKeyByID = function(id)
  if id == nil then
    logerror("ERROR:UISettings is nil, id is nil")
    return nil
  end
  if id == DummyUINavID then
    return "DummyBPKey"
  end
  local uiSettings = UITable[id]
  if uiSettings then
    return uiSettings.BPKey
  end
  return nil
end

-- Original source @UIGlobalConst.lua, lines 173-208.
-- First live path: PRIMARY._G[string:UIName2ID][string:RevertToPlanB]
UIGlobalConst.UIName2ID_RevertToPlanB__L173_208 = function(id)
  if bNeedPlanB then
    local uiSettings = UITable[id]
    if uiSettings then
      local planBConfig = uiSettings.CommonPlanBConfig
      if planBConfig and not planBConfig.bReverted then
        uiSettings.UINavID = id
        uiSettings.BPPath = planBConfig.BPPath
        uiSettings.FullPath = planBConfig.FullPath
        uiSettings.ResSplitConfig = ESplitConfig.Common
        uiSettings.CommonPlanBConfig = {bReverted = true}
        local bpConfigRow = GetLuaBpCfgTable()[uiSettings.BPKey]
        if bpConfigRow then
          local bpClassName = bpConfigRow.BPClassName
          uiSettings.BPClassName = bpClassName
          if bpClassName then
            UIBPCls2LuaPath[bpClassName] = uiSettings.LuaPath
            UIBPCls2ID[bpClassName] = id
            UIBPPath2Cls[uiSettings.BPPath] = bpClassName
            fRegisterUISetting(bpClassName, uiSettings)
          else
            logbox(string.format("[Error] : BPClassName [%s] is not in LuaBpAssetConfig Table", bpClassName))
          end
          return true
        end
      end
    end
  end
  return false
end

-- Original source @UIGlobalConst.lua, lines 209-222.
-- First live path: PRIMARY._G[string:UIName2ID][string:GetIsOnShelveByID]
UIGlobalConst.UIName2ID_GetIsOnShelveByID = function(id)
  local uiSettings = UITable[id]
  if uiSettings and uiSettings.PublishType then
    if UGPUserInterfaceUtil and UGPUserInterfaceUtil.FindConsoleVariable_Int32("r.DebugEnableOffShelveUI") == 1 then
      return false
    end
    if uiSettings.PublishType == EPackagingConfigurations.Deprecated or uiSettings.PublishType == EPackagingConfigurations.Test and VersionUtil.IsShipping() then
      logerror("当前加载资源配置下架，BPKey=", uiSettings.BPKey, "PublishType=", uiSettings.PublishType, "OffShelve, 请检查是否需要屏蔽打开UI的入口")
      return false
    end
  end
  return true
end

-- Original source @UIGlobalConst.lua, lines 223-254.
-- First live path: PRIMARY._G[string:UIName2ID][string:GetIsMountedByID]
UIGlobalConst.UIName2ID_GetIsMountedByID = function(id)
  if _WITH_EDITOR == 1 or not bNeedPakMountCheck then
    return true
  end
  local uiSettings = UITable[id]
  if uiSettings and uiSettings.Category and uiSettings.FullPath then
    local errTip = ""
    if uiSettings.Category ~= "" then
      if UGPUserInterfaceUtil and UGPUserInterfaceUtil.FindConsoleVariable_Int32("r.DebugUIPakNotDownload") == 1 then
        errTip = "当前加载的资源所属分包尚未mount，PakName=" .. uiSettings.Category .. "  BPKey=" .. uiSettings.BPKey .. "  FullPath=" .. UIName2ID.GetBPFullPathByID(id)
      elseif ResPathUtil.GetModuleStateByModuleName and ResPathUtil.GetModuleStateByModuleName(uiSettings.Category) == 1 then
        loginfo("UIName2ID.GetIsMountedByID:  mounted, PakName=" .. uiSettings.Category .. "  BPKey=" .. uiSettings.BPKey .. "  FullPath=" .. UIName2ID.GetBPFullPathByID(id) .. " PublishType=" .. uiSettings.PublishType)
        return true
      else
        errTip = "当前加载的资源所属分包尚未mount，PakName=" .. uiSettings.Category .. "  BPKey=" .. uiSettings.BPKey .. "  FullPath=" .. UIName2ID.GetBPFullPathByID(id)
      end
    else
      errTip = "LuabpAssetConfig 存在未配置的Category，BPKey=" .. uiSettings.BPKey
    end
    if xpcall_err_handle_lua then
      local errStack = errTip .. "\n" .. debug.traceback_slow() .. "\n" .. inspectlocal(1)
      xpcall_err_handle_lua(errTip, errStack)
    end
    return false
  end
  return true
end

-- Original source @UIGlobalConst.lua, lines 257-264.
-- First live path: PRIMARY._G[string:UIName2ID].<metatable>[string:__index]
UIGlobalConst.UIName2ID_index = function(tb, k)
  tb._index = tb._index + 1
  rawset(tb, k, tb._index)
  UIMapId2Name[tb._index] = k
  return tb._index
end

-- Original source @UIGlobalConst.lua, lines 340-528.
-- First live path: PRIMARY._G[string:UITable].<metatable>[string:__newindex]
UIGlobalConst.UITable_newindex__L340_528 = function(tb, k, v)
  if not IsLuaFileAvaliableOnThisPlatform(v.LuaPath) then
    rawset(tb, k, DummyUISettings)
    loginfo("Platform UITable ignored", v.LuaPath)
    return
  end
  if v.BPKey then
    local bpConfigRow = GetLuaBpCfgTable()[v.BPKey]
    if bpConfigRow then
      v.UINavID = k
      v.BPPath = bpConfigRow.BPPath
      v.FullPath = bpConfigRow.FullPath
      v.ResSplitConfig = ESplitConfig.Common
      v.IsAnimBlock = setdefault(v.IsAnimBlock, true)
      v.IsAnimPreview = setdefault(v.IsAnimPreview, false)
      v.IsTransitionEnable = setdefault(v.IsTransitionEnable, true)
      v.PublishType = setdefault(bpConfigRow.PublishType, EPackagingConfigurations.Shipping)
      v.Category = setdefault(bpConfigRow.Category, "")
      local inBPName = string.match(v.BPPath, ".*%.(.*)")
      if inBPName then
        v.AnimInName = inBPName .. "_in"
        v.AnimOutName = inBPName .. "_out"
      else
        logbox(string.format("[Error] : BPPath [%s] is not in LuaBpAssetConfig Table", v.BPPath))
      end
      local bSplit = false
      if not bSplitMuted and bpConfigRow.LuaBPConfigSplit ~= 0 and DFHD_LUA == 1 and (bpConfigRow.LuaBPConfigSplit == EBPConfigSplitFlag.PlatfromSplit_PC_PS5 or bpConfigRow.LuaBPConfigSplit == EBPConfigSplitFlag.PlatfromSplit_PC) then
        local bpConfigRowPCSplit = GetLuaBpAssetConfigPCSplit()[v.BPKey]
        if not bpConfigRowPCSplit then
          local bpKeyFindCurTable = tostring(v.BPKey) .. "_PC_S"
          bpConfigRowPCSplit = GetLuaBpCfgTable()[bpKeyFindCurTable]
        end
        if bpConfigRowPCSplit then
          v.UINavID = k
          v.BPPath = bpConfigRowPCSplit.BPPath
          v.FullPath = bpConfigRowPCSplit.FullPath
          v.ResSplitConfig = ESplitConfig.PCSplit
          if bNeedPlanB then
            v.CommonPlanBConfig = {
              BPPath = bpConfigRow.BPPath,
              FullPath = bpConfigRow.FullPath,
              bReverted = false
            }
          end
          local bpClassName = bpConfigRowPCSplit.BPClassName
          v.BPClassName = bpClassName
          if bpClassName then
            UIBPCls2LuaPath[bpClassName] = v.LuaPath
            UIBPCls2ID[bpClassName] = k
            UIBPPath2Cls[v.BPPath] = bpClassName
            fRegisterUISetting(bpClassName, v)
            bSplit = true
          else
            logbox(string.format("[Error] : BPClassName [%s] is not in LuaBpAssetConfig Table", bpClassName))
          end
        end
      end
      if not bSplit then
        local bpClassName = bpConfigRow.BPClassName
        v.BPClassName = bpClassName
        if bpClassName then
          UIBPCls2LuaPath[bpClassName] = v.LuaPath
          UIBPCls2ID[bpClassName] = k
          UIBPPath2Cls[v.BPPath] = bpClassName
          fRegisterUISetting(bpClassName, v)
        else
          logbox(string.format("[Error] : BPClassName [%s] is not in LuaBpAssetConfig Table", bpClassName))
        end
      end
      local layerType = v.UILayer
      if _WITH_EDITOR == 1 and (layerType == EUILayer.HUD_ScreenEffect or layerType == EUILayer.HUD_Mark or layerType == EUILayer.HUD_Hint or layerType == EUILayer.HUD_Common or layerType == EUILayer.HUD_Feedback or layerType == EUILayer.HUD_Touch or layerType == EUILayer.HUD_Popup or layerType == EUILayer.HUD_LargePopup) then
        logerror("UIName2ID: " .. k .. " should change LayerType to EUILayer.HUD, Please use 'ZOrderBase = EHUDBaseZorder.LargePopup,' instead")
      end
      v.bNeedHUDSafeZone = layerType ~= EUILayer.HUD or v.bInSafeZone ~= false
      if v.ReConfig then
        v.ReConfig.IsPoolEnable = setdefault(v.ReConfig.IsPoolEnable, false)
        if v.ReConfig.IsPoolEnable then
          v.ReConfig.IsPoolEnableLow = setdefault(v.ReConfig.IsPoolEnableLow, true)
        else
          v.ReConfig.IsPoolEnableLow = setdefault(v.ReConfig.IsPoolEnableLow, false)
        end
      end
      v.IsReleaseClearRef = true
    elseif IsInEditor() then
      local bpDebugConfigRow = GetLuaBpCfgDebugTable()[v.BPKey]
      if bpDebugConfigRow then
        v.UINavID = k
        v.BPPath = bpDebugConfigRow.BPPath
        v.FullPath = bpDebugConfigRow.FullPath
        v.ResSplitConfig = ESplitConfig.Common
        v.IsAnimBlock = setdefault(v.IsAnimBlock, true)
        v.IsAnimPreview = setdefault(v.IsAnimPreview, false)
        v.IsTransitionEnable = setdefault(v.IsTransitionEnable, true)
        if v.BPPath then
          local inBPName = string.match(v.BPPath, ".*%.(.*)")
          if inBPName then
            v.AnimInName = inBPName .. "_in"
            v.AnimOutName = inBPName .. "_out"
          else
            logbox(string.format("[Error] : BPPath [%s] is not in LuaBpAssetConfig Table", v.BPPath))
          end
          local bpClassName = bpDebugConfigRow.BPClassName
          v.BPClassName = bpClassName
          if bpClassName then
            UIBPCls2LuaPath[bpClassName] = v.LuaPath
            UIBPCls2ID[bpClassName] = k
            UIBPPath2Cls[v.BPPath] = bpClassName
            fRegisterUISetting(bpClassName, v)
          else
            logbox(string.format("[Error] : BPClassName [%s] is not in LuaBpAssetConfig Table", bpClassName))
          end
          local layerType = v.UILayer
          if _WITH_EDITOR == 1 and (layerType == EUILayer.HUD_ScreenEffect or layerType == EUILayer.HUD_Mark or layerType == EUILayer.HUD_Hint or layerType == EUILayer.HUD_Common or layerType == EUILayer.HUD_Feedback or layerType == EUILayer.HUD_Touch or layerType == EUILayer.HUD_Popup or layerType == EUILayer.HUD_LargePopup) then
            logerror("UIName2ID: " .. k .. " should change LayerType to EUILayer.HUD, Please use 'ZOrderBase = EHUDBaseZorder.LargePopup,' instead")
          end
          v.bNeedHUDSafeZone = layerType ~= EUILayer.HUD or v.bInSafeZone ~= false
          if v.ReConfig then
            v.ReConfig.IsPoolEnable = setdefault(v.ReConfig.IsPoolEnable, false)
            if v.ReConfig.IsPoolEnable then
              v.ReConfig.IsPoolEnableLow = setdefault(v.ReConfig.IsPoolEnableLow, true)
            else
              v.ReConfig.IsPoolEnableLow = setdefault(v.ReConfig.IsPoolEnableLow, false)
            end
          end
          v.IsReleaseClearRef = true
        else
          logerror("LuaBpCfgDebugTable.BPPath is nil", v.BPKey, v.BPPath)
        end
      else
        logbox(string.format("[Error] : BPKey [%s] is not in LuaBpAssetConfig Table", v.BPKey))
      end
    else
      logbox(string.format("[Error] : BPKey [%s] is not in LuaBpAssetConfig Table", v.BPKey))
    end
  else
    logbox("The BPPath configuration is obsolete. Please use BPKey")
  end
  if IsDynamicUDEnabled() and type(v) == "table" then
    local ud = UITableUD:New()
    for kk, vv in pairs(v) do
      ud[kk] = vv
    end
    rawset(tb, k, ud)
  else
    rawset(tb, k, v)
  end
end

-- Original source @UIGlobalConst.lua, lines 540-544.
-- First live path: PRIMARY._G[string:HUDName2ID].<metatable>[string:__index]
UIGlobalConst.HUDName2ID_index = function(tb, k)
  tb._index = tb._index + 1
  rawset(tb, k, tb._index)
  return tb._index
end

-- Original source @UIGlobalConst.lua, lines 563-565.
-- First live path: PRIMARY._G[string:HUDTable].<metatable>[string:__newindex]
UIGlobalConst.HUDTable_newindex = function(tb, k, v)
  rawset(tb, k, v)
end

-- Original source @UIGlobalConst.lua, lines 722-724.
-- First live path: PRIMARY._G[string:is_ui_invalid]
UIGlobalConst.is_ui_invalid = function(uiIns)
  return uiIns == nil or hasdestroy(uiIns) or isinvalid(uiIns) or uiIns.__cppinst == nil
end

return UIGlobalConst
