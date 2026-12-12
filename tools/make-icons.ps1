#requires -Version 5.1
<#
    Copyright (C) 2026 DarkT contributors
    SPDX-License-Identifier: GPL-3.0-only

    Generates the DarkT icon set (PNG, transparent background).

    Usage:
        pwsh ./tools/make-icons.ps1

    Output: icons/icon-48.png, icon-96.png, icon-128.png
    No external assets are used, so the result is reproducible and
    covered by the project's GPL-3.0-only license.
#>
[CmdletBinding()]
param(
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\icons'),
    [string]$StarColor = '#ffe066'
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$OutputDirectory = [System.IO.Path]::GetFullPath($OutputDirectory)
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null

function New-RoundedRectanglePath {
    param(
        [float]$X, [float]$Y,
        [float]$Width, [float]$Height,
        [float]$Radius
    )

    $path = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $diameter = $Radius * 2
    $path.AddArc($X, $Y, $diameter, $diameter, 180, 90)
    $path.AddArc($X + $Width - $diameter, $Y, $diameter, $diameter, 270, 90)
    $path.AddArc($X + $Width - $diameter, $Y + $Height - $diameter, $diameter, $diameter, 0, 90)
    $path.AddArc($X, $Y + $Height - $diameter, $diameter, $diameter, 90, 90)
    $path.CloseFigure()
    return $path
}

function New-Color([string]$Hex) {
    return [System.Drawing.ColorTranslator]::FromHtml($Hex)
}

$canvasSize = 512
$canvas = [System.Drawing.Bitmap]::new($canvasSize, $canvasSize, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$graphics = [System.Drawing.Graphics]::FromImage($canvas)

try {
    $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $graphics.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $graphics.Clear([System.Drawing.Color]::Transparent)

    # Rounded app tile
    $tile = New-RoundedRectanglePath -X 16 -Y 16 -Width 480 -Height 480 -Radius 112
    $tileBrush = [System.Drawing.Drawing2D.LinearGradientBrush]::new(
        [System.Drawing.PointF]::new(16, 16),
        [System.Drawing.PointF]::new(496, 496),
        (New-Color '#2a2d33'),
        (New-Color '#16181c')
    )
    $graphics.FillPath($tileBrush, $tile)

    $borderPen = [System.Drawing.Pen]::new((New-Color '#3a3e45'), 6)
    $graphics.DrawPath($borderPen, $tile)

    # Crescent moon built as a true path region, so it has no seam
    $moonOuter = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $moonOuter.AddEllipse(116, 150, 268, 268)
    $moonInner = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $moonInner.AddEllipse(190, 106, 268, 268)

    $moonRegion = [System.Drawing.Region]::new($moonOuter)
    $moonRegion.Exclude($moonInner)

    $moonBrush = [System.Drawing.Drawing2D.LinearGradientBrush]::new(
        [System.Drawing.PointF]::new(116, 150),
        [System.Drawing.PointF]::new(384, 418),
        (New-Color '#93c5fd'),
        (New-Color '#2563eb')
    )
    $graphics.FillRegion($moonBrush, $moonRegion)

    # Two stars in the selected text colour
    $starBrush = [System.Drawing.SolidBrush]::new((New-Color $StarColor))
    $graphics.FillEllipse($starBrush, 366, 120, 36, 36)
    $graphics.FillEllipse($starBrush, 412, 198, 16, 16)

    # Downscale with high-quality interpolation
    foreach ($targetSize in 48, 96, 128) {
        $scaled = [System.Drawing.Bitmap]::new($targetSize, $targetSize, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
        $scaledGraphics = [System.Drawing.Graphics]::FromImage($scaled)
        try {
            $scaledGraphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $scaledGraphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $scaledGraphics.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
            $scaledGraphics.Clear([System.Drawing.Color]::Transparent)
            $scaledGraphics.DrawImage($canvas, 0, 0, $targetSize, $targetSize)

            $file = Join-Path $OutputDirectory ("icon-{0}.png" -f $targetSize)
            $scaled.Save($file, [System.Drawing.Imaging.ImageFormat]::Png)
            Write-Host ("Created {0}" -f $file)
        }
        finally {
            $scaledGraphics.Dispose()
            $scaled.Dispose()
        }
    }
}
finally {
    $graphics.Dispose()
    $canvas.Dispose()
    $tile.Dispose()
    $tileBrush.Dispose()
    $borderPen.Dispose()
    $moonOuter.Dispose()
    $moonInner.Dispose()
    $moonRegion.Dispose()
    $moonBrush.Dispose()
    $starBrush.Dispose()
}
