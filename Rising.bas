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
	Private xui As XUI
	
	Private reloj As Timer
	
	Dim Timer1 As Timer
	Dim Frame As Int
End Sub

Sub Globals
	Private PalabraInicial As String
	Private ivGift As ImageView
	
	Private ValorCarta As String
	
	Dim pw As PhoneWakeState
	
	Private pConfirmacion As Panel
	
	Dim gif As GifDecoder
	
	Dim bloqueado As Boolean = False
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("risingsam")
	
	Dim bp As Bitmap
	bp.InitializeSample(File.DirAssets, "adeck.jpg", 100%x, 100%y)
	ivGift.SetBackgroundImage(bp)
	ivGift.Gravity = Gravity.FILL
	
	Timer1.Initialize("Timer1", 0)
End Sub

Sub Activity_Resume
	If Timer1.IsInitialized = False Then
		Timer1.Initialize("Timer1", 0)
	End If
	
	pw.KeepAlive(True)
	pw.PartialLock
	
	FirstListen
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
	
	pConfirmacion.Visible = False
	bloqueado = False
	
	Timer1.Enabled = False
End Sub

Sub CartaElegida (Carta As String)
	Dim Palo As String
	Dim Valor As String
	Dim Original As String
	
	Original = Carta.ToLowerCase
	
	If Original.Contains("diamante") Or Original.Contains("diamantes") Or Original.Contains("diamond") Or Original.Contains("diamonds")  Or Original.Contains("ouros")  Or Original.Contains("ouro") Then
		Palo = "d"
	Else If Original.Contains("trebol") Or Original.Contains("treboles") Or Original.Contains("tréboles") Or Original.Contains("clubs") Or Original.Contains("club") Or Original.Contains("treból")  Or Original.Contains("paus") Then
		Palo = "t"
	Else If Original.Contains("corazon") Or Original.Contains("corazón") Or Original.Contains("corazones") Or Original.Contains("heart")  Or Original.Contains("hearts") Or Original.Contains("copas") Or Original.Contains("copa") Then
		Palo = "c"
	Else If Original.Contains("espadas") Or Original.Contains("espada") Or Original.Contains("picas") Or Original.Contains("pica")  Or Original.Contains("spades") Or Original.Contains("spade") Then
		Palo = "e"
	Else
		Palo = "-"
	End If
		
	
	If Original.Contains("q") Or Original.Contains("queen") Or Original.Contains("reyna") Or Original.Contains("reina") Or Original.Contains("quina")  Or Original.Contains("dama") Then
		Valor = "12"
	Else If Original.Contains("k") Or Original.Contains("king") Or Original.Contains("rey")  Or Original.Contains("rei") Then
		Valor = "13"
	Else If Original.Contains("j") Or Original.Contains("jack") Or Original.Contains("jota") Or Original.Contains("joto")  Or Original.Contains("valete") Then
		Valor = "11"
	Else If Original.Contains("10") Or Original.Contains("ten") Or Original.Contains("diez") Or Original.Contains("dez")  Then
		Valor = "10"
	Else If Original.Contains("9") Or Original.Contains("nine") Or Original.Contains("nueve") Or Original.Contains("nove")  Then
		Valor = "9"
	Else If Original.Contains("8") Or Original.Contains("eight") Or Original.Contains("ocho") Or Original.Contains("oito")  Then
		Valor = "8"
	Else If Original.Contains("7") Or Original.Contains("seven") Or Original.Contains("siete") Or Original.Contains("sete") Then
		Valor = "7"
	Else If Original.Contains("6") Or Original.Contains("six") Or Original.Contains("seis") Then
		Valor = "6"
	Else If Original.Contains("5") Or Original.Contains("five") Or Original.Contains("cinco") Then
		Valor = "5"
	Else If Original.Contains("4") Or Original.Contains("four") Or Original.Contains("cuatro") Or Original.Contains("quatro") Then
		Valor = "4"
	Else If Original.Contains("3") Or Original.Contains("three") Or Original.Contains("tres") Or Original.Contains("três") Then
		Valor = "3"
	Else If Original.Contains("2") Or Original.Contains("two") Or Original.Contains("dos") Or Original.Contains("dois") Then
		Valor = "2"
	Else If Original.Contains("as") Or Original.Contains("ace") Or Original.Contains("aces")  Or Original.Contains("ás") Then
		Valor = "1"
		If Original.Contains("as") And Original.IndexOf("as") > 5 Then 'For spades in Spanish
			Valor = "-"
		End If
	Else
		Valor = "-"
	End If

	EstablecerCarta(Valor & Palo)
End Sub

Sub EstablecerCarta (Valor As String)
	If Valor.Contains("-") Then
		Log("Valor Equivocado")
		Return
	End If
	
	ValorCarta = Valor
	
	pConfirmacion.Visible = True
	
	'IniciarMovimiento
End Sub

Sub IniciarMovimiento
	gif.DisposeFrames
	gif.Load(File.DirAssets, "a" & ValorCarta & ".gif")
	'ToastMessageShow(gif.FrameCount & " frames", True)
	Frame = 0
	Timer1.Interval = gif.Delay(Frame)
	ivGift.Bitmap = gif.Frame(Frame)
	ivGift.Gravity = Gravity.FILL
	Timer1.Enabled = True
'	gif.SaveFrame(0, File.DirRootExternal, "frame0.png", "P", 85)
'	gif.SaveFrame(0, File.DirRootExternal, "frame0.jpg", "J", 85)
End Sub

Sub Timer1_Tick
	Timer1.Enabled = False
	Frame = Frame + 1
	If Frame >= gif.FrameCount Then
		
		Timer1.Enabled = False
		Return
	End If
	Timer1.Interval = gif.Delay(Frame)
	ivGift.Bitmap = gif.Frame(Frame)
	Timer1.Enabled = True
End Sub

Sub Activity_KeyPress (KeyCode As Int) As Boolean
	Log(KeyCode)
	
	If KeyCode = 24 Or KeyCode = 25 And bloqueado = False Then
		If pConfirmacion.Visible Then
			'pConfirmacion.Visible = False
			bloqueado = True
			LanzarMovimiento
		End If
		Return True
	End If
	
	Return False
End Sub

Sub LanzarMovimiento
	Sleep(5000)
	pConfirmacion.Visible = False
	bloqueado = False
	Sleep(500)
	IniciarMovimiento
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
			CartaElegida(resultado)
		End If
	Else
		Log(job.ErrorMessage)
	End If
End Sub

Sub ivCard_Click
	
End Sub