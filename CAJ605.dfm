object fDepCuenta: TfDepCuenta
  Left = 335
  Top = 122
  BorderStyle = bsDialog
  Caption = 'Depositos En Cuenta de Ahorro'
  ClientHeight = 509
  ClientWidth = 726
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
  object lblOficio: TLabel
    Left = 8
    Top = 250
    Width = 241
    Height = 13
    AutoSize = False
    Caption = 'lblOficio'
  end
  object lblOrdPag: TLabel
    Left = 8
    Top = 266
    Width = 241
    Height = 13
    AutoSize = False
    Caption = 'lblOficio'
  end
  object Label1: TLabel
    Left = 478
    Top = 7
    Width = 40
    Height = 16
    Caption = 'A'#241'o : '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object z2bbtnSalir: TfcShapeBtn
    Left = 618
    Top = 478
    Width = 100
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
    TabOrder = 0
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = z2bbtnSalirClick
  end
  object dtgCabOfi: TwwDBGrid
    Left = 4
    Top = 31
    Width = 717
    Height = 182
    DisableThemesInTitle = False
    Selected.Strings = (
      'NOFICIO'#9'8'#9'Oficio N'#176
      'FECINIC'#9'10'#9'F.Inicio'
      'FECFIN'#9'10'#9'F.Fin'
      'MONTO'#9'14'#9'Total(S/.)'
      'MOVTOT'#9'10'#9'N'#176'Movim'
      'USUTRANS'#9'15'#9'Usuario'
      'FECTRANS'#9'19'#9'F.Transferencia'
      'TIPDESEABR'#9'19'#9'Tip. Desembolso'
      'MODULOID'#9'3'#9'Orig'#233'n'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    OnRowChanged = dtgCabOfiRowChanged
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsOfDes
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
    ParentFont = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    TitleButtons = False
  end
  object dtgDetOfi: TwwDBGrid
    Left = 4
    Top = 280
    Width = 248
    Height = 150
    DisableThemesInTitle = False
    Selected.Strings = (
      'NUMORDPAG'#9'8'#9'Ord'#233'n~De Pago'
      'CANTIDAD'#9'8'#9'N'#176'~De~Asociados'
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
    TabOrder = 2
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 3
    TitleButtons = False
  end
  object BitOrdPago: TBitBtn
    Left = 6
    Top = 219
    Width = 185
    Height = 26
    Hint = 'Genera Ordenes De Pago'
    Caption = 'Genera Ordenes de Pago'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = BitOrdPagoClick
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
  object dtgDetAso: TwwDBGrid
    Left = 257
    Top = 216
    Width = 465
    Height = 249
    DisableThemesInTitle = False
    Selected.Strings = (
      'ASOAPENOM'#9'38'#9'Apellidos y Nombres'
      'MONTO'#9'10'#9'Monto(S/.)'
      'ASONCTA'#9'10'#9'N'#176'Cuenta'
      'ASODNI'#9'10'#9'D.N.I.'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsHijo
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
    ParentFont = False
    TabOrder = 4
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
  end
  object BitPrint: TBitBtn
    Left = 507
    Top = 478
    Width = 99
    Height = 28
    Hint = 'Imprimir'
    Caption = 'Imprimir'
    TabOrder = 5
    OnClick = BitPrintClick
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
  end
  object BitMostrar: TBitBtn
    Left = 592
    Top = 3
    Width = 129
    Height = 26
    Hint = 'Mostrar Oficios'
    Caption = 'Mostrar Oficios'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 6
    OnClick = BitMostrarClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      33333FFFFFFFFFFFFFFF000000000000000077777777777777770FFFFFFFFFFF
      FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
      FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
      FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
      FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
      FFF07FFFFFFFFFFFFFF70CCCCCCCCCCCCCC07777777777777777088CCCCCCCCC
      C8807FF7777777777FF700000000000000007777777777777777333333333333
      3333333333333333333333333333333333333333333333333333}
    NumGlyphs = 2
  end
  object BitAsigna: TBitBtn
    Left = 6
    Top = 441
    Width = 185
    Height = 26
    Hint = 'Genera Ordenes De Pago'
    Caption = 'Asignar Ordenes de Pago'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 7
    OnClick = BitAsignaClick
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
  object dbsAno: TwwDBSpinEdit
    Left = 527
    Top = 2
    Width = 59
    Height = 26
    Increment = 1.000000000000000000
    MaxValue = 2050.000000000000000000
    MinValue = 2007.000000000000000000
    Value = 2009.000000000000000000
    AutoFillDate = False
    AutoSelect = False
    AutoSize = False
    BorderStyle = bsNone
    Color = 10207162
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    Frame.Enabled = True
    Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
    LimitEditRect = True
    MaxLength = 4
    ParentFont = False
    TabOrder = 8
    UnboundDataType = wwDefault
    OnChange = dbsAnoChange
  end
  object DbDetRP: TppDBPipeline
    DataSource = DM1.dsCredito
    UserName = 'DbDetRP'
    Left = 283
    Top = 472
  end
  object RpDetRP: TppReport
    AutoStop = False
    DataPipeline = DbDetRP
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
      'C:\Documents and Settings\rmedina\Escritorio\Caja\SRC_201104_CAJ' +
      '\SRC_201104_CAJ\ofidevdet3.rtm'
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 321
    Top = 472
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'DbDetRP'
    object ppHeaderBand9: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 55827
      mmPrintPosition = 0
      object ppLabel134: TppLabel
        UserName = 'Label41'
        Caption = 'APELLIDOS Y NOMBRES '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Times New Roman'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 3440
        mmTop = 48419
        mmWidth = 39158
        BandType = 0
      end
      object ppLabel135: TppLabel
        UserName = 'Label42'
        AutoSize = False
        Caption = 'MONTO  (S/.)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Times New Roman'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3704
        mmLeft = 93927
        mmTop = 48419
        mmWidth = 24871
        BandType = 0
      end
      object ppLabel146: TppLabel
        UserName = 'Label43'
        AutoSize = False
        Caption = 'DNI'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Times New Roman'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 163513
        mmTop = 48419
        mmWidth = 12965
        BandType = 0
      end
      object ppLine29: TppLine
        UserName = 'Line5'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 2646
        mmTop = 46831
        mmWidth = 186267
        BandType = 0
      end
      object ppLine30: TppLine
        UserName = 'Line6'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 2381
        mmTop = 54240
        mmWidth = 186267
        BandType = 0
      end
      object ppLabel147: TppLabel
        UserName = 'Label5'
        Caption = 'Pag'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 159015
        mmTop = 6350
        mmWidth = 6350
        BandType = 0
      end
      object ppLabel148: TppLabel
        UserName = 'Label6'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 166159
        mmTop = 6350
        mmWidth = 2117
        BandType = 0
      end
      object ppSystemVariable5: TppSystemVariable
        UserName = 'SystemVariable1'
        VarType = vtPageNo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4233
        mmLeft = 169334
        mmTop = 6350
        mmWidth = 3969
        BandType = 0
      end
      object xwppLblFecha: TppLabel
        UserName = 'Label7'
        Caption = 'Jes'#250's Mar'#237'a , 31 de Diciembre de 2003'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4498
        mmLeft = 99748
        mmTop = 23019
        mmWidth = 67733
        BandType = 0
      end
      object lblNroOfiRP: TppLabel
        UserName = 'LblOfiDet1'
        Caption = 'OFICIO N'#176' 011-2003-DM-COB'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 12cpi'
        Font.Size = 12
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 3440
        mmTop = 32808
        mmWidth = 85196
        BandType = 0
      end
      object ppLabel151: TppLabel
        UserName = 'Label1'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 12cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 1323
        mmTop = 3440
        mmWidth = 69850
        BandType = 0
      end
      object ppLabel152: TppLabel
        UserName = 'Label2'
        Caption = 'Sistema de Seguridad y Bienestar '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 1323
        mmTop = 8467
        mmWidth = 69850
        BandType = 0
      end
      object ppLabel153: TppLabel
        UserName = 'Label11'
        Caption = 'Social del Magisterio'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 1323
        mmTop = 13758
        mmWidth = 69850
        BandType = 0
      end
      object ppLabel149: TppLabel
        UserName = 'Label149'
        AutoSize = False
        Caption = 'N'#176' DE CUENTA '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Times New Roman'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 127794
        mmTop = 48419
        mmWidth = 29104
        BandType = 0
      end
      object lblOrdPago: TppLabel
        UserName = 'Label9'
        Caption = 'ORDEN DE PAGO :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 12cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 3440
        mmTop = 39423
        mmWidth = 84402
        BandType = 0
      end
    end
    object ppDetailBand9: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 5027
      mmPrintPosition = 0
      object ppDBText18: TppDBText
        UserName = 'DBText1'
        DataField = 'ASOAPENOM'
        DataPipeline = DbDetRP
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'DbDetRP'
        mmHeight = 4233
        mmLeft = 3969
        mmTop = 529
        mmWidth = 86784
        BandType = 4
      end
      object ppDBText19: TppDBText
        UserName = 'DBText2'
        DataField = 'MONTO'
        DataPipeline = DbDetRP
        DisplayFormat = '###,###,###.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'DbDetRP'
        mmHeight = 4233
        mmLeft = 91811
        mmTop = 529
        mmWidth = 28046
        BandType = 4
      end
      object ppDBText20: TppDBText
        UserName = 'DBText3'
        DataField = 'ASONCTA'
        DataPipeline = DbDetRP
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DbDetRP'
        mmHeight = 4233
        mmLeft = 128588
        mmTop = 529
        mmWidth = 29104
        BandType = 4
      end
      object ppDBText21: TppDBText
        UserName = 'DBText21'
        DataField = 'ASODNI'
        DataPipeline = DbDetRP
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DbDetRP'
        mmHeight = 4233
        mmLeft = 161661
        mmTop = 529
        mmWidth = 18256
        BandType = 4
      end
      object ppDBText1: TppDBText
        UserName = 'DBText4'
        DataField = 'FLGFSC'
        DataPipeline = DbDetRP
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        DataPipelineName = 'DbDetRP'
        mmHeight = 4233
        mmLeft = 181505
        mmTop = 529
        mmWidth = 7673
        BandType = 4
      end
    end
    object ppFooterBand9: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand6: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 89959
      mmPrintPosition = 0
      object ppDBCalc11: TppDBCalc
        UserName = 'DBCalc1'
        DataField = 'MONTO'
        DataPipeline = DbDetRP
        DisplayFormat = '###,###,###.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 11
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'DbDetRP'
        mmHeight = 4763
        mmLeft = 131234
        mmTop = 10319
        mmWidth = 47890
        BandType = 7
      end
      object ppDBCalc12: TppDBCalc
        UserName = 'DBCalc2'
        DataField = 'ASOID'
        DisplayFormat = '###,###'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 11
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DBCalcType = dcCount
        mmHeight = 4763
        mmLeft = 131234
        mmTop = 3704
        mmWidth = 47890
        BandType = 7
      end
      object ppLabel154: TppLabel
        UserName = 'Label39'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4498
        mmLeft = 114036
        mmTop = 4763
        mmWidth = 1588
        BandType = 7
      end
      object ppLabel155: TppLabel
        UserName = 'Label40'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4498
        mmLeft = 114036
        mmTop = 11113
        mmWidth = 1588
        BandType = 7
      end
      object ppLine31: TppLine
        UserName = 'Line7'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 3704
        mmTop = 1852
        mmWidth = 185473
        BandType = 7
      end
      object ppLine32: TppLine
        UserName = 'Line8'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 3440
        mmTop = 17727
        mmWidth = 185473
        BandType = 7
      end
      object ppLabel156: TppLabel
        UserName = 'Label3'
        Caption = 'Total Monto (S/.)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4487
        mmLeft = 55563
        mmTop = 11113
        mmWidth = 29041
        BandType = 7
      end
      object ppLabel157: TppLabel
        UserName = 'Label4'
        Caption = 'Total de Creditos Otorgados'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4487
        mmLeft = 55563
        mmTop = 4498
        mmWidth = 49022
        BandType = 7
      end
      object ppLabel158: TppLabel
        UserName = 'Label8'
        Caption = 'Atentamente;'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4498
        mmLeft = 108215
        mmTop = 50271
        mmWidth = 23283
        BandType = 7
      end
      object mTextSoles: TppMemo
        UserName = 'mTextSoles'
        CharWrap = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 11
        Font.Style = []
        TextAlignment = taFullJustified
        Transparent = True
        mmHeight = 13229
        mmLeft = 37835
        mmTop = 20373
        mmWidth = 154517
        BandType = 7
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object ppLblCajero: TppLabel
        UserName = 'Label10'
        Caption = 'CAJERO ASIGNADO :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 2381
        mmTop = 75672
        mmWidth = 35719
        BandType = 7
      end
      object ppLblUsuario: TppLabel
        UserName = 'Label101'
        Caption = 'ASIGNADO POR :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 89694
        mmTop = 75672
        mmWidth = 29104
        BandType = 7
      end
      object ppLine1: TppLine
        UserName = 'Line1'
        Weight = 0.750000000000000000
        mmHeight = 3969
        mmLeft = 119592
        mmTop = 72761
        mmWidth = 36777
        BandType = 7
      end
    end
  end
end
