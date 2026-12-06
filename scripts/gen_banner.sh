#!/usr/bin/env bash
# Builds the all-in-one profile banner: name, subtitle, intro, typing line, badges, drifting lines, bottom fade.
# Usage: [TYPE_COLORS="#a #b #c"] gen_banner.sh OUT.svg   (run where logo_*.txt live)
set -e
OUT=$1
SCH=$(cat logo_scholar.txt); ORC=$(cat logo_orcid.txt); GML=$(cat logo_gmail.txt)
GLOBE="data:image/svg+xml;base64,$(printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="#c9d5ff" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20"/><path d="M2 12h20"/></svg>' | base64 -w0)"
LNK="data:image/svg+xml;base64,$(printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#3b8ee8"><path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 4.455v6.286zM5.337 7.433c-1.144 0-2.063-.926-2.063-2.065 0-1.138.92-2.063 2.063-2.063 1.14 0 2.064.925 2.064 2.063 0 1.139-.925 2.065-2.064 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z"/></svg>' | base64 -w0)"

H=296; FADE0=${FADE0:-76}   # blue starts fading right under the name
line(){ b=$1; a=$2; l=$3; n=$(( (900+2*l)/l*2 + 2 )); q=$((l/4)); h=$((l/2)); d="M0,$b Q$q,$((b-a)) $h,$b"; x=$h; for ((i=0;i<n;i++)); do x=$((x+h)); d="$d T$x,$b"; done; echo "$d"; }

# typing line
TY=196
TL=("World models &amp; world action models" "Object-centric 3D representations" "Robots that work alongside people")
TW=(350 330 330); TN=(34 33 33); read -r -a TC <<< "${TYPE_COLORS:-#c9d5ff #7ff0dc #ffcf7a}"

# badges: label, width, icon
BL=("Website" "Google Scholar" "LinkedIn" "ORCID" "Email")
BW=(98 142 102 90 83); BI=("$GLOBE" "$SCH" "$LNK" "$ORC" "$GML")
GAP=10; TOT=0; for w in "${BW[@]}"; do TOT=$((TOT+w)); done; TOT=$((TOT+GAP*4)); BX=$(( (900-TOT)/2 )); BY=218

