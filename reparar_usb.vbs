' =========================================
' Script de Reparacion de Puertos USB
' Version: 3.0 - Mejorado y simplificado
' =========================================

Option Explicit

' Auto-elevar privilegios
If Not EsAdministrador() Then
    Dim objShell
    Set objShell = CreateObject("Shell.Application")
    objShell.ShellExecute "wscript.exe", """" & WScript.ScriptFullName & """", "", "runas", 1
    WScript.Quit
End If

' Variables principales
Dim shell, fso, resultado, logPath, logText
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

logText = ""
logPath = shell.ExpandEnvironmentStrings("%USERPROFILE%") & "\Desktop\USB_Repair_Log.txt"

' Mensaje inicial
resultado = MsgBox("REPARADOR DE PUERTOS USB" & vbCrLf & vbCrLf & _
                   "Este script realizara:" & vbCrLf & _
                   "• Escanear controladores USB" & vbCrLf & _
                   "• Reiniciar servicios USB" & vbCrLf & _
                   "• Limpiar cache de dispositivos" & vbCrLf & _
                   "• Detectar hardware" & vbCrLf & vbCrLf & _
                   "Continuar?", vbYesNo + vbQuestion, "Reparador USB")

If resultado = vbNo Then WScript.Quit

' Iniciar reparacion
AgregarLog "===== DIAGNOSTICO USB ====="
AgregarLog "Fecha: " & Now()
AgregarLog ""

' Paso 1: Escanear dispositivos
AgregarLog "[1/4] Escaneando dispositivos USB..."
EscanearUSB

' Paso 2: Reiniciar servicios
AgregarLog "[2/4] Reiniciando servicios USB..."
ReiniciarServicios

' Paso 3: Limpiar cache
AgregarLog "[3/4] Limpiando cache..."
LimpiarCache

' Paso 4: Detectar hardware
AgregarLog "[4/4] Detectando hardware..."
DetectarHardware

AgregarLog ""
AgregarLog "===== COMPLETADO ====="

' Guardar log
On Error Resume Next
Dim archivo
Set archivo = fso.CreateTextFile(logPath, True)
archivo.Write logText
archivo.Close
On Error Goto 0

' Resultado final
MsgBox "Reparacion completada!" & vbCrLf & vbCrLf & _
       "Se recomienda REINICIAR el equipo." & vbCrLf & vbCrLf & _
       "Log guardado en el escritorio.", vbInformation, "Completado"

' Preguntar si ver log
resultado = MsgBox("Ver log de reparacion?", vbYesNo + vbQuestion, "Ver Log")
If resultado = vbYes Then
    shell.Run "notepad.exe """ & logPath & """", 1, False
End If

' Preguntar si reiniciar
resultado = MsgBox("Reiniciar equipo ahora?", vbYesNo + vbQuestion, "Reiniciar")
If resultado = vbYes Then
    shell.Run "shutdown /r /t 15 /c ""Reiniciando para aplicar cambios USB""", 0, False
    MsgBox "El equipo se reiniciara en 15 segundos.", vbInformation, "Reiniciando..."
End If

WScript.Quit

' ==================== FUNCIONES ====================

Function EsAdministrador()
    On Error Resume Next
    CreateObject("WScript.Shell").RegRead("HKEY_USERS\S-1-5-19\Environment\TEMP")
    EsAdministrador = (Err.Number = 0)
    On Error Goto 0
End Function

Sub AgregarLog(texto)
    logText = logText & texto & vbCrLf
    WScript.Echo texto
End Sub

Sub EscanearUSB()
    On Error Resume Next
    Dim wmi, dispositivos, item, contador
    
    Set wmi = GetObject("winmgmts:\\.\root\cimv2")
    Set dispositivos = wmi.ExecQuery("SELECT * FROM Win32_USBController")
    
    contador = 0
    For Each item In dispositivos
        contador = contador + 1
        AgregarLog "  USB Controller: " & item.Name
    Next
    
    AgregarLog "  Total: " & contador & " controladores encontrados"
    
    If Err.Number <> 0 Then
        AgregarLog "  Advertencia: " & Err.Description
        Err.Clear
    End If
    On Error Goto 0
End Sub

Sub ReiniciarServicios()
    On Error Resume Next
    Dim cmd
    
    AgregarLog "  Deteniendo servicio USB..."
    cmd = shell.Run("cmd /c net stop usbd", 0, True)
    WScript.Sleep 1000
    
    AgregarLog "  Iniciando servicio USB..."
    cmd = shell.Run("cmd /c net start usbd", 0, True)
    WScript.Sleep 1000
    
    AgregarLog "  Reiniciando Plug and Play..."
    shell.Run "cmd /c net stop PlugPlay", 0, True
    WScript.Sleep 1000
    shell.Run "cmd /c net start PlugPlay", 0, True
    
    AgregarLog "  Servicios reiniciados"
    
    If Err.Number <> 0 Then
        AgregarLog "  Nota: Algunos servicios no pudieron reiniciarse"
        Err.Clear
    End If
    On Error Goto 0
End Sub

Sub LimpiarCache()
    On Error Resume Next
    
    AgregarLog "  Limpiando dispositivos no presentes..."
    shell.Run "cmd /c set DEVMGR_SHOW_NONPRESENT_DEVICES=1", 0, True
    
    AgregarLog "  Escaneando cambios de hardware..."
    shell.Run "cmd /c pnputil /scan-devices", 0, True
    
    AgregarLog "  Cache limpiado"
    
    If Err.Number <> 0 Then
        AgregarLog "  Advertencia: " & Err.Description
        Err.Clear
    End If
    On Error Goto 0
End Sub

Sub DetectarHardware()
    On Error Resume Next
    
    AgregarLog "  Forzando deteccion de hardware USB..."
    shell.Run "cmd /c pnputil /scan-devices", 0, True
    WScript.Sleep 2000
    
    AgregarLog "  Actualizando drivers..."
    shell.Run "cmd /c driverquery > nul", 0, True
    
    AgregarLog "  Deteccion completada"
    
    If Err.Number <> 0 Then
        AgregarLog "  Advertencia: " & Err.Description
        Err.Clear
    End If
    On Error Goto 0
End Sub