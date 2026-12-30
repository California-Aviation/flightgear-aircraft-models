"""Build the LA-4 AC3D mesh. Stations are metres aft, right and above the keel."""

from math import copysign, cos, pi, sin, sqrt
from pathlib import Path

materials = {
   "ivory": ((0.91, 0.90, 0.84), 0),
   "teal": ((0.025, 0.30, 0.36), 0),
   "gold": ((0.89, 0.49, 0.095), 0),
   "belly": ((0.10, 0.17, 0.20), 0),
   "glass": ((0.25, 0.43, 0.48), 0.81),
   "panel": ((0.075, 0.094, 0.10), 0),
   "rubber": ((0.025, 0.026, 0.028), 0),
   "metal": ((0.51, 0.54, 0.54), 0),
   "fabric": ((0.38, 0.23, 0.13), 0),
   "red": ((0.70, 0.035, 0.026), 0),
   "green": ((0.045, 0.60, 0.16), 0),
   "prop_arc": ((0.45, 0.47, 0.46), 0.85),
   "blue": ((0.07, 0.31, 0.71), 0),
   "liner": ((0.34, 0.36, 0.35), 0),
}
objects = []


def sub(a, b):
   return tuple(u - v for u, v in zip(a, b))


def cross(a, b):
   return (a[1]*b[2] - a[2]*b[1], a[2]*b[0] - a[0]*b[2], a[0]*b[1] - a[1]*b[0])


def dot(a, b):
   return sum(u*v for u, v in zip(a, b))


def unit(v):
   return tuple(u/sqrt(dot(v, v)) for u in v)


def mean(points):
   return tuple(sum(column)/len(column) for column in zip(*points))


def loft(name, rings, material, *, caps=True, wrap=True, smooth=True, inward=False):
   n = len(rings[0])
   vertices = [p for ring in rings for p in ring]
   faces = []

   def face(ids, inside, mat, shaded, two_sided=False):
      a, b, c = (vertices[i] for i in ids[:3])
      if (dot(cross(sub(b, a), sub(c, a)), sub(inside, a)) > 0) != inward:
         ids = ids[::-1]
      flags = (0x10 if shaded else 0) | (0x20 if two_sided else 0)
      faces.append((ids, mat, flags))

   for i, (a, b) in enumerate(zip(rings, rings[1:])):
      inside = mean(a + b)
      for j in range(n if wrap else n-1):
         k = (j+1) % n
         mat = material(i, j) if callable(material) else material
         if mat is None: continue
         face([i*n+j, (i+1)*n+j, (i+1)*n+k, i*n+k], inside, mat, smooth, not wrap)
   if caps:
      for i, neighbor in ((0, 1), (len(rings)-1, len(rings)-2)):
         mat = material(0, 0) if callable(material) else material
         face(list(range(i*n, (i+1)*n)), mean(rings[neighbor]), mat, False)
   objects.append((name, vertices, faces))


def oval(x, y, z, ry, rz, n=24):
   return [(x, y+ry*sin(2*pi*j/n), z+rz*cos(2*pi*j/n)) for j in range(n)]


def tube_path(name, points, radii, mat, n):
   direction = unit(sub(points[-1], points[0]))
   ref = (1, 0, 0) if abs(direction[0]) < 0.8 else (0, 1, 0)
   rings = []
   for i, (p, r) in enumerate(zip(points, radii)):
      axis = unit(sub(points[min(i+1,len(points)-1)], points[max(i-1,0)]))
      u = unit(cross(axis, ref))
      v = cross(axis, u)
      rings.append([tuple(p[k] + r*(u[k]*cos(2*pi*j/n) + v[k]*sin(2*pi*j/n))
                          for k in range(3)) for j in range(n)])
   loft(name, rings, mat)


def tube(name, a, b, radius, mat, end=None, n=12):
   tube_path(name, [a,b], [radius,radius if end is None else end], mat, n)


def box(name, x, y, z, dx, dy, dz, mat):
   loft(name, [[(s, y+j*dy/2, z+k*dz/2) for j,k in [(-1,-1),(1,-1),(1,1),(-1,1)]]
               for s in (x-dx/2, x+dx/2)], mat, smooth=False)


