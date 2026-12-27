#!/usr/bin/env bash
set -Eeuo pipefail

OWNER="${GITHUB_OWNER:-QuackHack-McBlindy}"
OUTPUT="${OUTPUT_FILE:-home/total-stars.svg}"
API="https://api.github.com"
API_VERSION="2026-03-10"

if ! command -v gh >/dev/null 2>&1; then
    echo "Error: GitHub CLI (gh) is required." >&2
    exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
    echo "Error: jq is required." >&2
    exit 1
fi

TOKEN="${STAR_HISTORY_TOKEN:-${GITHUB_TOKEN:-$(gh auth token 2>/dev/null || true)}}"

if [[ -z "$TOKEN" ]]; then
    echo "Error: No GitHub token found. Run: gh auth login" >&2
    exit 1
fi

mkdir -p "$(dirname "$OUTPUT")"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

api_get() {
    local url="$1"
    shift

    curl --fail --silent --show-error \
        --retry 3 \
        --retry-delay 2 \
        -H "Authorization: Bearer $TOKEN" \
        -H "Accept: application/vnd.github+json" \
        -H "X-GitHub-Api-Version: $API_VERSION" \
        "$@" \
        "$url"
}

echo "Fetching repositories owned by $OWNER..."

api_get "$API/user/repos?per_page=100&sort=updated&affiliation=owner&page=1" \
    > "$tmp/repos.json"

page=2
while :; do
    api_get "$API/user/repos?per_page=100&sort=updated&affiliation=owner&page=$page" \
        > "$tmp/repos-page.json"

    count="$(jq 'length' "$tmp/repos-page.json")"
    [[ "$count" -gt 0 ]] || break

    jq -s '.[0] + .[1]' "$tmp/repos.json" "$tmp/repos-page.json" \
        > "$tmp/repos-combined.json"

    mv "$tmp/repos-combined.json" "$tmp/repos.json"
    ((page += 1))
done

jq --arg owner "$OWNER" \
    '[.[] | select(.owner.login | ascii_downcase == ($owner | ascii_downcase))]' \
    "$tmp/repos.json" > "$tmp/owned-repos.json"

repo_count="$(jq 'length' "$tmp/owned-repos.json")"

echo "Found $repo_count repositories."

if [[ "$repo_count" -eq 0 ]]; then
    echo "No repositories found for $OWNER." >&2
    exit 1
fi


: > "$tmp/stars.jsonl"

while IFS= read -r repo; do
    full_name="$(jq -r '.full_name' <<< "$repo")"
    echo "Fetching stars: $full_name"

    page=1

    while :; do
        url="$API/repos/$full_name/stargazers?per_page=100&page=$page"

        if ! response="$(
            api_get "$url" \
                -H "Accept: application/vnd.github.star+json"
        )"; then
            echo "Failed to fetch stargazers for $full_name." >&2
            echo "Check token permissions and repository access." >&2
            exit 1
        fi

        count="$(jq 'length' <<< "$response")"
        [[ "$count" -gt 0 ]] || break

        jq -r '.[].starred_at // empty' <<< "$response" \
            >> "$tmp/stars.jsonl"

        ((page += 1))
    done
done < <(jq -c '.[]' "$tmp/owned-repos.json")

total_stars="$(wc -l < "$tmp/stars.jsonl" | tr -d ' ')"

echo "Collected $total_stars star events."

jq -Rn '
    [inputs
     | fromdateiso8601
     | . - (. % 604800)]
    | sort
    | group_by(.)
    | map({
        timestamp: .[0],
        increment: length
      })
    | reduce .[] as $week (
        {total: 0, points: []};
        .total += $week.increment
        | .points += [{
            timestamp: $week.timestamp,
            total: .total
          }]
      )
    | .points
' "$tmp/stars.jsonl" > "$tmp/points.json"

point_count="$(jq 'length' "$tmp/points.json")"

if [[ "$point_count" -eq 0 ]]; then
    echo "No star timestamps found. No chart generated." >&2
    exit 1
fi

WIDTH=1000
HEIGHT=420
LEFT=75
RIGHT=35
TOP=45
BOTTOM=65

PLOT_WIDTH=$((WIDTH - LEFT - RIGHT))
PLOT_HEIGHT=$((HEIGHT - TOP - BOTTOM))

first_time="$(jq '.[0].timestamp' "$tmp/points.json")"
last_time="$(jq '.[-1].timestamp' "$tmp/points.json")"
max_stars="$(jq '.[-1].total' "$tmp/points.json")"

time_range=$((last_time - first_time))
((time_range > 0)) || time_range=1

((max_stars > 0)) || max_stars=1

jq -r \
    --argjson left "$LEFT" \
    --argjson top "$TOP" \
    --argjson pw "$PLOT_WIDTH" \
    --argjson ph "$PLOT_HEIGHT" \
    --argjson first "$first_time" \
    --argjson range "$time_range" \
    --argjson max "$max_stars" '
    [
        .[] |
        [
            ($left + ((.timestamp - $first) / $range * $pw)),
            ($top + ($ph - (.total / $max * $ph)))
        ]
    ]
    | to_entries
    | map(
        (if .key == 0 then "M " else "L " end)
        + (.value[0] | tostring)
        + " "
        + (.value[1] | tostring)
    )
    | join(" ")
' "$tmp/points.json" > "$tmp/path.txt"

path="$(cat "$tmp/path.txt")"

latest="$(jq '.[-1].total' "$tmp/points.json")"

