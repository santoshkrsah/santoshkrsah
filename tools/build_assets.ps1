# Rebuilds every SVG in ../assets. See ../BLUEPRINT.md.
# Run from anywhere:  powershell -ExecutionPolicy Bypass -File tools\build_assets.ps1
# Needs internet (downloads the tech stack logos). Keep this file ASCII only.
$ErrorActionPreference = "Stop"
$assets = Join-Path (Split-Path $PSScriptRoot -Parent) "assets"
New-Item -ItemType Directory -Force $assets | Out-Null
$utf8 = New-Object Text.UTF8Encoding($false)
$font = "Segoe UI, Helvetica, Arial, sans-serif"
$mono = "Consolas, Menlo, monospace"

function Save-Svg($name, $text) {
  [void][xml]$text   # stops here if the SVG is not valid XML
  [IO.File]::WriteAllText((Join-Path $assets "$name.svg"), $text.Replace("`r`n", "`n"), $utf8)
}

# ===================== CONTACT BUTTONS =====================
$globe = '<g fill="none" stroke="#fff" stroke-width="2"><circle cx="36" cy="36" r="11"/><ellipse cx="36" cy="36" rx="5" ry="11"/><path d="M25 36h22"/></g>'
$in    = "<text x=`"36`" y=`"43`" text-anchor=`"middle`" font-family=`"$font`" font-size=`"21`" font-weight=`"700`" fill=`"#fff`">in</text>"
$mail  = '<g fill="none" stroke="#fff" stroke-width="2" stroke-linejoin="round"><rect x="25" y="29" width="22" height="15" rx="2.5"/><path d="M26 30.5l10 8.5 10-8.5"/></g>'

function New-Button($name, $c1, $c2, $title, $sub, $icon, $delay) {
Save-Svg $name @"
<svg xmlns="http://www.w3.org/2000/svg" width="236" height="84" viewBox="0 0 236 84" role="img" aria-label="$title - $sub">
  <defs>
    <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="$c1"/><stop offset="1" stop-color="$c2"/></linearGradient>
    <linearGradient id="shine" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset="0.5" stop-color="#fff" stop-opacity="0.35"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient>
    <clipPath id="box"><rect x="6" y="6" width="224" height="72" rx="18"/></clipPath>
    <filter id="blur" x="-30%" y="-60%" width="160%" height="220%"><feGaussianBlur stdDeviation="4"/></filter>
  </defs>
  <rect x="10" y="11" width="216" height="66" rx="18" fill="url(#bg)" opacity="0.55" filter="url(#blur)">
    <animate attributeName="opacity" values="0.3;0.8;0.3" dur="3s" begin="$delay" repeatCount="indefinite"/>
  </rect>
  <rect x="6" y="6" width="224" height="72" rx="18" fill="url(#bg)"/>
  <g clip-path="url(#box)">
    <rect x="-90" y="0" width="60" height="84" fill="url(#shine)" transform="skewX(-20)">
      <animate attributeName="x" values="-90;300;300" keyTimes="0;0.35;1" dur="4s" begin="$delay" repeatCount="indefinite"/>
    </rect>
  </g>
  <rect x="6.75" y="6.75" width="222.5" height="70.5" rx="17.5" fill="none" stroke="#fff" stroke-opacity="0.3" stroke-width="1.5"/>
  <g transform="translate(6,6)"><circle cx="36" cy="36" r="22" fill="#fff" fill-opacity="0.18"/>$icon</g>
  <text x="74" y="39" font-family="$font" font-size="17" font-weight="700" fill="#fff">$title</text>
  <text x="74" y="58" font-family="$font" font-size="12" fill="#fff" fill-opacity="0.85">$sub</text>
  <path d="M206 36l7 6-7 6" fill="none" stroke="#fff" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
    <animateTransform attributeName="transform" type="translate" values="0 0;4 0;0 0" dur="1.4s" repeatCount="indefinite"/>
  </path>
</svg>
"@
}
New-Button "portfolio" "#7c3aed" "#ec4899" "My Portfolio" "santoshkr.in"      $globe "0s"
New-Button "linkedin"  "#0a66c2" "#0ea5e9" "LinkedIn"     "Let's connect"     $in    "0.5s"
New-Button "email"     "#0d9488" "#06b6d4" "Email Me"     "info@santoshkr.in" $mail  "1s"

