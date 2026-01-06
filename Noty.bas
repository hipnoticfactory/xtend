B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Activity
Version=13.1
@EndOfDesignText@
#Region  Activity Attributes 
	#FullScreen: False
	#IncludeTitle: False
#End Region

Sub Process_Globals
	
End Sub

Sub Globals
	Private pw As PhoneWakeState
	Private eTexto As EditText
	'Private Label4 As Label
	
	Private ListaO1, ListaO2, ListaO3, ListaO4, ListaO5, ListaO6, ListaO7, ListaO8, ListaO9, ListaO0 As List
	Private ListaAux1, ListaAux2, ListaAux3, ListaAux4, ListaAux5, ListaAux6, ListaAux7, ListaAux8, ListaAux9, ListaAux0 As List
	
	Private loff As Label
	Private lon As Label
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("notes")
	
	eTexto.Color = Colors.White
	
	IniciarListas
	Comprobar
End Sub

Sub Activity_Resume
	pw.KeepAlive(True)
	pw.PartialLock
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

Sub Activity_KeyPress (KeyCode As Int) As Boolean
	Log(KeyCode)
	
	If KeyCode = 24 Or KeyCode = 25 Then
		If eTexto.Text = "" Then 
			Return True
		Else
			Publicar(eTexto.Text)
		End If		
		Return True
	End If
	
	Return False
End Sub

Sub Publicar (Txto As String)
	Dim dirweb As String = "https://11z.co/_w/" & Help.RegresarID & "/selection"
	
	Dim job As HttpJob

	Dim valor As String =  $"{"value":""$ & Txto & $""}"$
	
	job.Initialize("",Me)
        
	job.PostString(dirweb, valor)
	job.GetRequest.SetContentType("body/raw")
	job.GetRequest.SetContentType("application/json")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		lon.Visible = True
		loff.Visible = False
		
'		If Help.AbrirBrowser Then
'			Private Browser As Intent
'			Browser.Initialize(Browser.ACTION_VIEW, "https://www.google.com/search?q=" & Txto)
'			StartActivity(Browser)
'		End If
	Else
		Log(job.ErrorMessage)
	End If
End Sub

Sub Comprobar
	If File.Exists(File.DirInternal, "reg.tit") And File.Exists(File.DirInternal, "dii.tit") Then
		ComprobarLicencia
	Else
		MsgboxAsync("Please start Inject Xtend first.", "Error")
		Activity.Finish
	End If
End Sub

Sub ComprobarLicencia
	'16 Digitos
	IniciarListas
	
	'Dim Licencia As String = eGrupo1.Text & eGrupo2.Text & eGrupo3.Text & eGrupo4.Text
	Dim Licencia As String = File.ReadString(File.DirInternal, "reg.tit")
	Dim Usua As String = File.ReadString(File.DirInternal, "dii.tit")
	
	If Not (Licencia.Length = 16) Then
		MsgboxAsync("The license entered is incorrect, please try one more time.", "Atention")
		Return
	End If
	
	Dim PrimerosCinco As String = Licencia.SubString2(0, 5)
	Dim PrimerosTres As String = Licencia.SubString2(0, 3)
	
	If PrimerosTres <> "SKF" Then
		MsgboxAsync("The license entered is incorrect, please try one more time.", "Atention")
		Return
	End If
	
	Dim Digito1, Digito2, Digito3, Digito4, Digito5 As String
	
	Digito1 = Licencia.SubString2(3, 5)
	Digito2 = Licencia.SubString2(5, 7)
	Digito3 = Licencia.SubString2(7, 9)
	Digito4 = Licencia.SubString2(9, 11)
	Digito5 = Licencia.SubString2(11, 13)
	
	Dim Num1, Num2, Num3, Num4, Num5 As String
	
	If PrimerosCinco = "SKFFG" Then
		Num1 = ""
	Else
		Num1 = Diccionario(Digito1)
	End If
	
	'Num1 = Diccionario(Digito1)
	Num2 = Diccionario(Digito2)
	Num3 = Diccionario(Digito3)
	Num4 = Diccionario(Digito4)
	Num5 = Diccionario(Digito5)
	
	Dim ClaveArmada As String = Num1 & Num2 & Num3 &Num4 & Num5
	
'	Log("Clave ID: " & ClaveArmada)
	
	If ClaveArmada = Usua Then
		B4XPages.ShowPageAndRemovePreviousPages("MainMenu")
	Else
		MsgboxAsync("The license entered is incorrect, please try again.", "Atention")
	End If
End Sub

Sub Diccionario (Clave As String) As String
	For i = 0 To ListaAux1.Size - 1
