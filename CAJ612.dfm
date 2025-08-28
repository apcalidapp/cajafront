object fImpMovCja: TfImpMovCja
  Left = 409
  Top = 242
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Movimientos de Caja'
  ClientHeight = 197
  ClientWidth = 272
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
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 10
    Top = 6
    Width = 91
    Height = 13
    Caption = 'Fecha De Inicio'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label1: TLabel
    Left = 156
    Top = 6
    Width = 77
    Height = 13
    Caption = 'Fecha De Fin'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblTit: TLabel
    Left = 13
    Top = 99
    Width = 135
    Height = 13
    Caption = 'Origen de Operaciones '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object dbgReporte: TwwDBGrid
    Left = 232
    Top = 145
    Width = 17
    Height = 17
    DisableThemesInTitle = False
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 1
    ShowHorzScrollBar = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
    ParentFont = False
    ReadOnly = True
    TabOrder = 8
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    TitleLines = 4
    TitleButtons = True
    Visible = False
    PaintOptions.BackgroundDrawStyle = bdsCenter
  end
  object BitImprimir: TBitBtn
    Left = 98
    Top = 163
    Width = 83
    Height = 27
    Caption = 'Imprimir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    OnClick = BitImprimirClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
      00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
      8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
      8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
      8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
      03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
      03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
      33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
      33333337FFFF7733333333300000033333333337777773333333}
    NumGlyphs = 2
    Spacing = 10
  end
  object z2bbtnSalir: TfcShapeBtn
    Left = 184
    Top = 163
    Width = 83
    Height = 27
    Cursor = crHandPoint
    Hint = 'Salir'
    Caption = 'Salir'
    Color = clBtnFace
    DitherColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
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
    ParentFont = False
    ParentShowHint = False
    RoundRectBias = 25
    ShadeStyle = fbsHighlight
    ShowHint = True
    TabOrder = 7
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = z2bbtnSalirClick
  end
  object Panel1: TPanel
    Left = 12
    Top = 54
    Width = 254
    Height = 35
    TabOrder = 2
    object rdbDetalle: TRadioButton
      Left = 24
      Top = 8
      Width = 66
      Height = 17
      Caption = 'Detalles'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      TabStop = True
      OnClick = rdbDetalleClick
    end
    object rdbResumen: TRadioButton
      Left = 144
      Top = 8
      Width = 89
      Height = 17
      Caption = 'Resumen'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = rdbResumenClick
    end
  end
  object DtpFecIni: TDateTimePicker
    Left = 10
    Top = 22
    Width = 109
    Height = 24
    CalColors.TextColor = clBtnText
    Date = 37814.561222696760000000
    Time = 37814.561222696760000000
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnExit = DtpFecIniExit
  end
  object DtpFecFin: TDateTimePicker
    Left = 156
    Top = 21
    Width = 109
    Height = 24
    CalColors.TextColor = clBtnText
    Date = 37814.561222696760000000
    Time = 37814.561222696760000000
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object DBLkOfiDes: TwwDBLookupCombo
    Left = 12
    Top = 117
    Width = 44
    Height = 24
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -13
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
    TabOrder = 3
    AutoDropDown = False
    ShowButton = True
    PreciseEditRegion = False
    AllowClearKey = False
    OnChange = DBLkOfiDesChange
  end
  object pnlOfiDes: TPanel
    Left = 54
    Top = 115
    Width = 211
    Height = 30
    Caption = 'Panel1'
    Enabled = False
    TabOrder = 4
    object EdtOfiDes: TEdit
      Left = 2
      Top = 2
      Width = 206
      Height = 24
      BiDiMode = bdLeftToRight
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Courier New'
      Font.Style = []
      ParentBiDiMode = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
  end
  object BitExporta: TBitBtn
    Left = 12
    Top = 163
    Width = 83
    Height = 27
    Caption = 'Exportar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    OnClick = BitExportaClick
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      0400000000008000000000000000000000001000000010000000000000000000
      BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
      DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
      000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
      0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
      080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
    Spacing = 10
  end
  object Detalles: TppReport
    AutoStop = False
    DataPipeline = ppDBPipeline2
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Carta'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 279401
    PrinterSetup.mmPaperWidth = 215900
    PrinterSetup.PaperSize = 1
    Template.FileName = 
      'C:\Documents and Settings\rmedina\Escritorio\Caja\SRC_201006_CAJ' +
      '\SRC_201006_CAJ\DetLiqCaj.rtm'
    Units = utMillimeters
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 160
    Top = 112
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'ppDBPipeline2'
    object ppHeaderBand13: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 24871
      mmPrintPosition = 0
      object ppLabel237: TppLabel
        UserName = 'LblTitCal4'
        AutoSize = False
        Caption = 'DETALLES DE LIQUIDACIONES DE CAJA A NIVEL NACIONAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 794
        mmTop = 12965
        mmWidth = 196057
        BandType = 0
      end
      object ppLabel238: TppLabel
        UserName = 'Label930'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 265
        mmTop = 0
        mmWidth = 34396
        BandType = 0
      end
      object ppLabel239: TppLabel
        UserName = 'Label931'
        AutoSize = False
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3260
        mmLeft = 0
        mmTop = 4498
        mmWidth = 34660
        BandType = 0
      end
      object xTit01: TppLabel
        UserName = 'xTit01'
        AutoSize = False
        Caption = 'OPERACIONES REALIZADAS DEL XX/XX/XXXX   AL  XX/XX/XXXX'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 794
        mmTop = 19050
        mmWidth = 196057
        BandType = 0
      end
      object ppLabel240: TppLabel
        UserName = 'Label240'
        Caption = 'Fecha  '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 0
        mmWidth = 8890
        BandType = 0
      end
      object ppLabel241: TppLabel
        UserName = 'Label241'
        Caption = 'Hora     '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 4498
        mmWidth = 11430
        BandType = 0
      end
      object ppLabel242: TppLabel
        UserName = 'Label242'
        Caption = 'Pag     '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163777
        mmTop = 8996
        mmWidth = 10160
        BandType = 0
      end
      object ppSystemVariable37: TppSystemVariable
        UserName = 'SystemVariable37'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 177007
        mmTop = 265
        mmWidth = 16140
        BandType = 0
      end
      object ppSystemVariable38: TppSystemVariable
        UserName = 'SystemVariable38'
        VarType = vtTime
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 176742
        mmTop = 5027
        mmWidth = 16404
        BandType = 0
      end
      object ppSystemVariable39: TppSystemVariable
        UserName = 'SystemVariable39'
        VarType = vtPageNo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 177536
        mmTop = 9260
        mmWidth = 1323
        BandType = 0
      end
      object ppLabel243: TppLabel
        UserName = 'Label243'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175155
        mmTop = 8996
        mmWidth = 1588
        BandType = 0
      end
      object ppLabel244: TppLabel
        UserName = 'Label244'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175155
        mmTop = 4498
        mmWidth = 1588
        BandType = 0
      end
      object ppLabel245: TppLabel
        UserName = 'Label245'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175155
        mmTop = 0
        mmWidth = 1588
        BandType = 0
      end
    end
    object ppDetailBand13: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 61648
      mmPrintPosition = 0
      object ppShape19: TppShape
        UserName = 'Shape19'
        mmHeight = 5556
        mmLeft = 142875
        mmTop = 56092
        mmWidth = 48683
        BandType = 4
      end
      object ppShape18: TppShape
        UserName = 'Shape18'
        mmHeight = 5556
        mmLeft = 53975
        mmTop = 56092
        mmWidth = 55298
        BandType = 4
      end
      object ppDBText87: TppDBText
        UserName = 'DBText66'
        AutoSize = True
        DataField = 'MONCUOT'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 93927
        mmTop = 15610
        mmWidth = 14552
        BandType = 4
      end
      object ppDBText88: TppDBText
        UserName = 'DBText67'
        AutoSize = True
        DataField = 'MONAPOR'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 93927
        mmTop = 20108
        mmWidth = 14552
        BandType = 4
      end
      object ppDBText91: TppDBText
        UserName = 'DBText79'
        AutoSize = True
        DataField = 'MONING'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 96838
        mmTop = 57415
        mmWidth = 11642
        BandType = 4
      end
      object ppDBText92: TppDBText
        UserName = 'DBText80'
        AutoSize = True
        DataField = 'MONDEVOL'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3260
        mmLeft = 174858
        mmTop = 14817
        mmWidth = 16171
        BandType = 4
      end
      object ppDBText93: TppDBText
        UserName = 'DBText71'
        AutoSize = True
        DataField = 'MONASIGN_BOV'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 85461
        mmTop = 6350
        mmWidth = 23019
        BandType = 4
      end
      object ppDBText94: TppDBText
        UserName = 'DBText801'
        AutoSize = True
        DataField = 'MONDEPCTA'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 173038
        mmTop = 6085
        mmWidth = 17992
        BandType = 4
      end
      object ppDBText95: TppDBText
        UserName = 'DBText82'
        AutoSize = True
        DataField = 'MONDESEM'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 174361
        mmTop = 10319
        mmWidth = 16669
        BandType = 4
      end
      object ppDBText96: TppDBText
        UserName = 'DBText83'
        AutoSize = True
        DataField = 'MONDEVAPO'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 172509
        mmTop = 19315
        mmWidth = 18521
        BandType = 4
      end
      object ppDBText97: TppDBText
        UserName = 'DBText84'
        AutoSize = True
        DataField = 'MONOTROS'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 174361
        mmTop = 23548
        mmWidth = 16669
        BandType = 4
      end
      object ppDBText99: TppDBText
        UserName = 'DBText99'
        AutoSize = True
        DataField = 'MONSER'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 96044
        mmTop = 24606
        mmWidth = 12435
        BandType = 4
      end
      object ppDBText100: TppDBText
        UserName = 'DBText100'
        AutoSize = True
        DataField = 'MONEGR'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 178330
        mmTop = 57415
        mmWidth = 12700
        BandType = 4
      end
      object ppLabel250: TppLabel
        UserName = 'Label213'
        AutoSize = False
        Caption = 'Monto Asig. - Boveda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 6350
        mmWidth = 29369
        BandType = 4
      end
      object ppLabel249: TppLabel
        UserName = 'Label182'
        AutoSize = False
        Caption = 'Cuotas Pagadas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 15610
        mmWidth = 24342
        BandType = 4
      end
      object ppLabel248: TppLabel
        UserName = 'Label181'
        AutoSize = False
        Caption = 'Aportes Pagados'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 20108
        mmWidth = 23813
        BandType = 4
      end
      object ppLabel247: TppLabel
        UserName = 'Label1'
        AutoSize = False
        Caption = 'Cobranza X Servicios'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 24606
        mmWidth = 28310
        BandType = 4
      end
      object ppLabel252: TppLabel
        UserName = 'Label225'
        AutoSize = False
        Caption = 'INGRESOS'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold, fsUnderline]
        Transparent = True
        mmHeight = 3387
        mmLeft = 46830
        mmTop = 794
        mmWidth = 21431
        BandType = 4
      end
      object ppLabel251: TppLabel
        UserName = 'Label214'
        AutoSize = False
        Caption = 'EGRESOS'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold, fsUnderline]
        Transparent = True
        mmHeight = 3440
        mmLeft = 125148
        mmTop = 1058
        mmWidth = 21431
        BandType = 4
      end
      object ppLabel257: TppLabel
        UserName = 'Label257'
        AutoSize = False
        Caption = 'Total'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3387
        mmLeft = 55298
        mmTop = 57415
        mmWidth = 21431
        BandType = 4
      end
      object ppLabel264: TppLabel
        UserName = 'Label264'
        AutoSize = False
        Caption = 'Depositos Cuenta Ahorros'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 125148
        mmTop = 6085
        mmWidth = 37306
        BandType = 4
      end
      object ppLabel265: TppLabel
        UserName = 'Label265'
        AutoSize = False
        Caption = 'Desembolso de Cr'#233'ditos'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 10319
        mmWidth = 31750
        BandType = 4
      end
      object ppLabel266: TppLabel
        UserName = 'Label266'
        AutoSize = False
        Caption = 'Devoluciones(Cuotas)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 14817
        mmWidth = 31221
        BandType = 4
      end
      object ppLabel267: TppLabel
        UserName = 'Label267'
        AutoSize = False
        Caption = 'Devoluciones(Aportes)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 19315
        mmWidth = 35719
        BandType = 4
      end
      object ppLabel268: TppLabel
        UserName = 'Label268'
        AutoSize = False
        Caption = 'Total'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 143934
        mmTop = 57150
        mmWidth = 21431
        BandType = 4
      end
      object ppLabel269: TppLabel
        UserName = 'Label269'
        AutoSize = False
        Caption = 'Otros/Egresos'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 23548
        mmWidth = 35719
        BandType = 4
      end
      object ppLabel7: TppLabel
        UserName = 'Label4'
        AutoSize = False
        Caption = 'Monto Asig. - Remesa'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 10848
        mmWidth = 29369
        BandType = 4
      end
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        AutoSize = True
        DataField = 'MONASIGN_REM'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 85196
        mmTop = 10848
        mmWidth = 23283
        BandType = 4
      end
      object ppLabel69: TppLabel
        UserName = 'Label69'
        AutoSize = False
        Caption = 'Devoluci'#243'n al FSC'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 29104
        mmWidth = 28310
        BandType = 4
      end
      object ppDBText19: TppDBText
        UserName = 'DBText19'
        AutoSize = True
        DataField = 'MONDEVFSC'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 90488
        mmTop = 29104
        mmWidth = 17992
        BandType = 4
      end
      object ppLabel12: TppLabel
        UserName = 'Label101'
        AutoSize = False
        Caption = 'Dep'#243'sitos en Banco'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 27781
        mmWidth = 35719
        BandType = 4
      end
      object ppLabel13: TppLabel
        UserName = 'Label13'
        AutoSize = False
        Caption = 'Devuelto Remesas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 35719
        mmWidth = 35719
        BandType = 4
      end
      object ppDBText4: TppDBText
        UserName = 'DBText4'
        AutoSize = True
        DataField = 'DEPEFE'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 179652
        mmTop = 27781
        mmWidth = 11377
        BandType = 4
      end
      object ppDBText5: TppDBText
        UserName = 'DBText5'
        AutoSize = True
        DataField = 'DEPREM'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 178859
        mmTop = 35719
        mmWidth = 12171
        BandType = 4
      end
      object ppLabel18: TppLabel
        UserName = 'Label18'
        AutoSize = False
        Caption = 'Devoluci'#243'n Excesos(Dev. FSC)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 39688
        mmWidth = 41275
        BandType = 4
      end
      object ppDBText6: TppDBText
        UserName = 'DBText6'
        AutoSize = True
        DataField = 'MONDEVEXCFSC'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 167217
        mmTop = 39688
        mmWidth = 23813
        BandType = 4
      end
      object ppLabel21: TppLabel
        UserName = 'Label21'
        AutoSize = False
        Caption = 'Sobrante Fisico'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 33602
        mmWidth = 28310
        BandType = 4
      end
      object ppDBText7: TppDBText
        UserName = 'DBText7'
        AutoSize = True
        DataField = 'INGSOB'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3175
        mmLeft = 97367
        mmTop = 33602
        mmWidth = 11113
        BandType = 4
      end
      object ppLabel22: TppLabel
        UserName = 'Label22'
        AutoSize = False
        Caption = 'Faltante Fisico'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 47890
        mmWidth = 28310
        BandType = 4
      end
      object ppDBText8: TppDBText
        UserName = 'DBText8'
        AutoSize = True
        DataField = 'EGRFAL'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3260
        mmLeft = 179685
        mmTop = 47890
        mmWidth = 11345
        BandType = 4
      end
      object ppLabel23: TppLabel
        UserName = 'Label23'
        AutoSize = False
        Caption = 'Devoluci'#243'n Boveda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 43656
        mmWidth = 35719
        BandType = 4
      end
      object ppDBText9: TppDBText
        UserName = 'DBText9'
        AutoSize = True
        DataField = 'DEVBOV'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3260
        mmLeft = 179177
        mmTop = 43656
        mmWidth = 11853
        BandType = 4
      end
      object ppLabel37: TppLabel
        UserName = 'Label37'
        AutoSize = False
        Caption = 'Dep'#243'sitos BN GesFon'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 31750
        mmWidth = 35719
        BandType = 4
      end
      object ppDBText13: TppDBText
        UserName = 'DBText13'
        AutoSize = True
        DataField = 'MONDEPBNGF'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3260
        mmLeft = 170751
        mmTop = 31750
        mmWidth = 20278
        BandType = 4
      end
      object ppLabel40: TppLabel
        UserName = 'Label40'
        AutoSize = False
        Caption = 'Redondeo Dinerario'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 52123
        mmWidth = 28310
        BandType = 4
      end
      object ppDBText14: TppDBText
        UserName = 'DBText14'
        AutoSize = True
        DataField = 'MONREDREC'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3260
        mmLeft = 172529
        mmTop = 52123
        mmWidth = 18500
        BandType = 4
      end
    end
    object ppFooterBand13: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand13: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 75142
      mmPrintPosition = 0
      object ppShape21: TppShape
        UserName = 'Shape201'
        mmHeight = 6350
        mmLeft = 134673
        mmTop = 68263
        mmWidth = 57679
        BandType = 7
      end
      object ppShape20: TppShape
        UserName = 'Shape20'
        mmHeight = 6350
        mmLeft = 52123
        mmTop = 68263
        mmWidth = 57679
        BandType = 7
      end
      object ppLabel263: TppLabel
        UserName = 'Label2'
        AutoSize = False
        Caption = 'RESUMEN GENERAL :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 35719
        mmTop = 3440
        mmWidth = 37306
        BandType = 7
      end
      object ppDBCalc51: TppDBCalc
        UserName = 'DBCalc2'
        AutoSize = True
        DataField = 'MONCUOT'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 81301
        mmTop = 26458
        mmWidth = 27178
        BandType = 7
      end
      object ppDBCalc55: TppDBCalc
        UserName = 'DBCalc57'
        AutoSize = True
        DataField = 'MONAPOR'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 81174
        mmTop = 30427
        mmWidth = 27305
        BandType = 7
      end
      object ppDBCalc61: TppDBCalc
        UserName = 'DBCalc66'
        AutoSize = True
        DataField = 'MONASIGN_BOV'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 71649
        mmTop = 17198
        mmWidth = 36830
        BandType = 7
      end
      object ppDBCalc63: TppDBCalc
        UserName = 'DBCalc56'
        AutoSize = True
        DataField = 'MONSER'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 83756
        mmTop = 34925
        mmWidth = 24723
        BandType = 7
      end
      object ppDBCalc67: TppDBCalc
        UserName = 'DBCalc60'
        AutoSize = True
        DataField = 'MONDEPCTA'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 160084
        mmTop = 16140
        mmWidth = 30946
        BandType = 7
      end
      object ppDBCalc68: TppDBCalc
        UserName = 'DBCalc602'
        AutoSize = True
        DataField = 'MONDESEM'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 161523
        mmTop = 20638
        mmWidth = 29506
        BandType = 7
      end
      object ppDBCalc69: TppDBCalc
        UserName = 'DBCalc71'
        AutoSize = True
        DataField = 'MONDEVOL'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 161904
        mmTop = 24871
        mmWidth = 29125
        BandType = 7
      end
      object ppDBCalc70: TppDBCalc
        UserName = 'DBCalc70'
        AutoSize = True
        DataField = 'MONDEVAPO'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 159745
        mmTop = 28840
        mmWidth = 31284
        BandType = 7
      end
      object ppDBCalc72: TppDBCalc
        UserName = 'DBCalc72'
        AutoSize = True
        DataField = 'MONOTROS'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 161566
        mmTop = 33073
        mmWidth = 29464
        BandType = 7
      end
      object ppDBCalc80: TppDBCalc
        UserName = 'DBCalc80'
        AutoSize = True
        DataField = 'MONING'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 84380
        mmTop = 69850
        mmWidth = 23834
        BandType = 7
      end
      object ppDBCalc82: TppDBCalc
        UserName = 'DBCalc82'
        AutoSize = True
        DataField = 'MONEGR'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 165703
        mmTop = 69586
        mmWidth = 25061
        BandType = 7
      end
      object ppDBCalc83: TppDBCalc
        UserName = 'DBCalc83'
        DataField = 'SALFINAL'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3704
        mmLeft = 105834
        mmTop = 3440
        mmWidth = 30692
        BandType = 7
      end
      object ppLabel253: TppLabel
        UserName = 'Label253'
        AutoSize = False
        Caption = 'Monto Asig. - Boveda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 17198
        mmWidth = 29633
        BandType = 7
      end
      object ppLabel254: TppLabel
        UserName = 'Label254'
        AutoSize = False
        Caption = 'Cuotas Pagadas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 26458
        mmWidth = 24342
        BandType = 7
      end
      object ppLabel255: TppLabel
        UserName = 'Label255'
        AutoSize = False
        Caption = 'Aportes Pagados'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 30427
        mmWidth = 23813
        BandType = 7
      end
      object ppLabel256: TppLabel
        UserName = 'Label256'
        AutoSize = False
        Caption = 'Cobranza X Servicios'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 34925
        mmWidth = 28310
        BandType = 7
      end
      object ppLabel258: TppLabel
        UserName = 'Label258'
        AutoSize = False
        Caption = 'INGRESOS'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold, fsUnderline]
        Transparent = True
        mmHeight = 3704
        mmLeft = 46831
        mmTop = 11377
        mmWidth = 21431
        BandType = 7
      end
      object ppLabel259: TppLabel
        UserName = 'Label259'
        AutoSize = False
        Caption = 'Total'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 55298
        mmTop = 69850
        mmWidth = 21431
        BandType = 7
      end
      object ppLabel260: TppLabel
        UserName = 'Label2701'
        AutoSize = False
        Caption = 'REMESA :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 89959
        mmTop = 3440
        mmWidth = 14288
        BandType = 7
      end
      object ppLabel261: TppLabel
        UserName = 'Label261'
        AutoSize = False
        Caption = 'EGRESOS'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold, fsUnderline]
        Transparent = True
        mmHeight = 3704
        mmLeft = 125413
        mmTop = 11113
        mmWidth = 21431
        BandType = 7
      end
      object ppLabel272: TppLabel
        UserName = 'Label272'
        AutoSize = False
        Caption = 'Depositos Cuenta Ahorros'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 125148
        mmTop = 16140
        mmWidth = 37306
        BandType = 7
      end
      object ppLabel273: TppLabel
        UserName = 'Label273'
        AutoSize = False
        Caption = 'Desembolso de Cr'#233'ditos'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 20638
        mmWidth = 31750
        BandType = 7
      end
      object ppLabel274: TppLabel
        UserName = 'Label274'
        AutoSize = False
        Caption = 'Devoluciones(Cuotas)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 24871
        mmWidth = 31221
        BandType = 7
      end
      object ppLabel275: TppLabel
        UserName = 'Label275'
        AutoSize = False
        Caption = 'Devoluciones(Aportes)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 28840
        mmWidth = 35719
        BandType = 7
      end
      object ppLabel276: TppLabel
        UserName = 'Label276'
        AutoSize = False
        Caption = 'Otros/Egresos'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 33073
        mmWidth = 35719
        BandType = 7
      end
      object ppLabel277: TppLabel
        UserName = 'Label277'
        AutoSize = False
        Caption = 'Total'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 137848
        mmTop = 69850
        mmWidth = 21431
        BandType = 7
      end
      object ppLabel9: TppLabel
        UserName = 'Label6'
        AutoSize = False
        Caption = 'Monto Asig. - Remesa'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 22225
        mmWidth = 29369
        BandType = 7
      end
      object ppDBCalc3: TppDBCalc
        UserName = 'DBCalc3'
        AutoSize = True
        DataField = 'MONASIGN_REM'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 71438
        mmTop = 22225
        mmWidth = 37042
        BandType = 7
      end
      object ppLabel71: TppLabel
        UserName = 'Label71'
        AutoSize = False
        Caption = 'Devoluci'#243'n all FSC'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46831
        mmTop = 39423
        mmWidth = 28310
        BandType = 7
      end
      object ppDBCalc31: TppDBCalc
        UserName = 'DBCalc31'
        AutoSize = True
        DataField = 'MONDEVFSC'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 77406
        mmTop = 39423
        mmWidth = 31073
        BandType = 7
      end
      object ppLabel16: TppLabel
        UserName = 'Label14'
        AutoSize = False
        Caption = 'Dep'#243'sitos BN GesFon'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 42333
        mmWidth = 35719
        BandType = 7
      end
      object ppLabel17: TppLabel
        UserName = 'Label17'
        AutoSize = False
        Caption = 'Devuelto Remesas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 46831
        mmWidth = 35719
        BandType = 7
      end
      object ppDBCalc7: TppDBCalc
        UserName = 'DBCalc6'
        AutoSize = True
        DataField = 'DEPEFE'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 167535
        mmTop = 37306
        mmWidth = 23495
        BandType = 7
      end
      object ppDBCalc8: TppDBCalc
        UserName = 'DBCalc7'
        AutoSize = True
        DataField = 'DEPREM'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 166646
        mmTop = 46831
        mmWidth = 24384
        BandType = 7
      end
      object ppLabel20: TppLabel
        UserName = 'Label20'
        AutoSize = False
        Caption = 'Devoluci'#243'n Excesos(Dev. FSC)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 51065
        mmWidth = 40217
        BandType = 7
      end
      object ppDBCalc10: TppDBCalc
        UserName = 'DBCalc702'
        AutoSize = True
        DataField = 'MONDEVEXCFSC'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 153438
        mmTop = 50800
        mmWidth = 37592
        BandType = 7
      end
      object ppLabel27: TppLabel
        UserName = 'Label27'
        AutoSize = False
        Caption = 'Sobrante Fisico'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 46567
        mmTop = 43921
        mmWidth = 28310
        BandType = 7
      end
      object ppDBCalc14: TppDBCalc
        UserName = 'DBCalc14'
        AutoSize = True
        DataField = 'INGSOB'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 84931
        mmTop = 43921
        mmWidth = 23283
        BandType = 7
      end
      object ppLabel28: TppLabel
        UserName = 'Label28'
        AutoSize = False
        Caption = 'Faltante Fisico'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 59531
        mmWidth = 28310
        BandType = 7
      end
      object ppLabel29: TppLabel
        UserName = 'Label29'
        AutoSize = False
        Caption = 'Devoluci'#243'n Boveda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 55298
        mmWidth = 35719
        BandType = 7
      end
      object ppDBCalc15: TppDBCalc
        UserName = 'DBCalc15'
        AutoSize = True
        DataField = 'DEVBOV'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 166857
        mmTop = 55298
        mmWidth = 24172
        BandType = 7
      end
      object ppDBCalc16: TppDBCalc
        UserName = 'DBCalc16'
        AutoSize = True
        DataField = 'EGRFAL'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 167408
        mmTop = 59531
        mmWidth = 23622
        BandType = 7
      end
      object ppLabel39: TppLabel
        UserName = 'Label39'
        AutoSize = False
        Caption = 'Dep'#243'sitos en Banco'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 37835
        mmWidth = 35719
        BandType = 7
      end
      object ppDBCalc21: TppDBCalc
        UserName = 'DBCalc21'
        AutoSize = True
        DataField = 'MONDEPBNGF'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 157068
        mmTop = 42069
        mmWidth = 33697
        BandType = 7
      end
      object ppLabel42: TppLabel
        UserName = 'Label42'
        AutoSize = False
        Caption = 'Redondeo Dinerario'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 125148
        mmTop = 63765
        mmWidth = 28310
        BandType = 7
      end
      object ppDBCalc23: TppDBCalc
        UserName = 'DBCalc23'
        AutoSize = True
        DataField = 'MONREDREC'
        DataPipeline = ppDBPipeline2
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline2'
        mmHeight = 3810
        mmLeft = 159449
        mmTop = 63765
        mmWidth = 31581
        BandType = 7
      end
    end
    object ppGroup10: TppGroup
      BreakName = 'OFDESID'
      DataPipeline = ppDBPipeline2
      OutlineSettings.CreateNode = True
      ReprintOnSubsequentPage = False
      UserName = 'Group10'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppDBPipeline2'
      object ppGroupHeaderBand10: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 11906
        mmPrintPosition = 0
        object ppShape16: TppShape
          UserName = 'Shape15'
          mmHeight = 5556
          mmLeft = 3175
          mmTop = 265
          mmWidth = 40217
          BandType = 3
          GroupNo = 0
        end
        object ppDBText90: TppDBText
          UserName = 'DBText62'
          DataField = 'OFDESNOM'
          DataPipeline = ppDBPipeline2
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3704
          mmLeft = 3704
          mmTop = 6615
          mmWidth = 59531
          BandType = 3
          GroupNo = 0
        end
        object ppLabel262: TppLabel
          UserName = 'Label3'
          AutoSize = False
          Caption = 'Origen de Operaciones'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3440
          mmLeft = 4763
          mmTop = 1588
          mmWidth = 34925
          BandType = 3
          GroupNo = 0
        end
      end
      object ppGroupFooterBand10: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 72496
        mmPrintPosition = 0
        object ppShape22: TppShape
          UserName = 'Shape22'
          mmHeight = 6350
          mmLeft = 134409
          mmTop = 66146
          mmWidth = 57679
          BandType = 5
          GroupNo = 0
        end
        object ppShape23: TppShape
          UserName = 'Shape202'
          mmHeight = 6350
          mmLeft = 51858
          mmTop = 66146
          mmWidth = 57679
          BandType = 5
          GroupNo = 0
        end
        object ppLabel278: TppLabel
          UserName = 'Label278'
          AutoSize = False
          Caption = 'RESUMEN :'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3810
          mmLeft = 18785
          mmTop = 3175
          mmWidth = 21167
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc84: TppDBCalc
          UserName = 'DBCalc84'
          AutoSize = True
          DataField = 'MONCUOT'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 81302
          mmTop = 24606
          mmWidth = 27178
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc85: TppDBCalc
          UserName = 'DBCalc85'
          AutoSize = True
          DataField = 'MONAPOR'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 81174
          mmTop = 28575
          mmWidth = 27305
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc86: TppDBCalc
          UserName = 'DBCalc86'
          AutoSize = True
          DataField = 'MONASIGN_BOV'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 71650
          mmTop = 15875
          mmWidth = 36830
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc87: TppDBCalc
          UserName = 'DBCalc87'
          AutoSize = True
          DataField = 'MONSER'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 83756
          mmTop = 33073
          mmWidth = 24723
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc88: TppDBCalc
          UserName = 'DBCalc603'
          AutoSize = True
          DataField = 'MONDEPCTA'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 160083
          mmTop = 15081
          mmWidth = 30946
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc89: TppDBCalc
          UserName = 'DBCalc89'
          AutoSize = True
          DataField = 'MONDESEM'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 161523
          mmTop = 19315
          mmWidth = 29506
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc90: TppDBCalc
          UserName = 'DBCalc90'
          AutoSize = True
          DataField = 'MONDEVOL'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 161904
          mmTop = 23283
          mmWidth = 29125
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc91: TppDBCalc
          UserName = 'DBCalc701'
          AutoSize = True
          DataField = 'MONDEVAPO'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 159745
          mmTop = 27252
          mmWidth = 31284
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc92: TppDBCalc
          UserName = 'DBCalc92'
          AutoSize = True
          DataField = 'MONOTROS'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 161566
          mmTop = 31485
          mmWidth = 29464
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc93: TppDBCalc
          UserName = 'DBCalc801'
          AutoSize = True
          DataField = 'MONING'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 84645
          mmTop = 67733
          mmWidth = 23834
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc94: TppDBCalc
          UserName = 'DBCalc94'
          AutoSize = True
          DataField = 'MONEGR'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 165968
          mmTop = 67469
          mmWidth = 25061
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc95: TppDBCalc
          UserName = 'DBCalc95'
          DataField = 'SALFINAL'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3704
          mmLeft = 108215
          mmTop = 3175
          mmWidth = 30692
          BandType = 5
          GroupNo = 0
        end
        object ppLabel279: TppLabel
          UserName = 'Label279'
          AutoSize = False
          Caption = 'Monto Asig. - Boveda'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 46831
          mmTop = 15875
          mmWidth = 30163
          BandType = 5
          GroupNo = 0
        end
        object ppLabel280: TppLabel
          UserName = 'Label280'
          AutoSize = False
          Caption = 'Cuotas Pagadas'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 46831
          mmTop = 24606
          mmWidth = 24342
          BandType = 5
          GroupNo = 0
        end
        object ppLabel281: TppLabel
          UserName = 'Label281'
          AutoSize = False
          Caption = 'Aportes Pagados'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 46831
          mmTop = 28575
          mmWidth = 23813
          BandType = 5
          GroupNo = 0
        end
        object ppLabel282: TppLabel
          UserName = 'Label282'
          AutoSize = False
          Caption = 'Cobranza X Servicios'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 46831
          mmTop = 33073
          mmWidth = 28310
          BandType = 5
          GroupNo = 0
        end
        object ppLabel283: TppLabel
          UserName = 'Label283'
          AutoSize = False
          Caption = 'INGRESOS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold, fsUnderline]
          Transparent = True
          mmHeight = 3810
          mmLeft = 46302
          mmTop = 10319
          mmWidth = 21431
          BandType = 5
          GroupNo = 0
        end
        object ppLabel284: TppLabel
          UserName = 'Label284'
          AutoSize = False
          Caption = 'Total'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3440
          mmLeft = 55033
          mmTop = 67733
          mmWidth = 21431
          BandType = 5
          GroupNo = 0
        end
        object ppLabel285: TppLabel
          UserName = 'Label285'
          AutoSize = False
          Caption = 'REMESA :'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3704
          mmLeft = 101865
          mmTop = 3175
          mmWidth = 14288
          BandType = 5
          GroupNo = 0
        end
        object ppLabel286: TppLabel
          UserName = 'Label286'
          AutoSize = False
          Caption = 'EGRESOS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold, fsUnderline]
          Transparent = True
          mmHeight = 3810
          mmLeft = 124884
          mmTop = 10054
          mmWidth = 21431
          BandType = 5
          GroupNo = 0
        end
        object ppLabel287: TppLabel
          UserName = 'Label287'
          AutoSize = False
          Caption = 'Depositos Cuenta Ahorros'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 125148
          mmTop = 15081
          mmWidth = 37306
          BandType = 5
          GroupNo = 0
        end
        object ppLabel288: TppLabel
          UserName = 'Label288'
          AutoSize = False
          Caption = 'Desembolso de Cr'#233'ditos'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 19315
          mmWidth = 31750
          BandType = 5
          GroupNo = 0
        end
        object ppLabel289: TppLabel
          UserName = 'Label289'
          AutoSize = False
          Caption = 'Devoluciones(Cuotas)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 23283
          mmWidth = 31221
          BandType = 5
          GroupNo = 0
        end
        object ppLabel290: TppLabel
          UserName = 'Label290'
          AutoSize = False
          Caption = 'Devoluciones(Aportes)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 27252
          mmWidth = 35719
          BandType = 5
          GroupNo = 0
        end
        object ppLabel291: TppLabel
          UserName = 'Label291'
          AutoSize = False
          Caption = 'Otros/Egresos'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 31485
          mmWidth = 35719
          BandType = 5
          GroupNo = 0
        end
        object ppLabel292: TppLabel
          UserName = 'Label292'
          AutoSize = False
          Caption = 'Total'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3440
          mmLeft = 137584
          mmTop = 67733
          mmWidth = 21431
          BandType = 5
          GroupNo = 0
        end
        object ppDBText101: TppDBText
          UserName = 'DBText1'
          DataField = 'OFDESNOM'
          DataPipeline = ppDBPipeline2
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3704
          mmLeft = 41540
          mmTop = 3175
          mmWidth = 50536
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc2: TppDBCalc
          UserName = 'DBCalc1'
          AutoSize = True
          DataField = 'MONASIGN_REM'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 71438
          mmTop = 20373
          mmWidth = 37042
          BandType = 5
          GroupNo = 0
        end
        object ppLabel8: TppLabel
          UserName = 'Label5'
          AutoSize = False
          Caption = 'Monto Asig. - Remesa'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 46831
          mmTop = 20373
          mmWidth = 30163
          BandType = 5
          GroupNo = 0
        end
        object ppLabel70: TppLabel
          UserName = 'Label70'
          AutoSize = False
          Caption = 'Devoluci'#243'n al FSC'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 46831
          mmTop = 37835
          mmWidth = 28310
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc30: TppDBCalc
          UserName = 'DBCalc30'
          AutoSize = True
          DataField = 'MONDEVFSC'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 77407
          mmTop = 37835
          mmWidth = 31073
          BandType = 5
          GroupNo = 0
        end
        object ppLabel14: TppLabel
          UserName = 'Label102'
          AutoSize = False
          Caption = 'Dep'#243'sitos en Banco'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 35983
          mmWidth = 35719
          BandType = 5
          GroupNo = 0
        end
        object ppLabel15: TppLabel
          UserName = 'Label15'
          AutoSize = False
          Caption = 'Devuelto Remesas'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 44979
          mmWidth = 35719
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc5: TppDBCalc
          UserName = 'DBCalc4'
          AutoSize = True
          DataField = 'DEPEFE'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 167535
          mmTop = 35983
          mmWidth = 23495
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc6: TppDBCalc
          UserName = 'DBCalc5'
          AutoSize = True
          DataField = 'DEPREM'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 166646
          mmTop = 44979
          mmWidth = 24384
          BandType = 5
          GroupNo = 0
        end
        object ppLabel19: TppLabel
          UserName = 'Label19'
          AutoSize = False
          Caption = 'Devoluci'#243'n Excesos(Dev. FSC)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 49477
          mmWidth = 40217
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc9: TppDBCalc
          UserName = 'DBCalc9'
          AutoSize = True
          DataField = 'MONDEVEXCFSC'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 153438
          mmTop = 49213
          mmWidth = 37592
          BandType = 5
          GroupNo = 0
        end
        object ppLabel24: TppLabel
          UserName = 'Label24'
          AutoSize = False
          Caption = 'Sobrante Fisico'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 46831
          mmTop = 42333
          mmWidth = 28310
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc11: TppDBCalc
          UserName = 'DBCalc301'
          AutoSize = True
          DataField = 'INGSOB'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 85196
          mmTop = 42333
          mmWidth = 23283
          BandType = 5
          GroupNo = 0
        end
        object ppLabel25: TppLabel
          UserName = 'Label25'
          AutoSize = False
          Caption = 'Faltante Fisico'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 57679
          mmWidth = 28310
          BandType = 5
          GroupNo = 0
        end
        object ppLabel26: TppLabel
          UserName = 'Label26'
          AutoSize = False
          Caption = 'Devoluci'#243'n Boveda'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 53446
          mmWidth = 35719
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc12: TppDBCalc
          UserName = 'DBCalc12'
          AutoSize = True
          DataField = 'DEVBOV'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 166858
          mmTop = 53446
          mmWidth = 24172
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc13: TppDBCalc
          UserName = 'DBCalc13'
          AutoSize = True
          DataField = 'EGRFAL'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 167408
          mmTop = 57679
          mmWidth = 23622
          BandType = 5
          GroupNo = 0
        end
        object ppLabel38: TppLabel
          UserName = 'Label38'
          AutoSize = False
          Caption = 'Dep'#243'sitos BN GesFon'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 124884
          mmTop = 40481
          mmWidth = 35719
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc20: TppDBCalc
          UserName = 'DBCalc20'
          AutoSize = True
          DataField = 'MONDEPBNGF'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 157333
          mmTop = 40481
          mmWidth = 33697
          BandType = 5
          GroupNo = 0
        end
        object ppLabel41: TppLabel
          UserName = 'Label41'
          AutoSize = False
          Caption = 'Redondeo Dinerario'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3175
          mmLeft = 125148
          mmTop = 61913
          mmWidth = 28310
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc22: TppDBCalc
          UserName = 'DBCalc22'
          AutoSize = True
          DataField = 'MONREDREC'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 9
          Font.Style = [fsBold]
          ResetGroup = ppGroup10
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3810
          mmLeft = 159449
          mmTop = 61913
          mmWidth = 31581
          BandType = 5
          GroupNo = 0
        end
      end
    end
    object ppGroup12: TppGroup
      BreakName = 'USUARIO'
      DataPipeline = ppDBPipeline2
      OutlineSettings.CreateNode = True
      ReprintOnSubsequentPage = False
      UserName = 'Group12'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppDBPipeline2'
      object ppGroupHeaderBand12: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 7408
        mmPrintPosition = 0
        object ppDBText98: TppDBText
          UserName = 'DBText98'
          DataField = 'USERNOM'
          DataPipeline = ppDBPipeline2
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3175
          mmLeft = 41275
          mmTop = 2117
          mmWidth = 50800
          BandType = 3
          GroupNo = 1
        end
        object ppDBText89: TppDBText
          UserName = 'DBText89'
          DataField = 'SALFINAL'
          DataPipeline = ppDBPipeline2
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBPipeline2'
          mmHeight = 3440
          mmLeft = 117211
          mmTop = 1852
          mmWidth = 21696
          BandType = 3
          GroupNo = 1
        end
        object ppLabel270: TppLabel
          UserName = 'Label270'
          AutoSize = False
          Caption = 'REMESA :'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3440
          mmLeft = 101865
          mmTop = 1852
          mmWidth = 14288
          BandType = 3
          GroupNo = 1
        end
        object ppLabel271: TppLabel
          UserName = 'Label271'
          AutoSize = False
          Caption = 'Cajero(a)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 8
          Font.Style = [fsBold, fsUnderline]
          Transparent = True
          mmHeight = 3440
          mmLeft = 24606
          mmTop = 1852
          mmWidth = 14552
          BandType = 3
          GroupNo = 1
        end
      end
      object ppGroupFooterBand12: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 0
        mmPrintPosition = 0
      end
    end
  end
  object ppDBPipeline2: TppDBPipeline
    DataSource = DM1.dsQry
    UserName = 'DbRes2'
    Left = 160
    Top = 96
  end
  object ppDBPipeline3: TppDBPipeline
    DataSource = DM1.dsQry
    UserName = 'DbRes3'
    Left = 200
    Top = 96
  end
  object Resumen: TppReport
    AutoStop = False
    DataPipeline = ppDBPipeline3
    PassSetting = psTwoPass
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.Orientation = poLandscape
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 210000
    PrinterSetup.mmPaperWidth = 297000
    PrinterSetup.PaperSize = 9
    Template.FileName = 'C:\Fuentes Medida\Caja\SRC201206\ResLiqCaj1.rtm'
    Units = utMillimeters
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 200
    Top = 112
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'ppDBPipeline3'
    object ppHeaderBand14: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 30163
      mmPrintPosition = 0
      object ppShape24: TppShape
        UserName = 'Shape15'
        Brush.Color = clSilver
        mmHeight = 9790
        mmLeft = 0
        mmTop = 20373
        mmWidth = 284163
        BandType = 0
      end
      object ppLabel293: TppLabel
        UserName = 'LblTitCal4'
        AutoSize = False
        Caption = 'RESUMEN DE LIQUIDACIONES DE CAJA A NIVEL NACIONAL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 5027
        mmLeft = 43656
        mmTop = 6350
        mmWidth = 196850
        BandType = 0
      end
      object ppLabel294: TppLabel
        UserName = 'Label930'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 265
        mmTop = 1323
        mmWidth = 34396
        BandType = 0
      end
      object ppLabel295: TppLabel
        UserName = 'Label931'
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3175
        mmLeft = 0
        mmTop = 5821
        mmWidth = 34396
        BandType = 0
      end
      object ppLabel296: TppLabel
        UserName = 'Label932'
        Caption = 'Fecha  '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 247650
        mmTop = 1588
        mmWidth = 8996
        BandType = 0
      end
      object ppLabel297: TppLabel
        UserName = 'Label933'
        Caption = 'Hora     '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 247650
        mmTop = 5821
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel298: TppLabel
        UserName = 'Label934'
        Caption = 'Pag     '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 247650
        mmTop = 10054
        mmWidth = 10054
        BandType = 0
      end
      object ppSystemVariable40: TppSystemVariable
        UserName = 'SystemVariable92'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 262203
        mmTop = 1588
        mmWidth = 16140
        BandType = 0
      end
      object ppSystemVariable41: TppSystemVariable
        UserName = 'SystemVariable93'
        VarType = vtTime
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 262203
        mmTop = 5821
        mmWidth = 16404
        BandType = 0
      end
      object ppSystemVariable42: TppSystemVariable
        UserName = 'SystemVariable94'
        VarType = vtPageNo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 262203
        mmTop = 10054
        mmWidth = 1323
        BandType = 0
      end
      object ppLabel299: TppLabel
        UserName = 'Label935'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 259821
        mmTop = 10054
        mmWidth = 1588
        BandType = 0
      end
      object ppLabel300: TppLabel
        UserName = 'Label5304'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 259821
        mmTop = 5821
        mmWidth = 1588
        BandType = 0
      end
      object ppLabel301: TppLabel
        UserName = 'Label937'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 259821
        mmTop = 1588
        mmWidth = 1588
        BandType = 0
      end
      object xTit02: TppLabel
        UserName = 'xTit02'
        AutoSize = False
        Caption = 'OPERACIONES REALIZADAS DEL 01/01/2012 AL  30/06/2012'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 43392
        mmTop = 13494
        mmWidth = 196586
        BandType = 0
      end
      object ppLabel303: TppLabel
        UserName = 'Label1'
        Caption = 'Cuotas Pagadas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 62442
        mmTop = 21431
        mmWidth = 24606
        BandType = 0
      end
      object ppLabel306: TppLabel
        UserName = 'Label213'
        Caption = 'Aportes Pagados'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 87313
        mmTop = 21431
        mmWidth = 25665
        BandType = 0
      end
      object ppLabel307: TppLabel
        UserName = 'Label214'
        AutoSize = False
        Caption = 'Boveda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 30427
        mmTop = 25665
        mmWidth = 13229
        BandType = 0
      end
      object ppLabel308: TppLabel
        UserName = 'Label225'
        AutoSize = False
        Caption = 'Monto Asignado'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 31485
        mmTop = 21431
        mmWidth = 28046
        BandType = 0
      end
      object ppLabel318: TppLabel
        UserName = 'Label3'
        Caption = 'Orig'#233'n de'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3387
        mmLeft = 4233
        mmTop = 21431
        mmWidth = 18785
        BandType = 0
      end
      object ppLabel309: TppLabel
        UserName = 'Label309'
        Caption = 'Servicios'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 114300
        mmTop = 25665
        mmWidth = 12700
        BandType = 0
      end
      object ppLabel310: TppLabel
        UserName = 'Label310'
        Caption = 'Cobranza'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 114300
        mmTop = 21431
        mmWidth = 12965
        BandType = 0
      end
      object ppLabel311: TppLabel
        UserName = 'Label311'
        Caption = 'Cta.Ahorro'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3387
        mmLeft = 157427
        mmTop = 25665
        mmWidth = 14647
        BandType = 0
      end
      object ppLabel312: TppLabel
        UserName = 'Label3101'
        Caption = 'Dep'#243'sitos'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3387
        mmLeft = 157427
        mmTop = 21431
        mmWidth = 13674
        BandType = 0
      end
      object ppLabel314: TppLabel
        UserName = 'Label314'
        Caption = 'Desembolso Cr'#233'd'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 192352
        mmTop = 21431
        mmWidth = 27781
        BandType = 0
      end
      object ppLabel315: TppLabel
        UserName = 'Label315'
        Caption = 'Cuotas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 221721
        mmTop = 25665
        mmWidth = 10583
        BandType = 0
      end
      object ppLabel316: TppLabel
        UserName = 'Label316'
        Caption = 'Devoluciones'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 223573
        mmTop = 21431
        mmWidth = 23283
        BandType = 0
      end
      object ppLabel317: TppLabel
        UserName = 'Label317'
        Caption = 'Aportes'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 235215
        mmTop = 25665
        mmWidth = 12700
        BandType = 0
      end
      object ppLabel321: TppLabel
        UserName = 'Label321'
        Caption = 'Egresos'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 250032
        mmTop = 25665
        mmWidth = 12965
        BandType = 0
      end
      object ppLabel322: TppLabel
        UserName = 'Label3201'
        Caption = 'Otros'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 251619
        mmTop = 21431
        mmWidth = 9525
        BandType = 0
      end
      object ppLabel313: TppLabel
        UserName = 'Label313'
        Caption = 'Importe'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 194734
        mmTop = 25665
        mmWidth = 13229
        BandType = 0
      end
      object ppLabel2: TppLabel
        UserName = 'Label5'
        Caption = 'Cant.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 211667
        mmTop = 25665
        mmWidth = 7144
        BandType = 0
      end
      object ppLine6: TppLine
        UserName = 'Line6'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 29369
        mmTop = 20373
        mmWidth = 794
        BandType = 0
      end
      object ppLine5: TppLine
        UserName = 'Line5'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 62442
        mmTop = 20638
        mmWidth = 794
        BandType = 0
      end
      object ppLine7: TppLine
        UserName = 'Line7'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 86784
        mmTop = 20373
        mmWidth = 1058
        BandType = 0
      end
      object ppLine8: TppLine
        UserName = 'Line8'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 112713
        mmTop = 20638
        mmWidth = 794
        BandType = 0
      end
      object ppLine9: TppLine
        UserName = 'Line9'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 128588
        mmTop = 20373
        mmWidth = 794
        BandType = 0
      end
      object ppLine10: TppLine
        UserName = 'Line10'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 172773
        mmTop = 20373
        mmWidth = 794
        BandType = 0
      end
      object ppLine11: TppLine
        UserName = 'Line11'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 220398
        mmTop = 20373
        mmWidth = 265
        BandType = 0
      end
      object ppLine12: TppLine
        UserName = 'Line12'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 248709
        mmTop = 20638
        mmWidth = 1058
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label6'
        AutoSize = False
        Caption = 'Importe'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 87577
        mmTop = 25665
        mmWidth = 12965
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label7'
        AutoSize = False
        Caption = 'Cant.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 103188
        mmTop = 25665
        mmWidth = 8731
        BandType = 0
      end
      object ppLabel5: TppLabel
        UserName = 'Label8'
        AutoSize = False
        Caption = 'Importe'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 64029
        mmTop = 25665
        mmWidth = 12965
        BandType = 0
      end
      object ppLabel6: TppLabel
        UserName = 'Label9'
        AutoSize = False
        Caption = 'Cant.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 77788
        mmTop = 25665
        mmWidth = 8731
        BandType = 0
      end
      object ppLine32: TppLine
        UserName = 'Line101'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 143934
        mmTop = 20373
        mmWidth = 794
        BandType = 0
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        Caption = 'Cobranza'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 129911
        mmTop = 21431
        mmWidth = 12965
        BandType = 0
      end
      object ppLabel11: TppLabel
        UserName = 'Label11'
        Caption = 'Dev.al FSC'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 2921
        mmLeft = 129911
        mmTop = 25929
        mmWidth = 12573
        BandType = 0
      end
      object ppLabel30: TppLabel
        UserName = 'Label30'
        Caption = 'Operaciones'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 3175
        mmTop = 25665
        mmWidth = 21167
        BandType = 0
      end
      object ppLine35: TppLine
        UserName = 'Line35'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 156104
        mmTop = 20638
        mmWidth = 794
        BandType = 0
      end
      object ppLabel31: TppLabel
        UserName = 'Label31'
        Caption = 'Sobrante'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 2921
        mmLeft = 144727
        mmTop = 21431
        mmWidth = 10583
        BandType = 0
      end
      object ppLabel32: TppLabel
        UserName = 'Label32'
        Caption = 'F'#237'sico'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3387
        mmLeft = 145786
        mmTop = 25665
        mmWidth = 8213
        BandType = 0
      end
      object ppLine38: TppLine
        UserName = 'Line38'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 263526
        mmTop = 20638
        mmWidth = 1058
        BandType = 0
      end
      object ppLabel33: TppLabel
        UserName = 'Label33'
        Caption = 'Faltante'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 2921
        mmLeft = 264584
        mmTop = 21431
        mmWidth = 9313
        BandType = 0
      end
      object ppLabel34: TppLabel
        UserName = 'Label34'
        Caption = 'F'#237'sico'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3387
        mmLeft = 265113
        mmTop = 25665
        mmWidth = 8213
        BandType = 0
      end
      object ppLabel1: TppLabel
        UserName = 'Label4'
        AutoSize = False
        Caption = 'Remesa'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3440
        mmLeft = 47096
        mmTop = 25665
        mmWidth = 13229
        BandType = 0
      end
      object ppLine2: TppLine
        UserName = 'Line102'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 191823
        mmTop = 20638
        mmWidth = 794
        BandType = 0
      end
      object ppLabel35: TppLabel
        UserName = 'Label35'
        Caption = 'Dep'#243'sitos'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3387
        mmLeft = 173832
        mmTop = 21431
        mmWidth = 17463
        BandType = 0
      end
      object ppLabel36: TppLabel
        UserName = 'Label36'
        Caption = 'BN-GesFon'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3387
        mmLeft = 173832
        mmTop = 25665
        mmWidth = 17198
        BandType = 0
      end
      object ppLine31: TppLine
        UserName = 'Line31'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 9525
        mmLeft = 274903
        mmTop = 20638
        mmWidth = 1058
        BandType = 0
      end
      object ppLabel43: TppLabel
        UserName = 'Label43'
        Caption = 'Redo.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 2921
        mmLeft = 275961
        mmTop = 21431
        mmWidth = 6773
        BandType = 0
      end
      object ppLabel44: TppLabel
        UserName = 'Label44'
        Caption = 'Dine.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3387
        mmLeft = 275961
        mmTop = 25665
        mmWidth = 6943
        BandType = 0
      end
    end
    object ppDetailBand14: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 4498
      mmPrintPosition = 0
      object ppDBText102: TppDBText
        UserName = 'DBText66'
        DataField = 'MONCUOT'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 63765
        mmTop = 794
        mmWidth = 13758
        BandType = 4
      end
      object ppDBText103: TppDBText
        UserName = 'DBText67'
        DataField = 'MONAPOR'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 88106
        mmTop = 794
        mmWidth = 14817
        BandType = 4
      end
      object ppDBText104: TppDBText
        UserName = 'DBText65'
        AutoSize = True
        DataField = 'OFDESID'
        DataPipeline = ppDBPipeline3
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2879
        mmLeft = 1058
        mmTop = 794
        mmWidth = 10880
        BandType = 4
      end
      object ppDBText105: TppDBText
        UserName = 'DBText62'
        DataField = 'OFDESNOM'
        DataPipeline = ppDBPipeline3
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2879
        mmLeft = 5027
        mmTop = 794
        mmWidth = 23813
        BandType = 4
      end
      object ppDBText106: TppDBText
        UserName = 'DBText79'
        DataField = 'MONSER'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 114565
        mmTop = 794
        mmWidth = 13494
        BandType = 4
      end
      object ppDBText107: TppDBText
        UserName = 'DBText80'
        DataField = 'MONDEVOL'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 221192
        mmTop = 794
        mmWidth = 13229
        BandType = 4
      end
      object ppDBText108: TppDBText
        UserName = 'DBText71'
        DataField = 'MONASIGN_BOV'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 30163
        mmTop = 794
        mmWidth = 15610
        BandType = 4
      end
      object ppDBText109: TppDBText
        UserName = 'DBText801'
        DataField = 'MONDEPCTA'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 157163
        mmTop = 794
        mmWidth = 14817
        BandType = 4
      end
      object ppDBText110: TppDBText
        UserName = 'DBText82'
        DataField = 'MONDESEM'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 193411
        mmTop = 794
        mmWidth = 16404
        BandType = 4
      end
      object ppDBText111: TppDBText
        UserName = 'DBText83'
        DataField = 'MONDEVAPO'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 235215
        mmTop = 794
        mmWidth = 13229
        BandType = 4
      end
      object ppDBText112: TppDBText
        UserName = 'DBText84'
        DataField = 'MONOTROS'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 249767
        mmTop = 794
        mmWidth = 13494
        BandType = 4
      end
      object ppDBText113: TppDBText
        UserName = 'DBText113'
        DataField = 'CUOMOV'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 78581
        mmTop = 794
        mmWidth = 7938
        BandType = 4
      end
      object ppDBText114: TppDBText
        UserName = 'DBText114'
        DataField = 'APOMOV'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 104246
        mmTop = 794
        mmWidth = 7938
        BandType = 4
      end
      object ppDBText115: TppDBText
        UserName = 'DBText115'
        DataField = 'DESMOV'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 211403
        mmTop = 794
        mmWidth = 7938
        BandType = 4
      end
      object ppLine1: TppLine
        UserName = 'Line2'
        Position = lpBottom
        Weight = 0.750000000000000000
        mmHeight = 794
        mmLeft = 0
        mmTop = 3704
        mmWidth = 283898
        BandType = 4
      end
      object ppLine4: TppLine
        UserName = 'Line3'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 29369
        mmTop = 0
        mmWidth = 529
        BandType = 4
      end
      object ppLine13: TppLine
        UserName = 'Line13'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 248709
        mmTop = 0
        mmWidth = 794
        BandType = 4
      end
      object ppLine15: TppLine
        UserName = 'Line15'
        Position = lpRight
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 274903
        mmTop = 0
        mmWidth = 529
        BandType = 4
      end
      object ppLine17: TppLine
        UserName = 'Line17'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 220398
        mmTop = 0
        mmWidth = 529
        BandType = 4
      end
      object ppLine19: TppLine
        UserName = 'Line19'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 172773
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppLine21: TppLine
        UserName = 'Line21'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 128588
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppLine23: TppLine
        UserName = 'Line23'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 112713
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppLine25: TppLine
        UserName = 'Line25'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 86784
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppLine26: TppLine
        UserName = 'Line26'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 62442
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppLine27: TppLine
        UserName = 'Line27'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 0
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppDBText1: TppDBText
        UserName = 'DBText1'
        DataField = 'MONASIGN_REM'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 46567
        mmTop = 794
        mmWidth = 15875
        BandType = 4
      end
      object ppLine33: TppLine
        UserName = 'Line33'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 143934
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppDBText3: TppDBText
        UserName = 'DBText3'
        DataField = 'MONDEVFSC'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 129911
        mmTop = 794
        mmWidth = 13229
        BandType = 4
      end
      object ppLine36: TppLine
        UserName = 'Line36'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 156104
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppLine37: TppLine
        UserName = 'Line37'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 263526
        mmTop = 0
        mmWidth = 794
        BandType = 4
      end
      object ppDBText10: TppDBText
        UserName = 'DBText10'
        DataField = 'INGSOB'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 145521
        mmTop = 794
        mmWidth = 8996
        BandType = 4
      end
      object ppDBText11: TppDBText
        UserName = 'DBText101'
        DataField = 'EGRFAL'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 264848
        mmTop = 794
        mmWidth = 9260
        BandType = 4
      end
      object ppLine3: TppLine
        UserName = 'Line1'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 191823
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppDBText12: TppDBText
        UserName = 'DBText12'
        DataField = 'MONDEPBNGF'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 175155
        mmTop = 794
        mmWidth = 14817
        BandType = 4
      end
      object ppDBText15: TppDBText
        UserName = 'DBText15'
        DataField = 'MONREDREC'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 275961
        mmTop = 794
        mmWidth = 7144
        BandType = 4
      end
      object ppLine42: TppLine
        UserName = 'Line42'
        Position = lpRight
        Weight = 0.750000000000000000
        mmHeight = 4498
        mmLeft = 283634
        mmTop = 0
        mmWidth = 529
        BandType = 4
      end
    end
    object ppFooterBand14: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand14: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 6615
      mmPrintPosition = 0
      object ppShape1: TppShape
        UserName = 'Shape1'
        Brush.Color = clSilver
        mmHeight = 6615
        mmLeft = 0
        mmTop = 0
        mmWidth = 284163
        BandType = 7
      end
      object ppLabel319: TppLabel
        UserName = 'Label2'
        AutoSize = False
        Caption = 'TOTAL GENERAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 2381
        mmTop = 1588
        mmWidth = 24342
        BandType = 7
      end
      object ppDBCalc96: TppDBCalc
        UserName = 'DBCalc2'
        DataField = 'MONCUOT'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 63765
        mmTop = 2117
        mmWidth = 13758
        BandType = 7
      end
      object ppDBCalc97: TppDBCalc
        UserName = 'DBCalc57'
        DataField = 'MONAPOR'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 87842
        mmTop = 2117
        mmWidth = 14817
        BandType = 7
      end
      object ppDBCalc98: TppDBCalc
        UserName = 'DBCalc66'
        DataField = 'MONASIGN_BOV'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 30163
        mmTop = 2117
        mmWidth = 15610
        BandType = 7
      end
      object ppDBCalc99: TppDBCalc
        UserName = 'DBCalc56'
        DataField = 'MONSER'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 114565
        mmTop = 2117
        mmWidth = 13494
        BandType = 7
      end
      object ppDBCalc100: TppDBCalc
        UserName = 'DBCalc60'
        DataField = 'MONDEPCTA'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 157163
        mmTop = 2117
        mmWidth = 14817
        BandType = 7
      end
      object ppDBCalc101: TppDBCalc
        UserName = 'DBCalc602'
        DataField = 'MONDESEM'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 193411
        mmTop = 2117
        mmWidth = 16404
        BandType = 7
      end
      object ppDBCalc102: TppDBCalc
        UserName = 'DBCalc71'
        DataField = 'MONDEVOL'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 221457
        mmTop = 2117
        mmWidth = 13229
        BandType = 7
      end
      object ppDBCalc103: TppDBCalc
        UserName = 'DBCalc79'
        DataField = 'MONDEVAPO'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 235480
        mmTop = 2117
        mmWidth = 13229
        BandType = 7
      end
      object ppDBCalc104: TppDBCalc
        UserName = 'DBCalc81'
        DataField = 'MONOTROS'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 249767
        mmTop = 2117
        mmWidth = 13494
        BandType = 7
      end
      object ppDBCalc105: TppDBCalc
        UserName = 'DBCalc105'
        DataField = 'CUOMOV'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 78581
        mmTop = 2117
        mmWidth = 7938
        BandType = 7
      end
      object ppDBCalc106: TppDBCalc
        UserName = 'DBCalc106'
        DataField = 'APOMOV'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 103981
        mmTop = 2117
        mmWidth = 8202
        BandType = 7
      end
      object ppDBCalc107: TppDBCalc
        UserName = 'DBCalc107'
        DataField = 'DESMOV'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 211403
        mmTop = 2117
        mmWidth = 7938
        BandType = 7
      end
      object ppLine14: TppLine
        UserName = 'Line14'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 248709
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppLine18: TppLine
        UserName = 'Line18'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 172773
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppLine20: TppLine
        UserName = 'Line20'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 143934
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppLine22: TppLine
        UserName = 'Line201'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 128588
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppLine24: TppLine
        UserName = 'Line24'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 112713
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppLine28: TppLine
        UserName = 'Line28'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 86784
        mmTop = 265
        mmWidth = 7938
        BandType = 7
      end
      object ppLine29: TppLine
        UserName = 'Line29'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 62442
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppLine30: TppLine
        UserName = 'Line30'
        Position = lpLeft
        Weight = 0.500000000000000000
        mmHeight = 6085
        mmLeft = 29369
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppDBCalc1: TppDBCalc
        UserName = 'DBCalc1'
        DataField = 'MONASIGN_REM'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 46567
        mmTop = 2117
        mmWidth = 15875
        BandType = 7
      end
      object ppLine34: TppLine
        UserName = 'Line202'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 220398
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppDBCalc4: TppDBCalc
        UserName = 'DBCalc601'
        DataField = 'MONDEVFSC'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 129911
        mmTop = 2117
        mmWidth = 13229
        BandType = 7
      end
      object ppDBCalc17: TppDBCalc
        UserName = 'DBCalc17'
        DataField = 'INGSOB'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 145521
        mmTop = 2117
        mmWidth = 8996
        BandType = 7
      end
      object ppLine39: TppLine
        UserName = 'Line203'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 156104
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppLine40: TppLine
        UserName = 'Line40'
        Position = lpLeft
        Weight = 0.500000000000000000
        mmHeight = 6085
        mmLeft = 263526
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppDBCalc18: TppDBCalc
        UserName = 'DBCalc18'
        DataField = 'EGRFAL'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 264848
        mmTop = 2117
        mmWidth = 9260
        BandType = 7
      end
      object ppLine16: TppLine
        UserName = 'Line16'
        Position = lpLeft
        Weight = 0.750000000000000000
        mmHeight = 6085
        mmLeft = 191823
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppDBCalc19: TppDBCalc
        UserName = 'DBCalc604'
        DataField = 'MONDEPBNGF'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 175419
        mmTop = 2117
        mmWidth = 14817
        BandType = 7
      end
      object ppLine41: TppLine
        UserName = 'Line401'
        Position = lpLeft
        Weight = 0.500000000000000000
        mmHeight = 6085
        mmLeft = 274903
        mmTop = 265
        mmWidth = 794
        BandType = 7
      end
      object ppDBCalc24: TppDBCalc
        UserName = 'DBCalc24'
        DataField = 'MONREDREC'
        DataPipeline = ppDBPipeline3
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline3'
        mmHeight = 2910
        mmLeft = 275961
        mmTop = 2117
        mmWidth = 7144
        BandType = 7
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
end
