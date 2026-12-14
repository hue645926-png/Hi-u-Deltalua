#!/usr/bin/env python3
"""Render fixture widget geometry; not a GPU/UMG screenshot. CairoSVG==2.8.2."""
from pathlib import Path
import json,base64,html,cairosvg
ROOT=Path(__file__).resolve().parents[1];PREV=ROOT.parents[1]/'handoff'/'previews'
def color(v):return '#'+''.join(f'{max(0,min(255,round(v.get(k,1)*255))):02x}' for k in ('R','G','B'))
for file in PREV.glob('gold-integrated-*.json'):
 d=json.loads(file.read_text());out=[f'<svg xmlns="http://www.w3.org/2000/svg" width="{d["width"]}" height="{d["height"]}">']
 for n in d['nodes']:
  x,y,w,h=[n[k] for k in ('x','y','w','h')];c=n.get('color')or{}
  if n.get('asset'):
   data=base64.b64encode((ROOT/'assets'/('gold' if n['asset'].startswith('gold_') else '')/(n['asset']+'.png')).read_bytes()).decode();out.append(f'<image x="{x}" y="{y}" width="{w}" height="{h}" preserveAspectRatio="none" href="data:image/png;base64,{data}"/>')
  elif n.get('text'):
   anchor={0:'start',1:'middle',2:'end'}.get(n.get('justify',0),'start');tx=w/2 if anchor=='middle'else w if anchor=='end'else 0
   out.append(f'<svg x="{x}" y="{y}" width="{w}" height="{h}" overflow="hidden"><text x="{tx}" y="{n["font"]}" font-family="DejaVu Sans,sans-serif" font-size="{n["font"]}" text-anchor="{anchor}" fill="{color(c)}">{html.escape(n["text"])}</text></svg>')
  elif n['kind']=='Border' and c and w>0 and h>0:out.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{color(c)}" opacity="{c.get("A",1)}"/>')
 out.append('</svg>');svg=''.join(out);file.with_suffix('.svg').write_text(svg);cairosvg.svg2png(bytestring=svg.encode(),write_to=str(file.with_suffix('.png')))
print('Fixture previews rendered; not game screenshots.')
