object fCobAport: TfCobAport
  Left = 393
  Top = 219
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Pago de Aportes'
  ClientHeight = 502
  ClientWidth = 518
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
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Shape1: TShape
    Left = 280
    Top = 171
    Width = 223
    Height = 38
  end
  object TLabel
    Left = 128
    Top = 5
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
  object bFirma: TBevel
    Left = 7
    Top = 114
    Width = 115
    Height = 39
    Cursor = crHandPoint
  end
  object bFoto: TBevel
    Left = 6
    Top = 5
    Width = 116
    Height = 103
  end
  object ImagAso: TImage
    Left = 10
    Top = 9
    Width = 107
    Height = 96
    Cursor = crHandPoint
    Hint = 'Click Para Maximizar'
    ParentShowHint = False
    ShowHint = True
    Stretch = True
    OnDblClick = ImagAsoDblClick
  end
  object ImaFirma: TImage
    Left = 11
    Top = 115
    Width = 107
    Height = 33
    Cursor = crHandPoint
    Hint = 'Click Para Maximizar'
    ParentShowHint = False
    ShowHint = True
    Stretch = True
    OnDblClick = ImaFirmaDblClick
  end
  object TLabel
    Left = 250
    Top = 58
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
  object TLabel
    Left = 130
    Top = 114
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
    Left = 131
    Top = 58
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
    Left = 384
    Top = 2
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
    Left = 359
    Top = 58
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
  object lblPorPagar: TLabel
    Left = 391
    Top = 176
    Width = 106
    Height = 30
    Alignment = taRightJustify
    AutoSize = False
    Caption = '0.00'
    Color = clWindow
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -24
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
  end
  object TLabel
    Left = 288
    Top = 182
    Width = 88
    Height = 19
    Caption = 'Por Pagar  S/'
    Color = clWindow
    Font.Charset = ANSI_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = 'Comic Sans MS'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
  end
  object Panel4: TPanel
    Left = 127
    Top = 22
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
  object z2bbtnSalir: TfcShapeBtn
    Left = 383
    Top = 468
    Width = 108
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
    TabOrder = 1
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = z2bbtnSalirClick
  end
  object GroupBox1: TGroupBox
    Left = 128
    Top = 70
    Width = 110
    Height = 41
    Enabled = False
    TabOrder = 2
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
    Left = 127
    Top = 127
    Width = 377
    Height = 41
    Enabled = False
    TabOrder = 3
    object dbeApeNom: TwwDBEdit
      Left = 5
      Top = 10
      Width = 370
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
  object GroupBox3: TGroupBox
    Left = 246
    Top = 71
    Width = 108
    Height = 40
    Enabled = False
    TabOrder = 4
    object dbeDNI: TwwDBEdit
      Left = 3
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
      TabOrder = 0
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
  end
  object Panel5: TPanel
    Left = 384
    Top = 22
    Width = 120
    Height = 27
    Color = 13165023
    Enabled = False
    TabOrder = 5
    object dbdtpFechaSol: TwwDBDateTimePicker
      Left = 3
      Top = 2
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
  object GroupBox2: TGroupBox
    Left = 360
    Top = 70
    Width = 145
    Height = 41
    Enabled = False
    TabOrder = 6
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
  object dtgDetApo: TwwDBGrid
    Left = 13
    Top = 214
    Width = 492
    Height = 210
    Cursor = crHandPoint
    DisableThemesInTitle = False
    Selected.Strings = (
      'APOANO'#9'7'#9'A'#241'o'
      'MESDESL'#9'19'#9'Mes'
      'APOVALOR'#9'10'#9'Aporte~T'#233'cnico'
      'TRANSMTO'#9'10'#9'Aporte~Pagado'
      'PORPAGAR'#9'10'#9'Saldo~Por Pagar'
      'CONSEL'#9'3'#9'Marcar'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsAportes
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
    ParentFont = False
    TabOrder = 7
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    TitleButtons = False
    OnDblClick = dtgDetApoDblClick
  end
  object BitMstApo: TfcShapeBtn
    Left = 147
    Top = 178
    Width = 131
    Height = 30
    Cursor = crHandPoint
    Hint = 'Mostrar Aportes'
    Caption = 'Detalle De Aportes'
    Color = clMenu
    DitherColor = clWhite
    Glyph.Data = {
      36030000424D3603000000000000360000002800000010000000100000000100
      18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
      FEFEFE3229293E2E2E3E2E2E3E2E2E3E2E2E3E2E2E3E2E2E3E2E2E3E2E2E3E2E
      2E3E2E2E3A29296F6F6FFFFFFFF7F7F7372F2F3B848497FFFF8FFFFF8FFFFF8F
      FFFF8FFFFF8FFFFF8FFFFF8FFFFF8FFFFF8FFFFF97FFFF3B2A2AFEFEFE2F2F2F
      FFFFFF2668688FFFFF87FFFF87FFFF87FFFF87FFFF87FFFF87FFFF87FFFF87FF
      FF87FFFF8FFFFF3F2F2F2A2222928A8A7F6F6F2F70708FFFFF8FFFFF87FFFF87
      FFFF87FFFF8FFFFF87FFFF8FFFFF87FFFF8FFFFF8FFFFF3F2F2F3F878797E1E1
      8FD3D397D3D38FFFFF2FB5B597FFFF8FB5B58FFFFF2FB5B597FFFF37676797C4
      C42F5F5F9FD3D33F3737488F8F481D1D3F87873F14149FD3D34878783F70703F
      70709FFFFF3768689FFFFF000B0B9FFFFF48D3D337D3D3483737508787007878
      50D3D300707048CBCB00686850D3D300828248E1E13700009FD3D3000B0BA6D3
      D3000000A6DADA3F37373F78789FFFFF8FFFFF97FFFF8FFFFF97FFFF99FFFF2A
      06064A282897FFFF87FFFF97FFFF87FFFF97FFFF8FFFFF3F2F2F3F78788FFFFF
      87FFFF87FFFF8FFFFF8FFFFF9BFFFF827262000000A6FFFF8FFFFF87FFFF87FF
      FF87FFFF8FFFFF3F2F2F3F78788FFFFF87FFFF8FFFFF3FDAD33F1D0000007300
      008A00009A00001448877397FFFF87FFFF87FFFF8FFFFF3F2F2F3F78788FFFFF
      87FFFF97FFFF000000A6A6FF0000FF00006F0000B800009100005B3F786C8FFF
      FF87FFFF8FFFFF3F2F2F3F78788FFFFF87FFFF97FFFF000000FFF8FF3F3F3300
      00E100004F00006700005F3F786C8FFFFF87FFFF8FFFFF3F2F2F48808097FFFF
      8FFFFF8FFFFFA6E1DA26776FB0A8890000E100008B605033488E839FFFFF8FFF
      FF8FFFFF97FFFF372626001D1D2F6F6F266767266767266F6F4A98942F263700
      001350486F004A2C488E8E2667672667672667671D6767878080FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFF1D14005A5AFF0000FF0000FF0000B1807864FFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1D300006F00
      007700007B3F3F48FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    NumGlyphs = 0
    Options = [boFocusable]
    ParentClipping = True
    ParentShowHint = False
    RoundRectBias = 25
    ShadeStyle = fbsHighlight
    ShowHint = True
    TabOrder = 8
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = BitMstApoClick
  end
  object BitGrabar: TBitBtn
    Left = 263
    Top = 468
    Width = 108
    Height = 28
    Hint = 'Grabar '
    Caption = '&Grabar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 9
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
  object BitPagosAnteriores: TBitBtn
    Left = 14
    Top = 178
    Width = 129
    Height = 31
    Cursor = crHandPoint
    Caption = 'Pagos Anteriores'
    TabOrder = 10
    OnClick = BitPagosAnterioresClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333FFFFF3333333333000003333333333F77777FFF333333009999900
      3333333777777777FF33330998FFF899033333777333F3777FF33099FFFCFFF9
      903337773337333777F3309FFFFFFFCF9033377333F3337377FF098FF0FFFFFF
      890377F3373F3333377F09FFFF0FFFFFF90377F3F373FFFFF77F09FCFFF90000
      F90377F733377777377F09FFFFFFFFFFF90377F333333333377F098FFFFFFFFF
      890377FF3F33333F3773309FCFFFFFCF9033377F7333F37377F33099FFFCFFF9
      90333777FF37F3377733330998FCF899033333777FF7FF777333333009999900
      3333333777777777333333333000003333333333377777333333}
    NumGlyphs = 2
  end
  object GroupBox4: TGroupBox
    Left = 8
    Top = 534
    Width = 633
    Height = 36
    Enabled = False
    TabOrder = 11
    Visible = False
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
  object BitMasMeses: TBitBtn
    Left = 76
    Top = 467
    Width = 137
    Height = 28
    Hint = 'Mostar Siguientes Meses Seg'#250'n Aporte T'#233'cnico'
    Caption = 'Siguientes Meses'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 12
    OnClick = BitBtn1Click
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333333333333333333FFF333333333333000333333333
      3333777FFF3FFFFF33330B000300000333337F777F777773F333000E00BFBFB0
      3333777F773333F7F333000E0BFBF0003333777F7F3337773F33000E0FBFBFBF
      0333777F7F3333FF7FFF000E0BFBF0000003777F7F3337777773000E0FBFBFBF
      BFB0777F7F33FFFFFFF7000E0BF000000003777F7FF777777773000000BFB033
      33337777773FF733333333333300033333333333337773333333333333333333
      3333333333333333333333333333333333333333333333333333333333333333
      3333333333333333333333333333333333333333333333333333}
    NumGlyphs = 2
  end
  object pnlRedondeo: TPanel
    Left = 261
    Top = 428
    Width = 250
    Height = 36
    Color = 10207162
    Enabled = False
    TabOrder = 13
    Visible = False
    object Label1: TLabel
      Left = 7
      Top = 10
      Width = 124
      Height = 16
      Caption = 'Con Redondeo S/'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbePagadoRed: TwwDBEdit
      Left = 134
      Top = 4
      Width = 110
      Height = 28
      Color = clWhite
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -19
      Font.Name = 'Courier New'
      Font.Style = [fsBold]
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      UnboundDataType = wwDefault
      UnboundAlignment = taRightJustify
      WantReturns = False
      WordWrap = False
    end
  end
  object DbRecApo: TppDBPipeline
    UserName = 'DbRecApo'
    Left = 48
    Top = 384
  end
  object RpRecApo: TppReport
    AutoStop = False
    DataPipeline = DbRecApo
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = '16K 184 x 260 mm'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 4000
    PrinterSetup.mmMarginRight = 0
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 140000
    PrinterSetup.mmPaperWidth = 216000
    PrinterSetup.PaperSize = 124
    Template.FileName = 'E:\NewSiscre\Reportes\RecEfe.rtm'
    Units = utMillimeters
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    ShowPrintDialog = False
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 160
    Top = 376
    Version = '7.02'
    mmColumnWidth = 203200
    DataPipelineName = 'DbRecApo'
    object ppHeaderBand1: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 13494
      mmPrintPosition = 0
      object ppLabel1: TppLabel
        UserName = 'Label1'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label3'
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 1852
        mmTop = 4763
        mmWidth = 24342
        BandType = 0
      end
      object ppLabel2: TppLabel
        UserName = 'Label2'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 103717
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 103717
        mmTop = 4763
        mmWidth = 24342
        BandType = 0
      end
      object ppLabel19: TppLabel
        UserName = 'Label19'
        Caption = '(Copia)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 175948
        mmTop = 8996
        mmWidth = 11906
        BandType = 0
      end
      object DBMonto01: TppLabel
        UserName = 'DBMonto01'
        Caption = 'DBMonto01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5556
        mmLeft = 57679
        mmTop = 1323
        mmWidth = 26723
        BandType = 0
      end
      object DBMonto02: TppLabel
        UserName = 'DBMonto02'
        Caption = 'DBMonto02'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5556
        mmLeft = 159544
        mmTop = 1323
        mmWidth = 26723
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 98954
      mmPrintPosition = 0
      object ppLabel18: TppLabel
        UserName = 'Label18'
        AutoSize = False
        Caption = 'V.B. CAJA ............................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 37042
        mmTop = 78846
        mmWidth = 49742
        BandType = 4
      end
      object Documento01: TppLabel
        UserName = 'Documento01'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 12700
        mmTop = 265
        mmWidth = 63765
        BandType = 4
      end
      object pplMontosol: TppLabel
        UserName = 'lDocumento1'
        AutoSize = False
        Caption = 'RECIBI DE'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 5027
        mmWidth = 94456
        BandType = 4
      end
      object Asoapenom01: TppLabel
        UserName = 'Label6'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 9790
        mmWidth = 94456
        BandType = 4
      end
      object Usuario01: TppLabel
        UserName = 'Usuario01'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 50271
        mmTop = 83873
        mmWidth = 36513
        BandType = 4
      end
      object NumLet01: TppLabel
        UserName = 'NumLet01'
        AutoSize = False
        Caption = 'NumLet01'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 19579
        mmWidth = 94192
        BandType = 4
      end
      object ppLabel14: TppLabel
        UserName = 'Label14'
        AutoSize = False
        Caption = 'V.B. CAJA ............................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 141023
        mmTop = 78846
        mmWidth = 49477
        BandType = 4
      end
      object Documento02: TppLabel
        UserName = 'Documento02'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 114036
        mmTop = 0
        mmWidth = 68263
        BandType = 4
      end
      object pplMontosol2: TppLabel
        UserName = 'lMontosol2'
        AutoSize = False
        Caption = 'RECIBI DE'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 103188
        mmTop = 5027
        mmWidth = 90752
        BandType = 4
      end
      object pplCredid2: TppLabel
        UserName = 'lCredid1'
        AutoSize = False
        Caption = 'LA CANTIDAD DE :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 103452
        mmTop = 15081
        mmWidth = 30163
        BandType = 4
      end
      object Asoapenom02: TppLabel
        UserName = 'Asoapenom02'
        AutoSize = False
        Caption = 'Asoapenom02'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 103188
        mmTop = 10054
        mmWidth = 90752
        BandType = 4
      end
      object Usuario02: TppLabel
        UserName = 'lUsuario1'
        AutoSize = False
        Caption = 'lUsuario1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 153194
        mmTop = 83873
        mmWidth = 37306
        BandType = 4
      end
      object NumLet02: TppLabel
        UserName = 'lNumLet1'
        AutoSize = False
        Caption = 'lNumLet'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 103452
        mmTop = 20373
        mmWidth = 90223
        BandType = 4
      end
      object lblCopia01: TppLabel
        UserName = 'lblCopia01'
        Caption = '( C O P I A )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 16
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 6615
        mmLeft = 35454
        mmTop = 90488
        mmWidth = 30163
        BandType = 4
      end
      object lblCopia02: TppLabel
        UserName = 'Label13'
        Caption = '( C O P I A )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 16
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 6615
        mmLeft = 139171
        mmTop = 90488
        mmWidth = 30163
        BandType = 4
      end
      object ppLine1: TppLine
        UserName = 'Line1'
        Weight = 0.750000000000000000
        mmHeight = 794
        mmLeft = 1852
        mmTop = 26194
        mmWidth = 95779
        BandType = 4
      end
      object ppLine2: TppLine
        UserName = 'Line2'
        Weight = 0.750000000000000000
        mmHeight = 1058
        mmLeft = 103452
        mmTop = 25929
        mmWidth = 94986
        BandType = 4
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        AutoSize = False
        Caption = 'LA CANTIDAD DE :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 14817
        mmWidth = 30163
        BandType = 4
      end
      object ppLabel6: TppLabel
        UserName = 'Label7'
        AutoSize = False
        Caption = 'POR CONCEPTO DE : PAGO DE APORTES'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 28310
        mmWidth = 70908
        BandType = 4
      end
      object ppLabel7: TppLabel
        UserName = 'Label8'
        AutoSize = False
        Caption = 'POR CONCEPTO DE : PAGO DE APORTES'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 103188
        mmTop = 27781
        mmWidth = 70908
        BandType = 4
      end
      object ppDBMemo1: TppDBMemo
        UserName = 'DBMemo1'
        CharWrap = False
        DataField = 'APORTE'
        DataPipeline = DbRecApo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DbRecApo'
        mmHeight = 39952
        mmLeft = 1588
        mmTop = 37306
        mmWidth = 96309
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object ppDBMemo2: TppDBMemo
        UserName = 'DBMemo2'
        CharWrap = False
        DataField = 'APORTE'
        DataPipeline = DbRecApo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DbRecApo'
        mmHeight = 39952
        mmLeft = 103188
        mmTop = 37042
        mmWidth = 96309
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object mTexto01: TppMemo
        UserName = 'mTexto01'
        Caption = 'mTexto01'
        CharWrap = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 32808
        mmWidth = 96838
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object mTexto02: TppMemo
        UserName = 'mTexto02'
        Caption = 'mTexto02'
        CharWrap = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 103452
        mmTop = 32279
        mmWidth = 96838
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 9790
      mmPrintPosition = 0
      object Fecha01: TppLabel
        UserName = 'Fecha01'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 6615
        mmTop = 0
        mmWidth = 96309
        BandType = 8
      end
      object Fecha02: TppLabel
        UserName = 'lFecha1'
        AutoSize = False
        Caption = 'lFecha1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 109802
        mmTop = 265
        mmWidth = 96309
        BandType = 8
      end
    end
  end
end
