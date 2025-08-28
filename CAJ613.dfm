object fComAnulados: TfComAnulados
  Left = 270
  Top = 319
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'REPORTE DE ANULADOS'
  ClientHeight = 135
  ClientWidth = 529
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
  DesignSize = (
    529
    135)
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 19
    Top = 77
    Width = 85
    Height = 15
    Caption = 'Fecha De Inicio'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label1: TLabel
    Left = 136
    Top = 77
    Width = 71
    Height = 15
    Caption = 'Fecha De Fin'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DtpFecIni: TDateTimePicker
    Left = 12
    Top = 95
    Width = 103
    Height = 25
    CalColors.TextColor = clBtnText
    Date = 37814.561222696760000000
    Time = 37814.561222696760000000
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object DtpFecFin: TDateTimePicker
    Left = 128
    Top = 95
    Width = 103
    Height = 25
    CalColors.TextColor = clBtnText
    Date = 37814.561222696760000000
    Time = 37814.561222696760000000
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object BitImprimir: TBitBtn
    Left = 248
    Top = 90
    Width = 85
    Height = 31
    Anchors = [akTop, akRight]
    Caption = 'Imprimir'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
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
    Spacing = 5
  end
  object BitExporta: TBitBtn
    Left = 341
    Top = 90
    Width = 85
    Height = 31
    Anchors = [akTop, akRight]
    Caption = 'Exportar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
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
    Spacing = 5
  end
  object z2bbtnSalir: TfcShapeBtn
    Left = 435
    Top = 90
    Width = 85
    Height = 31
    Cursor = crHandPoint
    Hint = 'Salir'
    Caption = 'Salir'
    Color = clBtnFace
    DitherColor = clWhite
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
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
    Spacing = 5
    TabOrder = 4
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = z2bbtnSalirClick
  end
  object dtgData: TDBGrid
    Left = 147
    Top = 147
    Width = 22
    Height = 22
    DataSource = DM1.dsQry
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    ReadOnly = True
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    Visible = False
  end
  object rgTipo: TRadioGroup
    Left = 12
    Top = 6
    Width = 505
    Height = 51
    Columns = 2
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Arial'
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      'Comprobantes Anulados'
      'Montos Asignados Anulados')
    ParentFont = False
    TabOrder = 6
  end
  object DataAnulados: TppDBPipeline
    DataSource = DM1.dsQry
    UserName = 'DBRefPago1'
    Left = 484
    Top = 21
  end
  object RepoAnulados: TppReport
    AutoStop = False
    DataPipeline = DataAnulados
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
    Template.FileName = 'C:\Fuentes Medida\Caja\SRC201206\RepfPago1.rtm'
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 484
    Top = 54
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'DataAnulados'
    object ppHeaderBand18: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 27252
      mmPrintPosition = 0
      object ppLabel395: TppLabel
        UserName = 'Label11'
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
      object ppLabel396: TppLabel
        UserName = 'Label101'
        Caption = 'M'#243'dulo de Caja y B'#243'veda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3260
        mmLeft = 0
        mmTop = 4498
        mmWidth = 32343
        BandType = 0
      end
      object ppLabel397: TppLabel
        UserName = 'Label13'
        Caption = 'Fecha '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 0
        mmWidth = 7938
        BandType = 0
      end
      object ppLabel398: TppLabel
        UserName = 'Label102'
        Caption = 'Hora '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 4498
        mmWidth = 6350
        BandType = 0
      end
      object ppLabel399: TppLabel
        UserName = 'Label103'
        Caption = 'Pag '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163777
        mmTop = 8996
        mmWidth = 5080
        BandType = 0
      end
      object ppSystemVariable52: TppSystemVariable
        UserName = 'SystemVariable1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175684
        mmTop = 265
        mmWidth = 16140
        BandType = 0
      end
      object ppSystemVariable53: TppSystemVariable
        UserName = 'SystemVariable2'
        VarType = vtTime
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175419
        mmTop = 5027
        mmWidth = 16404
        BandType = 0
      end
      object ppSystemVariable54: TppSystemVariable
        UserName = 'SystemVariable3'
        VarType = vtPageNo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 175684
        mmTop = 9260
        mmWidth = 1323
        BandType = 0
      end
      object xLabel01: TppLabel
        UserName = 'Label12'
        AutoSize = False
        Caption = 'REPORTE DE COMPROBANTES ANULADOS - A NIVEL NACIONAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 3704
        mmTop = 15875
        mmWidth = 183092
        BandType = 0
      end
      object ppLabel401: TppLabel
        UserName = 'Label20'
        Caption = ' :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 172244
        mmTop = 0
        mmWidth = 2646
        BandType = 0
      end
      object ppLabel402: TppLabel
        UserName = 'Label201'
        Caption = ' :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 172244
        mmTop = 4498
        mmWidth = 2646
        BandType = 0
      end
      object ppLabel403: TppLabel
        UserName = 'Label202'
        Caption = ' :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 172244
        mmTop = 9260
        mmWidth = 2646
        BandType = 0
      end
      object xLabel02: TppLabel
        UserName = 'Label104'
        AutoSize = False
        Caption = 'Del 01/01/2012 Al 06/08/2012'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 3704
        mmTop = 20902
        mmWidth = 183092
        BandType = 0
      end
    end
    object ppDetailBand18: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 10848
      mmPrintPosition = 0
      object ppShape49: TppShape
        UserName = 'Shape49'
        Pen.Style = psInsideFrame
        mmHeight = 9790
        mmLeft = 3440
        mmTop = 265
        mmWidth = 199496
        BandType = 4
      end
      object ppDBText151: TppDBText
        UserName = 'DBText2'
        DataField = 'USEID'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 4763
        mmTop = 1323
        mmWidth = 4763
        BandType = 4
      end
      object ppDBText152: TppDBText
        UserName = 'DBText3'
        DataField = 'ASOCODMOD'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 12171
        mmTop = 1323
        mmWidth = 15346
        BandType = 4
      end
      object ppDBText153: TppDBText
        UserName = 'DBText4'
        DataField = 'ASOAPENOM'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 30427
        mmTop = 1323
        mmWidth = 53181
        BandType = 4
      end
      object ppDBText154: TppDBText
        UserName = 'DBText5'
        DataField = 'ASODNI'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 85196
        mmTop = 1323
        mmWidth = 12965
        BandType = 4
      end
      object ppDBText155: TppDBText
        UserName = 'DBText6'
        DataField = 'TRANSMTO'
        DataPipeline = DataAnulados
        DisplayFormat = '###,###,###.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 185209
        mmTop = 1323
        mmWidth = 16404
        BandType = 4
      end
      object ppDBText158: TppDBText
        UserName = 'DBText158'
        DataField = 'TRANSNOPE'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 100013
        mmTop = 1323
        mmWidth = 19844
        BandType = 4
      end
      object ppDBText159: TppDBText
        UserName = 'DBText159'
        DataField = 'OBSANULA'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2910
        mmLeft = 15875
        mmTop = 5556
        mmWidth = 145786
        BandType = 4
      end
      object ppLabel409: TppLabel
        UserName = 'Label409'
        Caption = 'Motivo : '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 2879
        mmLeft = 4763
        mmTop = 5556
        mmWidth = 9186
        BandType = 4
      end
      object ppDBText160: TppDBText
        UserName = 'DBText160'
        AutoSize = True
        DataField = 'FECANULA'
        DataPipeline = DataAnulados
        DisplayFormat = 'dd/mm/yy hh:nn'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 164307
        mmTop = 1323
        mmWidth = 16256
        BandType = 4
      end
      object ppDBText1: TppDBText
        UserName = 'DBText7'
        DataField = 'USR_CREA'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 121709
        mmTop = 1323
        mmWidth = 19050
        BandType = 4
      end
      object ppDBText9: TppDBText
        UserName = 'DBText9'
        DataField = 'USUANULA'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2879
        mmLeft = 142346
        mmTop = 1323
        mmWidth = 19844
        BandType = 4
      end
      object ppDBText10: TppDBText
        UserName = 'DBText10'
        DataField = 'OFDESNOM'
        DataPipeline = DataAnulados
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 2910
        mmLeft = 170127
        mmTop = 5556
        mmWidth = 32015
        BandType = 4
      end
      object ppLabel21: TppLabel
        UserName = 'Label21'
        Caption = 'Of : '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 2910
        mmLeft = 164307
        mmTop = 5556
        mmWidth = 4498
        BandType = 4
      end
    end
    object ppFooterBand18: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand18: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 16140
      mmPrintPosition = 0
      object ppDBCalc146: TppDBCalc
        UserName = 'DBCalc2'
        DataField = 'TRANSMTO'
        DataPipeline = DataAnulados
        DisplayFormat = '###,###,###.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'DataAnulados'
        mmHeight = 4233
        mmLeft = 144992
        mmTop = 2381
        mmWidth = 26458
        BandType = 7
      end
      object ppLine72: TppLine
        UserName = 'Line3'
        Style = lsDouble
        Weight = 0.750000000000000000
        mmHeight = 1852
        mmLeft = 2381
        mmTop = 529
        mmWidth = 200555
        BandType = 7
      end
      object ppLabel405: TppLabel
        UserName = 'Label8'
        Caption = 'Importe Total           '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 75142
        mmTop = 2381
        mmWidth = 35454
        BandType = 7
      end
      object ppLabel406: TppLabel
        UserName = 'Label10'
        Caption = 'Total Movimientos     '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 75406
        mmTop = 8202
        mmWidth = 34660
        BandType = 7
      end
      object ppLine73: TppLine
        UserName = 'Line6'
        Style = lsDouble
        Weight = 0.750000000000000000
        mmHeight = 1852
        mmLeft = 2117
        mmTop = 13758
        mmWidth = 200555
        BandType = 7
      end
      object ppDBCalc147: TppDBCalc
        UserName = 'DBCalc4'
        DataField = 'ASOID'
        DataPipeline = DataAnulados
        DisplayFormat = '##,###,###,###'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DBCalcType = dcCount
        DataPipelineName = 'DataAnulados'
        mmHeight = 4233
        mmLeft = 144992
        mmTop = 7938
        mmWidth = 26458
        BandType = 7
      end
      object ppLabel407: TppLabel
        UserName = 'Label18'
        Caption = ' :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 112977
        mmTop = 2646
        mmWidth = 3440
        BandType = 7
      end
      object ppLabel408: TppLabel
        UserName = 'Label19'
        Caption = ' :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 112977
        mmTop = 8202
        mmWidth = 3440
        BandType = 7
      end
    end
    object ppGroup15: TppGroup
      BreakName = 'OFDESNOM'
      DataPipeline = DataAnulados
      OutlineSettings.CreateNode = True
      UserName = 'Group1'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'DataAnulados'
      object ppGroupHeaderBand15: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 9260
        mmPrintPosition = 0
        object ppDBText156: TppDBText
          UserName = 'DBText1'
          DataField = 'OFDESNOM'
          DataPipeline = DataAnulados
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold, fsUnderline]
          Transparent = True
          DataPipelineName = 'DataAnulados'
          mmHeight = 4233
          mmLeft = 3969
          mmTop = 1588
          mmWidth = 45244
          BandType = 3
          GroupNo = 0
        end
      end
      object ppGroupFooterBand15: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 14817
        mmPrintPosition = 0
        object ppDBCalc148: TppDBCalc
          UserName = 'DBCalc1'
          DataField = 'TRANSMTO'
          DataPipeline = DataAnulados
          DisplayFormat = '###,###,###.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          ResetGroup = ppGroup15
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'DataAnulados'
          mmHeight = 4233
          mmLeft = 145257
          mmTop = 1323
          mmWidth = 26458
          BandType = 5
          GroupNo = 0
        end
        object ppLine76: TppLine
          UserName = 'Line2'
          Style = lsDouble
          Weight = 0.750000000000000000
          mmHeight = 1852
          mmLeft = 2646
          mmTop = 265
          mmWidth = 200290
          BandType = 5
          GroupNo = 0
        end
        object ppLabel418: TppLabel
          UserName = 'Label7'
          Caption = 'Importe Por Dia  '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 4233
          mmLeft = 75142
          mmTop = 1323
          mmWidth = 34925
          BandType = 5
          GroupNo = 0
        end
        object ppLabel419: TppLabel
          UserName = 'Label9'
          Caption = 'Movimientos Por Dia  '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 4233
          mmLeft = 75142
          mmTop = 6879
          mmWidth = 35560
          BandType = 5
          GroupNo = 0
        end
        object ppLine77: TppLine
          UserName = 'Line5'
          Style = lsDouble
          Weight = 0.750000000000000000
          mmHeight = 1852
          mmLeft = 2646
          mmTop = 12435
          mmWidth = 200290
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc149: TppDBCalc
          UserName = 'DBCalc3'
          DataField = 'ASOID'
          DataPipeline = DataAnulados
          DisplayFormat = '##,###,###,###'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          ResetGroup = ppGroup15
          TextAlignment = taRightJustified
          Transparent = True
          DBCalcType = dcCount
          DataPipelineName = 'DataAnulados'
          mmHeight = 4233
          mmLeft = 145257
          mmTop = 6879
          mmWidth = 26458
          BandType = 5
          GroupNo = 0
        end
        object ppLabel420: TppLabel
          UserName = 'Label16'
          Caption = ' :'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 4233
          mmLeft = 112977
          mmTop = 1588
          mmWidth = 3440
          BandType = 5
          GroupNo = 0
        end
        object ppLabel421: TppLabel
          UserName = 'Label17'
          Caption = ' :'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 4233
          mmLeft = 112977
          mmTop = 6879
          mmWidth = 3440
          BandType = 5
          GroupNo = 0
        end
      end
    end
    object ppGroup16: TppGroup
      BreakName = 'TIPO'
      DataPipeline = DataAnulados
      OutlineSettings.CreateNode = True
      UserName = 'Group14'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'DataAnulados'
      object ppGroupHeaderBand16: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 16404
        mmPrintPosition = 0
        object ppLabel422: TppLabel
          UserName = 'Label394'
          Caption = 'Tipo de Documento:'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 4233
          mmLeft = 4498
          mmTop = 2646
          mmWidth = 36513
          BandType = 3
          GroupNo = 1
        end
        object ppDBText157: TppDBText
          UserName = 'DBText150'
          DataField = 'TIPO'
          DataPipeline = DataAnulados
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 15cpi'
          Font.Size = 10
          Font.Style = [fsBold, fsUnderline]
          Transparent = True
          DataPipelineName = 'DataAnulados'
          mmHeight = 4233
          mmLeft = 43656
          mmTop = 2910
          mmWidth = 40746
          BandType = 3
          GroupNo = 1
        end
        object ppLabel413: TppLabel
          UserName = 'Label2'
          Caption = 'Use'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 3969
          mmTop = 9525
          mmWidth = 5165
          BandType = 3
          GroupNo = 1
        end
        object ppLabel414: TppLabel
          UserName = 'Label3'
          Caption = 'Cod.Modular'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 11642
          mmTop = 9525
          mmWidth = 17399
          BandType = 3
          GroupNo = 1
        end
        object ppLabel415: TppLabel
          UserName = 'Label4'
          Caption = 'Apellidos y Nombres'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 36777
          mmTop = 9525
          mmWidth = 27982
          BandType = 3
          GroupNo = 1
        end
        object ppLabel416: TppLabel
          UserName = 'Label5'
          Caption = 'Importe (S/.)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          TextAlignment = taRightJustified
          Transparent = True
          mmHeight = 3387
          mmLeft = 185812
          mmTop = 9525
          mmWidth = 16595
          BandType = 3
          GroupNo = 1
        end
        object ppLabel417: TppLabel
          UserName = 'Label6'
          Caption = 'N'#176' Documento'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 100277
          mmTop = 9525
          mmWidth = 19558
          BandType = 3
          GroupNo = 1
        end
        object ppLine74: TppLine
          UserName = 'Line1'
          Style = lsDouble
          Weight = 0.750000000000000000
          mmHeight = 529
          mmLeft = 1852
          mmTop = 14288
          mmWidth = 201348
          BandType = 3
          GroupNo = 1
        end
        object ppLine75: TppLine
          UserName = 'Line4'
          Style = lsDouble
          Weight = 0.750000000000000000
          mmHeight = 1852
          mmLeft = 1852
          mmTop = 7938
          mmWidth = 201348
          BandType = 3
          GroupNo = 1
        end
        object ppLabel410: TppLabel
          UserName = 'Label410'
          Caption = 'D.N.I.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 86519
          mmTop = 9525
          mmWidth = 7281
          BandType = 3
          GroupNo = 1
        end
        object ppLabel411: TppLabel
          UserName = 'Label411'
          Caption = 'Fecha/Hora'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 165365
          mmTop = 9525
          mmWidth = 15409
          BandType = 3
          GroupNo = 1
        end
        object ppLabel1: TppLabel
          UserName = 'Label1'
          Caption = 'Usuario'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 123031
          mmTop = 9525
          mmWidth = 10541
          BandType = 3
          GroupNo = 1
        end
        object ppLabel20: TppLabel
          UserName = 'Label14'
          Caption = 'Usu.Anula'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 142875
          mmTop = 9525
          mmWidth = 13885
          BandType = 3
          GroupNo = 1
        end
      end
      object ppGroupFooterBand16: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 0
        mmPrintPosition = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object ppdbAnu: TppDBPipeline
    UserName = 'dbAnu'
    Left = 226
    Top = 22
  end
  object pprAnu: TppReport
    AutoStop = False
    DataPipeline = ppdbAnu
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.Orientation = poLandscape
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 10000
    PrinterSetup.mmMarginLeft = 15000
    PrinterSetup.mmMarginRight = 15000
    PrinterSetup.mmMarginTop = 10000
    PrinterSetup.mmPaperHeight = 210000
    PrinterSetup.mmPaperWidth = 297000
    PrinterSetup.PaperSize = 9
    Template.FileName = 'C:\Fuentes Medida\Caja\SRC201206\RepfPago2.rtm'
    Units = utMillimeters
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 226
    Top = 54
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'ppdbAnu'
    object ppHeaderBand1: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 24871
      mmPrintPosition = 0
      object ppDBText6: TppDBText
        UserName = 'DBText5'
        AutoSize = True
        DataField = 'Rango'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 3598
        mmLeft = 110015
        mmTop = 4763
        mmWidth = 46143
        BandType = 0
      end
      object ppLabel2: TppLabel
        UserName = 'Label1'
        Caption = 'MONTOS ASIGNADOS ANULADOS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4498
        mmLeft = 104511
        mmTop = 0
        mmWidth = 57679
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label2'
        Caption = 'Fecha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3260
        mmLeft = 3969
        mmTop = 16669
        mmWidth = 7874
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label3'
        Caption = 'Cajero'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 22225
        mmTop = 16669
        mmWidth = 8202
        BandType = 0
      end
      object ppLabel5: TppLabel
        UserName = 'Label4'
        Caption = 'Origen'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 47361
        mmTop = 16669
        mmWidth = 8467
        BandType = 0
      end
      object ppLabel6: TppLabel
        UserName = 'Label5'
        Caption = 'Motivo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 83344
        mmTop = 16669
        mmWidth = 8202
        BandType = 0
      end
      object ppLabel7: TppLabel
        UserName = 'Label6'
        Caption = 'Monto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 102129
        mmTop = 16669
        mmWidth = 7938
        BandType = 0
      end
      object ppLabel8: TppLabel
        UserName = 'Label7'
        Caption = 'Fecha y Hora'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 142346
        mmTop = 16669
        mmWidth = 16933
        BandType = 0
      end
      object ppLabel9: TppLabel
        UserName = 'Label8'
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
      object ppLabel10: TppLabel
        UserName = 'Label9'
        Caption = 'M'#243'dulo de Caja y B'#243'veda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3260
        mmLeft = 265
        mmTop = 4763
        mmWidth = 32343
        BandType = 0
      end
      object ppLabel11: TppLabel
        UserName = 'Label10'
        Caption = 'Fecha '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 238390
        mmTop = 265
        mmWidth = 7938
        BandType = 0
      end
      object ppLabel12: TppLabel
        UserName = 'Label11'
        Caption = 'Hora '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 238390
        mmTop = 5027
        mmWidth = 6350
        BandType = 0
      end
      object ppLabel13: TppLabel
        UserName = 'Label12'
        Caption = 'Pag '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 238655
        mmTop = 9525
        mmWidth = 5027
        BandType = 0
      end
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 248973
        mmTop = 265
        mmWidth = 16140
        BandType = 0
      end
      object ppSystemVariable2: TppSystemVariable
        UserName = 'SystemVariable2'
        VarType = vtTime
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 248709
        mmTop = 5027
        mmWidth = 16404
        BandType = 0
      end
      object ppSystemVariable3: TppSystemVariable
        UserName = 'SystemVariable3'
        VarType = vtPageNo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 250561
        mmTop = 9525
        mmWidth = 1323
        BandType = 0
      end
      object ppLabel14: TppLabel
        UserName = 'Label203'
        Caption = ' :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 247121
        mmTop = 265
        mmWidth = 2646
        BandType = 0
      end
      object ppLabel15: TppLabel
        UserName = 'Label15'
        Caption = ' :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 247121
        mmTop = 5027
        mmWidth = 2646
        BandType = 0
      end
      object ppLabel16: TppLabel
        UserName = 'Label13'
        Caption = ' :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 247121
        mmTop = 9525
        mmWidth = 2646
        BandType = 0
      end
      object ppLine1: TppLine
        UserName = 'Line1'
        Weight = 0.750000000000000000
        mmHeight = 794
        mmLeft = 0
        mmTop = 14288
        mmWidth = 265907
        BandType = 0
      end
      object ppLine2: TppLine
        UserName = 'Line2'
        Weight = 0.750000000000000000
        mmHeight = 1588
        mmLeft = 0
        mmTop = 23019
        mmWidth = 265907
        BandType = 0
      end
      object ppLabel19: TppLabel
        UserName = 'Label17'
        Caption = 'Motivo de Anulaci'#243'n'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 169598
        mmTop = 16669
        mmWidth = 25400
        BandType = 0
      end
      object ppLabel22: TppLabel
        UserName = 'Label22'
        Caption = 'Usu.Anula'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 117211
        mmTop = 16669
        mmWidth = 12965
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 7408
      mmPrintPosition = 0
      object ppDBText2: TppDBText
        UserName = 'DBText1'
        AutoSize = True
        DataField = 'fectrans'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 2879
        mmLeft = 529
        mmTop = 1058
        mmWidth = 12192
        BandType = 4
      end
      object ppDBText3: TppDBText
        UserName = 'DBText2'
        DataField = 'usuario'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 2910
        mmLeft = 15346
        mmTop = 1058
        mmWidth = 22754
        BandType = 4
      end
      object ppDBText4: TppDBText
        UserName = 'DBText3'
        DataField = 'OFDESNOM'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 2910
        mmLeft = 40217
        mmTop = 1058
        mmWidth = 37306
        BandType = 4
      end
      object ppDBText5: TppDBText
        UserName = 'DBText4'
        DataField = 'tip_asign_des'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 2910
        mmLeft = 79640
        mmTop = 1058
        mmWidth = 15081
        BandType = 4
      end
      object ppDBText7: TppDBText
        UserName = 'DBText6'
        DataField = 'monasign'
        DataPipeline = ppdbAnu
        DisplayFormat = '###,###,###.#0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 2910
        mmLeft = 96838
        mmTop = 1058
        mmWidth = 14552
        BandType = 4
      end
      object ppDBText8: TppDBText
        UserName = 'DBText8'
        AutoSize = True
        DataField = 'fecanul'
        DataPipeline = ppdbAnu
        DisplayFormat = 'dd/mm/yyyy'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 2879
        mmLeft = 139965
        mmTop = 1058
        mmWidth = 12192
        BandType = 4
      end
      object ppDBMemo1: TppDBMemo
        UserName = 'DBMemo1'
        KeepTogether = True
        CharWrap = False
        DataField = 'MOTANU'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Stretch = True
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 3175
        mmLeft = 166952
        mmTop = 1058
        mmWidth = 98690
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object ppDBText11: TppDBText
        UserName = 'DBText11'
        AutoSize = True
        DataField = 'HREG'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 2879
        mmLeft = 154517
        mmTop = 1058
        mmWidth = 9483
        BandType = 4
      end
      object ppDBText12: TppDBText
        UserName = 'DBText12'
        DataField = 'USUANUL'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbAnu'
        mmHeight = 2910
        mmLeft = 114036
        mmTop = 1058
        mmWidth = 22754
        BandType = 4
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 10054
      mmPrintPosition = 0
      object ppLine3: TppLine
        UserName = 'Line3'
        Weight = 0.750000000000000000
        mmHeight = 1588
        mmLeft = 0
        mmTop = 1588
        mmWidth = 265907
        BandType = 8
      end
      object ppLabel17: TppLabel
        UserName = 'Label14'
        Caption = 
          'Nota  :  Las anulaciones solo son realizadas por el usuario con ' +
          'Nivel 3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4586
        mmLeft = 9790
        mmTop = 3969
        mmWidth = 109432
        BandType = 8
      end
    end
    object ppSummaryBand1: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 10054
      mmPrintPosition = 0
      object ppLine4: TppLine
        UserName = 'Line4'
        Weight = 0.750000000000000000
        mmHeight = 1588
        mmLeft = 0
        mmTop = 1588
        mmWidth = 265907
        BandType = 7
      end
      object ppDBCalc1: TppDBCalc
        UserName = 'DBCalc1'
        DataPipeline = ppdbAnu
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        DBCalcType = dcCount
        DataPipelineName = 'ppdbAnu'
        mmHeight = 4498
        mmLeft = 29104
        mmTop = 3969
        mmWidth = 17198
        BandType = 7
      end
      object ppLabel18: TppLabel
        UserName = 'Label16'
        Caption = 'Registros'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4586
        mmLeft = 11906
        mmTop = 3969
        mmWidth = 14817
        BandType = 7
      end
    end
    object ppParameterList2: TppParameterList
    end
  end
  object ppd1: TppDesigner
    Caption = 'ReportBuilder'
    DataSettings.SessionType = 'BDESession'
    DataSettings.AllowEditSQL = False
    DataSettings.CollationType = ctASCII
    DataSettings.DatabaseType = dtParadox
    DataSettings.IsCaseSensitive = True
    DataSettings.SQLType = sqBDELocal
    Position = poScreenCenter
    Report = pprAnu
    IniStorageType = 'IniFile'
    IniStorageName = '($WINSYS)\RBuilder.ini'
    WindowHeight = 400
    WindowLeft = 100
    WindowTop = 50
    WindowWidth = 600
    Left = 440
    Top = 56
  end
end
