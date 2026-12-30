Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies @([System.Drawing.Graphics].Assembly.Location, [System.Drawing.PointF].Assembly.Location) -TypeDefinition 'using System.Drawing; public static class TileText { public static void Draw(Graphics g,string text,Font font,Brush brush,float x,float y) { g.DrawString(text,font,brush,x,y); } }'
$root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$out = $PSScriptRoot
function Get-Image($relative) { [System.Drawing.Image]::FromFile((Join-Path $root $relative)) }
function Draw-Cover($g, $img, $x, $y, $w, $h, $focusX = 0.5, $focusY = 0.5) {
    $scale = [Math]::Max($w / $img.Width, $h / $img.Height)
    $sw = $w / $scale; $sh = $h / $scale
    $sx = [Math]::Max(0, [Math]::Min($img.Width - $sw, $focusX * $img.Width - $sw / 2))
    $sy = [Math]::Max(0, [Math]::Min($img.Height - $sh, $focusY * $img.Height - $sh / 2))
    $g.DrawImage($img, [System.Drawing.Rectangle]::new($x,$y,$w,$h), [System.Drawing.Rectangle]::new([int][Math]::Round($sx),[int][Math]::Round($sy),[int][Math]::Round($sw),[int][Math]::Round($sh)), [System.Drawing.GraphicsUnit]::Pixel)
}
function Draw-Text($g, $text, $font, $brush, $x, $y) {
    [TileText]::Draw($g, $text, $font, $brush, [single]$x, [single]$y)
}
function Export-Tile($file, $source, $title, $tag, $focusX = 0.5, $focusY = 0.5) {
    $img = Get-Image $source
    $bmp = [System.Drawing.Bitmap]::new(1920,1080)
    $g = [System.Drawing.Graphics]::FromImage($bmp); $g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'
    Draw-Cover $g $img 0 0 1920 1080 $focusX $focusY
    $shade = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(180,12,28,49)); $g.FillRectangle($shade,0,838,1920,242)
    $yellow = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(255,255,204,62)); $white = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::White)
    $titleFont = [System.Drawing.Font]::new('Arial',88,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
    $tagFont = [System.Drawing.Font]::new('Arial',34,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
    Draw-Text $g $title $titleFont $white 82 858
    Draw-Text $g $tag $tagFont $yellow 88 985
    $g.FillRectangle($yellow,82,958,94,8)
    $bmp.Save((Join-Path $out $file),[System.Drawing.Imaging.ImageFormat]::Png)
    $titleFont.Dispose(); $tagFont.Dispose(); $white.Dispose(); $yellow.Dispose(); $shade.Dispose(); $g.Dispose(); $bmp.Dispose(); $img.Dispose()
}
Export-Tile 'thumb-safe.png' 'reviews/v0.4/screenshots/ben-02-safe.jpg' 'SAFE CRASH' 'BUILD IT. CAN YOU SURVIVE IT?' 0.51 0.54
Export-Tile 'thumb-anvil.png' 'reviews/v0.4/screenshots/ben-anvil4.jpg' 'ANVIL DROP' 'ONE DROP FOR EVERY TOWER' 0.51 0.54
Export-Tile 'thumb-bowling-ball.png' 'reviews/v0.4/screenshots/ben-ball4.jpg' 'BOWLING BALL' 'STACK SMART. TAKE THE HIT.' 0.49 0.52
Export-Tile 'thumb-arena.png' 'reviews/v0.4/screenshots/ben-arena4.jpg' 'BUILD YOUR TOWER' 'THEN WATCH THE ARENA BREAK' 0.5 0.54
$iconSource = Get-Image 'reviews/v0.4/screenshots/ben-02-safe.jpg'
$icon = [System.Drawing.Bitmap]::new(512,512); $g = [System.Drawing.Graphics]::FromImage($icon); $g.SmoothingMode='AntiAlias'; $g.InterpolationMode='HighQualityBicubic'
Draw-Cover $g $iconSource 0 0 512 512 0.5 0.48
$shade = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(175,9,25,46)); $g.FillRectangle($shade,0,337,512,175)
$yellow = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(255,255,205,62)); $white = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::White)
$f1 = [System.Drawing.Font]::new('Arial',45,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel); $f2 = [System.Drawing.Font]::new('Arial',60,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
Draw-Text $g 'DROP' $f1 $yellow 24 348; Draw-Text $g 'ANYTHING!' $f2 $white 20 393
$g.FillRectangle($yellow,24,461,112,7)
$icon.Save((Join-Path $out 'icon.png'),[System.Drawing.Imaging.ImageFormat]::Png)
foreach($x in @($iconSource,$icon,$g,$shade,$yellow,$white,$f1,$f2)){ $x.Dispose() }






