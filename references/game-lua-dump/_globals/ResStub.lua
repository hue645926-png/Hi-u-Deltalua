-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ResStub.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ResStub = {}

-- Original source @ResStub.lua, lines 14-23.
-- First live path: PRIMARY._G[string:SetIsStubOptLuaRefLowMemoryOnly]
ResStub.SetIsStubOptLuaRefLowMemoryOnly = function(bLowMemoryOnly)
  bLowMemoryOnly = bLowMemoryOnly or false
  if bLowMemoryOnly then
    local GUILowMemoryEnable = UKismetSystemLibrary.GetConsoleVariableIntValue("r.GUILowMemoryEnable")
    bOptLuaRef = GUILowMemoryEnable == 1
  else
    bOptLuaRef = true
  end
end

-- Original source @ResStub.lua, lines 29-32.
-- First live path: PRIMARY._G[string:ResStub][string:GenResStubId]
ResStub.ResStub_GenResStubId = function()
  ResStubIdSeed = ResStubIdSeed + 1
  return ResStubIdSeed
end

-- Original source @ResStub.lua, lines 36-47.
-- First live path: PRIMARY._G[string:ResStub][string:Ctor]
ResStub.ResStub_Ctor = function(self, stubName, bWeakRef)
  self.bWeakRef = setdefault(bWeakRef, false)
  if self.bWeakRef then
    self._mapPath2ResRefs = setmetatable({}, weakmeta_value)
  else
    self._mapPath2ResRefs = {}
  end
  self.stubName = setdefault(stubName, "ResStubDefaultName")
  self.stubId = ResStub.GenResStubId()
end

-- Original source @ResStub.lua, lines 49-51.
-- First live path: PRIMARY._G[string:ResStub][string:GetResRefs]
ResStub.ResStub_GetResRefs = function(self)
  return self._mapPath2ResRefs
end

-- Original source @ResStub.lua, lines 55-85.
-- First live path: PRIMARY._G[string:ResStub][string:AddResRef]
ResStub.ResStub_AddResRef = function(self, resPath, resInst)
  if self._mapPath2ResRefs[resPath] ~= resInst then
    local oldResInst = self._mapPath2ResRefs[resPath]
    if oldResInst then
      self._mapPath2ResRefs[resPath] = nil
      if bOptLuaRef then
        if not VersionUtil.IsShipping() then
          logwarning("[Low Memory Log - UIResRef] ResStub:AddResRef() Remove ResStub Ref, stub", self.stubName, oldResInst, resPath)
        end
        if self.stubName == "stubUIImageRes" then
          RefUtil.RemoveRef(resInst)
        else
          Facade.UIManager:UpdateUIResStubRefCount(oldResInst, resPath)
        end
      end
    end
    self._mapPath2ResRefs[resPath] = resInst
    if bOptLuaRef then
      if not VersionUtil.IsShipping() then
        logwarning("[Low Memory Log - UIResRef] ResStub:AddResRef() Add ResStub Ref, stub", self.stubName, resInst, resPath)
      end
      if self.stubName == "stubUIImageRes" then
        RefUtil.AddRef(resInst)
      else
        Facade.UIManager:UpdateUIResStubRefCount(resInst, resPath)
      end
    end
  end
  return resInst
end

-- Original source @ResStub.lua, lines 89-123.
-- First live path: PRIMARY._G[string:ResStub][string:MergeResRefs]
ResStub.ResStub_MergeResRefs = function(self, mapPath2ResIns)
  if not mapPath2ResIns then
    return
  end
  for resPath, resInst in pairs(mapPath2ResIns) do
    if self._mapPath2ResRefs[resPath] ~= resInst then
      local oldResInst = self._mapPath2ResRefs[resPath]
      if oldResInst then
        self._mapPath2ResRefs[resPath] = nil
        if bOptLuaRef then
          if not VersionUtil.IsShipping() then
            logwarning("[Low Memory Log - UIResRef] ResStub:MergeResRefs() Remove ResStub Ref, stub", self.stubName, oldResInst, resPath)
          end
          if self.stubName == "stubUIImageRes" then
            RefUtil.RemoveRef(oldResInst)
          else
            Facade.UIManager:UpdateUIResStubRefCount(oldResInst, resPath)
          end
        end
      end
      self._mapPath2ResRefs[resPath] = resInst
      if bOptLuaRef then
        if not VersionUtil.IsShipping() then
          logwarning("[Low Memory Log - UIResRef] ResStub:MergeResRefs() Add ResStub Ref, stub", self.stubName, resInst, resPath)
        end
        if self.stubName == "stubUIImageRes" then
          RefUtil.AddRef(resInst)
        else
          Facade.UIManager:UpdateUIResStubRefCount(resInst, resPath)
        end
      end
    end
    return resInst
  end
end

