[CmdletBinding()]
param([switch]$Apply,[string]$Restore,[string]$ExplorerDir,
 [string]$Skins=(Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Rainmeter\Skins'))
$ErrorActionPreference='Stop'
if($Apply -and $Restore){throw 'Escolha aplicar ou restaurar.'}
$root="$env:LOCALAPPDATA\SilverMist"
$base='HKLM:\SOFTWARE\Windhawk\Engine\Mods'
$mods=Get-Content "$PSScriptRoot\windhawk.json" -Raw -Encoding UTF8|ConvertFrom-Json
$files=[ordered]@{
 'SilverMist.xaml'="$env:APPDATA\FlowLauncher\Themes\SilverMist.xaml"
 'LirioSilver.png'="$root\LirioSilver.png"
}
foreach($d in 'Clock','Music','Icons','DockSilver','yasb'){
 $dest=switch($d){
 'yasb' {"$HOME\.config\yasb"}
 'Clock' {"$Skins\SilverMist\Clock"}
 'Music' {"$Skins\SilverMist\Music"}
 default {"$root\$d"}
 }
 foreach($f in Get-ChildItem "$PSScriptRoot\$d" -File){$files["$d\$($f.Name)"]="$dest\$($f.Name)"}
}
if($ExplorerDir){
 if(!(Test-Path "$ExplorerDir\ExplorerBlurMica.dll")){throw 'Confira a pasta ExplorerBlurMica'}
 $files['config.ini']="$ExplorerDir\config.ini"
}
$changes=@()
if(!$Restore){
 Add-Type -AssemblyName System.Windows.Forms
 $screens=@([Windows.Forms.Screen]::AllScreens)
 $vertical=@($screens|Where-Object {!$_.Primary -and $_.Bounds.Height -gt $_.Bounds.Width})
 foreach($screen in $screens){
  Write-Host "$($screen.DeviceName) principal=$($screen.Primary) $($screen.Bounds)"
 }
 if($screens.Count -gt 1){
  $advanced='HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
  $changes+=@{Key=$advanced;Name='MMTaskbarEnabled';Value=1}
  $changes+=@{Key=$advanced;Name='MMTaskbarMode';Value=0}
  Write-Host 'Barras nativas com todos os aplicativos em todas as telas.'
 }
 if($vertical.Count){
  $files['Portrait\Mist.png']="$root\Portrait\Mist.png"
  $files['Portrait\Time\Time.ini']="$Skins\SilverMist\Portrait\Time\Time.ini"
  foreach($screen in $vertical){
   $b=$screen.Bounds
   $x=$b.X+[int][math]::Round(($b.Width-600)/2)
   $y=$b.Y+[int][math]::Round($b.Height*238/1920)
   Write-Host "$($screen.DeviceName) SilverMist\Portrait\Time X=$x Y=$y"
  }
 }
}
$missing=@()
foreach($mod in $mods.PSObject.Properties){
 $key="$base\$($mod.Name)"
 if(!(Test-Path $key)){$missing+=$mod.Name}
 foreach($prop in $mod.Value.PSObject.Properties){
  $v=$prop.Value
  if($v -is [string]){$v=$v.Replace('{MIST_URI}',([uri]$root).AbsoluteUri).Replace('{HOME}',$HOME).Replace('{ROAMING}',$env:APPDATA)}
  $changes+=@{Key="$key\Settings";Name=$prop.Name;Value=$v}
 }
}
$icons=@{'0'='document';'3'='folder';'4'='folder';'8'='drive';'15'='pc';'17'='pc';'18'='network'}
foreach($n in $icons.Keys){
 $changes+=@{Key='HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Shell Icons';Name=$n;Value="$root\Icons\$($icons[$n]).ico,0"}
}
if(!$Restore){
 Write-Host "$($files.Count) arquivos, $($changes.Count) valores. Mods ausentes: $($missing -join ', ')"
 foreach($p in 'Rainmeter','yasb','Flow.Launcher','windhawk'){Write-Host "$p ativo: $([bool](Get-Process $p -ErrorAction SilentlyContinue))"}
 foreach($f in $files.Keys){if(!(Test-Path -LiteralPath "$PSScriptRoot\$f")){throw $f}}
 if(!$Apply){return}
 if($missing.Count){throw 'Instale os mods no Windhawk primeiro.'}
}
if(!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole('Administrators')){throw 'Use PowerShell x64 elevado na mesma conta.'}
if($Apply){
 $backup="$root\Backups\$([guid]::NewGuid())"
 New-Item -ItemType Directory -Path $backup -Force|Out-Null
 $saved=foreach($f in $files.Keys){
  $to=$files[$f]
  $exists=Test-Path -LiteralPath $to
  if($exists){
   New-Item -ItemType Directory -Path (Split-Path "$backup\$f") -Force|Out-Null
   Copy-Item -LiteralPath $to -Destination "$backup\$f"
  }
  @{File=$f;Path=$to;Exists=$exists}
 }
 foreach($c in $changes){
  $k=Get-Item -LiteralPath $c.Key -ErrorAction SilentlyContinue
  $c.Exists=$k -and ($k.GetValueNames() -contains $c.Name)
  if($c.Exists){$c.Old=$k.GetValue($c.Name,$null,'DoNotExpandEnvironmentNames');$c.Kind=$k.GetValueKind($c.Name).ToString()}
 }
 @{Files=$saved;Changes=$changes}|Export-Clixml "$backup\state.xml" -Depth 6
 Write-Host "Backup: $backup"
}else{
 $backup=(Resolve-Path -LiteralPath $Restore).Path
 if(!$backup.StartsWith("$root\Backups\",[StringComparison]::OrdinalIgnoreCase)){throw 'Backup local invalido'}
 $state=Import-Clixml -LiteralPath "$backup\state.xml"
 $saved=$state.Files
 $changes=$state.Changes
}
foreach($f in $saved){
 if($Apply -or $f.Exists){
  $from=if($Apply){$PSScriptRoot}else{$backup}
  New-Item -ItemType Directory -Path (Split-Path $f.Path) -Force|Out-Null
  Copy-Item -LiteralPath "$from\$($f.File)" -Destination $f.Path -Force
 }elseif(Test-Path -LiteralPath $f.Path -PathType Leaf){Remove-Item -LiteralPath $f.Path}
}
foreach($c in $changes){
 if(!(Test-Path -LiteralPath $c.Key)){New-Item -Path $c.Key -Force|Out-Null}
 $k=Get-Item -LiteralPath $c.Key
 if($Restore -and !$c.Exists){
  if($k.GetValueNames() -contains $c.Name){Remove-ItemProperty -LiteralPath $c.Key -Name $c.Name}
  continue
 }
 $v=$c.Value
 $kind=if($v -is [string]){'String'}else{'DWord'}
 if($Restore){$v=$c.Old;$kind=$c.Kind}
 New-ItemProperty -LiteralPath $c.Key -Name $c.Name -PropertyType $kind -Value $v -Force|Out-Null
}
foreach($m in $mods.PSObject.Properties.Name){
 if(Test-Path "$base\$m"){Set-ItemProperty "$base\$m" SettingsChangeTime ([int][DateTimeOffset]::UtcNow.ToUnixTimeSeconds())}
}
Write-Host 'Conclua a ativacao ou restaure a selecao dos temas conforme README.md.'
