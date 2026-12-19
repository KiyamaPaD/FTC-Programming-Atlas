"""Independent neutral-export checks. Run with CadQuery and ezdxf installed."""
from pathlib import Path
import struct, collections, math, json
import cadquery as cq, ezdxf
HERE=Path(__file__).resolve().parent
P=HERE if (HERE/'README.en.md').exists() else HERE.parents[1]/'downloads/cad-mechanical/reference-v1'
checks={}
for name,volume,bbox,solids in [('plate-60x28',(60*28-2*math.pi*2.25**2)*4,(60,28,4),1),('spacer-8x8',math.pi*(4**2-2.25**2)*8,(8,8,8),1),('static-layout',2*((60*28-2*math.pi*2.25**2)*4)+2*math.pi*(4**2-2.25**2)*8,(60,28,16),4)]:
 s=cq.importers.importStep(str(P/(name+'.step'))).val();bb=s.BoundingBox()
 assert s.isValid() and len(s.Solids())==solids
 assert abs(s.Volume()-volume)<1e-5
 assert all(abs(a-b)<0.01 for a,b in zip((bb.xlen,bb.ylen,bb.zlen),bbox))
 checks[name]={'step_valid':True,'solid_count':solids,'analytic_volume_mm3':volume,'measured_volume_mm3':s.Volume()}
 if solids>1:continue
 data=(P/(name+'.stl')).read_bytes();n=struct.unpack_from('<I',data,80)[0];assert len(data)==84+50*n
 edges=collections.Counter();signed=0
 for i in range(n):
  vals=struct.unpack_from('<12fH',data,84+i*50);vs=[tuple(round(v,5) for v in vals[j:j+3]) for j in (3,6,9)]
  a,b,c=vs
  signed+=(a[0]*(b[1]*c[2]-b[2]*c[1])+a[1]*(b[2]*c[0]-b[0]*c[2])+a[2]*(b[0]*c[1]-b[1]*c[0]))/6
  for j in range(3):edges[tuple(sorted((vs[j],vs[(j+1)%3])))]+=1
 assert all(v==2 for v in edges.values()) and signed>0
 assert abs(signed-volume)/volume<0.003
 checks[name].update(stl_edge_manifold=True,stl_positive_volume_mm3=signed,stl_triangles=n)
d=ezdxf.readfile(P/'plate-profile-mm.dxf');assert not d.audit().has_errors
m=d.modelspace();assert len(m.query('LINE'))==4 and len(m.query('CIRCLE'))==2
assert sorted((c.dxf.center.x,c.dxf.center.y,c.dxf.radius) for c in m.query('CIRCLE'))==[(14,14,2.25),(46,14,2.25)]
checks['dxf']={'parsed':True,'closed_rectangle_lines':4,'hole_centres_mm':[[14,14],[46,14]],'diameter_mm':4.5}
(P/'interop-validation.json').write_text(json.dumps(checks,indent=2)+'\n');print('STEP, STL and DXF checks passed.')
