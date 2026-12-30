"""Build the FMX-4 AC3D mesh from metre stations in FlightGear model axes."""

from math import cos, pi, sin
from pathlib import Path

materials = {
   "fabric": ((.93, .92, .87), .12, 0),
   "belly": ((.11, .12, .13), .12, 0),
   "glass": ((.19, .28, .31), .43, .68),
   "seal": ((.09, .11, .12), .08, 0),
   "metal": ((.54, .56, .57), .38, 0),
   "rubber": ((.041, .043, .046), .05, 0),
   "seat": ((.24, .29, .31), .07, 0),
   "wood": ((.51, .32, .16), .25, 0),
   "red": ((.72, .065, .035), .30, 0),
   "prop disc": ((.25, .27, .27), .16, .89),
   "ink": ((.10, .12, .14), .06, 0),
}
objects = {}


def face(name, mat, points, smooth=False):
   objects.setdefault(name, []).append((mat, points, smooth))


def blend(a, b, t):
   return tuple(x + t * (y - x) for x, y in zip(a, b))


def pane(name, points, rim, inset=.84):
   """Cut a glazing opening in a planar facet, with an inner gasket."""
   center = tuple(sum(axis) / len(points) for axis in zip(*points))
   edge = [blend(center, p, inset) for p in points]
   glass = [blend(center, p, inset - .026) for p in points]
   for i in range(len(points)):
      j = (i + 1) % len(points)
      face("Hull", rim, [points[i], points[j], edge[j], edge[i]])
      face("Glazing seals", "seal", [edge[i], edge[j], glass[j], glass[i]])
   face(name, "glass", glass)


def loft(name, mat, rings, smooth=True):
   a, b, c = rings[0][:3]
   ab = [q - p for p, q in zip(a, b)]
   ac = [q - p for p, q in zip(a, c)]
   normal = [ab[1]*ac[2] - ab[2]*ac[1], ab[2]*ac[0] - ab[0]*ac[2], ab[0]*ac[1] - ab[1]*ac[0]]
   if sum(n * (q - p) for n, p, q in zip(normal, a, rings[-1][0])) < 0:
      rings = [ring[::-1] for ring in rings]
   for a, b in zip(rings, rings[1:]):
      for i in range(len(a)):
         j = (i + 1) % len(a)
         face(name, mat, [a[i], a[j], b[j], b[i]], smooth)
   face(name, mat, rings[0][::-1])
   face(name, mat, rings[-1])


def xring(x, z, ry, rz, n=16):
   return [(x, ry * cos(2*pi*i/n), z + rz * sin(2*pi*i/n)) for i in range(n)]


def yring(x, y, z, r, n=16):
   return [(x + r * cos(2*pi*i/n), y, z + r * sin(2*pi*i/n)) for i in range(n)]


def strut(name, a, b, width, mat="metal"):
   rings = [[(x + u*width, y + v*width, z) for u, v in
             [(-1, -1), (1, -1), (1, 1), (-1, 1)]] for x, y, z in (a, b)]
   loft(name, mat, rings, False)


def wheel(name, x, y, height, radius, width):
   rings = [yring(x, y + s*width, height, r*radius) for s, r in
            [(-1, .73), (-.80, .94), (-.48, 1), (.48, 1), (.80, .94), (1, .73)]]
   loft(name, "rubber", rings)
   loft(name, "metal", [yring(x, y + s*width, height, .48*radius) for s in (-1.04, 1.04)])


