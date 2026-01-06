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
		
	Dim pv As PhoneVibrate
	Private lblStatus As Label
	
	Dim pw As PhoneWakeState
		
	Dim sr As SpeechToText
	Dim ri As RecognizerIntent
	Dim i As Intent
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("voice")
		
	sr.initialize("sr")
	i.Initialize( ri.ACTION_VOICE_SEARCH_HANDS_FREE,"")
	i.PutExtra(ri.EXTRA_CALLING_PACKAGE,"com.inforpires.testSpeech")
	i.PutExtra(ri.EXTRA_LANGUAGE_MODEL, ri.LANGUAGE_MODEL_FREE_FORM)
	'i.PutExtra(ri.EXTRA_LANGUAGE,"pt_PT")
	i.PutExtra(ri.EXTRA_MAX_RESULTS,3)
	i.PutExtra(ri.EXTRA_PARTIAL_RESULTS,True)
End Sub

Sub Activity_Resume
	pw.KeepAlive(True)
	pw.PartialLock
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	sr.destroy
	
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

#Region Voz
Sub Escuchar
	If sr.isRecognitionAvailable Then
              
		sr.createSpeechRecognizer
		sr.startListening(i)
		lblStatus.Text = "Speak Now"
		ProgressBar1.Visible = True
		activado = False
	Else
		Log("Not OK")
	End If
End Sub

Sub sr_onResults(results As Object)
	Log(results)
	Dim words As List
	'Log(words)
	words.Initialize2(results)
	
	lblStatus.Text = "Recognition Ended"
	ProgressBar1.Visible = False
	
	Label1.Text = "Result:"
	
	For Each word As String In words
		Log(word)
		Label1.Text = Label1.Text & CRLF & word
	Next
		
	RevisarCadena
	
'	Dim TxtoRes As String = Label1.Text
'	
'	TxtoRes = TxtoRes.ToLowerCase
'	
'	If EditText1.Text.Contains("1") And EditText1.Text.Contains("3") Then
'		Dim pv As PhoneVibrate
'		pv.Vibrate(1500)
'		
'		LogColor(words.Get(0), Colors.Magenta)
'	Else
'		EditText1.Text = ""
'		sr.startListening(i)
'	End If
End Sub




''''''%%%%%%?????
Sub sr_onError(erro As Int)
	Log("ERROR : " & erro)
	If erro=8 Then
		sr.stopListening
		sr.destroy
		sr.createSpeechRecognizer
		sr.startListening(i)
	Else
		sr.startListening(i)
	End If
End Sub

Sub sr_onEndOfSpeech
	Log("End of speech")
	'sr.startListening(i)
End Sub

Sub sr_onRmsChanged(rmsdB As Float)
	'Log("RMS" & rmsdB)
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
		
		LogColor("Resultado = " & despejar, Colors.Red)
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
		
		Label1.Text = ""
		lblStatus.Text = "Speak Now"
		ProgressBar1.Visible = True
		activado = False
		sr.startListening(i)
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
