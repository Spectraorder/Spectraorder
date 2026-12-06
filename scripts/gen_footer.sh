#!/usr/bin/env bash
# Footer that mirrors the banner: transparent at the top, fading into the blue panel, drifting lines.
# Usage: [PANEL=#hex|none LINE_COLOR=#hex OUTLINE=#hex SIDE_FADE=1] gen_footer.sh OUT.svg
set -e
H=96
line(){ b=$1; a=$2; l=$3; n=$(( (900+2*l)/l*2 + 2 )); q=$((l/4)); h=$((l/2)); d="M0,$b Q$q,$((b-a)) $h,$b"; x=$h; for ((i=0;i<n;i++)); do x=$((x+h)); d="$d T$x,$b"; done; echo "$d"; }
cat > "$1" <<SVG
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 $H" width="900" height="$H" role="img" aria-label="">
<style>.l{fill:none;stroke:${LINE_COLOR:-#fff};stroke-width:1.5;animation:s linear infinite}@keyframes s{to{transform:translateX(var(--l))}}</style>
<defs>
<linearGradient id="g" gradientUnits="userSpaceOnUse" x1="0" y1="0" x2="0" y2="$H"><stop offset="0" stop-color="#000"/><stop offset="1" stop-color="#fff"/></linearGradient>
<mask id="m" maskUnits="userSpaceOnUse" x="0" y="0" width="900" height="$H"><rect width="900" height="$H" fill="url(#g)"/></mask>
<clipPath id="rc"><rect y="-20" width="900" height="$((H+20))" rx="12"/></clipPath>
<linearGradient id="gh" gradientUnits="userSpaceOnUse" x1="0" y1="0" x2="900" y2="0"><stop offset="0" stop-color="#000"/><stop offset=".14" stop-color="#fff"/><stop offset=".86" stop-color="#fff"/><stop offset="1" stop-color="#000"/></linearGradient>
<mask id="mh" maskUnits="userSpaceOnUse" x="0" y="0" width="900" height="$H"><rect width="900" height="$H" fill="url(#gh)"/></mask>
</defs>
<g$([ -n "$SIDE_FADE" ] && echo ' mask="url(#mh)"')>
<g mask="url(#m)" clip-path="url(#rc)">
<rect width="900" height="$H" fill="${PANEL:-#2949a8}"/>
$([ -n "$OUTLINE" ] && echo "<path d=\"M0.75,0 V$((H-13)).25 A12,12 0 0 0 12.75,$((H-1)).25 H887.25 A12,12 0 0 0 899.25,$((H-13)).25 V0\" fill=\"none\" stroke=\"$OUTLINE\" stroke-width=\"1.5\"/>")
<path class="l" style="--l:-450px;animation-duration:19s;opacity:.34" d="$(line 46 16 450)"/>
<path class="l" style="--l:-360px;animation-duration:11s;opacity:.28" d="$(line 62 12 360)"/>
<path class="l" style="--l:-600px;animation-duration:24s;opacity:.40" d="$(line 78 18 600)"/>
</g>
</g>
</svg>
SVG
