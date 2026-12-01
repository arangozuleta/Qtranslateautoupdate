# ============================================================================
#  Asistente Grafico de Instalacion y Parche QTranslate - Nexomedia
# ============================================================================
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$ErrorActionPreference = 'Stop'
$ScriptDir = $PSScriptRoot
if (-not $ScriptDir) { $ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition }

# --- Paleta de colores corporativa Nexomedia ---
$ColorHeaderBg   = [System.Drawing.Color]::FromArgb(255, 255, 255)
$ColorBodyBg     = [System.Drawing.Color]::FromArgb(244, 246, 249)
$ColorConsoleBg  = [System.Drawing.Color]::FromArgb(24, 26, 31)
$ColorAccentRed  = [System.Drawing.Color]::FromArgb(227, 30, 36)
$ColorAccentDark = [System.Drawing.Color]::FromArgb(45, 49, 57)
$ColorBtnBlue    = [System.Drawing.Color]::FromArgb(25, 118, 210)
$ColorTextDark   = [System.Drawing.Color]::FromArgb(33, 37, 41)
$ColorTextMuted  = [System.Drawing.Color]::FromArgb(108, 117, 125)
$ColorBorder     = [System.Drawing.Color]::FromArgb(222, 226, 230)

# --- Crear Formulario Principal ---
$form = New-Object System.Windows.Forms.Form
$form.Text = "Asistente QTranslate - Nexomedia Asistencia Informatica"
$form.Size = New-Object System.Drawing.Size(650, 500)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedSingle"
$form.MaximizeBox = $false
$form.BackColor = $ColorBodyBg
$form.Font = New-Object System.Drawing.Font("Segoe UI", 9.5)

# --- Cabecera Blanca con Logotipo ---
$headerPanel = New-Object System.Windows.Forms.Panel
$headerPanel.Location = New-Object System.Drawing.Point(0, 0)
$headerPanel.Size = New-Object System.Drawing.Size(650, 88)
$headerPanel.BackColor = $ColorHeaderBg
$form.Controls.Add($headerPanel)

$headerLine = New-Object System.Windows.Forms.Panel
$headerLine.Location = New-Object System.Drawing.Point(0, 86)
$headerLine.Size = New-Object System.Drawing.Size(650, 2)
$headerLine.BackColor = $ColorAccentRed
$headerPanel.Controls.Add($headerLine)

$logoBox = New-Object System.Windows.Forms.PictureBox
$logoBox.Location = New-Object System.Drawing.Point(20, 12)
$logoBox.Size = New-Object System.Drawing.Size(195, 62)
$logoBox.SizeMode = "Zoom"
$logoPath = Join-Path $ScriptDir "logo.png"
if (Test-Path $logoPath) {
    $logoBox.Image = [System.Drawing.Image]::FromFile($logoPath)
}
$headerPanel.Controls.Add($logoBox)

$lblTitle = New-Object System.Windows.Forms.Label
$lblTitle.Text = "Instalador y Parche de QTranslate"
$lblTitle.Font = New-Object System.Drawing.Font("Segoe UI", 13, [System.Drawing.FontStyle]::Bold)
$lblTitle.ForeColor = $ColorTextDark
$lblTitle.Location = New-Object System.Drawing.Point(230, 18)
$lblTitle.Size = New-Object System.Drawing.Size(390, 26)
$lblTitle.TextAlign = "MiddleRight"
$headerPanel.Controls.Add($lblTitle)

$lblSub = New-Object System.Windows.Forms.Label
$lblSub.Text = "Instalacion del programa y reactivacion de Google Translate"
$lblSub.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$lblSub.ForeColor = $ColorTextMuted
$lblSub.Location = New-Object System.Drawing.Point(230, 46)
$lblSub.Size = New-Object System.Drawing.Size(390, 20)
$lblSub.TextAlign = "MiddleRight"
$headerPanel.Controls.Add($lblSub)

# --- Estado y Barra de Progreso ---
$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.Text = "Listo. Selecciona una accion para comenzar."
$lblStatus.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
$lblStatus.ForeColor = $ColorTextDark
$lblStatus.Location = New-Object System.Drawing.Point(22, 102)
$lblStatus.Size = New-Object System.Drawing.Size(510, 22)
$form.Controls.Add($lblStatus)

