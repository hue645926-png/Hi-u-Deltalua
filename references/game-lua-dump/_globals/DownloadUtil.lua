-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DownloadUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DownloadUtil = {}

-- Original source @DownloadUtil.lua, lines 4-15.
-- First live path: PRIMARY._G[string:DownloadUtil][string:DownloadFileByUrl]
DownloadUtil.DownloadUtil_DownloadFileByUrl = function(url, savePath, fOnRequestProgress, fOnRequestFinished)
  local downloadProxy = URuntimeFilesDownloaderLibrary.CreateDownloader()
  if fOnRequestProgress then
    downloadProxy.OnProgress:Add(fOnRequestProgress)
  end
  if fOnRequestFinished then
    downloadProxy.OnResult:Add(fOnRequestFinished)
  end
  downloadProxy:DownloadFile(url, savePath, 10485760)
  return downloadProxy
end

return DownloadUtil