# ===================== SECTION HEADINGS =====================
function New-Heading($name, $title) {
Save-Svg $name @"
<svg xmlns="http://www.w3.org/2000/svg" width="480" height="56" viewBox="0 0 480 56" role="img" aria-label="$title">
  <defs><linearGradient id="g" gradientUnits="userSpaceOnUse" x1="90" y1="0" x2="390" y2="0"><stop offset="0" stop-color="#8b5cf6"/><stop offset="0.5" stop-color="#3b82f6"/><stop offset="1" stop-color="#06b6d4"/></linearGradient></defs>
  <text x="240" y="32" text-anchor="middle" font-family="$font" font-size="26" font-weight="700" letter-spacing="1" fill="url(#g)">$title</text>
  <rect x="190" y="44" width="100" height="4" rx="2" fill="url(#g)">
    <animate attributeName="width" values="60;180;60" dur="3.5s" repeatCount="indefinite"/>
    <animate attributeName="x" values="210;150;210" dur="3.5s" repeatCount="indefinite"/>
  </rect>
</svg>
"@
}
New-Heading "h-about"    "About Me"
New-Heading "h-tech"     "Tech Stack"
New-Heading "h-projects" "Featured Projects"
New-Heading "h-stats"    "GitHub Analytics"

# ===================== PROJECT CARDS =====================
function New-Card($name, $c1, $c2, $title, $l1, $l2, $lang, $dot) {
Save-Svg $name @"
<svg xmlns="http://www.w3.org/2000/svg" width="420" height="150" viewBox="0 0 420 150" role="img" aria-label="$title - $l1 $l2">
  <defs><linearGradient id="a" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="$c1"/><stop offset="1" stop-color="$c2"/></linearGradient></defs>
  <rect x="2" y="2" width="416" height="146" rx="16" fill="#111827"/>
  <rect x="2" y="2" width="416" height="146" rx="16" fill="none" stroke="url(#a)" stroke-width="2"/>
  <rect x="22" y="24" width="6" height="30" rx="3" fill="url(#a)"/>
  <text x="40" y="46" font-family="$font" font-size="20" font-weight="700" fill="#f9fafb">$title</text>
  <text x="22" y="80" font-family="$font" font-size="14" fill="#9ca3af">$l1</text>
  <text x="22" y="100" font-family="$font" font-size="14" fill="#9ca3af">$l2</text>
  <circle cx="28" cy="125" r="6" fill="$dot"/>
  <text x="42" y="130" font-family="$font" font-size="13" fill="#e5e7eb">$lang</text>
  <text x="396" y="130" text-anchor="end" font-family="$font" font-size="13" font-weight="600" fill="$c2">View repo &#8594;</text>
</svg>
"@
}
New-Card "p-portfolio" "#7c3aed" "#ec4899" "Portfolio Website"    "My open-source personal" "portfolio website."     "JavaScript" "#f1e05a"
New-Card "p-neura"     "#0a66c2" "#38bdf8" "Neura"                "A simple, friendly spin" "on &quot;learn&quot;."  "EJS"        "#a91e50"
New-Card "p-drive"     "#0d9488" "#2dd4bf" "Online Storage Drive" "A working online drive," "built for learning."    "PHP"        "#8993be"
New-Card "p-playwright" "#16a34a" "#4ade80" "Playwright Framework" "UI and API test automation" "with TestNG and GitHub Actions." "Java"  "#b07219"

