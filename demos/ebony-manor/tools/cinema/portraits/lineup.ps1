# 从剧情立绘和当前剪辑表排印人物册。Windows PowerShell / PowerShell 7，使用 GDI+。
[CmdletBinding()]
param([ValidateSet('zh','en')][string]$Language='zh')
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$root = (Resolve-Path -LiteralPath "$PSScriptRoot/../../..").Path
$cinema = Join-Path $root 'game/cinema'
$cast = (Get-Content -LiteralPath "$cinema/cut.json" -Raw -Encoding UTF8 | ConvertFrom-Json).cast
$rows = @(
    ,@('merchant','old_lady','butler','detective','pianist','host','writer')
    ,@('hunter','nurse','cook','doctor','maid','gardener')
)
$ids = @($rows[0] + $rows[1])
if ($ids.Count -ne 13 -or (Compare-Object $ids @($cast.PSObject.Properties.Name))) {
    throw '请依据当前剪辑表核对两排角色编号。'
}
$png = Join-Path $root 'dist/preview/portraits.png'
$jpg = Join-Path $root 'docs/images/portraits.jpg'
if ($Language -eq 'en') {
    $png = Join-Path $root 'dist/preview/portraits.en.png'
    $jpg = Join-Path $root 'docs/images/portraits.en.jpg'
    $words = Get-Content -LiteralPath "$root/game/locale/en/common.json" -Raw -Encoding UTF8 | ConvertFrom-Json
    foreach ($id in $ids) {
        $guest = $cast.$id
        foreach ($key in 'name','role') {
            $zh = $guest.$key
            if (!$words.$zh) { throw "缺少英译 $zh" }
            $guest.$key = $words.$zh
        }
    }
}
$objects = [Collections.Generic.List[IDisposable]]::new()
function Keep-Resource($item) {
    $objects.Add($item)
    return $item
}
function Get-Ink([string]$rgb, [int]$alpha=255) {
    [Drawing.Color]::FromArgb($alpha, [Drawing.ColorTranslator]::FromHtml("#$rgb"))
}
function New-Rule([string]$rgb,[int]$alpha,[single]$width) {
    Keep-Resource ([Drawing.Pen]::new((Get-Ink $rgb $alpha),$width))
}
function New-Lettering([string[]]$names,[single]$pixels) {
    foreach ($name in $names) {
        if ($families.ContainsKey($name)) {
            return Keep-Resource ([Drawing.Font]::new($families[$name],$pixels,[Drawing.FontStyle]::Regular,[Drawing.GraphicsUnit]::Pixel))
        }
    }
    throw "找不到可用字体 $names"
}
function Write-Centered([string]$text,$font,$ink,[single]$x,[single]$y,[single]$spacing) {
    $chars = $text.ToCharArray()
    $widths = foreach ($c in $chars) {
        $g.MeasureString([string]$c, $font, 2000, $format).Width
    }
    $start = $x - (($widths | Measure-Object -Sum).Sum + ($chars.Count-1)*$spacing) / 2
    for ($i=0; $i -lt $chars.Count; $i++) {
        $g.DrawString([string]$chars[$i], $font, $ink, [Drawing.PointF]::new($start,$y), $format)
        $start += $widths[$i] + $spacing
    }
}
function Add-Halo([single]$x,[single]$y,[single]$w,[single]$h,[string]$color,[int]$opacity) {
    $path = [Drawing.Drawing2D.GraphicsPath]::new()
    $path.AddEllipse($x-$w/2,$y-$h/2,$w,$h)
    $brush = [Drawing.Drawing2D.PathGradientBrush]::new($path)
    try {
        $brush.CenterColor = Get-Ink $color $opacity
        $brush.SurroundColors = [Drawing.Color[]]@((Get-Ink $color 0))
        $g.FillPath($brush,$path)
    } finally { $brush.Dispose(); $path.Dispose() }
}
function Add-Diamond([single]$x,[single]$y,[single]$size,$ink) {
    $state = $g.Save()
    $g.TranslateTransform($x,$y)
    $g.RotateTransform(45)
    $g.FillRectangle($ink,-$size/2,-$size/2,$size,$size)
    $g.Restore($state)
}
function Add-Crest([single]$x,[single]$y,[single]$scale) {
    $state = $g.Save()
    $g.TranslateTransform($x,$y)
    $g.ScaleTransform($scale,$scale)
    $g.DrawEllipse($fine,-41,-41,82,82)
    $g.DrawEllipse($line,-35,-35,70,70)
    for ($i=0; $i -lt 8; $i++) {
        $g.DrawLine($line,0,-9,0,-30)
        $g.DrawLine($line,-6,-22,0,-16)
        $g.DrawLine($line,6,-22,0,-16)
        Add-Diamond 0 -34 4.6 $gold
        if ($i%2 -eq 0) { Add-Diamond 0 -43 5 $gold }
        $g.RotateTransform(45)
    }
    $g.RotateTransform(45)
    $g.DrawRectangle($line,-6,-6,12,12)
    $g.FillRectangle($gold,-2,-2,4,4)
    $g.Restore($state)
}
function Add-Portrait([string]$id,[single]$cx,[single]$base) {
    $source = "$cinema/portraits/$id.png"
    if ($id -in 'pianist','nurse','gardener' -and (Test-Path -LiteralPath "$cinema/portraits/warm/$id.png")) {
        $source = "$cinema/portraits/warm/$id.png"
    }
    $face = [Drawing.Bitmap]::new($source)
    try {
        if ($face.Width -ne 960 -or $face.Height -ne 1440 -or $face.GetPixel(0,0).A -ne 0) {
            throw "请核对透明立绘 $source"
        }
        if ($cx -gt 1280) { $face.RotateFlip([Drawing.RotateFlipType]::RotateNoneFlipX) }
        $state = $g.Save()
        $g.TranslateTransform($cx,$base)
        Add-Halo 0 -290 472 680 '6288ab' 88
        $g.DrawArc($arch,-149,-468,298,298,180,180)
        foreach ($edge in -149,149) { $g.DrawLine($arch,$edge,-319,$edge,0) }
        $g.DrawImage($face,[Drawing.RectangleF]::new(-153,-459,306,459))
        $g.FillRectangle($fade,-155,-90,310,90)
        $g.DrawLine($fine,-155,0,-9,0)
        $g.DrawLine($fine,9,0,155,0)
        Add-Diamond 0 0 7.5 $gold
        Write-Centered $cast.$id.name $nameFont $ivory 0 44 $nameSpace
        Write-Centered $cast.$id.role $roleFont $gold 0 91 $roleSpace
        $g.Restore($state)
    } finally { $face.Dispose() }
}

