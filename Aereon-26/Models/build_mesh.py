"""Build the Aereon 26 AC3D model. Stations are metres, x aft, y right, z up."""

from math import cos, pi, sin, sqrt
from pathlib import Path

materials = {
   "orange": ((.98, .33, .046), .05, 0),
   "black": ((.075, .061, .055), .03, 0),
   "glass": ((.33, .53, .59), .40, .71),
   "metal": ((.50, .51, .49), .34, 0),
   "tire": ((.053, .047, .042), .03, 0),
   "wood": ((.73, .54, .31), .18, 0),
   "disc": ((.58, .46, .30), .04, .89),
}
objects = {}


def face(name, material, points, smooth=False):
   objects.setdefault(name, []).append((material, tuple(points), smooth))


def skin(name, material, a, b, smooth=False):
   for i in range(len(a)):
      j = (i + 1) % len(a)
      face(name, material, (a[i], a[j], b[j], b[i]), smooth)


def loft(name, material, rings, smooth=False):
   face(name, material, rings[0][::-1])
   for a, b in zip(rings, rings[1:]): skin(name, material, a, b, smooth)
   face(name, material, rings[-1])


def bar(name, material, a, b, radius):
   d = tuple(y-x for x, y in zip(a, b))
   length = sqrt(sum(x*x for x in d))
   w = tuple(x/length for x in d)
   ref = (0, 1, 0) if abs(w[1]) < .9 else (0, 0, 1)

   def cross(u, v):
      return (u[1]*v[2]-u[2]*v[1], u[2]*v[0]-u[0]*v[2], u[0]*v[1]-u[1]*v[0])

   u = cross(ref, w)
   norm = sqrt(sum(x*x for x in u))
   u = tuple(x/norm for x in u)
   v = cross(w, u)
   loft(name, material, [[tuple(o + radius*(x*cos(t*pi/6)+y*sin(t*pi/6))
       for o, x, y in zip(p, u, v)) for t in range(12)] for p in (a, b)], True)


def hull():
   # x, half-width, section centre, upper and lower radii, canopy rise.
   # The aft sections flatten into the broad trailing edge.
   stations = [
      (-5.35, .012, .065, .012, .012, 0), (-5.18, .24, .10, .145, .17, 0),
      (-4.82, .46, .13, .29, .37, 0), (-4.55, .59, .14, .365, .49, 0),
      (-4.24, .73, .15, .455, .605, .25), (-3.88, .89, .16, .55, .72, .38),
      (-3.52, 1.06, .16, .61, .80, .35), (-3.16, 1.24, .15, .67, .88, .19),
      (-2.80, 1.41, .13, .72, .94, 0), (-2.18, 1.71, .11, .77, 1.00, 0),
      (-1.45, 2.05, .09, .76, .99, 0), (-.66, 2.40, .07, .70, .93, 0),
      (.18, 2.46, .045, .58, .77, 0), (.99, 2.47, .01, .39, .55, 0),
      (1.64, 2.39, -.035, .215, .31, 0), (2.06, 2.31, -.09, .055, .085, 0)]
   rings = []
   for i, (x, width, z, upper, lower, rise) in enumerate(stations):
      ring = []
      for j in range(40):
         a = j*pi/20
         # The central trailing-edge recess clears the propeller.
         cutout = max(0, 1 - abs(width*sin(a))/.69)**1.2
         aft = .50 if i == len(stations)-1 else .19 if i == len(stations)-2 else 0
         bubble = rise*max(0, cos(a)-cos(pi/4))/(1-cos(pi/4))
         ring.append((x-aft*cutout, width*sin(a),
                      z + cos(a)*(upper if cos(a) >= 0 else lower) + bubble))
      rings.append(ring)
   face("Hull", "orange", rings[0])
   for i, (a, b) in enumerate(zip(rings, rings[1:])):
      for j in range(40):
         k = (j+1) % 40
         canopy = 3 <= i <= 7 and (j < 5 or j >= 35)
         # Dark bands at the shoulder and at the canopy sill.
         stripe = j in (10, 29) or (canopy and j in (4, 35))
         mat = "black" if stripe else "glass" if canopy else "orange"
         face("Canopy" if mat == "glass" else "Hull", mat, (a[k], a[j], b[j], b[k]), True)
   face("Hull", "orange", rings[-1][::-1])


