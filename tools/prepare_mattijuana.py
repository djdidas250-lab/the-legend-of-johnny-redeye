#!/usr/bin/env python3
"""Extract authored Matt-ijuana PNG cells without altering their transparency."""
from pathlib import Path
from PIL import Image
import json
ROOT=Path(__file__).resolve().parents[1]; OUT=ROOT/"images"/"sprites"; FRAME=256
# The third demon attack pose reaches 24px into the next nominal source cell.
# Shift only this row boundary so the extended hand stays with frame 3 and
# frame 4 does not inherit the previous pose's leftover pixels.
DEMON_ROW3_SPLIT_X = 700
SHEETS={"entrance":("Matty Intro.png",6,2,(1508,640)),"human":("Matty Human.png",6,4,(1344,756)),"joint":("Matty Joint.png",6,4,(1344,756)),"demon":("Matty Demon.png",6,4,(1344,756))}
def load(key):
 name,cols,rows,size=SHEETS[key]; im=Image.open(ROOT/"images"/name).convert("RGBA")
 if im.size!=size: raise RuntimeError(f"{name}: {im.size}, expected {size}")
 if im.getchannel("A").getextrema()[0]!=0: raise RuntimeError(f"{name}: transparent alpha channel missing")
 return im
def cells(sheet,coords,cols,rows,label):
 out=[]
 for n,(r,c) in enumerate(coords,1):
  x0=round(c*sheet.width/cols); x1=round((c+1)*sheet.width/cols); y0=round(r*sheet.height/rows); y1=round((r+1)*sheet.height/rows)
  if label=="demon" and r==2:
   if c==2: x1=DEMON_ROW3_SPLIT_X
   elif c==3: x0=DEMON_ROW3_SPLIT_X
  im=sheet.crop((x0,y0,x1,y1)).convert("RGBA")
  if im.getchannel("A").getbbox() is None: raise RuntimeError(f"Empty {label} cell {n}")
  out.append(im)
 return out
def write(frames,name,frame_size=FRAME):
 boxes=[f.getchannel("A").getbbox() for f in frames]
 if not frames or any(b is None for b in boxes): raise RuntimeError(f"Empty animation: {name}")
 mw=max(b[2]-b[0] for b in boxes); mh=max(b[3]-b[1] for b in boxes); scale=min(1.0,(frame_size-20)/mw,(frame_size-20)/mh)
 strip=Image.new("RGBA",(frame_size*len(frames),frame_size),(0,0,0,0)); report=[]
 for i,(src,b) in enumerate(zip(frames,boxes)):
  pose=src.crop(b)
  if scale<.999: pose=pose.resize((max(1,round(pose.width*scale)),max(1,round(pose.height*scale))),Image.Resampling.LANCZOS)
  canvas=Image.new("RGBA",(frame_size,frame_size),(0,0,0,0)); canvas.alpha_composite(pose,((frame_size-pose.width)//2,frame_size-8-pose.height))
  strip.alpha_composite(canvas,(i*frame_size,0)); report.append({"frame":i+1,"source_bbox":list(b),"normalized_bbox":list(canvas.getchannel("A").getbbox())})
 path=OUT/name; path.parent.mkdir(parents=True,exist_ok=True); strip.save(path,optimize=True)
 print(f"MATTIJUANA_STRIP {name}: {len(frames)} frames scale={scale:.3f}")
 return {"strip":name,"frame_count":len(frames),"scale":round(scale,4),"frames":report}
def main():
 OUT.mkdir(parents=True,exist_ok=True); e,h,j,d=(load(k) for k in ("entrance","human","joint","demon")); R={}
 R["entrance_walk"]=write(cells(e,[(r,c) for r in range(2) for c in range(6)],6,2,"entrance"),"mattijuana_front_walk.png")
 R["human_walk"]=write(cells(h,[(0,c) for c in range(6)],6,4,"human"),"mattijuana_human_walk.png")
 R["human_attack"]=write(cells(h,[(r,c) for r in (1,2) for c in range(6)],6,4,"human"),"mattijuana_human_attack.png")
 R["human_fall"]=write(cells(h,[(3,c) for c in range(3)],6,4,"human"),"mattijuana_human_fall.png")
 R["human_recover"]=write(cells(h,[(3,c) for c in range(3,6)],6,4,"human"),"mattijuana_human_recover.png")
 R["human_to_joint"]=write(cells(j,[(0,c) for c in range(3)],6,4,"joint"),"mattijuana_human_to_joint.png")
 R["joint_idle"]=write(cells(j,[(0,c) for c in range(3,6)],6,4,"joint"),"mattijuana_joint_idle.png")
 R["joint_walk"]=write(cells(j,[(1,c) for c in range(6)],6,4,"joint"),"mattijuana_joint_walk.png")
 R["joint_attack"]=write(cells(j,[(2,c) for c in range(6)]+[(3,c) for c in range(3)],6,4,"joint"),"mattijuana_joint_attack.png")
 R["joint_recovery"]=write(cells(j,[(3,c) for c in range(3,6)],6,4,"joint"),"mattijuana_joint_recovery.png")
 R["joint_phase"]=write(cells(j,[(0,c) for c in range(3,6)]+[(r,c) for r in range(1,4) for c in range(6)],6,4,"joint"),"mattijuana_joint_phase.png")
 R["joint_to_monster"]=write(cells(d,[(0,c) for c in range(4)],6,4,"demon"),"mattijuana_joint_to_monster.png",320)
 R["monster_idle"]=write(cells(d,[(0,c) for c in range(4,6)],6,4,"demon"),"mattijuana_monster_idle.png",320)
 R["monster_walk"]=write(cells(d,[(1,c) for c in range(6)],6,4,"demon"),"mattijuana_monster_walk.png",320)
 R["monster_attack"]=write(cells(d,[(2,c) for c in range(6)],6,4,"demon"),"mattijuana_monster_attack.png",320)
 R["monster_fire_breath"]=write(cells(d,[(3,c) for c in range(3)],6,4,"demon"),"mattijuana_monster_fire_breath.png",320)
 R["monster_recovery"]=write(cells(d,[(3,c) for c in range(3,6)],6,4,"demon"),"mattijuana_monster_recovery.png",320)
 R["monster_phase"]=write(cells(d,[(0,c) for c in range(4,6)]+[(r,c) for r in range(1,4) for c in range(6)],6,4,"demon"),"mattijuana_monster_phase.png",320)
 (ROOT/"build").mkdir(exist_ok=True); (ROOT/"build"/"mattijuana_frame_manifest.json").write_text(json.dumps(R,indent=2)+"\n")
 print("MATTIJUANA_NEW_SOURCE_PIPELINE_COMPLETE"); print(json.dumps({k:v["frame_count"] for k,v in R.items()},sort_keys=True))
if __name__=="__main__": main()
