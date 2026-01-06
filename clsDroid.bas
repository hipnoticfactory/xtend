Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=3.2
@EndOfDesignText@
'Class module
Sub Class_Globals
	Dim Actor As lgScn2DActor
	Private Anim As lgAnimation
	Private argRightAnim(2), argLeftAnim(2) As lgTextureAtlasRegion
	Private argDownAnim(2), argUpAnim(2) As lgTextureAtlasRegion
	Private FrameDuration As Float = 0.3
	Private StateTime As Float
	Dim DirectionX, DirectionY As Byte
	Dim Speed As Int
End Sub

'Initializes the droid instance
Public Sub Initialize(Atlas As lgTextureAtlas)
	Actor.Initialize("PacDroid")
	argRightAnim = Atlas.FindRegions2("right")
	argDownAnim = Atlas.FindRegions2("down")
	For i = 0 To 1
		argLeftAnim(i).Initialize(argRightAnim(i))
		argLeftAnim(i).Flip(True, False)
		argUpAnim(i).Initialize(argDownAnim(i))
		argUpAnim(i).Flip(False, True)
	Next
	Actor.ScaleX = Pacm.Maze.TileSize / argRightAnim(0).OriginalWidth * 2
	Actor.ScaleY = Pacm.Maze.TileSize / argRightAnim(0).OriginalHeight * 2
	Actor.OriginX = argRightAnim(0).OriginalWidth / 2
	Actor.OriginY = argRightAnim(0).OriginalHeight / 2
End Sub

'Resets the droid data
Public Sub Reset
	Anim.Initialize(FrameDuration, argRightAnim)
	StateTime = 0
	DirectionX = Pacm.Direction_NONE
	DirectionY = Pacm.Direction_NONE
	Actor.ScaleX = Pacm.Maze.TileSize / argRightAnim(0).OriginalWidth * 2
	Actor.ScaleY = Pacm.Maze.TileSize / argRightAnim(0).OriginalHeight * 2
End Sub

'Moves horizontally the droid
Public Sub HorizontalMove
	If DirectionX = Pacm.Direction_RIGHT Then
		Dim Limit As Int = NextMove(Pacm.Maze.TileSize, 0)
		If Actor.X = Limit Then
			DirectionX = Pacm.Direction_NONE
		Else
			If Anim.GetKeyFrame(0) <> argRightAnim(0) Then
				Anim.Initialize(FrameDuration, argRightAnim)
			End If
			Actor.X = Min(Actor.X + Speed * Pacm.DeltaTime, Limit)
		End If
	Else If DirectionX = Pacm.Direction_LEFT Then
		Dim Limit As Int = NextMove(-Pacm.Maze.TileSize, 0)
		If Actor.X = Limit Then
			DirectionX = Pacm.Direction_NONE
		Else
			If Anim.GetKeyFrame(0) <> argLeftAnim(0) Then
				Anim.Initialize(FrameDuration, argLeftAnim)
			End If
			Actor.X = Max(Actor.X - Speed * Pacm.DeltaTime, Limit)
		End If
	End If
End Sub

'Moves vertically the droid
Public Sub VerticalMove
	If DirectionY = Pacm.Direction_TOP Then
		Dim Limit As Int = NextMove(0, Pacm.Maze.TileSize)
		If Actor.Y = Limit Then
			DirectionY = Pacm.Direction_NONE
		Else
			If Anim.GetKeyFrame(0) <> argUpAnim(0) Then
				Anim.Initialize(FrameDuration, argUpAnim)
			End If
			Actor.Y = Min(Actor.Y + Speed * Pacm.DeltaTime, Limit)
		End If
	Else If DirectionY = Pacm.Direction_BOTTOM Then
		Dim Limit As Int = NextMove(0, -Pacm.Maze.TileSize)
		If Actor.Y = Limit Then
			DirectionY = Pacm.Direction_NONE
		Else
			If Anim.GetKeyFrame(0) <> argDownAnim(0) Then
				Anim.Initialize(FrameDuration, argDownAnim)
			End If
			Actor.Y = Max(Actor.Y - Speed * Pacm.DeltaTime, Limit)
		End If
	End If
End Sub

Private Sub NextMove(DeltaX As Int, DeltaY As Int) As Int
	'Checks whether the droid can move to the next tile
	Dim NextTileX As Int = Pacm.Maze.FromPixelToTile_X(Actor.X + DeltaX)
	Dim NextTileY As Int = Pacm.Maze.FromPixelToTile_Y(Actor.Y + DeltaY)
	Dim Tile As lgMapStaticTiledMapTile = Pacm.Maze.GetTile(NextTileX, NextTileY)
	If Pacm.Maze.CanMoveTo(Tile) Then
		'Returns the next tile position
		If DeltaX <> 0 Then
			Return Pacm.Maze.FromTileToPixel_X(NextTileX)
		Else If DeltaY <> 0 Then
			Return Pacm.Maze.FromTileToPixel_Y(NextTileY)
		End If
	Else
		'Returns the current tile position
		If DeltaX <> 0 Then
			Return Pacm.Maze.FromTileToPixel_X(Pacm.Maze.FromPixelToTile_X(Actor.X))
		Else If DeltaY <> 0 Then
			Return Pacm.Maze.FromTileToPixel_Y(Pacm.Maze.FromPixelToTile_Y(Actor.Y))
		End If
	End If
	Return 0
End Sub

Private Sub PacDroid_Draw(SpriteBatch As lgSpriteBatch, ParentAlpha As Float)
	'Animates the droid
	Dim Frame As lgTextureAtlasRegion = Anim.GetKeyFrame2(StateTime, True)
	StateTime = StateTime + Pacm.DeltaTime
	SpriteBatch.SetColorRGBA(1, 1, 1, ParentAlpha)
	SpriteBatch.DrawRegion3(Frame, _
	                        Actor.X + (Frame.OffsetX * Actor.ScaleX) - Actor.OriginX + Pacm.Maze.TileSize, _
	                        Actor.Y + (Frame.OffsetY * Actor.ScaleY) - Actor.OriginY + Pacm.Maze.TileSize, _
	                        Actor.OriginX, Actor.OriginY, Frame.RegionWidth, Frame.RegionHeight, _
	                        Actor.ScaleX, Actor.ScaleY, 0)
End Sub
