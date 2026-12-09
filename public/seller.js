const $=s=>document.querySelector(s);
const state={route:'licenses',csrf:'',seller:null,licenses:[],page:1,total:0,selected:null};
const escape=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const date=v=>v?new Intl.DateTimeFormat('vi-VN',{dateStyle:'short',timeStyle:'short'}).format(new Date(v*1000)):'Chưa kích hoạt';
const statusOf=l=>l.status==='blocked'?'blocked':!l.activated_at?'unactivated':l.expires_at*1000<=Date.now()?'expired':'active';
const statusNames={active:'Đang hoạt động',unactivated:'Chưa kích hoạt',expired:'Hết hạn',blocked:'Đã khóa'};
const ledgerReasons={admin_topup:'Admin nạp ngày',admin_deduct:'Admin trừ ngày',create_key:'Tạo 1 key',batch_create:'Tạo key hàng loạt',extend_key:'Gia hạn key',refund_unused_key:'Hoàn ngày (xóa key chưa kích hoạt)'};

function toast(message){$('#toast').textContent=message;$('#toast').hidden=false;clearTimeout(toast.timer);toast.timer=setTimeout(()=>$('#toast').hidden=true,4500);}
function loggedOut(){state.csrf='';state.seller=null;$('#app').hidden=true;$('#login-screen').hidden=false;document.querySelectorAll('dialog[open]').forEach(d=>d.close());}
async function api(path,options={}){
 const response=await fetch('api/'+path,{credentials:'same-origin',...options,headers:{'Content-Type':'application/json','X-CSRF-Token':state.csrf,...options.headers}});
 let result;try{result=await response.json();}catch{throw Error('Máy chủ trả về dữ liệu không hợp lệ.');}
 if(!response.ok){if(response.status===401&&['SELLER_UNAUTHORIZED','UNAUTHORIZED'].includes(result.code))loggedOut();throw Error(result.message||'Không thể thực hiện yêu cầu.');}
 return result;
}
async function busy(button,fn){button.disabled=true;try{return await fn();}finally{button.disabled=false;}}
function show(dialog){dialog.querySelectorAll('.form-error').forEach(p=>p.textContent='');dialog.showModal();}
function syncSellerHeader(){
 if(!state.seller)return;
 const s=state.seller;
 $('#seller-sidebar-name').textContent=`${s.display_name} (@${s.username})`;
 $('#seller-sidebar-quota').textContent=`Tối đa ${s.max_devices_per_key} máy/key`;
 $('#top-balance').innerHTML=`<i></i> SỐ DƯ: ${s.balance_days} ngày`;
 $('#license-devices').max=String(s.max_devices_per_key);
 if(Number($('#license-devices').value)>s.max_devices_per_key)$('#license-devices').value=String(s.max_devices_per_key);
 $('#batch-devices').max=String(s.max_devices_per_key);
 if(Number($('#batch-devices').value)>s.max_devices_per_key)$('#batch-devices').value=String(s.max_devices_per_key);
 updateCostNotes();
}
function updateCostNotes(){
 if(!state.seller)return;
 const bal=state.seller.balance_days;
 const d1=Math.max(1,Number($('#license-days').value)||1);
 $('#create-cost-note').textContent=`Chi phí: ${d1} ngày · Số dư hiện có: ${bal} ngày (còn ${Math.max(0,bal-d1)} ngày sau khi tạo).`;
 const bc=Math.max(1,Number($('#batch-count').value)||1);
 const bd=Math.max(1,Number($('#batch-days').value)||1);
 const total=bc*bd;
 $('#batch-cost-note').textContent=`Chi phí: ${bc} × ${bd} = ${total} ngày · Số dư hiện có: ${bal} ngày.`;
}

document.querySelectorAll('.close-dialog').forEach(b=>b.addEventListener('click',()=>b.closest('dialog').close()));
$('#created-dialog').addEventListener('close',()=>$('#created-key').value='');
$('#batch-result-dialog').addEventListener('close',()=>$('#batch-keys-output').value='');
$('#license-days').addEventListener('input',updateCostNotes);
$('#batch-count').addEventListener('input',updateCostNotes);
$('#batch-days').addEventListener('input',updateCostNotes);

