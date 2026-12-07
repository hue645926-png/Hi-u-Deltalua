-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @FeedBackServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FeedBackServer = {}

-- Original source @FeedBackServer.lua, lines 176-197.
-- First live path: PRIMARY.debug.registry[number:1057]
FeedBackServer.FeedBackServer = function(self, tlogInfo)
  if not tlogInfo or not tlogInfo.upload_path then
    return
  end
  local uploadPath = tlogInfo.upload_path
  local params = self._pendingSubmitMap[uploadPath]
  if not params then
    return
  end
  self._pendingSubmitMap[uploadPath] = nil
  if tlogInfo.fail == 0 then
    loginfo("FeedBackServer _OnFeedbackLogUploadFinish success, upload_path:", uploadPath)
    params.log_upload_status = 1
  else
    logerror("FeedBackServer _OnFeedbackLogUploadFinish failed, upload_path:", uploadPath)
    params.log_upload_url = ""
    params.log_upload_status = 2
  end
  self:SubmitFeedback(params)
end

return FeedBackServer