$lblPercent = New-Object System.Windows.Forms.Label
$lblPercent.Text = "0%"
$lblPercent.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
$lblPercent.ForeColor = $ColorAccentRed
$lblPercent.Location = New-Object System.Drawing.Point(540, 102)
$lblPercent.Size = New-Object System.Drawing.Size(72, 22)
$lblPercent.TextAlign = "MiddleRight"
$form.Controls.Add($lblPercent)

$progressBg = New-Object System.Windows.Forms.Panel
$progressBg.Location = New-Object System.Drawing.Point(22, 128)
$progressBg.Size = New-Object System.Drawing.Size(590, 12)
$progressBg.BackColor = $ColorBorder
$form.Controls.Add($progressBg)

$progressFill = New-Object System.Windows.Forms.Panel
$progressFill.Location = New-Object System.Drawing.Point(0, 0)
$progressFill.Size = New-Object System.Drawing.Size(0, 12)
$progressFill.BackColor = $ColorAccentRed
$progressBg.Controls.Add($progressFill)

# --- Consola Visual de Eventos ---
$rtbLog = New-Object System.Windows.Forms.RichTextBox
$rtbLog.Location = New-Object System.Drawing.Point(22, 152)
$rtbLog.Size = New-Object System.Drawing.Size(590, 232)
$rtbLog.BackColor = $ColorConsoleBg
$rtbLog.ForeColor = [System.Drawing.Color]::FromArgb(230, 234, 240)
$rtbLog.Font = New-Object System.Drawing.Font("Consolas", 9.2)
$rtbLog.ReadOnly = $true
$rtbLog.BorderStyle = "None"
$form.Controls.Add($rtbLog)

# --- Firma Inferior ---
$lblBrand = New-Object System.Windows.Forms.Label
$lblBrand.Text = "solución diseñada por nexomedia"
$lblBrand.Font = New-Object System.Drawing.Font("Segoe UI", 8, [System.Drawing.FontStyle]::Italic)
$lblBrand.ForeColor = $ColorTextMuted
$lblBrand.Location = New-Object System.Drawing.Point(22, 434)
$lblBrand.Size = New-Object System.Drawing.Size(250, 20)
$form.Controls.Add($lblBrand)

# --- Botones de Accion ---
$btnInstallProg = New-Object System.Windows.Forms.Button
$btnInstallProg.Text = "1. Instalar Programa"
$btnInstallProg.Location = New-Object System.Drawing.Point(22, 396)
$btnInstallProg.Size = New-Object System.Drawing.Size(165, 32)
$btnInstallProg.FlatStyle = "Flat"
$btnInstallProg.FlatAppearance.BorderSize = 0
$btnInstallProg.BackColor = $ColorBtnBlue
$btnInstallProg.ForeColor = [System.Drawing.Color]::White
$btnInstallProg.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$btnInstallProg.Cursor = [System.Windows.Forms.Cursors]::Hand
$form.Controls.Add($btnInstallProg)

$btnPatch = New-Object System.Windows.Forms.Button
$btnPatch.Text = "2. Aplicar Parche"
$btnPatch.Location = New-Object System.Drawing.Point(197, 396)
$btnPatch.Size = New-Object System.Drawing.Size(165, 32)
$btnPatch.FlatStyle = "Flat"
$btnPatch.FlatAppearance.BorderSize = 0
$btnPatch.BackColor = $ColorAccentRed
$btnPatch.ForeColor = [System.Drawing.Color]::White
$btnPatch.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$btnPatch.Cursor = [System.Windows.Forms.Cursors]::Hand
$form.Controls.Add($btnPatch)

$btnRestore = New-Object System.Windows.Forms.Button
$btnRestore.Text = "Restaurar Original"
$btnRestore.Location = New-Object System.Drawing.Point(372, 396)
$btnRestore.Size = New-Object System.Drawing.Size(145, 32)
$btnRestore.FlatStyle = "Flat"
$btnRestore.FlatAppearance.BorderSize = 1
$btnRestore.FlatAppearance.BorderColor = $ColorBorder
$btnRestore.BackColor = [System.Drawing.Color]::White
$btnRestore.ForeColor = $ColorTextDark
$btnRestore.Font = New-Object System.Drawing.Font("Segoe UI", 8.8)
$btnRestore.Cursor = [System.Windows.Forms.Cursors]::Hand
$form.Controls.Add($btnRestore)

