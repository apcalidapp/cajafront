object fMaxSaldoCierre: TfMaxSaldoCierre
  Left = 463
  Top = 254
  BorderStyle = bsDialog
  Caption = 'Saldo m'#225'ximo para cierre de caja'
  ClientHeight = 482
  ClientWidth = 729
  Color = 13165023
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 489
    Top = 14
    Width = 36
    Height = 13
    Caption = 'Buscar:'
  end
  object dtgMontoMax: TwwDBGrid
    Left = 3
    Top = 42
    Width = 718
    Height = 399
    Cursor = crHandPoint
    DisableThemesInTitle = False
    Selected.Strings = (
      'DESCRIPCION'#9'45'#9'Clasificaci'#243'n'
      'MAXMTOEFE'#9'17'#9'Monto Maximo'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = False
    DataSource = DM1.dsQry6
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Times New Roman'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 0
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnDblClick = dtgMontoMaxDblClick
  end
  object pnlMaxMto: TPanel
    Left = 29
    Top = 139
    Width = 433
    Height = 126
    Color = 10207162
    TabOrder = 1
    Visible = False
    object Label1: TLabel
      Left = 267
      Top = 24
      Width = 107
      Height = 16
      Caption = 'Saldo m'#225'ximo: '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblTit: TLabel
      Left = 8
      Top = 24
      Width = 170
      Height = 16
      Caption = 'Orig'#233'n de Operaciones: '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitClose: TfcShapeBtn
      Left = 332
      Top = 91
      Width = 91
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
      TabOrder = 0
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = BitCloseClick
    end
    object StaticText2: TStaticText
      Left = 2
      Top = 1
      Width = 430
      Height = 23
      AutoSize = False
      Caption = 'Saldo m'#225'ximo'
      Color = 8404992
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object Panel1: TPanel
      Left = 265
      Top = 43
      Width = 160
      Height = 34
      TabOrder = 2
      object dbeValor: TwwDBEdit
        Left = 3
        Top = 3
        Width = 154
        Height = 27
        BorderStyle = bsNone
        Color = 14024703
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        Frame.Enabled = True
        Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 0
        UnboundDataType = wwDefault
        UnboundAlignment = taRightJustify
        WantReturns = False
        WordWrap = False
        OnExit = dbeValorExit
        OnKeyPress = dbeValorKeyPress
      end
    end
    object bGrabar: TfcShapeBtn
      Left = 236
      Top = 91
      Width = 91
      Height = 26
      Cursor = crHandPoint
      Hint = 'Grabar'
      Caption = 'Grabar'
      Color = clBtnFace
      DitherColor = clWhite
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
      TabOrder = 3
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = bGrabarClick
    end
    object pnlOfiDes: TPanel
      Left = 58
      Top = 44
      Width = 197
      Height = 30
      Caption = 'Panel1'
      Enabled = False
      TabOrder = 4
      object EdtOfiDes: TEdit
        Left = 3
        Top = 3
        Width = 190
        Height = 25
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -15
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
    end
    object DBLkOfiDes: TwwDBLookupCombo
      Left = 8
      Top = 45
      Width = 48
      Height = 25
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -15
      Font.Name = 'Courier New'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'OFDESID'#9'2'#9'Codigo'#9'F'
        'OFDESNOM'#9'25'#9'Descripci'#243'n'#9'F')
      LookupTable = DM1.cdsOfDes
      LookupField = 'OFDESID'
      Options = [loColLines, loRowLines]
      ParentFont = False
      TabOrder = 5
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLkOfiDesChange
      OnExit = DBLkOfiDesExit
    end
  end
  object bNuevo: TfcShapeBtn
    Left = 8
    Top = 7
    Width = 89
    Height = 26
    Cursor = crHandPoint
    Hint = 'Nuevo'
    Caption = 'Nuevo'
    Color = clBtnFace
    DitherColor = clWhite
    Glyph.Data = {
      6E020000424D6E0200000000000076000000280000002D000000150000000100
      040000000000F801000000000000000000001000000000000000000000000000
      8000008000000080800080000000800080008080000080808000C0C0C0000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000FFFFFFFFF8778FFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFF000FFFFFF7222222228FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      F000FFFFF722222222227FFFFFFFFFFFFFFFFFFFFFFFFFFFF000FFFF222227FF
      222222FFFFFFFFFFFFFFFFFFFFFFFFFFF000FFF2222227FF8222228FFFFFFFFF
      FFFFFFFFFFFFFFFFF000FF82222227FF8222222FFFFFFFFFFFFFFFFFFFFFFFFF
      F000FF72222227FF82222227FFFFFFFFFFFFFFFFFFFFFFFFF000FF22222227FF
      82222222FFFFFFFFFFFFFFFFFFFFFFFFF000FF2268888FFFF8888222FFFFFFFF
      FFFFFFFFFFFFFFFFF000F822FFFFFFFFFFFFFF22FFFFFFFFFFFFFFFFFFFFFFFF
      F000F822FFFFFFFFFFFFFF22FFFFFFFFFFFFFFFFFFFFFFFFF000FF22277778FF
      87777222FFFFFFFFFFFFFFFFFFFFFFFFF000FF22222227FF82222222FFFFFFFF
      FFFFFFFFFFFFFFFFF000FF72222227FF82222227FFFFFFFFFFFFFFFFFFFFFFFF
      F000FFF2222227FF8222222FFFFFFFFFFFFFFFFFFFFFFFFFF000FFF7222227FF
      8222228FFFFFFFFFFFFFFFFFFFFFFFFFF000FFFF222227FF222227FFFFFFFFFF
      FFFFFFFFFFFFFFFFF000FFFFF722222222227FFFFFFFFFFFFFFFFFFFFFFFFFFF
      F000FFFFFF822222222FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000FFFFFFFFF888
      8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000}
    NumGlyphs = 2
    Options = [boFocusable]
    ParentClipping = True
    ParentShowHint = False
    RoundRectBias = 25
    ShadeColors.BtnFocus = clNavy
    ShadeStyle = fbsHighlight
    ShowHint = True
    TabOrder = 2
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = bNuevoClick
  end
  object bEliminar: TBitBtn
    Left = 10
    Top = 450
    Width = 89
    Height = 26
    Caption = 'Eliminar'
    TabOrder = 3
    OnClick = bEliminarClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333333333000033338833333333333333333F333333333333
      0000333911833333983333333388F333333F3333000033391118333911833333
      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
      911118111118333338F3338F833338F3000033333911111111833333338F3338
      3333F8330000333333911111183333333338F333333F83330000333333311111
      8333333333338F3333383333000033333339111183333333333338F333833333
      00003333339111118333333333333833338F3333000033333911181118333333
      33338333338F333300003333911183911183333333383338F338F33300003333
      9118333911183333338F33838F338F33000033333913333391113333338FF833
      38F338F300003333333333333919333333388333338FFF830000333333333333
      3333333333333333333888330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object edtBuscar: TEdit
    Left = 536
    Top = 7
    Width = 184
    Height = 24
    CharCase = ecUpperCase
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    OnChange = edtBuscarChange
    OnKeyPress = edtBuscarKeyPress
  end
end
