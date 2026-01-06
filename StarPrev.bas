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
	Private reloj As Timer
End Sub

Sub Globals
	Private lblStart As Label
	Private Panel1 As Panel
	Private lblTemp As Label
	
	Private PalabraInicial As String
	
	Private pw As PhoneWakeState
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("starprev")
End Sub

Sub Activity_Resume
	pw.KeepAlive(False)
	pw.PartialLock
	
	lblStart.Visible = False
	lblTemp.Visible = True
	
	FirstListen
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	reloj.Enabled = False
		
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

Private Sub lblStart_Click
	StartActivity(StarWars)
	
	lblStart.Visible = False
	lblTemp.Visible = True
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
			'Log("Palabra Posteada: " & resultado)
			File.WriteString(File.DirInternal, "starwars.tit", resultado)
			
			lblStart.Visible = True
			lblTemp.Visible = False
		End If
	Else
		Log(job.ErrorMessage)
	End If
End Sub
