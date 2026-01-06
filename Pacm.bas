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
	Dim DeltaTime As Float

	Dim GameState As Byte
	Dim GameState_STARTING As Byte = 0
	Dim GameState_RUNNING As Byte = 1
	Dim GameState_WAITING As Byte = 2
	Dim GameState_GAMEOVER As Byte = 3

	Dim Direction_NONE As Byte = -1
	Dim Direction_LEFT As Byte = 0
	Dim Direction_RIGHT As Byte = 1
	Dim Direction_TOP As Byte = 2
	Dim Direction_BOTTOM As Byte = 3

	Dim Mode_CHASE As Byte = 0
	Dim Mode_SCATTER As Byte = 1
	Dim Mode_FRIGHTENED As Byte = 2
	Dim Mode_RETURN As Byte = 3

	Dim Maze As clsMaze
	Dim PacDroid As clsDroid
	Dim Ghosts(4) As clsGhost
	Dim ScaredGhost As lgScn2DSpriteDrawable
	Dim GhostSpeed As Int
End Sub

Sub Globals
	Dim lGdx As LibGDX
	Dim GL As lgGL
	Dim Atlas As lgTextureAtlas
	Dim NormalFont, BigFont As lgBitmapFont
	Dim Interpolator As lgMathInterpolation
	Dim Accel_Threshold As Float = 0.3
	Dim Score, HighScore As Int
	Dim Lives, Level, ToEat As Int
	Dim LifeRegion As lgTextureAtlasRegion
	Dim FrightenedDuration As Float

	Dim Stage As lgScn2DStage
	Dim Table As lgScn2DTable
	Dim Actions As lgScn2DActions
	Dim lblScore, lblHighScore As lgScn2DLabel
	Dim grpMain As lgScn2DGroup
	Dim tblLives As lgScn2DTable
	Dim lblTitle, lblSubtitle As lgScn2DLabel
	Dim lblExtraPoints(4) As lgScn2DLabel

	Dim musIntro As lgMusic
	Dim musNextLevel As lgMusic
	Dim sndDeath As lgSound
End Sub
#End Region

#Region Activity
Sub Activity_Create(FirstTime As Boolean)
	Dim Config As lgConfiguration

	'Enables the accelerometer
	Config.useAccelerometer = True

	'Disables the compass
	Config.useCompass = False

	'Forces the device to stay on
	Config.useWakelock = True

	'Limits the number of simultaneous sounds
	Config.maxSimultaneousSounds = 4

	'Creates the libGDX surface
	lGdx.Initialize2(Config, "LG")
End Sub

Sub Activity_Resume
	'Informs libGDX of Resume events
	If lGdx.IsInitialized Then lGdx.Resume
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	'Informs libGDX of Pause events
	If lGdx.IsInitialized Then lGdx.Pause
End Sub
#End Region