'		Log(ListaAux1.Get(i))
		
		If Clave = ListaAux1.Get(i) Then
			ListaAux1.RemoveAt(i)
			Return "1"
		End If
	Next
	
	For i = 0 To ListaAux2.Size - 1
'		Log(ListaAux2.Get(i))
		
		If Clave = ListaAux2.Get(i) Then
			ListaAux2.RemoveAt(i)
			Return "2"
		End If
	Next
	
	For i = 0 To ListaAux3.Size - 1
'		Log(ListaAux3.Get(i))
		
		If Clave = ListaAux3.Get(i) Then
			ListaAux3.RemoveAt(i)
			Return "3"
		End If
	Next
	
	For i = 0 To ListaAux4.Size - 1
'		Log(ListaAux4.Get(i))
		
		If Clave = ListaAux4.Get(i) Then
			ListaAux4.RemoveAt(i)
			Return "4"
		End If
	Next
	
	For i = 0 To ListaAux5.Size - 1
		'Log(ListaAux5.Get(i))
		
		If Clave = ListaAux5.Get(i) Then
			ListaAux5.RemoveAt(i)
			Return "5"
		End If
	Next
	
	For i = 0 To ListaAux6.Size - 1
		'Log(ListaAux6.Get(i))
		
		If Clave = ListaAux6.Get(i) Then
			ListaAux6.RemoveAt(i)
			Return "6"
		End If
	Next
	
	For i = 0 To ListaAux7.Size - 1
		'Log(ListaAux7.Get(i))
		
		If Clave = ListaAux7.Get(i) Then
			ListaAux7.RemoveAt(i)
			Return "7"
		End If
	Next
	
	For i = 0 To ListaAux8.Size - 1
		'Log(ListaAux8.Get(i))
		
		If Clave = ListaAux8.Get(i) Then
			ListaAux8.RemoveAt(i)
			Return "8"
		End If
	Next
	
	For i = 0 To ListaAux9.Size - 1
		'Log(ListaAux9.Get(i))
		
		If Clave = ListaAux9.Get(i) Then
			ListaAux9.RemoveAt(i)
			Return "9"
		End If
	Next
	
	For i = 0 To ListaAux0.Size - 1
		'Log(ListaAux0.Get(i))
		
		If Clave = ListaAux0.Get(i) Then
			ListaAux0.RemoveAt(i)
			Return "0"
		End If
	Next
	
	Return ""
End Sub

Sub IniciarListas
	ListaO1.Initialize
	ListaO2.Initialize
	ListaO3.Initialize
	ListaO4.Initialize
	ListaO5.Initialize
	ListaO6.Initialize
	ListaO7.Initialize
	ListaO8.Initialize
	ListaO9.Initialize
	ListaO0.Initialize
	
	ListaAux1.Initialize
	ListaAux2.Initialize
	ListaAux3.Initialize
	ListaAux4.Initialize
	ListaAux5.Initialize
	ListaAux6.Initialize
	ListaAux7.Initialize
	ListaAux8.Initialize
	ListaAux9.Initialize
	ListaAux0.Initialize
		
	ListaO1.AddAll(Array As String("FB", "DQ", "RL", "CQ", "JA"))
	ListaO2.AddAll(Array As String("GF", "MO", "IV", "TE", "WI"))
	ListaO3.AddAll(Array As String("LA", "BH", "SF", "XI", "NQ"))
	ListaO4.AddAll(Array As String("AM", "KS", "EO", "US", "ZE"))
	ListaO5.AddAll(Array As String("QV", "OD", "HT", "TQ", "YG"))
	ListaO6.AddAll(Array As String("GK", "LI", "MB", "BT", "WS"))
	ListaO7.AddAll(Array As String("OR", "DL", "UK", "RC", "JR"))
	ListaO8.AddAll(Array As String("FM", "IQ", "PG", "CG", "ZL"))
	ListaO9.AddAll(Array As String("AV", "KA", "SH", "XC", "YM"))
	ListaO0.AddAll(Array As String("ED", "PX", "HE", "QP", "NT"))
	
	ListaAux1.AddAll(ListaO1)
	ListaAux2.AddAll(ListaO2)
	ListaAux3.AddAll(ListaO3)
	ListaAux4.AddAll(ListaO4)
	ListaAux5.AddAll(ListaO5)
	ListaAux6.AddAll(ListaO6)
	ListaAux7.AddAll(ListaO7)
	ListaAux8.AddAll(ListaO8)
	ListaAux9.AddAll(ListaO9)
	ListaAux0.AddAll(ListaO0)
End Sub