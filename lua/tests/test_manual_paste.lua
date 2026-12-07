local base=arg[1];local UI=assert(loadfile(arg[2]or base..'/login_ui.lua','bt'))();local Input=dofile(base..'/input_router.lua');local e=dofile(base..'/tests/floating_ui_fixture.lua')()
local old='NVH-OLD11-OLD22-OLD33-OLD44-OLD55-OLD66';local copied='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345';local reads,savedReads,submits=0,0,0;local selected;local n=0
local function check(v,message)n=n+1;assert(v,message)end
local import=e.import;e.import=function(name)if name=='Vector2D'then return e.FVector2D elseif name=='LinearColor'then return e.FLinearColor end;return import(name)end
e.ULuaExtension={GetFromClipboard=function()reads=reads+1;return copied end}
e.files['/DFM/NVHMOD_AUTO_LOGIN.txt']='1\n';e.files['/DFM/NVHMOD_LICENSE_KEY.txt']=old
local ui=UI.new(e,function(key)submits=submits+1;selected=key end,function()savedReads=savedReads+1;return old end,function()end,Input,{manual=true})
local function label(w)if w.text then return w.text end;for _,c in ipairs(w.children or {})do local s=label(c);if s then return s end end end
local function button(text)for _,w in ipairs(e.widgets)do if w.kind=='Button'and label(w)==text then return w end end end
ui.tick(.1);e.frames(120);for i=1,20 do ui.tick(.1)end
local field;local title=false
for _,w in ipairs(e.widgets)do if w.kind=='TextBlock'and w.Slot and w.Slot.Position and w.Slot.Position.X==48 and w.Slot.Position.Y==193then field=w end;if w.text=='NVHMOD // V1'then title=true end end
check(title,'manual test has a distinct visible title')
check(ui.diagnostics().key_length==0,'manual model starts and remains empty')
check(savedReads==0,'cached key is not read into the field')
check(reads==0,'already copied key is not automatically read or pasted')
check(submits==0,'no authentication before explicit user input')
check(e.files['/DFM/NVHMOD_LICENSE_KEY.txt']==old,'existing key file is preserved')
check(ui.diagnostics().build=='LOGIN_PROGRESS_V17'and ui.diagnostics().manual,'diagnostic identifies the manual build')
button('DÁN KEY').OnClicked:emit();ui.tick(.1);ui.tick(.1)
check(field.text==copied and reads==1 and submits==0,'explicit Paste fills the empty field without submitting')
button('DÁN VÀ ĐĂNG NHẬP').OnClicked:emit();ui.tick(.1);
check(submits==1 and selected==copied and reads==2,'explicit Paste and Login reads clipboard and submits once')
ui.close();print('Forced manual clipboard mode PASS: '..n..' assertions')
