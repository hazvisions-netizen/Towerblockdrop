# Builds 06_CTR_ContactSheet.png from the five finals. Usage: contact_sheet.ps1 <folder with 01..05 PNGs>
param([string]$Dir)
Add-Type -AssemblyName System.Drawing
$Dir = (Resolve-Path $Dir).Path
$n = '01_Icon','02_Thumbnail_Destruction','03_Thumbnail_Competition','04_Thumbnail_Sofa','05_Thumbnail_LastFloor'
$im = $n | ForEach-Object { [Drawing.Image]::FromFile("$Dir\$_.png") }
$W = 3960; $H = 3420
$b = New-Object Drawing.Bitmap $W, $H; $g = [Drawing.Graphics]::FromImage($b)
$g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'; $g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'
$g.Clear([Drawing.Color]::FromArgb(244, 245, 247))
$ink = [Drawing.Brushes]::Black; $wht = [Drawing.Brushes]::White
$f = New-Object Drawing.Font 'Segoe UI', 30, ([Drawing.FontStyle]::Bold), 'Pixel'; $s = New-Object Drawing.Font 'Segoe UI', 24, ([Drawing.FontStyle]::Regular), 'Pixel'
function Put($i, $x, $y, $w, $h) { $g.DrawImage($im[$i], [Drawing.Rectangle]::new($x, $y, $w, $h)) }
# full size, 1:1
$pos = @(@(40, 60), @(2000, 60), @(40, 1210), @(2000, 1210))
for ($i = 1; $i -le 4; $i++) { $p = $pos[$i - 1]; $g.DrawString($n[$i] + '  1920 x 1080', $f, $ink, $p[0], ($p[1] - 45)); Put $i $p[0] $p[1] 1920 1080 }
$y = 2380
$g.DrawString('01_Icon  512 x 512', $f, $ink, 40, ($y - 50)); Put 0 40 $y 512 512
$g.DrawString('128', $s, $ink, 600, ($y - 40)); Put 0 600 $y 128 128
$g.DrawString('64', $s, $ink, 760, ($y - 40)); Put 0 760 $y 64 64
$g.DrawString('Thumbnails at 160 x 90', $s, $ink, 600, ($y + 170))
for ($i = 1; $i -le 4; $i++) { Put $i (600 + (($i - 1) % 2) * 180) ($y + 215 + [math]::Floor(($i - 1) / 2) * 110) 160 90 }
# dark discovery feed
$g.FillRectangle((New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(18, 18, 21))), 1040, ($y - 60), 2880, 1060)
$g.DrawString('Dark discovery feed: 640, 160 x 90 and icon tiles', $f, $wht, 1080, ($y - 35))
for ($i = 1; $i -le 4; $i++) { Put $i (1080 + ($i - 1) * 700) ($y + 40) 640 360; Put $i (1080 + ($i - 1) * 180) ($y + 460) 160 90 }
Put 0 1840 ($y + 440) 128 128; Put 0 2000 ($y + 440) 64 64
# greyscale value check
$g.DrawString('Value check (greyscale)', $s, $wht, 1080, ($y + 620))
$m = New-Object Drawing.Imaging.ColorMatrix; $c = .2126, .7152, .0722
for ($r = 0; $r -lt 3; $r++) { for ($k = 0; $k -lt 3; $k++) { $m.Item($r, $k) = $c[$r] } }
$a = New-Object Drawing.Imaging.ImageAttributes; $a.SetColorMatrix($m)
for ($i = 1; $i -le 4; $i++) { $g.DrawImage($im[$i], [Drawing.Rectangle]::new(1080 + ($i - 1) * 500, $y + 670, 460, 259), 0, 0, 1920, 1080, 'Pixel', $a) }
$g.DrawImage($im[0], [Drawing.Rectangle]::new(3080, $y + 670, 259, 259), 0, 0, 512, 512, 'Pixel', $a)
$g.Dispose(); $im | ForEach-Object { $_.Dispose() }
$b.Save("$Dir\06_CTR_ContactSheet.png");
$v = New-Object Drawing.Bitmap $b, 1980, 1710; $v.Save("$Dir\..\drafts\sheet_view.png")
$z = $b.Clone([Drawing.Rectangle]::new(580, 2320, 1500, 700), $b.PixelFormat); $z.Save("$Dir\..\drafts\sheet_small.png")
$b.Dispose(); $v.Dispose(); $z.Dispose()
