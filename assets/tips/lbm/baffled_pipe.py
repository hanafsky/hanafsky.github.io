# /// script
# requires-python = "==3.13.*"
# dependencies = [
#     "build123d==0.14.0",
#     "cadquery-ocp-novtk==8.0.1.1.0",
#     "numpy==2.5.5",
#     "scipy==1.18.1",
# ]
#
# [tool.uv]
# exclude-newer = "2026-12-12T00:00:00Z"
# ///
from build123d import Box, Cylinder, Pos, Rot
from lbm_export import Region, export_geometry, on_plane

fluid = Pos(50, 0, 0) * Rot(0, 90, 0) * Cylinder(10, 100)  # 内径20 mm、x = 0..100
# 管からはみ出す高さ20 mmの箱を引く。中心をz = ∓8に置くと、管の中には高さ12 mm（60%）だけ入る
for x, z in [(20, -8), (40, 8), (60, -8), (80, 8)]:
    fluid -= Pos(x, 0, z) * Box(3, 30, 20)

geom = export_geometry(
    fluid,
    "baffled_pipe",
    regions={
        "inlet": Region("inlet", where=on_plane(x=0)),
        "outlet": Region("outlet", where=on_plane(x=100)),
        # 両端以外の平面は、すべてじゃま板の表面
        "baffles": Region("wall", where=lambda f: f.is_planar and 1 < f.center().X < 99),
    },
    unit="mm",
    tolerance=0.05,
)
for r in geom["regions"]:
    print(f"{r['name']:8} {r['area']['mesh']:8.2f} mm² (CAD {r['area']['cad']:.2f})")
print(f"volume   {geom['volume']['mesh']:8.1f} mm³ (CAD {geom['volume']['cad']:.1f})")
