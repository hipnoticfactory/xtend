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
	Private eText As B4XView
	Private ivGoogle As ImageView
	Private lSearch As Label
	Private ivGoogleSearch As ImageView
	
	Private im As IME
	
	Dim pw As PhoneWakeState
	
	Private Redireccion As String
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("webviews")
	
	eText.Color = Colors.White
	
	im.Initialize("IME")
	
	If File.Exists(Help.Ruta, "redirect.usr") Then
		Redireccion = File.ReadString(Help.Ruta, "redirect.usr")
	End If
End Sub

Sub Activity_Resume
	pw.KeepAlive(True)
	pw.PartialLock
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

Private Sub lSearch_Click
	lSearch.Visible = False
	ivGoogleSearch.Visible = True
	ivGoogle.Visible = False
	eText.Visible = True
	
	im.ShowKeyboard(eText)
End Sub

Private Sub eText_EnterPressed
	If eText.Text = "" Then
		Return
	Else
		Publicar (eText.Text)
	End If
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
		
		Private Browser As Intent
		Browser.Initialize(Browser.ACTION_VIEW, "https://www.google.com/search?q=" & Redireccion)
		StartActivity(Browser)
	Else
		Log(job.ErrorMessage)
	End If
End Sub