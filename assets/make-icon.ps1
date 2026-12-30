# Draw the Browso B-and-play mark and write the app, notification, and README icons.
if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
    throw 'Icon generation requires Windows GDI+; run this script on Windows.'
}
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$dir = $PSScriptRoot

function C($hex) {
    [Drawing.Color]::FromArgb(
        [Convert]::ToInt32($hex.Substring(0, 2), 16),
        [Convert]::ToInt32($hex.Substring(2, 2), 16),
        [Convert]::ToInt32($hex.Substring(4, 2), 16)
    )
}

function Rounded($x, $y, $w, $h, $r) {
    $p = New-Object Drawing.Drawing2D.GraphicsPath
    $d = 2 * $r
    $p.AddArc($x, $y, $d, $d, 180, 90)
    $p.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
    $p.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
    $p.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
    $p.CloseFigure()
    $p
}

function Bowl($top, $bottom, $endX) {
    $p = New-Object Drawing.Drawing2D.GraphicsPath
    $p.StartFigure()
    $p.AddLine(390, $top, 468, $top)
    $p.AddBezier(468, $top, $endX - 18, $top, $endX, $bottom, 468, $bottom)
    $p.AddLine(468, $bottom, 390, $bottom)
    $p.CloseFigure()
    $p
}

function Mark {
    $p = New-Object Drawing.Drawing2D.GraphicsPath
    $p.StartFigure()
    $p.AddLine(270, 800, 270, 220)
    $p.AddLine(270, 220, 500, 220)
    $p.AddBezier(500, 220, 680, 210, 740, 420, 590, 500)
    $p.AddBezier(590, 500, 790, 525, 770, 800, 500, 800)
    $p.AddLine(500, 800, 270, 800)
    $p.CloseFigure()
    $p
}

function Icon($size) {
    $n = 1024
    $bitmap = [Drawing.Bitmap]::new($n, $n, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [Drawing.Graphics]::FromImage($bitmap)
    $g.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.PixelOffsetMode = [Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.Clear([Drawing.Color]::Transparent)

    $background = C '142b49'
    $backgroundBrush = [Drawing.SolidBrush]::new($background)
    $whiteBrush = [Drawing.SolidBrush]::new((C 'f7f9ff'))
    $playBrush = [Drawing.SolidBrush]::new((C 'ff9b45'))
    $g.FillPath($backgroundBrush, (Rounded 36 36 952 952 210))
    $g.FillPath($whiteBrush, (Mark))
    $g.FillPath($backgroundBrush, (Bowl 315 453 565))
    $g.FillPath($backgroundBrush, (Bowl 552 690 605))
    $play = [Drawing.PointF[]]@(
        [Drawing.PointF]::new(430, 588),
        [Drawing.PointF]::new(430, 654),
        [Drawing.PointF]::new(492, 621)
    )
    $g.FillPolygon($playBrush, $play)
    $backgroundBrush.Dispose()
    $whiteBrush.Dispose()
    $playBrush.Dispose()
    $g.Dispose()

    $current = $bitmap
    while ($current.Width -gt $size) {
        $nextSize = [Math]::Max($size, [int]($current.Width / 2))
        $next = [Drawing.Bitmap]::new($nextSize, $nextSize, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
        $resample = [Drawing.Graphics]::FromImage($next)
        $resample.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $resample.PixelOffsetMode = [Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $resample.CompositingMode = [Drawing.Drawing2D.CompositingMode]::SourceCopy
        $resample.DrawImage($current, (New-Object Drawing.Rectangle 0, 0, $nextSize, $nextSize))
        $resample.Dispose()
        $current.Dispose()
        $current = $next
    }
    $current
}

$main = Icon 512
$main.Save("$dir\icon.png", [Drawing.Imaging.ImageFormat]::Png)
$main.Save("$dir\logo.png", [Drawing.Imaging.ImageFormat]::Png)
$main.Save("$dir\..\images\icon.png", [Drawing.Imaging.ImageFormat]::Png)
$main.Dispose()

$sizes = 16, 20, 24, 32, 40, 48, 64, 128, 256
$png = foreach ($s in $sizes) {
    $ms = New-Object IO.MemoryStream
    $image = Icon $s
    $image.Save($ms, [Drawing.Imaging.ImageFormat]::Png)
    $image.Dispose()
    , $ms.ToArray()
    $ms.Dispose()
}

$out = New-Object IO.MemoryStream
$writer = New-Object IO.BinaryWriter $out
$writer.Write([uint16]0)
$writer.Write([uint16]1)
$writer.Write([uint16]$sizes.Count)
$offset = 6 + 16 * $sizes.Count
for ($i = 0; $i -lt $sizes.Count; $i++) {
    $dimension = [byte]($sizes[$i] % 256)
    $writer.Write($dimension)
    $writer.Write($dimension)
    $writer.Write([uint16]0)
    $writer.Write([uint16]1)
    $writer.Write([uint16]32)
    $writer.Write([uint32]$png[$i].Length)
    $writer.Write([uint32]$offset)
    $offset += $png[$i].Length
}
$png | ForEach-Object { $writer.Write([byte[]]$_) }
[IO.File]::WriteAllBytes("$dir\madify.ico", $out.ToArray())
[IO.File]::WriteAllBytes("$dir\..\images\madify.ico", $out.ToArray())
$writer.Dispose()
$out.Dispose()
