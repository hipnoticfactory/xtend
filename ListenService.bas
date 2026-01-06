B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Service
Version=13.1
@EndOfDesignText@
#Region  Service Attributes 
	#StartAtBoot: False
	
#End Region

Sub Process_Globals
	
End Sub

Sub Service_Create

End Sub

Sub Service_Start (StartingIntent As Intent)
	'Service.StopAutomaticForeground 'Call this when the background task completes (if there is one)
	FirstListen
End Sub

Sub Service_Destroy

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
		
		Help.actualWord = resultado
		
		If Help.ListenStep = 1 Then
			CallSubDelayed(Help.ActualModule, "FirstWordResponse")
		Else
			CallSubDelayed(Help.ActualModule, "SecondWordResponse")			
		End If		
		
		StopService(Me)
	Else
		Log(job.ErrorMessage)
		Help.actualWord = ""
		
		If Help.ListenStep = 1 Then
			CallSubDelayed(Help.ActualModule, "FirstWordResponse")
		Else
			CallSubDelayed(Help.ActualModule, "SecondWordResponse")
		End If
		
		StopService(Me)
	End If
End Sub