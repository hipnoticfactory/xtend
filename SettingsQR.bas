B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=13.1
@EndOfDesignText@
Sub Class_Globals
	Private Root As B4XView 'ignore
	Private xui As XUI 'ignore
	
	Dim VerGaleriaFotos As ContentChooser
	
	Private bFondo As SwiftButton
	Private ivFondo As ImageView
End Sub

'You can add more parameters here.
Public Sub Initialize As Object
	Return Me
End Sub

'This event will be called once, before the page becomes visible.
Private Sub B4XPage_Created (Root1 As B4XView)
	Root = Root1
	Root.LoadLayout("ajustesqr")
	'don't use %y in your code! Use Root.Height instead.
	B4XPages.SetTitle(Me, "")
	
	VerGaleriaFotos.Initialize("EventoGaleriaFotos")
	
	Cargar
End Sub

Sub Cargar
	If File.Exists(File.DirInternal, "qrfondo.jpg") Then
		ivFondo.Bitmap = LoadBitmap(File.DirInternal, "qrfondo.jpg")
	End If
End Sub

Private Sub bFondo_Click
	VerGaleriaFotos.Show("image/ *jpeg","Seleccione Imagen")
End Sub

Sub EventoGaleriaFotos_Result (Success As Boolean, Dir As String, FileName As String)
	If Success = False Then Return '
	
	Try
		File.Copy (Dir, FileName, Help.Ruta, "qrfondo.jpg")
		ivFondo.Bitmap = LoadBitmap(Help.Ruta, "qrfondo.jpg")
	Catch
		Log("Error al copiar imagen elegida de la galeria")
	End Try
End Sub