$('#login-form').addEventListener('submit',async event=>{
 event.preventDefault();$('#login-error').textContent='';
 try{
  await busy(event.submitter,async()=>{
   const res=await api('seller/login',{method:'POST',body:JSON.stringify({username:$('#username').value.trim(),code:$('#code').value.trim()})});
   state.csrf=res.csrf;state.seller=res.seller;$('#code').value='';
   $('#login-screen').hidden=true;$('#app').hidden=false;syncSellerHeader();
   await navigate(location.hash.slice(1)||'licenses');
  });
 }catch(error){$('#login-error').textContent=error.message;}
});
$('#logout').addEventListener('click',async()=>{try{await api('seller/logout',{method:'POST',body:'{}'});}finally{loggedOut();}});
$('#nav-toggle').addEventListener('click',()=>{const open=$('#sidebar').classList.toggle('open');$('#nav-toggle').setAttribute('aria-expanded',String(open));});
document.querySelectorAll('[data-route]').forEach(b=>b.addEventListener('click',()=>navigate(b.dataset.route).catch(e=>toast(e.message))));

async function navigate(route){
 if(!['licenses','files','ledger'].includes(route))route='licenses';
 state.route=route;location.hash=route;$('#sidebar').classList.remove('open');$('#nav-toggle').setAttribute('aria-expanded','false');
 const meta={
  licenses:['Quản lý key','Tạo và quản lý các key thuộc tài khoản đại lý của bạn.'],
  files:['Tải File & Lua','Tải EntranceFlow.lua mang tên thương hiệu riêng và xem bản Lua đang chạy.'],
  ledger:['Lịch sử số dư','Đối soát số ngày đã nạp, sử dụng và hoàn lại.'],
 }[route];
 $('#page-title').textContent=meta[0];
 $('#breadcrumb').textContent=meta[0];
 $('#page-description').textContent=meta[1];
 document.querySelectorAll('[data-route]').forEach(b=>b.classList.toggle('active',b.dataset.route===route));
 $('#licenses-panel').hidden=route!=='licenses';
 $('#files-panel').hidden=route!=='files';
 $('#ledger-panel').hidden=route!=='ledger';
 const isKeys=route==='licenses';
 $('#stats').hidden=!isKeys;$('#new-license').hidden=!isKeys;$('#batch-license').hidden=!isKeys;
 if(route==='licenses')await refresh();
 else if(route==='files')await loadFiles();
 else await loadLedger();
}