$btnClose = New-Object System.Windows.Forms.Button
$btnClose.Text = "Salir"
$btnClose.Location = New-Object System.Drawing.Point(527, 396)
$btnClose.Size = New-Object System.Drawing.Size(85, 32)
$btnClose.FlatStyle = "Flat"
$btnClose.FlatAppearance.BorderSize = 0
$btnClose.BackColor = $ColorAccentDark
$btnClose.ForeColor = [System.Drawing.Color]::White
$btnClose.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$btnClose.Cursor = [System.Windows.Forms.Cursors]::Hand
$btnClose.Add_Click({ $form.Close() })
$form.Controls.Add($btnClose)

# --- Funciones Auxiliares de Interfaz ---
function Set-Progress($percent, $statusText) {
    $lblStatus.Text = $statusText
    $lblPercent.Text = "$percent%"
    $width = [int](($progressBg.Width * $percent) / 100)
    $progressFill.Size = New-Object System.Drawing.Size($width, 12)
    [System.Windows.Forms.Application]::DoEvents()
}

function Write-Log($tag, $message, $color) {
    $hora = (Get-Date).ToString("HH:mm:ss")
    $rtbLog.SelectionStart = $rtbLog.TextLength
    $rtbLog.SelectionLength = 0
    $rtbLog.SelectionColor = [System.Drawing.Color]::FromArgb(130, 140, 155)
    $rtbLog.AppendText("[$hora] ")

    $rtbLog.SelectionColor = $color
    $rtbLog.AppendText("[$tag] ")

    $rtbLog.SelectionColor = [System.Drawing.Color]::FromArgb(235, 238, 245)
    $rtbLog.AppendText("$message`r`n")
    $rtbLog.ScrollToCaret()
    [System.Windows.Forms.Application]::DoEvents()
}

