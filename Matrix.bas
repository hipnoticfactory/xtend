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
	Private lblText As Label
	Private pBase As B4XView
	
	'Letras
	Dim l1, l2, l3, l4, l5, l6, l7, l8, l9, l10 As String
	Dim l11, l12, l13, l14, l15, l16, l17, l18, l19, l20 As String
	Dim l21, l22, l23, l24 As String
	
	Private PalabraInicial As String
	
	Private pw As PhoneWakeState
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("mtrx")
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
			'Log("Palabra Posteada: " & resultado)
			CargarPalabra(resultado)
		End If
	Else
		Log(job.ErrorMessage)
	End If
End Sub

Sub CargarPalabra (Palabra As String)
	SecuenciarPalabra(Palabra.ToUpperCase)
	RellenarImg
	EstablecerFondo
End Sub

Sub SecuenciarPalabra (Palabra As String)
	Dim Longitud As Int = Palabra.Length
	
	l1 = ""
	l2 = ""
	l3 = ""
	l4 = ""
	l5 = ""
	
	l6 = ""
	l7 = ""
	l8 = ""
	l9 = ""
	l10 = ""
	
	l11 = ""
	l12 = ""
	l13 = ""
	l14 = ""
	l15 = ""
	
	l16 = ""
	l17 = ""
	l18 = ""
	l19 = ""
	l20 = ""
	
	l21 = ""
	l22 = ""
	l23 = ""
	l24 = ""
	
	
	For i = 1 To Longitud
		'Log(i & " , " & Palabra.SubString2(i -1, i))
		
		Select i
			Case 1
				l1 = Palabra.SubString2(i -1, i)
			Case 2
				l2 = Palabra.SubString2(i -1, i)
			Case 3
				l3 = Palabra.SubString2(i -1, i)
			Case 4
				l4 = Palabra.SubString2(i -1, i)
			Case 5
				l5 = Palabra.SubString2(i -1, i)
			Case 6
				l6 = Palabra.SubString2(i -1, i)
			Case 7
				l7 = Palabra.SubString2(i -1, i)
			Case 8
				l8 = Palabra.SubString2(i -1, i)
			Case 9
				l9 = Palabra.SubString2(i -1, i)
			Case 10
				l10 = Palabra.SubString2(i -1, i)
				
			Case 11
				l11 = Palabra.SubString2(i -1, i)
			Case 12
				l12 = Palabra.SubString2(i -1, i)
			Case 13
				l13 = Palabra.SubString2(i -1, i)
			Case 14
				l14 = Palabra.SubString2(i -1, i)
			Case 15
				l15 = Palabra.SubString2(i -1, i)
			Case 16
				l16 = Palabra.SubString2(i -1, i)
			Case 17
				l17 = Palabra.SubString2(i -1, i)
			Case 18
				l18 = Palabra.SubString2(i -1, i)
			Case 19
				l19 = Palabra.SubString2(i -1, i)
			Case 20
				l20 = Palabra.SubString2(i -1, i)
			
			Case 21
				l21 = Palabra.SubString2(i -1, i)
			Case 22
				l22 = Palabra.SubString2(i -1, i)
			Case 23
				l23 = Palabra.SubString2(i -1, i)
			Case 24
				l24 = Palabra.SubString2(i -1, i)
		End Select
	Next
End Sub

Sub RellenarImg
	lblText.Text = l1 & CRLF & l2 & CRLF & l3 & CRLF & l4 & CRLF & l5 & CRLF & l6 & CRLF & l7 & CRLF & l8 & CRLF & l9 & CRLF & l10 & _
	CRLF & l11 & CRLF & l12 & CRLF & l13 & CRLF & l14 & CRLF & l15 & CRLF & l16 & CRLF & l17 & CRLF & l18 & CRLF & l19 & CRLF & l20 & _
	CRLF & l21 & CRLF & l22 & CRLF & l23 & CRLF & l24
End Sub

Sub EstablecerFondo
	'Grabar imagen para fondo
	Dim pn As B4XView = pBase
	Dim bmp As Bitmap = pn.Snapshot 'use this as you want

	'this is to store the snapshot as a file
	'Grabar QR
	Dim Out As OutputStream
	Out = File.OpenOutput(File.DirInternal, "matrixph.png", False)
	bmp.WriteToStream(Out, 100, "PNG")
	Out.Close
	
	
	
	Dim bg As Bitmap = LoadBitmapResize(File.DirInternal, "matrixph.png", pBase.Width, pBase.Height, True)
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