async function refresh(){
 const [stats,data]=await Promise.all([
  api('seller/stats'),
  api(`seller/licenses?page=${state.page}&q=${encodeURIComponent($('#search').value)}&status=${$('#status-filter').value}&full=1`)
 ]);
 state.seller=stats.seller;syncSellerHeader();
 state.licenses=data.licenses;state.total=data.total;
 $('#stats').innerHTML=[
  ['SỐ DƯ NGÀY',stats.seller.balance_days,`Đã dùng tổng ${stats.total_days_spent} ngày`],
  ['TỔNG KEY CỦA BẠN',stats.total,`${stats.unactivated} chưa kích hoạt`],
  ['ĐANG HOẠT ĐỘNG',stats.active,`${stats.online_devices||0} máy đang online`],
  ['HẾT HẠN / KHÓA',`${stats.expired} / ${stats.blocked}`,`Tối đa ${stats.seller.max_devices_per_key} thiết bị / key`]
 ].map(([label,value,note])=>`<article class="stat"><small>${label}</small><strong>${value}</strong><span>${note}</span></article>`).join('');
 $('#license-count').textContent=data.total?`${data.total} key thuộc tài khoản của bạn`:'Bạn chưa tạo key nào.';
 $('#license-rows').innerHTML=data.licenses.length?data.licenses.map(l=>`<tr><td><button type="button" class="key-prefix key-copy-btn" data-copy-key="${l.id}" data-full-key="${escape(l.full_key||'')}" title="Bấm để sao chép đầy đủ mã key">${escape(l.full_key||l.key_prefix)} ⧉</button><small>${escape(l.label||'Chưa có ghi chú')}</small></td><td><span class="badge ${statusOf(l)}">${statusNames[statusOf(l)]}</span></td><td>${l.activated_at?escape(date(l.expires_at)):`${Math.round(l.duration_seconds/86400)} ngày`}<small>${l.activated_at?'Từ '+escape(date(l.activated_at)):'Chưa kích hoạt'}</small></td><td>${l.device_count} <span class="muted">/ ${l.device_limit}</span></td><td><button class="row-action" data-manage="${l.id}" aria-label="Quản lý">⋯</button></td></tr>`).join(''):'<tr><td colspan="5" class="empty"><strong>Chưa có key nào</strong>Bấm "Tạo key mới" để bắt đầu cấp key cho khách.</td></tr>';
 $('#pagination-label').textContent=`Trang ${state.page} · ${data.total} key`;
 $('#prev-page').disabled=state.page<=1;$('#next-page').disabled=state.page*50>=data.total;
 $('#updated-at').textContent='CẬP NHẬT '+new Date().toLocaleTimeString('vi-VN');
}

async function loadLedger(){
 const data=await api('seller/ledger');
 if(state.seller){state.seller.balance_days=data.balance_days;syncSellerHeader();}
 $('#ledger-rows').innerHTML=data.ledger.length?data.ledger.map(item=>{
  let detail='';
  try{const d=JSON.parse(item.detail||'{}');if(d.note)detail=d.note;else if(d.count)detail=`${d.count} key × ${d.days} ngày${d.label?' ('+d.label+')':''}`;else if(d.days)detail=`${d.days} ngày${d.label?' ('+d.label+')':''}`;else if(d.key_prefix)detail=d.key_prefix+(d.label?' · '+d.label:'');}catch{}
  const sign=item.delta_days>0?'+':'';
  const cls=item.delta_days>0?'active':'blocked';
  return `<tr><td class="mono">${escape(date(item.at))}</td><td>${escape(ledgerReasons[item.reason]||item.reason)}</td><td><span class="badge ${cls}">${sign}${item.delta_days} ngày</span></td><td class="mono">${item.balance_after} ngày</td><td>${escape(detail||'—')}</td></tr>`;
 }).join(''):'<tr><td colspan="5" class="empty">Chưa có giao dịch nào.</td></tr>';
}

async function fileToSquarePngB64(file){
 const bmp=await createImageBitmap(file);
 const side=Math.min(bmp.width,bmp.height);
 const sx=(bmp.width-side)/2,sy=(bmp.height-side)/2;
 let out='';
 for(const dim of [96,80,64,48]){
  const canvas=document.createElement('canvas');
  canvas.width=dim;canvas.height=dim;
  const ctx=canvas.getContext('2d');
  ctx.clearRect(0,0,dim,dim);
  ctx.drawImage(bmp,sx,sy,side,side,0,0,dim,dim);
  out=canvas.toDataURL('image/png');
  if(out.length<=23500)break;
 }
 bmp.close();
 return out;
}