Sub LG_Create
	'Initializes the stage
	Stage.Initialize("")

	'Adds a capture listener to the stage
	Dim IL As lgScn2DInputListener
	IL.Initialize("ST")
	Stage.AddCaptureListener(IL)

	'Creates the main table
	Table.Initialize("")
	Table.FillParent = True
	Stage.AddActor(Table)

	'Generates a BitmapFont from the Emulogic font file
	Dim FG As lgFontGenerator
	NormalFont = FG.CreateFont("font/emulogic.ttf", lGdx.Graphics.Width * 0.038, "HighScore0123456789 Tutnas")
	BigFont = FG.CreateFont("font/emulogic.ttf", lGdx.Graphics.Width * 0.09, "PACDROI NEXTLVGMY?")

	'Creates the score label
	Dim lblStyle As lgScn2DLabelStyle
	lblStyle.Initialize(NormalFont, NormalFont.Color.WHITE)
	lblScore.Initialize("Score" & CRLF & "000000", lblStyle, "")
	Table.AddActor(lblScore).AlignLeft

	'Creates the highscore label
	lblHighScore.Initialize("High Score" & CRLF & "000000", lblStyle, "")
	Table.AddActor(lblHighScore).AlignRight.ExpandX = 1
	Table.NewRow

	'Loads the mazes and initializes the map renderer
	Maze.Initialize(lGdx.Graphics.Width, lGdx.Graphics.Height, lblScore.TextBounds.Height * 2, Stage.SpriteBatch)

	'Creates the group that contains the maze and the moving actors
	grpMain.Initialize("Main")
	grpMain.Height = Maze.TileSize * Maze.MapHeight
	grpMain.Width = Maze.TileSize * Maze.MapWidth
	Dim MainCell As lgScn2DTableCell = Table.AddCell
	MainCell.Actor = grpMain
	MainCell.Colspan = 2
	MainCell.Expand
	Table.NewRow

	'Creates the table showing the lives
	tblLives.Initialize("")
	tblLives.AddCell.Height = lblScore.TextBounds.Height
	Dim LivesCell As lgScn2DTableCell = Table.AddCell
	LivesCell.Colspan = 2
	LivesCell.Actor = tblLives

	'Loads the texture atlas
	Atlas.InitializeWithFile("atlas/sprites.pack")

	'Sets a linear filter for anti-aliasing
	Dim AtlasTex As lgTexture = Atlas.GetAllTextures.Get(0)
	AtlasTex.SetFilter(AtlasTex.FILTER_Linear, AtlasTex.FILTER_Linear)

	'Gets a texture region for the lives
	LifeRegion = Atlas.FindRegion2("right", 1)

	'Creates an animated actor for the droid
	PacDroid.Initialize(Atlas)

	'Creates an image actor for each ghost
	For i = 0 To Ghosts.Length - 1
		Dim sprGhost As lgSprite = Atlas.CreateSprite("ghost" & i)
		sprGhost.SetSize(sprGhost.Width * PacDroid.Actor.ScaleX, sprGhost.Height * PacDroid.Actor.ScaleY)
		Ghosts(i).Initialize(sprGhost, i)
	Next

	'Sets the coordinates of the ghost target in Scatter mode
	Ghosts(0).SetScatterTarget(1, 1)
	Ghosts(1).SetScatterTarget(1, Maze.MapHeight - 2)
	Ghosts(2).SetScatterTarget(Maze.MapWidth - 2, 1)
	Ghosts(3).SetScatterTarget(Maze.MapWidth - 2, Maze.MapHeight - 2)

	'Creates the scared ghost drawable
	ScaredGhost.Initialize2(Atlas.CreateSprite("ghost_scared"))
	ScaredGhost.Sprite.SetSize(ScaredGhost.Sprite.Width * PacDroid.Actor.ScaleX, _
	                           ScaredGhost.Sprite.Height * PacDroid.Actor.ScaleY)

	'Creates the labels to show extra points
	For i = 0 To Ghosts.Length - 1
		lblExtraPoints(i).Initialize("", lblStyle, "")
		lblExtraPoints(i).AutoPack = True
	Next

	'Creates a big title and its subtitle
	Dim lblTitleStyle As lgScn2DLabelStyle
	lblTitleStyle.Initialize(BigFont, BigFont.Color.YELLOW)
	lblTitle.Initialize("PAC XTEND", lblTitleStyle, "")
	lblTitle.X = lGdx.Graphics.Width
	lblTitle.Y = lGdx.Graphics.Height / 2 - lblTitle.TextBounds.Height + 12dip
	lblTitle.AutoPack = True
	Stage.AddActor(lblTitle)
	lblSubtitle.Initialize("Touch the screen to start", lblStyle, "")
	lblSubtitle.X = (lGdx.Graphics.Width - lblSubtitle.TextBounds.Width) / 2
	lblSubtitle.Y = lblTitle.Y - lblSubtitle.TextBounds.Height - 9dip
	lblSubtitle.Visible = False
	Stage.AddActor(lblSubtitle)

	'Animates the title
	Dim CenterX As Int = (lGdx.Graphics.Width - lblTitle.TextBounds.Width) / 2
	Dim Animation As lgScn2DAction = Actions.Sequence2( _
		        Actions.MoveTo3(CenterX, lblTitle.Y, 0.7, Interpolator.swingOut), _
		        Actions.AddActionToActor(Actions.Show, lblSubtitle))
	lblTitle.AddAction(Animation)

	'Loads the audio files
	musIntro.Initialize("audio/intro.ogg", "")
	sndDeath.Initialize("audio/death.ogg")
	musNextLevel.Initialize("audio/nextlevel.ogg", "")

	'Starts playing the intro music
	musIntro.Play

	'The game is paused until the screen is touched
	GameState = GameState_STARTING
End Sub

Sub LG_Resize(Width As Int, Height As Int)
	'Sets the stage viewport
	Stage.SetViewport(Width, Height, True)
End Sub

