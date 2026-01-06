B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=13.1
@EndOfDesignText@
Sub Class_Globals
	Private Root As B4XView 'ignore
	Private xui As XUI 'ignore
	
	Private ivPreview As ImageView
	
	Dim VerGaleriaFotos As ContentChooser
	
	Dim pBase As Panel
	Dim sv1 As ScrollView
	
	
	Private lsb1 As Label
	Private lsb2 As Label
	Private lsb3 As Label
	Private lsb4 As Label
	Private lsb5 As Label
	Private lsb6 As Label
	Private lsb7 As Label
	
	Private sb1 As B4XSeekBar
	Private sb2 As B4XSeekBar
	Private sb3 As B4XSeekBar
	Private sb4 As B4XSeekBar
	Private sb5 As B4XSeekBar
	Private sb6 As B4XSeekBar
	Private sb7 As B4XSeekBar
	
	Private Dialog As B4XDialog
	Private Base As B4XView
	
	Private ColorTemplate As B4XColorTemplate
	 
	Private bColorBase As SwiftButton
	Private bColorIcon As SwiftButton
End Sub

'You can add more parameters here.
Public Sub Initialize As Object
	Return Me
End Sub

'This event will be called once, before the page becomes visible.
Private Sub B4XPage_Created (Root1 As B4XView)
	Root = Root1
	Root.LoadLayout("ajustesicon")
	'don't use %y in your code! Use Root.Height instead.
	B4XPages.SetTitle(Me, "")
	
	
	sv1.Panel.LoadLayout("basesglitch")
	sv1.Panel.Height = pBase.Height
	
	Base = Root
	Dialog.Initialize (Base)
	Dialog.Title = "Icon Glitch Settings"
	
	VerGaleriaFotos.Initialize("EventoGaleriaFotos")
	ColorTemplate.Initialize
	
	Cargar
End Sub

Private Sub bPreset_Click
	Restore
End Sub

Sub Guardar	
	If File.Exists(Help.Ruta, "Step1.cfg") Then
		File.Delete(Help.Ruta, "Step1.cfg")
	End If
	
	File.WriteString(Help.Ruta, "Step1.cfg", lsb1.Text)
	
	If File.Exists(Help.Ruta, "Step2.cfg") Then
		File.Delete(Help.Ruta, "Step2.cfg")
	End If
	
	File.WriteString(Help.Ruta, "Step2.cfg", lsb2.Text)
	
	If File.Exists(Help.Ruta, "Step3.cfg") Then
		File.Delete(Help.Ruta, "Step3.cfg")
	End If
	
	File.WriteString(Help.Ruta, "Step3.cfg", lsb3.Text)
	
	If File.Exists(Help.Ruta, "Step4.cfg") Then
		File.Delete(Help.Ruta, "Step4.cfg")
	End If
	
	File.WriteString(Help.Ruta, "Step4.cfg", lsb4.Text)
	
	If File.Exists(Help.Ruta, "Step5.cfg") Then
		File.Delete(Help.Ruta, "Step5.cfg")
	End If
	
	File.WriteString(Help.Ruta, "Step5.cfg", lsb5.Text)
	
	If File.Exists(Help.Ruta, "Step6.cfg") Then
		File.Delete(Help.Ruta, "Step6.cfg")
	End If
	
	File.WriteString(Help.Ruta, "Step6.cfg", lsb6.Text)
	
	If File.Exists(Help.Ruta, "Step7.cfg") Then
		File.Delete(Help.Ruta, "Step7.cfg")
	End If
	
	File.WriteString(Help.Ruta, "Step7.cfg", lsb7.Text)	
	
	'ToastMessageShow("Changes saved successfully.", True)
End Sub

Sub Restore
	lsb1.Text = "3"
	lsb2.Text = "3"
	lsb3.Text = "6"
	lsb4.Text = "15"
	lsb5.Text = "10"
	lsb6.Text = "20"
	lsb7.Text = "15"
	
	sb1.Value = lsb1.Text
	sb2.Value = lsb2.Text
	sb3.Value = lsb3.Text
	sb4.Value = lsb4.Text
	sb5.Value = lsb5.Text
	sb6.Value = lsb6.Text
	sb7.Value = lsb7.Text
	
	Guardar
End Sub