async function loadFiles(){
 $('#seller-files-grid').innerHTML='<p class="muted">Đang chuẩn bị file EntranceFlow.lua mang thương hiệu của bạn…</p>';
 const data=await api('seller/files');
 const e=data.entrance;
 const m=data.menu;
 const lg=data.logo||{has_logo:false};
 const brand=escape(data.brand||state.seller?.display_name||'');
 const logoSrc=lg.has_logo?`api/seller/logo?v=${encodeURIComponent(lg.sha256||Date.now())}`:'logo.png';
 const logoCard=`<article class="file-card">
  <div class="file-card-head"><div><span class="eyebrow">LOGO RIÊNG TRONG MENU</span><h3>Logo thương hiệu</h3></div><span class="badge ${lg.has_logo?'active':'unactivated'}">${lg.has_logo?'Logo riêng':'Mặc định'}</span></div>
  <div class="logo-upload-row">
   <img id="seller-logo-preview" class="logo-preview" src="${logoSrc}" width="72" height="72" alt="Logo ${brand}">
   <div><p>Tải ảnh PNG/JPG của bạn lên (tự căn vuông 128×128). Logo sẽ tự thay thế cả biểu tượng đầu menu lẫn nút thu gọn trong game.</p><small class="muted">${lg.has_logo?`Đã tải lên (${Math.ceil(lg.bytes/1024)} KB) · Cập nhật ${escape(date(lg.updated_at))}`:'Đang dùng logo mặc định của hệ thống.'}</small></div>
  </div>
  <input id="seller-logo-input" type="file" accept="image/png,image/jpeg,image/webp" hidden>
  <div class="file-card-actions inline-actions">
   <button id="seller-logo-pick" type="button" class="secondary">⬆ Chọn ảnh logo</button>
   <button id="seller-logo-confirm" type="button" class="btn-logo-done" disabled>✓ Up Ảnh Done</button>
   ${lg.has_logo?'<button id="seller-logo-reset" type="button" class="secondary">Về mặc định</button>':''}
  </div>
 </article>`;
 const entranceCard=`<article class="file-card">
  <div class="file-card-head"><div><span class="eyebrow">FILE CÀI ĐẶT CLIENT RIÊNG</span><h3>EntranceFlow.lua</h3></div><span class="badge active">Sẵn sàng tải</span></div>
  <p>File đăng nhập đã được máy chủ tự động gắn tên thương hiệu <strong>${brand}</strong>${lg.has_logo?' cùng <strong>Logo riêng</strong>':''}. Chỉ cần gửi file này cho khách cài vào thư mục game.</p>
  <div class="file-meta">
   <div><small>Thương hiệu hiển thị</small><b>${brand}</b></div>
   <div><small>Dung lượng</small><b class="mono">${e?.bytes?Math.ceil(e.bytes/1024)+' KB':'—'}</b></div>
   <div><small>Mã SHA-256</small><b class="mono">${e?.sha256?escape(e.sha256.slice(0,18))+'…':'—'}</b></div>
   <div><small>Cập nhật lúc</small><b>${escape(date(e?.updated_at))}</b></div>
  </div>
  <div class="file-card-actions"><a class="primary" href="api/seller/entrance-flow" download="EntranceFlow.lua">⬇ Tải EntranceFlow.lua (Bản ${brand})</a></div>
 </article>`;
 const menuCard=`<article class="file-card readonly">
  <div class="file-card-head"><div><span class="eyebrow">PHIÊN BẢN MENU LUA TRÊN SERVER</span><h3>${escape(m?.version||'Chưa kích hoạt bản menu')}</h3></div><span class="badge unactivated">Chỉ xem · Bảo vệ gốc</span></div>
  <p><span class="badge active">✓ Bản đã chuyển đổi tên menu → ${brand}</span></p>
  <p class="muted">File Lua gốc nằm tại máy chủ Admin (không cho xem mã nguồn, tải về hay can thiệp). Mọi key do bạn tạo sẽ tự động đồng bộ tên menu <strong>${brand}</strong>${lg.has_logo?' và logo riêng':''} khi khách đăng nhập trong game.</p>
  <div class="file-meta">
   <div><small>Trạng thái chuyển đổi</small><b>Tự động đổi tên → ${brand}</b></div>
   <div><small>Dung lượng bytecode</small><b class="mono">${m?.bundle_bytes?Math.ceil(m.bundle_bytes/1024)+' KB':'—'}</b></div>
   <div><small>Cập nhật từ Admin</small><b>${escape(date(m?.updated_at))}</b></div>
   <div><small>Quyền truy cập</small><b>Chỉ xem trạng thái</b></div>
  </div>
 </article>`;
 $('#seller-files-grid').innerHTML=logoCard+entranceCard+menuCard;
 let pendingLogoDataUrl=null;
 const confirmBtn=$('#seller-logo-confirm');
 const previewImg=$('#seller-logo-preview');
 $('#seller-logo-pick').addEventListener('click',()=>$('#seller-logo-input').click());
 $('#seller-logo-input').addEventListener('change',async event=>{
  const file=event.target.files?.[0];if(!file)return;
  try{
   pendingLogoDataUrl=await fileToSquarePngB64(file);
   previewImg.src=pendingLogoDataUrl;
   confirmBtn.disabled=false;
   confirmBtn.className='btn-logo-pending';
   confirmBtn.textContent='Bấm Để Xác Nhận Up';
   toast('Đã chọn ảnh mới — bấm nút đỏ "Bấm Để Xác Nhận Up" để lưu lên server.');
  }catch(err){toast(err.message);}finally{event.target.value='';}
 });
 confirmBtn.addEventListener('click',async()=>{
  if(!pendingLogoDataUrl)return;
  try{
   await busy(confirmBtn,async()=>{
    confirmBtn.textContent='Đang tải lên…';
    await api('seller/logo',{method:'POST',body:JSON.stringify({png_b64:pendingLogoDataUrl})});
    pendingLogoDataUrl=null;
    toast('Up Ảnh Done! Đã lưu logo mới và cập nhật hệ thống.');
    await loadFiles();
   });
  }catch(err){
   confirmBtn.className='btn-logo-pending';
   confirmBtn.textContent='Bấm Để Xác Nhận Up';
   confirmBtn.disabled=false;
   toast(err.message);
  }
 });
 const resetBtn=$('#seller-logo-reset');
 if(resetBtn){
  resetBtn.addEventListener('click',async()=>{
   try{
    await busy(resetBtn,async()=>{
     await api('seller/logo/reset',{method:'POST',body:'{}'});
     toast('Đã khôi phục logo mặc định và cập nhật EntranceFlow.lua.');
     await loadFiles();
    });
   }catch(err){toast(err.message);}
  });
 }
 $('#updated-at').textContent='CẬP NHẬT '+new Date().toLocaleTimeString('vi-VN');
}