-- Original source @ResStub.lua, lines 125-150.
-- First live path: PRIMARY._G[string:ResStub][string:ClearAllResRefs]
ResStub.ResStub_ClearAllResRefs = function(self)
  local mapPath2ResRefsTemp = {}
  if bOptLuaRef then
    mapPath2ResRefsTemp = clone(self._mapPath2ResRefs)
  end
  if self.bWeakRef then
    self._mapPath2ResRefs = setmetatable({}, weakmeta_value)
  else
    self._mapPath2ResRefs = {}
  end
  if bOptLuaRef then
    logwarning("[Low Memory Log - UIResRef] ResStub:ClearAllResRefs() Remove ResStub Ref, stub", self.stubName)
    local logReason = self.stubName .. ":ClearAllResRefs"
    for resPath, resInst in pairs(mapPath2ResRefsTemp) do
      if isvalid(resInst) then
        self:InternalPrintClearLog(resPath, resInst, logReason)
        if self.stubName == "stubUIImageRes" then
          RefUtil.RemoveRef(resInst)
        else
          Facade.UIManager:UpdateUIResStubRefCount(resInst, resPath)
        end
      end
    end
  end
  SetIsStubOptLuaRefLowMemoryOnly(bLowMemoryOnly)
end

-- Original source @ResStub.lua, lines 152-168.
-- First live path: PRIMARY._G[string:ResStub][string:ClearResRefByPath]
ResStub.ResStub_ClearResRefByPath = function(self, resPath)
  local resInst = self._mapPath2ResRefs[resPath]
  self._mapPath2ResRefs[resPath] = nil
  if resInst ~= nil and bOptLuaRef then
    if not VersionUtil.IsShipping() then
      logwarning("[Low Memory Log - UIResRef] ResStub:ClearResRefByPath() Remove ResStub Ref, stub", self.stubName, resInst, resPath)
    end
    if self.stubName == "stubUIImageRes" then
      RefUtil.RemoveRef(resInst)
    else
      Facade.UIManager:UpdateUIResStubRefCount(resInst, resPath)
    end
  end
  return resInst
end

-- Original source @ResStub.lua, lines 170-173.
-- First live path: PRIMARY._G[string:ResStub][string:InternalClearResRefWithLog]
ResStub.ResStub_InternalClearResRefWithLog = function(self, resPath, logReason)
  local resInst = self:ClearResRefByPath(resPath)
  self:InternalPrintClearLog(resPath, resInst, logReason)
end

-- Original source @ResStub.lua, lines 175-189.
-- First live path: PRIMARY._G[string:ResStub][string:InternalPrintClearLog]
ResStub.ResStub_InternalPrintClearLog = function(self, resPath, resInst, logReason)
  if resInst and not VersionUtil.IsShipping() then
    local uiPath = ResPathUtil.ConvertUIBPPathByFullPath(resPath)
    if uiPath then
      local className = UIBPPath2Cls[uiPath]
      if className then
        local uiNavId = UIBPCls2ID[className]
        local uiSetting = UITable[uiNavId]
        logwarning("[Low Memory Log - UIResRef - UIBPClassRefEnd] ClearResRefByPath " .. logReason, uiNavId, UIName2ID.GetNameByID(uiNavId), resInst, uiSetting.BPKey, uiSetting.FullPath)
        Facade.UIManager:UIBPClassRefEndDebugInfo(uiNavId, UIName2ID.GetNameByID(uiNavId), resInst, uiSetting.BPKey, uiSetting.FullPath)
      end
    end
  end
end

-- Original source @ResStub.lua, lines 194-202.
-- First live path: PRIMARY._G[string:ResStub][string:TryGetResByPath]
ResStub.ResStub_TryGetResByPath = function(self, resPath)
  local resInst = self._mapPath2ResRefs[resPath]
  if resInst and isvalid(resInst) then
    return resInst
  else
    self:InternalClearResRefWithLog(resPath, "TryGetResByPath found invalid resInst")
    return nil
  end
end

-- Original source @ResStub.lua, lines 204-211.
-- First live path: PRIMARY._G[string:ResStub][string:ClearResRefsByCondition]
ResStub.ResStub_ClearResRefsByCondition = function(self, fConditionCheck)
  local mapPath2ResRefsTemp = clone(self._mapPath2ResRefs)
  for resPath, resInst in pairs(mapPath2ResRefsTemp) do
    if fConditionCheck and fConditionCheck(resPath, resInst) then
      self:InternalClearResRefWithLog(resPath, "ClearResRefsByCondition")
    end
  end
end

-- Original source @ResStub.lua, lines 213-223.
-- First live path: PRIMARY._G[string:ResStub][string:GetAllResSize]
ResStub.ResStub_GetAllResSize = function(self, sizeMode)
  sizeMode = setdefault(sizeMode, EResourceSizeMode.EstimatedTotal)
  local insSize = 0
  local totalSize = 0
  for resPath, resInst in pairs(self._mapPath2ResRefs) do
    insSize = Facade.ResourceManager:GetResourceSizeBytes(resInst, sizeMode)
    totalSize = totalSize + insSize
  end
  logframe("ResStub:GetAllResSize()", self.stubName, "TotalSize:", totalSize, "bytes")
  return totalSize
end

-- Original source @ResStub.lua, lines 226-228.
-- First live path: PRIMARY._G[string:ResStub][string:Destroy]
ResStub.ResStub_Destroy = function(self)
  self:ClearAllResRefs()
end

return ResStub
