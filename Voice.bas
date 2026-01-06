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
	Dim activado As Boolean = True
End Sub

Sub Globals
	Private Label1 As Label
	Private Label3 As Label
	Private ProgressBar1 As ProgressBar
	Dim sr As SpeechRecognitionNoUI
	
	Dim pv As PhoneVibrate
	Private lblStatus As Label
	
	Dim pw As PhoneWakeState
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("voice")
	sr.Initialize("sr",Me)
	
	sr.NoRecognizerBeep = True		
End Sub

Sub Activity_Resume
	pw.KeepAlive(True)
	pw.PartialLock
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

#Region Voz
Sub Escuchar
	Dim p As Phone
	If p.SdkVersion >= 24 Then
		Dim NotificationManager As JavaObject
		NotificationManager = NotificationManager.InitializeContext.RunMethod("getSystemService", Array("notification"))
		If NotificationManager.RunMethod("isNotificationPolicyAccessGranted", Null) = False Then
			Msgbox2Async("Allow the app to access Do Not Disturb mode.", "Access Required", "Ok", "", "No", Null, False)
			Wait For Msgbox_Result (Result As Int)
			If Result = DialogResponse.POSITIVE Then
				Dim in As Intent
				in.Initialize("android.settings.NOTIFICATION_POLICY_ACCESS_SETTINGS", "")
				Sleep(500)
				StartActivity(in)
				Wait For Activity_Resume
				'Log("after resume")
				If NotificationManager.RunMethod("isNotificationPolicyAccessGranted", Null) = False Then
					'Log("no permission")
					Return
				End If
			Else
				Return
			End If
		End If
	End If

	If sr.IsInitialized Then
		Dim Idioma As String = Help.RegresarIdioma
		
		sr.StartListening(Idioma, True, False)
				
		pv.Vibrate(500)
	End If
End Sub

Sub sr_Results(Texts As List)
	Dim Text As String = "Results:"&CRLF&CRLF
	For Each t As String In Texts
		Text = Text & "=" & t & CRLF& CRLF
	Next
	Label1.Text = Text
	
	RevisarCadena
End Sub

Sub sr_PartialResults(Texts As List)
	If Texts.Size > 0 Then
		Label3.Text = Texts.get(0)
	Else
		Label3.Text = ""
	End If
End Sub

Sub sr_BeginningOfSpeech
	activado = False
	Label3.Text = ""
	Label1.Text = ""
	Label3.Visible = True
End Sub

Sub sr_EndOfSpeech
	activado = True
	Label3.Text=""
	Label3.Visible = False
	ProgressBar1.Visible = False
	lblStatus.Text = "Recognition Ended"
End Sub

Sub sr_ReadyForSpeech
	ProgressBar1.Visible = True
	lblStatus.Text = "Speak Now"
End Sub

Sub sr_Error(Msg As String)
	lblStatus.Text = "Recognition Ended"
	activado = True
	Label3.Text = ""
	Label1.Text = ""
	ToastMessageShow(Msg, False)
	ProgressBar1.Visible = False
	
	pv.Vibrate(500)
	Sleep(1500)
	pv.Vibrate(500)
	Sleep(1500)
	pv.Vibrate(500)
End Sub

Sub sr_RmsChanged(RmsValue As Float)
	
End Sub
#End Region

Sub RevisarCadena
	Dim resultado As String = Label1.Text
		
	resultado = resultado.ToLowerCase
		
	If resultado.Contains(Help.RegresarInicial) And resultado.Contains(Help.RegresarFinal) Then
		'Despejar la cadena
		Dim despejar As String
		Dim indiceInicio, indiceFin As Int
		
		indiceInicio = resultado.IndexOf(Help.RegresarInicial)
		indiceFin = resultado.IndexOf(Help.RegresarFinal)
		
		Dim longitudInicio As Int
		
		longitudInicio = Help.RegresarInicial.Length
		
		despejar = resultado.SubString2(indiceInicio + longitudInicio + 1, indiceFin)
		'Log("Despejar=" & "#" & despejar & "#")
		
		Dim primerletra As String = despejar.CharAt(0)
		
		primerletra = primerletra.ToUpperCase
		
		despejar = despejar.SubString(1)
		despejar = primerletra & despejar
		
		'LogColor("Resultado = " & despejar, Colors.Red)
		ToastMessageShow(despejar, True)
		
		pv.Vibrate(1500)
		Sleep(1500)
		
		Post(despejar)
	Else
		pv.Vibrate(500)
		Sleep(1500)
		pv.Vibrate(500)
		Sleep(1500)
		pv.Vibrate(500)
	End If
End Sub

Sub Post (Palabra As String)
	Dim dirweb As String = "https://11z.co/_w/" & Help.RegresarID & "/selection"
	
	Dim job As HttpJob

	'Dim valor As String =  $"{"value":"edo"}"$ 'Sirve
	Dim valor As String =  $"{"value":""$ & Palabra & $""}"$
	'Log(valor)

	job.Initialize("",Me)
        
	job.PostString(dirweb, valor)
	job.GetRequest.SetContentType("body/raw")
	job.GetRequest.SetContentType("application/json")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		Label1.Text = "The word " & Palabra & " be Injected."
		
		pv.Vibrate(1500)
		
		If Help.AbrirBrowser Then
			Dim NuevaPalabra As String = Palabra.Replace(" ", "+") 
			
			Private Browser As Intent
			Browser.Initialize(Browser.ACTION_VIEW, "https://www.google.com/search?q=" & NuevaPalabra)
			StartActivity(Browser)
		End If
		
		Activity.Finish
	Else
		Log(job.ErrorMessage)
	End If
End Sub

Sub Activity_KeyPress (KeyCode As Int) As Boolean
	If KeyCode = 24 Or KeyCode = 25 Then
		If activado = False Then Return True
		
		If Help.ComprobarID = False Or Help.ComprobarInicio = False Or Help.ComprobarFin = False Then Return True
		
		Escuchar
		Return True
	Else
		Return False
	End If
	
	'24 big
	'25 small
End Sub