$('#refresh').addEventListener('click',()=>refresh().catch(e=>toast(e.message)));
$('#refresh-files').addEventListener('click',()=>loadFiles().catch(e=>toast(e.message)));
$('#refresh-ledger').addEventListener('click',()=>loadLedger().catch(e=>toast(e.message)));
let searchTimer;$('#search').addEventListener('input',()=>{clearTimeout(searchTimer);searchTimer=setTimeout(()=>{state.page=1;refresh().catch(e=>toast(e.message));},250);});
$('#status-filter').addEventListener('change',()=>{state.page=1;refresh().catch(e=>toast(e.message));});
$('#prev-page').addEventListener('click',()=>{state.page--;refresh().catch(e=>toast(e.message));});
$('#next-page').addEventListener('click',()=>{state.page++;refresh().catch(e=>toast(e.message));});

$('#new-license').addEventListener('click',()=>{updateCostNotes();show($('#create-dialog'));});
$('#create-form').addEventListener('submit',async event=>{
 event.preventDefault();const err=$('#create-dialog .form-error');err.textContent='';
 try{
  await busy(event.submitter,async()=>{
   const res=await api('seller/licenses',{method:'POST',body:JSON.stringify({label:$('#license-label').value.trim(),days:Number($('#license-days').value),device_limit:Number($('#license-devices').value),custom_key:$('#custom-key').value.trim()||undefined})});
   $('#create-form').reset();$('#create-dialog').close();
   $('#created-key').value=res.key;show($('#created-dialog'));
   toast(`Đã tạo key! Số dư còn ${res.balance_days} ngày.`);
   await refresh();
  });
 }catch(error){err.textContent=error.message;}
});
$('#copy-key').addEventListener('click',async()=>{try{await navigator.clipboard.writeText($('#created-key').value);toast('Đã sao chép key.');}catch{$('#created-key').select();toast('Hãy sao chép thủ công.');}});