try {
    $families = @{}
    foreach ($family in [Drawing.FontFamily]::Families) {
        $families[$family.GetName(1033)] = $family
    }
    $song = @('STZhongsong','SimSun','Microsoft YaHei')
    $roman = @('Baskerville Old Face','Garamond','Georgia','Times New Roman')
    $titleFont = New-Lettering $song 71
    $nameFont = New-Lettering $song 44
    $roleFont = New-Lettering $song 33
    $nameSpace = 7
    $roleSpace = 4
    $leftTitle = '乌木庄园'
    $rightTitle = '雪夜回响'
    $corner = 'EBONY MANOR'
    if ($Language -eq 'en') {
        $titleFont = New-Lettering $roman 68
        $nameFont = New-Lettering $roman 47
        $roleFont = New-Lettering $roman 33
        $nameSpace = 3
        $roleSpace = 2
        $leftTitle = 'EBONY'
        $rightTitle = 'MANOR'
        $corner = 'THE CAST'
    }
    $latin = New-Lettering $roman 27
    $format = Keep-Resource ([Drawing.StringFormat]::GenericTypographic.Clone())
    $format.LineAlignment = 'Center'
    $format.FormatFlags = $format.FormatFlags -bor [Drawing.StringFormatFlags]::MeasureTrailingSpaces
    $ivory = Keep-Resource ([Drawing.SolidBrush]::new((Get-Ink 'f7efdc')))
    $gold = Keep-Resource ([Drawing.SolidBrush]::new((Get-Ink 'e9c787')))
    $line = New-Rule 'e9c787' 232 2.2
    $fine = New-Rule 'daba82' 172 1.5
    $arch = New-Rule 'bfc7ce' 51 1.5
    $fade = Keep-Resource ([Drawing.Drawing2D.LinearGradientBrush]::new(
        [Drawing.Point]::new(0,-91),[Drawing.Point]::new(0,1),(Get-Ink '081523' 0),(Get-Ink '081523' 197)))

    # 两倍画布上绘制细线和字形，最后一次降采样。
    $canvas = Keep-Resource ([Drawing.Bitmap]::new(5120,2880))
    $g = Keep-Resource ([Drawing.Graphics]::FromImage($canvas))
    $g.ScaleTransform(2,2)
    $g.SmoothingMode = 'AntiAlias'
    $g.InterpolationMode = 'HighQualityBicubic'
    $g.TextRenderingHint = 'AntiAliasGridFit'
    $g.Clear((Get-Ink '07141f'))
    Add-Halo 1280 620 3400 2450 '233e57' 174
    Add-Halo 1260 16 2280 620 '32556c' 82
    $rng = [Random]::new(1932)
    $snow = Keep-Resource ([Drawing.SolidBrush]::new([Drawing.Color]::White))
    for ($i=0; $i -lt 1600; $i++) {
        $x=$rng.Next(42,2518)
        $y=$rng.Next(42,1398)
        if ($y -lt 175 -or ($y -gt 618 -and $y -lt 760) -or $y -gt 1245) { continue }
        $r = .55 + 2.9 * [Math]::Pow($rng.NextDouble(),3)
        $snow.Color = Get-Ink 'd3e3f0' ($rng.Next(20,100))
        $g.FillEllipse($snow,[single]$x,[single]$y,[single]$r,[single]$r)
    }
    $g.DrawRectangle($fine,27,27,2506,1386)
    foreach ($x in 0,2560) {
        foreach ($y in 0,1440) {
            $state = $g.Save()
            $g.TranslateTransform($x,$y)
            $g.ScaleTransform((1-$x/1280),(1-$y/720))
            $g.DrawLine($line,36,36,36,112)
            $g.DrawLine($line,36,36,112,36)
            $g.DrawLine($line,27,67,67,27)
            Add-Diamond 36 112 4 $gold
            Add-Diamond 112 36 4 $gold
            $g.Restore($state)
        }
    }
    Write-Centered $corner $latin $gold 303 102 10
    Write-Centered 'ECHOES IN THE SNOW' $latin $gold 2245 102 4
    $g.DrawLine($fine,506,102,800,102)
    $g.DrawLine($fine,1760,102,2020,102)
    Add-Diamond 808 102 6 $gold
    Add-Diamond 1752 102 6 $gold
    Write-Centered $leftTitle $titleFont $ivory 1039 99 18
    Write-Centered $rightTitle $titleFont $ivory 1521 99 18
    Add-Crest 1280 102 1
    for ($row=0; $row -lt 2; $row++) {
        $group = $rows[$row]
        for ($i=0; $i -lt $group.Count; $i++) {
            $x = 1280 + ($i-($group.Count-1)/2)*346
            Add-Portrait $group[$i] $x (635+616*$row)
        }
    }
    foreach ($x in 141,2419) {
        foreach ($shift in -1,1) {
            $g.DrawLine($fine,$x,(1028+$shift*69),$x,(1028+$shift*150))
            Add-Diamond $x (1028+$shift*153) 5 $gold
        }
        Add-Crest $x 1028 .82
    }

    $page = Keep-Resource ([Drawing.Bitmap]::new(2560,1440))
    $out = Keep-Resource ([Drawing.Graphics]::FromImage($page))
    $out.InterpolationMode = 'HighQualityBicubic'
    $out.PixelOffsetMode = 'HighQuality'
    $out.DrawImage($canvas,0,0,2560,1440)
    $jpeg = [Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object MimeType -EQ 'image/jpeg'
    $params = Keep-Resource ([Drawing.Imaging.EncoderParameters]::new(1))
    $params.Param[0] = [Drawing.Imaging.EncoderParameter]::new([Drawing.Imaging.Encoder]::Quality,[long]95)
    foreach ($file in $png,$jpg) { [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($file)) }
    $page.Save($png,[Drawing.Imaging.ImageFormat]::Png)
    $page.Save($jpg,$jpeg,$params)
    Write-Output $png,$jpg
} finally {
    for ($i=$objects.Count-1; $i -ge 0; $i--) { $objects[$i].Dispose() }
}