# ===================== TEST RUN ANIMATION (About Me) =====================
function Anim($start) {
  $a = [math]::Round($start/9,3); $b = [math]::Round($a+0.03,3)
  "<animate attributeName=`"opacity`" values=`"0;0;1;1;0`" keyTimes=`"0;$a;$b;0.96;1`" dur=`"9s`" repeatCount=`"indefinite`"/>"
}
$tests = ""
$i = 0
foreach ($name in "Login with valid user", "API returns status 200", "Add to cart and checkout", "Cross-browser run") {
  $y = 108 + $i*32
  $tests += "<g>$(Anim (0.8 + $i*0.9))<circle cx=`"34`" cy=`"$($y-5)`" r=`"9`" fill=`"#22c55e`" fill-opacity=`"0.18`"/><path d=`"M30 $($y-5)l3 3 6-6`" fill=`"none`" stroke=`"#22c55e`" stroke-width=`"2`" stroke-linecap=`"round`" stroke-linejoin=`"round`"/><text x=`"52`" y=`"$y`" font-family=`"$mono`" font-size=`"14`" fill=`"#e5e7eb`">$name</text><text x=`"372`" y=`"$y`" text-anchor=`"end`" font-family=`"$mono`" font-size=`"12`" font-weight=`"700`" fill=`"#22c55e`">PASS</text></g>"
  $i++
}
Save-Svg "test-run" @"
<svg xmlns="http://www.w3.org/2000/svg" width="400" height="280" viewBox="0 0 400 280" role="img" aria-label="Animated automated test run with all tests passing">
  <defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#7c3aed"/><stop offset="0.5" stop-color="#3b82f6"/><stop offset="1" stop-color="#06b6d4"/></linearGradient></defs>
  <rect x="2" y="2" width="396" height="276" rx="14" fill="#111827" stroke="url(#g)" stroke-width="2"/>
  <circle cx="24" cy="24" r="5.5" fill="#ff5f56"/><circle cx="42" cy="24" r="5.5" fill="#ffbd2e"/><circle cx="60" cy="24" r="5.5" fill="#27c93f"/>
  <text x="200" y="29" text-anchor="middle" font-family="$mono" font-size="12" fill="#9ca3af">automation-suite</text>
  <path d="M2 46H398" stroke="#1f2937" stroke-width="1.5"/>
  <text x="24" y="73" font-family="$mono" font-size="14" fill="#38bdf8">`$ mvn test</text>
  <rect x="110" y="61" width="8" height="15" fill="#38bdf8"><animate attributeName="opacity" values="1;0;1" dur="1s" repeatCount="indefinite"/></rect>
  $tests
  <rect x="24" y="232" width="352" height="6" rx="3" fill="#1f2937"/>
  <rect x="24" y="232" width="352" height="6" rx="3" fill="url(#g)"><animate attributeName="width" values="0;0;88;176;264;352;352" keyTimes="0;0.089;0.19;0.29;0.39;0.49;1" dur="9s" repeatCount="indefinite"/></rect>
  <text x="200" y="263" text-anchor="middle" font-family="$mono" font-size="14" font-weight="700" letter-spacing="2" fill="#22c55e">$(Anim 4.5)BUILD SUCCESS</text>
</svg>
"@

# ===================== SPACER (analytics row) =====================
Save-Svg "gap" '<svg xmlns="http://www.w3.org/2000/svg" width="8" height="8" viewBox="0 0 8 8"></svg>'

# ===================== TECH STACK PANEL =====================
# To add / remove / reorder a tool, edit $rows (max 6 per row).
# Item = @("icon id", "label"). Plain ids come from skillicons.dev.
$rows = @(
  @{ title = "Test Automation"; color = "#ec4899"; items = @(@("selenium","Selenium"), @("playwright","Playwright"), @("dbms","DBMS"), @("postman","Postman"), @("jenkins","Jenkins"), @("browserstack","BrowserStack")) },
  @{ title = "Languages &amp; DB"; color = "#38bdf8"; items = @(@("java","Java"), @("python","Python"), @("ruby","Ruby"), @("js","JavaScript"), @("php","PHP"), @("mysql","MySQL")) },
  @{ title = "Tools"; color = "#2dd4bf"; items = @(@("claude","Claude"), @("vscode","VS Code"), @("githubcopilot","Copilot"), @("jira","Jira"), @("git","Git"), @("github","GitHub")) }
)
# ids drawn as a white simpleicons.org logo on a tile of this colour
$tiles = @{ claude = "#d97757"; githubcopilot = "#242938"; jira = "#0052cc" }

function Get-DataUri($url, $type) { "data:$type;base64," + [Convert]::ToBase64String((New-Object Net.WebClient).DownloadData($url)) }
function Tile($cx, $y, $color) { "<rect x=`"$($cx-20)`" y=`"$($y+13)`" width=`"40`" height=`"40`" rx=`"9`" fill=`"$color`"/>" }
function Logo($cx, $y, $size, $uri) { "<image x=`"$($cx-$size/2)`" y=`"$($y+33-$size/2)`" width=`"$size`" height=`"$size`" href=`"$uri`"/>" }