def hull_ring(x, width, top, keel, chine, lower_chine=None):
   # Broad chine, nearly upright topsides, and a V-bottom from the chine to the keel.
   rise = top-chine
   lower = chine-.04*(chine-keel) if lower_chine is None else lower_chine
   bottom = chine if lower_chine is None else lower_chine
   profile = [(0,top), (.52,top-.035*rise), (.85,top-.115*rise), (.96,top-.23*rise),
               (.99,chine+.25*rise), (1,chine+.10*rise), (.996,chine),
               (.95,lower), (.55,.54*bottom+.46*keel), (0,keel)]
   return [(x, y*width, z) for y,z in profile + [(-y,z) for y,z in profile[-2:0:-1]]]


def hull_color(i, j):
   j = min(j, 17-j)
   if j == 4: return "gold"
   if j in (5, 6): return "teal"
   if j >= 7: return "belly"
   return "ivory"


forward_hull = [hull_ring(*s) for s in [
   (0,.018,.54,.39,.49), (.09,.15,.58,.255,.45), (.26,.29,.624,.112,.39),
   (.51,.407,.653,.020,.31), (.82,.50,.692,-.050,.249),
   (1.15,.552,.729,-.105,.192), (1.45,.579,.765,-.143,.156),
   (1.74,.596,.786,-.165,.136), (2.12,.606,.796,-.177,.12),
   (2.65,.602,.802,-.185,.11,.025), (3.08,.577,.828,-.192,.103,-.050),
   (3.40,.541,.934,-.187,.115,-.051)]]

# Insert the bay ends on the existing hull skin, then open the two keel panels.
bay_start, bay_end = .20, 1.02
for index, x in ((5,bay_end),(2,bay_start)):
   a, b = forward_hull[index-1:index+1]
   f = (x-a[0][0])/(b[0][0]-a[0][0])
   forward_hull.insert(index, [(x,y+f*(yy-y),z+f*(zz-z))
                               for (_,y,z),(_,yy,zz) in zip(a,b)])
bay = forward_hull[2:7]


def forward_hull_color(i, j):
   x = forward_hull[i][0][0]
   if bay_start <= x < bay_end and j in (8,9): return None
   if x >= 1.74 and min(j,17-j) < 2: return None
   return hull_color(i,j)


loft("Forward stepped hull", forward_hull, forward_hull_color)


def afterbody_ring(x, width, top, keel, stripe, band):
   # Section 6-6: the full sides carry down to a shallow V.
   depth = top-keel
   chine = keel+.12*depth
   profile = [(0,top), (.55,top-.018*depth), (.83,top-.065*depth), (.97,top-.15*depth),
              (1,stripe), (1,stripe-.64*band), (1,stripe-band), (.96,chine),
              (.55,keel+.57*(chine-keel)), (0,keel)]
   return [(x,y*width,z) for y,z in profile + [(-y,z) for y,z in profile[-2:0:-1]]]


def afterbody_color(i, j):
   # Carry the paint line along the topsides independently of the chine.
   return "ivory" if min(j,17-j) == 6 else hull_color(i,j)


loft("Afterbody", [afterbody_ring(*s) for s in [
   (3.40,.541,.934,-.077,.320,.170), (3.75,.508,.971,-.053,.332,.120),
   (4.22,.458,.925,-.017,.352,.090), (4.92,.366,.832,.067,.377,.066),
   (5.70,.268,.723,.170,.410,.054), (6.45,.172,.615,.273,.443,.038),
   (7.05,.086,.553,.358,.475,.023), (7.43,.012,.524,.456,.505,.009)]], afterbody_color)

bay_edges = []
for ring in bay:
   x, y, z = ring[8]
   keel = ring[9][2]
   bay_edges.append((x, keel, (z-keel)/y, ring[0][2]-.04))

loft("Nose gear well", [[(x,-.125,keel+.125*slope), (x,-.125,roof),
                        (x,.125,roof), (x,.125,keel+.125*slope)]
                       for x,keel,slope,roof in bay_edges], "belly", wrap=False)
for side, sign, chine in (("L",-1,10),("R",1,8)):
   loft("Nose bay lip."+side, [[ring[chine], (x,sign*.125,keel+.125*slope)]
                              for ring,(x,keel,slope,_) in zip(bay,bay_edges)],
        "belly", caps=False, wrap=False)
   loft("Nose gear door."+side, [[(x,sign*y,keel+y*slope+t) for y,t in [
      (.122,0), (.002,0), (.002,.014), (.122,.014)]]
      for x,keel,slope,_ in bay_edges], lambda i,j: "ivory" if j == 0 else "liner")

