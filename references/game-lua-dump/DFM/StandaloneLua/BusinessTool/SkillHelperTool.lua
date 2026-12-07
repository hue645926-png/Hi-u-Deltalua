-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.SkillHelperTool
-- Debug sources: @SkillHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SkillHelperTool = {}

-- Original source @SkillHelperTool.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetExpertID]
SkillHelperTool.GetExpertID = function(heroId)
  if not HeroData[heroId] then
    return 1
  end
  return HeroData[heroId].ExpertID or 1
end

-- Original source @SkillHelperTool.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:CheckIsSkillDataValid]
SkillHelperTool.CheckIsSkillDataValid = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  return expertSkillRow ~= nil
end

-- Original source @SkillHelperTool.lua, lines 23-29.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetArmedForceID]
SkillHelperTool.GetArmedForceID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.ArmedForceID or 1
end

-- Original source @SkillHelperTool.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetMPUltimateSkillID]
SkillHelperTool.GetMPUltimateSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.MPUltimateSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 41-47.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetMPSupportSkillID]
SkillHelperTool.GetMPSupportSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.MPSupportSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 50-56.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetMPActiveSkillID]
SkillHelperTool.GetMPActiveSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.MPActiveSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 59-65.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetMPPassiveSkillID]
SkillHelperTool.GetMPPassiveSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.MPPassiveSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 68-74.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetMPCommonPassiveSkillID]
SkillHelperTool.GetMPCommonPassiveSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.MPCommonPassiveSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSOLActiveSkillID]
SkillHelperTool.GetSOLActiveSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.SOLActiveSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSOLUltimateSkillID]
SkillHelperTool.GetSOLUltimateSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.SOLUltimateSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 95-101.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSOLSupportSkillID]
SkillHelperTool.GetSOLSupportSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.SOLSupportSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 104-110.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSOLPassiveSkillID]
SkillHelperTool.GetSOLPassiveSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.SOLPassiveSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 113-119.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSOLCommonPassiveSkillID]
SkillHelperTool.GetSOLCommonPassiveSkillID = function(heroId)
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if not expertSkillRow then
    return 1
  end
  return expertSkillRow.SOLCommonPassiveSkillID or 1
end

-- Original source @SkillHelperTool.lua, lines 124-144.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillInfoById]
SkillHelperTool.GetSkillInfoById = function(skillId)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode ~= EArmedForceMode.SOL and armedForceMode ~= EArmedForceMode.MP then
    logerror("armedForceMode not have skill id", armedForceMode)
    return nil
  end
  if MapModeSkillId2Info[armedForceMode] == nil then
    for k, skillInfo in pairs(SkillDataTable) do
      local armedForceMode = skillInfo.GameMode == 1 and EArmedForceMode.SOL or EArmedForceMode.MP
      declare_if_nil(MapModeSkillId2Info, armedForceMode, {})
      MapModeSkillId2Info[armedForceMode][skillInfo.SkillID] = skillInfo
    end
  end
  if MapModeSkillId2Info[armedForceMode][skillId] then
    return MapModeSkillId2Info[armedForceMode][skillId]
  else
    logerror("所配置的SkillID", skillId, "尚未在Skill表中配置技能信息")
    return nil
  end
end

-- Original source @SkillHelperTool.lua, lines 146-149.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillNameById]
SkillHelperTool.GetSkillNameById = function(skillId)
  local skillInfo = SkillHelperTool.GetSkillInfoById(skillId)
  return skillInfo and skillInfo.Name or ""
end

-- Original source @SkillHelperTool.lua, lines 151-154.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillDescById]
SkillHelperTool.GetSkillDescById = function(skillId)
  local skillInfo = SkillHelperTool.GetSkillInfoById(skillId)
  return skillInfo and skillInfo.Desc or ""
end

-- Original source @SkillHelperTool.lua, lines 156-159.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillIconById]
SkillHelperTool.GetSkillIconById = function(skillId)
  local skillInfo = SkillHelperTool.GetSkillInfoById(skillId)
  return skillInfo and skillInfo.Icon or ""
end

-- Original source @SkillHelperTool.lua, lines 161-164.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillTypeById]
SkillHelperTool.GetSkillTypeById = function(skillId)
  local skillInfo = SkillHelperTool.GetSkillInfoById(skillId)
  return skillInfo and skillInfo.SkillType or 1
end

-- Original source @SkillHelperTool.lua, lines 166-169.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillBuffNameById]
SkillHelperTool.GetSkillBuffNameById = function(skillId)
  local skillInfo = SkillHelperTool.GetSkillInfoById(skillId)
  return skillInfo and skillInfo.BuffName or 1
end

-- Original source @SkillHelperTool.lua, lines 174-182.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillDataById]
SkillHelperTool.GetSkillDataById = function(skillId)
  for k, skillData in pairs(SkillDataConfig) do
    if skillData.SkillID == skillId then
      return skillData
    end
  end
  logerror("所配置的SkillID", skillId, "尚未在SkillDataConfig表中配置技能信息")
  return nil
end

-- Original source @SkillHelperTool.lua, lines 184-190.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillLongPressDetailById]
SkillHelperTool.GetSkillLongPressDetailById = function(skillId)
  SkillData = SkillHelperTool.GetSkillDataById(skillId)
  if SkillData then
    return SkillData.LongPressTipsDetailText
  end
  return nil
end

-- Original source @SkillHelperTool.lua, lines 192-198.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillShortPressDetailById]
SkillHelperTool.GetSkillShortPressDetailById = function(skillId)
  SkillData = SkillHelperTool.GetSkillDataById(skillId)
  if SkillData then
    return SkillData.ShortPressTipsDetailText
  end
  return nil
end

-- Original source @SkillHelperTool.lua, lines 200-206.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillCanLongPress]
SkillHelperTool.GetSkillCanLongPress = function(skillId)
  SkillData = SkillHelperTool.GetSkillDataById(skillId)
  if SkillData then
    return SkillData.CanLongPress
  end
  return false
end

-- Original source @SkillHelperTool.lua, lines 231-254.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.SkillHelperTool][string:GetSkillID]
SkillHelperTool.GetSkillID = function(heroId, skillType, armedForceMode)
  armedForceMode = armedForceMode or Server.ArmedForceServer:GetCurArmedForceMode()
  local prefix = SkillHelperTool.SkillFieldPrefixMap[armedForceMode]
  if prefix == nil or skillType == nil then
    logerror("SkillHelperTool.GetSkillID: invalid armedForceMode or skillType ", armedForceMode, skillType)
    return 1
  end
  local fieldName = prefix .. skillType
  local expertSkillRow = ExpertSkillData[SkillHelperTool.GetExpertID(heroId)]
  if expertSkillRow == nil then
    logerror("SkillHelperTool.GetSkillID: expertSkillRow is nil", heroId)
    return 1
  end
  local skillId = expertSkillRow[fieldName]
  if skillId == nil then
    logerror("SkillHelperTool.GetSkillID: skillId is nil", heroId, fieldName)
    return 1
  end
  logframe("SkillHelperTool.GetSkillID: ", heroId, fieldName)
  return expertSkillRow[fieldName]
end

return SkillHelperTool
