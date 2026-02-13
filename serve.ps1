param(
  [int]$Port = 8000,
  [string]$Root = (Get-Location).Path
)

$prefix = "http://localhost:$Port/"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($prefix)
try {
  $listener.Start()
} catch {
  Write-Error "Failed to start HttpListener. Try running PowerShell as Administrator or choose a different port."
  exit 1
}
Write-Output "Serving $Root at http://localhost:$Port/"

while ($listener.IsListening) {
  $context = $listener.GetContext()
  try {
    $req = $context.Request
    $res = $context.Response
    $urlPath = [System.Uri]::UnescapeDataString($req.Url.AbsolutePath.TrimStart('/'))
    if ([string]::IsNullOrEmpty($urlPath)) { $urlPath = 'index.html' }
    $filePath = Join-Path $Root $urlPath
    if (-not (Test-Path $filePath)) {
      $res.StatusCode = 404
      $res.ContentType = 'text/plain'
      $bytes = [System.Text.Encoding]::UTF8.GetBytes('404 Not Found')
      $res.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
      $content = [System.IO.File]::ReadAllBytes($filePath)
      $res.ContentType = Switch -Regex ($filePath) {
        '\.html$' { 'text/html' }
        '\.css$'  { 'text/css' }
        '\.js$'   { 'application/javascript' }
        '\.png$'  { 'image/png' }
        '\.jpg$'  { 'image/jpeg' }
        '\.gif$'  { 'image/gif' }
        default   { 'application/octet-stream' }
      }
      $res.ContentLength64 = $content.Length
      $res.OutputStream.Write($content,0,$content.Length)
    }
    $res.OutputStream.Close()
  } catch {
    Write-Error $_
  }
}