Sub Cargar
	If File.Exists(Help.Ruta, "Step1.cfg") Then
		lsb1.Text = File.ReadString(Help.Ruta, "Step1.cfg")
		sb1.Value = lsb1.Text
	End If
	
	If File.Exists(Help.Ruta, "Step2.cfg") Then
		lsb2.Text = File.ReadString(Help.Ruta, "Step2.cfg")
		sb2.Value = lsb2.Text
	End If
	
	If File.Exists(Help.Ruta, "Step3.cfg") Then
		lsb3.Text = File.ReadString(Help.Ruta, "Step3.cfg")
		sb3.Value = lsb3.Text
	End If
	
	If File.Exists(Help.Ruta, "Step4.cfg") Then
		lsb4.Text = File.ReadString(Help.Ruta, "Step4.cfg")
		sb4.Value = lsb4.Text
	End If
	
	If File.Exists(Help.Ruta, "Step5.cfg") Then
		lsb5.Text = File.ReadString(Help.Ruta, "Step5.cfg")
		sb5.Value = lsb5.Text
	End If
	
	If File.Exists(Help.Ruta, "Step6.cfg") Then
		lsb6.Text = File.ReadString(Help.Ruta, "Step6.cfg")
		sb6.Value = lsb6.Text
	End If
	
	If File.Exists(Help.Ruta, "Step7.cfg") Then
		lsb7.Text = File.ReadString(Help.Ruta, "Step7.cfg")
		sb7.Value = lsb7.Text
	End If
	
	
	If File.Exists(Help.Ruta, "coloricon.cfg") Then
		Dim clrTemp As String
		clrTemp = File.ReadString(Help.Ruta, "coloricon.cfg")
		bColorIcon.SetColors(clrTemp, Colors.Green)
	End If
	
	If File.Exists(Help.Ruta, "colorbasegl.cfg") Then
		Dim clrTemp As String
		clrTemp = File.ReadString(Help.Ruta, "colorbasegl.cfg")
		bColorBase.SetColors(clrTemp, Colors.Green)
	End If
		
		
	If File.Exists(File.DirInternal, "wall.jpg") Then
		ivPreview.Bitmap = LoadBitmap(File.DirInternal, "wall.jpg")
	End If
End Sub

Private Sub bFondo_Click
	VerGaleriaFotos.Show("image/ *jpeg","Seleccione Imagen")
End Sub

Sub EventoGaleriaFotos_Result (Success As Boolean, Dir As String, FileName As String)
	If Success = False Then Return '
	
	Try
		File.Copy (Dir, FileName, Help.Ruta, "wall.jpg")
		
		ivPreview.Bitmap = LoadBitmap(Help.Ruta, "wall.jpg")
	Catch
		Log("Error al copiar imagen cogida de la galeria")
	End Try
End Sub

'You can see the list of page related events in the B4XPagesManager object. The event name is B4XPage.

Private Sub sb7_ValueChanged (Value As Int)
	lsb7.Text = Value
	Guardar
End Sub

Private Sub sb6_ValueChanged (Value As Int)
	lsb6.Text = Value
	Guardar
End Sub

Private Sub sb5_ValueChanged (Value As Int)
	lsb5.Text = Value
	Guardar
End Sub

Private Sub sb4_ValueChanged (Value As Int)
	lsb4.Text = Value
	Guardar
End Sub

Private Sub sb3_ValueChanged (Value As Int)
	lsb3.Text = Value
	Guardar
End Sub

Private Sub sb2_ValueChanged (Value As Int)
	lsb2.Text = Value
	Guardar
End Sub

Private Sub sb1_ValueChanged (Value As Int)
	lsb1.Text = Value
	Guardar
End Sub

Private Sub bColorIcon_Click
	Wait For (Dialog.ShowTemplate(ColorTemplate, "OK", "", "CANCEL")) Complete (Result As Int)
	If Result = xui.DialogResponse_Positive Then
		Log("Color: " & ColorTemplate.SelectedColor)
		
		File.WriteString(File.DirInternal, "coloricon.cfg", ColorTemplate.SelectedColor)
		
		bColorIcon.SetColors(ColorTemplate.SelectedColor, Colors.Green)
	End If
End Sub

Private Sub bColorBase_Click
	Wait For (Dialog.ShowTemplate(ColorTemplate, "OK", "", "CANCEL")) Complete (Result As Int)
	If Result = xui.DialogResponse_Positive Then
		Log("Color: " & ColorTemplate.SelectedColor)
		
		File.WriteString(File.DirInternal, "colorbasegl.cfg", ColorTemplate.SelectedColor)
		
		bColorBase.SetColors(ColorTemplate.SelectedColor, Colors.Green)
	End If
End Sub