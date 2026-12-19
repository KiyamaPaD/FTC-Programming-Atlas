"""Atlas reference v1; run with FreeCAD 1.0 Python modules available.
Run: freecadcmd scripts/cad/build_reference.py
Original geometry, CC0-1.0. All dimensions millimetres. No hardware validation.
"""
import sys, math, json
from pathlib import Path
sys.path.append('/usr/lib/freecad-python3/lib')
sys.path.extend(str(p) for p in Path('/usr/share/freecad/Mod').iterdir() if p.is_dir())
import FreeCAD as App, Part, Sketcher, MeshPart
HERE=Path(__file__).resolve().parent
OUT=HERE if (HERE/'README.en.md').exists() else HERE.parents[1]/'downloads/cad-mechanical/reference-v1'
OUT.mkdir(parents=True,exist_ok=True)
V=App.Vector
results={}
def spreadsheet(d,values):
 s=d.addObject('Spreadsheet::Sheet','Parameters')
 for i,(name,value) in enumerate(values.items(),1):
  s.set('A'+str(i),name);s.set('B'+str(i),str(value)+' mm');s.setAlias('B'+str(i),name)
 d.recompute();return s
def export(shape,name):
 assert shape.isValid() and len(shape.Solids)==1
 shape.exportStep(str(OUT/(name+'.step')))
 mesh=MeshPart.meshFromShape(Shape=shape,LinearDeflection=0.03,AngularDeflection=0.1,Relative=False)
 assert mesh.isSolid()
 mesh.write(str(OUT/(name+'.stl')))
 imported=Part.Shape();imported.read(str(OUT/(name+'.step')))
 assert imported.isValid() and len(imported.Solids)==1
 assert abs(imported.Volume-shape.Volume)<1e-5
 results[name]={'volume_mm3':shape.Volume,'bbox_mm':[shape.BoundBox.XLength,shape.BoundBox.YLength,shape.BoundBox.ZLength],'step_roundtrip_valid':True,'stl_closed':mesh.isSolid(),'stl_facets':mesh.CountFacets}

d=App.newDocument('AtlasPlate')
spreadsheet(d,dict(Length=60,Width=28,Thickness=4,Pitch=32,Hole=4.5))
b=d.addObject('PartDesign::Body','Plate');s=d.addObject('Sketcher::SketchObject','Outline');b.addObject(s)
points=[(0,0),(60,0),(60,28),(0,28)]
for i in range(4):
 a,c=points[i],points[(i+1)%4];s.addGeometry(Part.LineSegment(V(*a,0),V(*c,0)),False)
for i in range(4):s.addConstraint(Sketcher.Constraint('Coincident',i,2,(i+1)%4,1))
for i in (0,2):s.addConstraint(Sketcher.Constraint('Horizontal',i))
for i in (1,3):s.addConstraint(Sketcher.Constraint('Vertical',i))
s.addConstraint(Sketcher.Constraint('Coincident',0,1,-1,1))
for idx,value,expr in [(0,60,'Length'),(1,28,'Width')]:
 n=s.addConstraint(Sketcher.Constraint('Distance',idx,value));s.setExpression('Constraints['+str(n)+']','Parameters.'+expr)
d.recompute();assert s.FullyConstrained
pad=b.newObject('PartDesign::Pad','Thickness');pad.Profile=s;pad.Length=4;pad.setExpression('Length','Parameters.Thickness');d.recompute()
h=b.newObject('Sketcher::SketchObject','HoleCentres');h.Placement.Base=V(0,0,4);h.setExpression('Placement.Base.z','Parameters.Thickness')
for i,x in enumerate((14,46)):
 h.addGeometry(Part.Circle(V(x,14,0),V(0,0,1),2.25),False)
 for kind,val,expr in [('DistanceX',x,'(Parameters.Length '+('-' if i==0 else '+')+' Parameters.Pitch)/2'),('DistanceY',14,'Parameters.Width/2')]:
  n=h.addConstraint(Sketcher.Constraint(kind,i,3,val));h.setExpression('Constraints['+str(n)+']',expr)
 n=h.addConstraint(Sketcher.Constraint('Radius',i,2.25));h.setExpression('Constraints['+str(n)+']','Parameters.Hole/2')
