B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Activity
Version=13.1
@EndOfDesignText@
#Region  Activity Attributes 
	#FullScreen: True
	#IncludeTitle: False
#End Region

Sub Process_Globals
	Private reloj As Timer
End Sub

Sub Globals
	Private PalabraInicial As String
	
	Private pw As PhoneWakeState
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("maps")

End Sub

Sub Activity_Resume
	pw.KeepAlive(False)
	pw.PartialLock
	
	FirstListen
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

Sub FirstListen
	Dim job As HttpJob
	
	job.Initialize("",Me)
	
	job.Download("https://11z.co/_w/" & Help.RegresarID & "/selection")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		Dim indiceInicio As Int
		Dim indiceFin As Int
		Dim resultado As String
		
		indiceInicio = response.IndexOf("value")
		indiceFin = response.IndexOf("receiveCount")
		
		resultado = response.SubString2(indiceInicio + 8, indiceFin - 3)
		
		PalabraInicial = resultado
		
		Escucha
	Else
		Log(job.ErrorMessage)
	End If
End Sub

Sub Escucha
	If reloj.IsInitialized = False Then
		reloj.Initialize("reloj", 5000)
	End If
	
	reloj.Enabled = True
End Sub

Sub reloj_Tick
	reloj.Enabled = False
	
	Dim job As HttpJob
	
	job.Initialize("", Me)
	
	job.Download("https://11z.co/_w/" & Help.RegresarID & "/selection")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		Dim indiceInicio As Int
		Dim indiceFin As Int
		Dim resultado As String
		
		indiceInicio = response.IndexOf("value")
		indiceFin = response.IndexOf("receiveCount")
		
		resultado = response.SubString2(indiceInicio + 8, indiceFin - 3)
		
		If resultado = PalabraInicial Then
			Escucha
		Else
			Log("Palabra Posteada: " & resultado)
			AbrirMapa(resultado)
		End If
	Else
		Log(job.ErrorMessage)
	End If
End Sub

Sub AbrirMapa (Lugar As String)
	If Lugar.Length > 0 Then
		Dim uri As String = "geo:0,0?q=" & Lugar
		Dim intent As Intent
		intent.Initialize(intent.ACTION_VIEW, uri)
		StartActivity(intent)
	Else
		MsgboxAsync("No city or country was found with the given name.", "Error")
		Activity.Finish
	End If
End Sub