def hull():
   nose = -1.94
   cowl = (nose, .24, .19)
   roof = (-.28, .37, .86)
   lead = (-.28, 1.57, -.36)
   tip = (1.28, 2.286, -.43)
   hinge = (3.12, 2.286, -.08)
   mirror = lambda p: (p[0], -p[1], p[2])
   # Central fore and aft facets, with three connecting facets on each side.
   pane("Windshield", [cowl, mirror(cowl), mirror(roof), roof], "fabric", .84)
   face("Hull", "fabric", [roof, mirror(roof), mirror(hinge), hinge])
   for side in (-1, 1):
      c, r, l, t, h = [(x, side*y, z) for x, y, z in (cowl, roof, lead, tip, hinge)]
      top = -side
      pane("Forward side glazing", [c, l, r][::top], "fabric", .78)
      pane("Aft side glazing", [r, l, t][::top], "fabric", .70)
      face("Hull", "fabric", [r, t, h][::top])
      n = (nose, side*.24, -.17)
      pane("Floor glazing", [n, l, (-.28, side*.14, -.36), (nose, side*.10, -.17)][::side],
           "belly", .71)
      face("Hull", "belly", [c, n, l][::top])
      face("Hull", "belly", [l, t, (1.28, 0, -.43), (-.28, 0, -.36)][::side])
      face("Hull", "belly", [t, h, (3.12, 0, -.08), (1.28, 0, -.43)][::side])
   face("Hull", "belly", [(nose, -.10, -.17), (nose, .10, -.17),
                          (-.28, .14, -.36), (-.28, -.14, -.36)])
   # Cove and thin independently hinged elevons.
   face("Hull", "seal", [(3.12, -2.286, -.104), mirror(hinge), hinge, (3.12, 2.286, -.104)])
   for side, suffix in ((-1, "L"), (1, "R")):
      ys = [side*y for y in (.015, .77, 1.53, 2.267)]
      for a, b in zip(ys, ys[1:]):
         top = [(3.132, a, -.075), (3.132, b, -.075), (3.60, b, -.094), (3.60, a, -.094)]
         bottom = [(x, y, z - .025) for x, y, z in top]
         loft("Elevon " + suffix, "fabric", [top, bottom], False)
      # Tip fins taper down to the leading point on the body edge.
      def fin(x, z): return (x, side * (2.259 + .026*(z + .43)), z)
      fixed = [fin(1.25, -.42), fin(2.95, .70), fin(3.30, .70), fin(3.14, -.10)]
      rudder = [fin(3.312, .70), fin(3.60, .66), fin(3.48, -.04), fin(3.15, -.10)]
      for name, outline in (("Tip fins", fixed), ("Rudder " + suffix, rudder)):
         rings = [[(x, y + d, z) for x, y, z in outline] for d in (-.012, .012)]
         loft(name, "fabric", rings, False)
   strut("Aft skid", (3.38, 0, -.11), (3.51, 0, -.17), .012)


def fixed_gear():
   for side in (-1, 1):
      strut("Main gear", (-.10, side*.28, -.34), (0, side*.62, -.79), .032)
      wheel("Main gear", 0, side*.62, -.79, .18, .057)
   strut("Nose gear", (-1.97, 0, -.13), (-1.76, 0, -.82), .026)
   strut("Nose gear", (-1.39, 0, -.23), (-1.76, 0, -.82), .021)
   wheel("Nose gear", -1.76, 0, -.82, .13, .046)


def cockpit():
   for s in (-1, 1):
      strut("Cabin tubes", (-.28, s*.37, .83), (-.28, s*1.24, -.27), .012)
      strut("Cabin tubes", (-1.92, s*.22, .18), (.23, s*.51, -.28), .012)
   face("Seat", "seat", [(-.59, -.24, -.24), (-.59, .24, -.24),
                         (-.08, .24, -.20), (-.08, -.24, -.20)])
   face("Seat", "seat", [(-.08, -.24, -.20), (-.08, .24, -.20),
                         (.09, .23, .41), (.09, -.23, .41)])
   loft("Instrument panel", "seal", [[(x, -.37, -.13), (x, .37, -.13), (x, .37, .23),
                                      (x, .25, .30), (x, -.25, .30), (x, -.37, .23)]
                                      for x in (-1.25, -1.21)], False)
   strut("Stick", (-.72, 0, -.23), (-.83, 0, .05), .013)
   strut("Stick", (-.83, 0, .03), (-.86, 0, .14), .021, "rubber")


