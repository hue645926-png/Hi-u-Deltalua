-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseCGLogic
-- Debug sources: @IrisSafeHouseCGLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseCGLogic = {}

-- Original source @IrisSafeHouseCGLogic.lua, lines 8-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseCGLogic][string:ShouldPlayCG]
IrisSafeHouseCGLogic.ShouldPlayCG = function()
  local seasonData = Facade.TableManager:GetTable("Season")
  if not seasonData then
    return false
  end
  local now = Facade.ClockManager:GetLocalTimestamp()
  local lastSeasonStartTime = 0
  for rowName, data in pairs(seasonData) do
    local seasonStartTime = data.StartTime
    local ret, startTimeStamp = TimeUtil.GetTimeStampFromString(seasonStartTime)
    if ret and now >= startTimeStamp and lastSeasonStartTime <= startTimeStamp then
      lastSeasonStartTime = startTimeStamp
    end
  end
  local lastPlayedTime = Facade.ConfigManager:GetNumber("LastSeasonCGTime", 0)
  if lastSeasonStartTime >= lastPlayedTime then
    logwarning("IrisSafeHouseCGLogic.ShouldPlayCG true", "lastPlayedTime", lastPlayedTime, "lastSeasonStartTime", lastSeasonStartTime)
    return true
  end
  logwarning("IrisSafeHouseCGLogic.ShouldPlayCG false, do not play!", "lastPlayedTime", lastPlayedTime, "lastSeasonStartTime", lastSeasonStartTime)
  return false
end

-- Original source @IrisSafeHouseCGLogic.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseCGLogic][string:UpdatePlayedCGTime]
IrisSafeHouseCGLogic.UpdatePlayedCGTime = function()
  local now = Facade.ClockManager:GetLocalTimestamp()
  Facade.ConfigManager:SetNumber("LastSeasonCGTime", now)
  logwarning("IrisSafeHouseCGLogic.UpdatePlayedCGTime, now:", now)
end

-- Original source @IrisSafeHouseCGLogic.lua, lines 44-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseCGLogic][string:WarmupCGSubtitleFile]
IrisSafeHouseCGLogic.WarmupCGSubtitleFile = function()
  local MediaResTable = Facade.TableManager:GetTable("MediaResTable")
  if not MediaResTable then
    logerror("[WarmupCGSubtitleFile]Invalid Media Res Table!")
    return
  end
  local videoConfigData = MediaResTable.StartCG
  if not videoConfigData then
    logerror("[WarmupCGSubtitleFile] Do not find row named StartCG!")
    return
  end
  local videoConfig = videoConfigData.MediaResList:Get(0)
  local subtitlePath = FLuaHelper.SoftObjectPtrToString(videoConfig.SubtitleAsset)
  logerror("[WarmupCGSubtitleFile]", subtitlePath)
  Facade.ResourceManager:AsyncLoadResource(nil, subtitlePath)
end

return IrisSafeHouseCGLogic