for sign in (-1,1):
   hatch = [(x,sign*y,z) for x,y,z in [
      (.63,0,.670),(.64,.14,.661),(.69,.19,.661),(.98,.19,.697),
      (1.04,.15,.707),(1.06,0,.719)]]
   tube_path("Anchor hatch seam", hatch, [.0035]*len(hatch), "belly", 6)


def cabin_ring(sill_x, roof_x, width, sill, roof):
   # The corners draw in near the roof, while the lower cabin follows the hull.
   profile = [(1,0), (1,.10), (.99,.22), (.94,.51), (.85,.77),
              (.67,.94), (.34,.991), (.028,1)]
   return [(sill_x+(roof_x-sill_x)*h, sign*width*y, sill+(roof-sill)*h)
           for sign, side in ((1,profile),(-1,profile[::-1])) for y,h in side]


def cabin_color(i, j):
   j = min(j, 14-j)
   # Windscreen, door windows and quarter lights share the outer skin.
   if i == 1 and 2 <= j <= 6: return "glass"
   if i in (2,3,4,6,7) and 2 <= j <= 4: return "glass"
   if i == 8 and 2 <= j <= 3: return "glass"
   return "ivory"


cabin = [cabin_ring(*s) for s in [
   (1.40,1.45,.498,.702,.765), (1.48,1.53,.531,.711,.807),
   (1.87,2.10,.592,.635,1.092), (1.98,2.20,.607,.627,1.139),
   (2.20,2.39,.609,.642,1.166), (2.38,2.51,.599,.650,1.164),
   (2.49,2.61,.589,.646,1.157), (2.64,2.75,.578,.643,1.145),
   (2.99,3.09,.532,.656,1.106), (3.20,3.31,.480,.675,1.071),
   (3.52,3.62,.414,.658,1.009), (3.90,3.98,.349,.642,.948),
   (4.36,4.43,.239,.614,.871)]]
loft("Cabin skin", cabin, cabin_color, caps=False, wrap=False)


def foil(name, sections, orientation, mat, start=0, stop=1, well=None, slope=0):
   rings = []
   for span, le, te, middle, thickness, *tail in sections:
      ring = []
      f0 = start(span, le, te) if callable(start) else start
      f1 = stop(span, le, te) if callable(stop) else stop
      extra_chord, rise = (tail[0]-te, tail[1]-middle) if tail else (0,0)
      for sign, indices in ((1, range(13)), (-1, range(12, -1, -1))):
         for j in indices:
            f = f0 + (f1-f0)*(1-cos(pi*j/12))/2
            # Rounded nose with a finite trailing-edge thickness.
            profile = .2969*sqrt(f) - .126*f - .3516*f*f + .2843*f**3 - .1015*f**4
            aft = (f-f0)/(1-f0) if tail else 0
            h = middle + f*(te-le)*slope + aft*rise + sign*(.001 + 5*thickness*profile)
            x = le + f*(te-le) + aft*extra_chord
            ring.append((x, span, h) if orientation == "horizontal" else (x, h, span))
      rings.append(ring)
   if well is None:
      loft(name, rings, mat)
      return
   first, last = well
   fore, aft = 20, 14  # Lower skin, between the spar and flap hinge.
   loft(name, rings, lambda i,j: None if first <= i < last and aft <= j < fore else mat)
   cavity = [[ring[fore]] + [(x,y,z-.008) for x,y,z in ring[25-fore:26-aft]]
             + ring[aft:fore]
             for ring in rings[first:last+1]]
   loft(name.replace("Wing", "Main gear well"), cavity,
        lambda i,j: "liner" if j <= fore-aft+1 else None, inward=True)


def tailplane_hinge(span, le, te): return (7.145-le)/(te-le)


def elevator_hinge(span, le, te): return (7.151-le)/(te-le)


