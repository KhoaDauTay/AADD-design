# Ve mot anh bang Gemini API. Khoa doc tu bien GEMINI_API_KEY, khong bao gio in ra.
param(
  [Parameter(Mandatory)][string]$PromptFile,
  [Parameter(Mandatory)][string]$Out,
  [string]$Ratio = '1:1',
  [string]$Size = '2K',
  [string]$Refs = '',
  [string]$Model = 'gemini-nano-banana-3',
  [switch]$Transparent
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Url = 'https://generativelanguage.googleapis.com/v1beta/interactions'
function Stop-Draw([string]$m) { [Console]::Error.WriteLine($m); exit 1 }

$key = $env:GEMINI_API_KEY
if (-not $key) { $key = [Environment]::GetEnvironmentVariable('GEMINI_API_KEY', 'User') }
if (-not $key) { Stop-Draw 'CHUA CO KHOA: thieu bien GEMINI_API_KEY. Dung duong dan tay.' }
if (-not (Test-Path -LiteralPath $PromptFile)) { Stop-Draw "KHONG THAY FILE CAU LENH: $PromptFile" }
if (Test-Path -LiteralPath $Out) { Stop-Draw "DA CO FILE, khong ghi de: $Out" }
if ($Out -notmatch '\.png$') { Stop-Draw 'Ten file ra phai la .png' }
$text = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $PromptFile).ProviderPath, [Text.Encoding]::UTF8)

$parts = @(@{ type = 'text'; text = $text })
$list = @($Refs -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
if ($list.Count -gt 14) { Stop-Draw 'Toi da 14 anh mau.' }
foreach ($r in $list) {
  if (-not (Test-Path -LiteralPath $r)) { Stop-Draw "KHONG THAY ANH MAU: $r" }
  switch -Regex ($r) {
    '\.png$' { $mime = 'image/png'; break }
    '\.jpe?g$' { $mime = 'image/jpeg'; break }
    '\.webp$' { $mime = 'image/webp'; break }
    default { Stop-Draw "Anh mau phai la png, jpg, webp: $r" }
  }
  $parts += @{ type = 'image'; mime_type = $mime; data = [Convert]::ToBase64String([IO.File]::ReadAllBytes((Resolve-Path -LiteralPath $r).ProviderPath)) }
}
$format = @{ type = 'image'; mime_type = 'image/png'; aspect_ratio = $Ratio; image_size = $Size }
if ($Transparent) { $format.background = 'transparent' }
$body = @{ model = $Model; input = $parts; response_format = $format } | ConvertTo-Json -Depth 8 -Compress
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
try {
  $res = Invoke-RestMethod -Method Post -Uri $Url -TimeoutSec 300 -ContentType 'application/json; charset=utf-8' `
    -Headers @{ 'x-goog-api-key' = $key; 'Api-Revision' = '2026-05-20' } -Body ([Text.Encoding]::UTF8.GetBytes($body))
} catch {
  $d = if ($_.ErrorDetails) { $_.ErrorDetails.Message } else { $_.Exception.Message }
  Stop-Draw ('GEMINI BAO LOI: ' + "$d".Replace($key, '[khoa]'))
}
$img = @($res.steps | Where-Object { $_.type -eq 'model_output' } | ForEach-Object { $_.content } | Where-Object { $_.type -eq 'image' -and $_.data })
if (-not $img.Count) {
  $say = @($res.steps | ForEach-Object { $_.content } | Where-Object { $_.type -eq 'text' } | ForEach-Object { $_.text }) -join ' '
  Stop-Draw "KHONG CO ANH TRONG CAU TRA LOI. $say"
}
$full = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Out)
[void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($full))
[IO.File]::WriteAllBytes($full, [Convert]::FromBase64String($img[-1].data))
Add-Type -AssemblyName System.Drawing
$i = [Drawing.Image]::FromFile($full); $w = $i.Width; $h = $i.Height; $i.Dispose()
"OK $Out ${w}x${h} px, model $Model"
