object fAsigDep: TfAsigDep
  Left = 378
  Top = 259
  BorderStyle = bsDialog
  Caption = 'Asignaci'#243'n de Depositos'
  ClientHeight = 225
  ClientWidth = 664
  Color = 10207162
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object dtgDetOfi: TwwDBGrid
    Left = 8
    Top = 3
    Width = 269
    Height = 214
    DisableThemesInTitle = False
    Selected.Strings = (
      'NUMORDPAG'#9'5'#9'Ord'#233'n~De Pago'
      'CANTIDAD'#9'5'#9'N'#176'~De~Asociados'
      'MONTO'#9'12'#9'Total(S/.)'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    OnRowChanged = dtgDetOfiRowChanged
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsPadre
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
    ParentFont = False
    TabOrder = 0
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 3
    TitleButtons = False
  end
  object pDatos: TPanel
    Left = 280
    Top = 4
    Width = 383
    Height = 214
    TabOrder = 1
    object Shape3: TShape
      Left = 205
      Top = 8
      Width = 172
      Height = 37
    end
    object Shape2: TShape
      Left = 5
      Top = 8
      Width = 108
      Height = 37
    end
    object Shape1: TShape
      Left = 5
      Top = 48
      Width = 372
      Height = 48
    end
    object lblOrdPag: TLabel
      Left = 8
      Top = 74
      Width = 89
      Height = 17
      AutoSize = False
      Caption = 'lblOrdPag'
      Color = clBtnHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object lblCantidad: TLabel
      Left = 128
      Top = 74
      Width = 77
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = '0'
      Color = clBtnHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object lblImporte: TLabel
      Left = 272
      Top = 74
      Width = 88
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = '0'
      Color = clBtnHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label2: TLabel
      Left = 8
      Top = 58
      Width = 72
      Height = 13
      Caption = 'Ord'#233'n de Pago'
      Color = clBtnHighlight
      ParentColor = False
    end
    object Label3: TLabel
      Left = 126
      Top = 58
      Width = 79
      Height = 13
      Alignment = taRightJustify
      Caption = 'N'#176' de Asociados'
      Color = clBtnHighlight
      ParentColor = False
    end
    object Label4: TLabel
      Left = 295
      Top = 58
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Monto S/.  '
      Color = clBtnHighlight
      ParentColor = False
    end
    object Label1: TLabel
      Left = 9
      Top = 101
      Width = 42
      Height = 13
      Caption = 'Cajero(a)'
    end
    object lblFecAsig: TLabel
      Left = 7
      Top = 25
      Width = 89
      Height = 17
      AutoSize = False
      Color = clBtnHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label5: TLabel
      Left = 8
      Top = 10
      Width = 85
      Height = 13
      Caption = 'Fecha Asignaci'#243'n'
      Color = clBtnHighlight
      ParentColor = False
    end
    object lblNroOficio: TLabel
      Left = 207
      Top = 24
      Width = 161
      Height = 17
      AutoSize = False
      Caption = 'lblNroOficio'
      Color = clBtnHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label6: TLabel
      Left = 211
      Top = 9
      Width = 82
      Height = 13
      Caption = 'N'#250'mero de Oficio'
      Color = clBtnHighlight
      ParentColor = False
    end
    object BitSave: TfcShapeBtn
      Left = 170
      Top = 153
      Width = 92
      Height = 26
      Cursor = crHandPoint
      Hint = 'Grabar'
      Caption = 'Grabar'
      Color = clBtnFace
      DitherColor = clWhite
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeColors.BtnFocus = clNavy
      ShadeStyle = fbsHighlight
      ShowHint = True
      TabOrder = 0
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = BitSaveClick
    end
    object DBLUsuarios: TwwDBLookupCombo
      Left = 7
      Top = 116
      Width = 94
      Height = 24
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Courier New'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'USUARIO'#9'15'#9'Usuarios'
        'USERNOM'#9'25'#9'Descripci'#243'n'#9'F')
      LookupTable = DM1.cdsQry2
      LookupField = 'USUARIO'
      Options = [loColLines, loRowLines, loTitles]
      ParentFont = False
      TabOrder = 1
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLUsuariosChange
    end
    object Panel1: TPanel
      Left = 103
      Top = 116
      Width = 276
      Height = 24
      Enabled = False
      TabOrder = 2
      object EdtUsuNom: TEdit
        Left = 3
        Top = 1
        Width = 269
        Height = 21
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Courier'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
    end
    object Btnrevierte: TfcShapeBtn
      Left = 7
      Top = 153
      Width = 138
      Height = 26
      Cursor = crHandPoint
      Hint = 'Grabar'
      Caption = 'Revertir asignaci'#243'n'
      Color = clBtnFace
      DitherColor = clWhite
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        3333333777333777FF3333993333339993333377FF3333377FF3399993333339
        993337777FF3333377F3393999333333993337F777FF333337FF993399933333
        399377F3777FF333377F993339993333399377F33777FF33377F993333999333
        399377F333777FF3377F993333399933399377F3333777FF377F993333339993
        399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
        99333773FF3333777733339993333339933333773FFFFFF77333333999999999
        3333333777333777333333333999993333333333377777333333}
      NumGlyphs = 2
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeColors.BtnFocus = clNavy
      ShadeStyle = fbsHighlight
      ShowHint = True
      TabOrder = 3
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = BtnrevierteClick
    end
    object z2bbtnSalir: TfcShapeBtn
      Left = 288
      Top = 153
      Width = 90
      Height = 26
      Cursor = crHandPoint
      Hint = 'Salir'
      Caption = 'Salir'
      Color = clBtnFace
      DitherColor = clWhite
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00388888888877
        F7F787F8888888888333333F00004444400888FFF444448888888888F333FF8F
        000033334D5007FFF4333388888888883338888F0000333345D50FFFF4333333
        338F888F3338F33F000033334D5D0FFFF43333333388788F3338F33F00003333
        45D50FEFE4333333338F878F3338F33F000033334D5D0FFFF43333333388788F
        3338F33F0000333345D50FEFE4333333338F878F3338F33F000033334D5D0FFF
        F43333333388788F3338F33F0000333345D50FEFE4333333338F878F3338F33F
        000033334D5D0EFEF43333333388788F3338F33F0000333345D50FEFE4333333
        338F878F3338F33F000033334D5D0EFEF43333333388788F3338F33F00003333
        4444444444333333338F8F8FFFF8F33F00003333333333333333333333888888
        8888333F00003333330000003333333333333FFFFFF3333F00003333330AAAA0
        333333333333888888F3333F00003333330000003333333333338FFFF8F3333F
        0000}
      NumGlyphs = 2
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeStyle = fbsHighlight
      ShowHint = True
      TabOrder = 4
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = z2bbtnSalirClick
    end
  end
end