def tail_and_gear():
   letters = {
      "N": ((0, 0), (0, 1), (1, 0), (1, 1)),
      "2": ((0, 1), (1, 1), (1, .55), (0, .1), (0, 0), (1, 0)),
      "6": ((1, 1), (0, .75), (0, 0), (1, 0), (1, .5), (0, .5)),
      "7": ((0, 1), (1, 1), (.25, 0)),
   }
   for s, side in ((-1, "L"), (1, "R")):
      def panel(name, material, points): face(name, material, [(x, s*y, z) for x, y, z in points])

      panel("Fixed tip", "orange", [(-.42, 2.40, .06), (.65, 3.40, -.57),
            (1.50, 3.40, -.57), (2.35, 2.28, -.12), (1.03, 2.38, .05)])
      panel("Fin", "orange", [(-.48, 2.40, .065), (1.23, 2.40, .84),
            (2.35, 2.40, .84), (2.35, 2.40, -.12), (1.40, 2.40, -.14)])
      panel("Rudder " + side, "orange", [(2.35, 2.40, -.12), (2.35, 2.40, .84),
            (2.88, 2.40, .84), (3.03, 2.40, -.16)])
      for i, char in enumerate("N2627"):
         points = [(1.71-s*((i-2)*.207+(u-.5)*.148), s*2.410, .47+.23*v)
                   for u, v in letters[char]]
         for a, b in zip(points, points[1:]): bar("Registration", "black", a, b, .010)
      panel("Elevon " + side, "orange", [(1.67, .62, -.09), (2.06, 1.00, -.09),
            (2.06, 2.28, -.09), (2.67, 2.28, -.14), (3.00, 1.04, -.13), (3.00, .62, -.13)])
      axle = (.57, s*1.34, -1.18)
      bar("Gear", "metal", (.05, s*.70, -.67), axle, .031)
      bar("Gear", "metal", (1.52, s*.50, -.38), axle, .025)
      bar("Gear", "metal", (.31, s*1.98, -.35), axle, .027)
      wheel(axle, .205, .13)
   axle = (-3.64, 0, -1.23)
   bar("Gear", "metal", (-3.89, 0, -.47), axle, .026)
   for s in (-1, 1): bar("Gear", "metal", (-2.92, s*.31, -.67), axle, .021)
   wheel(axle, .155, .105)


def wheel(center, radius, width):
   x, y, z = center
   loft("Tire", "tire", [[(x+r*cos(j*pi/12), y+a*width, z-r*sin(j*pi/12))
       for j in range(24)] for a, r in ((-.5, .79*radius), (-.35, radius),
                                       (.35, radius), (.5, .79*radius))], True)
   bar("Hub", "metal", (x, y-width*.51, z), (x, y+width*.51, z), .48*radius)


def details():
   bar("Pitot boom", "metal", (-5.33, 0, .065), (-7.18, 0, .065), .018)
   bar("Pitot crossbar", "metal", (-6.81, -.15, .065), (-6.81, .15, .065), .012)
   for s in (-1, 1):
      for x, y, z in ((-.69, .99, .71), (-.38, 1.32, .60), (-.11, 1.64, .49)):
         face("Vortex generators", "black", [(x-.09, s*y, z-.045), (x+.07, s*(y-.045), z-.06),
              (x+.06, s*(y-.045), z+.066)])
      for x in (1.49, 1.75):
         bar("Engine mount", "black", (x-.16, s*.44, .12), (x, s*.10, .67), .025)
         bar("Cylinder", "metal", (x, s*.10, .72), (x, s*.29, .72), .075)
         for y in (.16, .194, .228, .262):
            bar("Cooling fins", "black", (x, s*y, .72), (x, s*(y+.013), .72), .082)
   bar("Crankcase", "black", (1.34, 0, .72), (2.22, 0, .72), .105)
   bar("Prop hub", "metal", (2.15, 0, .72), (2.30, 0, .72), .082)
   for i in range(4):
      a = pi*i/2 + .20
      face("Propeller", "wood", [(2.23, r*cos(a)-w*sin(a), .72+r*sin(a)+w*cos(a))
           for r, w in ((.06, -.038), (.24, -.065), (.52, -.057), (.708, -.020),
                        (.707, .016), (.54, .047), (.24, .034), (.06, .028))])
   face("Propeller disc", "disc", [(2.231, .711*cos(j*pi/32), .72+.711*sin(j*pi/32)) for j in range(64)])
   face("Instrument panel", "black", [(-4.29, -.32, .31), (-4.29, .32, .31),
        (-4.29, .32, .55), (-4.29, .23, .63), (-4.29, -.23, .63), (-4.29, -.32, .55)])
   face("Floor", "black", [(-4.55, -.4, .23), (-3.13, -.4, .23),
        (-3.13, .4, .23), (-4.55, .4, .23)])
   face("Seat back", "black", [(-3.32, -.25, .24), (-3.32, .25, .24),
        (-3.21, .25, .70), (-3.21, -.25, .70)])
   bar("Control stick", "black", (-3.76, 0, .24), (-3.71, 0, .44), .021)


def save(path):
   lines = ["AC3Db"]
   for mat, (rgb, spec, trans) in materials.items():
      color = " ".join(map(str, rgb))
      lines.append(f'MATERIAL "{mat}" rgb {color} amb {color} emis 0 0 0 spec {spec} {spec} {spec} shi 32 trans {trans}')
   lines += ["OBJECT world", f"kids {len(objects)}"]
   indices = {name: i for i, name in enumerate(materials)}
   for name, faces in objects.items():
      vertices = dict.fromkeys(p for _, points, _ in faces for p in points)
      refs = {p: i for i, p in enumerate(vertices)}
      lines += ["OBJECT poly", f'name "{name}"', "crease 55", f"numvert {len(vertices)}"]
      lines += [f"{x:.6f} {z:.6f} {-y:.6f}" for x, y, z in vertices]
      lines.append(f"numsurf {len(faces)}")
      for mat, points, smooth in faces:
         lines += ["SURF 0x30" if smooth else "SURF 0x20", f"mat {indices[mat]}", f"refs {len(points)}"]
         lines += [f"{refs[p]} 0 0" for p in points]
      lines.append("kids 0")
   path.write_text("\n".join(lines) + "\n", encoding="ascii")


if __name__ == "__main__":
   hull()
   tail_and_gear()
   details()
   save(Path(__file__).with_name("aereon26.ac"))
