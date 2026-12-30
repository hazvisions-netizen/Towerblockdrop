# Renders finals, saves the .blend files, copies named deliverables and builds the contact sheet.
param([string[]]$Scenes = @('icon', 't1', 't2', 't3', 't4'), [string]$Blender = 'C:\Program Files\Blender Foundation\Blender 5.3\blender.exe')
$src = $PSScriptRoot; $root = Split-Path $src; $r = "$root\render"; $f = "$root\final"
New-Item -ItemType Directory -Force $f, "$root\drafts" | Out-Null
& $Blender -b --factory-startup --python "$src\scenes.py" -- $r final @Scenes | Select-String 'DONE|Error|error|Traceback|File "' | ForEach-Object { $_.Line }
$map = @{ icon = '01_Icon'; t1 = '02_Thumbnail_Destruction'; t2 = '03_Thumbnail_Competition'; t3 = '04_Thumbnail_Sofa'; t4 = '05_Thumbnail_LastFloor' }
foreach ($k in $Scenes) { Copy-Item "$r\${k}_graded.png" "$f\$($map[$k]).png" -Force; Copy-Item "$r\$k.blend" "$src\$($map[$k]).blend" -Force }
& "$src\contact_sheet.ps1" $f
