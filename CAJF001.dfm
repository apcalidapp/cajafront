object fDeuFSC: TfDeuFSC
  Left = 215
  Top = 264
  BorderStyle = bsDialog
  Caption = 'Deuda al FSC'
  ClientHeight = 373
  ClientWidth = 776
  Color = 10207162
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object bFirma: TBevel
    Left = 12
    Top = 114
    Width = 115
    Height = 39
    Cursor = crHandPoint
  end
  object bFoto: TBevel
    Left = 11
    Top = 5
    Width = 116
    Height = 103
  end
  object TLabel
    Left = 141
    Top = 4
    Width = 119
    Height = 15
    Caption = 'Origen de Operaci'#243'nes'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object TLabel
    Left = 333
    Top = 4
    Width = 118
    Height = 15
    Caption = 'Situaci'#243'n del Asociado'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object TLabel
    Left = 639
    Top = 4
    Width = 102
    Height = 15
    Caption = 'Fecha de Operaci'#243'n'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object TLabel
    Left = 140
    Top = 64
    Width = 80
    Height = 15
    Caption = 'Codigo Modular'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object TLabel
    Left = 251
    Top = 64
    Width = 138
    Height = 15
    Caption = 'Apellidos y Nombres (DNI)'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object TLabel
    Left = 138
    Top = 122
    Width = 94
    Height = 15
    Caption = 'Unidad de Proceso'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object TLabel
    Left = 343
    Top = 122
    Width = 78
    Height = 15
    Caption = 'Unidad de Pago'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object TLabel
    Left = 533
    Top = 122
    Width = 23
    Height = 15
    Caption = 'USE'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object TLabel
    Left = 643
    Top = 66
    Width = 32
    Height = 15
    Caption = 'D.N.I.'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object ImagAso: TImage
    Left = 15
    Top = 8
    Width = 107
    Height = 97
    Cursor = crHandPoint
    Hint = 'Click Para Maximizar'
    ParentShowHint = False
    ShowHint = True
    Stretch = True
  end
  object ImaFirma: TImage
    Left = 16
    Top = 117
    Width = 107
    Height = 33
    Cursor = crHandPoint
    Hint = 'Click Para Maximizar'
    ParentShowHint = False
    ShowHint = True
    Stretch = True
  end
  object Panel4: TPanel
    Left = 138
    Top = 23
    Width = 189
    Height = 30
    Caption = 'Panel4'
    Color = 13165023
    Enabled = False
    TabOrder = 0
    object edtOfDes: TEdit
      Left = 2
      Top = 1
      Width = 185
      Height = 27
      CharCase = ecUpperCase
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Comic Sans MS'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
  end
  object GroupBox2: TGroupBox
    Left = 334
    Top = 16
    Width = 145
    Height = 38
    Enabled = False
    TabOrder = 1
    object EdtTipAso: TEdit
      Left = 4
      Top = 8
      Width = 33
      Height = 27
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Comic Sans MS'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtSituacion: TEdit
      Left = 40
      Top = 8
      Width = 101
      Height = 27
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Comic Sans MS'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 639
    Top = 22
    Width = 120
    Height = 27
    Color = 13165023
    Enabled = False
    TabOrder = 2
    object dbdtpFechaSol: TwwDBDateTimePicker
      Left = 3
      Top = 3
      Width = 115
      Height = 25
      BorderStyle = bsNone
      CalendarAttributes.Alignment = wwdtaCenter
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -8
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Frame.Enabled = True
      Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Comic Sans MS'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      ShowButton = True
      TabOrder = 0
    end
  end
  object GroupBox1: TGroupBox
    Left = 136
    Top = 79
    Width = 110
    Height = 41
    Enabled = False
    TabOrder = 3
    object EdtCodMod: TEdit
      Left = 3
      Top = 10
      Width = 102
      Height = 27
      BevelInner = bvNone
      BevelOuter = bvNone
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Comic Sans MS'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object GroupBox5: TGroupBox
    Left = 248
    Top = 78
    Width = 388
    Height = 41
    Enabled = False
    TabOrder = 4
    object dbeApeNom: TwwDBEdit
      Left = 5
      Top = 10
      Width = 379
      Height = 28
      AutoFillDate = False
      AutoSelect = False
      AutoSize = False
      BorderStyle = bsNone
      CharCase = ecUpperCase
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Comic Sans MS'
      Font.Style = [fsBold]
      Frame.Enabled = True
      Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
  end
  object GroupBox4: TGroupBox
    Left = 136
    Top = 134
    Width = 633
    Height = 36
    Enabled = False
    TabOrder = 5
    object EdtLugPro: TEdit
      Left = 3
      Top = 9
      Width = 38
      Height = 23
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtUProceso: TEdit
      Left = 44
      Top = 9
      Width = 157
      Height = 23
      BevelInner = bvLowered
      CharCase = ecUpperCase
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object EdtUPago: TEdit
      Left = 205
      Top = 9
      Width = 33
      Height = 23
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object edtDesPago: TEdit
      Left = 240
      Top = 9
      Width = 149
      Height = 23
      CharCase = ecUpperCase
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object EdtCodUse: TEdit
      Left = 394
      Top = 10
      Width = 33
      Height = 23
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object edtDesUse: TEdit
      Left = 427
      Top = 10
      Width = 198
      Height = 23
      CharCase = ecUpperCase
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
  end
  object dbgFSC: TwwDBGrid
    Left = 9
    Top = 179
    Width = 758
    Height = 152
    DisableThemesInTitle = False
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    KeyOptions = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
    ParentFont = False
    TabOrder = 6
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnDblClick = dbgFSCDblClick
  end
  object GroupBox3: TGroupBox
    Left = 639
    Top = 80
    Width = 108
    Height = 37
    Enabled = False
    TabOrder = 7
    object dbeDNI: TwwDBEdit
      Left = 3
      Top = 7
      Width = 101
      Height = 27
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Comic Sans MS'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
  end
  object BitSalir: TBitBtn
    Left = 677
    Top = 342
    Width = 91
    Height = 27
    Cursor = crHandPoint
    Caption = '&Salir'
    TabOrder = 8
    OnClick = BitSalirClick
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
  end
end