{
cat <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 $H" width="900" height="$H" role="img" aria-label="Yiming Chen · Machine Learning PhD · Georgia Tech · Co-advised by Sidd Karamcheti and James Hays · Website, Google Scholar, LinkedIn, ORCID, Email">
<style>
text{font-family:-apple-system,BlinkMacSystemFont,"Segoe UI",Helvetica,Arial,sans-serif;fill:#fff;text-anchor:middle;dominant-baseline:middle}
.fi{opacity:0;animation:f 1.2s ease-in-out forwards}
.n{font-size:52px;font-weight:700}
.d{font-size:19px;font-weight:500;animation-delay:.15s}
.i{font-size:15px;fill:${INTRO_COLOR:-#fff};opacity:0;animation:fi 1.2s ease-in-out .3s forwards}
.b{font-size:14px;text-anchor:start}
.bd{opacity:0;animation:f 1.2s ease-in-out .45s forwards}
@keyframes f{to{opacity:1}}
@keyframes fi{to{opacity:.88}}
.l{fill:none;stroke:#fff;stroke-width:1.5;animation:s linear infinite}
@keyframes s{to{transform:translateX(var(--l))}}
.ty{font-size:20px;font-weight:600;text-anchor:start}
.r,.c{transform-box:fill-box;transform-origin:0 50%;animation-duration:12s;animation-iteration-count:infinite}
.k{animation:blink 1s steps(1,end) infinite}
@keyframes blink{50%{opacity:0}}
EOF
for i in 0 1 2; do d=$((i*4)); n=${TN[$i]}; L=${TW[$i]}; cat <<EOF
#r$i{animation-name:t$i;animation-delay:${d}s;transform:scaleX(0)}
#c$i{animation-name:m$i;animation-delay:${d}s;opacity:0}
@keyframes t$i{0%{transform:scaleX(0);animation-timing-function:steps($n,end)}11%{transform:scaleX(1)}27%{transform:scaleX(1);animation-timing-function:steps($n,end)}31%{transform:scaleX(0)}100%{transform:scaleX(0)}}
@keyframes m$i{0%{opacity:1;transform:translateX(0);animation-timing-function:steps($n,end)}11%{transform:translateX(${L}px)}27%{transform:translateX(${L}px);animation-timing-function:steps($n,end)}31%{opacity:1;transform:translateX(0)}31.1%{opacity:0}100%{opacity:0}}
EOF
done
cat <<EOF
</style>
<defs>
<linearGradient id="g" gradientUnits="userSpaceOnUse" x1="0" y1="$FADE0" x2="0" y2="$H"><stop offset="0" stop-color="#fff"/><stop offset="1" stop-color="#000"/></linearGradient>
<mask id="m" maskUnits="userSpaceOnUse" x="0" y="0" width="900" height="$H"><rect width="900" height="$H" fill="url(#g)"/></mask>
<clipPath id="rc"><rect width="900" height="$((H+20))" rx="12"/></clipPath>
EOF
for i in 0 1 2; do L=${TW[$i]}; x=$((450 - L/2)); echo "<clipPath id=\"k$i\"><rect id=\"r$i\" class=\"r\" x=\"$x\" y=\"$((TY-20))\" width=\"$L\" height=\"40\"/></clipPath>"; done
cat <<EOF
</defs>
<g mask="url(#m)" clip-path="url(#rc)">
<rect width="900" height="$H" fill="#2949a8"/>
<path class="l" style="--l:-300px;animation-duration:14s;opacity:.24" d="$(line 120 16 300)"/>
<path class="l" style="--l:-450px;animation-duration:19s;opacity:.34" d="$(line 150 18 450)"/>
<path class="l" style="--l:-360px;animation-duration:11s;opacity:.28" d="$(line 182 14 360)"/>
<path class="l" style="--l:-600px;animation-duration:24s;opacity:.40" d="$(line 214 20 600)"/>
<path class="l" style="--l:-400px;animation-duration:16s;opacity:.30" d="$(line 246 12 400)"/>
</g>
<text class="n fi" x="450" y="58">Yiming Chen</text>
<text class="d fi" x="450" y="102">Machine Learning PhD · Georgia Tech</text>
<text class="i" x="450" y="138">Co-advised by Sidd Karamcheti and James Hays at Georgia Tech</text>
<text class="i" x="450" y="160">Building robots that understand, predict, and act in the physical world alongside people</text>
EOF
for i in 0 1 2; do L=${TW[$i]}; x=$((450 - L/2)); cat <<EOF
<text class="ty" x="$x" y="$TY" textLength="$L" lengthAdjust="spacing" fill="${TC[$i]}" style="fill:${TC[$i]}" clip-path="url(#k$i)">${TL[$i]}</text>
<g id="c$i" class="c"><rect class="k" x="$((x+2))" y="$((TY-12))" width="2" height="24" fill="${TC[$i]}"/></g>
EOF
done
echo '<g class="bd">'
x=$BX
for i in 0 1 2 3 4; do w=${BW[$i]}; lw=$((w-46)); cat <<EOF
<rect x="$x" y="$BY" width="$w" height="32" rx="6" fill="#0d1117" fill-opacity=".6"/>
<image x="$((x+12))" y="$((BY+8))" width="16" height="16" href="${BI[$i]}"/>
<text class="b" x="$((x+34))" y="$((BY+17))" textLength="$lw" lengthAdjust="spacing">${BL[$i]}</text>
EOF
x=$((x+w+GAP)); done
echo '</g>'
echo '</svg>'
} > "$OUT"