for side, sign in (("L", -1), ("R", 1)):
   def wing(*sections):
      # The original section offsets use hull station zero, behind the extended bow.
      return [(sign*y,le+.432,te+.432,z+.027*y,t, *(v+d for v,d in zip(tail,(.432,.027*y))))
              for y,le,te,z,t,*tail in sections]

   root = (.29,2.302,3.793,.729,.194)
   shoulder = (.49,2.304,3.791,.734,.191)
   well_start = (.55,2.305,3.792,.736,.190)
   inner = (.70,2.306,3.794,.739,.189)
   outer = (1.00,2.310,3.782,.745,.185)
   flap_start = (1.31,2.314,3.769,.752,.181)
   well_end = (1.90,2.322,3.745,.765,.173)
   flap_end = (3.70,2.346,3.67,.804,.150)
   aileron_start = (3.83,2.348,3.65,.809,.147)
   aileron_end = (5.45,2.384,3.50,.864,.114)
   tip = (5.60,2.39,3.48,.87,.107)
   wingtip = (5.791,2.52,3.32,.877,.05)
   foil("Wing."+side, wing(root,shoulder,well_start,inner,outer,flap_start,well_end,flap_end,
                            aileron_start,aileron_end,tip,wingtip),
         "horizontal", "ivory", stop=.735, well=(2,6))
   for sections in [(flap_end,aileron_start), (aileron_end,tip)]:
      foil("Fixed trailing edge."+side, wing(*sections), "horizontal", "ivory", start=.735)
   foil("Flap."+side, wing(flap_start,flap_end), "horizontal", "ivory", start=.741)
   foil("Aileron."+side, wing(aileron_start,aileron_end), "horizontal", "ivory", start=.741)
   foil("Wingtip."+side, wing(tip,wingtip), "horizontal", "teal", start=.735)
   # Extend the fixed trailing edge down the hull shoulder without a second skin.
   foil("Wing root fairing."+side, wing((*root,4.79,.595), (*shoulder,4.54,.642),
                                       (*inner,4.37,.685), (*outer,4.03,.722), flap_start),
        "horizontal", "ivory", start=.735)
   loft("Position lamp."+side, [oval(2.912,sign*5.75,1.032,.040,.022,12),
         oval(3.012,sign*5.76,1.034,.031,.022,12)], "red" if sign < 0 else "green")

   y = sign*3.78
   # The narrow mounting neck blends into the boat-shaped float.
   loft("Stabilizing float."+side,
        [[(le+u*(te-le),y+sign*v*w,z-r*rise) for u,v,r in [
           (0,0,0),(.10,.62,0),(.35,1,0),(.68,.86,0),(1,.43,0),(1,0,1),
           (1,-.43,0),(.68,-.86,0),(.35,-1,0),(.10,-.62,0)]]
         for z,le,te,w,rise in [(.17,3.34,3.91,.035,.105),(.24,3.16,3.90,.115,.115),
                                (.40,3.08,3.86,.150,.055),(.57,3.11,3.80,.109,0),
                                (.78,3.17,3.75,.081,0),(.89,3.17,3.75,.078,0)]],
        lambda i,j: "teal" if i == 2 else "ivory")

   tailroot = (.015,6.615,7.46,1.425,.105)
   trim_edge = (1.10,6.663,7.423,1.433,.080)
   tailtip = (1.47,6.693,7.41,1.435,.071)
   tailcap = (1.51,6.755,7.38,1.435,.040)
   tail = [(sign*y,le,te,z,t) for y,le,te,z,t in (tailroot,trim_edge,tailtip,tailcap)]
   foil("Tailplane."+side, tail, "horizontal", "ivory", stop=tailplane_hinge, slope=.075)
   foil("Elevator."+side, tail[:2], "horizontal", "ivory", start=elevator_hinge, slope=.075)
   edge = (sign*1.106, *trim_edge[1:])
   foil("Trim tab."+side, [edge, *tail[2:]], "horizontal", "ivory", start=elevator_hinge, slope=.075)

fin = [(.52,5.99,7.44,0,.15), (.63,6.15,7.50,0,.149),
        (.90,6.34,7.532,0,.144), (1.54,6.61,7.554,0,.109), (1.92,6.752,7.56,0,.090),
        (2.235,6.87,7.565,0,.073), (2.285,6.924,7.553,0,.056),
        (2.302,7.05,7.50,0,.032)]


def rudder_hinge(z, le, te):
   return (7.10+.05*(z-.52)-le)/(te-le)


foil("Fin", fin, "vertical", "ivory", stop=rudder_hinge)
foil("Fin cap", fin[4:], "vertical", "ivory", start=rudder_hinge)
foil("Rudder", fin[:5], "vertical", "teal",
     start=lambda z,le,te: rudder_hinge(z,le,te)+.008/(te-le))
foil("Water rudder", [(-.20,7.335,7.46,0,.027), (.21,7.23,7.49,0,.045),
                     (.54,7.19,7.44,0,.040)], "vertical", "metal")

