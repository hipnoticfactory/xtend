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
	Private frontCamera As Boolean = False
	Private SearchForBarcodes As Boolean
	Private LastPreview As Long
	Private IntervalBetweenPreviewsMs As Int = 750
	Dim ocrdetector As JavaObject
	
	Private RequiredAspect As Double = 0.75
End Sub

Sub Globals
	Private Panel1 As Panel
	Private camEx As CameraExClass
	Dim operational As Boolean
	
	Dim pw As PhoneWakeState
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("ocrpeek")
	If FirstTime Then
		CreateOCRDetector
	End If
	
	If ocrdetector.IsInitialized Then
		InitializeCamera
	Else
		MsgboxAsync("You need to give permission to access the camera.", "Error")
		Activity.Finish
	End If
End Sub

Sub Activity_Resume
	InitializeCamera
	
	pw.KeepAlive(True)
	pw.PartialLock
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	If camEx.IsInitialized Then
		camEx.Release
	End If
	
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

Private Sub CreateOCRDetector As JavaObject
	Dim ctxt As JavaObject
	ctxt.InitializeContext
	Dim builder As JavaObject
	builder.InitializeNewInstance("com/google/android/gms/vision/text/TextRecognizer.Builder".Replace("/", "."), Array(ctxt))
	Dim textClass As String = "com/google/android/gms/vision/text/Text".Replace("/", ".")
	Dim textStatic As JavaObject
	textStatic.InitializeStatic(textClass)
	Dim ocrdetector As JavaObject = builder.RunMethod("build", Null)
	operational = ocrdetector.RunMethod("isOperational", Null)
	If operational = True Then
		Return(ocrdetector)
	Else
		Return(Null)
	End If
End Sub

Sub Camera1_Preview (data() As Byte)
	If SearchForBarcodes Then
		If DateTime.Now > LastPreview + IntervalBetweenPreviewsMs Then
			Dim frameBuilder As JavaObject
			Dim bb As JavaObject
			bb = bb.InitializeStatic("java.nio.ByteBuffer").RunMethod("wrap", Array(data))
			frameBuilder.InitializeNewInstance("com/google/android/gms/vision/Frame.Builder".Replace("/", "."), Null)
			If frameBuilder.IsInitialized = False Then
				SearchForBarcodes = False
				Return
			End If
			
			Dim cs As CameraSize = camEx.GetPreviewSize
			frameBuilder.RunMethod("setImageData", Array(bb, cs.Width, cs.Height,  17))
			Dim frame As JavaObject = frameBuilder.RunMethod("build", Null)
			If frame = Null Or frame.IsInitialized = False Then
				SearchForBarcodes = False
				Return
			End If

			Dim rotation As Int = camEx.PreviewOrientation
			Dim newrotation As Int
			'      .setRotation(metadata.getRotation())
			Select rotation
				Case 0
					newrotation = 0
				Case 180
					newrotation = 2
				Case 90
					newrotation = 1
				Case 270
					newrotation = 3
			End Select
			
			If newrotation <> 0 Then
				frameBuilder.RunMethod("setRotation",Array(newrotation))          ' 3 = 270
			End If

			Dim SparseArray As JavaObject = ocrdetector.RunMethod("detect", Array(frame))
			If SparseArray = Null Or SparseArray.IsInitialized = False Then
				SearchForBarcodes = False
				Return
			End If
			
			LastPreview = DateTime.Now

			Dim Matches As Int = SparseArray.RunMethod("size", Null)
			Dim sb As StringBuilder
			sb.Initialize

			If Matches > 0 Then
				SearchForBarcodes = False
			End If
			
			For i = 0 To Matches - 1
				Dim textBlock As JavaObject = SparseArray.RunMethod("valueAt", Array(i))
				
				Dim textlines As List = textBlock.RunMethod("getComponents",Null)
				Dim leftlist As List
				leftlist.Initialize
					
				For Each l As JavaObject In textlines
					Dim line As String = l.RunMethod("getValue",Null)
					Dim bb As JavaObject = l.runmethod("getBoundingBox", Null)
					leftlist.Add( bb.GetField("left"))
					If sb.Length > 0 Then
						sb.Append(CRLF)
					End If
					sb.Append( line )
				Next
			Next
			
			LogColor(sb.ToString, Colors.Magenta)
			'	MsgboxAsync(sb.ToString, "OCR Text to Clipboard")
			
			Dim PalabraRes As String = sb.ToString
			
			If PalabraRes = "" Or PalabraRes = " " Then
				'Dim pv As PhoneVibrate
				'pv.Vibrate(500)
				Return
			Else
				'Dim pv As PhoneVibrate
				'pv.Vibrate(1500)
				
				PalabraRes = PalabraRes.ToLowerCase
				
				Dim primerLetra As String = PalabraRes.CharAt(0)
		
				primerLetra = primerLetra.ToUpperCase
		
				PalabraRes = PalabraRes.SubString(1)
				PalabraRes = primerLetra & PalabraRes
				
				Publicar(PalabraRes)
			End If			
		End If
	End If
End Sub

Private Sub InitializeCamera
	Help.rp.CheckAndRequest(Help.rp.PERMISSION_CAMERA)
	Wait For Activity_PermissionResult (Permission As String, Result As Boolean)
	If Result Then
		camEx.Initialize(Panel1, frontCamera, Me, "Camera1")
		frontCamera = camEx.Front
	End If
End Sub

Sub Camera1_Ready (Success As Boolean)
	If Success Then
		Dim Previews() As CameraSize =  camEx.GetSupportedPreviewSizes
		Dim Pictures() As CameraSize = camEx.GetSupportedPicturesSizes
		For i = 0 To Previews.Length
			If Previews(i).Aspect = RequiredAspect Then
				camEx.SetPreviewSize(Previews(i).Width, Previews(i).Height)
				Exit
			End If
		Next
		For i = 0 To Pictures.Length
			If Pictures(i).Aspect = RequiredAspect Then
				camEx.SetPictureSize(Pictures(i).Width, Pictures(i).Height)
				Exit
			End If
		Next
		camEx.SetJpegQuality(90)
		camEx.SetContinuousAutoFocus
		camEx.CommitParameters
		camEx.StartPreview
	Else
		MsgboxAsync("Cannot open camera.", "Error")
	End If
End Sub

Sub Activity_KeyPress (KeyCode As Int) As Boolean
	If KeyCode = 24 Or KeyCode = 25 Then
		camEx.StartPreview
		SearchForBarcodes = True
		Return True
	Else
		Return False
	End If
End Sub

Private Sub Panel1_Click
	camEx.StartPreview
	SearchForBarcodes = True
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
		
		MostrarEscritorio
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
	
	Activity.Finish
End Sub