def propeller():
   loft("Cowling", "fabric", [xring(x, z, ry, rz) for x, z, ry, rz in
      [(-2.24, .04, .08, .08), (-2.17, .04, .17, .13), (-2.03, .031, .22, .17),
       (-1.93, .020, .244, .18)]])
   face("Firewall", "seal", xring(-1.928, .020, .244, .18))
   loft("Spinner", "red", [xring(x, .04, r, r) for x, r in
      [(-2.344, .008), (-2.323, .037), (-2.285, .067), (-2.245, .077)]])
   face("Intake", "seal", [(-2.069, -.077, .188), (-2.069, .077, .188),
                            (-2.013, .077, .196), (-2.013, -.077, .196)])
   prop_blades(-2.264, .04)


def prop_blades(x, z):
   for i in range(3):
      a = 2*pi*i/3 + .26
      blade = [(r, w) for r, w in [(.062, -.022), (.19, -.049), (.54, -.044),
                                  (.713, -.030), (.762, -.002), (.746, .032),
                                  (.47, .052), (.16, .038)]]
      face("Propeller", "wood", [(x, r*cos(a)-w*sin(a), z+r*sin(a)+w*cos(a)) for r, w in blade])
   outer = xring(x, z, .762, .762, 48)
   inner = xring(x, z, .19, .19, 48)
   for i in range(48):
      j = (i + 1) % 48
      face("Propeller disc", "prop disc", [inner[i], outer[i], outer[j], inner[j]])


def registration():
   # Vector strokes sit just above the rear deck, parallel to its trailing edge.
   glyphs = {
      "N": [(0, 0), (0, 1), (.7, 0), (.7, 1)],
      "1": [(.12, .78), (.39, 1), (.39, 0)],
      "7": [(0, 1), (.70, 1), (.21, 0)],
      "W": [(0, 1), (.12, 0), (.38, .61), (.64, 0), (.77, 1)],
      "D": [(0, 0), (0, 1), (.48, 1), (.7, .80), (.7, .20), (.48, 0), (0, 0)],
   }
   for index, letter in enumerate("N117WD"):
      y0 = -.82 + index*.28
      strokes = glyphs[letter]
      for a, b in zip(strokes, strokes[1:]):
         u, v = b[0] - a[0], b[1] - a[1]
         n = (u*u + v*v)**.5
         dy, dx = -.042*v/n, .042*u/n
         points = []
         for p, s in ((a, -1), (b, -1), (b, 1), (a, 1)):
            x = 2.75 - .28*(p[1] + s*dx)
            y = y0 + .28*(p[0] + s*dy)
            z = .86 + (x + .28)*(-.94/3.4) + .008
            points.append((x, y, z))
         face("Registration", "ink", points)


def save(path):
   lines = ["AC3Db"]
   for name, (rgb, spec, trans) in materials.items():
      color = " ".join(map(str, rgb))
      lines.append(f'MATERIAL "{name}" rgb {color} amb .42 .42 .42 emis 0 0 0 '
                   f'spec {spec} {spec} {spec} shi 30 trans {trans}')
   lines += ["OBJECT world", f"kids {len(objects)}"]
   for name, surfaces in objects.items():
      vertices = list(dict.fromkeys(p for _, ps, _ in surfaces for p in ps))
      refs = {p: i for i, p in enumerate(vertices)}
      lines += ["OBJECT poly", f'name "{name}"', "crease 45", f"numvert {len(vertices)}"]
      lines += [f"{x:.5f} {z:.5f} {-y:.5f}" for x, y, z in vertices]
      lines.append(f"numsurf {len(surfaces)}")
      for mat, points, smooth in surfaces:
         lines += [f"SURF {'0x30' if smooth else '0x20'}",
                   f"mat {list(materials).index(mat)}", f"refs {len(points)}"]
         lines += [f"{refs[p]} 0 0" for p in points]
      lines.append("kids 0")
   path.write_text("\n".join(lines) + "\n", encoding="ascii")


if __name__ == "__main__":
   hull()
   fixed_gear()
   cockpit()
   propeller()
   registration()
   save(Path(__file__).with_name("fmx4.ac"))