$('#batch-license').addEventListener('click',()=>{updateCostNotes();show($('#batch-dialog'));});
$('#batch-form').addEventListener('submit',async event=>{
 event.preventDefault();const err=$('#batch-dialog .form-error');err.textContent='';
 try{
  await busy(event.submitter,async()=>{
   const res=await api('seller/licenses/batch',{method:'POST',body:JSON.stringify({label:$('#batch-label').value.trim(),count:Number($('#batch-count').value),days:Number($('#batch-days').value),device_limit:Number($('#batch-devices').value)})});
   $('#batch-form').reset();$('#batch-dialog').close();
   $('#batch-keys-output').value=res.keys.map(k=>k.key).join('\n');show($('#batch-result-dialog'));
   toast(`Đã tạo ${res.keys.length} key! Số dư còn ${res.balance_days} ngày.`);
   await refresh();
  });
 }catch(error){err.textContent=error.message;}
});
$('#copy-batch-keys').addEventListener('click',async()=>{try{await navigator.clipboard.writeText($('#batch-keys-output').value);toast('Đã sao chép toàn bộ key.');}catch{$('#batch-keys-output').select();toast('Hãy sao chép thủ công.');}});

function confirmAction(title,message){
 return new Promise(resolve=>{
  $('#confirm-title').textContent=title;$('#confirm-message').textContent=message;
  const dialog=$('#confirm-dialog');
  const finish=value=>{dialog.close();$('#confirm-yes').onclick=null;$('#confirm-no').onclick=null;resolve(value);};
  $('#confirm-yes').onclick=()=>finish(true);$('#confirm-no').onclick=()=>finish(false);
  dialog.showModal();
 });
}

$('#license-rows').addEventListener('click',async event=>{
 const copyBtn=event.target.closest('[data-copy-key]');
 if(copyBtn){
  try{
   let full=copyBtn.dataset.fullKey;
   if(!full){const res=await api(`seller/licenses/${copyBtn.dataset.copyKey}/reveal`);full=res.key;}
   await navigator.clipboard.writeText(full);
   toast('Đã sao chép key: '+full);
  }catch(err){
   toast(err.message.includes('Không tìm thấy')?'Key cũ tạo trước bản cập nhật này không lưu bản đầy đủ.':err.message);
  }
  return;
 }
 const btn=event.target.closest('[data-manage]');if(!btn)return;
 const item=state.licenses.find(l=>l.id===btn.dataset.manage);if(!item)return;
 state.selected=item;
 $('#manage-title').textContent=item.label||'Key không có ghi chú';
 $('#manage-prefix').textContent=item.full_key||item.key_prefix;
 const s=statusOf(item);
 $('#manage-info').innerHTML=[
  ['Trạng thái',`<span class="badge ${s}">${statusNames[s]}</span>`],
  ['Thời hạn',`${Math.round(item.duration_seconds/86400)} ngày`],
  ['Kích hoạt',escape(date(item.activated_at))],
  ['Hết hạn',escape(date(item.expires_at))],
  ['Thiết bị',`${item.device_count} / ${item.device_limit}`],
  ['Tạo lúc',escape(date(item.created_at))]
 ].map(([k,v])=>`<div><small>${k}</small><b>${v}</b></div>`).join('');
 $('#extend-form').hidden=!state.seller?.allow_extend;
 $('#reset-devices').hidden=!state.seller?.allow_reset_device;
 $('#delete-single-key').hidden=!state.seller?.allow_delete;
 $('#delete-single-key').textContent=item.activated_at?'Xóa key':'Xóa & Hoàn ngày';
 $('#toggle-block').textContent=item.status==='blocked'?'Mở khóa key':'Khóa key';
 $('#device-list').innerHTML='<p class="muted">Đang tải thiết bị…</p>';
 show($('#manage-dialog'));
 try{
  const data=await api(`seller/licenses/${item.id}/devices`);
  $('#device-list').innerHTML=data.devices.length?data.devices.map(d=>`<div class="device-item"><div><strong>${escape(d.platform||'Không rõ')} ${escape(d.model||'')}</strong><small>Đăng nhập gần nhất: ${escape(date(d.last_seen))}</small></div><span class="badge ${d.active_recently?'active':'unactivated'}">${d.active_recently?'Vừa xác thực':'Đã gắn'}</span></div>`).join(''):'<p class="muted">Chưa có thiết bị nào liên kết.</p>';
 }catch(error){$('#device-list').innerHTML=`<p class="error">${escape(error.message)}</p>`;}
});

