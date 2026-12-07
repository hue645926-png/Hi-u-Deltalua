local root=arg[1];local e=dofile(root..'/tests/floating_ui_fixture.lua')();local assertions=0
local function check(v,msg)assertions=assertions+1;assert(v,msg)end
-- Keep a non-interactive game HUD to reproduce the real failure mode.
local clipboard='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345';local reads=0
e.ULuaExtension={GetFromClipboard=function()reads=reads+1;return clipboard end}
local baseImport=e.import
e.import=function(name)
 if name=='Vector2D'then return e.FVector2D elseif name=='LinearColor'then return e.FLinearColor end
 local result=baseImport(name)
 return result
end
local hud=e.make('CanvasPanel');hud:SetVisibility(3);local originalChild=e.make('ExistingGameWidget');hud:AddChild(originalChild)
e.Facade.UIManager={GetFrameRoot=function()return{_wtCanvasFrameLayerHUD_Common=hud}end}
local UI=assert(loadfile(arg[2]or root..'/login_ui.lua','bt',e))();local Input=assert(loadfile(arg[3]or root..'/input_router.lua','bt',e))();local selected,saved;local logins=0
local login=UI.new(e,function(v)selected=v;logins=logins+1 end,function()return ''end,function(v)saved=v end,Input)
login.tick(.1);check(login.error()=='',login.error());check(#hud.children==1,'non-interactive game HUD is untouched')
local owner,edit,entry
local function caption(w)
 if w.text then return w.text end
 for _,child in ipairs(w.children or {})do local text=caption(child);if text then return text end end
end
local function findButton(label)
 for i=#e.widgets,1,-1 do local w=e.widgets[i];if w.kind=='Button'and not w.removed and caption(w)==label then return w end end
end
for _,w in ipairs(e.widgets)do if w.kind=='TitleOwner'and w.viewport then owner=w end;if w.kind=='TextBlock'and w.Slot and w.Slot.Position and w.Slot.Position.X==48 and w.Slot.Position.Y==193then edit=w end end
check(owner and owner.viewport,'login owns a viewport widget outside the game HUD')
check(owner.visibility==4 and owner.root.visibility==4,'viewport ancestors preserve child hit testing')
local canvas=owner.root.children[1];check(canvas.visibility==4,'login canvas permits native field/button input')
for _,w in ipairs(e.widgets)do if w.kind=='Button'and w.Slot and w.Slot.Position and w.Slot.Position.X==32 and w.Slot.Position.Y==178 then entry=w end end
check(entry and entry.visibility==0 and entry.enabled==true,'entry hit target is visible and enabled')
check(entry.SetIsFocusable_args[1]==false and login.diagnostics().entry_mode=='menu_keypad','key input uses the menu keypad without native focus')
check(edit.text==clipboard and reads==1,'already copied key is pasted automatically once')
check(logins==0,'automatic fill does not submit without a tap')
check(login.diagnostics().clipboard=='ULuaExtension.GetFromClipboard','diagnostic records only the API name')
local submit=findButton('ĐĂNG NHẬP');local paste=findButton('DÁN KEY');local quick=findButton('DÁN VÀ ĐĂNG NHẬP')
check(submit and paste and quick,'all three labeled actions exist')
for _,b in ipairs({submit,paste,quick})do
 check(#b.children==1 and b.children[1].kind=='Border'and b.children[1].children[1].kind=='TextBlock','caption is owned by the button, never covered by its face')
 check(b.children[1].children[1].visibility==3,'button caption passes touches to its button')
end
check(owner.SetDesiredSizeInViewport_args[1].X==960,'compact native layout is applied')
check(owner.RenderScale.X>0,'viewport size fitting is applied')
submit.OnClicked:emit();login.tick(.1);check(selected==clipboard and saved==clipboard and logins==1,'login uses the automatically filled key')
clipboard='NVH-Z2345-UVWXY-PQRST-KLMNO-FGHIJ-ABCDE';paste.OnClicked:emit();login.tick(.1);check(edit.text==clipboard and logins==1,'paste fills the field without submitting')
quick.OnClicked:emit();login.tick(.1);check(selected==clipboard and logins==2,'one tap pastes the latest key and submits it')
login.status({phase='connecting',message='Đang xác thực',busy=true});login.tick(.1);local count=reads
quick.OnClicked:emit();login.tick(.1);submit.OnClicked:emit();login.tick(.1);check(reads==count and logins==2,'pending authentication blocks duplicate submissions')
check(submit.enabled==false and paste.enabled==false and quick.enabled==false and entry.enabled==false,'all entry controls disable while connecting')
e.frames(6);login.status({phase='login',message='Nhập key',busy=false});clipboard='not a license';quick.OnClicked:emit();login.tick(.1);check(logins==2,'invalid clipboard content is not submitted')
e.frames(6);findButton('ABC').OnClicked:emit();login.tick(.1);findButton('XÓA HẾT').OnClicked:emit();login.tick(.1)
for c in ('TEST-KEY-54321'):gmatch('.')do findButton(c).OnClicked:emit();login.tick(.1)end
findButton('XONG').OnClicked:emit();login.tick(.1);submit.OnClicked:emit();login.tick(.1);check(selected=='TEST-KEY-54321'and saved==selected,'manual menu keypad entry remains connected')
local oldOwner=owner;e.world={};login.tick(.1);check(oldOwner.removed,'scene transition removes the old viewport widget')
login.status({phase='active',message='OK'});login.tick(.1)
local activeOwners=0;for _,w in ipairs(e.widgets)do if w.kind=='TitleOwner'and w.viewport then activeOwners=activeOwners+1 end end
check(activeOwners==0 and #hud.children==1 and hud.children[1]==originalChild,'successful authentication removes only login widgets')
check(e.added==e.removed,'all login event bindings are cleaned up')
-- Clipboard support is an optional native capability; keyboard paste still works.
local clean=dofile(root..'/tests/floating_ui_fixture.lua')();local imp=clean.import
clean.import=function(name)if name=='Vector2D'then return clean.FVector2D elseif name=='LinearColor'then return clean.FLinearColor end;return imp(name)end
local noClipboard=UI.new(clean,function()error('must not submit missing clipboard')end,function()return ''end,function()end,Input)
noClipboard.tick(.1);check(noClipboard.diagnostics().clipboard=='native_clipboard_unavailable','missing native clipboard is reported honestly')
noClipboard.close()
-- Adapter authorization controls native tick and timer dispatch, including revocation.
local allowed=true;local bridge=assert(loadfile(root..'/adapter.lua','t',e))();local ticks,timers,cleaned=0,0,0
local state=bridge.new({host=e,root='/DFM/',isAuthorized=function()return allowed end,factory=function(env)return function()
 env.ASGA8_20260926={ready=true,custom_esp_cleanup=function()cleaned=cleaned+1 end}
 env.LuaTickController.Get():RegisterTick({LateUpdate=function()ticks=ticks+1 end})
 env.Timer.DelayCall(.5,function()timers=timers+1 end)
end end})
e.frames(2);check(ticks==2,'authorized native ticks run');allowed=false;e.frames(2);e.runJobs(.5);check(ticks==2 and timers==0,'revoked ticks and delayed actions stop immediately');state.stop('test');check(cleaned==1,'cleanup runs on revocation');check(next(e.owners)==nil,'native tick registrations are removed');allowed=true;e.frames(2);check(ticks==2,'stopped runtime does not restart itself')
print('Native login/adapter PASS: '..assertions..' assertions')
