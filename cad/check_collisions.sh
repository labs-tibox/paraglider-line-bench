#!/bin/bash
# Render only the overlaps between the sled group and the fixed parts of assembly.scad,
# at several positions of the travel, and measure their volume. Faces that merely touch
# (the sled against the feet) leave zero-volume slivers:
# only a real overlap has a volume.
# Usage: ./check_collisions.sh [extra -D options]   e.g. ./check_collisions.sh -D sled_length=100
cd "$(dirname "$0")"
tmp=$(mktemp --suffix=.stl)
status=0
for pos in 0 0.25 0.5 0.75 1; do
    out=$(openscad --backend=manifold -o "$tmp" -D collision_check_only=true -D sled_pos=$pos "$@" assembly.scad 2>&1)
    if echo "$out" | grep -q "empty"; then
        echo "pos=$pos : ok, no overlap"
    else
        vol=$(python3 - "$tmp" <<'PY'
import re, sys
t = open(sys.argv[1]).read()
v = [tuple(map(float, m.groups())) for m in re.finditer(r'vertex\s+(\S+)\s+(\S+)\s+(\S+)', t)]
s = 0
for i in range(0, len(v), 3):
    a, b, c = v[i:i + 3]
    s += (a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0]) + a[2] * (b[0] * c[1] - b[1] * c[0])) / 6
print("%.3f" % abs(s))
PY
)
        if python3 -c "import sys; sys.exit(0 if float('$vol') < 0.5 else 1)"; then
            echo "pos=$pos : ok, touching faces only ($vol mm3)"
        else
            echo "pos=$pos : COLLISION ($vol mm3 of overlap)"; status=1
        fi
    fi
done
rm -f "$tmp"
exit $status
