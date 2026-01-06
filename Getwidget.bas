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
	
	Private orientation As PhoneOrientation
End Sub

Sub Activity_Create(FirstTime As Boolean)
	'Inmersivo
	Activity_WindowFocusChanged(True)
	orientation.StartListening("orientation")
	Dim lv As LayoutValues = GetRealSize
	Dim jo As JavaObject = Activity
	jo.RunMethod("setBottom", Array(lv.Height))
	jo.RunMethod("setRight", Array(lv.Width))
	Activity.Height = lv.Height
	Activity.Width = lv.Width
	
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
			Log("Word: " & resultado)
			
			CallSubDelayed2("Noticon", "CambiarTexto", resultado)
			MostrarEscritorio			
		End If
	Else
		Log(job.ErrorMessage)
	End If
End Sub

Sub MostrarEscritorio
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
	
	Dim i As Intent
	i.Initialize(i.ACTION_MAIN, "")
	i.AddCategory("android.intent.category.HOME")
	i.Flags = 0x10000000
	StartActivity(i)
End Sub

#Region Inmersivo
Sub GetRealSize As LayoutValues
	Dim lv As LayoutValues
	Dim p As Phone
	If p.SdkVersion >= 17 Then
		Dim ctxt As JavaObject
		ctxt.InitializeContext
		Dim display As JavaObject = ctxt.RunMethodJO("getSystemService", Array("window")).RunMethod("getDefaultDisplay", Null)
		Dim point As JavaObject
		point.InitializeNewInstance("android.graphics.Point", Null)
		display.RunMethod("getRealSize", Array(point))
		lv.Width = point.GetField("x")
		lv.Height = point.GetField("y")
		
		'''Add android:windowLayoutInDisplayCutoutMode = never in manifest if you don't want to use notch area
		'''Add android:windowLayoutInDisplayCutoutMode = shortEdges in manifest if you want to use notch area
		Dim r As Rect
		r.Initialize(0,0,0,0)
		Dim WindowVisibleDisplayFrame As JavaObject = ctxt.RunMethodJO("getWindow", Null)
		WindowVisibleDisplayFrame = WindowVisibleDisplayFrame.RunMethodJO("getDecorView", Null)
		WindowVisibleDisplayFrame = WindowVisibleDisplayFrame.RunMethodJO("getWindowVisibleDisplayFrame",Array(r))
		
		If GetDeviceLayoutValues.Width > GetDeviceLayoutValues.Height Then
			lv.Width = lv.Width - r.left
		Else
			lv.Height = lv.Height - r.top
		End If
	Else
		lv.Width = 100%x
		lv.Height = 100%y
	End If
	lv.Scale = 100dip / 100
	Return lv
End Sub

Sub Activity_WindowFocusChanged(HasFocus As Boolean)
	If HasFocus Then
		Try
			Dim jo As JavaObject = Activity
			Sleep(300)
			jo.RunMethod("setSystemUiVisibility", Array As Object(5894)) '3846 - non-sticky
		Catch
			'Log(LastException) 'This can cause another error
		End Try 'ignore
		
	End If
End Sub
#End Region