d.recompute();assert h.FullyConstrained
p=b.newObject('PartDesign::Pocket','ThroughHoles');p.Profile=h;p.Type=1;d.recompute()
plate=p.Shape.copy();export(plate,'plate-60x28')
assert abs(plate.Volume-(60*28-2*math.pi*2.25**2)*4)<1e-6
# Verify parametric regeneration, then restore the released revision.
d.Parameters.set('B4','48 mm');d.recompute();assert p.Shape.isValid()
# Cylindrical face centre coordinates are independently read from the B-rep.
def holes(shape):
 return sorted(round(f.Surface.Center.x,6) for f in shape.Faces if isinstance(f.Surface,Part.Cylinder))
assert holes(p.Shape)==[6.0,54.0]
d.Parameters.set('B4','32 mm');d.recompute();assert holes(p.Shape)==[14.0,46.0]
results['plate-60x28']['hole_x_mm']=holes(p.Shape);results['plate-60x28']['pitch_48_regenerated']=True
s.Visibility=False;pad.Visibility=False;h.Visibility=False
# Headless saves retain the final solid even without GUI view providers.
d.recompute();d.saveAs(str(OUT/'plate-60x28.FCStd'))

sd=App.newDocument('AtlasSpacer');spreadsheet(sd,dict(Outer=8,Inner=4.5,Height=8))
sb=sd.addObject('PartDesign::Body','Spacer');ss=sb.newObject('Sketcher::SketchObject','Annulus')
for i,(r,par) in enumerate([(4,'Outer'),(2.25,'Inner')]):
 ss.addGeometry(Part.Circle(V(0,0,0),V(0,0,1),r),False)
 ss.addConstraint(Sketcher.Constraint('Coincident',i,3,-1,1))
 n=ss.addConstraint(Sketcher.Constraint('Radius',i,r));ss.setExpression('Constraints['+str(n)+']','Parameters.'+par+'/2')
sp=sb.newObject('PartDesign::Pad','Height');sp.Profile=ss;sp.setExpression('Length','Parameters.Height');sd.recompute();assert ss.FullyConstrained
spacer=sp.Shape.copy();export(spacer,'spacer-8x8');ss.Visibility=False
sd.saveAs(str(OUT/'spacer-8x8.FCStd'))

ad=App.newDocument('AtlasStaticLayout');shapes=[]
for name,source,position in [('PlateLower',plate,(0,0,0)),('PlateUpper',plate,(0,0,12)),('SpacerLeft',spacer,(14,14,4)),('SpacerRight',spacer,(46,14,4))]:
 obj=ad.addObject('PartDesign::Feature',name);obj.Shape=source.copy();obj.Placement.Base=V(*position);shapes.append(obj.Shape)
for i,a in enumerate(shapes):
 for bshape in shapes[i+1:]:assert a.common(bshape).Volume<1e-6
compound=Part.makeCompound(shapes);assert compound.isValid() and len(compound.Solids)==4
compound.exportStep(str(OUT/'static-layout.step'));ad.recompute();ad.saveAs(str(OUT/'static-layout.FCStd'))
check=App.openDocument(str(OUT/'plate-60x28.FCStd'));check.recompute();assert check.ThroughHoles.Shape.isValid() and check.HoleCentres.FullyConstrained
results['static-layout']={'solids':4,'bbox_mm':[60,28,16],'positive_volume_interference_mm3':0,'motion_constraints':False,'fasteners_included':False}
results['tool']=dict(name='FreeCAD',version='.'.join(App.Version()[:3]))
(OUT/'validation.json').write_text(json.dumps(results,indent=2)+'\n')
# 2D nominal plate profile: DXF R12, coordinates in mm; unit note accompanies file.
def pair(code,val):return str(code)+'\n'+str(val)+'\n'
x='0\nSECTION\n2\nHEADER\n9\n$MEASUREMENT\n70\n1\n0\nENDSEC\n0\nSECTION\n2\nENTITIES\n'
for i in range(4):
 a,c=points[i],points[(i+1)%4];x+='0\nLINE\n8\nPROFILE\n'+pair(10,a[0])+pair(20,a[1])+pair(30,0)+pair(11,c[0])+pair(21,c[1])+pair(31,0)
for hx in (14,46):x+='0\nCIRCLE\n8\nHOLES\n'+pair(10,hx)+pair(20,14)+pair(30,0)+pair(40,2.25)
x+='0\nENDSEC\n0\nEOF\n';(OUT/'plate-profile-mm.dxf').write_text(x)
print(json.dumps(results,indent=2))
