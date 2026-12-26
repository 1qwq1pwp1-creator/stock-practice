@echo off
set "APP=%~f0"
powershell -NoProfile -STA -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:APP,[Text.Encoding]::UTF8); iex ($s.Substring($s.LastIndexOf('#PS#')+4))"
exit /b
#PS#
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
$Version = '1.4'
# 自動更新網址：填你自己放新版 stock_practice.bat 的 https 直接下載網址，空白代表不檢查
$UpdateUrl = 'https://raw.githubusercontent.com/1qwq1pwp1-creator/stock-practice/main/stock_practice.bat'
try {
  $dir = Split-Path $env:APP
  $ico = Join-Path $dir 'stock_icon.ico'
  if (-not (Test-Path $ico)) { [IO.File]::WriteAllBytes($ico, [Convert]::FromBase64String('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')) }
  $lnk = Join-Path ([Environment]::GetFolderPath('Desktop')) '股票練習.lnk'
  $sc = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
  $sc.TargetPath = $env:APP; $sc.WorkingDirectory = $dir; $sc.IconLocation = $ico; $sc.WindowStyle = 7; $sc.Save()
} catch { }
function Check-Update($manual) {
  try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $wc = New-Object Net.WebClient; $wc.Encoding = [Text.Encoding]::UTF8
    $new = $wc.DownloadString($UpdateUrl).TrimStart([char]0xFEFF) -replace "`r?`n", "`r`n"
    if (-not ($new.StartsWith('@echo off') -and $new -match ('(?m)^#P' + 'S#') -and $new -match "(?m)^\`$Version = '([\d.]+)'")) { throw '下載到的不是正確的程式檔' }
    $v = $Matches[1]
    if ([version]$v -le [version]$Version) {
      if ($manual) { $null = [Windows.Forms.MessageBox]::Show("目前版本 $Version，GitHub 版本 $v，沒有更新的版本。", '檢查更新') }
    } elseif ([Windows.Forms.MessageBox]::Show("有新版本 $v（目前 $Version），要更新嗎？", '更新', 'YesNo') -eq 'Yes') {
      [IO.File]::WriteAllText($env:APP, $new, (New-Object Text.UTF8Encoding($false)))
      Start-Process $env:APP -WindowStyle Minimized
      return $true
    }
  } catch {
    if ($manual) { $null = [Windows.Forms.MessageBox]::Show("檢查失敗：$($_.Exception.Message)", '檢查更新') }
  }
  return $false
}
if (Check-Update $false) { return }
try {
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$SavePath = Join-Path (Split-Path $env:APP) 'stock_save_win.json'
$S = @{ cash = 1000000.0; hold = @{}; log = @() }
if (Test-Path $SavePath) {
  try {
    $j = Get-Content $SavePath -Raw -Encoding UTF8 | ConvertFrom-Json
    $h = @{}
    foreach ($p in $j.hold.PSObject.Properties) { $h[$p.Name] = @{ n = [int]$p.Value.n; cost = [double]$p.Value.cost } }
    $S = @{ cash = [double]$j.cash; hold = $h; log = @($j.log) }
  } catch { Copy-Item $SavePath "$SavePath.bak" -Force }
}
$script:q = $null

function Num($v) { $d = 0.0; if ([double]::TryParse(("$v" -split '_')[0], [ref]$d) -and $d -gt 0) { $d } }
function Get-Quote($code) {
  $req = [Net.WebRequest]::Create("https://mis.twse.com.tw/stock/api/getStockInfo.jsp?json=1&delay=0&ex_ch=tse_$code.tw|otc_$code.tw")
  $req.Timeout = 8000; $req.UserAgent = 'Mozilla/5.0'
  $res = $req.GetResponse()
  try { $data = (New-Object IO.StreamReader($res.GetResponseStream(), [Text.Encoding]::UTF8)).ReadToEnd() | ConvertFrom-Json }
  finally { $res.Close() }
  foreach ($r in $data.msgArray) {
    $price = Num $r.z; $kind = '成交價'
    if (-not $price) { $price = Num $r.b; $kind = '最佳買價' }
    if (-not $price) { $price = Num $r.y; $kind = '昨收' }
    if ($price) {
      $prev = Num $r.y; if (-not $prev) { $prev = $price }
      return @{ code = $code; name = $r.n; price = $price; prev = $prev; kind = $kind; time = "$($r.d) $($r.t)" }
    }
  }
  throw '查不到這個股票代號'
}

$form = New-Object Windows.Forms.Form
$form.Text = '股票模擬練習'; $form.ClientSize = '520,560'; $form.StartPosition = 'CenterScreen'
$form.Font = New-Object Drawing.Font('Microsoft JhengHei UI', 10)
function Add($type, $x, $y, $w, $h, $text) {
  $c = New-Object "Windows.Forms.$type"
  $c.SetBounds($x, $y, $w, $h); $c.Text = $text; $form.Controls.Add($c); $c
}
$null = Add Label 12 15 80 24 '股票代號'; $code = Add TextBox 100 12 120 26 '2330'
$null = Add Label 12 48 80 24 '股數';     $qty  = Add TextBox 100 45 120 26 '1000'
$null = Add Label 12 81 80 24 '買賣理由'; $why  = Add TextBox 100 78 400 26 ''
$info = Add Label 12 115 500 75 '讀取中…'
$info.Font = New-Object Drawing.Font('Microsoft JhengHei UI', 14)
$bq = Add Button 12 195 100 32 '查詢'
$bb = Add Button 122 195 100 32 '模擬買進'
$bs = Add Button 232 195 100 32 '模擬賣出'
$acct = Add Label 12 240 500 24 ''
$holds = Add ListBox 12 268 496 110 ''
$hist = Add ListBox 12 390 496 160 ''
$hist.HorizontalScrollbar = $true

function Show-Account {
  $acct.Text = '現金 {0:N0} 元' -f $S.cash
  $holds.Items.Clear(); $hist.Items.Clear()
  foreach ($c in $S.hold.Keys) {
    $p = $S.hold[$c]; $line = '{0}　{1} 股　均價 {2:N2}' -f $c, $p.n, ($p.cost / $p.n)
    if ($script:q -and $script:q.code -eq $c) { $line += '　帳面損益 {0:N0}' -f ($script:q.price * $p.n - $p.cost) }
    $null = $holds.Items.Add($line)
  }
  foreach ($l in $S.log) { $null = $hist.Items.Add($l) }
}
function Update-Quote {
  try {
    $script:q = Get-Quote $code.Text.Trim()
    $d = $script:q.price - $script:q.prev
    $info.ForeColor = if ($d -gt 0) { 'Firebrick' } elseif ($d -lt 0) { 'SeaGreen' } else { 'Black' }
    $info.Text = "{0} {1}　{2:N2}　{3:+0.00;-0.00;0.00}`n{4}　{5}" -f $script:q.code, $script:q.name, $script:q.price, $d, $script:q.kind, $script:q.time
  } catch {
    $script:q = $null; $info.ForeColor = 'Black'; $info.Text = "抓不到行情：$($_.Exception.Message)"
  }
  Show-Account
}
function Say($m) { $null = [Windows.Forms.MessageBox]::Show($m, '提示') }
function Trade($buy) {
  $q = $script:q; $n = 0
  if (-not $q -or $q.code -ne $code.Text.Trim()) { return Say '請先按「查詢」取得行情' }
  if (-not [int]::TryParse($qty.Text, [ref]$n) -or $n -le 0) { return Say '股數要是大於 0 的整數' }
  $amt = $q.price * $n
  $fee = [math]::Max(20, [math]::Floor($amt * 0.001425))
  $p = $S.hold[$q.code]; if (-not $p) { $p = @{ n = 0; cost = 0.0 } }
  $note = ''
  if ($buy) {
    if ($amt + $fee -gt $S.cash) { return Say '現金不夠' }
    $S.cash -= $amt + $fee; $p.n += $n; $p.cost += $amt + $fee; $act = '買'
  } else {
    if ($n -gt $p.n) { return Say '持股不夠' }
    $get = $amt - $fee - [math]::Floor($amt * 0.003); $part = $p.cost * $n / $p.n
    $S.cash += $get; $p.n -= $n; $p.cost -= $part; $act = '賣'
    $note = ' 損益 {0:N0}' -f ($get - $part)
  }
  if ($p.n -gt 0) { $S.hold[$q.code] = $p } else { $S.hold.Remove($q.code) }
  $S.log = @("$($q.time) $act $($q.code) $n 股 @$($q.price)$note｜$($why.Text)") + $S.log
  $why.Text = ''
  $S | ConvertTo-Json -Depth 5 | Set-Content "$SavePath.tmp" -Encoding UTF8
  Move-Item "$SavePath.tmp" $SavePath -Force
  Show-Account
}
$bq.Add_Click({ Update-Quote })
$bb.Add_Click({ Trade $true })
$bs.Add_Click({ Trade $false })
$Lessons = @(
 @{ t='1. 股票是什麼'; u='https://www.youtube.com/watch?v=wC_UNbvLDxY'; b=@'
公司把所有權切成很多小份，一份就是一股。買了股票，你就是公司的小股東。
台股 1 張 = 1,000 股，錢不多可以買不到 1 張的「零股」。
賺錢方式有兩種：股價上漲後賣掉（價差），或公司分配股利。
股價也會下跌，本金可能虧損。
'@ },
 @{ t='2. 看懂股價畫面'; u='https://www.youtube.com/watch?v=QgfgCtbx4p4'; b=@'
台股紅色代表漲，綠色代表跌。
例：2,120　+55，表示現在 2,120 元，比前一個交易日收盤多 55 元。
所以昨收是 2,120 - 55 = 2,065 元。
1 股 2,120 元，買 1 張要約 212 萬元；買 10 股約 2 萬 1 千元。
成交量：有多少股票換手。大盤：整個市場的漲跌指標。
'@ },
 @{ t='3. 看懂 K 線'; u=''; b=@'
一根 K 線記錄一段時間的四個價格：開盤、最高、最低、收盤。
中間的粗柱是「實體」，上下的細線是「影線」。
紅 K：收盤比開盤高。綠（黑）K：收盤比開盤低。
上影線頂端是最高價，下影線底端是最低價。
注意：紅 K 是和開盤比，不一定代表比昨天漲。K 線不能保證預測未來。
'@ },
 @{ t='4. 怎麼買賣和費用'; u='https://www.youtube.com/watch?v=-ueAaGPSVzw'; b=@'
先到券商開證券戶和交割銀行戶。一般盤中交易時間是 9:00 到 13:30。
成交後第二個營業日扣款（T+2），錢不夠會違約交割。
手續費上限 0.1425%，買賣都收；賣出股票另收 0.3% 證交稅。
'@ },
 @{ t='5. 新手先記住'; u=''; b=@'
只用短期用不到的閒錢，不要借錢買。
不要把錢全部押在一檔。
買之前先寫下理由，以及什麼情況要賣。
別人報的明牌要自己查證，保證獲利的通常是詐騙。
先用這個程式模擬練習。
'@ }
)
function Show-Lessons {
  $w = New-Object Windows.Forms.Form
  $w.Text = '新手教學'; $w.ClientSize = '660,420'; $w.StartPosition = 'CenterParent'; $w.Font = $form.Font
  $list = New-Object Windows.Forms.ListBox; $list.SetBounds(10, 10, 180, 400)
  $text = New-Object Windows.Forms.TextBox; $text.SetBounds(200, 10, 450, 355)
  $text.Multiline = $true; $text.ReadOnly = $true; $text.ScrollBars = 'Vertical'
  $text.Font = New-Object Drawing.Font('Microsoft JhengHei UI', 12)
  $video = New-Object Windows.Forms.Button; $video.SetBounds(200, 375, 160, 35); $video.Text = '看這課的影片'
  foreach ($l in $Lessons) { $null = $list.Items.Add($l.t) }
  $list.Add_SelectedIndexChanged({
    $l = $Lessons[$list.SelectedIndex]
    $text.Text = $l.b -replace "`r?`n", "`r`n"
    $video.Enabled = [bool]$l.u
  })
  $video.Add_Click({ Start-Process $Lessons[$list.SelectedIndex].u })
  $w.Controls.AddRange(@($list, $text, $video))
  $list.SelectedIndex = 0
  $null = $w.ShowDialog($form)
}
$bl = Add Button 342 195 110 32 '新手教學'
$bl.Add_Click({ Show-Lessons })
$form.ClientSize = '520,600'
$form.Text = "股票模擬練習 $Version"
$ver = Add Label 270 567 120 24 "版本 $Version"
$ver.TextAlign = 'MiddleRight'
$bu = Add Button 398 563 110 30 '檢查更新'
$bu.Add_Click({ if (Check-Update $true) { $form.Close() } })
$timer = New-Object Windows.Forms.Timer
$timer.Interval = 15000; $timer.Add_Tick({ Update-Quote })
$form.Add_Shown({ Update-Quote; $timer.Start() })
$null = $form.ShowDialog()
} catch {
  $null = [Windows.Forms.MessageBox]::Show("程式發生錯誤：$($_.Exception.Message)", '股票模擬練習')
}
