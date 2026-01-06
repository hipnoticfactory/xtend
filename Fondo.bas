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
	Private hc As HttpJob
	Private UnsplashKey As String = "dXNPTPUsvIyJ3ZrczuB19wwCohoFAZLGc4PXHEDM6I8" ' <-- Pon aquí tu API Key
	
	Private reloj As Timer
End Sub

Sub Globals
'	Private txtPalabra As EditText
'	Private btnBuscar As Button
'	Private imgDescargada As ImageView
	
	Private palabrainicial As String
	
	Private pw As PhoneWakeState
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("fondo")
	
	If FirstTime Then
		hc.Initialize("hc", Me)
	End If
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

Sub Buscar (Palabra As String)
	If Palabra = "" Then
		MsgboxAsync("The word is blank.","Atention")
		Return
	End If

	Dim url As String = $"https://api.unsplash.com/search/photos?query=${Palabra}&client_id=${UnsplashKey}"$
	Dim job As HttpJob
	job.Initialize("buscarImagen", Me)
	job.Download(url)
	
	ProgressDialogShow("Searching...")
End Sub

Sub JobDone (Job As HttpJob)
	ProgressDialogHide
	If Job.Success Then
		If Job.JobName = "buscarImagen" Then
			Dim jp As JSONParser
			jp.Initialize(Job.GetString)
			Dim root As Map = jp.NextObject
			Dim results As List = root.Get("results")
			If results.Size > 0 Then
				Dim primeraImagen As Map = results.Get(0)
				Dim urls As Map = primeraImagen.Get("urls")
				Dim imagenUrl As String = urls.Get("regular")
                
				' Ahora descargamos la imagen
				Dim job2 As HttpJob
				job2.Initialize("descargarImagen", Me)
				job2.Download(imagenUrl)
			Else
				MsgboxAsync("No images found.","Error")
			End If
		Else If Job.JobName = "descargarImagen" Then
			'imgDescargada.Bitmap = Job.GetBitmap
			'EstablecerFondo(Job.GetBitmap)
			SetWallpaper(Job.GetBitmap, False, True)
			
		End If
	Else
		MsgboxAsync("Error: " & Job.ErrorMessage, "Error")
	End If
	Job.Release
End Sub

Private Sub SetWallpaper(bmpFondo As B4XBitmap, LockScreen As Boolean, HomeScreen As Boolean)
	Try
		Dim wallpaper As JavaObject
		Dim context As JavaObject
		context.InitializeContext
		wallpaper = wallpaper.InitializeStatic("android.app.WallpaperManager").RunMethod("getInstance", Array(context))
		Dim flags As Int = 0
		If LockScreen Then flags = Bit.Or(flags, 2)
		If HomeScreen Then flags = Bit.Or(flags, 1)
		wallpaper.RunMethod("setBitmap", Array(bmpFondo, Null, True, flags))
	
		MostrarEscritorio
		Activity.Finish
	Catch
		ToastMessageShow("Error", True)
	End Try
End Sub

Sub FirstListen
	Dim job2 As HttpJob
	
	job2.Initialize("", Me)
	
	job2.Download("https://11z.co/_w/" & Help.RegresarID & "/selection")
	
	wait for (job2) JobDone(job2 As HttpJob)
	If job2.Success Then
		Dim response As String = job2.GetString
		Log(response)
		
		Dim indiceInicio As Int
		Dim indiceFin As Int
		Dim resultado As String
		
		indiceInicio = response.IndexOf("value")
		indiceFin = response.IndexOf("receiveCount")
		
		resultado = response.SubString2(indiceInicio + 8, indiceFin - 3)
		
		palabrainicial = resultado
		
		Escucha
	Else
		Log(job2.ErrorMessage)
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
		
		If resultado = palabrainicial Then
			Escucha
		Else
			Log("Palabra Posteada: " & resultado)
			Buscar (resultado)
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