cat > "$OUTPUT" <<SVG
<svg xmlns="http://www.w3.org/2000/svg"
     width="$WIDTH"
     height="$HEIGHT"
     viewBox="0 0 $WIDTH $HEIGHT"
     role="img"
     aria-label="Total GitHub stars over time">

  <defs>
    <linearGradient id="background" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="#0b1220"/>
      <stop offset="100%" stop-color="#080b14"/>
    </linearGradient>

    <linearGradient id="area" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#00e5ff" stop-opacity="0.28"/>
      <stop offset="55%" stop-color="#0077ff" stop-opacity="0.10"/>
      <stop offset="100%" stop-color="#0077ff" stop-opacity="0"/>
    </linearGradient>

    <filter id="glow" x="-50%" y="-50%" width="200%" height="200%">
      <feGaussianBlur stdDeviation="5" result="blur"/>
      <feMerge>
        <feMergeNode in="blur"/>
        <feMergeNode in="SourceGraphic"/>
      </feMerge>
    </filter>

    <filter id="softGlow" x="-50%" y="-50%" width="200%" height="200%">
      <feGaussianBlur stdDeviation="12"/>
    </filter>

    <pattern id="grid" width="50" height="50"
             patternUnits="userSpaceOnUse">
      <path d="M 50 0 L 0 0 0 50"
            fill="none"
            stroke="#26364f"
            stroke-width="0.7"
            opacity="0.4"/>
    </pattern>
  </defs>


  <rect width="100%" height="100%" rx="16"
        fill="url(#background)"/>

  <rect width="100%" height="100%" rx="16"
        fill="url(#grid)"/>

  <text x="$LEFT" y="32"
        fill="#8ba3c7"
        font-family="sans-serif"
        font-size="11"
        font-weight="600"
        letter-spacing="2">
    GITHUB STAR HISTORY
  </text>


  <text x="$LEFT" y="65"
        fill="#ffffff"
        font-family="sans-serif"
        font-size="22"
        font-weight="700">
    🦯🦆 QuackHack-McBLindy
  </text>

  <text x="$((WIDTH / 2 + 380))" y="29"
        fill="#7d91ad"
        font-family="sans-serif"
        font-size="10"
        text-anchor="middle"
        letter-spacing="1.5">
    TOTAL STARS
  </text>

  <text x="$((WIDTH / 2 + 380))" y="63"
        fill="#00e5ff"
        stroke="#000000"
        stroke-width="1.8"
        paint-order="stroke fill"
        stroke-linejoin="round"
        font-family="sans-serif"
        font-size="27"
        font-weight="700"
        text-anchor="middle">
    ★ $latest
  </text>

  <path d="$path"
        fill="none"
        stroke="#00c8ff"
        stroke-width="12"
        opacity="0.22"
        filter="url(#softGlow)"
        stroke-linecap="round"
        stroke-linejoin="round"/>

  <path d="$path L $((WIDTH - RIGHT)) $((HEIGHT - BOTTOM)) L $LEFT $((HEIGHT - BOTTOM)) Z"
        fill="url(#area)"
        stroke="none"/>

  <path d="$path"
        fill="none"
        stroke="#00e5ff"
        stroke-width="3"
        stroke-linecap="round"
        stroke-linejoin="round"
        filter="url(#glow)"/>

  <path d="$path"
        fill="none"
        stroke="#b9f7ff"
        stroke-width="1"
        opacity="0.85"
        stroke-linecap="round"
        stroke-linejoin="round"/>

  <circle cx="$((WIDTH - RIGHT))"
          cy="$(jq -r --argjson top "$TOP" --argjson ph "$PLOT_HEIGHT" --argjson max "$max_stars" '.[-1] | ($top + ($ph - (.total / $max * $ph)))' "$tmp/points.json")"
          r="9"
          fill="#00e5ff"
          opacity="0.18"
          filter="url(#softGlow)"/>

  <circle cx="$((WIDTH - RIGHT))"
          cy="$(jq -r --argjson top "$TOP" --argjson ph "$PLOT_HEIGHT" --argjson max "$max_stars" '.[-1] | ($top + ($ph - (.total / $max * $ph)))' "$tmp/points.json")"
          r="4"
          fill="#ffffff"
          stroke="#00e5ff"
          stroke-width="2"
          filter="url(#glow)"/>

  <line x1="$LEFT" y1="$((HEIGHT - BOTTOM))"
        x2="$((WIDTH - RIGHT))" y2="$((HEIGHT - BOTTOM))"
        stroke="#30435f"
        stroke-width="1"/>

  <text x="$LEFT" y="$((HEIGHT - 25))"
        fill="#7185a3"
        font-family="sans-serif"
        font-size="12">
    $(date -u -d "@$first_time" '+%Y-%m-%d' 2>/dev/null || date -u -r "$first_time" '+%Y-%m-%d')
  </text>

  <text x="$((WIDTH - RIGHT))" y="$((HEIGHT - 25))"
        fill="#7185a3"
        font-family="sans-serif"
        font-size="12"
        text-anchor="end">
    $(date -u -d "@$last_time" '+%Y-%m-%d' 2>/dev/null || date -u -r "$last_time" '+%Y-%m-%d')
  </text>

  <text x="$LEFT" y="$((HEIGHT - 45))"
        fill="#00e5ff"
        font-family="sans-serif"
        font-size="11">
    ● $repo_count repositories tracked
  </text>

  <text x="$((WIDTH - RIGHT))" y="$((HEIGHT - 45))"
        fill="#7185a3"
        font-family="sans-serif"
        font-size="11"
        text-anchor="end">
    LIVE STAR HISTORY
  </text>

</svg>
SVG



echo "Chart written to $OUTPUT"
echo "Total stars: $latest"
git add "$OUTPUT"