function Find-QTranslatePath {
    $candidatas = New-Object System.Collections.Generic.List[string]
    if (${env:ProgramFiles(x86)}) { $candidatas.Add((Join-Path ${env:ProgramFiles(x86)} 'QTranslate')) }
    if ($env:ProgramFiles) { $candidatas.Add((Join-Path $env:ProgramFiles 'QTranslate')) }
    if ($env:LOCALAPPDATA) { $candidatas.Add((Join-Path $env:LOCALAPPDATA 'QTranslate')) }

    $claves = @(
        'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall',
        'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall',
        'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
    )
    foreach ($raiz in $claves) {
        if (-not (Test-Path $raiz)) { continue }
        foreach ($item in (Get-ChildItem $raiz -ErrorAction SilentlyContinue)) {
            try { $p = Get-ItemProperty $item.PSPath -ErrorAction Stop } catch { continue }
            if ($p.DisplayName -like 'QTranslate*') {
                if ($p.InstallLocation) { $candidatas.Add($p.InstallLocation.TrimEnd('\')) }
                elseif ($p.UninstallString) {
                    try { $candidatas.Add((Split-Path $p.UninstallString.Trim('"'))) } catch {}
                }
            }
        }
    }

    foreach ($c in $candidatas) {
        if ([string]::IsNullOrWhiteSpace($c)) { continue }
        if (Test-Path (Join-Path $c 'Services\Google Translate\Service.js')) { return $c }
    }
    return $null
}

function Find-InstallerFile {
    $posibles = @(
        (Join-Path $ScriptDir 'QTranslate.6.10.0.exe'),
        (Join-Path $ScriptDir 'QTranslate.6.10.0')
    )
    foreach ($p in $posibles) {
        if (Test-Path $p -PathType Leaf) { return $p }
    }
    return $null
}

function Toggle-Buttons($enabled) {
    $btnInstallProg.Enabled = $enabled
    $btnPatch.Enabled = $enabled
    $btnRestore.Enabled = $enabled
}

# --- Evento 1: Instalar Programa QTranslate.6.10.0 ---
$btnInstallProg.Add_Click({
    Toggle-Buttons $false
    try {
        Set-Progress 15 "Buscando instalador QTranslate.6.10.0..."
        Write-Log "PASO" "Verificando archivo instalador en la carpeta del paquete..." ([System.Drawing.Color]::Cyan)

        $installer = Find-InstallerFile
        if (-not $installer) {
            Write-Log "ERROR" "No se encontro 'QTranslate.6.10.0.exe' junto al asistente." ([System.Drawing.Color]::Salmon)
            Write-Log "INFO" "Copia el archivo QTranslate.6.10.0.exe en esta misma carpeta e intentalo de nuevo." ([System.Drawing.Color]::Gold)
            Set-Progress 0 "Error: Instalador no encontrado."
            return
        }

        Write-Log "OK" "Instalador localizado: $(Split-Path -Leaf $installer)" ([System.Drawing.Color]::LightGreen)
        Set-Progress 45 "Ejecutando instalador de QTranslate..."
        Write-Log "PASO" "Iniciando instalacion de QTranslate 6.10.0 (completa el asistente si se muestra)..." ([System.Drawing.Color]::Cyan)

        $proc = Start-Process -FilePath $installer -PassThru
        while (-not $proc.HasExited) {
            [System.Windows.Forms.Application]::DoEvents()
            Start-Sleep -Milliseconds 200
        }

        Set-Progress 85 "Verificando instalacion en el sistema..."
        $rutaQ = Find-QTranslatePath
        if ($rutaQ) {
            Write-Log "OK" "QTranslate instalado correctamente en: $rutaQ" ([System.Drawing.Color]::LightGreen)
            Write-Log "INFO" "Ahora haz clic en '2. Aplicar Parche' para activar Google Translate." ([System.Drawing.Color]::Gold)
            Set-Progress 100 "Programa instalado. Listo para aplicar el parche."
        } else {
            Write-Log "AVISO" "El instalador finalizo, pero no se detecto la carpeta de destino (puede haberse cancelado)." ([System.Drawing.Color]::Gold)
            Set-Progress 0 "Instalacion no confirmada."
        }
    } catch {
        Write-Log "ERROR" "Fallo al ejecutar el instalador: $($_.Exception.Message)" ([System.Drawing.Color]::Salmon)
        Set-Progress 0 "Error durante la instalacion."
    } finally {
        Toggle-Buttons $true
    }
})

# --- Evento 2: Aplicar Parche de Google Translate ---
$btnPatch.Add_Click({
    Toggle-Buttons $false
    try {
        Set-Progress 10 "Verificando archivos del parche..."
        Write-Log "PASO" "Iniciando aplicacion del parche de Google Translate..." ([System.Drawing.Color]::Cyan)

        $origen = Join-Path $ScriptDir 'Service.js'
        if (-not (Test-Path $origen)) {
            Write-Log "ERROR" "No se encontro 'Service.js' en la carpeta actual." ([System.Drawing.Color]::Salmon)
            Set-Progress 0 "Error: Falta Service.js."
            return
        }

        Set-Progress 25 "Localizando carpeta de QTranslate..."
        $instalacion = Find-QTranslatePath
        if (-not $instalacion) {
            Write-Log "ERROR" "QTranslate no esta instalado en este equipo." ([System.Drawing.Color]::Salmon)
            Write-Log "INFO" "Usa primero el boton '1. Instalar Programa' teniendo QTranslate.6.10.0.exe en esta carpeta." ([System.Drawing.Color]::Gold)
            Set-Progress 0 "QTranslate no encontrado."
            return
        }
        Write-Log "OK" "Ruta detectada: $instalacion" ([System.Drawing.Color]::LightGreen)

        $destino = Join-Path $instalacion 'Services\Google Translate\Service.js'

        Set-Progress 45 "Deteniendo procesos activos de QTranslate..."
        $procesos = Get-Process -Name 'QTranslate' -ErrorAction SilentlyContinue
        if ($procesos) {
            Write-Log "PASO" "Cerrando instancia abierta de QTranslate..." ([System.Drawing.Color]::Cyan)
            $procesos | Stop-Process -Force
            Start-Sleep -Milliseconds 1200
            Write-Log "OK" "Proceso cerrado correctamente." ([System.Drawing.Color]::LightGreen)
        }

        Set-Progress 65 "Creando respaldo de seguridad..."
        $respaldo = "$destino.original"
        if (-not (Test-Path $respaldo)) {
            Copy-Item $destino $respaldo -Force
            Write-Log "OK" "Copia de seguridad guardada como Service.js.original" ([System.Drawing.Color]::LightGreen)
        } else {
            Write-Log "INFO" "Ya existe un respaldo previo (se conserva intacto)." ([System.Drawing.Color]::Gold)
        }

        Set-Progress 80 "Instalando motor actualizado (UTF-8 sin BOM)..."
        $utf8NoBom = New-Object System.Text.UTF8Encoding $false
        $contenidoService = [System.IO.File]::ReadAllText($origen, $utf8NoBom)
        [System.IO.File]::WriteAllText($destino, $contenidoService, $utf8NoBom)
        Write-Log "OK" "Archivo Service.js actualizado correctamente." ([System.Drawing.Color]::LightGreen)

        Set-Progress 90 "Configurando Google como traductor activo..."
        $opciones = Join-Path $env:APPDATA 'QTranslate\Options.json'
        if (Test-Path $opciones) {
            try {
                $texto = [System.IO.File]::ReadAllText($opciones)
                $nuevo = [System.Text.RegularExpressions.Regex]::Replace(
                    $texto, '"ActiveServices"\s*:\s*\[[^\]]*\]', '"ActiveServices": [1]')
                if ($nuevo -ne $texto) {
                    Copy-Item $opciones "$opciones.original" -Force -ErrorAction SilentlyContinue
                    [System.IO.File]::WriteAllText($opciones, $nuevo, (New-Object System.Text.UTF8Encoding $true))
                    Write-Log "OK" "Servicio Google activado en Options.json." ([System.Drawing.Color]::LightGreen)
                } else {
                    Write-Log "INFO" "Google ya figuraba como servicio activo." ([System.Drawing.Color]::Gold)
                }
            } catch {
                Write-Log "AVISO" "No se pudo editar Options.json; selecciona Google desde la bandeja del sistema." ([System.Drawing.Color]::Gold)
            }
        }

        Set-Progress 100 "Parche aplicado con exito."
        $exe = Join-Path $instalacion 'QTranslate.exe'
        if (Test-Path $exe) {
            Write-Log "PASO" "Iniciando QTranslate..." ([System.Drawing.Color]::Cyan)
            Start-Process $exe
        }
        Write-Log "OK" "Proceso finalizado. Selecciona cualquier texto y pulsa Ctrl+Q para probar." ([System.Drawing.Color]::LightGreen)

    } catch {
        Write-Log "ERROR" "Error inesperado: $($_.Exception.Message)" ([System.Drawing.Color]::Salmon)
        Set-Progress 0 "Error al aplicar el parche."
    } finally {
        Toggle-Buttons $true
    }
})

# --- Evento 3: Restaurar Archivo Original ---
$btnRestore.Add_Click({
    Toggle-Buttons $false
    try {
        Set-Progress 25 "Buscando copia de seguridad..."
        $instalacion = Find-QTranslatePath
        if (-not $instalacion) {
            Write-Log "ERROR" "No se encontro QTranslate instalado." ([System.Drawing.Color]::Salmon)
            Set-Progress 0 "QTranslate no encontrado."
            return
        }

        $destino = Join-Path $instalacion 'Services\Google Translate\Service.js'
        $respaldo = "$destino.original"
        if (-not (Test-Path $respaldo)) {
            Write-Log "AVISO" "No existe copia de seguridad (.original) para restaurar." ([System.Drawing.Color]::Gold)
            Set-Progress 0 "Sin respaldo disponible."
            return
        }

        $procesos = Get-Process -Name 'QTranslate' -ErrorAction SilentlyContinue
        if ($procesos) {
            $procesos | Stop-Process -Force
            Start-Sleep -Milliseconds 1000
        }

        Set-Progress 75 "Restaurando archivo Service.js original..."
        Copy-Item $respaldo $destino -Force
        Remove-Item $respaldo -Force -ErrorAction SilentlyContinue
        Write-Log "OK" "Archivo original restaurado correctamente." ([System.Drawing.Color]::LightGreen)

        $exe = Join-Path $instalacion 'QTranslate.exe'
        if (Test-Path $exe) { Start-Process $exe }
        Set-Progress 100 "Restauracion completada."
    } catch {
        Write-Log "ERROR" "Error al restaurar: $($_.Exception.Message)" ([System.Drawing.Color]::Salmon)
        Set-Progress 0 "Error en restauracion."
    } finally {
        Toggle-Buttons $true
    }
})

# --- Mensaje Inicial en Consola ---
$form.Add_Shown({
    Write-Log "INFO" "Asistente Nexomedia iniciado correctamente." ([System.Drawing.Color]::Cyan)
    $inst = Find-InstallerFile
    if ($inst) {
        Write-Log "OK" "Instalador detectado en carpeta: $(Split-Path -Leaf $inst)" ([System.Drawing.Color]::LightGreen)
    } else {
        Write-Log "AVISO" "Si deseas instalar el programa desde cero, coloca 'QTranslate.6.10.0.exe' junto a INSTALAR.bat." ([System.Drawing.Color]::Gold)
    }
    $qPath = Find-QTranslatePath
    if ($qPath) {
        Write-Log "OK" "QTranslate ya se encuentra instalado en: $qPath" ([System.Drawing.Color]::LightGreen)
    }
})

[void]$form.ShowDialog()
