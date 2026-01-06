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
	Private ImageView1, Imageview3 As ImageView
	Dim messageQR As String

	Dim err As String
	Dim mask_pattern As Int
	
	Dim rsie As RSImageEffects
	Dim rsip As RSImageProcessing
	Dim b As Bitmap

	Private ImageView2 As ImageView

	Dim shape As String
	
	Dim bmp As Bitmap
	Private ivRes As ImageView
	Private pnlQr As B4XView
	Private pnlScreen As Panel
	Private pnlMask As B4XView
	
	Dim pw As PhoneWakeState
	
	Private PalabraInicial As String
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("qrpredict")
	
	bmp.Initialize(File.DirAssets,"icono.png")
   
	Imageview3.Color = Colors.Transparent
	Imageview3.Bitmap = bmp
   
   
	rsip.Initialize
   	
	
	'DrawQRCode
End Sub

Sub Activity_Resume
	pw.KeepAlive(True)
	pw.PartialLock
	
	FirstListen
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

Sub CrearQR (Frase As String)
	messageQR = Frase
	
	shape = "s"
	mask_pattern = 3
	err = "H"
	
	QRcode.Draw_QR_Code(messageQR,err,mask_pattern,Colors.White,Colors.Black,shape)    'Pass the message, the error level, the masking pattern, the background color, and the foreground/pixel color

	b = LoadBitmap(File.DirInternal, "QRcode.png")                       'Load the created png file into ImageView1
	b = rsip.createScaledBitmap(b, 445, 445, False)                                    'createScaledBitmap seems to produce a better compressed image
	ImageView1.Bitmap = rsie.RoundCorner(b, 15)                                        'round bitmap corners

	ImageView1.Visible = True
	
	
	pnlScreen.SetBackgroundImage(LoadBitmapResize(File.DirInternal, "qrfondo.jpg", 100%x, 100%y, True)).Gravity = Gravity.FILL
	
	
	Dim v As B4XView = pnlQr
	Dim bmp As Bitmap = v.Snapshot 'use this as you want

	'this is to store the snapshot as a file
	'Grabar QR
	Dim Out As OutputStream
	Out = File.OpenOutput(File.DirInternal, "qrimag.png", False)
	bmp.WriteToStream(Out, 100, "PNG")
	Out.Close
	
	ivRes.Bitmap = LoadBitmap(File.DirInternal, "qrimag.png")
	
	'Grabar imagen para fondo
	Dim pn As B4XView = pnlScreen
	Dim bmp As Bitmap = pn.Snapshot 'use this as you want

	'this is to store the snapshot as a file
	'Grabar QR
	Dim Out As OutputStream
	Out = File.OpenOutput(File.DirInternal, "qrfondo.png", False)
	bmp.WriteToStream(Out, 100, "PNG")
	Out.Close
	
	
	
	Dim bg As Bitmap = LoadBitmapResize(File.DirInternal, "qrfondo.png", pnlMask.Width, pnlMask.Height, True)
	'pnlMask.SetBitmap(bg)
	
	SetWallpaper(bg, True, False)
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

Sub MostrarEscritorio
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
	
	Dim i As Intent
	i.Initialize(i.ACTION_MAIN, "")
	i.AddCategory("android.intent.category.HOME")
	i.Flags = 0x10000000
	StartActivity(i)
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
			
			Dim Frase As String
			
			If resultado.Contains(" ") Then
				Frase = resultado.Replace(" ", "+")
			Else
				Frase = resultado
			End If
			
			Frase = "https://www.google.com/search?q=" & Frase
			
			CrearQR(Frase)
		End If
	Else
		Log(job.ErrorMessage)
	End If
End Sub