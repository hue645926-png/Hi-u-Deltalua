// HeroSkin_3 / IsDLCItemDownloadedWithoutSideEffect: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_3/methods/M00000_IsDLCItemDownloadedWithoutSideEffect.ifx.
// CFG: M00000_IsDLCItemDownloadedWithoutSideEffect.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Boolean ResCore.DLC.DLCDownloaderMgrImp::IsDLCItemDownloadedWithoutSideEffect(ResCore.DLC.DLCItem)
// VM arguments: ResCore.DLC.DLCDownloaderMgrImp a0, ResCore.DLC.DLCItem a1
// ──────────────────────────────────────────────────────────
// block 0 · 45 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v0 = ((I8)0);
    System.Int32 call_6 = a1.ResPath.GetHashCode(); // metadata method 189559
    v1 = call_6;
    var __condition10 = a0._DLCdownloadSession;
    if (__condition10) goto L13;
L11:
return 0;
L13:
    System.Boolean call_17 = a0._downloadedFiles.TryGetValue(v1, ref v0); // metadata method 197819
    var __condition18 = call_17;
    if (!__condition18) goto L26;
L19:
    System.Boolean call_22 = a0.IsDLCItemNeedDownload(a1, v0); // metadata method 246601
return (call_22 == 0);
L26:
    var __condition28 = a0.optimizeRecordResCrc;
    if (__condition28) goto L37;
L29:
    System.Boolean call_33 = a0._delayCRCCheckPath.Contains(a1.ResPath); // metadata method 244527
    var __condition34 = call_33;
    if (!__condition34) goto L37;
L35:
return 1;
L37:
    System.Boolean call_41 = a0._DLCdownloadSession.IsFileExistInServer(a1.ResPath); // metadata method 246724
return (call_41 == 0);
