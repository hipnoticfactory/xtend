B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=StaticCode
Version=13.1
@EndOfDesignText@
'Code module
'Subs in this code module will be accessible from all modules.
Sub Process_Globals
	Public rp As RuntimePermissions
	
	Dim pw As PhoneWakeState
	
	Dim Ruta As String = File.DirInternal
	
	Dim postWord As String
	Dim actualWord As String
	
	Dim ActualModule As Object
	
	Dim ListenStep As Int '1 for the first listen, 2 for the change
End Sub

'Comprobar si existe el ID
Sub ComprobarID As Boolean
	Dim Palabra As String
	
	If File.Exists(Ruta, "dii.tit") Then
		Palabra = File.ReadString(Ruta, "dii.tit")
	End If
	
	If Palabra = "" Then
		Return False
	Else
		Return True
	End If
End Sub

'Comprobar si existe Idioma
Sub ComprobarIdioma As Boolean
	Dim Palabra As String
	
	If File.Exists(Ruta, "Idioma.txt") Then
		Palabra = File.ReadString(Ruta, "Idioma.txt")
	End If
	
	If Palabra = "" Then
		Return False
	Else
		Return True
	End If
End Sub

'Comprobar si existe Palabra de Inicio
Sub ComprobarInicio As Boolean
	Dim Palabra As String
	
	If File.Exists(Ruta, "Ini.txt") Then
		Palabra = File.ReadString(Ruta, "Ini.txt")
	End If
	
	If Palabra = "" Then
		Return False
	Else
		Return True
	End If
End Sub

'Comprobar si existe Palabra de Final
Sub ComprobarFin As Boolean
	Dim Palabra As String
	
	If File.Exists(Ruta, "Fin.txt") Then
		Palabra = File.ReadString(Ruta, "Fin.txt")
	End If
	
	If Palabra = "" Then
		Return False
	Else
		Return True
	End If
End Sub

'Regresa el ID
Sub RegresarID As String
	Dim Palabra As String
	
	If File.Exists(Ruta, "dii.tit") Then
		Palabra = File.ReadString(Ruta, "dii.tit")
	End If
	
	Return Palabra
End Sub

'Regresa el idioma
Sub RegresarIdioma As String
	Dim Palabra As String
	
	If File.Exists(Ruta, "Idioma.txt") Then
		Palabra = File.ReadString(Ruta, "Idioma.txt")
	End If
	
	Return Palabra
End Sub

'Regresa la primer palabra secreta
Sub RegresarInicial As String
	Dim Palabra As String
	
	If File.Exists(Ruta, "Ini.txt") Then
		Palabra = File.ReadString(Ruta, "Ini.txt")
	End If
	
	Return Palabra
End Sub

'Regresa la segunda palabra secreta
Sub RegresarFinal As String
	Dim Palabra As String
	
	If File.Exists(Ruta, "Fin.txt") Then
		Palabra = File.ReadString(Ruta, "Fin.txt")
	End If
	
	Return Palabra
End Sub

'Regresa si se debe de abrir el navegador despues de realizar un thumper
Sub AbrirBrowser As Boolean
	Dim Palabra As String
	
	If File.Exists(Ruta, "Browser.txt") Then
		Palabra = File.ReadString(Ruta, "Browser.txt")
	End If
	
	If Palabra = "True" Then
		Return True
	Else
		Return False
	End If
End Sub

Sub LockSleep (Lock As Boolean)
	If Lock Then
		pw.KeepAlive(False)
		pw.PartialLock
	Else		
		pw.ReleaseKeepAlive
		pw.ReleasePartialLock
	End If	
End Sub

Sub Notification (Text As String)
	Dim n As Notification
	
	n.Initialize
	n.Icon = "icon"
	n.SetInfo("Xtend", Text, Main) 'Change Main to "" if this code is in the main module.
	n.Notify(1)
End Sub