Sub LG_Render
	'Clears the screen
	GL.glClearColor(0, 0, 0, 1)
	GL.glClear(GL.GL10_COLOR_BUFFER_BIT)

	'Memorizes the time span since the last frame (with a maximum of 50ms, i.e. 20fps)
	DeltaTime = Min(lGdx.Graphics.DeltaTime, 0.05)

	'If the game is running...
	If GameState = GameState_RUNNING Then
		LG_Update
	End If

	'Applies the actions to actors
	Stage.Act

	'Draws the actors
	Stage.Draw
End Sub

Sub LG_Update
	'Checks whether there's a change of direction
	Dim NewX As Float = lGdx.Input.AccelerometerX
	Dim NewY As Float = lGdx.Input.AccelerometerY
	If Abs(NewX) > Abs(NewY) Then
		If NewX <= -Accel_Threshold Then
			PacDroid.DirectionX = Direction_RIGHT
		Else If NewX >= Accel_Threshold Then
			PacDroid.DirectionX = Direction_LEFT
		End If
	Else
		If NewY >= Accel_Threshold Then
			PacDroid.DirectionY = Direction_BOTTOM
		Else If NewY <= -Accel_Threshold Then
			PacDroid.DirectionY = Direction_TOP
		End If
	End If

	'Moves the droid
	PacDroid.HorizontalMove
	PacDroid.VerticalMove

	'Checks the current tile
	Dim TileX As Int = Maze.FromPixelToTile_X(PacDroid.Actor.X)
	Dim TileY As Int = Maze.FromPixelToTile_Y(PacDroid.Actor.Y)
	Dim Tile As lgMapStaticTiledMapTile = Maze.GetTile(TileX, TileY)
	If Tile = Maze.RefTeleportTile Then
		'Teleporter: the droid is moved to the other side of the tunnel
		If TileX < Maze.MapWidth / 2 Then
			PacDroid.Actor.X = Maze.FromTileToPixel_X(TileX + 26)
		Else
			PacDroid.Actor.X = Maze.FromTileToPixel_X(TileX - 26)
		End If
	Else If Tile = Maze.RefFoodTile Then
		'Food dot: the droid earns points
		Maze.CurrentLayer.GetCell(TileX, TileY).Tile = Maze.RefEmptyTile
		Score_Add(5)
		If IsLevelCompleted Then
			NextLevel
			Return
		End If
	Else If Tile = Maze.RefEnergizerTile Then
		'Smartphone energizer: the droid earns points and can eat ghosts
		Maze.CurrentLayer.GetCell(TileX, TileY).Tile = Maze.RefEmptyTile
		Score_Add(50)
		If IsLevelCompleted Then
			NextLevel
			Return
		End If

		'The ghosts flee
		For i = 0 To Ghosts.Length - 1
			If Ghosts(i).Mode <> Mode_RETURN Then
				Ghosts(i).ChangeMode(Mode_FRIGHTENED)
			End If
		Next
	End If

	'If the droid collides with a ghost...
	Dim CollidGhost As Int = CollideWithGhost
	If CollidGhost > -1 Then
		'If the ghost can be eaten...
		If Ghosts(CollidGhost).Mode = Mode_FRIGHTENED Then
			'The ghost returns to the house
			Ghosts(CollidGhost).ChangeMode(Mode_RETURN)

			'The player gets extra points
			Score_Add(200)

			'Shows the earned points
			lblExtraPoints(CollidGhost).Text = "200"
			lblExtraPoints(CollidGhost).X = Ghosts(CollidGhost).Actor.X
			lblExtraPoints(CollidGhost).Y = Ghosts(CollidGhost).Actor.Y + Maze.TileSize
			lblExtraPoints(CollidGhost).AddAction(Actions.Sequence2( _
			                            Actions.MoveBy2(0, Maze.TileSize * 1.5, 1), Actions.RemoveActor))
			grpMain.AddActor(lblExtraPoints(CollidGhost))
		Else If Ghosts(CollidGhost).Mode <> Mode_RETURN Then
			'The droid has been caught -> the game is paused
			GameState = GameState_WAITING

			'Animates the droid death then moves the actors back to their starting position
			PacDroid.Actor.AddAction(Actions.Sequence2( _
			                         Actions.ScaleTo2(0, 0, 1), Actions.CallSub("Actors_Reset", Null)))

			'Plays the death sound
			sndDeath.Play

			'Decreases the number of lives
			Lives_Decrease

			'Game over?
			If Lives < 0 Then
				GameOver
				Return
			End If
		End If
	End If

	'Moves the ghosts
	For i = 0 To Ghosts.Length - 1
		'Updates the time spent in the current mode
		Ghosts(i).ModeTime = Ghosts(i).ModeTime + DeltaTime

		'Moves the ghost according to the current mode then handles any mode change
		Select Ghosts(i).Mode
			Case Mode_CHASE
				If Not(Ghosts(i).Actor.Visible) Then
					'Forces the visibility after a blinking in Frightened mode
					Ghosts(i).Actor.Visible = True
				End If
				Ghosts(i).MoveInChaseMode

				'Changes to Scatter mode after 20 seconds
				If Ghosts(i).ScatterCount > 0 And Ghosts(i).ModeTime > 20 Then
					Ghosts(i).ScatterCount = Ghosts(i).ScatterCount - 1
					Ghosts(i).ChangeMode(Mode_SCATTER)
				End If
			Case Mode_SCATTER
				If Not(Ghosts(i).Actor.Visible) Then
					'Forces the visibility after a blinking in Frightened mode
					Ghosts(i).Actor.Visible = True
				End If
				Ghosts(i).MoveInScatterMode

				'Changes to Chase mode after 7 seconds
				If Ghosts(i).ModeTime > 7 Then
					Ghosts(i).ChangeMode(Mode_CHASE)
				End If
			Case Mode_FRIGHTENED
				Ghosts(i).MoveInFrightenedMode

				'Reverts to the previous mode after a few seconds
				If Ghosts(i).ModeTime > FrightenedDuration Then
					Ghosts(i).ChangeMode(Ghosts(i).PreviousMode)
				Else If Ghosts(i).ModeTime > FrightenedDuration - 1.5 Then
					'Starts blinking
					If Not(Ghosts(i).Actor.HasActions) Then
						Dim BlinkSequence As lgScn2DAction = Actions.Forever(Actions.Sequence4( _
						               Actions.Hide, Actions.Delay(0.04), Actions.Show, Actions.Delay(0.04)))
						Ghosts(i).Actor.AddAction(BlinkSequence)
					End If
				End If
			Case Mode_RETURN
				If Not(Ghosts(i).Actor.Visible) Then
					'Forces the visibility after a blinking in Frightened mode
					Ghosts(i).Actor.Visible = True
				End If
				Ghosts(i).MoveInReturnMode

				'If the ghost is back in the house, it reverts to the previous mode
				Dim TileX As Int = Maze.FromPixelToTile_X(Ghosts(i).Actor.X)
				Dim TileY As Int = Maze.FromPixelToTile_Y(Ghosts(i).Actor.Y)
				Dim CurrentTile As lgMapStaticTiledMapTile = Maze.GetTile(TileX, TileY)
				If CurrentTile = Maze.RefHouseTile Then
					Ghosts(i).ChangeMode(Ghosts(i).PreviousMode)
				End If
		End Select
	Next
