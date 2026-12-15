# Bygger index.html (en enkelt fil) fra src/index.template.html.
#  - "12u"-verdier i CSS blir calc(12*var(--u))
$root = $PSScriptRoot
$t = [IO.File]::ReadAllText("$root\src\index.template.html")

$m = [regex]::Match($t, '(?s)<style>(.*?)</style>')
$css = [regex]::Replace($m.Groups[1].Value, '(?<![\w.])(-?\d*\.?\d+)u(?!\w)', 'calc($1*var(--u))')
$t = $t.Substring(0, $m.Groups[1].Index) + $css + $t.Substring($m.Groups[1].Index + $m.Groups[1].Length)

[IO.File]::WriteAllText("$root\index.html", $t, (New-Object Text.UTF8Encoding($false)))
"index.html: {0:N0} bytes" -f (Get-Item "$root\index.html").Length