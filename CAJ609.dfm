object fConDep: TfConDep
  Left = 117
  Top = 264
  BorderStyle = bsDialog
  Caption = 'Confirmaci'#243'n de Dep'#243'sito'
  ClientHeight = 348
  ClientWidth = 801
  Color = 10207162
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
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object Label6: TLabel
    Left = 136
    Top = 394
    Width = 80
    Height = 13
    Caption = 'Observaciones   '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Visible = False
  end
  object lblRegistros: TLabel
    Left = 488
    Top = 24
    Width = 97
    Height = 13
    AutoSize = False
    Caption = 'Registros : '
  end
  object mObsDep: TMemo
    Left = 136
    Top = 408
    Width = 641
    Height = 77
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Courier'
    Font.Style = [fsBold]
    Lines.Strings = (
      '')
    MaxLength = 200
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 1
    Visible = False
  end
  object z2bbtnSalir: TfcShapeBtn
    Left = 713
    Top = 313
    Width = 80
    Height = 28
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
    TabOrder = 2
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = z2bbtnSalirClick
  end
  object pnlDatos: TPanel
    Left = 10
    Top = 13
    Width = 439
    Height = 41
    TabOrder = 0
    object Shape2: TShape
      Left = 251
      Top = 6
      Width = 75
      Height = 25
    end
    object Shape1: TShape
      Left = 55
      Top = 6
      Width = 94
      Height = 25
    end
    object Label1: TLabel
      Left = 343
      Top = 7
      Width = 31
      Height = 13
      Caption = 'Orig'#233'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object lblNroOficio: TLabel
      Left = 57
      Top = 10
      Width = 89
      Height = 19
      AutoSize = False
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label3: TLabel
      Left = 5
      Top = 9
      Width = 45
      Height = 13
      Caption = 'N'#176' Oficio '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object lblNroOrdPag: TLabel
      Left = 256
      Top = 10
      Width = 64
      Height = 19
      AutoSize = False
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label4: TLabel
      Left = 197
      Top = 6
      Width = 44
      Height = 13
      Caption = 'N'#176' Orden'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 201
      Top = 18
      Width = 40
      Height = 13
      Caption = 'de Pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object edtOrigen: TEdit
      Left = 383
      Top = 4
      Width = 49
      Height = 28
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
    end
  end
  object dtgDetAso: TwwDBGrid
    Left = 12
    Top = 64
    Width = 781
    Height = 241
    DisableThemesInTitle = False
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsHijo
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
    ParentFont = False
    TabOrder = 3
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    TitleButtons = False
    OnDblClick = dtgDetAsoDblClick
  end
  object BitGrabar: TBitBtn
    Left = 541
    Top = 313
    Width = 80
    Height = 28
    Hint = 'Grabar '
    Caption = '&Grabar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
    OnClick = BitGrabarClick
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
  end
  object btncomision: TBitBtn
    Left = 627
    Top = 313
    Width = 80
    Height = 28
    Caption = 'Comisi'#243'n'
    TabOrder = 5
    OnClick = btncomisionClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337000000000
      73333337777777773F333308888888880333337F3F3F3FFF7F33330808089998
      0333337F737377737F333308888888880333337F3F3F3F3F7F33330808080808
      0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
      0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
      0333337F737373737F333308888888880333337F3FFFFFFF7F33330800000008
      0333337F7777777F7F333308000E0E080333337F7FFFFF7F7F33330800000008
      0333337F777777737F333308888888880333337F333333337F33330888888888
      03333373FFFFFFFF733333700000000073333337777777773333}
    NumGlyphs = 2
  end
  object pnlcomision: TPanel
    Left = 176
    Top = 66
    Width = 459
    Height = 241
    BorderStyle = bsSingle
    Color = clTeal
    TabOrder = 6
    object gbcomision: TGroupBox
      Left = 3
      Top = 13
      Width = 448
      Height = 184
      Caption = ' Registrar comisi'#243'n '
      Color = clMoneyGreen
      ParentColor = False
      TabOrder = 0
      object Label2: TLabel
        Left = 8
        Top = 39
        Width = 19
        Height = 13
        Caption = 'DNI'
      end
      object Label7: TLabel
        Left = 8
        Top = 16
        Width = 99
        Height = 13
        Caption = 'Apellidos y nombre(s)'
      end
      object Label8: TLabel
        Left = 8
        Top = 62
        Width = 63
        Height = 13
        Caption = 'N'#186' de cuenta'
      end
      object Label9: TLabel
        Left = 8
        Top = 84
        Width = 70
        Height = 13
        Caption = 'N'#186' de deposito'
      end
      object Label10: TLabel
        Left = 8
        Top = 106
        Width = 30
        Height = 13
        Caption = 'Monto'
      end
      object Label11: TLabel
        Left = 8
        Top = 128
        Width = 50
        Height = 13
        Caption = 'Redondeo'
      end
      object Label12: TLabel
        Left = 112
        Top = 16
        Width = 3
        Height = 13
        Caption = ':'
      end
      object Label13: TLabel
        Left = 112
        Top = 39
        Width = 3
        Height = 13
        Caption = ':'
      end
      object Label14: TLabel
        Left = 112
        Top = 62
        Width = 3
        Height = 13
        Caption = ':'
      end
      object Label15: TLabel
        Left = 112
        Top = 84
        Width = 3
        Height = 13
        Caption = ':'
      end
      object Label16: TLabel
        Left = 112
        Top = 106
        Width = 3
        Height = 13
        Caption = ':'
      end
      object Label17: TLabel
        Left = 112
        Top = 128
        Width = 3
        Height = 13
        Caption = ':'
      end
      object lblcomision: TLabel
        Left = 48
        Top = 154
        Width = 101
        Height = 13
        Caption = 'Registrar comisi'#243'n S/'
      end
      object stDNI: TStaticText
        Left = 121
        Top = 35
        Width = 100
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 0
      end
      object stasoapenom: TStaticText
        Left = 121
        Top = 13
        Width = 321
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 1
      end
      object stnrocuenta: TStaticText
        Left = 121
        Top = 57
        Width = 100
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
      end
      object stnrodeposito: TStaticText
        Left = 121
        Top = 79
        Width = 100
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 3
      end
      object stmonto: TStaticText
        Left = 121
        Top = 101
        Width = 100
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 4
      end
      object stredondeo: TStaticText
        Left = 121
        Top = 123
        Width = 100
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 5
      end
      object mecomision: TMaskEdit
        Left = 156
        Top = 151
        Width = 65
        Height = 21
        TabOrder = 6
        OnKeyPress = mecomisionKeyPress
      end
    end
    object BitBtn1: TBitBtn
      Left = 290
      Top = 202
      Width = 80
      Height = 28
      Caption = 'Actualizar'
      TabOrder = 1
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337000000000
        73333337777777773F333308888888880333337F3F3F3FFF7F33330808089998
        0333337F737377737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
        0333337F737373737F333308888888880333337F3FFFFFFF7F33330800000008
        0333337F7777777F7F333308000E0E080333337F7FFFFF7F7F33330800000008
        0333337F777777737F333308888888880333337F333333337F33330888888888
        03333373FFFFFFFF733333700000000073333337777777773333}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 372
      Top = 202
      Width = 80
      Height = 28
      Caption = 'Cerrar'
      TabOrder = 2
      OnClick = BitBtn2Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        03333377777777777F333301111111110333337F333333337F33330111111111
        0333337F333333337F333301111111110333337F333333337F33330111111111
        0333337F333333337F333301111111110333337F333333337F33330111111111
        0333337F3333333F7F333301111111B10333337F333333737F33330111111111
        0333337F333333337F333301111111110333337F33FFFFF37F3333011EEEEE11
        0333337F377777F37F3333011EEEEE110333337F37FFF7F37F3333011EEEEE11
        0333337F377777337F333301111111110333337F333333337F33330111111111
        0333337FFFFFFFFF7F3333000000000003333377777777777333}
      NumGlyphs = 2
    end
  end
end