End Sub

Sub CollideWithGhost As Int
	'Computes the distance between the droid and the ghosts to know whether they are colliding
	Dim PosDroid As lgMathVector2
	PosDroid.Set(PacDroid.Actor.X, PacDroid.Actor.Y)
	Dim CollisionDistance As Float = Maze.TileSize * Maze.TileSize
	For i = 0 To Ghosts.Length - 1
		Dim PosGhost As lgMathVector2
		PosGhost.Set(Ghosts(i).Actor.X, Ghosts(i).Actor.Y)
		If PosDroid.Dst2(PosGhost) < CollisionDistance Then
			Return i
		End If
	Next
	Return -1
End Sub

Sub ST_TouchDown(Event As lgScn2DInputEvent, X As Float, Y As Float, Pointer As Int)
	If GameState = GameState_GAMEOVER Then
		'Reloads the mazes
		Maze.Reload

		'Plays the intro music
		musIntro.Play

		'Restarts the game
		GameState = GameState_STARTING
	End If
	If GameState = GameState_STARTING Then
		'Removes the title
		lblTitle.remove
		lblSubtitle.remove

		'Initializes the score
		Score_Update(0)

		'Initializes the droid data
		PacDroid.Reset
		PacDroid.Speed = Maze.TileSize * 4

		'Places the droid in the maze
		Level = 0
		Maze.SelectLayer(Level)
		PacDroid.Actor.X = Maze.FromTileToPixel_X(Maze.CurrentLayer.Properties.Get("startX"))
		PacDroid.Actor.Y = Maze.FromTileToPixel_InvertedY(Maze.CurrentLayer.Properties.Get("startY"))
		ToEat = Maze.CurrentLayer.Properties.Get("goal")

		'Creates 3 lives
		Lives = 0
		For i = 1 To 3
			Lives_Increase
		Next

		'Adds the droid to the main group
		If Not(PacDroid.Actor.HasParent) Then
			grpMain.AddActor(PacDroid.Actor)
		End If

		'Initializes the ghosts data
		For i = 0 To Ghosts.Length - 1
			Ghosts(i).ResetMode
			Ghosts(i).ResetTarget
		Next
		GhostSpeed = PacDroid.Speed / 1.5
		FrightenedDuration = 7 'seconds

		'Places the ghosts near the house door
		Dim TileDoorX As Int = Maze.CurrentLayer.Properties.Get("doorX")
		Dim TileDoorY As Int = Maze.CurrentLayer.Properties.Get("doorY")
		Ghosts(0).Actor.X = Maze.FromTileToPixel_X(TileDoorX - 2)
		Ghosts(0).Actor.Y = Maze.FromTileToPixel_InvertedY(TileDoorY + 2)
		Ghosts(1).Actor.X = Maze.FromTileToPixel_X(TileDoorX)
		Ghosts(1).Actor.Y = Maze.FromTileToPixel_InvertedY(TileDoorY + 3)
		Ghosts(2).Actor.X = Maze.FromTileToPixel_X(TileDoorX + 2)
		Ghosts(2).Actor.Y = Maze.FromTileToPixel_InvertedY(TileDoorY + 2)
		Ghosts(3).Actor.X = Maze.FromTileToPixel_X(TileDoorX + 1)
		Ghosts(3).Actor.Y = Maze.FromTileToPixel_InvertedY(TileDoorY - 1)

		'Adds the ghosts to the main group
		For i = 0 To Ghosts.Length - 1
			If Not(Ghosts(i).Actor.HasParent) Then
				grpMain.AddActor(Ghosts(i).Actor)
			End If
		Next

		'Starts the game
		GameState = GameState_RUNNING
	Else If GameState = GameState_WAITING Then
		'Removes the title
		lblTitle.remove
		lblSubtitle.remove

		'Continues the game
		GameState = GameState_RUNNING
	End If