$rowH = 86
$h = $rows.Count * $rowH + 12
$body = ""
$i = 0
foreach ($r in $rows) {
  $y = 6 + $i * $rowH
  if ($i -gt 0) { $body += "<path d=`"M22 $($y)H658`" stroke=`"#1f2937`" stroke-width=`"1`"/>" }
  $body += "<rect x=`"22`" y=`"$($y+29)`" width=`"4`" height=`"28`" rx=`"2`" fill=`"$($r.color)`"/>"
  $body += "<text x=`"36`" y=`"$($y+48)`" font-family=`"$font`" font-size=`"15`" font-weight=`"700`" fill=`"#f9fafb`">$($r.title)</text>"
  $x = 178
  foreach ($it in $r.items) {
    $id = $it[0]
    $cx = $x + 40
    if ($tiles.ContainsKey($id)) {
      $body += (Tile $cx $y $tiles[$id]) + (Logo $cx $y 26 (Get-DataUri "https://cdn.simpleicons.org/$id/ffffff" "image/svg+xml"))
    } elseif ($id -eq "dbms") {
      # no brand logo: draw a database cylinder
      $body += (Tile $cx $y "#6366f1") + "<g fill=`"none`" stroke=`"#fff`" stroke-width=`"2`"><ellipse cx=`"$cx`" cy=`"$($y+23)`" rx=`"11`" ry=`"4`"/><path d=`"M$($cx-11) $($y+23)v20c0 2.2 4.9 4 11 4s11-1.8 11-4v-20M$($cx-11) $($y+33)c0 2.2 4.9 4 11 4s11-1.8 11-4`"/></g>"
    } elseif ($id -eq "playwright") {
      $body += (Tile $cx $y "#242938") + (Logo $cx $y 30 (Get-DataUri "https://raw.githubusercontent.com/devicons/devicon/master/icons/playwright/playwright-original.svg" "image/svg+xml"))
    } elseif ($id -eq "browserstack") {
      # new hexagon logo, taken from BrowserStack's official GitHub account (devicon/old CDNs have the old logo)
      $body += (Tile $cx $y "#242938") + (Logo $cx $y 32 (Get-DataUri "https://github.com/browserstack.png?size=120" "image/png"))
    } else {
      $body += Logo $cx $y 40 (Get-DataUri "https://skillicons.dev/icons?i=$id" "image/svg+xml")
    }
    $body += "<text x=`"$cx`" y=`"$($y+72)`" text-anchor=`"middle`" font-family=`"$font`" font-size=`"11.5`" fill=`"#9ca3af`">$($it[1])</text>"
    $x += 80
  }
  $i++
}
Save-Svg "tech-stack" "<svg xmlns=`"http://www.w3.org/2000/svg`" width=`"680`" height=`"$h`" viewBox=`"0 0 680 $h`" role=`"img`" aria-label=`"Tech stack`"><rect x=`"1`" y=`"1`" width=`"678`" height=`"$($h-2)`" rx=`"14`" fill=`"#111827`" stroke=`"#1f2937`" stroke-width=`"1.5`"/>$body</svg>"

"Done: $((Get-ChildItem $assets -Filter *.svg).Count) SVG files in $assets"
