// Nhập artwork từ các ảnh mẫu đã duyệt. Build Lua thường dùng trực tiếp các PNG đã xuất.
import { mkdirSync, writeFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { execFileSync } from 'node:child_process';

const [home, pages, person, loot, model, wardrobe] = process.argv.slice(2);
if (!wardrobe) throw Error('Usage: node import_gold.mjs home.png tabs/ person.png loot.png model.png wardrobe.png');
const out = resolve(dirname(fileURLToPath(import.meta.url)), '../gold');
mkdirSync(out, { recursive: true });
const names = [];
const page = (file) => join(pages, file);
function photo(name, src, region, size, transparent = false) {
    const args = [src];
    if (region) args.push('-crop', region, '+repage');
    args.push('-strip', '-colorspace', 'sRGB', '-filter', 'Lanczos', '-resize', size);
    if (!transparent) args.push('-alpha', 'off');
    args.push('-dither', 'Riemersma', '-colors', '192', '-define', 'png:exclude-chunks=date,time', '-define', 'png:compression-level=9', 'PNG8:' + join(out, name + '.png'));
    execFileSync('magick', args);
    names.push(name);
}
function graphic(name, w, h, inner) {
    const svg = '<svg xmlns="http://www.w3.org/2000/svg" width="' + w + '" height="' + h + '" viewBox="0 0 ' + w + ' ' + h + '">' + inner + '</svg>';
    execFileSync('cairosvg', ['-', '-f', 'png', '-o', join(out,name+'.png')], {input:svg});
    names.push(name);
}
photo('gold_hero',home,'448x550+37+137','342x420!');
const nav = [
    ['esp','01-ESP.png','328x223+38+138'],
    ['aim','02-AIM.png','346x197+38+145'],
    ['items','03-Vat-pham.png','327x231+38+140'],
    ['fps','04-FPS.png','327x242+38+139'],
    ['features','05-Tinh-nang.png','326x236+38+139'],
    ['skins','06-Mod-skin.png','322x218+41+141'],
];
for (const [key, file, rect] of nav) photo('gold_nav_'+key,page(file),rect,'260x178!');
photo('gold_person',person,null,'384x480!');
photo('gold_target',page('02-AIM.png'),'330x288+1160+376','400x349!');
photo('gold_loot',loot,null,'384x480!');
photo('gold_dam',page('04-FPS.png'),'658x513+967+225','420x328!');
photo('gold_model',model,null,'290x420',true);
const skin = page('06-Mod-skin.png');
photo('gold_kim',skin,'579x594+1028+213','418x429!');
for (const [key,crop] of [['kim','263x154+408+231'],['bang','262x157+716+230'],['xich','262x164+409+470'],['bach','260x164+717+470']]) photo('gold_thumb_'+key,skin,crop,'214x130!');
const [tw,th]=execFileSync('magick',['identify','-format','%w %h',wardrobe],{encoding:'utf8'}).split(' ').map(Number);
for (const [i,key] of ['bang','xich','bach'].entries()){
    const x=Math.round(i*tw/3), width=Math.round((i+1)*tw/3)-x;
    photo('gold_'+key,wardrobe,width+'x'+th+'+'+x+'+0','245x515');
}
const defs='<defs><linearGradient id="bg" x2="0" y2="1" gradientUnits="objectBoundingBox"><stop stop-color="#1c2023"/><stop offset=".72" stop-color="#121416"/><stop offset="1" stop-color="#0c0d0f"/></linearGradient><linearGradient id="active" x2=".13" y2="1" gradientUnits="objectBoundingBox"><stop stop-color="#ffd270"/><stop offset=".25" stop-color="#ffb62e"/><stop offset="1" stop-color="#ee910d"/></linearGradient></defs>';
function chamfer(w,h,cut){return 'M'+cut+' 1H'+(w-cut)+'L'+(w-1)+' '+cut+'V'+(h-cut)+'L'+(w-cut)+' '+(h-1)+'H'+cut+'L1 '+(h-cut)+'V'+cut+'Z';}
graphic('gold_shell',560,298,defs+'<path d="'+chamfer(560,298,8)+'" fill="#0c0e10" stroke="#8d7750" stroke-width="1.5"/><path d="M2 32H558" stroke="#ffb82c" stroke-width="1.1"/><path d="M2 20V8L9 2H35M525 2h26l7 7v11M2 278v12l7 6h26m490 0h26l7-7v-11" stroke="#e7a32a" stroke-width="2.3" fill="none"/>');
graphic('gold_panel',310,290,defs+'<path d="'+chamfer(310,290,7)+'" fill="url(#bg)" stroke="#59574e" stroke-width="1.2"/>');
graphic('gold_button',212,78,defs+'<path d="'+chamfer(212,78,7)+'" fill="url(#bg)" stroke="#716c5e" stroke-width="1.6"/>');
graphic('gold_checked',212,78,'<path d="'+chamfer(212,78,7)+'" fill="#342616" stroke="#e9a123" stroke-width="2.4"/>');
graphic('gold_selected',212,78,defs+'<path d="'+chamfer(212,78,7)+'" fill="url(#active)" stroke="#ffe29c" stroke-width="2"/>');
graphic('gold_check_on',32,32,'<rect x="2" y="2" width="28" height="28" rx="5" fill="#ffb326" stroke="#ffe1a0"/><path d="m8 16 5 5 11-12" fill="none" stroke="#18130b" stroke-width="4"/>');
graphic('gold_check_off',32,32,'<rect x="2" y="2" width="28" height="28" rx="5" fill="#141618" stroke="#8c877a" stroke-width="2"/>');
graphic('gold_thumb',36,36,'<circle cx="18" cy="19" r="15" fill="#0b0c0e" opacity=".45"/><circle cx="18" cy="17" r="13" fill="#f4f0e6" stroke="#e7b64a" stroke-width="2"/>');
graphic('gold_mark',78,60,'<path fill="#ffae16" d="M4 52 21 6 32 3 51 26 60 3h14L56 52l-9 4-21-25-8 21z"/><path fill="#e58d08" d="m25 18 23 27 3-8-22-26z"/>');
graphic('gold_ring',256,256,'<circle cx="128" cy="128" r="124" fill="none" stroke="#fff" stroke-width="2"/><path stroke="white" stroke-width="2.4" d="M128 4v12m0 224v12M4 128h12m224 0h12"/>');
writeFileSync(join(out,'manifest.json'),JSON.stringify(names.sort(),null,2)+'\n');
console.log('Gold UI textures:',names.length);

