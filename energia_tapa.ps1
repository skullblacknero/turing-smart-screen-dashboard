param([ValidateSet('Activar','Restaurar','Estado')][string]$Modo = 'Estado')
# Modo tapa cerrada: la laptop sigue encendida al cerrar la tapa.
# Guarda los valores originales en %APPDATA%\PSP_Turing_Energia\backup.json para poder revertir.
$ErrorActionPreference = 'Continue'
$dir = Join-Path $env:APPDATA 'PSP_Turing_Energia'
$backup = Join-Path $dir 'backup.json'
$ajustes = @(
  @{ Nombre = 'Accion al cerrar la tapa'; Sub = '4f971e89-eebd-4455-a8de-9e59040e7347'; Set = '5ca83367-6e45-459f-a27b-476b1d01c936'; Nuevo = 0 },
  @{ Nombre = 'Suspender por inactividad'; Sub = '238c9fa8-0aad-41ed-83f4-97be242c8f20'; Set = '29f6c1db-86da-48c5-9fdb-f2b67b1f44da'; Nuevo = 0 },
  @{ Nombre = 'Hibernar por inactividad'; Sub = '238c9fa8-0aad-41ed-83f4-97be242c8f20'; Set = '9d7815a6-7ee4-497e-8888-515a05f02364'; Nuevo = 0 },
  @{ Nombre = 'Suspension selectiva USB'; Sub = '2a737441-1930-4402-8d77-b2bebba308a3'; Set = '48e6b7a6-50f5-4782-a5d4-53bb8f07e226'; Nuevo = 0 }
)
function Leer($sub, $set) {
  $out = (& powercfg /query SCHEME_CURRENT $sub $set 2>$null) -join "`n"
  $m = [regex]::Matches($out, '0x[0-9a-fA-F]{8}')
  if ($m.Count -lt 2) { return $null }
  return @{ AC = [int64][Convert]::ToUInt32($m[$m.Count-2].Value.Substring(2),16); DC = [int64][Convert]::ToUInt32($m[$m.Count-1].Value.Substring(2),16) }
}
function Fijar($sub, $set, $ac, $dc) {
  & powercfg /setacvalueindex SCHEME_CURRENT $sub $set $ac 2>$null | Out-Null
  $ok1 = ($LASTEXITCODE -eq 0)
  & powercfg /setdcvalueindex SCHEME_CURRENT $sub $set $dc 2>$null | Out-Null
  return ($ok1 -and ($LASTEXITCODE -eq 0))
}
function Actualizar-IndicadorTapa([bool]$Activado) {
  $panel = Join-Path $env:LOCALAPPDATA 'PSP Turing Panel'
  $settingsPath = Join-Path $panel 'settings.json'
  New-Item -ItemType Directory -Force -Path $panel | Out-Null
  $data = $null
  if (Test-Path -LiteralPath $settingsPath) { try { $data = Get-Content -LiteralPath $settingsPath -Raw | ConvertFrom-Json } catch { $data = $null } }
  if ($null -eq $data) { $data = [pscustomobject]@{} }
  $data | Add-Member -MemberType NoteProperty -Name 'lid_mode' -Value $Activado -Force
  $data | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $settingsPath -Encoding UTF8
}
if ($Modo -eq 'Estado') {
  $v = Leer $ajustes[0].Sub $ajustes[0].Set
  if ($v) { Write-Host ("Al cerrar la tapa (CA / bateria): {0} / {1}" -f $v.AC, $v.DC) } else { Write-Host 'No se pudo leer el ajuste de la tapa.' }
  return
}
if ($Modo -eq 'Activar') {
  if (-not (Test-Path -LiteralPath $backup)) {
    $guardar = @{}
    foreach ($a in $ajustes) { $guardar[$a.Set] = Leer $a.Sub $a.Set }
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $guardar | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $backup -Encoding UTF8
  }
  $fallos = 0
  foreach ($a in $ajustes) {
    if (Fijar $a.Sub $a.Set $a.Nuevo $a.Nuevo) { Write-Host ("OK: {0}" -f $a.Nombre) } else { $fallos++ }
  }
  & powercfg /setactive SCHEME_CURRENT | Out-Null
  if ($fallos -gt 0) { Write-Host 'No se pudieron aplicar todos los ajustes. Ejecuta como administrador.'; exit 1 }
  Actualizar-IndicadorTapa $true
  Write-Host 'Modo tapa cerrada activado. Mantener ventilacion y alimentacion.'
  return
}
if ($Modo -eq 'Restaurar') {
  if (-not (Test-Path -LiteralPath $backup)) { Write-Host 'No hay ajustes que restaurar.'; return }
  $b = Get-Content -LiteralPath $backup -Raw | ConvertFrom-Json
  $fallos = 0
  foreach ($a in $ajustes) {
    $prop = $b.PSObject.Properties[$a.Set]
    if ($prop -and $prop.Value) {
      if (-not (Fijar $a.Sub $a.Set $prop.Value.AC $prop.Value.DC)) { $fallos++ }
    }
  }
  & powercfg /setactive SCHEME_CURRENT | Out-Null
  if ($fallos -gt 0) { Write-Host 'No se pudo restaurar todo. Conserva la copia de seguridad.'; exit 1 }
  Remove-Item -LiteralPath $backup -Force -ErrorAction SilentlyContinue
  Actualizar-IndicadorTapa $false
  Write-Host 'Ajustes originales restaurados.'
  exit 0
}