End Sub

Sub Score_Update(NewScore As Int)
	'Updates the score and the high score
	Score = NewScore
	lblScore.Text = "Score" & CRLF & NumberFormat2(Score, 6, 0, 0, False)
	If Score > HighScore Then
		HighScore = Score
		lblHighScore.Text = "High Score" & CRLF & NumberFormat2(HighScore, 6, 0, 0, False)
	End If
End Sub

Sub Score_Add(Points As Int)
	Score_Update(Score + Points)
End Sub

Sub Lives_UpdateTable
	tblLives.ClearChildren
	tblLives.AddCell.Height = lblScore.TextBounds.Height
	For i = 1 To Lives
		Dim Image As lgScn2DImage
		Image.Initialize3(LifeRegion, "")
		tblLives.AddActor(Image).SpaceRight = 5dip
	Next
End Sub

Sub Lives_Decrease
	'-1 life
	Lives = Lives - 1
	Lives_UpdateTable
End Sub

Sub Lives_Increase
	'+1 life
	Lives = Lives + 1
	Lives_UpdateTable
End Sub

Sub IsLevelCompleted As Boolean
	'Decreases the "ToEat" counter
	ToEat = ToEat - 1

	'Are all food dots eaten?
	Return (ToEat <= 0)
End Sub

Sub NextLevel
	'Pauses the game
	GameState = GameState_WAITING

	'Plays the music
	musNextLevel.Play

	'Displays "Next Level"
	lblTitle.Text = "NEXT LEVEL"
	lblTitle.X = (lGdx.Graphics.Width - lblTitle.TextBounds.Width) / 2
	Stage.AddActor(lblTitle)

	'Sets the new level and the new goal
	Level = Level + 1
	If Level Mod 3 = 0 Then
		'New cycle of levels -> extra-life!
		Lives_Increase
		Maze.Reload
	End If
	If Level Mod 6 = 0 Then
		'Special level!
		Maze.SelectLayer(3)
	Else
		Maze.SelectLayer(Level Mod 3)
	End If
	ToEat = Maze.CurrentLayer.Properties.Get("goal")

	'Adds points
	Score_Add(Level * 500)

	'Reinitializes the ghost data
	For i = 0 To Ghosts.Length - 1
		Ghosts(i).ResetMode
		Ghosts(i).ResetTarget
	Next

	'Increases the speed to increase the difficulty (moving precisely the droid will be harder)
	PacDroid.Speed = PacDroid.Speed * 1.1
	GhostSpeed = PacDroid.Speed / 1.5

	'Reduces the duration of the Frightened mode
	FrightenedDuration = FrightenedDuration - 0.5

	'Moves the actors to their starting position
	Actors_Reset(Null)