$('#extend-form').addEventListener('submit',async event=>{
 event.preventDefault();if(!state.selected)return;
 const err=$('#manage-dialog .form-error');err.textContent='';
 try{
  await busy(event.submitter,async()=>{
   const days=Number($('#extend-days').value);
   const res=await api(`seller/licenses/${state.selected.id}/extend`,{method:'POST',body:JSON.stringify({days})});
   toast(`Đã gia hạn +${days} ngày. Số dư còn ${res.balance_days} ngày.`);
   $('#manage-dialog').close();await refresh();
  });
 }catch(error){err.textContent=error.message;}
});

$('#reset-devices').addEventListener('click',async event=>{
 if(!state.selected)return;
 if(!await confirmAction('Đặt lại thiết bị','Thu hồi phiên hiện tại và cho phép gắn lại thiết bị mới cho key này?'))return;
 try{
  await busy(event.currentTarget,async()=>{
   await api(`seller/licenses/${state.selected.id}/reset-devices`,{method:'POST',body:'{}'});
   toast('Đã đặt lại thiết bị.');$('#manage-dialog').close();await refresh();
  });
 }catch(error){$('#manage-dialog .form-error').textContent=error.message;}
});

$('#toggle-block').addEventListener('click',async event=>{
 if(!state.selected)return;
 const action=state.selected.status==='blocked'?'unblock':'block';
 if(!await confirmAction(action==='block'?'Khóa key':'Mở khóa key',action==='block'?'Key này sẽ ngừng hoạt động ngay lập tức.':'Cho phép key hoạt động trở lại?'))return;
 try{
  await busy(event.currentTarget,async()=>{
   await api(`seller/licenses/${state.selected.id}/${action}`,{method:'POST',body:'{}'});
   toast(action==='block'?'Đã khóa key.':'Đã mở khóa key.');$('#manage-dialog').close();await refresh();
  });
 }catch(error){$('#manage-dialog .form-error').textContent=error.message;}
});

$('#delete-single-key').addEventListener('click',async event=>{
 if(!state.selected)return;
 const unused=!state.selected.activated_at;
 const msg=unused?`Key chưa kích hoạt — khi xóa bạn sẽ được hoàn lại ${Math.round(state.selected.duration_seconds/86400)} ngày vào số dư.`:'Key đã từng kích hoạt sẽ bị xóa vĩnh viễn và KHÔNG hoàn lại ngày.';
 if(!await confirmAction('Xóa key',msg))return;
 try{
  await busy(event.currentTarget,async()=>{
   const res=await api(`seller/licenses/${state.selected.id}/delete`,{method:'POST',body:'{}'});
   toast(res.refunded_days?`Đã xóa key và hoàn +${res.refunded_days} ngày!`:'Đã xóa key.');
   $('#manage-dialog').close();await refresh();
  });
 }catch(error){$('#manage-dialog .form-error').textContent=error.message;}
});

(async()=>{
 try{
  const me=await api('seller/me');
  state.csrf=me.csrf;state.seller=me.seller;
  $('#login-screen').hidden=true;$('#app').hidden=false;syncSellerHeader();
  await navigate(location.hash.slice(1)||'licenses');
 }catch{loggedOut();}
})();
