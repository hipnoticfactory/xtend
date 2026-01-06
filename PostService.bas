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
	Post
End Sub

Sub Service_Destroy

End Sub

Sub Post
	Dim dirweb As String = "https://11z.co/_w/" & Help.RegresarID & "/selection"
	
	Dim job As HttpJob


	Dim value As String =  $"{"value":""$ & Help.postWord & $""}"$
	
	job.Initialize("", Me)
        
	job.PostString(dirweb, value)
	job.GetRequest.SetContentType("body/raw")
	job.GetRequest.SetContentType("application/json")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		Dim pv As PhoneVibrate
		pv.Vibrate(1500)
		
		StopService(Me)
	Else
		Log(job.ErrorMessage)
		StopService(Me)
	End If
End Sub