End Sub

Sub GameOver
	'Changes the game state
	GameState = GameState_GAMEOVER

	'Displays "Game over" with an animation
	lblTitle.Text = "GAME OVER"
	lblTitle.X = (lGdx.Graphics.Width - lblTitle.TextBounds.Width) / 2
	lblTitle.Y = lGdx.Graphics.Height
	Dim FinalY As Int = lGdx.Graphics.Height / 2 - lblTitle.TextBounds.Height + 12dip
	Dim Action As lgScn2DAction = Actions.MoveTo3(lblTitle.X, FinalY, 0.7, Interpolator.swingOut)
	lblTitle.AddAction(Action)
	Stage.AddActor(lblTitle)
End Sub

Sub Actors_Reset(Param As Object)
	'Back to the starting position
	If Lives < 0 Then Return
	PacDroid.Actor.X = Maze.FromTileToPixel_X(Maze.CurrentLayer.Properties.Get("startX"))
	PacDroid.Actor.Y = Maze.FromTileToPixel_InvertedY(Maze.CurrentLayer.Properties.Get("startY"))
	Dim TileDoorX As Int = Maze.CurrentLayer.Properties.Get("doorX")
	Dim TileDoorY As Int = Maze.CurrentLayer.Properties.Get("doorY")
	Ghosts(0).Actor.X = Maze.FromTileToPixel_X(TileDoorX - 2)
	Ghosts(0).Actor.Y = Maze.FromTileToPixel_InvertedY(TileDoorY + 2)
	Ghosts(1).Actor.X = Maze.FromTileToPixel_X(TileDoorX)
	Ghosts(1).Actor.Y = Maze.FromTileToPixel_InvertedY(TileDoorY + 3)
	Ghosts(2).Actor.X = Maze.FromTileToPixel_X(TileDoorX + 2)
	Ghosts(2).Actor.Y = Maze.FromTileToPixel_InvertedY(TileDoorY + 2)
	Ghosts(3).Actor.X = Maze.FromTileToPixel_X(TileDoorX + 1)
	Ghosts(3).Actor.Y = Maze.FromTileToPixel_InvertedY(TileDoorY - 1)

	'Back to the Scatter or Chase mode
	For i = 0 To Ghosts.Length - 1
		If Ghosts(i).ScatterCount > 0 Then
			Ghosts(i).ChangeMode(Mode_SCATTER)
		Else
			Ghosts(i).ChangeMode(Mode_CHASE)
		End If
		Ghosts(i).ResetTarget
	Next

	'Resets the droid animation and direction
	PacDroid.Reset

	'Displays "Ready? Touch the screen to start"
	If Not(lblTitle.HasParent) Then
		lblTitle.Text = "READY ?"
		lblTitle.X = (lGdx.Graphics.Width - lblTitle.TextBounds.Width) / 2
		Stage.AddActor(lblTitle)
	End If
	Stage.AddActor(lblSubtitle)
End Sub

Sub Main_Draw(SpriteBatch As lgSpriteBatch, ParentAlpha As Float)
	'Draws the maze
	SpriteBatch.DisableBlending
	SpriteBatch.SetColorRGBA(1, 1, 1, 1)
	Maze.Draw(Stage.Camera)
	SpriteBatch.EnableBlending
End Sub

Sub LG_Pause
End Sub

Sub LG_Resume
End Sub

Sub LG_Dispose
	'Disposes all resources
	Atlas.dispose
	BigFont.dispose
	NormalFont.dispose
	Maze.Dispose
	musIntro.dispose
	musNextLevel.dispose
	sndDeath.dispose
	Stage.dispose
End Sub