loft("Engine pylon", [[(x,y,z) for x,y in [
   (le,0),(le+.10,-w*.7),(te-.12,-w),(te,-w*.18),
   (te,w*.18),(te-.12,w),(le+.10,w*.7)]]
   for z,le,te,w in [(.90,3.08,3.77,.22),(1.13,3.08,3.81,.20),
                      (1.53,3.07,3.92,.175),(1.88,3.10,4.04,.19)]], "ivory")
for sign in (-1,1):
   tube("Pylon brace", (3.11,sign*.30,.985), (3.25,sign*.27,1.71), .018, "ivory")


def cowl_ring(x, z, w, h):
   # Rounded corners on the broad, nearly flat sides of sections 7-7 and 8-8.
   circle = [(sin(pi*j/12), cos(pi*j/12)) for j in range(24)]
   return [(x,w*copysign(abs(y)**.72,y),z+h*copysign(abs(v)**.72,v)) for y,v in circle]


engine = len(objects)
inlet = cowl_ring(2.765,1.795,.221,.110)
loft("Engine cowling", [inlet]+[cowl_ring(*s) for s in [
   (2.735,1.795,.247,.156), (2.82,1.805,.330,.219),
   (3.02,1.808,.404,.261), (3.25,1.809,.412,.264), (3.53,1.811,.396,.253),
   (3.76,1.815,.365,.229), (3.85,1.819,.342,.220),
   (3.88,1.825,.320,.201), (3.891,1.83,.078,.078)]],
   lambda i,j: "teal" if 7 <= j < 17 else "ivory", caps=False)
loft("Cooling inlet", [inlet, cowl_ring(2.90,1.795,.173,.081)], "belly", inward=True)
for side in (-1, 1):
   for i in range(5):
       box("Cooling louvre", 3.44+.045*i, side*(.402-.0045*i), 1.82, .028,.013,.061,"belly")
   tube("Exhaust", (3.38,side*.25,1.65), (3.61,side*.31,1.54), .031, "metal")
tube_path("Propeller hub", [(x,0,1.83) for x in (3.83,3.872,3.883,3.957,3.968)],
          [.078,.078,.106,.106,.095], "metal", 24)
for sign in (-1, 1):
   loft("Propeller blade", [[(3.91+d,sign*y,1.83+sign*r) for d,y in [
      (-.018,-w), (.015,-w*.80), (.020,w*.65), (-.011,w)]]
      for r,w in [(.085,.039),(.26,.082),(.50,.086),(.75,.065),(.89,.044),(.915,.020)]],
      lambda i,j: "ivory" if i == 4 else "rubber")
loft("Propeller arc", [oval(3.919,0,1.83,.91,.91,48),
                        oval(3.922,0,1.83,.91,.91,48)], "prop_arc")
angle = 7.5*pi/180
c, s = cos(angle), sin(angle)
for _, vertices, _ in objects[engine:]:
   vertices[:] = [(4.155+c*(x-3.92)+s*(z-1.83), y, 1.83-s*(x-3.92)+c*(z-1.83))
                  for x,y,z in vertices]


def wheel(name, x, y, z, radius, width):
   rings = [[(x+r*sin(2*pi*j/24), y+dy, z+r*cos(2*pi*j/24))
             for j in range(24)] for dy,r in [
      (-width/2,.70*radius), (-width*.43,.89*radius), (-width*.25,radius),
      (width*.25,radius), (width*.43,.89*radius), (width/2,.70*radius)]]
   loft(name, rings, "rubber")
   tube(name, (x,y-width*.53,z), (x,y+width*.53,z), radius*.53, "metal", n=18)


def landing_gear():
   # Each gear's mesh is authored in the down position.
   tube("Nose gear", (.90,0,.33), (.86,0,-.24), .043, "metal")
   tube("Nose gear", (.86,0,-.10), (.82,0,-.28), .027, "metal")
   wheel("Nose gear", .85,0,-.29,.18,.115)
   for side, sign in (("L",-1), ("R",1)):
      name = "Main gear."+side
      y = sign*1.702
      pivot = (3.29,y,-.105)
      axle = (3.55,y,-.23)
      tube(name, (3.27,sign*1.82,.765), pivot, .055, "metal", end=.046)
      tube(name, (3.20,sign*1.82,.713), (3.27,y,.29), .026, "metal")
      tube(name, pivot, axle, .052, "metal", end=.044)
      tube(name, (3.29,y-.062,-.105), (3.29,y+.062,-.105), .058, "metal")
      # The shock acts on the trailing link ahead of the axle.
      tube(name, (3.32,y,.245), (3.42,y,-.020), .023, "metal")
      tube(name, (3.39,y,.055), (3.49,y,-.191), .037, "panel")
      wheel(name, *axle, .24, .15)


landing_gear()

# Cockpit fittings are kept below the forward sightline.
# Close the cabin from the floor to the lower edge of the side windows.
sills = [(x,y,z,min(.485,y-.045)) for x,y,z in (ring[2] for ring in cabin[1:-1])]
loft("Cabin floor", [[(x,w*side,z) for side,z in [(-1,.411),(1,.411),(1,.459),(-1,.459)]]
                    for x,_,_,w in sills], "panel", smooth=False)
for side, sign in (("L",-1),("R",1)):
   loft("Cabin liner."+side, [[(x,sign*y,z) for y,z in [
      (w-.004,.435),(sill_y-.037,sill_z-.061),(sill_y-.033,sill_z-.014),(sill_y,sill_z)]]
      for x,sill_y,sill_z,w in sills], "liner", caps=False, wrap=False)
loft("Instrument panel", [[(x,y,z) for y,z in [
   (-.44,.580),(.44,.580),(.43,.827),(.36,.900),(-.36,.900),(-.43,.827)]]
   for x in (1.765,1.80)], "panel", smooth=False)
loft("Glareshield", [[(x,y,z) for y,z in [
   (-w,z),(w,z),(w,z+.014),(-w,z+.014)]]
   for x,w,z in [(1.750,.30,.877),(1.78,.355,.894),(1.822,.355,.896)]],
   "rubber", smooth=False)
for y in (-.018,.018,.054):
   tube("Gear lamp bezel", (1.798,y,.860),(1.808,y,.860),.013,"metal")
   tube("Gear down lamps", (1.804,y,.860),(1.812,y,.860),.009,"green")
box("Center console", 2.12,0,.69,.60,.135,.14,"panel")
loft("Overhead quadrant", [[(x,y,z) for y,z in [
    (-.09,bottom),(.09,bottom),(.09,top),(-.09,top)]]
   for x,bottom,top in [(2.12,1.020,1.095),(2.155,1.012,1.106),
                         (2.229,1.012,1.136),(2.254,1.023,1.138)]], "panel", smooth=False)
for name,y,mat in [("Throttle",-.065,"rubber"), ("Propeller",0,"blue"), ("Mixture",.065,"red")]:
   tube(name+" lever", (2.16,y,1.047), (2.17,y,.933),.008,"metal",n=10)
   tube(name+" grip", (2.17,y-.022,.933), (2.17,y+.022,.933),.016,mat,n=12)
for y in (-.29,.29):
   for x in (2.33,2.91):
       box("Seat cushion",x,y,.696,.33,.34,.081,"fabric")
       loft("Seat back", [[(s,y+j*(.165 if k < 0 else .108),z+k*.14) for j,k in [
         (-1,-1),(1,-1),(1,1),(-1,1)]] for s,z in [(x+.115,.845),(x+.19,.85)]],
         "fabric", smooth=False)
   tube("Control column", (1.80,y,.696),(2.035,y,.696),.017,"metal")
   tube("Yoke", (2.035,y-.105,.696),(2.035,y+.105,.696),.016,"rubber")
   for edge in (-1,1):
      tube("Yoke grip", (2.035,y+edge*.105,.668),(2.035,y+edge*.105,.757),.018,"rubber")


def write_ac(path):
   mats = list(materials)
   with path.open("w", encoding="ascii") as out:
      print("AC3Db", file=out)
      for name, ((r,g,b), trans) in materials.items():
         print(f'MATERIAL "{name}" rgb {r} {g} {b} amb .42 .42 .42 '
               f'emis 0 0 0 spec .18 .18 .18 shi 28 trans {trans}', file=out)
      print(f"OBJECT world\nkids {len(objects)}", file=out)
      for name, vertices, faces in objects:
         print(f'OBJECT poly\nname "{name}"\ncrease 45\nnumvert {len(vertices)}', file=out)
         for x,y,z in vertices:
            print(f"{x:.5f} {z:.5f} {-y:.5f}", file=out)
         print(f"numsurf {len(faces)}", file=out)
         for ids, mat, flags in faces:
            print(f"SURF {flags:#04x}\nmat {mats.index(mat)}\nrefs {len(ids)}", file=out)
            for index in ids: print(f"{index} 0 0", file=out)
         print("kids 0", file=out)


if __name__ == "__main__":
   write_ac(Path(__file__).with_name("la4.ac"))
